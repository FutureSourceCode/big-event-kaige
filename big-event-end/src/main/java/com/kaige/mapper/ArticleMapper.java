package com.kaige.mapper;

import com.kaige.pojo.Article;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Update;

import java.util.List;
/**
 * @Description:文章映射
 * @Author:kaige
 * @Date:2025/6/17
 */

@Mapper
public interface ArticleMapper {
    //添加文章
    void add(Article article);

    //文章列表
    List<Article> list(Integer userId, Integer categoryId, String state);

    // 删除文章
    void deleteById(Integer id);

    // 新增：更新文章
    void update(Article article);
}
