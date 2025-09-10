CREATE OR REPLACE PACKAGE xxvdk_validate_detail IS
    FUNCTION emp_code (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_first_name (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_last_name (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_gen (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_date (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_join (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_email (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_ph_num (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_dept_id (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_des (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_man (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_loc (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_sal (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_grade (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

    FUNCTION emp_status (
        f_emp_id NUMBER
    ) RETURN VARCHAR2;

PROCEDURE xxvdk_validate_detail_pro;
END xxvdk_validate_detail;
/
CREATE OR REPLACE PACKAGE BODY xxvdk_validate_detail AS

    FUNCTION emp_code (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_code VARCHAR2(50);
    BEGIN
        SELECT
            emp_code
        INTO v_code
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_code IS NULL THEN
            RETURN 'Not Valid';
        ELSIF regexp_like(v_code, '^[A-Za-z0-9]+$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No employee code found';
        WHEN OTHERS THEN
            RETURN 'Error in fetching Employee code';
    END emp_code;

    FUNCTION emp_first_name (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_first_name xxvdk_employee_master_t.first_name%TYPE;
    BEGIN
        SELECT
            first_name
        INTO v_first_name
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_first_name IS NULL OR length(trim(v_first_name)) < 3 THEN
            RETURN 'Not Valid';
        ELSIF regexp_like(v_first_name, '^[A-Za-z.]+$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No First Name found';
        WHEN OTHERS THEN
            RETURN 'Error in fetching first name';
    END emp_first_name;

    FUNCTION emp_last_name (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_last_name xxvdk_employee_master_t.last_name%TYPE;
    BEGIN
        SELECT
            last_name
        INTO v_last_name
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_last_name IS NULL OR length(trim(v_last_name)) < 3 THEN
            RETURN 'Not Valid';
        ELSIF regexp_like(v_last_name, '^[A-Za-z.]+$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Last Name found';
        WHEN OTHERS THEN
            RETURN 'Error in fetching Last name';
    END emp_last_name;

    FUNCTION emp_gen (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_gen xxvdk_employee_master_t.gender%TYPE;
    BEGIN
        SELECT
            gender
        INTO v_gen
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF
            v_gen IN ( 'M', 'F', 'O' )
            AND length(trim(v_gen)) = 1
        THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Gender found';
        WHEN OTHERS THEN
            RETURN 'Error in fetching Gender';
    END emp_gen;

    FUNCTION emp_date (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_dob DATE;
    BEGIN
        SELECT
            dob
        INTO v_dob
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        RETURN to_char(v_dob, 'DD-MM-RR');
    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No DOB Found';
        WHEN OTHERS THEN
            RETURN 'Error fetching in DOB';
    END emp_date;

    FUNCTION emp_join (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_doj DATE;
    BEGIN
        SELECT
            doj
        INTO v_doj
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        RETURN to_char(v_doj, 'DD-MM-RR');
    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No DOJ Found';
        WHEN OTHERS THEN
            RETURN 'Error fetching in DOJ';
    END emp_join;

    FUNCTION emp_email (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_email VARCHAR2(100);
    BEGIN
        SELECT
            email
        INTO v_email
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF regexp_like(v_email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;
    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data found in email';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Email';
    END emp_email;

    FUNCTION emp_ph_num (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_ph_num VARCHAR2(20);
    BEGIN
        SELECT
            phone_number
        INTO v_ph_num
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF regexp_like(v_ph_num, '^[6-9][0-9]{9}$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;
    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Phone Number';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Phone number';
    END emp_ph_num;

    FUNCTION emp_dept_id (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_dept_id xxvdk_employee_master_t.dept_id%TYPE;
    BEGIN
        SELECT
            dept_id
        INTO v_dept_id
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_dept_id IS NULL THEN
            RETURN 'Not Valid';
        ELSIF regexp_like(v_dept_id, '^[0-9]{3}$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Department Id';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Department Id';
    END emp_dept_id;

    FUNCTION emp_des (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_des xxvdk_employee_master_t.designation%TYPE;
    BEGIN
        SELECT
            designation
        INTO v_des
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_des IS NULL THEN
            RETURN 'Not Valid';
        ELSIF regexp_like(v_des, '^[A-Za-z ]+$') THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Designation';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Designation';
    END emp_des;

    FUNCTION emp_man (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_man xxvdk_employee_master_t.reporting_manager%TYPE;
    BEGIN
        SELECT
            reporting_manager
        INTO v_man
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_man IS NULL THEN
            RETURN 'Valid';
        ELSIF v_man > 0 THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Reporting Manager';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Reporting Manager';
    END emp_man;

    FUNCTION emp_loc (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_loc xxvdk_employee_master_t.location_id%TYPE;
    BEGIN
        SELECT
            location_id
        INTO v_loc
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_loc IS NULL OR v_loc <= 0 THEN
            RETURN 'Not Valid';
        ELSE
            RETURN 'Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Location Id';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Location Id';
    END emp_loc;

    FUNCTION emp_sal (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_sal xxvdk_employee_master_t.salary%TYPE;
    BEGIN
        SELECT
            salary
        INTO v_sal
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_sal > 0 THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;
    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Salary';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Salary';
    END emp_sal;

    FUNCTION emp_grade (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_grade xxvdk_employee_master_t.grade%TYPE;
    BEGIN
        SELECT
            grade
        INTO v_grade
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_grade IN ( 'L1', 'L2', 'L3' ) THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Grade';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Grade';
    END emp_grade;

    FUNCTION emp_status (
        f_emp_id NUMBER
    ) RETURN VARCHAR2 IS
        v_status xxvdk_employee_master_t.status%TYPE;
    BEGIN
        SELECT
            status
        INTO v_status
        FROM
            xxvdk_employee_master_t
        WHERE
            emp_id = f_emp_id;

        IF v_status IN ( 'Active', 'On Leave', 'Resigned' ) THEN
            RETURN 'Valid';
        ELSE
            RETURN 'Not Valid';
        END IF;

    EXCEPTION
        WHEN no_data_found THEN
            RETURN 'No Data Found in Status';
        WHEN OTHERS THEN
            RETURN 'Error fetching in Status';
    END emp_status;
    
---
    PROCEDURE xxvdk_validate_detail_pro (errbuf OUT varchar2, retcode OUT varchar2) IS 
       ------------------
	 --|CONCURRENT PROGRAM|
       ------------------
        TYPE emp_id_nt IS
            TABLE OF NUMBER;         -------------------------------------------
        v_emp_id       emp_id_nt;-- |all emp_id from master table (using cursor)|
                                     -------------------------------------------
                                                     --------------------------
		  v_valid_emp_id emp_id_nt := emp_id_nt(); -- |Contain only valid emp_id |
                                                     --------------------------
        CURSOR emp_cur IS
        SELECT
            emp_id
        FROM
            xxvdk_employee_master_t
        WHERE
            update_statement IS NULL;
---
---
---

    BEGIN
      -----------------------------
    --|Bulk collect into collection|
       ----------------------------
        OPEN emp_cur;
        FETCH emp_cur                     ------------------
        BULK COLLECT INTO v_emp_id;   -- |collection variable| 
        CLOSE emp_cur;                    -------------------
        dbms_output.put_line('Total fetched row :' || v_emp_id.count);
  ---  
  ---
  ---                                -----------------------------------
		  FOR                         -- |loop through collection to validate|
         i IN 1..v_emp_id.count LOOP;----------------------------------
         END LOOP;
            DECLARE
                v_all_valid BOOLEAN := TRUE;
                lv_count1   NUMBER;
                lv_count2   NUMBER;
                v_emp       NUMBER := v_emp_id(i);
            BEGIN
                SELECT
                    COUNT(*)
                INTO lv_count1
                FROM
                    xxvdk_employee_master_t
                WHERE
                    emp_id = v_emp;

                IF lv_count1 = 0 THEN
                    dbms_output.put_line('Record not found in employee master table for emp_id: ' || v_emp);
                    RETURN;
                END IF;

                SELECT
                    COUNT(*)
                INTO lv_count2
                FROM
                    xxvdk_employee_master_t
                WHERE
                        update_statement = 'Y'
                    AND emp_id = v_emp;

                IF lv_count2 > 0 THEN
                    dbms_output.put_line('Record already exists in backup table for emp_id: ' || v_emp);
                    RETURN;
                END IF;


           -------------------------------
        -- |Call each validation function|
           -------------------------------
---
                IF validate_detail.emp_code(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_first_name(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_last_name(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_gen(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_date(v_emp) LIKE 'Error%' OR validate_detail.emp_date(v_emp) LIKE 'No%' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_join(v_emp) LIKE 'Error%' OR validate_detail.emp_join(v_emp) LIKE 'No%' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_email(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_ph_num(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_dept_id(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_des(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_man(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_loc(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_sal(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_grade(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

                IF validate_detail.emp_status(v_emp) != 'Valid' THEN
                    v_all_valid := FALSE;
                END IF;

  ---         ---------------------------------
            --| add valid record in collection|
              ---------------------------------

                IF v_all_valid THEN
                    v_valid_emp_id.extend; -- create a new employee slot 
                    v_valid_emp_id(v_valid_emp_id.last) := v_emp; -- assign v_emp to new slot 
                END IF;

            END;
        END LOOP;

        IF v_valid_emp_id.count > 0 THEN
            BEGIN
                FORALL rec IN v_valid_emp_id.first..v_valid_emp_id.last SAVE EXCEPTIONS
                    INSERT INTO xxvdk_employee_master_back
                        SELECT
                            *
                        FROM
                            xxvdk_employee_master_t
                        WHERE
                            emp_id = v_valid_emp_id(rec);

                FORALL rec IN v_valid_emp_id.first..v_valid_emp_id.last SAVE EXCEPTIONS
                    UPDATE xxvdk_employee_master_t
                    SET
                        update_statement = 'Y'
                    WHERE
                        emp_id = v_valid_emp_id(rec);

                dbms_output.put_line('Record inserted and Updated');
            EXCEPTION
                WHEN OTHERS THEN
                    dbms_output.put_line('Error in bulk procedure: ' || sqlerrm);
            END;
        ELSE
            dbms_output.put_line('No valid records found for insertion.');
        END IF;
		  
		  retcode := '0'; --sucessfull
		  errbuff := 'Successfully Inserted and Updated';

		  EXCEPTION
		     WHEN Others THEN
		        retcode := '2';--Error 
				  errbuff := sqlerrm;
				  dbms_output.put_line('Error is :'||sqlerrm);

    END xxvdk_validate_detail_pro;

END xxvdk_validate_detail;

/
--
SET SERVEROUTPUT ON;

BEGIN
    xxvdk_validate_detail.xxvdk_validate_detail_pro;
END;