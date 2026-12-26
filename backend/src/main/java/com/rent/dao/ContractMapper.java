package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Contract;
import com.rent.model.HeTong;
import org.springframework.stereotype.Component;

/**
 * <p>
 * 合同信息表 Mapper 接口
 * </p>
 *
 * @author mori9
 * @since 2023-06-11
 */
@Component("contractDao")
public interface ContractMapper extends BaseMapper<Contract> {
    /**
     * 查询合同相关详细信息
     */
    HeTong queryByHeTongId(Integer id);


}
