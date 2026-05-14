import { createFileRoute, Outlet } from '@tanstack/react-router'
import Header from '#/components/Header'

export const Route = createFileRoute('/_authenticated')({
	component: RouteComponent,
})

function RouteComponent() {
	return (
		<div className='bg-base-200'>
			<Header />
			<Outlet />
		</div>
	)
}
