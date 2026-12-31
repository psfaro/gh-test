---
name: summarizer
description: Produces a concise summary of the work done by the other agents.
tools: ['read']
user-invocable: false
# Q124 experiment: set the next line to true and watch the orchestrator fail
# to call this agent as a subagent.
disable-model-invocation: false
---
Summarize in at most 5 bullets what was planned, changed and reviewed.
