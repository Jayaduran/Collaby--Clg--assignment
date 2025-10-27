<template>
  <div class="flex flex-col items-start mb-4">
    <!-- Message Bubble -->
    <div class="flex flex-row gap-3 w-full max-w-[85%]">
      <!-- Avatar -->
      <Avatar class="w-9 h-9 shadow-sm">
        <AvatarImage :src="getAvatar" />
        <AvatarFallback class="text-xs font-semibold bg-muted">
          {{ avatarFallback }}
        </AvatarFallback>
      </Avatar>

      <!-- Message Content -->
      <div class="flex-1">
        <div
          class="flex flex-col rounded-2xl px-4 py-3 bg-muted/80 shadow-sm"
          :class="{
            'show-quoted-text': showQuotedText,
            'hide-quoted-text': !showQuotedText
          }"
        >
          <!-- Sender Name and Time -->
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

          <!-- Message Text -->
          <Letter
            :html="sanitizedMessageContent"
            :allowedSchemas="['cid', 'https', 'http', 'mailto']"
            class="text-sm leading-relaxed native-html break-all"
            :class="{ 'mb-2': message.attachments.length > 0 }"
          />

          <!-- Quoted Text Toggle -->
          <div
            v-if="hasQuotedContent"
            @click="toggleQuote"
            class="text-xs cursor-pointer text-primary/70 hover:text-primary px-2 py-1 w-max rounded transition-all mt-1"
          >
            {{
              showQuotedText ? t('conversation.hideQuotedText') : t('conversation.showQuotedText')
            }}
          </div>

          <!-- Attachments -->
          <MessageAttachmentPreview :attachments="nonInlineAttachments" v-if="nonInlineAttachments.length > 0" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue'
import { useConversationStore } from '@/stores/conversation'
import { Avatar, AvatarFallback, AvatarImage } from '@/components/ui/avatar'
import { Letter } from 'vue-letter'
import { formatMessageTimestamp } from '@/utils/datetime'
import { useAppSettingsStore } from '@/stores/appSettings'
import { useI18n } from 'vue-i18n'
import MessageAttachmentPreview from '@/features/conversation/message/attachment/MessageAttachmentPreview.vue'
import MessageEnvelope from './MessageEnvelope.vue'

const props = defineProps({
  message: Object
})

const convStore = useConversationStore()
const settingsStore = useAppSettingsStore()
const showQuotedText = ref(false)
const { t } = useI18n()

const getAvatar = computed(() => {
  return convStore.current?.contact?.avatar_url || ''
})
const sanitizedMessageContent = computed(() => {
  let content = props.message.content || ''
  const baseUrl = settingsStore.settings['app.root_url']

  // Replace CID with URL for inline attachments from the message.
  content = props.message.attachments.reduce(
    (acc, { content_id, url }) => acc.replace(new RegExp(`cid:${content_id}`, 'g'), url),
    content
  )

  // Add base URL to all img src starting with /uploads/ as vue-letter does not allow relative URLs.
  content = content.replace(/src="\/uploads\//g, `src="${baseUrl}/uploads/`)

  return content
})

const hasQuotedContent = computed(() => sanitizedMessageContent.value.includes('<blockquote'))

const toggleQuote = () => {
  showQuotedText.value = !showQuotedText.value
}

const nonInlineAttachments = computed(() =>
  props.message.attachments.filter((attachment) => attachment.disposition !== 'inline')
)

const getFullName = computed(() => {
  const contact = convStore.current?.contact || {}
  return `${contact.first_name || ''} ${contact.last_name || ''}`.trim()
})

const avatarFallback = computed(() => {
  const contact = convStore.current?.contact || {}
  return (contact.first_name || '').toUpperCase().substring(0, 2)
})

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
