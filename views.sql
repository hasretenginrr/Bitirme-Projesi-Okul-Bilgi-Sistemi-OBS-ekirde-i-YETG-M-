--1.	view_transkript adında bir VIEW:
--■	Bu view, bir öğrencinin ihtiyaç duyacağı tüm transkript bilgilerini hazırlar.
--■	İçerik: ogrenci_no, ogrenci_ad_soyad, ders_kodu, ders_adi, kredi, vize_notu, final_notu, yil, donem.
--■	Gereken JOIN'ler: ogrenciler, ogrenci_dersleri, dersler.
--■	Kullanım: Bu view oluşturulduktan sonra SELECT * FROM view_transkript WHERE ogrenci_no = '12345'; gibi basit bir sorguyla öğrenci transkripti çekilebilmelidir.

create or replace view view_transkript as
select o.ogrenci_no,
(o.ad || ' ' || o.soyad) AS ogrenci_ad_soyad,
d.ders_kodu,
d.ders_adi,
d.kredi, 
od.vize_notu,
od.final_notu,
od.yil,
od.donem
from ogrenciler o inner join ogrenci_dersleri od on o.ogrenci_id= od.ogrenci_id inner join dersler d on d.ders_id=od.ders_id;

--2.	view_bolum_ders_listesi adında bir VIEW:
--■	Bölümlerin ders programını gösterir.
--■	İçerik: bolum_adi, ders_kodu, ders_adi, kredi, ogretmen_ad_soyad.
--■	Gereken JOIN'ler: bolumler, dersler, ogretmenler.

create or replace view view_bolum_ders_listesi as 
select b.bolum_adi,
d.ders_kodu,
d.ders_adi,
d.kredi,
(o.ad ||' '|| o.soyad) as öğretmen_ad_soyad 
from dersler d inner join ogretmenler o on d.ogretmen_id = o.ogretmen_id inner join bolumler b on b.bolum_id= o.ogretmen_id;
