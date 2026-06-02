import { format } from 'date-fns'
import { Calendar as CalendarIcon } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Calendar } from '@/components/ui/calendar'
import {
	Popover,
	PopoverContent,
	PopoverTrigger,
} from '@/components/ui/popover'
import { cn } from '@/lib/utils'

interface DatePickerProps {
	value?: Date
	onChange?: (date: Date | undefined) => void
	placeholder?: string
	className?: string
}

export function DatePicker({
	value,
	onChange,
	placeholder,
	className,
}: DatePickerProps) {
	return (
		<Popover>
			<PopoverTrigger asChild>
				<Button
					variant='outline'
					data-empty={!value}
					className={cn(
						'w-full border border-(--border-color) justify-start text-left font-normal data-[empty=true]:text-muted-foreground',
						className,
					)}
				>
					<CalendarIcon />
					{value ? (
						format(value, 'PPP')
					) : (
						<span className='text-slate-500'>
							{placeholder ?? 'Pick a date'}
						</span>
					)}
				</Button>
			</PopoverTrigger>
			<PopoverContent className='w-auto p-0'>
				<Calendar mode='single' selected={value} onSelect={onChange} />
			</PopoverContent>
		</Popover>
	)
}
