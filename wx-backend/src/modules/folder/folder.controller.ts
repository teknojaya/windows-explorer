import { Request, Response } from 'express';
import { FolderService } from './folder.service'; // Adjust path as needed

export class FolderController {
  // Use a proper constructor type instead of an assignment
  constructor(
    private readonly service: FolderService = new FolderService()
  ) {}

  getFiles = async (req: Request, res: Response): Promise<void> => {
    try {
      // Force the param to be a string
      const folderId = String(req.params.id);
      
      const files = await this.service.getFiles(folderId);

      const result = files.map(file => ({
        ...file,
        id: file.id.toString(),
        folder_id: file.folder_id.toString()
      }));

      res.json(result);
    } catch (error) {
      res.status(500).json({ message: 'Internal server error' });
    }
  };

  getAllFolders = async (req: Request, res: Response): Promise<void> => {
    try {
      const folders = await this.service.getAllFolders();

      const result = folders.map(folder => ({
        ...folder,
        id: folder.id.toString(),
        parent_id: folder.parent_id?.toString() ?? null
      }));

      res.json(result);
    } catch (error) {
      res.status(500).json({ message: 'Internal server error' });
    }
  };

  getTree = async (req: Request, res: Response): Promise<void> => {
    try {
      const tree = await this.service.getFolderTree();
      res.json(tree);
    } catch (error) {
      res.status(500).json({ message: 'Internal server error' });
    }
  };
}
