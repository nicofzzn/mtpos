import { HistoryIcon } from 'lucide-react'
import {
	Table,
	TableBody,
	TableCell,
	TableFooter,
	TableHead,
	TableHeader,
	TableRow,
} from './ui/table'

interface Props {
	transactions: {
		orderId: string
		cashier: string
		items: string
		total: number
	}[]
}

export default function RecentTransactionTable({ transactions }: Props) {
	return (
		<div className='text-neutral border bg-base-100 border-neutral-300 rounded-(--radius-box) p-4'>
			<div className='flex items-center gap-1 text-sm mb-3 font-semibold'>
				<HistoryIcon size='18' className='text-sm' />
				Recent Transactions
			</div>
			<Table>
				<TableHeader>
					<TableRow className='border-neutral-400'>
						<TableHead className='w-25'>Order Id</TableHead>
						<TableHead>Cashier</TableHead>
						<TableHead>Items</TableHead>
						<TableHead className='text-right'>Total</TableHead>
					</TableRow>
				</TableHeader>
				<TableBody>
					{transactions.slice(0, 3).map((t) => (
						<TableRow key={t.orderId} className='border-neutral-300'>
							<TableCell className='font-medium'>{t.orderId}</TableCell>
							<TableCell>{t.cashier}</TableCell>
							<TableCell>{t.items}</TableCell>
							<TableCell className='text-right'>{t.total}</TableCell>
						</TableRow>
					))}
				</TableBody>
				<TableFooter className='border-neutral-400'>
					<TableRow>
						<TableCell colSpan={3}>Total</TableCell>
						<TableCell className='text-right'>$2,500.00</TableCell>
					</TableRow>
				</TableFooter>
			</Table>
		</div>
	)
}
