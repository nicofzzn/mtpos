function OrderDetailInfo() {
	return (
		<div className='py-3 border-b border-(--border-color)'>
			<div className='mb-3 font-medium text-gray-500'>Order Info</div>
			<div className='flex flex-col gap-2'>
				<div className='flex'>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Order ID</div>
						<div>#0485957</div>
					</div>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Cashier</div>
						<div>John Doe</div>
					</div>
				</div>

				<div className='flex'>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Date</div>
						<div>2026-06-02</div>
					</div>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Time</div>
						<div>08:10</div>
					</div>
				</div>

				<div className='flex'>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Payment</div>
						<div>Cash</div>
					</div>
					<div className='flex-1'>
						<div className='text-xs text-gray-500 font-light'>Status</div>
						<div>Complete</div>
					</div>
				</div>
			</div>
		</div>
	)
}

export default OrderDetailInfo
