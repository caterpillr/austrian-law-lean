# Review: SbgSUVW/Wohnen, VbgSKZG/Zuschuss, Fragen/Sozialunterstuetzung2 (gegen die zwei RIS-Texte, Stand 31.12.2026)

## Funde (Datei, Deklaration: Text | Modell | Klasse | Sicherheit)
1. Zuschuss.lean `voraussetzungen`, Annahmen Z.48, Befunde Z.43: § 4 Abs 3 knüpft an die Weitergabe der STROMKOSTEN („Geben die begünstigten Personen die Stromkosten an andere Personen weiter“) | `weitergegeben` = „ob der Zuschuss weitergegeben wurde“; Kosten weiter, Zuschuss nicht -> false -> `ja` statt `nein` | Klasse 1 | sicher.
2. Zuschuss.lean `geltungAm`: § 8 Abs 1 Inkrafttreten 1. April 2023 | jeder Tag davor (z. B. 1.1.2020) ergibt `ja`; die Begründung bei p8/abs1 (Verbrauchszeitraum) deckt `geltungAm` nicht | Klasse 1 | sicher.
3. Zuschuss.lean `geltungAm`, `geltung_bis_ende_2026`; Fragen `frage_vorarlberg_2027`: § 8 Abs 3 „tritt mit Ablauf des 31. Dezember 2026 außer Kraft“ | am 1.1.2027 `offen`, öffentliche Antwort „Offen“ auf „Gilt das Gesetz noch?“; richtig: Nein. Offen ist höchstens die Abwicklung (§ 5) | Klasse 1 | sicher.
4. Fragen `frage_salzburg_stadt_eine_person` (und `hoechstWohnungsaufwand`): § 4 Abs 2: nach Tod oder Heimunterbringung des Partners keine Änderung des höchstzulässigen Aufwands, wenn Wohnungswechsel nicht zumutbar | Allein Lebende: „Nein, höchstens 660“; Ausnahme fehlt (nur unter „Nicht modelliert“; weder Eingabe `.offen` noch Vorbehalt in der Antwort) | Klasse 2 | sicher.
5. Fragen `frage_salzburg_mietzins_ohne_zustimmung`: § 5 verlangt eine vereinbarte Änderung, die vom Vertrag oder von einer zulässigen Wertsicherung ABWEICHT | „Ich habe meine Miete ohne Zustimmung erhöht“ -> pauschal „Nein“; eine vertragsgemäße Wertsicherungserhöhung wäre nicht ausgeschlossen; `abweichendeAenderung = true` still gesetzt | Klasse 2 | sicher.
6. Wohnen.lean `kopfquote`: § 3 Abs 2 „Abweichend zu Abs 1“ für Bedarfsgemeinschaften | teilt immer nach Köpfen, keine Eingabe und kein Hinweis im Doc-Kommentar; für Bedarfsgemeinschaften falscher Betrag je Person | Klasse 2 | sicher.
7. Wohnen.lean `anteilUnterstuetzt`: § 3 Abs 3 Anteil „gemäß den Abs 1 und 2“ | nur Kopfzahl; gehört eine nicht unterstützte Person zur Bedarfsgemeinschaft, gilt das Verhältnis der fiktiven Wohngrundbeträge (Abs 2 Z 1) | Klasse 2 | ziemlich sicher.
8. Fragen `frage_vorarlberg_juni_2024`: § 1 Abs 2 kein Rechtsanspruch; § 3 natürliche Person, zahlungspflichtig, Zählpunkt in Vorarlberg mit Entnahme | „Bekomme ich ...? Ja“; kein Vorbehalt, als Voraussetzung nur das Lastprofil genannt | Klasse 2 | ziemlich sicher.
9. Wohnen.lean `kindZaehltFestgestellt`, `beispiel_kind_nur_eine_bedingung`: § 3 Abs 3 sagt nur, welche Kinder zusätzlich als unterstützt zählen | „Ist nur einer erfüllt, zählt es nicht“; ein selbst unterstütztes Kind im Haushalt zählt aber ohnehin (Umkehrschluss) | Klasse 3 | ziemlich sicher.
10. Wohnen.lean ebenda: „in ihrer Freizeit regelmäßig im Haushalt ... aufhalten“, „als in der Bedarfsgemeinschaft lebende und unterstützte Personen“ | Doc sagt „regelmäßig im Haushalt lebt“ und nur „unterstützte Person“ | Klasse 4 | sicher.
11. Wohnen.lean `beispiel_mehraufwand` (Doc): § 5: keine höhere Leistung für den Mehraufwand | „kein Mehraufwand“ | Klasse 4 | sicher.
12. Wohnen.lean Annahmen Z.55-56: `none` steht auch bei nicht aufgehender Teilung (`kopfquote`, `anteilUnterstuetzt`) | Aufzählung der `none`-Gründe nennt das nicht | Klasse 4 | sicher.
13. Wohnen.lean Befunde: „das Umland liegt in keiner Zeile über der Stadt“ (Sätze unten) | Satz nur für Salzburg-Umgebung; laut Tabelle wahr auch für die anderen Bezirke, aber nicht bewiesen | Klasse 3 | sicher.
14. Wohnen.lean Kopf Z.7: Text in Kraft enthält eine Tabelle | „trägt in der RIS-Fassung zwei Fassungen des § 1 Abs 2“ | Klasse 4 | ziemlich sicher.
15. Zuschuss.lean „Geltungsbeginn“: „Vor dem 1. April 2023 ... für jeden Verbrauch `nein`“ | gilt nur für Verbrauch ganz davor; 31.3.-1.4.2023 ist `offen` | Klasse 4 | sicher.

## Offene Punkte (aus den Texten nicht entscheidbar)
- Kopf Zuschuss.lean: Daten der früheren Fassung des § 4 (bis 17./ab 18. Juni 2024) stehen nicht im Text; die Frage zum Juni 2024 berührt diese Grenze.
- Ob Kinder nach § 3 Abs 3 Z 1/2 auch bei der Personenzahl der Tabelle (§ 1 Abs 2) mitzählen.
- Die Angaben zur Rechtsprechungssuche wurden nicht nachgeprüft (Wohnen.lean sagt zugleich „ohne Rechtssatz“ und „nicht abgefragt“ für § 1 Abs 2/3).

## Geprüft und richtig
- Alle 72 Tabellenwerte (6 Bezirke x 12 Zeilen) stimmen, auch Stadt Salzburg und Hallein.
- § 1 Abs 3: 50 % (eine Person), 40 % (ab zwei), ohne Rest; Hallein ohne WC 319 Euro; Tamsweg zwei Personen 429 Euro.
- § 1 Abs 4: Wohngrundbetrag als Eingabe, geht Abs 2 und 3 vor.
- § 2: min(tatsächlich, höchstens) minus Wohnbeihilfe; Beihilfe darüber `none`; Beihilfe gleich Grundlage 0.
- § 3 Abs 1 Grundregel ohne Rundung; Abs 3: beide Kinderbedingungen kumulativ.
- § 7 Abs 2: Dezember 2022 `none`, Jänner 2023 Tabelle (`Datum.le` einschließlich).
- § 3 L-SKZG: natürliche Person, zahlungspflichtig, Zählpunkt Vorarlberg, H0/HA/HF.
- § 4 Abs 1: 31.3.2023 nein, 1.4.2023 ja, 31.3.2025 ja, 1.4.2025 nein; teils/teils `offen`; Mai 2025 nein.
- § 4 Abs 2: 250 kWh = 750 Cent; angebrochene kWh `none`.
- § 8 Abs 3: 31.12.2026 gilt noch.
- Alle „…“-Zitate in beiden Dateiköpfen sind wortgleich (maschinell verglichen, Auslassung beachtet).

## Erledigung

| Nr | Klasse | Was geschah |
| --- | --- | --- |
| 1 | 1 | `VbgSKZG/Zuschuss.lean` `voraussetzungen`: Parameter heißt nun `kostenWeitergegeben` (Stromkosten), `zuschussAngemessen` gilt nur dann; Beispiel `beispiel_weitergabe` mit ohne Weitergabe `ja`. Kopf und Annahmen angepasst. |
| 2 | 1 | `VbgSKZG/Zuschuss.lean` `geltungAm`: vor dem 1. April 2023 `nein` (neues `inKraftTag`); Beispiel `geltung_bis_ende_2026`. |
| 3 | 1 | `geltungAm` ab 1. Januar 2027 `nein`; Frage `frage_vorarlberg_2027` antwortet „Nein“, die Abwicklung nach § 5 bleibt im Befund offen. |
| 4 | 2 | `Fragen/Sozialunterstuetzung2.lean`: Antwort zum 660-Euro-Fall nennt die Ausnahme des § 4 Abs 2 (nicht modelliert). |
| 5 | 2 | Frage zur Mietzinserhöhung nennt die Bedingung „vom Vertrag oder von einer Wertsicherung abweichend“. |
| 6 | 2 | `Wohnen.lean` `kopfquote`: Doc-Kommentar und Annahmen sagen, dass nur ohne Bedarfsgemeinschaft gerechnet wird (§ 3 Abs 2 nicht modelliert). Keine Änderung der Rechnung. |
| 7 | 2 | `Wohnen.lean` `anteilUnterstuetzt`: wie 6. |
| 8 | 2 | Frage zur Vorarlberg-Förderung nennt Lastprofil, Stromkosten nicht weitergegeben und „kein Rechtsanspruch (§ 1 Abs 2)“. |
| 9 | 3 | Doc: „Lesart: ist nur einer erfüllt, zählt es nicht“. |
| 10 | 4 | Doc-Wortlaut an § 3 Abs 3 angeglichen („aufhält“, „hilfesuchenden Person“). |
| 11 | 4 | Doc von `beispiel_mehraufwand`: „Der Ausschluss greift“. |
| 12 | 4 | Annahmen: `none` auch bei nicht aufgehender Teilung genannt. |
| 13 | 3 | Befund: Umland-Satz nur für Salzburg-Umgebung behauptet (Satz bewiesen nur dort). |
| 14 | 4 | Kopf: Tabelle gilt in der aktuellen Fassung seit 19.1.2023; keine „zwei Fassungen im Text“. |
| 15 | 4 | Geltungsbeginn: „nein“ nur für Verbrauch ganz vor dem 1.4.2023; der 1.4.2023 selbst liegt im Zeitraum. |

Offen bleibt (siehe Funde „Offene Punkte“): die frühere Fassung des § 4 (bis 17.6.2024) ist nicht gelesen; ob Kinder nach § 3 Abs 3 auch bei der Personenzahl der Tabelle mitzählen, ist nicht entschieden (die Tabelle zählt alle Personen im Haushalt, siehe Befund).
