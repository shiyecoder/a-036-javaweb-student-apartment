<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 学生公寓管理系统</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            height: 100vh;
            display: flex;
            font-family: -apple-system, "Segoe UI", "Microsoft YaHei", sans-serif;
            background: #f0f2f5;
        }

        .reg-left {
            flex: 1;
            background: url('${pageContext.request.contextPath}/static/img/campus_bg.jpg') center/cover no-repeat;
            position: relative;
            min-height: 100vh;
        }

        .reg-left::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(0,40,80,0.55) 0%, rgba(0,20,50,0.35) 100%);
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

        .reg-right {
            width: 480px;
            min-width: 480px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 0 44px;
            background: #fff;
            overflow-y: auto;
        }

        .form-header {
            margin-bottom: 28px;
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
            margin-bottom: 16px;
        }

        .field label {
            display: block;
            font-size: 13px;
            color: #666;
            margin-bottom: 6px;
            font-weight: 500;
        }

        .field label .req {
            color: #e34d59;
            margin-left: 2px;
        }

        .field input[type="text"],
        .field input[type="password"],
        .field input[type="email"] {
            width: 100%;
            height: 40px;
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
            border-color: #3370ff;
        }

        .field input::placeholder {
            color: #c0c4cc;
        }

        .row-2 {
            display: flex;
            gap: 14px;
        }

        .row-2 .field {
            flex: 1;
        }

        .gender-box {
            display: flex;
            align-items: center;
            height: 40px;
            gap: 24px;
            padding-left: 4px;
        }

        .gender-box label {
            display: flex;
            align-items: center;
            gap: 5px;
            cursor: pointer;
            font-size: 14px;
            color: #333;
            font-weight: 400;
            margin-bottom: 0;
        }

        .gender-box input[type="radio"] {
            width: 16px;
            height: 16px;
            accent-color: #3370ff;
            cursor: pointer;
        }

        .btn-submit {
            width: 100%;
            height: 42px;
            background: #3370ff;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.2s;
            letter-spacing: 1px;
            margin-top: 6px;
        }

        .btn-submit:hover {
            background: #245bdb;
        }

        .btn-submit:disabled {
            background: #a0bfff;
            cursor: not-allowed;
        }

        .to-login {
            text-align: center;
            margin-top: 20px;
            font-size: 13px;
            color: #999;
        }

        .to-login a {
            color: #3370ff;
            text-decoration: none;
            margin-left: 4px;
        }

        .to-login a:hover {
            text-decoration: underline;
        }

        .copyright {
            text-align: center;
            font-size: 12px;
            color: #c0c4cc;
            margin-top: 30px;
            padding-bottom: 20px;
        }

        @media (max-width: 960px) {
            .reg-left { display: none; }
            .reg-right {
                width: 100%;
                min-width: auto;
                max-width: 460px;
                margin: 0 auto;
                padding: 36px 28px;
            }
            body { justify-content: center; background: #fff; }
        }
    </style>
</head>
<body>

<div class="reg-left">
    <div class="left-content">
        <h1>学生公寓管理系统</h1>
        <p>注册学生账号后即可使用报修申请、公告查看、缴费查询等功能，开始便捷的公寓生活。</p>
    </div>
</div>

<div class="reg-right">
    <div class="form-header">
        <div class="sys-name">STUDENT APARTMENT SYSTEM</div>
        <h2>学生注册</h2>
    </div>

    <form id="registerForm" autocomplete="off">
        <div class="field">
            <label>用户名 <span class="req">*</span></label>
            <input type="text" id="username" name="username" placeholder="请设置登录用户名" maxlength="30">
        </div>

        <div class="row-2">
            <div class="field">
                <label>密码 <span class="req">*</span></label>
                <input type="password" id="password" name="password" placeholder="不少于6位" maxlength="30">
            </div>
            <div class="field">
                <label>确认密码 <span class="req">*</span></label>
                <input type="password" id="confirmPassword" placeholder="再次输入密码" maxlength="30">
            </div>
        </div>

        <div class="row-2">
            <div class="field">
                <label>真实姓名 <span class="req">*</span></label>
                <input type="text" id="realName" name="realName" placeholder="请输入真实姓名" maxlength="20">
            </div>
            <div class="field">
                <label>性别 <span class="req">*</span></label>
                <div class="gender-box">
                    <label><input type="radio" name="gender" value="男" checked> 男</label>
                    <label><input type="radio" name="gender" value="女"> 女</label>
                </div>
            </div>
        </div>

        <div class="row-2">
            <div class="field">
                <label>联系电话</label>
                <input type="text" id="phone" name="phone" placeholder="手机号码" maxlength="11">
            </div>
            <div class="field">
                <label>电子邮箱</label>
                <input type="email" id="email" name="email" placeholder="邮箱地址" maxlength="50">
            </div>
        </div>

        <button type="submit" class="btn-submit" id="btnRegister">注 册</button>
    </form>

    <div class="to-login">
        已有账号？<a href="${pageContext.request.contextPath}/">返回登录</a>
    </div>

    <div class="copyright">&copy; 2026 学生公寓管理系统</div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    layui.use(['layer'], function () {
        var layer = layui.layer;

        $('#registerForm').on('submit', function (e) {
            e.preventDefault();

            var username = $.trim($('#username').val());
            var password = $.trim($('#password').val());
            var confirmPassword = $.trim($('#confirmPassword').val());
            var realName = $.trim($('#realName').val());
            var gender = $('input[name="gender"]:checked').val();
            var phone = $.trim($('#phone').val());
            var email = $.trim($('#email').val());

            if (!username) { layer.msg('请输入用户名', {icon: 5}); $('#username').focus(); return; }
            if (username.length < 3) { layer.msg('用户名至少3个字符', {icon: 5}); $('#username').focus(); return; }
            if (!password) { layer.msg('请输入密码', {icon: 5}); $('#password').focus(); return; }
            if (password.length < 6) { layer.msg('密码至少6个字符', {icon: 5}); $('#password').focus(); return; }
            if (password !== confirmPassword) { layer.msg('两次密码不一致', {icon: 5}); $('#confirmPassword').focus(); return; }
            if (!realName) { layer.msg('请输入真实姓名', {icon: 5}); $('#realName').focus(); return; }
            if (!gender) { layer.msg('请选择性别', {icon: 5}); return; }
            if (phone && !/^1[3-9]\d{9}$/.test(phone)) { layer.msg('手机号格式不正确', {icon: 5}); $('#phone').focus(); return; }
            if (email && !/^[\w.-]+@[\w.-]+\.\w+$/.test(email)) { layer.msg('邮箱格式不正确', {icon: 5}); $('#email').focus(); return; }

            var $btn = $('#btnRegister');
            $btn.prop('disabled', true).text('注册中...');

            $.ajax({
                url: '${pageContext.request.contextPath}/register',
                type: 'POST',
                data: { username: username, password: password, realName: realName, gender: gender, phone: phone, email: email },
                dataType: 'json',
                success: function (res) {
                    if (res.code === 0) {
                        layer.msg('注册成功', {icon: 1, time: 1500});
                        setTimeout(function () {
                            window.location.href = '${pageContext.request.contextPath}/';
                        }, 1500);
                    } else {
                        layer.msg(res.msg || '注册失败', {icon: 2});
                        $btn.prop('disabled', false).text('注 册');
                    }
                },
                error: function () {
                    layer.msg('网络异常，请稍后重试', {icon: 2});
                    $btn.prop('disabled', false).text('注 册');
                }
            });
        });
    });
</script>
</body>
</html>
