#!/bin/bash
# تعديل قاعدة بيانات الترددات مباشرة لضمان عدم فشل الباتش
sed -i 's/package\/firmware\/wireless-regdb/package\/firmware\/wireless-regdb/g' Makefile
mkdir -p package/firmware/wireless-regdb/patches
rm -f package/firmware/wireless-regdb/patches/*.patch
