import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/')({ component: App })

function App() {
  return (
    <>
      <a href="/login">Login</a>
      <br/>
      <a href="/login">Login</a>
    </>
  )
}
