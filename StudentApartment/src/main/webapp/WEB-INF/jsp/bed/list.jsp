<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>床位管理</title>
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
        .table-btn-del { background: #fff1f0; color: #f5222d; }
        .table-btn-del:hover { background: #ffa39e; color: #fff; }
        .status-tag {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 3px;
            font-size: 12px;
            line-height: 20px;
        }
        .status-free { background: #f6ffed; color: #52c41a; }
        .status-used { background: #e6f7ff; color: #1890ff; }
        .status-repair { background: #f5f5f5; color: #999; }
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
    <h2><i class="fa fa-bed" style="color:#1890ff;margin-right:8px;"></i>床位管理</h2>
</div>

<div class="search-bar">
    <select class="form-control" id="searchBuilding">
        <option value="">全部楼栋</option>
    </select>
    <select class="form-control" id="searchRoom">
        <option value="">全部房间</option>
    </select>
    <select class="form-control" id="searchStatus">
        <option value="">全部状态</option>
        <option value="0">空闲</option>
        <option value="1">已入住</option>
        <option value="2">维修</option>
    </select>
    <button class="btn btn-primary-custom" onclick="doSearch()">
        <i class="fa fa-search"></i> 搜索
    </button>
    <button class="btn btn-reset" onclick="doReset()">
        <i class="fa fa-refresh"></i> 重置
    </button>
</div>

<div class="toolbar">
    <button class="btn btn-primary-custom" onclick="openAdd()">
        <i class="fa fa-plus"></i> 新增
    </button>
</div>

<div class="table-container">
    <table class="table table-hover table-bordered" id="dataTable">
        <thead>
            <tr>
                <th>所属楼栋</th>
                <th>房间号</th>
                <th>床位号</th>
                <th>状态</th>
                <th>创建时间</th>
                <th>操作</th>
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

    function formatBedStatus(val) {
        if (val == 0) return '<span class="status-tag status-free">空闲</span>';
        if (val == 1) return '<span class="status-tag status-used">已入住</span>';
        if (val == 2) return '<span class="status-tag status-repair">维修</span>';
        return '<span class="status-tag">' + val + '</span>';
    }

    function loadBuildings() {
        $.ajax({
            url: ctx + '/building/all',
            type: 'GET',
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">全部楼栋</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        html += '<option value="' + res.data[i].id + '">' + res.data[i].buildingName + '</option>';
                    }
                    $('#searchBuilding').html(html);
                }
            }
        });
    }

    function loadRoomsByBuilding(buildingId, targetSelect, defaultText) {
        var $sel = $(targetSelect);
        $sel.html('<option value="">' + (defaultText || '全部房间') + '</option>');
        if (!buildingId) return;
        $.ajax({
            url: ctx + '/room/byBuilding',
            type: 'GET',
            data: {buildingId: buildingId},
            dataType: 'json',
            success: function(res) {
                if (res.code === 0 && res.data) {
                    var html = '<option value="">' + (defaultText || '全部房间') + '</option>';
                    for (var i = 0; i < res.data.length; i++) {
                        html += '<option value="' + res.data[i].id + '">' + res.data[i].roomNumber + '</option>';
                    }
                    $sel.html(html);
                }
            }
        });
    }

    $('#searchBuilding').change(function() {
        loadRoomsByBuilding($(this).val(), '#searchRoom', '全部房间');
    });

    function loadData(page, limit) {
        currentPage = page || 1;
        pageSize = limit || pageSize;
        $.ajax({
            url: ctx + '/bed/list',
            type: 'GET',
            data: {
                roomId: $('#searchRoom').val(),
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
            html += '<tr>' +
                '<td>' + (row.buildingName || '') + '</td>' +
                '<td>' + (row.roomNumber || '') + '</td>' +
                '<td>' + (row.bedNumber || '') + '</td>' +
                '<td>' + formatBedStatus(row.status) + '</td>' +
                '<td>' + formatDate(row.createTime) + '</td>' +
                '<td>' +
                    '<button class="table-btn table-btn-edit" onclick="openEdit(' + row.id + ')"><i class="fa fa-edit"></i> 编辑</button>' +
                    '<button class="table-btn table-btn-del" onclick="doDelete(' + row.id + ')"><i class="fa fa-trash"></i> 删除</button>' +
                '</td>' +
                '</tr>';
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
        $('#searchBuilding').val('');
        $('#searchRoom').html('<option value="">全部房间</option>');
        $('#searchStatus').val('');
        doSearch();
    }

    function openAdd() {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.open({
                type: 2,
                title: '新增床位',
                area: ['700px', '450px'],
                content: ctx + '/bed/form',
                end: function() { loadData(currentPage, pageSize); }
            });
        });
    }

    function openEdit(id) {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.open({
                type: 2,
                title: '编辑床位',
                area: ['700px', '450px'],
                content: ctx + '/bed/form?id=' + id,
                end: function() { loadData(currentPage, pageSize); }
            });
        });
    }

    function doDelete(id) {
        layui.use('layer', function() {
            var layer = layui.layer;
            layer.confirm('确定要删除该床位吗？', {icon: 3, title: '提示'}, function(index) {
                $.ajax({
                    url: ctx + '/bed/delete',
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

    $(function() {
        loadBuildings();
        loadData(1, pageSize);
    });
</script>

</body>
</html>
