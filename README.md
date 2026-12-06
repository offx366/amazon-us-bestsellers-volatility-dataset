# Amazon US Best Sellers Price Volatility & Category Churn Dataset (Nov–Dec 2026)

An open empirical dataset measuring 30-day storefront price volatility and Top-100 list turnover across **197 qualified Amazon US Best Sellers categories** and **22 departments** from **2026-11-07 through 2026-12-06** (covering the US Black Friday and Cyber Monday cycle).

All files in this repository are released under **CC BY 4.0** with no login, API key, or paywall required.

## Key Summary Statistics (2026-11-07 to 2026-12-06)

- **Archive scope:** 200 enabled US Best Sellers lists, 10,324 complete daily snapshots, and 47,115 distinct ASINs observed since 2026-09-28.
- **Qualified 30-day cohort:** 197 US Best Sellers lists with >=25 complete daily snapshots in the 30-day window; **19,088 priced ASINs** observed on >=10 distinct calendar days with positive USD prices.
- **Double-digit price swings:** **64.9%** of qualified Best Sellers ASINs swung >=10% between their 30-day minimum and maximum observed price (`(max_price - min_price) / min_price >= 0.10`), with a **17.7%** median spread.
- **Most price-volatile departments:** `home-garden` (76.1%, median 21.4%), `electronics` (73.0%, median 21.2%), `fashion` (72.7%, median 23.5%), `beauty` (71.7%, median 25.0%), `toys-and-games` (70.1%, median 25.0%).
- **Least price-volatile department:** `pet-supplies` (40.4% with >=10% swing; median spread 0.2%).
- **Highest 30-day list churn:** `fashion` averaged **374.6** unique ASINs per 100-slot list (274.6% turnover above 100 slots); single highest-churn subcategory was `musical-instruments / Bass Guitars` (567 unique ASINs).
- **Most stable lists:** `grocery` averaged **161.6** unique ASINs per 100-slot list (61.6% turnover); single most stable subcategory was `appliances / Appliance Warranties` (70 unique ASINs).

## Files & Data Dictionary

### 1. `data/department_22_volatility_churn_nov_dec_2026.csv` (22 rows)
Department-level aggregates across all 22 Amazon US departments.

| Column | Type | Description |
|---|---|---|
| `department` | string | Amazon US department slug (`home-garden`, `electronics`, `fashion`, etc.) |
| `lists` | int | Number of qualified Best Sellers lists in the department |
| `avg_unique_asins_30d` | float | Mean count of distinct ASINs appearing in each 100-slot list over the 30-day window |
| `churn_ratio_pct` | float | Mean turnover above 100 slots: `avg_unique_asins_30d - 100` expressed in percentage points |
| `priced_asins` | int | Distinct ASINs observed on >=10 days with valid positive prices (`price > 0`) |
| `pct_with_10pct_price_swing` | float | Share (%) of `priced_asins` with `(max_price - min_price) / min_price >= 0.10` |
| `median_price_swing_pct` | float | Median 30-day percentage price spread across `priced_asins` |

### 2. `data/category_197_volatility_churn_nov_dec_2026.csv` (197 rows)
Category-level turnover and price volatility across every qualified Best Sellers list.

| Column | Type | Description |
|---|---|---|
| `category_id` | string | Stable identifier (`www.amazon.com:<department>:<browse_node>`) |
| `department` | string | Parent Amazon US department slug |
| `browse_node` | string | Amazon numeric Browse Node ID (empty for root department list) |
| `category_name` | string | Human-readable category name on Amazon.com |
| `complete_days` | int | Number of complete daily snapshots observed in `2026-11-07`..`2026-12-06` (25–30) |
| `unique_asins_30d` | int | Distinct ASINs appearing at ranks #1–#100 during the 30-day window |
| `churn_above_100` | int | `unique_asins_30d - 100` (negative if list carried <100 distinct items over 30 days) |
| `priced_asins_ge10d` | int | Distinct ASINs in this list observed >=10 days with positive USD prices |
| `pct_with_10pct_price_swing` | float | Share (%) of list's `priced_asins_ge10d` swinging >=10% in price |
| `median_price_swing_pct` | float | Median 30-day percentage price spread for this list |

### 3. `data/summary.json` & `query.sql`
- `data/summary.json` — Machine-readable summary metadata, totals, top-10 highest churn lists, and top-10 most stable lists.
- `query.sql` — Exact SQLite SQL query used to filter complete snapshots, qualify lists, and compute volatility and turnover metrics.

## Methodology & Stated Limitations

1. **Observational US Storefront Data:** Daily snapshots capture public US Amazon.com Best Sellers Top-100 pages (`status = 'complete'`). No authenticated seller data or transaction records are used.
2. **Seasonal Window (BFCM):** `2026-11-07` through `2026-12-06` deliberately covers the US Black Friday and Cyber Monday retail wave. Off-peak price volatility in giftable categories will typically be lower than observed here, whereas the gap between discretionary categories and consumables reflects structural pricing behavior.
3. **Daily Resolution:** Because one primary complete snapshot is retained per category per UTC day, intraday Lightning Deals or short coupon flashes that open and close between snapshots are not observed. True intraday price volatility is therefore a lower bound.
4. **List Prices vs. Transaction Volume:** Price spreads measure observed storefront offer prices (`max_price` vs `min_price`), not checkout-weighted average selling price or unit volume.

## Companion Technical Report

Full visual analysis, charts, and methodology notes are published in the companion research note:
- [Amazon Price Volatility & Category Churn Study (Nov–Dec 2026)](https://parseshelf.com/research/amazon-price-volatility-and-brand-churn-dec-2026/)

## Citation

```bibtex
@misc{parseshelf2026volatility,
  author = {{ParseShelf Research}},
  title = {Amazon US Best Sellers Price Volatility and Category Churn Dataset (Nov--Dec 2026)},
  year = {2026},
  month = dec,
  url = {https://github.com/offx366/amazon-us-bestsellers-volatility-dataset}
}
```

## License

Creative Commons Attribution 4.0 International (CC BY 4.0). See [LICENSE](./LICENSE).
