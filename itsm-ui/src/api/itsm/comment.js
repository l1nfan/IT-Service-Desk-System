import request from '@/utils/request'

export function listComment(query) {
  return request({
    url: '/itsm/comment/list',
    method: 'get',
    params: query
  })
}

export function getComment(commentId) {
  return request({
    url: '/itsm/comment/' + commentId,
    method: 'get'
  })
}

export function addComment(data) {
  return request({
    url: '/itsm/comment',
    method: 'post',
    data: data
  })
}

export function delComment(commentIds) {
  return request({
    url: '/itsm/comment/' + commentIds,
    method: 'delete'
  })
}
