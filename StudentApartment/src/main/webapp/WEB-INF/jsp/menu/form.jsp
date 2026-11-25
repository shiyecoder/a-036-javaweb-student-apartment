<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>菜单表单</title>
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
        .icon-preview {
            display: inline-block;
            margin-left: 10px;
            font-size: 16px;
            color: #1890ff;
            vertical-align: middle;
        }
    </style>
</head>
<body>

<form id="dataForm">
    <input type="hidden" name="id" id="dataId" value="${menu.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label>上级菜单</label>
                <select class="form-control" name="parentId" id="parentId" style="width:100%;">
                    <option value="0">顶级菜单</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>菜单类型</label>
                <select class="form-control" name="menuType" id="menuType" style="width:100%;">
                    <option value="M" <c:if test="${menu != null && menu.menuType == 'M'}">selected</c:if>>目录(M)</option>
                    <option value="C" <c:if test="${menu != null && menu.menuType == 'C'}">selected</c:if>>菜单(C)</option>
                    <option value="F" <c:if test="${menu != null && menu.menuType == 'F'}">selected</c:if>>按钮(F)</option>
                </select>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>菜单名称</label>
                <input type="text" class="form-control" name="menuName" id="menuName" placeholder="请输入菜单名称" maxlength="50"
                       <c:if test="${menu != null}">value="${menu.menuName}"</c:if>>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>URL</label>
                <input type="text" class="form-control" name="url" id="url" placeholder="请输入URL路径"
                       <c:if test="${menu != null}">value="${menu.url}"</c:if>>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label>图标</label>
                <div style="display:flex;align-items:center;">
                    <input type="text" class="form-control" name="icon" id="icon" placeholder="如: fa fa-home" style="flex:1;"
                           <c:if test="${menu != null}">value="${menu.icon}"</c:if>
                           oninput="previewIcon(this.value)">
                    <span class="icon-preview" id="iconPreview">
                        <c:if test="${menu != null && menu.icon != null}"><i class="${menu.icon}"></i></c:if>
                    </span>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>排序号</label>
                <input type="number" class="form-control" name="orderNum" id="orderNum" placeholder="请输入排序号" min="0"
                       <c:if test="${menu != null}">value="${menu.orderNum}"</c:if>>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label>可见</label>
                <div class="radio-group" style="padding-top:6px;">
                    <label><input type="radio" name="visible" value="0" <c:if test="${menu == null || menu.visible == 0}">checked</c:if>> 是</label>
                    <label><input type="radio" name="visible" value="1" <c:if test="${menu != null && menu.visible == 1}">checked</c:if>> 否</label>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>状态</label>
                <select class="form-control" name="status" id="status" style="width:100%;">
                    <option value="0" <c:if test="${menu != null && menu.status == 0}">selected</c:if>>正常</option>
                    <option value="1" <c:if test="${menu != null && menu.status == 1}">selected</c:if>>停用</option>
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
    var menuData = { parentId: '${menu.parentId}' };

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

    function previewIcon(val) {
        if (val && val.trim()) {
            $('#iconPreview').html('<i class="' + val.trim() + '"></i>');
        } else {
            $('#iconPreview').html('');
        }
    }

    function buildOptions(menus, level) {
        var html = '';
        var indent = '';
        for (var i = 0; i < level; i++) indent += '　　';
        for (var i = 0; i < menus.length; i++) {
            var m = menus[i];
            var prefix = level > 0 ? '├─ ' : '';
            var sel = (m.id == menuData.parentId) ? ' selected' : '';
            html += '<option value="' + m.id + '"' + sel + '>' + indent + prefix + m.menuName + '</option>';
            if (m.children && m.children.length > 0) {
                html += buildOptions(m.children, level + 1);
            }
        }
        return html;
    }

    $(function() {
        $.get(ctx + '/menu/tree', function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="0"' + (menuData.parentId == '0' || !menuData.parentId ? ' selected' : '') + '>顶级菜单</option>';
                html += buildOptions(res.data, 0);
                $('#parentId').html(html);
            }
        });
    });

    function submitForm() {
        var menuName = $('#menuName').val().trim();
        if (!menuName) { layui.layer.msg('请输入菜单名称', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/menu/save',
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
