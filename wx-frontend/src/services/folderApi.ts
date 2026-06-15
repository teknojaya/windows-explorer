import type { Folder } from '../types/folder';
import type { FileItem } from '../types/file'


export async function getFolderTree(): Promise<Folder[]> {

  const response = await fetch(
    'http://localhost:3000/api/v1/folders/tree'
  );

  if (!response.ok) {
    throw new Error('Failed to fetch folders');
  }

  return response.json();
}


export async function getFiles(
  folderId: string
): Promise<FileItem[]> {

  const response = await fetch(
    `http://localhost:3000/api/v1/folders/${folderId}/files`
  )

  return response.json()

}