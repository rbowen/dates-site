---
title: "Date::Easter"
calendar: "Easter"
summary: "Western, Orthodox and Julian Easter for any year, and the moveable feasts that hang from it."
cpan: "Date-Easter"
github: "rbowen/date-easter"
status: "1.29, December 2026"
weight: 30
version: "1.29"
released: 2026-12-17
image:
  file: "images/modules/date-easter.jpg"
  alt: "An open medieval manuscript. The left page shows a ring of twelve small moon-phase discs around a hub, with a few lines of red and black text below. The right page is a dense grid of red, blue and black letters and zodiac names, with handwritten text underneath."
  title: "Bout Psalter-Hours, KB 79 K 11: computational tables for calculating the day of Easter (folios 15v and 16r)"
  creator: "Masters of Gijsbrecht van Brederode, Masters of the Haarlem Bible, Masters of Otto van Moerdrecht, and an unknown Utrecht miniaturist; digitized by the Koninklijke Bibliotheek"
  date: "1453"
  license: "Public domain"
  source: "https://commons.wikimedia.org/wiki/File:Bout_Psalter-Hours_-_KB_79_K_11_-_Computational_tables_for_calculating_the_day_of_Easter_(folios_15v_and_16r).jpg"
  changes: "Resized and converted to a smaller JPEG"
---

## What it is

Easter moves. Christmas is always December 25, but Easter can land on any Sunday from March 22 to April 25. Date::Easter tells you which Sunday it is, for any year from 1 to 1,000,000,000.

The rule is short. Easter is the first Sunday after the first full moon on or after the spring equinox. The catch is that the church does not use the real moon or the real equinox. It uses an agreed table of "official" full moons, and the equinox is fixed at March 21. Working out the answer from those tables is called the *computus*, the Latin word for a calculation.

There are two answers, because there are two calendars in play:

- **Western churches** (Catholic and Protestant) work in the Gregorian calendar.
- **Orthodox churches** work out Easter in the older Julian calendar. In the 1900s and 2000s the Julian calendar runs 13 days behind the Gregorian one, so the Orthodox Easter often falls a week or more later, and sometimes on the same day as Western Easter.

In 2026, for example, Western Easter is April 5 and Orthodox Easter is April 12.

Many holidays are counted from Easter: Ash Wednesday, Good Friday, Ascension, Pentecost. Date::Easter finds those too.

## A little history

Early Christians did not agree on when to keep Easter. The First Council of Nicaea in 325 asked the churches that had followed a different custom to keep it with the others, but it did not give a rule for working out the date. Dionysius Exiguus later claimed the Nicene council had set the method, and that claim is not supported. The method the medieval West used came from the church of Alexandria, which developed it in the early 4th century. It uses a 19-year cycle of moon phases. The year's place in that cycle is its "golden number". (Source: Wikipedia, *Date of Easter*.)

Before the Gregorian reform, people mostly looked Easter up in tables instead of calculating it. Claus Tøndering notes that formulas for the Julian period are an attempt to write down what the tables said. The manuscript pictured above is a table of that kind, from the Netherlands in 1453.

The Gregorian reform of 1582 changed the Western method, adding corrections to the moon tables so they kept up with the real moon. The Orthodox churches kept the old Julian method. When some Orthodox churches adopted a revised calendar in 1923, Tøndering writes, the scheme for calculating Easter with the astronomical moon was never put into practice, apart from some use in the 1920s. So the two Easters still differ. (Source: Tøndering, *The Calendar FAQ*.)

## What the module does

Five functions come with `use Date::Easter;`. Each takes a year and returns a month and a day.

- `gregorian_easter($year)` gives Western Easter. `easter($year)` is another name for it.
- `orthodox_easter($year)` gives the Orthodox Easter as a Gregorian date. This is the date on a wall calendar.
- `julian_easter($year)` gives the same Orthodox Easter written in Julian-calendar terms. For 2026, March 30 Julian is April 12 Gregorian.

Three more are available on request (`use Date::Easter qw(:all)`):

- `moveable_feast($feast, $year, $calendar)` gives the date of one day counted from Easter. The calendar is `gregorian` (the default), `orthodox` or `julian`.
- `moveable_feasts($year, $calendar)` gives all of them, in order.
- `easter_datetime($year, ...)` gives a [DateTime](https://metacpan.org/pod/DateTime) object. DateTime is loaded only when you call it.

The feasts, with their distance from Easter Sunday in days:

| Name | Days |
|---|---|
| `clean_monday` (start of Lent for the Orthodox) | -48 |
| `ash_wednesday` | -46 |
| `palm_sunday` | -7 |
| `maundy_thursday` | -3 |
| `good_friday` | -2 |
| `holy_saturday` | -1 |
| `easter` | 0 |
| `easter_monday` | +1 |
| `ascension` | +39 |
| `pentecost` | +49 |
| `trinity_sunday` | +56 |

Every name works with every calendar, even where that church does not keep the day. Ash Wednesday is not observed in the Orthodox calendar, for example. The date is always Easter plus the distance.

Years before 1583 use the Gregorian calendar as if it had always existed, so `gregorian_easter(1500)` says when Easter *would* have been. Nobody used it then. A bad year (zero, negative, not a whole number, too large) makes the functions croak, which is Perl for "stop with an error message".

The module also installs a command-line script, `easter`. Run `easter 2026`, or `easter 2026 --feasts --calendar orthodox`.

The calculation is the algorithm Tøndering gives in *The Calendar FAQ*, which he says is based in part on the algorithm of Oudin (1940). The module's own notes say the tests compare every year from 1 to 8999 against python-dateutil and the formulas of Jean Meeus, and many years against `ncal`.

## Install

```
cpanm Date::Easter
```

or

```
cpan Date::Easter
```

## Examples

These are from version 1.29.

Western, Orthodox and Julian Easter for 2026:

```perl
use Date::Easter;
printf "%d-%d\n", gregorian_easter(2026);
printf "%d-%d\n", orthodox_easter(2026);
printf "%d-%d\n", julian_easter(2026);
```

```
4-5
4-12
3-30
```

The gap grows. The calendars drift apart, so in 2100 the Orthodox Easter lands on May 2:

```perl
printf "%d-%d\n", orthodox_easter(2100);
```

```
5-2
```

All the moveable feasts for 2026, Western reckoning:

```perl
use Date::Easter qw(:all);
for my $f (moveable_feasts(2026)) {
    printf "%-16s %d/%d\n", @$f;
}
```

```
clean_monday     2/16
ash_wednesday    2/18
palm_sunday      3/29
maundy_thursday  4/2
good_friday      4/3
holy_saturday    4/4
easter           4/5
easter_monday    4/6
ascension        5/14
pentecost        5/24
trinity_sunday   5/31
```

The same list with `'orthodox'` as the second argument starts with Clean Monday on 2/23 and ends with Trinity Sunday on 6/7. Note that Orthodox Palm Sunday is 4/5, the day Western Easter falls that year.

For DateTime users, one call returns an object:

```perl
use DateTime;
use Date::Easter qw(easter_datetime);
print easter_datetime(2026, feast => 'good_friday')->ymd, "\n";
```

```
2026-04-03
```

The command-line script, with `--feasts`:

```
$ easter 2026 --feasts
Gregorian reckoning, 2026:
  Clean Monday     February 16
  Ash Wednesday    February 18
  Palm Sunday      March 29
  ...
```

## Sources

- Claus Tøndering, [Easter, in *The Calendar FAQ*](https://www.tondering.dk/claus/cal/easter.php). Supports the rule for Easter, the golden number and epact, the algorithm the module follows, and the note on the 1923 change. A long-standing reference by one person. Good for the arithmetic.
- Wikipedia, [Date of Easter](https://en.wikipedia.org/wiki/Date_of_Easter). Supports the Nicaea and Dionysius Exiguus points, the Alexandrian origin of the computus and the golden number. A pointer to better sources. Only its footnoted claims are used here.
- William H. Jefferys, [Religious calendars](https://quasar.as.utexas.edu/BillInfo/ReligiousCalendars.html), University of Texas. It credits John Conway with a formula for Easter that uses the golden number, but cites no publication. That attribution is unconfirmed. The module does not use that formula. See [John Conway and the calendar](/conway/).
- Date::Easter 1.29 documentation and source, in [the GitHub repository](https://github.com/rbowen/date-easter). Supports everything about what the functions do.
- Wikimedia Commons, [Bout Psalter-Hours, KB 79 K 11, computational tables for calculating the day of Easter](https://commons.wikimedia.org/wiki/File:Bout_Psalter-Hours_-_KB_79_K_11_-_Computational_tables_for_calculating_the_day_of_Easter_(folios_15v_and_16r).jpg). Source of the image, from the Koninklijke Bibliotheek (national library of the Netherlands). Commons marks it public domain.

## See also

- [DateTime::Event::Easter](https://metacpan.org/pod/DateTime::Event::Easter): Easter as a DateTime event, for code built on DateTime.
- [DateTime](https://metacpan.org/pod/DateTime): the date and time module `easter_datetime` returns.
- [Date::Passover](/modules/date-passover/): Easter's calendar relative, since the Easter rule goes back to the Jewish spring festival.
- [Date::SundayLetter](/modules/date-sundayletter/) and [Date::GoldenNumber](/modules/date-goldennumber/): two other pieces of the old church calendar.
- [John Conway and the calendar](/conway/): what I could confirm about his calendar work.
- [Date::Easter on MetaCPAN](https://metacpan.org/pod/Date::Easter) and [on GitHub](https://github.com/rbowen/date-easter).
