-- usa.fec_pac_to_cand_current (PAS2 file): committee -> candidate money.
--
-- Unlike the OTH file there is no directionality problem here: every TRANSACTION_TP in
-- this table is a disbursement, so CMTE_ID is always the payer. No 15J memo rows either,
-- so every row in the data window is extracted.
--
-- ID semantics differ from the OTH file and from each other by transaction type:
--   24K, 24Z       OTHER_ID = the candidate's AUTHORIZED COMMITTEE (C...)
--   24A/C/E/F/N    OTHER_ID = the CANDIDATE (H.../S.../P...)
-- CAND_ID is the candidate in every case, and is the field to attribute against.
select
    "CMTE_ID",
    "AMNDT_IND",
    "RPT_TP",
    "TRANSACTION_PGI",
    "TRANSACTION_TP",
    "ENTITY_TP",
    "NAME",
    "TRANSACTION_DT",
    "TRANSACTION_AMT",
    "OTHER_ID",
    "CAND_ID",
    "TRAN_ID",
    "FILE_NUM",
    "MEMO_CD",
    "SUB_ID",
    cycle
from usa.fec_pac_to_cand_current
-- TRANSACTION_DT is MMDDYYYY text, so compare it as YYYYMMDD. The window comes from
-- config.QUARTER_START / QUARTER_END. Rows with a missing or malformed date are kept so
-- the coverage ledger reports them.
where (coalesce("TRANSACTION_DT", '') !~ '^[0-9]{8}$'
       or right("TRANSACTION_DT", 4) || left("TRANSACTION_DT", 4) between '{window_start}' and '{window_end}')
