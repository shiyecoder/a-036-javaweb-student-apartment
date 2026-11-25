package com.dormitory.service.impl;

import com.dormitory.entity.Building;
import com.dormitory.mapper.BuildingMapper;
import com.dormitory.service.BuildingService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 宿舍楼栋服务实现类
 * 实现楼栋相关的业务逻辑，包括楼栋的增删改查、分页查询、统计等
 *
 * @author dormitory
 */
@Service
public class BuildingServiceImpl implements BuildingService {

    @Autowired
    private BuildingMapper buildingMapper;

    /**
     * 根据主键ID查询楼栋信息
     */
    @Override
    public Building getById(Integer id) {
        return buildingMapper.selectById(id);
    }

    /**
     * 分页查询楼栋列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Building building, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Building> list = buildingMapper.selectList(building);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Building> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 查询所有楼栋列表（不分页）
     * 用于楼栋下拉选择框等场景
     */
    @Override
    public List<Building> getAll() {
        return buildingMapper.selectAll();
    }

    /**
     * 新增楼栋
     */
    @Override
    public int add(Building building) {
        if (building.getStatus() == null) {
            building.setStatus(0);
        }
        return buildingMapper.insert(building);
    }

    /**
     * 修改楼栋信息
     */
    @Override
    public int update(Building building) {
        return buildingMapper.update(building);
    }

    /**
     * 根据主键ID删除楼栋
     */
    @Override
    public int delete(Integer id) {
        return buildingMapper.deleteById(id);
    }

    /**
     * 统计楼栋总数
     */
    @Override
    public int countTotal() {
        return buildingMapper.countTotal();
    }
}
