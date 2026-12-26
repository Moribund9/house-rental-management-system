package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Repair;
import com.rent.model.TongJi;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * <p>
 * 报修信息表 Mapper 接口
 * </p>
 *
 * @author moti9
 * @since 2023-06-11
 */
@Component("repairDao")
public interface RepairMapper extends BaseMapper<Repair> {
    List<Repair> queryList(Repair repair);

    //按月份维修数据的统计
    List<TongJi> queryCount();
}
