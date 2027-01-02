---
title: Buridan's Donkey and the Tech Stack
author: raja
description: Why enterprises starve between two bundles of hay, and how to stop comparing and start building.
date: 2027-04-29 00:00:00
layout: post
image: /images/buridans-donkey.jpg
category: architecture
home_page: true
tags:
  - architecture
  - decision making
  - tech stack
  - musings
---

Many of us know the parable of Buridan's donkey. A hungry donkey stands exactly halfway between two identical bundles of hay. It has no reason to prefer one over the other, so it cannot make up its mind, and it starves to death between them.

We grin at the story and move on. Yet this is exactly the state of affairs inside many enterprises today.

### A donkey with a long history

Before we get to the enterprise, a small confession on behalf of the donkey. It doesn't actually appear anywhere in the surviving writings of Jean Buridan, the fourteenth-century Parisian philosopher whose name it carries. The idea is far older. Aristotle used it in *On the Heavens* to poke fun at a silly argument, comparing it to a man who is just as hungry as he is thirsty, placed between food and drink, and who must therefore stay where he is and starve. Buridan's critics seem to have borrowed the image, swapped the man for a donkey, and pinned it on him. Spinoza took the question seriously in his *Ethics*. He admitted that a man in that position might well starve, and when asked whether such a man should be considered an ass rather than a man, he confessed that he did not know!

So philosophers have been laughing at this poor animal for well over two thousand years. We architects have simply found new ways of feeding it.

### Two bundles of hay

Kafka or RabbitMQ? Postgres or Mongo? REST or gRPC? Spring or Node? Faced with choices like these, teams fall into months of analysis paralysis. There are proofs of concept, comparison matrices, vendor presentations and benchmark shoot-outs. Feature delivery stalls while everyone debates which haystack has the better benchmarks.

The irony is that the two bundles are usually very close. Both options are mature, both have large communities, and both are running happily at companies far bigger than ours. The debate goes on precisely *because* they are so evenly matched. If one were clearly better, somebody would have picked it in a day.

### Refusing to choose

Worse, when a team finally breaks the deadlock, it often does so by refusing to choose at all: "Let every team pick its own stack." It sounds like empowerment. Six months later, someone has to be called in to untangle five overlapping tools doing exactly the same job, each with its own upgrade cycle, its own security patches and its own small band of experts who cannot move to any other team.

I wrote about this pendulum back in 2015, in [On the Design of Software Organizations](/on-the-design-of-software-organizations-balancing-autonomy-with-governance/). Autonomy is a wonderful thing for a team's backlog and its code. It is a poor thing for the tech stack, which is the one layer where the whole enterprise pays for every extra choice. (I came back to it recently in [the autonomy pyramid](https://ajapros.com/insights/autonomy-pyramid/), where the top of the pyramid simply says: standardise.)

### Even the circuits have this problem

Here is something that I find delightful. Leslie Lamport, of distributed systems fame, wrote a paper called *Buridan's Principle*. It shows that the donkey lives inside our hardware too. Any device that has to make a discrete choice (this signal or that one, a zero or a one) based on an input that can vary continuously cannot be guaranteed to decide in a bounded amount of time. If the two inputs are close enough, the circuit can hover between them, undecided, for longer than you would like. Hardware engineers call it metastability.

And how do they deal with it? Not by trying to find the perfect answer. They give the circuit a deadline, let it settle on either answer, and design the rest of the system so that either answer is acceptable. That, I think, is exactly the lesson for the rest of us.

### How to feed the donkey

Having been through plenty of these debates, as an architect and as the person called in afterwards, I have learnt a simple truth: there is no guarantee that you will pick the perfect stack, and it rarely matters as much as you think. What kills momentum is not picking the second-best tool. It is starving while you compare them.

So here is what I suggest:

1. **Give the decision a deadline.** A week or two, not a quarter. If the options are so close that you cannot separate them in two weeks, that itself is the answer: either will do.
2. **Pick the sensible, slightly boring option.** The one your team already knows, the one you can hire for, the one with the larger ecosystem. Benchmarks rarely decide how a system performs; the design around the tool does.
3. **Put a clean boundary around it.** Hide the choice behind a contract of your own, so that the rest of the code talks to "our messaging" and not to Kafka or RabbitMQ directly. Then you are not welded to it for ever if you turn out to be wrong. (This is the same idea that I went on about in [On Modularization](/on-modularization/) all those years ago.)
4. **Write the decision down, with the reasons.** A page will do. Otherwise the same debate comes back every time a new person joins, and the donkey starts starving all over again.

Then stop debating the hay and start building the business.

Where have you seen Buridan's donkey stall a project, and how did you break the tie? Let me know in the comments.
