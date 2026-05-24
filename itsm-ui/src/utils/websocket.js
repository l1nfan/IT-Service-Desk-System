import SockJS from 'sockjs-client'
import { Client } from '@stomp/stompjs'
import { getToken } from '@/utils/auth'

let stompClient = null
let subscriptions = {}
let pendingSubscriptions = []

export function connectWebSocket() {
  if (!getToken()) return
  if (stompClient && stompClient.active) return

  stompClient = new Client({
    // 每次创建连接时动态获取最新 Token
    webSocketFactory: () => new SockJS(import.meta.env.VITE_APP_BASE_API + '/ws?token=' + getToken()),
    reconnectDelay: 5000,
    heartbeatIncoming: 10000,
    heartbeatOutgoing: 10000,
    onConnect: () => {
      console.log('WebSocket connected')
      reSubscribeAll()
      processPending()
    },
    onStompError: (frame) => {
      console.error('STOMP error:', frame)
    }
  })

  stompClient.activate()
}

function safeParseMessage(message, callback) {
  try {
    const data = JSON.parse(message.body)
    callback(data)
  } catch (e) {
    console.warn('WebSocket消息解析失败:', e)
  }
}

function reSubscribeAll() {
  const entries = Object.entries(subscriptions)
  subscriptions = {}
  for (const [key, { destination, callback }] of entries) {
    const sub = stompClient.subscribe(destination, (message) => {
      safeParseMessage(message, callback)
    })
    subscriptions[key] = { destination, callback, sub }
  }
}

export function disconnectWebSocket() {
  if (stompClient) {
    stompClient.deactivate()
    stompClient = null
    subscriptions = {}
  }
}

function addPendingSubscription(destination, callback) {
  // 去重：相同 destination 只保留最后一个
  pendingSubscriptions = pendingSubscriptions.filter(s => s.destination !== destination)
  pendingSubscriptions.push({ destination, callback })
}

export function subscribeToUserNotifications(userId, callback) {
  const destination = '/user/queue/notifications'
  if (!stompClient || !stompClient.connected) {
    addPendingSubscription(destination, callback)
    return
  }
  const sub = stompClient.subscribe(destination, (message) => {
    safeParseMessage(message, callback)
  })
  subscriptions['user-notifications'] = { destination, callback, sub }
}

export function subscribeToTicket(ticketId, callback) {
  const destination = '/topic/ticket/' + ticketId
  if (!stompClient || !stompClient.connected) {
    addPendingSubscription(destination, callback)
    return
  }
  const sub = stompClient.subscribe(destination, (message) => {
    safeParseMessage(message, callback)
  })
  subscriptions['ticket-' + ticketId] = { destination, callback, sub }
}

function processPending() {
  for (const { destination, callback } of pendingSubscriptions) {
    const sub = stompClient.subscribe(destination, (message) => {
      safeParseMessage(message, callback)
    })
    const key = 'pending-' + destination.replace(/[^a-zA-Z0-9]/g, '-')
    subscriptions[key] = { destination, callback, sub }
  }
  pendingSubscriptions = []
}

export function unsubscribe(key) {
  if (subscriptions[key]) {
    subscriptions[key].sub.unsubscribe()
    delete subscriptions[key]
  }
}
