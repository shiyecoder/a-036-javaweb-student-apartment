<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    com.dormitory.entity.SysUser _u = (com.dormitory.entity.SysUser) session.getAttribute("loginUser");
    boolean isStudent = _u != null && _u.getRoleId() != null && _u.getRoleId() == 3;
    request.setAttribute("isStudent", isStudent);
    request.setAttribute("loginUserId", _u != null ? _u.getId() : null);
    request.setAttribute("loginUserName", _u != null ? _u.getRealName() : "");
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>报修表单</title>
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
        .img-preview {
            margin-top: 10px;
        }
        .img-preview img {
            max-width: 200px;
            max-height: 150px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
        }
    </style>
</head>
<body>

<form id="dataForm">
    <input type="hidden" name="images" id="images" value="">
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>学生</label>
                <c:choose>
                    <c:when test="${isStudent}">
                        <input type="hidden" name="studentId" id="studentId" value="${loginUserId}">
                        <input type="text" class="form-control" value="${loginUserName}" readonly style="width:100%;background:#f5f5f5;cursor:not-allowed;">
                    </c:when>
                    <c:otherwise>
                        <select class="form-control" name="studentId" id="studentId" style="width:100%;">
                            <option value="">请选择学生</option>
                        </select>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>报修类型</label>
                <select class="form-control" name="repairType" id="repairType" style="width:100%;">
                    <option value="">请选择类型</option>
                    <option value="水电">水电</option>
                    <option value="家具">家具</option>
                    <option value="网络">网络</option>
                    <option value="门窗">门窗</option>
                    <option value="其他">其他</option>
                </select>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>楼栋</label>
                <select class="form-control" id="buildingId" style="width:100%;" onchange="loadRooms()">
                    <option value="">请选择楼栋</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>房间</label>
                <select class="form-control" name="roomId" id="roomId" style="width:100%;">
                    <option value="">请先选择楼栋</option>
                </select>
            </div>
        </div>
    </div>
    <div class="form-group">
        <label><span class="required">*</span>报修描述</label>
        <textarea class="form-control" name="description" id="description" placeholder="请详细描述报修内容" rows="3"></textarea>
    </div>
    <div class="form-group">
        <label>上传图片</label>
        <input type="file" id="imageFile" accept="image/*">
        <div class="img-preview" id="imgPreview"></div>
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
        if (!${isStudent}) {
            $.get(ctx + '/user/students', function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">请选择学生</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        html += '<option value="' + res.data[i].id + '">' + res.data[i].realName + '</option>';
                    }
                    $('#studentId').html(html);
                }
            });
        }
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

    function loadRooms() {
        var buildingId = $('#buildingId').val();
        if (!buildingId) {
            $('#roomId').html('<option value="">请先选择楼栋</option>');
            return;
        }
        $.get(ctx + '/room/byBuilding', { buildingId: buildingId }, function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="">请选择房间</option>';
                for (var i = 0; i < res.data.length; i++) {
                    html += '<option value="' + res.data[i].id + '">' + res.data[i].roomNumber + '</option>';
                }
                $('#roomId').html(html);
            }
        });
    }

    $('#imageFile').change(function() {
        var file = this.files[0];
        if (!file) return;
        var reader = new FileReader();
        reader.onload = function(e) {
            $('#imgPreview').html('<img src="' + e.target.result + '">');
        };
        reader.readAsDataURL(file);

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
                if (res.code === 0) {
                    $('#images').val(res.data);
                } else {
                    layui.layer.msg(res.msg || '上传失败', {icon: 2});
                }
            },
            error: function() {
                layui.layer.msg('图片上传失败', {icon: 2});
            }
        });
    });

    function submitForm() {
        var studentId = $('#studentId').val();
        var buildingId = $('#buildingId').val();
        var roomId = $('#roomId').val();
        var repairType = $('#repairType').val();
        var description = $('#description').val().trim();

        if (!studentId) { layui.layer.msg('请选择学生', {icon: 7}); return; }
        if (!buildingId) { layui.layer.msg('请选择楼栋', {icon: 7}); return; }
        if (!roomId) { layui.layer.msg('请选择房间', {icon: 7}); return; }
        if (!repairType) { layui.layer.msg('请选择报修类型', {icon: 7}); return; }
        if (!description) { layui.layer.msg('请输入报修描述', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/repair/save',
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
