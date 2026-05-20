<script setup>
import { Plus, Upload } from '@element-plus/icons-vue' 
import useUserInfoStore from '@/stores/userInfo.js'
import { ElMessage } from 'element-plus'
import { ref, onMounted } from 'vue'
import { updateAvatarService } from '@/api/user.js'

const uploadRef = ref(null)
const imgUrl = ref('')
const selectedFile = ref(null)

const userInfoStore = useUserInfoStore()

onMounted(() => {
  imgUrl.value = userInfoStore.info.userPic
})

const handleChange = (file) => {
  selectedFile.value = file.raw
  imgUrl.value = URL.createObjectURL(file.raw)
}

// 上传头像
const uploadAvatar = async () => {
  if (!selectedFile.value) {
    ElMessage.warning('请先选择图片！')
    return
  }
  const formData = new FormData()
  formData.append('file', selectedFile.value)
  
  try {
    // 调用封装接口
    const res = await updateAvatarService(formData)
    if (res.code === 0) {
      ElMessage.success('上传成功，正在刷新...')
      userInfoStore.info.userPic = res.data
      location.reload() 
    } else {
      ElMessage.error(res.message || '上传失败')
    }
  } catch (error) {
    console.error(error)
    ElMessage.error('服务器连接错误')
  }
}
</script>

<template>
  <el-card class="page-container">
    <template #header>
      <div class="header">
        <span>更换头像</span>
      </div>
    </template>
    <el-row>
      <el-col :span="12">
        <el-upload
          ref="uploadRef"
          class="avatar-uploader"
          :show-file-list="false"
          :auto-upload="false"
          :on-change="handleChange"
        >
          <img v-if="imgUrl" :src="imgUrl" class="preview-img" />
          <el-icon v-else class="avatar-uploader-icon">
            <Plus />
          </el-icon>
        </el-upload>
      </el-col>
    </el-row>
    <el-row style="margin-top: 20px">
      <el-button type="primary" :icon="Plus" size="large" @click="uploadRef.$el.querySelector('input').click()">
        选择图片
      </el-button>
      <el-button type="success" :icon="Upload" size="large" @click="uploadAvatar">
        上传头像
      </el-button>
    </el-row>
  </el-card>
</template>

<style scoped>
.avatar-uploader {
  width: 300px;
  height: 220px;
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative; 
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: #fbfbfb;
}
.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 100%;
  height: 100%;
  text-align: center;
  line-height: 220px;
}
.preview-img {
  position: absolute;
  top: 0;
  left: 0;
  width: 100% !important;
  height: 100% !important;
  object-fit: cover !important; 
}
</style>