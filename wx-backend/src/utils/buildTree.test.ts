import { describe, it, expect } from 'vitest'
import { buildTree } from './buildTree'

describe('buildTree', () => {

  it('should build tree correctly', () => {

    const folders = [
      {
        id: '1',
        name: 'Documents',
        parent_id: null
      },
      {
        id: '2',
        name: 'Projects',
        parent_id: '1'
      },
      {
        id: '3',
        name: 'React',
        parent_id: '2'
      }
    ]

    const result = buildTree(folders)

    expect(result.length).toBe(1)
    expect(result[0].name).toBe('Documents')
    expect(result[0].children[0].name).toBe('Projects')
    expect(
      result[0].children[0].children[0].name
    ).toBe('React')

  })

  it('should support multiple root folders', () => {

    const folders = [
      {
        id: '1',
        name: 'Documents',
        parent_id: null
      },
      {
        id: '2',
        name: 'Downloads',
        parent_id: null
      }
    ]

    const result = buildTree(folders)

    expect(result.length).toBe(2)

  })

  it('should return empty array', () => {

    const result = buildTree([])

    expect(result).toEqual([])

  })

  it('should support deep nesting', () => {

    const folders = [
      { id: '1', name: 'L1', parent_id: null },
      { id: '2', name: 'L2', parent_id: '1' },
      { id: '3', name: 'L3', parent_id: '2' },
      { id: '4', name: 'L4', parent_id: '3' }
    ]

    const result = buildTree(folders)

    expect(
      result[0]
        .children[0]
        .children[0]
        .children[0]
        .name
    ).toBe('L4')

  })

})