@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'User Development Details'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_UserDevelopmentDetails
  as select from zoa_t_exc_upl_c
  association to parent ZI_UserDetails as _User on  $projection.EmpId = _User.EmpId
                                                and $projection.DevId = _User.DevId
{
  key emp_id      as EmpId,
  key dev_id      as DevId,
  key serial_no   as SerialNo,
      object_type as ObjectType,
      object_name as ObjectName,
      _User
}
