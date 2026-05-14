import { createFileRoute } from '@tanstack/react-router'
import {
	createColumnHelper,
	getCoreRowModel,
	useReactTable,
} from '@tanstack/react-table'
import { BoxIcon, PlusIcon } from 'lucide-react'
import { useState } from 'react'
import type { Product } from '#/types/models'

export const Route = createFileRoute('/_authenticated/products')({
	component: RouteComponent,
})

function RouteComponent() {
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

			{/* Table should be here */}
		</div>
	)
}
