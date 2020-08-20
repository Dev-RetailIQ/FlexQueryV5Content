select * from Layouts

where
  Source_UID = :CurrentSourceUID
and
  AppID = :CurrentAppID

and LayoutTypeID =2

and (Owner ='' or Owner = :CurrentOwner)
