package com.dormitory.controller;

import com.dormitory.entity.*;
import com.dormitory.service.*;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 仪表盘控制器
 * 提供系统首页仪表盘所需的各项统计数据
 * 包含楼栋数量、房间数量、学生数量、维修待处理数量等基础统计，
 * 以及入住/退宿趋势、访客趋势、维修分类统计、公告趋势、楼栋入住率等图表数据
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/dashboard")
public class DashboardController {

    /** 楼栋服务 */
    @Autowired
    private BuildingService buildingService;

    /** 房间服务 */
    @Autowired
    private RoomService roomService;

    /** 用户服务 */
    @Autowired
    private SysUserService sysUserService;

    /** 入住登记服务 */
    @Autowired
    private CheckInService checkInService;

    /** 访客登记服务 */
    @Autowired
    private VisitorService visitorService;

    /** 维修申请服务 */
    @Autowired
    private RepairService repairService;

    /** 公告通知服务 */
    @Autowired
    private NoticeService noticeService;

    /** 费用记录服务 */
    @Autowired
    private FeeRecordService feeRecordService;

    @GetMapping("/page")
    public String page(HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser != null && loginUser.getRoleId() != null && loginUser.getRoleId() == 3) {
            return "dashboard_student";
        }
        return "dashboard";
    }

    /**
     * 获取仪表盘所有统计数据
     * 聚合系统中各模块的统计信息，供前端仪表盘页面展示
     * 包含以下数据：
     * - 基础统计：楼栋数、房间数、学生数、待处理维修数
     * - 趋势数据：月度入住/退宿/访客/公告趋势
     * - 分类统计：维修类型分布、维修状态分布
     * - 楼栋入住率：各楼栋的总床位数、已用床位数、入住率
     *
     * @return 包含所有统计数据的Map
     */
    @RequestMapping(value = "/data", method = RequestMethod.GET)
    @ResponseBody
    public Result getData() {
        Map<String, Object> map = new HashMap<>();

        /* ========== 基础统计数据 ========== */

        /* 楼栋总数 */
        int buildingCount = buildingService.countTotal();
        map.put("buildingCount", buildingCount);

        /* 房间总数 */
        int roomCount = roomService.countTotal();
        map.put("roomCount", roomCount);

        /* 学生总数（角色ID为3的用户） */
        int studentCount = sysUserService.countByRoleId(3);
        map.put("studentCount", studentCount);

        /* 待处理维修数量（状态为0-待处理） */
        int repairPendingCount = repairService.countByStatus(0);
        map.put("repairPendingCount", repairPendingCount);

        /* ========== 月度趋势数据（用于折线图/柱状图） ========== */

        /* 月度入住趋势 */
        List<Map<String, Object>> monthlyCheckIn = checkInService.countMonthlyCheckIn();
        map.put("monthlyCheckIn", monthlyCheckIn);

        /* 月度退宿趋势 */
        List<Map<String, Object>> monthlyCheckOut = checkInService.countMonthlyCheckOut();
        map.put("monthlyCheckOut", monthlyCheckOut);

        /* 月度访客趋势 */
        List<Map<String, Object>> monthlyVisitor = visitorService.countMonthlyVisitor();
        map.put("monthlyVisitor", monthlyVisitor);

        /* 月度公告发布趋势 */
        List<Map<String, Object>> monthlyNotice = noticeService.countMonthlyNotice();
        map.put("monthlyNotice", monthlyNotice);

        /* ========== 维修分类统计（用于饼图） ========== */

        /* 按维修类型统计 */
        List<Map<String, Object>> repairTypeStats = repairService.countByRepairType();
        map.put("repairTypeStats", repairTypeStats);

        /* 按维修状态统计 */
        List<Map<String, Object>> repairStatusStats = repairService.countByStatusGroup();
        map.put("repairStatusStats", repairStatusStats);

        /* ========== 楼栋入住率统计 ========== */
        List<Map<String, Object>> buildingOccupancy = new ArrayList<>();
        List<Building> buildings = buildingService.getAll();
        for (Building building : buildings) {
            Map<String, Object> occupancy = new HashMap<>();
            occupancy.put("buildingName", building.getBuildingName());

            /* 查询该楼栋下所有房间，累加总床位数和已使用床位数 */
            List<Room> rooms = roomService.getByBuildingId(building.getId());
            int totalBeds = 0;
            int usedBeds = 0;
            for (Room room : rooms) {
                totalBeds += (room.getBedCount() != null ? room.getBedCount() : 0);
                usedBeds += (room.getUsedCount() != null ? room.getUsedCount() : 0);
            }
            occupancy.put("totalBeds", totalBeds);
            occupancy.put("usedBeds", usedBeds);

            /* 计算入住率，避免除零错误 */
            double rate = totalBeds > 0 ? (double) usedBeds / totalBeds * 100 : 0;
            occupancy.put("rate", Math.round(rate * 100.0) / 100.0);

            buildingOccupancy.add(occupancy);
        }
        map.put("buildingOccupancy", buildingOccupancy);

        return Result.success(map);
    }

    @RequestMapping(value = "/studentData", method = RequestMethod.GET)
    @ResponseBody
    public Result getStudentData(HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }
        Map<String, Object> map = new HashMap<>();
        Integer studentId = loginUser.getId();

        CheckIn query = new CheckIn();
        query.setStudentId(studentId);
        query.setStatus(0);
        PageResult checkInResult = checkInService.list(query, 1, 1);
        map.put("hasCheckIn", checkInResult.getCount() > 0);
        if (checkInResult.getCount() > 0 && checkInResult.getData() != null && !checkInResult.getData().isEmpty()) {
            map.put("checkInInfo", checkInResult.getData().get(0));
        }

        Repair repairQuery = new Repair();
        repairQuery.setStudentId(studentId);
        PageResult repairResult = repairService.list(repairQuery, 1, 100);
        map.put("repairTotal", repairResult.getCount());
        int repairPending = 0;
        int repairDone = 0;
        if (repairResult.getData() != null) {
            for (Object obj : repairResult.getData()) {
                if (obj instanceof Map) {
                    Object st = ((Map) obj).get("status");
                    if (st != null && st.toString().equals("0")) repairPending++;
                    if (st != null && st.toString().equals("2")) repairDone++;
                } else if (obj instanceof Repair) {
                    Repair r = (Repair) obj;
                    if (r.getStatus() != null && r.getStatus() == 0) repairPending++;
                    if (r.getStatus() != null && r.getStatus() == 2) repairDone++;
                }
            }
        }
        map.put("repairPending", repairPending);
        map.put("repairDone", repairDone);

        FeeRecord feeQuery = new FeeRecord();
        feeQuery.setStudentId(studentId);
        PageResult feeResult = feeRecordService.list(feeQuery, 1, 100);
        map.put("feeTotal", feeResult.getCount());
        int feeUnpaid = 0;
        if (feeResult.getData() != null) {
            for (Object obj : feeResult.getData()) {
                if (obj instanceof FeeRecord) {
                    FeeRecord f = (FeeRecord) obj;
                    if (f.getStatus() != null && f.getStatus() == 0) feeUnpaid++;
                }
            }
        }
        map.put("feeUnpaid", feeUnpaid);

        Notice noticeQuery = new Notice();
        noticeQuery.setStatus(1);
        PageResult noticeResult = noticeService.list(noticeQuery, 1, 5);
        map.put("notices", noticeResult.getData());
        map.put("noticeCount", noticeResult.getCount());

        return Result.success(map);
    }
}
