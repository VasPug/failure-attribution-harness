# Improving Agent Failure Attribution Through Inference-Time Harness Design

Independent exploratory research by Vasanth Pugalenthi, using the [Who&When Pro benchmark](https://github.com/ag2ai/whowhen_pro).

## Research question
Can inference-time evidence gathering and iterative review improve failure attribution while holding the underlying model and source inputs fixed?

## Experimental design
The three conditions are the upstream all-at-once baseline, AgentRx-inspired evidence gathering, and RAFFLES-inspired iterative review. The pilot uses Qwen3.5-122B-A10B through OpenRouter, 24 short text traces and six disjoint development task groups. Error-mode macro-F1 is primary; agent, step and joint accuracy, completion, cost and latency are secondary. The conditions are not compute-matched.

## Evidence and status
The original November 15 verification records 45 passing tests, two skips, prompt parity across 6,257 text traces, and 72 synthetic condition-case completions. Synthetic results test orchestration, not model accuracy. Later implementation revisions changed the experiment identity; live performance metrics are not verified here. No claim of improvement is made.

## Reproduction and provenance
The original [research branch](https://github.com/VasPug/whowhen_pro/tree/codex/judge-harness) contains the integrated experiment and its [quickstart](https://github.com/VasPug/whowhen_pro/blob/codex/judge-harness/docs/judge-harness-quickstart.md). The upstream baseline is pinned to `2c0d925a224a0a207cdd9669ffed5db911d19abd`. Upstream code and datasets are not claimed as original contributions. The upstream package metadata declares MIT, but a standalone license file was not found; redistribution of upstream code is avoided.

## References
- Liu et al., [Who&When Pro: Can LLMs Really Attribute Failures in AI Agents?](https://arxiv.org/abs/2607.09996), 2026.
- [Benchmark dataset](https://huggingface.co/datasets/Leoxx/whowhen_pro).
- AgentRx and RAFFLES are inspirations for adapted experimental conditions, not claims of faithful reproductions.


## Run the extracted research implementation

The upstream package is required; the repository contains only the added research files. Use the bootstrap script to create an isolated checkout of the pinned upstream, overlay the experiment, and run its launcher.

```bash
bash bootstrap.sh --offline
# For live evaluation, omit --offline and supply your own OpenRouter key.
```

See [quickstart](docs/judge-harness-quickstart.md), [verification notes](docs/judge-harness-verification.md), and [experimental design](docs/superpowers/specs/2026-11-15-judge-harness-experiment-design.md). The bootstrap has not been execution-tested in this repository.
