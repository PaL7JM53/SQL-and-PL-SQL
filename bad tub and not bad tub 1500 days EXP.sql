-- for BI reports


SELECT
  -- T003031."CASING_PRESS" ,
 --  T003031."CMPL_NUM",
  -- T003031."DAILY_RDG_DATE" ,
  --T003031."GROSS_GAS_MCF" ,
 --  T003031."TUBING_PRESS" ,
   T000040."WELL_NUM" 
--   ,TubYest.TUBING_PRESS
--  ,Tub2Day.TUBING_PRESS
--,  Tub3Day.TUBING_PRESS
--, T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T000040" ,
--   "PDB"."T003031" ,
  
  -------------------------------------------------------------------------------
  (SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1503
and daily_rdg_date <  sysdate - 1502) Tub1503Day,

(SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1502
and daily_rdg_date <  sysdate - 1501) Tub1502Day,

(SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1501
and daily_rdg_date <  sysdate - 1500) Tub1501Day,

  
(SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1303
and daily_rdg_date <  sysdate - 1302) Tub1303Day,

(SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1302
and daily_rdg_date <  sysdate - 1301) Tub1302Day,

(SELECT
--   T003031."CASING_PRESS" ,
   T003031."CMPL_NUM",
   T003031."DAILY_RDG_DATE" ,
 --  T003031."GROSS_GAS_MCF" ,
   T003031."TUBING_PRESS" ,
   T003031."WELL_NUM" 
  -- T000040."CMPL_NAME" 

   
   FROM
   "PDB"."T003031" ,
   "PDB"."T000040" 
   
   where 
   T003031."WELL_NUM"= T000040.WELL_NUM
 and  T000040.CMPL_NUM = T003031.CMPL_NUM
     AND prod_area_name = 'OZONA'
and T003031."GROSS_GAS_MCF" >0
and daily_rdg_date > sysdate - 1301
and daily_rdg_date < sysdate - 1300) Tub1301

------------------------------------------------------------------------------------

   where 
--   T003031."WELL_NUM"= T000040.WELL_NUM
 --and  T000040.CMPL_NUM = T003031.CMPL_NUM
 
   T000040."WELL_NUM"= Tub1301.WELL_NUM
 and  T000040.CMPL_NUM = Tub1301.CMPL_NUM

 and  T000040."WELL_NUM"= Tub1302Day.WELL_NUM
 and  T000040.CMPL_NUM = Tub1302Day.CMPL_NUM
 
  and  T000040."WELL_NUM"= Tub1303Day.WELL_NUM
 and  T000040.CMPL_NUM = Tub1303Day.CMPL_NUM

and  T000040."WELL_NUM"= Tub1501Day.WELL_NUM
 and  T000040.CMPL_NUM = Tub1501Day.CMPL_NUM
 
  and  T000040."WELL_NUM"= Tub1502Day.WELL_NUM
 and  T000040.CMPL_NUM = Tub1502Day.CMPL_NUM

  and  T000040."WELL_NUM"= Tub1503Day.WELL_NUM
 and  T000040.CMPL_NUM = Tub1503Day.CMPL_NUM
 
 and Tub1302Day.TUBING_PRESS =Tub1301.TUBING_PRESS
 and Tub1302Day.TUBING_PRESS = Tub1303Day.TUBING_PRESS

 and Tub1501Day.TUBING_PRESS <>Tub1502Day.TUBING_PRESS
 and Tub1502Day.TUBING_PRESS <> Tub1503Day.TUBING_PRESS
 
     AND prod_area_name = 'OZONA'
--and T003031."GROSS_GAS_MCF" >0

--and T003031.daily_rdg_date > sysdate - 1

--and  T003031."WELL_NUM"= '44809'

group by T000040.WELL_NUM
 --  ,TubYest.TUBING_PRESS
--   ,Tub2Day.TUBING_PRESS
--,  Tub3Day.TUBING_PRESS
