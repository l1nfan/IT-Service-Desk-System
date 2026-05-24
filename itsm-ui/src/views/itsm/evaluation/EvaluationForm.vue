<template>
  <div class="evaluation-form">
    <el-form ref="formRef" :model="form" label-width="100px">
      <el-form-item label="满意度" required>
        <el-rate v-model="form.satisfaction" :max="5" show-score />
      </el-form-item>
      <el-form-item label="响应速度">
        <el-rate v-model="form.responseSpeed" :max="5" />
      </el-form-item>
      <el-form-item label="服务态度">
        <el-rate v-model="form.serviceAttitude" :max="5" />
      </el-form-item>
      <el-form-item label="解决质量">
        <el-rate v-model="form.resolveQuality" :max="5" />
      </el-form-item>
      <el-form-item label="评价内容">
        <el-input v-model="form.content" type="textarea" :rows="3" placeholder="请输入评价内容（选填）" maxlength="500" show-word-limit />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="submitForm" :loading="submitting">提交评价</el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { addEvaluation } from '@/api/itsm/evaluation'
import { getCurrentInstance } from 'vue'

const { proxy } = getCurrentInstance()
const props = defineProps({
  ticketId: { type: Number, required: true }
})
const emit = defineEmits(['submitted'])

const submitting = ref(false)
const form = ref({
  ticketId: props.ticketId,
  satisfaction: 0,
  responseSpeed: 0,
  serviceAttitude: 0,
  resolveQuality: 0,
  content: ''
})

function submitForm() {
  if (form.value.satisfaction === 0) {
    proxy.$modal.msgWarning('请选择满意度评分')
    return
  }
  submitting.value = true
  addEvaluation(form.value).then(() => {
    proxy.$modal.msgSuccess('评价提交成功')
    emit('submitted')
  }).finally(() => {
    submitting.value = false
  })
}
</script>

<style scoped>
.evaluation-form { padding: 10px 0; }
</style>
