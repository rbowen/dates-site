---
title: "Date::GoldenNumber"
calendar: "The 19-year lunar cycle"
summary: "The golden number, the key to medieval Easter tables and to John Conway's date tricks."
cpan: "Date-GoldenNumber"
github: "rbowen/date-goldennumber"
status: "1.23, December 2026"
weight: 50
version: "1.23"
released: 2026-12-18
image:
  file: "images/modules/date-goldennumber.jpg"
  alt: "A page from a medieval manuscript calendar for January. A column of small numerals runs down the left margin, followed by the days of the month and the saints' days in red and blue ink. Vine decoration frames the page, and two small paintings at the bottom show a man warming himself at a fire and a man in yellow with a bundle."
  title: "Calendarium Parisiense, month of January"
  creator: "Unknown (Paris scriptorium)"
  date: "Fourth quarter of the 14th century"
  license: "Public domain"
  source: "https://commons.wikimedia.org/wiki/File:Calendarium_Parisiense_enh.jpg"
  changes: "Resized"
---

## What it is

Every year has a golden number, from 1 to 19. The number goes up by one each year. After 19, it starts again at 1. The year 2026 has golden number 13, so 2027 has 14. Year 1 has golden number 2.

The formula is short: divide the year by 19, take the remainder, and add 1.

The number marks where a year sits in the Metonic cycle. The Metonic cycle is a stretch of 19 years after which the phases of the moon come back to nearly the same dates. A full moon on 5 March this year means a full moon on or near 5 March again 19 years from now. The match is close, not exact. This is why a 19-year table of moon dates was useful for centuries, and why it eventually needed correcting.

The golden number is one of the two numbers behind the old Easter tables. The other is the Sunday letter, which is covered by [Date::SundayLetter](https://metacpan.org/pod/Date::SundayLetter). Between them, a monk with a printed table could find Easter without any astronomy.

## A little history

Meton of Athens, in the 5th century BC, judged the 19-year cycle to be a whole number of days, 6,940. That gives the cycle its name. The Babylonians used the 19-year cycle from the late sixth century BC, and the Hebrew calendar is built on it. Christian churches use a 19-year cycle to compute the date of Easter.

The number itself was not always called golden. It first appears under that role in a calendar composed by Abbo of Fleury around the year 1000. Around 1162, a Master William called it the golden number "because it is more precious than the other numbers." The name also refers to the practice of writing the numbers in gold. The term spread in part through *Massa Compoti*, a poem about calendar computation written by Alexander de Villa Dei around 1200.

The picture on this page is a January page from a 14th-century Paris calendar. The column of numerals in the left margin is the golden numbers. Each numeral sits beside the day on which the new moon falls in that year of the cycle.

John Horton Conway (1937-2020) was an English mathematician who worked on group theory, knot theory, number theory and games, and invented the Game of Life. He published the Doomsday rule, a way to work out the day of the week of any date in your head, in *Eureka* in 1973. The module's documentation notes that most of Conway's date calculation algorithms need the golden number, and that it is inconvenient to have to remember the formula. That is the reason this module exists. One University of Texas course page, by William Jefferys, credits Conway with rules for Easter and Rosh Hashanah built on the golden number. It cites no publication, and no second source is known, so the claim is unconfirmed. The Doomsday article itself says nothing about Easter or the Jewish calendar. Conway's weekday work is in my [Date::Doomsday](https://metacpan.org/pod/Date::Doomsday) and [Date::DayOfWeek](https://metacpan.org/pod/Date::DayOfWeek).

For many years the module lived inside the Date-Passover distribution, because Date::Passover 1.x used it to find Rosh Hashanah. Date::Passover 2.x calculates the Hebrew calendar exactly and no longer needs it. Version 1.20, released on 18 December 2026, made it a distribution of its own. The current release is 1.23.

## What the module does

It has one function, `golden`.

`golden($year)` returns the golden number of the year, from 1 to 19. It is exported by default. Years before 1 work too: year 0 (1 BC) has golden number 1, and year -1 has golden number 19.

`golden` croaks, meaning it stops with an error that names the line of your code, if you give it no year, a year that is not a whole number (`1996.5` and `1e3` are not years), a reference, or more than one argument.

## Install

```
cpanm Date::GoldenNumber
```

or

```
cpan Date::GoldenNumber
```

## Examples

The first two are from the module's synopsis.

```perl
use Date::GoldenNumber;
print golden(1992), "\n";
print golden(2026), "\n";
print golden(1), "\n";
print golden(0), "\n";
print golden(-1), "\n";
```

Output:

```
17
13
2
1
19
```

Bad input stops with a message:

```perl
use Date::GoldenNumber;
eval { golden(1996.5) };
print $@;
```

Output:

```
golden: year '1996.5' is not an integer at -e line 1.
```

### Rosh Hashanah

This is the formula Date::Passover 1.x used for Rosh Hashanah, for the years 1900 to 2099, taken from the module's documentation. It needs the golden number twice. The module's documentation says that, as printed, it gives the right date for every year from 1900 to 2099, checked against the exact Hebrew calendar in Date::Passover 2.x.

```perl
use Date::GoldenNumber;
use Time::Local qw(timegm);

sub rosh_hashanah {
    my $year = shift;
    my $g    = golden($year);
    my $y    = $year - 1900;

    # Day of September, with a fraction
    my $day = 6.057778996 + 1.554241797 * ( ( 12 * $g ) % 19 )
        + 0.25 * ( $y % 4 ) - 0.003177794 * $y;

    # Postponements. The weekday of September int($day), 0 = Sunday.
    my $dow = ( gmtime( timegm( 0, 0, 12, 1, 8, $year )
        + ( int($day) - 1 ) * 86400 ) )[6];
    my $frac = $day - int($day);
    if ( $dow == 0 || $dow == 3 || $dow == 5 ) {
        $day++;
    }
    elsif ( $dow == 1 && $frac >= 23269 / 25920 && ( 12 * $g ) % 19 > 11 ) {
        $day++;
    }
    elsif ( $dow == 2 && $frac >= 1367 / 2160 && ( 12 * $g ) % 19 > 6 ) {
        $day += 2;
    }

    $day = int($day);
    return $day > 30 ? ( 10, $day - 30 ) : ( 9, $day );    # (month, day)
}

print join( "-", rosh_hashanah(2026) ), "\n";
print join( "-", rosh_hashanah(2025) ), "\n";
```

Output, as month-day:

```
9-12
9-23
```

That is 12 September 2026 and 23 September 2025. Outside 1900 to 2099 the formula drifts, so for other years use [Date::Passover](/modules/date-passover/), which calculates the Hebrew calendar exactly.

## Sources

- [Date::GoldenNumber source and documentation, version 1.23](https://github.com/rbowen/date-goldennumber): the function, the errors, the Rosh Hashanah example, the Conway section and the distribution history. The module itself.
- [Wikipedia, "Golden number (time)"](https://en.wikipedia.org/wiki/Golden_number_(time)): the formula, Abbo of Fleury around 1000, Master William around 1162, the gold lettering, *Massa Compoti*, and the caption for the picture. It cites C. Philipp E. Nothaft, *Scandalous Error* (Oxford University Press, 2018), pages 57-58, and W. E. van Wijk, *Le Nombre d'Or* (Nijhoff, 1936).
- [Wikipedia, "Metonic cycle"](https://en.wikipedia.org/wiki/Metonic_cycle): Meton of Athens and 6,940 days, Babylonian and Hebrew use, and the cycle's use for Easter.
- [Wikipedia, "Doomsday rule"](https://en.wikipedia.org/wiki/Doomsday_rule): Conway devised it in 1973. It cites Conway's own article "Tomorrow is the Day After Doomsday," *Eureka*, October 1973.
- [Wikipedia, "John Horton Conway"](https://en.wikipedia.org/wiki/John_Horton_Conway): his dates and fields of work.
- William H. Jefferys, [Religious calendars](https://quasar.as.utexas.edu/BillInfo/ReligiousCalendars.html), University of Texas. The only source located that credits Conway with the Easter and Rosh Hashanah rules, using the golden number. It cites no publication.
- J. H. Conway, "Tomorrow is the Day After Doomsday," *Eureka* 36, October 1973, in [a Wayback Machine copy](http://web.archive.org/web/20240907031643id_/https://www.archim.org.uk/eureka/archive/Eureka-36.pdf). Supports the 1973 date and shows the article has no Easter or Jewish calendar content. See [John Conway and the calendar](/conway/).
- [Wikimedia Commons, "Calendarium Parisiense enh.jpg"](https://commons.wikimedia.org/wiki/File:Calendarium_Parisiense_enh.jpg): the picture. Commons lists it as public domain, by an unknown Paris scriptorium. The date comes from the Wikipedia caption.

## See also

- [Date::Passover](/modules/date-passover/), which used this module for Rosh Hashanah until version 2.00
- [Date::SundayLetter](https://metacpan.org/pod/Date::SundayLetter), the other number behind the old Easter tables
- [Date::Easter](/modules/date-easter/)
- [Date::Doomsday](https://metacpan.org/pod/Date::Doomsday) and [Date::DayOfWeek](https://metacpan.org/pod/Date::DayOfWeek), Conway's weekday rule
- [DateTime::Event::Easter](https://metacpan.org/pod/DateTime::Event::Easter), which has a `golden_number` method that gives the same numbers
- [Date::GoldenNumber on MetaCPAN](https://metacpan.org/pod/Date::GoldenNumber)
- [Date::GoldenNumber on GitHub](https://github.com/rbowen/date-goldennumber)
