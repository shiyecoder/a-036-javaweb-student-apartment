package com.dormitory.controller;

import com.dormitory.entity.Room;
import com.dormitory.service.RoomService;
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
 * 宿舍房间管理控制器
 * 处理房间的增删改查、分页查询、按楼栋查询房间、查询可用房间等请求
 * 提供房间管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/room")
public class RoomController {

    /** 房间服务，处理房间相关业务逻辑 */
    @Autowired
    private RoomService roomService;

    /**
     * 跳转到房间列表页面
     *
     * @return 房间列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "room/list";
    }

    /**
     * 分页查询房间列表
     * 支持按楼栋ID、房间号、楼层、状态等条件动态筛选
     *
     * @param room  查询条件（通过表单字段自动绑定到Room对象）
     * @param page  当前页码，默认值为1
     * @param limit 每页显示条数，默认值为10
     * @return 分页结果，包含房间列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(Room room,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return roomService.list(room, page, limit);
    }

    /**
     * 跳转到房间新增/编辑表单页面
     * 如果传入了id参数，则加载对应房间数据用于编辑；否则为新增模式
     *
     * @param id    房间主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 房间表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            Room room = roomService.getById(id);
            model.addAttribute("room", room);
        }
        return "room/form";
    }

    /**
     * 保存房间信息（新增或修改）
     * 根据房间对象中是否包含id来判断是新增还是修改操作
     *
     * @param room 房间实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(Room room) {
        try {
            int rows;
            if (room.getId() == null) {
                rows = roomService.add(room);
            } else {
                rows = roomService.update(room);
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
     * 删除房间
     *
     * @param id 要删除的房间主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，房间ID不能为空");
        }

        int rows = roomService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }

    /**
     * 根据楼栋ID查询房间列表
     * 用于级联下拉选择框，选择楼栋后加载该楼栋下的房间列表
     *
     * @param buildingId 楼栋ID
     * @return 该楼栋下的房间列表
     */
    @RequestMapping(value = "/byBuilding", method = RequestMethod.GET)
    @ResponseBody
    public Result byBuilding(Integer buildingId) {
        if (buildingId == null) {
            return Result.error("参数错误，楼栋ID不能为空");
        }

        List<Room> rooms = roomService.getByBuildingId(buildingId);
        return Result.success(rooms);
    }

    /**
     * 查询有空余床位的房间列表
     * 用于入住登记时选择可入住的房间
     * 支持按楼栋ID筛选
     *
     * @param buildingId 楼栋ID（可选）
     * @return 有空余床位的房间列表
     */
    @RequestMapping(value = "/available", method = RequestMethod.GET)
    @ResponseBody
    public Result available(Integer buildingId) {
        List<Room> rooms;
        if (buildingId != null) {
            rooms = roomService.getAvailableRoomsByBuildingId(buildingId);
        } else {
            rooms = roomService.getAvailableRooms();
        }
        return Result.success(rooms);
    }
}
