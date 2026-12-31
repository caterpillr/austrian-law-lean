# Review: Salzburg ab 1. Jänner 2027 (Fischereigesetz, Landtagswahlordnung § 37, Übersichtszeilen)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst die neuen und bisherigen RIS-Fassungen der §§ 4, 8,
14, 16, 17, 19, 20, 57 gelesen und Grenztage selbst bestimmt, dann das Modell verglichen. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Ein Widerspruch (Klasse 2) in einer Übersichtszeile, eine Auslassung (Klasse 3), Unschärfen (Klasse 4).
Die Fristen (28 Tage, sechs Wochen, drei Monate, ein Jahr, 21 Tage) und der Jänner-Nachlauf decken sich mit der eigenen
Rechnung; die alten Regeln antworten für Tage vor 2027 weiter wie bisher.

## Funde

### Klasse 2

**1. `site/beitraege/meldepflichten/SbgFischG.md`, Zeile zu § 14 Abs 1, Spalte „Wer muss“.** Dort steht „wer die Maßnahme
ausführt“. § 14 Abs 1 verpflichtet „den Betreiber“ („hat der Betreiber den Bewirtschafter des Fischwassers … zu
verständigen“). Ein beauftragtes Bauunternehmen führt aus, ist aber nicht der Betreiber. Vorschlag: „der Betreiber“; danach
die Prüfsumme in `verify/beitraege/meldepflichten/SbgFischG.json` neu bilden (`verify/test_uebersicht_beitraege.py --summen`).

### Klasse 3

**2. Dieselbe Zeile, „Bis wann“ und „Was ist passiert“.** Der Text verlangt „zeitgerecht, mindestens aber drei Wochen“; die
Zeile nennt „zeitgerecht“ nicht, drei Wochen sehen damit immer ausreichend aus (das Modell lässt `zeitgerecht` als Wertung
offen). „ein Fischwasser … spülen“ trifft den Wortlaut nicht: Spülungen nennt er bei Stauräumen und Speichern. Vorschlag:
„Sie betreiben in Salzburg eine Anlage und wollen ab 2027 ein Fischwasser trockenlegen oder räumen oder einen Stauraum oder
Speicher spülen oder räumen.“ und „Pflicht: schriftlich, nachweislich und zeitgerecht, mindestens drei Wochen vorher, in
Notstandsfällen unverzüglich.“

### Klasse 4

3. `SbgFischG/Pacht.lean`, `nachweisRechtzeitig`: Der Docstring sagt nicht, welcher Tag `auftrag` ist (die Frist läuft wohl ab
   Zustellung des Auftrags; so benennen).
4. `SbgFischG/Eignung.lean`, `eignungSbg`: `nurBisher` zählt die LFBAO-1991-Zeugnisse und § 17 Abs 2 Z 2 alt auf, nicht die
   Anerkennung nach § 4 Abs 2 LFBAO 1991 (§ 17 Abs 2 Z 3 alt). Neu gilt Z 2 nur für §§ 55, 56 LFBAG 2024. Im Docstring
   ergänzen, sonst läuft dieser Fall als `anerkannt` still auf `ja`.
5. `SbgFischG/Novelle2027.lean`, „Geltungsbeginn“: „die neuen `none`, die alten ab ihrem Ende“ gilt nicht für
   `jahreskarteGueltig` und `eignungSbg` (ein Funktionsname für beide Fassungen) und nicht für die unveränderten Fristen
   des § 4. Satz einschränken.

## Geprüft ohne Fund

* **§ 8 Abs 3, Meldezeile:** Wer (Fischereiberechtigter bzw. Pächter), wem (Landesfischereiverband), Frist (vier Wochen)
  stimmen; eine Form nennt der Text nicht. Den Fristbeginn nennt er nicht, das Modell weist „ab Bestellung“ als Lesart aus.
* **Übergang:** § 57 Abs 17 setzt 1. 1. 2027 ohne Übergangsregel. Anzeigen 2026 mit noch laufenden drei Monaten geben
  `none`, abgelaufene bleiben `nein`; Jänner 2027 mit Zahlung für 2026 `offen`; Verständigung 2026 ohne Form `offen`.
* **Prüfblatt, Stichproben „keine Wirkung“:** § 16 Abs 1a, 2, 5 (digitale Karte, Formulare; Alter 12 und Abs 3 gleich),
  § 23 Abs 3 Z 1 lit d (nur Wortlaut zu Krebsen), § 4 Abs 2 bis 4 (Fristen für den Vertrag gleich, Bekanntgabe entfällt).
* **Zitate** aus den neuen §§ 8, 14, 16 stimmen mit den RIS-Fassungen.

## Nicht nachprüfbar in diesem Review

Der neue letzte Satz des § 24 Abs 6 („selber Tag“) und der neue § 37 LTWO (Widerruf) stehen nur in den Kundmachungen
LGBl. Nr. 133 und 142/2026; diese lagen hier nicht vor, die konsolidierten Texte enthalten sie nicht. `spaetestensAmTagSelbst`,
`ausschlussNachWiderrufEingetreten` und die zwei zugehörigen Fragen sind daher hier nicht gegen den Wortlaut geprüft (die
frühere Gegenprüfung `reviews/2026-12-31-jahreswechsel-sbg.md` nennt die Kundmachungen als gelesen). Kein Bau ausgeführt.

## Erledigung

* K2-1 und K3 behoben: die Zeile zu § 14 Abs 1 nennt den Betreiber, ‚zeitgerecht‘, Stauräume und Speicher.
* K4 (drei Docstring-Unschärfen) offen gelassen: keine Wirkung auf Ergebnisse.
* § 24 Abs 6 und § 37 LTWO aus den Kundmachungen: in dieser Prüfung nicht nachgelesen.
