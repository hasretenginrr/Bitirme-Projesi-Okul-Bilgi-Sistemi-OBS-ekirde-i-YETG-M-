
--1. fn_harf_notu_hesapla(vize NUMERIC, final NUMERIC) adında bir fonksiyon:
■	--Parametre olarak vize ve final notlarını alır.
■	--(Vize * 0.4) + (Final * 0.6) formülüne göre ortalamayı hesaplar.
■	--Hesaplanan ortalamaya göre 'AA', 'BA', 'BB', 'FF' gibi bir harf notu (VARCHAR) döndürür.

create or replace function fn_harf_notu_hesapla(vize numeric, final numeric)
returns varchar(5)
language plpgsql
as $$
declare
ort numeric;
harf_notu varchar(5);
begin
ort := (vize*0.4 + final*0.6); 
if ort >=90.0 then harf_notu := 'AA';
elsif ort >=80.0 then harf_notu := 'BA';
elsif ort >=70.0 then harf_notu := 'BB';
elsif ort >=60.0 then harf_notu := 'CB';
elsif ort >=50.0 then harf_notu := 'CC';
elsif ort >=40.0 then harf_notu := 'DC';
else  harf_notu := 'FF';
end if;
return harf_notu;
end;
$$



--2.	fn_ders_gecme_durumu(vize NUMERIC, final NUMERIC) adında bir fonksiyon:
■--	Yukarıdaki fonksiyona benzer şekilde ortalama hesaplar.
■--	Ortalama 50'den büyükse ve final notu 45'ten büyükse 'Geçti' (BOOLEAN veya TEXT), değilse 'Kaldı' döndürür.

create or replace function fn_ders_gecme_durumu(vize NUMERIC, final NUMERIC)
returns varchar(5)
language plpgsql
as $$
declare 
ort numeric ;
durum varchar(5);
begin 
ort := (vize*0.4 + final*0.6); 
if ort>=50 and final > 45 then durum := 'Geçti' ;
else durum := 'Kaldı';
end if;
return durum;
end;
$$


--1.	sp_ogrenci_derse_kayit(p_ogrenci_id INT, p_ders_id INT, p_yil INT, p_donem INT) adında bir prosedür:
--■	Bu prosedür, bir öğrenciyi bir derse kaydeder.
--■	İş Mantığı Kontrolü: Önce öğrencinin bu dersi daha önce alıp almadığını kontrol etmeli.
--■	İş Mantığı Kontrolü: Dersin bir kontenjanı varsa (opsiyonel, ileri seviye) kontenjanı kontrol etmeli.
--■	Kontroller başarılıysa ogrenci_dersleri tablosuna yeni bir kayıt ekler.
--■	Hata varsa (örn: "Öğrenci bu dersi zaten almış"), RAISE EXCEPTION kullanarak işlemi durdurur ve anlamlı bir hata mesajı döndürür.


create or replace procedure sp_ogrenci_derse_kayit(p_ogrenci_id INT, p_ders_id INT, p_yil INT, p_donem INT)
language plpgsql 
as $$
begin
if exists (select 1 from ogrenci_dersleri where ogrenci_id = p_ogrenci_id and ders_id=p_ders_id)then 
raise exception 'Kayit başarısız! öğrenci ekli!';
end if ;
insert into ogrenci_dersleri(ogrenci_id,ders_id,yil,donem,vize_notu,final_notu)
values (p_ogrenci_id,p_ders_id,p_yil,p_donem,null, null);
end;
$$


--2.	sp_not_girisi(p_kayit_id INT, p_vize NUMERIC, p_final NUMERIC) adında bir prosedür:
--■	ogrenci_dersleri tablosundaki ilgili kaydı bulur.
--■	Vize ve final notlarını günceller.
--■	İş Mantığı Kontrolü: Notların 0-100 aralığında olduğunu kontrol etmeli, değilse hata vermeli.


create or replace procedure sp_not_girisi(p_kayit_id INT, p_vize NUMERIC, p_final NUMERIC)
language plpgsql
as $$
begin
if (p_vize is not null and (p_vize<0 or p_vize>100)) or
(p_final is not null and (p_final<0 or p_final>100)) then raise exception 'Geçersiz not, notlar 0-ile 100 arasında olmalı.';
end if;
update ogrenci_dersleri set vize_notu = p_vize, final_notu=p_final where kayit_id= p_kayit_id;
end;
$$












