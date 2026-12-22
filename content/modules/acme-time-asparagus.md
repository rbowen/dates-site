---
title: "Acme::Time::Asparagus"
calendar: "A joke, mostly"
summary: "Time on the vegetable clock."
cpan: "Acme-Time-Asparagus"
github: "rbowen/acme-time-asparagus"
status: "1.29, December 2026"
weight: 110
version: "1.29"
released: 2026-12-22
image:
  file: "images/modules/acme-time-asparagus.jpg"
  alt: "A white dinner plate used as a wall clock. Twelve small ceramic vegetables sit around the rim where the numbers would be: a tomato at one o'clock, a cabbage at twelve, a pumpkin at six. The hands are a green fork, a green spoon and a red knife."
  title: "The vegetable clock"
---

## What it is

Tells time on the Asparagus clock, which hangs in my kitchen.

Easily customizable for your weird clock-with-no-numbers. A new clock is just a data file: a name, a title, and the twelve things on the face.

This module tells time the way that clock does. Give it `2:53` and it says `Red Pepper before Carrot`. It also goes the other way: give it `Carrot past Onion` and it says `8:15`.

Yes, it's in the Acme namespace. No, there's no practical purpose.

The rules are short:

* The clock has twelve vegetables. Tomato is one o'clock. Cabbage is twelve.
* The minutes use the same twelve vegetables, five minutes each. Carrot is fifteen minutes.
* Time rounds to the nearest five minutes.
* Up to half past, you get "Carrot past Onion". After half past, you get "Corn before Onion". On the hour you get the hour's vegetable alone.

## A little history

When my daughter was four and did not yet know how to tell time, I would tell her to be ready to go somewhere "by asparagus". That got me thinking about a module to convert regular time to vegetable time, and maybe the other direction.

The module was first published "21 April, 2002, at about Tomato past Brussels Sprout."

## Change Log

* **1.02**: "before" as well as "after", and defaulting to the current time. The README thanks sockmonk and phydeaux for the VeggieTales quotes.
* **1.04**: a patch from Kate Pugh of London.pm made the clock speak British English. That code is now `Acme::Time::Aubergine`. The README says the patch showed "that there are other people in the world that are just as silly as me."
* **1.10**: a rearrangement. `Acme::Time::FooClock` holds the shared code, and each clock is a small module that supplies a list of things on the face. The README: "Please make your own clocks, and further pollute the world with silly code."
* **1.23**: the other direction, `realtime`, arrived. So did the `veggietime` command, a donut clock, and a new license, the Apache License, Version 2.0.
* **1.27 to 1.29**: every clock is now a JSON data file, read by a new module, `Acme::Time::Clock`. To add a clock you write a file, not a module. The first clock with no module at all is the original sushi clock, which is where this was headed back in 2002. `veggietime -l` lists the clocks.

Sushi clocks are courtesy of DrForr. See the links below.

## What the module does

**`veggietime`** takes a time written `hh:mm` and returns the vegetable phrase. The hour runs 0 to 24, and seconds are accepted and ignored. With no argument it uses the current local time. It is exported by default.

**`realtime`** takes a vegetable phrase and returns the time as `h:mm` on a twelve-hour face, so `8:15` could be morning or evening. Capital letters and extra spaces do not matter. You ask for it by name when you load the module.

Bad input stops the program with an error that names the bad value and the line of your code. For example `5` (no minutes) is refused, and so is `8:45` written as "Corn past Onion", because after half past the clock says "before".

There is an old second argument that asks for a language. It is deprecated. Any true value prints a warning and hands the work to `Acme::Time::Aubergine`.

The same distribution has more clocks, and the code behind them:

* `Acme::Time::Aubergine`: the vegetable clock in British English.
* `Acme::Time::DimSum`: a dim sum clock.
* `Acme::Time::Donut`: a donut clock.
* The sushi clock: the original sushi clock from SushiClock.com. It has no module of its own, just a data file.
* `Acme::Time::Clock`: reads every clock from its data file. This is how you make a clock of your own.
* `Acme::Time::FooClock`: the code behind all of them.

The `veggietime` command does the same from the shell. `-c` picks the clock: `asparagus`, `aubergine`, `dimsum`, `donut`, `sushi`, or any clock you have added. `-l` lists them.

## Make your own clock

Got a clock with birds on it? Write a file called `birds.json`:

```json
{
  "name": "birds",
  "title": "The Bird Clock",
  "function": "birdtime",
  "hours": ["Robin", "Cardinal", "Blue Jay", "Goldfinch", "Chickadee", "Wren",
            "Sparrow", "Mockingbird", "Bluebird", "Woodpecker", "Nuthatch", "Owl"]
}
```

The `hours` go from one o'clock to twelve. You can also add a `description` and a `url`.

Put the file in an `Acme/Time/Clock/` folder under any directory Perl searches for modules, such as one you add with `use lib` or `perl -I`. That's all. No module, no code:

```
$ veggietime -c birds 7:45
Bluebird before Mockingbird
```

```perl
use Acme::Time::Clock 'birds';
print birdtime('3:10'), "\n";
```

```
Cardinal past Blue Jay
```

The module checks the file when it reads it. Twelve names, no name twice, and no "past" or "before" inside a name, because a bird called "Half Past" would make phrases that read two ways. If something is wrong, the error says which file and what is wrong.

## Install

```
cpanm Acme::Time::Asparagus
```

or

```
cpan Acme::Time::Asparagus
```

## Examples

These are from version 1.29.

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

The sushi clock has no module, so you get it through `Acme::Time::Clock`:

```perl
use Acme::Time::Clock;

my $clock = Acme::Time::Clock->new('sushi');
print $clock->time('5:38'), "\n";
print $clock->untime('Tekka before Tamago'), "\n";
print join( ', ', Acme::Time::Clock->list ), "\n";
```

```
Tekka before Tamago
5:40
asparagus, aubergine, dimsum, donut, sushi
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
$ veggietime -c sushi 8:15
Uni past Tekka
```

## Sources

* The module's own README and POD documentation (`README` and `lib/Acme/Time/Asparagus.pm`, version 1.29). The source for the story of Sarah and the asparagus, the date, the rules and the jokes. It is my own account, written in 2002 and since updated.
* The `Changes` file in the same distribution. The source for the version history and the 21 April 2002 first entry. Good for what changed. The dates on early entries are partial.
* [SushiClock.com](https://www.sushiclock.com/). The README points to it for sushi clocks. Its front page describes "Unique, handmade sushi, dim sum, manju and donut clocks". A shop, not a reference. It sells no vegetable clock.
* [The Original Sushi Clock at SushiClock.com](https://www.sushiclock.com/sushi.html). The source for the twelve pieces of sushi in `sushi.json`, from Ebi at one o'clock to California Roll at twelve.

## See also

* [Acme::Time::Asparagus on MetaCPAN](https://metacpan.org/pod/Acme::Time::Asparagus)
* [Source and issues on GitHub](https://github.com/rbowen/acme-time-asparagus)
* Sibling modules in the same distribution: [Acme::Time::Aubergine](https://metacpan.org/pod/Acme::Time::Aubergine), [Acme::Time::DimSum](https://metacpan.org/pod/Acme::Time::DimSum), [Acme::Time::Donut](https://metacpan.org/pod/Acme::Time::Donut), [Acme::Time::Clock](https://metacpan.org/pod/Acme::Time::Clock), [Acme::Time::FooClock](https://metacpan.org/pod/Acme::Time::FooClock)
* [Sushi, dim sum, manju and donut clocks at SushiClock.com](https://www.sushiclock.com/)
