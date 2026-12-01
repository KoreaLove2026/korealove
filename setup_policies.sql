-- KoreaLove: дозволити відвідувачам створювати замовлення,
-- але НЕ читати їх. Адміністратор уже має SELECT/UPDATE політики.
create policy "Visitors can create orders"
on public.orders
for insert
to anon, authenticated
with check (
  length(trim(customer_name)) > 0
  and length(trim(phone)) > 0
  and length(trim(city)) > 0
  and delivery_service in ('Нова пошта', 'Укрпошта')
  and jsonb_typeof(items) = 'array'
  and total >= 0
);

-- Публічне читання фото в bucket products вже забезпечується
-- налаштуванням Public bucket. Завантажувати/видаляти фото можуть лише адміни.
create policy "Admins can upload product images"
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'products'
  and exists (select 1 from public.admin_users where user_id = auth.uid())
);

create policy "Admins can update product images"
on storage.objects
for update
to authenticated
using (
  bucket_id = 'products'
  and exists (select 1 from public.admin_users where user_id = auth.uid())
)
with check (
  bucket_id = 'products'
  and exists (select 1 from public.admin_users where user_id = auth.uid())
);

create policy "Admins can delete product images"
on storage.objects
for delete
to authenticated
using (
  bucket_id = 'products'
  and exists (select 1 from public.admin_users where user_id = auth.uid())
);
