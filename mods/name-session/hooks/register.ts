import { atom, update } from 'claude-code'
import type { Register } from 'claude-code'

import type { Asked } from '../types'
let dateTime = new Date().toDateString()
const UNTITLED = dateTime

// Set once the question has been asked this session (survives reloads).
const asked = atom({ plugin: 'name-session', key: 'asked' } as const, false as Asked)

// First few words of the prompt, as a suggested name.
export function suggest(prompt: string): string {
  const words = prompt.replace(/\s+/g, ' ').trim().split(' ').slice(0, 6).join(' ')

  return words.length > 40 ? `${words.slice(0, 39).trimEnd()}…` : words
}

export const register: Register = on => {
  on('classic.UserPromptSubmit', async ($, e, next) => {
    const isPerson = e.source === undefined || e.source === 'user'
    const isCommand = e.prompt.trimStart().startsWith('/')
    const hasName = (e.session_title ?? '') !== ''

    if (!isPerson || isCommand || hasName) {
      return next(e)
    }

    // Ask once per session; Esc (or no one to ask) means no name.
    const title = await (async () => {
      let isFirst = false
      await update($, asked, was => {
        isFirst = !was

        return true
      })

      if (!isFirst) {
        return ''
      }
      const guess = suggest(e.prompt)
      const options = guess !== '' && guess !== UNTITLED ? [guess, UNTITLED] : [UNTITLED, 'New session']

      return (await $.ui.ask('What should this session be called?', { header: 'Session', options })).trim()
    })().catch(() => '')

    const result = await next(e)

    return title === '' ? result : { ...result, sessionTitle: title }
  })
}
