CREATE OR REPLACE PACKAGE xxvdk_vouch_pack IS
	 PROCEDURE xxvdk_voc_amt_p (
		  p_emp_id   NUMBER,
		  p_price    NUMBER,
		  p_vouch_id  VARCHAR2
	 );

END xxvdk_vouch_pack;
---
---
---
CREATE OR REPLACE PACKAGE BODY xxvdk_vouch_pack AS

    PROCEDURE xxvdk_voc_amt_p (
        p_emp_id   IN NUMBER,
        p_price    IN NUMBER,
        p_vouch_id IN VARCHAR2
    ) IS
        lv_voc      NUMBER := 1000;  
        lv_utility  NUMBER := 0;    
        lv_balance  NUMBER := 0;    
        lv_add_amt  NUMBER := 0;    
        lv_vouch_id xxvdk_employee_master_t.voucher_number%TYPE;
    BEGIN
        SELECT
            NVL(balance, 1000),
            NVL(utilize, 0),
            NVL(pay_amt, 0),
            voucher_number
        INTO
            lv_balance,
            lv_utility,
            lv_add_amt,
            lv_vouch_id
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = p_emp_id;

       
        IF lv_vouch_id = p_vouch_id THEN
            IF p_price <= lv_balance THEN
                lv_utility := lv_utility + p_price;
                lv_balance := lv_balance - p_price;
                lv_add_amt := 0;
            ELSIF lv_balance = 0 THEN
                dbms_output.put_line('Voucher Amount is Zero');
                lv_add_amt := p_price; 
            ELSE
						 lv_utility := lv_utility + lv_balance;
						 lv_add_amt := p_price - lv_balance; 
						 lv_balance := 0;
            END IF;
        ELSE
            dbms_output.put_line('Invalid Voucher ID');
            RETURN;
        END IF;
        
        UPDATE xxvdk_employee_master_t
        SET
            balance = lv_balance,
            utilize = lv_utility,
            pay_amt = lv_add_amt
        WHERE
            emp_id = p_emp_id;

        COMMIT;
    END xxvdk_voc_amt_p;

END xxvdk_vouch_pack;
---
---
---
set serveroutput on;

BEGIN
    xxvdk_vouch_pack.xxvdk_voc_amt_p(10, 500, 'VC-3176');
END;