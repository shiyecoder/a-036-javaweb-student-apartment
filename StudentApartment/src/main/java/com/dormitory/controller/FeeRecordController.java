package com.dormitory.controller;

import com.dormitory.entity.FeeRecord;
import com.dormitory.entity.SysUser;
import com.dormitory.service.FeeRecordService;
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
 * 费用记录管理控制器
 * 处理费用记录的增删改查、分页查询等请求
 * 提供费用记录管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/fee")
public class FeeRecordController {

    /** 费用记录服务，处理费用相关业务逻辑 */
    @Autowired
    private FeeRecordService feeRecordService;

    /**
     * 跳转到费用记录列表页面
     *
     * @return 费用记录列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "fee/list";
    }

    /**
     * 分页查询费用记录列表
     * 支持按学生、费用类型、缴费状态等条件动态筛选
     *
     * @param feeRecord 查询条件（通过表单字段自动绑定到FeeRecord对象）
     * @param page      当前页码，默认值为1
     * @param limit     每页显示条数，默认值为10
     * @return 分页结果，包含费用记录列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(FeeRecord feeRecord,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit,
                           HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser != null && loginUser.getRoleId() != null && loginUser.getRoleId() == 3) {
            feeRecord.setStudentId(loginUser.getId());
        }
        return feeRecordService.list(feeRecord, page, limit);
    }

    /**
     * 跳转到费用记录新增/编辑表单页面
     * 如果传入了id参数，则加载对应费用记录用于编辑；否则为新增模式
     *
     * @param id    费用记录主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 费用记录表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            FeeRecord feeRecord = feeRecordService.getById(id);
            model.addAttribute("feeRecord", feeRecord);
        }
        return "fee/form";
    }

    /**
     * 保存费用记录（新增或修改）
     * 根据费用记录对象中是否包含id来判断是新增还是修改操作
     *
     * @param feeRecord 费用记录实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(FeeRecord feeRecord) {
        try {
            int rows;
            if (feeRecord.getId() == null) {
                rows = feeRecordService.add(feeRecord);
            } else {
                rows = feeRecordService.update(feeRecord);
            }

            if (rows > 0) {
                return Result.success();
            }
            return Result.error("操作失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("操作失败：" + e.getMessage());
        }
    }

    /**
     * 删除费用记录
     *
     * @param id 要删除的费用记录主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，费用记录ID不能为空");
        }

        int rows = feeRecordService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
