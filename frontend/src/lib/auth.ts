import { tokenStore } from './token'

export async function login(email: string, password: string) {
	const res = await fetch('http://api.lvh.me:3000/v1/auth/login', {
		method: 'POST',
		headers: { 'Content-Type': 'application/json' },
		body: JSON.stringify({ email, password }),
	})

	const data = await res.json()
	console.log(data)
}
