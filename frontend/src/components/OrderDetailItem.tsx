const OrderDetailItem = () => {
	return (
		<div className='flex border-b border-(--border-color) py-3'>
			<div className='flex-1'>
				<div className='font-medium'>Americano</div>
				<div className='text-xs font-light'>Rp 15.000 x 2</div>
			</div>
			<div className='flex-1 font-bold flex justify-end items-center'>
				Rp 30.000
			</div>
		</div>
	)
}

export default OrderDetailItem
