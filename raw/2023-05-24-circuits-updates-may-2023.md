---
url: https://www.anthropic.com/research/circuits-updates-may-2023
title: Circuits Updates — May 2023
published: 2023-05-24
fetched: 2026-05-10
category: Interpretability
authors: Edited by Chris Olah, Josh Batson, Shan Carter. Section authors — Attacking Superposition with Dictionary Learning, Features as The Simplest Factorization: Trenton Bricken, Joshua Batson, Adly Templeton, Adam Jermyn, Tristan Hume, Tom Henighan, Chris Olah (Tristan Hume on the first only). Dictionary Learning Worries, Fractional Dimensionality and "Pressure", The "Two Circle" Phenomenon in Memorization: Tom Henighan, Chris Olah. Weight Superposition: Chris Olah. Attention Head Superposition: Adam Jermyn, Chris Olah, Tom Henighan. Feature Manifold Toy Model: Chris Olah, Josh Batson.
---

# Circuits Updates — May 2023

> The Anthropic landing page is a stub: "We report a number of developing ideas on the Anthropic interpretability team, which might be of interest to researchers working actively in this space. Some of these are emerging strands of research where we expect to publish more on in the coming months. Others are minor points we wish to share, since we're unlikely to ever write a paper about them." Substantive content lives at https://transformer-circuits.pub/2023/may-update/index.html. Editorial framing: "We'd ask you to treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper."

## Table of contents

**Short Research Notes**

1. **Attacking Superposition with Dictionary Learning** — Trenton Bricken, Joshua Batson, Adly Templeton, Adam Jermyn, Tristan Hume, Tom Henighan, Chris Olah
2. **Features as The Simplest Factorization** — Trenton Bricken, Joshua Batson, Adly Templeton, Adam Jermyn, Tom Henighan, Chris Olah
3. **Dictionary Learning Worries** — Tom Henighan, Chris Olah
4. **Fractional Dimensionality and "Pressure"** — Tom Henighan, Chris Olah
5. **The "Two Circle" Phenomenon in Memorization** — Tom Henighan, Chris Olah
6. **Weight Superposition** — Chris Olah
7. **Attention Head Superposition** — Adam Jermyn, Chris Olah, Tom Henighan
8. **Feature Manifold Toy Model** — Chris Olah, Josh Batson

**Updates**

- **New Comments On Previous Papers** — digest of recently added comments on past Transformer Circuits papers
- **Our Recent Publications** — short list of newer papers
- **Research By Other Groups** — external highlights

## Section 1: Attacking Superposition with Dictionary Learning

- "We are often asked about where our work on superposition is going." Over the last few months, the team has run ad-hoc experiments on superposition in real models ("sometimes produced interesting, but inconclusive results") and explored theoretical questions like the recent memorization paper.
- **Ad-hoc experiments have persuaded the team that solutions to superposition won't be extremely low-hanging fruit, and that more systematic, focused efforts will be necessary.**
- They are presently focusing on **"Approach 2"** from the *Toy Models* paper: **extracting features from superposition by using dictionary learning on the activations of a trained, dense model.** "This approach has also been investigated by Sharkey et al., who provided us with helpful comments."
- **Building up infrastructure** to do a **systematic, large-scale investigation**, with the hope of either finding superposition in real models or making a **significant update against this decoding approach**.
- "Informally, we've found cases where sparse factorizations of neural network activations seem to produce activations which suggest simple hypotheses on inspection. But we don't yet have anything that persuades us that these are the 'fundamental truth' of the models that we're studying, rather than a convenient lens which might reveal some features while obscuring others."

## Section 2: Features as The Simplest Factorization

- Opens with the field-level observation: "we don't really know what a 'feature' is, despite them being central to our research agenda." Several previous definitions have been considered; all seem unsatisfying. The team frames this not as bad — "sometimes uncertainty about definitions is a very fruitful avenue for science!" — but as a major open question.
- Methodological obstacle: dictionary learning / sparse coding methods require choosing **how many features** to decompose into. "How can one know if they've picked the right number to 'get all the features' without splitting a true feature into many parts?" Sharkey et al. propose heuristics; "the answer seems non-obvious."
- **Proposed definition:** features as **"the simplest factorization of the activations."** Formally, given a sparse factorization `A = SD` (S sparse code, D dictionary), measure **total information** required to represent S and D by fitting a probability distribution to the entries and computing its entropy. Larger dictionaries require more information; sparser codes require less — these counterbalance.
- **Initial measurement setup.** Total information measured by modeling distribution of entries in each matrix with a 100-bin histogram (largest bin determined by the maximum matrix entry across all experiments), taking the surprisal of each entry under this distribution, summing. Note: "We expect our exact formulation of this to change as our investigation continues."
- **Empirical claim on synthetic data.** Sparse vectors of dimension `n_sparse` with `n_active` non-zero entries randomly projected into 32-dimensional space; dictionary learning (~MOD with LASSO inner loop) varying L1 coefficient and dictionary size. **Parametric plot of MSE vs Total Information bounces when the dictionary size matches the true number of factors.** The Pareto frontier of the rate-distortion plot is occupied by solutions with the correct number of learned factors. Best **MMCS score** (Sharkey et al.'s metric for evaluating factorizations when the correct answer is known) is obtained at the same point.
- "If such bounces could be found in real data, it would seem like significant evidence that there are 'real features' to be found."

## Section 3: Dictionary Learning Worries

- "Dictionary learning is presently our top contender for how to extract features out of superposition (following 'Approach 2' to solving superposition)." Model: `A = SD` with `S` the "true sparse features" and `D` the dictionary of unit vectors projecting them to observed activations.
- **Two ways the actual problem may differ from textbook dictionary learning:**
  1. **"Compressed sensing may be 'too strong.'"** Typical dictionary-learning algorithms allow `S` to be computed by an arbitrary function (typically a compressed-sensing algorithm). But **"neural networks likely want to be able to retrieve features from superposition cheaply."** If retrieval takes more than one layer, this both wastes compute and (by storing an intermediate result) the storage space superposition was meant to save. As a result, **typical dictionary-learning algorithms may search over too broad a space of possibilities**, in particular **hallucinating "extra features"** — pairs that allow sparser representations but don't make sense from the network's perspective.
  2. **"The representation may not be 'zero-centered.'"** Activations are more likely well-described by `A = SD + b` for some bias offset `b`. Standard dictionary-learning algorithms break here (they are easily adapted, but the standard form does not handle this). Concern motivated by Marius Hobbhahn's observation that ReLU models may implement **"shifted data point superposition"** — shifting data points to avoid the ReLU floor.
- These concerns point toward **sparse-autoencoder setups (Sharkey et al.)** over full-blown dictionary-learning setups. But: "we've found that sparse autoencoders are more fragile and sensitive to hyperparameters, which is a significant countervailing consideration." Stated goal: **find an approach with the advantages of a sparse autoencoder (only finds true features) and the consistent trainability of dictionary-learning schemes.**
- Other worries flagged: **correlated features**, which may be more difficult to pull apart — not specific to dictionary learning.

## Section 4: Fractional Dimensionality and "Pressure"

- In *Toy Models of Superposition*, the most surprising result was that toy-model features often arranged themselves into **uniform polyhedra** in superposition, with specific polyhedra varying by sparsity.
- A recent comment ("Fractional Dimensionality and Pressure") finds this is **more sensitive to the amount of "feature pressure"** (ratio of features the model would ideally represent to dimensions it has to represent them) and **how long the model is trained** than previously appreciated.
- "There are regimes where having more features compete, and also having models train longer, causes clean geometry where it otherwise would not exist."
- **Open puzzle:** "We're confused why having more features – which the model ultimately chooses to not represent – affects the geometry of the solution so much." Two hypotheses: (a) even as tiny features, they inject noise; (b) the model is **effectively using "epsilon features" in superposition somehow.**

## Section 5: The "Two Circle" Phenomenon in Memorization

- A recent comment on *Superposition, Memorization, and Double Descent* observed that problems with `m = 2` hidden dimensions occasionally have data points that arrange themselves on **two circles of different radii**.
- The team believes the specific phenomenon is likely a quirk of optimization in 2D, **but flags it as "an interesting case study in the geometry of superposition and memorization."**

## Section 6: Weight Superposition

- Standard framing: features `X*` are put into superposition `X` via a map `U`.
- That picture doesn't help reason about **what kinds of computation a neural network can do while in superposition**. "We know that some kinds are possible — but what?"
- **Useful re-framing:** reason about **how weights are put in superposition.** Given two layers `X`, `Y` (in superposition under `U^X`, `U^Y`), there exist "ideal weights" `W*` between features for computing the second layer from the first. When the layers are put in superposition, **the ideal weights must also be mapped into superposition.**
- Concretely: want `e_i^T W* e_j = (U^Y_i)^T W U^X_j`. Decomposing the ideal weights gives:

  ```
  W* = Σ_{i,j} W*_{i,j} e_i ⊗ e_j  →  Σ_{i,j} W*_{i,j} U^X_i ⊗ U^Y_j  ≈  W
  ```

  Equivalently, the map is a **tensor product**: `U^W = U^X ⊗ U^Y`.
- **Interference between weight superposition entries.** Two weights `W*_{i,j}` and `W*_{k,l}` have interference governed by `⟨U^W_{i,j}, U^W_{k,l}⟩_F = ⟨U^X_i ⊗ U^Y_j, U^X_k ⊗ U^Y_l⟩_F`.
- **Key contrast with feature superposition:** "weights appear able to have **'constructive interference' which is helpful**, in contrast to feature superposition which always seems harmful."
- "All of this is just preliminary thinking on this question, but it seems to give us a tool for reasoning about what weight matrices are possible to represent in superposition, and thus what kinds of computation it's possible to do while in superposition."

## Section 7: Attention Head Superposition

- In *Toy Models of Superposition*, simple networks were shown to represent more features than they have neurons when features are sparse. **The team conjectures something analogous happens with attention heads.** "Attention circuits" and "attentional features" can be stored in **superposition over attention heads.**
- **Definitions.** **"Attentional feature":** a relationship between pairs of tokens corresponding to a linear combination of attention heads attending between that pair. **"Attentional circuit":** the overall computation implemented by an attention head — in the one-layer case, this is **skip-trigrams** ([A]…[B] → [C]).
- **Restricted scope for this update:** skip-trigrams as the basic attentional circuit. "We think there are more general kinds of attentional circuits, but they seem sufficient to demonstrate attention superposition."
- **Experimental setup.** Toy models — small one-layer transformers with trivial embeddings and unembeddings — trained on token sequences chosen uniformly except for **over-representing certain skip-trigrams.**
- **Focus on "OV-incoherent" skip-trigrams.** These attend from multiple different tokens back to a single token, **with the output depending on the token attended from.** "A single attention head cannot implement multiple such skip-trigrams without introducing errors in its output, because the OV circuit does not know which token is being attended from."
- **Finding.** "When the ground truth contains more incompatible trigrams than there are attention heads, models resort to placing them in superposition across heads. Above, each trigram is encoded in superposition between at least two attention heads."
- **Methodological implication.** "These results suggest caution in studying the role of a single attention head in isolation, as circuits implemented in superposition can appear misleading when only partially interpreted."
- **Scaling behavior.** Wiring diagrams are simple for small numbers of skip-trigrams but "rapidly become too complex to read as the training data become more complex. Despite this, we see tantalizing evidence of beautiful geometry underlying even cases with many skip-trigrams, which we are excited to investigate further."

## Section 8: Feature Manifold Toy Model

- Standard toy-model framing: discrete features, study how an autoencoder represents them. **"But in real life, features may lie on a manifold, where nearby features respond to similar data."**
- **Empirical pattern:** in many cases, neural networks model a manifold with **families of equivariant neurons** representing the manifold in terms of **discrete units** rather than representing the manifold directly. Example: vision-model **curve detectors** (Cammarata et al.) — instead of a single neuron whose activation represents curve angle, or two neurons for sine/cosine of angle, the network has ~10 neurons each responding to curves in a specific range of orientations. Analogy: "**value coding" vs "variable coding"** distinction in neuroscience (Thorpe 1989).
- **Setup.** ReLU-output problem from *Toy Models*. Instead of independent features, have many features arranged around a circle with equal angular spacing. Fix a **length scale `ℓ`**. Generate a data point: pick a random angle `θ` and activation magnitude `m`. The feature `x_φ` at angle `φ` around the circle activates when `φ` is "close" to `θ` (relative to `ℓ`):

  ```
  x_φ = m cos((φ − θ)/ℓ)   if |φ − θ|/ℓ ≤ π/2
       = 0                  otherwise
  ```
- **Empirical phenomenon:** as `ℓ` varies, observe how features are embedded. The phenomenon of **"emergent discretization"** — the model represents the manifold in discrete chunks — appears across a variety of problems. "It may be that 'emergent discretization' is the thing we mean when we talk about features."
- **Caveat.** "We've seen some hints that the smallest length scale discretization may be an optimization failure. Additional research is needed to understand this phenomenon."

## Section 9: New Comments Digest

The team highlights recently added comments on prior Transformer Circuits papers, since these are often submitted significantly after the fact and might not be seen:

### A Mathematical Framework for Transformer Circuits
- *Summary of Follow-Up Research* — Chris Olah
- *Correction: Attention Head Composition Diagram* — Chris Olah

### In-context Learning and Induction Heads
- 2 older comments

### Toy Models of Superposition
- *Replication* — Spencer Becker-Kahn
- *Replication* — Marius Hobbhahn
- *Engineering Monosemanticity in Toy Models* — Adam Jermyn, Evan Hubinger, Nicholas Schiefer
- *Fractional Dimensionality and "Pressure"* — Tom Henighan, Chris Olah
- *Extracting Features with Sparse Autoencoders* — Lee Sharkey, Dan Braun, Beren Millidge
- *Linear Representation in Othello* — Neel Nanda
- 3 older comments

### Superposition, Memorization, and Double Descent
- *Replication* — Marius Hobbhahn
- *Re: Data Dimensionality of MNIST* — Marius Hobbhahn
- *Optimization Failures in 2D* — Chris Olah, Tom Henighan
- 4 older comments

## Section 10: Our Recent Publications

The team lists smaller papers published in the months leading up to this update:

- **Superposition, Memorization, and Double Descent**
- **Privileged Bases in the Transformer Residual Stream**
- **Superposition, Compositionality, and Distributed Representations**
- **Interpretability Dreams** — a "perspective" article released alongside this post.

## Section 11: Research By Other Groups

Curated selection of external work the team flags as potentially of interest.

### On the Nature of Representations

#### Linear Representations

- "One of the most fundamental assumptions we personally tend to make in studying neural networks is **the linear representation hypothesis: neural network features are represented by directions.** While this is a common hypothesis, it isn't known to be true."
- **Li et al. / Nanda Othello back-and-forth** is "perhaps the strongest evidence yet **from a Popperian perspective**: the linear representation hypothesis made a prediction which was contrary to evidence at that point, and was then validated (see Neel Nanda's comment here)." The team highlights it as "an example of excellent scientific discourse and the evidence it seems to provide for a question of very broad significance to the field."
- **Other supporting work.** Turner et al.'s **activation-addition / vector-arithmetic** controls of language models; Gurnee et al.'s linear-probe work; and broadly all the papers in the "What Features Exist Inside Language Models?" section below.

#### What Features Exist Inside Language Models?

- "Our goal is to understand language models. While it's often tempting to emphasize methods or theories, **the bread and butter of mechanistic interpretability research must be something similar to the study of anatomy in biology: characterizing features and circuits that exist in language models.**"
- Highlighted papers: **Yun et al., Gurnee et al., Bills et al.** — qualitative results on what features exist inside language models.

#### Superposition (external follow-ups)

- **Sharkey et al.** decode superposition in real models using sparse autoencoders.
- **Yun et al.** apply dictionary learning to transformer residual streams and recover many interpretable features.
- **Gurnee et al.** apply sparse linear probes to transformers; find **evidence of low-level linguistic features represented in superposition over small sets of neurons.**
- **Lindner et al.** created a tool to **compile programs into transformers using superposition.**
- **Jermyn et al.** explore approaches to **encouraging monosemantic neurons.**
- **Scherlis et al.** examine superposition **from the perspective of constrained optimization.**
- **Hobbhahn** published two posts extending the team's investigation of superposition and memorization.
- Highlight from Hobbhahn's posts: "some models seem to have a kind of **'shifted superposition'** where the model shifts data points to avoid ReLU. This is contrast to the intuition one might naively have that ReLU would in fact anchor the superposition at 0 due to its special behavior there."

#### Othello & World Models

- **Li et al.** and **Nanda** used probes to provide evidence that language models trained to play Othello have **an internal representation of the state of the board.** "This is both a nice example of progress in mechanistic understanding, and is also perhaps an example of how mechanistic interpretability can help us have more productive dialogues about neural networks."

### Larger-Scale Structure

- **How is factual knowledge retrieved?** A recent paper by **Geva et al.** continues the **activation-patching** line (Meng et al.). Where prior work showed attention heads move information from a subject token, this paper suggests **the OV circuit of attention heads can also transform that information** (e.g., reading in a country and writing out its capital).

### Methods

- **Activation Patching Continues.** Geva et al.'s work is the most recent piece in the activation-patching methodology line started by Meng et al.
- **Automated Interpretability.** **Bills et al., "Language models can explain neurons in language models,"** — proof of concept for automating parts of mechanistic interpretability. Caveat raised by the team: "Do we really want our auditing of AI models to depend on trusting an AI model to help us with auditing? A critical question is whether alternative approaches to addressing the scalability problem can be found. Either way, this kind of method seems helpful in the meantime."
- **Attribution Patching.** **Neel Nanda** describes a method called **"attribution patching"** developed in collaboration with several members of the team. **Gradient-activation-product attributions** to intermediate computations were "quite useful for investigations in the vision context (see *Building Blocks of Interpretability*), and seems helpful as a way to investigate larger models." Pay attention to Nanda's cautionary notes on **when this works, especially the section on LayerNorm** ("We can file this as reason #78 for why interpretability researchers hate LayerNorm.").

### Mechanistic Interpretations of Learning Dynamics and Scaling

- **Can we explain learning dynamics and scaling laws in terms of circuits?** "We know that **induction heads cause a loss bump in training when they form**, and likely cause a bump in scaling laws. This suggests the tantalizing possibility of a **deep bridge between the microscopic world of mechanistic interpretability and the more macroscopic topics of learning dynamics and scaling laws.**"
- **Quanta.** **Michaud et al.** propose a theory of scaling in terms of **"quanta"** — discrete behavior patterns that reduce loss — along with an algorithm for discovering them based on gradients. "A natural hypothesis is that these behavioral quanta mechanistically correspond to circuits, just as the 'induction bump' in-context learning behavior corresponds to induction head circuits."
- **Mode Connectivity.** **Lubana et al.** and **Juneja et al.** find an empirical relationship between generalization strategies (and likely underlying mechanisms) and **linear mode connectivity** in the loss landscape: models with different generalization properties appear to have a **loss barrier separating them** if one linearly interpolates in parameter space.

### Grokking

- **Reverse Engineering Grokking, Fourier Transforms & Universality.** In *Progress Measures for Grokking via Mechanistic Interpretability*, **Nanda et al.** reverse engineered a neural network doing modular arithmetic which turned out to be using **Fourier transforms**, and linked this to grokking behavior. Follow-up: **Chughtai et al.** find that networks trained on more general **group operations** learn to use **group representations** (a noncommutative generalization of the cyclic-group Fourier transform). "Interesting both as a compelling example of reverse engineering simple models, and also as evidence for the universality hypothesis."
- **Why does grokking occur?** **Liu et al.** find a systematic relationship between **weight decay and the length of time it takes for grokking to occur.** "First the model finds a memorizing solution whose weight matrix has very large norm, and grokking occurs when the model weights shrink to the size of the generalizing solution." The team relates this to **Bartlett's classic result** that feed-forward networks with small weight norm generalize well, and to their own observations on memorization mechanisms in toy models.

### Other Results

- **Neuroscience Parallels** going both ways:
  - **High low-frequency detectors.** **Ding, et al.** found novel neurons in mice quite similar to high-low frequency detectors found in vision models.
  - **V4 & early-mid vision.** **Willeke, et al.** found a variety of parallels between neurons observed in primate V4 and findings in early vision for InceptionV1.
  - "The growing body of parallels, and the fact that they're going in both directions, seems suggestive of a genuine, deep connection. It also seems like evidence for a very strong version of the **universality hypothesis**."
- **Behavioral Control of GPT with Activation Addition.** **Turner et al.** demonstrate they can control language models by **adding vectors to activations**, defined by **arithmetic on activation vectors**. Extends earlier work on RL agents navigating a maze. "It's interesting to speculate what the mechanism is — are they controlling low-level features related to a topic, high-level topic/theme features, 'motor neurons' that directly implement behavior, or something else? More generally, it's another piece of evidence for the linear representation hypothesis."
- **Hierarchical Skip-Trigrams.** **Buck Shlegeris** constructed an example of "hierarchical skip-trigrams" (Neel Nanda's term) — one-layer models using skip-trigrams to express computation one might not have naively expected.
- **Decision Transformer Interpretability.** Two articles (part 1, part 2) by **Bloom and Colognese** take a mechanistic approach to decision transformers in a grid world.
- **Sparsity and Modularity.** **Liu et al.** explore encouraging sparsity and modularity with a **weight-sparsity penalty** that penalizes weights between neurons that are far apart (analogous to **wire-length minimization in neuroscience**). They find striking sparse graphs for arithmetic, group multiplication, and in-context learning.
- **Mechanistic Interpretability Challenges.** Back in February (2023), **Stephen Casper** posed several challenges to mechanistic-interpretability practitioners (similar to OpenAI's 2019 "auditing game"). **Stefan Heimersheim and Marius Hobbhahn** took up the challenge and solved the first one.
- **Learning Materials.** **Neel Nanda** has been producing a wide range of resources for getting started in mechanistic interpretability — videos walking through different papers, videos explaining transformers, and a list of open problems. Separately, **TheMcDouglas** produced a nice illustration of induction heads.

## About / editorial framing

- Published **May 24, 2023**.
- Different sections have different authors. **Edited by Chris Olah, Josh Batson, and Shan Carter.**
- Editorial caveat: "Informal notes allow us to publish ideas that aren't as refined and developed as a full paper. Mistakes are very possible! We'd ask you to treat this note as more like some ideas a colleague is informally sharing with you, or a typical internet blog post, rather than a paper."

## Open questions / limitations explicitly flagged

- **No agreed-upon definition of "feature."** Several previous definitions seem unsatisfying; the "simplest factorization of activations" definition is a working proposal; "we expect our exact formulation of this to change as our investigation continues."
- **Dictionary learning vs sparse autoencoder tradeoffs.** Dictionary learning may search too broad a space (hallucinating extra features); sparse autoencoders find truer features but are "more fragile and sensitive to hyperparameters." Open: find an approach with both virtues.
- **Non-zero-centered representations.** Real activations may follow `A = SD + b`; standard dictionary-learning algorithms break here without adaptation. Hobbhahn's "shifted superposition" observation suggests this is empirically real.
- **Why feature pressure changes geometry so much** is puzzling — possibly noise from tiny unrepresented features, possibly "epsilon features" in superposition.
- **"Two circle" 2D memorization** is likely an optimization quirk in 2D.
- **Attention-head superposition wiring diagrams** become too complex to read at scale; rich underlying geometry remains for future investigation.
- **"Emergent discretization"** in feature-manifold toy models may have an optimization-failure component at the smallest length scales.
- **Inconclusive ad-hoc superposition experiments** point toward systematic, infrastructure-heavy investigation as the path forward.

## Named concepts / techniques / artifacts

- **Approach 2 to superposition** = **dictionary learning on activations of a trained, dense model.** Stated as the team's primary research direction post-*Toy Models*.
- **"Features as the simplest factorization of activations."** Working definition proposed here.
- **MMCS score (Sharkey et al.).** Metric for evaluating sparse factorizations when the ground truth is known.
- **"Compressed sensing may be too strong"** worry — neural-network feature retrieval must be cheap (≤1 layer), constraining the algorithm class for `S` in `A = SD`.
- **"Shifted data point superposition"** (Hobbhahn) — models shift data points to avoid the ReLU floor.
- **Sparse autoencoders (Sharkey et al. setup).** Named explicitly as a candidate solution with countervailing trainability concerns.
- **Feature pressure** (ratio: features model would represent / dimensions available).
- **"Two circle" memorization phenomenon** (`m = 2`).
- **Weight superposition** as `U^W = U^X ⊗ U^Y` tensor product; allows **constructive interference** (unlike feature superposition, which is "always harmful").
- **Attentional features / attentional circuits.** Linear combinations of attention heads attending between pairs of tokens; **OV-incoherent skip-trigrams** as the diagnostic class.
- **Attention head superposition.** Skip-trigrams in superposition across heads when the ground truth contains more incompatible trigrams than heads.
- **Feature manifolds** and **emergent discretization.** Manifolds represented as families of equivariant discrete units (analogous to vision-model curve detectors); **value vs variable coding** (Thorpe 1989) analogy.
- **Linear Representation Hypothesis.** Named explicitly: "neural network features are represented by directions." Flagged as fundamental but not yet known to be true. Li/Nanda Othello back-and-forth flagged as Popperian validation.
- **Attribution patching** (Neel Nanda).
- **"Quanta" theory of scaling** (Michaud et al.).
- **Universality hypothesis** — strengthened by neuroscience-parallel discoveries running in both directions.
- **Activation addition / vector arithmetic on activations** (Turner et al.) — supporting evidence for linear representation.
- **Hierarchical skip-trigrams** (Shlegeris / Nanda).
- **Wire-length minimization–style weight sparsity penalty** (Liu et al.).
- **"Mechanistic Interpretability Challenges"** (Casper) auditing-game-style protocol.

## References to prior Anthropic work and contemporaneous releases

- **Predecessors (cited or commented on in the update):**
  - *Toy Models of Superposition* (the paper that introduced "Approach 2" as a way to extract features from superposition by dictionary learning on trained-model activations).
  - *A Mathematical Framework for Transformer Circuits* (the paths-of-length-k algorithm referenced indirectly via comments digest).
  - *In-context Learning and Induction Heads*.
  - *Superposition, Memorization, and Double Descent* (the "Two Circle" comment expands on this).
  - *Privileged Bases in the Transformer Residual Stream* (listed under "Our Recent Publications").
  - *Superposition, Compositionality, and Distributed Representations* (listed under "Our Recent Publications").
- **Contemporaneous release:** ***Interpretability Dreams*** — "perspective" article released alongside this post.
- **Direct successors (not yet ingested at time of writing; this update predates them by months to years):**
  - *Towards Monosemanticity: Decomposing Language Models With Dictionary Learning* (2023-10-05) — productionizes "Approach 2" with SAEs on a one-layer transformer; >4,000 features from a 512-neuron layer.
  - *Decomposing Language Models Into Understandable Components* (2023-10-05) — public-facing announcement of the same result.
  - *Circuits Updates – April 2024* (2024-04-26) — post-*Towards Monosemanticity* SAE training recipe; ablate-and-amplify causal validation.
  - *Mapping the Mind of a Large Language Model* (2024-05-21) — *Scaling Monosemanticity* in Claude 3 Sonnet.
