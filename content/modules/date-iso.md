---
title: "Date::ISO"
calendar: "ISO 8601 week dates"
summary: "Convert between calendar dates and ISO year, week and day."
cpan: "Date-ISO"
github: "rbowen/date-iso"
status: "1.31, March 2014"
weight: 90
version: "1.31"
released: 2014-03-07
---

## What it is

Most calendars count days inside months. The ISO 8601 week date counts days inside weeks. A date has three parts: a year, a week number, and a day number from 1 (Monday) to 7 (Sunday). Sunday, 20 December 2026 is written `2026-W51-7`: year 2026, week 51, day 7.

Businesses that plan by the week, such as factories, shipping and payroll, like this form. Every week has seven days, every week starts on Monday, and week 17 means the same thing every year.

The tricky part is where a year starts. Week 1 is the week that contains the first Thursday of the year. Put another way, it is the week that contains 4 January, or the first week with at least four of its days in the new year. So the first few days of January can belong to the last week of the previous year, and the last few days of December can belong to week 1 of the next year. Monday, 30 December 2024 is `2025-W01-1`.

An ISO year has 52 or 53 full weeks. Years in which 1 January or 31 December falls on a Thursday have 53. 2026 starts on a Thursday, so it has a week 53. Its last day, Thursday 31 December, is `2026-W53-4`.

## A little history

The module has been around since 2001. Its version history, kept in the module's documentation, begins in April 2001 with the first object-oriented interface. The history is a catalogue of off-by-one mistakes. One entry says the `inverseiso` function "had never actually worked" until April 2001. The module's documentation credits Rick McCarty for the conversion algorithms and says every earlier error came from the author miscopying them.

Version 1.31 reached CPAN on 7 March 2014. The module has not been modernized since. A refresh is planned.

## What the module does

`Date::ISO` is a subclass of [Date::ICal](https://metacpan.org/pod/Date::ICal), so a `Date::ISO` object is also a `Date::ICal` object. You can add weeks, read the epoch time and so on, using the parent's methods.

- **`new`** builds a date from a Gregorian year, month and day, from `year`, `week` and `weekday`, from an epoch time, from an iCalendar string, or from an ISO string with `iso => ...`. The ISO string forms it accepts include `1997-02-05`, `19970205`, `1997-W06`, `1997-W06-2`, `1997W062` and `1997-035` (the 35th day of 1997). Two-digit years are not supported.
- **`iso_year`, `iso_week`, `iso_week_day`** (and `iso_day`) give the three ISO parts of the date.
- **`iso`** on an object returns the string, like `2026-W51-7`.
- **`to_iso` and `from_iso`** do the raw conversions between a Gregorian date and an ISO date. The documentation calls them internal and subject to change.
- **`iso`, `localiso` and `inverseiso`** as plain functions are kept for old code.

The module's own to-do list admits a gap: ISO 8601 also defines time formats, and the module does not accept them yet.

## Install

```
cpanm Date::ISO
```

or

```
cpan Date::ISO
```

The module needs [Date::ICal](https://metacpan.org/pod/Date::ICal), [Date::Leapyear](https://metacpan.org/pod/Date::Leapyear) and Memoize. The installers fetch them for you.

If you only need week numbers and are starting new code, [DateTime](https://metacpan.org/pod/DateTime) is a better choice. See the next section.

## Examples

These ran against the module source in this repository, using Date::ICal 2.682 from CPAN. Date::ICal was not installed on the test machine, so the run pointed Perl at a downloaded copy. Once Date::ICal is installed, the module loads and runs.

```perl
use Date::ISO;

my $d = Date::ISO->new( year => 2026, month => 12, day => 20 );
print $d->iso, "\n";
printf "%d week %d day %d\n", $d->iso_year, $d->iso_week, $d->iso_week_day;
```

Output:

```
2026-W51-7
2026 week 51 day 7
```

From an ISO week date back to a calendar date:

```perl
my $w = Date::ISO->new( iso => '2026-W51-7' );
printf "%04d-%02d-%02d\n", $w->year, $w->month, $w->day;
```

Output:

```
2026-12-20
```

A date at the start of January that belongs to the old ISO year:

```perl
my $j = Date::ISO->new( year => 2005, month => 1, day => 1 );
print $j->iso, "\n";
```

Output:

```
2004-W53-6
```

The old function interface turns a week date into year, month and day. Week 53 of 2026 exists, and its Thursday is the last day of the year:

```perl
my ($y, $m, $dd) = Date::ISO::inverseiso( 2026, 53, 4 );
print "$y-$m-$dd\n";
```

Output:

```
2026-12-31
```

Because the object is also a `Date::ICal`, you can add weeks. Two weeks after 2026-W51-7 lands in week 53, the week that crosses into 2027:

```perl
my $n = Date::ISO->new( iso => '2026-W51-7' );
$n->add( week => 2 );
print $n->iso, "\n";
```

Output:

```
2026-W53-7
```

### In DateTime

`DateTime` has week methods built in. `$dt->week` returns the ISO week year and week number, and `$dt->week_year` and `$dt->week_number` return them one at a time. `$dt->week_number` is what to reach for in new code. [DateTime::Format::ISO8601](https://metacpan.org/pod/DateTime::Format::ISO8601) parses ISO 8601 strings, including week dates such as `2026-W51-7`, into `DateTime` objects.

## Sources

- [ISO week date, Wikipedia](https://en.wikipedia.org/wiki/ISO_week_date). Supports the week 1 rule, the 52 or 53 week years, which years have 53 weeks, and the 2026-W51-7 and 2024-12-30 examples. A good summary that cites the mathematics behind it; check it against a second source for anything that matters.
- [A Summary of the International Standard Date and Time Notation, Markus Kuhn](https://www.cl.cam.ac.uk/~mgk25/iso-time.html). Supports week 1 containing the first Thursday and 4 January, weeks starting on Monday, and week numbers running from 01 to 53. A well-known explainer by a university researcher; it is not the standard itself.
- [DateTime, MetaCPAN](https://metacpan.org/pod/DateTime). Supports the description of `week`, `week_year` and `week_number`. The module's own documentation, so reliable for what the module does.
- [DateTime::Format::ISO8601, MetaCPAN](https://metacpan.org/pod/DateTime::Format::ISO8601). Supports the statement that it parses ISO 8601 formats, including the week forms. The module's own documentation.
- The `Date::ISO` source and documentation in this repository (`lib/Date/ISO.pm`, version 1.31). Supports the list of methods, the accepted string forms, the version history and the credit to Rick McCarty. The primary source for what the module does. I ran every example above against it.

## See also

- [Date::ISO on MetaCPAN](https://metacpan.org/pod/Date::ISO) and [on GitHub](https://github.com/rbowen/date-iso)
- [Date::ICal](/modules/date-ical/), the parent class, on this site
- [Date::Leapyear](/modules/date-leapyear/), used for leap year tests, on this site
- [Date::DayOfWeek](/modules/date-dayofweek/), for the weekday of any date, on this site
- [DateTime](https://metacpan.org/pod/DateTime) and [DateTime::Format::ISO8601](https://metacpan.org/pod/DateTime::Format::ISO8601)
