"""Write report/ACML_A3_Report_fallback.md from the main report: only the per-seed Limitations sentence changes."""
src = open("report/ACML_A3_Report.md").read()
old = ("**Limitations.** The difference between 128 and 256 is small compared to the differences between seeds. "
       "Comparing the same seeds, the gap was between 0.06 and 0.56 pp, so for one of the three seeds it was larger "
       "than our limit of 0.50 pp, even though the mean gap was within it.")
new = ("**Limitations.** The difference between 128 and 256 (0.24 pp) is about as large as the standard deviation "
       "between seeds at these widths (0.11 and 0.19 pp), so with only three seeds we cannot clearly say that 256 "
       "is better than 128.")
assert src.count(old) == 1
open("report/ACML_A3_Report_fallback.md", "w").write(src.replace(old, new))
print("fallback written")
