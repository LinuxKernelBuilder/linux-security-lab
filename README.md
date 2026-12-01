# linux-security-lab

扫描 ELF 程序头，发现可执行栈或同时可写和可执行的加载段就使 CI 失败。

运行 `./run.sh ELF [ELF ...]`，适用于链接后的用户态 ELF 可执行文件及共享库。基于 binutils readelf 的静态加固检查，不需要执行被扫描文件。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。

另可运行 `python3 advisories.py PyPI requests 2.19.0 --fail-on-findings` 查询 OSV 的精确生态、包名和版本。CI 使用历史已知输入检查在线数据库响应。
