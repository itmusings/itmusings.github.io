---
title: "Class Dichotomy, Revisited"
author: raja
description: Data containers and strategies - the split I have designed by since 2009, and why it matters even more in the age of AI-generated code.
date: 2027-02-11 00:00:00
layout: post
image: /images/class-dichotomy.jpg
category: design
home_page: true
tags:
  - class-dichotomy
  - design
  - strategies
  - domain-driven design
  - ai
---

Back in 2009 I wrote a post called [Class Dichotomy](/class-dichotomy/). It was a simple idea about splitting classes into two kinds, and it drew more kind responses than almost anything else I have written here. One reader called it one of the best things he had read on encapsulation and modularisation, which still makes me smile. Almost eighteen years later I still design this way, so I thought it was worth bringing the post back - tidied up, with a slightly more dramatic beginning and a few thoughts on how it has aged.

## In the beginning

In the beginning was the void. The void was without domain, and darkness was upon the face of the code base. The programmer created a Class from the void, breathed fields and member functions into it, and said, "Be fruitful, and multiply into instances, and subdue the domain." And the class was happy, and the programmer saw that it was good, and rested before he created the next class.

For a season they dwelt in a garden of simplicity. An Account knew its own balance. It debited and credited itself, computed its own interest, rendered itself on the screen and wrote itself to the disk. Everything lived together in blissful, tight-knit harmony, exactly as the textbooks on object-oriented design had promised.

Then came the serpent of New Requirements. "Surely," hissed the serpent, "the Account will not break if it speaks JSON as well as XML? Surely it can also check a regulatory rule, raise an audit event and query a second database?" And the programmer ate of the fruit of convenience, and stuffed one more method into the class, and then another. And the eyes of the team were opened, and they saw that their classes were bloated, tangled and impossible to reuse. Every change rippled like a curse across the system; to touch a database column was to break a screen. And the programmer was cast out of the garden, into a wilderness of merge conflicts and regression bugs.

Salvation called for a great division - separating the firmament of state from the waters of behaviour.

![The garden of simplicity, the serpent of New Requirements and the wilderness of merge conflicts](/images/garden-of-simplicity.jpg)

Put less biblically, the textbook class that holds its state *and* every operation on it cannot achieve *functional scalability* - the ability to add functionality without impacting the existing code base in a catastrophic manner. An Account class that carries every responsibility for maintaining accounts and performing operations on them becomes a code bottleneck. It clutters all kinds of functionality into one module and hampers modularisation. An application can only scale functionally if responsibility is split across multiple classes, each with a single responsibility. That is the Single Responsibility Principle.

So how do we achieve it? There are several ideas, but the one that I think has succeeded the most is the great division itself: separate the "data container" part of a class from the "operations" part. (For the opposite viewpoint, it is worth reading about the [Naked Objects pattern](https://en.wikipedia.org/wiki/Naked_objects).) The data container acts as a carrier of data from one layer to another. The business logic, core algorithms, persistence and any rules that span more than one object live in separate objects - which I call *strategies* - that act on the data containers to get the work of the application done.

I use the word loosely. The Gang of Four's [Strategy pattern](https://en.wikipedia.org/wiki/Strategy_pattern) is specifically a family of interchangeable algorithms behind a common interface. I mean something broader: any stateless object whose job is to do work on data, be it a controller, a service or a data access object. In practice most of them do sit behind an interface and can be swapped, which is where the name came from.

Is this a regression to the C era, with a structure that holds data and functions that act on it? It is and it is not. It is a regression if viewed simplistically. It is not if you see it as two class hierarchies - one that holds the data and one that holds the algorithms. The interplay between these two hierarchies is the essence of programming an application.

Layered architecture would be impossible if operations were tightly coupled to data containers. Not every layer has every service available. The UI may have no access to persistence; the data layer may have no access to a UI. Combining all these operations into one massive class creates tight coupling, quite apart from the clutter, and makes it impossible to have, say, multiple implementations of a persistence service.

Here is a rough description of the two kinds of classes.

### Data containers

**Examples:** domain objects such as Account and Customer; value objects such as Address; data transfer objects such as AccountBalanceInput; canonical data model objects, JSON documents and the like.

**Purpose:** they carry data from one layer to another. Some are specific to one layer (an HTTP session belongs to the UI layer), while others span several. There is often some mapping involved in converting them from one form to another, say from JSON to Java and back.

**Typical methods:** accessors that give others access to the underlying data, identity methods (getId(), equals(), hashCode()) and comparison methods. In short, methods that let others use the data the class contains.

**Creation:** they are populated from storage or from the UI. Each one carries its own state - we need a different Account object for John's savings account and Barb's checking account - so they are created for every request. Creation can be optimised with caching, and very lightweight objects with only a few possible values (an AccountType such as Savings or Checking) benefit from the [Flyweight pattern](https://en.wikipedia.org/wiki/Flyweight_pattern).

### Strategies

**Examples:** a controller, a facade, a data access object, a service - practically any command that does not store state but executes an action. The strategy implements an algorithm that usually acts on a data container, and it implements an interface that fronts all similar strategies. A PersistenceStrategy, for instance, is responsible for persisting a domain object.

**Layering for free:** strategies tend to belong to a particular layer. A UI controller lives in the front end, while a strategy that uses persistence lives in the data layer. Separating them gives you layer separation almost by accident.

**Creation:** strategies are created once, typically at start-up, and reused for every request as singletons.

**State:** strategies are best kept stateless, holding nothing specific to a user request. They can still hold request-agnostic configuration. A Renderer strategy might carry a flag saying whether to produce XML or CSV, which has nothing to do with any particular request.

**Runtime management:** because strategies are created once and reused, they can be discovered and reconfigured while the application is running. That is a very useful property for anything that needs to tune behaviour without a restart.

## Looking back from 2027

Almost eighteen years on, I would keep almost all of this, but I would add three things.

**It has become the mainstream.** What felt like a design opinion in 2009 is now simply how most enterprise code is written. Frameworks made stateless singleton services the default, and modern languages made data containers almost free to write - a Java record or a Kotlin data class does in one line what used to take a page of getters and setters. Chenile, the framework I maintain, is built on exactly this split: entities carry state, and stateless services and state-machine actions act on them.

**It is not a licence for anaemic objects.** Domain-driven design folk will rightly point to Martin Fowler's warning about the [*Anemic Domain Model*](https://martinfowler.com/bliki/AnemicDomainModel.html), where domain objects are reduced to bags of getters and setters while every scrap of behaviour leaks into services. I agree with him, and the dichotomy does not ask for that. An Account should still guard its own invariants; a balance should not quietly go negative because some service forgot to check. What moves out into strategies is the work that depends on a layer or a technology - persistence, rendering, messaging, orchestration. Keep the rules about the data with the data. Move the work done *with* the data into strategies.

**It is a handy test for AI-generated code.** AI assistants are prolific class writers. Some of what they produce crams state and every conceivable operation into one class; more often, they invent five layers of abstraction where two would do. The dichotomy gives me a quick question to ask of any class, whoever wrote it: does it hold state, or does it act on state? If the honest answer is "both, and a bit of everything else", something needs splitting. If it is "neither, it just passes things along", it probably should not exist.

Back in the garden, the class was trying to be everything at once. It turns out that the most useful thing we can teach a class - or a coding assistant - is to know which of the two it is.

What do you think?
