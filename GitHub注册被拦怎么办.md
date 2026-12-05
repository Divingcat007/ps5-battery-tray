# GitHub 注册页打不开？——诊断结果与解决办法

## 诊断结果（2026-12-05 实测）

不是网络断了，也不是加速器没用。实测：

| 地址 | 结果 | 说明 |
|------|------|------|
| github.com（首页） | 200 | 正常 |
| github.com/login（登录页） | 200 | 正常 |
| github.com/signup（注册页） | **403** | 被 GitHub 的反机器人系统 DataDome 拦截 |
| octocaptcha.com（验证码服务） | 200 | 正常 |
| 走加速器 / 直连 | 都是 403 | 与加速器无关 |

注册页返回的是 `403 Forbidden` + `x-datadome: protected`，页面里是验证码挑战。
加速器用共享出口 IP，被大量人使用，反而更容易被 GitHub 判定为机器人。

## 按顺序试

1. **无痕窗口 + 关插件**：Chrome 无痕模式，禁用广告拦截 / 隐私类插件，`Ctrl+0` 把缩放重置为 100%。
2. **清 Cookie**：清除 github.com 的 Cookie（DataDome 会记住之前的失败记录），再重试。
3. **换网络**：
   - 关掉加速器，用手机热点直连试试；
   - 或换一个加速器节点（换出口 IP）。
4. **换设备 / 时段**：手机浏览器或 GitHub App 注册，走不同通道；早上成功率通常更高。
5. **换邮箱**：用 Gmail / Outlook / QQ 邮箱等主流邮箱，别用临时邮箱或带 `+` 的别名。
6. **还不行**：走下面的国内备选。

## 备选：发布到 Gitee（国内直连，无需加速器）

1. 打开 https://gitee.com/signup 注册（国内直连，注册简单）
2. 在 Gitee 网页新建一个空仓库，比如 `ps5-battery-tray`
3. 打开本文件夹的 `一键发布_Gitee.bat`，把里面的
   `set REPO=https://gitee.com/你的用户名/ps5-battery-tray.git`
   改成你自己的地址和仓库名
4. 双击运行即可推送

发布完成后把仓库链接发给别人，一样能下载三个版本的 exe。
Gitee 没有 GitHub 那种 `gamepad` 话题页，但可以把链接发到手柄相关社区。

## 提示

三个版本的 exe 已在本文件夹准备好，无论选 GitHub 还是 Gitee，材料都是现成的。
