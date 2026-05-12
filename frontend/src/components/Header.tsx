import { Link } from '@tanstack/react-router'
import ThemeToggle from './ThemeToggle'

export default function Header() {
  return (
    <header className="w-full border-b border-b-gray-300 p-4">
      <div className='flex justify-between'>
        <div className="flex items-center">Nico</div>
      </div>
    </header>
  )
}
