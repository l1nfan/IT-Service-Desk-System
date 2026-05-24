<template>
  <div class="app-container">
    <el-page-header @back="goBack" content="文章详情" />
    <div v-loading="loading" style="margin-top: 20px">
      <el-card shadow="never">
        <h2 style="margin: 0 0 16px 0">{{ knowledge.title }}</h2>
        <div class="article-meta">
          <span>作者: {{ knowledge.authorName }}</span>
          <span>状态: <dict-tag :options="itsm_knowledge_status" :value="knowledge.status" /></span>
          <span>浏览: {{ knowledge.viewCount }}</span>
          <span>点赞: {{ knowledge.likeCount }}</span>
          <span v-if="knowledge.publishTime">发布: {{ parseTime(knowledge.publishTime) }}</span>
        </div>
        <div class="article-tags" v-if="knowledge.tags && knowledge.tags.length > 0">
          <el-tag v-for="tag in knowledge.tags" :key="tag" size="small" style="margin-right: 6px">{{ tag }}</el-tag>
        </div>
        <el-divider />
        <div class="article-content" v-html="knowledge.content" />
        <div v-if="knowledge.sourceTicketId" style="margin-top: 16px; color: #909399">
          <el-link type="primary" @click="goToTicket">关联工单: {{ knowledge.sourceTicketId }}</el-link>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup name="KnowledgeDetail">
import { ref, onMounted } from 'vue'
import { getKnowledge } from '@/api/itsm/knowledge'
import { useRouter, useRoute } from 'vue-router'

const router = useRouter()
const route = useRoute()
const { itsm_knowledge_status } = useDict('itsm_knowledge_status')

const knowledge = ref({})
const loading = ref(true)

function goBack() {
  router.push('/itsm/knowledge')
}

function goToTicket() {
  router.push('/itsm/ticket/detail?ticketId=' + knowledge.value.sourceTicketId)
}

onMounted(() => {
  const knowledgeId = route.query.knowledgeId
  if (knowledgeId) {
    getKnowledge(knowledgeId).then(res => {
      knowledge.value = res.data
      loading.value = false
    })
  }
})
</script>

<style scoped>
.article-meta { display: flex; gap: 24px; color: #909399; font-size: 13px; margin-bottom: 12px; }
.article-tags { margin-bottom: 8px; }
.article-content { line-height: 1.8; font-size: 15px; }
</style>
