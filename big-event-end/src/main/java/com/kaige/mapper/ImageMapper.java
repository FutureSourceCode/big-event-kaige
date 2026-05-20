package com.kaige.mapper;

/**
 * @Description:图片映射
 * @Author:kaige
 * @Date:2025/7/1
 */
import com.kaige.pojo.Image;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ImageMapper {
    // 插入图片
    int insertImage(Image image);

    // 根据 ID 查询图片
    Image selectImageById(Long id);

    // 更新图片
    int updateImage(Image image);
}