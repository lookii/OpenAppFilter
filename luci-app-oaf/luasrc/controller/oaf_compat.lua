-- 兼容 7.0 之前的旧入口 /admin/services/appfilter
--
-- iStoreOS 首页（luci-app-quickstart）把「家长控制 / 上网保护」卡片的链接
-- 硬编码成了 /cgi-bin/luci/admin/services/appfilter，而 OpenAppFilter 从
-- 7.0 起入口已改为 /admin/services/oaf，点击只会得到 “No page is registered”。
--
-- 这里注册一个同名入口做 302 跳转，作为兜底：即使首页 JS 被再次升级覆盖、
-- 或用户从收藏夹/历史记录打开旧地址，也能正确落到新页面。
-- 安装脚本会顺带把首页 JS 里的旧地址改掉（见 repair-quickstart.sh）。
module("luci.controller.oaf_compat", package.seeall)

function index()
	entry({"admin", "services", "appfilter"}, call("redirect_to_oaf"), nil, 60).leaf = true
end

function redirect_to_oaf()
	luci.http.redirect(luci.dispatcher.build_url("admin", "services", "oaf"))
end
