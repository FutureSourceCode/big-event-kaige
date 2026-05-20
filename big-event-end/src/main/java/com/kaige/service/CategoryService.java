package com.kaige.service;

import com.kaige.pojo.Category;

import java.util.List;

/**
 * @Description:分类服务接口
 * @Author:kaige
 * @Date:2025/6/22
 */

public interface CategoryService {
    //新增分类
    void add(Category category);

    //列表查询
    List<Category> list();

    //根据id查询分类信息
    Category findById(Integer id);

    //更新分类
    void update(Category category);

    //删除分类
    void deleteById(Integer id);
}
