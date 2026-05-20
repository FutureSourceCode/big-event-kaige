package com.kaige.service;

import com.kaige.pojo.Article;
import com.kaige.pojo.PageBean;

/**
 * @Description:文章服务接口
 * @Author:kaige
 * @Date:2025/6/22
 */

public interface ArticleService {
    //新增文章
    void add(Article article);

    //条件分页列表查询
    PageBean<Article> list(Integer pageNum, Integer pageSize, Integer categoryId, String state);

    // 删除文章
    void deleteById(Integer id);

    // 新增：更新文章
    void update(Article article);
}
