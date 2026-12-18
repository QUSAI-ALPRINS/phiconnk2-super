#!/bin/bash
sed -i 's/CONFIG_CFG80211_REQUIRE_SIGNED_REGDB=y/# CONFIG_CFG80211_REQUIRE_SIGNED_REGDB is not set/g' target/linux/generic/config-*
sed -i 's/CONFIG_CFG80211_USE_KERNEL_REGDB_KEYS=y/# CONFIG_CFG80211_USE_KERNEL_REGDB_KEYS is not set/g' target/linux/generic/config-*

cat << 'EOF' >> package/firmware/wireless-regdb/Makefile

define Build/Prepare
	$(call Build/Prepare/Default)
	printf "country 00:\n\t(2400 - 2483.5 @ 40), (24)\n\t(4900 - 6100 @ 80), (24)\n" > $(PKG_BUILD_DIR)/db.txt
endef
EOF
