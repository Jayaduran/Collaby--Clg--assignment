<template>
  <div
    class="group relative px-4 py-3 transition-all duration-150 cursor-pointer border-b border-border/40 hover:bg-accent/40"
    :class="{
      'bg-accent/60 border-l-4 border-l-primary': conversation.uuid === currentConversation?.uuid
    }"
    @click="navigateToConversation(conversation.uuid)"
  >
    <div class="flex items-start gap-3">
      <!-- Avatar -->
      <Avatar class="w-11 h-11 rounded-full shadow-sm">
        <AvatarImage
          :src="conversation.contact.avatar_url || ''"
          class="object-cover"
          v-if="conversation.contact.avatar_url || ''"
        />
        <AvatarFallback class="text-sm font-semibold bg-primary/10">
          {{ conversation.contact.first_name.substring(0, 2).toUpperCase() }}
        </AvatarFallback>
      </Avatar>

      <!-- Content -->
      <div class="flex-1 min-w-0">
        <!-- Name and Time -->
        <div class="flex items-center justify-between gap-2 mb-1">
          <h3 class="text-sm font-semibold truncate">
            {{ contactFullName }}
          </h3>
          <span class="text-xs text-muted-foreground whitespace-nowrap" v-if="conversation.last_message_at">
            {{ relativeLastMessageTime }}
          </span>
        </div>

        <!-- Message Preview -->
        <div class="flex items-center justify-between gap-2">
          <div class="text-sm text-muted-foreground flex items-center gap-1.5 flex-1 truncate">
            <Reply
              class="text-primary flex-shrink-0"
              :size="14"
              v-if="conversation.last_message_sender === 'agent'"
            />
            <span class="truncate">{{ trimmedLastMessage }}</span>
          </div>
          <div
            v-if="conversation.unread_message_count > 0"
            class="flex items-center justify-center min-w-[22px] h-[22px] px-1.5 bg-primary text-primary-foreground text-xs font-semibold rounded-full"
          >
            {{ conversation.unread_message_count }}
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { getRelativeTime } from '@/utils/datetime'
import { Reply } from 'lucide-vue-next'
import { Avatar, AvatarFallback, AvatarImage } from '@/components/ui/avatar'

let timer = null
const now = ref(new Date())
const router = useRouter()
const route = useRoute()
const frdStatus = ref('')
const rdStatus = ref('')
const nrdStatus = ref('')

const props = defineProps({
  conversation: Object,
  currentConversation: Object,
  contactFullName: String
})

const navigateToConversation = (uuid) => {
  const baseRoute = route.name.includes('team')
    ? 'team-inbox-conversation'
    : route.name.includes('view')
      ? 'view-inbox-conversation'
      : 'inbox-conversation'
  router.push({
    name: baseRoute,
    params: {
      uuid,
      ...(baseRoute === 'team-inbox-conversation' && { teamID: route.params.teamID }),
      ...(baseRoute === 'view-inbox-conversation' && { viewID: route.params.viewID })
    }
  })
}

onMounted(() => {
  timer = setInterval(() => {
    now.value = new Date()
  }, 60000)
})

onUnmounted(() => {
  if (timer) clearInterval(timer)
})

const trimmedLastMessage = computed(() => {
  const message = props.conversation.last_message || ''
  return message.length > 60 ? message.slice(0, 60) + '...' : message
})

const relativeLastMessageTime = computed(() => {
  return props.conversation.last_message_at
    ? getRelativeTime(props.conversation.last_message_at, now.value)
    : ''
})
</script>
