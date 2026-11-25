<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的首页</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body { height: 100%; background: #f0f2f5; font-family: "Microsoft YaHei", sans-serif; overflow: hidden; }
        .stu-dash {
            display: flex; flex-direction: column;
            height: 100vh; padding: 16px 20px; gap: 14px;
        }
        .welcome-bar {
            background: linear-gradient(135deg, #1890ff 0%, #096dd9 50%, #0050b3 100%);
            border-radius: 10px; padding: 20px 28px; color: #fff;
            display: flex; align-items: center; justify-content: space-between;
            flex-shrink: 0;
        }
        .welcome-bar .wl-left h2 { font-size: 20px; font-weight: 600; margin: 0 0 6px 0; }
        .welcome-bar .wl-left p { font-size: 13px; opacity: 0.85; margin: 0; }
        .welcome-bar .wl-right { display: flex; gap: 10px; }
        .quick-btn {
            background: rgba(255,255,255,0.2); border: 1px solid rgba(255,255,255,0.3);
            color: #fff; border-radius: 8px; padding: 10px 20px; cursor: pointer;
            font-size: 13px; display: flex; align-items: center; gap: 6px;
            transition: all 0.2s; text-decoration: none;
        }
        .quick-btn:hover { background: rgba(255,255,255,0.3); color: #fff; text-decoration: none; }

        .stat-row {
            display: flex; gap: 14px; flex-shrink: 0;
        }
        .stat-card {
            flex: 1; background: #fff; border-radius: 10px;
            padding: 16px 20px; display: flex; align-items: center; gap: 14px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
        }
        .stat-icon {
            width: 48px; height: 48px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px; color: #fff; flex-shrink: 0;
        }
        .stat-icon.ic-blue { background: linear-gradient(135deg, #1890ff, #096dd9); }
        .stat-icon.ic-orange { background: linear-gradient(135deg, #fa8c16, #d46b08); }
        .stat-icon.ic-green { background: linear-gradient(135deg, #52c41a, #389e0d); }
        .stat-icon.ic-red { background: linear-gradient(135deg, #f5222d, #cf1322); }
        .stat-info .stat-label { font-size: 12px; color: #8c8c8c; margin-bottom: 4px; }
        .stat-info .stat-value { font-size: 24px; font-weight: 700; color: #262626; line-height: 1; }

        .bottom-row {
            flex: 1; display: flex; gap: 14px; min-height: 0;
        }
        .info-panel {
            background: #fff; border-radius: 10px; padding: 16px 20px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            display: flex; flex-direction: column;
        }
        .info-panel.room-info { flex: 1; }
        .info-panel.notice-list { flex: 1.5; }
        .panel-head {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 12px; flex-shrink: 0;
        }
        .panel-head h3 {
            font-size: 15px; font-weight: 600; color: #262626; margin: 0;
            display: flex; align-items: center; gap: 6px;
        }
        .panel-head h3 i { color: #1890ff; }

        .room-detail { flex: 1; overflow-y: auto; }
        .room-row {
            display: flex; align-items: center; padding: 10px 0;
            border-bottom: 1px solid #f5f5f5; font-size: 13px;
        }
        .room-row:last-child { border-bottom: none; }
        .room-row .room-label { color: #8c8c8c; width: 80px; flex-shrink: 0; }
        .room-row .room-val { color: #262626; font-weight: 500; }
        .no-checkin {
            flex: 1; display: flex; flex-direction: column;
            align-items: center; justify-content: center; color: #bfbfbf;
        }
        .no-checkin i { font-size: 48px; margin-bottom: 12px; }
        .no-checkin p { font-size: 14px; }

        .notice-items { flex: 1; overflow-y: auto; }
        .notice-item {
            padding: 10px 0; border-bottom: 1px solid #f5f5f5;
            display: flex; align-items: flex-start; gap: 10px;
        }
        .notice-item:last-child { border-bottom: none; }
        .notice-dot {
            width: 8px; height: 8px; border-radius: 50%;
            background: #1890ff; flex-shrink: 0; margin-top: 6px;
        }
        .notice-body { flex: 1; min-width: 0; }
        .notice-body .notice-title {
            font-size: 13px; color: #262626; font-weight: 500;
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }
        .notice-body .notice-time { font-size: 12px; color: #bfbfbf; margin-top: 2px; }
        .no-notice {
            flex: 1; display: flex; align-items: center; justify-content: center;
            color: #bfbfbf; font-size: 14px;
        }
        .notice-modal-mask {
            position: fixed; left: 0; top: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.5); z-index: 9999;
            display: none; align-items: center; justify-content: center;
        }
        .notice-modal-mask.show { display: flex; }
        .notice-modal {
            background: #fff; border-radius: 8px; width: 640px; max-width: 92vw;
            max-height: 80vh; display: flex; flex-direction: column; overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .notice-modal-head {
            padding: 14px 20px; border-bottom: 1px solid #f0f0f0;
            display: flex; align-items: center; justify-content: space-between;
            font-size: 15px; font-weight: 600; color: #262626;
        }
        .notice-modal-close {
            cursor: pointer; font-size: 20px; color: #999; line-height: 1;
            border: none; background: transparent;
        }
        .notice-modal-close:hover { color: #f5222d; }
        .notice-modal-body { padding: 20px 25px; overflow-y: auto; }
        .notice-modal-body .nm-title {
            font-size: 18px; color: #333; text-align: center; margin: 0 0 12px;
        }
        .notice-modal-body .nm-meta {
            font-size: 12px; color: #999; text-align: center;
            border-bottom: 1px solid #f0f0f0; padding-bottom: 10px; margin-bottom: 15px;
        }
        .notice-modal-body .nm-meta span { margin: 0 10px; }
        .notice-modal-body .nm-content {
            font-size: 14px; color: #444; line-height: 1.8; min-height: 120px;
        }
    </style>
</head>
<body>

<div class="stu-dash">
    <div class="welcome-bar">
        <div class="wl-left">
            <h2 id="greetText">你好，同学</h2>
            <p>欢迎使用学生公寓服务平台，祝你生活愉快！</p>
        </div>
        <div class="wl-right">
            <a class="quick-btn" href="javascript:;" onclick="parent.navTo('/repair/page','我的报修')">
                <i class="fa fa-wrench"></i> 提交报修
            </a>
            <a class="quick-btn" href="javascript:;" onclick="parent.navTo('/notice/page','公告通知')">
                <i class="fa fa-bullhorn"></i> 查看公告
            </a>
        </div>
    </div>

    <div class="stat-row">
        <div class="stat-card">
            <div class="stat-icon ic-blue"><i class="fa fa-bed"></i></div>
            <div class="stat-info">
                <div class="stat-label">住宿状态</div>
                <div class="stat-value" id="checkInStatus" style="font-size:16px;">--</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon ic-orange"><i class="fa fa-wrench"></i></div>
            <div class="stat-info">
                <div class="stat-label">待处理报修</div>
                <div class="stat-value" id="repairPending">--</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon ic-green"><i class="fa fa-check-circle"></i></div>
            <div class="stat-info">
                <div class="stat-label">已完成报修</div>
                <div class="stat-value" id="repairDone">--</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon ic-red"><i class="fa fa-rmb"></i></div>
            <div class="stat-info">
                <div class="stat-label">待缴费用</div>
                <div class="stat-value" id="feeUnpaid">--</div>
            </div>
        </div>
    </div>

    <div class="bottom-row">
        <div class="info-panel room-info">
            <div class="panel-head">
                <h3><i class="fa fa-home"></i> 住宿信息</h3>
            </div>
            <div class="room-detail" id="roomDetail">
                <div class="no-checkin">
                    <i class="fa fa-inbox"></i>
                    <p>暂无住宿信息</p>
                </div>
            </div>
        </div>
        <div class="info-panel notice-list">
            <div class="panel-head">
                <h3><i class="fa fa-bullhorn"></i> 最新公告</h3>
            </div>
            <div class="notice-items" id="noticeItems">
                <div class="no-notice">暂无公告</div>
            </div>
        </div>
    </div>
</div>

<div class="notice-modal-mask" id="noticeModal" onclick="if(event.target===this)closeNoticeModal()">
    <div class="notice-modal">
        <div class="notice-modal-head">
            <span>公告详情</span>
            <button type="button" class="notice-modal-close" onclick="closeNoticeModal()">&times;</button>
        </div>
        <div class="notice-modal-body">
            <h3 class="nm-title" id="nmTitle"></h3>
            <div class="nm-meta" id="nmMeta"></div>
            <div class="nm-content" id="nmContent"></div>
        </div>
    </div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script>
    var ctx = '${pageContext.request.contextPath}';

    function formatDate(val) {
        if (!val) return '';
        var d = new Date(val);
        if (isNaN(d.getTime())) return val;
        return d.getFullYear() + '-' + ('0'+(d.getMonth()+1)).slice(-2) + '-' + ('0'+d.getDate()).slice(-2);
    }

    function getGreeting() {
        var h = new Date().getHours();
        if (h < 6) return '夜深了';
        if (h < 9) return '早上好';
        if (h < 12) return '上午好';
        if (h < 14) return '中午好';
        if (h < 18) return '下午好';
        return '晚上好';
    }

    $.ajax({
        url: ctx + '/dashboard/studentData',
        type: 'GET',
        dataType: 'json',
        success: function(res) {
            if (res.code !== 0 && res.code !== 200) return;
            var d = res.data;

            $('#greetText').text(getGreeting() + '，同学');

            if (d.hasCheckIn) {
                $('#checkInStatus').text('已入住').css('color', '#52c41a');
                var info = d.checkInInfo;
                if (info) {
                    var html = '';
                    html += '<div class="room-row"><span class="room-label">楼栋</span><span class="room-val">' + (info.buildingName || '--') + '</span></div>';
                    html += '<div class="room-row"><span class="room-label">房间号</span><span class="room-val">' + (info.roomNumber || '--') + '</span></div>';
                    html += '<div class="room-row"><span class="room-label">床位号</span><span class="room-val">' + (info.bedNumber || '--') + '</span></div>';
                    html += '<div class="room-row"><span class="room-label">入住时间</span><span class="room-val">' + formatDate(info.checkInTime) + '</span></div>';
                    html += '<div class="room-row"><span class="room-label">状态</span><span class="room-val" style="color:#52c41a;">在住</span></div>';
                    $('#roomDetail').html(html);
                }
            } else {
                $('#checkInStatus').text('未入住').css('color', '#f5222d');
            }

            $('#repairPending').text(d.repairPending || 0);
            $('#repairDone').text(d.repairDone || 0);
            $('#feeUnpaid').text(d.feeUnpaid || 0);

            if (d.notices && d.notices.length > 0) {
                var nHtml = '';
                for (var i = 0; i < d.notices.length; i++) {
                    var n = d.notices[i];
                    nHtml += '<div class="notice-item" style="cursor:pointer;" onclick="viewNotice(' + n.id + ')">';
                    nHtml += '<div class="notice-dot"></div>';
                    nHtml += '<div class="notice-body">';
                    nHtml += '<div class="notice-title">' + (n.title || '无标题') + '</div>';
                    nHtml += '<div class="notice-time">' + formatDate(n.createTime || n.publishTime) + '</div>';
                    nHtml += '</div></div>';
                }
                $('#noticeItems').html(nHtml);
            }
        }
    });

    function viewNotice(id) {
        $.get(ctx + '/notice/detail', { id: id }, function(res) {
            if (res.code !== 0 || !res.data) {
                alert(res.msg || '加载失败');
                return;
            }
            var n = res.data;
            var safeContent = (n.content || '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/\n/g, '<br>');
            $('#nmTitle').text(n.title || '');
            $('#nmMeta').html(
                '<span>发布人：' + (n.publisherName || '--') + '</span>' +
                '<span>发布范围：' + (n.publishScope || '--') + '</span>' +
                '<span>发布时间：' + formatDate(n.createTime) + '</span>'
            );
            $('#nmContent').html(safeContent);
            $('#noticeModal').addClass('show');
        }, 'json');
    }

    function closeNoticeModal() {
        $('#noticeModal').removeClass('show');
    }
</script>
</body>
</html>
