<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>访客管理</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 15px;
        }
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        .page-header h2 {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin: 0;
        }
        .search-bar {
            background: #fff;
            border-radius: 6px;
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
        }
        .search-bar select {
            width: 180px;
            height: 34px;
            font-size: 13px;
            border-radius: 4px;
            border: 1px solid #d9d9d9;
        }
        .search-bar input {
            width: 180px;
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
            color: #666;
            border-radius: 4px;
            font-size: 13px;
            padding: 6px 16px;
        }
        .btn-reset:hover {
            background: #f5f5f5;
            color: #333;
        }
        .btn-success-custom {
            background: #1890ff;
            border-color: #1890ff;
            color: #fff;
            border-radius: 4px;
            font-size: 13px;
            padding: 6px 16px;
        }
        .btn-success-custom:hover, .btn-success-custom:focus {
            background: #40a9ff;
            border-color: #40a9ff;
            color: #fff;
        }
        .table-container {
            background: #fff;
            border-radius: 6px;
            padding: 0;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .layui-table-cell {
            height: auto;
            line-height: 28px;
            padding: 8px 10px;
        }
        .layui-table th {
            background: #fafafa;
            color: #333;
            font-weight: 600;
            font-size: 13px;
        }
        .layui-table td {
            font-size: 13px;
            color: #555;
        }
        .status-tag {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 3px;
            font-size: 12px;
            line-height: 20px;
        }
        .status-visiting {
            background: #e6f7ff;
            color: #1890ff;
        }
        .status-left {
            background: #f0f0f0;
            color: #999;
        }
        .table-btn {
            padding: 3px 10px;
            font-size: 12px;
            border-radius: 3px;
            margin: 0 2px;
            cursor: pointer;
            border: none;
        }
        .table-btn-primary {
            background: #e6f7ff;
            color: #1890ff;
        }
        .table-btn-primary:hover {
            background: #bae7ff;
        }
        .table-btn-del {
            background: #fff1f0;
            color: #f5222d;
        }
        .table-btn-del:hover {
            background: #ffccc7;
        }
    </style>
</head>
<body>

<div class="page-header">
    <h2><i class="fa fa-address-book" style="color:#1890ff;margin-right:8px;"></i>访客管理</h2>
    <button class="btn btn-success-custom" onclick="openAdd()">
        <i class="fa fa-plus"></i> 登记访客
    </button>
</div>

<div class="search-bar">
    <input type="text" class="form-control" id="searchName" placeholder="请输入访客姓名">
    <select class="form-control" id="searchBuilding">
        <option value="">全部楼栋</option>
    </select>
    <select class="form-control" id="searchStatus">
        <option value="">全部状态</option>
        <option value="0">来访中</option>
        <option value="1">已离开</option>
    </select>
    <button class="btn btn-primary-custom" onclick="doSearch()">
        <i class="fa fa-search"></i> 搜索
    </button>
    <button class="btn btn-reset" onclick="doReset()">
        <i class="fa fa-refresh"></i> 重置
    </button>
</div>

<div class="table-container">
    <table id="dataTable" lay-filter="dataTable"></table>
</div>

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

    $.get(ctx + '/building/all', function(res) {
        if (res.code === 0 && res.data) {
            var html = '<option value="">全部楼栋</option>';
            for (var i = 0; i < res.data.length; i++) {
                html += '<option value="' + res.data[i].id + '">' + res.data[i].buildingName + '</option>';
            }
            $('#searchBuilding').html(html);
        }
    });

    layui.use(['table', 'layer'], function() {
        var table = layui.table;
        var layer = layui.layer;

        table.render({
            elem: '#dataTable',
            url: ctx + '/visitor/list',
            method: 'get',
            page: true,
            limit: 10,
            limits: [10, 20, 50],
            request: { pageName: 'page', limitName: 'limit' },
            parseData: function(res) {
                return { "code": res.code === 0 ? 0 : 1, "msg": res.msg || '', "count": res.count || 0, "data": res.data || [] };
            },
            cols: [[
                { field: 'visitorName', title: '访客姓名' },
                { field: 'idCard', title: '身份证号' },
                { field: 'visitorPhone', title: '手机号' },
                { field: 'reason', title: '来访事由' },
                { field: 'studentName', title: '被访学生' },
                { field: 'buildingName', title: '所属楼栋' },
                { field: 'visitTime', title: '来访时间', templet: function(d) { return formatDate(d.visitTime); } },
                { field: 'leaveTime', title: '离开时间', templet: function(d) { return formatDate(d.leaveTime); } },
                { field: 'status', title: '状态', align: 'center', templet: function(d) {
                    if (d.status == 0) return '<span class="status-tag status-visiting">来访中</span>';
                    return '<span class="status-tag status-left">已离开</span>';
                }},
                { title: '操作', align: 'center', templet: '#barTpl' }
            ]],
            skin: 'line',
            even: false,
            size: 'lg'
        });

        table.on('tool(dataTable)', function(obj) {
            var data = obj.data;
            if (obj.event === 'leave') {
                layer.confirm('确定登记该访客离开？', { icon: 3, title: '提示' }, function(index) {
                    $.post(ctx + '/visitor/leave', { id: data.id }, function(res) {
                        if (res.code === 0) {
                            layer.msg('操作成功', { icon: 1 });
                            table.reload('dataTable');
                        } else {
                            layer.msg(res.msg || '操作失败', { icon: 2 });
                        }
                    }, 'json');
                    layer.close(index);
                });
            } else if (obj.event === 'del') {
                layer.confirm('确定要删除该访客记录吗？', { icon: 3, title: '提示' }, function(index) {
                    $.post(ctx + '/visitor/delete', { id: data.id }, function(res) {
                        if (res.code === 0) {
                            layer.msg('删除成功', { icon: 1 });
                            table.reload('dataTable');
                        } else {
                            layer.msg(res.msg || '删除失败', { icon: 2 });
                        }
                    }, 'json');
                    layer.close(index);
                });
            }
        });

        window.doSearch = function() {
            table.reload('dataTable', {
                page: { curr: 1 },
                where: {
                    visitorName: $('#searchName').val().trim(),
                    buildingId: $('#searchBuilding').val(),
                    status: $('#searchStatus').val()
                }
            });
        };

        window.doReset = function() {
            $('#searchName').val('');
            $('#searchBuilding').val('');
            $('#searchStatus').val('');
            doSearch();
        };

        window.openAdd = function() {
            layer.open({
                type: 2,
                title: '登记访客',
                area: ['680px', '520px'],
                content: ctx + '/visitor/form',
                end: function() { table.reload('dataTable'); }
            });
        };
    });
</script>

<script type="text/html" id="barTpl">
    {{# if(d.status == 0){ }}
    <button class="table-btn table-btn-primary" lay-event="leave"><i class="fa fa-sign-out"></i> 登记离开</button>
    {{# } }}
    <button class="table-btn table-btn-del" lay-event="del"><i class="fa fa-trash"></i> 删除</button>
</script>

</body>
</html>
