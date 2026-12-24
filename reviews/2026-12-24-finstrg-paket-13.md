# Bericht: FinStrG Paket 13, Artikel III und IV, Übergangsbestimmungen (§§ 254, 256, 265, 265a), 24. 12. 2026

Branch `finstrg-paket-13`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Es ist das letzte der 13 Pakete zum Finanzstrafgesetz.

## Was dazukommt

* `FinStrG/Landesabgaben.lean`: § 254 mit § 31 VStG und § 15 KommStG.
* `FinStrG/Uebergang.lean`: §§ 256 und 265 (Abs 1b, 1s, 1v, 2, 2c, 2g) und die Übergangsregeln der Novellen 1975, 1985 und 1988.
* `FinStrG/CovidFristen.lean`: § 265a.
* `Fragen/FinanzstrafrechtUebergang.lean`: sechs Fragen.
* Vier Modulköpfe verweisen statt „nicht modelliert“ auf die neuen Funktionen: `Geltung`, `Zustaendigkeit`, `Strafvollzug`, `Abstimmung`. Am Code dort ist nichts geändert.

Wiederverwendet: `VStG.Verjaehrung`, `BAO.Fristen`, `StGB.UebergangUrteilsregel`, `Geltung`, `Zustaendigkeit.dieselbeBehoerde`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `imBereich`, `verfahrensrecht` | § 254 Abs 1 und 2, § 15 Abs 4 KommStG, VwGH 97/13/0179, 2011/05/0145 | „Für den Bereich des landesgesetzlichen und kommunalsteuerlichen Abgabenstrafrechts“; „eine Finanzstrafbehörde des Bundes zuständig“ |
| `selbstanzeigeNach29`, `stelleRichtig` | § 254 Abs 1, § 29 Abs 1 | „§ 29 sinngemäß“ |
| `verfolgungsfrist` | § 31 VStG (vier Fassungen), § 254 Abs 1 Z 1 | „ein Jahr, bei allen anderen Verwaltungsübertretungen sechs Monate“; „nur insoweit, als durch Landesgesetz nicht anderes bestimmt ist“ |
| `zuSpaetFuerErkenntnis` | § 31 Abs 2 und 3 VStG, § 254 Abs 1 Z 1 | „Die Verjährungsfrist gemäß § 31 Abs. 2 erster Satz VStG beträgt ein Jahr“ |
| `gemeindeGesperrt` | § 254 Abs 1 (bis 2013, seit 2009 Z 2) | „mit Ausnahme der Städte mit eigenem Statut nicht anzuwenden“ |
| `hoechststrafeCent` | § 15 Abs 1 bis 3 KommStG | „bis zum Zweifachen des verkürzten Betrages, höchstens aber 50.000 Euro“ |
| `unterbrochen`, `neuesEnde`, `rechtzeitig` | § 265a Abs 1 und 2 | „mit Ablauf des 16. März 2020 noch nicht abgelaufen war“; „beginnen mit 1. Mai 2020 neu zu laufen“ |
| `pandemieregelFuerVideo` | § 265a Abs 4 (vier Fassungen) | „längstens jedoch bis“ |
| `umlaufInPandemie` | § 265a Abs 3a (aufgehoben) | „wenn keines dieser Mitglieder widerspricht“ |
| `rechtNachNovelle` | BGBl. Nr. 335/1975 und 571/1985, je § 2 | „in ihrer Gesamtauswirkung nicht günstiger waren“; „infolge eines Rechtsmittels, eines Einspruches oder einer Wiederaufnahme“ |
| `vollzugEntfaellt1986` | BGBl. Nr. 571/1985 § 2 Abs 3 | „über Jugendliche verhängte Freiheitsstrafen sind nicht zu vollziehen“ |
| `jugendstrafrecht1989` | BGBl. Nr. 599/1988 Art IX Abs 1 | „infolge Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme“ |
| `folgeFuerLaufende` | BGBl. Nr. 335/1975 § 3 Abs 2 bis 4, 571/1985 § 3 Abs 2 | „auf bereits anhängige Strafverfahren keinen Einfluß“ |
| `spruchsenatNach2c` | § 265 Abs 2c | „ausschließlich aufgrund des Inkrafttretens“ |
| `finanzsenatEntscheidet` | § 265 Abs 1b, §§ 134 und 157 (Fassung 2002), VwGH 2003/15/0033, 2002/16/0149 | „alle an diesem Tag unerledigten Rechtsmittel“ |
| `zugerechnet` | § 265 Abs 1s lit a, Abs 2 lit b | „vor dem 1. Jänner 2021 verkündeten, jedoch noch nicht zugestellten Erkenntnisse“ |
| `alteAnschriftWirksam` | § 265 Abs 2g | „bereits anhängigen Finanzstrafverfahren“; „bis zu diesem Zeitpunkt kundgemachten Anschrift“ |
| `einigungsfristBeginn` | § 265 Abs 1v | „erst ab der Kontaktaufnahme“; „spätestens jedoch mit Inkrafttreten“ |

## Umkehrschlüsse

`offen` statt `nein` steht, wo der Text schweigt: Selbstanzeige bei Landesabgaben vor dem 26. März 2009 (Landesrecht), die Stelle für die Selbstanzeige in den Fassungen ohne „sinngemäß“, die alte Anschrift in später begonnenen Verfahren, ein Umlaufbeschluss bei Schweigen eines Mitglieds. `none` steht für Zeiten, in denen es die Regel nicht gab oder die nicht gerechnet sind.

Ein bewusstes `nein`: Die Selbstanzeige wegen einer Landes- oder Gemeindeabgabe ist nicht beim Finanzamt einzubringen. Es stützt sich auf „sinngemäß“ und die Materialien, nicht auf eine Entscheidung.

## Befunde

* **Selbstanzeige bei Kommunalsteuer und Landesabgaben:** Sie wirkt nach dem Finanzstrafgesetz, gehört aber zur Gemeinde oder zum Land.
* **Verweis ins Leere, 1. Juli bis 31. Dezember 2013:** § 254 Abs 1 Z 1 meinte eine Frist, die im neuen § 31 Abs 2 VStG nicht mehr stand.
* **Lücken in § 265a Abs 4:** 1. bis 7. Jänner und 1. Juli bis 30. Dezember 2021.
* **Gleichstand:** Nach den Novellen 1975 und 1985 gilt bei gleich günstigem Recht das neue, nach § 4 Abs 2 das alte.
* **Die alte Anschrift gilt unbefristet** für Verfahren, die Ende 2020 anhängig waren.
* Zwei Schreibfehler im Gesetz (§ 266 Abs 1, § 265 Abs 1s lit b) stehen nur im Kopf von `Uebergang`. Eine Seite unter `site/fehler/` gibt es nicht, weil sie nichts verändern und der Verweis von 2013 nicht mehr gilt.

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module.

* **Zählung ab 1. Mai 2020** (§ 265a Abs 1): Ereignistag oder erster Tag der Frist. Zwischen den beiden Enden `offen`.
* **Rückwirkung des § 265a** auf Fristen, die zwischen dem 17. März und dem Inkrafttreten abgelaufen wären: angewandt nach dem Wortlaut.
* **Strafbarkeitsverjährung im zweiten Halbjahr 2013:** ein Jahr oder drei Jahre, `offen`.
* **Berufung 2002 verkündet, 2003 zugestellt (§ 265 Abs 1b):** mit der Verkündung erledigt; Übertragung aus der Rechtsprechung zur Verjährung.
* **Kommunalsteuer verspätet entrichtet oder erklärt, vor dem 26. März 2009:** sechs oder zwölf Monate für die erste Verfolgungshandlung, nicht geklärt.
* **Aufhebung aus einem Grund, den die Novellen 1975, 1985 und 1988 nicht nennen:** `none`, wenn es darauf ankommt.
* **Abgabenerhöhung (§ 29 Abs 6) bei Landesabgaben:** nicht entschieden.

## Gesucht

VwGH, VfGH und OGH nach Norm: § 254 (0/32/0), § 256 (0/5/0), § 265 (0/12/4), in der Reihenfolge Justiz/VwGH/VfGH; keine Treffer zu §§ 257, 262 bis 264, 265a und 266. Gelesen sind die Rechtssätze, zu VwGH 97/13/0179, 2002/17/0062, 2011/05/0145, Ra 2021/15/0095 und VfGH B 552/94 auch die Texte, zu VwGH 2001/13/0064, 2002/16/0149, 97/14/0150 und 2003/15/0033 die einschlägigen Stellen der Texte, zu OGH 1 Ob 188/22m und 10 ObS 141/20p nur die Stellen zur Frist. Materialien: ErläutRV 38 und 2009 BlgNR XXIV. GP, 24 BlgNR XXV. GP, Initiativanträge 1109/A, 1241/A und 2080/A BlgNR XXVII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* §§ 253, 255 und 258 bis 261 sind aufgehoben. §§ 257, 262 bis 264 und 266 und die reinen Hinweise zur Umsetzung und Kundmachung sind mit Dokumentnummer genannt, aber ohne eigene Funktion.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Sechs Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` der drei Module, der Fragen und aller Importeure von FinStrG-Modulen (584 Schritte), auf dem Stand von main nach dem Merge von #1325: ohne Fehler und Warnung. Danach kam nur `kalender_2020_tage` dazu; `CovidFristen` und die Fragen sind neu gebaut.
* **Mutation,** getötete von gültigen Mutanten: Landesabgaben 91 von 91, Uebergang 74 von 74, CovidFristen 212 von 214. Die zwei Überlebenden stehen im Kalender 2020 und sind gleichwertig (Monat 0 statt 1 ergibt dieselbe Tageszahl).
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG; `zitate.py` ohne Fehler über alle geänderten Dateien. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; die Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
