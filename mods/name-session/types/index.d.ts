export type Asked = boolean

declare module 'claude-code' {
  interface PluginState {
    'name-session': { asked: Asked }
  }
}
