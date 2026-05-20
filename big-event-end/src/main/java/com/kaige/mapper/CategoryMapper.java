package com.kaige.mapper;

import com.kaige.pojo.Category;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * @Description:分类映射
 * @Author:kaige
 * @Date:2025/6/17
 */

@Mapper
public interface CategoryMapper {
    //新增
    void add(Category category);

    //查询所有
    List<Category> list(Integer userId);

    //根据id查询
    Category findById(Integer id);

    //更新
    void update(Category category);

    //根据id删除
    void deleteById(Integer id);
}
