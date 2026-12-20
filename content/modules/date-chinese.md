---
title: "Date::Chinese"
calendar: "The Chinese calendar"
summary: "Name the year in the sixty-year stem-and-branch cycle. A small, old module; a refresh is planned."
cpan: "Date-Chinese"
github: "rbowen/date-chinese"
status: "1.12, 2010"
weight: 70
version: "1.12"
released: 2010-11-15
image:
  file: "images/modules/date-chinese.jpg"
  alt: "A worn, printed page from a Chinese almanac of the 1830s. Three horizontal bands of vertical columns of characters, one band per year, each column headed by a month name and its length."
  title: "Chinese Calendar (Daoguang 15)"
  creator: "Orienomesh-w"
  date: "2017-01-01 (the calendar covers the years 1834 to 1836)"
  license: "CC BY-SA 4.0"
  license_url: "https://creativecommons.org/licenses/by-sa/4.0/"
  source: "https://commons.wikimedia.org/wiki/File:Chinese_Calendar(Daoguang_15).jpg"
  changes: "Resized and converted to JPEG"
---

## What it is

The traditional Chinese calendar is lunisolar. Its months follow the moon: each month begins on a new moon and has 29 or 30 days. An extra month is added when needed so the calendar stays in step with the seasons. Wikipedia describes a year of twelve months plus an intercalary (inserted) month as needed, with the winter solstice required to fall in the eleventh month.

Years are also named, not only counted. The names come from the sexagenary cycle, a cycle of sixty terms. Each term pairs one of ten Heavenly Stems with one of twelve Earthly Branches. Run both lists in step and the same pairing returns only after sixty years, because 60 is the smallest number that both 10 and 12 divide into. The twelve branches are also matched with twelve animals, which is the part most people know. The stems are tied to the five elements (wood, fire, earth, metal, water), two stems to each.

Date::Chinese is the small end of this. Give it a year number and it names that year: the animal and the element.

This module has not been modernized. It is the version from 2010, and a refresh is planned. What is described below is what the code does today.

## A little history

The sixty stem-and-branch pairs have been used to mark years since the Shang dynasty, according to Wikipedia, which gives the span as roughly 1600 to 1046 BCE. Wikipedia also says the traditional lunisolar calendar was developed between 771 and 476 BCE, in the Spring and Autumn period. Calendars were revised many times after that. The one in use today follows the Shixian calendar of the Ming and Qing period, with modern astronomical data in place of older calculations.

The almanac page at the top is from the Qing dynasty. The Commons description says it covers the years Daoguang 14 to 16 (1834 to 1836). In the rightmost column it gives each year's reign-year and sexagenary name. Each column to the left is a month, with its name, its length, and the stem of its first day.

The module's own documentation points to *The Oxford Companion to the Year* by Bonnie Blackburn and Leofranc Holford-Strevens (pages 696 to 707) as its reference. I have not read that book for this page.

## What the module does

It does one thing. The function `yearofthe` takes a year number and returns a string such as `Year of the hare, earth`. It is exported by default.

How it works: it subtracts 3 from the year and takes the result modulo 60 to find the place in the cycle. The remainder modulo 10 picks the element, and the remainder modulo 12 picks the animal.

Things to know before relying on it:

* It takes a Gregorian year number. It does not take a date. The Chinese year does not begin on 1 January, so for the weeks from 1 January to the Chinese New Year the answer is the animal of the year that just ended, not the one named. The module's documentation says this too.
* It returns the element only, not the Heavenly Stem itself. Stems come in pairs that share an element (for example 2024 and 2025 are both wood), so you cannot tell the two years apart by the element alone.
* It does not compute months, days, leap months or the date of the New Year.
* The animal it calls `fowl` is the rooster or chicken in most English-language lists.
* Its documentation says plainly that the interface is guaranteed to change.

## Install

```
cpanm Date::Chinese
```

or

```
cpan Date::Chinese
```

## Examples

Run against version 1.12 from the module's source:

```perl
use Date::Chinese;

print "$_: ", yearofthe($_), "\n" for 1999 .. 2003;
```

```
1999: Year of the hare, earth
2000: Year of the dragon, metal
2001: Year of the snake, metal
2002: Year of the horse, water
2003: Year of the sheep, water
```

The cycle repeats after sixty years:

```perl
print yearofthe(1984), "\n";
print yearofthe(1984 + 60), "\n";
```

```
Year of the rat, wood
Year of the rat, wood
```

Recent years:

```perl
print "$_: ", yearofthe($_), "\n" for 2024 .. 2026;
```

```
2024: Year of the dragon, wood
2025: Year of the snake, wood
2026: Year of the horse, fire
```

The module's test suite (`prove -Ilib t`) passes with 14 tests.

## Sources

* [Sexagenary cycle, Wikipedia](https://en.wikipedia.org/wiki/Sexagenary_cycle). Supports the description of the sixty-term cycle of stems and branches and the table of years and elements. A good pointer, not proof by itself.
* [Chinese calendar, Wikipedia](https://en.wikipedia.org/wiki/Chinese_calendar). Supports the lunisolar structure, the dates given for the first use of the sexagenary cycle and the development of the lunisolar calendar, and the Shixian calendar. Wikipedia: a pointer to its own sources, not proof.
* The module's source and documentation, `lib/Date/Chinese.pm`, tests in `t/` and `ChangeLog`. Supports everything in "What the module does" and the output in the examples. The most reliable source here for what the code does. The Blackburn and Holford-Strevens citation comes from its documentation; I did not consult the book.
* [File:Chinese Calendar(Daoguang 15).jpg, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Chinese_Calendar(Daoguang_15).jpg). Source of the image, the license (CC BY-SA 4.0), the creator and the description of the page. The page content is described by the uploader.
* [DateTime-Calendar-Chinese, MetaCPAN](https://metacpan.org/pod/DateTime::Calendar::Chinese) (read through the MetaCPAN API). Supports the description of that module as an implementation based on *Calendrical Calculations*, and its version and release date.

## See also

* [DateTime::Calendar::Chinese](https://metacpan.org/pod/DateTime::Calendar::Chinese) by Daisuke Maki. Use this for serious work. It works with full dates: cycle, year in the cycle, month, leap month and day.
* [Date::Chinese on MetaCPAN](https://metacpan.org/pod/Date::Chinese)
* [Date::Chinese on GitHub](https://github.com/rbowen/date-chinese)
* On this site: [Date::Passover](/modules/date-passover/), which handles the Hebrew calendar, another lunisolar calendar.
