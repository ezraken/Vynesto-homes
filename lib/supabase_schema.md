# Supabase Backend Schema for VYNESTO

## Roles
- student
- landlord
- vendor
- admin

## Tables
- users (id, email, role, profile info)
- properties (id, landlord_id, title, location, price, images, status)
- bookings (id, property_id, student_id, status, escrow_amount, dates)
- products (id, vendor_id, name, price, stock, images, category)
- services (id, vendor_id, name, price, description, category)
- orders (id, student_id, product_id/service_id, type, status, total, date)
- rewards_wallet (id, user_id, points, ksh_balance)
- bursaries (id, student_id, amount, status, source)
- scholarships (id, student_id, amount, status, source)
- ratings (id, user_id, target_id, type, score, comment)
- maintenance_requests (id, property_id, landlord_id, description, status)
- microcredit_requests (id, vendor_id, amount, status)
- revenue_reports (id, period, total, bursary_allocation)
- support_tickets (id, user_id, subject, message, status)

## Storage
- property_images
- product_images
- user_profiles

## Policies
- Role-based RLS (Row Level Security) for all tables
- Only landlords can manage their properties
- Only vendors can manage their products/services
- Only admins can view revenue reports and manage bursaries
- Students can only book properties and place orders

---
This schema should be implemented in Supabase (Postgres) with appropriate RLS policies and storage buckets.