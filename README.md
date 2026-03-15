# LeHome

用于分发 `LeHome CLI` 的最小入口仓库。

## 一键运行

```bash
curl -fsSL https://raw.githubusercontent.com/sudo-yf/lehome/main/all.sh | bash
```

如果你想自动模式运行：

```bash
curl -fsSL https://raw.githubusercontent.com/sudo-yf/lehome/main/all.sh | bash -s -- --yes
```

默认会拉取并执行：

- `https://github.com/sudo-yf/lehome-challenge.git`

你也可以用环境变量覆盖：

```bash
DATA_ROOT=/root/data LEHOME_REPO_URL=https://github.com/sudo-yf/lehome-challenge.git \
curl -fsSL https://raw.githubusercontent.com/sudo-yf/lehome/main/all.sh | bash
```
