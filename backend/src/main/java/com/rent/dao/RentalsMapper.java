package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Rentals;
import com.rent.model.RentalsVo;
import com.rent.model.TongJi;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * <p>
 * 收租信息表 Mapper 接口
 * </p>
 *
 * @author moti9
 * @since 2023-06-11
 */
@Component("rentalsDao")
public interface RentalsMapper extends BaseMapper<Rentals> {

    /**
     * 查询缴费信息列表
     */
    List<RentalsVo> queryList(RentalsVo rentalsVo);

    /**
     * 按月统计收租的金额
     */
    List<TongJi> queryCount();
}
