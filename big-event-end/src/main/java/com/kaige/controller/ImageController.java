package com.kaige.controller;

import com.kaige.pojo.Image;
import com.kaige.service.ImageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

/**
 * @Description:头像存储控制器
 * @Author:kaige
 * @Date:2025/6/13
 */

@CrossOrigin(origins = "http://localhost:5173")
@RestController
@RequestMapping("/api/avatar")
public class ImageController {

    @Autowired
    private ImageService imageService;

    // 显示图片
    @GetMapping("/show/{id}")
    public ResponseEntity<?> getImage(@PathVariable Long id) {
        Image image = imageService.getImageById(id);
        if (image == null) {
            return ResponseEntity.notFound().build();
        }

        // 设置响应头，告诉浏览器这是图片
        HttpHeaders headers = new HttpHeaders();
        // 根据实际图片格式调整（png/jpg）
        headers.setContentType(MediaType.IMAGE_PNG);
        // 设置缓存，减轻服务器压力
        headers.setCacheControl("max-age=86400");

        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(image.getContentType()))
                .body(image.getData());
    }

}
