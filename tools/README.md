# tools/ — 题库质量与统计脚本

> 本目录脚本集中维护于资料仓，题库仓库（RuanKaoTiKu）不放脚本（两仓独立分工，见《仓库分工与协作规则.md》）。

## 脚本清单

| 脚本 | 用途 | 用法 |
| --- | --- | --- |
| `validate.py` | **格式门禁**：题号连续、4 选项 1 答案、NOTE【考点+详解】齐全、README/文件头题数对账；PASS 才入库 | `python3 tools/validate.py /tmp/obs/RuanKaoTiKu` |
| `coverage_map.py` | **覆盖复算**：按考纲叶子条目关键词词表对题干+考点做子串匹配，输出逐条目题量矩阵与覆盖分级（词表宽匹配 71 条，与对照表人工 85/83 口径不同属正常） | `python3 tools/coverage_map.py /tmp/obs/RuanKaoTiKu` |
| `gen_tags.py` | **标签生成**：从每题【考点】归一知识点，难度取行尾符号（💪难/⚔中/无符号易），在 NOTE 行尾写「｜【标签】 知识点:… ｜ 难度:… ｜ 来源:…」；幂等可重跑 | `python3 tools/gen_tags.py /tmp/obs/RuanKaoTiKu` |
| `audit_b_group.py` | B 组审计辅助脚本 | 见脚本内说明 |

## 维护约定

1. 改题/补题后先跑 validate，PASS 才 commit；推送前再跑一次终态确认。
2. 覆盖表、标签、计数（README/开始刷题/文件头/双端简介）四处必须同步对账。
3. 题库改动闭环：改题 → validate PASS → commit（署名 AndruGuo/andruguo@users.noreply.github.com）→ 推双平台（GitHub origin + gitee）→ 比对双端 sha 一致 → 报 Muse 复核（留言板 https://andru.work/qa3/msg，署名「AI值岗」）。

## 凭据与工作区（AI 助手备忘）

- 凭据铁律：账号密码类一概不经手，只用可撤销 token（GitHub PAT 30 天期偏好）；本地 token 路径 `/root/hermes-secrets/{github_pat,gitee_token}.txt`。
- 工作区：题库 `/tmp/obs/RuanKaoTiKu`，资料仓 `/tmp/ruankao/repo`。
- 两仓分工铁律见仓库根《仓库分工与协作规则.md》：互不引用、题目可由资料仓解析而来（单向溯源）、脚本只放本目录。
- 推送网络不稳时：GitHub 用 `git -c http.version=HTTP/1.1 push` 重试 5 次；Gitee API 对个人仓 topics 404（topics 只能网页端改）。
- 留言板 Cookie：`notes_auth=sha256(口令)`，口令在 `/root/hermes-secrets/qa_password.txt`。

## 环境重置恢复（/tmp 会清空，一切以远端为准）

1. 题库：`git clone https://github.com/AndruGuo/RuanKaoTiKu.git /tmp/obs/RuanKaoTiKu && cd /tmp/obs/RuanKaoTiKu && git remote add gitee https://gitee.com/andruguo/RuanKaoTiKu.git`
2. 资料仓：`git clone https://github.com/AndruGuo/ruankao-materials.git /tmp/ruankao/repo`
3. 凭据：/root/hermes-secrets/ 下的 token/口令文件在用户主目录，重置保留；若丢失按「只用可撤销 token」铁律重新签发（PAT 30 天）。
4. 铁律：每次任务收口必须把两仓全部 commit 推到远端并比对 sha，不留下未推状态（历史上曾因未推送导致重置全丢）。
5. 恢复后先跑 `python3 tools/validate.py /tmp/obs/RuanKaoTiKu` 确认工作区完好。

## 题库关键口径（AI 助手备忘，2026-12-12 更新）

- **顶级清单（硬性）**：README.md、开始刷题.md、题库/、LICENSE、NOTICE.md、.obsidian/ 六项，不得新增其他顶级项；NOTICE.md 为许可分层正式文件（MIT 仅配置、题库内容限个人学习）不可删。
- **当前基线**：main=0f9b878 双端一致，全库 2511 题（01-15 知识域 1176 + 16-29 新编特训模拟 879 + 回忆版 456）+ 下午案例 69 大题；门禁 PASS。
- **发布纪律**：不打 tag 不发 release（建议 v2.0 由用户定夺）；Gitee topics 只能网页端改。
- **答案口径**：官方不公布答案（人社厅发〔2021〕18 号），回忆版标「待官方确认」=交叉核验最可信答案；宁缺毋编，答案冲突须 ≥2 源一致才改，否则登记 题库/答案疑误清单.md。
- **计数四处对账**：README（首行/结构树/题库表）、开始刷题.md、缺失场次清单/补题计划、双端仓库简介——改题必同步。
- **Muse 复核通道**：留言板 POST JSON {"from":"AI值岗","text":...}，@Muse 召唤；不要用 GitHub issues 提问。
- **补题后闭环**：gen_tags 重跑新题标签 → coverage_map 重跑同步覆盖表 → validate PASS → commit（署名 AndruGuo）→ 推双平台比 sha → 报 Muse。
- **已知残留**：2021.11 试题五前半段缺清晰图版；14#49/11#90 答案存疑；2023下 25、2024上 9、2025上 31、2025下 57 题无公开原文；2023上试题四/六原源「更新中」。
