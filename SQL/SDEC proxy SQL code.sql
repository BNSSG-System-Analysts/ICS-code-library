-- the following SQL code is for an SDEC proxy flag based on the definition from NHS England.  
--TFC's provided by NHSE
--(Length of stay is less than 24 hours or 0 los when either date is null) 
--(21 is emergency admissions from ED, 2B is transfers from ED)


CASE
WHEN  a.[Treatment Function Code] in ('100','180','300','326','420','430')	 

AND (
			(DATEDIFF(hour,a.[Spell_Start Date Time],a.[Spell END Date Time]) <24)
OR (a.[Spell_Start Date Time] IS NULL and LOS = 0)
OR (a.[Spell END Date Time] IS NULL and LOS = 0)
			)																
AND
AND a.[Admission Method Code] in ('21','2A')								
THEN 'Yes' else 'No'
END as 'SDEC Proxy'
from [Analyst_SQL_Area].[dbo].[tbl_BNSSG_Datasets_NEL_SPELLS_Standard_Script] a
 