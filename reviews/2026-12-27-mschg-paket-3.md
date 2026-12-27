# MSchG 1979, Paket 3 (§§ 16 bis 39): Paketbericht

Stand: 27. Dezember 2026. Gesetz: Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`). Letztes Paket: Jeder Paragraf der
geltenden Fassung (außer dem Inhaltsverzeichnis § 0) hat jetzt einen Eintrag in `stand/`.

## Umfang

Neue Bestimmungen in `stand/`: §§ 16, 18, 18a, 19, 20, 21, 22, 22a, 24, 25, 27, 31, 35, 36, 37, 38, 38a, 38b, 38c, 38d,
39; § 23 (bisher nur im Entscheidungsbaum) ist jetzt modelliert. §§ 17, 26, 28 bis 30 und 32 bis 34 sind aufgehoben.

| Modul | Inhalt |
| --- | --- |
| `MSchG.Dienstwohnung16` | § 16 |
| `MSchG.OeffentlicherDienst18` | §§ 18 bis 22a |
| `MSchG.OeffentlicherDienst23` | § 23 |
| `MSchG.HaushaltHeimarbeit24` | §§ 24, 25, 27, 31 |
| `MSchG.StrafenUebergang35` | §§ 35 bis 39 |
| `Fragen.MutterschutzOeffentlicherDienst` | fünf Fragen (Lehrerin und Teilzeit, Dienstwohnung, Haushaltshilfe, Definitivstellung, Strafe) |

Außerdem: eine Zeile auf `site/fristen.md` samt `Alltagsfristen.Uebersicht` (neuer Satz `wirkt_karenz_ablehnung`) und
Test, drei Punkte in `site/befunde.md`, zwei Fehlerseiten, ein Eintrag in `site/build.py`, `stand/`.

`tools/stellen.py --streng` über die fünf Module: 72/72 Absätze, 135/135 Sätze zugeordnet, 0 Fehler, 0 Warnungen.

## Nicht modelliert (`@nicht-modelliert`)

* § 18 Schlussteil Satz 2 und 3: Vermerk des RIS zur Dienstrechts-Novelle 2025.
* § 19 Abs 2 Satz 2, § 23 Abs 7 Satz 2, Abs 8 Z 8, Abs 11 Z 2: Verweise auf B-BSG, BDG, LDG, RStDG.
* § 23 Abs 4a Satz 1, Abs 18 Satz 1: Nichtanwendung; an ihre Stelle tritt jeweils die Beweislastregel.
* § 31 Abs 2 Satz 5 und 6: Verfahren vor dem Arbeitsinspektorat, Fundstelle.
* § 38 Satz 2, § 38a, § 38b Abs 1 Satz 2 und Abs 2: Fundstelle, Verweisungsregel, Meldefristen 1993, leerer Verweis.
* § 39 Abs 3 bis 5: Verordnungen, Bundesrechte, Gebührenbefreiung.

## Wortvergleich

| Funktion | Stelle | Tragende Worte |
| --- | --- | --- |
| `vereinbarungWohnung` | § 16 | „vor einem ordentlichen Gericht“, „nach vorangegangener Rechtsbelehrung“ (Wortlaut im Modulkopf) |
| `erfasst18` | § 18 | „in Betrieben tätig“, „sinngemäß anzuwenden“ |
| `vertretung18a`, `arbeitsplatz18a` | § 18a | „Personalvertretung“, „zumindest entsprechenden Arbeitsplatz“ |
| `meldungAnArbeitsinspektorat19`, `empfehlung19` | § 19 | „Arbeitsinspektorat“, die aufgezählten Angelegenheiten |
| `paragraph10Anwendbar`, `kuendigung20` | § 20 Abs 1 | „Abs. 3 bis 7“ nicht anzuwenden |
| `definitivGesperrt`, `definitivstellung` | § 20 Abs 2 bis 3 | „vier Monaten“, „rückwirkend“ |
| `einvernehmlich21` | § 21 | „schriftlich“, „Minderjährigen“, „Gerichtes, der Personalvertretung oder des Betriebsrates“ |
| `paragraph12Anwendbar`, `erschleichung22` | § 22 | „Disziplinarkommission“, „kraft Gesetzes“, „erschlichen“ |
| `ruht22a` (Rechenkern `BefristungEntgelt10.ruhtNach22a`) | § 22a | „Beamtinnen und Vertragsbedienstete“, „§ 13d GehG“, „§ 24b VBG“ |
| `karenzNachFristablauf` | § 23 Abs 1 | „gewährt werden kann“, „zwingende dienstliche Gründe“ |
| `aufgeschobeneZeitpunkt`, `verfahren15bAnwendbar` | § 23 Abs 2, 3 | „zu dem von ihr gewünschten Zeitpunkt“, „nicht anzuwenden“ |
| `nichtImSchuljahresEnde` | § 23 Abs 4 | „in den letzten vier Monaten des Schuljahres“ |
| `beweislast`, `begruendungNachMschg` | § 23 Abs 4a, 18 | „der Ansicht“, „die Beweislast“, „nur dann anzuwenden, wenn“ |
| `anrechnung` | § 23 Abs 5 | „soweit … nicht anderes bestimmen“ |
| `wochen13Anwendbar`, `andererDienstgeber` | § 23 Abs 6, 7, 14 | „Leitungsfunktion“, „Schulaufsichtsfunktion“, „Genehmigung durch die Dienstbehörde“ |
| `teilzeitAnspruch` | § 23 Abs 8 S 1, Abs 11 S 1 | „einen Anspruch auf Teilzeitbeschäftigung“, „erster bis dritter Satz“ |
| `ausmass`, `ueberschreiten` (gemeinsamer Kern) | § 23 Abs 8 Z 1, 2, Abs 9 | „bis auf die Hälfte“, „Kinderbetreuungsgeld“, „ganzzahliges Stundenausmaß“, „zu überschreiten“ |
| `teilauslastungAusmass`, `bandbreiteLehrperson` | § 23 Abs 11 Z 1, Abs 9a | „bis auf die Hälfte“, „mindestens 20 vH“, „30 vH nicht unterschreitet“ |
| `ablehnung`, `uebrigeBedienstete` | § 23 Abs 8 Z 3, Abs 12 | „nur dann abgelehnt werden“, „jedenfalls nicht zulässig“ |
| `schutzBesteht`, `lageDerStunden`, `aenderung` | § 23 Abs 8 Z 4, 6, 7 | „auch während eines Rechtsmittelverfahrens“, „so weit Rücksicht“, „kann … verfügen“ |
| `mehrdienst`, `ausgleich` | § 23 Abs 10, 10a | „nur herangezogen werden, wenn“, „um höchstens 25%“, „Freizeitausgleich unzulässig“ |
| `karenzNachAufhebung`, `vorzeitigesEnde`, `vorschriftenAnwendbar16` | § 23 Abs 13, 13a, 16 | „beurlaubt“, „nicht gewährt werden kann“, „nicht anzuwenden“ |
| `karenzStattTeilzeit`, `meldungNachRechtskraft` | § 23 Abs 17 | „an Stelle der Teilzeitbeschäftigung“, „binnen einer Woche nach Rechtskraft“, „längstens“ |
| `haushaltsregeln`, `anwendbar25`, `anwendbar31` | §§ 24, 25, 31 Abs 1 | „in die Hausgemeinschaft … aufgenommen“, „Hausgemeinschaft aufgelöst“ |
| `zustimmungsgrund27`, `zustimmungErteilbar27`, `kuendigungHaushalt` | § 27, § 10 Abs 4 | „nur dann zu erteilen“, „rechtsunwirksam“ |
| `mengeZulaessig`, `lieferfristZulaessig`, `mitteilungErfuellt` | § 31 Abs 2 | „achtstündigen“, „zwischen zwanzig Uhr und sechs Uhr“, „jedem ihrer Auftraggeber“ |
| `benachteiligungsverbot`, `klageMoeglich`, `berechnungsgrundlagen` | § 31 Abs 4, 5 | „vier Monaten“, „nicht benachteiligt“, „dreizehn Wochen“ |
| `aufsichtsbehoerde`, `zuBefristen`, `aufschiebendeWirkung`, `gebuehrenfrei`, `zustaendig36` | §§ 35, 36 | „zu befristen“, „keine aufschiebende Wirkung“, „befreit“ |
| `genannt`, `folge37` | § 37 | die Aufzählung, „70 Euro bis 1 820 Euro“, „im Wiederholungsfalle“, „Organ einer Gebietskörperschaft“ |
| `schutzausmass` | § 38 | „weitergehenden Schutz“ |
| `recht1992`, `recht1999`, `ruhemoeglichkeitSaeumig`, `wahl38d`, `beschaeftigung38d`, `alteTeilzeitBleibt` | §§ 38b bis 38d | „nach dem 31. Dezember“, „bis spätestens 1. Jänner 1996“, „binnen drei Monaten“ |
| `vollziehung` | § 39 | die Ressorts |

## Geänderte Ergebnisse und Signaturen

Keine an veröffentlichten Ergebnissen; `CORRECTIONS.md` unverändert. Von den bestehenden Modulen wurden
`Alltagsfristen.Uebersicht` (eine Zeile mehr) und `MSchG.BefristungEntgelt10` geändert: Die Regel des § 22a steht dort
jetzt als `ruhtNach22a`, `entgeltAnspruch` antwortet gleich wie zuvor.

## Übersichtsseiten

* Fristen: Karenz nach rechtskräftiger Ablehnung der Teilzeit (§ 23 Abs 17, eine Woche).
* § 23 Abs 4 (letzte vier Monate des Schuljahres) ist eine Sperrzeit und keine Frist, die man versäumt: nicht aufgenommen.
* Beträge: nichts aufgenommen. Die einzigen Beträge sind Strafrahmen, und Strafen sind von den Übersichtsseiten
  ausgenommen.
* Entscheidungsbaum Elternteilzeit: unverändert. Er verweist beim öffentlichen Dienst auf eigene Regeln, das stimmt.

## Rechtsprechung

Abgefragt am 27. Dezember 2026; Abfragen, Treffer und gelesene Rechtssätze stehen in den Modulköpfen. 11 Entscheidungen
im Volltext. Nicht abgefragt: Suche in den Entscheidungstexten, `BVwG`, `LVwG`, Unionsrecht (kein Ergebnis stützt sich
darauf).

## Spannungen und Befunde

Keine eigene Spannung. Zwei leere Verweise als Fehlerseiten: § 37 Abs 1 auf den aufgehobenen § 32
(BGBl I 40/2017), § 38b Abs 2 auf § 15e Abs 2 letzter Satz (umgestellt durch BGBl I 103/2001). Nach außen nichts
gemeldet.

## Mutation

Erster Durchgang (vor dem Review) siehe Verlauf. Nach der Erledigung des Reviews: siehe
`2026-12-27-mschg-paket-3-review.md`, Abschnitt „Erledigung“.

## Offene Punkte und was nicht geprüft wurde

* Kein Gate, kein Vollbau, kein Lauf von `site/build.py`; Links der neuen Seiten prüft erst das Gate.
* Verweise in § 23: § 8 Abs 1 und § 56 Abs 4 BDG 1979, §§ 47 und 55 LDG 1984 und § 76c RStDG bestehen; § 56 LLDG 1985,
  § 47 Abs 3a LDG sowie LVG und LLVG sind nicht geprüft.
* Ob Richterinnen unter die „Beamtin“ des § 23 Abs 2 fallen, ob Klassenlehrerinnen (außerhalb der Abs 8 bis 10) und
  Bedienstete der Schulevaluation öffentlich-rechtlich sind und ob die Schulaufsicht unter Abs 3 oder 8 fällt: `offen`.
* Ob die Wochenfrist des § 15m Abs 1 für die noch nicht rechtskräftige Ablehnung gilt, ob § 10 Abs 4 im Haushalt neben
  § 27 gilt und was ein Urteil ohne Grund nach § 27 bewirkt: offen (Modulköpfe).
* § 23 vor den Stichtagen (ältere Fassungen) und § 37 vor dem 23. Juni 2004 werden nicht beantwortet.
* § 40 hat weiterhin Stellen ohne Nennung (Modul `KarenzSchutz`, nicht Teil dieses Pakets).

## Gate

Volles Gate am 27. Dezember 2026 auf `9d6ab5d54`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
