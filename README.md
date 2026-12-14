# prima-agent

元始 · 第一性原理 Agent 工作流。把"任何任务都从基本原理出发求解"固化为可复用的 agent skill：五法则贯穿、四步求解、五阶验证、证据化交付。

## 它解决什么

通用 agent 面对复杂任务的通病：上来就按经验惯例给方案、隐藏前提不外化、为凑完整编造内容、闷头跑到底不设检查点、交付物没有实测证据。本 skill 用一套可执行的工作流逐条堵死。

## 核心结构

```
🔴价值闸门(三问,一票否决)
  → 1 需求解构(五问+假设外化)  → 2 原理推导(理想解→现实降级+反向推演)
  → 3 方案构建(最少机制+舍九取一) → 4 验证迭代(五阶验证+实测+盲评)
  → 证据化交付(结论先行 + 假设区/未获取区/失败与风险区)
```

五法则 = ①先问本质 ②假设外化 ③最少机制 ④反过来想 ⑤拿真东西说话；冲突裁断：正确 > 简单 > 优雅 > 性能。

## 使用

把本目录作为 skill 安装（SKILL.md 是入口），触发词：元始、prima、第一性原理、高质量完成、复杂问题、深度思考、严谨分析。

## 快速验证

```bash
bash scripts/prima.sh init /tmp/demo && bash scripts/prima.sh check /tmp/demo   # 骨架核验
```

## 结构

| 文件 | 说明 |
| --- | --- |
| `SKILL.md` | 工作流入口：闸门、五法则映射、四步 I/O 契约、八大铁律 |
| `references/methods.md` | 十九大方法论智慧细则与执行位置 |
| `references/verification.md` | 五阶验证、停机判据、失败模式速查、交付自检清单 |
| `templates/requirements.md` | 需求卡片（第 1 步输出） |
| `templates/report.md` | 证据化交付报告（第 4 步输出） |
| `scripts/prima.sh` | 状态目录 init/check，四步完成判据核验 |
| `test-prompts.json` | 典型测试 prompt |

## 出处

v1.0 由旧版《元始·第一性原理通用智能引擎》（3400+ 行）蒸馏而来：巨石文档 → 精简可执行工作流，机制全保留，体积降约 70%。

MIT License · [Lemu777](https://github.com/Lemu777)
