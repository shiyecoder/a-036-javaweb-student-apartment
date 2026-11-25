<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>分配菜单</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/css/layui.css">
    <style>
        body {
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
            background: #fff;
            margin: 0;
            padding: 20px 25px;
        }
        .tree-container {
            border: 1px solid #d9d9d9;
            border-radius: 4px;
            padding: 15px;
            max-height: 380px;
            overflow-y: auto;
            background: #fafafa;
        }
        .tree-container::-webkit-scrollbar {
            width: 6px;
        }
        .tree-container::-webkit-scrollbar-thumb {
            background: #d9d9d9;
            border-radius: 3px;
        }
        .tree-item {
            padding: 4px 0;
            display: flex;
            align-items: center;
        }
        .tree-item input[type="checkbox"] {
            margin-right: 8px;
            cursor: pointer;
        }
        .tree-item label {
            font-size: 13px;
            color: #333;
            cursor: pointer;
            margin: 0;
            font-weight: normal;
        }
        .tree-item .parent-label {
            font-weight: 600;
            color: #333;
        }
        .tree-children {
            padding-left: 24px;
        }
        .tree-grandchildren {
            padding-left: 24px;
        }
        .form-footer {
            text-align: center;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #f0f0f0;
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
        .toolbar {
            margin-bottom: 10px;
        }
        .toolbar a {
            font-size: 13px;
            color: #1890ff;
            cursor: pointer;
            margin-right: 15px;
            text-decoration: none;
        }
        .toolbar a:hover {
            color: #40a9ff;
        }
    </style>
</head>
<body>

<div class="toolbar">
    <a onclick="checkAll()"><i class="fa fa-check-square-o"></i> 全选</a>
    <a onclick="uncheckAll()"><i class="fa fa-square-o"></i> 取消全选</a>
</div>

<div class="tree-container" id="menuTree"></div>

<div class="form-footer">
    <button type="button" class="btn btn-cancel" onclick="closeForm()">取 消</button>
    <button type="button" class="btn btn-submit" onclick="submitAssign()">确 定</button>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/layui/2.8.0/layui.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';
    var roleId = '${param.roleId}';
    var checkedIds = [];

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

    function filterMenuTree(menus) {
        var result = [];
        for (var i = 0; i < menus.length; i++) {
            if (menus[i].menuName === '菜单管理') continue;
            var item = $.extend({}, menus[i]);
            if (item.children && item.children.length > 0) {
                item.children = filterMenuTree(item.children);
            }
            result.push(item);
        }
        return result;
    }

    function renderTree(menus, container, level) {
        for (var i = 0; i < menus.length; i++) {
            var menu = menus[i];
            var isChecked = checkedIds.indexOf(menu.id) > -1 ? ' checked' : '';
            var labelClass = (level === 0) ? 'parent-label' : '';
            var wrapClass = (level === 0) ? '' : (level === 1 ? 'tree-children' : 'tree-grandchildren');

            var itemHtml = '<div class="' + wrapClass + '">' +
                '<div class="tree-item">' +
                '<input type="checkbox" id="menu_' + menu.id + '" value="' + menu.id + '"' + isChecked +
                ' data-parent-id="' + (menu.parentId || 0) + '"' +
                ' onchange="toggleChildren(this)">' +
                '<label for="menu_' + menu.id + '" class="' + labelClass + '">' +
                (menu.icon ? '<i class="' + menu.icon + '" style="margin-right:6px;color:#1890ff;"></i>' : '') +
                menu.menuName + '</label>' +
                '</div>';

            if (menu.children && menu.children.length > 0) {
                itemHtml += '<div class="children-of-' + menu.id + '">';
                var childContainer = $(itemHtml);
                container.append(childContainer);
                renderTree(menu.children, childContainer.find('.children-of-' + menu.id), level + 1);
                childContainer.append('</div>');
            } else {
                itemHtml += '</div>';
                container.append(itemHtml);
            }
        }
    }

    function buildTreeHtml(menus, level) {
        var html = '';
        for (var i = 0; i < menus.length; i++) {
            var menu = menus[i];
            var isChecked = checkedIds.indexOf(menu.id) > -1 ? ' checked' : '';
            var labelClass = (level === 0) ? 'parent-label' : '';
            var wrapClass = (level === 1) ? 'tree-children' : (level >= 2 ? 'tree-grandchildren' : '');

            html += '<div class="' + wrapClass + '">';
            html += '<div class="tree-item">';
            html += '<input type="checkbox" id="menu_' + menu.id + '" value="' + menu.id + '"' + isChecked;
            html += ' data-parent-id="' + (menu.parentId || 0) + '"';
            html += ' onchange="toggleChildren(this)">';
            html += '<label for="menu_' + menu.id + '" class="' + labelClass + '">';
            if (menu.icon) html += '<i class="' + menu.icon + '" style="margin-right:6px;color:#1890ff;"></i>';
            html += menu.menuName + '</label>';
            html += '</div>';

            if (menu.children && menu.children.length > 0) {
                html += buildTreeHtml(menu.children, level + 1);
            }
            html += '</div>';
        }
        return html;
    }

    function toggleChildren(el) {
        var $el = $(el);
        var isChecked = $el.is(':checked');
        $el.closest('.tree-item').nextAll().find('input[type="checkbox"]').prop('checked', isChecked);
        var $wrapper = $el.closest('div[class^="tree"]').parent();
        $wrapper.find('input[type="checkbox"]').not($el).each(function() {
            if ($(this).closest('.tree-item').parent().parent().find('> .tree-item > input').is($el)) {
                $(this).prop('checked', isChecked);
            }
        });
        $el.parent().siblings().find('input[type="checkbox"]').prop('checked', isChecked);
    }

    function checkAll() {
        $('#menuTree input[type="checkbox"]').prop('checked', true);
    }

    function uncheckAll() {
        $('#menuTree input[type="checkbox"]').prop('checked', false);
    }

    $(function() {
        $.get(ctx + '/role/menuIds', { roleId: roleId }, function(res1) {
            if (res1.code === 0 && res1.data) {
                checkedIds = res1.data;
            }
            $.get(ctx + '/menu/tree', function(res2) {
                if (res2.code === 0 && res2.data) {
                    var filtered = filterMenuTree(res2.data);
                    var html = buildTreeHtml(filtered, 0);
                    $('#menuTree').html(html);
                }
            });
        });
    });

    function submitAssign() {
        var ids = [];
        $('#menuTree input[type="checkbox"]:checked').each(function() {
            ids.push($(this).val());
        });
        $.ajax({
            url: ctx + '/role/assignMenu',
            type: 'POST',
            data: { roleId: roleId, menuIds: ids.join(',') },
            dataType: 'json',
            success: function(res) {
                if (res.code === 0) {
                    layui.layer.msg('分配成功', {icon: 1});
                    setTimeout(function() {
                        var index = parent.layer.getFrameIndex(window.name);
                        parent.layer.close(index);
                    }, 800);
                } else {
                    layui.layer.msg(res.msg || '分配失败', {icon: 2});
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
