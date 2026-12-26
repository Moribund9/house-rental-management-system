package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Houses;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * <p>
 * 房屋信息管理 Mapper 接口
 * </p>
 *
 * @author moti9
 * @since 2023-06-11
 */
@Component("housesDao")
public interface HousesMapper extends BaseMapper<Houses> {

    /**
     * 根据条件查询房屋列表信息
     * @param houses
     * @return
     */
    List<Houses> queryHouseAll(Houses houses);

    List<Houses> queryHouseAll2(Integer id);
}
