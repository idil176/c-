-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 26 May 2026, 16:10:15
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `proje`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `derslikler`
--

CREATE TABLE `derslikler` (
  `DerslikID` int(11) NOT NULL,
  `DerslikKodu` varchar(20) NOT NULL,
  `Kapasite` int(11) NOT NULL,
  `ProjeksiyonVarMi` tinyint(1) DEFAULT 0,
  `BilgisayarVarMi` tinyint(1) DEFAULT 0,
  `Konum` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `derslikler`
--

INSERT INTO `derslikler` (`DerslikID`, `DerslikKodu`, `Kapasite`, `ProjeksiyonVarMi`, `BilgisayarVarMi`, `Konum`) VALUES
(1, 'D101', 70, 1, 1, 'A Blok 1. Kat'),
(3, 'D201', 80, 1, 0, 'B Blok 2. Kat'),
(7, 'A101', 100, 0, 1, 'C Blok 2.Kat');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kullanicilar`
--

CREATE TABLE `kullanicilar` (
  `KullaniciID` int(11) NOT NULL,
  `AdSoyad` varchar(100) NOT NULL,
  `KullaniciAdi` varchar(50) NOT NULL,
  `Sifre` varchar(50) NOT NULL,
  `Rol` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kullanicilar`
--

INSERT INTO `kullanicilar` (`KullaniciID`, `AdSoyad`, `KullaniciAdi`, `Sifre`, `Rol`) VALUES
(1, 'Ahmet Yılmaz', 'sekreter', '1234', 'Yönetici'),
(2, 'Ayşe Demir', 'ayşe', '4321', 'Personel'),
(4, 'İdil Temel', 'idil', '5678', 'Personel');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `rezervasyonlar`
--

CREATE TABLE `rezervasyonlar` (
  `RezervasyonID` int(11) NOT NULL,
  `DerslikID` int(11) NOT NULL,
  `KullaniciID` int(11) NOT NULL,
  `Tarih` date NOT NULL,
  `BaslangicSaati` time NOT NULL,
  `BitisSaati` time NOT NULL,
  `EtkinlikAmaci` varchar(200) DEFAULT NULL,
  `OnayDurumu` varchar(20) DEFAULT 'Bekliyor'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `rezervasyonlar`
--

INSERT INTO `rezervasyonlar` (`RezervasyonID`, `DerslikID`, `KullaniciID`, `Tarih`, `BaslangicSaati`, `BitisSaati`, `EtkinlikAmaci`, `OnayDurumu`) VALUES
(1, 1, 2, '2026-05-10', '10:00:00', '12:00:00', 'Yazılım Geliştirme Semineri', 'Onaylandı'),
(2, 3, 2, '2026-05-12', '14:00:00', '16:00:00', 'Bölüm Toplantısı', 'Onaylandı'),
(3, 1, 1, '2026-05-01', '10:00:00', '12:00:00', 'konferans', 'Onaylandı'),
(5, 1, 1, '2026-05-04', '12:34:00', '14:34:00', 'Gizli', 'Reddedildi'),
(8, 7, 1, '2026-05-25', '45:00:00', '00:05:55', 'Toplantı', 'Reddedildi'),
(9, 7, 1, '2026-05-10', '10:00:00', '12:00:00', 'd', 'Onaylandı'),
(10, 7, 1, '2026-05-11', '00:00:11', '00:00:13', 's', 'Reddedildi'),
(11, 7, 1, '2026-05-11', '00:00:55', '00:00:57', '', 'Onaylandı'),
(12, 7, 1, '2026-05-11', '11:00:00', '12:00:00', 'a', 'Reddedildi'),
(13, 7, 1, '2026-05-28', '10:00:00', '13:00:00', 'a', 'Bekliyor'),
(14, 1, 4, '2026-05-25', '00:38:00', '20:43:00', 'ff', 'Reddedildi'),
(15, 7, 1, '2026-05-11', '11:00:00', '12:00:00', 'a', 'Bekliyor');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `derslikler`
--
ALTER TABLE `derslikler`
  ADD PRIMARY KEY (`DerslikID`),
  ADD UNIQUE KEY `DerslikKodu` (`DerslikKodu`);

--
-- Tablo için indeksler `kullanicilar`
--
ALTER TABLE `kullanicilar`
  ADD PRIMARY KEY (`KullaniciID`),
  ADD UNIQUE KEY `KullaniciAdi` (`KullaniciAdi`);

--
-- Tablo için indeksler `rezervasyonlar`
--
ALTER TABLE `rezervasyonlar`
  ADD PRIMARY KEY (`RezervasyonID`),
  ADD KEY `DerslikID` (`DerslikID`),
  ADD KEY `KullaniciID` (`KullaniciID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `derslikler`
--
ALTER TABLE `derslikler`
  MODIFY `DerslikID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `kullanicilar`
--
ALTER TABLE `kullanicilar`
  MODIFY `KullaniciID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `rezervasyonlar`
--
ALTER TABLE `rezervasyonlar`
  MODIFY `RezervasyonID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `rezervasyonlar`
--
ALTER TABLE `rezervasyonlar`
  ADD CONSTRAINT `rezervasyonlar_ibfk_1` FOREIGN KEY (`DerslikID`) REFERENCES `derslikler` (`DerslikID`),
  ADD CONSTRAINT `rezervasyonlar_ibfk_2` FOREIGN KEY (`KullaniciID`) REFERENCES `kullanicilar` (`KullaniciID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
