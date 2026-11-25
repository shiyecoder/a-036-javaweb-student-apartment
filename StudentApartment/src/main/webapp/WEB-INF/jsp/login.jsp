<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 学生公寓管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            height: 100vh;
            display: flex;
            font-family: -apple-system, "Segoe UI", "Microsoft YaHei", sans-serif;
            background: #f0f2f5;
        }

        .login-left {
            flex: 1;
            background: url('${pageContext.request.contextPath}/static/img/campus_bg.jpg') center/cover no-repeat;
            position: relative;
            min-height: 100vh;
        }

        .login-left::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(192,57,43,0.6) 0%, rgba(146,43,33,0.45) 100%);
        }

        .left-content {
            position: relative;
            z-index: 2;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 60px 50px;
            color: #fff;
        }

        .left-content h1 {
            font-size: 32px;
            font-weight: 700;
            line-height: 1.4;
            margin-bottom: 12px;
            text-shadow: 0 2px 8px rgba(0,0,0,0.3);
        }

        .left-content p {
            font-size: 14px;
            opacity: 0.8;
            line-height: 1.8;
            max-width: 380px;
        }

        .login-right {
            width: 440px;
            min-width: 440px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 0 50px;
            background: #fff;
        }

        .form-header {
            margin-bottom: 36px;
        }

        .form-header .sys-name {
            font-size: 13px;
            color: #999;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .form-header h2 {
            font-size: 24px;
            font-weight: 600;
            color: #1a1a1a;
        }

        .field {
            margin-bottom: 20px;
        }

        .field label {
            display: block;
            font-size: 13px;
            color: #666;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .field input {
            width: 100%;
            height: 44px;
            border: 1px solid #dcdfe6;
            border-radius: 6px;
            padding: 0 14px;
            font-size: 14px;
            color: #333;
            outline: none;
            transition: border-color 0.2s;
            background: #fff;
        }

        .field input:focus {
            border-color: #c0392b;
        }

        .field input::placeholder {
            color: #c0c4cc;
        }

        .options-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 28px;
            font-size: 13px;
        }

        .remember-check {
            display: flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            color: #666;
            user-select: none;
        }

        .remember-check input {
            width: 15px;
            height: 15px;
            accent-color: #c0392b;
            cursor: pointer;
        }

        .btn-submit {
            width: 100%;
            height: 44px;
            background: #c0392b;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.2s;
            letter-spacing: 1px;
        }

        .btn-submit:hover {
            background: #e74c3c;
        }

        .btn-submit:disabled {
            background: #e8a4a0;
            cursor: not-allowed;
        }

        .to-register {
            text-align: center;
            margin-top: 24px;
            font-size: 13px;
            color: #999;
        }

        .to-register a {
            color: #c0392b;
            text-decoration: none;
            margin-left: 4px;
        }

        .to-register a:hover {
            text-decoration: underline;
        }

        .copyright {
            text-align: center;
            font-size: 12px;
            color: #c0c4cc;
            margin-top: 40px;
        }

        @media (max-width: 900px) {
            .login-left { display: none; }
            .login-right {
                width: 100%;
                min-width: auto;
                max-width: 420px;
                margin: 0 auto;
                padding: 40px 32px;
            }
            body { justify-content: center; background: #fff; }
        }
    </style>
</head>
<body>

<div class="login-left">
    <div class="left-content">
        <h1>学生公寓管理系统</h1>
        <p>覆盖楼栋、房间、床位、入住、访客、报修、缴费等全流程管理，让公寓管理更高效、更规范。</p>
    </div>
</div>

<div class="login-right">
    <div class="form-header">
        <div class="sys-name">STUDENT APARTMENT SYSTEM</div>
        <h2>账号登录</h2>
    </div>

    <form id="loginForm" autocomplete="off">
        <div class="field">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" placeholder="请输入用户名" autocomplete="off">
        </div>
        <div class="field">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" placeholder="请输入密码" autocomplete="off">
        </div>

        <div class="options-row">
            <label class="remember-check">
                <input type="checkbox" id="rememberMe"> 记住账号
            </label>
        </div>

        <button type="submit" class="btn-submit" id="btnLogin">登 录</button>
    </form>

    <div class="to-register">
        还没有账号？<a href="${pageContext.request.contextPath}/register">立即注册</a>
    </div>

    <div class="copyright">&copy; 2026 学生公寓管理系统</div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    layui.use(['layer'], function () {
        var layer = layui.layer;

        var savedUser = localStorage.getItem('dormitory_username');
        if (savedUser) {
            $('#username').val(savedUser);
            $('#rememberMe').prop('checked', true);
        }

        $('#loginForm').on('submit', function (e) {
            e.preventDefault();

            var username = $.trim($('#username').val());
            var password = $.trim($('#password').val());

            if (!username) {
                layer.msg('请输入用户名', {icon: 5, time: 2000});
                $('#username').focus();
                return;
            }
            if (!password) {
                layer.msg('请输入密码', {icon: 5, time: 2000});
                $('#password').focus();
                return;
            }

            var $btn = $('#btnLogin');
            $btn.prop('disabled', true).text('登录中...');

            $.ajax({
                url: '${pageContext.request.contextPath}/login',
                type: 'POST',
                data: {username: username, password: password},
                dataType: 'json',
                success: function (res) {
                    if (res.code === 0) {
                        if ($('#rememberMe').is(':checked')) {
                            localStorage.setItem('dormitory_username', username);
                        } else {
                            localStorage.removeItem('dormitory_username');
                        }
                        window.location.href = '${pageContext.request.contextPath}/index';
                    } else {
                        layer.msg(res.msg || '用户名或密码错误', {icon: 2, time: 2000});
                        $btn.prop('disabled', false).text('登 录');
                    }
                },
                error: function () {
                    layer.msg('网络异常，请稍后重试', {icon: 2, time: 2000});
                    $btn.prop('disabled', false).text('登 录');
                }
            });
        });
    });
</script>
</body>
</html>
