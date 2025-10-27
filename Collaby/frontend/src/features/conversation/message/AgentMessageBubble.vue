<template>
  <div class="flex flex-col items-end text-left mb-4">
    <!-- Message Bubble -->
    <div class="flex flex-row gap-3 justify-end w-full max-w-[85%] ml-auto">
      <!-- Bubble Wrapper -->
      <div class="flex-1 flex justify-end">
        <div
          class="flex flex-col rounded-2xl px-4 py-3 shadow-sm max-w-full"
          :class="{
            'bg-[#E3F2FD] dark:bg-[#1E3A5F] border border-blue-200 dark:border-blue-900': !message.private,
            'bg-[#FFF3E0] dark:bg-[#4C3A24] border border-amber-200 dark:border-amber-900': message.private,
            'opacity-60': message.status === 'pending'
          }"
        >
          <!-- Sender Name -->
          <div class="flex items-center justify-between mb-2">
            <p class="text-xs font-semibold text-foreground/80">
              {{ getFullName }}
            </p>
            <span class="text-xs text-muted-foreground ml-3">
              {{ formatMessageTimestamp(message.created_at) }}
            </span>
          </div>

          <!-- Message Envelope (if email) -->
          <MessageEnvelope :message="message" v-if="showEnvelope" class="mb-2" />

          <!-- Message Content -->
          <div
            v-dompurify-html="messageContent"
            class="text-sm leading-relaxed break-words native-html"
            :class="{ 'mb-2': message.attachments.length > 0 }"
          />

          <!-- Attachments -->
          <MessageAttachmentPreview :attachments="nonInlineAttachments" v-if="nonInlineAttachments.length > 0" />

          <!-- Status Icons -->
          <div class="flex items-center gap-1.5 mt-2 justify-end" v-if="isPrivateMessage || showCheckCheck || showRetry">
            <Lock :size="12" v-if="isPrivateMessage" class="text-amber-600 dark:text-amber-400" />
            <Check :size="14" v-if="showCheckCheck" class="text-green-600" />
            <RotateCcw
              :size="12"
              @click="retryMessage(message)"
              class="cursor-pointer text-red-500 hover:text-red-700 transition-colors"
              v-if="showRetry"
            />
          </div>
        </div>
      </div>

      <!-- Avatar -->
      <Avatar class="w-9 h-9 shadow-sm">
        <AvatarImage :src="getAvatar" />
        <AvatarFallback class="text-xs font-semibold bg-primary/10">
          {{ avatarFallback }}
        </AvatarFallback>
      </Avatar>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useConversationStore } from '@/stores/conversation'
import { Lock, RotateCcw, Check } from 'lucide-vue-next'
import { revertCIDToImageSrc } from '@/utils/strings'
import { formatMessageTimestamp } from '@/utils/datetime'
import { Avatar, AvatarFallback, AvatarImage } from '@/components/ui/avatar'
import MessageAttachmentPreview from '@/features/conversation/message/attachment/MessageAttachmentPreview.vue'
import MessageEnvelope from './MessageEnvelope.vue'
import api from '@/api'

const props = defineProps({
  message: Object
})
const convStore = useConversationStore()

const participant = computed(() => {
  return convStore.conversation?.participants?.[props.message.sender_id] ?? {}
})

const getFullName = computed(() => {
  const firstName = participant.value?.first_name ?? 'User'
  const lastName = participant.value?.last_name ?? ''
  return `${firstName} ${lastName}`
})

const getAvatar = computed(() => {
  return participant.value?.avatar_url || ''
})

const messageContent = computed(() => {
  return revertCIDToImageSrc(props.message.content)
})

const nonInlineAttachments = computed(() =>
  props.message.attachments.filter((attachment) => attachment.disposition !== 'inline')
)

const isPrivateMessage = computed(() => {
  return props.message.private
})

const showCheckCheck = computed(() => {
  return props.message.status == 'sent' && !isPrivateMessage.value
})

const showRetry = computed(() => {
  return props.message.status == 'failed'
})

const avatarFallback = computed(() => {
  const firstName = participant.value?.first_name ?? 'A'
  return firstName.toUpperCase().substring(0, 2)
})

const retryMessage = (msg) => {
  api.retryMessage(convStore.current.uuid, msg.uuid)
}

const showEnvelope = computed(() => {
  return (
    props.message.meta?.from?.length ||
    props.message.meta?.to?.length ||
    props.message.meta?.cc?.length ||
    props.message.meta?.bcc?.length ||
    props.message.meta?.subject
  )
})
</script>

<style scoped>
.overflow-wrap-anywhere {
  overflow-wrap: anywhere;
}
</style>
