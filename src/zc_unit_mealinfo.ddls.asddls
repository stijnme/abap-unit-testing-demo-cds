@AbapCatalog.sqlViewName: 'ZC_MINFO'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS View with meal information'
define view ZC_UNIT_MealInfo as
select from smeal as m
left outer join smealt as mt
on mt.carrid = m.carrid
and mt.mealnumber = m.mealnumber
{
  m.carrid,
  m.mealnumber,
  m.mealtype,
  mt.sprache,
  mt.text
}
