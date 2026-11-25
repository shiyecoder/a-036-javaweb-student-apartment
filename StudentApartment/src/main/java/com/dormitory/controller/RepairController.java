package com.dormitory.controller;

import com.dormitory.entity.Repair;
import com.dormitory.entity.SysUser;
import com.dormitory.service.RepairService;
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
 * 维修申请管理控制器
 * 处理维修申请的增删改查、分页查询、维修处理等请求
 * 提供维修申请管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/repair")
public class RepairController {

    /** 维修申请服务，处理维修申请相关业务逻辑 */
    @Autowired
    private RepairService repairService;

    /**
     * 跳转到维修申请列表页面
     *
     * @return 维修申请列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "repair/list";
    }

    /**
     * 分页查询维修申请列表
     * 支持按学生、房间、维修类型、状态等条件动态筛选
     *
     * @param repair 查询条件（通过表单字段自动绑定到Repair对象）
     * @param page   当前页码，默认值为1
     * @param limit  每页显示条数，默认值为10
     * @return 分页结果，包含维修申请列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Repair repair,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit,
                           HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser != null && loginUser.getRoleId() != null && loginUser.getRoleId() == 3) {
            repair.setStudentId(loginUser.getId());
        }
        return repairService.list(repair, page, limit);
    }

    /**
     * 跳转到维修申请新增/编辑表单页面
     * 如果传入了id参数，则加载对应维修记录用于查看/编辑；否则为新增模式
     *
     * @param id    维修记录主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 维修申请表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Repair repair = repairService.getById(id);
            model.addAttribute("repair", repair);
        }
        return "repair/form";
    }

    /**
     * 提交维修申请（新增）
     *
     * @param repair 维修实体对象（表单提交的数据，包含维修类型、描述等）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Repair repair) {
        try {
            int rows = repairService.add(repair);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("维修申请提交失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("维修申请提交失败：" + e.getMessage());
        }
    }

    /**
     * 处理维修申请
     * 更新维修记录的处理人、处理结果、处理时间和状态
     *
     * @param repair 维修实体对象（包含处理人ID、处理结果、状态等信息）
     * @return 操作结果
     */
    @RequestMapping(value = "/handle", method = RequestMethod.POST)
    @ResponseBody
    public Result handle(Repair repair) {
        if (repair.getId() == null) {
            return Result.error("参数错误，维修记录ID不能为空");
        }

        try {
            int rows = repairService.handle(repair);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("维修处理失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("维修处理失败：" + e.getMessage());
        }
    }

    /**
     * 删除维修记录
     *
     * @param id 要删除的维修记录主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，维修记录ID不能为空");
        }

        int rows = repairService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
