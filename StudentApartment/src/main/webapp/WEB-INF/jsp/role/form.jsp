<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>角色表单</title>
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
    <input type="hidden" name="id" id="dataId" value="${role.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>角色名称</label>
                <input type="text" class="form-control" name="roleName" id="roleName" placeholder="请输入角色名称" maxlength="50"
                       <c:if test="${role != null}">value="${role.roleName}"</c:if>>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>角色标识</label>
                <input type="text" class="form-control" name="roleKey" id="roleKey" placeholder="请输入角色标识" maxlength="50"
                       <c:if test="${role != null}">value="${role.roleKey}"</c:if>>
            </div>
        </div>
    </div>
    <div class="form-group">
        <label>描述</label>
        <textarea class="form-control" name="description" id="description" placeholder="请输入角色描述" rows="3"><c:if test="${role != null}">${role.description}</c:if></textarea>
    </div>
    <div class="form-group">
        <label>状态</label>
        <select class="form-control" name="status" id="status">
            <option value="0" <c:if test="${role != null && role.status == 0}">selected</c:if>>正常</option>
            <option value="1" <c:if test="${role != null && role.status == 1}">selected</c:if>>停用</option>
        </select>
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

    function submitForm() {
        var roleName = $('#roleName').val().trim();
        var roleKey = $('#roleKey').val().trim();
        if (!roleName) { layui.layer.msg('请输入角色名称', {icon: 7}); return; }
        if (!roleKey) { layui.layer.msg('请输入角色标识', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/role/save',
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
