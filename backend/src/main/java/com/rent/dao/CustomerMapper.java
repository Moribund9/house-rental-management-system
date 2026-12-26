package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Customer;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * <p>
 * 租户信息表 Mapper 接口
 * </p>
 *
 * @author moti9
 * @since 2023-06-11
 */
@Component("customerMapper")
public interface CustomerMapper extends BaseMapper<Customer> {

    List<Customer> queryAll(Customer customer);

    Customer queryUserByNameAndPwd(@Param("username") String username, @Param("password")String password);

}
