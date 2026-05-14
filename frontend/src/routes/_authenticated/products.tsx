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
import type { Product } from '#/types/models'

export const Route = createFileRoute('/_authenticated/products')({
	component: RouteComponent,
})

const columnHelper = createColumnHelper<Product>()

const columns = [
	columnHelper.accessor('name', {
		header: 'Name',
	}),
	columnHelper.accessor('sku', {
		header: 'SKU',
	}),
	columnHelper.accessor('price', {
		header: 'Price',
		cell: (info) => `$${info.getValue().toFixed(2)}`,
	}),
	columnHelper.accessor('current_stock', {
		header: 'Stock',
	}),
	columnHelper.accessor('active', {
		header: 'Status',
		cell: (info) =>
			info.getValue() ? (
				<span className='flex items-center gap-1 text-green-600'>
					<CheckIcon size='14' />
					Active
				</span>
			) : (
				<span className='flex items-center gap-1 text-neutral-500'>
					<XIcon size='14' />
					Inactive
				</span>
			),
	}),
]

const defaultData: Product[] = [
	{
		id: 1,
		account_id: 1,
		active: true,
		current_stock: 150,
		name: 'Espresso Shot',
		price: 3.5,
		sku: 'BEV-001',
		track_inventory: true,
		created_at: 1,
		updated_at: 1,
	},
	{
		id: 2,
		account_id: 1,
		active: true,
		current_stock: 200,
		name: 'Cappuccino',
		price: 4.5,
		sku: 'BEV-002',
		track_inventory: true,
		created_at: 1,
		updated_at: 1,
	},
	{
		id: 3,
		account_id: 1,
		active: true,
		current_stock: 80,
		name: 'Blueberry Muffin',
		price: 3.0,
		sku: 'FOD-001',
		track_inventory: true,
		created_at: 1,
		updated_at: 1,
	},
	{
		id: 4,
		account_id: 1,
		active: false,
		current_stock: 0,
		name: 'Cold Brew',
		price: 5.0,
		sku: 'BEV-003',
		track_inventory: true,
		created_at: 1,
		updated_at: 1,
	},
	{
		id: 5,
		account_id: 1,
		active: true,
		current_stock: 300,
		name: 'Croissant',
		price: 3.75,
		sku: 'FOD-002',
		track_inventory: true,
		created_at: 1,
		updated_at: 1,
	},
]

function RouteComponent() {
	const [data] = useState<Product[]>(defaultData)

	const table = useReactTable<Product>({
		data,
		columns,
		getCoreRowModel: getCoreRowModel(),
	})

	return (
		<div className='text-neutral border bg-base-100 border-neutral-300 rounded-(--radius-box) p-4'>
			<div className='flex items-center justify-between text-sm mb-3'>
				<div className='flex items-center gap-1 font-semibold'>
					<BoxIcon size='18' className='text-sm' />
					Products list
				</div>
				<div className='flex items-center border border-neutral-300 rounded-(--radius-box) p-2 hover:brightness-75 hover:cursor-pointer'>
					<PlusIcon size='18' className='text-sm' />
					Add product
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
