SELECT ABS(-45) AS abs_val FROM dual;

SELECT CEIL(23.14) AS ceil_val FROM dual;

SELECT FLOOR(23.89) AS floor_val FROM dual;

SELECT ROUND(123.4567, 2) AS round_val FROM dual;

SELECT TRUNC(123.4567, 2) AS trunc_val FROM dual;

SELECT MOD(25, 4) AS mod_val FROM dual;

SELECT POWER(2, 8) AS power_val FROM dual;

SELECT SQRT(144) AS sqrt_val FROM dual;

SELECT SIGN(-18) AS neg_sign, SIGN(0) AS zero_sign, SIGN(18) AS pos_sign FROM dual;

SELECT EXP(2) AS exp_val FROM dual;

SELECT LN(10) AS ln_val FROM dual;

SELECT LOG(10, 1000) AS log_val FROM dual;

SELECT GREATEST(12, 45, 7, 89, 34) AS max_num FROM dual;

SELECT LEAST(12, 45, 7, 89, 34) AS min_num FROM dual;
