

create table reward_transactions(
    reward_id text,
    order_id text,
    point_cost integer,
    primary key(reward_id,order_id),
    foreign key(reward_id) references orders(order_id),
    foreign key(reward_id) references reward(reward_id)
);

insert into reward values('001','test',500,'bronze');

select orders.order_id, customer.name from orders join customers on orders.customer_id = customer_id;