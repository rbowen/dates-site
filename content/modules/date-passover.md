---
title: "Date::Passover"
calendar: "The Hebrew calendar"
summary: "When is Passover? When is Rosh Hashanah? An exact Hebrew calendar, checked against reference data for years 1 to 9999."
cpan: "Date-Passover"
github: "rbowen/date-passover"
status: "2.07, December 2026"
weight: 40
version: "2.07"
released: 2026-12-18
---

## What it is

The Hebrew calendar is the calendar of Jewish religious life. It is in daily use today, and it sets the dates of Rosh Hashanah (the new year), Yom Kippur, Sukkot, Hanukkah, Purim, Passover and Shavuot. This page describes how the arithmetic works. It is written with respect for a calendar that people live by, not only a puzzle for programmers.

It is a lunisolar calendar. Months follow the moon, and years follow the sun. A month is 29 or 30 days long, and a plain year has twelve of them, 353 to 355 days in all. Twelve lunar months are about eleven days shorter than a solar year. To keep Passover in the spring, a thirteenth month (a second Adar) is added in seven years out of every nineteen. Those are years 3, 6, 8, 11, 14, 17 and 19 of the 19-year cycle. A leap year has 383 to 385 days.

Each month begins at the *molad*, the "birth" of the new moon. The calendar does not watch the sky. It uses a fixed average month of 29 days, 12 hours and 793 "parts" (a part is 1/1080 of an hour, or 3⅓ seconds). That is about 29.530594 days, close to the real average lunar month.

Then come the *dehiyyot*, four rules that postpone Rosh Hashanah, and with it the length of the year:

* **Lo ADU Rosh**: Rosh Hashanah never falls on a Sunday, Wednesday or Friday. This keeps Yom Kippur off a Friday or Sunday, and Hoshana Rabbah off Shabbat.
* **Molad zaken**: if the molad is at or after noon, Rosh Hashanah moves one day later.
* **GaTaRaD** and **BeTUTeKaPoT**: two rarer rules that stop a year from having an impossible length (the module's documentation names 356 days and 382 days).

Passover (15 Nisan) is always 163 days before the Rosh Hashanah that falls in the same Gregorian year. That makes the whole festival cycle follow from one calculation.

Jewish holidays begin at sundown the evening before. The module returns the civil (Gregorian) date of the first *day*. Passover 1996 is listed as 4 April, and the seder is the evening of 3 April.

## A little history

In the time of the Mishnah, new months were set by witnesses who saw the new crescent moon and testified to the court. Leap months depended on the ripening of the barley, the fruit of the trees and the equinox. Between about 70 and 1178 CE the observed calendar was gradually replaced by a calculated one.

A tradition, first mentioned by Hai Gaon (died 1038), credits Hillel II with the calculated calendar in 358 to 359 CE. Scholars question that account. The rules of the calendar appear to have reached their present form by the early 9th century, and the Persian astronomer al-Khwarizmi described them in 823. In 1178 Maimonides set out all the rules, and their scriptural basis, in the *Mishneh Torah*. The Karaite and Samaritan communities keep different calendars that are not based on these rules.

The rabbinic calendar counts years from creation (*anno mundi*). Adding 3761 to a Gregorian year number gives the Hebrew year that begins at Rosh Hashanah in that year. The module uses that offset.

The calculation in the module comes from *Calendrical Calculations* by Nachum Dershowitz and Edward Reingold. Version 1 of the module used a Gauss/Conway approximation, which only worked for 1900 to 2099. The only source located that credits Conway with a Rosh Hashanah rule is [a University of Texas course page](https://quasar.as.utexas.edu/BillInfo/ReligiousCalendars.html), which cites no publication.

## What the module does

You give it a Gregorian year from 1 to 9999. It tells you the Gregorian date of a holiday that year.

* `passover` and `roshhashanah` are exported by default.
* `yomkippur`, `sukkot`, `purim`, `shavuot` and `hanukkah` are available on request, or all together with `:all`.
* In list context you get `($month, $day)`. In scalar context you get a small date object that prints as `YYYY-MM-DD`. It has `year`, `month`, `day`, `ymd`, `dow` (0 is Sunday), `rd` (a day number), `ical`, `datetime` (a DateTime object, if DateTime is installed) and `utc_rd_values`. Objects compare by day.
* A bad year (missing, not an integer, or outside 1 to 9999) is an error. Version 1 only warned and returned a made-up answer.
* Dates before 1583 use the proleptic Gregorian calendar, which is the Gregorian calendar extended backwards.

Version 2.x does the Hebrew calendar exactly, with integer arithmetic. I checked every year from 1 to 9999 against the Python `convertdate` library. The tests also check Rosh Hashanah's weekday and the year length for every year. Only core Perl modules are needed. The package also installs a command-line script, `passover`.

## Install

```
cpanm Date::Passover
cpan Date::Passover
```

## Examples

These are from version 2.07.

```perl
use Date::Passover;

my ($month, $day) = passover(2027);
print "$month $day\n";
print scalar passover(2027), "\n";
print scalar roshhashanah(2026), "\n";
```

```
4 22
2027-04-22
2026-09-12
```

A few years in a row:

```perl
use Date::Passover;
for my $y (2026 .. 2029) {
    print "$y: Rosh Hashanah ", scalar roshhashanah($y),
          ", Passover ", scalar passover($y), "\n";
}
```

```
2026: Rosh Hashanah 2026-09-12, Passover 2026-04-02
2027: Rosh Hashanah 2027-10-02, Passover 2027-04-22
2028: Rosh Hashanah 2028-09-21, Passover 2028-04-11
2029: Rosh Hashanah 2029-09-10, Passover 2029-03-31
```

Other holidays, and the day of the week (0 is Sunday):

```perl
use Date::Passover qw(:all);
print scalar yomkippur(2026), "\n";
print scalar hanukkah(2026), "\n";
print scalar purim(2027), "\n";
my $p = passover(1996);
print "$p dow ", $p->dow, "\n";
```

```
2026-09-21
2026-12-05
2027-03-23
1996-04-04 dow 4
```

A year out of range is an error:

```perl
use Date::Passover;
eval { passover(0) };
print $@;
```

```
passover: year 0 is out of range (1 to 9999) at example.pl line 3.
```

The `passover` script prints the holidays for a year:

```
passover 2027
```

## Sources

* Date::Passover source, POD and ChangeLog (`/lib/Date/Passover.pm`, `ChangeLog` in the module repository): what the module does, how it was checked, and the version history. Primary source for the module's behavior.
* [Hebrew calendar, Wikipedia](https://en.wikipedia.org/wiki/Hebrew_calendar): the lunisolar structure, the 19-year cycle and its leap years, the four postponement rules, year lengths, and the history of the calculated calendar (Hai Gaon, Hillel II, al-Khwarizmi, Maimonides, Karaites). A good overview with citations to scholarly works such as Sacha Stern's *Calendar and Community*. A pointer to those works, not proof by itself.
* [Molad, Wikipedia](https://en.wikipedia.org/wiki/Molad): the mean month of 29 days, 12 hours and 793 parts. Useful, with the same caveat as above.
* *Calendrical Calculations*, Nachum Dershowitz and Edward Reingold (Cambridge University Press). The method the module uses.
* [convertdate](https://github.com/fitnr/convertdate), the Python library I used for checking.
* William H. Jefferys, [Religious calendars](https://quasar.as.utexas.edu/BillInfo/ReligiousCalendars.html), University of Texas. It credits Conway with the Easter and Rosh Hashanah rules, with Passover counted from Rosh Hashanah. No publication is cited, so the attribution is unconfirmed. See [John Conway and the calendar](/conway/).
* [MetaCPAN API](https://fastapi.metacpan.org/v1/release/DateTime-Calendar-Hebrew) and [the Date-Hebrew-Simple release record](https://fastapi.metacpan.org/v1/release/Date-Hebrew-Simple): the one-line descriptions of the two related modules.

## See also

* [DateTime::Calendar::Hebrew](https://metacpan.org/pod/DateTime::Calendar::Hebrew): "Dates in the Hebrew calendar," for the DateTime family.
* [Date::Hebrew::Simple](https://metacpan.org/pod/Date::Hebrew::Simple): a Hebrew date object.
* [Date::Easter](/modules/date-easter/): the date of Easter. Also by me.
* [John Conway and the calendar](/conway/): the Doomsday rule, and who credits him with the Easter and Rosh Hashanah rules.
* [Date::Passover on MetaCPAN](https://metacpan.org/dist/Date-Passover) and [on GitHub](https://github.com/rbowen/date-passover).
