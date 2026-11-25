package com.dormitory.controller;

import com.dormitory.entity.Notice;
import com.dormitory.service.NoticeService;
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
 * 公告通知管理控制器
 * 处理公告通知的增删改查、分页查询等请求
 * 提供公告通知管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/notice")
public class NoticeController {

    /** 公告通知服务，处理公告相关业务逻辑 */
    @Autowired
    private NoticeService noticeService;

    /**
     * 跳转到公告通知列表页面
     *
     * @return 公告通知列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "notice/list";
    }

    /**
     * 分页查询公告通知列表
     * 支持按标题、发布范围、状态等条件动态筛选
     *
     * @param notice 查询条件（通过表单字段自动绑定到Notice对象）
     * @param page   当前页码，默认值为1
     * @param limit  每页显示条数，默认值为10
     * @return 分页结果，包含公告通知列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Notice notice,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return noticeService.list(notice, page, limit);
    }

    /**
     * 跳转到公告通知新增/编辑表单页面
     * 如果传入了id参数，则加载对应公告数据用于编辑；否则为新增模式
     *
     * @param id    公告主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 公告通知表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Notice notice = noticeService.getById(id);
            model.addAttribute("notice", notice);
        }
        return "notice/form";
    }

    /**
     * 保存公告通知（新增或修改）
     * 根据公告对象中是否包含id来判断是新增还是修改操作
     *
     * @param notice 公告实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Notice notice) {
        try {
            int rows;
            if (notice.getId() == null) {
                rows = noticeService.add(notice);
            } else {
                rows = noticeService.update(notice);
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
     * 查询公告通知详情
     *
     * @param id 公告主键ID
     * @return 公告详情数据
     */
    @RequestMapping(value = "/detail", method = RequestMethod.GET)
    @ResponseBody
    public Result detail(Integer id) {
        if (id == null) {
            return Result.error("参数错误，公告ID不能为空");
        }
        Notice notice = noticeService.getById(id);
        if (notice == null) {
            return Result.error("公告不存在");
        }
        return Result.success(notice);
    }

    /**
     * 删除公告通知
     *
     * @param id 要删除的公告主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，公告ID不能为空");
        }

        int rows = noticeService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
