<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>首页</title>
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body { height: 100%; background: #f0f2f5; font-family: "Microsoft YaHei", "PingFang SC", sans-serif; overflow: hidden; }
        .dashboard-wrap {
            display: flex;
            flex-direction: column;
            height: 100vh;
            padding: 10px;
            gap: 10px;
        }
        .summary-row {
            display: flex;
            gap: 10px;
            flex-shrink: 0;
        }
        .summary-row > div { flex: 1; min-width: 0; }
        .summary-card {
            border-radius: 6px;
            padding: 10px 14px;
            color: #fff;
            display: flex;
            align-items: center;
            height: 68px;
        }
        .summary-card .card-icon {
            font-size: 28px;
            width: 42px;
            height: 42px;
            line-height: 42px;
            text-align: center;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            margin-right: 12px;
            flex-shrink: 0;
        }
        .summary-card .card-info h4 {
            font-size: 12px;
            font-weight: 400;
            opacity: 0.85;
            margin: 0 0 3px 0;
        }
        .summary-card .card-info .card-value {
            font-size: 22px;
            font-weight: 600;
            line-height: 1;
        }
        .bg-blue { background: linear-gradient(135deg, #1890ff, #2f54eb); }
        .bg-green { background: linear-gradient(135deg, #52c41a, #389e0d); }
        .bg-teal { background: linear-gradient(135deg, #13c2c2, #08979c); }
        .bg-red { background: linear-gradient(135deg, #f5222d, #cf1322); }
        .charts-area {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 10px;
            min-height: 0;
        }
        .chart-row {
            flex: 1;
            display: flex;
            gap: 10px;
            min-height: 0;
        }
        .chart-row > div { flex: 1; min-width: 0; }
        .chart-row.row-3 > div { flex: 1; }
        .chart-row.row-4 > div { flex: 1; }
        .chart-panel {
            background: #fff;
            border-radius: 6px;
            padding: 10px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
            display: flex;
            flex-direction: column;
            height: 100%;
        }
        .chart-panel .panel-title {
            font-size: 13px;
            font-weight: 600;
            color: #001529;
            margin: 0 0 6px 0;
            padding-left: 4px;
            border-left: 3px solid #1890ff;
            flex-shrink: 0;
        }
        .chart-container { width: 100%; flex: 1; min-height: 0; }
    </style>
</head>
<body>

<div class="dashboard-wrap">
    <div class="summary-row">
        <div>
            <div class="summary-card bg-blue">
                <div class="card-icon"><i class="fa fa-building"></i></div>
                <div class="card-info">
                    <h4>楼栋总数</h4>
                    <span class="card-value" id="buildingCount">--</span>
                </div>
            </div>
        </div>
        <div>
            <div class="summary-card bg-green">
                <div class="card-icon"><i class="fa fa-home"></i></div>
                <div class="card-info">
                    <h4>房间总数</h4>
                    <span class="card-value" id="roomCount">--</span>
                </div>
            </div>
        </div>
        <div>
            <div class="summary-card bg-teal">
                <div class="card-icon"><i class="fa fa-users"></i></div>
                <div class="card-info">
                    <h4>在住学生</h4>
                    <span class="card-value" id="studentCount">--</span>
                </div>
            </div>
        </div>
        <div>
            <div class="summary-card bg-red">
                <div class="card-icon"><i class="fa fa-wrench"></i></div>
                <div class="card-info">
                    <h4>待处理报修</h4>
                    <span class="card-value" id="repairPendingCount">--</span>
                </div>
            </div>
        </div>
    </div>

    <div class="charts-area">
        <div class="chart-row row-3">
            <div>
                <div class="chart-panel">
                    <div class="panel-title">各楼栋入住率</div>
                    <div id="chartOccupancy" class="chart-container"></div>
                </div>
            </div>
            <div>
                <div class="chart-panel">
                    <div class="panel-title">报修状态分布</div>
                    <div id="chartRepairStatus" class="chart-container"></div>
                </div>
            </div>
            <div>
                <div class="chart-panel">
                    <div class="panel-title">报修类型统计</div>
                    <div id="chartRepairType" class="chart-container"></div>
                </div>
            </div>
        </div>

        <div class="chart-row row-4">
            <div>
                <div class="chart-panel">
                    <div class="panel-title">各楼栋学生人数</div>
                    <div id="chartBuildingStudents" class="chart-container"></div>
                </div>
            </div>
            <div>
                <div class="chart-panel">
                    <div class="panel-title">月度入住/退宿趋势</div>
                    <div id="chartCheckInOut" class="chart-container"></div>
                </div>
            </div>
            <div>
                <div class="chart-panel">
                    <div class="panel-title">访客登记月度趋势</div>
                    <div id="chartVisitor" class="chart-container"></div>
                </div>
            </div>
            <div>
                <div class="chart-panel">
                    <div class="panel-title">公告发布趋势</div>
                    <div id="chartNotice" class="chart-container"></div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script src="https://cdn.bootcdn.net/ajax/libs/echarts/5.4.3/echarts.min.js"></script>
<script>
    var colorPalette = ['#1890ff', '#52c41a', '#13c2c2', '#2f54eb', '#faad14', '#f5222d', '#36cfc9'];

    var chartOccupancy = echarts.init(document.getElementById('chartOccupancy'));
    var chartRepairStatus = echarts.init(document.getElementById('chartRepairStatus'));
    var chartRepairType = echarts.init(document.getElementById('chartRepairType'));
    var chartBuildingStudents = echarts.init(document.getElementById('chartBuildingStudents'));
    var chartCheckInOut = echarts.init(document.getElementById('chartCheckInOut'));
    var chartVisitor = echarts.init(document.getElementById('chartVisitor'));
    var chartNotice = echarts.init(document.getElementById('chartNotice'));

    function renderOccupancy(data) {
        var names = [], rates = [];
        for (var i = 0; i < data.length; i++) {
            names.push(data[i].buildingName);
            rates.push(data[i].rate);
        }
        chartOccupancy.setOption({
            color: colorPalette,
            tooltip: { trigger: 'axis', formatter: '{b}: {c}%' },
            grid: { left: 40, right: 20, top: 10, bottom: 24 },
            xAxis: { type: 'category', data: names, axisLabel: { fontSize: 10, interval: 0, rotate: names.length > 6 ? 30 : 0 } },
            yAxis: { type: 'value', max: 100, axisLabel: { fontSize: 10, formatter: '{value}%' } },
            series: [{
                type: 'bar',
                data: rates,
                barMaxWidth: 30,
                itemStyle: {
                    color: function(p) { return p.value >= 90 ? '#f5222d' : p.value >= 70 ? '#faad14' : '#1890ff'; }
                },
                label: { show: true, position: 'top', fontSize: 10, formatter: '{c}%' }
            }]
        });
    }

    function renderBuildingStudents(data) {
        var names = [], counts = [];
        for (var i = 0; i < data.length; i++) {
            names.push(data[i].buildingName);
            counts.push(data[i].usedBeds);
        }
        chartBuildingStudents.setOption({
            color: colorPalette,
            tooltip: { trigger: 'axis', formatter: '{b}: {c}人' },
            grid: { left: 40, right: 20, top: 10, bottom: 24 },
            xAxis: { type: 'category', data: names, axisLabel: { fontSize: 10, interval: 0, rotate: names.length > 6 ? 30 : 0 } },
            yAxis: { type: 'value', axisLabel: { fontSize: 10 }, minInterval: 1 },
            series: [{
                type: 'bar',
                data: counts,
                barMaxWidth: 30,
                itemStyle: { color: '#2f54eb' },
                label: { show: true, position: 'top', fontSize: 10, formatter: '{c}' }
            }]
        });
    }

    function renderPie(chart, data, title) {
        chart.setOption({
            color: colorPalette,
            tooltip: { trigger: 'item', formatter: '{b}: {c} ({d}%)' },
            legend: { bottom: 0, textStyle: { fontSize: 10 }, itemWidth: 12, itemHeight: 8 },
            series: [{
                type: 'pie',
                radius: ['35%', '60%'],
                center: ['50%', '42%'],
                data: data,
                label: { fontSize: 10, formatter: '{b}\n{d}%' },
                emphasis: { itemStyle: { shadowBlur: 6, shadowOffsetX: 0, shadowColor: 'rgba(0,0,0,0.2)' } }
            }]
        });
    }

    function renderLine(chart, xData, seriesList) {
        var series = [];
        for (var i = 0; i < seriesList.length; i++) {
            series.push({
                name: seriesList[i].name,
                type: 'line',
                smooth: true,
                symbol: 'circle',
                symbolSize: 5,
                data: seriesList[i].data,
                lineStyle: { width: 2 },
                areaStyle: seriesList.length === 1 ? { opacity: 0.15 } : null
            });
        }
        chart.setOption({
            color: colorPalette,
            tooltip: { trigger: 'axis' },
            legend: seriesList.length > 1 ? { bottom: 0, textStyle: { fontSize: 10 }, itemWidth: 14, itemHeight: 8 } : undefined,
            grid: { left: 36, right: 16, top: 10, bottom: seriesList.length > 1 ? 26 : 20 },
            xAxis: { type: 'category', data: xData, boundaryGap: false, axisLabel: { fontSize: 9 } },
            yAxis: { type: 'value', axisLabel: { fontSize: 10 }, minInterval: 1 },
            series: series
        });
    }

    var allCharts = [chartOccupancy, chartRepairStatus, chartRepairType, chartBuildingStudents, chartCheckInOut, chartVisitor, chartNotice];

    function resizeAllCharts() {
        for (var i = 0; i < allCharts.length; i++) { allCharts[i].resize(); }
    }

    $.ajax({
        url: '${pageContext.request.contextPath}/dashboard/data',
        type: 'GET',
        dataType: 'json',
        success: function(res) {
            if (res.code === 200 || res.code === 0) {
                var d = res.data;

                $('#buildingCount').text(d.buildingCount || 0);
                $('#roomCount').text(d.roomCount || 0);
                $('#studentCount').text(d.studentCount || 0);
                $('#repairPendingCount').text(d.repairPendingCount || 0);

                if (d.buildingOccupancy) {
                    renderOccupancy(d.buildingOccupancy);
                    renderBuildingStudents(d.buildingOccupancy);
                }

                if (d.repairStatusStats) renderPie(chartRepairStatus, d.repairStatusStats);
                if (d.repairTypeStats) renderPie(chartRepairType, d.repairTypeStats);

                if (d.monthlyCheckIn || d.monthlyCheckOut) {
                    var checkIn = d.monthlyCheckIn || [];
                    var checkOut = d.monthlyCheckOut || [];
                    var months = [];
                    var ciVals = [], coVals = [];
                    for (var i = 0; i < checkIn.length; i++) { months.push(checkIn[i].name); ciVals.push(checkIn[i].value); }
                    for (var i = 0; i < checkOut.length; i++) { coVals.push(checkOut[i].value); }
                    renderLine(chartCheckInOut, months, [
                        { name: '入住', data: ciVals },
                        { name: '退宿', data: coVals }
                    ]);
                }

                if (d.monthlyVisitor) {
                    var vMonths = [], vVals = [];
                    for (var i = 0; i < d.monthlyVisitor.length; i++) { vMonths.push(d.monthlyVisitor[i].name); vVals.push(d.monthlyVisitor[i].value); }
                    renderLine(chartVisitor, vMonths, [{ name: '访客量', data: vVals }]);
                }

                if (d.monthlyNotice) {
                    var nMonths = [], nVals = [];
                    for (var i = 0; i < d.monthlyNotice.length; i++) { nMonths.push(d.monthlyNotice[i].name); nVals.push(d.monthlyNotice[i].value); }
                    renderLine(chartNotice, nMonths, [{ name: '公告数', data: nVals }]);
                }

                setTimeout(resizeAllCharts, 100);
            }
        }
    });

    $(window).resize(resizeAllCharts);
</script>
</body>
</html>
