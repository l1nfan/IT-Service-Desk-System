<template>
  <div class="app-container">
    <div class="search-header">
      <el-input v-model="keyword" placeholder="输入关键词搜索知识文章..." clearable size="large" @keyup.enter="handleSearch">
        <template #append>
          <el-button icon="Search" @click="handleSearch" :loading="searching">搜索</el-button>
        </template>
      </el-input>
    </div>
    <div class="search-result" v-if="searched">
      <p v-if="list.length === 0">未找到相关文章</p>
      <el-card v-for="item in list" :key="item.knowledgeId" shadow="hover" class="result-card" @click="goDetail(item.knowledgeId)">
        <div class="result-title">{{ item.title }}</div>
        <div class="result-meta">
          <span>{{ item.authorName }}</span>
          <span>{{ parseTime(item.publishTime) }}</span>
          <span>{{ item.viewCount }} 次浏览</span>
        </div>
        <div class="result-tags" v-if="item.tags && item.tags.length > 0">
          <el-tag v-for="tag in item.tags" :key="tag" size="small" style="margin-right: 6px">{{ tag }}</el-tag>
        </div>
      </el-card>
    </div>
    <el-empty v-else description="请输入关键词搜索" :image-size="80" />
  </div>
</template>

<script setup name="KnowledgeSearch">
import { ref } from 'vue'
import { searchKnowledge } from '@/api/itsm/knowledge'
import { getCurrentInstance } from 'vue'
import { useRouter } from 'vue-router'

const { proxy } = getCurrentInstance()
const router = useRouter()

const keyword = ref('')
const list = ref([])
const searched = ref(false)
const searching = ref(false)

function handleSearch() {
  if (!keyword.value.trim()) {
    proxy.$modal.msgWarning('请输入搜索关键词')
    return
  }
  searching.value = true
  searchKnowledge(keyword.value.trim()).then(res => {
    list.value = res.rows || []
    searched.value = true
  }).finally(() => { searching.value = false })
}

function goDetail(id) {
  router.push('/itsm/knowledge/detail?knowledgeId=' + id)
}
</script>

<style scoped>
.search-header { max-width: 600px; margin: 0 auto 30px auto; }
.search-result { max-width: 800px; margin: 0 auto; }
.result-card { margin-bottom: 12px; cursor: pointer; }
.result-title { font-size: 16px; font-weight: 500; margin-bottom: 8px; color: #303133; }
.result-meta { display: flex; gap: 16px; color: #909399; font-size: 12px; margin-bottom: 6px; }
.result-tags { margin-top: 4px; }
</style>
