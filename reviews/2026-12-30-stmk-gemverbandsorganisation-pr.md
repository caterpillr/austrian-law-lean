# Semantische Prüfung: Steiermärkisches Gemeindeverbandsorganisationsgesetz (Gesetzesnummer 20000050)

Stand der Prüfung: 30. Dezember 2026. Geprüft: `AustrianLawLean/StmkGemVerbOG/Kosten.lean`, `…/Organe.lean`,
`AustrianLawLean/Fragen/StmkGemVerbOG.lean` gegen den Volltext und die gespeicherte Rechtsprechung. Ohne RIS-Zugriff und ohne Build.
Keine Rechtsauskunft.

Die Grenzwerte wurden vor dem Lesen des Modells aus dem Wortlaut bestimmt. Sie stimmen mit dem Modell überein: § 13 Abs 2
(2000/2001, 5000/5001, 10000/10001, 50000/50001), § 18 Abs 1 (20/21, 30/31), § 17 Abs 1 (9/10), § 8 Abs 3 (beide Grenzen inklusiv),
§ 13 in der geltenden Fassung ab 6. Dezember 2014. Offen blieb im Modell der Grenzwert ‚mehr als drei Monate‘ (B1).

## Klasse 1 (falsches Ergebnis)

Kein Fund.

## Klasse 2 (irreführend oder fehlende Voraussetzung)

**B1. `Kosten.lean`, `kostenBescheidDarf`: ‚mehr als drei Monate‘ wird nicht geprüft.** Die Eingaben `saeumigVorauszahlung` und
`verzugUeberhaupt` sind Bool und nennen die Schwelle im Namen nicht; kein Satz prüft genau drei Monate. Wer ‚ein Monat säumig‘ als
`true` übergibt, erhält `ja`. Abhilfe: Rückstand als Daten (Fälligkeit und Stichtag, `Datum.lt (faellig.plusMonate 3) stichtag`)
oder in Tagen bzw. Monaten eingeben; Sätze für genau drei Monate und den Tag danach.

**B2. `Kosten.lean`, `kostenBescheidDarf`, `kostenbescheid_kein_verzug`, `kostenbescheid_ohne_antrag`: feststehender Mangel ergibt
`offen`.** Alle Eingaben sind Tatsachen. Die Befugnis nach § 8 Abs 2 besteht nur gegenüber den dort genannten säumigen Gemeinden und
nur über Antrag. Ohne Rückstand meldet das Modell, die Vorschreibung sei vielleicht zulässig. AGENTS.md verlangt bei feststehend
fehlender Voraussetzung `nein` bzw. den Mangel. Abhilfe: `nein`, im Docstring auf ‚nicht nach § 8 Abs 2‘ begrenzt; auf § 23
(Streit zwischen Verband und Gemeinde, Bescheid der Landesregierung) als anderen Weg hinweisen.

**B3. `Kosten.lean`, `umlageObergrenze`, `kostenBescheidDarf`, `beitragZulaessig`, `beitragZulaessigAm`: die Voraussetzung des § 14
fehlt.** Bei Verbänden durch Gesetz gilt § 8 nur sinngemäß und nur, soweit das Materiengesetz nichts regelt. Das steht im Kopf, ist
aber weder Eingabe noch Ausgang. Abhilfe: Eingabe (Verbandsart und ‚Materiengesetz regelt‘), bei eigener Regelung `none`.

**B4. `Kosten.lean`, `anteilAmVermoegen`: § 9 gilt nur für Verbände durch Vereinbarung.** § 9 steht im 2. Abschnitt, § 14 verweist
nur auf § 8. Weder Kopf noch Docstring sagen das, und die Funktion rechnet für jeden Verband. VwGH 2009/07/0206, Rechtssatz 4, gibt
für Abfallwirtschaftsverbände durch Gesetz wieder, dass nur der 3. und 4. Abschnitt anzuwenden sind (§ 14 Abs 3 StAWG 2004).
Abhilfe: Eingabe `durchVereinbarung`, sonst `none`; im Kopf sagen.

**B5. `Kosten.lean` und `Organe.lean`, Schlussabsatz des Kopfs: die Aussage zur Rechtsprechung ist überholt.** ‚Normabfragen nicht
abgeschlossen … Keine Entscheidung‘ trifft nicht mehr zu. VwGH 23. 2. 2012, 2009/07/0206 (Rechtssatz 4) und 2009/07/0089
(Rechtssatz 1), zu Verbänden durch Gesetz: § 5 ist nicht anwendbar; § 13 Abs 4 lit c erlaubt Beiträge und Entgelte durch Beschluss
der Verbandsversammlung; § 8 gilt nach § 14 sinngemäß; Kostenersatzregeln müssen nicht in einer Satzung stehen.
2009/07/0089, Rechtssatz 2, betrifft eine Kostenvorschreibung nach § 8 Abs 2 (Aussage nur zum Feststellungsbescheid).
Abhilfe: Abschnitt `## Rechtsprechung` mit diesen Nummern, Gericht und ECLI; dazu sagen, was nicht durchsucht wurde (LVwG, BVwG,
Justiz und VfGH je Norm) und dass zu § 13 Abs 2, §§ 3, 4, 9, 17, 18 und 21a nichts gefunden wurde. Prüfblatt Tabelle 3 nachziehen.

**B6. `Organe.lean`, Kopf ‚Anwendungsbereich‘ und `vertreterZahlAm`: § 1 Satz 2 fehlt.** Die Organisationsbestimmungen des
3. Abschnitts gelten auch für Verbände, deren gesetzliche Regelung Bundessache ist. ‚§ 13 gilt nur für Verbände durch Gesetz‘ lässt
das weg; das Prüfblatt führt § 1 als ohne Wirkung. Abhilfe: im Kopf und im Docstring sagen, dass `durchGesetz` auch diese Verbände
umfasst (oder Parameter umbenennen).

**B7. `Kosten.lean`: § 15 Abs 2 bis 4 wird nirgends genannt.** Für Standesamts- und Staatsbürgerschaftsverbände gelten eigene
Kostenregeln (Aufteilung nach Einwohnerzahl, durch Verordnung nach Eintragungen). Die Kostenfunktionen rechnen ohne Vorbehalt; das
Prüfblatt behauptet ‚nicht modelliert (Kopf)‘. Abhilfe: Abschnitt `## Nicht modelliert` in beiden Köpfen mit § 15 Abs 2 bis 4 (und
§ 4 Abs 3, § 9 Abs 1, die laut Prüfblatt im Kopf stehen).

**B8. `Kosten.lean`, `beitragZulaessig`; `Fragen`, `frage_stmk_beitrag`: ‚zulässig‘ und die Lesart als Gesetz.** Geprüft wird nur
der Betragsrahmen, nicht Verordnung, Benützung oder § 14. Die Antwort sagt ‚Gemeint ist die Summe aller Beiträge‘ als feststehend,
der Modulkopf nennt das eine Lesart. Abhilfe: `beitragImRahmen`; Antwort: ‚Das Modell vergleicht die Summe aller Beiträge (Lesart)‘
und Verband durch Vereinbarung voraussetzen.

**B9. `Organe.lean`, `vorstandMindestMitglieder`: Untergrenze und genaue Zahl im selben `Nat`; keine Bedingung, dass es einen
Vorstand gibt.** Über 20 Vertretern ist die Zahl genau (6 bzw. 10), bis 20 eine Untergrenze (4). Am Ergebnis ist das nicht zu
erkennen. Auch für Verbände mit übertragenen Aufgaben (kein Vorstand) kommt 4. Abhilfe: Funktion
`vorstandZahlZulaessig (vertreter mitglieder : Nat) : Bool` (`≥ 4`, `= 6`, `= 10`) mit Sätzen an 20/21 und 30/31, und im Docstring
`vorstandVorgesehen ≠ .nein` als Voraussetzung nennen.

## Klasse 3 (klein)

1. `Kosten.lean`, `kostenBescheidDarf`: Bei Verbänden ohne Verbandsvorstand (§ 15 Abs 1, § 17 Abs 1) sagt der Text nicht, wer den
   Antrag stellt. Als Wortlautfrage in den Kopf.
2. `Organe.lean`, `ausscheiden_nie_nein`: Docstring mit doppelter Verneinung (‚keine Verweigerung wird … nicht abgeleitet‘) sagt das
   Gegenteil. Besser: ‚Aus dem Text wird keine Verweigerungsbefugnis abgeleitet.‘ Die Parameter `zweck` und `selbst` besser
   `zweckUngefaehrdet`, `selbstBesorgbar`.
3. `Organe.lean`, `gemischt_ein_teil_fehlt_offen`: ‚nicht festgestellt (`nein`)‘; `.nein` heißt festgestellt nicht erfüllt.
4. `Fragen`, `frage_stmk_vertreter`: Auf ‚Wie viele‘ antwortet der Text mit ‚Ja‘. ‚Ja,‘ streichen.
5. `Fragen`, `frage_stmk_aufwandsersatz`: Der 1. Juni 2027 ist ein Dienstag, die Verschiebung ist im Beispiel ohne Bedeutung. Sagen.
6. `Organe.lean`, `aufwandsersatzFristRechnerisch`: AGENTS.md verlangt Fristenden über `Grundlagen/Fristende.lean`, hier steht
   `plusMonate`. Umstellen oder im Kopf begründen.
7. `Organe.lean`, Kopf: `vorstandVorgesehen` gilt laut Kopf ab 1. November 1997, stützt sich aber auf § 15 in der Fassung ab 2013;
   die frühere Fassung ist nicht gelesen. § 15 (`LST40000661`) und § 7 (`LST40017816`) fehlen in der Fassungszeile. § 26 (bestehende
   Sozialhilfe- und Abfallverbände passen Organe erst bis 1. Juli 1998 an) als Vorbehalt nennen.
8. `Kosten.lean`, `anteilAmVermoegen`: Nicht aufgehende Anteile ergeben `none`, obwohl der Anteil rechtlich bestimmt ist; `Rat`
   würde ihn ohne Rundung liefern. Dass beim Ausscheiden ebenso die Verbindlichkeiten abgezogen werden, ist eine Lesart von
   ‚dies gilt auch‘ und gehört als solche in den Kopf.
9. Beide Köpfe: `## Befunde` und `## Nicht modelliert` fehlen (AGENTS.md, Mindestumfang).
10. Prüfblatt: § 14 (Bedingung für jede Anwendung von § 8 auf Gesetzesverbände, B3) und § 1 (B6) sind nicht ‚ohne Wirkung‘; § 7
    Abs 2 enthält mit ‚mindestens einen Vertreter‘ eine Zahl, die nur in Prosa vorkommt.

## Ohne Beanstandung

`vertreterZahl` und `vertreterZahlAm` (Grenzen, Stichtag), `verordnungErteilbar` (lit a und lit b, gemischte Aufgaben, kein `nein`),
`ausscheidenNichtVerweigerbar`, `vorstandVorgesehen` (9/10, übertragener Wirkungsbereich, § 15 Abs 1). Die Sätze sind überwiegend
Werte an Beispielen; keiner wird als Befund ausgegeben.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| B1, B2 | `kostenBescheidDarf` rechnet die drei Monate ab der Fälligkeit; ohne Antrag oder Rückstand `nein` (nur für § 8 Abs 2, § 23 im Kopf). |
| B3, B4 | Neuer Typ `Verband` mit `par8Gilt` (§ 14); § 8 und § 9 geben außerhalb ihres Bereichs `none`. |
| B5 bis B7 | Rechtsprechung (VwGH 2009/07/0089 und 2009/07/0206), § 1 Satz 2 und „Nicht modelliert“ (§ 15 Abs 2 bis 4) ergänzt. |
| B8, B9 | `beitragImRahmen` statt `beitragZulaessig`; `vorstandZahlZulaessig` statt der Mindestzahl. |
| Klasse 3 | Docstrings und Fragen berichtigt. Unverändert: nicht aufgehende Anteile bleiben `none` (keine Rundungsregel); die Monatsfrist rechnet weiter mit dem Datum-Modul. |

## Nachprüfung der Korrekturen

Ein weiterer unabhängiger Durchgang über die Korrekturen fand nur Lücken in Voraussetzungen, Docstrings und Übersichtstexten (ein Fall in Tirol: die Sportkletter-Funktionen setzen nun ausdrücklich eine befugnispflichtige Tätigkeit voraus). Sie sind nachgezogen.
