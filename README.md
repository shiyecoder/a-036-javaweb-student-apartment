# 基于JavaWeb的学生公寓管理系统的设计与实现

**项目编号** `A-036`  
**技术栈** Java

需要源码、SQL 或配套资料，请通过[领取说明](https://github.com/shiyecoder/project-showcase/blob/main/GET-PROJECT.md)里的微信或抖音联系，发送「领取项目 A-036，基于JavaWeb的学生公寓管理系统的设计与实现」。具体材料以回复为准。

## 项目简介

本系统是基于SSM（Spring + SpringMVC + MyBatis）框架开发的学生公寓管理系统，采用B/S架构，后端使用Java语言，前端使用JSP技术，数据库使用MySQL。系统面向高校学生公寓管理场景，实现公寓管理的全流程数字化。

高校学生公寓管理是高校后勤管理工作的重要组成部分，直接关系到学生的日常生活质量与校园安全稳定。

#### 适用角色

- 编辑（浅蓝色 #e6f7ff/#1890ff）：弹出 580×420px 编辑弹窗。
- 分配菜单（浅绿色 #f6ffed/#52c41a，钥匙图标）：弹出 500×550px 的菜单分配弹窗（role/assignMenu.jsp），以树形结构展示系统菜单，勾选分配给该角色的菜单权限。
- 本系统在多个业务模块中实现了数据隔离——管理员可以查看所有数据，而学生只能查看与自己相关的记录。该机制通过在Controller层的list()方法中检测用户角色并动态注入查询条件来实现。

#### 核心功能

**管理员（admin）**

拥有系统所有功能的管理权限。可进行系统管理、用户管理、角色管理、菜单管理等。

可管理学生入住、退宿、访客登记、报修处理等。

可提交报修申请、查看公告等。

**登录注册模块**

用户登录（支持不同角色登录）。登录页面样式优化（专业商业化风格）。

**首页仪表盘（Dashboard）**

公寓楼栋入住率统计（柱状图）。各楼栋学生人数统计（柱状图）。

新增楼栋（楼栋名称、楼栋编号、楼层数、性别限制、描述、图片上传）。

**房间管理**

新增房间（所属楼栋、房间号、房间类型、床位数、房间状态）。搜索查询（按楼栋、房间号、状态等条件）。

新增床位（所属房间、床位号、床位状态）。

**学生入住管理**

新增入住登记（选择学生、选择床位、入住时间）。办理退宿（退宿时间、退宿原因）。

新增访客登记（访客姓名、身份证号、来访事由、被访学生、来访时间）。

**报修管理**

新增报修申请（报修类型、报修描述、图片上传、所属房间）。报修处理（处理人、处理结果、处理时间）。报修状态跟踪（待处理/处理中/已完成）。

新增公告（标题、内容、发布范围）。

新增缴费记录（学生、缴费类型、金额、缴费时间）。

**菜单管理**

菜单根据角色权限动态加载。隐藏菜单管理和分配菜单中的菜单管理选项。

上传头像（上传后同步在右上角显示）。

报修管理页面（repair/list.jsp）用于管理学生的报修申请。该页面根据角色区分：管理员显示"报修管理"，学生显示"我的报修"。

学生门户主框架页面（index_student.jsp）采用与管理后台完全不同的顶部导航栏 + 内容区域两段式布局，无左侧导航栏。

学生仪表盘页面（dashboard_student.jsp）是学生登录后的默认首页，以简洁、友好的方式展示学生关注的核心信息。

#### 系统设计

- **数据存储层（Database Layer）**　使用MySQL 8.0关系型数据库，通过Druid高性能连接池管理数据库连接。

Druid还内置了防SQL注入的WallFilter和连接健康检查功能，提升了系统的安全性和稳定性。

## 界面截图

[![演示视频 00:18](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/01.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/01.jpg)
[![演示视频 00:31](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/02.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/02.jpg)

[![演示视频 00:54](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/03.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/03.jpg)
[![演示视频 01:23](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/04.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/04.jpg)

[![演示视频 01:54](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/05.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/05.jpg)
[![演示视频 02:17](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/06.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/06.jpg)

[![项目界面 7](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/07.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/07.jpg)
[![项目界面 8](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/08.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/08.jpg)

[![项目界面 9](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/09.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/09.jpg)
[![项目界面 10](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/10.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/965c34cdbc9e1cb0724103329bc70dbc7bf74ff9/assets/project-details/a-036/10.jpg)

图片来自项目原始截图、演示视频截帧。

### 演示视频

原项目包含演示视频。联系时发送「领取项目 A-036」，可一并询问对应视频。

[返回项目总目录](https://github.com/shiyecoder/project-showcase)
