import { Link } from '@tanstack/react-router'
import ThemeToggle from './ThemeToggle'

export default function Header() {
	return (
		<header className='w-full border-b border-b-gray-300 py-3 px-4 bg-base-100 text-sm text-neutral'>
			<div className='flex justify-between'>
				<div className='flex items-center'>
					<div className='flex flex-col items-start justify-center'>
						<span className='font-bold'>Nico Faza</span>
						<span className=''>Admin</span>
					</div>
				</div>
				<div className='flex gap-1 items-center justify-between'>
					<Link
						to='/dashboard'
						className='py-1 px-2 bg-base-100 border rounded border-neutral-400 hover:brightness-110'
					>
						Dashboard
					</Link>
					<Link
						to='/products'
						className='py-1 px-2 bg-base-100 border rounded border-neutral-400 hover:brightness-110'
					>
						Products
					</Link>
					<Link
						to='/dashboard'
						className='py-1 px-2 bg-base-100 border rounded border-neutral-400 hover:brightness-110'
					>
						Stocks
					</Link>
					<Link
						to='/login'
						className='py-1 px-2 bg-base-100 border rounded border-neutral-400 hover:brightness-110'
					>
						Logout
					</Link>
				</div>
			</div>
		</header>
	)
}
