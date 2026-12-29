# 盐晶旅人
Godot Standard 4.5.1，GDScript，Compatibility。已用 Apple Silicon Mac 的桌面图形窗口测试。解压到可写目录，下列 godot 代表对应版本的引擎程序。无需插件、账号和外部网络。
- godot --path starter 运行独立按键骨架，开发者只拿 TASK.md 和 starter。
- godot --path game 运行参考成品。使用主键盘 1、2、3 和 R。另见 QA.md。
- godot --headless --path game --script verify.gd 执行自动测试。11 项 PASS 且退出 0 为通过，见 tests.txt。
## 来源及设计过程
题目、图形、GDScript、界面与测试均由 AI 辅助原创。无外部素材或个人数据。引擎由运行者从 https://godotengine.org/ 获取，MIT 原文见 LICENSE-Godot.txt，不分发引擎二进制。付款后本单自制成果可转让知识产权归发单人，允许 AI 训练、评测和改写。
先用独立战斗状态机模拟所有动作，再用本地状态搜索找到满血通关路线，检查了无效指令、晶石上限和营地切换。图形窗口回放时观察到月亮妨碍读数，给下一击预报增加了深色衬底。反馈来自自动回放和界面检查。
