# Open items

## Enhanced crosswalk: LLM newsletter can disagree with its industry

`run_enrich.py` maps a committee straight to a newsletter, industry and sector, and chooses each one separately (no catcode). In 11 usable rows, the newsletter is not one that CRP gives that industry. Examples:

- Coinbase PAC: Crypto → ICT & Cybersecurity (CRP: Finance & Insurance)
- BOWL PAC: Marijuana → Hospitality & Retail (CRP: Agri-Food)

Options:

- **A (recommended).** The LLM chooses a CRP catcode. Industry, sector, newsletter and `catname` come from that catcode's row. Needs a full `run_enrich.py` run (96 requests), a new upload, and a new column (for example `inferred_catcode`), because the table's CHECK constraint does not allow both `catcode` and `cmte_id` in one row.
- **B (no API calls).** Mark rows with a disagreement as `low`, so the confidence rule removes them. This removes rows and does not fix them.
- **C (do with A or B).** Add the ~60 catcodes that committees carry but `usa.crp_l_crosswalk` does not have. Then those committees use the CRP path and do not go to the LLM.

The CRP crosswalk is correct, so where the LLM disagrees with it, CRP is right. This supports A.

## Related

- `catname` in LLM rows holds the committee name, not a category name.
- The docstring in `run_enrich.py:2` says the LLM guesses a catcode. It does not.
