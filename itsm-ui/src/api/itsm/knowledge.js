import request from '@/utils/request'

export function listKnowledge(query) {
  return request({
    url: '/itsm/knowledge/list',
    method: 'get',
    params: query
  })
}

export function getKnowledge(knowledgeId) {
  return request({
    url: '/itsm/knowledge/' + knowledgeId,
    method: 'get'
  })
}

export function addKnowledge(data) {
  return request({
    url: '/itsm/knowledge',
    method: 'post',
    data: data
  })
}

export function updateKnowledge(data) {
  return request({
    url: '/itsm/knowledge',
    method: 'put',
    data: data
  })
}

export function delKnowledge(knowledgeIds) {
  return request({
    url: '/itsm/knowledge/' + knowledgeIds,
    method: 'delete'
  })
}

export function submitForReview(knowledgeId) {
  return request({
    url: '/itsm/knowledge/submit-review/' + knowledgeId,
    method: 'put'
  })
}

export function approveKnowledge(knowledgeId) {
  return request({
    url: '/itsm/knowledge/approve/' + knowledgeId,
    method: 'put'
  })
}

export function publishKnowledge(knowledgeId) {
  return request({
    url: '/itsm/knowledge/publish/' + knowledgeId,
    method: 'put'
  })
}

export function archiveKnowledge(knowledgeId) {
  return request({
    url: '/itsm/knowledge/archive/' + knowledgeId,
    method: 'put'
  })
}

export function searchKnowledge(keyword) {
  return request({
    url: '/itsm/knowledge/search',
    method: 'get',
    params: { keyword }
  })
}

export function generateFromTicket(ticketId) {
  return request({
    url: '/itsm/knowledge/generate-from-ticket/' + ticketId,
    method: 'post'
  })
}
