# A3 video: Ege's half (2:15–4:30), matched to the new report

Binh's half (0:00–2:15) stays as in his script. Every number below is in the report and the notebook.

**2:15–2:50 · Results table**
Show the Results table in the PDF.
"This table averages three runs at each width. From 32 to 256, test accuracy rose from 67.58 to 70.82 percent, so 3.24 points. But each doubling helped less: 1.64 points, then 1.36, then only 0.24 from 128 to 256."

**2:50–3:28 · Figure 1 and the cost**
Point to the curve, then to the 128 and 256 rows for parameters and fit time.
"Here accuracy is plotted against the number of parameters. The curve flattens after width 128, while the last doubling multiplies the parameters by almost three. Width 128 used 38,696 parameters, 35 percent of the baseline, and trained in 12.2 seconds instead of 17.9. What surprised us is that from 32 to 256 the parameters grew 16.6 times, but training time only about doubled. Every width does message passing over the same graph and the same evaluation each epoch, and that shared work dominates the time on the GPU."

**3:28–4:02 · Why it flattens, and the limitation**
Point to "Why the curve flattens", then to "Limitations".
"Why does accuracy level off? With three layers, every node only sees its three-hop neighbourhood, whatever the width. More channels describe that same information in more detail, and by 128 there is little left to gain. One limitation: the gap between 128 and 256 is small next to the variation between seeds. Across matched seeds it ranged from 0.06 to 0.56 points, so one pair actually went over our half-point tolerance."

> If we submit the fallback report, say instead: "The gap of 0.24 points is about the size of the standard deviation between seeds, so three seeds can't clearly separate 128 from 256."

**4:02–4:30 · Conclusion**
Keep "Conclusion" on screen.
"So our answer is that for a three-layer GCN on arxiv, width 128 gives almost all the accuracy of 256 for about a third of the parameters. To check whether the plateau comes from the fixed receptive field or from the training budget, we would add seeds, log training accuracy and repeat the sweep on a second graph."
