import request from '@/utils/request'

export function listEvaluation(query) {
  return request({
    url: '/itsm/evaluation/list',
    method: 'get',
    params: query
  })
}

export function getEvaluation(evaluationId) {
  return request({
    url: '/itsm/evaluation/' + evaluationId,
    method: 'get'
  })
}

export function getEvaluationByTicket(ticketId) {
  return request({
    url: '/itsm/evaluation/ticket/' + ticketId,
    method: 'get'
  })
}

export function addEvaluation(data) {
  return request({
    url: '/itsm/evaluation',
    method: 'post',
    data: data
  })
}
