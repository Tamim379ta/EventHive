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
