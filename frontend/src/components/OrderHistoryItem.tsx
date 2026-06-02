function OrderHistoryItem() {
	return (
		<div className='flex flex-col gap-1 p-3 text-neutral text-sm bg-base-100 border border-neutral-300 hover:border-neutral-400 hover:cursor-pointer rounded-(--radius-box) overflow-y-auto'>
			<div className='flex justify-between items-center'>
				<span>#0809835</span>
				<span>Completed</span>
			</div>
			<div className='flex justify-between items-center'>
				<div className='flex flex-wrap gap-1 text-xs brightness-150'>
					<span>2x Americano</span>
					<span>Magic Latte</span>
				</div>
				<span className='font-bold'>Rp 55.000</span>
			</div>
			<div className='flex gap-1 text-xs brightness-150'>
				<span>14:45</span>
				<span>John Doe</span>
				<span>Cash</span>
			</div>
		</div>
	)
}

export default OrderHistoryItem
