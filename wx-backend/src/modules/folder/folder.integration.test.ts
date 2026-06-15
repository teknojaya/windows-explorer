import request from 'supertest';
import { describe, it, expect } from 'vitest';

import app from '../../server';

describe('Folder API', () => {

  it('GET /api/v1/folders should return folders', async () => {

    const response = await request(app)
      .get('/api/v1/folders');

    expect(response.status)
      .toBe(200);

    expect(
      Array.isArray(response.body)
    ).toBe(true);

  });

  it('GET /api/v1/folders/tree should return tree', async () => {

    const response = await request(app)
      .get('/api/v1/folders/tree');

    expect(response.status)
      .toBe(200);

    expect(
      Array.isArray(response.body)
    ).toBe(true);

  });

});