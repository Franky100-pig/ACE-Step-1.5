# diy-bgm — 本地批量纯音乐生成（DIY 分支）

在 fork 的 `diy/local-bgm` 分支上，脱离上游 main，随便改。这套脚本把 ACE-Step 1.5
包装成"批量囤歌"工作流：一次生成一批纯器乐，播放器循环放，生成完模型就退出，
不占后台资源。

## 快速开始

```bash
# 从仓库根目录
chmod +x diy-bgm/run.sh
./diy-bgm/run.sh
```

第一次运行会由 `cli.py` 自动下载模型（约几 GB）。生成结果在 `diy-bgm/out/`。

## 三个可改的地方（DIY 入口）

1. **`config.toml`** — 生成数量、时长池、格式、保留几首、thinking 开关、模型/后端。
   - `thinking = false`：纯 DiT，省内存、快；`true`：LM 扩写 caption，质量略好但吃资源。
   - `count` / `durations`：想囤多少首、每首多长（10~600 秒）。
   - `keep_last`：超过的旧歌移到 `out/archive/`，不会硬删，可恢复。
2. **`prompts/*.txt`** — 一行一个风格描述，`#` 开头是注释。脚本会把所有池子混合、打乱、不连续重复。
   写法公式：`风格 + 乐器 + 情绪 + 场景 + 结构词(intro/verse/chorus/outro) + instrumental`。
3. **`batch_generate.py`** — 想加功能（比如生成后自动转码、接播放器、按星期轮换池子）改这里。
   脚本只调官方入口 `python cli.py --config ...`，不碰模型内部。

## 为什么这样设计

- **不重复**：每首用不同 prompt + 不同 seed + 随机时长。
- **不卡机器**：一次只生成一首、生成完退出；`thinking=false` 时不加载 LM。
- **磁盘可控**：默认 mp3，旧的自动归档，不会无限堆积。
- **零新依赖**：只用 Python 标准库；模型依赖由 cli.py 自己管。

## 说明

- Apple Silicon 上后端自动用 mlx；NVIDIA 用 vllm。想强制改 `config.toml` 的 `backend`。
- 输出文件名带序号、时间戳和 seed，方便复现某一首。
- 生成失败会打印 cli.py 的日志并跳过，不影响下一首。
