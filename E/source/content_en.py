# -*- coding: utf-8 -*-
"""English report content. Numbers follow D/results/d_analysis.json and C/results/*.json."""

TITLE = ("Easy Random Mismatches, Hard Semantic Perturbations: "
         "Probing a Lightweight Aligner for Lean&#8211;Informal Theorem Pairs")

AUTHORS = ("Wenqi SU<super>1</super>"
           "<br/><super>1</super> HKUST(GZ) &nbsp;&middot;&nbsp; "
           "wsu053@connect.hkust-gz.edu.cn &nbsp;&middot;&nbsp; Student ID 50027395")

ABSTRACT = (
    "Formal-mathematics corpora pair natural-language problems with Lean&nbsp;4 statements and are "
    "increasingly used both as training data for autoformalizers and as retrieval corpora for theorem "
    "proving. Their pair quality is usually assumed rather than measured. We audit Goedel-Pset-v1 "
    "(1.73M pairs) and find that only 39.0% of a 200-example sample are fully aligned, with a strict "
    "error rate of 61.0% (95% CI 54.1&#8211;67.5); natural-number division bugs and conclusion "
    "mismatches dominate. We then ask whether a lightweight pairwise encoder trained on <i>random</i> "
    "mismatches can detect <i>controlled</i> semantic perturbations&#8212;edits that keep the topic but "
    "change one mathematical feature. With frozen UniXcoder embeddings and a 3k&#8594;128 MLP, accuracy "
    "is 0.900 (AUROC 0.968) on matched random mismatches, versus 0.888 for cosine similarity, but 0.499 "
    "(AUROC 0.504) on Lean-checked perturbations of the same 405 anchors: a 0.407 paired gap (95% CI "
    "0.39&#8211;0.43). The perturbations are nearly invisible to the encoder (cosine 0.98, versus 0.45 "
    "for random mismatches), and neither noisy positives, more data, nor human-audited positives close "
    "the gap. The bottleneck is the representation, not the labels."
)

BLOCKS = []
B = BLOCKS.append

B(("h1", "1&nbsp;&nbsp;Introduction"))
B(("p",
   "Large collections of (informal, formal) theorem pairs now underpin autoformalization, "
   "retrieval-augmented proving, and data filtering for Lean&nbsp;4 [1, 5, 6, 7]. Goedel-Pset-v1 alone "
   "contains 1.73 million pairs obtained by formalizing Numina problems [1]. In all of these uses the "
   "pair is the unit of supervision or retrieval, so a pair that is syntactically valid but "
   "mathematically wrong is worse than a missing pair: it is a plausible-looking positive that teaches "
   "the wrong mapping, and no compiler will flag it."))
B(("p",
   "We therefore audited the corpus instead of trusting it. In a 200-example manual audit only 39.0% of "
   "pairs are fully aligned; the strict error rate is 61.0% (95% CI 54.1&#8211;67.5), and a lenient rate "
   "that ignores coverage is still 40.0%. The largest single error category is a Lean encoding bug&#8212;"
   "mostly natural-number division, where <i>a</i>/<i>b</i> with <i>a</i>&nbsp;&lt;&nbsp;<i>b</i> "
   "evaluates to zero&#8212;followed by false claims and conclusion mismatches (Section&nbsp;3). "
   "Crucially, most wrong pairs are not obviously wrong: they contain a well-formed theorem that "
   "answers a different question."))
B(("p",
   "This motivates the question we study. The natural way to build an alignment detector is to train a "
   "binary classifier on random mismatches: pair each informal statement with a formal statement taken "
   "from another problem. Such negatives are easy. The two statements talk about different objects, use "
   "different vocabulary, and are linearly separable in sentence-embedding space, so a classifier can "
   "succeed using topic alone while ignoring the mathematics. The test we actually care about is harder: "
   "negatives obtained by editing <i>one mathematical feature</i> of the correct formal statement, "
   "leaving topic, notation, and most tokens intact. Does a detector trained on random mismatches "
   "recognize these?"))
B(("p",
   "We build such a test on 405 theorem-level anchors from two independent pools, and two Lean-verified perturbation types, "
   "<i>answer_shift</i> (change one numeric constant in the conclusion) and <i>equality_weaken</i> "
   "(replace = by &#8804;). Both preserve well-formedness and change the truth of the statement. On "
   "matched random negatives the MLP reaches 0.900 accuracy; on the controlled negatives of the same "
   "anchors it falls to 0.499, indistinguishable from chance, while the cosine baseline stays at 0.502. "
   "The gap is 0.407 (paired 95% CI 0.39&#8211;0.43, <i>p</i>&nbsp;&lt;&nbsp;0.001). We then show why: a "
   "single-feature edit moves the frozen mean-pooled embedding by about 0.02 cosine, whereas a random "
   "mismatch moves it by about 0.55, so the perturbation is almost invisible to the encoder. Ablations "
   "with noisy positives, more training data, and 77 human-audited extra positives do not narrow the gap, "
   "which rules out label noise and data volume as the explanation."))
B(("p",
   "Our contributions are: (1) a quantitative audit and error taxonomy of a 1.73M-pair Lean corpus, with "
   "a reproducible strict/lenient protocol; (2) a controlled-perturbation benchmark for pair alignment, "
   "with Lean-checked well-formedness and theorem-level splits; and (3) evidence that the "
   "random-to-perturbed gap is a representation problem rather than a label-noise problem, supported by "
   "ablations and embedding-geometry measurements."))

B(("h1", "2&nbsp;&nbsp;Related Work"))
B(("p",
   "<b>Formal mathematics corpora.</b> miniF2F [5], ProofNet [6], and LeanDojo [7] established the "
   "practice of pairing natural-language statements with Lean proofs and of evaluating provers on "
   "held-out theorems. Goedel-Pset-v1 [1] scales statement formalization to 1.64M problems and is used "
   "to train provers and formalizers. These resources are typically filtered by type-checking, which "
   "guarantees that a statement parses, not that it says what the problem says. Our audit quantifies "
   "that gap, and our benchmark isolates it from theorem-proving difficulty."))
B(("p",
   "<b>Semantic matching and pair classifiers.</b> Sentence embeddings trained with siamese or "
   "contrastive objectives [8, 9] are the standard tool for pair classification; UniXcoder [4] provides "
   "a code-aware encoder that covers both Lean syntax and mathematical natural language. Pair "
   "classifiers built on concatenation, difference, and elementwise-product features are a standard "
   "strong baseline. We deliberately keep the encoder frozen so that any failure is attributable to the "
   "representation rather than to optimization."))
B(("p",
   "<b>Shortcuts and distribution shift.</b> Models exploit the easiest feature that separates the "
   "training distribution, even when it is not the intended one [10], and performance degrades sharply "
   "under shifts between training and test distributions [11]. Random mismatches and controlled "
   "perturbations are exactly such a pair of distributions: they share labels and format, but differ in "
   "which feature is diagnostic. Our gap measurement is a targeted instance of this phenomenon."))

B(("h1", "3&nbsp;&nbsp;Data and Audit"))
B(("p",
   "<b>Corpus.</b> Goedel-Pset-v1 [1] contains 1,732,594 rows (the paper reports 1.64M statements) with fields <i>problem_id</i>, "
   "<i>informal_statement</i>, and <i>formal_statement</i>. We clean every formal statement with a frozen "
   "pipeline (a2-clean-v1) that strips comments, proof bodies, and boilerplate, because comments often "
   "echo the informal statement and would leak it to the encoder. On our 1,400-row pool, comments were "
   "removed from 594 wave-1 rows (128,710 characters) and 588 wave-2 rows (123,889 characters), and rows containing an informal echo of at least 80 "
   "characters fell from 192 and 167 to zero. We truncate at 320 WordPiece tokens, which leaves 0% truncation."))
B(("p",
   "<b>200-example audit.</b> We sampled 200 rows, wrote a codebook with nine error types and eight "
   "decision rules, and labelled each row aligned / weak / partial / misaligned / malformed. Strict "
   "error counts weak (vacuously true or circular formalizations) and partial (only a necessary "
   "condition) as errors; lenient error counts only propositional mistakes. The strict error rate is "
   "61.0% (122/200, 95% CI 54.1&#8211;67.5) and the lenient rate is 40.0%. A blind re-check of 20 rows "
   "gave 75% agreement and Cohen&#8217;s &#954;&nbsp;&#8776;&nbsp;0.50; all five disagreements were "
   "adjudicated. Multi-label error counts are: encoding bug 29, false claim 26, conclusion mismatch 20, "
   "partial formalization 18, vacuous 17, condition loss 8, semantic drift 8, weak claim 4, missing step "
   "1. The dominant mechanism is arithmetic in &#8469;: <i>a</i>/<i>b</i> with <i>a</i>&nbsp;&lt;&nbsp;"
   "<i>b</i> is zero, and <i>k</i>-1 divided by 3 truncates, silently changing sums and answers."))
B(("p",
   "<b>Pool annotation.</b> The 200-example sample came from the first ten thousand rows of a streaming "
   "shuffle, so 61.0% is a window estimate. For the experiments we drew 1,400 rows uniformly from the whole "
   "corpus, in two independent waves of 700 rows, and annotated all of them with the same codebook, using AI first-pass labels plus five "
   "human-verified rows per batch as hidden calibration (exact agreement 92.0% / binary 94.0% on wave 1, 84.0% / 88.0% on wave 2). We obtain "
   "719 aligned (51.4%), 169 weak (12.1%), 95 partial (6.8%), 378 misaligned (27.0%), and 39 malformed "
   "(2.8%); that is, 48.6% of the pool is not a usable positive. A 40-item spot check of the wave-2 anchors found all 40 correct, and the two waves agree closely (51.9% vs 50.9% aligned). The short-problem slice is worse than "
   "the average: 22% of short rows are vacuous, mostly arithmetic word problems whose Lean statement only "
   "checks a constant expression. These labels are model-generated with human calibration, not a full "
   "human audit; we return to this in Section&nbsp;6."))

B(("h1", "4&nbsp;&nbsp;Method"))
B(("p",
   "<b>Encoder.</b> We encode both sides with the frozen <i>microsoft/unixcoder-base</i> encoder [4], "
   "mean-pool the last hidden states, and L2-normalize, giving 768-dimensional vectors for the informal "
   "statement <i>h<sub>I</sub></i> and the formal statement <i>h<sub>L</sub></i>. The encoder is never "
   "fine-tuned; this is a deliberate design choice, so that failures reflect the frozen representation "
   "and not the training budget (all experiments run on CPU)."))
B(("p",
   "<b>Pair classifier.</b> Each pair is represented by the 3072-dimensional vector "
   "<i>z</i>&nbsp;=&nbsp;[<i>h<sub>I</sub></i>;&nbsp;<i>h<sub>L</sub></i>;&nbsp;|<i>h<sub>I</sub></i>"
   "&#8722;<i>h<sub>L</sub></i>|;&nbsp;<i>h<sub>I</sub></i>&#215;<i>h<sub>L</sub></i>], standardized "
   "with training-set statistics. The classifier is a two-layer MLP (3072&#8594;128, ReLU, dropout 0.5, "
   "&#8594;1 logit) trained with binary cross-entropy, AdamW (learning rate 10<super>-3</super>, weight "
   "decay 10<super>-2</super>), batch size 32, at most 300 epochs, and early stopping on validation "
   "AUROC with patience 40. We train five seeds, average their probabilities at test time, and choose the "
   "decision threshold on validation accuracy only. The non-trained baseline is cosine similarity "
   "<i>h<sub>I</sub></i>&#183;<i>h<sub>L</sub></i> with a threshold also chosen on validation data."))
B(("p",
   "<b>Controlled perturbations.</b> We generate two edit types from the aligned rows of both waves (363 in wave 1, 356 in wave 2). "
   "<i>answer_shift</i> replaces one numeric constant in the conclusion (for example 1140&#8594;1141); "
   "<i>equality_weaken</i> replaces the top-level = of an equality conclusion by &#8804;. Each edit "
   "changes exactly one mathematical feature and keeps the topic and nearly all tokens. Candidate supply "
   "was 324 (wave 1) and 323 (wave 2) anchors for <i>answer_shift</i> and 305 / 302 for <i>equality_weaken</i>; two further types "
   "(<i>relation_flip</i>, <i>quantifier_swap</i>) had only 36 / 39 and 43 / 42 usable anchors and were dropped "
   "rather than thinning the classes. Every original and perturbed statement is elaborated with Lean 4.36 "
   "and Mathlib [2, 3]; 244 of 260 wave-1 candidates and 570 of 584 wave-2 candidates pass both checks, and manual review removed two vacuous "
   "anchors (one wrote a base-6 expansion as 13&#183;6<super>5</super>; one parsed <i>log</i> as "
   "<i>Nat.log</i>, making 1/2 equal to 0). The final benchmark has 405 anchors (120 from wave 1, 285 "
   "from wave 2), each contributing one matched random negative and, per type, one perturbed negative "
   "(810 random pairs, 1,620 perturbed pairs)."))
B(("p",
   "<b>Splits and statistics.</b> We split by <i>problem_id</i> before any pairing, so no theorem and no "
   "variant of a theorem crosses splits: 188 training positives and 47 validation positives from wave 1, "
   "and 405 test "
   "anchors (120 from wave 1, 285 from wave 2). Wave 2 was sampled after the model was frozen, so the enlarged test set is out-of-sample; the 71 unused wave-2 positives are held out. The random test set gives each anchor one matched "
   "negative (same informal statement, formal statement of another problem) so that paired tests are "
   "valid, and the perturbed test set reuses the same 405 positives, so random versus perturbed is a "
   "paired comparison. We report accuracy with 95% bootstrap intervals (2000 resamples), paired bootstrap "
   "and permutation tests for the gap, and McNemar&#8217;s test for MLP versus cosine. Code and derived artifacts are available at https://github.com/TH08-enthusiast/DSAA2012."))

B(("h1", "5&nbsp;&nbsp;Results"))
B(("p",
   "<b>Random mismatches are easy; controlled perturbations are not.</b> Table&nbsp;1 and Figure&nbsp;1a "
   "summarize the main result. On matched random mismatches the MLP reaches 0.900 accuracy (95% CI "
   "0.879&#8211;0.920, AUROC 0.968) against 0.888 for cosine (0.865&#8211;0.909, AUROC 0.943). On "
   "controlled perturbations it reaches 0.499 (0.475&#8211;0.524, AUROC 0.504) and cosine reaches 0.502 "
   "(0.478&#8211;0.525, AUROC 0.498). The MLP gap is 0.401 (independent 95% CI 0.370&#8211;0.433); the "
   "paired gap is 0.407 (95% CI 0.385&#8211;0.426, <i>p</i>&nbsp;&lt;&nbsp;0.001 by both bootstrap and "
   "permutation). The cosine gap is 0.386 (0.354&#8211;0.417). The MLP is 1.2 points above cosine on "
   "random pairs, but McNemar&#8217;s test gives <i>p</i>&nbsp;=&nbsp;0.332 (48 pairs only the MLP gets "
   "right, 38 only cosine), so H1 is directionally supported but not significant; the main finding is the "
   "gap, not the MLP advantage."))
B(("fig", "fig1_col.png", 2.78,
   "Main results. (a) Accuracy on the two test conditions with 95% bootstrap intervals; the dashed line "
   "is chance. (b) MLP logit distributions on random mismatches: positives and negatives separate. "
   "(c) The same model on controlled perturbations of the same anchors: positive and negative distributions "
   "coincide, and the model labels almost everything aligned."))
B(("table", "t1",
   "Main results on the 405 anchors (810 random pairs; 1,620 perturbed pairs, 810 per type). Intervals are "
   "95% bootstrap intervals. The gap is between the two conditions for the same model."))
B(("p",
   "<b>Both perturbation types are equally invisible.</b> <i>answer_shift</i> reaches 0.500 accuracy "
   "(AUROC 0.511) and <i>equality_weaken</i> 0.497 (AUROC 0.497); neither differs from chance. H3, that "
   "the two types differ in difficulty, is not supported for the trained model: both are at chance. The "
   "confusion matrix on the "
   "perturbed set is 750 true "
   "positives, 752 false positives, 58 true negatives, and 60 false negatives: precision 0.50, recall "
   "0.93. The model has not learned a partial cue that fires on some edits; it labels the perturbed "
   "statement aligned almost whenever it labels the original aligned."))
B(("p",
   "<b>Surface cues are not the missing ingredient.</b> A logistic regression on surface features "
   "only&#8212;token Jaccard, character-trigram Jaccard, length ratio, numeric overlap, and Lean-symbol "
   "flags&#8212;reaches 0.920 on random pairs (AUROC 0.961), slightly above the MLP, but 0.498 on perturbed "
   "pairs (AUROC 0.500; Table&nbsp;2). A single rule that flags a pair when the formal statement introduces "
   "&#8804; and the informal one does not reaches 0.98 on <i>equality_weaken</i> and 0.500 on "
   "<i>answer_shift</i> (0.740 overall). The edit is therefore visible at the token level; the frozen "
   "mean-pooled pipeline does not expose it, and the MLP cannot learn the &#8804; cue because no training "
   "negative contains one."))
B(("table", "t3",
   "Surface baseline. A logistic regression on ten surface features (token and character-trigram Jaccard, "
   "length ratio, numeric overlap, and Lean-symbol flags) trained on the same split, plus a one-line "
   "&#8804;-presence rule. The rule sees no training data."))
B(("p",
   "<b>Why the gap: the edit is invisible to the encoder.</b> Figure&nbsp;2 shows the geometry. The "
   "cosine between the original and the perturbed formal statement of the same anchor is 0.981 on average "
   "(10th&#8211;90th percentile 0.962&#8211;0.995), while the cosine between the original formal and a "
   "randomly mismatched formal is 0.449, and between the informal and its matched formal 0.524. A "
   "single-token edit moves the sentence vector by about 0.02 cosine, an order of magnitude less than the "
   "0.07 difference between true and random pairs. The classifier sees a vector that is nearly identical "
   "to the positive one, and it outputs a nearly identical score: the mean per-anchor score difference "
   "between the positive and its perturbed negative is +0.043 logits, and the positive scores higher in "
   "52.1% of the 810 comparisons. The information needed to reject the perturbation is not present "
   "in the pooled embedding at this granularity."))
B(("fig", "fig2_embedding.png", 2.78,
   "Frozen-embedding geometry. Each point is one pair; the vertical bar marks the mean. A controlled edit "
   "(top) leaves the formal embedding almost unchanged (0.981), whereas a random mismatch (bottom) moves "
   "it to 0.449, close to the informal&#8211;formal similarity of 0.524. The perturbation is inside the "
   "encoder&#8217;s noise floor."))
B(("p",
   "<b>Label noise is not the bottleneck.</b> Three ablations rule out the obvious explanations. First, "
   "training on 188 noisy positives drawn from the structural pool (about 52% aligned, same size as the "
   "clean set) gives 0.907 on random and 0.501 on perturbed, a gap of 0.406, essentially identical to the "
   "clean-positive model. Second, a learning curve from 47 to 188 clean positives raises random accuracy "
   "from 0.837 to 0.898 while perturbed accuracy stays between 0.500 and 0.502. Third, adding 77 "
   "human-audited positives from the 200-example audit (188&#8594;265 positives) gives 0.904 and 0.501, a "
   "gap of 0.403, no better than the clean A2-only model. More data and cleaner labels improve the "
   "condition that was already easy and leave the hard condition at chance (Appendix&nbsp;B)."))
B(("p",
   "<b>Error analysis.</b> Errors on the random condition are largely label noise: of the 81 errors, "
   "several are positives that are actually vacuous or off-topic (for example a &#8220;perfect "
   "squares&#8221; problem paired with a theorem asserting four specific numbers). Errors on the perturbed "
   "condition are the dangerous kind. In one <i>answer_shift</i> pair, Janet makes 50 of 200 snowballs and the original conclusion is "
   "1/4; the perturbed conclusion is 2/4, which is false, and the model scores it at +19.96 logits. In one "
   "<i>equality_weaken</i> pair, sin(&#8722;31&#960;/6) = 1/2 becomes &#8804; 1/2; the model scores the "
   "weakened claim at +16.75. The model is confident precisely where the mathematical content has been "
   "changed, because the token that changed contributes almost nothing to the pooled vector."))

B(("h1", "6&nbsp;&nbsp;Discussion"))
B(("p",
   "<b>A representation bottleneck.</b> The gap survives every training-side intervention we tried, and "
   "the embedding measurements explain why. Mean pooling over a frozen encoder aggregates hundreds of "
   "tokens; a single changed constant is one token among them, and its contribution is averaged away. "
   "This is not an argument that the task is impossible, but that sentence embeddings are the wrong "
   "interface for it. Token-level comparison, explicit numeric "
   "extraction, contrastive training with controlled edits as hard negatives, or partial fine-tuning are "
   "the natural next steps; each changes the representation rather than the classifier."))
B(("p",
   "<b>What the gap does and does not show.</b> The gap shows that performance on random mismatches is "
   "not evidence of mathematical alignment ability: a model can be at 0.90 and still be at chance on a "
   "one-token change. It does not, by itself, prove that the model uses only topic; that would require "
   "additional probes. What we can say is that the controlled negatives are closer to the positives in "
   "embedding space than random negatives, and that the model&#8217;s errors concentrate exactly there. "
   "The audit, the error analysis, and the embedding distances agree."))
B(("p",
   "<b>Why the MLP is not the point.</b> The MLP&#8217;s 1.2-point edge on random pairs is small, not "
   "significant (a surface logistic regression even edges it out), and it vanishes under the perturbation condition, where both models sit at chance. We read "
   "this as evidence that the pairwise feature vector adds little beyond cosine when the negative is a "
   "topic mismatch. The MLP matters as a probe of the representation, not as a detector: it is trained on one "
   "distribution and evaluated on the other, which is the setting a deployed data filter would face."))
B(("p",
   "<b>Implications for corpus curation.</b> The audit says the practical problem is not a few broken "
   "rows but a systematic one: 61% strict errors in the audited window, 49% unusable positives in the "
   "whole-corpus pool, with natural-number division as the leading mechanism. Type-checking cannot catch "
   "these, and neither can a topic-level classifier. Curation effort should go to statement-level checks "
   "(numeric evaluation, conclusion matching, vacuity detection) rather than to more data."))
B(("p",
   "<b>Limitations.</b> The 719 aligned labels are model-generated, with 94% binary agreement on 50 hidden "
   "rows in wave 1 and 88% in wave 2, so roughly 6&#8211;12% of positives may be wrong; the noisy-positive ablation suggests "
   "this does not drive the main result. Test anchors are conditionally sampled: only aligned rows that "
   "support both edit types can be anchors, which tilts the benchmark toward problems with numeric "
   "answers or equality conclusions. Lean verification establishes well-formedness of original and "
   "perturbed statements, not a machine-checked proof of non-equivalence; the edit records and the "
   "manual review are the evidence for semantic change. The test set has 405 anchors and 810 pairs per "
   "condition, so the intervals are narrow, but the anchors come from two waves of one corpus and we study one frozen encoder."))
B(("p",
   "<b>Broader impact.</b> The audit is a caution for anyone training on autoformalized corpora: "
   "type-checking is not a quality signal, and a high error rate can hide behind syntactically valid "
   "statements. The dataset is public and no human subjects are involved. The benchmark, code, and derived vectors are released for reuse; we redistribute ids, "
   "labels, and vectors only, not the raw corpus. The repository is at https://github.com/TH08-enthusiast/DSAA2012."))
B(("p",
   "<b>Conclusion.</b> A lightweight pair classifier separates random mismatches at 0.90 accuracy but "
   "falls to chance when the negative differs by one mathematical feature. The failure comes from the frozen "
   "mean-pooled representation; alignment detectors need representations that preserve token-level detail."))

REFS = [
    "Y. Lin, S. Tang, B. Lyu, J. Wu, H. Lin, K. Yang, J. Li, M. Xia, D. Chen, S. Arora, and C. Jin. "
    "Goedel-Prover: A frontier model for open-source automated theorem proving. arXiv:2502.07640, 2025.",
    "L. de Moura and S. Ullrich. The Lean 4 theorem prover and programming language. In <i>Proc. "
    "CADE-28</i>, 2021.",
    "The mathlib Community. The Lean mathematical library. In <i>Proc. CPP</i>, 2020.",
    "D. Guo, S. Lu, N. Duan, Y. Wang, M. Zhou, and J. Yin. UniXcoder: Unified cross-modal pre-training "
    "for code representation. In <i>Proc. ACL</i>, 2022.",
    "K. Zheng, J. M. Han, and S. Polu. miniF2F: A cross-system benchmark for formal Olympiad-level "
    "mathematics. In <i>Proc. ICLR</i>, 2022.",
    "Z. Azerbayev, B. Piotrowski, H. Schoelkopf, E. W. Ayers, D. Radev, and J. Avigad. ProofNet: "
    "Autoformalizing and formally proving undergraduate-level mathematics. arXiv:2302.12433, 2023.",
    "K. Yang, A. M. Swope, A. Gu, R. Chalamala, P. Song, S. Yu, S. Godil, R. Prenger, and A. Anandkumar. "
    "LeanDojo: Theorem proving with retrieval-augmented language models. In <i>Proc. NeurIPS</i>, 2023.",
    "N. Reimers and I. Gurevych. Sentence-BERT: Sentence embeddings using Siamese BERT-networks. In "
    "<i>Proc. EMNLP</i>, 2019.",
    "T. Gao, X. Yao, and D. Chen. SimCSE: Simple contrastive learning of sentence embeddings. In "
    "<i>Proc. EMNLP</i>, 2021.",
    "R. Geirhos, J.-H. Jacobsen, C. Michaelis, R. Zemel, W. Brendel, M. Bethge, and F. Wichmann. Shortcut "
    "learning in deep neural networks. <i>Nature Machine Intelligence</i>, 2:665&#8211;673, 2020.",
    "P. W. Koh, S. Sagawa, H. Marklund, S. M. Xie, M. Zhang, A. Balsubramani, W. Hu, M. Yasunaga, R. L. "
    "Phillips, S. Beery, et al. WILDS: A benchmark of in-the-wild distribution shifts. In <i>Proc. "
    "ICML</i>, 2021.",
]

APPENDIX = []
A = APPENDIX.append

A(("h1", "A&nbsp;&nbsp;Audit codebook and error taxonomy"))
A(("p",
   "Each pair is judged by asking first what the informal problem asks, then what the Lean statement "
   "asserts, and comparing the two in the true Lean semantics (in particular, division by zero is total "
   "and <i>a</i>/<i>b</i> in &#8469; truncates). The five labels are: <i>aligned</i> (the statement "
   "asserts exactly the asked claim), <i>weak</i> (vacuously true, circular, or a degenerate "
   "instantiation), <i>partial</i> (only a necessary condition or part of the problem), <i>misaligned</i> "
   "(a different proposition), and <i>malformed</i> (does not elaborate). Weak and partial count as "
   "errors under the strict protocol. The nine error types and their counts in the 200-example audit:"))
A(("table", "tA", "Audit error taxonomy (multi-label; a pair may have several)."))
A(("h1", "B&nbsp;&nbsp;Per-seed results and hyperparameters"))
A(("p",
   "Five seeds are trained with identical data and early stopping on validation AUROC; test probabilities "
   "are averaged before thresholding. Table&nbsp;B1 reports the per-seed accuracy on both conditions."))
A(("table", "tB", "Per-seed test accuracy (threshold fixed on validation). Mean &#177; standard deviation "
   "across seeds is reported in Section&nbsp;5 for the averaged-probability model."))
A(("table", "t2w", "Ablations referred to in Section&nbsp;5. Top: results by perturbation type. Bottom: "
   "training-set variants (five seeds, same test sets). No variant moves the perturbed condition away from "
   "chance."))
A(("p",
   "Hyperparameters: hidden width 128; dropout 0.5; AdamW with learning rate 10<super>-3</super> and "
   "weight decay 10<super>-2</super>; batch size 32; at most 300 epochs; early-stopping patience 40 on "
   "validation AUROC; input dimension 3072; five seeds (0&#8211;4). Encoding uses <i>unixcoder-base</i> "
   "with maximum length 320 and mean pooling. All experiments run on a single CPU; encoding the wave-1 "
   "pool takes 103 seconds and the wave-2 test texts 72 seconds, and training one MLP seed takes under "
   "a minute."))
A(("h1", "C&nbsp;&nbsp;Example perturbations"))
A(("p",
   "Two false positives from the perturbed test set, with the edit that produced the negative and the "
   "model logit for the negative pair. Both are confidently wrong."))
A(("table", "tC", "Representative perturbed negatives that the model labels aligned."))
A(("h1", "D&nbsp;&nbsp;Reproducibility"))
A(("p",
   "The repository contains the cleaning pipeline (a2-clean-v1), the annotation codebook and merged "
   "labels, the split and perturbation builders, the Lean 4.36 verification script, the encoder wrapper, "
   "the MLP training script, and the evaluation script that produces every number in this report. Splits "
   "are by <i>problem_id</i> and are stored as explicit id lists (B/results/canonical_split.json records the wave-1 and wave-2 test ids); all seeds are fixed; the test sets are "
   "never used for model or threshold selection. The dataset is public (Goedel-Pset-v1); we redistribute "
   "only ids, labels, and derived vectors, not the raw corpus."))
