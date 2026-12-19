#!/bin/bash
# تعديل قاعدة بيانات الترددات في النظام قبل التوقيع والبناء
cat << 'EOF' > package/firmware/wireless-regdb/patches/999-superchannel.patch
--- a/db.txt
+++ b/db.txt
@@ -1,3 +1,8 @@
+country 00:
+	(2400 - 2483.5 @ 40), (24)
+	(4900 - 6100 @ 80), (24)
+
EOF

# توسيع نطاق الترددات المسموحة في تعريفات الواي فاي mac80211
sed -i 's/5170 - 5250/4900 - 6100/g' package/kernel/mac80211/files/regdb.txt 2>/dev/null || true
