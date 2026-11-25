<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>楼栋表单</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Microsoft YaHei", sans-serif;
            background: #fff;
            margin: 0;
            padding: 25px 30px;
            color: #333;
        }
        .form-group { margin-bottom: 18px; }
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
            box-shadow: 0 0 0 2px rgba(24,144,255,0.2);
        }
        textarea.form-control {
            height: auto;
            min-height: 80px;
            resize: vertical;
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
            color: #333;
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
        .img-preview {
            max-width: 120px;
            max-height: 120px;
            margin-top: 8px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
            display: none;
        }
        .upload-wrap {
            display: flex;
            align-items: flex-start;
            gap: 15px;
        }
    </style>
</head>
<body>

<form id="buildingForm">
    <input type="hidden" name="id" id="buildingId" value="${building.id}">
    <input type="hidden" name="image" id="image" value="${building.image}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>楼栋名称</label>
                <input type="text" class="form-control" name="buildingName" id="buildingName"
                       placeholder="请输入楼栋名称" maxlength="50"
                       value="${building.buildingName}">
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>楼栋编号</label>
                <input type="text" class="form-control" name="buildingCode" id="buildingCode"
                       placeholder="请输入楼栋编号" maxlength="30"
                       value="${building.buildingCode}">
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>楼层数</label>
                <input type="number" class="form-control" name="floorCount" id="floorCount"
                       placeholder="请输入楼层数" min="1"
                       value="${building.floorCount}">
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>性别限制</label>
                <select class="form-control" name="genderLimit" id="genderLimit">
                    <option value="0" <c:if test="${building != null && building.genderLimit == 0}">selected</c:if>>不限</option>
                    <option value="1" <c:if test="${building != null && building.genderLimit == 1}">selected</c:if>>男</option>
                    <option value="2" <c:if test="${building != null && building.genderLimit == 2}">selected</c:if>>女</option>
                </select>
            </div>
        </div>
    </div>

    <div class="form-group">
        <label>描述</label>
        <textarea class="form-control" name="description" id="description"
                  placeholder="请输入描述" rows="3">${building.description}</textarea>
    </div>

    <div class="form-group">
        <label>图片</label>
        <div class="upload-wrap">
            <div>
                <input type="file" class="form-control" id="imageFile" accept="image/*" style="height:auto;padding:5px;">
            </div>
            <div>
                <c:if test="${building != null && building.image != null && building.image != ''}">
                    <img id="imagePreview" class="img-preview" src="${pageContext.request.contextPath}/file/preview?path=${building.image}" style="display:block;" />
                </c:if>
                <c:if test="${building == null || building.image == null || building.image == ''}">
                    <img id="imagePreview" class="img-preview" src="" />
                </c:if>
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

    $('#imageFile').change(function() {
        var file = this.files[0];
        if (!file) return;
        var formData = new FormData();
        formData.append('file', file);
        $.ajax({
            url: ctx + '/file/upload',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            dataType: 'json',
            success: function(res) {
                if (res.code == 0) {
                    $('#image').val(res.data);
                    $('#imagePreview').attr('src', ctx + '/file/preview?path=' + res.data).show();
                } else {
                    layui.layer.msg(res.msg || '上传失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('上传请求失败', {icon: 2});
            }
        });
    });

    function submitForm() {
        var buildingName = $('#buildingName').val().trim();
        var buildingCode = $('#buildingCode').val().trim();
        var floorCount = $('#floorCount').val();
        if (!buildingName) { layui.layer.msg('请输入楼栋名称', {icon: 7}); return; }
        if (!buildingCode) { layui.layer.msg('请输入楼栋编号', {icon: 7}); return; }
        if (!floorCount || floorCount < 1) { layui.layer.msg('请输入有效的楼层数', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/building/save',
            type: 'POST',
            data: $('#buildingForm').serialize(),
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
