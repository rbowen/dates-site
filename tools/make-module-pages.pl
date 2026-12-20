#!/usr/bin/perl
# Write a starter content/modules/<name>.md for each module. Run once; the
# pages are then edited by hand. Skips any page that already exists.
use strict;
use warnings;

my @modules = (
    [ 'Date::DayOfWeek', 'The seven-day week', 'Any date\'s weekday by John Conway\'s Doomsday rule, and what weekday traditions say about it: "Monday\'s child is fair of face" and fifty more from around the world.', 'Date-DayOfWeek', 'date-dayofweek', '2.000, December 2026' ],
    [ 'Date::Discordian', 'The Discordian calendar', 'Five seasons of 73 days, St. Tib\'s Day, and the holydays. Hail Eris.', 'Date-Discordian', 'date-discordian', '2.14, December 2026' ],
    [ 'Date::Easter', 'Easter', 'Western, Orthodox and Julian Easter for any year, and the moveable feasts that hang from it.', 'Date-Easter', 'date-easter', '1.29, December 2026' ],
    [ 'Date::Passover', 'The Hebrew calendar', 'When is Passover? When is Rosh Hashanah? An exact Hebrew calendar, checked against reference data for years 1 to 9999.', 'Date-Passover', 'date-passover', '2.07, December 2026' ],
    [ 'Date::GoldenNumber', 'The 19-year lunar cycle', 'The golden number, the key to medieval Easter tables and to John Conway\'s date tricks.', 'Date-GoldenNumber', 'date-goldennumber', '1.23, December 2026' ],
    [ 'Date::SundayLetter', 'Sunday letters', 'The dominical letters of the church calendar, for any year.', 'Date-SundayLetter', 'date-sundayletter', '1.16, December 2026' ],
    [ 'Date::Chinese', 'The Chinese calendar', 'Dates in the Chinese calendar.', 'Date-Chinese', 'date-chinese', '1.12, 2010' ],
    [ 'Date::Leapyear', 'Leap years', 'Is this a leap year? The Gregorian rule, in one function.', 'Date-Leapyear', 'date-leapyear', '1.72, 2009' ],
    [ 'Date::ISO', 'ISO 8601 week dates', 'Convert between calendar dates and ISO year, week and day.', 'Date-ISO', 'date-iso', '1.31, 2014' ],
    [ 'Date::ICal', 'iCalendar dates', 'Date objects for the iCalendar format. Written with the Reefknot project; now maintained by Michal Josef Špaček (SKIM).', 'Date-ICal', '', 'maintained by SKIM' ],
    [ 'Acme::Time::Asparagus', 'A joke, mostly', 'Time on the vegetable clock. A joke module, and proud of it.', 'Acme-Time-Asparagus', 'acme-time-asparagus', '1.25, December 2026' ],
);

mkdir 'content/modules';
my $weight = 0;
for my $m (@modules) {
    my ( $title, $calendar, $summary, $cpan, $github, $status ) = @$m;
    $weight += 10;
    ( my $slug = lc $title ) =~ s/::/-/g;
    my $file = "content/modules/$slug.md";
    next if -e $file;
    ( my $q = $summary ) =~ s/"/\\"/g;
    open my $fh, '>:encoding(UTF-8)', $file or die "$file: $!";
    print $fh "---\n";
    print $fh qq{title: "$title"\n};
    print $fh qq{calendar: "$calendar"\n};
    print $fh qq{summary: "$q"\n};
    print $fh qq{cpan: "$cpan"\n};
    print $fh qq{github: "rbowen/$github"\n} if $github;
    print $fh qq{status: "$status"\n};
    print $fh "weight: $weight\n";
    print $fh "---\n\n";
    print $fh qq{> **TBD.** This page is a draft. Coming soon: what the calendar is, how the module works, examples, and sources.\n};
    close $fh;
    print "$file\n";
}
