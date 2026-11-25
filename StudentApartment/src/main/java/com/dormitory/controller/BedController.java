package com.dormitory.controller;

import com.dormitory.entity.Bed;
import com.dormitory.service.BedService;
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
 * 床位管理控制器
 * 处理床位的增删改查、分页查询、按房间查询床位、查询空闲床位等请求
 * 提供床位管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/bed")
public class BedController {

    /** 床位服务，处理床位相关业务逻辑 */
    @Autowired
    private BedService bedService;

    /**
     * 跳转到床位列表页面
     *
     * @return 床位列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "bed/list";
    }

    /**
     * 分页查询床位列表
     * 支持按房间ID、床位编号、状态等条件动态筛选
     *
     * @param bed   查询条件（通过表单字段自动绑定到Bed对象）
     * @param page  当前页码，默认值为1
     * @param limit 每页显示条数，默认值为10
     * @return 分页结果，包含床位列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Bed bed,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return bedService.list(bed, page, limit);
    }

    /**
     * 跳转到床位新增/编辑表单页面
     * 如果传入了id参数，则加载对应床位数据用于编辑；否则为新增模式
     *
     * @param id    床位主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 床位表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Bed bed = bedService.getById(id);
            model.addAttribute("bed", bed);
        }
        return "bed/form";
    }

    /**
     * 保存床位信息（新增或修改）
     * 根据床位对象中是否包含id来判断是新增还是修改操作
     *
     * @param bed 床位实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Bed bed) {
        try {
            int rows;
            if (bed.getId() == null) {
                rows = bedService.add(bed);
            } else {
                rows = bedService.update(bed);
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
     * 删除床位
     *
     * @param id 要删除的床位主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，床位ID不能为空");
        }

        int rows = bedService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }

    /**
     * 根据房间ID查询床位列表
     * 用于级联下拉选择框，选择房间后加载该房间下的床位列表
     *
     * @param roomId 房间ID
     * @return 该房间下的床位列表
     */
    @RequestMapping(value = "/byRoom", method = RequestMethod.GET)
    @ResponseBody
    public Result byRoom(Integer roomId) {
        if (roomId == null) {
            return Result.error("参数错误，房间ID不能为空");
        }

        List<Bed> beds = bedService.getByRoomId(roomId);
        return Result.success(beds);
    }

    /**
     * 查询所有空闲床位列表
     * 用于入住登记时选择可入住的空闲床位
     *
     * @return 空闲床位列表
     */
    @RequestMapping(value = "/available", method = RequestMethod.GET)
    @ResponseBody
    public Result available(Integer roomId) {
        List<Bed> beds;
        if (roomId != null) {
            beds = bedService.getAvailableBedsByRoomId(roomId);
        } else {
            beds = bedService.getAvailableBeds();
        }
        return Result.success(beds);
    }
}
