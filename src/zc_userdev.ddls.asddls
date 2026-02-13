@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'User dev'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_UserDev 
    as projection on ZI_UserDevelopmentDetails
{
    key EmpId,
    key DevId,
    key SerialNo,
    ObjectType,
    ObjectName,
    /* Associations */
    _User : redirected to parent ZC_UserDetails
}
