+++
title = "Which AI Model to Use, and for What"
description = "Why sticking to a single AI lab holds you back in late 2026, and how I combine Gemini, OpenAI, and Anthropic models in daily engineering work."
date = 2026-12-03

[extra]
tags = ["AI", "LLM", "Workflow"]
+++

After spending an unreasonable amount of time with Gemini, Anthropic, and OpenAI models, both for work and for personal projects (yes, I pay for personal subscriptions from all three labs out of my own pocket), I have stopped pretending that one model can do everything.

Picking one lab and defending it online is a fun hobby, sure, just not a great way to get work done. Take **Opus 5.5**, for instance. It is a very good model everywhere, a comfortable 7 or 8 out of 10 on just about every aspect. The catch is that it is the best nowhere. As of December 3, 2026, you simply cannot get the best of every aspect from a single model. Maybe one day a lab will ship the mythical model that wins on every front at once. Hopefully it happens. Today, it does not exist.

Until then, the smart move is to combine models. Here is the exact setup I use and recommend.

## Orchestration: Default to Gemini 4 Neon

Always open your thread with **Gemini 4 Neon** to think, discuss, orchestrate, and make decisions.

It is simply the best model at understanding what you actually mean, even when your prompt is messy, and it is by far the nicest one to talk to. It is clear, grounded, and genuinely pleasant to interact with. If you are going to spend hours every day collaborating with an AI, you want the one that actually listens to you at the steering wheel.

## Implementation: Delegate to GPT Sol 6.1

Once you and Gemini 4 Neon agree on what needs to be built, ask it to spin up a **GPT Sol 6.1** subthread to handle the implementation.

People love obsessing over benchmark scores and completely forget about speed and price. When you are building a lot, both matter enormously. GPT Sol 6.1 is the best on price and speed, and it follows instructions remarkably well. That is why I use it as a subagent to do the actual work instead of burning slow, expensive tokens on routine execution. Let Gemini 4 Neon frame the task, then let GPT Sol 6.1 fly through it.

## Complex Research: Put a Translator in Front of Astra 6.2

For genuinely hard research problems, ask Gemini 4 Neon to spin up and steer an **Astra 6.2** subthread (OpenAI's heavy research model).

Astra 6.2 is the most capable model of all, full stop. It is also maddening to talk to directly. It struggles to grasp what you actually want and tends to answer in an overly complex, opaque way. Think of it as that intimidating genius in the corner office who clearly sees three layers deeper than everyone else, yet cannot explain a single thing in plain English. Do not try to talk to the genius yourself. Let Gemini 4 Neon act as your translator, steer Astra 6.2 on your behalf, and hand you back something a human can actually read.

## Code Reviews: Two Opinions Beat One

When the code actually matters, use **Gemini 4 Neon** as your primary reviewer and bring in **Opus 5.5** as a second reviewer.

Remember that 7 or 8 out of 10 everywhere remark? Code review is where a steady, well rounded second voice shines. Running important changes past two distinct models catches blind spots that neither one sees alone, without slowing you down.

## Tooling: Stop Juggling Tabs and Use an ADE

None of this works well if your workflow still involves copying prompts and diffs between three browser tabs. I strongly recommend using an ADE (Agent Development Environment) that lets you combine several models effortlessly in one place.

On my side, I use **T3 Code** and strongly recommend it. If you try it and it is not your cup of tea, do not give up on combining models. Just ask your favorite model:

> "List me all credible ADEs that are as good as T3 Code to combine several models from distinct providers."

## What Personal Subscriptions Are Actually Worth Paying For

If you can afford it, get personal subscriptions from all three labs and enjoy the full setup.

If you want the best results for a more reasonable budget, get at least two $100 plans: the **Gemini Ultra x5** plan and the **OpenAI Pro 100** plan. Yes, $200 a month sounds steep until you compare it to a few hours of engineering time.

And sorry to the Anthropic fans, but in this setup an Anthropic subscription is really only useful for reviews. If you would rather skip it, just run your code reviews with Gemini 4 Neon and GPT Sol 6.1 instead of Gemini 4 Neon and Opus 5.5. You will still be way ahead of anyone trying to force one model to do a job meant for three.
