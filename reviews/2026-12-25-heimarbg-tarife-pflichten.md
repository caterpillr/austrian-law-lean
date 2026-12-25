# Review: HeimarbG Nachweise, Verbote, Tarif, Gesamtvertrag (25. 12. 2026)

Gegenstand: `HeimarbG/Nachweise`, `Ausgabe`, `Tarif`, `Gesamtvertrag` und `Fragen/HeimarbeitTarife`. Erst blind aus dem Gesetzestext beantwortet, dann mit dem
Code verglichen. Inoffiziell, keine Rechtsauskunft.

Bestätigt: die Antworten der zehn Fragen; die Randtage zu § 5 Abs 5, § 8 Abs 1c, § 35 Abs 1 und § 49 Abs 1; § 12 Abs 2 WZEVI-Gesetz; die Judikaturabfrage
Justiz (23 Rechtssätze). Der Bau der Module und `tools/zitate.py` sind grün.

## Klasse 1: falsches Ergebnis

1. `Gesamtvertrag.empfaenger` (§ 47 Z 3): Ein einziger `Bool` streicht alle Interessenvertretungen, sobald eine selbst Partei ist. Ausgenommen ist aber nur
   die, die selbst Partei ist. Beispiel: Die gesetzliche Vertretung der Auftraggeber ist Partei, auf der anderen Seite eine freiwillige Berufsvereinigung:
   Die gesetzliche Vertretung der Heimarbeiter bekommt trotzdem eine Ausfertigung. Vorschlag: je Seite ein `Bool`, zwei Empfänger.
2. `Nachweise.aenderungRechtzeitig` (§ 8 Abs 1a, § 74 Abs 10): Kein Parameter `neu`. § 8 in der Fassung BGBl. I Nr. 11/2024 gilt für ab dem 28. 3. 2024
   abgeschlossene Verhältnisse; die Fassung davor (`NOR40192248`) kannte keine Änderungsmitteilung. Für ein Verhältnis von 2020 sagt die Funktion bei
   verspäteter Mitteilung `nein`. Vorschlag: `neu` ergänzen, sonst `none` (oder offene Lesart wegen Abs 1c).
3. `Nachweise.empfangBestaetigt` (§ 10 Abs 5): `true true false = true`. Bei Überweisung ist die Unterschrift „durch den vom Auftraggeber einzutragenden
   Hinweis auf die Überweisung zu ersetzen“; eine Unterschrift ohne Hinweis erfüllt das nach dem Wortlaut nicht sicher. Vorschlag: nur der Hinweis zählt,
   oder diesen Fall als `Wertung.offen`.

## Klasse 2: falsche oder unbelegte Aussage

4. Alle vier Köpfe: „Jede Funktion … gibt vor diesen Tagen `none`“ bzw. „Frühere Fassungen geben `none`“ stimmt nicht. Ohne Stichtag sind etwa
   `abdruckZuUebergeben`, `verlangt`, `edvZulaessig`, `empfangBestaetigt`, `dienstzettelFristRechtzeitig`, `untersagungNachAbs4`, `fertigzustellen`,
   beide `sondervereinbarungGilt`, `kammerDarfAbschliessen`, `tarifbestimmungWeg`. Vorschlag: Satz einschränken.
5. `Nachweise`, „Nicht modelliert“: nennt den Ausdruck nach § 10 Abs 7, den `edvZulaessig` rechnet. Unter „Geltungsbeginn“: „§ 8 verlangte Aushänge“; die
   Fassung bis März 2024 verlangte eine schriftliche Aufzeichnung der Arbeits- und Lieferungsbedingungen an den Heimarbeiter (Auflegen wie heute).
6. `Tarif`, Befund „Günstiger darf immer vereinbart werden“ und `guenstiger_gilt_immer`: Bewiesen ist nur das Verhältnis zum Tarif (§ 35 Abs 2); §§ 14
   Abs 1, 22a, 58 und ein Gesamtvertrag bleiben. „immer“ streichen oder „gegenüber dem Tarif“.

## Klasse 3: Lücke oder Lesart nicht markiert

7. `Nachweise`: § 8 Abs 3 (Inhalt des Entgeltverzeichnisses) und § 8 Abs 1 Satz 1 (Aufzeichnung der Lieferungsbedingungen) sind weder gerechnet noch unter
   „Nicht modelliert“ genannt. Ebenso fehlen § 10 Abs 1 und 6 (zwei Ausfertigungen, Nummern, Übergabe der Zweitausfertigung).
8. `Gesamtvertrag.frist14Ende`, `anzeigeBis`, `kundmachungVeranlassenBis`: Tag + n von Hand, ohne Verschiebung und ohne offenen Ausgang, obwohl daran eine
   Handlung hängt (AGENTS.md „Fristen nie von Hand rechnen“); das Beispiel endet am 1. Jänner. Über `Fristende` rechnen, Verschiebung als offene Lesart.
9. `Gesamtvertrag.nachwirkung`: Ein vor dem Erlöschen geschlossener Einzelvertrag beendet im Modell die Nachwirkung; § 50 spricht vom „neuen“
   Einzelvertrag, der abgeschlossen wird. Datum vor `erloschen` ausschließen oder als Annahme nennen.
10. `Gesamtvertrag.jahrAbgelaufen`: Bei Wirksamkeit ab 1. 1. 2027 ist der Zugang am 1. 1. 2028 `nein`, obwohl ein Jahr der Geltung schon mit 31. 12.
    abgelaufen sein kann. Der Text bestimmt den Beginn nicht; `offen` oder begründen.
11. `Ausgabe.verbotNachAbs1`: § 1 (Heimarbeit der land- und forstwirtschaftlichen Produktion ausgenommen) fehlt als Annahme.
12. `abdruck_nur_bei_zustellung`: § 8 Abs 2 Satz 2 sagt nicht „nur“; „hat keinen Anspruch“ ist ein Umkehrschluss (auch ein Gesamtvertrag kann mehr geben).

## Klasse 4: Prosa

13. `Tarif`, „Geltungsbeginn“: § 74 Abs 7 nennt von § 34 nur Abs 4; Abs 1 und 2 gelten seit 1. 8. 2009, `none` bis 2016 ist Vorsicht, nicht Gesetz.
    „Abs 4“ in der Klammer berichtigen.
14. `Ausgabe`, „Nicht modelliert“: § 16 hat nicht „keine Rechtsfolge“, ein Verstoß ist nach § 64 strafbar.
15. `frage_aussenseiter`: „im Geltungsbereich des Vertrags“ ergänzen.
16. `abmeldungPflicht`, `nachBetriebsuebergang` sind Identitäten (AGENTS.md: kein Modell); streichen oder als ausgewiesen kennzeichnen.
17. `HeimarbG/Pflichten`, „Nicht modelliert“: nennt Dienstzettel, Jahresliste, Nachweise, Mengen und Fristen weiterhin als fehlend; nachziehen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Gesamtvertrag.empfaenger` hat je Seite ein `Bool` und zwei Vertretungen; `empfaenger_nur_nichtparteien`. |
| 2 | `Nachweise.aenderungRechtzeitig` hat `neu`; für Altverhältnisse `none`. |
| 3 | `Nachweise.empfangBestaetigt`: bei Überweisung zählt nur der Hinweis. |
| 4 | Köpfe eingeschränkt auf Funktionen mit Stichtag; Funktionen mit Rechtsfolge haben jetzt einen Stichtag. Die Beginne wurden an den früheren Fassungen geprüft: 2017 änderten sich bei §§ 10, 34 und 49 nur die Empfänger. |
| 5 | Kopf von `Nachweise` berichtigt. |
| 6 | Befund auf das Verhältnis zum Tarif eingeschränkt. |
| 7 | §§ 8 Abs 1 Satz 1, 8 Abs 3, 10 Abs 1 und 6 unter „Nicht modelliert“. |
| 8 | Fristen über `Grundlagen.Fristende` mit Regel und Kalender: `hinterlegungRechtzeitig`, `anzeigeRechtzeitig`, `kundmachungRechtzeitig`. |
| 9 | Nur ein Einzelvertrag ab dem Erlöschen beendet die Nachwirkung. |
| 10 | Am Jahrestag `offen` (`jahrSeit`). |
| 11 | § 1 als Annahme in allen vier Köpfen. |
| 12 | `abdruckZuUebergeben` gibt ohne regelmäßige Zustellung `offen`; der Satz dazu ist gestrichen. |
| 13 | Kopf von `Tarif` berichtigt, Beginn 1. 8. 2009. |
| 14 | Kopf von `Ausgabe` berichtigt. |
| 15 | Frage ergänzt. |
| 16 | `abmeldungPflicht` und `nachBetriebsuebergang` gestrichen, § 44 Abs 2 unter „Nicht modelliert“. |
| 17 | `HeimarbG/Pflichten`, „Nicht modelliert“, nachgezogen. |
