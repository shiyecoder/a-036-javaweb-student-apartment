<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>入住表单</title>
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
        .cascade-hint {
            font-size: 12px;
            color: #999;
            margin-top: 4px;
        }
    </style>
</head>
<body>

<form id="checkinForm">
    <input type="hidden" name="id" id="checkinId" value="${checkIn.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>学生</label>
                <select class="form-control" name="studentId" id="studentId">
                    <option value="">请选择学生</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>入住时间</label>
                <input type="date" class="form-control" name="checkInTime" id="checkInTime"
                       value="${checkIn.checkInTime}">
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-4">
            <div class="form-group">
                <label><span class="required">*</span>楼栋</label>
                <select class="form-control" id="buildingId">
                    <option value="">请选择楼栋</option>
                </select>
            </div>
        </div>
        <div class="col-md-4">
            <div class="form-group">
                <label><span class="required">*</span>房间</label>
                <select class="form-control" id="roomId">
                    <option value="">请先选择楼栋</option>
                </select>
                <div class="cascade-hint">选择楼栋后自动加载</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="form-group">
                <label><span class="required">*</span>床位</label>
                <select class="form-control" name="bedId" id="bedId">
                    <option value="">请先选择房间</option>
                </select>
                <div class="cascade-hint">选择房间后自动加载空闲床位</div>
            </div>
        </div>
    </div>

    <div class="form-group">
        <label>备注</label>
        <textarea class="form-control" name="remark" id="remark"
                  placeholder="请输入备注信息" rows="3">${checkIn.remark}</textarea>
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
    var editStudentId = '${checkIn.studentId}';
    var editBuildingId = '${checkIn.buildingId}';
    var editRoomId = '${checkIn.roomId}';
    var editBedId = '${checkIn.bedId}';

    function loadStudents() {
        $.ajax({
            url: ctx + '/user/students',
            type: 'GET',
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">请选择学生</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        var sel = (res.data[i].id == editStudentId) ? ' selected' : '';
                        html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].realName + '</option>';
                    }
                    $('#studentId').html(html);
                }
            }
        });
    }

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
            $('#bedId').html('<option value="">请先选择房间</option>');
            return;
        }
        $.ajax({
            url: ctx + '/room/available',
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
                    if (selectedRoomId) {
                        loadBeds(selectedRoomId, editBedId);
                    }
                } else {
                    $('#roomId').html('<option value="">暂无可用房间</option>');
                }
            },
            error: function() {
                $('#roomId').html('<option value="">加载失败</option>');
            }
        });
    }

    function loadBeds(roomId, selectedBedId) {
        if (!roomId) {
            $('#bedId').html('<option value="">请先选择房间</option>');
            return;
        }
        $.ajax({
            url: ctx + '/bed/available',
            type: 'GET',
            data: {roomId: roomId},
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">请选择床位</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        var sel = (res.data[i].id == selectedBedId) ? ' selected' : '';
                        html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].bedNumber + '</option>';
                    }
                    $('#bedId').html(html);
                }
            }
        });
    }

    $('#buildingId').change(function() {
        loadRooms($(this).val(), '');
        $('#bedId').html('<option value="">请先选择房间</option>');
    });

    $('#roomId').change(function() {
        loadBeds($(this).val(), '');
    });

    function submitForm() {
        var studentId = $('#studentId').val();
        var checkInTime = $('#checkInTime').val();
        var bedId = $('#bedId').val();
        if (!studentId) { layui.layer.msg('请选择学生', {icon: 7}); return; }
        if (!checkInTime) { layui.layer.msg('请选择入住时间', {icon: 7}); return; }
        if (!$('#buildingId').val()) { layui.layer.msg('请选择楼栋', {icon: 7}); return; }
        if (!$('#roomId').val()) { layui.layer.msg('请选择房间', {icon: 7}); return; }
        if (!bedId) { layui.layer.msg('请选择床位', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/checkin/save',
            type: 'POST',
            data: $('#checkinForm').serialize(),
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

    $(function() {
        loadStudents();
        loadBuildings();
    });
</script>

</body>
</html>
