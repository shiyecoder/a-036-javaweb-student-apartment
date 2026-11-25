<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("loginUser") == null) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <%@ include file="/WEB-INF/jsp/common/header.jsp" %>
    <title>学生公寓管理系统</title>
    <style>
        html, body {
            height: 100%;
            overflow: hidden;
            background: #f5f5f5;
        }

        .layout-wrapper {
            display: flex;
            height: 100vh;
            width: 100%;
        }

        .sidebar {
            width: 220px;
            min-width: 220px;
            height: 100vh;
            background: #f8f9fa;
            display: flex;
            flex-direction: column;
            transition: all 0.3s ease;
            z-index: 100;
            overflow: hidden;
            border-right: 1px solid #e0e0e0;
        }

        .sidebar.collapsed {
            width: 0;
            min-width: 0;
            padding: 0;
        }

        .sidebar-brand {
            height: 60px;
            display: flex;
            align-items: center;
            padding: 0 16px;
            background: #f0f0f0;
            flex-shrink: 0;
            border-bottom: 1px solid #e0e0e0;
        }

        .sidebar-brand .brand-icon {
            width: 36px;
            height: 36px;
            background: linear-gradient(135deg, #c0392b, #922b21);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .sidebar-brand .brand-icon i {
            color: #fff;
            font-size: 17px;
        }

        .sidebar-brand .brand-text {
            color: #2c3e50;
            font-size: 15px;
            font-weight: 600;
            margin-left: 12px;
            white-space: nowrap;
            letter-spacing: 1px;
        }

        .sidebar-menu-wrap {
            flex: 1;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 8px 0;
        }

        .sidebar-menu-wrap::-webkit-scrollbar {
            width: 4px;
        }

        .sidebar-menu-wrap::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, 0.15);
            border-radius: 2px;
        }

        /* ==================== 菜单样式 ==================== */
        .side-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .side-menu > li > a {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: #495057;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.25s ease;
            cursor: pointer;
        }

        .side-menu > li > a:hover {
            background: #fef2f2;
            color: #c0392b;
        }

        .side-menu > li > a i.menu-icon {
            width: 20px;
            text-align: center;
            margin-right: 10px;
            font-size: 15px;
        }

        .side-menu > li > a span {
            flex: 1;
            white-space: nowrap;
        }

        .side-menu > li > a .arrow {
            font-size: 12px;
            transition: transform 0.3s ease;
            color: #adb5bd;
        }

        .side-menu > li.open > a .arrow {
            transform: rotate(90deg);
        }

        .side-menu > li.open > a {
            color: #c0392b;
            background: #fef2f2;
        }

        .side-menu > li.active-parent > a {
            color: #c0392b;
        }

        .submenu {
            list-style: none;
            padding: 0;
            margin: 0;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.35s ease;
            background: #f0f0f0;
        }

        .side-menu > li.open > .submenu {
            max-height: 600px;
        }

        .submenu li a {
            display: flex;
            align-items: center;
            padding: 10px 20px 10px 50px;
            color: #6c757d;
            text-decoration: none;
            font-size: 13px;
            transition: all 0.2s ease;
            cursor: pointer;
        }

        .submenu li a:hover {
            color: #c0392b;
            background: #fef2f2;
        }

        .submenu li a i {
            width: 16px;
            text-align: center;
            margin-right: 8px;
            font-size: 12px;
        }

        .submenu li.active a {
            color: #fff;
            background: #c0392b;
        }

        .side-menu > li.active-leaf > a {
            color: #fff;
            background: #c0392b;
        }

        /* ==================== 右侧内容区域 ==================== */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
            height: 100vh;
        }

        .top-header {
            height: 60px;
            background: linear-gradient(135deg, #c0392b 0%, #e74c3c 100%);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            flex-shrink: 0;
            box-shadow: 0 2px 8px rgba(192, 57, 43, 0.15);
        }

        .header-left {
            display: flex;
            align-items: center;
        }

        .sidebar-toggle {
            width: 36px;
            height: 36px;
            border: none;
            background: transparent;
            border-radius: 6px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            color: rgba(255, 255, 255, 0.9);
            font-size: 18px;
            transition: all 0.2s;
        }

        .sidebar-toggle:hover {
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
        }

        .breadcrumb-text {
            font-size: 15px;
            font-weight: 600;
            color: #fff;
            margin-left: 14px;
        }

        .header-right {
            display: flex;
            align-items: center;
        }

        /* ==================== 用户下拉菜单 ==================== */
        .user-dropdown {
            position: relative;
        }

        .user-dropdown-toggle {
            display: flex;
            align-items: center;
            padding: 5px 10px;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.2s;
            border: none;
            background: transparent;
        }

        .user-dropdown-toggle:hover {
            background: rgba(255, 255, 255, 0.15);
        }

        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e8e8e8;
        }

        .user-name {
            margin-left: 8px;
            font-size: 13px;
            color: #fff;
            font-weight: 500;
            max-width: 90px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .user-dropdown-toggle .fa-caret-down {
            font-size: 12px;
            color: rgba(255, 255, 255, 0.6);
            margin-left: 6px;
        }

        .user-dropdown-menu {
            display: none;
            position: absolute;
            right: 0;
            top: 100%;
            margin-top: 6px;
            background: #fff;
            border-radius: 6px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.12);
            border: 1px solid #e8e8e8;
            min-width: 160px;
            z-index: 9999;
            overflow: hidden;
        }

        .user-dropdown-menu.show {
            display: block;
        }

        .user-dropdown-menu a {
            display: flex;
            align-items: center;
            padding: 10px 16px;
            font-size: 13px;
            color: #595959;
            text-decoration: none;
            transition: background 0.15s;
        }

        .user-dropdown-menu a:hover {
            background: #fef2f2;
            color: #c0392b;
        }

        .user-dropdown-menu a i {
            width: 18px;
            text-align: center;
            margin-right: 10px;
            font-size: 14px;
        }

        .user-dropdown-menu .divider {
            height: 1px;
            background: #f0f0f0;
            margin: 0;
        }

        .user-dropdown-menu a.logout-link {
            color: #f5222d;
        }

        .user-dropdown-menu a.logout-link:hover {
            background: #fff1f0;
            color: #cf1322;
        }

        /* ==================== 主内容iframe ==================== */
        .main-content {
            flex: 1;
            padding: 0;
            overflow: hidden;
        }

        .main-content iframe {
            width: 100%;
            height: 100%;
            border: none;
            display: block;
        }

        /* ==================== 修改密码弹窗 ==================== */
        .pwd-modal-mask {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.45);
            z-index: 10000;
            align-items: center;
            justify-content: center;
        }

        .pwd-modal-mask.show {
            display: flex;
        }

        .pwd-modal {
            background: #fff;
            border-radius: 8px;
            width: 420px;
            box-shadow: 0 8px 40px rgba(0, 0, 0, 0.2);
            animation: modalIn 0.25s ease-out;
        }

        @keyframes modalIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .pwd-modal-header {
            padding: 16px 24px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .pwd-modal-header h4 {
            margin: 0;
            font-size: 16px;
            font-weight: 600;
            color: #262626;
        }

        .pwd-modal-close {
            background: none;
            border: none;
            font-size: 18px;
            color: #bfbfbf;
            cursor: pointer;
            padding: 0;
            line-height: 1;
        }

        .pwd-modal-close:hover {
            color: #595959;
        }

        .pwd-modal-body {
            padding: 24px;
        }

        .pwd-modal-body .form-group {
            margin-bottom: 18px;
        }

        .pwd-modal-body .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #595959;
            margin-bottom: 6px;
        }

        .pwd-modal-body .form-control {
            height: 38px;
            border-radius: 6px;
            border: 1px solid #d9d9d9;
            font-size: 14px;
            box-shadow: none;
        }

        .pwd-modal-body .form-control:focus {
            border-color: #c0392b;
            box-shadow: 0 0 0 2px rgba(192, 57, 43, 0.15);
        }

        .pwd-modal-footer {
            padding: 12px 24px 20px;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-pwd-cancel {
            padding: 6px 20px;
            border: 1px solid #d9d9d9;
            background: #fff;
            border-radius: 6px;
            font-size: 14px;
            color: #595959;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-pwd-cancel:hover {
            border-color: #c0392b;
            color: #c0392b;
        }

        .btn-pwd-submit {
            padding: 6px 20px;
            border: none;
            background: #c0392b;
            border-radius: 6px;
            font-size: 14px;
            color: #fff;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-pwd-submit:hover {
            background: #e74c3c;
        }

        .btn-pwd-submit:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
    </style>
</head>
<body>

<div class="layout-wrapper">
    <!-- ==================== 左侧导航栏 ==================== -->
    <div class="sidebar" id="sidebar">
        <div class="sidebar-brand">
            <div class="brand-icon">
                <i class="fa fa-building"></i>
            </div>
            <span class="brand-text">学生公寓管理系统</span>
        </div>

        <div class="sidebar-menu-wrap">
            <ul class="side-menu" id="sideMenu"></ul>
        </div>
    </div>

    <!-- ==================== 右侧主体区域 ==================== -->
    <div class="main-wrapper">
        <div class="top-header">
            <div class="header-left">
                <button class="sidebar-toggle" id="sidebarToggle" title="展开/收起侧边栏">
                    <i class="fa fa-bars"></i>
                </button>
                <span class="breadcrumb-text" id="breadcrumbText">首页</span>
            </div>

            <div class="header-right">
                <div class="user-dropdown" id="userDropdown">
                    <button class="user-dropdown-toggle" id="userDropdownToggle">
                        <c:choose>
                            <c:when test="${not empty sessionScope.loginUser.avatar}">
                                <img src="${pageContext.request.contextPath}/file/preview?path=${sessionScope.loginUser.avatar}"
                                     alt="头像" class="user-avatar" id="headerAvatar">
                            </c:when>
                            <c:otherwise>
                                <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40'%3E%3Crect fill='%231890ff' width='40' height='40' rx='20'/%3E%3Ctext x='50%25' y='55%25' text-anchor='middle' dy='.1em' fill='white' font-size='18' font-family='Arial'%3E${sessionScope.loginUser.username.substring(0,1)}%3C/text%3E%3C/svg%3E"
                                     alt="头像" class="user-avatar" id="headerAvatar">
                            </c:otherwise>
                        </c:choose>
                        <span class="user-name">${sessionScope.loginUser.realName != null ? sessionScope.loginUser.realName : sessionScope.loginUser.username}</span>
                        <i class="fa fa-caret-down"></i>
                    </button>
                    <div class="user-dropdown-menu" id="userDropdownMenu">
                        <a href="javascript:;" onclick="openProfile()">
                            <i class="fa fa-user-circle-o"></i>
                            <span>个人中心</span>
                        </a>
                        <a href="javascript:;" onclick="openPasswordModal()">
                            <i class="fa fa-key"></i>
                            <span>修改密码</span>
                        </a>
                        <div class="divider"></div>
                        <a href="${pageContext.request.contextPath}/logout" class="logout-link">
                            <i class="fa fa-sign-out"></i>
                            <span>退出登录</span>
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <div class="main-content">
            <iframe id="mainFrame" src="${pageContext.request.contextPath}/dashboard/page" frameborder="0"></iframe>
        </div>
    </div>
</div>

<!-- ==================== 修改密码弹窗 ==================== -->
<div class="pwd-modal-mask" id="pwdModalMask">
    <div class="pwd-modal">
        <div class="pwd-modal-header">
            <h4><i class="fa fa-key" style="margin-right:8px;color:#c0392b;"></i>修改密码</h4>
            <button class="pwd-modal-close" onclick="closePasswordModal()">&times;</button>
        </div>
        <form id="pwdForm" autocomplete="off">
            <div class="pwd-modal-body">
                <div class="form-group">
                    <label>旧密码</label>
                    <input type="password" class="form-control" id="oldPassword" name="oldPassword" placeholder="请输入旧密码">
                </div>
                <div class="form-group">
                    <label>新密码</label>
                    <input type="password" class="form-control" id="newPassword" name="newPassword" placeholder="请输入新密码">
                </div>
                <div class="form-group" style="margin-bottom:0;">
                    <label>确认新密码</label>
                    <input type="password" class="form-control" id="confirmNewPassword" placeholder="请再次输入新密码">
                </div>
            </div>
            <div class="pwd-modal-footer">
                <button type="button" class="btn-pwd-cancel" onclick="closePasswordModal()">取 消</button>
                <button type="submit" class="btn-pwd-submit" id="btnPwdSubmit">确 认</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/echarts/5.4.3/echarts.min.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';

    function formatDate(dateStr) {
        if (!dateStr) return '';
        var date = new Date(dateStr);
        if (isNaN(date.getTime())) return dateStr;
        var year = date.getFullYear();
        var month = ('0' + (date.getMonth() + 1)).slice(-2);
        var day = ('0' + date.getDate()).slice(-2);
        var hours = ('0' + date.getHours()).slice(-2);
        var minutes = ('0' + date.getMinutes()).slice(-2);
        var seconds = ('0' + date.getSeconds()).slice(-2);
        return year + '-' + month + '-' + day + ' ' + hours + ':' + minutes + ':' + seconds;
    }

    function loadPage(url) {
        if (url) {
            $('#mainFrame').attr('src', ctx + url);
        }
    }

    function openProfile() {
        loadPage('/profile/page');
        $('#userDropdownMenu').removeClass('show');
        $('#breadcrumbText').text('个人中心');
    }

    function openPasswordModal() {
        $('#userDropdownMenu').removeClass('show');
        $('#pwdForm')[0].reset();
        $('#pwdModalMask').addClass('show');
    }

    function closePasswordModal() {
        $('#pwdModalMask').removeClass('show');
        $('#pwdForm')[0].reset();
    }

    layui.use(['layer'], function () {
        var layer = layui.layer;

        /* ========== 加载菜单 ========== */
        $.get(ctx + '/menu/treeByRole', function (res) {
            if (res.code === 0) {
                renderMenu(res.data);
            }
        });

        function renderMenu(menus) {
            var html = '';
            for (var i = 0; i < menus.length; i++) {
                var menu = menus[i];

                if (menu.menuName === '菜单管理') continue;

                if (menu.children && menu.children.length > 0) {
                    var visibleChildren = [];
                    for (var j = 0; j < menu.children.length; j++) {
                        var child = menu.children[j];
                        if (child.menuName === '菜单管理') continue;
                        visibleChildren.push(child);
                    }

                    if (visibleChildren.length === 0) continue;

                    html += '<li>';
                    html += '<a href="javascript:;">';
                    html += '<i class="' + (menu.icon || 'fa fa-folder-o') + ' menu-icon"></i>';
                    html += '<span>' + menu.menuName + '</span>';
                    html += '<i class="fa fa-angle-right arrow"></i>';
                    html += '</a>';
                    html += '<ul class="submenu">';

                    for (var k = 0; k < visibleChildren.length; k++) {
                        var c = visibleChildren[k];
                        html += '<li>';
                        html += '<a href="javascript:;" data-url="' + (c.url || '') + '" data-name="' + c.menuName + '">';
                        html += '<i class="' + (c.icon || 'fa fa-circle-o') + '"></i>';
                        html += '<span>' + c.menuName + '</span>';
                        html += '</a>';
                        html += '</li>';
                    }

                    html += '</ul>';
                    html += '</li>';
                } else if (menu.url) {
                    html += '<li>';
                    html += '<a href="javascript:;" data-url="' + menu.url + '" data-name="' + menu.menuName + '">';
                    html += '<i class="' + (menu.icon || 'fa fa-circle-o') + ' menu-icon"></i>';
                    html += '<span>' + menu.menuName + '</span>';
                    html += '</a>';
                    html += '</li>';
                }
            }
            $('#sideMenu').html(html);
            bindMenuEvents();
        }

        function bindMenuEvents() {
            $('.side-menu > li > a').on('click', function () {
                var $li = $(this).parent();
                var url = $(this).data('url');
                var name = $(this).data('name');

                if ($li.find('.submenu').length > 0) {
                    $li.siblings('.open').removeClass('open');
                    $li.toggleClass('open');
                } else if (url) {
                    loadPage(url);
                    $('.side-menu > li').removeClass('active-leaf');
                    $('.submenu li').removeClass('active');
                    $li.addClass('active-leaf');
                    if (name) $('#breadcrumbText').text(name);
                }
            });

            $('.submenu li a').on('click', function (e) {
                e.stopPropagation();
                var url = $(this).data('url');
                var name = $(this).data('name');
                if (url) {
                    loadPage(url);
                }
                $('.submenu li').removeClass('active');
                $('.side-menu > li').removeClass('active-leaf');
                $(this).parent('li').addClass('active');
                if (name) $('#breadcrumbText').text(name);
            });
        }

        /* ========== 侧边栏折叠 ========== */
        $('#sidebarToggle').on('click', function () {
            $('#sidebar').toggleClass('collapsed');
        });

        /* ========== 用户下拉菜单 ========== */
        $('#userDropdownToggle').on('click', function (e) {
            e.stopPropagation();
            $('#userDropdownMenu').toggleClass('show');
        });

        $(document).on('click', function () {
            $('#userDropdownMenu').removeClass('show');
        });

        /* ========== 修改密码表单提交 ========== */
        $('#pwdForm').on('submit', function (e) {
            e.preventDefault();

            var oldPassword = $.trim($('#oldPassword').val());
            var newPassword = $.trim($('#newPassword').val());
            var confirmNewPassword = $.trim($('#confirmNewPassword').val());

            if (!oldPassword) {
                layer.msg('请输入旧密码', {icon: 5, time: 2000});
                return;
            }
            if (!newPassword) {
                layer.msg('请输入新密码', {icon: 5, time: 2000});
                return;
            }
            if (newPassword.length < 6) {
                layer.msg('新密码至少6个字符', {icon: 5, time: 2000});
                return;
            }
            if (newPassword !== confirmNewPassword) {
                layer.msg('两次输入的新密码不一致', {icon: 5, time: 2000});
                return;
            }

            var $btn = $('#btnPwdSubmit');
            $btn.prop('disabled', true).text('提交中...');

            $.ajax({
                url: ctx + '/profile/updatePassword',
                type: 'POST',
                data: { oldPassword: oldPassword, newPassword: newPassword },
                dataType: 'json',
                success: function (res) {
                    if (res.code === 0) {
                        layer.msg('密码修改成功', {icon: 1, time: 2000});
                        closePasswordModal();
                    } else {
                        layer.msg(res.msg || '密码修改失败', {icon: 2, time: 2000});
                    }
                    $btn.prop('disabled', false).text('确 认');
                },
                error: function () {
                    layer.msg('网络异常，请稍后重试', {icon: 2, time: 2000});
                    $btn.prop('disabled', false).text('确 认');
                }
            });
        });

        /* ========== ESC关闭弹窗 ========== */
        $(document).on('keydown', function (e) {
            if (e.keyCode === 27) {
                closePasswordModal();
            }
        });

        /* ========== 点击遮罩层关闭弹窗 ========== */
        $('#pwdModalMask').on('click', function (e) {
            if (e.target === this) {
                closePasswordModal();
            }
        });
    });
</script>
</body>
</html>
