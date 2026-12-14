# Optional BE10000 packages and integration scripts

Firmware revision: r0-b1ba976a

Architecture: aarch64_cortex-a53

These optional components are not included in the factory firmware
and are not installed or enabled automatically.

## Yggdrasil

- Version: 0.5.15-r1
- Package: packages/aarch64_cortex-a53/yggdrasil-0.5.15-r1.apk
- Signed package index: packages/aarch64_cortex-a53/packages.adb

The package index is signed with the firmware build key.

After installing the matching firmware and manually enabling its
target repository, Yggdrasil can be installed using:

    apk --repository https://mfmokoc.github.io/openwrt-be10000-packages/releases/r0-b1ba976a/extras/packages/aarch64_cortex-a53/packages.adb add yggdrasil=0.5.15-r1

The additional repository is specified for this command only.

The matching target repository provides kmod-tun.

## v2rayA / Xray integration

Optional scripts:

- v2raya/hooks/be10000-core-hook.sh
- v2raya/hooks/be10000-config-transform.uc

Requirements:

- v2rayA with core hook support
- Xray
- ucode with filesystem support

Install both scripts manually into /etc/v2raya/.

File permissions:

- be10000-core-hook.sh: 0755
- be10000-config-transform.uc: 0644

Configure the v2rayA core_hook option to use:

    /etc/v2raya/be10000-core-hook.sh

The hook runs at the pre-start stage and validates the transformed
configuration using Xray before replacing the generated configuration.

The transform fixes an empty sniffing exclusion entry and replaces
the DNS configuration with Quad9 DNS-over-HTTPS and local DNS rules.

IMPORTANT:

The local DNS server is hardcoded to 192.168.1.1.
Review the DNS server address and domain list before enabling the hook.
Adjust the script manually if your network uses different settings.

The scripts are optional and are provided without automatic activation.

No personal configuration files, proxy credentials, node databases,
or private signing keys are included.
