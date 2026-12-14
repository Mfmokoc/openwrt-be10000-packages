#!/bin/sh

set -eu
umask 077

STAGE=""
CONFDIR=""

while [ "$#" -gt 0 ]
do
    case "$1" in
        --stage)
            STAGE="$2"
            shift 2
            ;;
        --v2raya-confdir)
            CONFDIR="$2"
            shift 2
            ;;
        --stage=*)
            STAGE="${1#*=}"
            shift
            ;;
        --v2raya-confdir=*)
            CONFDIR="${1#*=}"
            shift
            ;;
        *)
            shift
            ;;
    esac
done

[ "$STAGE" = "pre-start" ] || exit 0
[ -n "$CONFDIR" ] || exit 1

CFG="$CONFDIR/config.json"
TRANSFORM="/etc/v2raya/be10000-config-transform.uc"

[ -f "$CFG" ]
[ ! -L "$CFG" ]
[ -r "$TRANSFORM" ]

WORK="$(mktemp -d "$CONFDIR/.be10000-config.XXXXXX")"
TMP="$WORK/config.json"

trap 'rm -rf "$WORK"' EXIT

if ! /usr/bin/ucode "$TRANSFORM" "$CFG" "$TMP" \
    > "$WORK/transform.log" 2>&1
then
    logger -t be10000-v2raya "CONFIG_TRANSFORM=FAIL"
    exit 1
fi

if ! XDG_DATA_HOME=/usr/share \
     XRAY_LOCATION_ASSET=/usr/share/xray \
     /usr/bin/xray run -test -c "$TMP" \
     > "$WORK/validation.log" 2>&1
then
    logger -t be10000-v2raya "XRAY_CONFIG_VALIDATION=FAIL"
    exit 1
fi

chmod 600 "$TMP"
mv -f "$TMP" "$CFG"

logger -t be10000-v2raya \
    "SNIFFING_FIX=PASS QUAD9_DNS=APPLIED XRAY_CONFIG_VALIDATION=PASS"

exit 0
