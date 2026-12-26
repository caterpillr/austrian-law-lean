# Semantisches Review vom 26. Dezember 2026: FSVG, Pensionsfonds der Ziviltechniker und Übergangsrecht

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/FSVG/Pensionsfonds.lean`, `AustrianLawLean/FSVG/Einbeziehung.lean`, `AustrianLawLean/Fragen/FSVGPensionsfonds.lean`,
die Kopfänderungen in `FSVG/Beitrag.lean` und `FSVG/Pflichtversicherung.lean` und das Prüfblatt.

## Prüfumfang

* Zuerst Gesetzestexte, Signaturen, Fragentexte und die Grenztage gelesen und eigene Antworten notiert (die Liste der Grenztage im
  Prüfblatt nennt die Ergebnisse in denselben Zeilen, dort war die Prüfung nicht blind). Dann mit dem Modell verglichen.
* Die Grenztage stimmen. Von den Fragen weichen ab: Wartezeit mit 45 (1.1), Anmeldung am 17. August 2026 (2.1). Die Frage zu den
  Prämien hat eine schiefe Lage (1.2, 2.2). Die Wartezeit-Frage mit 55 gilt nur mit Vorbehalt (1.3).
* Die wörtlichen Zitate in den beiden Modulköpfen stehen in den Gesetzestexten.
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Zusätzlich im RIS gelesen: FSVG §§ 1a, 3, § 17 zu 1979 und 1981, GSVG §§ 18, 120. Abfragen wiederholt: `FSVG §20d` (VwGH) und
  `FSVG §17` (Justiz), je 0 Treffer.
* Aus dem Prüfblatt nachgelesen: §§ 1a (bestätigt), 3 (nicht bestätigt, siehe 2.1), 5a (bestätigt), 20a (nicht bestätigt, siehe 4.2).

**Funde: Klasse 1: 3, Klasse 2: 8, Klasse 3: 5, Klasse 4: 3.**

## Klasse 1: Falsches Ergebnis

**1.1 Berufsunfähigkeit vor 50: erfüllte GSVG-Voraussetzungen ergeben `offen` statt `ja`**
`FSVG.Pensionsfonds.bu`, `bu_wartezeit_grenze`, `Fragen.FSVGPensionsfonds.frage_wartezeit_vor_50`, Befund „Wartezeit bei Berufsunfähigkeit“.
§ 20d Z 2 lit b: Die Leistung kann beansprucht werden, „wenn die Anspruchsvoraussetzungen für eine Erwerbsunfähigkeitspension nach dem
GSVG erfüllt sind“; der „wobei“-Satz ändert nur die Wartezeit beim Eintritt nach dem 50. Geburtstag. Vor 50 ist der Hauptsatz allein
anzuwenden, der Text schweigt nicht. `bu true .ja 599 200` ergibt `.offen`.
Die Antwort auf „Gilt die Wartezeit von 96 Monaten auch mit 45?“ ist: Nein, die Zahl steht nur für den Eintritt nach 50; davor gilt die
Wartezeit des GSVG (§ 120 Abs 3 Z 1 lit a: 60 Versicherungsmonate, samt Rahmenzeit).
*Vorschlag:* Unter 600 Monaten `gsvg` zurückgeben. Im Docstring festhalten, was `gsvg` enthält: unter 50 alle Voraussetzungen samt
Wartezeit, ab 50 alle außer der Wartezeit. Satz, Frage, Befund anpassen.

**1.2 Kündigungsrecht: Kranken- und Unfallversicherung in einem `Bool` verschmolzen**
`FSVG.Einbeziehung.Vertragslage`, `kuendigungsrecht`.
§ 18 Abs 1: „in die Kranken- bzw. Unfallversicherung einbezogen … kranken- oder … unfallversichert“. Das „bzw.“ ordnet den Vertrag dem
Zweig zu. Gegenbeispiel: Eine Ärztin wird nach § 2 Abs 2 nur unfall- (und pensions-)versichert und hat eine private Krankenversicherung.
Mit `einbezogenKvUv := true`, `vertragKvOderUvMitArbeitsunfall := true` ergibt `kuendigungsrecht` `true`; die Krankenversicherung ist aber
nicht nach § 18 kündbar.
*Vorschlag:* Vier Felder (`einbezogenKv`, `einbezogenUv`, `vertragKv`, `vertragUvMitArbeitsunfall`), Ergebnis
`(einbezogenKv && vertragKv) || (einbezogenUv && vertragUv…)`, oder je Vertrag eine Art; dazu Sätze für beide Richtungen.

**1.3 Berufsunfähigkeit ab 50: `.nein` auch dort, wo das GSVG keine Wartezeit verlangt**
`FSVG.Pensionsfonds.bu`, `frage_wartezeit`.
GSVG § 120 Abs 2: Die Wartezeit entfällt u. a., wenn die Erwerbsunfähigkeit Folge eines Arbeitsunfalls oder einer Berufskrankheit ist. Ob
die 96 Monate des § 20d diesen Entfall verdrängen, sagt der Text nicht. `bu true .ja 660 90` ergibt trotzdem `.nein`.
*Vorschlag:* Eingabe `wartezeitEntfaellt : Wertung` (GSVG § 120 Abs 2); bei weniger als 96 Monaten `.nein` nur, wenn sie `.nein` ist, sonst
`.offen` (Lesart, im Kopf unter Wortlautfragen). In der Frage den Vorbehalt nennen.

## Klasse 2: Irreführende Aussage oder nicht ausgewiesene Lesart

**2.1 § 17 wird ohne Hinweis auf jeden Neuzugang angewandt**
`anmeldeEnde`, `anmeldungRechtzeitig`, `frage_anmeldung`, `frage_kuendigung` (ähnlich § 18), Kopf.
§ 17 steht unter „Übergangsbestimmungen“, heißt „Erstmalige Meldungen“, und Abs 2 verlangt die Verzeichnisse aller Mitglieder „nach dem
Stande zum Zeitpunkt der Einbeziehung“, also eine einmalige Einbeziehung einer Gruppe. Für die Person, die 2026 einzeln pflichtversichert
wird, liegt die Meldepflicht nach § 3 Abs 1 FSVG bei GSVG § 18 Abs 1 nahe („binnen einem Monat“). Dann wäre eine Anmeldung am 17. August
2026 nach einem Eintritt am 15. Februar verspätet, nicht „offen“. Dazu passt, dass die Fristfunktionen erst ab 2000 antworten, also nie für
die Einbeziehung von 1979.
*Vorschlag:* Die Lesart im Kopf und in der Frage nennen (einmalige Einbeziehung gegen laufenden Neuzugang), Verhältnis zu GSVG § 18 als
Wortlautfrage führen; die Frage auf eine Einbeziehung der Gruppe umformulieren oder GSVG § 18 nennen. Prüfblatt: § 3 ist nicht
„ohne Wirkung“.

**2.2 Prämien-Frage nennt die falsche Versicherung, Ergebnis ohne Bedingung**
`frage_praemien`, `praemienErstattung`, `praemien_nie_erstattet`.
Die Frage spricht von der „Kranken- und Unfallversicherung der Selbständigen“. § 18 gilt nur bei Einbeziehung nach dem FSVG (nicht nach dem
GSVG), und § 2 begründet heute keine Krankenversicherung. Außerdem sagt Satz 2 nur etwas über den nach Abs 1 gekündigten Vertrag;
`praemienErstattung` liefert für jede Lage 0 (auch ohne Kündigungsrecht oder bei Kündigung nach Ablauf der sechs Monate).
*Vorschlag:* Frage auf „nach dem FSVG in die Unfallversicherung einbezogen“ und „Kündigung nach § 18“ stellen; Ergebnis `Option Nat` mit
`none`, wenn nicht nach § 18 gekündigt wurde.

**2.3 `mindestpension`: notwendige Bedingung als hinreichende**
§ 20d Z 1 lit f: „nur dann gebührt, wenn die Berufsbefugnis … aufrecht ist, und zwar unter Anrechnung“. `mindestpension (some 90000) true`
ergibt `some 90000`, ohne Berufsunfähigkeitsanspruch (`bu`) und ohne die Anrechnung; der Docstring nennt die fehlende Anrechnung, das
Ergebnis liest sich aber als gebührender Betrag.
*Vorschlag:* Eingabe für den Anspruch (`bu`-Ergebnis) oder die Annahme im Docstring nennen und den Wert als „Ausgangsbetrag vor Anrechnung,
höchstens“ bezeichnen (Name etwa `mindestpensionVorAnrechnung`).

**2.4 § 33 Abs 5: Stichtag am arbeitsfreien Tag still nicht verschoben**
`antragVorlaeufigRechtzeitig`. Stichtage sind Monatserste und oft arbeitsfrei (1. Juni 2014 ist ein Sonntag). Die Funktion gibt für den
2. Juni 2014 `some false`, ohne die Verschiebung als Lesart zu nennen (AGENTS.md, „Höchstfristen“). Die Bemerkung zum 31. Dezember deckt
nur das Jahresende.
*Vorschlag:* Für einen Stichtag an einem freien Tag zwischen rechnerischem und verschobenem Ende `offen`, oder die Lesart mit Gegenlesart
ausweisen.

**2.5 Befund „nie rückwirkend“ ist nicht bewiesen**
`Pensionsfonds`, Befund „Späterer Feststellungsbescheid (`beginn_nie_vor_februar_2014`)“. Der Satz zeigt nur `beginn ≥ 1. 2. 2014`, nicht
den folgenden Monatsersten und nicht, dass der Beginn nach dem Bescheidtag liegt.
*Vorschlag:* Satz `bescheidSpaeter → leistungsbeginn < t → lt t (beginn true t)` ergänzen oder den Befund auf das Bewiesene kürzen.

**2.6 Befund zur Witwenpension nennt den falschen Satz**
Befund „Der Hundertsatz ist einheitlich 60 (`hinterbliebene_hoechstens_bemessung`)“. Der Satz beweist nur `witwenpension b ≤ b`.
*Vorschlag:* Auf `witwenpension_beispiel` verweisen oder `witwenpension b = b * 60 / 100` als ausgewiesenen Entfaltungssatz führen.

**2.7 `anpassungAb2015` behauptet im Docstring mehr**
„Ist am Anpassungstag schon eine Anpassung vorzunehmen?“: `true` für jeden Tag ab 2015, etwa den 15. März 2015. Abs 8 sperrt nur die
Anpassung davor.
*Vorschlag:* Docstring „Ist eine Anpassung an diesem Tag nach Abs 8 nicht mehr gesperrt?“, Name etwa `anpassungNichtGesperrt`.

**2.8 § 4 Abs 1: „nur, wenn“ ergibt `.ja`**
`kvPensionist`. Der Text nennt Z 1 und Z 2 als notwendige Bedingungen („unterliegen … nur“). Dass bei ihrer Erfüllung die Pflicht besteht,
folgt aus den Regeln des GSVG über Pensionisten (samt deren Voraussetzungen), die weder gelesen noch als Eingabe geführt sind.
*Vorschlag:* Eingabe `gsvgVoraussetzungen : Wertung` oder die Annahme im Docstring und Kopf nennen.

## Klasse 3: Lücken

**3.1 `pvMitUebergang` kennt die Befreiung nach § 25 Abs 3 nicht.** Wer als Hinterbliebene nach § 25 Abs 3 befreit wurde, erhält
`.pflichtversichert`. `befreiung25` ist nicht angeschlossen, und der neue Text in `Pflichtversicherung` nennt nur § 33 Abs 4 und § 27 Abs 3.
*Vorschlag:* Eingabe `befreit25 : Bool` ergänzen oder die Lücke unter „Nicht modelliert“ nennen.

**3.2 Vor den Stichtagen und Eintritten.** `kvPensionist` gibt mit `versichert1996 := true` für jeden Tag `some .ja`, auch für 1990 (§ 25
gilt seit 1. August 1996). `kuendigungRechtzeitig` gibt für eine Kündigung vor dem Eintritt `.ja` (der Text: „innerhalb von sechs Monaten
nach dem Eintritt“). *Vorschlag:* Vor dem 1. August 1996 `none`; Kündigung vor dem Eintritt `.offen`.

**3.3 `@key` deckt mehr, als modelliert ist.** `p20d/z1` steht nur an `mindestpension` (lit f von a bis g); `p20e/t1` deckt auch Satz 1
(Anspruch der Hinterbliebenen, Waisen), der nicht modelliert ist. *Vorschlag:* feinere Schlüssel, `@nicht-modelliert` für den Rest.

**3.4 `kuendigungsrecht` und `nachweisPflicht` haben weder Satz noch Beispiel.** `nachweisPflicht` ist die Identität und damit kein Modell.
*Vorschlag:* Beispiele für beide Ausgänge (mit 1.2); `nachweisPflicht` streichen und Satz 3 als `@nicht-modelliert` führen.

**3.5 § 33 Abs 3 letzter Satz** (Anwendung der §§ 119, 119a Abs 2 GSVG) ist weder modelliert noch unter „Nicht modelliert“ genannt, obwohl
`@key p33/abs3` den ganzen Absatz deckt.

## Klasse 4: Prosa

**4.1** Kopf von `Einbeziehung`: „§ 17 Abs 1 lautet seit 1980 gleich“; `NOR40259172` mit demselben Wortlaut gilt schon zum 1. März 1979.

**4.2** Prüfblatt: § 20a ist nicht „ohne Wirkung: abgelaufen 1981“. Die Antragsfrist ist abgelaufen, Abs 3 und 4 (Höherversicherung,
Verlust von Versicherungszeiten) wirken auf heutige Pensionen. Als „nicht modelliert“ führen.

**4.3** `antrag_vorlaeufig_grenzen` hat beim Stichtag 1. Juni 2015 nur den 1. Juni und den 1. Juli, nicht den ersten verspäteten Tag
(2. Juni).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `Pensionsfonds.bu`: unter 600 Monaten Alter entscheiden die GSVG-Voraussetzungen; Sätze, Befund, Frage angepasst. |
| 1.2 | `Einbeziehung.Vertragslage` je Zweig und Vertrag, `kuendigungsrecht` mit `Zweig`, Satz `kuendigungsrecht_nur_uv` (Lesart genannt). |
| 1.3 | `bu` mit Eingabe `entfaellt` (§ 120 Abs 2 GSVG), Voreinstellung offen; als Lesart genannt. |
| 2.1 | Spannungen: Stellung der §§ 17 und 18 im Übergangsrecht als offene Wortlautfrage; Frage als Annahme gestellt. |
| 2.2 | Frage nennt das FSVG; `praemienErstattung` gibt ohne Kündigung nach § 18 `none`. |
| 2.3 | `mindestpensionVorAnrechnung` mit Eingabe `anspruch`. |
| 2.4 | `antragVorlaeufigRechtzeitig` gibt `Wertung`; bis vier Tage nach dem Stichtag offen. |
| 2.5, 2.6 | Befunde auf die bewiesenen Sätze gekürzt. |
| 2.7 | Docstring von `anpassungAb2015` berichtigt. |
| 2.8 | `kvPensionist` mit Eingabe `grundregel` (offen); Z 1 und 2 nur notwendig. |
| 3.1 | `pvMitUebergang` berücksichtigt die Befreiung nach § 25 Abs 3. |
| 3.2 | `kvPensionist` vor 1. August 1996 `none`; Erklärung vor dem Eintritt `offen`. |
| 3.3 | Tags auf lit f und Satz 2 eingeengt; `hinterbliebenenAnspruch` für Satz 1; übrige Buchstaben nicht modelliert. |
| 3.4 | Satz für `kuendigungsrecht`; `nachweisPflicht` entfernt, Satz 3 als nicht modelliert. |
| 3.5 | § 33 Abs 3 Satz 2 als nicht modelliert genannt. |
| 4.1 | Kopf berichtigt (ab 1979). |
| 4.2 | § 20a Abs 3 und 4 unter „Nicht modelliert“. |
| 4.3 | Beispiel für den 2. Juni 2015 ergänzt. |
