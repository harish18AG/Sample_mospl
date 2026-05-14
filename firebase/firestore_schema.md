# MOSPL Firestore Schema

Production collections for the MOSPL luxury leather commerce app:

| Collection | Key fields | Relationships |
| --- | --- | --- |
| `users` | `uid`, `name`, `email`, `phone`, `role`, `rewardPoints`, `styleProfile`, `createdAt` | Owns orders, cart, wishlist, reviews, settings, activity logs. |
| `products` | `id`, `categoryId`, `name`, `price`, `offerPrice`, `discountPercent`, `images`, `stock`, `colors`, `sizes`, `rating` | Referenced by cart, wishlist, orders, reviews, analytics. |
| `categories` | `id`, `name`, `imageUrl`, `productCount`, `sortOrder`, `isActive` | Parent for products and banners. |
| `orders` | `id`, `userId`, `items`, `addressId`, `payment`, `status`, `totals`, `trackingId` | Has tracking, invoice, refund, return requests. |
| `cart` | `userId`, `items`, `couponCode`, `updatedAt` | One active cart per user. |
| `wishlist` | `userId`, `productIds`, `updatedAt` | User saved products. |
| `reviews` | `id`, `userId`, `productId`, `rating`, `comment`, `status`, `createdAt` | Moderated by admins. |
| `notifications` | `id`, `userId`, `title`, `body`, `type`, `read`, `createdAt` | Push, offer, delivery, wishlist, email, SMS events. |
| `admin` | `uid`, `permissions`, `dashboardPreferences`, `lastLoginAt` | Role-based access for admin modules. |
| `tracking` | `orderId`, `events`, `courier`, `eta`, `currentStatus` | Powers live order tracking and shipment timeline. |
| `settings` | `userId`, `account`, `notifications`, `privacy`, `payments`, `preferences`, `ai` | Modular app settings. |
| `analytics` | `period`, `revenue`, `sales`, `inventory`, `productViews`, `aiInsights` | Admin charts and AI sales prediction. |
| `coupons` | `code`, `discountType`, `value`, `minCartValue`, `startsAt`, `expiresAt`, `isActive` | Checkout discount engine. |
| `banners` | `id`, `title`, `imageUrl`, `targetRoute`, `priority`, `isActive` | Home carousel and promotions. |
| `support` | `ticketId`, `userId`, `topic`, `messages`, `status`, `assignedTo` | Live chat, complaint, and help center. |
| `activity_logs` | `actorId`, `actorRole`, `action`, `entity`, `metadata`, `createdAt` | Security, audit, and user activity monitoring. |

## Security Model

- Customers can read public `products`, `categories`, and active `banners`.
- Customers can only read/write their own `cart`, `wishlist`, `orders`, `settings`, `support`, and `activity_logs` documents.
- Admin users must have a matching `admin/{uid}` document with permission flags before accessing inventory, users, orders, analytics, coupons, banners, or moderation data.
- Backend Admin SDK performs privileged writes for checkout, inventory adjustment, payment callbacks, AI analytics, and support assignment.
