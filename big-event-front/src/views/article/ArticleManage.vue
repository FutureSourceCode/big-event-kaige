<script setup>
import { Edit, Delete, Plus } from '@element-plus/icons-vue'
import { ref, onMounted } from 'vue'
import { QuillEditor } from '@vueup/vue-quill'
import '@vueup/vue-quill/dist/vue-quill.snow.css'
import { ElMessage, ElMessageBox } from 'element-plus'
// 导入接口
import { 
  articleCategoryListService, 
  articleListService, 
  articleAddService,
  articleUpdateService,
  articleDeleteService
} from '@/api/article.js'

// 文章分类数据
const categorys = ref([])
const categoryId = ref('')
const state = ref('')

// 文章列表与分页
const articles = ref([])
const pageNum = ref(1)
const total = ref(0)
const pageSize = ref(3)

// 抽屉控制
const visibleDrawer = ref(false)

// 文章表单
const articleModel = ref({
  title: '',
  categoryId: '',
  coverImg: '',
  content: '',
  state: ''
})

// 编辑模式控制
const isEdit = ref(false)
// 正在编辑的文章ID
const editArticleId = ref(null)

// 封面类型：local-本地图片(默认)  network-网络地址
const coverType = ref('local')
// 网络图片地址
const networkImgUrl = ref('')

// 每页条数改变
const onSizeChange = (size) => {
  pageSize.value = size
  articleList()
}

// 页码改变
const onCurrentChange = (num) => {
  pageNum.value = num
  articleList()
}

// 查询文章分类
const articleCategoryList = async () => {
  const res = await articleCategoryListService()
  categorys.value = res.data
}

// 查询文章列表
const articleList = async () => {
  const params = {
    pageNum: pageNum.value,
    pageSize: pageSize.value,
    categoryId: categoryId.value || null,
    state: state.value || null
  }
  const res = await articleListService(params)
  total.value = res.data.total
  articles.value = res.data.items
  // 拼接分类名称
  articles.value.forEach(item => {
    const cate = categorys.value.find(c => c.id === item.categoryId)
    item.categoryName = cate ? cate.categoryName : '未分类'
  })
}

// 本地图片选择：生成本地预览URL
const handleLocalImageChange = (file) => {
  articleModel.value.coverImg = URL.createObjectURL(file.raw)
  console.log("本地图片：",URL.createObjectURL(file.raw))
}

// 切换封面类型：清空数据，避免冲突
const handleCoverTypeChange = () => {
  articleModel.value.coverImg = ''
  networkImgUrl.value = ''
}

// 添加/编辑文章
const addArticle = async (clickState) => {
  // 完整表单非空校验
  if (!articleModel.value.title.trim()) return ElMessage.warning('请输入文章标题')
  if (!articleModel.value.categoryId) return ElMessage.warning('请选择文章分类')
  if (!articleModel.value.coverImg) return ElMessage.warning('请设置文章封面')
  if (!articleModel.value.content.trim()) return ElMessage.warning('请输入文章内容')

  try {
    const params = {
      ...articleModel.value,
      state: clickState
    }
    if (isEdit.value) {
      // 编辑模式：调用更新接口
      params.id = editArticleId.value
      await articleUpdateService(params)
      ElMessage.success('文章更新成功！')
    } else {
      // 添加模式：调用添加接口
      await articleAddService(params)
      ElMessage.success('文章发布成功！')
    }
    // 重置表单
    visibleDrawer.value = false
    articleModel.value = { title: '', categoryId: '', coverImg: '', content: '', state: '' }
    coverType.value = 'local'
    networkImgUrl.value = ''
    isEdit.value = false
    editArticleId.value = null
    // 刷新列表
    articleList()
  } catch (err) {
    console.log(err)
    ElMessage.error('提交失败，请重试')
  }
}

// 打开编辑抽屉，填充当前文章数据
const handleEdit = (row) => {
  isEdit.value = true
  editArticleId.value = row.id
  // 赋值表单数据
  articleModel.value = {
    title: row.title,
    categoryId: row.categoryId,
    coverImg: row.coverImg,
    content: row.content,
    state: row.state
  }
  // 自动匹配封面类型
  if(row.coverImg.startsWith('http') || row.coverImg.startsWith('https')){
    coverType.value = 'network'
    networkImgUrl.value = row.coverImg
  }else{
    coverType.value = 'local'
    networkImgUrl.value = ''
  }
  visibleDrawer.value = true
}

// 删除文章
const handleDelete = async (row) => {
  try {
    await ElMessageBox.confirm('确定要删除这篇文章吗？', '提示', {
      type: 'warning'
    })
    await articleDeleteService(row.id)
    ElMessage.success('删除成功！')
    articleList()
  } catch (err) {
    if (err !== 'cancel') {
      ElMessage.error('删除失败，请重试')
    }
  }
}

// 初始化
onMounted(() => {
  articleCategoryList()
  articleList()
})
</script>

<template>
  <el-card class="page-container">
    <template #header>
      <div class="header">
        <span>文章管理</span>
        <el-button type="primary" @click="visibleDrawer = true">添加文章</el-button>
      </div>
    </template>

    <!-- 搜索区域 -->
    <el-form inline>
      <el-form-item label="文章分类：">
        <el-select v-model="categoryId" placeholder="请选择">
          <el-option v-for="c in categorys" :key="c.id" :label="c.categoryName" :value="c.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="发布状态：">
        <el-select v-model="state" placeholder="请选择">
          <el-option label="已发布" value="已发布" />
          <el-option label="草稿" value="草稿" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="articleList">搜索</el-button>
        <el-button @click="categoryId = ''; state = ''">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 文章列表 -->
    <el-table :data="articles" width="100%">
      <el-table-column label="文章标题" width="400" prop="title" />
      <el-table-column label="分类" prop="categoryName" />
      <el-table-column label="发表时间" prop="createTime" />
      <el-table-column label="状态" prop="state" />
      <el-table-column label="封面" width="120">
        <template #default="{ row }">
          <img :src="row.coverImg" style="width:60px;height:60px;object-fit:cover" />
        </template>
      </el-table-column>
      <el-table-column label="操作" width="100">
        <template #default="{ row }">
          <el-button 
            :icon="Edit" 
            circle 
            plain 
            type="primary" 
            @click="handleEdit(row)" 
          />
          <el-button 
            :icon="Delete" 
            circle 
            plain 
            type="danger" 
            @click="handleDelete(row)" 
          />
        </template>
      </el-table-column>
      <template #empty><el-empty description="暂无数据" /></template>
    </el-table>

    <!-- 分页 -->
    <el-pagination
      v-model:current-page="pageNum"
      v-model:page-size="pageSize"
      :page-sizes="[3,5,10,15]"
      layout="jumper,total,sizes,prev,pager,next"
      background
      :total="total"
      @size-change="onSizeChange"
      @current-change="onCurrentChange"
      style="margin-top:20px;justify-content:flex-end"
    />

    <!-- 添加/编辑文章抽屉 -->
    <el-drawer 
      v-model="visibleDrawer" 
      :title="isEdit ? '编辑文章' : '添加文章'" 
      direction="rtl" 
      size="50%"
    >
      <el-form :model="articleModel" label-width="100px">
        <el-form-item label="文章标题">
          <el-input v-model="articleModel.title" placeholder="请输入文章标题" />
        </el-form-item>
        
        <el-form-item label="文章分类">
          <el-select v-model="articleModel.categoryId" placeholder="请选择文章分类">
            <el-option v-for="c in categorys" :key="c.id" :label="c.categoryName" :value="c.id" />
          </el-select>
        </el-form-item>

        <!-- 文章封面-->
        <el-form-item label="文章封面">
          <div style="display: flex; align-items: center; gap: 10px;">
            <el-select 
                v-model="coverType" 
                style="width: 160px;" 
                @change="handleCoverTypeChange"
            >
             <el-option label="本地图片" value="local" />
             <el-option label="网络图片地址" value="network" />
            </el-select>

            <!-- 本地图片上传 -->
            <el-upload
              v-if="coverType === 'local'"
              class="avatar-uploader"
              :auto-upload="false"
              :show-file-list="false"
              :on-change="handleLocalImageChange"
            >
            <img v-if="articleModel.coverImg" :src="articleModel.coverImg" class="avatar" />
            <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
            </el-upload>

            <!-- 网络图片输入框 -->
            <el-input
              v-if="coverType === 'network'"
              v-model="networkImgUrl"
              placeholder="请输入网络图片URL"
              style="width: 350px;"
              @input="articleModel.coverImg = networkImgUrl"
            />
          </div>
        </el-form-item>

        <el-form-item label="文章内容">
          <div class="editor">
            <quill-editor theme="snow" v-model:content="articleModel.content" contentType="html" />
          </div>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" @click="addArticle('已发布')">发布文章</el-button>
          <el-button type="info" @click="addArticle('草稿')">存为草稿</el-button>
        </el-form-item>
      </el-form>
    </el-drawer>
  </el-card>
</template>

<style lang="scss" scoped>
.page-container {
  min-height: 100%;
  .header {
    display: flex;
    justify-content: space-between;
    align-items: center;
  }
}
.avatar-uploader {
  :deep(.avatar) {
    width: 100px;
    height: 100px;
    display: block;
    object-fit: cover;
  }
  :deep(.el-upload) {
    border: 1px dashed var(--el-border-color);
    border-radius: 6px;
    cursor: pointer;
  }
  :deep(.el-upload:hover) {
    border-color: var(--el-color-primary);
  }
  :deep(.avatar-uploader-icon) {
    font-size: 24px;
    color: #8c939d;
    width: 100px;
    height: 100px;
    text-align: center;
    line-height: 100px;
  }
}
.editor {
  width: 100%;
  :deep(.ql-editor) {
    min-height: 200px;
  }
}
</style>