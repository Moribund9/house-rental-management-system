package com.rent.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.github.pagehelper.PageInfo;
import com.rent.model.Rentals;
import com.rent.model.RentalsVo;
import com.rent.model.TongJi;

import java.util.List;

/**
 * <p>
 * 收租信息表 服务类
 * </p>
 *
 * @author moti9
 * @since 2023-6-11
 */
public interface IRentalsService extends IService<Rentals> {


   //查询所有列表
   PageInfo<RentalsVo> findRentalsAll(int page, int limit, RentalsVo rentalsVo);

    /**
     * 查询收租信息表分页数据
     *
     * @param page      页码
     * @param pageCount 每页条数
     * @return IPage<Rentals>
     */
    IPage<Rentals> findListByPage(Integer page, Integer pageCount);

    /**
     * 添加收租信息表
     *
     * @param rentals 收租信息表
     * @return int
     */
    int add(Rentals rentals);

    /**
     * 删除收租信息表
     *
     * @param id 主键
     * @return int
     */
    int delete(Long id);

    /**
     * 修改收租信息表
     *
     * @param rentals 收租信息表
     * @return int
     */
    int updateData(Rentals rentals);

    /**
     * id查询数据
     *
     * @param id id
     * @return Rentals
     */
    Rentals findById(Long id);

 /**
  * 按月统计收租数据
  */
 List<TongJi> queryCount();
}
