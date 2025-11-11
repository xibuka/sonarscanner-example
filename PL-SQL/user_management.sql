-- PL/SQL with security issues and code smells

-- Procedure with SQL Injection vulnerability
CREATE OR REPLACE PROCEDURE authenticate_user(
    p_username IN VARCHAR2,
    p_password IN VARCHAR2,
    p_result OUT NUMBER
) AS
    v_sql VARCHAR2(1000);
    v_count NUMBER;
BEGIN
    -- SQL Injection vulnerability - dynamic SQL without bind variables
    v_sql := 'SELECT COUNT(*) FROM users WHERE username = ''' ||
             p_username || ''' AND password = ''' || p_password || '''';
    EXECUTE IMMEDIATE v_sql INTO v_count;
    p_result := v_count;
END;
/

-- Hardcoded credentials
CREATE OR REPLACE PROCEDURE connect_to_external_db AS
    v_conn VARCHAR2(200) := 'user/password@database'; -- Hardcoded password
    v_link VARCHAR2(100);
BEGIN
    v_link := 'PROD_DB';
    -- Connection logic
END;
/

-- Missing exception handling
CREATE OR REPLACE PROCEDURE risky_operation(
    p_value IN NUMBER
) AS
    v_result NUMBER;
BEGIN
    v_result := 100 / p_value; -- Division by zero risk, no exception handling
    UPDATE accounts SET balance = v_result WHERE account_id = 1;
    -- No COMMIT or ROLLBACK
END;
/

-- Unused variables and dead code
CREATE OR REPLACE PROCEDURE process_data AS
    v_unused_var NUMBER := 100;
    v_dead_code VARCHAR2(50) := 'never used';
    v_temp NUMBER;
BEGIN
    v_temp := 50;
    DBMS_OUTPUT.PUT_LINE('Processing');
    -- v_unused_var and v_dead_code never used
END;
/

-- Complex query without optimization hints
CREATE OR REPLACE PROCEDURE get_customer_orders(
    p_customer_id IN NUMBER
) AS
    CURSOR c_orders IS
        SELECT o.order_id, o.order_date, od.product_id, od.quantity
        FROM orders o, order_details od, customers c, products p
        WHERE o.order_id = od.order_id
        AND o.customer_id = c.customer_id
        AND od.product_id = p.product_id
        AND c.customer_id = p_customer_id; -- Missing indexes hint
BEGIN
    FOR rec IN c_orders LOOP
        DBMS_OUTPUT.PUT_LINE(rec.order_id);
    END LOOP;
END;
/

-- Function with no return in exception handler
CREATE OR REPLACE FUNCTION calculate_discount(
    p_amount IN NUMBER
) RETURN NUMBER AS
    v_discount NUMBER;
BEGIN
    IF p_amount > 1000 THEN
        v_discount := p_amount * 0.1;
    ELSE
        v_discount := 0;
    END IF;
    RETURN v_discount;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error occurred');
        -- Missing RETURN statement
END;
/

-- Procedure with autonomous transaction issues
CREATE OR REPLACE PROCEDURE log_error(
    p_error_msg IN VARCHAR2
) AS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO error_log VALUES (SYSDATE, p_error_msg);
    -- Missing COMMIT in autonomous transaction
END;
/
