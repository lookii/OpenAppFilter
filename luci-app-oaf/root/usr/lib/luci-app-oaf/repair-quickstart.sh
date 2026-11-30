#!/bin/sh
# 修复 iStoreOS 首页（luci-app-quickstart）里指向 OpenAppFilter 7.0 之前
# 旧入口的链接：/admin/services/appfilter -> /admin/services/oaf
#
# 首页 JS 是 minified bundle，里面有两处硬编码：
#   1) 「上网保护 / 家长控制」卡片的 alink
#   2) checkAndInstallApp("luci-app-oaf") 安装完成后的跳转
# 旧地址在 7.0 起不再注册，点击会提示 “No page is registered”。
#
# 本脚本只做就地字符串替换，首次修改前保留 .oaf-bak 备份；重复执行安全。
# 即使首页包被升级覆盖，luci-app-oaf 自带的 oaf_compat 控制器仍会把旧地址
# 302 到新入口，功能不会中断。

QS=/www/luci-static/quickstart/index.js
OLD='/cgi-bin/luci/admin/services/appfilter'
NEW='/cgi-bin/luci/admin/services/oaf'

[ -f "$QS" ] || exit 0
grep -q 'services/appfilter' "$QS" 2>/dev/null || exit 0

[ -f "$QS.oaf-bak" ] || cp -f "$QS" "$QS.oaf-bak" 2>/dev/null

sed -i "s#$OLD#$NEW#g" "$QS" 2>/dev/null

if grep -q 'services/appfilter' "$QS" 2>/dev/null; then
	logger -t oaf "quickstart: 旧入口链接改写失败，已保留备份 $QS.oaf-bak"
	exit 1
fi

logger -t oaf "quickstart: 家长控制链接已修正为 /admin/services/oaf"
exit 0
