import { createFileRoute } from '@tanstack/react-router'
import { Button } from '@/components/ui/button'
import {
	Card,
	CardContent,
	CardDescription,
	CardFooter,
	CardHeader,
	CardTitle,
} from '@/components/ui/card'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { useForm } from '@tanstack/react-form'
import { login } from '#/lib/auth'

export const Route = createFileRoute('/_public/login')({
	component: RouteComponent,
})

function RouteComponent() {
	const form = useForm({
		defaultValues: {
			email: '',
			password: '',
		},
		onSubmit: async ({ value }) => {
			await login(value.email, value.password)
		},
	})

	return (
		<main className='flex flex-col items-center justify-center min-h-screen bg-base-200'>
			<Card className='w-full max-w-sm bg-base-100'>
				<CardHeader>
					<CardTitle className='scroll-m-20 text-2xl font-semibold tracking-tight text-base-content'>
						Welcome Back
					</CardTitle>
					<CardDescription className='text-sm opacity-70'>
						Sign in to your account to continue
					</CardDescription>
				</CardHeader>
				<CardContent>
					<form
						onSubmit={(e) => {
							e.preventDefault()
							e.stopPropagation()
							form.handleSubmit()
						}}
					>
						<div className='flex flex-col gap-6'>
							<div className='grid gap-2'>
								<form.Field name='email'>
									{(field) => (
										<>
											<Label htmlFor={field.name}>Email</Label>
											<Input
												id={field.name}
												type={field.name}
												value={field.state.value}
												onChange={(e) => field.handleChange(e.target.value)}
												placeholder='m@example.com'
												required
											/>
										</>
									)}
								</form.Field>
							</div>
							<div className='grid gap-2'>
								<form.Field name='password'>
									{(field) => (
										<>
											<div className='flex items-center'>
												<Label htmlFor={field.name}>Password</Label>
												<a
													href='/'
													className='ml-auto inline-block text-sm underline-offset-4 hover:underline text-neutral'
												>
													Forgot your password?
												</a>
											</div>
											<Input
												id={field.name}
												type={field.name}
												value={field.state.value}
												onChange={(e) => field.handleChange(e.target.value)}
												required
											/>
										</>
									)}
								</form.Field>
							</div>
						</div>
					</form>
				</CardContent>
				<CardFooter className='flex-col gap-2'>
					<Button type='submit' className='w-full' onClick={form.handleSubmit}>
						Login
					</Button>
					<Button type='submit' variant='neutral' className='w-full'>
						Sign Up
					</Button>
				</CardFooter>
			</Card>
		</main>
	)
}
