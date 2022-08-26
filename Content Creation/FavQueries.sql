Select 
 
  ViewTypes.ViewType_ID,
  ViewType, 
  ViewType_Image,
   GroupSettings,
  Group_UID,
  Group_Id,
  Case Group_Name
    when null then ' *Ungrouped*'
    else Group_Name
  end as GroupName,
  Group_Owner,
  UseGroupSettings,
  UseQuerySettings, 
  Case Published
   when null then False
   else Published 
  end as  ViewPublished,  
 Owner,  
  MyFlexQuery.View_UID,
  MyFlexQuery.View_UID as V_UID,
  MyFlexQuery.MyFlexquery_Id,
  Active,
  Query_Id,
  
  Name,
   Layout,
  Class,
  SubClass,
  Description,
  Sec_Level,
  Pivot,
  Graph,
  PreFilter,
  Before,
  After,
  

  ShowQuery,
  Viewer,
  Tag,
  ExpandPivot,
  OpenAfterExport,
  App,
  Source,
  Filter,
  Connection_Row_ID,
  ShowFilter,
  Settings,
  LastModified,
  
  QuerySettings,
  Info,
  DisplayMode,
  UseGroupAutoDateDefaults,
  AutoDate,
  AutoX,
  AutoY,
  AutoStartDate,
  AutoEndDate,
  LastRun,
  UsesDateRange,
  UsesEndDate,
  Source_UID,
 ShowSelectedColumns,
SelectedColumns,
Prefilter_Text

from
(
select   
   App,
  GroupSettings,
  Group_Id,
  Group_Name,
  UseGroupSettings,
  UseQuerySettings, 
  Case Published
   when null then False
   else Published 
  end as  ViewPublished,  
 
 
  MyFlexquery_Id,
  MyFlexQuery.View_UID,
  Active,
  Query_Id,
  ViewType_Id,
  Name,
  LastRun,
  Layout,
  Class,
  SubClass,
  Description,
  Sec_Level,
  Pivot,
  Graph,
  PreFilter,
  Before,
  After,
  MyFlexQuery.Owner,
  Group_Owner,
  ShowQuery,
  Viewer,
  Tag,
  ExpandPivot,
  OpenAfterExport,
  Source,
  Filter,
  Connection_Row_ID,
  ShowFilter,
  Settings,
  LastModified,

 ShowSelectedColumns,
SelectedColumns,
Prefilter_Text,

  
  QuerySettings,
  Info,
  DisplayMode,
  UseGroupAutoDateDefaults,
  case UseGroupAutoDateDefaults
     When True then 
       case  
          when GrpDetails.DynamicDate=null then MyFlexQuery.DynamicDate
          else GrpDetails.DynamicDate
       end
     else MyFlexQuery.DynamicDate
  end as AutoDate,
  case UseGroupAutoDateDefaults
     When True then 
       case
         when GrpDetails.DynamicDate= null then MyFlexQuery.X
         else GrpDetails.X
       end 
     else MyFlexQuery.X
  end as AutoX,
  case UseGroupAutoDateDefaults
     When True then 
       case 
         when GrpDetails.DynamicDate = null then MyFlexQuery.Y
         else GrpDetails.Y
       end
     else MyFlexQuery.Y
  end as AutoY,
case UseGroupAutoDateDefaults
     When True then 
       case 
         when GrpDetails.DynamicDate= null then MyFlexQuery.StartDate
         else GrpDetails.StartDate
        end
     else MyFlexQuery.StartDate
  end as AutoStartDate,
case UseGroupAutoDateDefaults
     When True then 
       case 
         when  GrpDetails.DynamicDate= null then MyFlexQuery.EndDate 
         else GrpDetails.EndDate
       end
     else MyFlexQuery.EndDate
  end as AutoEndDate


from 
 (select
Group_Name,
 GroupSettings,
Group_Owner,
 MyFlexQuery_ID,
 GroupQuerySettings.View_UID,
 UseGroupSettings,
 UseQuerySettings,
 DynamicDate, 
 X,
 Y,
 StartDate,
 EndDate
from
  GroupQuerySettings
right join
  Groups
on Groups.Group_UID=GroupQuerySettings.Group_UID

where (Group_Owner = '' or Group_Owner='DEVELOPMENT2\JEFF')

) GrpDetails
 right join 
  MyFlexQuery

on GrpDetails.View_UID = MyFlexQuery.View_UID


 )qList

left Join 
  ViewTypes

on qList.ViewType_ID = ViewTypes.ViewType_ID

where 
    (Active = True or Active <>  :IsActive)




and (Owner = '' or Owner='DEVELOPMENT2\JEFF')




