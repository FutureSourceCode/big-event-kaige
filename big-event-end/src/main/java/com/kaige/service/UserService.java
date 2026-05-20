package com.kaige.service;

import com.kaige.pojo.User;

/**
 * @Description:用户服务接口
 * @Author:kaige
 * @Date:2025/6/22
 */

public interface UserService {
    //根据用户名查询用户
    User findByUserName(String username);

    //注册
    void register(String username, String password);

    //更新
    void update(User user);

    //更新头像
    void updateAvatar(String avatarUrl);

    //更新密码
    void updatePwd(String newPwd);
}
