#!/bin/bash
sed -i 's/CONFIG_CFG80211_REQUIRE_SIGNED_REGDB=y/# CONFIG_CFG80211_REQUIRE_SIGNED_REGDB is not set/g' target/linux/generic/config-*
sed -i 's/CONFIG_CFG80211_USE_KERNEL_REGDB_KEYS=y/# CONFIG_CFG80211_USE_KERNEL_REGDB_KEYS is not set/g' target/linux/generic/config-*
