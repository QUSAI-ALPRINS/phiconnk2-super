#!/bin/bash
mkdir -p package/firmware/wireless-regdb/patches
cat << 'EOF' > package/firmware/wireless-regdb/patches/999-superchannel.patch
--- a/db.txt
+++ b/db.txt
@@ -1,3 +1,8 @@
+country 00:
+	(2400 - 2483.5 @ 40), (24)
+	(4900 - 6100 @ 80), (24)
+
EOF
