CREATE TABLE "departments"(
    "id" BIGINT NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "avg_service_time" BIGINT NOT NULL,
    "max_daily_capacity" BIGINT NOT NULL
);
ALTER TABLE
    "departments" ADD PRIMARY KEY("id");
CREATE TABLE "doctors"(
    "id" BIGINT NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "surname" VARCHAR(100) NOT NULL,
    "deparments_id" BIGINT NOT NULL,
    "daily_appointment_limit" BIGINT NOT NULL
);
ALTER TABLE
    "doctors" ADD PRIMARY KEY("id");
CREATE TABLE "patients"(
    "id" BIGINT NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "surname" VARCHAR(100) NOT NULL,
    "birth_date" DATE NOT NULL
);
ALTER TABLE "doctors"
ADD COLUMN "expected_work_days" INTEGER NULL;
ALTER TABLE
    "patients" ADD PRIMARY KEY("id");
CREATE TABLE "appointments"(
    "id" BIGINT NOT NULL,
    "patients_id" BIGINT NOT NULL,
    "doctors_id" BIGINT NOT NULL,
    "appointment_date" DATE NOT NULL,
    "status" VARCHAR(100) NOT NULL,
    "scheduled_time" TIME(0) WITHOUT TIME ZONE NOT NULL,
    "arrival_time" TIME(0) WITHOUT TIME ZONE NOT NULL,
    "check_in_time" TIME(0) WITHOUT TIME ZONE NOT NULL,
    "service_start_time" TIME(0) WITHOUT TIME ZONE NOT NULL,
    "service_end_time" TIME(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "appointments" ADD PRIMARY KEY("id");
CREATE TABLE "prescriptions"(
    "id" BIGINT NOT NULL,
    "patients_id" BIGINT NOT NULL,
    "doctors_id" BIGINT NOT NULL,
    "appointments_id" BIGINT NOT NULL,
    "prescription_date" DATE NOT NULL
);
ALTER TABLE
    "prescriptions" ADD PRIMARY KEY("id");
CREATE TABLE "medicines"(
    "id" BIGINT NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT NOT NULL
);
ALTER TABLE
    "medicines" ADD PRIMARY KEY("id");
CREATE TABLE "prescription_details"(
    "id" BIGINT NOT NULL,
    "prescription_id" BIGINT NOT NULL,
    "medicine_id" BIGINT NOT NULL,
    "quantity" BIGINT NOT NULL,
    "dosage" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "prescription_details" ADD PRIMARY KEY("id");
ALTER TABLE
    "prescription_details" ADD CONSTRAINT "prescription_details_medicine_id_foreign" FOREIGN KEY("medicine_id") REFERENCES "medicines"("id");
ALTER TABLE
    "prescriptions" ADD CONSTRAINT "prescriptions_appointments_id_foreign" FOREIGN KEY("appointments_id") REFERENCES "appointments"("id");
ALTER TABLE
    "doctors" ADD CONSTRAINT "doctors_deparments_id_foreign" FOREIGN KEY("deparments_id") REFERENCES "departments"("id");
ALTER TABLE
    "appointments" ADD CONSTRAINT "appointments_doctors_id_foreign" FOREIGN KEY("doctors_id") REFERENCES "doctors"("id");
ALTER TABLE
    "prescriptions" ADD CONSTRAINT "prescriptions_doctors_id_foreign" FOREIGN KEY("doctors_id") REFERENCES "doctors"("id");
ALTER TABLE
    "appointments" ADD CONSTRAINT "appointments_patients_id_foreign" FOREIGN KEY("patients_id") REFERENCES "patients"("id");
ALTER TABLE
    "prescriptions" ADD CONSTRAINT "prescriptions_patients_id_foreign" FOREIGN KEY("patients_id") REFERENCES "patients"("id");
ALTER TABLE
    "prescription_details" ADD CONSTRAINT "prescription_details_prescription_id_foreign" FOREIGN KEY("prescription_id") REFERENCES "prescriptions"("id");
-- 1. arrival_time sütunundaki NOT NULL kısıtlamasını kaldır.
ALTER TABLE appointments
ALTER COLUMN arrival_time DROP NOT NULL;

-- 2. check_in_time sütunundaki NOT NULL kısıtlamasını kaldır.
ALTER TABLE appointments
ALTER COLUMN check_in_time DROP NOT NULL;

-- 3. service_start_time sütunundaki NOT NULL kısıtlamasını kaldır.
ALTER TABLE appointments
ALTER COLUMN service_start_time DROP NOT NULL;

-- 4. service_end_time sütunundaki NOT NULL kısıtlamasını kaldır.
ALTER TABLE appointments
ALTER COLUMN service_end_time DROP NOT NULL;
select * from departments;
ALTER TABLE appointments 
ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;
ALTER TABLE appointments 
ALTER COLUMN status DROP NOT NULL;
INSERT INTO "departments" ("id", "name", "avg_service_time", "max_daily_capacity") values


ALTER TABLE prescriptions 
ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE prescription_details 
ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;


(1, 'Aile Hekimliği', 10, 60),      -- Rutin kontroller, hızlı sirkülasyon
(2, 'İç Hastalıkları (Dahiliye)', 15, 45),  -- Daha detaylı muayene gerektirebilir
(3, 'Kardiyoloji', 20, 30),         -- Uzun muayene ve cihaz kullanımı gerektirebilir
(4, 'Ortopedi ve Travmatoloji', 15, 40), -- Fiziksel inceleme ve röntgen değerlendirmesi
(5, 'Genel Cerrahi', 25, 25),       -- Konsültasyon ve ameliyat planlama
(6, 'Nöroloji', 20, 35),            -- Detaylı sinir sistemi muayenesi
(7, 'Göz Hastalıkları', 10, 50),     -- Rutin kontroller, hızlı ilerler
(8, 'Kulak Burun Boğaz (KBB)', 12, 48), -- Orta hızda muayene
(9, 'Fizik Tedavi ve Rehabilitasyon', 30, 20), -- Uzun ilk değerlendirme gerektirebilir
(10, 'Dermatoloji', 10, 55),        -- Cilt muayeneleri, hızlı olabilir
(11, 'Çocuk Sağlığı ve Hastalıkları', 18, 40), -- Çocuk muayeneleri zaman alabilir
(12, 'Üroloji', 15, 38),            -- Orta hızda muayene
(13, 'Radyoloji', 8, 70),           -- Yüksek hacimli görüntüleme değerlendirme (hızlı sirkülasyon)
(14, 'Endokrinoloji', 25, 25),      -- Hormonal dengesizlikler, uzun takip gerektirir
(15, 'Psikiyatri', 45, 15);         -- En uzun görüşme süresi 

-- Burada avg_service_time (ortalama hizmet süresi dakika cinsinden yazılmıştır.)

INSERT INTO "doctors" ("id", "name", "surname", "deparments_id", "daily_appointment_limit") VALUES
(101, 'Ayşe', 'Yılmaz', 1, 60),      -- Aile Hekimliği (Hızlı muayene)
(102, 'Mehmet', 'Kaya', 2, 45),     -- Dahiliye (Orta hız)
(103, 'Elif', 'Demir', 3, 30),      -- Kardiyoloji (Daha az randevu, uzun süre)
(104, 'Can', 'Öztürk', 4, 40),       -- Ortopedi
(105, 'Zeynep', 'Şahin', 5, 25),    -- Genel Cerrahi
(106, 'Mustafa', 'Çelik', 6, 35),   -- Nöroloji
(107, 'Selin', 'Arslan', 7, 50),    -- Göz Hastalıkları (Hızlı muayene)
(108, 'Deniz', 'Aksoy', 8, 48),     -- KBB
(109, 'Hakan', 'Güneş', 9, 20),     -- Fizik Tedavi (En az randevu, en uzun süre)
(110, 'İrem', 'Yıldırım', 10, 55),   -- Dermatoloji (Hızlı muayene)
(111, 'Burak', 'Aslan', 11, 40),    -- Çocuk Sağlığı
(112, 'Gizem', 'Tekin', 12, 38),    -- Üroloji
(113, 'Emre', 'Kara', 13, 70),      -- Radyoloji (En yüksek kapasite)
(114, 'Nilay', 'Koç', 14, 25),      -- Endokrinoloji
(115, 'Ozan', 'Erol', 15, 15);      -- Psikiyatri (En düşük kapasite)

--1. Tüm doktorlara varsayılan değeri (20 gün) ata
UPDATE "doctors" SET "expected_work_days" = 20;

-- 2. Analitik çeşitlilik için bazı doktorların değerlerini özelleştir:

-- A) Yarı Zamanlı veya Düşük Kapasiteli Doktorlar (15 Gün)
-- Örn: Kardiyoloji, Psikiyatri gibi uzun muayene süresi olan bölümler
UPDATE "doctors" 
SET "expected_work_days" = 15 
WHERE "id" IN (103, 115, 118); 

-- B) Yoğun veya Fazla Mesai Yapan Doktorlar (22 Gün)
-- Örn: Aile Hekimliği, Radyoloji gibi yüksek hacimli bölümler
UPDATE "doctors" 
SET "expected_work_days" = 22 
WHERE "id" IN (101, 107, 113);

INSERT INTO "doctors" ("id", "name", "surname", "deparments_id", "daily_appointment_limit") VALUES
(116, 'Murat', 'Aktaş', 1, 60),      -- Aile Hekimliği (Ek Doktor)
(117, 'Esra', 'Güler', 2, 45),       -- Dahiliye (Ek Doktor)
(118, 'Cem', 'Polat', 3, 30),        -- Kardiyoloji (Ek Doktor)
(119, 'Bahar', 'Ersoy', 4, 40),      -- Ortopedi (Ek Doktor)
(120, 'Furkan', 'Demircan', 5, 25);  -- Genel Cerrahi (Ek Doktor)

INSERT INTO "patients" ("id", "name", "surname", "birth_date") VALUES
(201, 'Deniz', 'Aydın', '1985-05-15'),  -- 40 yaşında (Yaklaşık)
(202, 'Emir', 'Polat', '2000-11-20'),   -- 25 yaşında
(203, 'Leyla', 'Kılıç', '1950-01-01'),   -- 75 yaşında (Yaşlı hasta örneği)
(204, 'Kerem', 'Güler', '2010-07-25'),   -- 15 yaşında (Çocuk/Genç hasta)
(205, 'Aslı', 'Toprak', '1992-03-10'),   -- 33 yaşında
(206, 'Mert', 'Yıldız', '1978-12-05'),   -- 47 yaşında
(207, 'Ece', 'Özkan', '2024-01-01'),    -- 1 yaşında (Bebek hasta)
(208, 'Barış', 'Şahin', '1965-09-30'),   -- 60 yaşında
(209, 'Sena', 'Akın', '1999-04-12'),    -- 26 yaşında
(210, 'Tuna', 'Demirci', '2015-02-28'),  -- 10 yaşında
(211, 'İlknur', 'Koçak', '1980-06-18'),  -- 45 yaşında
(212, 'Caner', 'Aksu', '2005-10-07'),   -- 20 yaşında
(213, 'Filiz', 'Erdoğan', '1970-11-11'), -- 55 yaşında
(214, 'Oğuz', 'Çetin', '1995-08-22'),   -- 30 yaşında
(215, 'Nehir', 'Kara', '2018-03-03');   -- 7 yaşında

INSERT INTO "patients" ("id", "name", "surname", "birth_date") VALUES
(216, 'Selim', 'Yaman', '1988-10-25'),  -- 37 yaşında
(217, 'Didem', 'Acar', '2001-01-01'),   -- 24 yaşında
(218, 'Fırat', 'Özdemir', '1975-04-14'),  -- 50 yaşında
(219, 'Gizem', 'Şener', '2019-12-01'),   -- 6 yaşında
(220, 'Kaan', 'Kurt', '1960-03-20');    -- 65 yaşında

INSERT INTO "appointments" ("id", "patients_id", "doctors_id", "appointment_date", "status", "scheduled_time", "arrival_time", "check_in_time", "service_start_time", "service_end_time") VALUES
-- 1. İdeal Senaryo: (Dr. 101: Aile Hekimliği - Avg. 10 dk.)
(301, 201, 101, '2025-12-05', 'Completed', '09:00:00', '08:55:00', '08:58:00', '09:00:00', '09:10:00'),

-- 2. Hasta Gecikmesi: (Dr. 102: Dahiliye - Avg. 15 dk.)
(302, 202, 102, '2025-12-05', 'Completed', '10:30:00', '10:45:00', '10:47:00', '10:50:00', '11:05:00'),

-- 3. Hızlı Hizmet: (Dr. 110: Dermatoloji - Avg. 10 dk.)
(303, 210, 110, '2025-12-05', 'Completed', '11:00:00', '10:50:00', '10:55:00', '11:00:00', '11:05:00'),

-- 4. Hastane Gecikmesi (Doktor Hazır Değil/Sıra Kayması): (Dr. 103: Kardiyoloji - Avg. 20 dk.)
(304, 203, 103, '2025-12-06', 'Completed', '14:00:00', '13:55:00', '13:58:00', '14:20:00', '14:40:00'),

-- 5. Normal Akış: (Dr. 104: Ortopedi - Avg. 15 dk.)
(305, 204, 104, '2025-12-06', 'Completed', '09:45:00', '09:35:00', '09:40:00', '09:45:00', '10:00:00'),

-- 6. İptal Edilen Randevu: (Dr. 111: Çocuk Sağlığı)
(306, 207, 111, '2025-12-07', 'Cancelled', '10:00:00', '09:50:00', '09:55:00', '10:00:00', '10:00:00'),

-- 7. Gelecek Randevu (Henüz Tamamlanmamış): (Dr. 118: Kardiyoloji - Ek Doktor)
(307, 215, 118, '2025-12-15', 'Scheduled', '11:30:00', '00:00:00', '00:00:00', '00:00:00', '00:00:00'),

-- 8. Uzun Süren Muayene: (Dr. 115: Psikiyatri - Avg. 45 dk.)
(308, 209, 115, '2025-12-08', 'Completed', '15:00:00', '14:50:00', '14:55:00', '15:00:00', '15:48:00'),

-- 9. Aynı Güne İkinci Randevu (Dr. 101 ile)
(309, 211, 101, '2025-12-05', 'Completed', '09:10:00', '09:05:00', '09:08:00', '09:12:00', '09:25:00'),

-- 10. Farklı Bir Doktorla Randevu: (Dr. 116: Aile Hekimliği - Ek Doktor)
(310, 212, 116, '2025-12-06', 'Completed', '10:15:00', '10:10:00', '10:12:00', '10:15:00', '10:25:00');

INSERT INTO "appointments" ("id", "patients_id", "doctors_id", "appointment_date", "status", "scheduled_time", "arrival_time", "check_in_time", "service_start_time", "service_end_time") VALUES
-- ID 311: Dr. 116 (Aile Hek.) - İdeal Akış
(311, 216, 116, '2025-12-07', 'Completed', '14:00:00', '13:50:00', '13:55:00', '14:00:00', '14:10:00'),

-- ID 312: Dr. 117 (Dahiliye) - Hastane Gecikmesi (2 dk Check-in, 13 dk Bekleme)
(312, 217, 117, '2025-12-07', 'Completed', '15:00:00', '14:50:00', '14:58:00', '15:15:00', '15:30:00'),

-- ID 313: Dr. 118 (Kardiyoloji) - Uzun Bekleme (Hasta 09:15'te geldi, 09:40'ta başladı)
(313, 218, 118, '2025-12-08', 'Completed', '09:30:00', '09:15:00', '09:20:00', '09:40:00', '10:05:00'),

-- ID 314: Dr. 119 (Ortopedi) - Hızlı Akış
(314, 219, 119, '2025-12-08', 'Completed', '10:00:00', '09:55:00', '10:00:00', '10:05:00', '10:15:00'),

-- ID 315: Dr. 120 (Genel Cerrahi) - Uzun Hizmet Süresi (Ortalama 25 dk'dan 30 dk'ya uzadı)
(315, 220, 120, '2025-12-09', 'Completed', '11:00:00', '10:55:00', '10:58:00', '11:00:00', '11:30:00');

INSERT INTO "appointments" ("id", "patients_id", "doctors_id", "appointment_date", "status", "scheduled_time", "arrival_time", "check_in_time", "service_start_time", "service_end_time") VALUES
-- Doktor 101-105 Arası İlk 5 Randevu (Aralık 09-10)
(316, 201, 101, '2025-12-09', 'Completed', '09:00:00', '08:58:00', '09:00:00', '09:05:00', '09:15:00'),
(317, 202, 102, '2025-12-09', 'Completed', '09:30:00', '09:25:00', '09:30:00', '09:35:00', '09:50:00'),
(318, 203, 103, '2025-12-09', 'Completed', '10:00:00', '09:50:00', '09:55:00', '10:00:00', '10:20:00'),
(319, 204, 104, '2025-12-10', 'Completed', '10:30:00', '10:28:00', '10:30:00', '10:30:00', '10:45:00'),
(320, 205, 105, '2025-12-10', 'Completed', '11:00:00', '10:55:00', '10:58:00', '11:00:00', '11:25:00'),

-- Doktor 106-110 Arası (Aralık 11-12)
(321, 206, 106, '2025-12-11', 'Completed', '14:00:00', '13:50:00', '13:55:00', '14:00:00', '14:20:00'),
(322, 207, 107, '2025-12-11', 'Completed', '14:30:00', '14:25:00', '14:30:00', '14:35:00', '14:45:00'),
(323, 208, 108, '2025-12-12', 'Completed', '15:00:00', '14:50:00', '14:55:00', '15:00:00', '15:15:00'),
(324, 209, 109, '2025-12-12', 'Completed', '09:00:00', '08:55:00', '09:00:00', '09:05:00', '09:35:00'),
(325, 210, 110, '2025-12-13', 'Completed', '09:40:00', '09:35:00', '09:38:00', '09:40:00', '09:50:00'),

-- Doktor 111-115 Arası (Aralık 14-15)
(326, 211, 111, '2025-12-14', 'Completed', '10:00:00', '09:58:00', '10:00:00', '10:00:00', '10:18:00'),
(327, 212, 112, '2025-12-14', 'Completed', '10:30:00', '10:25:00', '10:28:00', '10:30:00', '10:45:00'),
(328, 213, 113, '2025-12-15', 'Completed', '11:00:00', '10:55:00', '11:00:00', '11:05:00', '11:13:00'),
(329, 214, 114, '2025-12-15', 'Completed', '11:20:00', '11:15:00', '11:18:00', '11:20:00', '11:45:00'),
(330, 215, 115, '2025-12-16', 'Completed', '14:00:00', '13:50:00', '13:55:00', '14:00:00', '14:45:00'),

-- Doktor 116-120 Arası (Ek Doktorlar) (Aralık 17-18)
(331, 216, 116, '2025-12-17', 'Completed', '09:00:00', '08:55:00', '09:00:00', '09:05:00', '09:15:00'),
(332, 217, 117, '2025-12-17', 'Completed', '09:20:00', '09:15:00', '09:18:00', '09:20:00', '09:35:00'),
(333, 218, 118, '2025-12-18', 'Completed', '09:40:00', '09:35:00', '09:40:00', '09:45:00', '10:05:00'),
(334, 219, 119, '2025-12-18', 'Completed', '10:10:00', '10:05:00', '10:08:00', '10:10:00', '10:20:00'),
(335, 220, 120, '2025-12-19', 'Completed', '11:00:00', '10:55:00', '10:58:00', '11:00:00', '11:25:00'),

-- Karışık Ek Randevular (İş Yükünü Artırmak İçin)
(336, 201, 101, '2025-12-19', 'Completed', '13:00:00', '12:55:00', '13:00:00', '13:05:00', '13:15:00'),
(337, 205, 102, '2025-12-20', 'Completed', '09:00:00', '08:55:00', '09:00:00', '09:05:00', '09:20:00'),
(338, 208, 104, '2025-12-20', 'Completed', '09:30:00', '09:25:00', '09:30:00', '09:35:00', '09:50:00'),
(339, 210, 107, '2025-12-21', 'Completed', '10:00:00', '09:50:00', '09:55:00', '10:00:00', '10:10:00'),
(340, 213, 110, '2025-12-21', 'Completed', '10:30:00', '10:25:00', '10:28:00', '10:30:00', '10:40:00'),
(341, 216, 111, '2025-12-22', 'Completed', '14:00:00', '13:55:00', '14:00:00', '14:05:00', '14:25:00'),
(342, 219, 114, '2025-12-22', 'Completed', '14:30:00', '14:25:00', '14:30:00', '14:35:00', '15:00:00'),
(343, 220, 116, '2025-12-23', 'Completed', '09:00:00', '08:50:00', '08:55:00', '09:00:00', '09:10:00'),
(344, 202, 117, '2025-12-23', 'Completed', '09:30:00', '09:25:00', '09:30:00', '09:35:00', '09:50:00'),
(345, 204, 103, '2025-12-24', 'Completed', '10:00:00', '09:55:00', '10:00:00', '10:05:00', '10:25:00');

INSERT INTO "medicines" ("id", "name", "description") VALUES
(401, 'Parol 500 mg', 'Ağrı kesici, ateş düşürücü'),
(402, 'Amoksisilin 1000 mg', 'Geniş spektrumlu antibiyotik'),
(403, 'Ventolin İnhaler', 'Astım ve KOAH tedavisi'),
(404, 'Nexium 40 mg', 'Mide koruyucu'),
(405, 'Diltizem Krem', 'Dermatolojik merhem');

INSERT INTO "medicines" ("id", "name", "description") VALUES
(406, 'Majezik 100 mg', 'Güçlü non-steroid anti-enflamatuar (NSAID)'),
(407, 'Largopen 500 mg', 'Penisilin grubu antibiyotik'),
(408, 'Desloran 5 mg', 'Alerjik rinit ve ürtiker tedavisi'),
(409, 'Xanax 0.5 mg', 'Anksiyete bozuklukları için benzodiazepin'),
(410, 'Beloc ZOK 50 mg', 'Beta bloker, hipertansiyon ve anjin tedavisi'),
(411, 'Lansor 30 mg', 'Proton pompa inhibitörü, mide asidini azaltır'),
(412, 'Zinnat 500 mg', 'Sefalosporin grubu antibiyotik'),
(413, 'Coraspin 100 mg', 'Düşük doz aspirin, kan sulandırıcı'),
(414, 'Imodium 2 mg', 'İshal kesici'),
(415, 'Cipro 750 mg', 'Fluorokinolon grubu antibiyotik');

INSERT INTO "prescriptions" ("id", "patients_id", "doctors_id", "appointments_id", "prescription_date") VALUES
(501, 201, 101, 301, '2025-12-05'),  -- Hasta 201 (Aile Hekimliği, 101)
(502, 202, 102, 302, '2025-12-05'),  -- Hasta 202 (Dahiliye, 102)
(503, 210, 110, 303, '2025-12-05'),  -- Hasta 210 (Dermatoloji, 110)
(504, 204, 104, 305, '2025-12-06'),  -- Hasta 204 (Ortopedi, 104)
(505, 212, 116, 310, '2025-12-06');  -- Hasta 212 (Aile Hekimliği, 116)

INSERT INTO "prescriptions" ("id", "patients_id", "doctors_id", "appointments_id", "prescription_date") 
OVERRIDING SYSTEM VALUE 
VALUES
(507, 206, 106, 307, '2025-12-07'),  -- Hasta 206 (Dr. 106), Randevu 307
(508, 207, 107, 308, '2025-12-08'),  -- Hasta 207 (Dr. 107), Randevu 308
(509, 208, 108, 309, '2025-12-08'),  -- Hasta 208 (Dr. 108), Randevu 309
(510, 209, 109, 304, '2025-12-09'),  -- Hasta 209 (Dr. 109), Randevu 304
(511, 203, 103, 311, '2025-12-09'),  -- Hasta 203 (Dr. 103), Randevu 311
(512, 211, 111, 312, '2025-12-10'),  -- Hasta 211 (Dr. 111), Randevu 312
(513, 213, 112, 313, '2025-12-10'),  -- Hasta 213 (Dr. 112), Randevu 313
(514, 214, 113, 314, '2025-12-11'),  -- Hasta 214 (Dr. 113), Randevu 314
(515, 215, 114, 315, '2025-12-11'),  -- Hasta 215 (Dr. 114), Randevu 315
(516, 216, 116, 316, '2025-12-12'),  -- Yeni Kayıt: Hasta 216 (Dr. 116), Randevu 316
(517, 217, 117, 317, '2025-12-12');  -- Yeni Kayıt: Hasta 217 (Dr. 117), Randevu 317

INSERT INTO "prescription_details" ("id", "prescription_id", "medicine_id", "quantity", "dosage") VALUES
-- Reçete 501 (Parol ve Mide Koruyucu)
(601, 501, 401, 2, 'Günde 2 defa'),
(602, 501, 404, 1, 'Sabah Aç Karnına'),

-- Reçete 502 (Antibiyotik)
(603, 502, 402, 1, 'Günde 1 tablet'),

-- Reçete 503 (Dermatolojik Krem)
(604, 503, 405, 1, 'Akşamları Bölgesel Uygulama'),

-- Reçete 504 (Ağrı Kesici)
(605, 504, 401, 3, 'Ağrı olduğunda 1 adet'),

-- Reçete 505 (Ağrı Kesici ve Antibiyotik)
(606, 505, 401, 1, 'Günde 3 defa'),
(607, 505, 402, 1, 'Yemeklerden Sonra');

INSERT INTO "prescription_details" ("id", "prescription_id", "medicine_id", "quantity", "dosage") 
OVERRIDING SYSTEM VALUE 
VALUES
-- Reçete 506 (NSAID ve Mide Koruyucu - Majezik, Nexium)
(608, 506, 406, 2, 'Günde 2 defa tok karnına'),
(609, 506, 404, 1, 'Akşam yemekten önce'),

-- Reçete 507 (Antibiyotik - Largopen)
(610, 507, 407, 1, '8 saatte bir 1 tablet'),

-- Reçete 508 (Alerji İlacı - Desloran)
(611, 508, 408, 1, 'Günde 1 tablet akşam'),

-- Reçete 509 (Anksiyete İlacı - Xanax)
(612, 509, 409, 1, 'İhtiyaç halinde maksimum günde 2'),

-- Reçete 510 (Astım İlacı - Ventolin)
(613, 510, 403, 1, 'Nefes darlığı durumunda'),

-- Reçete 511 (Beta Bloker ve Kan Sulandırıcı - Beloc ZOK, Coraspin)
(614, 511, 410, 1, 'Sabahları 1 tablet'),
(615, 511, 413, 1, 'Günde 1 defa'),

-- Reçete 512 (Antibiyotik - Zinnat)
(616, 512, 412, 1, 'Günde 2 defa 1 tablet'),

-- Reçete 513 (İshal Kesici - Imodium)
(617, 513, 414, 1, 'İlk doz 2, sonra her ishalden sonra 1');



--Doktorun aylık randevu sayısını hesaplayan fonksiyon
Create or replace function calculate_doctor_workload (p_doctor_id integer)
Returns bigint
Language plpgsql 
As $$
Declare 
v_current_day integer;     -- Bugünün ay içindeki kaçıncı gün olduğunu tutar
v_start_of_month date;     -- Hesaplama yapılacak ayın ilk günü
v_end_of_month date;       -- Hesaplama yapılacak ayın son günü
v_total_appointments bigint;
Begin
-- Bugünün gün numarasını (1-31) al
v_current_day := extract(day from current_date);    
-- Ayın başlangıcını hesapla (bugünden (gün-1) kadar geri giderek)
v_start_of_month := current_date - (v_current_day-1) * interval '1 day' ;    
--Ayın sonunu hesapla (başlangıca 1 ay ekleyip 1 gün çıkararak)
v_end_of_month := (v_start_of_month + interval '1 month') - interval '1 day';

--Belirtilen doktor için (p_doctor_id) ve bu ay aralığı için randevu sayısını say
Select count(id) into v_total_appointments 
from appointments where doctors_id = p_doctor_id and 
appointment_date >= v_start_of_month
and appointment_date <= v_end_of_month ;
return v_total_appointments;

End;
$$;

select * from doctors d ;

SELECT calculate_doctor_workload(102) AS "Aylık Randevu Sayısı";

select * from appointments a ;


--Hastanın yaşını hesaplayan fonksiyon
Create or replace function patient_age(birth_date date)
Returns integer
Language sql
As $$
-- Age fonksiyonu ile bugünün tarihi ve doğum tarihi arasındaki fark hesaplanır
-- Extract fonksiyonu ile sadece yıl kısmı alınarak tam yaşı bulunur
Select extract(year from age(current_date, birth date));
$$;

select patient_age('1980-05-15');


--Belirli bir tarihte müsait doktorları listeleyen fonksiyon
create or replace function available_doctors(p_departments_id BIGINT,p_appointment_date DATE)
returns table (doctors_id BIGINT, doctor_name VARCHAR)
language sql
as $$
select d.id AS doctors_id,
concat (d.name, ' ', d.surname) as "Doktor Tam Adı"
from doctors d 
-- Doktorun belirtilen bölüme ait olup olmadığını kontrol et
where d.deparments_id = p_departments_id 
--Doktorun o tarihte randevusu olan doktorlar listesinde OLMADIĞINI kontrol et (Müsaitlik)
and d.id not in 
(select doctors_id from appointments a where a.appointment_date = p_appointment_date);
$$;

select available_doctors(1, '2025-12-05');

select * from appointments;


--Randevu oluşturulduğunda doktorun günlük randevu limitini kontrol eden trigger
create or replace function check_daily_limit()
returns trigger
language plpgsql
as $$
declare
v_current_count integer;    --Belirli bir gün için mevcut randevu sayısını tutar
v_capacity_limit bigint;    --Doktorun 'doctors' tablosundaki günlük maksimum kapasitesi

begin
if TG_OP = 'insert' then
--Doktorun günlük randevu limitini (daily_appointment_limit) çek
select d.daily_appointment_limit into v_capacity_limit 
from doctors d where d.id = new.doctors_id;
--Limit tanımlı mı kontrol et
if v_capacity_limit is null then
-- Tanımlı değilse uyarı ver
RAISE EXCEPTION 'Doktorun günlük kapasite limiti tanımlanmamıştır. Doktor id: %', new.doctors_id;
end if;

-- Aynı doktor ve aynı randevu tarihi için (new.appointment_date) mevcut randevu sayısını say
select count(id) into v_current_count
from appointments where doctors_id = new.doctors_id 
and appointment_date = new.appointment_date
-- İptal edilen randevuları sayıma dahil etme
and status not in ('Canceled');

--Güncel randevu sayısının kapasiteyi aşıp aşmadığını kontrol et
if v_current_count >= v_capacity_limit then
--Limit aşıldıysa uyarı ver 
RAISE EXCEPTION 'Doktor id: % günlük randevu limitini (limit: %) aştı.', new.doctors_id, v_capacity_limit;
else
-- limit aşılmadıysa başarı mesajı göster
RAISE NOTICE 'Başarılı: doktor id % için randevu oluşturuldu.', new.doctors_id;
end if;
end if;

return new;
end;
$$;

--Appointments tablosuna yeni bir randevu eklenmeden hemen önce (BEFORE INSERT), 
--doktorun günlük randevu limitini kontrol eden check_daily_limit() fonksiyonunu tetikler
create or replace trigger daily_limit_check_trigger
before insert on appointments
for each row
execute function check_daily_limit();

INSERT INTO appointments (id, patients_id, doctors_id, appointment_date, status, scheduled_time) 
VALUES (347, 210, 117, '2025-12-08', 'Scheduled', '17:00:00');

select * from appointments;



--Reçete oluşturulduğunda tarih otomatik atayan trigger
create or replace function set_prescription_date()
returns trigger 
language plpgsql 
as $$ 
declare 
v_appointment_date date;  --Randevu tablosundan çekilen tarihi tutar
begin 
if tg_op = 'INSERT' then
--Appointments_id'nin boş olup olmadığını kontrol et
if new.appointments_id is null then 
RAISE EXCEPTION 'Reçete oluşturmak için bir randevu ID belirtilmelidir.';
end if;

-- Belirtilen randevu ID'sinin (new.appointments_id) tarihini çek
select a.appointment_date 
into v_appointment_date 
from appointments a 
where a.id = new.appointments_id;

-- Randevu kaydı bulunduysa VE reçete tarihi (new.prescription_date) boşsa 
if v_appointment_date is not null and new.prescription_date is null then 
-- Reçete tarihini, randevunun tarihi ile otomatik olarak doldur
new.prescription_date := v_appointment_date;
RAISE NOTICE 'Reçete ID : % için tarih, Randevu ID % ile eşleşen % olarak atandı', new.id, new.appointments_id, new.prescription_date;

-- Randevu kaydı bulunamadıysa uyarı ver
elsif v_appointment_date is null then 
RAISE EXCEPTION 'Belirtilen randevu ID : % için randevu tablosunda kayıt bulunamadı.', new.appointments_id;
end if;

return new;
end if;
    
return null;
end;
$$;

--Prescriptions tablosuna yeni bir reçete eklenmeden hemen önce (BEFORE INSERT) 
--reçete tarihini ilgili randevunun tarihiyle otomatik olarak eşitleyen set_prescription_date() fonksiyonunu tetikler
create or replace trigger prescription_date_auto_set_trigger
before insert on prescriptions
for each row
execute function set_prescription_date();

select * from prescriptions;
select * from appointments a ;

INSERT INTO prescriptions (id, doctors_id, patients_id, appointments_id)
VALUES (506, 119, 219, 314); 


select * from patients;


--Hasta eklendiğinde hasta numarası otomatik üreten trigger
create or replace function generate_new_patients_id_by_count()
returns trigger 
language plpgsql 
as $$
declare 
v_start_id CONSTANT BIGINT := 201; -- ID atamasının başlayacağı sabit değer (patient_id'miz 201'den başladığı için)
v_current_count BIGINT;            -- Tablodaki mevcut toplam kayıt sayısı
v_max_id BIGINT;                   -- Tablodaki en büyük (maksimum) ID değeri
begin 
if tg_op = 'INSERT' then 

-- Mevcut kayıt sayısını ve en yüksek ID'yi çek
select 
count(id), max(id) into v_current_count, v_max_id
from patients;

--Eğer v_max_id, beklenen COUNT bazlı ID'den (v_start_id + count) daha büyükse
--(yani arada boşluklar varsa veya manuel ekleme yapılmışsa) en büyük ID'den bir fazlasını kullan
if v_max_id >= v_start_id + v_current_count then
new.id := v_max_id + 1;
        
--Tablo tamamen boşsa, başlangıç ID'sini (201) kullan.
elseif v_current_count = 0 then
new.id := v_start_id;

--Normal durumda (ID'ler sıralı ve temiz ise), COUNT bazlı ID'yi kullan.
else
new.id := v_start_id + v_current_count;
end if;

RAISE NOTICE 'Yeni Hasta kaydı oluşturuldu. Hesaplama (COUNT) ile Atanan ID: %', new.id;
return new;
end if;

return null;
end;
$$;

--Patients tablosuna yeni bir hasta eklenmeden hemen önce (BEFORE INSERT), 
--hasta ID'sini mevcut ID'lere ve kayıt sayısına göre özel bir mantıkla otomatik olarak üreten generate_new_patients_id_by_count() fonksiyonunu tetikler
create or replace trigger patient_id_max_check_trigger
before insert on patients 
for each row execute function generate_new_patients_id_by_count();

insert into patients (name,surname, birth_date) values
('Ahmetk', 'Yenik', '2000-01-01');

select * from patients;



--Randevu oluşturma (Stored Procedure ile)
create or replace procedure sp_create_appointment(
p_id integer,
d_id integer,
a_date date,
s_time time)
language plpgsql
as $$
declare 
d_name varchar;    --Doktorun varlığını kontrol etmek için kullanılır
p_name varchar;    -- Hastanın varlığını kontrol etmek için kullanılır

begin
-- Doktorun varlığını kontrol et
select id into d_name from doctors where id = d_id;
-- Hastanın varlığını kontrol et
select id into p_name from patients where id = p_id;

-- Doktor bulunamadıysa hata fırlat
if d_name is null then 
RAISE EXCEPTION 'Doktor bulunamadı';
end if;

-- Hasta bulunamadıysa hata fırlat
if p_name is null then
RAISE EXCEPTION 'Hasta bulunamadı';
end if;

-- Randevu tablosuna yeni kaydı ekle
insert into appointments(patients_id,doctors_id,appointment_date,scheduled_time) values
(p_id,d_id,a_date,s_time);


end;
$$;

call sp_create_appointment(203,116,'2025-12-09'::date ,'09:00:00'::time);

select * from patients ;
select * from doctors;
select * from appointments a ;
select * from medicines;
select * from prescriptions;


--Reçete oluşturma ve ilaç ekleme (Stored Procedure ile)
create or replace procedure sp_create_prescription(
p_patients_id integer,
p_doctors_id integer,
p_appointments_id integer,
p_prescription_date date,
p_medicine_id integer, 
p_dosage varchar,
p_quantitiy integer
)
language plpgsql 
as $$
declare 
v_new_prescription_id bigint;    -- Yeni oluşturulan ana reçetenin ID'sini tutar
begin
-- Zorunlu ID'lerin (Doktor, Hasta, Randevu) NULL olup olmadığını kontrol et
if p_doctors_id is null or p_patients_id is null or p_appointments_id is null then
RAISE EXCEPTION 'HATA: Doktor, Hasta ve Randevu IDleri zorunludur.';
end if;

-- Ana reçete kaydını (prescriptions) oluştur
-- Oluşan yeni ID'yi v_new_prescription_id değişkenine kaydet
insert into prescriptions (patients_id, doctors_id, appointments_id, prescription_date) 
values (p_patients_id, p_doctors_id, p_appointments_id, p_prescription_date)
returning id into v_new_prescription_id;

-- Oluşturulan ana reçete ID'sini kullanarak ilaç detayını (prescription_details) ekle
insert into prescription_details (prescription_id, medicine_id, dosage, quantity) 
values (v_new_prescription_id, p_medicine_id, p_dosage, p_quantitiy);

RAISE NOTICE 'Yeni Reçete (ID: %) başarıyla oluşturuldu.', v_new_prescription_id;

return; 
end;
$$;


call sp_create_prescription(201,101,301,'2025-12-05',401,'500mg',30);


--Doktorların toplam randevu sayıları ve bölümleriyle birlikte (View)
create view vw_doctor_appointment_summary as 
select 
-- Doktorun ad ve soyadını birleştirerek tam adını oluştur
concat (d.name,' ',d.surname) as "Doktor Tam Adı",
-- Her doktorun appointments tablosundaki toplam randevu sayısını say
count (a.id) as "Toplam Randevu Sayısı",
-- İlişkili olduğu bölümün adını getir
dep.name as "Bölüm Adı"
from doctors d 
--Doktorun bölüm bilgisini (departments) getirmek için LEFT JOIN kullanılır
left join departments dep on d.deparments_id = dep.id
--Doktorun randevu bilgilerini (appointments) getirmek için LEFT JOIN kullanılır
left join appointments a on d.id = a.doctors_id
-- Her doktor ve bölüm adı için gruplama yap
group by d.id, dep.name 
-- Sonucu toplam randevu sayısına göre (azalana doğru) ve ardından ada göre sırala
order by "Toplam Randevu Sayısı" desc, "Doktor Tam Adı";

select * from vw_doctor_appointment_summary;


--Hastaların randevu geçmişi detaylı view
create view vw_patient_appointment_history as
select 
--Hastanın ad ve soyadını birleştirerek tam adını oluştur
concat (p.name, ' ',p.surname) as "Hasta Tam Adı",
--Randevunun temel tarih ve zaman bilgilerini getir
a.appointment_date as "Randevu Tarihi",
a.scheduled_time as "Planlanan Saat",
a.status as "Randevu Durumu",
a.check_in_time AS "Giriş Saati",
a.service_start_time AS "Hizmet Başlangıç Saati",
a.service_end_time AS "Hizmet Bitiş Saati",
-- Randevuyu yapan doktorun tam adını getir
concat (d.name, ' ',d.surname) as "Doktor Tam Adı",
--Doktorun ait olduğu departmanın adını getir
dep.name as "Departman Adı"
from appointments a 
-- Randevuyu hastayla ilişkilendir
inner join patients p on a.patients_id = p.id
-- Randevuyu doktorla ilişkilendir
inner join doctors d on a.doctors_id = d.id
-- Doktoru departmanla ilişkilendir
inner join departments dep on d.deparments_id = dep.id
-- Sonucu hasta ID'sine ve randevu tarihine göre (en yeniden eskiye) sırala
order by p.id, a.appointment_date desc;

select * from vw_patient_appointment_history;

--Bölümlere göre hasta sayıları ve ortalama randevu süreleri
select 
dep.name as "Departman Adı",
--Tamamlanan randevulardaki toplam hasta sayısını say
count (a.patients_id) as "Toplam Hasta Sayısı",
--Hizmet Bitiş ve Başlangıç saatleri arasındaki farkı alarak ortalama hizmet süresini hesapla
avg(a.service_end_time - a.service_start_time ) as "Ortalama Hizmet Süresi"
from appointments a 
-- Randevuları ilgili doktorla ilişkilendir
inner join doctors d on a.doctors_id = d.id 
-- Doktoru departmanla ilişkilendir
inner join departments dep on dep.id = d.deparments_id 
-- Sadece TAMAMLANMIŞ (Completed) randevuları ve zaman bilgisi mevcut olanları dahil et
where a.status = 'Completed' and a.service_start_time is not null and a.service_end_time is not null 
-- Sonucu departman adına göre grupla
group by dep.name 
-- Sonucu toplam hasta sayısına göre (en çoktan başlayarak) sırala
order by "Toplam Hasta Sayısı" desc;


--En çok reçete yazılan ilaçlar (GROUP BY + HAVING)
select
m.name as "İlaç Adı",
-- Her ilacın kaç farklı reçetede kullanıldığını say
count(pd.prescription_id ) as "Toplam Reçete Sayısı"
from medicines m 
-- İlaçları reçete detaylarıyla (prescription_details) ilişkilendir
inner join prescription_details pd on m.id = pd.medicine_id 
-- Sonucu ilaç adına göre grupla (Her ilaç için sayım yapabilmek için)
group by m.name 
-- Sadece toplam reçete sayısı 1'den BÜYÜK olan ilaçları filtrele
having count(pd.prescription_id ) > 1
-- Sonucu toplam sayıya göre (en çok reçete edilenden başlayarak) sırala
order by "Toplam Reçete Sayısı" desc;


--Ortalamadan fazla randevusu olan doktorlar (Subquery ile)
select 
concat (d.name, ' ', d.surname ) as "Doktor Tam Adı",
dep.name as "Departman Adı",
--Her doktorun toplam randevu sayısını say
count(a.id) as "Toplam Randevu Sayısı"
from doctors d
-- Doktoru departmanla ilişkilendir
inner join departments dep on d.deparments_id = dep.id 
-- Doktoru randevularla ilişkilendir
inner join appointments a on a.doctors_id = d.id
-- Sonucu doktor ID'si ve departman adına göre grupla
group by d.id, dep.name
-- Doktorun randevu sayısı, tüm doktorların genel randevu sayısının ortalamasından büyük olmalı
having count (a.id) >
(select avg(randevu_sayisi) from (select count (id) as randevu_sayisi from appointments group by doctors_id ))
-- Sonucu toplam randevu sayısına göre (en çoktan başlayarak) sırala
order by "Toplam Randevu Sayısı" desc; 


DROP PROCEDURE IF EXISTS sp_create_prescription(integer,integer,integer,date,varchar,varchar,integer);
