package com.rent.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.rent.dao.LookhouseMapper;
import com.rent.model.Lookhouse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * <p>
 * 看房信息表 服务实现类
 * </p>
 *
 * @author moti9
 * @since 2023-6-11
 */
@Service("lookhouseService")
public class LookhouseServiceImpl extends ServiceImpl<LookhouseMapper, Lookhouse> implements ILookhouseService {

    @Autowired
    private LookhouseMapper lookhouseDao;
    @Override
    public PageInfo<Lookhouse> findLookHouseAll(int page, int limit, Lookhouse lookhouse) {
        PageHelper.startPage(page,limit);
        List<Lookhouse> list=lookhouseDao.queryLookHouseAll(lookhouse);
        PageInfo<Lookhouse> pageInfo=new PageInfo<>(list);
        return pageInfo;
    }

    @Override
    public IPage<Lookhouse> findListByPage(Integer page, Integer pageCount) {
        return null;
    }

    @Override
    public int add(Lookhouse lookhouse){
        return baseMapper.insert(lookhouse);
    }

    @Override
    public int delete(Long id){
        return baseMapper.deleteById(id);
    }

    @Override
    public int updateData(Lookhouse lookhouse){
        return baseMapper.updateById(lookhouse);
    }

    @Override
    public Lookhouse queryById(Integer id) {
        return lookhouseDao.queryById(id);
    }


}
