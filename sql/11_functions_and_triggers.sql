CREATE TABLE inventory_audit (
    audit_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products(product_id),
    quantity_change integer NOT NULL,
    reason text NOT NULL,
    changed_at timestamptz NOT NULL DEFAULT now(),
    changed_by text NOT NULL DEFAULT current_user
);

CREATE OR REPLACE FUNCTION adjust_inventory(
    requested_product_id bigint,
    quantity_change integer,
    change_reason text
) RETURNS integer
LANGUAGE plpgsql
AS $$
DECLARE
    new_quantity integer;
BEGIN
    UPDATE inventory
    SET quantity = quantity + quantity_change,
        updated_at = now()
    WHERE product_id = requested_product_id
      AND quantity + quantity_change >= 0
    RETURNING quantity INTO new_quantity;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'inventory adjustment rejected for product %', requested_product_id;
    END IF;

    INSERT INTO inventory_audit (product_id, quantity_change, reason)
    VALUES (requested_product_id, quantity_change, change_reason);

    RETURN new_quantity;
END
$$;

CREATE OR REPLACE FUNCTION reserve_order_item_inventory()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        PERFORM adjust_inventory(NEW.product_id, -NEW.quantity, 'order item added');
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        PERFORM adjust_inventory(OLD.product_id, OLD.quantity, 'order item removed');
        RETURN OLD;
    END IF;
    RETURN NULL;
END
$$;

CREATE TRIGGER order_item_inventory_trigger
AFTER INSERT OR DELETE ON order_items
FOR EACH ROW EXECUTE FUNCTION reserve_order_item_inventory();
