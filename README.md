# server-reinstall

一键 DD 重装为 Ubuntu 22.04。

## 用法

如果 DNS 解析失败（`Could not resolve host`），先执行：

```bash
echo -e "nameserver 223.5.5.5\nnameserver 119.29.29.29" > /etc/resolv.conf
```



```bash
curl -fsSL https://raw.githubusercontent.com/kedaya2025/server-reinstall/main/dd.sh | bash -s -- 你的密码
```

或者不指定密码（使用默认密码 `LeitboGi3ro`）：

```bash
curl -fsSL https://raw.githubusercontent.com/kedaya2025/server-reinstall/main/dd.sh | bash
```

## 说明

- 自动尝试直连下载 InstallNET.sh，失败则修复 DNS 后走 CDN 重试
- 使用阿里云 Ubuntu 镜像加速
- DD 完成后服务器自动重启，等待 3~5 分钟后 SSH 连接
- `-pwd` 参数有时不生效，此时登录密码为默认值 `LeitboGi3ro`，登录后执行 `passwd root` 修改
