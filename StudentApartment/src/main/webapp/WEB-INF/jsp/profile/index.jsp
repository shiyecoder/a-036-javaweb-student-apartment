<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 15px;
        }
        .page-header {
            margin-bottom: 15px;
        }
        .page-header h2 {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin: 0;
        }
        .profile-card {
            background: #fff;
            border-radius: 6px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .tab-header {
            display: flex;
            border-bottom: 1px solid #e8e8e8;
            background: #fafafa;
        }
        .tab-header .tab-item {
            padding: 14px 24px;
            font-size: 14px;
            color: #666;
            cursor: pointer;
            border-bottom: 2px solid transparent;
            transition: all 0.2s;
        }
        .tab-header .tab-item:hover {
            color: #1890ff;
        }
        .tab-header .tab-item.active {
            color: #1890ff;
            border-bottom-color: #1890ff;
            font-weight: 600;
            background: #fff;
        }
        .tab-content {
            padding: 30px;
            display: none;
        }
        .tab-content.active {
            display: block;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            font-size: 13px;
            font-weight: 600;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }
        .form-control {
            height: 34px;
            font-size: 13px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
            max-width: 400px;
        }
        .form-control:focus {
            border-color: #1890ff;
            box-shadow: 0 0 0 2px rgba(24,144,255,0.15);
        }
        .form-control[readonly] {
            background: #f5f5f5;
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
        .avatar-section {
            text-align: center;
            padding: 20px 0;
        }
        .avatar-wrapper {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            margin: 0 auto 20px;
            overflow: hidden;
            border: 3px solid #e8e8e8;
            background: #f5f5f5;
        }
        .avatar-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .avatar-upload {
            margin-top: 15px;
        }
        .avatar-upload input[type="file"] {
            display: none;
        }
        .btn-choose {
            background: #fff;
            border: 1px solid #d9d9d9;
            color: #666;
            border-radius: 4px;
            font-size: 13px;
            padding: 6px 20px;
            cursor: pointer;
            margin-right: 10px;
        }
        .btn-choose:hover { background: #f5f5f5; }
        .file-name {
            font-size: 12px;
            color: #999;
            margin-top: 8px;
        }
    </style>
</head>
<body>

<div class="page-header">
    <h2><i class="fa fa-user-circle" style="color:#1890ff;margin-right:8px;"></i>个人中心</h2>
</div>

<div class="profile-card">
    <div class="tab-header">
        <div class="tab-item active" onclick="switchTab(0)"><i class="fa fa-info-circle" style="margin-right:6px;"></i>基本信息</div>
        <div class="tab-item" onclick="switchTab(1)"><i class="fa fa-lock" style="margin-right:6px;"></i>修改密码</div>
        <div class="tab-item" onclick="switchTab(2)"><i class="fa fa-camera" style="margin-right:6px;"></i>头像设置</div>
    </div>

    <div class="tab-content active" id="tab0">
        <form id="profileForm">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" class="form-control" id="p_username" readonly>
            </div>
            <div class="form-group">
                <label>真实姓名</label>
                <input type="text" class="form-control" name="realName" id="p_realName" placeholder="请输入真实姓名" maxlength="50">
            </div>
            <div class="form-group">
                <label>性别</label>
                <div class="radio-group" style="padding-top:6px;">
                    <label><input type="radio" name="gender" value="男" id="p_gender_m"> 男</label>
                    <label><input type="radio" name="gender" value="女" id="p_gender_f"> 女</label>
                </div>
            </div>
            <div class="form-group">
                <label>手机号</label>
                <input type="text" class="form-control" name="phone" id="p_phone" placeholder="请输入手机号" maxlength="11">
            </div>
            <div class="form-group">
                <label>邮箱</label>
                <input type="text" class="form-control" name="email" id="p_email" placeholder="请输入邮箱" maxlength="100">
            </div>
            <button type="button" class="btn btn-submit" onclick="saveProfile()">
                <i class="fa fa-save" style="margin-right:4px;"></i>保存修改
            </button>
        </form>
    </div>

    <div class="tab-content" id="tab1">
        <form id="passwordForm">
            <div class="form-group">
                <label>旧密码</label>
                <input type="password" class="form-control" name="oldPassword" id="oldPassword" placeholder="请输入旧密码" maxlength="50">
            </div>
            <div class="form-group">
                <label>新密码</label>
                <input type="password" class="form-control" name="newPassword" id="newPassword" placeholder="请输入新密码" maxlength="50">
            </div>
            <div class="form-group">
                <label>确认新密码</label>
                <input type="password" class="form-control" id="confirmPassword" placeholder="请再次输入新密码" maxlength="50">
            </div>
            <button type="button" class="btn btn-submit" onclick="savePassword()">
                <i class="fa fa-save" style="margin-right:4px;"></i>修改密码
            </button>
        </form>
    </div>

    <div class="tab-content" id="tab2">
        <div class="avatar-section">
            <div class="avatar-wrapper">
                <img id="avatarImg" src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 150 150'%3E%3Crect fill='%231890ff' width='150' height='150' rx='75'/%3E%3Ctext x='50%25' y='55%25' text-anchor='middle' dy='.1em' fill='white' font-size='60' font-family='Arial'%3EU%3C/text%3E%3C/svg%3E" alt="头像">
            </div>
            <div class="avatar-upload">
                <button type="button" class="btn btn-choose" onclick="$('#avatarFile').click()">
                    <i class="fa fa-folder-open" style="margin-right:4px;"></i>选择图片
                </button>
                <button type="button" class="btn btn-submit" id="uploadBtn" onclick="uploadAvatar()">
                    <i class="fa fa-upload" style="margin-right:4px;"></i>上传头像
                </button>
                <input type="file" id="avatarFile" accept="image/*" onchange="previewAvatar(this)">
                <div class="file-name" id="fileName"></div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';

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

    function switchTab(idx) {
        $('.tab-item').removeClass('active');
        $('.tab-item').eq(idx).addClass('active');
        $('.tab-content').removeClass('active');
        $('#tab' + idx).addClass('active');
    }

    function loadProfile() {
        $.get(ctx + '/profile/info', function(res) {
            if (res.code === 0 && res.data) {
                var u = res.data;
                $('#p_username').val(u.username || '');
                $('#p_realName').val(u.realName || '');
                $('#p_phone').val(u.phone || '');
                $('#p_email').val(u.email || '');
                if (u.gender === '女') {
                    $('#p_gender_f').prop('checked', true);
                } else {
                    $('#p_gender_m').prop('checked', true);
                }
                if (u.avatar) {
                    $('#avatarImg').attr('src', ctx + '/file/preview?path=' + u.avatar);
                }
            }
        });
    }

    $(function() { loadProfile(); });

    function saveProfile() {
        var realName = $('#p_realName').val().trim();
        if (!realName) { layui.layer.msg('请输入真实姓名', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/profile/update',
            type: 'POST',
            data: $('#profileForm').serialize(),
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    layui.layer.msg('保存成功', {icon: 1});
                } else {
                    layui.layer.msg(res.msg || '保存失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('请求失败，请重试', {icon: 2});
            }
        });
    }

    function savePassword() {
        var oldPwd = $('#oldPassword').val().trim();
        var newPwd = $('#newPassword').val().trim();
        var confirmPwd = $('#confirmPassword').val().trim();

        if (!oldPwd) { layui.layer.msg('请输入旧密码', {icon: 7}); return; }
        if (!newPwd) { layui.layer.msg('请输入新密码', {icon: 7}); return; }
        if (newPwd.length < 6) { layui.layer.msg('新密码长度不能小于6位', {icon: 7}); return; }
        if (newPwd !== confirmPwd) { layui.layer.msg('两次输入的密码不一致', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/profile/updatePassword',
            type: 'POST',
            data: { oldPassword: oldPwd, newPassword: newPwd },
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    layui.layer.msg('密码修改成功', {icon: 1});
                    $('#oldPassword').val('');
                    $('#newPassword').val('');
                    $('#confirmPassword').val('');
                } else {
                    layui.layer.msg(res.msg || '修改失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('请求失败，请重试', {icon: 2});
            }
        });
    }

    function previewAvatar(input) {
        if (input.files && input.files[0]) {
            var file = input.files[0];
            $('#fileName').text(file.name);
            var reader = new FileReader();
            reader.onload = function(e) {
                $('#avatarImg').attr('src', e.target.result);
            };
            reader.readAsDataURL(file);
        }
    }

    function uploadAvatar() {
        var fileInput = $('#avatarFile')[0];
        if (!fileInput.files || !fileInput.files[0]) {
            layui.layer.msg('请先选择图片', {icon: 7});
            return;
        }
        var formData = new FormData();
        formData.append('file', fileInput.files[0]);
        $.ajax({
            url: ctx + '/profile/uploadAvatar',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    var avatarUrl = ctx + '/file/preview?path=' + res.data;
                    $('#avatarImg').attr('src', avatarUrl);
                    try {
                        parent.document.getElementById('headerAvatar').src = avatarUrl;
                    } catch(e) {}
                    layui.layer.msg('头像上传成功', {icon: 1});
                    $('#fileName').text('');
                } else {
                    layui.layer.msg(res.msg || '上传失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('上传失败，请重试', {icon: 2});
            }
        });
    }
</script>

</body>
</html>
