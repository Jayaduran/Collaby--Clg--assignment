<template>
  <div class="flex justify-between items-center p-2 bg-muted/30 rounded-lg">
    <EmojiPicker
      ref="emojiPickerRef"
      :native="true"
      @select="onSelectEmoji"
      class="absolute bottom-16 left-4 z-50"
      v-if="isEmojiPickerVisible"
    />
    <div class="flex gap-2">
      <!-- File inputs -->
      <input type="file" class="hidden" ref="attachmentInput" multiple @change="handleFileUpload" />
      
      <!-- Simplified buttons -->
      <Button
        variant="ghost"
        size="sm"
        class="h-9 px-3 hover:bg-background"
        @click="triggerFileUpload"
      >
        <Paperclip class="h-4 w-4 mr-2" />
        Attach
      </Button>
      <Button
        variant="ghost"
        size="sm"
        class="h-9 px-3 hover:bg-background"
        @click="toggleEmojiPicker"
      >
        <Smile class="h-4 w-4 mr-2" />
        Emoji
      </Button>
    </div>
    <Button 
      class="h-9 px-6 bg-primary hover:bg-primary/90" 
      @click="handleSend" 
      :disabled="!enableSend" 
      :isLoading="isSending" 
      v-if="showSendButton"
    >
      <Send class="h-4 w-4 mr-2" />
      {{ $t('globals.messages.send') }}
    </Button>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { onClickOutside } from '@vueuse/core'
import { Button } from '@/components/ui/button'
import { Paperclip, Smile, Send } from 'lucide-vue-next'
import EmojiPicker from 'vue3-emoji-picker'
import 'vue3-emoji-picker/css'

const attachmentInput = ref(null)
// const inlineImageInput = ref(null)
const isEmojiPickerVisible = ref(false)
const emojiPickerRef = ref(null)
const emit = defineEmits(['emojiSelect'])

// Using defineProps for props that don't need two-way binding
defineProps({
  isFullscreen: Boolean,
  isSending: Boolean,
  enableSend: Boolean,
  handleSend: Function,
  showSendButton: {
    type: Boolean,
    default: true
  },
  handleFileUpload: Function,
  handleInlineImageUpload: Function
})

onClickOutside(emojiPickerRef, () => {
  isEmojiPickerVisible.value = false
})

const triggerFileUpload = () => {
  if (attachmentInput.value) {
    // Clear the value to allow the same file to be uploaded again.
    attachmentInput.value.value = ''
    attachmentInput.value.click()
  }
}

const toggleEmojiPicker = () => {
  isEmojiPickerVisible.value = !isEmojiPickerVisible.value
}

function onSelectEmoji(emoji) {
  emit('emojiSelect', emoji.i)
}
</script>
