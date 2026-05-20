package com.kaige.mapper;

import com.kaige.pojo.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

/**
 * @Description:用户映射
 * @Author:kaige
 * @Date:2025/6/17
 */

@Mapper
public interface UserMapper {
    //根据用户名查询用户
    User findByUserName(String username);

    //添加
    void add(String username, String password);

    //更新
    void update(User user);

    //更新头像
    void updateAvatar(String avatarUrl,Integer id);

    //更新密码
    void updatePwd(String md5String, Integer id);
}
