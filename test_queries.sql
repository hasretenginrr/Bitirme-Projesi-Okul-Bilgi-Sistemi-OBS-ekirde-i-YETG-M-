
●	--Gruplama (GROUP BY):
○	--Her bölümdeki toplam öğrenci sayısını hesaplama.

select b.bolum_adi, count(o.ogrenci_id) as ogrenci_sayisi 
from bolumler b left join ogrenciler o on b.bolum_id= o.bolum_id group by b.bolum_adi ;


--round en yakın tam sayıya yuvarlar!
--Her dersin not ortalamasını (vize %40, final %60 varsayarak) hesaplama.

select ders_adi, round(AVG( (od.vize_notu::NUMERIC * 0.4) + (od.final_notu::NUMERIC * 0.6)), 2) as ders_ortalamasi
from dersler d left join ogrenci_dersleri od on d.ders_id=od.ders_id group by d.ders_adi;

--●	JOIN İşlemleri:
--○	Öğrencilerin adını ve kayıtlı oldukları bölümün adını tek bir sorguda getirme (ogrenciler JOIN bolumler).

select (o.ad || ' '|| o.soyad) as ogrenci_ad_soyad , b.bolum_adi from ogrenciler o join bolumler b on b.bolum_id = o.bolum_id ;

--○	Bir öğrencinin aldığı tüm derslerin adlarını, kredilerini ve aldığı notları listeleme (ogrenciler JOIN ogrenci_dersleri JOIN dersler).

select (o.ad || ' '|| o.soyad) as ogrenci_ad_soyad, d.ders_adi, d.kredi, od.vize_notu, od.final_notu
from ogrenciler o join ogrenci_dersleri od on o.ogrenci_id =od.ogrenci_id 
join dersler d on d.ders_id =od.ders_id ;

--○	Her dersin adını ve o dersi veren öğretmenin adını listeleme.

select d.ders_adi, o.ad from dersler d join ogretmenler o on d.ogretmen_id =o.bolum_id ; 

--FUNCTİON TEST
SELECT fn_harf_notu_hesapla(70, 80);
SELECT fn_harf_notu_hesapla(NULL, 60);

select fn_ders_gecme_durumu(35,48);

---PROCEDURE TEST

call sp_ogrenci_derse_kayit(2, 7, 2024, 1);

CALL sp_ogrenci_derse_kayit(2, 8, 2024, 1);

SELECT * FROM ogrenci_dersleri WHERE ogrenci_id = 2 AND ders_id = 7;

CALL sp_not_girisi(1, 75, 90);

SELECT * FROM ogrenci_dersleri WHERE kayit_id = 1 ;


---VİEW TEST

SELECT * FROM view_transkript WHERE ogrenci_no = '1002';

SELECT * FROM view_bolum_ders_listesi where bolum_adi ='Bilgisayar Mühendisliği';

