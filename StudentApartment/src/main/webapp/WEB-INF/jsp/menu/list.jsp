<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>菜单管理</title>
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
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .table-container table {
            width: 100%;
            border-collapse: collapse;
        }
        .table-container th {
            background: #fafafa;
            color: #333;
            font-weight: 600;
            font-size: 13px;
            padding: 12px 10px;
            border-bottom: 1px solid #e8e8e8;
            text-align: left;
        }
        .table-container td {
            font-size: 13px;
            color: #555;
            padding: 10px;
            border-bottom: 1px solid #f0f0f0;
        }
        .table-container tr:hover td {
            background: #fafafa;
        }
        .status-tag {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 3px;
            font-size: 12px;
            line-height: 20px;
        }
        .status-normal { background: #f6ffed; color: #52c41a; }
        .status-disabled { background: #fff1f0; color: #f5222d; }
        .type-tag {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 3px;
            font-size: 12px;
            line-height: 20px;
        }
        .type-M { background: #e6f7ff; color: #1890ff; }
        .type-C { background: #f6ffed; color: #52c41a; }
        .type-F { background: #fffbe6; color: #faad14; }
        .table-btn {
            padding: 3px 10px;
            font-size: 12px;
            border-radius: 3px;
            margin: 0 2px;
            cursor: pointer;
            border: none;
        }
        .table-btn-edit { background: #e6f7ff; color: #1890ff; }
        .table-btn-edit:hover { background: #bae7ff; }
        .table-btn-del { background: #fff1f0; color: #f5222d; }
        .table-btn-del:hover { background: #ffccc7; }
        .menu-indent { display: inline-block; }
    </style>
</head>
<body>

<div class="page-header">
    <h2><i class="fa fa-list" style="color:#1890ff;margin-right:8px;"></i>菜单管理</h2>
    <button class="btn btn-success-custom" onclick="openAdd()">
        <i class="fa fa-plus"></i> 新增菜单
    </button>
</div>

<div class="table-container">
    <table>
        <thead>
            <tr>
                <th>菜单名称</th>
                <th>菜单类型</th>
                <th>URL</th>
                <th>图标</th>
                <th>排序</th>
                <th>可见</th>
                <th>状态</th>
                <th>创建时间</th>
                <th style="text-align:center;">操作</th>
            </tr>
        </thead>
        <tbody id="menuBody"></tbody>
    </table>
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

    function getTypeLabel(menuType) {
        if (menuType === 0 || menuType === 'M') return '<span class="type-tag type-M">目录</span>';
        if (menuType === 1 || menuType === 'C') return '<span class="type-tag type-C">菜单</span>';
        if (menuType === 2 || menuType === 'F') return '<span class="type-tag type-F">按钮</span>';
        return '-';
    }

    function flattenMenus(menus, level) {
        var rows = [];
        for (var i = 0; i < menus.length; i++) {
            var menu = menus[i];
            menu._level = level;
            rows.push(menu);
            if (menu.children && menu.children.length > 0) {
                var children = flattenMenus(menu.children, level + 1);
                rows = rows.concat(children);
            }
        }
        return rows;
    }

    function renderTable(menus) {
        var flat = flattenMenus(menus, 0);
        var html = '';
        for (var i = 0; i < flat.length; i++) {
            var m = flat[i];
            var indent = '';
            for (var j = 0; j < m._level; j++) {
                indent += '<span style="display:inline-block;width:20px;"></span>';
            }
            var prefix = m._level > 0 ? '├─ ' : '';

            html += '<tr>';
            html += '<td><span class="menu-indent">' + indent + prefix;
            if (m.icon) html += '<i class="' + m.icon + '" style="margin-right:6px;color:#1890ff;"></i>';
            html += m.menuName + '</span></td>';
            html += '<td>' + getTypeLabel(m.menuType) + '</td>';
            html += '<td>' + (m.url || '-') + '</td>';
            html += '<td>' + (m.icon ? '<i class="' + m.icon + '"></i> ' + m.icon : '-') + '</td>';
            html += '<td>' + (m.orderNum != null ? m.orderNum : '-') + '</td>';
            html += '<td>' + (m.visible == 0 ? '是' : '否') + '</td>';
            html += '<td>' + (m.status == 0 ? '<span class="status-tag status-normal">正常</span>' : '<span class="status-tag status-disabled">停用</span>') + '</td>';
            html += '<td>' + formatDate(m.createTime) + '</td>';
            html += '<td style="text-align:center;">';
            html += '<button class="table-btn table-btn-edit" onclick="openEdit(' + m.id + ')"><i class="fa fa-edit"></i> 编辑</button>';
            html += '<button class="table-btn table-btn-del" onclick="doDelete(' + m.id + ')"><i class="fa fa-trash"></i> 删除</button>';
            html += '</td>';
            html += '</tr>';
        }
        $('#menuBody').html(html);
    }

    function loadMenus() {
        $.get(ctx + '/menu/tree', function(res) {
            if (res.code === 0 && res.data) {
                renderTable(res.data);
            }
        });
    }

    $(function() { loadMenus(); });

    function openAdd() {
        layui.layer.open({
            type: 2,
            title: '新增菜单',
            area: ['680px', '560px'],
            content: ctx + '/menu/form',
            end: function() { loadMenus(); }
        });
    }

    function openEdit(id) {
        layui.layer.open({
            type: 2,
            title: '编辑菜单',
            area: ['680px', '560px'],
            content: ctx + '/menu/form?id=' + id,
            end: function() { loadMenus(); }
        });
    }

    function doDelete(id) {
        layui.layer.confirm('确定要删除该菜单吗？', { icon: 3, title: '提示' }, function(index) {
            $.post(ctx + '/menu/delete', { id: id }, function(res) {
                if (res.code === 0) {
                    layui.layer.msg('删除成功', { icon: 1 });
                    loadMenus();
                } else {
                    layui.layer.msg(res.msg || '删除失败', { icon: 2 });
                }
            }, 'json');
            layui.layer.close(index);
        });
    }
</script>

</body>
</html>
