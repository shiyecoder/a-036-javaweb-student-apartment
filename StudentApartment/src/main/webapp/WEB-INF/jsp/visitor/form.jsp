<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>访客登记</title>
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
        textarea.form-control {
            height: auto;
            min-height: 80px;
            resize: vertical;
        }
        select.form-control {
            width: 180px;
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
        .btn-cancel:hover {
            background: #f5f5f5;
        }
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
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>访客姓名</label>
                <input type="text" class="form-control" name="visitorName" id="visitorName" placeholder="请输入访客姓名" maxlength="50">
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>身份证号</label>
                <input type="text" class="form-control" name="idCard" id="idCard" placeholder="请输入身份证号" maxlength="18">
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>手机号</label>
                <input type="text" class="form-control" name="visitorPhone" id="visitorPhone" placeholder="请输入手机号" maxlength="11">
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>来访时间</label>
                <input type="datetime-local" class="form-control" name="visitTime" id="visitTime">
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>被访学生</label>
                <select class="form-control" name="studentId" id="studentId" style="width:100%;">
                    <option value="">请选择学生</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>所属楼栋</label>
                <select class="form-control" name="buildingId" id="buildingId" style="width:100%;">
                    <option value="">请选择楼栋</option>
                </select>
            </div>
        </div>
    </div>
    <div class="form-group">
        <label><span class="required">*</span>来访事由</label>
        <textarea class="form-control" name="reason" id="reason" placeholder="请输入来访事由" rows="3"></textarea>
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
        $.get(ctx + '/user/students', function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="">请选择学生</option>';
                for (var i = 0; i < res.data.length; i++) {
                    html += '<option value="' + res.data[i].id + '">' + res.data[i].realName + '</option>';
                }
                $('#studentId').html(html);
            }
        });
        $.get(ctx + '/building/all', function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="">请选择楼栋</option>';
                for (var i = 0; i < res.data.length; i++) {
                    html += '<option value="' + res.data[i].id + '">' + res.data[i].buildingName + '</option>';
                }
                $('#buildingId').html(html);
            }
        });
    });

    function submitForm() {
        var visitorName = $('#visitorName').val().trim();
        var idCard = $('#idCard').val().trim();
        var phone = $('#visitorPhone').val().trim();
        var visitTime = $('#visitTime').val();
        var studentId = $('#studentId').val();
        var buildingId = $('#buildingId').val();
        var reason = $('#reason').val().trim();

        if (!visitorName) { layui.layer.msg('请输入访客姓名', {icon: 7}); return; }
        if (!idCard) { layui.layer.msg('请输入身份证号', {icon: 7}); return; }
        if (!phone) { layui.layer.msg('请输入手机号', {icon: 7}); return; }
        if (!visitTime) { layui.layer.msg('请选择来访时间', {icon: 7}); return; }
        if (!studentId) { layui.layer.msg('请选择被访学生', {icon: 7}); return; }
        if (!buildingId) { layui.layer.msg('请选择所属楼栋', {icon: 7}); return; }
        if (!reason) { layui.layer.msg('请输入来访事由', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/visitor/save',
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
