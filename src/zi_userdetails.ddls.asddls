@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'user details'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_UserDetails
  as select from zoa_t_exc_upl
  composition [0..*] of ZI_UserDevelopmentDetails as _DevelopmentDetails
{
  key emp_id                as EmpId,
  key dev_id                as DevId,
      dev_description       as DevDescription,
      attachment            as Attachment,
      mimetype              as Mimetype,
      filename              as Filename,
      file_status           as FileStatus,
      template_status       as TemplateStatus,
      
      case file_status
          when 'File Selected' then 2
          when 'Excel Uploaded' then 3
          when 'File not Selected' then 1
          else 0
      end                   as Criticality,
      
      case template_status
          when 'Present' then 3
          when 'Absent'  then 1
          else 0
      end                   as TemplateCrticality,
      @Semantics.user.createdBy: true
      local_created_by      as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at      as LocalCreatedAt,
      @Semantics.user.lastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      _DevelopmentDetails
}
