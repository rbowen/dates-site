---
title: "Date::Leapyear"
calendar: "Leap years"
summary: "Is this a leap year? The Gregorian rule, in one function."
cpan: "Date-Leapyear"
github: "rbowen/date-leapyear"
status: "1.76, December 2026"
weight: 80
version: "1.76"
released: 2026-12-20
image:
  file: "images/modules/date-leapyear.jpg"
  alt: "The first page of a printed Latin papal bull. A large title reads Calendarium Gregorianum Perpetuum, followed by the name Gregorius Episcopus Servus Servorum Dei and the opening paragraph, which begins with a decorated capital I."
  title: "First page of the papal bull Inter gravissimas"
  creator: "Pope Gregory XIII"
  date: "1582"
  license: "Public domain"
  source: "https://commons.wikimedia.org/wiki/File:Inter-grav.jpg"
  changes: "Resized"
---

## What it is

A year is about 365 and a quarter days long. A calendar that counts whole days has to make up the extra quarter somewhere. The usual fix is one extra day, added to February every few years. A year with that extra day is a leap year.

Date::Leapyear answers one question: is this year a leap year? It has one function, and it uses the rule of the Gregorian calendar, the calendar most of the world uses today:

- A year divisible by 4 is a leap year.
- Except that a year divisible by 100 is not.
- Except that a year divisible by 400 is.

So 1900 and 2100 are not leap years. 2000 is. 2004 is.

## A little history

The Julian calendar gave every fourth year an extra day: three common years of 365 days, then one of 366. That rule is slightly too generous, and over centuries the calendar drifted away from the seasons.

In 1582 Pope Gregory XIII issued the bull *Inter gravissimas*. It dropped ten days (4 October 1582 was followed by 15 October) and cut the number of leap years: century years such as 1700, 1800 and 1900 stopped being leap years, while years divisible by 400, such as 1600 and 2000, stayed leap years. The reformed calendar is named the Gregorian calendar after him.

The picture on this page is the first page of that document.

The module's `isleap` applies the Gregorian rule to any year you give it. It does not know about the Julian calendar or about the ten missing days, so the answer for a year before the reform is the Gregorian answer, not what people living then would have used. Countries also adopted the reform at different times, which this module does not try to track.

## What the module does

Date::Leapyear exports one function, `isleap`. Give it a year. It returns 1 if that year is a leap year and 0 if not. It checks 400 first, then 100, then 4.

Date::ICal requires Date::Leapyear (version 1.03 or later), so installing Date::ICal installs this module too.

Version 1.76 (December 2026) is the first new release since 2009. The answers are the same. What changed: a year that is missing, empty, fractional or not a number now stops with a clear error, instead of a warning and a guess. The tests check every year from -4000 to 12000 against a count of days, and against DateTime and Time::Piece when they are installed. Date::ICal's own tests still pass with it.

## Install

```
cpanm Date::Leapyear
```

or

```
cpan Date::Leapyear
```

## Examples

```perl
use Date::Leapyear;

for my $y (1900, 2000, 2004, 2100) {
    printf "%d is %sa leap year\n", $y, isleap($y) ? "" : "not ";
}
```

Output:

```
1900 is not a leap year
2000 is a leap year
2004 is a leap year
2100 is not a leap year
```

List the leap years in a range:

```perl
use Date::Leapyear;
print join(",", grep { isleap($_) } 1896 .. 1912), "\n";
```

Output:

```
1896,1904,1908,1912
```

Notice that 1900 is missing. Under the Julian rule it would be there.

Years before 1 AD work too. Year 0 is 1 BC, and it is a leap year:

```perl
print isleap(0), isleap(-1), isleap(-4), "\n";
```

Output:

```
101
```

A year that is not a whole number is an error:

```perl
isleap(2024.5);
```

```
Year must be an integer, not '2024.5' at example.pl line 3.
```

If you already use DateTime or Time::Piece, you do not need this module. Both have the same check built in:

```perl
use DateTime;
print DateTime->new(year => 2100)->is_leap_year ? "leap\n" : "not leap\n";

use Time::Piece;
print Time::Piece->strptime("2024", "%Y")->is_leap_year ? "leap\n" : "not leap\n";
```

Output:

```
not leap
leap
```

## Sources

- [Wikipedia: Inter gravissimas](https://en.wikipedia.org/wiki/Inter_gravissimas). The 1582 bull, the ten dropped days, and the change to century leap years. A good starting place for primary sources.
- [Wikipedia: Leap year](https://en.wikipedia.org/wiki/Leap_year). The Julian pattern of three common years and one leap year, the Gregorian rule, and the examples 1600, 2000, 1700, 1800, 1900.
- [Wikimedia Commons: File:Inter-grav.jpg](https://commons.wikimedia.org/wiki/File:Inter-grav.jpg). The image, with its public domain label. Trustworthy for the license; the file page credits a calendar web page as the origin.
- [Date::Leapyear 1.76 documentation](https://metacpan.org/pod/Date::Leapyear). The function, its errors and the examples above.
- [Date::ICal on MetaCPAN](https://metacpan.org/release/Date-ICal). Its dependency list, read through the MetaCPAN API, shows Date::Leapyear required at runtime (version 1.03). Reliable.

## See also

- [Date::ICal](/modules/date-ical/), which depends on this module.
- [DateTime](https://metacpan.org/pod/DateTime) and its `is_leap_year` method.
- [Time::Piece](https://metacpan.org/pod/Time::Piece) and its `is_leap_year` method.
- [Date::Leapyear on MetaCPAN](https://metacpan.org/pod/Date::Leapyear)
- [Date::Leapyear on GitHub](https://github.com/rbowen/date-leapyear)
