import { Link, type LinkComponentProps } from '@tanstack/react-router'
import type { ReactNode } from 'react'

export default function HeaderLink({
	to,
	children,
	...props
}: LinkComponentProps & { children?: ReactNode }) {
	return (
		<Link
			to={to}
			activeProps={{
				className: 'brightness-80',
			}}
			className='py-1 px-2 bg-base-100 border rounded border-neutral-400 hover:brightness-110'
			{...props}
		>
			{children}
		</Link>
	)
}
