package com.kaige.pojo;

import lombok.Data;

/**
 * @Description:头像实体
 * @Author:kaige
 * @Date:2025/7/1
 */

@Data
public class Image {
    private Long id;
    private String name;
    private String contentType;
    private byte[] data;
}