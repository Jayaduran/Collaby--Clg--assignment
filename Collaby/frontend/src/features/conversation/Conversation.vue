<template>
  <div class="flex flex-col h-screen">
    <!-- Clean Header -->
    <div class="h-14 flex-shrink-0 px-4 border-b border-border/50 flex items-center justify-between bg-background/80 backdrop-blur-sm">
      <div class="flex items-center gap-3">
        <span v-if="!conversationStore.conversation.loading" class="text-base font-semibold">
          {{ conversationStore.currentContactName }}
        </span>
        <Skeleton class="w-[130px] h-6" v-else />
      </div>
      <div>
        <DropdownMenu>
          <DropdownMenuTrigger>
            <div
              class="flex items-center gap-2 cursor-pointer bg-primary/10 hover:bg-primary/20 px-3 py-1.5 rounded-lg text-sm transition-colors"
              v-if="!conversationStore.conversation.loading"
            >
              <div class="w-2 h-2 rounded-full bg-primary"></div>
              <span class="font-medium">
                {{ conversationStore.current?.status }}
              </span>
            </div>
            <Skeleton class="w-[70px] h-8 rounded-lg" v-else />
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end">
            <DropdownMenuItem
              v-for="status in conversationStore.statusOptions"
              :key="status.value"
              @click="handleUpdateStatus(status.label)"
              class="cursor-pointer"
            >
              {{ status.label }}
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
    </div>

    <!-- Messages & reply box -->
    <div class="flex flex-col flex-grow overflow-hidden bg-background">
      <MessageList class="flex-1 overflow-y-auto px-2 py-4" />
      <div class="sticky bottom-0 border-t border-border/50 bg-background/95 backdrop-blur-sm">
        <ReplyBox />
      </div>
    </div>
  </div>
</template>

<script setup>
import { useConversationStore } from '@/stores/conversation'
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger
} from '@/components/ui/dropdown-menu'
import MessageList from '@/features/conversation/message/MessageList.vue'
import ReplyBox from './ReplyBox.vue'
import { EMITTER_EVENTS } from '@/constants/emitterEvents.js'
import { CONVERSATION_DEFAULT_STATUSES } from '@/constants/conversation'
import { useEmitter } from '@/composables/useEmitter'
import { Skeleton } from '@/components/ui/skeleton'
const conversationStore = useConversationStore()
const emitter = useEmitter()

const handleUpdateStatus = (status) => {
  if (status === CONVERSATION_DEFAULT_STATUSES.SNOOZED) {
    emitter.emit(EMITTER_EVENTS.SET_NESTED_COMMAND, {
      command: 'snooze',
      open: true
    })
    return
  }
  conversationStore.updateStatus(status)
}
</script>
