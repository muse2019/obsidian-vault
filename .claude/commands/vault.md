扫描项目记忆库 ~/obsidian-vault/，显示当前所有记忆。

执行步骤：

1. 读取 `~/obsidian-vault/MEMORY.md` 索引
2. 列出每个目录下的文件（排除 template.md）
3. 对每个文件，显示 frontmatter 中的 type、domain、date
4. 按领域分组展示

如果用户提供了参数 $ARGUMENTS，则只检索该领域的记忆，显示文件内容摘要。
