<template>
  <div class="app-container">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" icon="Plus" @click="handleAdd" v-hasPermi="['itsm:knowledge:add']">新增</el-button>
      </el-col>
      <right-toolbar v-model:show-search="showSearch" @query-table="loadList" />
    </el-row>

    <el-form v-show="showSearch" ref="queryRef" :model="queryParams" :inline="true" label-width="68px">
      <el-form-item label="标题" prop="title">
        <el-input v-model="queryParams.title" placeholder="请输入标题" clearable @keyup.enter="loadList" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable>
          <el-option v-for="item in statusOptions" :key="item.value" :label="item.label" :value="item.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="loadList">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="list" border>
      <el-table-column label="标题" prop="title" min-width="200" show-overflow-tooltip />
      <el-table-column label="状态" prop="status" width="100" align="center">
        <template #default="scope">
          <dict-tag :options="itsm_knowledge_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="作者" prop="authorName" width="100" align="center" />
      <el-table-column label="浏览" prop="viewCount" width="70" align="center" />
      <el-table-column label="点赞" prop="likeCount" width="70" align="center" />
      <el-table-column label="置顶" prop="isTop" width="70" align="center">
        <template #default="scope">{{ scope.row.isTop === '1' ? '是' : '否' }}</template>
      </el-table-column>
      <el-table-column label="发布时间" prop="publishTime" width="160" align="center">
        <template #default="scope"><span>{{ parseTime(scope.row.publishTime) }}</span></template>
      </el-table-column>
      <el-table-column label="操作" width="260" align="center" fixed="right">
        <template #default="scope">
          <el-button link type="primary" icon="View" @click="handleView(scope.row)" v-hasPermi="['itsm:knowledge:query']">查看</el-button>
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-if="scope.row.status === 'DRAFT' || scope.row.status === 'PENDING_REVIEW'" v-hasPermi="['itsm:knowledge:edit']">编辑</el-button>
          <el-button link type="warning" @click="handleSubmitReview(scope.row)" v-if="scope.row.status === 'DRAFT'" v-hasPermi="['itsm:knowledge:review']">提交审核</el-button>
          <el-button link type="success" @click="handlePublish(scope.row)" v-if="scope.row.status === 'PENDING_REVIEW' || scope.row.status === 'ARCHIVED'" v-hasPermi="['itsm:knowledge:publish']">发布</el-button>
          <el-button link type="info" @click="handleArchive(scope.row)" v-if="scope.row.status === 'PUBLISHED'" v-hasPermi="['itsm:knowledge:edit']">归档</el-button>
          <el-button link type="danger" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['itsm:knowledge:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize" :total="total" @pagination="loadList" />

    <el-dialog :title="dialogTitle" v-model="open" width="800px" append-to-body>
      <el-form ref="formRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入标题" />
        </el-form-item>
        <el-form-item label="分类" prop="categoryId">
          <el-tree-select
            v-model="form.categoryId"
            :data="categoryOptions"
            :props="{ value: 'categoryId', label: 'categoryName', children: 'children' }"
            value-key="categoryId"
            placeholder="请选择分类"
            check-strictly
          />
        </el-form-item>
        <el-form-item label="标签">
          <el-input v-model="tagInput" placeholder="输入标签，以逗号分隔" />
        </el-form-item>
        <el-form-item label="内容" prop="content">
          <Editor v-model="form.content" :min-height="300" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="open = false">取 消</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="ItsmKnowledge">
import { ref, onMounted, getCurrentInstance } from 'vue'
import { listKnowledge, getKnowledge, addKnowledge, updateKnowledge, delKnowledge, submitForReview, publishKnowledge, archiveKnowledge } from '@/api/itsm/knowledge'
import { listCategory } from '@/api/itsm/category'
import { useRouter } from 'vue-router'

const { proxy } = getCurrentInstance()
const router = useRouter()
const { itsm_knowledge_status } = useDict('itsm_knowledge_status')

const list = ref([])
const loading = ref(false)
const total = ref(0)
const open = ref(false)
const dialogTitle = ref('')
const showSearch = ref(true)
const tagInput = ref('')
const isEdit = ref(false)
const categoryOptions = ref([])

const queryParams = ref({ pageNum: 1, pageSize: 10, title: undefined, status: undefined })
const form = ref({ knowledgeId: undefined, title: '', content: '', categoryId: undefined, tags: [] })

const statusOptions = [
  { value: 'DRAFT', label: '草稿' },
  { value: 'PENDING_REVIEW', label: '待审核' },
  { value: 'PUBLISHED', label: '已发布' },
  { value: 'ARCHIVED', label: '已归档' }
]

const rules = {
  title: [{ required: true, message: '标题不能为空', trigger: 'blur' }],
  content: [{ required: true, message: '内容不能为空', trigger: 'blur' }]
}

function loadList() {
  loading.value = true
  listKnowledge(queryParams.value).then(res => {
    list.value = res.rows
    total.value = res.total
    loading.value = false
  })
}

function resetQuery() {
  queryParams.value = { pageNum: 1, pageSize: 10, title: undefined, status: undefined }
  loadList()
}

function resetForm() {
  form.value = { knowledgeId: undefined, title: '', content: '', categoryId: undefined, tags: [] }
  tagInput.value = ''
}

function handleAdd() {
  resetForm()
  isEdit.value = false
  dialogTitle.value = '新增知识文章'
  open.value = true
}

function handleUpdate(row) {
  resetForm()
  isEdit.value = true
  dialogTitle.value = '编辑知识文章'
  getKnowledge(row.knowledgeId).then(res => {
    form.value = res.data
    tagInput.value = (res.data.tags || []).join(', ')
  })
  open.value = true
}

function handleView(row) {
  router.push('/itsm/knowledge/detail?knowledgeId=' + row.knowledgeId)
}

function handleDelete(row) {
  proxy.$modal.confirm('确认删除文章"' + row.title + '"？').then(() => {
    return delKnowledge(row.knowledgeId)
  }).then(() => {
    loadList()
    proxy.$modal.msgSuccess('删除成功')
  }).catch(() => {})
}

function handleSubmitReview(row) {
  submitForReview(row.knowledgeId).then(() => {
    proxy.$modal.msgSuccess('提交审核成功')
    loadList()
  })
}

function handlePublish(row) {
  publishKnowledge(row.knowledgeId).then(() => {
    proxy.$modal.msgSuccess('发布成功')
    loadList()
  })
}

function handleArchive(row) {
  proxy.$modal.confirm('确认归档文章"' + row.title + '"？').then(() => {
    return archiveKnowledge(row.knowledgeId)
  }).then(() => {
    loadList()
    proxy.$modal.msgSuccess('归档成功')
  }).catch(() => {})
}

function submitForm() {
  proxy.$refs.formRef.validate(valid => {
    if (valid) {
      form.value.tags = tagInput.value ? tagInput.value.split(',').map(s => s.trim()).filter(Boolean) : []
      if (isEdit.value) {
        updateKnowledge(form.value).then(() => {
          proxy.$modal.msgSuccess('修改成功')
          open.value = false
          loadList()
        })
      } else {
        addKnowledge(form.value).then(() => {
          proxy.$modal.msgSuccess('新增成功')
          open.value = false
          loadList()
        })
      }
    }
  })
}

function getCategoryTree() {
  listCategory().then(response => {
    categoryOptions.value = response.data
  })
}

onMounted(() => { loadList(); getCategoryTree() })
</script>
