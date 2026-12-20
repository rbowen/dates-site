---
title: "Date::Discordian"
calendar: "The Discordian calendar"
summary: "Five seasons of 73 days, St. Tib's Day, and the holydays. Hail Eris."
cpan: "Date-Discordian"
github: "rbowen/date-discordian"
status: "2.14, December 2026"
weight: 20
version: "2.14"
released: 2026-12-17
image:
  file: "images/modules/date-discordian.jpg"
  alt: "A typewritten page from the Principia Discordia titled 'Perpetual date converter from Gregorian to POEE calendar'. It lists the five seasons with their patron apostles, the five days of the week, the apostle and season holydays, and St. Tib's Day, above a table that maps each Gregorian date to a season day."
  title: "Principia Discordia, 4th edition, page 00034 (djvu page 37)"
  creator: "Malaclypse the Younger (Greg Hill) and Lord Omar Khayyam Ravenhurst (Kerry Wendell Thornley)"
  date: "March 1970"
  license: "Public domain"
  source: "https://commons.wikimedia.org/wiki/File:Principia_Discordia_(1970).djvu"
  changes: "Rendered page 37 of the DjVu file as a JPEG and resized"
---

## What it is

The Discordian calendar is the calendar of Discordianism, the "religion" of the *Principia Discordia*. It lines up with the Gregorian calendar day for day, and it renames everything.

The year has five seasons of 73 days each: Chaos, Discord, Confusion, Bureaucracy and Aftermath. The week has five days: Sweetmorn, Boomtime, Pungenday, Prickle Prickle and Setting Orange. That makes 73 weeks in a year, and every year starts on a Sweetmorn. Years are counted as YOLD, the Year of Our Lady of Discord. YOLD is the Gregorian year plus 1166, so 2026 is 3192 YOLD.

Each season has two holydays. The fifth day is an Apostle holyday, named for the season's patron apostle. The fiftieth day is a Season holyday.

In a leap year there is one extra day, St. Tib's Day, between Chaos 59 and Chaos 60. It belongs to no season and no week. Setting Orange follows it as Chaos 60, and the weekday cycle goes on as if nothing happened.

Date::Discordian turns a Gregorian date into the Discordian date and back. It is a Perl module, and it comes with `pddate`, a Perl version of the Unix `ddate` command.

## A little history

The calendar is described in the *Principia Discordia*, on page 00034 of the book. The Principia was written by Greg Hill (Malaclypse the Younger) with Kerry Wendell Thornley (Lord Omar Khayyam Ravenhurst) and others. The first edition was printed in 1963, and a second edition followed in 1965 in a run of five copies.

Year 1 YOLD is 1166 BC, the year of the Curse of Greyface in the Principia. The abbreviation "YOLD" does not appear in the Principia, which uses the phrase "Year of Our Lady of Discord" once.

The Principia names eleven special dates: the five Apostle holydays, the five Season holydays and St. Tib's Day. Discordians have invented many others since.

The Unix `ddate` command prints the Discordian date. It shipped in the util-linux package from at least 1994 and was removed from util-linux in October 2012. It now has its own upstream source, and Debian, FreeBSD, Fedora and Gentoo packaged it separately.

Date::Discordian is older than most of these changes. Version 1.00 went to CPAN in YOLD 3166, in the module's own words "Prickle Prickle (Zaraday), Bureaucracy 5". Matt Cashner (Sungo the Funky) wrote the original holyday handling, and Jean Forget reported several fence-post bugs in the early versions. The `Changes` file explains that version 1.26 was given "a new, entirely meaningless version number" because of the Law of Fives: 1 - 2 + 6 = 5. Version 2.14 is the current release.

The module's own documentation says: "I'm really not sure how this would ever be used, so if you actually use this, send me a note."

## What the module does

Two functions are exported by default.

* `discordian($epoch)` returns the Discordian date for an epoch time (seconds since 1970-01-01 UTC) as a string. With no argument it uses the current time.
* `inverse_discordian($string)` goes the other way and returns the epoch time of midnight UTC on that day. It accepts any mix of upper and lower case, a missing weekday, comma or "YOLD", and `ddate`'s spelling "Prickle-Prickle". If you name a weekday or holyday, it must be right for the date. `'Boomtime, Chaos 1 YOLD 3166'` is an error, because Chaos 1 is always a Sweetmorn.

For more, make an object with `Date::Discordian->new(...)`. You can give it an epoch time, an iCalendar string (`ical => '20010105Z'`), a Gregorian `year`, `month` and `day`, or a Discordian string. Then ask it for:

* `season`, `discoday`, `yold`: the parts of the date.
* `holyday`: the holyday's name, or `undef`.
* `holyday_type`: `apostle`, `season`, or `undef`.
* `apostle`: the season's patron apostle.
* `format($string)`: your own layout, using the codes of `ddate(1)`.
* `year`, `month`, `day`, `epoch`, `ical`: the Gregorian side.

On St. Tib's Day the season, weekday, holyday and apostle are all `undef`.

An object prints as its Discordian date, and objects compare and sort as instants in time. A date also compares with a DateTime object, and the module converts to and from DateTime. DateTime is optional.

Three more things the module handles:

* **Time zones.** The default is UTC. Pass `local => 1` to use the computer's time zone.
* **Calendars.** The default is the Gregorian calendar for every year, as `ddate` does. Pass `calendar => 'julian'` for the Julian calendar, or `'historical'` for Julian until October 4, 1582 and Gregorian from October 15, 1582.
* **Errors.** Bad input stops with an error. Earlier versions returned a made-up date.

### The holydays

| Season | Apostle | Day 5 | Day 50 | Gregorian dates |
|---|---|---|---|---|
| Chaos | Hung Mung | Mungday | Chaoflux | Jan 5, Feb 19 |
| Discord | Dr. Van Van Mojo | Mojoday | Discoflux | Mar 19, May 3 |
| Confusion | Sri Syadasti | Syaday | Confuflux | May 31, Jul 15 |
| Bureaucracy | Zarathud | Zaraday | Bureflux | Aug 12, Sep 26 |
| Aftermath | The Elder Malaclypse | Maladay | Afflux | Oct 24, Dec 8 |

The Gregorian dates are the same in leap years.

### The pddate script

`pddate` prints a Discordian date. With no arguments it prints today in the computer's time zone. With a day, month and year it prints that Gregorian date. An argument starting with `+` is a format string.

It has its own name so that it does not replace a `ddate` you already have installed.

### Compared with ddate(1)

The output is the same except for two spellings. `pddate` writes "Prickle Prickle" and "Aftermath". `ddate` writes "Prickle-Prickle" and "The Aftermath". The Principia's own table uses the hyphen and "The Aftermath", so `ddate` is closer to the book here. Years are counted as astronomers count them, so year 0 is 1 BC, and `ddate` has no year 0. `pddate` also prints a clear error and exits with status 1 for a bad date or format.

The module does what `ddate` does not: it converts back, knows the holydays and apostles, works with DateTime and the Julian calendar, and can be called from other Perl code.

## Install

```
cpanm Date::Discordian
```

or

```
cpan Date::Discordian
```

## Examples

These were run against version 2.14.

```perl
use Date::Discordian;

print discordian(946684800), "\n";
print inverse_discordian("Chaos 1, 3166"), "\n";
```

```
Sweetmorn, Chaos 1 YOLD 3166
946684800
```

An object, with a holyday and its apostle:

```perl
my $d = Date::Discordian->new( ical => '20010105Z' );
print "$d\n";
print join( '|', $d->season, $d->discoday, $d->yold,
                 $d->holyday, $d->holyday_type, $d->apostle ), "\n";
print $d->format('%{%A, the %e of %B%}, %Y YOLD'), "\n";
```

```
Setting Orange (Mungday), Chaos 5 YOLD 3167
Chaos|Setting Orange|3167|Mungday|apostle|Hung Mung
Setting Orange, the 5th of Chaos, 3167 YOLD
```

St. Tib's Day, and the day after it:

```perl
my $t = Date::Discordian->new( year => 2024, month => 2, day => 29 );
print $t->discordian, "\n";
print defined $t->season ? "has a season" : "no season", "\n";
print Date::Discordian->new( year => 2024, month => 3, day => 1 )->discordian, "\n";
```

```
St. Tib's Day YOLD 3190
no season
Setting Orange, Chaos 60 YOLD 3190
```

The Battle of Hastings, written in the Julian calendar:

```perl
my $h = Date::Discordian->new(
    year => 1066, month => 10, day => 14, calendar => 'julian' );
print $h->discordian, "\n";
print $h->ical, "\n";
```

```
Pungenday, Aftermath 1 YOLD 2232
10661020Z
```

A format that stops unless the day is a holyday. `%N` ends the output on ordinary days, so only Mungday gets the second line:

```perl
my $fmt = "Today is %{%A, the %e of %B%}, %Y.%N%nCelebrate %H";
print Date::Discordian->new( ical => '20010103Z' )->format($fmt), "\n";
print Date::Discordian->new( ical => '20010105Z' )->format($fmt), "\n";
```

```
Today is Pungenday, the 3rd of Chaos, 3167.
Today is Setting Orange, the 5th of Chaos, 3167.
Celebrate Mungday
```

From the shell, `pddate` next to `ddate` (the Homebrew build here):

```
$ pddate 26 9 1995
Prickle Prickle, Bureaucracy 50, 3161 YOLD
$ ddate 26 9 1995
Prickle-Prickle, Bureaucracy 50, 3161 YOLD
$ pddate 29 2 2024
St. Tib's Day, 3190 YOLD
$ pddate +'%{%A, the %e of %B%}, %Y. %N%nCelebrate %H' 26 9 1995
Prickle Prickle, the 50th of Bureaucracy, 3161.
Celebrate Bureflux
```

## Sources

* Date::Discordian 2.14: the module's source, `README`, `Changes`, `bin/pddate` and tests, read from the local repository. Supports everything about what the module does, its examples (all run for this page), and its own history. Primary source, with the author's jokes.
* [Discordian calendar, Wikipedia](https://en.wikipedia.org/wiki/Discordian_calendar), read December 2026. Supports the seasons, week, YOLD count, St. Tib's Day, the holydays, the Principia page reference and the history of `ddate`. A good summary that cites the Principia. Check anything important against the Principia itself.
* [Principia Discordia, Wikipedia](https://en.wikipedia.org/wiki/Principia_Discordia), read December 2026. Supports the authors and the 1963 and 1965 editions. Good for orientation. Not primary.
* [Principia Discordia (1970), Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Principia_Discordia_(1970).djvu). The scan of the fourth edition, March 1970, used for the image on this page. Commons marks it public domain because it was published in the United States between 1931 and 1977 without a copyright notice. I viewed page 00034 of the scan, and its table matches the calendar described above, including the hyphen in "Prickle-Prickle" and "The Aftermath".
* [`ddate(1)`](https://en.wikipedia.org/wiki/Discordian_calendar#Implementations): the Homebrew `ddate` installed on this computer was run for the comparison. Its output is as printed above. I did not read its source.

## See also

* [Date::Discordian on MetaCPAN](https://metacpan.org/pod/Date::Discordian)
* [Source on GitHub](https://github.com/rbowen/date-discordian) and its [issue tracker](https://github.com/rbowen/date-discordian/issues)
* [DateTime](https://metacpan.org/pod/DateTime) and [DateTime::Calendar::Discordian](https://metacpan.org/pod/DateTime::Calendar::Discordian), another Discordian calendar for DateTime
* [Date::Easter](/modules/date-easter/) and the other calendars on this site, listed on the [modules page](/modules/)
