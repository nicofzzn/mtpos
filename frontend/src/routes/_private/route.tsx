import { createFileRoute, Outlet } from '@tanstack/react-router'
import Header from '#/components/Header'

export const Route = createFileRoute('/_private')({
	component: RouteComponent,
})

function RouteComponent() {
	return (
		<div className='min-h-screen bg-base-200 flex flex-col'>
			<Header />
			<div className='p-3 md:p-5 grow flex flex-col'>
				<Outlet />
			</div>
		</div>
	)
}
