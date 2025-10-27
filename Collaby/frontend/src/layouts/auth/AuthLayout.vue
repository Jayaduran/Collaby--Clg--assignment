<template>
  <div class="min-h-screen flex flex-col bg-zinc-950 dark">
    <main class="flex-1 flex items-center justify-center p-4">
      <div class="w-full max-w-[450px]">
        <slot></slot>
      </div>
    </main>
    <div class="flex justify-center mb-6">
      <a
        href="https://collaby.io/"
        class="text-sm text-center text-zinc-400 hover:text-zinc-300"
        target="_blank"
        rel="noopener noreferrer"
      >
        Powered by Collaby
      </a>
    </div>
  </div>
</template>

<script setup></script>
