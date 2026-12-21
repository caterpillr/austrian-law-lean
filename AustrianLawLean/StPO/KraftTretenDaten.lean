import AustrianLawLean.StPO.KraftTreten

/-!
# Inkrafttreten und Außerkrafttreten der Novellen (§ 514 StPO, Absätze als Daten)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 514 (`NOR40281256`).

§ 514 zählt in 60 Absätzen auf, wann welche Novelle (BGBl. I) in Kraft tritt oder außer Kraft tritt. Das Modul erfasst jeden Absatz als Liste von Einträgen des Schemas aus `StPO.KraftTreten` (`abs1` bis `abs60`, `abs18a`; 87 Einträge). Die Absätze mit **Übergangsregeln** (etwa Absatz 3, 5 Satz 3 bis 7, 6 Satz 3 und 4, 7, 7a, 14 Satz 3 und 4, 33 Satz 2, 35 Satz 2 bis 4, 50 Satz 2) rechnet `StPO.UebergangNovellen`; hier stehen deren Beginndaten (Absatz 3 und 7 als Liste ohne Schlüssel). Gerechnet wird: der erste Tag der Wirkung (`Zeit.wirksamAb`), ob die Wirkung an einem Tag eingetreten ist (`Eintrag.eingetreten`), die **befristeten Fassungen** als Fenster (`fenster12`, `fenster35`, `fenster37Z3`, `fenster37Z4`, `fenster37Z5`, `fenster46`, `fenster50`) und die **Rückwirkung** nach RS0126611 (`anwendbarAb`). Die einzelnen Bestimmungen, die jeder Absatz nennt (Paragraphen, Absätze, Ziffern), sind Text der Absätze und stehen hier nicht als eigene Daten.

Zitate:
* **§ 514 StPO (Inkrafttreten und Außerkrafttreten):**
  * § 514 Abs 1: „Dieses Bundesgesetz tritt in der Fassung des Strafprozessreformgesetzes, BGBl. I Nr. 19/2004, und des Bundesgesetzes, BGBl. I Nr. 93/2007, am 1. Jänner 2008 in Kraft.“
  * § 514 Abs 2: „Die Bestimmungen der §§ 31 Abs. 3, 82 Abs. 3, 83 Abs. 2, 133 Abs. 2, 139 Abs. 2, 153 Abs. 4, 265 Abs. 1, 285e, 288 Abs. 2 Z 2a, 381 Abs. 3 Z 3, 390 Abs. 1, 409 Abs. 3, 470 Z 3, 475 Abs. 4 und 502 Abs. 1 in der Fassung des Bundesgesetzes, BGBl. I Nr. 109/2007 treten mit 1. Jänner 2008 in Kraft.“
  * § 514 Abs 4: „Die Bestimmungen der §§ 26 Abs. 2, 28a Abs. 1, 32 Abs. 3, 43 Abs. 2, 45 Abs. 1, 47 Abs. 3, 77 Abs. 2, 183 Abs. 2 und 3, 197, 221 Abs. 4, 410 Abs. 1, 435, 437, 439 Abs. 1, 441 Abs. 1, 485, 498 Abs. 2 und 516 in der Fassung des Bundesgesetzes, BGBl. I Nr. 40/2009 treten mit 1. Juni 2009, die Bestimmungen des § 128 Abs. 2 und 2a in der Fassung des Bundesgesetzes, BGBl. I Nr. 40/2009 jedoch erst mit 1. Oktober 2009 in Kraft.“
  * § 514 Abs 5 Satz 1: „Die Bestimmungen der §§ 20a Abs. 2, 25 Abs. 3, 28, 29 Abs. 2, 31 Abs. 1, 2 und 5, 32 Abs. 1 und 3, 33 Abs. 1 Z 3, 38, 41 Abs. 1, 43 Abs. 2, 49 Z 10, 52 Abs. 1 und 3, 53 Abs. 1, 66 Abs. 1 Z 4 und 6 und Abs. 2, 75 Abs. 1, 82 Abs. 2, 105 Abs. 1, 111 Abs. 4, 112, 113 Abs. 3, 114 Abs. 1, 115 Abs. 2, 126 Abs. 3, 127 Abs. 2, 133 Abs. 1 und 2, 147 Abs. 1 Z 2, 176 Abs. 2, 182 Abs. 3a, 194 bis 196, 221 Abs. 1, 247a Abs. 1, 260 Abs. 3, 270 Abs. 4, 271 Abs. 1a, 343 Abs. 1, 357 Abs. 2, 377, 381 Abs. 3, 445a Abs. 2, 458 und 488 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2009 treten mit 1. Juni 2009 in Kraft.“
  * § 514 Abs 5 Satz 2: „Die Bestimmungen der §§ 83 Abs. 5 und 115a bis 115d in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2009 treten jedoch mit 1. Jänner 2010 in Kraft.“
  * § 514 Abs 6 Satz 1: „Die Bestimmungen der §§ 20a Abs. 1, 28a Abs. 1 und 3, 30 Abs. 1, 36 Abs. 2 und 100a Abs. 2 in der Fassung des Bundesgesetzes, BGBl. I Nr. 98/2009 treten mit 1. September 2009 in Kraft.“
  * § 514 Abs 6 Satz 2: „Die Bestimmungen der §§ 20a Abs. 2, 282 Abs. 1 und 465 Abs. 1 in der Fassung dieses Bundesgesetzes treten jedoch erst mit 1. Jänner 2010 in Kraft.“
  * § 514 Abs 8: „Die Bestimmungen der §§ 26 Abs. 3, 28a Abs. 1 und 70 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2009, treten mit 1. Jänner 2010 in Kraft.“
  * § 514 Abs 9: „Die Bestimmung des § 116 in der Fassung des Bundesgesetzes, BGBl. I Nr. 38/2010, tritt mit 1. Juli 2010 in Kraft.“
  * § 514 Abs 10: „Die Bestimmungen der §§ 153 Abs. 3 und 4, 172 Abs. 1 und 2, 172a, 173a, 174 Abs. 3 Z 8, 176 Abs. 1 Z 2 und 266 in der Fassung des Bundesgesetzes, BGBl. I Nr. 64/2010, treten mit 1. September 2010 in Kraft.“
  * § 514 Abs 11: „§§ 23 Abs. 1a, 47a, 64 Abs. 1, 110 Abs. 1 Z 3, 115 Abs. 1 Z 3 und Abs. 5, 115a Abs. 1 Z 1, 115d Abs. 2, 116 Abs. 2 Z 2, 132, 146, 147 Abs. 5, 169 Abs. 1 und 1a, 194, 195 Abs. 1, 2 und Abs. 2a, 373b, 408 Abs. 1, 409 Abs. 1, 410 Abs. 1 und Abs. 3, 443 Abs. 1, 444 Abs. 2 und 445 Abs. 1 und Abs. 2 in der Fassung BGBl. I Nr. 108/2010 treten mit 1. Jänner 2011 in Kraft.“
  * § 514 Abs 12: „§§ 199, 209a und 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 108/2010, treten mit 1. Jänner 2011 in Kraft und mit Ablauf des 31. Dezember 2016 wieder außer Kraft.“
  * § 514 Abs 13: „§§ 19 Abs. 1 Z 3, 20a, 20b, § 39 Abs. 1a, 26 Abs. 3, 28a, 32a, 100a und 516 Abs. 7 und 8 in der Fassung BGBl. I Nr. 108/2010 treten mit 1. September 2011 in Kraft.“
  * § 514 Abs 14 Satz 1: „§§ 31 Abs. 5 und 6, 33 Abs. 2, 83 Abs. 1 und 2, 84 Abs. 2, 88 Abs. 1, 89 Abs. 2 bis Abs. 2b, Abs. 4 und Abs. 5, 153 Abs. 4, 176 Abs. 3, 187 Abs. 3, 196 Abs. 2 und 285 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Jänner 2011 in Kraft.“
  * § 514 Abs 14 Satz 2: „§§ 126 Abs. 2, 2a bis 2c, 381 Abs. 1 Z 2a und Abs. 6 treten mit 1. Juli 2011 in Kraft.“
  * § 514 Abs 15: „§§ 76a, 134 Z 2a und 5, 135, 137 Abs. 3, 138 Abs. 1, Abs. 2 und Abs. 5, 140 Abs. 1 Z 4, 144 Abs. 3, 145 Abs. 3, 147 Abs. 1 und 3 und § 381 Abs. 1 Z 5 in der Fassung des Bundesgesetzes, BGBl. I Nr. 33/2011 treten mit 1. April 2012 in Kraft.“
  * § 514 Abs 16: „§ 446a in der Fassung des Bundesgesetzes, BGBl. I Nr. 43/2011 tritt mit 1. Oktober 2011 in Kraft.“
  * § 514 Abs 17 Satz 1: „§§ 19 Abs. 1 Z 3, 20a Abs. 1 Z 5 und 6 und 20b Abs. 3 in der Fassung BGBl. I Nr. 67/2011 treten mit 1. September 2011 in Kraft, § 20a Abs. 1 Z 2, 3, 4 und 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 108/2010 treten mit 1. September 2012 in Kraft.“
  * § 514 Abs 17 Satz 2: „§ 20a Abs. 1 Z 2 bis 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2009 tritt mit Ablauf des 31. August 2011 außer Kraft.“
  * § 514 Abs 18: „Die §§ 30 Abs. 1 Z 5a, 5b, 6a, 8a und 8b und 123 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2011 treten mit 1. Jänner 2012 in Kraft.“
  * § 514 Abs 18a: „§§ 20a Abs. 1, 31 Abs. 6, 112, 113 Abs. 2, 116 Abs. 6, 176 Abs. 3, 189 Abs. 2, 194 Abs. 3, 196 Abs. 1 und 3, 204 Abs. 2, 357 Abs. 2, 480 und 490 in der Fassung des Bundesgesetzes BGBl. I Nr. 29/2012, treten mit 1. Juni 2012 in Kraft.“
  * § 514 Abs 19: „§§ 70, 115e, 116 Abs. 1, 175 Abs. 4 und 409b in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. September 2012 in Kraft.“
  * § 514 Abs 20: „§ 511 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2012 tritt mit 1. September 2012 in Kraft.“
  * § 514 Abs 21: „§§ 20a Abs. 1 Z 5 und 20b Abs. 3 in der Fassung des Bundesgesetzes, BGBl. I Nr. 61/2012, treten mit 1. Jänner 2013 in Kraft.“
  * § 514 Abs 22: „§§ 183 Abs. 3 und 4 und 185 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr.2/2013 treten mit 1. Jänner 2013 in Kraft.“
  * § 514 Abs 23: „§ 66 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2013 tritt mit 1. Jänner 2014 in Kraft.“
  * § 514 Abs 24: „Die §§ 18, 20a Abs. 1 Z 6, 50, 52 Abs. 1, 56, 66 Abs. 1 Z 5, 106 Abs. 1, Abs. 3 und Abs. 5, 107 Abs. 1, 126 Abs. 2a und 2b, 164 Abs. 1, 171 Abs. 3 und Abs. 4, 198 Abs. 3, 381 Abs. 6 und § 393 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 195/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 514 Abs 25 Satz 1: „§ 76 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2014 tritt mit 1. November 2014, die §§ 1 Abs. 2 und 3, 2 Abs. 1, 26 Abs. 2, 31 Abs. 1, 32 Abs. 1 und 1a, 37 Abs. 2, 41 Abs. 1 bis 3, 42 Abs. 2 und 3, 48 Abs. 1 und 2, 91 Abs. 2, 100 Abs. 3a, 104 Abs. 1, 108 Abs. 2, 108a, 110 Abs. 1 und 3, 115 Abs. 1, 126 Abs. 3, 4 und 5, 175 Abs. 5, 178 Abs. 3, 194 Abs. 2, 204 Abs. 1 und 3, 205 Abs. 2 und 5, 222 Abs. 3, 232 Abs. 2, 249 Abs. 3, 266 Abs. 1, 393 Abs. 1a, 393a Abs. 1, 395 Abs. 5, 438, 451 Abs. 1, 489 Abs. 1 und 491 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2014 treten mit 1. Jänner 2015 in Kraft.“
  * § 514 Abs 25 Satz 2: „§ 75 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2014 tritt mit 31. Oktober 2014 außer Kraft.“
  * § 514 Abs 26: „§§ 285j, 294 Abs. 4, 467 Abs. 5 und 470 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2014 treten mit 1. Jänner 2015 in Kraft.“
  * § 514 Abs 27: „§ 155 Abs. 1 Z 3 und § 157 Abs. 1 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2014 treten mit 1. Jänner 2015 in Kraft.“
  * § 514 Abs 28: „§ 32 in der Fassung des Bundesgesetzes BGBl. I Nr. 106/2014 tritt mit 1. Jänner 2015 in Kraft.“
  * § 514 Abs 29: „§ 183 Abs. 2 und Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2015 treten mit 1. Juli 2015 in Kraft.“
  * § 514 Abs 30: „§ 20a Abs. 1 Z 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2015 tritt mit 1. Jänner 2016 in Kraft.“
  * § 514 Abs 31: „§ 126 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2015 tritt mit dem der Kundmachung folgenden Tag, §§ 20a Abs. 1 und Abs. 3, 30 Abs. 1, 31 Abs. 2 und Abs. 3, 32 Abs. 1a und Abs. 1b, 61 Abs. 1, 155 Abs. 1, 156 Abs. 1, 161 Abs. 1, 172a Abs. 3, 192 Abs. 1, 198 Abs. 2 und 3, 204 Abs. 2 und 3, 206 Abs. 1, 230 Abs. 2, 355, 409a Abs. 2, 445 Abs. 2a, 489 Abs. 1, 492 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2015 treten mit 1. Jänner 2016 in Kraft.“
  * § 514 Abs 32: „§§ 5 Abs. 3, 10 Abs. 2, 20a Abs. 1 Z 5, 25 Abs. 7, 28, 28a, 31 Abs. 3 Z 6a, Abs. 4 Z 2, 56 Abs. 3, 65 Z 1 lit. a und b, 66 Abs. 1 Z 1a, 1b und 5, Abs. 3 und 4, 66a, 70, 80 Abs. 1, 128 Abs. 1, 133 Abs. 5, 137 Abs. 3, 138 Abs. 2 und 3, 140 Abs. 1 Z 4, 141 Abs. 4, 142 Abs. 5, 147 Abs. 1, 155 Abs. 1 Z 3, 156 Abs. 1 Z 2, 165 Abs. 3 bis 5a, 172 Abs. 4, 177 Abs. 5, 181a, 188 Abs. 2, 195 Abs. 2, 196 Abs. 2, 197 Abs. 2b, 236 Abs. 1, 275, 347, 409 Abs. 1, 427 Abs. 2, 445 Abs. 2a und 489 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 treten mit 1. Juni 2016 in Kraft.“
  * § 514 Abs 33 Satz 1: „§§ 109 Z 3 und 4, 116 und 409 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 treten mit 1. Oktober 2016 in Kraft.“
  * § 514 Abs 34: „§§ 50 Abs. 3, 59 Abs. 1 und 2, 61 Abs. 1 Z 5a, 157 Abs. 2, 163 Abs. 4, 164 Abs. 2, 171 Abs. 4 Z 2 lit. a und c und 249 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 treten mit 1. November 2016 in Kraft.“
  * § 514 Abs 35 Satz 1: „§§ 20a Abs. 1 Z 6 und Abs. 4, 25 Abs. 3 und 6, 25a, 31 Abs. 6 Z 3, 35 Abs. 1, 37 Abs. 3, 39 Abs. 1a, 59, 174 Abs. 1 und Abs. 4 Z 2, 175 Abs. 5, 189 Abs. 1, 198 Abs. 2 Z 3, 199, 208 Abs. 3, 209a, 209b Abs. 1 und 2, 212, 215 Abs. 3, 287 Abs. 1, 294 Abs. 5, 367 Abs. 1, 381 Abs. 1 Z 6, 471 und 485 Abs. 1 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2016 treten mit 1. Jänner 2017 in Kraft.“
  * § 514 Abs 35 Satz 5: „§ 31 Abs. 6 Z 3 und § 199 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2016 treten mit Ablauf des 31. Dezember 2028 außer Kraft.“
  * § 514 Abs 36: „§§ 30 Abs. 1 und 31 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2017 treten mit 1. September 2017 in Kraft.“
  * § 514 Abs 37 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 27/2018 geänderten oder eingefügten Bestimmungen und das Außer-Kraft-Treten der durch dieses Bundesgesetz entfallenen Bestimmungen gilt Folgendes:“
  * § 514 Abs 37 Z 1: „Der Eintrag des Titels von § 76a und von § 135 im Inhaltsverzeichnis sowie § 67 Abs. 7, § 94, § 116 Abs. 6, § 134 Z 2a, 2b und 3, die Überschrift von § 135, § 135 Abs. 1, Abs. 2a, 2b und 3 Z 3, § 136 Abs. 1 Z 3, Abs. 2 und 4, § 137 Abs. 3, § 138 Abs. 2, 3 und 5, § 147 Abs. 1 Z 3, § 147 Abs. 1 Z 5, § 221 Abs. 1, § 381 Abs. 1 Z 5, § 430 Abs. 5 und § 516a Abs. 7 und 8 treten mit 1. Juni 2018 in Kraft; gleichzeitig entfällt § 137 Abs. 2.“
  * § 514 Abs 37 Z 2: „Soweit nicht in Z 3 Abweichendes bestimmt ist, treten die Überschrift des 5. Abschnitts des 8. Hauptstücks im Inhaltsverzeichnis, die Überschrift des 5. Abschnitts des 8. Hauptstücks sowie § 134 Z 5, § 137 Abs. 1, § 138 Abs. 1, § 140 Abs. 1 Z 2 und 4, § 144 Abs. 3, § 145 Abs. 3 und § 147 Abs. 2 mit 1. Juni 2018 in Kraft.“
  * § 514 Abs 37 Z 3 Satz 1: „Folgende Bestimmungen und Wendungen treten mit 1. April 2020 in Kraft und mit Ablauf des 31. März 2025 wieder außer Kraft:“
  * § 514 Abs 37 Z 3 lit a: „in der Überschrift des 5. Abschnitts des 8. Hauptstücks im Inhaltsverzeichnis und in der Überschrift des 5. Abschnitts des 8. Hauptstücks die Wendung … , verschlüsselter Nachrichten … ,“
  * § 514 Abs 37 Z 3 lit b: „in § 134 Z 5 die Wendung, … die verschlüsselt gesendeten, übermittelten oder empfangenen Nachrichten und Informationen im Sinne von Z 3 sowie damit in Zusammenhang stehende Daten im Sinn des § 76a und des § 92 Abs. 3 Z 4 und 4a TKG (Z 3a) … ,“
  * § 514 Abs 37 Z 3 lit c: „in § 137 Abs. 1 die Wendung … § 135a Abs. 3 oder … ,“
  * § 514 Abs 37 Z 3 lit d: „in § 138 Abs. 1, § 140 Z 2, § 144 Abs. 3 und § 145 Abs. 3 die Wendung … , § 135a … ,“
  * § 514 Abs 37 Z 3 lit e: „in § 138 Abs. 1 Z 1 die Wendung … des Inhabers oder Verfügungsbefugten des Computersystems, in dem ein Programm zur Überwachung verschlüsselter Nachrichten installiert werden soll, … ,“
  * § 514 Abs 37 Z 3 lit f: „in § 138 Abs. 1 Z 2 die Wendung … oder das Computersystem, in dem ein Programm zur Überwachung verschlüsselter Nachrichten installiert werden soll … ,“
  * § 514 Abs 37 Z 3 lit g: „in § 140 Abs. 1 Z 4 die Wendung … und § 135a … , und“
  * § 514 Abs 37 Z 3 lit h: „in § 147 Abs. 2 die Wendung … oder Überwachung verschlüsselter Nachrichten nach § 135a … .“
  * § 514 Abs 37 Z 4: „Der Eintrag des Titels von § 135a im Inhaltsverzeichnis sowie § 134 Z 3a, § 135a, § 145 Abs. 4, § 147 Abs. 1 Z 2a und Abs. 3a sowie § 148 treten mit 1. April 2020 in Kraft und mit Ablauf des 31. März 2025 wieder außer Kraft.“
  * § 514 Abs 37 Z 5: „§ 209b Abs. 1 tritt mit 1. Juni 2018 in Kraft und mit Ablauf des 31. Dezember 2021 wieder außer Kraft.“
  * § 514 Abs 38: „§ 20a Abs. 3 und § 99 Abs. 5, in der Fassung des BGBl. I Nr. 28/2018 treten mit 1. Juli 2018 in Kraft.“
  * § 514 Abs 39: „Die Einträge zu den §§ 74 und 75 im Inhaltsverzeichnis, § 54, die Überschrift zu § 74, § 74 Abs. 1 und 2, die Überschrift zu § 75, § 75 Abs. 1, 3 und 4, § 76 Abs. 4, § 77 Abs. 2, § 117 Z 1, § 141 Abs. 1 und 4, § 142 Abs. 2 Z 2 und 3 sowie § 143 Abs. 1 und 2 in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 514 Abs 40: „Der Eintrag des Titels von § 66a im Inhaltsverzeichnis sowie § 56 Abs. 3, § 66 Abs. 2 § 70 Abs. 1, § 115 Abs. 1 Z 3, § 155 Abs. 1 Z 3 und § 516a Abs. 8 bis 10 treten mit 1. November 2018 in Kraft.“
  * § 514 Abs 41: „§ 20 Abs. 1 Z 1 und 6 … in der Fassung des Bundesgesetzes BGBl. I Nr. 111/2019 treten mit 28.12.2019 in Kraft.“
  * § 514 Abs 42: „§ 174 Abs. 1, § 176 Abs. 3 und § 239 treten mit dem der Kundmachung des bezeichneten Bundesgesetzes folgenden Tag in Kraft.“
  * § 514 Abs 43: „§ 174 Abs. 1, § 239, § 286 Abs. 1a und § 471 treten mit dem der Kundmachung des bezeichneten Bundesgesetzes folgenden Tag in Kraft.“
  * § 514 Abs 44: „§ 53 Abs. 2, § 58 Abs. 4, § 59 Abs. 5, § 61 Abs. 2, § 62 Abs. 2a, § 155 Abs. 1, § 160 Abs. 3 und § 171 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I. Nr. 20/2020 treten mit 1. Juni 2020 in Kraft.“
  * § 514 Abs 45: „§ 294 Abs. 5 und § 296 Abs. 3 in der Fassung BGBl. I Nr. 24/2020 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 514 Abs 46 Satz 1: „Der Eintrag des Titels von § 66b im Inhaltsverzeichnis sowie § 30 Abs. 1 Z 3a, § 31 Abs. 1, § 49, § 66b, § 67 Abs. 7, § 70 Abs. 2, § 71, § 76a Abs. 1, § 381 Abs. 1 Z 9, § 390 Abs. 1a, § 393 Abs. 4a, § 395 Abs. 1 und § 516a Abs. 12 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 148/2020 treten mit 1. Jänner 2021 in Kraft; gleichzeitig entfallen § 66 Abs. 2 und 4.“
  * § 514 Abs 46 Satz 2: „§ 390 Abs. 1a und § 393 Abs. 4a in der Fassung des Bundesgesetzblattes BGBl. I Nr. 148/2020 treten mit 31. Dezember 2026 wieder außer Kraft.“
  * § 514 Abs 47: „§ 112a in der Fassung des Bundesgesetzes BGBl. I Nr. 148/2021 tritt am 1. Dezember 2021 in Kraft.“
  * § 514 Abs 48: „§ 30 Abs. 1 Z 9b und 9c, § 31 Abs. 4 Z 2, § 100 Abs. 2 Z 1 und § 496 in der Fassung des Bundesgesetzes BGBl. I Nr. 159/2021 treten mit 1. September 2021 in Kraft.“
  * § 514 Abs 49: „§ 76a, 134 Z 2, 2a, 2b, 3 und 5 und § 138 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 190/2021 treten mit dem auf den Tag der Kundmachung folgenden Monatsersten in Kraft.“
  * § 514 Abs 50 Satz 1: „§ 209a Abs. 1 und § 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 243/2021 treten mit 1. Jänner 2022 in Kraft.“
  * § 514 Abs 50 Satz 3: „§ 209a und § 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 243/2021 treten mit Ablauf des 31. Dezember 2028 außer Kraft.“
  * § 514 Abs 51 Satz 1: „Die Einträge im Inhaltsverzeichnis zum 21. Hauptstück, § 48 Abs. 2, § 61 Abs. 1 Z 2, § 66a Abs. 2 Z 5, § 281 Abs. 1 Z 3 und 5 … , § 345 Abs. 1 Z 4, die Abschnittsbezeichnung und Abschnittsüberschrift zum 1. Abschnitt des 21. Hauptstücks, §§ 429 bis 434g, die Abschnittsbezeichnung und Abschnittsüberschrift zum 2. Abschnitt des 21. Hauptstücks, § 435 Abs. 1, § 437, § 438, § 439 Abs. 1 und 2, § 440, § 441, § 442, die Abschnittsbezeichnung und Abschnittsüberschrift zum 3. und 4.“
  * § 514 Abs 51 Satz 2: „Abschnitt des 21. Hauptstücks, § 492 Abs. 1, § 494a Abs. 2, § 495 Abs. 1 und § 497 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022, treten mit 1. März 2023 in Kraft; gleichzeitig tritt § 436 außer Kraft.“
  * § 514 Abs 52: „§ 30 Abs. 1 Z 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 135/2023, tritt mit Ablauf des 30. November 2023 außer Kraft.“
  * § 514 Abs 53 Satz 1: „Die Einträge im Inhaltsverzeichnis zum 5. Abschnitt des 8. Hauptstücks und zu § 135, § 20a Abs. 1 Z 1, § 71 Abs. 1 und 2, die Überschrift des 5. Abschnittes des 8. Hauptstücks, § 134 Z 1a, 1b, 2, 2a, 5 und 6, die Überschrift zu § 135, § 135 Abs. 1a und 2b, § 137 Abs. 1 und 3, § 138 Abs. 1, 2, 3 und 5, § 170 Abs. 1 Z 2 und § 252 Abs. 1 und 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 182/2023, treten mit 17. Februar 2024 in Kraft; gleichzeitig treten der Eintrag im Inhaltsverzeichnis zu § 76a und § 76a samt Überschrift außer Kraft.“
  * § 514 Abs 53 Satz 2: „§ 514 Abs. 46 in der Fassung des Bundesgesetzes BGBl. I Nr. 182/2023, tritt mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 514 Abs 54: „§ 59 Abs. 1, § 164 Abs. 2 und § 171 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2024 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 514 Abs 55: „Der Eintrag im Inhaltsverzeichnis zu § 196a, § 31 Abs. 1 Z 6 und 7, § 33 Abs. 2, § 196a samt Überschrift und § 393a samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 96/2024 treten mit 1. August 2024 in Kraft.“
  * § 514 Abs 56: „Die Einträge im Inhaltsverzeichnis zum 1. Abschnitt des 8. Hauptstücks, zu den §§ 115a bis 115l, zur Überschrift des 3. Teils, zu einem 10a. Hauptstück samt Überschrift, zu § 197a, § 197b und § 197c, § 1 Abs. 2, § 27, § 28 Abs. 2, § 31 Abs. 3 Z 6a und Abs. 6 Z 3, § 36 Abs. 2a, § 37 Abs. 4, § 47a Abs. 4a und 7, § 49 Abs. 1 Z 12 und 13, § 52 Abs. 1, Abs. 2 Z 4 und Abs. 3, § 53 Abs. 1, § 61 Abs. 2 Z 2 lit. a, § 66 Abs. 1 Z 1c, § 66b Abs. 1 lit. e, § 69 Abs. 3, § 71 Abs. 1, § 76 Abs. 6, § 77 Abs. 2, § 91 Abs. 2 und 3, § 100 Abs. 3a, § 102 Abs. 3, § 105 Abs. 3, § 108, die Überschrift des 1. Abschnitts des 8. Hauptstücks, § 109 Z 1 lit. a und b, Z 1a und Z 2a bis 2e, § 110 Abs. 1 Z 1, Abs. 3 und 4, § 111 Abs. 2 und 3, § 112 Abs. 1 und 2, § 112a Abs. 1, § 113 Abs. 2 und 4, § 114 Abs. 1, 1a und 2, § 115 Abs. 1, § 115a Abs. 1, § 115e Abs. 1 und 2, §§ 115f bis 115l samt Überschriften, § 116 Abs. 5, 6 und 7, § 126 Abs. 2a, 3a, 3b und 4, § 157 Abs. 1 Z 2 und Abs. 2, § 174 Abs. 1, die Überschrift des 3. Teils, § 190, § 195 Abs. 2,§ 196a Abs. 2, das 10a. Hauptstück, § 281 Abs. 1 Z 3, § 284 Abs. 2, § 286 Abs. 1 und 2, § 294 Abs. 5, § 296 Abs. 3, § 345 Abs. 1 Z 4, §§ 367 bis 369, § 373b, § 377, § 379, § 408 Abs. 2, § 444 Abs. 2, § 466 Abs. 3, § 468 Abs. 1 Z 3 und § 471 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 treten mit 1. Jänner 2025 in Kraft; gleichzeitig treten § 31 Abs. 1 Z 5, § 108a samt Überschrift und § 286 Abs. 1a außer Kraft.“
  * § 514 Abs 57: „§ 47a Abs. 4, § 76 Abs. 2, § 115l Abs. 2, § 127 Abs. 1 und § 155 Abs. 1 Z 2 und Abs. 2 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit 1. September 2025 in Kraft.“
  * § 514 Abs 58: „§ 516 Abs. 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 65/2025 tritt mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 514 Abs 59: „§ 31 Abs. 3 Z 6a und § 32 Abs. 1a Z 6 und 7 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. August 2026 in Kraft.“
  * § 514 Abs 60: „§ 173 Abs. 1 und § 176 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026 treten mit 1. November 2026 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 514 (1 Treffer). Nicht abgefragt: VwGH und VfGH.

* § 514 Abs 5 Satz 1, OGH **RS0126611** (`ECLI:AT:OGH0002:2011:RS0126611`, 15Os76/10f (15Os77/10b); 2011-02-16): »Das Schöffengericht war bei einer bis zum 17. Juni 2009 stattfindenden Hauptverhandlung durch Teilnahme von zwei Berufsrichtern gehörig besetzt, wurde doch die Novellierung des § 32 Abs 1 StPO, mit der der beisitzende Richter eliminiert wurde, erst am 17. Juni 2009 im Bundesgesetzblatt (BGBl I 2009/52) kundgemacht. Daran vermag auch die Anordnung des rückwirkenden Inkrafttretens per 1. Juni 2009 (§ 514 Abs 5 erster Satz StPO) nichts zu ändern.«

## Spannungen

### Das rückwirkende Inkrafttreten ‚mit 1. Juni 2009‘ ändert nach RS0126611 nichts an der Anwendbarkeit vor der Kundmachung
**Art:** Einschränkung

**Wortlaut:** § 514 Abs 5 Satz 1 „… in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2009 treten mit 1. Juni 2009 in Kraft.“ (`NOR40281256`)

**Rechtsprechung:** OGH RS0126611, 2011-02-16: »Daran vermag auch die Anordnung des rückwirkenden Inkrafttretens per 1. Juni 2009 (§ 514 Abs 5 erster Satz StPO) nichts zu ändern.«

**Modell:** Das Modell rechnet beide Lesarten (`Lesart.wieAngeordnet`, `Lesart.nichtVorKundmachung`, Funktion `anwendbarAb`); `rueckwirkung_beispiele` zeigt an der Kundmachung vom 17. Juni 2009 den Unterschied (1. Juni gegen 18. Juni 2009). Welche Lesart auf die übrigen Absätze zu übertragen ist, sagt der Rechtssatz nicht: Er betrifft die Besetzung des Schöffengerichts. Die Absätze selbst (`abs5` und alle anderen) enthalten nur die angeordneten Tage; die Rückwirkung rechnet erst `anwendbarAb`.

## Befunde

* **Absätze als Daten (`zahlen`, `alle_tage_gueltig`, `beginn_nicht_vor_jahr_der_novelle`, `bezeichnungen_eindeutig`):** 87 Einträge in 61 Listen, davon 15 Außerkrafttreten und 8, deren Beginn der Kundmachungstag bestimmt (Tag danach oder Monatserster danach); alle angeordneten Tage sind wirkliche Kalendertage, kein Eintrag beginnt vor dem Jahr der genannten Novelle, die Bezeichnungen sind eindeutig.
* **Befristete Fassungen (`fenster_beispiele`, `fenster46_beispiele`):** ‚Mit Ablauf des 31. Dezember …‘ lässt die Bestimmung am letzten Tag noch gelten (Fenster 12, 35, 37 Z 3 bis Z 5, 50). § 390 Abs 1a und § 393 Abs 4a (Absatz 46 Satz 2) stehen am Stichtag dieses Moduls (21. Dezember 2026) noch in Kraft; ‚mit 31. Dezember 2026‘ lässt zwei Lesarten zu (ab dem Beginn des Tages oder mit seinem Ablauf); am 31. Dezember 2026 ist das Ergebnis ohne Lesart offen (`fenster46_beispiele`), ebenso für Absatz 25 Satz 2 am 31. Oktober 2014 (`paragraph75Abs5_beispiele`).
* **Rückwirkung (`rueckwirkung_beispiele`, `anwendbar_erst_nach_kundmachung`):** Nach der Lesart `nichtVorKundmachung` ist die Neufassung nie an oder vor dem Tag der Kundmachung anwendbar.
* **Anmerkungen des RIS im Text:** Absatz 41 nennt ‚§ 20 Abs. 1 Z 1 und 6‘ mit der Anmerkung ‚richtig: § 20a Abs. 1 Z 1 und 6‘; Absatz 51 Satz 1 nennt ‚§ 281 Abs. 1 Z 3 und 5‘ mit der Anmerkung ‚offensichtlich gemeint Z 3 und Z 8‘. Beide Anmerkungen stehen im RIS-Text; das Modell rechnet nur die Tage.
* **Absätze ohne Bundesgesetz:** Absatz 40, 42 und 43 nennen kein Bundesgesetz (`novellen` leer); § 516a Abs 10 nennt eine Novelle (BGBl. I Nr. 70/2018), die in § 514 nicht vorkommt (siehe `StPO.UmsetzungRichtlinien`).

**Annahmen:**

* ‚Mit 1. Jänner 2008 in Kraft‘ heißt: ab dem Beginn dieses Tages; ‚mit Ablauf des 31. Dezember 2016 außer Kraft‘ heißt: ab dem 1. Jänner 2017.
* ‚Mit 31. Oktober 2014 außer Kraft‘ (Absatz 25 Satz 2) und ‚mit 31. Dezember 2026 wieder außer Kraft‘ (Absatz 46 Satz 2): Die Daten (`abs25`, `abs46`) führen den genannten Tag; ob das Außerkrafttreten mit seinem Beginn oder Ablauf gemeint ist, ist Eingabe (`Randlesart`).
* Der Tag der Kundmachung ist Eingabe (die Bundesgesetzblätter kennt das Modul nicht). Die Novellenzahlen stehen im Jahr und in der Nummer der Reihe I.

## Mutationstest

`tools/mutiere.py`, `-j 2` (ohne die Datenlisten `abs…`, die Konstanten `beginn…` und `alle`), Endstand 21. 12. 2026 (nach dem Review): 84 Mutanten, 73 gültig, 72 getötet, 1 überlebt, 11 ungültig. Der Überlebende ist gleichwertig: in `eingetretenNachLesart` ohne Lesart `Datum.lt` statt `Datum.le` in einem Zweig, in dem beide dasselbe sagen. Die vier Sätze `zahlen`, `alle_tage_gueltig`, `beginn_nicht_vor_jahr_der_novelle` und `bezeichnungen_eindeutig` prüfen die Datenzeilen und brechen keinen Funktionsmutanten; sie sind mit 5 Handmutanten an den Daten aus dem ersten Paketlauf geprüft (alle getötet). Die Datenzeilen selbst sind extern gegen den RIS-Text geprüft (0 Abweichungen), nicht mutiert. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet sind die einzelnen Bestimmungen, auf die sich die Absätze beziehen, und ihre Fassungen (das ist der Inhalt der anderen Module), sowie die Inkrafttretens- und Übergangsregeln der Absätze 3, 5 Satz 3 bis 7, 6 Satz 3 und 4, 7, 7a, 14 Satz 3 und 4, 33 Satz 2, 35 Satz 2 bis 4 und 50 Satz 2 (siehe `StPO.UebergangNovellen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 514 StPO (Inkrafttreten und Außerkrafttreten der Novellen als Daten), OGH RS0126611 | `rueckwirkung_beispiele`, `fenster_beispiele`, `fenster46_beispiele`, `paragraph75Abs5_beispiele`, `zahlen`

namespace AustrianLawLean.StPO.KraftTretenDaten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.KraftTreten (Novelle Zeit Wirkung Eintrag imFenster)

/-! ## Die Einträge des § 514, Absatz für Absatz -/

/-- § 514 Abs 1: Das Gesetz tritt in der Fassung der Bundesgesetze 19/2004 und 93/2007 am 1. Jänner 2008 in Kraft.
    @key p514/abs1 -/
def abs1 : List Eintrag :=
  [
    ⟨"1", [⟨2004, 19⟩, ⟨2007, 93⟩], .inKraft, .ab ⟨2008, 1, 1⟩⟩
  ]

/-- § 514 Abs 2: Bestimmungen in der Fassung 109/2007: 1. Jänner 2008.
    @key p514/abs2 -/
def abs2 : List Eintrag :=
  [
    ⟨"2", [⟨2007, 109⟩], .inKraft, .ab ⟨2008, 1, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 3 (3): 1. 1. 2009, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnKstaNovelle2007 : Datum := ⟨2009, 1, 1⟩

/-- § 514 Abs 3: Bestimmungen in der Fassung 109/2007: 1. Jänner 2009. Der Satz steht mit seinem Übergangshalbsatz in `UebergangNovellen.kstaNachAbs3`; hier nur das Datum. -/
def abs3 : List Eintrag :=
  [
    ⟨"3", [⟨2007, 109⟩], .inKraft, .ab beginnKstaNovelle2007⟩
  ]

/-- § 514 Abs 4: Bestimmungen in der Fassung 40/2009: 1. Juni 2009. § 128 Abs 2 und 2a in der Fassung 40/2009 erst am 1. Oktober 2009.
    @key p514/abs4 -/
def abs4 : List Eintrag :=
  [
    ⟨"4", [⟨2009, 40⟩], .inKraft, .ab ⟨2009, 6, 1⟩⟩,
    ⟨"4 (§ 128 Abs 2, 2a)", [⟨2009, 40⟩], .inKraft, .ab ⟨2009, 10, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 5 (5/1): 1. 6. 2009, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle52_2009 : Datum := ⟨2009, 6, 1⟩

/-- Beginn aus § 514 Abs 5 (5/2 (§§ 83 Abs 5, 115a–115d)): 1. 1. 2010, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginn115aBis115d : Datum := ⟨2010, 1, 1⟩

/-- § 514 Abs 5: Bestimmungen in der Fassung 52/2009: 1. Juni 2009. Dieses Datum gilt als Beginn für den Rückwirkungsfall (`anwendbarAb`). § 83 Abs 5 und §§ 115a bis 115d: erst am 1. Jänner 2010.
    @key p514/abs5/satz1, p514/abs5/satz2 -/
def abs5 : List Eintrag :=
  [
    ⟨"5/1", [⟨2009, 52⟩], .inKraft, .ab beginnNovelle52_2009⟩,
    ⟨"5/2 (§§ 83 Abs 5, 115a–115d)", [⟨2009, 52⟩], .inKraft, .ab beginn115aBis115d⟩
  ]

/-- Beginn aus § 514 Abs 6 (6/1): 1. 9. 2009, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle98_2009 : Datum := ⟨2009, 9, 1⟩

/-- § 514 Abs 6: Bestimmungen in der Fassung 98/2009: 1. September 2009. Diese Bestimmungen erst am 1. Jänner 2010.
    @key p514/abs6/satz1, p514/abs6/satz2 -/
def abs6 : List Eintrag :=
  [
    ⟨"6/1", [⟨2009, 98⟩], .inKraft, .ab beginnNovelle98_2009⟩,
    ⟨"6/2 (§§ 20a Abs 2, 282 Abs 1, 465 Abs 1)", [⟨2009, 98⟩], .inKraft, .ab ⟨2010, 1, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 7 (7): 1. 1. 2010, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle135_2009 : Datum := ⟨2010, 1, 1⟩

/-- § 514 Abs 7: Bestimmungen in der Fassung 135/2009: 1. Jänner 2010. Der Satz steht mit seiner Übergangsregel in `UebergangNovellen.urteilErsterInstanz2009`; hier nur das Datum. -/
def abs7 : List Eintrag :=
  [
    ⟨"7", [⟨2009, 135⟩], .inKraft, .ab beginnNovelle135_2009⟩
  ]

/-- § 514 Abs 8: Bestimmungen in der Fassung 142/2009: 1. Jänner 2010.
    @key p514/abs8 -/
def abs8 : List Eintrag :=
  [
    ⟨"8", [⟨2009, 142⟩], .inKraft, .ab ⟨2010, 1, 1⟩⟩
  ]

/-- § 514 Abs 9: § 116 in der Fassung 38/2010: 1. Juli 2010.
    @key p514/abs9 -/
def abs9 : List Eintrag :=
  [
    ⟨"9", [⟨2010, 38⟩], .inKraft, .ab ⟨2010, 7, 1⟩⟩
  ]

/-- § 514 Abs 10: Bestimmungen in der Fassung 64/2010: 1. September 2010.
    @key p514/abs10 -/
def abs10 : List Eintrag :=
  [
    ⟨"10", [⟨2010, 64⟩], .inKraft, .ab ⟨2010, 9, 1⟩⟩
  ]

/-- § 514 Abs 11: Bestimmungen in der Fassung 108/2010: 1. Jänner 2011.
    @key p514/abs11 -/
def abs11 : List Eintrag :=
  [
    ⟨"11", [⟨2010, 108⟩], .inKraft, .ab ⟨2011, 1, 1⟩⟩
  ]

/-- § 514 Abs 12: §§ 199, 209a und 209b in der Fassung 108/2010: in Kraft am 1. Jänner 2011 ... ... und mit Ablauf des 31. Dezember 2016 wieder außer Kraft (Fenster `fenster12`).
    @key p514/abs12 -/
def abs12 : List Eintrag :=
  [
    ⟨"12 (in Kraft)", [⟨2010, 108⟩], .inKraft, .ab ⟨2011, 1, 1⟩⟩,
    ⟨"12 (außer Kraft)", [⟨2010, 108⟩], .ausserKraft, .mitAblauf ⟨2016, 12, 31⟩⟩
  ]

/-- § 514 Abs 13: Bestimmungen in der Fassung 108/2010 (§§ 19, 20a, 20b, 39, 26, 28a, 32a, 100a, 516 Abs 7 und 8): 1. September 2011.
    @key p514/abs13 -/
def abs13 : List Eintrag :=
  [
    ⟨"13", [⟨2010, 108⟩], .inKraft, .ab ⟨2011, 9, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 14 (14/1): 1. 1. 2011, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle111_2010 : Datum := ⟨2011, 1, 1⟩

/-- § 514 Abs 14: Bestimmungen in der Fassung des Budgetbegleitgesetzes 2011 (111/2010): 1. Jänner 2011. § 126 Abs 2 bis 2c und § 381 Abs 1 Z 2a und Abs 6: 1. Juli 2011.
    @key p514/abs14/satz1, p514/abs14/satz2 -/
def abs14 : List Eintrag :=
  [
    ⟨"14/1", [⟨2010, 111⟩], .inKraft, .ab beginnNovelle111_2010⟩,
    ⟨"14/2 (§§ 126, 381)", [⟨2010, 111⟩], .inKraft, .ab ⟨2011, 7, 1⟩⟩
  ]

/-- § 514 Abs 15: Bestimmungen in der Fassung 33/2011: 1. April 2012.
    @key p514/abs15 -/
def abs15 : List Eintrag :=
  [
    ⟨"15", [⟨2011, 33⟩], .inKraft, .ab ⟨2012, 4, 1⟩⟩
  ]

/-- § 514 Abs 16: § 446a in der Fassung 43/2011: 1. Oktober 2011.
    @key p514/abs16 -/
def abs16 : List Eintrag :=
  [
    ⟨"16", [⟨2011, 43⟩], .inKraft, .ab ⟨2011, 10, 1⟩⟩
  ]

/-- § 514 Abs 17: §§ 19, 20a, 20b in der Fassung 67/2011: 1. September 2011. § 20a Abs 1 Z 2, 3, 4 und 7 in der Fassung 108/2010: 1. September 2012. § 20a Abs 1 Z 2 bis 13 in der Fassung 98/2009: mit Ablauf des 31. August 2011 außer Kraft.
    @key p514/abs17/satz1, p514/abs17/satz2 -/
def abs17 : List Eintrag :=
  [
    ⟨"17/1 (67/2011)", [⟨2011, 67⟩], .inKraft, .ab ⟨2011, 9, 1⟩⟩,
    ⟨"17/1 (108/2010)", [⟨2010, 108⟩], .inKraft, .ab ⟨2012, 9, 1⟩⟩,
    ⟨"17/2", [⟨2009, 98⟩], .ausserKraft, .mitAblauf ⟨2011, 8, 31⟩⟩
  ]

/-- § 514 Abs 18: Bestimmungen in der Fassung 103/2011: 1. Jänner 2012.
    @key p514/abs18 -/
def abs18 : List Eintrag :=
  [
    ⟨"18", [⟨2011, 103⟩], .inKraft, .ab ⟨2012, 1, 1⟩⟩
  ]

/-- § 514 Abs 18a: Bestimmungen in der Fassung 29/2012: 1. Juni 2012.
    @key p514/abs18a -/
def abs18a : List Eintrag :=
  [
    ⟨"18a", [⟨2012, 29⟩], .inKraft, .ab ⟨2012, 6, 1⟩⟩
  ]

/-- § 514 Abs 19: Bestimmungen in der Fassung des 2. Stabilitätsgesetzes 2012 (35/2012): 1. September 2012.
    @key p514/abs19 -/
def abs19 : List Eintrag :=
  [
    ⟨"19", [⟨2012, 35⟩], .inKraft, .ab ⟨2012, 9, 1⟩⟩
  ]

/-- § 514 Abs 20: § 511 Abs 1 in der Fassung 50/2012: 1. September 2012.
    @key p514/abs20 -/
def abs20 : List Eintrag :=
  [
    ⟨"20", [⟨2012, 50⟩], .inKraft, .ab ⟨2012, 9, 1⟩⟩
  ]

/-- § 514 Abs 21: Bestimmungen in der Fassung 61/2012: 1. Jänner 2013.
    @key p514/abs21 -/
def abs21 : List Eintrag :=
  [
    ⟨"21", [⟨2012, 61⟩], .inKraft, .ab ⟨2013, 1, 1⟩⟩
  ]

/-- § 514 Abs 22: Bestimmungen in der Fassung 2/2013: 1. Jänner 2013.
    @key p514/abs22 -/
def abs22 : List Eintrag :=
  [
    ⟨"22", [⟨2013, 2⟩], .inKraft, .ab ⟨2013, 1, 1⟩⟩
  ]

/-- § 514 Abs 23: § 66 Abs 2 in der Fassung 116/2013: 1. Jänner 2014.
    @key p514/abs23 -/
def abs23 : List Eintrag :=
  [
    ⟨"23", [⟨2013, 116⟩], .inKraft, .ab ⟨2014, 1, 1⟩⟩
  ]

/-- § 514 Abs 24: Bestimmungen in der Fassung 195/2013: 1. Jänner 2014.
    @key p514/abs24 -/
def abs24 : List Eintrag :=
  [
    ⟨"24", [⟨2013, 195⟩], .inKraft, .ab ⟨2014, 1, 1⟩⟩
  ]

/-- § 514 Abs 25: § 76 Abs 4 in der Fassung 71/2014: 1. November 2014. Die übrigen Bestimmungen: 1. Jänner 2015. § 75 Abs 5: ‚mit 31. Oktober 2014‘ außer Kraft (Lesart: ab diesem Tag, siehe Kopf).
    @key p514/abs25/satz1, p514/abs25/satz2 -/
def abs25 : List Eintrag :=
  [
    ⟨"25/1 (§ 76 Abs 4)", [⟨2014, 71⟩], .inKraft, .ab ⟨2014, 11, 1⟩⟩,
    ⟨"25/1 (übrige)", [⟨2014, 71⟩], .inKraft, .ab ⟨2015, 1, 1⟩⟩,
    ⟨"25/2 (§ 75 Abs 5)", [⟨2014, 71⟩], .ausserKraft, .ab ⟨2014, 10, 31⟩⟩
  ]

/-- § 514 Abs 26: Bestimmungen in der Fassung 92/2014: 1. Jänner 2015.
    @key p514/abs26 -/
def abs26 : List Eintrag :=
  [
    ⟨"26", [⟨2014, 92⟩], .inKraft, .ab ⟨2015, 1, 1⟩⟩
  ]

/-- § 514 Abs 27: Bestimmungen in der Fassung 101/2014: 1. Jänner 2015.
    @key p514/abs27 -/
def abs27 : List Eintrag :=
  [
    ⟨"27", [⟨2014, 101⟩], .inKraft, .ab ⟨2015, 1, 1⟩⟩
  ]

/-- § 514 Abs 28: Bestimmungen in der Fassung 106/2014: 1. Jänner 2015.
    @key p514/abs28 -/
def abs28 : List Eintrag :=
  [
    ⟨"28", [⟨2014, 106⟩], .inKraft, .ab ⟨2015, 1, 1⟩⟩
  ]

/-- § 514 Abs 29: Bestimmungen in der Fassung 13/2015: 1. Juli 2015.
    @key p514/abs29 -/
def abs29 : List Eintrag :=
  [
    ⟨"29", [⟨2015, 13⟩], .inKraft, .ab ⟨2015, 7, 1⟩⟩
  ]

/-- § 514 Abs 30: Bestimmungen in der Fassung 34/2015: 1. Jänner 2016.
    @key p514/abs30 -/
def abs30 : List Eintrag :=
  [
    ⟨"30", [⟨2015, 34⟩], .inKraft, .ab ⟨2016, 1, 1⟩⟩
  ]

/-- § 514 Abs 31: § 126 Abs 4 in der Fassung 112/2015: mit dem der Kundmachung folgenden Tag. Die übrigen Bestimmungen: 1. Jänner 2016.
    @key p514/abs31 -/
def abs31 : List Eintrag :=
  [
    ⟨"31 (§ 126 Abs 4)", [⟨2015, 112⟩], .inKraft, .folgetagKundmachung⟩,
    ⟨"31 (übrige)", [⟨2015, 112⟩], .inKraft, .ab ⟨2016, 1, 1⟩⟩
  ]

/-- § 514 Abs 32: Bestimmungen in der Fassung 26/2016: 1. Juni 2016.
    @key p514/abs32 -/
def abs32 : List Eintrag :=
  [
    ⟨"32", [⟨2016, 26⟩], .inKraft, .ab ⟨2016, 6, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 33 (33/1): 1. 10. 2016, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle26_2016Okt : Datum := ⟨2016, 10, 1⟩

/-- § 514 Abs 33: §§ 109 Z 3 und 4, 116 und 409 Abs 2 in der Fassung 26/2016: 1. Oktober 2016.
    @key p514/abs33/satz1 -/
def abs33 : List Eintrag :=
  [
    ⟨"33/1", [⟨2016, 26⟩], .inKraft, .ab beginnNovelle26_2016Okt⟩
  ]

/-- § 514 Abs 34: Bestimmungen in der Fassung 26/2016: 1. November 2016.
    @key p514/abs34 -/
def abs34 : List Eintrag :=
  [
    ⟨"34", [⟨2016, 26⟩], .inKraft, .ab ⟨2016, 11, 1⟩⟩
  ]

/-- Beginn aus § 514 Abs 35 (35/1): 1. 1. 2017, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle121_2016 : Datum := ⟨2017, 1, 1⟩

/-- § 514 Abs 35: Bestimmungen in der Fassung 121/2016: 1. Jänner 2017. § 31 Abs 6 Z 3 und § 199 in der Fassung 121/2016: mit Ablauf des 31. Dezember 2028 außer Kraft (Fenster `fenster35`).
    @key p514/abs35/satz1, p514/abs35/satz5 -/
def abs35 : List Eintrag :=
  [
    ⟨"35/1", [⟨2016, 121⟩], .inKraft, .ab beginnNovelle121_2016⟩,
    ⟨"35/5", [⟨2016, 121⟩], .ausserKraft, .mitAblauf ⟨2028, 12, 31⟩⟩
  ]

/-- § 514 Abs 36: §§ 30 Abs 1 und 31 Abs 4 in der Fassung 117/2017: 1. September 2017.
    @key p514/abs36 -/
def abs36 : List Eintrag :=
  [
    ⟨"36", [⟨2017, 117⟩], .inKraft, .ab ⟨2017, 9, 1⟩⟩
  ]

/-- § 514 Abs 37: Z 1 in der Fassung 27/2018: 1. Juni 2018 ... gleichzeitig entfällt § 137 Abs 2. Z 2: 1. Juni 2018. Z 3 (Bestimmungen und Wendungen lit a bis h): 1. April 2020 ... ... und mit Ablauf des 31. März 2025 wieder außer Kraft (Fenster `fenster37Z3`). Z 4 (§§ 134 Z 3a, 135a, 145 Abs 4, 147, 148): 1. April 2020 ... ... und mit Ablauf des 31. März 2025 wieder außer Kraft. Z 5 (§ 209b Abs 1): 1. Juni 2018 ... ... und mit Ablauf des 31. Dezember 2021 wieder außer Kraft (Fenster `fenster37Z5`).
    @key p514/abs37 -/
def abs37 : List Eintrag :=
  [
    ⟨"37/Z1", [⟨2018, 27⟩], .inKraft, .ab ⟨2018, 6, 1⟩⟩,
    ⟨"37/Z1 (§ 137 Abs 2)", [⟨2018, 27⟩], .ausserKraft, .ab ⟨2018, 6, 1⟩⟩,
    ⟨"37/Z2", [⟨2018, 27⟩], .inKraft, .ab ⟨2018, 6, 1⟩⟩,
    ⟨"37/Z3 (in Kraft)", [⟨2018, 27⟩], .inKraft, .ab ⟨2020, 4, 1⟩⟩,
    ⟨"37/Z3 (außer Kraft)", [⟨2018, 27⟩], .ausserKraft, .mitAblauf ⟨2025, 3, 31⟩⟩,
    ⟨"37/Z4 (in Kraft)", [⟨2018, 27⟩], .inKraft, .ab ⟨2020, 4, 1⟩⟩,
    ⟨"37/Z4 (außer Kraft)", [⟨2018, 27⟩], .ausserKraft, .mitAblauf ⟨2025, 3, 31⟩⟩,
    ⟨"37/Z5 (in Kraft)", [⟨2018, 27⟩], .inKraft, .ab ⟨2018, 6, 1⟩⟩,
    ⟨"37/Z5 (außer Kraft)", [⟨2018, 27⟩], .ausserKraft, .mitAblauf ⟨2021, 12, 31⟩⟩
  ]

/-- § 514 Abs 38: Bestimmungen in der Fassung 28/2018: 1. Juli 2018.
    @key p514/abs38 -/
def abs38 : List Eintrag :=
  [
    ⟨"38", [⟨2018, 28⟩], .inKraft, .ab ⟨2018, 7, 1⟩⟩
  ]

/-- § 514 Abs 39: Bestimmungen in der Fassung 32/2018: 25. Mai 2018.
    @key p514/abs39 -/
def abs39 : List Eintrag :=
  [
    ⟨"39", [⟨2018, 32⟩], .inKraft, .ab ⟨2018, 5, 25⟩⟩
  ]

/-- § 514 Abs 40: Bestimmungen ohne Nennung eines Bundesgesetzes: 1. November 2018.
    @key p514/abs40 -/
def abs40 : List Eintrag :=
  [
    ⟨"40", [], .inKraft, .ab ⟨2018, 11, 1⟩⟩
  ]

/-- § 514 Abs 41: § 20a Abs 1 Z 1 und 6 in der Fassung 111/2019: 28. Dezember 2019 (die Anmerkung des RIS berichtigt die Zitierung).
    @key p514/abs41 -/
def abs41 : List Eintrag :=
  [
    ⟨"41", [⟨2019, 111⟩], .inKraft, .ab ⟨2019, 12, 28⟩⟩
  ]

/-- § 514 Abs 42: §§ 174 Abs 1, 176 Abs 3, 239: mit dem der Kundmachung folgenden Tag; der Absatz nennt kein Bundesgesetz.
    @key p514/abs42 -/
def abs42 : List Eintrag :=
  [
    ⟨"42", [], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 43: §§ 174 Abs 1, 239, 286 Abs 1a, 471: mit dem der Kundmachung folgenden Tag; der Absatz nennt kein Bundesgesetz.
    @key p514/abs43 -/
def abs43 : List Eintrag :=
  [
    ⟨"43", [], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 44: Bestimmungen in der Fassung 20/2020: 1. Juni 2020.
    @key p514/abs44 -/
def abs44 : List Eintrag :=
  [
    ⟨"44", [⟨2020, 20⟩], .inKraft, .ab ⟨2020, 6, 1⟩⟩
  ]

/-- § 514 Abs 45: §§ 294 Abs 5, 296 Abs 3 in der Fassung 24/2020: mit dem der Kundmachung folgenden Tag.
    @key p514/abs45 -/
def abs45 : List Eintrag :=
  [
    ⟨"45", [⟨2020, 24⟩], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 46: Bestimmungen in der Fassung 148/2020: 1. Jänner 2021 ... ... gleichzeitig entfallen § 66 Abs 2 und 4. § 390 Abs 1a und § 393 Abs 4a: ‚mit 31. Dezember 2026 wieder außer Kraft‘ (eingetragen ist der genannte Tag; ob das Außerkrafttreten mit seinem Beginn oder Ablauf gemeint ist, ist Eingabe in `fenster46`).
    @key p514/abs46/satz1, p514/abs46/satz2 -/
def abs46 : List Eintrag :=
  [
    ⟨"46/1", [⟨2020, 148⟩], .inKraft, .ab ⟨2021, 1, 1⟩⟩,
    ⟨"46/1 (§ 66 Abs 2, 4)", [⟨2020, 148⟩], .ausserKraft, .ab ⟨2021, 1, 1⟩⟩,
    ⟨"46/2", [⟨2020, 148⟩], .ausserKraft, .ab ⟨2026, 12, 31⟩⟩
  ]

/-- § 514 Abs 47: § 112a in der Fassung 148/2021: 1. Dezember 2021.
    @key p514/abs47 -/
def abs47 : List Eintrag :=
  [
    ⟨"47", [⟨2021, 148⟩], .inKraft, .ab ⟨2021, 12, 1⟩⟩
  ]

/-- § 514 Abs 48: Bestimmungen in der Fassung 159/2021: 1. September 2021.
    @key p514/abs48 -/
def abs48 : List Eintrag :=
  [
    ⟨"48", [⟨2021, 159⟩], .inKraft, .ab ⟨2021, 9, 1⟩⟩
  ]

/-- § 514 Abs 49: Bestimmungen in der Fassung 190/2021: mit dem auf den Tag der Kundmachung folgenden Monatsersten.
    @key p514/abs49 -/
def abs49 : List Eintrag :=
  [
    ⟨"49", [⟨2021, 190⟩], .inKraft, .ersterNachKundmachung⟩
  ]

/-- Beginn aus § 514 Abs 50 (50/1): 1. 1. 2022, benannt, weil `StPO.UebergangNovellen` damit rechnet. -/
def beginnNovelle243_2021 : Datum := ⟨2022, 1, 1⟩

/-- § 514 Abs 50: § 209a Abs 1 und § 209b in der Fassung 243/2021: 1. Jänner 2022. § 209a und § 209b in der Fassung 243/2021: mit Ablauf des 31. Dezember 2028 außer Kraft (Fenster `fenster50`).
    @key p514/abs50/satz1, p514/abs50/satz3 -/
def abs50 : List Eintrag :=
  [
    ⟨"50/1", [⟨2021, 243⟩], .inKraft, .ab beginnNovelle243_2021⟩,
    ⟨"50/3", [⟨2021, 243⟩], .ausserKraft, .mitAblauf ⟨2028, 12, 31⟩⟩
  ]

/-- § 514 Abs 51: Die in den zwei Sätzen aufgezählten Bestimmungen in der Fassung 223/2022: 1. März 2023 ... ... gleichzeitig tritt § 436 außer Kraft.
    @key p514/abs51/satz1, p514/abs51/satz2 -/
def abs51 : List Eintrag :=
  [
    ⟨"51 (in Kraft)", [⟨2022, 223⟩], .inKraft, .ab ⟨2023, 3, 1⟩⟩,
    ⟨"51 (§ 436)", [⟨2022, 223⟩], .ausserKraft, .ab ⟨2023, 3, 1⟩⟩
  ]

/-- § 514 Abs 52: § 30 Abs 1 Z 9 in der Fassung 135/2023: mit Ablauf des 30. November 2023 außer Kraft.
    @key p514/abs52 -/
def abs52 : List Eintrag :=
  [
    ⟨"52", [⟨2023, 135⟩], .ausserKraft, .mitAblauf ⟨2023, 11, 30⟩⟩
  ]

/-- § 514 Abs 53: Bestimmungen in der Fassung 182/2023: 17. Februar 2024 ... ... gleichzeitig treten § 76a samt Überschrift außer Kraft. § 514 Abs 46 in der Fassung 182/2023: mit dem der Kundmachung folgenden Tag.
    @key p514/abs53/satz1, p514/abs53/satz2 -/
def abs53 : List Eintrag :=
  [
    ⟨"53/1 (in Kraft)", [⟨2023, 182⟩], .inKraft, .ab ⟨2024, 2, 17⟩⟩,
    ⟨"53/1 (§ 76a)", [⟨2023, 182⟩], .ausserKraft, .ab ⟨2024, 2, 17⟩⟩,
    ⟨"53/2", [⟨2023, 182⟩], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 54: §§ 59 Abs 1, 164 Abs 2, 171 Abs 4 in der Fassung 34/2024: mit dem der Kundmachung folgenden Tag.
    @key p514/abs54 -/
def abs54 : List Eintrag :=
  [
    ⟨"54", [⟨2024, 34⟩], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 55: Bestimmungen in der Fassung 96/2024: 1. August 2024.
    @key p514/abs55 -/
def abs55 : List Eintrag :=
  [
    ⟨"55", [⟨2024, 96⟩], .inKraft, .ab ⟨2024, 8, 1⟩⟩
  ]

/-- § 514 Abs 56: Bestimmungen in der Fassung 157/2024: 1. Jänner 2025 ... ... gleichzeitig treten § 31 Abs 1 Z 5, § 108a samt Überschrift und § 286 Abs 1a außer Kraft.
    @key p514/abs56 -/
def abs56 : List Eintrag :=
  [
    ⟨"56 (in Kraft)", [⟨2024, 157⟩], .inKraft, .ab ⟨2025, 1, 1⟩⟩,
    ⟨"56 (außer Kraft)", [⟨2024, 157⟩], .ausserKraft, .ab ⟨2025, 1, 1⟩⟩
  ]

/-- § 514 Abs 57: Bestimmungen in der Fassung des Informationsfreiheits-Anpassungsgesetzes (50/2025): 1. September 2025.
    @key p514/abs57 -/
def abs57 : List Eintrag :=
  [
    ⟨"57", [⟨2025, 50⟩], .inKraft, .ab ⟨2025, 9, 1⟩⟩
  ]

/-- § 514 Abs 58: § 516 Abs 13 in der Fassung 65/2025: mit dem der Kundmachung folgenden Tag.
    @key p514/abs58 -/
def abs58 : List Eintrag :=
  [
    ⟨"58", [⟨2025, 65⟩], .inKraft, .folgetagKundmachung⟩
  ]

/-- § 514 Abs 59: Bestimmungen in der Fassung des Budgetbegleitgesetzes 2027-2028 (62/2026): 1. August 2026.
    @key p514/abs59 -/
def abs59 : List Eintrag :=
  [
    ⟨"59", [⟨2026, 62⟩], .inKraft, .ab ⟨2026, 8, 1⟩⟩
  ]

/-- § 514 Abs 60: §§ 173 Abs 1 und 176 Abs 3 in der Fassung 91/2026: 1. November 2026.
    @key p514/abs60 -/
def abs60 : List Eintrag :=
  [
    ⟨"60", [⟨2026, 91⟩], .inKraft, .ab ⟨2026, 11, 1⟩⟩
  ]

/-- Alle Einträge des § 514 in der Reihenfolge der Absätze (Absatz 1 bis 60, 18a nach 18). Dient den Prüfsätzen; die Bestimmungen selbst stehen in den Absätzen. -/
def alle : List Eintrag :=
  abs1 ++
  abs2 ++
  abs3 ++
  abs4 ++
  abs5 ++
  abs6 ++
  abs7 ++
  abs8 ++
  abs9 ++
  abs10 ++
  abs11 ++
  abs12 ++
  abs13 ++
  abs14 ++
  abs15 ++
  abs16 ++
  abs17 ++
  abs18 ++
  abs18a ++
  abs19 ++
  abs20 ++
  abs21 ++
  abs22 ++
  abs23 ++
  abs24 ++
  abs25 ++
  abs26 ++
  abs27 ++
  abs28 ++
  abs29 ++
  abs30 ++
  abs31 ++
  abs32 ++
  abs33 ++
  abs34 ++
  abs35 ++
  abs36 ++
  abs37 ++
  abs38 ++
  abs39 ++
  abs40 ++
  abs41 ++
  abs42 ++
  abs43 ++
  abs44 ++
  abs45 ++
  abs46 ++
  abs47 ++
  abs48 ++
  abs49 ++
  abs50 ++
  abs51 ++
  abs52 ++
  abs53 ++
  abs54 ++
  abs55 ++
  abs56 ++
  abs57 ++
  abs58 ++
  abs59 ++
  abs60

/-! ## Rückwirkendes Inkrafttreten (RS0126611) -/

/-- Wie ein angeordnetes Datum des Inkrafttretens zu lesen ist: wie angeordnet, oder nicht vor dem Tag nach der Kundmachung (RS0126611). -/
inductive Lesart where
  | wieAngeordnet
  | nichtVorKundmachung
  deriving DecidableEq, Repr

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- Der spätere von zwei Tagen liegt nicht vor dem ersten und nicht vor dem zweiten Tag. -/
theorem spaeter_obere_schranke (a b : Datum) : Datum.le a (spaeter a b) = true ∧ Datum.le b (spaeter a b) = true := by
  unfold spaeter Datum.lt Datum.le
  split <;> simp_all <;> omega

/-- § 514 Abs 5 Satz 1 nach RS0126611: Der Beginn des Inkrafttretens ‚mit 1. Juni 2009‘ ändert nichts daran, dass die Neufassung vor ihrer Kundmachung nicht anwendbar war. Nach der Lesart `nichtVorKundmachung` ist die Neufassung erst ab dem Tag nach der Kundmachung anzuwenden, wenn der angeordnete Beginn davor liegt (ist der angeordnete Beginn später, bleibt er). Nach der Lesart `wieAngeordnet` gilt das angeordnete Datum. Ohne Kundmachungstag lässt sich die Lesart `nichtVorKundmachung` nicht anwenden (`none`).
    @key p514/abs5/satz1 -/
def anwendbarAb (l : Lesart) (z : Zeit) (kundmachung : Option Datum) : Option Datum :=
  match l, z.wirksamAb kundmachung, kundmachung with
  | .wieAngeordnet, w, _ => w
  | .nichtVorKundmachung, some w, some k => some (spaeter w k.folgetag)
  | .nichtVorKundmachung, _, _ => none

/-- Beispiele zu RS0126611: Kundmachung des Bundesgesetzes 52/2009 am 17. Juni 2009, angeordneter Beginn 1. Juni 2009: nach dem Rechtssatz anwendbar ab 18. Juni 2009, nach der Anordnung ab 1. Juni 2009; liegt der angeordnete Beginn nach der Kundmachung (1. Jänner 2010, Kundmachung 17. Juni 2009), gilt er nach beiden Lesarten; fehlt der Kundmachungstag, ist die Lesart `nichtVorKundmachung` nicht anwendbar, auch bei einem angeordneten Tag. -/
theorem rueckwirkung_beispiele :
    anwendbarAb .nichtVorKundmachung (Zeit.ab ⟨2009, 6, 1⟩) (some ⟨2009, 6, 17⟩) = some ⟨2009, 6, 18⟩ ∧
    anwendbarAb .wieAngeordnet (Zeit.ab ⟨2009, 6, 1⟩) (some ⟨2009, 6, 17⟩) = some ⟨2009, 6, 1⟩ ∧
    anwendbarAb .nichtVorKundmachung (Zeit.ab ⟨2010, 1, 1⟩) (some ⟨2009, 6, 17⟩) = some ⟨2010, 1, 1⟩ ∧
    anwendbarAb .wieAngeordnet (Zeit.ab ⟨2010, 1, 1⟩) (some ⟨2009, 6, 17⟩) = some ⟨2010, 1, 1⟩ ∧
    anwendbarAb .nichtVorKundmachung (Zeit.ab ⟨2009, 6, 1⟩) none = none ∧
    anwendbarAb .wieAngeordnet (Zeit.ab ⟨2009, 6, 1⟩) none = some ⟨2009, 6, 1⟩ ∧
    anwendbarAb .nichtVorKundmachung Zeit.folgetagKundmachung (some ⟨2009, 6, 17⟩) = some ⟨2009, 6, 18⟩ := by
  decide

/-- Allsatz: Nach der Lesart `nichtVorKundmachung` wird eine Neufassung nie an oder vor dem Tag der Kundmachung anwendbar; sie ist auch nie früher als der angeordnete Beginn. -/
theorem anwendbar_erst_nach_kundmachung (z : Zeit) (k a : Datum) (h : anwendbarAb .nichtVorKundmachung z (some k) = some a) :
    Datum.le k.folgetag a = true ∧ ∀ w, z.wirksamAb (some k) = some w → Datum.le w a = true := by
  unfold anwendbarAb at h
  cases hw : z.wirksamAb (some k) with
  | none => simp [hw] at h
  | some w =>
    simp [hw] at h
    subst h
    refine ⟨(spaeter_obere_schranke w k.folgetag).2, ?_⟩
    intro w' hw'
    cases hw'
    exact (spaeter_obere_schranke w k.folgetag).1

/-! ## Befristete Fassungen -/

/-- Die Bestimmungen eines Absatzes sind am gegebenen Tag in Kraft: der erste angegebene Eintrag muss in Kraft setzen, der zweite außer Kraft (beide ohne Kundmachungsbezug). Fehlt ein Eintrag oder haben sie nicht diese Wirkungen, ist es `offen`. -/
def fensterAus (absatz : List Eintrag) (i j : Nat) (tag : Datum) : Wertung :=
  match absatz[i]?, absatz[j]? with
  | some b, some e =>
    if b.wirkung == Wirkung.inKraft && e.wirkung == Wirkung.ausserKraft then imFenster b e none none tag
    else Wertung.offen
  | _, _ => Wertung.offen

/-- Beispiele zu `fensterAus`: Mit den Einträgen des Absatzes 12 (erst in Kraft, dann außer Kraft) rechnet es das Fenster; fehlt ein Eintrag (Stelle außerhalb der Liste) oder sind die Wirkungen vertauscht, ist es offen. -/
theorem fenster_aus_beispiele :
    fensterAus abs12 0 1 ⟨2012, 1, 1⟩ = .ja ∧
    fensterAus abs12 0 5 ⟨2012, 1, 1⟩ = .offen ∧
    fensterAus abs12 5 1 ⟨2012, 1, 1⟩ = .offen ∧
    fensterAus abs12 1 0 ⟨2012, 1, 1⟩ = .offen ∧
    fensterAus abs12 0 0 ⟨2012, 1, 1⟩ = .offen := by
  decide

/-- §§ 199, 209a, 209b in der Fassung 108/2010 (Absatz 12): von 1. Jänner 2011 bis mit Ablauf des 31. Dezember 2016. -/
def fenster12 : Datum → Wertung := fensterAus abs12 0 1

/-- § 31 Abs 6 Z 3 und § 199 in der Fassung 121/2016 (Absatz 35): von 1. Jänner 2017 bis mit Ablauf des 31. Dezember 2028. -/
def fenster35 : Datum → Wertung := fensterAus abs35 0 1

/-- Absatz 37 Z 3 (Bestimmungen und Wendungen): von 1. April 2020 bis mit Ablauf des 31. März 2025. -/
def fenster37Z3 : Datum → Wertung := fensterAus abs37 3 4

/-- Absatz 37 Z 5 (§ 209b Abs 1): von 1. Juni 2018 bis mit Ablauf des 31. Dezember 2021. -/
def fenster37Z5 : Datum → Wertung := fensterAus abs37 7 8

/-- Der Inhalt des Halbsatzes ‚§ 135a und weitere Bestimmungen‘ (Absatz 37 Z 4): von 1. April 2020 bis mit Ablauf des 31. März 2025. -/
def fenster37Z4 : Datum → Wertung := fensterAus abs37 5 6

/-- Wie ‚mit dem Tag X außer Kraft‘ zu lesen ist: ab dem Beginn dieses Tages oder erst mit Ablauf dieses Tages. -/
inductive Randlesart where
  | mitBeginn
  | mitAblauf
  deriving DecidableEq, Repr

/-- Ob ein Außerkrafttreten ‚mit dem‘ genannten Tag am gegebenen Tag eingetreten ist: je nach Lesart; ohne Lesart nur, wenn beide dasselbe sagen, sonst offen. Für Einträge ohne angeordneten Tag offen. -/
def eingetretenNachLesart (l : Option Randlesart) (e : Eintrag) (tag : Datum) : Wertung :=
  match e.zeit with
  | .ab d =>
    match l with
    | some .mitBeginn => Wertung.ofBool (Datum.le d tag)
    | some .mitAblauf => Wertung.ofBool (Datum.lt d tag)
    | none => if Datum.le d tag = Datum.lt d tag then Wertung.ofBool (Datum.le d tag) else Wertung.offen
  | _ => Wertung.offen

/-- Ob der Eintrag an der genannten Stelle eines Absatzes, der außer Kraft setzt, mit der gegebenen Lesart eingetreten ist; fehlt er oder setzt er nicht außer Kraft, offen. -/
def ausgetretenAus (absatz : List Eintrag) (j : Nat) (l : Option Randlesart) (tag : Datum) : Wertung :=
  match absatz[j]? with
  | some e => if e.wirkung == Wirkung.ausserKraft then eingetretenNachLesart l e tag else Wertung.offen
  | none => Wertung.offen

/-- Wie `fensterAus`, aber das Außerkrafttreten ‚mit dem Tag‘ wird nach der Lesart gerechnet. -/
def fensterLesartAus (absatz : List Eintrag) (i j : Nat) (l : Option Randlesart) (tag : Datum) : Wertung :=
  match absatz[i]?, absatz[j]? with
  | some b, some e =>
    if b.wirkung == Wirkung.inKraft && e.wirkung == Wirkung.ausserKraft then
      Wertung.und (b.eingetreten none tag) (Wertung.nicht (eingetretenNachLesart l e tag))
    else Wertung.offen
  | _, _ => Wertung.offen

/-- § 75 Abs 5 (Absatz 25 Satz 2) ist ‚mit 31. Oktober 2014‘ außer Kraft getreten: ob das am gegebenen Tag schon gilt. -/
def paragraph75Abs5Ausgetreten : Option Randlesart → Datum → Wertung := ausgetretenAus abs25 2

/-- § 390 Abs 1a und § 393 Abs 4a in der Fassung 148/2020 (Absatz 46): in Kraft ab 1. Jänner 2021, bis sie ‚mit 31. Dezember 2026‘ außer Kraft treten; die Lesart dieses Halbsatzes ist Eingabe, ohne sie ist der 31. Dezember 2026 offen. -/
def fenster46 : Option Randlesart → Datum → Wertung := fensterLesartAus abs46 0 2

/-- Beispiele zu `ausgetretenAus` und `fensterLesartAus`: Fehlt ein Eintrag, hat er nicht die verlangte Wirkung oder nennt er keinen angeordneten Tag, ist das Ergebnis offen. -/
theorem lesart_aus_beispiele :
    ausgetretenAus abs25 5 none ⟨2020, 1, 1⟩ = .offen ∧
    ausgetretenAus abs25 0 none ⟨2020, 1, 1⟩ = .offen ∧
    ausgetretenAus [⟨"x", [], .ausserKraft, .folgetagKundmachung⟩] 0 (some .mitBeginn) ⟨2020, 1, 1⟩ = .offen ∧
    fensterLesartAus abs46 0 5 none ⟨2022, 1, 1⟩ = .offen ∧
    fensterLesartAus abs46 5 2 none ⟨2022, 1, 1⟩ = .offen ∧
    fensterLesartAus abs46 1 2 none ⟨2022, 1, 1⟩ = .offen ∧
    fensterLesartAus abs46 0 0 none ⟨2022, 1, 1⟩ = .offen := by
  decide

/-- § 209a und § 209b in der Fassung 243/2021 (Absatz 50): von 1. Jänner 2022 bis mit Ablauf des 31. Dezember 2028. -/
def fenster50 : Datum → Wertung := fensterAus abs50 0 1

/-- Beispiele zu den Fenstern mit ‚mit Ablauf des …‘: Randtage vor dem Beginn, am Beginn, am letzten Tag (noch in Kraft) und danach. -/
theorem fenster_beispiele :
    fenster12 ⟨2010, 12, 31⟩ = .nein ∧ fenster12 ⟨2011, 1, 1⟩ = .ja ∧
    fenster12 ⟨2016, 12, 31⟩ = .ja ∧ fenster12 ⟨2017, 1, 1⟩ = .nein ∧
    fenster35 ⟨2016, 12, 31⟩ = .nein ∧ fenster35 ⟨2017, 1, 1⟩ = .ja ∧
    fenster35 ⟨2028, 12, 31⟩ = .ja ∧ fenster35 ⟨2029, 1, 1⟩ = .nein ∧
    fenster37Z3 ⟨2020, 3, 31⟩ = .nein ∧ fenster37Z3 ⟨2020, 4, 1⟩ = .ja ∧
    fenster37Z3 ⟨2025, 3, 31⟩ = .ja ∧ fenster37Z3 ⟨2025, 4, 1⟩ = .nein ∧
    fenster37Z4 ⟨2020, 3, 31⟩ = .nein ∧ fenster37Z4 ⟨2020, 4, 1⟩ = .ja ∧
    fenster37Z4 ⟨2025, 3, 31⟩ = .ja ∧ fenster37Z4 ⟨2025, 4, 1⟩ = .nein ∧
    fenster37Z5 ⟨2018, 5, 31⟩ = .nein ∧ fenster37Z5 ⟨2018, 6, 1⟩ = .ja ∧
    fenster37Z5 ⟨2021, 12, 31⟩ = .ja ∧ fenster37Z5 ⟨2022, 1, 1⟩ = .nein ∧
    fenster50 ⟨2021, 12, 31⟩ = .nein ∧ fenster50 ⟨2022, 1, 1⟩ = .ja ∧
    fenster50 ⟨2028, 12, 31⟩ = .ja ∧ fenster50 ⟨2029, 1, 1⟩ = .nein := by
  decide

/-- Beispiele zu Absatz 46 (heute ist der 21. Dezember 2026): § 390 Abs 1a und § 393 Abs 4a sind vor 2021 nicht und bis zum 30. Dezember 2026 (so auch am 21. Dezember 2026) in Kraft, ab 2027 nicht mehr; am 31. Dezember 2026 je nach Lesart nicht (mit Beginn) oder noch (mit Ablauf), ohne Lesart offen. -/
theorem fenster46_beispiele :
    fenster46 none ⟨2020, 12, 31⟩ = .nein ∧ fenster46 none ⟨2021, 1, 1⟩ = .ja ∧
    fenster46 none ⟨2026, 12, 21⟩ = .ja ∧ fenster46 none ⟨2026, 12, 30⟩ = .ja ∧
    fenster46 none ⟨2026, 12, 31⟩ = .offen ∧ fenster46 (some .mitBeginn) ⟨2026, 12, 31⟩ = .nein ∧
    fenster46 (some .mitAblauf) ⟨2026, 12, 31⟩ = .ja ∧ fenster46 none ⟨2027, 1, 1⟩ = .nein ∧
    fenster46 (some .mitAblauf) ⟨2027, 1, 1⟩ = .nein ∧ fenster46 (some .mitBeginn) ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- Beispiele zu Absatz 25 Satz 2: § 75 Abs 5 ist am 30. Oktober 2014 noch nicht und am 1. November 2014 jedenfalls außer Kraft; am 31. Oktober 2014 hängt es an der Lesart, ohne sie offen. -/
theorem paragraph75Abs5_beispiele :
    paragraph75Abs5Ausgetreten none ⟨2014, 10, 30⟩ = .nein ∧
    paragraph75Abs5Ausgetreten none ⟨2014, 10, 31⟩ = .offen ∧
    paragraph75Abs5Ausgetreten (some .mitBeginn) ⟨2014, 10, 31⟩ = .ja ∧
    paragraph75Abs5Ausgetreten (some .mitAblauf) ⟨2014, 10, 31⟩ = .nein ∧
    paragraph75Abs5Ausgetreten none ⟨2014, 11, 1⟩ = .ja := by
  decide

/-! ## Prüfsätze über alle Einträge -/

/-- Zahlen: 87 Einträge, davon 15 Außerkrafttreten; 8 Einträge hängen vom Kundmachungstag ab (ohne ihn ist ihr Beginn nicht zu berechnen). -/
theorem zahlen :
    alle.length = 87 ∧
    (alle.filter (fun e => e.wirkung == .ausserKraft)).length = 15 ∧
    (alle.filter (fun e => (e.zeit.wirksamAb none).isNone)).length = 8 := by
  decide

/-- Jeder angeordnete Kalendertag ist ein wirklicher Kalendertag. -/
theorem alle_tage_gueltig :
    alle.all (fun e => match e.zeit with
      | .ab d => d.gueltig
      | .mitAblauf d => d.gueltig
      | _ => true) = true := by
  decide

/-- Kein Eintrag wirkt vor dem Jahr der Kundmachung der Novelle, die er nennt (ein früherer Beginn wäre rückwirkend; § 514 ordnet keinen an, soweit das Jahr zählt). -/
theorem beginn_nicht_vor_jahr_der_novelle :
    alle.all (fun e => e.novellen.all (fun n => match e.zeit with
      | .ab d => decide (n.jahr ≤ d.jahr)
      | .mitAblauf d => decide (n.jahr ≤ d.jahr)
      | _ => true)) = true := by
  decide

/-- Die Bezeichnungen der Einträge sind eindeutig. -/
theorem bezeichnungen_eindeutig : (alle.map (fun e => e.absatz)).Nodup := by
  decide

end AustrianLawLean.StPO.KraftTretenDaten
