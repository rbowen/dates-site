---
title: "John Conway and the calendar"
description: "John Conway's Doomsday rule: where it came from, and where it was first published."
---

John Conway is best known here for the Doomsday rule, which Date::DayOfWeek uses. This page has the sources for the rule: where it was published, where the idea came from, and how he practiced.

## The Doomsday rule

Conway first published it as "Tomorrow is the Day After Doomsday" in *Eureka*, No. 36, October 1973, pages 28 to 31. *Eureka* is the journal of the Archimedeans, the Cambridge University mathematical society. In the article he says he worked the rule out "last year", so around 1972. It was printed again in *Winning Ways*, volume 2 (1982), pages 795 to 797. The text of that edition is not available online.

The article gives the pieces the module uses:

* Doomsday is the weekday of the last day of February.
* The easy dates that share it: 4/4, 6/6, 8/8, 10/10, 12/12, 3/7, 5/9, 7/11, 9/5 and 11/7, plus the last days of January and February.
* In the Gregorian calendar, the century anchors repeat every 400 years. In the Julian calendar they repeat every 700.
* "A dozen years is but a day" is his rhyme for the year step: say the dozens, the remainder, and the fours.
* Worked examples include the 1752 switch, when Wednesday 2 September was followed by Thursday 14 September.

The article does not use the "9 to 5 at the 7-Eleven" mnemonic. No dated source for it turned up, so its origin is unknown.

## Where the rule came from

Martin Gardner knew Lewis Carroll's 1887 method from *Nature*, and told Conway about it. He challenged Conway to find a simpler way. Conway credits Carroll in the article, and says he simplified the method "almost beyond recognition". Three sources agree on the challenge: [Scientific American](https://www.scientificamerican.com/article/calendar-algorithm/), [MathWorld](https://mathworld.wolfram.com/DoomsdayAlgorithm.html) and a [French obituary](https://blog.calendriermilesien.org/2020/04/john-conway-nous-quitte-la-fin-dun-monde.html).

## How he practiced

In 1999, Mark Alpert wrote in [Scientific American](https://www.scientificamerican.com/article/not-just-fun-and-games/) that Conway usually named the weekday of any date you gave him in under two seconds, and that his computer quizzed him with random dates every time he logged in. The program was called GAD, short for "gimme a date". According to the README of Andrew Parr's [open source reimplementation](https://github.com/andrewparr/gad), Siobhan Roberts' biography of Conway says he had it written to test him, that he planned to double his speed every five years, and that he set his computer to give him ten random dates to answer when he logged on. A former Princeton student also recalls that it made him answer ten dates before he could use his workstation.

## Sources

* J. H. Conway, "Tomorrow is the Day After Doomsday", *Eureka* 36, October 1973. It can be read in [a Wayback Machine copy](http://web.archive.org/web/20240907031643id_/https://www.archim.org.uk/eureka/archive/Eureka-36.pdf). The primary source for everything under "The Doomsday rule".
* Mark Alpert, ["Not Just Fun and Games"](https://www.scientificamerican.com/article/not-just-fun-and-games/), *Scientific American*, April 1999. The source for his speed and for the quiz program.
* Chamberlain Fong, ["What Day Is Doomsday?"](https://www.scientificamerican.com/article/calendar-algorithm/), *Scientific American*. The source for Gardner's challenge and Carroll's method.
* [Wolfram MathWorld, Doomsday Algorithm](https://mathworld.wolfram.com/DoomsdayAlgorithm.html). It cites the *Eureka* article.
* Siobhan Roberts, *Genius at Play: The Curious Mind of John Horton Conway* (Bloomsbury, 2015). The source for GAD, as described in the README of the reimplementation below.
* Andrew Parr, [gad](https://github.com/andrewparr/gad), a C++ reimplementation of GAD (MIT license, 2021). Its README summarizes what Roberts says about the program. It asks for the weekday of random dates, and fails the login if an answer is wrong.
