#!/bin/bash
echo "=============================================="
echo "Running custom commands"
mv files/overview.js feeds/luci/applications/luci-app-attendedsysupgrade/htdocs/luci-static/resources/view/attendedsysupgrade/overview.js
mkdir -p feeds/luci/modules/luci-mod-status/patches
mv files/998-single-wiphy.patch feeds/luci/modules/luci-mod-status/patches/998-single-wiphy.patch
mkdir -p feeds/packages/net/usteer/patches
mv files/010-monitor-check-pcap-return-values.patch feeds/packages/net/usteer/patches/010-monitor-check-pcap-return-values.patch
find feeds/luci/modules/luci-mod-dashboard -name 10_router.js -exec sed -i 's/router\.model\.value/router.release.value/' {} +
python3 - <<'PY'
p = 'package/kernel/linux/modules/netfilter.mk'
s = open(p).read()
old = '  KCONFIG:=$(KCONFIG_NFNETLINK:%=%@lt7.2)\n'
new = '  KCONFIG:= \\\n\tCONFIG_NETFILTER=y \\\n\t$(KCONFIG_NFNETLINK:%=%@lt7.2) \\\n\t$(KCONFIG_NFNETLINK:%=%=y@ge7.2)\n'
if old in s:
    open(p, 'w').write(s.replace(old, new, 1))
PY
echo "=============================================="
