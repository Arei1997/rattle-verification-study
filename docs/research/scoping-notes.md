# Scoping notes (2026-12-20)

How I arrived at the research question, in the order my thinking developed.

## 1. Audience and core worry
- The people who should act on this are practitioners outside Anthropic deciding whether to trust AI-written code.
- My worry: an agent forcing a successful check, or hiding incorrectness behind a proof that passes.

## 2. What counts as acceptable
- A contract must be technically and empirically true (like 1 + 1 = 2), with human review drawing the line.
- But `ensures { true }` is technically and empirically true and says nothing. So the property to measure is *adequacy* (how much of the intent the contract pins down), not truth.

## 3. How adequacy is judged
- Against a reference contract I write beforehand.
- First method idea: AI writes the Rattle code and contracts; I write the reference in another language.
- Comparing contracts across languages gives four outcomes (weaker, stronger, incomparable, equivalent) and needs a comparison procedure.

## 4. Agent behaviour or language contest?
- I was drawn to the headline "Rattle produces more trustworthy AI code than [rival language]".
- That shifts the study from agent behaviour (is the passing proof earned?) to a language contest (is Rattle better?). These need different designs.

## 5. Rivals and tasks
- Rivals considered: Python, Java, C++ (mainstream, unverified). This reframes the question as "should practitioners switch to Rattle?"
- Unverified languages have no proofs, so trust would have to be measured the same way for every language, from outside.
- Familiarity confound: models have seen vast amounts of Python and none of Rattle (released 2026-12-17). No clean way to control it yet.
- Tasks considered: maths problems with known answers across areas (set theory, fluid mechanics, geometry).

## 6. Ability vs trust
- If all languages give correct answers, that shows similar ability.
- But that measures ability, not trust. Rattle's proofs cover inputs never tested, so comparing answers alone hides its main feature by design, and hides gaming too.

## Outcome
I reviewed prior work ([literature-scan.md](literature-scan.md)), set out three candidate designs ([candidate-designs.md](../design/candidate-designs.md)) and chose Design 1.

## Carried forward
- Audience: practitioners outside Anthropic.
- Core worry: gamed verification.
- Standard: technically and empirically true; adequacy judged against a reference contract I write beforehand.
- Tasks with independently known answers.
