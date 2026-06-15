<script setup lang="ts">
import { ref } from 'vue'
import type { Folder } from '../types/folder'

const props = defineProps<{
  folder: Folder
  selectedFolderId: string | null
}>()

const emit = defineEmits<{
  select: [folder: Folder]
}>()

const expanded = ref(true)

function handleClick() {
  emit('select', props.folder)
}
</script>

<template>
  <div>

    <div class="folder-item">

      <span
        class="toggle"
        v-if="folder.children.length"
        @click.stop="expanded = !expanded"
      >
        {{ expanded ? '▼' : '▶' }}
      </span>

      <span
        class="toggle"
        v-else
      >
        &nbsp;
      </span>

      <span
        class="folder-name"
        :class="{
            selected: selectedFolderId === folder.id
        }"
        @click="handleClick"
        >
        📁 {{ folder.name }}
      </span>

    </div>

    <div
      v-if="expanded && folder.children.length"
      class="children"
    >
        <FolderNode
            v-for="child in folder.children"
            :key="child.id"
            :folder="child"
            :selected-folder-id="selectedFolderId"
            @select="emit('select', $event)"
        />

    </div>

  </div>
</template>

<style scoped>
.folder-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 4px 0;
}

.toggle {
  width: 16px;
  text-align: center;
  cursor: pointer;
  flex-shrink: 0;
}

.children {
  margin-left: 24px;
}

.folder-name {
  cursor: pointer;
  padding: 4px 8px;
  border-radius: 6px;
  transition: all 0.15s ease;
}

.folder-name:hover {
  background: #f3f4f6;
}

.folder-name.selected {
  background: #dbeafe;
  color: #1d4ed8;
  font-weight: 600;
}
</style>