package com.rent.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rent.model.Notice;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * <p>
 * 公告信息表 公布最新优质房源 Mapper 接口
 * </p>
 *
 * @author moti9
 * @since 2023-06-11
 */
@Component("noticeDao")
public interface NoticeMapper extends BaseMapper<Notice> {
    List<Notice> queryNoticeAll(@Param("content") String Content);
}
