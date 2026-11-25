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
    <title>${isStudent ? '我的报修' : '报修管理'}</title>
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
        .status-pending { background: #fff1f0; color: #f5222d; }
        .status-processing { background: #fffbe6; color: #faad14; }
        .status-done { background: #f6ffed; color: #52c41a; }
        .status-rejected { background: #f0f0f0; color: #888; }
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
        .table-btn-primary:hover { background: #bae7ff; }
        .table-btn-del {
            background: #fff1f0;
            color: #f5222d;
        }
        .table-btn-del:hover { background: #ffccc7; }
        .img-thumb {
            width: 40px;
            height: 40px;
            object-fit: cover;
            border-radius: 4px;
            cursor: pointer;
            border: 1px solid #d9d9d9;
        }
        .handle-form .form-group { margin-bottom: 15px; }
        .handle-form label { font-size: 13px; font-weight: 600; color: #333; display: block; margin-bottom: 6px; }
        .handle-form textarea { width: 100%; min-height: 100px; border: 1px solid #d9d9d9; border-radius: 4px; padding: 8px; font-size: 13px; resize: vertical; }
        .handle-form textarea:focus { border-color: #1890ff; outline: none; box-shadow: 0 0 0 2px rgba(24,144,255,0.15); }
    </style>
</head>
<body>

<div class="page-header">
    <h2><i class="fa fa-wrench" style="color:#1890ff;margin-right:8px;"></i>${isStudent ? '我的报修' : '报修管理'}</h2>
    <button class="btn btn-success-custom" onclick="openAdd()">
        <i class="fa fa-plus"></i> 提交报修
    </button>
</div>

<div class="search-bar">
    <select class="form-control" id="searchType">
        <option value="">全部类型</option>
        <option value="水电">水电</option>
        <option value="家具">家具</option>
        <option value="网络">网络</option>
        <option value="门窗">门窗</option>
        <option value="其他">其他</option>
    </select>
    <select class="form-control" id="searchStatus">
        <option value="">全部状态</option>
        <option value="0">待处理</option>
        <option value="1">处理中</option>
        <option value="2">已完成</option>
        <option value="3">已驳回</option>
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
    var isStudent = ${isStudent};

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

    layui.use(['table', 'layer'], function() {
        var table = layui.table;
        var layer = layui.layer;

        table.render({
            elem: '#dataTable',
            url: ctx + '/repair/list',
            method: 'get',
            page: true,
            limit: 10,
            limits: [10, 20, 50],
            request: { pageName: 'page', limitName: 'limit' },
            parseData: function(res) {
                return { "code": res.code === 0 ? 0 : 1, "msg": res.msg || '', "count": res.count || 0, "data": res.data || [] };
            },
            cols: [function() {
                var c = [];
                if (!isStudent) c.push({ field: 'studentName', title: '学生姓名' });
                c.push({ field: 'buildingName', title: '所在楼栋' });
                c.push({ field: 'roomNumber', title: '房间号' });
                c.push({ field: 'repairType', title: '报修类型' });
                c.push({ field: 'description', title: '报修描述' });
                c.push({ field: 'images', title: '图片', align: 'center', templet: function(d) {
                    if (d.images) return '<img src="' + ctx + '/file/preview?path=' + d.images + '" class="img-thumb" onclick="previewImg(this.src)">';
                    return '-';
                }});
                c.push({ field: 'handlerName', title: '处理人' });
                c.push({ field: 'handleResult', title: '处理结果' });
                c.push({ field: 'status', title: '状态', align: 'center', templet: function(d) {
                    if (d.status == 0) return '<span class="status-tag status-pending">待处理</span>';
                    if (d.status == 1) return '<span class="status-tag status-processing">处理中</span>';
                    if (d.status == 3) return '<span class="status-tag status-rejected">已驳回</span>';
                    return '<span class="status-tag status-done">已完成</span>';
                }});
                c.push({ field: 'createTime', title: '创建时间', templet: function(d) { return formatDate(d.createTime); } });
                if (!isStudent) c.push({ title: '操作', align: 'center', templet: '#barTpl' });
                return c;
            }()],
            skin: 'line',
            even: false,
            size: 'lg'
        });

        table.on('tool(dataTable)', function(obj) {
            var data = obj.data;
            if (obj.event === 'handle') {
                openHandle(data.id);
            } else if (obj.event === 'del') {
                layer.confirm('确定要删除该报修记录吗？', { icon: 3, title: '提示' }, function(index) {
                    $.post(ctx + '/repair/delete', { id: data.id }, function(res) {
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
                    repairType: $('#searchType').val(),
                    status: $('#searchStatus').val()
                }
            });
        };

        window.doReset = function() {
            $('#searchType').val('');
            $('#searchStatus').val('');
            doSearch();
        };

        window.openAdd = function() {
            layer.open({
                type: 2,
                title: '新增报修',
                area: ['680px', '560px'],
                content: ctx + '/repair/form',
                end: function() { table.reload('dataTable'); }
            });
        };

        window.openHandle = function(id) {
            layer.open({
                type: 1,
                title: '处理报修',
                area: ['500px', '360px'],
                content: '<div class="handle-form" style="padding:20px;">' +
                    '<div class="form-group"><label>处理操作</label>' +
                    '<select id="handleStatus" class="form-control" style="width:100%;height:34px;border:1px solid #d9d9d9;border-radius:4px;font-size:13px;">' +
                    '<option value="2">已完成</option>' +
                    '<option value="3">驳回</option>' +
                    '</select></div>' +
                    '<div class="form-group"><label>处理结果</label>' +
                    '<textarea id="handleResult" placeholder="请输入处理结果"></textarea></div>' +
                    '<div style="text-align:center;padding-top:10px;">' +
                    '<button class="btn" style="background:#fff;border:1px solid #d9d9d9;color:#666;padding:6px 24px;border-radius:4px;margin-right:10px;" onclick="layer.closeAll()">取消</button>' +
                    '<button class="btn" style="background:#1890ff;border-color:#1890ff;color:#fff;padding:6px 24px;border-radius:4px;" onclick="doHandle(' + id + ')">确定</button>' +
                    '</div></div>',
                end: function() { table.reload('dataTable'); }
            });
        };

        window.doHandle = function(id) {
            var result = $('#handleResult').val().trim();
            var status = $('#handleStatus').val();
            if (!result) { layer.msg('请输入处理结果', { icon: 7 }); return; }
            $.post(ctx + '/repair/handle', { id: id, handleResult: result, status: status }, function(res) {
                if (res.code === 0) {
                    layer.msg('处理成功', { icon: 1 });
                    layer.closeAll();
                } else {
                    layer.msg(res.msg || '处理失败', { icon: 2 });
                }
            }, 'json');
        };
    });

    function previewImg(src) {
        layui.layer.open({
            type: 1,
            title: false,
            closeBtn: 1,
            area: ['auto'],
            skin: 'layui-layer-nobg',
            shadeClose: true,
            content: '<img src="' + src + '" style="max-width:600px;max-height:500px;">'
        });
    }
</script>

<script type="text/html" id="barTpl">
    {{# if(!isStudent && (d.status == 0 || d.status == 1)){ }}
    <button class="table-btn table-btn-primary" lay-event="handle"><i class="fa fa-cog"></i> 处理</button>
    {{# } }}
    {{# if(!isStudent){ }}
    <button class="table-btn table-btn-del" lay-event="del"><i class="fa fa-trash"></i> 删除</button>
    {{# } }}
</script>

</body>
</html>
