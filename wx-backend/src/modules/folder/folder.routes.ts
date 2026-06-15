import { Router } from 'express';
import { FolderController } from './folder.controller';

const router = Router();

const controller =
  new FolderController();

router.get(
  '/',
  controller.getAllFolders
);

router.get(
  '/tree',
  controller.getTree
);

router.get(
  '/:id/files',
  controller.getFiles
);

export default router;