import { prisma } from '../../prisma';

export class FolderRepository {

  async findAll() {
    return prisma.folders.findMany({
      orderBy: {
        id: 'asc'
      }
    });
  }

  async findFilesByFolderId(folderId: string) {
    return prisma.files.findMany({
      where: {
        folder_id: BigInt(folderId)
      },
      orderBy: {
        name: 'asc'
      }
    });
  }

}