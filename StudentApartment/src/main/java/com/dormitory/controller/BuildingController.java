package com.dormitory.controller;

import com.dormitory.entity.Building;
import com.dormitory.service.BuildingService;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

/**
 * 宿舍楼栋管理控制器
 * 处理楼栋的增删改查、分页查询、获取所有楼栋等请求
 * 提供楼栋管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/building")
public class BuildingController {

    /** 楼栋服务，处理楼栋相关业务逻辑 */
    @Autowired
    private BuildingService buildingService;

    /**
     * 跳转到楼栋列表页面
     *
     * @return 楼栋列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "building/list";
    }

    /**
     * 分页查询楼栋列表
     * 支持按楼栋名称、楼栋编号、状态等条件动态筛选
     *
     * @param building 查询条件（通过表单字段自动绑定到Building对象）
     * @param page     当前页码，默认值为1
     * @param limit    每页显示条数，默认值为10
     * @return 分页结果，包含楼栋列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Building building,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return buildingService.list(building, page, limit);
    }

    /**
     * 跳转到楼栋新增/编辑表单页面
     * 如果传入了id参数，则加载对应楼栋数据用于编辑；否则为新增模式
     *
     * @param id    楼栋主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 楼栋表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Building building = buildingService.getById(id);
            model.addAttribute("building", building);
        }
        return "building/form";
    }

    /**
     * 保存楼栋信息（新增或修改）
     * 根据楼栋对象中是否包含id来判断是新增还是修改操作
     *
     * @param building 楼栋实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Building building) {
        try {
            int rows;
            if (building.getId() == null) {
                rows = buildingService.add(building);
            } else {
                rows = buildingService.update(building);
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
     * 删除楼栋
     *
     * @param id 要删除的楼栋主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，楼栋ID不能为空");
        }

        int rows = buildingService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }

    /**
     * 获取所有楼栋列表
     * 用于下拉选择框等场景，返回所有楼栋信息
     *
     * @return 所有楼栋列表
     */
    @RequestMapping(value = "/all", method = RequestMethod.GET)
    @ResponseBody
    public Result all() {
        List<Building> buildings = buildingService.getAll();
        return Result.success(buildings);
    }
}
