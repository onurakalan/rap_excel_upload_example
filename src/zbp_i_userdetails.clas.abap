CLASS zbp_i_userdetails DEFINITION PUBLIC ABSTRACT FINAL FOR BEHAVIOR OF zi_userdetails.

  TYPES:
    BEGIN OF gty_t_exl_file,
      emp_id    TYPE string,
      dev_id    TYPE string,
      dev_desc  TYPE string,
      obj_type  TYPE string,
      obj_name  TYPE string,
      serial_no TYPE string,
    END OF gty_t_exl_file.
ENDCLASS.

CLASS zbp_i_userdetails IMPLEMENTATION.
ENDCLASS.
