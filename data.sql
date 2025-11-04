
insert into bolumler(bolum_adi) values 
('Bilgisayar Mühendisliği'),
('Elektrik-Elektronik Mühendisliği'),
('İşletme'),
('Psikoloji'),
('Matematik'),
('Hukuk'),
('Tıp'),
('Besyo'),
('Beslenme ve Diyetetik'),
('Ekonomi');


insert into ogretmenler(ad,soyad,bolum_id) values
('Ahmet', 'Yılmaz', 1),        
('Elif', 'Kaya', 1),           
('Mehmet', 'Öztürk', 2),        
('Ayşe', 'Demir', 2),           
('Zeynep', 'Can', 3),           
('Ali', 'Vural', 3),           
('Fatma', 'Şahin', 4),          
('Hasan', 'Kurt', 5),           
('Emine', 'Arslan', 5),         
('Murat', 'Doğan', 6),  
('Hasret', 'Enginer',7),
('Nurşen','Enginer',7),
('Nursu','Evergen',8),
('Hiranur', 'Evergen',8),
('Çağla','Küçük',9),
('Engin','Enginer',9);

INSERT INTO ogrenciler(ogrenci_no, ad, soyad, bolum_id) VALUES
('1001', 'Selin', 'Güneş', 1),     
('1002', 'Burak', 'Çelik', 1),      
('1003', 'Deniz', 'Aydın', 1),      
('2001', 'Efe', 'Koç', 2),        
('2002', 'İrem', 'Yıldız', 2),      
('3001', 'Kerem', 'Polat', 3),      
('3002', 'Aslı', 'Turan', 3),     
('3003', 'Can', 'Korkmaz', 3),      
('4001', 'Ezgi', 'Avcı', 4),        
('4002', 'Mert', 'Gür', 4),       
('4003', 'Gamze', 'Şen', 4),        
('5001', 'Onur', 'Öz', 5),        
('5002', 'Büşra', 'Akar', 5),     
('6001', 'Tolga', 'Sarı', 6),      
('6002', 'Sıla', 'Taş', 6),      
('7001', 'Kaan', 'Bora', 7),
('7002', 'Selin', 'Buzcu', 8),
('7003', 'Seda', 'Güzel', 8),
('7004', 'Alya', 'Albora', 9),
('7005', 'Emine', 'Küçük', 9);


INSERT INTO dersler(ders_kodu, ders_adi, kredi, ogretmen_id) VALUES
('BM101', 'Programlamaya Giriş', 4, 1),           
('BM202', 'Veri Yapıları', 4, 2),               
('BM305', 'Veritabanı Sistemleri', 3, 1),          
('EE101', 'Devre Teorisi I', 4, 3),                 
('EE204', 'Sinyaller ve Sistemler', 3, 4),           
('ISL100', 'İktisada Giriş', 3, 5),                
('ISL210', 'Pazarlama İlkeleri', 3, 6),             
('PSI101', 'Psikolojiye Giriş', 3, 7),            
('PSI302', 'Sosyal Psikoloji', 3, 7),            
('MAT101', 'Kalkülüs I', 5, 8),                  
('MAT203', 'Lineer Cebir', 4, 9),                
('HUK101', 'Anayasa Hukuku', 4, 10),               
('TIP101', 'Anatomi', 6, 11),                    
('ISL102', 'Genel Muhasebe', 3, 5);


INSERT INTO ogrenci_dersleri(ogrenci_id, ders_id, vize_notu, final_notu, yil, donem) VALUES
(1, 1, 70, 85, 2023, 1),  
(1, 10, 60, 40, 2023, 1), 
(1, 6, 90, 95, 2023, 1),  
(1, 2, 80, 75, 2023, 2),  
(1, 10, 85, 90, 2023, 2), 

(2, 1, 50, 50, 2023, 1),  
(2, 10, 40, 30, 2023, 1), 
(2, 3, NULL, NULL, 2024, 1), 

(3, 1, 90, 100, 2023, 1), 
(3, 10, 20, 30, 2023, 1), 
(3, 2, 60, 70, 2023, 2),  

(4, 4, 100, 100, 2023, 1),
(4, 10, 90, 80, 2023, 1),  

(5, 4, 45, 60, 2023, 1),  
(5, 5, 70, 75, 2023, 2),  
(5, 10, 55, 60, 2023, 1), 

(6, 6, 75, 85, 2024, 1),  
(6, 7, 60, 65, 2024, 1),  

(7, 6, 80, 80, 2024, 1),  
(7, 14, 30, 60, 2024, 1), 

(9, 8, 88, 92, 2023, 2), 
(9, 9, 40, 55, 2024, 1),  
(9, 6, 70, 70, 2024, 1),  

(12, 10, 95, 95, 2023, 1),
(12, 11, 70, 70, 2023, 2), 
(12, 1, 80, 85, 2023, 2),  

(14, 12, 50, 44, 2024, 1), 
(14, 6, 60, 70, 2024, 1),  

(16, 13, NULL, NULL, 2024, 1),
(16, 10, 85, 90, 2024, 1); 


update ogrenciler set ad ='Sedef' where ogrenci_no ='7002';

delete from ogrenciler where ogrenci_no='7005';


