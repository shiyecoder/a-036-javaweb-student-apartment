<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户表单</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
            background: #fff;
            margin: 0;
            padding: 25px 30px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            font-size: 13px;
            font-weight: 600;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }
        .form-group label .required {
            color: #f5222d;
            margin-right: 4px;
        }
        .form-control {
            height: 34px;
            font-size: 13px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
        }
        .form-control:focus {
            border-color: #1890ff;
            box-shadow: 0 0 0 2px rgba(24,144,255,0.15);
        }
        select.form-control {
            width: 180px;
        }
        .radio-group label {
            font-weight: 400;
            margin-right: 20px;
            cursor: pointer;
        }
        .radio-group input[type="radio"] {
            margin-right: 4px;
        }
        .btn-submit {
            background: #1890ff;
            border-color: #1890ff;
            color: #fff;
            border-radius: 4px;
            font-size: 14px;
            padding: 8px 30px;
        }
        .btn-submit:hover, .btn-submit:focus {
            background: #40a9ff;
            border-color: #40a9ff;
            color: #fff;
        }
        .btn-cancel {
            background: #fff;
            border: 1px solid #d9d9d9;
            color: #666;
            border-radius: 4px;
            font-size: 14px;
            padding: 8px 30px;
        }
        .btn-cancel:hover { background: #f5f5f5; }
        .form-footer {
            text-align: center;
            margin-top: 25px;
            padding-top: 15px;
            border-top: 1px solid #f0f0f0;
        }
    </style>
</head>
<body>

<form id="dataForm">
    <input type="hidden" name="id" id="dataId" value="${user.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>用户名</label>
                <input type="text" class="form-control" name="username" id="username" placeholder="请输入用户名" maxlength="50"
                       <c:if test="${user != null}">value="${user.username}" readonly style="background:#f5f5f5;"</c:if>>
            </div>
        </div>
        <div class="col-md-6" id="pwdGroup">
            <div class="form-group">
                <label><span class="required">*</span>密码</label>
                <input type="password" class="form-control" name="password" id="password" placeholder="请输入密码" maxlength="50">
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>真实姓名</label>
                <input type="text" class="form-control" name="realName" id="realName" placeholder="请输入真实姓名" maxlength="50"
                       <c:if test="${user != null}">value="${user.realName}"</c:if>>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>性别</label>
                <div class="radio-group" style="padding-top:6px;">
                    <label><input type="radio" name="gender" value="男" <c:if test="${user == null || user.gender == '男'}">checked</c:if>> 男</label>
                    <label><input type="radio" name="gender" value="女" <c:if test="${user != null && user.gender == '女'}">checked</c:if>> 女</label>
                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label>手机号</label>
                <input type="text" class="form-control" name="phone" id="phone" placeholder="请输入手机号" maxlength="11"
                       <c:if test="${user != null}">value="${user.phone}"</c:if>>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>邮箱</label>
                <input type="text" class="form-control" name="email" id="email" placeholder="请输入邮箱" maxlength="100"
                       <c:if test="${user != null}">value="${user.email}"</c:if>>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>角色</label>
                <select class="form-control" name="roleId" id="roleId" style="width:100%;">
                    <option value="">请选择角色</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>状态</label>
                <select class="form-control" name="status" id="status" style="width:100%;">
                    <option value="0" <c:if test="${user != null && user.status == 0}">selected</c:if>>正常</option>
                    <option value="1" <c:if test="${user != null && user.status == 1}">selected</c:if>>停用</option>
                </select>
            </div>
        </div>
    </div>

    <div class="form-footer">
        <button type="button" class="btn btn-cancel" onclick="closeForm()">取 消</button>
        <button type="button" class="btn btn-submit" onclick="submitForm()">确 定</button>
    </div>
</form>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';
    var isEdit = '${user.id}' !== '' && '${user.id}' !== 'null';
    var userData = { roleId: '${user.roleId}' };

    function formatDate(val) {
        if (!val) return '';
        var d = new Date(val);
        if (isNaN(d.getTime())) return val;
        var y = d.getFullYear();
        var m = ('0' + (d.getMonth() + 1)).slice(-2);
        var day = ('0' + d.getDate()).slice(-2);
        var h = ('0' + d.getHours()).slice(-2);
        var min = ('0' + d.getMinutes()).slice(-2);
        var s = ('0' + d.getSeconds()).slice(-2);
        return y + '-' + m + '-' + day + ' ' + h + ':' + min + ':' + s;
    }

    $(function() {
        if (isEdit) {
            $('#pwdGroup').hide();
        }
        $.get(ctx + '/role/all', function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="">请选择角色</option>';
                for (var i = 0; i < res.data.length; i++) {
                    var sel = (res.data[i].id == userData.roleId) ? ' selected' : '';
                    html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].roleName + '</option>';
                }
                $('#roleId').html(html);
            }
        });
    });

    function submitForm() {
        var username = $('#username').val().trim();
        var realName = $('#realName').val().trim();
        var roleId = $('#roleId').val();

        if (!username) { layui.layer.msg('请输入用户名', {icon: 7}); return; }
        if (!isEdit) {
            var password = $('#password').val().trim();
            if (!password) { layui.layer.msg('请输入密码', {icon: 7}); return; }
        }
        if (!realName) { layui.layer.msg('请输入真实姓名', {icon: 7}); return; }
        if (!roleId) { layui.layer.msg('请选择角色', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/user/save',
            type: 'POST',
            data: $('#dataForm').serialize(),
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    layui.layer.msg('保存成功', {icon: 1});
                    setTimeout(function() {
                        var index = parent.layer.getFrameIndex(window.name);
                        parent.layer.close(index);
                    }, 800);
                } else {
                    layui.layer.msg(res.msg || '保存失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('请求失败，请重试', {icon: 2});
            }
        });
    }

    function closeForm() {
        var index = parent.layer.getFrameIndex(window.name);
        parent.layer.close(index);
    }
</script>

</body>
</html>
