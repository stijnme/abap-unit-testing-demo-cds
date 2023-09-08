"!@testing ZC_UNIT_MEALINFO
CLASS ltc_zc_unit_mealinfo DEFINITION
FINAL
FOR TESTING
DURATION SHORT
RISK LEVEL HARMLESS.
  PRIVATE SECTION.

    CLASS-DATA:
      environment TYPE REF TO if_cds_test_environment.

    CLASS-METHODS:
      "! In CLASS_SETUP, corresponding doubles and clone(s) for the CDS view under test and its dependencies are created.
      class_setup RAISING cx_static_check,
      "! In CLASS_TEARDOWN, Generated database entities (doubles & clones) should be deleted at the end of test class execution.
      class_teardown.

    DATA:
      act_results TYPE STANDARD TABLE OF zc_unit_mealinfo WITH EMPTY KEY,
      exp_results TYPE STANDARD TABLE OF zc_unit_mealinfo WITH EMPTY KEY,
      lt_smeal    TYPE STANDARD TABLE OF smeal WITH EMPTY KEY,
      lt_smealt   TYPE STANDARD TABLE OF smealt WITH EMPTY KEY.

    METHODS:
      "! SETUP method creates a common start state for each test method,
      "! clear_doubles clears the test data for all the doubles used in the test method before each test method execution.
      setup RAISING cx_static_check,
      prepare_testdata_set,
      "!  In this method test data is inserted into the generated double(s) and the test is executed and
      "!  the results should be asserted with the actuals.
      get_dutch_translations FOR TESTING RAISING cx_static_check.

ENDCLASS.


CLASS ltc_zc_unit_mealinfo IMPLEMENTATION.

  METHOD class_setup.
    environment = cl_cds_test_environment=>create( i_for_entity = 'ZC_UNIT_MEALINFO' ).
  ENDMETHOD.

  METHOD setup.
    environment->clear_doubles( ).
  ENDMETHOD.

  METHOD class_teardown.
    environment->destroy( ).
  ENDMETHOD.

  METHOD get_dutch_translations.
    prepare_testdata_set( ).

    SELECT * FROM zc_unit_mealinfo
"     WHERE carrid = 'SME' and mealnumber = '1' and sprache = 'N'
    INTO TABLE @act_results.

    exp_results = VALUE #( ( carrid = 'SME' mealnumber = '1' sprache = 'NL' text = 'Humus' ) ).
    cl_abap_unit_assert=>assert_equals(
      act = lines( act_results )
      exp = lines( exp_results ) ).
    "cl_abap_unit_assert=>fail( msg = 'Place your assertions here' ).
  ENDMETHOD.

  METHOD prepare_testdata_set.

    "Prepare test data for 'smeal'
    lt_smeal = VALUE #(
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '1'
        mealtype = 'VE'
      )
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '2'
        mealtype = 'FI'
      )
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '3'
        mealtype = 'FL'
      ) ).
    environment->insert_test_data( i_data =  lt_smeal ).

    "Prepare test data for 'smealt'
    lt_smealt = VALUE #(
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '1'
        sprache = 'NL'
        text = 'Humus'
      )
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '2'
        sprache = 'NL'
        text = 'Zalm'
      )
      (
        mandant = '100'
        carrid = 'SME'
        mealnumber = '3'
        sprache = 'NL'
        text = 'Hamburger'
      ) ).
    environment->insert_test_data( i_data =  lt_smealt ).

  ENDMETHOD.

ENDCLASS.
