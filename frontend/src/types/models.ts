export interface BaseRecord {
	id: number
	created_at: number
	updated_at: number
}

export interface Product extends BaseRecord {
	account_id: number
	active: boolean
	current_stock: number
	name: string
	price: number
	sku: string
	track_inventory: boolean
}
