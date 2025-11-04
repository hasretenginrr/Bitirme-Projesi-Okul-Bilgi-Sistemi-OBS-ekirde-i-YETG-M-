create table bolumler(
bolum_id serial primary key,
bolum_adi varchar(100) not null
);

create table ogretmenler(
ogretmen_id serial primary key,
ad varchar(100) not null,
soyad varchar(100) not null,
bolum_id int 
);

create table dersler(
ders_id serial primary key,
ders_kodu varchar(20) not null,
ders_adi varchar(100) not null,
kredi smallint not null,
ogretmen_id int
);

create table ogrenciler(
ogrenci_id serial primary key,
ogrenci_no varchar(50) not null,
ad varchar(100) not null,
soyad varchar(100) not null,
bolum_id int 
);

create table ogrenci_dersleri(
kayit_id serial primary key,
ogrenci_id int ,
ders_id int,
vize_notu smallint not null,
final_notu smallint not null,
yil smallint not null,
donem smallint not null
);


alter table ogretmenler add constraint 
fk_ogretmen_bolum foreign key (bolum_id) references bolumler (bolum_id);

alter table dersler add constraint 
fk_ders_ogretmen foreign key(ogretmen_id) references ogretmenler (ogretmen_id);

alter table ogrenci_dersleri add constraint 
fk_kayit_ogrenci foreign key(ogrenci_id) references ogrenciler (ogrenci_id)
on delete cascade;

alter table ogrenci_dersleri add constraint 
fk_kayit_ders foreign key (ders_id) references dersler (ders_id);

ALTER TABLE ogrenciler
ADD CONSTRAINT fk_ogrenci_bolum
FOREIGN KEY (bolum_id)
REFERENCES bolumler (bolum_id);


alter table ogrenci_dersleri alter column vize_notu drop not null;


alter table ogrenci_dersleri alter column final_notu drop not null;


TRUNCATE TABLE 
    bolumler, 
    ogretmenler, 
    ogrenciler, 
    dersler, 
    ogrenci_dersleri 
RESTART IDENTITY CASCADE;
