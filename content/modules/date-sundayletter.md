---
title: "Date::SundayLetter"
calendar: "Sunday letters"
summary: "The dominical letters of the church calendar, for any year."
cpan: "Date-SundayLetter"
github: "rbowen/date-sundayletter"
status: "1.16, December 2026"
weight: 60
version: "1.16"
released: 2026-12-18
image:
  file: "images/modules/date-sundayletter.jpg"
  alt: "A page from a medieval manuscript calendar, the month of February. A ruled table lists saints' days in black and red ink, with a column of small letters a to g repeating down the page beside the dates."
  title: "Page of calendar for February (NYPL b12455533-426149)"
  creator: "Anonymous medieval scribe; scan by the New York Public Library"
  date: "1260"
  license: "Public domain"
  source: "https://commons.wikimedia.org/wiki/File:Page_of_calendar_for_February_(NYPL_b12455533-426149).tif"
  changes: "Converted from TIFF to JPEG and resized"
---

## What it is

A Sunday letter, also called a dominical letter, is one letter from A to G that names the year. It tells you which days of that year are Sundays.

Here is how it works. Label 1 January with A, 2 January with B, and so on up to 7 January with G. Then start over: 8 January is A again. Keep going all year. Every Sunday in the year now carries the same letter, and that letter is the year's Sunday letter.

If 1 January is a Sunday, every A day is a Sunday, so the letter is A. If 1 January is a Monday, the first Sunday is 7 January, so the letter is G. And so on:

| 1 January falls on | First Sunday | Sunday letter |
|---|---|---|
| Sunday | 1 January | A |
| Monday | 7 January | G |
| Tuesday | 6 January | F |
| Wednesday | 5 January | E |
| Thursday | 4 January | D |
| Friday | 3 January | C |
| Saturday | 2 January | B |

Leap years get two letters. The extra day in February pushes every later date one day further along the week, so from 1 March on, Sundays carry the letter before the one they had in January and February. The first letter covers January and February, the second covers the rest of the year. The year 2024 is GF. The year 2000 is BA.

With the letter and a calendar that lists the letters beside the dates, you can find the Sundays of any year without counting.

## A little history

The letters come from Roman calendars. Roman stone calendars marked the days with a repeating run of eight letters, A to H, for the nine-day market cycle (the *nundinae*). When the seven-day week arrived, a second run of seven letters, A to G, was added next to it. Christian calendars kept the seven-letter run, starting with A on 1 January, and used it to mark Sundays. "Dominical" comes from the Latin *dominica*, Sunday. This account follows Herbert Thurston's 1909 Catholic Encyclopedia article, as quoted in Wikipedia.

Churches used the letters to build the calendar for a given year. Easter moves, and most saints' days do not, so a calendar-maker needed to know the weekdays. Along with the Golden Number (which locates the moon in its 19-year cycle), the Sunday letter gave a reader a quick look-up in a printed Easter table. The image on this page shows the idea: a February page of a thirteenth-century calendar, with a column of repeating letters beside the saints' days.

Leap years were handled differently in different traditions. In the Catholic calendar the leap day is a doubled 24 February, and both halves carry the letter F. After 1662 the Anglican calendar added a 29 February with no letter of its own. In both, the letter changes after the extra day.

## What the module does

`Date::SundayLetter` gives you the Sunday letter or letters for a year.

- `sundayletter($year)` returns the letter, or two letters in a leap year (January and February first, then the rest of the year).
- `letter($year)` does the same, with a shorter name. Both are exported by default.
- `parameter($year)` returns the number the calculation uses to track how far the Gregorian calendar has drifted from the Julian one. It is the same for every year in a century. You have to ask for it by name.

The letters follow the Gregorian calendar, and its rules are applied to every year, including years before 1582. Year 0 is 1 BC, and negative years count back from there. For the Julian calendar's letters, see `eastern_sunday_letter` in DateTime::Event::Easter.

The year must be a whole number. Anything else (`2026.5`, an empty string, a reference) makes the module croak with a message that names your line of code.

## Install

```
cpanm Date::SundayLetter
```

or

```
cpan Date::SundayLetter
```

## Examples

I ran these against version 1.16.

```perl
use Date::SundayLetter;

for my $year (1582, 1900, 1996, 2000, 2024, 2026) {
    print "$year ", letter($year), "\n";
}
```

Output:

```
1582 C
1900 G
1996 GF
2000 BA
2024 GF
2026 D
```

The leap years (1996, 2000, 2024) have two letters. The others have one.

The parameter, for 2026:

```perl
use Date::SundayLetter qw(parameter);
print parameter(2026), "\n";
```

Output:

```
6
```

A bad year:

```perl
use Date::SundayLetter;
print letter(2026.5);
```

Output:

```
Year must be an integer, not '2026.5' at -e line 1.
```

## Sources

- [Dominical letter, Wikipedia](https://en.wikipedia.org/wiki/Dominical_letter). Source for the Roman origin, the eight-letter and seven-letter runs, the meaning of "dominical", and the Catholic and Anglican leap-day rules. It quotes Thurston (1909) at length. Wikipedia is a pointer; the primary sources it cites carry the weight.
- Herbert Thurston, "Dominical Letter", *The Catholic Encyclopedia*, vol. 5 (1909). I read it only as quoted in the Wikipedia article above. A reliable reference work for its time.
- [Page of calendar for February (NYPL b12455533-426149)](https://commons.wikimedia.org/wiki/File:Page_of_calendar_for_February_(NYPL_b12455533-426149).tif), Wikimedia Commons. Source for the image. Commons dates it to 1260 and lists it as public domain; the manuscript is catalogued by the New York Public Library.
- The module's own documentation (Date::SundayLetter 1.16), by Rich Bowen. Source for the table, the leap-year rule as implemented, the examples and the Easter-table use. It cites *The Oxford Companion to the Year* by Bonnie Blackburn and Leofranc Holford-Strevens (Oxford University Press, 1999), which I did not open.

## See also

- [Date::GoldenNumber](/modules/date-goldennumber/), the companion for Easter tables.
- [Date::Easter](/modules/date-easter/), for the date of Easter itself.
- [Date::Vruceleto](https://metacpan.org/pod/Date::Vruceleto) by Roman Pavlov, the Russian Sunday letters (the *vruceleto*), written in Cyrillic.
- [DateTime::Event::Easter](https://metacpan.org/pod/DateTime::Event::Easter), which has Western and Eastern Sunday letters for DateTime users.
- [Date::SundayLetter on MetaCPAN](https://metacpan.org/pod/Date::SundayLetter) and [on GitHub](https://github.com/rbowen/date-sundayletter).
