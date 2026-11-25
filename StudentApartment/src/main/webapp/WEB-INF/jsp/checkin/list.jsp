<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    com.dormitory.entity.SysUser _u = (com.dormitory.entity.SysUser) session.getAttribute("loginUser");
    boolean isStudent = _u != null && _u.getRoleId() != null && _u.getRoleId() == 3;
    request.setAttribute("isStudent", isStudent);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isStudent ? '我的住宿' : '入住管理'}</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Microsoft YaHei", sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 15px;
            color: #333;
        }
        .page-header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        .page-header-bar h2 {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin: 0;
        }
        .search-bar {
            background: #fff;
            border-radius: 4px;
            padding: 15px 20px;
            margin-bottom: 15px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }
        .search-bar .form-control {
            height: 34px;
            font-size: 13px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
            display: inline-block;
            width: auto;
        }
        .search-bar input.form-control { width: 180px; }
        .search-bar select.form-control { width: 180px; }
        .search-bar .form-control:focus {
            border-color: #1890ff;
            box-shadow: 0 0 0 2px rgba(24,144,255,0.2);
        }
        .btn-primary-custom {
            background: #1890ff;
            border-color: #1890ff;
            color: #fff;
            border-radius: 4px;
            font-size: 13px;
            padding: 6px 16px;
        }
        .btn-primary-custom:hover, .btn-primary-custom:focus {
            background: #40a9ff;
            border-color: #40a9ff;
            color: #fff;
        }
        .btn-reset {
            background: #fff;
            border: 1px solid #d9d9d9;
            color: #333;
            border-radius: 4px;
            font-size: 13px;
            padding: 6px 16px;
        }
        .btn-reset:hover { background: #f5f5f5; color: #333; }
        .toolbar { margin-bottom: 15px; }
        .table-container {
            background: #fff;
            border-radius: 4px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .table-container .table { margin-bottom: 0; }
        .table-container .table > thead > tr > th {
            background: #fafafa;
            color: #333;
            font-weight: 600;
            font-size: 13px;
            border-bottom: 1px solid #e8e8e8;
            padding: 12px 10px;
        }
        .table-container .table > tbody > tr > td {
            font-size: 13px;
            color: #555;
            padding: 10px;
            vertical-align: middle;
        }
        .table-container .table > tbody > tr:hover > td { background: #e6f7ff; }
        .table-btn {
            padding: 2px 8px;
            font-size: 12px;
            border-radius: 3px;
            margin: 0 2px;
            cursor: pointer;
            border: none;
        }
        .table-btn-edit { background: #e6f7ff; color: #1890ff; }
        .table-btn-edit:hover { background: #bae7ff; color: #1890ff; }
        .table-btn-checkout { background: #fff7e6; color: #fa8c16; }
        .table-btn-checkout:hover { background: #ffe7ba; color: #d48806; }
        .table-btn-transfer { background: #f6ffed; color: #52c41a; }
        .table-btn-transfer:hover { background: #d9f7be; color: #389e0d; }
        .table-btn-del { background: #fff1f0; color: #f5222d; }
        .table-btn-del:hover { background: #ffa39e; color: #fff; }
        .status-tag {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 3px;
            font-size: 12px;
            line-height: 20px;
        }
        .status-active { background: #f6ffed; color: #52c41a; }
        .status-out { background: #f5f5f5; color: #999; }
        .pagination-wrap {
            padding: 15px 20px;
            background: #fff;
            text-align: right;
        }
        .empty-tip {
            text-align: center;
            padding: 40px 0;
            color: #999;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="page-header-bar">
    <h2><i class="fa fa-sign-in" style="color:#1890ff;margin-right:8px;"></i>${isStudent ? '我的住宿' : '入住管理'}</h2>
</div>

<div class="search-bar">
    <c:if test="${!isStudent}">
    <input type="text" class="form-control" id="searchStudentName" placeholder="学生姓名">
    </c:if>
    <select class="form-control" id="searchStatus">
        <option value="">全部状态</option>
        <option value="0">在住</option>
        <option value="1">已退宿</option>
    </select>
    <button class="btn btn-primary-custom" onclick="doSearch()">
        <i class="fa fa-search"></i> 搜索
    </button>
    <button class="btn btn-reset" onclick="doReset()">
        <i class="fa fa-refresh"></i> 重置
    </button>
</div>

<c:if test="${!isStudent}">
<div class="toolbar">
    <button class="btn btn-primary-custom" onclick="openAdd()">
        <i class="fa fa-plus"></i> 新增入住
    </button>
</div>
</c:if>

<div class="table-container">
    <table class="table table-hover table-bordered" id="dataTable">
        <thead>
            <tr>
                <c:if test="${!isStudent}"><th>学生姓名</th></c:if>
                <th>楼栋</th>
                <th>房间号</th>
                <th>床位号</th>
                <th>入住时间</th>
                <th>退宿时间</th>
                <th>状态</th>
                <th>备注</th>
                <c:if test="${!isStudent}"><th>操作</th></c:if>
            </tr>
        </thead>
        <tbody id="dataBody">
        </tbody>
    </table>
    <div id="emptyTip" class="empty-tip" style="display:none;">暂无数据</div>
</div>

<div class="pagination-wrap">
    <div id="pagination"></div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';
    var isStudent = ${isStudent};
    var currentPage = 1;
    var pageSize = 10;
    var totalCount = 0;

    function formatDate(val) {
        if (!val) return '';
        var d = new Date(val);
        if (isNaN(d.getTime())) return val;
        var y = d.getFullYear(), m = ('0'+(d.getMonth()+1)).slice(-2), day = ('0'+d.getDate()).slice(-2);
        var h = ('0'+d.getHours()).slice(-2), min = ('0'+d.getMinutes()).slice(-2), s = ('0'+d.getSeconds()).slice(-2);
        return y+'-'+m+'-'+day+' '+h+':'+min+':'+s;
    }

    function formatCheckinStatus(val) {
        if (val == 0) return '<span class="status-tag status-active">在住</span>';
        if (val == 1) return '<span class="status-tag status-out">已退宿</span>';
        return '<span class="status-tag">' + val + '</span>';
    }

    function loadData(page, limit) {
        currentPage = page || 1;
        pageSize = limit || pageSize;
        $.ajax({
            url: ctx + '/checkin/list',
            type: 'GET',
            data: {
                studentName: ($('#searchStudentName').val() || '').trim(),
                status: $('#searchStatus').val(),
                page: currentPage,
                limit: pageSize
            },
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    totalCount = res.count || 0;
                    renderTable(res.data || []);
                    renderPagination();
                } else {
                    layui.layer.msg(res.msg || '加载失败', {icon: 2});
                }
            },
            error: function() { layui.layer.msg('请求失败', {icon: 2}); }
        });
    }

    function renderTable(data) {
        var html = '';
        if (data.length === 0) {
            $('#dataBody').html('');
            $('#emptyTip').show();
            return;
        }
        $('#emptyTip').hide();
        for (var i = 0; i < data.length; i++) {
            var row = data[i];
            var opHtml = '';
            if (!isStudent) {
                if (row.status == 0) {
                    opHtml += '<button class="table-btn table-btn-transfer" onclick="openTransfer(' + row.id + ')"><i class="fa fa-exchange"></i> 调整</button>';
                    opHtml += '<button class="table-btn table-btn-checkout" onclick="doCheckout(' + row.id + ')"><i class="fa fa-sign-out"></i> 退宿</button>';
                }
                opHtml += '<button class="table-btn table-btn-del" onclick="doDelete(' + row.id + ')"><i class="fa fa-trash"></i> 删除</button>';
            }

            html += '<tr>';
            if (!isStudent) html += '<td>' + (row.studentName || '') + '</td>';
            html += '<td>' + (row.buildingName || '') + '</td>' +
                '<td>' + (row.roomNumber || '') + '</td>' +
                '<td>' + (row.bedNumber || '') + '</td>' +
                '<td>' + formatDate(row.checkInTime) + '</td>' +
                '<td>' + formatDate(row.checkOutTime) + '</td>' +
                '<td>' + formatCheckinStatus(row.status) + '</td>' +
                '<td>' + (row.remark || '') + '</td>';
            if (!isStudent) html += '<td>' + opHtml + '</td>';
            html += '</tr>';
        }
        $('#dataBody').html(html);
    }

    function renderPagination() {
        layui.use('laypage', function() {
            var laypage = layui.laypage;
            laypage.render({
                elem: 'pagination',
                count: totalCount,
                limit: pageSize,
                curr: currentPage,
                layout: ['count', 'prev', 'page', 'next', 'limit', 'skip'],
                jump: function(obj, first) {
                    if (!first) { loadData(obj.curr, obj.limit); }
                }
            });
        });
    }

    function doSearch() { loadData(1, pageSize); }

    function doReset() {
        $('#searchStudentName').val('');
        $('#searchStatus').val('');
        doSearch();
    }

    function openAdd() {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.open({
                type: 2,
                title: '新增入住',
                area: ['700px', '520px'],
                content: ctx + '/checkin/form',
                end: function() { loadData(currentPage, pageSize); }
            });
        });
    }

    function doCheckout(id) {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.confirm('确定要为该学生办理退宿吗？', {icon: 3, title: '提示'}, function(index) {
                $.ajax({
                    url: ctx + '/checkin/checkout',
                    type: 'POST',
                    data: {id: id},
                    dataType: 'json',
                    success: function(res) {
                        if (res.code === 0) {
                            layer.msg('退宿成功', {icon: 1});
                            loadData(currentPage, pageSize);
                        } else {
                            layer.msg(res.msg || '退宿失败', {icon: 2});
                        }
                    }
                });
                layer.close(index);
            });
        });
    }

    function doDelete(id) {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.confirm('确定要删除该入住记录吗？', {icon: 3, title: '提示'}, function(index) {
                $.ajax({
                    url: ctx + '/checkin/delete',
                    type: 'POST',
                    data: {id: id},
                    dataType: 'json',
                    success: function(res) {
                        if (res.code === 0) {
                            layer.msg('删除成功', {icon: 1});
                            loadData(currentPage, pageSize);
                        } else {
                            layer.msg(res.msg || '删除失败', {icon: 2});
                        }
                    }
                });
                layer.close(index);
            });
        });
    }

    function openTransfer(id) {
        layui.use('layer', function() {
            var layer = layui.layer;
            var html = '<div style="padding:20px;">' +
                '<div class="form-group"><label style="font-size:13px;font-weight:600;color:#333;display:block;margin-bottom:6px;">目标楼栋</label>' +
                '<select class="form-control" id="tfBuilding" style="height:34px;font-size:13px;border:1px solid #d9d9d9;border-radius:4px;width:100%;"><option value="">请选择楼栋</option></select></div>' +
                '<div class="form-group"><label style="font-size:13px;font-weight:600;color:#333;display:block;margin-bottom:6px;">目标房间</label>' +
                '<select class="form-control" id="tfRoom" style="height:34px;font-size:13px;border:1px solid #d9d9d9;border-radius:4px;width:100%;"><option value="">请先选择楼栋</option></select></div>' +
                '<div class="form-group"><label style="font-size:13px;font-weight:600;color:#333;display:block;margin-bottom:6px;">目标床位</label>' +
                '<select class="form-control" id="tfBed" style="height:34px;font-size:13px;border:1px solid #d9d9d9;border-radius:4px;width:100%;"><option value="">请先选择房间</option></select></div>' +
                '<div style="text-align:center;padding-top:10px;">' +
                '<button class="btn" style="background:#fff;border:1px solid #d9d9d9;color:#666;padding:6px 24px;border-radius:4px;margin-right:10px;" onclick="layer.closeAll()">取消</button>' +
                '<button class="btn" style="background:#1890ff;border-color:#1890ff;color:#fff;padding:6px 24px;border-radius:4px;" onclick="doTransfer(' + id + ')">确定</button>' +
                '</div></div>';

            layer.open({
                type: 1,
                title: '宿舍调整',
                area: ['480px', '350px'],
                content: html,
                success: function() {
                    $.get(ctx + '/building/all', function(res) {
                        if (res.code === 0 && res.data) {
                            var h = '<option value="">请选择楼栋</option>';
                            for (var i = 0; i < res.data.length; i++) {
                                h += '<option value="' + res.data[i].id + '">' + res.data[i].buildingName + '</option>';
                            }
                            $('#tfBuilding').html(h);
                        }
                    });
                    $('#tfBuilding').off('change').on('change', function() {
                        var bid = $(this).val();
                        if (!bid) { $('#tfRoom').html('<option value="">请先选择楼栋</option>'); $('#tfBed').html('<option value="">请先选择房间</option>'); return; }
                        $.get(ctx + '/room/available', {buildingId: bid}, function(res) {
                            if (res.code === 0 && res.data) {
                                var h = '<option value="">请选择房间</option>';
                                for (var i = 0; i < res.data.length; i++) h += '<option value="' + res.data[i].id + '">' + res.data[i].roomNumber + '</option>';
                                $('#tfRoom').html(h);
                                $('#tfBed').html('<option value="">请先选择房间</option>');
                            }
                        });
                    });
                    $('#tfRoom').off('change').on('change', function() {
                        var rid = $(this).val();
                        if (!rid) { $('#tfBed').html('<option value="">请先选择房间</option>'); return; }
                        $.get(ctx + '/bed/available', {roomId: rid}, function(res) {
                            if (res.code === 0 && res.data) {
                                var h = '<option value="">请选择床位</option>';
                                for (var i = 0; i < res.data.length; i++) h += '<option value="' + res.data[i].id + '">' + res.data[i].bedNumber + '</option>';
                                $('#tfBed').html(h);
                            }
                        });
                    });
                }
            });
        });
    }

    function doTransfer(id) {
        var newBedId = $('#tfBed').val();
        if (!newBedId) { layui.layer.msg('请选择目标床位', {icon: 7}); return; }
        $.ajax({
            url: ctx + '/checkin/transfer',
            type: 'POST',
            data: {id: id, newBedId: newBedId},
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    layui.layer.msg('调整成功', {icon: 1});
                    layui.layer.closeAll();
                    loadData(currentPage, pageSize);
                } else {
                    layui.layer.msg(res.msg || '调整失败', {icon: 2});
                }
            }
        });
    }

    $(function() { loadData(1, pageSize); });
</script>

</body>
</html>
