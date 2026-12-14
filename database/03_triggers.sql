USE otel_db;

DELIMITER $$

CREATE TRIGGER trg_rez_cakisma_insert
BEFORE INSERT ON Rezervasyon
FOR EACH ROW
BEGIN
    DECLARE v_cakisma INT DEFAULT 0;
    IF NEW.durum IN ('beklemede', 'onayli') THEN
        SELECT COUNT(*) INTO v_cakisma
        FROM Rezervasyon
        WHERE oda_id = NEW.oda_id
          AND durum IN ('beklemede', 'onayli')
          AND NOT (cikis_tarihi <= NEW.giris_tarihi OR giris_tarihi >= NEW.cikis_tarihi);

        IF v_cakisma > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Secilen tarih araliginda bu oda icin cakisan bir rezervasyon mevcut.';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_rez_cakisma_update
BEFORE UPDATE ON Rezervasyon
FOR EACH ROW
BEGIN
    DECLARE v_cakisma INT DEFAULT 0;
    IF NEW.durum IN ('beklemede', 'onayli') THEN
        SELECT COUNT(*) INTO v_cakisma
        FROM Rezervasyon
        WHERE oda_id = NEW.oda_id
          AND rezervasyon_id <> NEW.rezervasyon_id
          AND durum IN ('beklemede', 'onayli')
          AND NOT (cikis_tarihi <= NEW.giris_tarihi OR giris_tarihi >= NEW.cikis_tarihi);

        IF v_cakisma > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Secilen tarih araliginda bu oda icin cakisan bir rezervasyon mevcut.';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_konaklama_checkin
AFTER INSERT ON Konaklama
FOR EACH ROW
BEGIN
    UPDATE Oda o
    JOIN Rezervasyon r ON r.oda_id = o.oda_id
    SET o.durum = 'dolu'
    WHERE r.rezervasyon_id = NEW.rezervasyon_id;
END$$

CREATE TRIGGER trg_konaklama_checkout
AFTER UPDATE ON Konaklama
FOR EACH ROW
BEGIN
    IF OLD.gercek_cikis IS NULL AND NEW.gercek_cikis IS NOT NULL THEN
        UPDATE Oda o
        JOIN Rezervasyon r ON r.oda_id = o.oda_id
        SET o.durum = 'temizlikte'
        WHERE r.rezervasyon_id = NEW.rezervasyon_id;

        UPDATE Rezervasyon
        SET durum = 'tamamlandi'
        WHERE rezervasyon_id = NEW.rezervasyon_id;
    END IF;
END$$

CREATE TRIGGER trg_rez_log_insert
AFTER INSERT ON Rezervasyon
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Rezervasyon',
        'INSERT',
        NEW.rezervasyon_id,
        NULL,
        JSON_OBJECT(
            'misafir_id', NEW.misafir_id,
            'oda_id', NEW.oda_id,
            'giris_tarihi', NEW.giris_tarihi,
            'cikis_tarihi', NEW.cikis_tarihi,
            'kisi_sayisi', NEW.kisi_sayisi,
            'durum', NEW.durum
        )
    );
END$$

CREATE TRIGGER trg_rez_log_update
AFTER UPDATE ON Rezervasyon
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Rezervasyon',
        'UPDATE',
        NEW.rezervasyon_id,
        JSON_OBJECT(
            'oda_id', OLD.oda_id,
            'giris_tarihi', OLD.giris_tarihi,
            'cikis_tarihi', OLD.cikis_tarihi,
            'kisi_sayisi', OLD.kisi_sayisi,
            'durum', OLD.durum
        ),
        JSON_OBJECT(
            'oda_id', NEW.oda_id,
            'giris_tarihi', NEW.giris_tarihi,
            'cikis_tarihi', NEW.cikis_tarihi,
            'kisi_sayisi', NEW.kisi_sayisi,
            'durum', NEW.durum
        )
    );
END$$

CREATE TRIGGER trg_rez_log_delete
AFTER DELETE ON Rezervasyon
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Rezervasyon',
        'DELETE',
        OLD.rezervasyon_id,
        JSON_OBJECT(
            'misafir_id', OLD.misafir_id,
            'oda_id', OLD.oda_id,
            'giris_tarihi', OLD.giris_tarihi,
            'cikis_tarihi', OLD.cikis_tarihi,
            'durum', OLD.durum
        ),
        NULL
    );
END$$

CREATE TRIGGER trg_odeme_log_insert
AFTER INSERT ON Odeme
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Odeme',
        'INSERT',
        NEW.odeme_id,
        NULL,
        JSON_OBJECT(
            'konaklama_id', NEW.konaklama_id,
            'tutar', NEW.tutar,
            'odeme_turu', NEW.odeme_turu
        )
    );
END$$

CREATE TRIGGER trg_odeme_log_update
AFTER UPDATE ON Odeme
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Odeme',
        'UPDATE',
        NEW.odeme_id,
        JSON_OBJECT(
            'konaklama_id', OLD.konaklama_id,
            'tutar', OLD.tutar,
            'odeme_turu', OLD.odeme_turu
        ),
        JSON_OBJECT(
            'konaklama_id', NEW.konaklama_id,
            'tutar', NEW.tutar,
            'odeme_turu', NEW.odeme_turu
        )
    );
END$$

CREATE TRIGGER trg_odeme_log_delete
AFTER DELETE ON Odeme
FOR EACH ROW
BEGIN
    INSERT INTO IslemLog (tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger)
    VALUES (
        'Odeme',
        'DELETE',
        OLD.odeme_id,
        JSON_OBJECT(
            'konaklama_id', OLD.konaklama_id,
            'tutar', OLD.tutar,
            'odeme_turu', OLD.odeme_turu
        ),
        NULL
    );
END$$

DELIMITER ;
