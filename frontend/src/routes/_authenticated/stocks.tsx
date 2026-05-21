import { createFileRoute } from '@tanstack/react-router'
import {
	createColumnHelper,
	flexRender,
	getCoreRowModel,
	useReactTable,
} from '@tanstack/react-table'
import { BoxIcon, CheckIcon, PlusIcon, XIcon } from 'lucide-react'
import { useState } from 'react'
import {
	Table,
	TableBody,
	TableCell,
	TableHead,
	TableHeader,
	TableRow,
} from '#/components/ui/table'
import type { StockTransaction } from '#/types/models'

const columnHelper = createColumnHelper<StockTransaction>()

const columns = [
	columnHelper.accessor('created_at', {
		header: 'Timestamp',
	}),
	columnHelper.accessor('transaction_type', {
		header: 'Type',
	}),
	columnHelper.accessor('quantity', {
		header: 'Quantity',
	}),
	columnHelper.accessor('product.name', {
		header: 'Product',
	}),
	columnHelper.accessor('user.name', {
		header: 'User',
	}),
	columnHelper.accessor('notes', {
		header: 'Notes',
	}),
]

const defaultData: StockTransaction[] = [
	{
		id: 1,
		transaction_type: 'sales',
		quantity: -1,
		notes: 'Sold 1 unit',
		product: {
			id: 20,
			name: 'Americano',
		},
		user: {
			id: 2,
			name: 'Arthur Callahan',
		},
		created_at: 1,
		updated_at: 2,
	},
]

export const Route = createFileRoute('/_authenticated/stocks')({
	component: RouteComponent,
})

function RouteComponent() {
	const [data] = useState<StockTransaction[]>(defaultData)

	const table = useReactTable<StockTransaction>({
		data,
		columns,
		getCoreRowModel: getCoreRowModel(),
		filterFns: {
			fuzzy: () => false,
		},
	})

	return (
		<div className='text-neutral border bg-base-100 border-neutral-300 rounded-(--radius-box) p-4'>
			<div className='flex items-center justify-between text-sm mb-3'>
				<div className='flex items-center gap-1 font-semibold'>
					<BoxIcon size='18' className='text-sm' />
					Stock Management
				</div>
			</div>

			<Table>
				<TableHeader>
					{table.getHeaderGroups().map((headerGroup) => (
						<TableRow key={headerGroup.id} className='border-neutral-400'>
							{headerGroup.headers.map((header) => (
								<TableHead key={header.id}>
									{header.isPlaceholder
										? null
										: flexRender(
												header.column.columnDef.header,
												header.getContext(),
											)}
								</TableHead>
							))}
						</TableRow>
					))}
				</TableHeader>
				<TableBody>
					{table.getRowModel().rows.map((row) => (
						<TableRow key={row.id} className='border-neutral-300'>
							{row.getVisibleCells().map((cell) => (
								<TableCell key={cell.id}>
									{flexRender(cell.column.columnDef.cell, cell.getContext())}
								</TableCell>
							))}
						</TableRow>
					))}
				</TableBody>
			</Table>
		</div>
	)
}
