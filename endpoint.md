# POS System API Documentation

**Base URL:** `http://localhost:3000` (Development)
**Authentication:** JWT (JSON Web Token)
**Header:** `Authorization: Bearer <your_token_here>`

*Note: All endpoints require authentication except for `/api/v1/auth/login` and `/health`.*

---

## 1. Authentication & Registration

These endpoints are the entry points for the system. Registration is split into "Sign Up" (creating a new business) and "Login".

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **POST** | `/api/v1/auth/register` | **Public.** Creates a new Account and its first Admin user. | `{ "account_name": "...", "name": "...", "email": "...", "password": "..." }` |
| **POST** | `/api/v1/auth/login` | **Public.** Authenticate user & return JWT. | `{ "email": "...", "password": "..." }` |
| **GET** | `/api/v1/auth/me` | **Private.** Return current user and tenant details. | Uses JWT header. |
| **POST** | `/api/v1/auth/refresh` | **Public.** Refersh token. | `{ "refresh_token": "..." }` |

---

## 2. User Management (Staff)

Manage employees within your specific account. Only accessible by users with the `admin` role.

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **GET** | `/api/v1/users` | List all staff members in the account. | |
| **POST** | `/api/v1/users` | Add a new staff member (e.g., a Cashier). | `{ "user": { "name": "...", "email": "...", "role": "cashier", "password": "..." } }` |
| **PUT** | `/api/v1/users/:id` | Update staff member (e.g., a Cashier). | `{ "user": { "name": "...", "email": "...", "role": "cashier", "password": "..." } }` |
| **DELETE** | `/api/v1/users/:id` | Remove a staff member's access. | |

---

## 3. Catalog (Products)

Manages the menu/items available for sale. Automatically scoped to the active tenant.

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **GET** | `/api/v1/products` | List all menu items. | Returns array of products. |
| **POST** | `/api/v1/products` | Create a new product. | `{ "product": { "name": "...", "price": 15000 } }` |
| **GET** | `/api/v1/products/:id` | View a single product's details. | |
| **PUT** | `/api/v1/products/:id` | Update price, name, or settings. | `{ "product": { "price": 18000 } }` |
| **DELETE** | `/api/v1/products/:id` | Remove a product from the catalog. | |

---

## 4. Inventory Management (Ledger)

Tracks all stock movements (sales, restocks, spoilage) rather than mutating stock directly.

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **GET** | `/api/v1/inventory_transactions` | View history of stock movements. | Supports query params: `?type=restock`, `?product_id=5` |
| **POST** | `/api/v1/inventory_adjustments` | Manual stock adjustment. | `{ "product_id": 5, "actual_count": 50, "notes": "..." }` |
| **POST** | `/api/v1/restocks` | Restock product. | `{ "product_id": 5, "quantity": 50, "notes": "..." }` |

---

## 5. Sales & Checkout

Handles cart processing, receipt generation, and automatic inventory deduction.

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **POST** | `/api/v1/orders` | Submit a cart to generate an order. | `{ "payment_method": "cash", "items": [ { "product_id": 1, "quantity": 2 } ] }` |
| **GET** | `/api/v1/orders` | View past sales/receipts. | |
| **GET** | `/api/v1/orders/:id` | Fetch specific order details. | Returns order and nested `order_items`. |

---

## 6. System Health

Public endpoint for DevOps monitoring and uptime checks.

| Method | Endpoint | Description | Payload / Notes |
| :--- | :--- | :--- | :--- |
| **GET** | `/health` | Check API and Database status. | Returns `{ "status": "online" }` |
