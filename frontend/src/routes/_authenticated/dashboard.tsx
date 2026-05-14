import { createFileRoute } from '@tanstack/react-router'
import RecentTransactionTable from '#/components/RecentTransactionTable'
import TodaysRevenueCard from '#/components/TodaysRevenueCard'

export const Route = createFileRoute('/_authenticated/dashboard')({
	component: RouteComponent,
})

function RouteComponent() {
	return (
		<div className='p-3 md:p-5'>
			<div className='grid grid-cols-4 grid-rows-1 gap-2'>
				<div className='col-span-2 md:col-span-1'>
					<TodaysRevenueCard />
				</div>
				<div className='col-span-2 md:col-span-1'>
					<TodaysRevenueCard />
				</div>
				<div className='col-span-2 md:col-span-1'>
					<TodaysRevenueCard />
				</div>
				<div className='col-span-2 md:col-span-1'>
					<TodaysRevenueCard />
				</div>
				<div className='col-span-4'>
					<RecentTransactionTable
						transactions={[
							{
								orderId: '7dff3e9',
								cashier: 'John Doe',
								items: 'Coffee Latte, Americano',
								total: 35000,
							},
							{
								orderId: '7dff3e9',
								cashier: 'John Doe',
								items: 'Coffee Latte, Americano',
								total: 35000,
							},
						]}
					/>
				</div>
			</div>
		</div>
	)
}
