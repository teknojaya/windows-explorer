export interface FolderNode {
  id: string;
  name: string;
  parent_id: string | null;
  children: FolderNode[];
}


export function buildTree(
  folders: any[]
): FolderNode[] {

  const map = new Map();

  folders.forEach(folder => {

    map.set(folder.id, {
      ...folder,
      children: []
    });

  });

  const roots: FolderNode[] = [];

  folders.forEach(folder => {

    const node = map.get(folder.id);

    if (!folder.parent_id) {

      roots.push(node);

      return;
    }

    const parent =
      map.get(folder.parent_id);

    if (parent) {
      parent.children.push(node);
    }

  });

  return roots;
}