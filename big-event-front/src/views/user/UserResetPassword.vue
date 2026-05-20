<script setup>
import { ref } from 'vue'
import { ElMessage } from 'element-plus'
import { useTokenStore } from '@/stores/token.js'
import { useRouter } from 'vue-router'
import { updatePwdService } from '@/api/user.js'

const tokenStore = useTokenStore()
const router = useRouter()

// 表单数据
const form = ref({
  oldPwd: '',
  newPwd: '',
  rePwd: ''
})

// 表单校验规则
const rules = {
  oldPwd: [
    { required: true, message: '请输入原密码', trigger: 'blur' }
  ],
  newPwd: [
    { required: true, message: '请输入新密码', trigger: 'blur' },
    { min: 5, max: 16, message: '密码长度需在5-16位之间', trigger: 'blur' }
  ],
  rePwd: [
    { required: true, message: '请再次输入新密码', trigger: 'blur' },
    {
      validator: (rule, value, callback) => {
        if (value !== form.value.newPwd) {
          callback(new Error('两次输入的新密码不一致'))
        } else {
          callback()
        }
      },
      trigger: 'blur'
    }
  ]
}

const formRef = ref(null)

// 提交修改密码
const handleSubmit = async () => {
  await formRef.value.validate(async (valid) => {
    if (!valid) return
    try {
      // 调用封装接口
      await updatePwdService({
        old_pwd: form.value.oldPwd,
        new_pwd: form.value.newPwd,
        re_pwd: form.value.rePwd
      })
      ElMessage.success('密码修改成功，请重新登录')
      // 清空token，跳转到登录页
      tokenStore.removeToken()
      router.push('/login')
    } catch (err) {
      ElMessage.error(err.response?.data?.msg || '密码修改失败')
    }
  })
}

// 重置表单
const handleReset = () => {
  formRef.value.resetFields()
}
</script>

<template>
  <el-card class="page-container">
    <template #header>
      <div class="header">重置密码</div>
    </template>
    <el-form
      ref="formRef"
      :model="form"
      :rules="rules"
      label-width="100px"
      style="max-width: 400px"
    >
      <el-form-item label="原密码" prop="oldPwd">
        <el-input
          v-model="form.oldPwd"
          type="password"
          placeholder="请输入原密码"
          show-password
        />
      </el-form-item>
      <el-form-item label="新密码" prop="newPwd">
        <el-input
          v-model="form.newPwd"
          type="password"
          placeholder="请输入新密码"
          show-password
        />
      </el-form-item>
      <el-form-item label="确认密码" prop="rePwd">
        <el-input
          v-model="form.rePwd"
          type="password"
          placeholder="请再次输入新密码"
          show-password
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="handleSubmit">确认修改</el-button>
        <el-button @click="handleReset">重置</el-button>
      </el-form-item>
    </el-form>
  </el-card>
</template>

<style scoped>
.page-container {
  margin: 20px;
}
</style>