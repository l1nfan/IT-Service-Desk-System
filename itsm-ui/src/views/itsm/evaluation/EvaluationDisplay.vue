<template>
  <div class="evaluation-display" v-if="evaluation">
    <el-descriptions title="工单评价" :column="2" border>
      <el-descriptions-item label="满意度">
        <el-rate v-model="evaluation.satisfaction" :max="5" disabled show-score />
      </el-descriptions-item>
      <el-descriptions-item label="评价人">{{ evaluation.evaluatorName }}</el-descriptions-item>
      <el-descriptions-item label="响应速度">
        <el-rate v-model="evaluation.responseSpeed" :max="5" disabled v-if="evaluation.responseSpeed" />
        <span v-else>-</span>
      </el-descriptions-item>
      <el-descriptions-item label="服务态度">
        <el-rate v-model="evaluation.serviceAttitude" :max="5" disabled v-if="evaluation.serviceAttitude" />
        <span v-else>-</span>
      </el-descriptions-item>
      <el-descriptions-item label="解决质量">
        <el-rate v-model="evaluation.resolveQuality" :max="5" disabled v-if="evaluation.resolveQuality" />
        <span v-else>-</span>
      </el-descriptions-item>
      <el-descriptions-item label="评价时间">{{ evaluation.evaluateTime }}</el-descriptions-item>
      <el-descriptions-item label="评价内容" :span="2">
        {{ evaluation.content || '无' }}
      </el-descriptions-item>
    </el-descriptions>
  </div>
  <el-empty v-else description="暂无评价" :image-size="60" />
</template>

<script setup>
defineProps({
  evaluation: { type: Object, default: null }
})
</script>

<style scoped>
.evaluation-display { padding: 10px 0; }
</style>
