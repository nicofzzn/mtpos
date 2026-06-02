import HeaderLink from './HeaderLink'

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
					<HeaderLink to='/dashboard'>Dashboard</HeaderLink>
					<HeaderLink to='/order'>Order</HeaderLink>
					<HeaderLink to='/order-history'>Order History</HeaderLink>
					<HeaderLink to='/products'>Products</HeaderLink>
					<HeaderLink to='/stocks'>Stocks</HeaderLink>
					<HeaderLink to='/login'>Logout</HeaderLink>
				</div>
			</div>
		</header>
	)
}
