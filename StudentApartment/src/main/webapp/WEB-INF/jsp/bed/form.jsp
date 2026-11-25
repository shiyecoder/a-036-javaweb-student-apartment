<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>床位表单</title>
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
    </style>
</head>
<body>

<form id="bedForm">
    <input type="hidden" name="id" id="bedId" value="${bed.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>所属楼栋</label>
                <select class="form-control" id="buildingId">
                    <option value="">请选择楼栋</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>所属房间</label>
                <select class="form-control" name="roomId" id="roomId">
                    <option value="">请先选择楼栋</option>
                </select>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>床位号</label>
                <input type="text" class="form-control" name="bedNumber" id="bedNumber"
                       placeholder="请输入床位号" maxlength="20"
                       value="${bed.bedNumber}">
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>状态</label>
                <select class="form-control" name="status" id="status">
                    <option value="0" <c:if test="${bed != null && bed.status == 0}">selected</c:if>>空闲</option>
                    <option value="1" <c:if test="${bed != null && bed.status == 1}">selected</c:if>>已入住</option>
                    <option value="2" <c:if test="${bed != null && bed.status == 2}">selected</c:if>>维修</option>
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
    var editBuildingId = '${bed.buildingId}';
    var editRoomId = '${bed.roomId}';

    function loadBuildings() {
        $.ajax({
            url: ctx + '/building/all',
            type: 'GET',
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">请选择楼栋</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        var sel = (res.data[i].id == editBuildingId) ? ' selected' : '';
                        html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].buildingName + '</option>';
                    }
                    $('#buildingId').html(html);
                    if (editBuildingId) {
                        loadRooms(editBuildingId, editRoomId);
                    }
                }
            }
        });
    }

    function loadRooms(buildingId, selectedRoomId) {
        if (!buildingId) {
            $('#roomId').html('<option value="">请先选择楼栋</option>');
            return;
        }
        $.ajax({
            url: ctx + '/room/byBuilding',
            type: 'GET',
            data: {buildingId: buildingId},
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">请选择房间</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        var sel = (res.data[i].id == selectedRoomId) ? ' selected' : '';
                        html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].roomNumber + '</option>';
                    }
                    $('#roomId').html(html);
                }
            }
        });
    }

    $('#buildingId').change(function() {
        loadRooms($(this).val(), '');
    });

    function submitForm() {
        var roomId = $('#roomId').val();
        var bedNumber = $('#bedNumber').val().trim();
        if (!$('#buildingId').val()) { layui.layer.msg('请选择所属楼栋', {icon: 7}); return; }
        if (!roomId) { layui.layer.msg('请选择所属房间', {icon: 7}); return; }
        if (!bedNumber) { layui.layer.msg('请输入床位号', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/bed/save',
            type: 'POST',
            data: $('#bedForm').serialize(),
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

    $(function() { loadBuildings(); });
</script>

</body>
</html>
