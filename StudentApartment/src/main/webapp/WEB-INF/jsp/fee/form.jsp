<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>缴费表单</title>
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
    <input type="hidden" name="id" id="dataId" value="${feeRecord.id}">

    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>学生</label>
                <select class="form-control" name="studentId" id="studentId" style="width:100%;">
                    <option value="">请选择学生</option>
                </select>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>缴费类型</label>
                <select class="form-control" name="feeType" id="feeType" style="width:100%;">
                    <option value="">请选择类型</option>
                    <option value="住宿费" <c:if test="${feeRecord != null && feeRecord.feeType == '住宿费'}">selected</c:if>>住宿费</option>
                    <option value="水费" <c:if test="${feeRecord != null && feeRecord.feeType == '水费'}">selected</c:if>>水费</option>
                    <option value="电费" <c:if test="${feeRecord != null && feeRecord.feeType == '电费'}">selected</c:if>>电费</option>
                    <option value="维修费" <c:if test="${feeRecord != null && feeRecord.feeType == '维修费'}">selected</c:if>>维修费</option>
                </select>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label><span class="required">*</span>金额</label>
                <input type="number" class="form-control" name="amount" id="amount" placeholder="请输入金额" step="0.01" min="0"
                       <c:if test="${feeRecord != null}">value="${feeRecord.amount}"</c:if>>
            </div>
        </div>
        <div class="col-md-6">
            <div class="form-group">
                <label>缴费时间</label>
                <input type="datetime-local" class="form-control" name="payTime" id="payTime">
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="form-group">
                <label>状态</label>
                <select class="form-control" name="status" id="status" style="width:100%;">
                    <option value="0" <c:if test="${feeRecord != null && feeRecord.status == 0}">selected</c:if>>未缴</option>
                    <option value="1" <c:if test="${feeRecord != null && feeRecord.status == 1}">selected</c:if>>已缴</option>
                </select>
            </div>
        </div>
    </div>
    <div class="form-group">
        <label>备注</label>
        <textarea class="form-control" name="description" id="description" placeholder="请输入备注" rows="3"><c:if test="${feeRecord != null}">${feeRecord.description}</c:if></textarea>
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
    var feeData = {
        studentId: '${feeRecord.studentId}',
        payTime: '${feeRecord.payTime}'
    };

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

    function toLocalDateTimeStr(val) {
        if (!val) return '';
        var d = new Date(val);
        if (isNaN(d.getTime())) return '';
        var y = d.getFullYear();
        var m = ('0' + (d.getMonth() + 1)).slice(-2);
        var day = ('0' + d.getDate()).slice(-2);
        var h = ('0' + d.getHours()).slice(-2);
        var min = ('0' + d.getMinutes()).slice(-2);
        return y + '-' + m + '-' + day + 'T' + h + ':' + min;
    }

    $(function() {
        $.get(ctx + '/user/students', function(res) {
            if (res.code === 0 && res.data) {
                var html = '<option value="">请选择学生</option>';
                for (var i = 0; i < res.data.length; i++) {
                    var sel = (res.data[i].id == feeData.studentId) ? ' selected' : '';
                    html += '<option value="' + res.data[i].id + '"' + sel + '>' + res.data[i].realName + '</option>';
                }
                $('#studentId').html(html);
            }
        });
        if (feeData.payTime) {
            $('#payTime').val(toLocalDateTimeStr(feeData.payTime));
        }
    });

    function submitForm() {
        var studentId = $('#studentId').val();
        var feeType = $('#feeType').val();
        var amount = $('#amount').val();

        if (!studentId) { layui.layer.msg('请选择学生', {icon: 7}); return; }
        if (!feeType) { layui.layer.msg('请选择缴费类型', {icon: 7}); return; }
        if (!amount || amount <= 0) { layui.layer.msg('请输入有效金额', {icon: 7}); return; }

        $.ajax({
            url: ctx + '/fee/save',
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
