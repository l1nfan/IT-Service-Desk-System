import request from '@/utils/request'

export function listChangeLog(query) {
  return request({
    url: '/itsm/change-log/list',
    method: 'get',
    params: query
  })
}
