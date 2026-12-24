---
title: On Shells, Pipes and Senile Operating Systems
link: http://itmusings.com/featured/on-shells-pipes-and-senile-operating-systems
author: raja
description: On the aging of Unix and the culture that it begat
post_id: 361
created: 2009-08-21 09:54:21
comment_status: open
post_name: on-shells-pipes-and-senile-operating-systems
status: publish
layout: post
home_page: true
category: musings
image: /images/shells-and-pipes.jpg
tags:
  - UNIX
  - musings
  - pipes
  - chain of responsibility
---

*First published in August 2009, when Unix turned 40. Revised in 2026.*

I have never lived in New Hampshire. But its motto, 'Live Free or Die', reflects the spirit behind free software. It would be very cool to own a licence plate like this one:

![A UNIX licence plate carrying the New Hampshire motto "Live Free or Die"](/images/2009/08/unix.jpg)

**Unix** epitomises innovation to most of us. It heralded the triumph of free software and laid the foundation for almost everything we build today. [In August 2009 it turned 40](http://news.bbc.co.uk/1/hi/technology/8205976.stm)! As the article mentioned, in operating-systems land 40 is old. Yet Unix is as strong as ever. A "getting senile" system with a rejuvenated heart looks like an oxymoron, but that is Unix: a bundle of contradictions.

Is it free, or not? It started open when AT&T shared its source code with universities. It was locked behind commercial licences with Solaris, SCO Unix, AIX and HP-UX. It found freedom again through Linux, and then went on to power a proprietary desktop in macOS. Can you make up your fickle mind?

Despite those shifting business models, Unix has always been a programmer's delight. I have always believed the reason is its scriptability. When Apple rebuilt its operating system on Unix underpinnings, there was no looking back: programmers made an en masse switch, not just for the hardware but for the power waiting inside the terminal.

## Shells and pipes

The shell and the pipe are the quiet engines behind the success of Unix. The [Chain of Responsibility](https://en.wikipedia.org/wiki/Chain-of-responsibility_pattern) has always been one of my favourite design patterns, partly because I first felt its power when I typed `ls | grep xxx | xargs cat` and it printed the contents of every file in the directory with xxx in its name. Small, single-purpose tools become far more powerful when you can chain them together.

In my view, the whole SOA movement, and today's microservices after it, came out of this realisation: micro-level tasks (or services) are extremely reusable, and they can be combined in very interesting ways to create macro-level ones. The pipe showcases this power in an amazing fashion.

Any such architecture needs a [canonical data model](https://www.enterpriseintegrationpatterns.com/patterns/messaging/CanonicalDataModel.html) so that disparate services can talk to each other. That is what drove the popularity of XML in the SOA era, and of JSON and Protocol Buffers today. But our Unix mavens had nailed this a long time ago. They used a stream of bytes as their canonical data model, which let a lot of unrelated commands talk to each other. In the pipeline above, `ls` emits a stream of bytes on its standard output, which becomes the standard input for `grep`, and so on. The more commands you know, the easier it is to put together a pipeline that is much more than the sum of its parts.

## A dumb terminal and a long mv

I remember an interesting incident from the days before windowing systems, when we worked on Unix boxes from "dumb terminals". There was no command history; if you abandoned a command, you had to type the whole thing again.

I was moving a large number of files to a new directory, so I started typing an extremely long `mv` command:

```sh
$ mv file1 file2 ... (a really long list of files) ...
```

Near the end of the line, I realised I hadn't created the destination directory yet! Pressing Ctrl-C would have lost the whole command. The only recourse seemed to be to log in from another terminal, create the directory and come back, but that sounded so dumb and unimaginative. Instead, I finished the line like this:

```sh
$ mv file1 file2 ... (a really long list of files) ... `mkdir newdirectory; echo newdirectory`
```

Because the shell runs the backquoted command first, it created the directory and handed its name back to `mv` as the destination. All the files moved in one go. I suddenly felt very geeky and productive, a truly Unix kind of experience.

That is what Unix does to you: it makes you invent new ways to solve problems. The same philosophy carried forward into scripting languages such as Perl and Ruby, where there is no dearth of ways to solve the same problem, and into the composable tooling we use today.

Unix may or may not be around 40 years from now. But the ideas it bred, small tools, plain streams and composable pipelines, will be around for a long while yet. So here is wishing the senile son of a gun a lot more longevity!
