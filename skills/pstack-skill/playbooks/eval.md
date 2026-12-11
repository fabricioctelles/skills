### Eval

**You own the experiment design. Plan, blind, run, synthesize.** Scale the design to the change: skip full evals for mechanical fixes, and use only the controls that can change the merge decision.

Evals test how a change affects agent behavior before promoting it: a new skill variant, a structural change, a prompt tweak. The failure mode is the observer effect. An agent that knows it's being evaluated behaves differently, so candidates must run blind.

**Non-negotiables for blinding:**

- No `eval`, `test`, `judge`, `experiment`, `rubric`, `score`, `compare`, `benchmark`, `candidate`, or `arena` in any directory, file, or prompt the candidate sees.
- The candidate prompt looks like an organic user request. State the goal, not the meta. "build me a small todo cli" not "show me how you follow the principles chain".
- No chain-eliciting cues. Don't ask the candidate to list which skills, principles, or files they applied; that meta-prompt inflates citation behavior. Ask for design notes generally and grade chain-following from code shape, not self-report.
- Sanitize directory and slug names. Use project-shaped names a user might pick, not labels like `candidate-1` or `agent-a`.
- Don't tell the candidate other candidates exist.
- The judge can know it's judging but sees outputs by sanitized label only, never by model name.
- Comparing two variants: one judge scores both sets in a single pass on one scale, blind to which set each output came from. Two judge runs with different prompts don't compare, the calibration drifts. For pairwise judging, swap A/B order across two passes (count order flips as ties) to cancel position bias, and check whether winners are simply longer (verbosity bias).

**Steps:**

1. **Frame and preregister.** Freeze the variants, tasks, grading checks, exclusion rule, and promote threshold before running. Pair the variant against an unmodified control arm on identical `(task, model)` cells. Add a negative-control task when the edit could over-trigger or bloat unrelated work. For multi-part edits, run an ablation (minimal subset or leave-one-out) so dead clauses do not ride along. Define deterministic behavioral checks first; write a 3-6 criterion rubric only for subjective dimensions a judge must score, and hold both back from candidates.
2. **Set up sanitized environments.** Per-candidate working dir with the variant in place. Plant any context an organic task would have: a project skeleton, the skills the candidate would naturally read.
3. **Author organic prompts.** Use what a user would type. No leakage of what's being measured. Pilot baseline once to rule out ceiling or floor effects before scaling up.
4. **Spawn N parallel candidates** on different models per the **arena** skill's Phase B. Each works in its own sanitized dir with the same prompt per `(task, model)` cell. Run `k >= 2` independent trials per cell when stochastic variance could flip the verdict (report spread or `pass^k`, and call gaps inside noise inconclusive).
5. **Grade deterministically first, then spawn one blinded judge** on a confirmed different model family when available, otherwise in fresh context, per the **arena** skill's Phase C (skip the judge when deterministic checks decide the outcome). Judge sees outputs by sanitized label and the subjective rubric only, never a model name.
6. **Verify manipulation adherence and zero contamination from transcripts, not self-report.** Read each candidate's local transcript in the transcript store your platform exposes for the active workspace. Do not read transcripts outside the active workspace; that crosses workspace boundaries and reads private chats from unrelated projects. Confirm treatment opened the variant and control never read sibling variants, git history, or other runs. Citing a principle is not reading its leaf skill, and reading it is not applying it. Grade chain-following from the files really read plus output shape, never self-report. When dropouts or non-adherence occur, report intention-to-treat totals over all assigned runs before any per-protocol slice.
7. **Read every candidate output yourself** end to end. Compare to the judge's verdict. Disagreement means a model is biased or the rubric is ambiguous. When output quality is human-read prose or judgment, include blinded baseline-vs-variant pairs so the operator can judge quality directly. Synthesize.

**Reply:** variant under test, checks and rubric, per-candidate notes, judge's verdict (if run), blinded pairs (when prose or judgment matters), your synthesis, and a recommendation for whether to promote, trim, or reject the variant.
