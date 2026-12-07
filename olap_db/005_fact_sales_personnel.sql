do $$
begin

    begin
        drop table if exists fact_sales cascade;
        drop table if exists fact_personnel cascade;
        drop sequence if exists seq_fact_sales cascade;
        drop sequence if exists seq_fact_personnel cascade;
    end;

    -- Факты по продажам: выручка по организации за месяц
    begin
        create sequence seq_fact_sales;

        create table fact_sales
        (
            id bigint default nextval('public.seq_fact_sales') not null,
            company_id bigint not null,
            amount numeric(18,2) not null,
            time_id int not null
        );
        alter sequence seq_fact_sales owned by fact_sales.id;
        comment on table fact_sales is 'Факт: выручка по организации за месяц';
        comment on column fact_sales.id is 'Код факта продажи';
        comment on column fact_sales.company_id is 'Код организации (ресурс dim_companies)';
        comment on column fact_sales.amount is 'Выручка за месяц';
        comment on column fact_sales.time_id is 'Код месяца (ресурс dim_time)';
    exception when others then
        raise notice 'Ошибка при создании fact_sales: %', SQLERRM;
        raise;
    end;

    begin
        alter table fact_sales add constraint pk_fact_sales primary key (id);

        alter table fact_sales add constraint fk_fact_sales_company
        foreign key (company_id) references dim_companies (id);

        alter table fact_sales add constraint fk_fact_sales_time
        foreign key (time_id) references dim_time (id);
    exception when others then
        raise notice 'Ошибка при создании связей fact_sales: %', SQLERRM;
        raise;
    end;

    -- Факты по персоналу: отработанные часы за месяц
    begin
        create sequence seq_fact_personnel;

        create table fact_personnel
        (
            id bigint default nextval('public.seq_fact_personnel') not null,
            employee_id bigint not null,
            working_hours numeric(18,2) not null,
            time_id int not null
        );
        alter sequence seq_fact_personnel owned by fact_personnel.id;
        comment on table fact_personnel is 'Факт: отработанные часы сотрудника за месяц';
        comment on column fact_personnel.id is 'Код факта работы персонала';
        comment on column fact_personnel.employee_id is 'Код сотрудника (ресурс dim_personnel)';
        comment on column fact_personnel.working_hours is 'Отработано часов за месяц';
        comment on column fact_personnel.time_id is 'Код месяца (ресурс dim_time)';
    exception when others then
        raise notice 'Ошибка при создании fact_personnel: %', SQLERRM;
        raise;
    end;

    begin
        alter table fact_personnel add constraint pk_fact_personnel primary key (id);

        alter table fact_personnel add constraint fk_fact_personnel_employee
        foreign key (employee_id) references dim_personnel (id);

        alter table fact_personnel add constraint fk_fact_personnel_time
        foreign key (time_id) references dim_time (id);
    exception when others then
        raise notice 'Ошибка при создании связей fact_personnel: %', SQLERRM;
        raise;
    end;

end $$;
