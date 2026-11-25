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
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生公寓服务平台</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body { height: 100%; overflow: hidden; background: #f0f2f5; font-family: 'Microsoft YaHei', 'Segoe UI', sans-serif; }

        .stu-layout { display: flex; flex-direction: column; height: 100vh; }

        .stu-header {
            height: 56px;
            background: linear-gradient(135deg, #922b21 0%, #c0392b 100%);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 24px;
            flex-shrink: 0;
            box-shadow: 0 2px 8px rgba(192,57,43,0.2);
            z-index: 100;
        }

        .stu-header .brand {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .stu-header .brand .brand-icon {
            width: 32px; height: 32px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
        }
        .stu-header .brand .brand-icon i { color: #fff; font-size: 16px; }
        .stu-header .brand-text { color: #fff; font-size: 16px; font-weight: 600; letter-spacing: 1px; }

        .stu-nav {
            display: flex;
            align-items: center;
            gap: 4px;
            margin-left: 40px;
        }
        .stu-nav a {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 8px 18px;
            color: rgba(255,255,255,0.7);
            text-decoration: none;
            font-size: 14px;
            border-radius: 6px;
            transition: all 0.2s;
            white-space: nowrap;
        }
        .stu-nav a:hover { color: #fff; background: rgba(255,255,255,0.1); }
        .stu-nav a.active { color: #fff; background: rgba(255, 255, 255, 0.2); }
        .stu-nav a i { font-size: 15px; }

        .stu-header-right { display: flex; align-items: center; gap: 12px; }

        .stu-user-btn {
            display: flex; align-items: center; gap: 8px;
            padding: 4px 10px;
            border-radius: 20px;
            cursor: pointer;
            border: none;
            background: rgba(255,255,255,0.1);
            transition: background 0.2s;
            position: relative;
        }
        .stu-user-btn:hover { background: rgba(255,255,255,0.2); }
        .stu-user-btn .stu-avatar {
            width: 28px; height: 28px; border-radius: 50%; object-fit: cover;
            border: 2px solid rgba(255,255,255,0.3);
        }
        .stu-user-btn .stu-uname { color: #fff; font-size: 13px; max-width: 80px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
        .stu-user-btn .fa-caret-down { color: rgba(255,255,255,0.5); font-size: 12px; }

        .stu-dropdown {
            display: none;
            position: absolute;
            right: 0; top: 100%;
            margin-top: 8px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 6px 24px rgba(0,0,0,0.12);
            border: 1px solid #e8e8e8;
            min-width: 150px;
            z-index: 9999;
            overflow: hidden;
        }
        .stu-dropdown.show { display: block; }
        .stu-dropdown a {
            display: flex; align-items: center; gap: 8px;
            padding: 10px 16px;
            font-size: 13px; color: #595959;
            text-decoration: none;
            transition: background 0.15s;
        }
        .stu-dropdown a:hover { background: #fef2f2; color: #c0392b; }
        .stu-dropdown a i { width: 16px; text-align: center; font-size: 14px; }
        .stu-dropdown .divider { height: 1px; background: #f0f0f0; }
        .stu-dropdown a.logout-link { color: #f5222d; }
        .stu-dropdown a.logout-link:hover { background: #fff1f0; color: #cf1322; }

        .stu-content { flex: 1; overflow: hidden; }
        .stu-content iframe { width: 100%; height: 100%; border: none; display: block; }

        .pwd-modal-mask {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.45); z-index: 10000; align-items: center; justify-content: center;
        }
        .pwd-modal-mask.show { display: flex; }
        .pwd-modal {
            background: #fff; border-radius: 8px; width: 420px;
            box-shadow: 0 8px 40px rgba(0,0,0,0.2);
            animation: modalIn 0.25s ease-out;
        }
        @keyframes modalIn { from { opacity: 0; transform: translateY(-20px); } to { opacity: 1; transform: translateY(0); } }
        .pwd-modal-header {
            padding: 16px 24px; border-bottom: 1px solid #f0f0f0;
            display: flex; align-items: center; justify-content: space-between;
        }
        .pwd-modal-header h4 { margin: 0; font-size: 16px; font-weight: 600; color: #262626; }
        .pwd-modal-close { background: none; border: none; font-size: 18px; color: #bfbfbf; cursor: pointer; padding: 0; line-height: 1; }
        .pwd-modal-close:hover { color: #595959; }
        .pwd-modal-body { padding: 24px; }
        .pwd-modal-body .form-group { margin-bottom: 18px; }
        .pwd-modal-body .form-group label { display: block; font-size: 13px; font-weight: 600; color: #595959; margin-bottom: 6px; }
        .pwd-modal-body .form-control { height: 38px; border-radius: 6px; border: 1px solid #d9d9d9; font-size: 14px; box-shadow: none; }
        .pwd-modal-body .form-control:focus { border-color: #c0392b; box-shadow: 0 0 0 2px rgba(192,57,43,0.15); }
        .pwd-modal-footer { padding: 12px 24px 20px; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-pwd-cancel { padding: 6px 20px; border: 1px solid #d9d9d9; background: #fff; border-radius: 6px; font-size: 14px; color: #595959; cursor: pointer; }
        .btn-pwd-cancel:hover { border-color: #c0392b; color: #c0392b; }
        .btn-pwd-submit { padding: 6px 20px; border: none; background: #c0392b; border-radius: 6px; font-size: 14px; color: #fff; cursor: pointer; }
        .btn-pwd-submit:hover { background: #e74c3c; }
        .btn-pwd-submit:disabled { opacity: 0.6; cursor: not-allowed; }
    </style>
</head>
<body>

<div class="stu-layout">
    <div class="stu-header">
        <div style="display:flex;align-items:center;">
            <div class="brand">
                <div class="brand-icon"><i class="fa fa-building"></i></div>
                <span class="brand-text">学生公寓服务平台</span>
            </div>
            <div class="stu-nav" id="stuNav">
                <a href="javascript:;" class="active" data-url="/dashboard/page" data-name="首页">
                    <i class="fa fa-home"></i><span>首页</span>
                </a>
                <a href="javascript:;" data-url="/checkin/page" data-name="我的住宿">
                    <i class="fa fa-bed"></i><span>我的住宿</span>
                </a>
                <a href="javascript:;" data-url="/repair/page" data-name="我的报修">
                    <i class="fa fa-wrench"></i><span>我的报修</span>
                </a>
                <a href="javascript:;" data-url="/notice/page" data-name="公告通知">
                    <i class="fa fa-bullhorn"></i><span>公告通知</span>
                </a>
                <a href="javascript:;" data-url="/fee/page" data-name="费用查询">
                    <i class="fa fa-rmb"></i><span>费用查询</span>
                </a>
                <a href="javascript:;" data-url="/profile/page" data-name="个人中心">
                    <i class="fa fa-user"></i><span>个人中心</span>
                </a>
            </div>
        </div>

        <div class="stu-header-right">
            <div style="position:relative;">
                <button class="stu-user-btn" id="userDropdownToggle">
                    <c:choose>
                        <c:when test="${not empty sessionScope.loginUser.avatar}">
                            <img src="${pageContext.request.contextPath}/file/preview?path=${sessionScope.loginUser.avatar}" alt="" class="stu-avatar" id="headerAvatar">
                        </c:when>
                        <c:otherwise>
                            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40'%3E%3Crect fill='%231890ff' width='40' height='40' rx='20'/%3E%3Ctext x='50%25' y='55%25' text-anchor='middle' dy='.1em' fill='white' font-size='18' font-family='Arial'%3E${sessionScope.loginUser.username.substring(0,1)}%3C/text%3E%3C/svg%3E" alt="" class="stu-avatar" id="headerAvatar">
                        </c:otherwise>
                    </c:choose>
                    <span class="stu-uname">${sessionScope.loginUser.realName != null ? sessionScope.loginUser.realName : sessionScope.loginUser.username}</span>
                    <i class="fa fa-caret-down"></i>
                </button>
                <div class="stu-dropdown" id="userDropdownMenu">
                    <a href="javascript:;" onclick="navTo('/profile/page','个人中心')"><i class="fa fa-user-circle-o"></i>个人中心</a>
                    <a href="javascript:;" onclick="openPasswordModal()"><i class="fa fa-key"></i>修改密码</a>
                    <div class="divider"></div>
                    <a href="${pageContext.request.contextPath}/logout" class="logout-link"><i class="fa fa-sign-out"></i>退出登录</a>
                </div>
            </div>
        </div>
    </div>

    <div class="stu-content">
        <iframe id="mainFrame" src="${pageContext.request.contextPath}/dashboard/page" frameborder="0"></iframe>
    </div>
</div>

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
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';

    function navTo(url, name) {
        $('#mainFrame').attr('src', ctx + url);
        $('#userDropdownMenu').removeClass('show');
        $('#stuNav a').removeClass('active');
        $('#stuNav a').each(function() {
            if ($(this).data('url') === url) $(this).addClass('active');
        });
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

    $(function() {
        $('#stuNav a').on('click', function() {
            var url = $(this).data('url');
            var name = $(this).data('name');
            if (url) {
                $('#stuNav a').removeClass('active');
                $(this).addClass('active');
                $('#mainFrame').attr('src', ctx + url);
            }
        });

        $('#userDropdownToggle').on('click', function(e) {
            e.stopPropagation();
            $('#userDropdownMenu').toggleClass('show');
        });
        $(document).on('click', function() { $('#userDropdownMenu').removeClass('show'); });

        layui.use(['layer'], function() {
            var layer = layui.layer;

            $('#pwdForm').on('submit', function(e) {
                e.preventDefault();
                var oldPassword = $.trim($('#oldPassword').val());
                var newPassword = $.trim($('#newPassword').val());
                var confirmNewPassword = $.trim($('#confirmNewPassword').val());
                if (!oldPassword) { layer.msg('请输入旧密码', {icon: 5, time: 2000}); return; }
                if (!newPassword) { layer.msg('请输入新密码', {icon: 5, time: 2000}); return; }
                if (newPassword.length < 6) { layer.msg('新密码至少6个字符', {icon: 5, time: 2000}); return; }
                if (newPassword !== confirmNewPassword) { layer.msg('两次输入的新密码不一致', {icon: 5, time: 2000}); return; }

                var $btn = $('#btnPwdSubmit');
                $btn.prop('disabled', true).text('提交中...');
                $.ajax({
                    url: ctx + '/profile/updatePassword',
                    type: 'POST',
                    data: { oldPassword: oldPassword, newPassword: newPassword },
                    dataType: 'json',
                    success: function(res) {
                        if (res.code === 0) { layer.msg('密码修改成功', {icon: 1, time: 2000}); closePasswordModal(); }
                        else { layer.msg(res.msg || '密码修改失败', {icon: 2, time: 2000}); }
                        $btn.prop('disabled', false).text('确 认');
                    },
                    error: function() { layer.msg('网络异常', {icon: 2, time: 2000}); $btn.prop('disabled', false).text('确 认'); }
                });
            });
        });

        $(document).on('keydown', function(e) { if (e.keyCode === 27) closePasswordModal(); });
        $('#pwdModalMask').on('click', function(e) { if (e.target === this) closePasswordModal(); });
    });
</script>
</body>
</html>
