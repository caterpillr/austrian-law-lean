# Review: Verwaltungsvollstreckung und Einziehung (VVG, VEG, KraftlG)

## Eigene Antworten (Schritt 1; vor den Sätzen und Befunden, nur Signaturen und einzelne Kurzkörper gesehen)
| Frage | Antwort aus dem Text |
| --- | --- |
| (a) § 5 Abs 3 VVG am 1. 3. 2026 | 2 000 € und Haft 4 Wochen je Fall (soweit nichts anderes bestimmt), Haft gesamt höchstens 1 Jahr, nur wenn verhältnismäßig |
| (a) am 31. 12. 2021 und 2008 | 726 € und Haft 4 Wochen (`NOR40095510`; bis 4. 1. 2008 `NOR40024062`). `NOR40227355` (ohne Haft) ist **nie** in Kraft getreten (Kopf „01.01.2022 31.12.2021“) |
| (b) § 10a Abs 3, 4 | Entscheidung binnen 1 Woche, außer die Anhaltung endet vorher; Hemmung bei Mängelauftrag. Ab über 4 Monaten Haft Prüfung, dann alle 4 Wochen; entfällt, soweit schon Beschwerde nach Abs 1 |
| (c) § 7 VEG: 10 000 / 10 000,01 / 2 × 5 000 € | 1 Jahr / 5 Jahre / 1 Jahr. § 9 Satz 2 bei genau 10 000 €: nicht „unter die Grenze“ gefallen, höchstens offen |
| (c) § 11 Abs 4, Edikt 15. 1. 2026 | 15. 4. noch nein („erst nach Ablauf“); ab 16. 4. nicht mehr gesperrt, aber nicht schon „ja“ |
| (d) KraftlG §§ 7, 8, 14 Abs 2 | 1 Jahr / 2 Monate / 6 Monate; ab Ediktsdatei (Z 1: ab Anzeiger; Lagerschein: ab Tag nach Lagerzeit); Verlustanzeige März → 31. 5., Dezember → Ende Februar |
| (e) Ende an freien Tagen | VEG, KraftlG: eigener Text schweigt (Außerstreit: allgemeine Regeln); VVG: § 10 Abs 1 → AVG I. Teil (§§ 32, 33) |

## Befunde
### Klasse 1 (falsches Ergebnis oder Zitat)
1. `VVG/Zwangsmittel.lean`: Kopf, Geltungsbeginn, Befunde, `zwangsgeldHoechstCent`, `haftAlsZwangsmittelZulaessig`, `Fragen:frage_haft_2021`. Text bis 31. 12. 2021 (`NOR40095510`, liegt in `.ris-cache`): „durch Geldstrafen oder durch Haft“, „an Geld den Betrag von 726 Euro, an Haft die Dauer von vier Wochen“. Der Code hält `NOR40227355` für diese Fassung, behauptet „kennt keine Haft“, „Haft erst seit 2022“ und liefert `none`/`.offen`. Eingabe 15. 1. 2021: Haft = `.ja`-fähig (Antwort der Frage falsch), Höchstbetrag 726 €.
2. `VVG:geldstrafeZulaessig .eingetragenePersonengesellschaft` = `.offen`, Docstring/Befunde „als Ausnahme genannt“. § 5 Abs 4: „gegen juristische Personen mit Ausnahme der Körperschaften des öffentlichen Rechts **und eingetragene Personengesellschaften** zulässig“: Akkusativ, sie hängen an „gegen“ und sind erfasst (Vorfassung 2002: „gegen juristische Personen, Personengesellschaften des Handelsrechts und … mit Ausnahme der Körperschaften“). Richtig: `.ja`. Auch `geldstrafe_akteure` ändern.
3. Sicheres `.ja` trotz nur notwendiger Bedingungen: `zwangsgeldBetragZulaessig` (≤ Deckel; § 2 Abs 1, § 5 Abs 2 bleiben), `haftAlsZwangsmittelZulaessig` ab 2022 („nur angedroht und verhängt werden, wenn und soweit …“), `VEG:einziehungZulaessig` (§ 11 Abs 3, 4: Edikt und drei Monate), `KraftlG:kraftloserklaerungZulaessig` (§ 12 Abs 1: Unterbrechung bei Klage, § 10 Abs 1: Einstellung, § 11). Beispiel: Ablauf am 16. 9. 2026 bei anhängiger Klage → Code `.ja`, Text: unterbrochen.
4. `Fragen:frage_sparbuch_anmeldung`: Ein Sparbuch ist nicht ohne Weiteres Urkunde nach § 7 Z 1 (§ 6 Abs 2 und § 14 Abs 1 nennen Einlagebücher eigens; die Frage sagt nicht „auf den Inhaber lautend“). Sonst gilt Z 3, sechs Monate, und am 16. 3. 2027 ist die Frist um. Antwort höchstens „Offen“. Außerdem meldet sich nach § 10 Abs 2 ein Dritter, nicht der Verlierer (Antragsteller), und verspätete Anmeldungen vor dem Beschluss „sind zu prüfen“.
5. `Fragen:frage_einziehung_ein_jahr`: Frage „im Mai 2025“, Satz nimmt den 1. Mai; bei Erlag am 20. 5. 2025 ist am 2. 5. 2026 „Nein“. „Darf … einziehen? Ja“ übergeht § 11 Abs 3, 4 („erst nach Ablauf von drei Monaten ab der Kundmachung“). Antwort: Offen.
6. `KraftlG:kraftloserklaerbar .aehnlicheMarke` = `.offen`. § 2 Abs 2 Z 4 schließt „Karten und Marken des täglichen Verkehrs wie …, Speisemarken und ähnliches“ aus; Ähnliches ist mit ausgeschlossen (`.nein`), offen lässt der Text nur, ob etwas ähnlich ist.

### Klasse 2 (fehlende Bedingung oder Fassung)
7. `VVG:entscheidungRechtzeitig`: es fehlen „es sei denn, die Anhaltung … hätte vorher geendet“, die Hemmung beim Auftrag nach § 13 Abs 3 AVG und der Stichtag 2022. Haft endet am Tag 3, Entscheidung am Tag 30 → Code `.nein`.
8. `VVG:ueberpruefungFaellig`: es fehlt § 10a Abs 4 letzter Satz „Diese Überprüfung hat zu entfallen, soweit eine Beschwerde gemäß Abs. 1 bereits eingebracht wurde.“ (mit Beschwerde → Code `true`); kein Stichtag 2022.
9. `VVG:haftDauerZulaessig`, `haftGesamtZulaessig`: `false` ohne „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist“ (Abs 3); die Jahresgrenze gilt erst ab 2022, wird aber auf jedes Datum angewandt (Haft 2019 über 13 Monate → `false`).
10. `VVG:unmittelbarerZwangZulaessig .ja` = `.nein`: Text „auf andere Weise nicht **oder nicht rechtzeitig** möglich“ und „Sofern die Gesetze nicht anderes bestimmen“. Anderer Weg möglich, aber zu spät → Code `.nein`, Text erlaubt (Eingabe mindestens als „rechtzeitig möglich“ benennen).
11. `VEG:wertNachFristSofort`: § 9 Satz 2 verlangt „nach Ablauf der Frist von einem Jahr“ und ein Fallen „unter die Grenze“ (vorher darüber). Die Funktion kennt weder Zeitpunkt noch Ausgangswert: Wert 5 € am Erlagstag → `.ja`.
12. Fristregime (`KraftlG:anmeldungFristgerecht`, `kraftloserklaerungZulaessig`, `VEG:vorschussRechtzeitig`, `sachverwahrnisRechtzeitig`): Beide Verfahren sind außerstreitig (§ 1 Abs 2 KraftlG, § 1 Abs 1 VEG); § 23 Abs 1 AußStrG (zitiert in `EO/Pfandrecht88.lean`) verweist auf die ZPO-Fristen, also § 126 Abs 2 ZPO (`Regel.zpo126`), nicht AVG/Art 5. Unterschied: Ende am 24. 12. rückt nach ZPO nicht (Code `.offen`); am Samstag sicher verlängert (VEG-Code `.offen`).
13. `KraftlG:geltungAb2005`: „§ 6 und § 8 … (§ 19 Abs 3 und 4)“ ist falsch: §§ 6, 8 richten sich nach § 19 **Abs 5** (Datum der Entscheidung), §§ 1, 11, 12 nach Abs 4 (Antrag nach 31. 12. 2004). Antrag Dezember 2004, Edikt 2005: § 12 alt, Code rechnet neu.
14. `KraftlG:zahlungssperreWirkt`: nur Zustellung (Text auch Anzeiger/Kennenmüssen), `true` auch nach Einstellung oder Kraftloserklärung („Dieses Verbot dauert so lange, bis …“); Ausnahmen Satz 3, 4 und § 17 Abs 1 fehlen.
15. COVID-Zweige (`anspruchVerjaehrt`, `einziehungZulaessig`, beide KraftlG): jede Frist, die 2020 berührt, bleibt **für immer** `.offen`: `anspruchVerjaehrt ⟨1996,5,1⟩ ⟨2090,1,1⟩`. Eine Hemmung oder Unterbrechung von 2020 endet; offen nur bis zum spätestmöglichen Ende.

### Klasse 3 (Formulierung)
16. `VEG:einziehungAusgesprochenZulaessig`, `fristStufe`: am letzten Fristtag `.offen` („erst nach Ablauf“ → `.nein`, wie `KraftlG` es am letzten Tag selbst tut).
17. VEG-Befunde: „erst dann, wenn keine Hemmung nach § 8 besteht“ (`vorzeitigEinziehbar` hat keinen solchen Parameter); „genau bis 10 000 Euro“ statt „genau bei“; Eingabe heißt `verlaengert`, nicht `gehemmt`; Docstring `vorschuss_frist` „über ein Wochenende“, aber 8. 7. ist Mittwoch ohne Verschiebung.
18. VVG-Befunde nennen `zwangsgeldHoechstCent_vor_2022` (heißt `zwangsgeld_vor_2022`). KraftlG-Befund „sagt nicht, ob … geprüft wird: § 10 Abs 2 sagt, sie ‚sind zu prüfen‘“ widerspricht sich. `ueberpruefungFaellig`: „nach dem Tag, an dem das vierte Monat überschritten wurde“ lässt auch erst den 3. 7. zu.

## Geprüft ohne Befund
- VVG: Zitate § 5 Abs 1, 3, 4, § 10 Abs 1, § 10a Abs 3, 4, § 11 Abs 3, 4, § 13 Abs 8 wörtlich; 2 000/2 000,01 €, 10 %, Basiszins + 2 Punkte, § 2 Abs 2.
- VEG: Zitate § 3 Abs 2, §§ 7, 8, 9, § 11 Abs 4, § 13 Abs 1, § 15 Abs 1, § 18 Abs 1 wörtlich; Wertgrenze, Summe, 30 Jahre.
- KraftlG: Zitate §§ 1, 2 Abs 2, 7, 8, 9, 12 Abs 2, 14 Abs 2 wörtlich; Fristlängen, Verlustanzeige-Ende, Lagerzeit-Beginn.
- Fragen: `frage_zwangsgeld_hoechst`, `frage_zwei_teile`, `frage_kraftlos_zu_frueh`, `frage_verlustanzeige_zu_spaet`.
