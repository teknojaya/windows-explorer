import express from 'express';
import cors from 'cors';

import folderRoutes
from './modules/folder/folder.routes';

const app = express();

app.use(cors());

app.use(express.json());

app.use(
  '/api/v1/folders',
  folderRoutes
);

export default app;