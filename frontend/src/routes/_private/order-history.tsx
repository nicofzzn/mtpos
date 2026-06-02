import { createFileRoute } from '@tanstack/react-router'
import { Printer } from 'lucide-react'
import { DatePicker } from '#/components/DatePicker'
import OrderDetailInfo from '#/components/OrderDetailInfo'
import OrderDetailItem from '#/components/OrderDetailItem'
import OrderHistoryItem from '#/components/OrderHistoryItem'
import { Input } from '#/components/ui/input'
import { NativeSelect, NativeSelectOption } from '#/components/ui/native-select'
import { ScrollArea } from '#/components/ui/scroll-area'

export const Route = createFileRoute('/_private/order-history')({
	component: RouteComponent,
})

function RouteComponent() {
	return (
		<div className='grow flex text-neutral'>
			<div className='grow flex flex-col pe-3 border-e border-gray-300'>
				<div className='grid grid-cols-2 gap-2'>
					<Input
						id='orderId'
						type='text'
						placeholder='Search order id or item'
						className=''
					/>
					<NativeSelect className='w-full'>
						<NativeSelectOption value=''>Select status</NativeSelectOption>
						<NativeSelectOption value='todo'>Todo</NativeSelectOption>
						<NativeSelectOption value='cancelled'>Cancelled</NativeSelectOption>
					</NativeSelect>
					<DatePicker />
					<DatePicker />
				</div>
				<div className='flex flex-col mt-5 gap-2 grow min-h-0 relative'>
					<div className='w-full absolute top-0 left-0 right-0 bottom-0'>
						<ScrollArea className='h-full pe-3'>
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
							<OrderHistoryItem />
						</ScrollArea>
					</div>
				</div>
			</div>
			<div className='text-sm w-100 ps-3 flex flex-col text-neutral'>
				<div className='p-2 border-b border-(--border-color)'>
					<div className='font-medium'>Order #9502454</div>
					<div className=''>2025-04-24 at 14:22</div>
				</div>
				<div className='px-2 pt-3 font-medium text-gray-500'>Items</div>
				<div className='grow min-h-0 relative'>
					<div className='w-full absolute top-0 left-0 right-0 bottom-0'>
						<ScrollArea className='h-full px-2'>
							<OrderDetailItem />
							<OrderDetailItem />
							<OrderDetailInfo />
							<div className='font-bold text-md py-3 flex justify-between'>
								<span>Total</span>
								<span>Rp 60.000</span>
							</div>
						</ScrollArea>
					</div>
				</div>
				<div className='border-t border-(--border-color) py-2 flex justify-between'>
					<div className='w-full flex justify-center items-center gap-1 p-3 text-neutral bg-base-100 border border-neutral-300 hover:border-neutral-400 hover:cursor-pointer rounded-(--radius-box)'>
						<Printer className='text-neutral' size={18} /> Print Receipt
					</div>
				</div>
			</div>
		</div>
	)
}
