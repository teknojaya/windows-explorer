import { FolderRepository } from './folder.repository';
import { buildTree } from '../../utils/buildTree';

export class FolderService {

  constructor(
    private readonly repository =
      new FolderRepository()
  ) {}

  async getFiles(folderId: string) {
    return this.repository
      .findFilesByFolderId(folderId);
  }

  async getAllFolders() {
    return this.repository.findAll();
  }

  async getFolderTree() {

    const folders =
      await this.repository.findAll();

    const result = folders.map(folder => ({
      ...folder,
      id: folder.id.toString(),
      parent_id:
        folder.parent_id?.toString()
        ?? null
    }));

    return buildTree(result);
  }

}