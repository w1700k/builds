#!/bin/bash
echo "=============================================="
echo "Running custom commands"
mv files/overview.js feeds/luci/applications/luci-app-attendedsysupgrade/htdocs/luci-static/resources/view/attendedsysupgrade/overview.js
mkdir -p feeds/luci/modules/luci-mod-status/patches
mv files/998-single-wiphy.patch feeds/luci/modules/luci-mod-status/patches/998-single-wiphy.patch
mkdir -p feeds/packages/net/usteer/patches
mv files/010-monitor-check-pcap-return-values.patch feeds/packages/net/usteer/patches/010-monitor-check-pcap-return-values.patch
mkdir -p feeds/packages/utils/nano/patches/
mv files/100-lib-open-include-unistd-h.patch feeds/packages/utils/nano/patches/100-lib-open-include-unistd-h.patch
find feeds/luci/modules/luci-mod-dashboard -name 10_router.js -exec sed -i 's/router\.model\.value/router.release.value/' {} +
echo "=============================================="
