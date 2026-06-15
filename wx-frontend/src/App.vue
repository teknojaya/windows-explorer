<script setup lang="ts">
import { onMounted, ref, computed } from 'vue'
import FolderNode from './components/FolderNode.vue'
import { getFolderTree } from './services/folderApi'
import type { Folder } from './types/folder'
import { getFiles } from './services/folderApi'
import type { FileItem } from './types/file'

const folders = ref<Folder[]>([])
const selectedFiles = ref<FileItem[]>([])
const search = ref('')

const selectedFolder = ref<Folder | null>(null)
const filteredFolders =
  computed(() =>
    filterTree(
      folders.value,
      search.value
    )
)


onMounted(async () => {
  try {
    folders.value = await getFolderTree()
  } catch (error) {
    console.error(error)
  }
})

async function selectFolder(
  folder: Folder
) {

  selectedFolder.value = folder

  try {

    selectedFiles.value =
      await getFiles(folder.id)

  } catch (error) {

    console.error(error)

    selectedFiles.value = []

  }

}

function filterTree(
  folders: Folder[],
  keyword: string
): Folder[] {

  if (!keyword.trim()) {
    return folders
  }

  const lowerKeyword =
    keyword.toLowerCase()

  return folders
    .map(folder => {

      const filteredChildren =
        filterTree(
          folder.children,
          keyword
        )

      const selfMatch =
        folder.name
          .toLowerCase()
          .includes(lowerKeyword)

      if (
        selfMatch ||
        filteredChildren.length
      ) {
        return {
          ...folder,
          children: filteredChildren
        }
      }

      return null

    })
    .filter(Boolean) as Folder[]
}

</script>

<template>
  <div class="explorer">

    <div class="left-panel">

      <h3>Folder Structure</h3>
      <div class="search-box">

        <input
          v-model="search"
          type="text"
          placeholder="Search folder..."
        />

      </div>
      
      <FolderNode
        v-for="folder in filteredFolders"
        :key="folder.id"
        :folder="folder"
        :selected-folder-id="selectedFolder?.id ?? null"
        @select="selectFolder"
      />

    </div>

    <div class="right-panel">

      <h3>Contents</h3>

      <template v-if="selectedFolder">

        <h4>
          📁 {{ selectedFolder.name }}
        </h4>

        <div
          v-if="selectedFolder.children.length === 0"
          class="empty-state"
        >
          No subfolders
        </div>

        <div
          v-for="child in selectedFolder.children"
          :key="child.id"
          class="folder-row"
        >
          📁 {{ child.name }}

        </div>

        <h4 style="margin-top: 24px">
          Files
        </h4>

        <div
          v-if="selectedFiles.length === 0"
          class="empty-state"
        >
          No files
        </div>

        <div
          v-for="file in selectedFiles"
          :key="file.id"
          class="folder-row"
        >
          📄 {{ file.name }}
        </div>

  </template>

  <template v-else>

    <div class="empty-state">
      Select folder...
    </div>

  </template>

</div>

  </div>
</template>

<style>
* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: Arial, Helvetica, sans-serif;
}

#app {
  height: 100vh;
}

.explorer {
  display: flex;
  height: 100vh;
}

.left-panel {
  width: 350px;
  border-right: 1px solid #ddd;
  padding: 16px;
  overflow-y: auto;
}

.right-panel {
  flex: 1;
  padding: 16px;
  overflow-y: auto;
}

.folder-row {
  text-align:left;
  padding: 8px;
  border-radius: 4px;
}

.folder-row:hover {
  background: #f5f5f5;
}

.empty-state {
  color: #888;
}

.search-box {
  margin-bottom: 16px;
}

.search-box input {
  width: 100%;
  padding: 10px 12px;

  border: 1px solid #ddd;
  border-radius: 8px;

  font-size: 14px;
}

</style>