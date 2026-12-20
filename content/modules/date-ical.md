---
title: "Date::ICal"
calendar: "iCalendar dates"
summary: "Date objects for the iCalendar format. Written by Rich Bowen with the Reefknot project; now maintained by Michal Josef Špaček (SKIM)."
cpan: "Date-ICal"
github: "michal-josef-spacek/Date-ICal"
status: "2.682, May 2023"
weight: 100
version: "2.682"
released: 2023-05-24
maintainer: "Michal Josef Špaček (SKIM)"
---

## What it is

iCalendar is the format your calendar program uses when it sends you a meeting invitation or exports an event. It is defined in RFC 5545, which replaced the earlier RFC 2445. An iCalendar file is plain text, and its dates look like this: `19971024T120000Z`. That is year 1997, month 10, day 24, the letter `T`, then hour 12, minute 00, second 00. The trailing `Z` means the time is in UTC.

Date::ICal reads and writes dates in that form. You can create a date from an iCalendar string, from a Unix epoch number, or from separate year, month, day, hour, minute and second values. You can add a duration to a date, subtract one date from another, and compare dates. Durations use the iCalendar notation too: `P2W3DT7H9M` means two weeks, three days, seven hours and nine minutes.

The module's documentation describes it as "intended to be a base class for other date/calendar modules that know about ICal time format also." Other date modules were meant to build on it.

## A little history

Rich Bowen wrote Date::ICal in 2001. The Changes file records that on 2001-06-27 he moved it to the Reefknot repository on SourceForge, with the comment "I hope I don't regret this." The documentation credits "Rich Bowen, and the Reefknot team" and then says "Alas, Reefknot is no more." It points readers to the DateTime project for more modern modules.

The Changes file shows Rich committing to the module through 2009. That entry describes a move to Subversion and a documentation cleanup, and says that DateTime "is where you really should be looking for all of your Perl datetime needs." An unsigned 2011 entry applies a patch from Mark Alway and repeats the reminder to use the DateTime modules.

In 2022 Michal Josef Špaček (SKIM) took over. His changes fix the year handling in `timegm()` so it takes a four-digit year, fix the documentation, repair a dead link to the DateTime project, and add licensing and build metadata. The release of 2023-05-24 removed the deprecation warning the module had printed. The licence is the same as Perl itself.

## What the module does

- **`new`** builds a date. Pass `ical => '19971024T120000Z'`, `epoch => $seconds`, or `year`, `month`, `day`, `hour`, `min` and `sec`.
- **`ical`** and **`epoch`** return the date as an iCalendar string or as Unix seconds.
- **`year`, `month`, `day`, `hour`, `min`, `sec`** return the parts of the date.
- **`day_of_week`** returns 0 for Sunday through 6 for Saturday.
- **`add`** and **`subtract`** move a date by a duration. The `+`, `-`, `+=` and `-=` operators do the same.
- **`compare`** orders two dates, so `<`, `>` and `==` work.
- **`offset_to_seconds`** and **`offset_from_seconds`** convert a UTC offset such as `-0500` to seconds and back.
- **`julian`, `jd2greg`, `greg2jd`** convert between Julian day numbers and Gregorian dates.
- **`clone`** copies a date.

Durations are a separate class, Date::ICal::Duration, which is included in the distribution.

One thing to know when you use it: a date built from `year`, `month` and `day` values is read as local time and then converted to UTC. The example below shows the effect. An `ical` string ending in `Z` is taken as UTC.

## Install

```
cpanm Date::ICal
```

or

```
cpan Date::ICal
```

## Examples

I ran this with the 2.682 source from CPAN, with the machine's time zone set to UTC. Date::ICal needs Date::Leapyear, which I loaded from Rich's copy.

```perl
use Date::ICal;

my $d = Date::ICal->new( ical => '19971024T120000Z' );
print $d->ical, "\n";
print $d->epoch, "\n";
print join( " ", $d->year, $d->month, $d->day, $d->hour, $d->min, $d->sec ), "\n";

my $later = $d + 'P2W3DT7H9M';
print $later->ical, "\n";

my $x = Date::ICal->new( year => 1964, month => 10, day => 16,
                         hour => 16, min => 12, sec => 47 );
print $x->ical, "  day of week: ", $x->day_of_week, "\n";

print( ( $d < $later ) ? "d is earlier\n" : "d is later\n" );
print Date::ICal->new( epoch => 0 )->ical, "\n";

my $diff = $d - $later;
print ref($diff), " ", $diff->as_ical, "\n";
```

Output:

```
19971024T120000Z
877694400
1997 10 24 12 0 0
19971110T190900Z
19641016T161247Z  day of week: 5
d is earlier
19700101Z
Date::ICal::Duration -P2W3DT7H9M
```

1964-10-16 was a Friday, so day of week 5 is right. With the time zone set to `America/New_York` the same program prints `19641016T211247Z` for the `year`/`month`/`day` date, because 16:12:47 local time is 21:12:47 UTC. The other lines do not change.

I left out `days_this_year`. In this run it printed an object reference and a warning, so I could not confirm it works.

## Sources

- [Date::ICal on MetaCPAN](https://metacpan.org/dist/Date-ICal) and [MetaCPAN release API record](https://fastapi.metacpan.org/v1/release/Date-ICal). Version 2.682, release date 2023-05-24, author SKIM, repository, licence. Reliable: this is the registry's own data.
- Date-ICal-2.682 tarball from CPAN ([download](https://cpan.metacpan.org/authors/id/S/SK/SKIM/Date-ICal-2.682.tar.gz)): the `Changes` file, the module's POD, `README`, `INTERNALS` and `META.json`. Supports the history, the author credits, the method list and the examples above. Reliable for what the project recorded. Changes entries are commit messages, so they show intent, not outside confirmation.
- [RFC 5545, Internet Calendaring and Scheduling Core Object Specification (iCalendar)](https://www.rfc-editor.org/rfc/rfc5545.txt), September 2009. Supports the date-time format and the statement that it obsoletes RFC 2445. Reliable: this is the standard.
- [RFC 2445](https://www.rfc-editor.org/rfc/rfc2445.txt), November 1998. I opened only its header, to confirm it is the earlier standard. Reliable.

I found no source outside the module's own files for Reefknot beyond what the Changes and documentation say, so the page makes no further claims about that project.

## See also

- [DateTime](https://metacpan.org/pod/DateTime), the module the Date::ICal documentation recommends for new work.
- [DateTime::Format::ICal](https://metacpan.org/pod/DateTime::Format::ICal), which reads and writes iCalendar date strings with DateTime objects.
- [Net::ICal](https://metacpan.org/pod/Net::ICal), listed in the module's own See Also.
- [Date::Leapyear](/modules/date-leapyear/), a dependency of Date::ICal, written by Rich Bowen.
- [Date::ICal on MetaCPAN](https://metacpan.org/dist/Date-ICal) and [on GitHub](https://github.com/michal-josef-spacek/Date-ICal).
