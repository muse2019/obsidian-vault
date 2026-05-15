提取当前对话中的重要内容，写入 ~/obsidian-vault/ 项目记忆库。

执行步骤：

1. 回顾当前对话，识别以下类型的记忆：
   - 架构决策（选择了什么，否决了什么）
   - 业务知识（流程、规则、历史教训）
   - 产品意图（UX 原则、设计哲学）
   - 硬约束（不允许做的事）
   - 讨论结论（tradeoff、rejected alternatives）

2. 对每条记忆，写入对应目录：
   - `~/obsidian-vault/rules/{domain}.md`
   - `~/obsidian-vault/decisions/{date}-{topic}.md`
   - `~/obsidian-vault/business/{domain}.md`
   - `~/obsidian-vault/product/{aspect}.md`
   - `~/obsidian-vault/discussions/{domain}/{date}-{topic}.md`

3. 每个文件必须包含：
   - frontmatter（type, date, domain）
   - 结论内容
   - **Why** — 为什么是这个结论
   - **Rejected Alternatives** — 被否决的方案及原因
   - 双向链接到相关记忆

4. 更新 `~/obsidian-vault/MEMORY.md` 索引（如有新文件）

5. 汇总告知用户：记录了几条记忆，分别是什么。
