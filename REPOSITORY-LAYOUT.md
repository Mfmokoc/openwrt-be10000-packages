# BE10000 APK repository architecture

## Firmware-specific repositories

Each supported firmware revision has one signed
package index:

- releases/r0-31149fe5/packages.adb
- releases/r0-d3199913/packages.adb

Kernel modules must match the installed firmware
kernel ABI.

Previous repository paths remain available for
backward compatibility.

## Common applications

common/25.12/aarch64_cortex-a53/packages.adb

Contains independently maintained userspace
applications and LuCI components, including
Diskman, Yggdrasil, v2rayA, Xray and GeoData.

Standard OpenWrt architecture repositories remain
available for additional applications and dependencies.

The updated BE10000 firmware includes both project
repository URLs and the public signing key.

Package selection follows APK version and dependency
resolution rules. Explicit version constraints may
be used when required.

Do not mix kernel modules from different firmware
revisions.
