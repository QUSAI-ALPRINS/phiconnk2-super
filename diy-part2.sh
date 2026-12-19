#!/bin/bash
rm -f package/firmware/wireless-regdb/patches/999-superchannel.patch

python3 -c '
p = "package/firmware/wireless-regdb/Makefile"
txt = open(p).read()
hook = """define Build/Prepare
\t$(call Build/Prepare/Default)
\tprintf "country 00:\\n\\t(2400 - 2483.5 @ 40), (24)\\n\\t(4900 - 6100 @ 80), (24)\\n" > $(PKG_BUILD_DIR)/db.txt
endef

"""
txt = txt.replace("$(eval $(call BuildPackage,wireless-regdb))", hook + "$(eval $(call BuildPackage,wireless-regdb))")
open(p, "w").write(txt)
'
