import { expect, test } from 'claude-code/testing'

import { suggest } from './register'

const Q = 'What should this session be called?'

test('suggest takes the first words, capped', () => {
  expect(suggest('  fix   the login bug  ')).toBe('fix the login bug')
  expect(suggest('one two three four five six seven')).toBe('one two three four five six')
  expect(suggest('a'.repeat(60)).length).toBe(40)
})

test('first prompt asks once and sets the typed name', async ($, on) => {
  on('classic.UserPromptSubmit', () => ({}))
  const asked: string[] = []
  on('tool.call', { tool: 'AskUserQuestion' }, (_, e) => {
    asked.push(e.questions[0]?.question ?? '')

    return { result: { questions: e.questions, answers: { [Q]: 'My session' } } } as never
  })

  const first = await $.classic.UserPromptSubmit({ prompt: 'fix the login bug' })
  const second = await $.classic.UserPromptSubmit({ prompt: 'and the tests' })

  expect(asked).toEqual([Q])
  expect(first.sessionTitle).toBe('My session')
  expect(second.sessionTitle).toBeUndefined()
})

test('Esc sets no name; commands and named sessions are not asked', async ($, on) => {
  on('classic.UserPromptSubmit', () => ({}))
  const asked: string[] = []
  on('tool.call', { tool: 'AskUserQuestion' }, (_, e) => {
    asked.push('x')

    return { deny: 'dismissed' }
  })

  const cmd = await $.classic.UserPromptSubmit({ prompt: '/model' })
  const named = await $.classic.UserPromptSubmit({ prompt: 'hi', session_title: 'Already' })
  const skipped = await $.classic.UserPromptSubmit({ prompt: 'hello there' })

  expect(asked).toEqual(['x'])
  expect(cmd.sessionTitle).toBeUndefined()
  expect(named.sessionTitle).toBeUndefined()
  expect(skipped.sessionTitle).toBeUndefined()
})
