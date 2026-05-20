package com.kaige.service.impl;

import com.kaige.pojo.Image;
import com.kaige.mapper.ImageMapper;
import com.kaige.service.ImageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

/**
 * @Description:图片服务
 * @Author:kaige
 * @Date:2025/7/1
 */

@Service
public class ImageServiceImpl implements ImageService {

    @Autowired
    private ImageMapper imageMapper;
    // 保存图片到数据库
    public int saveImage(MultipartFile file,Long userId) throws IOException {
        Image image = new Image();
        image.setId(userId);//换读取当前登录用户id
        image.setName(file.getOriginalFilename());
        image.setContentType(file.getContentType());
        image.setData(file.getBytes());
        //System.out.println("updateImage 执行完毕" );
        return imageMapper.insertImage(image);
    }

    // 根据 ID 获取图片
    public Image getImageById(Long id) {
        //System.out.println("updateImage 执行完毕" );
        return imageMapper.selectImageById(id);
    }

    //更新图片
    public int updateImage(Long id, MultipartFile file) throws IOException {
        Image image = new Image();
        image.setId(id);
        image.setName(file.getOriginalFilename());
        image.setContentType(file.getContentType());
        image.setData(file.getBytes());
        //System.out.println("updateImage 执行完毕" );
        return imageMapper.updateImage(image);
    }
}