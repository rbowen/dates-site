---
title: "Date::DayOfWeek"
calendar: "The seven-day week"
summary: "Any date's weekday by John Conway's Doomsday rule, and what weekday traditions say about it: \"Monday's child is fair of face\" and fifty more from around the world."
cpan: "Date-DayOfWeek"
github: "rbowen/date-dayofweek"
status: "2.032, December 2026"
weight: 10
version: "2.032"
released: 2026-12-23
image:
  file: "images/modules/date-dayofweek.jpg"
  alt: "A close portrait of John H. Conway in profile, with tousled hair and a grey beard, looking to the right."
  title: "John H Conway 2005 (cropped) (2)"
  creator: "Thane Plambeck"
  date: "June 19, 2005"
  license: "CC BY 2.0"
  license_url: "https://creativecommons.org/licenses/by/2.0"
  source: "https://commons.wikimedia.org/wiki/File:John_H_Conway_2005_(cropped)_(2).jpg"
  changes: "Resized"
---

## What it is

What day of the week was October 25, 1971? You can work it out in your head, without a calendar, if you know one trick. The trick is John Conway's Doomsday rule, and this module does it for you.

Date::DayOfWeek is really a small family of modules:

* **Date::Doomsday** finds the "doomsday" of a year, the weekday on which a handful of easy-to-remember dates always fall.
* **Date::DayOfWeek** uses doomsday to give the weekday of any date.
* **Date::DayOfWeek::Lore** reads weekday *traditions*: things people have believed about the days of the week, such as what it means to be born on a Monday, or to sneeze on a Friday.

Dates are in the proleptic Gregorian calendar. That means the Gregorian leap-year rules are used for every year, including years before 1582 and year 0. If you are looking at a date from a place that still used the Julian calendar, the answer is for the Gregorian reckoning, not for what the locals wrote on their calendars.

## A little history

The Doomsday rule is an algorithm for finding the weekday of a given date. John Conway worked it out around 1972 and first published it in 1973, drawing on Lewis Carroll's earlier perpetual-calendar method. According to [Scientific American](https://www.scientificamerican.com/article/calendar-algorithm/), Martin Gardner told Conway about Carroll's method and challenged him to simplify it. The rule is simple enough to do mentally. A [1999 Scientific American profile](https://www.scientificamerican.com/article/not-just-fun-and-games/) by Mark Alpert says Conway could usually name the weekday of a date in under two seconds, and that his computer quizzed him with random dates each time he logged on. More, with sources, is on [John Conway and the calendar](/conway/).

The idea is that each year has one weekday, its doomsday, on which certain dates always fall:

* The last day of February (the 28th, or the 29th in a leap year).
* 4/4, 6/6, 8/8, 10/10 and 12/12.
* 9/5, 5/9, 7/11 and 11/7. A common mnemonic for those four is "I work from 9 to 5 at the 7-11." It is not in Conway's 1973 article, and no dated source for it is known.
* "March 0", which is the same day as the last day of February.

Know the doomsday and you can count from the nearest doomsday date to any other date in the year. Each century has an anchor day, and the year's doomsday follows from the anchor and the last two digits of the year. For the Gregorian calendar the anchors repeat every 400 years: Tuesday for the 2000s, Sunday for the 2100s, Friday for the 1800s and Wednesday for the 1900s.

The weekday traditions are older still. The best-known one in English, "Monday's child is fair of face," was first recorded in print in 1836, in A. E. Bray's *Traditions of Devonshire*. Fortune-telling by the day of birth goes back further: Thomas Nashe recalled stories told to children in Suffolk in the 1570s about what luck each child would have from the weekday of their birth. There are many variants of the rhyme, and the day assigned to "woe" is not always Wednesday.

## What the module does

**`dayofweek( day, month, year )`** returns the weekday as a number, 0 for Sunday through 6 for Saturday. It also accepts a date object, such as a DateTime, in place of the three numbers.

**`dayname( day, month, year )`** returns the name: "Monday", "Tuesday" and so on.

**`doomsday( year )`**, from Date::Doomsday, returns the weekday number of doomsday in a year. Leave out the year and you get the current year.

Bad input croaks. A month 13 or a year that is not a number is an error, not a quiet guess.

**`lore( day, month, year, tradition )`** is the engine. Each tradition is a data file, so a new tradition needs no new code. You give it a date and the name of a tradition, and it returns what that tradition says about that weekday, as text. **`lore_row()`** takes the same arguments and gives the text and then the row's other fields. Eleven traditions ship so far:

* **birthday**: the "Monday's child" rhyme, a child's nature from the weekday of birth. It also has four other wordings, from Bergen (two), Northall and Harper's Weekly.
* **nails**: what cutting your fingernails on each weekday will bring.
* **sneeze**: what a sneeze on each weekday foretells, with a New England variant for Saturday.
* **unlucky**: Friday as a bad day for travel, new work, sailing, nail-cutting and moving house.
* **sundays_sail**: "Sunday's sail will never fail," a Newfoundland couplet.
* **old_shoes**: old shoes buried on Monday morning to keep the devil down.
* **company**: company on Sunday or Monday means company all the week.
* **nine_sundays**: cut your finger-nails nine Sundays in succession and your sweetheart will dine with you.
* **baby**: take the baby first into the sunlight on Sunday, and Thursday's lucky hour for birth.
* **solomon_grundy**: the nursery rhyme that gives a life one event a day.
* **rit_vendredi**: the French proverb "Tel qui rit vendredi, dimanche pleurera."

Each tradition has [a page of its own](/traditions/index.html) with its text, the days, examples, and every source that was found, graded A, B or C, with whether it was opened. The wording of the older three rhymes is still marked **not yet verified**: it is the wording this module has carried since 2001, and the sources show it differs from the printed texts in places.

The older modules Date::DayOfWeek::Birthday, ::Nails and ::Sneeze are still there, as short ways to read the first three.

**The date object.** `Date::DayOfWeek->new( day, month, year )` takes a day, month and year, a `YYYY-MM-DD` date, another date object, or nothing for today. It has the methods `day`, `month`, `year`, `hour`, `dayofweek`, `dayname`, `lore`, `lore_row`, `traditions`, `cycle` and `cycles`, and it prints as `YYYY-MM-DD`.

**The `dayofweek` script.** Installing the modules also installs a command-line program, `dayofweek`, for dates, doomsdays and traditions.

### The roadmap

The engine and eleven traditions are in. More than fifty weekday traditions from around the world are planned: wedding and washing rhymes, Akan day names, Thai day colors, the Javanese weton, the Aztec 260-day count, and more. The plan is public:

* The roadmap as a board and timeline: <https://github.com/users/rbowen/projects/1>
* The sprints, in order: <https://github.com/rbowen/date-dayofweek/milestones>

Each tradition has its own ticket with its research and a plan. Suggestions for more traditions, and better sources for the ones already there, are welcome as new issues.

## Install

```
cpanm Date::DayOfWeek
```

or

```
cpan Date::DayOfWeek
```

## Examples

These are from version 2.032.

The weekday of a date:

```perl
use Date::DayOfWeek qw(dayofweek dayname);

print dayofweek(25, 10, 1971), "\n";
print dayname(25, 10, 1971), "\n";
print dayname(25, 12, 2026), "\n";
```

```
1
Monday
Friday
```

Doomsday for a year. In 2026 it is Saturday, so 4/4, 6/6, 8/8, 10/10 and 12/12 are all Saturdays:

```perl
use Date::Doomsday;

print doomsday(2026), "\n";
```

```
6
```

A tradition, by function and by date object:

```perl
use Date::DayOfWeek qw(lore traditions);

print lore(18, 12, 2026, 'birthday'), "\n";

my $day = Date::DayOfWeek->new(18, 12, 2026);
print "$day\n";
print $day->dayname, ': ', $day->lore('sneeze'), "\n";
print join(', ', traditions()), "\n";
```

```
Friday's child is loving and giving.
2026-12-18
Friday: Sneeze on a Friday, sneeze for sorrow.
birthday, nails, sneeze
```

From the command line:

```
$ dayofweek 25 10 1971
Monday
$ dayofweek --doomsday 2026
Saturday
$ dayofweek --lore birthday 2026-12-18
Friday's child is loving and giving.
$ dayofweek --cycle weekday 2026-12-18
friday
$ dayofweek --list
birthday  Monday's child: the birth-day rhyme (England, and English-speaking countries)
nails     Cutting your nails: what each weekday brings (England)
sneeze    Sneezing: what each weekday foretells (England)
$ dayofweek --lore all 2026-12-20
birthday: The child that is born on the Sabbath day is great, and good, and fair, and gay.
nails: Cut your nails on a Sunday, you cut them for evil, For all the next week you'll be ruled by the devil.
sneeze: Sneeze on a Sunday, your safety seek: The devil will have you the whole of the week.
```

## Sources

* Wikipedia, [Doomsday rule](https://en.wikipedia.org/wiki/Doomsday_rule). Supports the 1973 date, the Lewis Carroll connection, Conway's speed and practice, the doomsday dates and mnemonics, the century anchor days, and the doomsday of 2026 (Saturday). A good summary that cites the primary sources below. The module's output for 2026 agrees with it.
* John Horton Conway, "Tomorrow is the Day After Doomsday," *Eureka* 36, October 1973, pp. 28-31. The original description of the rule. It says he worked it out "last year", so about 1972, and it credits Carroll. [A copy at the Wayback Machine](http://web.archive.org/web/20240907031643id_/https://www.archim.org.uk/eureka/archive/Eureka-36.pdf) is readable online.
* Lewis Carroll, "To Find the Day of the Week for Any Given Date," *Nature*, March 31, 1887. The earlier method that inspired Conway, as cited by Wikipedia.
* Chamberlain Fong, ["What Day Is Doomsday?"](https://www.scientificamerican.com/article/calendar-algorithm/), *Scientific American*. Supports Gardner telling Conway about Carroll's method and challenging him to simplify it. Mathworld, [Doomsday Algorithm](https://mathworld.wolfram.com/DoomsdayAlgorithm.html), cites the same *Eureka* article.
* Mark Alpert, ["Not Just Fun and Games"](https://www.scientificamerican.com/article/not-just-fun-and-games/), *Scientific American*, April 1999. Supports Conway's speed and the random-date quiz on his computer.
* Andrew Parr, [gad](https://github.com/andrewparr/gad), an open source C++ reimplementation of the practice program that Siobhan Roberts describes in *Genius at Play*. Supports the program's name, GAD ("gimme a date"), and the ten random dates at login.
* Wikipedia, ["Monday's Child"](https://en.wikipedia.org/wiki/Monday%27s_Child). Supports the first printed source (Bray, 1836), Thomas Nashe's 1570s recollection, and the variants. A pointer to the printed sources it cites, not proof. The module's own wording has not been checked against it.
* The Date::DayOfWeek distribution (README, Changes, Date::Doomsday and the data files for the eleven traditions), version 2.032. Supports what the module does, the shipped traditions, the roadmap, and the "not verified" status of the three older rhymes. The module's own documentation, as authoritative as it gets for what the code does.
* Bonnie Blackburn and Leofranc Holford-Strevens, *The Oxford Companion to the Year* (Oxford University Press, 1999). The data files cite it for the nails and sneeze rhymes.
* Every source for every tradition, graded, is on [the sources page](/traditions/sources.html). The wording of the eight newer traditions comes mostly from Fanny D. Bergen, *Current Superstitions* (1896), on [Project Gutenberg](https://www.gutenberg.org/cache/epub/18992/pg18992.txt).
* Photograph: [John H Conway 2005](https://commons.wikimedia.org/wiki/File:John_H_Conway_2005_(cropped)_(2).jpg) by Thane Plambeck, CC BY 2.0, via Wikimedia Commons.

## See also

* [Date::DayOfWeek on MetaCPAN](https://metacpan.org/pod/Date::DayOfWeek) and [Date::Doomsday](https://metacpan.org/pod/Date::Doomsday)
* [The traditions, with their sources](/traditions/index.html)
* [Source on GitHub](https://github.com/rbowen/date-dayofweek)
* [Date::SundayLetter](/modules/date-sundayletter/), a companion module for the weekday calendar
* [Date::LeapYear](/modules/date-leapyear/), which answers whether a year is a leap year
* [Date::Easter](/modules/date-easter/), the date of Easter
