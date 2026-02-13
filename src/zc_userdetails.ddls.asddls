@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection vier for User Details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_UserDetails
  as projection on ZI_UserDetails
{
  key EmpId,
  key DevId,
      DevDescription,
      @Semantics.largeObject : {
          mimeType: 'Mimetype',
          fileName: 'Filename',
          acceptableMimeTypes: [ 'application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'],
          contentDispositionPreference: #ATTACHMENT
      }
      Attachment,
      @Semantics.mimeType: true
      Mimetype,
      Filename,
      FileStatus,
      Criticality,
      TemplateStatus,
      TemplateCrticality,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      /* Associations */
      _DevelopmentDetails : redirected to composition child ZC_UserDev
}
