Inoffiziell, keine Rechtsauskunft.

# Review vor dem PR: OFG-Vertiefung (§§ 1, 11, 12a, 13a, 13c, 14 bis 14d und 15 OFG, 25. 12. 2026)

Gegenstand: `OFG/Tatbestaende.lean`, `OFG/Rentenfuersorge.lean`, `OFG/Haftentschaedigung.lean`, die Änderungen an
`OFG/Anspruch.lean` und `OFG/Leistungen.lean`, `Fragen/Opferfuersorge.lean`. Verfahren: erst eigene Antworten aus der
Gesamtfassung und den Signaturen, dann Vergleich mit dem Modell, dann Nachprüfung von
`reviews/2026-12-25-ofg-vertiefung.md`. Keine Änderung am Code; nichts gebaut.

## Klasse 1

Kein Fund.

## Klasse 2: Widerspruch zum Text

1. `OFG/Haftentschaedigung.lean`, `entschaedigungHinterbliebene` (und `hinterbliebene_halb_und_mindest`, letzte Zeile):
   `schonGezahlt` ist als § 13a Abs 8 ausgewiesen („das Opfer oder ein anderer Hinterbliebener die Entschädigung erhalten
   hat“). Für die Witwe in einem Mindestbetragsfall ergibt `true` trotzdem `none`. Abs 8 schließt hier aus
   (`some 0`); ebenso VwGH 0745/64 und 1637/65 („steht … nicht mehr zu“). Art. II BGBl. Nr. 323/1963 betrifft nur die
   Entschädigung, „die der Witwe als Hinterbliebene bereits geleistet wurde“, also ihre eigene, nicht die des Opfers oder
   eines anderen. Die Erledigung von Punkt 6 des früheren Reviews geht damit zu weit. Beispiel:
   `entschaedigungHinterbliebene beispielHaft .inHaft true true = none`, auch wenn ein Kind die Entschädigung erhalten hat.
   Vorschlag: zwei Eingaben. `andererErhalten` (Abs 8) ergibt immer `some 0`; `witweSelbstErhalten` (Art. II) ergibt in den
   Mindestbetragsfällen `none`, sonst `some 0`. Satz für beide Fälle, Kopfzeile zu `schonGezahlt` anpassen.

## Klasse 3: fehlende Fälle und Voraussetzungen

2. `entschaedigungHinterbliebene`, `.ohneHaft` mit offener Mitschuld: `{ beispielHaft with mitschuld := .offen } .ohneHaft
   true false` ergibt `none`. Mit `.ja` und mit `.nein` kommt aber beide Male `some 72673` heraus. Das Ergebnis steht also
   fest. Vorschlag: In diesem Zweig `some mindestWitweCent`, wenn `angefangene * satzHinterbliebeneCent ≤
   mindestWitweCent` (bis 23 Monate), sonst wie bisher; Satz an beiden Seiten der Grenze.
3. `OFG/Rentenfuersorge.lean`, `abs6`: `.witwe` mit `opferBescheinigung = .ja` ergibt `some .ja`, ohne dass die eigene
   Staatsbürgerschaft oder der Wohnsitz der Witwe nach § 1 Abs 4 (mit § 11 Abs 13) eine Eingabe oder benannte Annahme ist.
   Annahme 2 spricht nur von der Rechnung. Vorschlag: im Docstring als ungeprüft nennen („`.ja` setzt § 1 Abs 4 voraus“)
   oder als `Wertung` aufnehmen.

## Klasse 4: Kleinigkeiten

4. `Fragen/Opferfuersorge.lean`, `frage_beide_eltern`: Die Antwort nennt nicht, dass das Kind Hinterbliebener sein und die
   Unterhaltsvoraussetzung des § 13a Abs 2 lit b erfüllen muss. Vorschlag: ein Halbsatz.
5. `abs6`, `erloschen`: Art. VI Abs 4 (aus BGBl. Nr. 614/1987, zu § 11) hält Ansprüche von Personen, die am 31. 12. 1987 als
   Kinder oder Waisen galten, über das 18. bzw. 25. Lebensjahr hinaus aufrecht. Betrifft nur Altbestand; im Kopf nicht
   genannt. Vorschlag: unter „Nicht modelliert“ aufnehmen.
6. Hinweis: Die zwei Verweise ins Leere in § 11 Abs 5 (auf Abs 7 Sätze und auf Abs 13) sind Fehler im geltenden Text.
   AGENTS.md 4.8a sieht dafür Issue und `site/fehler/…` vor; beides fehlt. Das Issue kann nur der Betreiber anlegen.

## Geprüft ohne Befund

* Frühere Funde der Klassen 1 und 2 (Punkte 1 bis 7) sind im Code behoben; Punkt 6 mit dem Rest aus Fund 1.
* Jahresbeträge `satzJahr`, `haftZulageJahr`, `blindenZulage`, `sterbegeldJahr` und die Eurobeträge gegen die Gesamtfassung.
* Zitate „…“ der drei Module stehen wortgleich in der Gesamtfassung bzw. (Abs 7 alt) in `NOR40065056`.
  Rechtssätze 1369/67, 0747/71, 0745/64, 1708/65 und 2009/09/0026 im RIS nachgelesen; 2003/09/0100 nicht erneut.
* Alte Fassungen: §§ 13c und 14d (§ 15 Abs 2 sinngemäß), § 15 (Verurteilungen), § 11 Abs 6, 7 und 13, § 1 Abs 2 ohne lit j.
* Grenztage: 1. 7. 2005, 1. 1. 2002, 5./6. 7. 2024, 31. 12./1. 1. beim 24. Lebensjahr, 15./16. 7. 2024.
* Fragen zu angefangenem Monat, Judenstern, Unterhaltsrente, Sterbegeld, Emigration und Kind.
* „Ohne Wirkung“ nachgelesen: §§ 17e und 17g (Anpassung 2008/2009, Modell ab 2015; bestätigt), § 13d (Verfahren;
  bestätigt), Art. VI BGBl. Nr. 614/1987 (nur Altbestand, siehe Fund 5).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `entschaedigungHinterbliebene` hat die Eingaben `andererErhalten` (schließt immer aus) und `witweSelbstErhalten`. |
| 2 | Ohne Haft ist der Mindestbetrag auch bei offenem Haftanspruch bestimmt, solange die Hälfte nicht darüber liegt (`mindest_ohne_haft_offen`). |
| 3 | Docstring von `abs6` nennt § 1 Abs 4 als Voraussetzung. |
| 4 | Antwort zu `frage_beide_eltern` ergänzt. |
| 5 | Art. VI Abs 4 BGBl. Nr. 614/1987 unter „Nicht modelliert“. |
| 6 | Kein Eintrag auf der Seite „Fehler“ (dafür fehlt ein Issue); der Befund steht im Modul und im Pull Request. |
