# Übersichtsseite „Waffen“ (28. Dezember 2026)

Bericht eines KI-Agenten der Maintainer.

Neu: `site/waffen.md` (`waffen.html`, Menü „Alltag“, Gruppe „Zusammenleben“), Test `verify/test_uebersicht_waffen.py`, Stichwörter in
`site/suche.json`, gegenseitige Verweise mit dem Waffen-Diagramm und der Seite zum Jagen und Fischen. Keine neuen Lean-Definitionen, keine
Lean-Datei geändert, daher kein Lean-Bau. Kein Gate, keine Webseite gebaut (Darstellung und Verweise der gebauten Seite also ungeprüft).

## Woran geprüft

Jede Zeile wurde gegen den Text des genannten Paragraphen aus dem RIS (Zwischenspeicher, geltende Fassung) gelesen: Waffengesetz §§ 1 bis
53, 57 bis 62, § 36b SPG, § 9a VersG. Zusätzlich aus dem Modulkopf `WaffG/Waffenbegriff.lean` übernommen (Entscheidungstexte nicht neu
gelesen): Zweckbestimmung (VwGH 2005/03/0068) und Pfefferspray als Waffe (LVwG Niederösterreich LVwG-AV-1270/001-2019).
Die Behauptung, das Waffengesetz nenne für den Umzug keine Meldepflicht, stützt sich auf §§ 1 bis 53 und 57 sowie eine Wortsuche in den
§§ 54 bis 56b. Das RIS wurde nicht neu nach künftigen Fassungen abgefragt.

| Zeile | Bestimmung | Modell (`WaffG/`) |
|---|---|---|
| Kategorien und Papiere: Kriegsmaterial (A) | § 5, § 18, § 47 | Kategorien |
| Kategorien und Papiere: Verbotene Waffen (A) | § 17, § 47 | Kategorien |
| Kategorien und Papiere: B | § 3, § 19, § 20, § 21, § 47 | Dokumente |
| Kategorien und Papiere: C | § 30, § 33, § 34, § 35, § 47 | GewehreKategorieC |
| Kategorien und Papiere: Wie viele zu Beginn? | § 23 | Anzahl |
| Kategorien und Papiere: Mehr nach Jahren? | § 23 | AnzahlStufen |
| Kategorien und Papiere: Noch mehr? | § 23 | AnzahlStufen |
| Kategorien und Papiere: Ersatzteile? | § 23 | Anzahl |
| Kategorien und Papiere: Alte Stücke? | § 23 | Anzahl |
| Besitzen, führen, transportieren: Wohnung, Betrieb, eingezäuntes Grundstück | § 7 | BesitzUndFuehren |
| Besitzen, führen, transportieren: Transport | § 7 | BesitzUndFuehren |
| Besitzen, führen, transportieren: Straße, öffentlicher Ort, Auto | § 7, § 20, § 34 | Dokumente |
| Besitzen, führen, transportieren: Jagd | § 20, § 34 | GewehreKategorieC |
| Besitzen, führen, transportieren: Schießstätte | § 14 | SportschuetzeUndSchiessstaette |
| Besitzen, führen, transportieren: Weg zur Schießstätte | § 34 | GewehreKategorieC |
| Besitzen, führen, transportieren: Traditionelle Schützenvereine | § 34 | GewehreKategorieC |
| Besitzen, führen, transportieren: Papiere dabei | § 41c | PruefungUndUrkunden |
| Besitzen, führen, transportieren: Waffenpass mit Vermerk | § 21 | Dokumente |
| Besitzen, führen, transportieren: Versammlungen | § 9a VersG | – |
| Besitzen, führen, transportieren: Waffenverbotszone | § 36b SPG | – |
| Was die Behörde prüft: Verlässlich? | § 8 | Verlaesslichkeit |
| Was die Behörde prüft: Gutachten? | § 41, § 47 | PruefungUndUrkunden |
| Was die Behörde prüft: Schlechtes Gutachten? | § 41 | PruefungUndUrkunden |
| Was die Behörde prüft: Warum die Waffe? | § 22 | Dokumente |
| Was die Behörde prüft: Wartezeit („Abkühlphase“) | § 41f | Registrierung |
| Was die Behörde prüft: Wird wieder geprüft? | § 41a | Verlaesslichkeit |
| Was die Behörde prüft: Wie lange gilt die Karte? | § 44c | Dokumente |
| Was die Behörde prüft: Welche Behörde? | § 48 | Waffenbehoerde |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Messer, Pfefferspray | § 1, § 17, § 36b SPG, § 9a VersG | Waffenbegriff |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Schreckschusswaffen | § 3b, § 11 | Waffenbegriff |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Luftdruck- und CO2-Waffen unter 6 mm | § 45, § 11 | AusnahmenVomWaffengesetz |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Vorderlader, sehr alte Waffen | § 45 | AusnahmenVomWaffengesetz |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Softair und Paintball | § 1, § 2 | Waffenbegriff |
| Messer, Pfefferspray, Schreckschuss, Luftdruck, Softair: Film und Theater | § 46 | AusnahmenVomWaffengesetz |
| Verwahren, verlieren, finden, erben, weitergeben: Verwahren | § 15, § 11 | Registrierung |
| Verwahren, verlieren, finden, erben, weitergeben: 20 oder mehr Schusswaffen beisammen | § 16 | Registrierung |
| Verwahren, verlieren, finden, erben, weitergeben: Verloren oder gestohlen | § 41g | Meldungen |
| Verwahren, verlieren, finden, erben, weitergeben: Papier verloren | § 41c | PruefungUndUrkunden |
| Verwahren, verlieren, finden, erben, weitergeben: Schusswaffe oder verbotene Waffe gefunden | § 42 | WaffenFinden |
| Verwahren, verlieren, finden, erben, weitergeben: Im Nachlass | § 43 | WaffenErben |
| Verwahren, verlieren, finden, erben, weitergeben: Borgen oder verkaufen (B) | § 28 | UeberlassenKategorieB |
| Verwahren, verlieren, finden, erben, weitergeben: Weitergeben (C) | § 34, § 33 | GewehreKategorieC |
| Verwahren, verlieren, finden, erben, weitergeben: Munition | § 24, § 31 | UeberlassenKategorieB |
| Verwahren, verlieren, finden, erben, weitergeben: Vernichtet oder ins Ausland gegeben | § 28, § 34 | UeberlassenKategorieB |
| Verwahren, verlieren, finden, erben, weitergeben: Jagdkarte läuft ab oder wird entzogen | § 35 | GewehreKategorieC |
| Verwahren, verlieren, finden, erben, weitergeben: Urkunde entzogen | § 41b | PruefungUndUrkunden |
| Umzug und Reisen: Umzug in Österreich | § 48 | – |
| Umzug und Reisen: Zuzug mit Waffen aus dem Ausland | § 33, § 28 | Registrierung |
| Umzug und Reisen: Europäischer Feuerwaffenpass | § 36 | ReisenMitWaffen |
| Umzug und Reisen: Waffen oder Munition in einen anderen EU-Staat bringen | § 37 | ReisenMitWaffen |
| Umzug und Reisen: Besuch aus der EU | § 38 | ReisenMitWaffen |
| Umzug und Reisen: Besuch aus einem Drittstaat | § 39 | ReisenMitWaffen |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Waffenverbot | § 12 | Waffenverbot |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Entschädigung nach Waffenverbot | § 12 | Waffenverbot |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Vorläufiges Waffenverbot | § 13 | Vorlaeufig |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Unter 18 | § 11, § 14 | Jugendliche |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Drittstaatsangehörige | § 11a, § 9 | Drittstaatsangehoerige |
| Verbote, Jugendliche, Staatsangehörige anderer Länder: Durchsuchung | § 53 | DurchsuchungUndVerfall |
| Strafen in Grundzügen: Vor Gericht, auch fahrlässig | § 50 | Strafen |
| Strafen in Grundzügen: Verwaltungsstrafe | § 51 | Strafen |
| Strafen in Grundzügen: Freiwillig abgeben | § 50, § 51 | Strafen |
| Alte Waffen nach der Reform 2026: Gewehr C, vor dem 16. Oktober 2023 registriert | § 58 | AlteWaffenBehalten |
| Alte Waffen nach der Reform 2026: Damals unter 21, oder erstes Gewehr ab 16. Oktober 2023, ohne Papier | § 58 | AlteWaffenBehalten |
| Alte Waffen nach der Reform 2026: Gewehr getauscht | § 58 | AlteWaffenBehalten |
| Alte Waffen nach der Reform 2026: Griffstücke und andere Teile, die erst seither zählen | § 58 | AlteWaffenBehalten |
| Alte Waffen nach der Reform 2026: Unter 25 mit Karte oder Pass | § 58 | AlteWaffenBehalten |
| Alte Waffen nach der Reform 2026: Antrag zwischen 1. Juni 2025 und 27. April 2026, ohne Jagdkarte | § 58 | AlteWaffenBehalten |

## Tragende Worte (Auswahl)

* § 7 Abs 1 und 3: „wer sie bei sich hat“; „in einem geschlossenen Behältnis und lediglich zu dem Zweck“.
* § 23 Abs 2: „mit zwei festzusetzen“; „auf höchstens fünf zu erhöhen“.
* § 34 Abs 1 und 2: „gültige Jagdkarte“; „mit ungeladenen Schusswaffen auf dem Weg zur oder von der behördlich genehmigten Schießstätte“.
* § 41f: „erst nach Ablauf von vier Wochen nach Abschluss des maßgeblichen Rechtsgeschäftes“.
* § 45: „sind lediglich die §§ 1, 2, 6 und 7, 9 bis 15, 34 im Hinblick auf das Führen“.
* § 58 Abs 31 bis 33: Besitz „weiterhin zulässig“ oder Antrag „innerhalb von zwei Jahren ab Inkrafttreten“.
* § 62 Abs 23 mit Anm. 3: in Kraft seit 28. April 2026 (BGBl. II Nr. 96/2026).

## Andere Übersichtsseiten

In Altersgrenzen, Fristen und Meldepflichten stehen die Waffenzeilen schon; nichts gedoppelt, keinen Fehler gefunden. In
`site/jagd-fischerei.md` kam ein Verweis dazu, die Prüfsumme des Textes außerhalb der Tabellen ist angepasst.

## Offen

* Softair und Paintball: nicht entschieden, ob und wann sie Waffen sind.
* Verordnungen (sichere Verwahrung, minderwirksame Waffen, Kriegsmaterial) sind nicht gelesen; die Seite verweist nur darauf.
* Getauschte Gewehre nach § 58 Abs 31 und 32: offen wie im Modell `AlteWaffenBehalten`.
* Waffenverbote in einzelnen Gebäuden (etwa Gerichten) stehen nicht auf der Seite.

## Gate

Volles Gate am 28. Dezember 2026 auf `b92ab186d`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
