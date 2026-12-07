---
title: "How Much Does a Wider GCN Help? Hidden Width on ogbn-arxiv"
subtitle: "Advanced Concepts in Machine Learning, Assignment 3: Graph Neural Networks"
author: "Thai Binh Nguyen, Ege Deniz"
lang: en-GB
---

# 1. Question

For our investigation we chose the capacity item from Tier 1 of the menu. We wanted to know how much test accuracy we gain on ogbn-arxiv by making the hidden layers of the GCN wider, and what this costs in number of parameters and training time.

# 2. Hypothesis

We expected the accuracy to go up with the width, but to level off. The GCN has three layers, so every node only receives information from its three-hop neighbourhood, and this does not change when we add more channels. Wider layers can only describe the same information in more detail, so at some point extra channels should not help much anymore. We predicted that:

- width 256 would have a higher mean test accuracy than width 32, and
- width 128 would be within 0.50 percentage points (pp) of width 256.

We count a smaller gap than this as negligible, because the test accuracy of the guided width-256 run already moved between 70.21% and 70.85% during its last ten epochs.

# 3. Method

We used the GCN from Question 5 (three `GCNConv` layers with batch normalisation, ReLU and dropout 0.5) and only changed the hidden width: 32, 64, 128 and 256. Each width was trained with the same three seeds (0, 1 and 2), so 12 runs in total. Everything else was kept the same as in Question 5: the official ogbn-arxiv split, the undirected graph, Adam with a learning rate of 0.01 and 100 full-batch epochs. Width 256 is the guided model from Question 5, so this is our baseline.

All runs used the `run_node_experiment` function from the notebook. After every epoch it checks the validation accuracy and keeps the model with the best one, and we report the test accuracy of that model, so the test set is never used to pick anything. The training time was measured on an RTX 5060 laptop GPU and also includes the evaluation on all three splits after every epoch.

# 4. Results

| Width | Parameters | Validation acc. (%) | Test acc. (%) | Training time (s) |
|:--|--:|--:|--:|--:|
| 32 | 6,632 | 68.25 | 67.58 ± 0.03 | 8.6 |
| 64 | 15,272 | 70.38 | 69.22 ± 0.08 | 9.7 |
| 128 | 38,696 | 71.45 | 70.58 ± 0.11 | 12.2 |
| 256 (baseline) | 110,120 | 71.85 | 70.82 ± 0.19 | 17.9 |

: Table 1: Results per width, averaged over three seeds (± is the standard deviation of the test accuracy). Training time on an RTX 5060 laptop GPU.

Table 1 shows that a wider network always gave a higher test accuracy, but every doubling helped less than the one before: +1.64 pp from 32 to 64, +1.36 pp from 64 to 128 and only +0.24 pp from 128 to 256. The number of parameters went from 6,632 to 110,120 (16.6 times more), while the training time only went from 8.6 to 17.9 seconds (2.1 times longer). The three seeds gave very similar results, with standard deviations between 0.03 and 0.19 pp.

![Figure 1: Mean test accuracy against the number of parameters (log scale). The bars show ± 1 standard deviation over the three seeds.](fig_accuracy_vs_params.svg){width=62%}

In Figure 1 the curve clearly flattens after width 128, while the last doubling still multiplies the parameters by 2.8.

# 5. Interpretation

Both parts of our hypothesis were confirmed. Width 256 was 3.24 pp better than width 32, and width 128 was only 0.24 pp below width 256, while using 35% of the parameters and training in 12.2 instead of 17.9 seconds.

**Why the accuracy levels off.** We think the main reason is the receptive field. With three GCN layers, a node only gets information from its three-hop neighbourhood, no matter how wide the layers are. With 32 channels the network probably cannot combine the 128 input features and the messages from the neighbours well enough, but at 128 channels it seems to already use most of what this neighbourhood contains, so adding more channels gives little extra. In lecture 4.2, richer layers were given as one way to make a shallow GNN more expressive. Wider layers are the simplest form of this, and our results show that this has a limit when the depth and the graph stay the same. We did not test this directly, though; comparing the training accuracy between widths would show whether the narrow networks underfit.

**The cost.** The number of parameters grows roughly with the square of the width, because the middle layer has a width × width weight matrix (in total w² + 174w + 40 parameters for width w). We did not expect that the training time would grow so much more slowly: 16.6 times more parameters only made training 2.1 times longer. All widths do message passing over the same 169,343 nodes and their edges and evaluate all three splits after every epoch, and on a GPU this shared work probably takes most of the time at these sizes. So on this graph the parameter count makes a wider model look more expensive to train than it is, but most of the accuracy gain is already there at width 128.

**Limitations.** The difference between 128 and 256 is small compared to the differences between seeds. Comparing the same seeds, the gap was between 0.06 and 0.56 pp, so for one of the three seeds it was larger than our limit of 0.50 pp, even though the mean gap was within it. We also only used one graph, one learning rate and 100 epochs. Wider networks might gain more if they were tuned separately or trained for longer.

**Conclusion.** For a three-layer GCN on ogbn-arxiv, width 128 gives almost the same accuracy as width 256 with around a third of the parameters, and the remaining 0.24 pp is too small to separate from the variation between seeds with only three seeds. Our main takeaway is that making a GNN wider helps up to a point, but with a fixed number of layers the receptive field limits what extra width can add. To check whether the plateau comes from the receptive field or from the training budget, we would use more seeds, record the training accuracy and repeat the sweep on a second graph.

<div class="refs">
**References.** ACML (2026), Lab - GNN (Assignment 3) and lecture 4.2, Graph Neural Networks, Maastricht University. Kipf and Welling (2017), Semi-Supervised Classification with Graph Convolutional Networks, ICLR. Hu et al. (2020), Open Graph Benchmark, NeurIPS. Code and all numbers: lab3_f.ipynb.
</div>
