import { createFileRoute, Outlet } from '@tanstack/react-router'
import Header from '#/components/Header'

export const Route = createFileRoute('/_authenticated')({
	component: RouteComponent,
})

function RouteComponent() {
	return (
		<div className='bg-base-200'>
			<Header />
			<div className='p-3 md:p-5'>
				<Outlet />
			</div>
		</div>
	)
}
