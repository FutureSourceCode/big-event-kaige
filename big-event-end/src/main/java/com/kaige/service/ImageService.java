package com.kaige.service;

import com.kaige.pojo.Image;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

/**
 * @Description:图片服务接口
 * @Author:kaige
 * @Date:2025/7/1
 */

public interface ImageService {
     int saveImage(MultipartFile file,Long uerId)throws IOException;
     Image getImageById(Long id);
     int updateImage(Long id,MultipartFile file) throws IOException;
}
