export default function TodaysRevenueCard() {
	return (
		<div className='flex flex-col gap-1 p-3 bg-base-100 border rounded-(--radius-box) border-neutral-300'>
			<div className='text-sm text-neutral'>Today's Revenue</div>
			<div className='text-xl text-neutral font-bold'>Rp 1.500.000</div>
			<div className='text-sm text-success'>+12% vs yesterday</div>
		</div>
	)
}
