# Gegenprüfung HSchG, FWBG, SBBG (29. 12. 2026)

Unabhängiger Durchgang durch einen KI-Agenten (Claude), ohne Kenntnis der Überlegungen des Bearbeiters. Inoffiziell, keine Rechtsauskunft.

Vorgehen: erst Wortlaut, Fragen und Signaturen mit eigenen Antworten, dann die Modelle, zuletzt das frühere Review. Nichts gebaut oder ausgeführt (die Gegenbeispiele sind von Hand aus dem Code gerechnet). 

Abkürzungen: H = `AustrianLawLean/HSchG/Hinweisgeber.lean`, F = `AustrianLawLean/FWBG/Wettbewerb.lean`, S = `AustrianLawLean/SBBG/Sozialbetrug.lean`, Q = `AustrianLawLean/Fragen/LohndumpingHinweise.lean`.

## Klasse 1 (falsches Ergebnis)

**1. H `vergeltungAnnahme`: eine offene Motivfrage wird als „nein“ behandelt.** `vergeltungAnnahme .ja .offen = .ja`. Nach § 23 Satz 2 ist Vergeltung nicht anzunehmen, wenn ein anderes Motiv überwiegt. Ist das offen, ist das Ergebnis offen. Der Docstring („sonst `offen`“) stimmt auch nicht: `.nein .nein` gibt `.nein`.
Fix:
```lean
match anderesMotivUeberwiegt with
| .ja => .nein
| .nein => glaubhaftGemacht
| .offen => if glaubhaftGemacht = .nein then .nein else .offen
```
Dazu `example : vergeltungAnnahme .ja .offen = .offen`, Docstring anpassen.

**2. H `internePflicht`: die Pflicht trifft nicht jeden Betrieb.** § 11 Abs 1 nennt „Unternehmen“ und juristische Personen des öffentlichen Sektors. Nach § 5 Z 14 ist „Unternehmen“ eine juristische Person des Privatrechts oder eine rechtsfähige Personengesellschaft. § 5 Z 7 erfasst nur Rechtsträger mit Bundesbezug. `internePflicht 120 false ⟨2024,1,1⟩ = true` gilt also falsch für ein Einzelunternehmen oder eine Gemeinde.
Fix: Pflichtfeld `istRechtstraegerNach11 : Bool` (Unternehmen nach § 5 Z 14 oder juristische Person nach § 5 Z 7) und mit `&&` verknüpfen. Beispiel mit `false` ergänzen. In Q die Annahme nennen („Mein Betrieb ist eine GmbH …“).

**3. F `zahlungsBeginn`: die Ein-Monats-Fiktion ist um einen Tag zu lang und bei langen Zeiträumen falsch.**
- `plusMonate 1.5. 1 = 1.6.`, ein Zeitraum 1.5. bis 1.6. gilt also noch als ein Monat. Gegenbeispiel: verderblich, regelmäßig, Beginn 1.5., Ende 30.6., Festlegung 1.5. Das Modell rechnet ab 1.6. und gibt für den 1.7.2026 `.ja`. Ab 31.5. wäre die Frist am 30.6. zu Ende, richtig ist `.nein`.
- Beginn 1.4., Ende 30.6., Lieferung im Juni: die Frist läuft ab Ende April und endet vor der Lieferung.

Fix: Kappung auf `Datum.plusTage (Datum.plusMonate beginn 1) (-1)` bzw. den Vortag mit dem Datumsbaustein. Im Docstring von `lieferzeitraumBeginn` verlangen, dass es der Monatsabschnitt ist, in dem geliefert wurde. Liegt `lieferung` nach dem gekappten Ende, bei `regelmaessig` `.offen` ausgeben. Grenzsatz 31.5./1.6. ergänzen.

## Klasse 2 (irreführend)

**4. Fristende am freien Tag (H, F, S, Q): `offen`, wo das Recht eine Antwort gibt, und der AVG-Kalender ist fest verdrahtet.**
- S: § 8 Abs 12 erklärt die BAO für anwendbar; keine der Besonderheiten nimmt § 108 Abs 3 aus. Am 9.12.2026 ist der Widerspruch rechtzeitig (`.ja`, nicht `.offen`).
- H und F: `Grundlagen/Fristende.lean` sagt selbst, ein Ende auf Sonn- oder Feiertag sei bei Erklärungs- und Zahlungsfristen „nicht mehr als Lesart zu führen“ (§ 903 ABGB, Art 5 EuFrÜb). Die Module nehmen trotzdem den AVG-Kalender mit `offen`.
- H `bestaetigung_heiligabend`: Für eine private interne Stelle gilt das AVG nicht. § 903 und Art 5 verschieben den 24.12. (Donnerstag) nicht; am 27.12. liegt `nein` nahe, nicht `offen`.
- AGENTS.md verlangt den Rahmen der Verschiebung als Parameter.

Fix: H und F über `Fristfunktion.zivilrecht` (bzw. Regel als Parameter, Voreinstellung `art5`). S: Ende = `fristendeBao108`, zweiwertig. Sätze, Befunde, Fragen und die Zeile in `site/befunde.md` nachziehen. Wer bei `offen` bleiben will, muss die Gegenlesart je Modul begründen.

**5. F, Befund `abschnitt_grenzen`: „Ist der Käufer nicht in der EU niedergelassen (Eingabe), gilt der Abschnitt nicht.“** Falsch: Nach § 5a Abs 3 genügt, dass Lieferant oder Käufer in der EU sitzt. Die Erledigungstabelle des früheren Reviews führt das als korrigiert, der Befund steht noch da.
Fix: „Sind weder Lieferant noch Käufer in der EU niedergelassen …“.

**6. F, „Nicht modelliert“: § 5g Abs 7 falsch wiedergegeben** („zwei Wochen für den Antrag auf aufschiebende Wirkung“). Die zwei Wochen sind die Frist, binnen derer die Rechtsmittelbehörde nach Vorlage über die aufschiebende Wirkung entscheidet.
Fix: so formulieren.

**7. F, „Geltungsbeginn“: behauptet mehr, als der Code tut.** „Das Modell gibt … das Verbot vor dem 1. Mai 2022 `offen`“: `verbotNach5c` hat kein Datum. Auch `zahlungZulaessig` (in den Sätzen und in Q verwendet) hat keines; nur `zahlungZulaessigAbStichtag` hat es. Der Docstring von `zahlung_altvertrag` sagt „Vereinbarungen vor dem 1. Mai 2022“, geprüft wird aber der Zahlungstag.
Fix: „das Verbot“ streichen, `zahlungZulaessig` als „ohne Stichtagsprüfung“ kennzeichnen, Docstring auf „Zahlungen vor …“ ändern.

**8. S und Q: Form des Widerspruchs fehlt ganz.** § 8 Abs 7 Satz 2: nur durch persönliche Vorsprache des Rechtsträgers oder organschaftlichen Vertreters, nicht durch den Insolvenzverwalter. Wer nach `frage_widerspruch_offen` rechtzeitig schreibt, hat nach dem Wortlaut nicht widersprochen. In Ra 2025/13/0086 hielt das BFG einen persönlich überreichten schriftlichen Widerspruch für unwirksam; der VwGH ließ das offen.
Fix: in Kopf, Docstring (`widerspruchRechtzeitig` prüft nur die Zeit) und Antwort nennen; dort auch die Wiedereinsetzung (§ 8 Abs 12 Z 3, § 308 BAO) erwähnen.

**9. F `zahlungZulaessig` und `frage_zahlungsfrist_verderblich`: Voraussetzungen ungenannt.** Die Funktion kennt weder § 5a (Umsatzverhältnis) noch die Ausnahmen des § 5c Abs 3 (nur für Anh I Z 1 lit a: Schulprogramm, Gesundheitsbehörden, Wein und Most). Eine Gesundheitsbehörde erhält `.nein`. Die Antwort „Nein“ gilt außerdem nur, wenn der Abschnitt anwendbar ist und der Betrag nicht nach dem 4. Mai vom Lieferanten festgelegt wurde.
Fix: Docstring und Antwort um diese Annahmen ergänzen.

## Klasse 3

**10. S `nichtAbwicklungZulaessig`:** nach Z 1 sind 31 bis 90 Tage sofort `some true`. § 8a Abs 2 erlaubt sie nur als Verlängerung nach Beurteilung von Notwendigkeit und Verhältnismäßigkeit. Schon im früheren Review, in der Erledigung nicht aufgeführt.
Fix: Eingabe `verlaengert` (oder Annahme im Docstring und in Q). Q setzt außerdem eine „Mitteilung“ als Auslöser; angeordnet wird durch Bescheid an das Institut (§ 8a Abs 1).

**11. H „Nicht modelliert“:** § 8 Abs 12 steht unter „Fristen für Behörden“. Die Protokolldaten-Frist trifft jeden Verantwortlichen, auch private Unternehmen.
Fix: getrennt von § 19 Abs 2 nennen.

**12. F „Nicht modelliert“, § 7:** Die vierwöchigen Notfristen für Rekurs gegen die Endentscheidung und Rekursgegenschrift (§ 7 Abs 3) fehlen (auch im Prüfblatt). Es ist eine feste, rechenbare Frist.
Fix: nennen oder modellieren.

**13. S „Rechtsprechung“ ist überholt: Die vier Entscheidungen sind jetzt gelesen (einschlägige Stellen). Keine ändert ein modelliertes Ergebnis.**
- Ra 2025/13/0086: Zurückweisung; Wiedereinsetzung nach versäumtem Widerspruch. Keine elektronische Zustellung der Verdachtsmitteilung an eine E-Mail-Adresse (§ 8 Abs 5, § 37 ZustG). Die Form des Widerspruchs blieb offen (Fund 8).
- Ra 2023/13/0022: Ein unterlassener Widerspruch enthebt das BFG nicht der Prüfung von § 8 Abs 1.
- Ra 2020/13/0065: nur beiläufig, § 8 Abs 12 als Ausnahme von der Verlängerbarkeit der Rechtsmittelfrist.
- Ro 2019/08/0016: Pflichtversicherung nach ASVG (§ 35a), Wirkung erst ab rechtskräftiger Feststellung; § 9 nur beiläufig.

Fix: Absatz entsprechend ersetzen.

## Klasse 4

- Q: „Ja, …“ als Antwort auf „Bis wann“, „Was droht“, „Wie lange“ (`frage_bestaetigung_frist`, `_strafe_falschmeldung`, `_nichtabwicklung`, `_verdachtsdaten`). Fix: „Ja,“ streichen.
- S Docstrings: Die Verdachtsfrist ist § 5 Abs 7 **Satz 1**, die Verurteiltenfrist **Satz 2** (dort „Satz 2 erster/zweiter Halbsatz“).
- F Lesart zu § 5g Abs 8: Satz verunglückt. Fix: „Treffen beide Sätze zu, gilt im Modell der höhere Strafsatz.“
- H `internePflicht_grenzen`: „49 nie“ gilt nur ohne Bereich nach § 3 Abs 2.
- Arbeitsunterlagen (nicht Teil des Beitrags) veraltet: `ABGLEICH.md` nennt `vergeltung_nie_ja`, „none vor dem 1. Juli 2020“ bzw. „25. Mai 2018“, 250 ab 25.2. und die Fiktion als nicht modelliert. `PRUEFBLATT.md` § 4 sagt „250 am 25. Februar 2023 (ja)“; das Modell sagt richtig nein.

## „Ohne Wirkung“ nachgelesen

SBBG § 6 und § 7 sowie HSchG § 21: bestätigt. FWBG § 7: siehe Fund 12.

## Ohne Befund

Umsatzgrenzen § 5a Abs 2 und 4; 30/60 Tage, späterer Zeitpunkt, Käuferfestlegung; 29/30 Tage Storno; Beträge § 5g Abs 8 und § 24; HSchG-Fristlängen (7 und 14 Tage, 3 und 6 Monate); Geltungsbeginn 25.8.2023 und 17.12.2023; § 8 Abs 11; SBBG 30/90 Tage, 5 und 10 Jahre, § 8 Abs 10.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: offenes Motiv ergibt `offen`, außer die Glaubhaftmachung ist misslungen; zwei Beispiele. |
| 2 | Behoben: Pflichtfeld `istRechtstraegerNach11`, Beispiel mit `false`, Frage nennt die GmbH. |
| 3 | Behoben: `lieferzeitraumEndeWirksam` kappt am Tag vor dem gleichen Tag des Folgemonats; Lieferung danach `offen`; Satz `zahlung_monatsfiktion`. |
| 4 | Behoben: HSchG und FWBG rechnen mit `Fristfunktion.zivilrecht` als Parameter, SBBG mit § 108 Abs 3 BAO; Sätze, Befunde, Fragen und Befundzeile nachgezogen. |
| 5 | Behoben: „weder Lieferant noch Käufer“. |
| 6 | Behoben: § 5g Abs 7 richtig wiedergegeben. |
| 7 | Behoben: Geltungsbeginn nennt genau die drei Funktionen mit Stichtag; Docstring auf „Zahlungen vor“. |
| 8 | Behoben: Form des Widerspruchs und Wiedereinsetzung in Kopf, Docstring und Frage. |
| 9 | Behoben: Voraussetzungen (§ 5a, § 5c Abs 3, spätere Festlegung) in Docstring und Frage. |
| 10 | Behoben: Eingabe `verlaengert`; die Frage spricht vom Bescheid an das Institut nicht mehr als „Mitteilung“. |
| 11 | Behoben: § 8 Abs 12 getrennt genannt. |
| 12 | Behoben: die vierwöchigen Notfristen des § 7 Abs 3 stehen unter „Nicht modelliert“. |
| 13 | Behoben: Absatz „Rechtsprechung“ ersetzt. |
| Klasse 4 | Behoben: Fragen als Ja/Nein-Fragen neu gefasst, Satznummern in § 5 Abs 7, Lesart zu § 5g Abs 8, Befund `internePflicht_grenzen`. |
