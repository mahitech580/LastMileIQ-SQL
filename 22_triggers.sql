SET search_path TO lastmileiq;
CREATE TABLE IF NOT EXISTS audit_log(audit_id BIGSERIAL PRIMARY KEY,table_name TEXT,action TEXT,changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE OR REPLACE FUNCTION audit_order_change() RETURNS TRIGGER LANGUAGE plpgsql AS $$ BEGIN INSERT INTO audit_log(table_name,action) VALUES('orders',TG_OP); RETURN COALESCE(NEW,OLD); END $$;
DROP TRIGGER IF EXISTS trg_audit_orders ON orders;
CREATE TRIGGER trg_audit_orders AFTER INSERT OR UPDATE OR DELETE ON orders FOR EACH ROW EXECUTE FUNCTION audit_order_change();
