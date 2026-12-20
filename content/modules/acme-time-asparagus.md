---
title: "Acme::Time::Asparagus"
calendar: "A joke, mostly"
summary: "Time on the vegetable clock. A joke module, and proud of it."
cpan: "Acme-Time-Asparagus"
github: "rbowen/acme-time-asparagus"
status: "1.25, December 2026"
weight: 110
version: "1.25"
released: 2026-12-17
image:
  file: "images/modules/acme-time-asparagus.jpg"
  alt: "A white dinner plate used as a wall clock. Twelve small ceramic vegetables sit around the rim where the numbers would be: a tomato at one o'clock, a cabbage at twelve, a pumpkin at six. The hands are a green fork, a green spoon and a red knife."
  title: "The vegetable clock in the Bowen kitchen"
  creator: "Rich Bowen"
  date: "before 2002"
  license: "Used with permission of the owner (Rich Bowen)"
  source: "http://web.archive.org/web/20210422020637/https://drbacchus.com/images/clock.jpg"
  changes: "None"
---

## What it is

Rich Bowen has a clock in his kitchen. It has no numbers. Where the numbers go, it has twelve little vegetables. The picture on this page is that clock.

This module tells time the way that clock does. Give it `2:53` and it says `Red Pepper before Carrot`. It also goes the other way: give it `Carrot past Onion` and it says `8:15`.

It lives in the Acme namespace, which is where CPAN keeps its jokes. The README is clear about the purpose. "So what is this really good for? Um. It's in the Acme namespace. It's purely for my amusement."

The rules are short:

* The clock has twelve vegetables. Tomato is one o'clock. Cabbage is twelve.
* The minutes use the same twelve vegetables, five minutes each. Carrot is fifteen minutes.
* Time rounds to the nearest five minutes.
* Up to half past, you get "Carrot past Onion". After half past, you get "Corn before Onion". On the hour you get the hour's vegetable alone.
* The face has twelve hours. Midnight and noon are both Cabbage.

The documentation opens with a quote from VeggieTales: "And now it's time for silly songs with Larry." The module's last line, the one Perl evaluates to say the file loaded cleanly, is a string: `"Look. It's a cebu!"`.

The module's own "Bugs" section says: "I suppose one could consider the very existence of this module to be a bug. Also, I have never been quite sure if that thing was a brussels sprout or a cauliflower." The "Support" section says: "You're kidding, right? Stop being so silly!"

## A little history

The README is dated 21 April 2002. It says the idea came when Rich's four-year-old daughter Sarah did not yet know how to tell time. He told her to be ready to go somewhere "by asparagus". That got him thinking about a module to convert regular time to vegetable time, and maybe the other direction "if I got particularly bored."

The README is signed "21 April, 2002, at about Tomato past Brussels Sprout." The first entry in the Changes file is also from 21 April 2002.

The module grew over the years:

* **1.02**: "before" as well as "after", and defaulting to the current time. The README thanks sockmonk and phydeaux for the VeggieTales quotes.
* **1.04**: a patch from Kate Pugh of London.pm made the clock speak British English. That code is now `Acme::Time::Aubergine`. The README says the patch showed "that there are other people in the world that are just as silly as me."
* **1.10**: a rearrangement. `Acme::Time::FooClock` holds the shared code, and each clock is a small module that supplies a list of things on the face. The README: "Please make your own clocks, and further pollute the world with silly code."
* **1.23**: the other direction, `realtime`, arrived. So did the `veggietime` command, a donut clock, and a new license, the Apache License, Version 2.0.

The README mentions that sushi clocks exist too, a tip from DrForr. See the links below.

## What the module does

**`veggietime`** takes a time written `hh:mm` and returns the vegetable phrase. The hour runs 0 to 24, and seconds are accepted and ignored. With no argument it uses the current local time. It is exported by default.

**`realtime`** takes a vegetable phrase and returns the time as `h:mm` on a twelve-hour face, so `8:15` could be morning or evening. Capital letters and extra spaces do not matter. You ask for it by name when you load the module.

Bad input stops the program with an error that names the bad value and the line of your code. For example `5` (no minutes) is refused, and so is `8:45` written as "Corn past Onion", because after half past the clock says "before".

There is an old second argument that asks for a language. It is deprecated. Any true value prints a warning and hands the work to `Acme::Time::Aubergine`.

The same distribution has more clocks, and the code behind them:

* `Acme::Time::Aubergine`: the vegetable clock in British English.
* `Acme::Time::DimSum`: a dim sum clock.
* `Acme::Time::Donut`: a donut clock.
* `Acme::Time::FooClock`: the code behind all of them. Use it to make a clock of your own.

The `veggietime` command does the same from the shell. `-c` picks the clock: `asparagus`, `aubergine`, `dimsum` or `donut`.

## Install

```
cpanm Acme::Time::Asparagus
```

or

```
cpan Acme::Time::Asparagus
```

## Examples

These were run against the module source, version 1.25.

```perl
use Acme::Time::Asparagus qw(veggietime realtime);

print veggietime('12:40'), "\n";
print veggietime('2:53'), "\n";
print veggietime('7:45'), "\n";
print veggietime('3:00'), "\n";
print veggietime('12:00'), "\n";
```

```
Onion before Tomato
Red Pepper before Carrot
Corn before Onion
Carrot
Cabbage
```

Going back from vegetables to a time:

```perl
print realtime('Carrot past Onion'), "\n";
print realtime('Cabbage'), "\n";
```

```
8:15
12:00
```

Rounding. Two minutes make the difference between landing on the hour and landing on the vegetable before it:

```perl
print veggietime('12:58'), "\n";
print veggietime('12:57'), "\n";
```

```
Tomato
Red Pepper before Tomato
```

A bad time stops with an error:

```perl
print veggietime('5');
```

```
Cannot understand time '5'; use the form hh:mm at example.pl line 11.
```

The British clock calls the eggplant an aubergine. At `2:53` the answer is the same as the American one:

```perl
use Acme::Time::Aubergine;
print Acme::Time::Aubergine::veggietime('2:53'), "\n";
```

```
Red Pepper before Carrot
```

The shell command, asking each clock for the time `8:15`:

```
$ veggietime -c asparagus 8:15
Carrot past Onion
$ veggietime -c aubergine 8:15
Carrot past Onion
$ veggietime -c dimsum 8:15
Custard Tart past Fried Won Ton
$ veggietime -c donut 8:15
Cinnamon Roll past Blueberry Muffin
```

## Sources

* The module's own README and POD documentation (`README` and `lib/Acme/Time/Asparagus.pm`, version 1.25). The source for the story of Sarah and the asparagus, the date, the rules and the jokes. It is the author's own account, written in 2002 and since updated.
* The `Changes` file in the same distribution. The source for the version history and the 21 April 2002 first entry. Good for what changed. The dates on early entries are partial.
* [The clock photo on the Internet Archive](http://web.archive.org/web/20210422020637/https://drbacchus.com/images/clock.jpg), the copy captured on 22 April 2021 of the photo that the README and POD point to at drbacchus.com/images/clock.jpg. It is a photo of Rich's own clock. It is the same file the live URL serves today.
* [SushiClock.com](https://www.sushiclock.com/). The README points to it for sushi clocks. Its front page describes "Unique, handmade sushi, dim sum, manju and donut clocks". I opened the front page only. It is a shop, not a reference, and I found no vegetable clock on it. The images there belong to the shop and are not copied here.
* The Internet Archive availability API, used to find the capture of the photo above. It reports what the archive holds, nothing more.

## See also

* [Acme::Time::Asparagus on MetaCPAN](https://metacpan.org/pod/Acme::Time::Asparagus)
* [Source and issues on GitHub](https://github.com/rbowen/acme-time-asparagus)
* Sibling modules in the same distribution: [Acme::Time::Aubergine](https://metacpan.org/pod/Acme::Time::Aubergine), [Acme::Time::DimSum](https://metacpan.org/pod/Acme::Time::DimSum), [Acme::Time::Donut](https://metacpan.org/pod/Acme::Time::Donut), [Acme::Time::FooClock](https://metacpan.org/pod/Acme::Time::FooClock)
* [Sushi, dim sum, manju and donut clocks at SushiClock.com](https://www.sushiclock.com/)
