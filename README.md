# 签证材料整理 · Visa Filing

用于 Codex 的澳洲配偶签证材料整理插件。每次新任务先确认申请人、担保人和签证类别，再按约定整理副本，保留原件。

## 从 Plugins 安装

1. 复制当前 GitHub 仓库首页地址。私有仓库需先获得访问权，并确保本机 Git 能读取仓库。
2. 在 Codex 的 Plugins 页面选择 **Add plugin marketplace**。在 Source 填写仓库地址，Git ref 填默认分支名（通常为 `main`），Sparse paths 留空。
3. 在 **个人签证工具** 中找到 **签证材料整理**（`visa-filing`），点击 **Install**。
4. 新建对话，发送下面的试用提示。无需提供真实客户资料。

> 请用 $visa-filing:visa-intake 帮我整理签证材料。先确认案件信息，暂时不要读取文件。

插件应先询问 Applicant、Sponsor 和签证类别。正式使用时，请在确认后指定有权处理的案件文件夹。

## 整理方式

| 材料 | 文件名示例 |
| --- | --- |
| 申请人证件 | `1. Passport_15Jul26.pdf` |
| 担保人证件 | `2. AFP_03Jun26.pdf` |
| 财务关系 | `3-F. Remittance Receipts_applicant_01Jan26-30Jun26.pdf` |
| 共同生活 | `3-H. Lease Agreement_joint_01Jan26-31Dec26.pdf` |
| 相互承诺 | `3-M. Will_sponsor_03Jun26.pdf` |
| 社交活动 | `3-S. Travel Itinerary_joint_12Jul26-19Jul26.pdf` |

批量整理时，插件会指导 Codex 去重、按日期合并同组记录、核对另扫的签字页并生成文件对照表。PDF 和 OCR 操作取决于运行环境提供的工具与权限。请人工复核后再使用整理结果。

请将客户材料和整理结果存放在仓库外。插件不包含客户档案，也不代为递交签证申请。

[查看完整整理规则](plugins/visa-filing/skills/visa-intake/SKILL.md)
