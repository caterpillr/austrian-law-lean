# Semantische Gegenprüfung: BSVG § 30 Abs 1, Mindestgrundlage der Unfallversicherung bei Option

Geprüft: die Änderungen in `BSVG/Beitrag.lean` (Spannung, Befunde, `uvMindestOptionUvBetrag`, `uv_option_lesarten`,
`uv_option_wortlaut_unter_ohne_option`) und `BSVG/Beitragsgrundlage.lean` (Absatz unter Rechtsprechung) sowie
`site/fehler/bsvg-30-abs-1-verweis-krankenversicherung.md`, gegen § 30 (Fassungen 1988, 2002, 2005, 2012 und geltend),
§ 23 (Fassungen 2000 bis geltend), BGBl. I Nr. 73/2020, die Erläuterungen RV 284 d.B. XXVII. GP und den Volltext von
VwGH Ro 2014/08/0036. Die Antwort im ersten Abschnitt entstand vor der Lektüre der Änderung. Nichts gebaut, keine
zusätzliche Rechtsprechung gesucht.

## Eigene Antwort aus den Texten

**Welcher Betrag gilt 2026 bei Option?** Nach dem Wortlaut des § 30 Abs 1 der Betrag der Krankenversicherung aus § 23
Abs 10 lit a sublit bb, also der Betrag nach § 5 Abs 2 ASVG (551,10 Euro). Der Verweis geht nicht ins Leere: Der zweite
Halbsatz nennt weiterhin einen Betrag „in der Krankenversicherung“.

**Was die Geschichte zeigt.** Bis 31. Dezember 2004 enthält § 30 Abs 1 die Maßgabe nicht. Sie steht ab 1. Jänner 2005
(BGBl. I Nr. 105/2004), als § 23 Abs 10 bei Option nur Beträge für Pensions- (1 950,70 Euro) und Krankenversicherung
(1 096,42 Euro) nannte: Für die Unfallversicherung wurde damals ausdrücklich der niedrigere Betrag gewählt. In den
gelesenen Fassungen ab 2006 gilt ein Betrag für Kranken- und Unfallversicherung. Ab 1. Jänner 2020 sind die Beträge
getrennt; § 30 wurde durch BGBl. I Nr. 73/2020 nicht geändert.

**Was sie nicht zeigt.** Ob der Gesetzgeber 2020 den Beitrag zur Unfallversicherung senken oder unverändert lassen wollte.
Die Erläuterungen begründen nur die Absenkung in der Krankenversicherung und nennen § 30 nicht. Die gelesene Entscheidung
betrifft 2010 und 2011 und sagt zum Betrag bei Option nichts.

**Beitrag (1,9 Prozent) im Verlustjahr, wenn die Grundlage auf die Mindestgrundlage fällt:**

| Lesart | Grundlage je Monat | Beitrag je Monat | 12 Monate |
| --- | --- | --- | --- |
| Wortlaut | 551,10 | 10,47 | 125,64 |
| Betrag der Unfallversicherung aus sublit. bb | 2 050,52 | 38,96 | 467,52 |

**Gegenargumente zum Wortlaut.**

* Der Betrag der Unfallversicherung in sublit. bb hat bei wörtlichem Verständnis in den gelesenen Bestimmungen keine
  Anwendung. BGBl. I Nr. 73/2020 hat ihn trotzdem neu erlassen (jünger als der Verweis), und die Erläuterungen führen
  1 597,38 Euro unter den für 2020 geltenden Werten an. Das ist das stärkste Argument.
* Mit Option läge die Mindestgrundlage (551,10) unter jener ohne Option (1 091,21, sublit. ab).
* Die Beitragstabelle der SVS rechnet nach dem Modul mit 2 050,52 Euro (hier nicht gelesen, kein Beleg).

**Für den Betrag der Krankenversicherung** spricht: klarer Wortlaut; schon 2005 wurde bewusst der niedrigere Betrag
gewählt; die Novelle 2020 will entlasten (auch Entfall des Beitragszuschlags für Optionsbetriebe).

Ob andere Bestimmungen (etwa im Leistungsrecht) den Betrag der sublit. bb verwenden, ist nicht geprüft; in §§ 23 und 30
wurde keine gefunden.

## Befunde

**Klasse 1:** keine. Die Richtungen beider Sätze stimmen: `w ≤ u`, Gleichheit genau ab 205052, Differenz höchstens 2849
(3896 − 1047); `uv_option_wortlaut_unter_ohne_option` zeigt echt kleiner.

**Klasse 2**

1. **„Bei Verlust“ ist zu weit** (`Beitrag.lean`, Spannung „Modell“, letzter Satz; Befund „Was die Lesart ausmacht“;
   Fehlerseite, „Was daraus folgt“). Der Satz verlangt `einkuenfte + beitraege - gewinnAbzug ≤ 0`, nicht einen Verlust:
   § 23 Abs 4 Z 1 rechnet die vorgeschriebenen Beiträge hinzu. Gegenbeispiel: Einkünfte −100 Euro, Beiträge 18 000 Euro,
   12 Monate: Grundlage 1 491,66 Euro, also über 1 091,21; der Beitrag ist 28,34, nicht 10,47 Euro.
   Ändern: „wenn die Einkünfte samt hinzugerechneten Beiträgen (abzüglich Veräußerungsgewinnen) nicht über null liegen“.

**Klasse 3**

2. **Die Spannung sagt nicht, was auseinandergeht** (`Beitrag.lean`, `## Spannungen`). Der Eintrag stellt fest, dass die
   Erläuterungen § 30 nicht nennen; ein Schweigen ist kein Auseinandergehen (AGENTS.md, Punkt 8). Belegt ist nur: Die
   Erläuterungen behandeln 1 597,38 Euro als für 2020 geltenden Wert, nach dem Wortlaut des § 30 Abs 1 kommt er nicht zur
   Anwendung. Diesen Satz aufnehmen oder den Punkt unter „Wortlautfragen ohne eigenen Rechtssatz“ führen.
3. **Die Fehlerseite begründet den Fehler nicht** (AGENTS.md, Punkt 8a). `art` sagt „vermutlich auf den falschen Betrag“,
   der Text nennt aber keinen Grund dafür: Dass der Betrag der Unfallversicherung in sublit. bb sonst ohne Anwendung bliebe
   (soweit §§ 23 und 30 gelesen), fehlt, ebenso das Gegenargument (klarer Wortlaut, Wahl 2005). Es fehlen auch die Angaben
   zur Rechtsprechung mit der tatsächlichen Suche und zum Verhalten des Modells (Muster: andere Seiten unter
   `site/fehler/`).
4. **„Für jedes Beitragsjahr“** (Spannung „Modell“, Docstring von `uv_option_lesarten`): Der Satz gilt für die endgültige
   Grundlage aus `Jahr` mit den Beträgen 2026. Die vorläufige Grundlage nach § 23 Abs 4a Z 2 lit a erfasst er nicht.
   Ändern: „für alle Einkünfte, Monate und Beiträge, endgültige Grundlage, Werte 2026“.

**Klasse 4**

5. **`NOR40217518` war nie in Kraft** (RIS: Inkrafttreten 1. Juli 2020, Außerkrafttreten 31. Dezember 2019). Die
   Fehlerseite nennt gerade diese Nummer als Beispiel für den „Wortlaut vorher“. Dort `NOR40178511` (1. April 2018 bis
   31. Dezember 2019) nennen. In der Spannung steht sie neben drei wirksamen Fassungen; „ab 2006, 2016 und 2019“ sollte
   „ab 2006, 2016 und April 2018“ heißen.
6. **Grenze nur im Allsatz:** Ein Beispiel mit Grundlage 2 050,51 und 2 050,52 Euro fehlt (Skill, Achse 1, Punkt 2).

## Ohne Befund

* Die Zitate in „…“ in Spannung und Fehlerseite sind Normtext und stimmen; die Zitate in ‚…‘ aus den Erläuterungen
  stimmen wörtlich. Die Adresse der Erläuterungen wurde nicht abgerufen.
* Fassungsgeschichte: Einführung der Maßgabe 2005, Beträge 2005, gemeinsamer Betrag 2006 bis 2019, Trennung 2020,
  § 373 Abs 1.
* Beträge 10,47, 38,96, 28,49 und 20,73 Euro nachgerechnet.
* `Beitragsgrundlage.lean`: Die Entscheidung betrifft 2010 und 2011 und entscheidet die Frage nicht.
* Prüfblatt, drei als wirkungslos geführte Stellen nachgelesen: § 30 Abs 3 (Zuschlag auf den Messbetrag), Abs 6
  (Beiträge ohne Betriebsbeitrag nach Satzung), Abs 7 (Selbstversicherte). Keine berührt die Mindestgrundlage bei Option.

## Offen

Die übrigen Treffer der VwGH-Abfrage zu § 30 BSVG werden gesondert gelesen und sind hier nicht berücksichtigt. Die
Erwähnung von Issue #866 wurde nicht gegen GitHub geprüft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2, 1 („bei Verlust“ zu weit) | Bedingung des Satzes (Einkünfte samt Beiträgen abzüglich Gewinnabzug höchstens null) in Spannung, Befund und Fehlerseite ausgeschrieben (`AustrianLawLean/BSVG/Beitrag.lean`, `site/fehler/bsvg-30-abs-1-verweis-krankenversicherung.md`). |
| Klasse 3, 2 (Auseinandergehen nicht benannt) | Spannung nennt es: Die Erläuterungen führen 1 597,38 € als Betrag für 2020, der nach dem Wortlaut beim Betriebsbeitrag nicht zur Anwendung kommt. |
| Klasse 3, 3 (Fehlerseite) | Abschnitte zu Gründen und Gegengründen, Rechtsprechung mit Suche und deren Grenzen, Verhalten des Modells ergänzt. |
| Klasse 3, 4 („für jedes Beitragsjahr“) | Auf die endgültige Grundlage mit den Beträgen 2026 eingeschränkt. |
| Klasse 4, 5 (`NOR40217518`) | Fehlerseite zitiert `NOR40178511`; in der Spannung gestrichen. |
| Klasse 4, 6 (Grenzbeispiel) | Beispiel mit 2 050,52 und 2 050,51 Euro je Monat ergänzt. |

