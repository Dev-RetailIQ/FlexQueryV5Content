select * from Layouts

where
  Source_UID = :CurrentSourceUID
and
  AppID = :CurrentAppID

and LayoutTypeID =0

and (Owner ='' or Owner = :CurrentOwner)
