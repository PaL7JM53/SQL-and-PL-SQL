--view for BI reporting

-- Unable to render VIEW DDL for object PDB.IPSO_ENTITIES_ALL_V with DBMS_METADATA attempting internal generator.
CREATE VIEW PDB.IPSO_ENTITIES_ALL_V AS SELECT DISTINCT ROWNUM                   AS ROW_ID,
                    E."BUSINESSUNIT_ID",
                    E."BUSINESSUNIT_NAME",
                    E."FACILITY_ID",
                    TRIM (E."FACILITY_NAME") FACILITY_NAME,
                    TRIM (E."ROUTE_ID")      ROUTE_ID,
                    TRIM (E."ROUTE_NAME")    ROUTE_NAME,
                    E."BUDGET_IDS",
                    E."ENTITY_TYPE",
                    E."ENTITY_SUB_TYPE",
                    E."SEPARATOR_ID",
                    E."SEPARATOR_NAME",
                    E."FLOWLINE_ID",
                    E."FLOWLINE_NAME",
                    E."ID",
                    E."NAME",
                    E."SHORT_NAME",
                    TRIM (E."GROUP_NAME")    GROUP_NAME,
                    E."FLUIDTYPE",
                    E."IS_ACTIVE",
                    E."FIRST_OIL_DATE"
      FROM (SELECT entity.BUSINESSUNIT_ID,
                   entity.BUSINESSUNIT_NAME,
                   entity.FACILITY_ID,
                   entity.FACILITY_NAME,
                   entity.ROUTE_ID,
                   entity.ROUTE_NAME,
                   entity.BUDGET_IDS,
                   entity.ENTITY_TYPE,
                   entity.ENTITY_SUB_TYPE,
                   flowline.sep_equip_id            AS SEPARATOR_ID,
                   flowline.sep_name                AS SEPARATOR_NAME,
                   TO_NUMBER (flowline.FL_equip_ID) AS FLOWLINE_ID,
                   flowline.fl_name                 AS FLOWLINE_NAME,
                   TO_CHAR (entity.ID)              AS ID,
                   entity.NAME,
                   entity.SHORT_NAME,
                   (   'IPSO.'
                    || REGEXP_REPLACE (LOWER (entity.BUSINESSUNIT_NAME),
                                       '[[:space:]]+',
                                       '')
                    || '.'
                    || REGEXP_REPLACE (LOWER (entity.FACILITY_NAME),
                                       '[[:space:]]+',
                                       '')
                    || '.'
                    || entity.ROUTE_ID)
                       AS GROUP_NAME,
                   entity.FLUIDTYPE,
                   entity.IS_ACTIVE,
                   entity.FIRST_OIL_DATE
              FROM (SELECT ROW_NUMBER ()
                           OVER (
                               PARTITION BY WELLNUM
                               ORDER BY
                                   IS_ACTIVE DESC,
                                   WELL_TYPE_CODE ASC,
                                   SRT_STAT_EFF_DATE DESC)
                                   AS SEQ_NO,
                           BU_CODE           AS BUSINESSUNIT_ID,
                           BU_NAME           AS BUSINESSUNIT_NAME,
                           FMN_AREA_CD       AS FACILITY_ID,
                           FMN_NAME          AS FACILITY_NAME,
                           ROUTE_CODE        AS ROUTE_ID,
                           ROUTE_NAME        AS ROUTE_NAME,
                           BUDGETING_AREA_ID AS BUDGET_IDS,
                           WELLNUM           AS ID,
                           WELL_NAME         AS NAME,
                           WELL_SHORT_NAME   AS SHORT_NAME,
                           'Well'            AS ENTITY_TYPE,
                           WELLTYPE          AS ENTITY_SUB_TYPE,
                           FLUIDTYPE,
                           IS_ACTIVE,
                           FIRST_OIL_DATE
                      FROM IPSO_WELL_HEADER_ALL_BASE_V) entity
                   LEFT JOIN IPSO_CMPL_EQUIP_XREF_V flowline
                       ON entity.ID = flowline.WELL_NUM
             WHERE entity.SEQ_NO = 1
            --WHERE flowline.fl_equip_id IS NOT NULL
            UNION
            SELECT entity.BUSINESSUNIT_ID,
                   entity.BUSINESSUNIT_NAME,
                   entity.FACILITY_ID,
                   entity.FACILITY_NAME,
                   entity.ROUTE_ID,
                   entity.ROUTE_NAME,
                   entity.BUDGET_IDS,
                   entity.ENTITY_TYPE,
                   entity.ENTITY_SUB_TYPE,
                   flowline.sep_equip_id            AS SEPARATOR_ID,
                   flowline.sep_name                AS SEPARATOR_NAME,
                   TO_NUMBER (flowline.FL_equip_ID) AS FLOWLINE_ID,
                   flowline.fl_name                 AS FLOWLINE_NAME,
                   TO_CHAR (entity.ID)              AS ID,
                   entity.NAME,
                   entity.SHORT_NAME,
                   (   'IPSO.'
                    || REGEXP_REPLACE (LOWER (entity.BUSINESSUNIT_NAME),
                                       '[[:space:]]+',
                                       '')
                    || '.'
                    || REGEXP_REPLACE (LOWER (entity.FACILITY_NAME),
                                       '[[:space:]]+',
                                       '')
                    || '.'
                    || entity.ROUTE_ID)
                       AS GROUP_NAME,
                   entity.FLUIDTYPE,
                   entity.IS_ACTIVE,
                   entity.FIRST_OIL_DATE
              FROM (  SELECT BU_CODE                      AS BUSINESSUNIT_ID,
                             BU_NAME                      AS BUSINESSUNIT_NAME,
                             FMN_AREA_CD                  AS FACILITY_ID,
                             FMN_NAME                     AS FACILITY_NAME,
                             ROUTE_CODE                   AS ROUTE_ID,
                             ROUTE_NAME                   AS ROUTE_NAME,
                             BUDGETING_AREA_ID            AS BUDGET_IDS,
                             RESERVOIR_NUM                AS ID,
                             RESERVOIR_NAME               AS NAME,
                             RESERVOIR_NAME               AS SHORT_NAME,
                             'Reservoir'                  AS ENTITY_TYPE,
                             WELLTYPE                     AS ENTITY_SUB_TYPE,
                             FLUIDTYPE,
                             IS_ACTIVE,
                             MIN (TO_DATE (FIRST_OIL_DATE)) AS FIRST_OIL_DATE
                        FROM IPSO_WELL_HEADER_ALL_BASE_V
                    GROUP BY BU_CODE,
                             BU_NAME,
                             FMN_AREA_CD,
                             FMN_NAME,
                             ROUTE_CODE,
                             ROUTE_NAME,
                             BUDGETING_AREA_ID,
                             RESERVOIR_NUM,
                             RESERVOIR_NAME,
                             RESERVOIR_NAME,
                             WELLTYPE,
                             FLUIDTYPE,
                             IS_ACTIVE) entity
                   LEFT JOIN IPSO_CMPL_EQUIP_XREF_V flowline
                       ON     entity.ID = flowline.RES_NO
                          AND entity.ROUTE_ID = flowline.ROUTE_ID
            UNION
            SELECT DISTINCT
                   entity.bu_code                AS BUSINESSUNIT_ID,
                   REGEXP_SUBSTR (TRIM (entity.PROD_MGR_NAME),
                                  '[^ ]+',
                                  1,
                                  1)
                       AS BUSINESSUNIT_NAME,
                   flowline.fmn_area_cd          AS FACILITY_ID,
                   TRIM (entity.fmn_name)        AS FACILITY_NAME,
                   TRIM (flowline.fmn_area_cd || flowline.pms_pmpr_cd)
                       AS ROUTE_ID,
                   TRIM (
                       CASE
                           WHEN entity.bu_code = '75'
                           THEN
                               SUBSTR (entity.field_name,
                                       INSTR (entity.field_name, ' ') + 1)
                           ELSE
                               SUBSTR (entity.ROUTE_DESC,
                                       INSTR (entity.ROUTE_DESC, ' ') + 1)
                       END)
                       AS ROUTE_NAME,
                   ''                            AS BUDGET_IDS,
                   'Flowline'                    AS ENTITY_TYPE,
                   ''                            AS ENTITY_SUB_TYPE,
                   ''                            AS SEPARATOR_ID,
                   ''                            AS SEPARATOR_NAME,
                   TO_NUMBER (flowline.EQUIP_ID) AS FLOWLINE_ID,
                   flowline.equip_name           AS FLOWLINE_NAME,
                   TO_CHAR (flowline.EQUIP_ID)   AS ID,
                   flowline.EQUIP_NAME           AS NAME,
                   flowline.EQUIP_NAME           AS SHORT_NAME,
                   (   'IPSO.'
                    || REGEXP_REPLACE (
                           LOWER (REGEXP_SUBSTR (TRIM (entity.PROD_MGR_NAME),
                                                 '[^ ]+',
                                                 1,
                                                 1)),
                           '[[:space:]]+',
                           '')
                    || '.'
                    || REGEXP_REPLACE (LOWER (entity.fmn_name),
                                       '[[:space:]]+',
                                       '')
                    || '.'
                    || entity.fmn_area_cd
                    || entity.pms_pmpr_cd)
                       AS GROUP_NAME,
                   'OIL'                         AS FLUIDTYPE,
                   0                             AS IS_ACTIVE,
                   SYSDATE                       AS FIRST_OIL_DATE
              FROM T003009  flowline
                   INNER JOIN T000040 entity
                       ON flowline.FMN_AREA_CD || flowline.PMS_PMPR_CD =
                              entity.FMN_AREA_CD || entity.PMS_PMPR_CD
             WHERE     flowline.equip_type = 'FL'
                   AND flowline.term_date = '22-FEB-2222') E
