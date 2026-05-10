---
url: https://www.anthropic.com/research/circuits-updates-july-2024
title: Circuits Updates – July 2024
published: 2024-07-31
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah, Adam Jermyn, Nicholas L Turner, Adam Pearce, Trenton Bricken, Joshua Batson
---

# Circuits Updates – July 2024

> Cross-posted from the [Transformer Circuits Thread](https://transformer-circuits.pub/2024/july-update/index.html). The article on anthropic.com is a pointer; the full content lives on transformer-circuits.pub.

## Framing

The Anthropic interpretability team shares "developing ideas" — preliminary research notes from active strands of work. The team frames it as: "treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper." Some pieces will become full papers; others will not.

Five updates in this issue:
1. The Next Five Hurdles
2. What is a Linear Representation? What is a Multidimensional Feature?
3. The Dark Matter of Neural Networks?
4. Testing Base Model Quality Using Attention Pivot Tables
5. Measuring feature sensitivity using dataset filtering

---

## 1. The Next Five Hurdles

**Authors:** Chris Olah; edited by Adam Jermyn

A year ago, Olah would have called superposition the central open problem in mech interp. Significant progress (Bricken et al., Cunningham et al., Templeton et al., Gao et al.) has substantially unblocked it. He now lists five remaining hurdles on the path from "find interpretable features → understand circuits → turn this into macroscopic understanding":

1. **The Missing Features.** Sparse autoencoders extract only a small fraction of features. Without algorithmic innovation, the rarest features may remain unresolvable — "neural network dark matter."
2. **Cross-Layer Superposition.** In deep networks where individual circuits are shallow (~10 steps), neurons in adjacent layers may be roughly interchangeable to gradient descent. Features may not map cleanly to a single layer. Standard dictionary learning cannot address this.
3. **Attention Superposition.** Combinations of attention heads may represent "attentional features" analogous to neuron features in superposition. If true, we may be missing fundamental units of computation as important as "previous token head" or "induction head," and may not be seeing the cleanest versions of even familiar heads (which may be split across multiple heads). Olah draws an analogy to convnet circuits where attention plays the role of "relative position."
4. **Interference Weights.** "True circuit weights" may themselves be in superposition, so virtual-weight products between features show "interference weights" — weights that exist in the network but are nonsensical on-distribution. Best evidence: scatter plots of logit weights between analogous features in *Towards Monosemanticity*. May help explain adversarial examples.
5. **Zooming Out.** Even with all features and circuits identified, turning microscopic understanding into a macroscopic picture remains. Automated interpretability will help, but Olah would prefer answers in terms of larger-scale structure, universality, and macroscopic correspondences.

**Tone:** Optimistic. These hurdles "don't necessarily block each other" the way superposition blocked downstream work, so they can be attacked in parallel.

---

## 2. What is a Linear Representation? What is a Multidimensional Feature?

**Authors:** Chris Olah; edited by Adam Jermyn

Prompted by Engels et al. on multidimensional features, Olah revisits and refines the Linear Representation Hypothesis. The original *Toy Models* definition — "features correspond to directions in activation space" — conflated two separate claims:
- features as **one-dimensional** objects, and
- features behaving **mathematically linearly**.

Olah argues the second is the deeper, more important claim. A representation is "mathematically linear" if it obeys:
- **Composition as Addition:** the presence of multiple features is represented by summing their vectors.
- **Intensity as Scaling:** the magnitude of the feature direction encodes the model's confidence/intensity. (Binary "memorization features" may be an exception that doesn't continuously scale.)

A possible third criterion: **almost linear readability** — feature intensity recoverable via a linear function with bounded noise (cf. Vaintrob et al.). For one-dimensional features this follows from the others; for multidimensional features it may need to be stated separately.

**Linear multidimensional features** are admissible under this definition, but their geometry is constrained: each manifold must be (near-)orthogonal to other features (composition as addition), and every point on the manifold forms a "ray" that scales back to zero (intensity as scaling). Semantic changes correspond to angular movement orthogonal to the intensity ray.

**Aside on embedding:** feature manifolds may be embedded in more complex ways than their intrinsic topology suggests, to achieve a given distance metric. The "noise" outside the dominant principal components may be essential to the geometry, not noise.

**Multidimensional features vs. collections of co-occurring 1D features:** continuity is the key tell ("midnight on Tuesday" sitting between Tuesday and Wednesday suggests a true continuous manifold). Linear probes and steering-vector results still work under the new definition because they implicitly rely on mathematical linearity, not on dimensionality.

Closes with a note that definitions in early-stage research should be expected to evolve (cites Lakatos's *Proofs and Refutations*).

---

## 3. The Dark Matter of Neural Networks?

**Authors:** Chris Olah; edited by Adam Jermyn

Recent work (Templeton et al., *Scaling Monosemanticity*) trained an SAE that resolved **13 million features**. But this is plausibly only the surface. With 13M features, you find features for some San Francisco neighborhoods, but Claude knows about specific coffee shops, street intersections, and individual people in San Francisco — "presumably at least a hundred" per neighborhood. That suggests at least **two orders of magnitude** more features than current SAEs find.

Two examples of likely-rare features: features for individual people (Claude knows who Olah is, but a "Chris Olah" feature is far from extracted), and possible **memorization features** along the lines of *Towards Monosemanticity – Finite State Automata*, which would be numerous and extremely sparse.

Olah proposes the **dark matter analogy**: rare features may make up the vast majority of features, but be effectively invisible to current dictionary learning. Two reasons the analogy is helpful:
1. It evokes a scientific field where some objects of study are inaccessible.
2. It suggests a research agenda of indirectly studying these invisible features.

Extends the analogy: dictionary learning is a "telescope"; early experiments saw only the brightest "stars" (common features); refining the science resolves fainter ones; but a large fraction of the network may stay unobservable.

**Critical open question:** can dictionary learning be made orders of magnitude more efficient? "This doesn't seem totally impossible, but also seems very uncertain."

---

## 4. Testing Base Model Quality Using Attention Pivot Tables

**Authors:** Nicholas L Turner, Adam Pearce, Trenton Bricken, Adam Jermyn; edited by Chris Olah

The team reproduced "pivot tables" from *A Mathematical Framework for Transformer Circuits* — visualizations interpreting one-layer transformers as implementing **skip-trigrams**. Reproduction was unexpectedly fiddly; this update shares the details needed to make it work, and proposes pivot tables as a practical health check for one-layer / base-model training.

**Construction:** pivot tables summarize the QK and OV circuits as `vocab_size × vocab_size` matrices, ignoring positional embeddings.
- `C_QK = L_A(W_E)^T W_Q^T W_K L_A(W_E)` (attention scores)
- `C_OV = W_U L_U(W_O W_V L_A(W_E)) - β_U` (output logits effect, layer-norm bias subtracted)

Each key token is scored by a heuristic `H_K(k) = max(C_QK[:, k] · P[:]) · max(C_OV[:, k]) · P[k]`, where `P[t]` is the empirical token probability, estimated by sampling. Applying `P` to **both axes** (vs. only the k-axis as in the original) gives slightly better results.

**Practical findings:**
- The method works across architectures with different positional embeddings, with or without layer norm.
- Best runs show **~25–75% interpretable trigram entries** alongside many copying entries.
- Tables with **<~10%** interpretable entries should be treated with suspicion — you may be "interpreting mirages."
- These proportions are based on small (1–4 layer) models.

**Variables that affect success:**
- **Training hyperparameters:** poor hyperparameters → confusing pivot tables.
- **Training dataset:** human-readable domains (English, Python) make signal vs. noise distinguishable.
- **Number of layers:** single-layer models show structure most readily, but later layers of multi-layer models also tend to show legible structure.

Framed as useful for studying attention superposition and as a case study in how subtle training details affect interpretability results.

---

## 5. Measuring feature sensitivity using dataset filtering

**Authors:** Nicholas L Turner, Adam Jermyn, Joshua Batson; edited by Joshua Batson

Earlier dictionary-learning work could measure feature **specificity** (P(concept | detector fires)) by inspecting active examples, but **sensitivity** (P(detector fires | concept present)) was much harder, because reliably detecting a vague concept across a corpus is itself hard.

**Method:** use Claude as a relevance rater. Prompt Claude to score how relevant a candidate concept is to a small text snippet on a 0–10 scale, with reasoning in tags. Use these ratings to filter a broad text dataset into instances of the concept; the rate at which the candidate feature fires on this filtered set is a measure of sensitivity.

**Validation:** different versions of Claude agree with each other and with human spot checks (high Spearman ρ; low rate of >2-point disagreements). Claude 3 Haiku gives more "all-or-nothing" ratings than other versions.

**Experiment:** Claude 3.5 Sonnet filtered 160,000 snippets (128 tokens each, evaluated within 2048-token contexts) for the four concepts highlighted in the *Scaling Monosemanticity* "Feature Tour": Brain Sciences, Transit Infrastructure, Popular Tourist Attractions, and Golden Gate Bridge. Golden Gate Bridge yielded too few hits to analyze.

**Findings:**
- The highlighted features **mostly do not respond** within snippets where Claude (and humans) rate the concept as highly relevant.
- The Scaling Monosemanticity features sit in the **top ~0.1–10%** of features by sensitivity, but are far from the most sensitive.
- The most sensitive features still don't capture all snippets and often have reduced specificity. (e.g., the most-responsive feature for "brain sciences" actually fires on descriptions of experimental methods involving human subjects; the most-responsive feature for transit infrastructure was uninterpretable.)
- The best case: feature **1M/11480** activates within all snippets rated ≥9 for popular tourist attractions (sensitivity drops if the threshold is lowered).

**Cooperation across features:** complementary "families" of features appear to share representation of a topic. A separate feature near the token "brain" fires where the brain-science feature does not. Looking at the top-50 features that respond to highest-rated snippets shows vertical banding — multiple distinct snippet types within one filtered concept.

**Implication:** "the sensitivity of one feature is not representative of how well the SAE captures the model's representation of a concept." Our language about features needs caution: a feature's activations may be subtly related to a concept rather than fully representing it. In the worst case, this is a sign current SAEs miss network knowledge due to "dark matter" or other fundamental problems. Future work will look for features that complement one another's activations and inspect features with high cosine similarity to highlighted ones.

---

## Named entities & concepts

**People:** Chris Olah, Adam Jermyn, Nicholas L Turner, Adam Pearce, Trenton Bricken, Joshua Batson.

**Cited researchers/works:** Bricken et al. (*Towards Monosemanticity*), Cunningham et al., Templeton et al. (*Scaling Monosemanticity*), Gao et al., Engels et al. (multidimensional features), Vaintrob et al., Cordonnier et al. (attention/CNN structure), Lakatos (*Proofs and Refutations*).

**Concepts introduced or sharpened:** Missing Features / dark matter, Cross-Layer Superposition, Attention Superposition, Interference Weights, Mathematical Linear Representation (Composition as Addition + Intensity as Scaling), Almost Linear Readability, Linear Multidimensional Features / feature manifolds, Memorization Features, Attention Pivot Tables, Feature Sensitivity vs. Specificity, Cooperative / complementary features.

**Models referenced:** Claude 3 Haiku, Claude 3.5 Sonnet, Claude 3 Sonnet (target of Scaling Monosemanticity SAE).

## Open questions / limitations

- Can dictionary learning be made orders of magnitude more efficient to resolve rarer features? Uncertain.
- What is the right formalization of "almost linear readability"?
- How do we address cross-layer superposition algorithmically?
- Are SAEs missing core representations because features cooperate in ways we don't yet model?
- Pivot-table thresholds (~25–75% interpretable, <10% suspect) are calibrated for 1–4 layer models; behavior at scale is uncertain.

## Referenced links

- Bricken et al., *Towards Monosemanticity* — https://transformer-circuits.pub/2023/monosemantic-features/index.html
- Templeton et al., *Scaling Monosemanticity* — https://transformer-circuits.pub/2024/scaling-monosemanticity/index.html
- Cunningham et al. — https://arxiv.org/pdf/2309.08600
- Gao et al. — https://arxiv.org/pdf/2406.04093
- Engels et al., multidimensional features — https://arxiv.org/abs/2405.14860
- Vaintrob et al. — https://www.lesswrong.com/posts/2roZtSr5TGmLjXMnT/toward-a-mathematical-framework-for-computation-in
- *A Mathematical Framework for Transformer Circuits* — https://transformer-circuits.pub/2021/framework/index.html
- *Toy Models of Superposition* — https://transformer-circuits.pub/2022/toy_model/index.html
- May 2023 update (weight superposition, feature manifolds) — https://transformer-circuits.pub/2023/may-update/index.html
- January 2024 update (attention superposition) — https://transformer-circuits.pub/2024/jan-update/index.html#attn-superposition
- Cordonnier et al., attention/CNN — https://openreview.net/pdf?id=HJlnC1rKPB
- Toy Double Descent (memorization features) — https://transformer-circuits.pub/2023/toy-double-descent/index.html
