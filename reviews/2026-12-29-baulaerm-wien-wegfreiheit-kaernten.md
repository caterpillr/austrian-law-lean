# Review: Wr BaulärmG (§§ 2–4, 6) and Kärntner Wegfreiheit § 2 (2026-12-29)
Independent review against the RIS texts. All three files compile (exit 0). Files: B = WrBaulaermG/Baulaerm.lean, W = KrntWegfreiheitG/Wegfreiheit.lean, F = Fragen/Baulaerm.lean.

## Class 1: wrong result or wrong statement
1. B `NachtFall.minuten`/`nachtarbeitStehtNichtEntgegen`: minuten is the *start* of the work. A start at 19:00 (running to 23:00) gives `ja`. § 4 Abs 1 bans "jede ... Bauarbeit" during the night, Abs 3 "nicht begonnen oder fortgesetzt". Fix: minuten = any instant at which work is done.
2. B `NachtFall.gefahr`, Befund 1, F `frage_nachts_21_uhr`: § 4 Abs 5 Satz 2 is missing everywhere ("Darunter fallen auch Arbeiten ... ungestörten Betrieb öffentlicher Ver- und Entsorgungsleitungen"). Such work without immediate danger is answered `nein`.
3. B "Nicht modelliert": § 3 Abs 7 is called an "Ordnungsfrist ohne Rechtsfolge". It is a ban ("darf ... nicht begonnen oder fortgesetzt werden"), punishable under § 6. Only § 3 Abs 8 and § 4 Abs 4 are Ordnungsfristen.
4. B "Nicht modelliert": § 5 is called "Behördenhandeln ohne Zahl". § 5 Abs 1 says "binnen 3 Tagen"; it also covers breaches of the permit, not only of § 4.
5. W `Absperrung`/`absperrungStehtNichtEntgegen`: only the start day of the closure exists. A closure from 5 Oct to 30 Nov gives `ja` ("nur in der Zeit, in der die Treibjagd stattfindet"). A closure from 28 May into June, after an earlier summer closure, is not counted (Satz 3). Fix: add the closure end, or say that only its first day is tested.
6. W "Annahmen": claims "der Weg 'offen'" is an input. No such field exists. The path (private, open to tourists) and the purpose (forestry/hunting, drive hunt) are silent assumptions.

## Class 2: claim stronger than the proof, or reading not marked
7. B `bewilligungGreift`: a final permit with `grund = nein/offen` gives `offen`. The "wenn" of Abs 1 Satz 2 conditions the authority's grant; a rechtskräftig permit binds, so `ja` is the better reading (marked as Lesart, no example shows `nein` grund). Befund 1 ("Bewilligung oder Gefahr sind die einzigen Wege") reads as if a permit sufficed.
8. B `bewilligtRechtskraeftig`: no assumption that the permit covers this work and time and that Bedingungen/Befristungen (Abs 2) are kept; an expired or time-limited permit gives `ja`.
9. B `istNachtzeit`: the header says examples show the endpoints; there is none for 19:59/20:00. F `frage_grenze_sechs_uhr` states "Ab 6.00 Uhr früh endet die Nachtzeit nach § 4 Abs 1" as text; it is a Lesart.
10. B Befund 2 / `fuenf_prozent_genau_offen`, `fuenf_prozent_ueber_ist_ja`, F `frage_kosten_fuenf_prozent`: "bei fünf Prozent oder darunter" and "mehr als fünf Prozent" rest on one number each. Prove over `kostenGrund` with inequality hypotheses.
11. B `grenzwert_entgegen_nein`, `grenzwert_ohne_grund_nein`: docstrings are general, proofs fix the other argument (`ja`, `offen`). Quantify it.
12. B `grenzwertAusnahmeNichtAusgeschlossen`: "über Antrag" (§ 3 Abs 5) is neither input nor assumption.
13. B "Nicht modelliert" § 2 Abs 1–3: "keine feste Zahl" is not right for Abs 2/3 (Abs 4 gives 5 %; Abs 3 lists machines "jedenfalls"). Modultabelle says "§§ 2 bis 4 und § 6"; of § 2 only Abs 4 Satz 2 is modelled, of § 6 nothing.
14. W `absperrungStehtNichtEntgegen`, Befund 1, F `frage_kaernten_15_tage`: that a hunt over 14 days makes the whole closure (even on day 5) unlawful is a reading; Satz 2 only limits the hunt. Mark it.
15. W `zu_lange_treibjagd_nein`: name/docstring say "über 14 Tage", the hypothesis is `treibjagdDauerWertung = nein` (also end before start); no general theorem links > 14 days to `nein`.
16. W header: "gibt jede Funktion `offen` aus (vor2000)" is false for `sommerSperreOk`, `sommermonat`, `inJagdzeit`.
17. W "Nicht modelliert" § 2 Abs 2: "keine Rechtsfolge" is too strong (Abs 3: the mayor prevents an "unzulässige Absperrung"; whether an unannounced one is that is open). An unannounced closure gets `ja`; say that `ja` covers Abs 1 only.
18. W "einmal": the other reading (once per month) is not named. Befund 2 "im September gilt die Regel nicht" has no theorem or example.
19. F `frage_nachts_21_uhr`: the question does not say there is no permit and no danger; the answer is a flat "Nein".

## Class 3: wording
20. B `kostenGrund`/F: the § 3 rule is § 3 Abs 5 lit b itself; citing § 2 Abs 4 (which governs § 2 Abs 2, 3) is the wrong place (`ueberFuenfProzentFestgestellt`, `frage_kosten_fuenf_prozent`).
21. B `ohne_rechtskraft_keine_ausnahme`: docstring says "Beispiel mit Grund", it is a general theorem without one.
22. B Geltungsbeginn: "vor 2002 (anderes Gesetz ...)" contradicts "gilt seit 1. Juni 1973".
23. W Befund 1 "Die Dauer ist eine Tatsache, die die Wertung nicht überstimmt" is reversed; `absperrungMitStichtag` docstring "nach dem 16. Mai 1923 ... zulässig zu prüfen" is garbled; Befund 2 omits "aus Gründen der Treibjagd".

## Independent reading vs model
| Definition | Step 1 (text only) | Model | Agree |
|---|---|---|---|
| istNachtzeit | 20:00–6:00, endpoints not stated; 5:59 night | [20:00, 6:00) as Lesart | yes |
| bewilligungGreift | final permit lifts ban; not before | final + grund ja: ja; else offen/nein | partly (7, 8) |
| nachtarbeitStehtNichtEntgegen | day, permit, or Abs 5 (danger and supply lines), for all work time | start time only, danger only | no (1, 2) |
| nachtarbeitMitStichtag | current version from 2002 | offen before 2002 | yes |
| ueberFuenfProzentFestgestellt / kostenGrund | > 5 % sufficient; 5 % not decided | same (6 % ja, 5 % offen) | yes |
| ausnahmegrund | technical or cost | Kleene or | yes |
| grenzwertAusnahmeNichtAusgeschlossen | on application; necessary: ground and no public interest | and/not, application missing | partly (12) |
| treibjagdDauerWertung | 14 ok, 15 not | same, inclusive count | yes |
| sommermonat / sommerSperreOk | once in June–August; 31 May, 1 Sep free | same, by start day | partly (5, 18) |
| inJagdzeit | whole closure inside hunt | start day only | no (5) |
| absperrungStehtNichtEntgegen | open private path, purpose, hunt time, necessary; 3 weeks notice | hunt start day, summer, 14 days, necessary | partly (5, 6, 14, 17) |
| absperrungMitStichtag | law of 1923 | offen before 16 May 1923 | yes |

## Erledigung

| Nr. | Befund | Erledigung |
| --- | --- | --- |
| 1 | Nacht nur am Beginn geprüft | behoben: `beruehrtNachtzeit beginn ende`, ganze Arbeit (Wien) |
| 2 | § 4 Abs 5 Satz 2 fehlt | behoben: Feld `leitungen`, Beispiel, Befund (Wien) |
| 3 | § 3 Abs 7 als Ordnungsfrist | korrigiert: Verbot, nicht modelliert, mit Grund (Wien) |
| 4 | § 5 „ohne Zahl“ | korrigiert: „binnen 3 Tagen“ genannt (Wien) |
| 5 | Kärnten: nur Tag des Sperrbeginns | behoben: Sperre als Zeitraum (`sperrBeginn`, `sperrEnde`), `sperre_nach_der_jagd_nein` |
| 6 | Annahme „offen“ ohne Feld | behoben: Felder `privatwegOffen`, `ausRuecksichtAufJagd`, offen bei Nichtzutreffen |
| 7 | Bewilligung mit Rechtskraft ohne Grund | nicht geändert: bleibt `offen` als markierte Lesart; Gegenlesart im Befund offen |
| 8 | Bewilligung deckt Ort und Zeit nicht | als Annahme nicht geprüft benannt (Annahmen, Wien) |
| 9 | kein 19:59/20:00-Beispiel | ergänzt: Beispiele 19.30 bis 20.00 und 20.01; Frage 6.00 Uhr mit Lesart |
| 10 | Fünf-Prozent-Grenze nur an einer Zahl | beim Stand belassen; Befund nennt die Grenze und die offene Frage |
| 11 | `grenzwert_entgegen_nein` nur für einen Fall | behoben: allgemein für jedes `g` |
| 12 | „über Antrag“ fehlt | als nicht geprüft benannt (Docstring) |
| 13 | § 2 Abs 1–3 „keine feste Zahl“ | korrigiert: unbestimmte Begriffe und Maschinenliste; Tags je Absatz |
| 14 | Lesart: ganze Sperre bei zu langer Jagd | als Lesart markiert (Annahmen, Befund) |
| 15 | Hypothese „Dauer = nein“ | bestehen gelassen: verknüpft die Dauer mit der Sperre; Lesart markiert |
| 16 | Header „jede Funktion“ bei `offen` | korrigiert: nur die Funktionen mit Datum |
| 17 | § 2 Abs 2 „keine Rechtsfolge“ zu stark | korrigiert: `ja` heißt nur Abs 1; Abs 3 im Nicht-modelliert |
| 18 | Einmal im Monat nicht benannt | Lesart je Weg und Kalenderjahr benannt; September-Beispiel `sommer_september_erlaubt` |
| 19 | Frage ohne „keine Genehmigung“ | Frage nennt die Umstände (ohne Bewilligung, ohne Gefahr) |
| 20 | Verweis § 2 Abs 4 für § 3 | korrigiert: § 3 Abs 5 lit b mit Verweis auf § 2 Abs 4 Satz 2 |
| 21 | „Beispiel mit Grund“ | korrigiert: allgemeiner Satz, Docstring angepasst |
| 22 | Geltungsbeginn widersprüchlich | korrigiert: Gesetz seit 1973, Modell ab 2002 |
| 23 | Kärnten: Satzumkehr und Doppelungen | korrigiert: Befunde und Docstrings neu gefasst |

Offen geblieben: Befund 7 (Bewilligung ohne Grund) und Befund 8 (Geltung der Bewilligung für Ort und Zeit) sind als Lesart
ausgewiesen, nicht entschieden. Befund 15 bleibt als Lesart stehen. Die Prüfblatt-Tabellen fehlen (Schreibvorgang abgelehnt).

## Nachtrag vor der Einreichung (Durchsicht aller Paragraphen)

| Fund | Erledigung |
|---|---|
| Arbeit über Mitternacht galt als zulässig | `beruehrtNachtzeit` erfasst `ende < beginn`; Beispiel ergänzt |
| Rechtsprechung zum Kärntner Gesetz fehlte | VwGH 86/06/0009, KLVwG-2483/29/2019 und KLVwG-123/7/2020 im Kopf; Verhältnis zu § 1 genannt |
| § 3 Abs 7 falsch begründet, Einstellung nach § 5 fehlte | Abschnitt „Nicht modelliert“ berichtigt |
| Fragen zu 5.30 und 6.00 Uhr zu weit formuliert | Antworten eingeschränkt |
