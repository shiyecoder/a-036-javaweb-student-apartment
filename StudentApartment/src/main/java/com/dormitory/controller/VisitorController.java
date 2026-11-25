package com.dormitory.controller;

import com.dormitory.entity.Visitor;
import com.dormitory.service.VisitorService;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

/**
 * 访客登记管理控制器
 * 处理访客来访登记、离开登记、分页查询、删除等请求
 * 提供访客登记管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/visitor")
public class VisitorController {

    /** 访客服务，处理访客登记相关业务逻辑 */
    @Autowired
    private VisitorService visitorService;

    /**
     * 跳转到访客登记列表页面
     *
     * @return 访客登记列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "visitor/list";
    }

    /**
     * 分页查询访客登记列表
     * 支持按访客姓名、被访学生、楼栋、状态等条件动态筛选
     *
     * @param visitor 查询条件（通过表单字段自动绑定到Visitor对象）
     * @param page    当前页码，默认值为1
     * @param limit   每页显示条数，默认值为10
     * @return 分页结果，包含访客登记列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Visitor visitor,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return visitorService.list(visitor, page, limit);
    }

    /**
     * 跳转到访客登记新增/编辑表单页面
     * 如果传入了id参数，则加载对应访客记录用于查看/编辑；否则为新增模式
     *
     * @param id    访客记录主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 访客登记表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Visitor visitor = visitorService.getById(id);
            model.addAttribute("visitor", visitor);
        }
        return "visitor/form";
    }

    /**
     * 保存访客来访登记（新增）
     *
     * @param visitor 访客实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Visitor visitor) {
        try {
            int rows = visitorService.add(visitor);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("访客登记失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("访客登记失败：" + e.getMessage());
        }
    }

    /**
     * 登记访客离开
     * 更新访客状态为已离开，记录离开时间
     *
     * @param id 访客记录主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/leave", method = RequestMethod.POST)
    @ResponseBody
    public Result leave(Integer id) {
        if (id == null) {
            return Result.error("参数错误，访客记录ID不能为空");
        }

        try {
            int rows = visitorService.leave(id);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("离开登记失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("离开登记失败：" + e.getMessage());
        }
    }

    /**
     * 删除访客记录
     *
     * @param id 要删除的访客记录主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，访客记录ID不能为空");
        }

        int rows = visitorService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
