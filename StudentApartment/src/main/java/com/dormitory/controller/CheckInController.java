package com.dormitory.controller;

import com.dormitory.entity.CheckIn;
import com.dormitory.entity.SysUser;
import com.dormitory.service.CheckInService;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

/**
 * 入住登记管理控制器
 * 处理入住登记的增删改查、分页查询、办理入住、办理退宿等请求
 * 提供入住登记管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/checkin")
public class CheckInController {

    /** 入住登记服务，处理入住和退宿相关业务逻辑 */
    @Autowired
    private CheckInService checkInService;

    /**
     * 跳转到入住登记列表页面
     *
     * @return 入住登记列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "checkin/list";
    }

    /**
     * 分页查询入住登记列表
     * 支持按学生ID、床位ID、状态等条件动态筛选
     *
     * @param checkIn 查询条件（通过表单字段自动绑定到CheckIn对象）
     * @param page    当前页码，默认值为1
     * @param limit   每页显示条数，默认值为10
     * @return 分页结果，包含入住登记列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(CheckIn checkIn,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit,
                           HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser != null && loginUser.getRoleId() != null && loginUser.getRoleId() == 3) {
            checkIn.setStudentId(loginUser.getId());
        }
        return checkInService.list(checkIn, page, limit);
    }

    /**
     * 跳转到入住登记新增/编辑表单页面
     * 如果传入了id参数，则加载对应入住记录用于查看/编辑；否则为新增模式
     *
     * @param id    入住记录主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 入住登记表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            CheckIn checkIn = checkInService.getById(id);
            model.addAttribute("checkIn", checkIn);
        }
        return "checkin/form";
    }

    /**
     * 办理入住
     * 创建入住记录，同时更新床位状态为已入住
     *
     * @param checkIn 入住记录实体对象（表单提交的数据，包含学生ID、床位ID等）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(CheckIn checkIn) {
        try {
            int rows = checkInService.checkIn(checkIn);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("入住办理失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("入住办理失败：" + e.getMessage());
        }
    }

    /**
     * 办理退宿
     * 更新入住记录状态为已退宿，释放对应床位，记录退宿时间和备注
     *
     * @param id     入住记录主键ID
     * @param remark 退宿备注信息
     * @return 操作结果
     */
    @RequestMapping(value = "/checkout", method = RequestMethod.POST)
    @ResponseBody
    public Result checkout(Integer id, String remark) {
        if (id == null) {
            return Result.error("参数错误，入住记录ID不能为空");
        }

        try {
            int rows = checkInService.checkOut(id, remark);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("退宿办理失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("退宿办理失败：" + e.getMessage());
        }
    }

    /**
     * 宿舍调整（换床位）
     * 将学生从当前床位转移到新床位，更新相关床位状态和房间使用数
     *
     * @param id       当前入住记录ID
     * @param newBedId 新床位ID
     * @return 操作结果
     */
    @RequestMapping(value = "/transfer", method = RequestMethod.POST)
    @ResponseBody
    public Result transfer(Integer id, Integer newBedId) {
        if (id == null || newBedId == null) {
            return Result.error("参数错误");
        }
        try {
            int rows = checkInService.transfer(id, newBedId);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("宿舍调整失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("宿舍调整失败：" + e.getMessage());
        }
    }

    /**
     * 删除入住记录
     *
     * @param id 要删除的入住记录主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，入住记录ID不能为空");
        }

        int rows = checkInService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
