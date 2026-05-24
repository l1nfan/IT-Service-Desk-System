<template>
  <div class="comment-section">
    <div class="comment-input">
      <el-input
        v-model="commentContent"
        type="textarea"
        :rows="3"
        placeholder="输入评论内容..."
        maxlength="2000"
        show-word-limit
      />
      <div class="comment-actions">
        <el-checkbox v-model="isInternal" v-hasPermi="['itsm:comment:add']">
          内部备注
        </el-checkbox>
        <el-button type="primary" size="small" @click="submitComment" :loading="submitting">
          发表评论
        </el-button>
      </div>
    </div>
    <div class="comment-list" v-if="commentList.length > 0">
      <div v-for="item in commentList" :key="item.commentId" class="comment-item">
        <div class="comment-header">
          <span class="comment-user">{{ item.createByName || item.createBy }}</span>
          <el-tag v-if="item.commentType === 2" size="small" type="warning">内部</el-tag>
          <span class="comment-time">{{ item.createTime }}</span>
          <el-button
            v-hasPermi="['itsm:comment:remove']"
            type="danger"
            link
            size="small"
            @click="handleDelete(item)"
            style="margin-left: auto;"
          >
            删除
          </el-button>
        </div>
        <div class="comment-content" v-html="item.content"></div>
      </div>
    </div>
    <el-empty v-else description="暂无评论" :image-size="60" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { listComment, addComment, delComment } from '@/api/itsm/comment'
import { getCurrentInstance } from 'vue'

const { proxy } = getCurrentInstance()
const props = defineProps({
  ticketId: { type: Number, required: true }
})

const commentContent = ref('')
const isInternal = ref(false)
const submitting = ref(false)
const commentList = ref([])

onMounted(() => {
  loadComments()
})

function loadComments() {
  listComment({ ticketId: props.ticketId }).then(res => {
    commentList.value = res.rows || []
  })
}

function submitComment() {
  if (!commentContent.value.trim()) {
    proxy.$modal.msgWarning('请输入评论内容')
    return
  }
  submitting.value = true
  addComment({
    ticketId: props.ticketId,
    content: commentContent.value,
    commentType: isInternal.value ? 2 : 1
  }).then(() => {
    proxy.$modal.msgSuccess('评论成功')
    commentContent.value = ''
    isInternal.value = false
    loadComments()
  }).finally(() => {
    submitting.value = false
  })
}

function handleDelete(item) {
  proxy.$modal.confirm('确认删除该评论？').then(() => {
    delComment(item.commentId).then(() => {
      proxy.$modal.msgSuccess('删除成功')
      loadComments()
    })
  }).catch(() => {})
}
</script>

<style scoped>
.comment-section { padding: 10px 0; }
.comment-input { margin-bottom: 20px; }
.comment-actions { display: flex; justify-content: space-between; align-items: center; margin-top: 10px; }
.comment-item { padding: 12px 0; border-bottom: 1px solid #ebeef5; }
.comment-header { display: flex; align-items: center; gap: 8px; margin-bottom: 8px; }
.comment-user { font-weight: 500; color: #303133; }
.comment-time { color: #909399; font-size: 12px; }
.comment-content { color: #606266; line-height: 1.6; }
</style>
