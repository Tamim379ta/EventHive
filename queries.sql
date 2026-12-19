-- Query 1

select
  b.id as booking_id ,
  u.name as attendee_name,
  b.event_id ,
  e.title as event_title,
  b.ticket_booked,
  b.total_price,
  b.status
  from bookings b
 join users u on b.attendee_id = u.id
 join events e  on b.event_id = e.id


-- Query 2

select e.id as event_id, title, category from events e
 left join bookings b on b.event_id = e.id
where b.id is null
 order by e.id


-- Query 3

select e.id as evet_id , title , available_seats ,price from events e
where e.available_seats > 0 and
  e.date >= '2027-02-01 09:00:00+06'
  and e.category ='tech'
order by e.date, e.id 


-- Query 4 
select 
  e.id as event_id ,
  e.title ,
  count(b.id) as confirmed_bookings ,
  sum(b.ticket_booked) as tickes_sold,
  sum(b.total_price) as revenue
  
  from events e
join bookings b on b.event_id = e.id
where  b.status = 'confirmed'
  group by e.id , e.title
  having count (b.id) > 2

order by revenue desc , e.id asc 
