```sql
-- Delivery Audit Table

CREATE TABLE delivery_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    delivery_id INT NOT NULL,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100),
    FOREIGN KEY (delivery_id) REFERENCES deliveries(delivery_id)
);

-- Trigger

DELIMITER $$

CREATE TRIGGER trg_delivery_audit
BEFORE UPDATE ON deliveries
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO delivery_audit
        (
            delivery_id,
            old_status,
            new_status,
            changed_at,
            changed_by
        )
        VALUES
        (
            OLD.delivery_id,
            OLD.status,
            NEW.status,
            NOW(),
            'system'
        );
    END IF;
END$$

DELIMITER ;
```
