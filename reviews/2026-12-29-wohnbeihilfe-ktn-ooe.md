# Semantische Prüfung: Wohnbeihilfe Kärnten (K-WBHG §§ 6 bis 9) und Oberösterreich (Verordnung 2012 §§ 2 bis 4)

Geprüft gegen den RIS-Volltext; Rechtsprechung nicht abgefragt. Ko = `KtnWBHG/Beihilfe.lean`, Oö = `OoeWBVO/Beihilfe.lean`, Fr = `Fragen/WohnbeihilfeKaernten.lean`. Format: Klasse · Stelle · Text · Modell · Vorschlag.

## Klasse 1
- 1 · Oö `hoehe`, `Wohnung.neuvermietung` · § 2 Abs 3a: „bei Neuvermietung … nicht höher als 7 Euro, bzw. bei Neuvermietung ab 1. Jänner 2023 nicht höher als 8 Euro“ · prüft nur > 8. Eine Neuvermietung vor 2023 mit 7,50 Euro/m² (nicht gemeinnützig) erhält eine Leistung. · Zeitpunkt der Neuvermietung als Eingabe (vor/ab 1. 1. 2023), Grenze 7 bzw. 8; Grenzbeispiele für beide.
- 1 · Oö `hoehe` · § 2 Abs 3a: „nur dann gewährt, wenn …“ (steht unabhängig vom zumutbaren Aufwand fest) · Neuvermietung wird erst geprüft, wenn `zumutbar` einen Wert hat. 1.000 Euro/Monat, 45 m², 600 Euro, Neuvermietung, `.offen` ergibt `nichtGeregelt` statt nein. Der Docstring nennt die umgekehrte Reihenfolge. · Ausschluss vor `zumutbar` prüfen, Beispiel mit `.offen`.
- 1 · Fr `frage_ooe_dreipersonen_36000` · § 2 Abs 3a (8 Euro/m²) · „Ja, etwa 68,70 Euro“ bei 1.000 Euro für 80 m² (12,50 Euro/m²). Bei nicht gemeinnütziger Neuvermietung lautet die Antwort Nein; die Frage nennt diese Annahme nicht (`neuvermietung := false` steht nur im Satz). · In Frage oder Antwort sagen: keine Neuvermietung oder gemeinnützige Bauvereinigung.

## Klasse 2
- 2 · Oö Kopf, Lesart „Gewichtung“ · § 4 Abs 3 Z 4 und 5: „bei einem Kind, das …“, „bei im Beruf befindlichen Personen …“ · schreibt dem Text die Wörter „je Kind“ und „die Person“ zu; beide stehen dort nicht. · Wörtlich zitieren oder ohne Anführungszeichen umschreiben.
- 2 · Oö `Haushalt.erwerbsgemindert` · § 4 Abs 3 Z 5: nur „im Beruf befindliche“ Personen und „Personen im Ruhestand, bei denen“ die Minderung „bereits während der Dauer der Berufsausübung festgestellt wurde“ · Feld zählt jede Person mit mindestens 60 %. · Bedingungen in den Feldtext.
- 2 · Oö Kopf „Geltungsbeginn“ · Art. II zu 79/2025: die Fassung 109/2024 gilt für Zeiträume, die „vor dem 1. Jänner 2026“ beginnen · „für 2026 die Fassung LGBl. Nr. 109/2024, nicht die aus LGBl. Nr. 79/2025“, danach das Gegenteil. · Satz berichtigen: 109/2024 für Beginn vor 2026.
- 2 · Ko Kopf „Geltungsbeginn“ · Anlage 1 enthält drei Übergangsregeln (82/2024: ab 1. 1. bzw. 1. 4. 2025; 30/2025: Weiterbezug nach K-WBFG 2017 im Jahr 2025; 86/2025: ab 1. 1. 2026) · „Art. I in der Fassung LGBl. Nr. 82/2024, Art. II und III ab 1. Jänner 2026“ gibt das nicht wieder. · Die drei Regeln getrennt nennen.

## Klasse 3
- 3 · Oö `zumutbar` · § 4 Abs 1 · `.nein` (keine Untergrenze) ergibt wie `.offen` `none`; bei `.nein` wäre der negative Wert zu rechnen. · `.nein` rechnet `a - z`.
- 3 · Oö `hoehe` · § 2 Abs 3: höchstens 300 Euro · bei `.offen` auch dann `nichtGeregelt`, wenn beide Lesarten 300 ergeben (6 Personen, 120 m², Aufwand ≥ 444 Euro, ohne Einkommen). · Beide Lesarten rechnen; bei gleichem Ergebnis dieses ausgeben.
- 3 · Oö Kopf, Lesart „Negativer zumutbarer Aufwand“ · — · „Voreinstellung `.offen`“: `untergrenze` hat keine Voreinstellung. · Streichen.
- 3 · Oö Kopf, Lesart „Neuvermietung“ · § 3 Abs 3 (Pensionsbonus: 4,70) · „3,70 Euro je m² höchstens“. · „höchstens 4,70“.
- 3 · Oö `Wohnung.aufwand` · § 3 Abs 1: „ohne sonstige Zuschüsse“, abzüglich §§ 21, 24 MRG „oder des § 14 Abs. 1 Z 6 und 7 WGG“ · Feldtext nennt nur §§ 21, 24 MRG. · Zuschüsse und WGG ergänzen.
- 3 · Oö `Ausgang.leistung` · § 4 Abs 5: Studierende ohne Studienbeihilfe und Schüler „eine um 50 % verminderte Wohnbeihilfe“ · volle Leistung; nur im Kopf als nicht modelliert genannt. · Als Annahme an `hoehe` und in den Fragen nennen oder als Eingabe führen.
- 3 · Fr `frage_ooe_allein_12000_offen` · § 4 Abs 1 · Alternative heißt „nicht berechnet werden kann“; der Wortlaut ergäbe rechnerisch einen negativen Aufwand (dann bis 300 Euro). Frage nennt weder 45 m², 600 Euro, keine Pension noch keine Neuvermietung (bei dieser: Nein). · Angaben in die Frage, Alternative richtig nennen.
- 3 · Ko `betriebskostenunterstuetzung` · § 4 Abs 1 Z 5: „(Mit-)Eigentümer oder … Fruchtgenussberechtigte oder Inhaber eines Wohnrechtes“ · „Nur bei Eigentum an der Wohnung (Eingabe durch den Aufrufer)“: eine solche Eingabe gibt es nicht, und der Kreis ist weiter. · Als Annahme formulieren, Kreis nennen.
- 3 · Ko `zumutbarWohnBK` · § 6 Abs 7: je minderjährigem Kind oder Menschen mit Behinderung · „steigen je Person um 200 Euro“. · „je Kind oder Mensch mit Behinderung“.
- 3 · Ko `Antrag.kinderUndBehinderte` · § 6 Abs 7 „minderjähriges Kind“, § 3 Z 5 (Familienbeihilfe, regelmäßig in der Wohnung) · „haushaltsangehörige Minderjährige“. · „minderjährige haushaltsangehörige Kinder (§ 3 Z 5)“.
- 3 · Ko Kopf „Nicht modelliert“ · § 8 Abs 2 tatsächliche Kosten, Abs 3 Todesfall, Abs 4 Valorisierung · „§ 8 Abs 2 bis 4 (Todesfall, …)“, obwohl Abs 2 in der Deckelung umgesetzt ist. · „§ 8 Abs 3 (Todesfall), Abs 4 (Valorisierung)“.
- 3 · Ko `wbAusBetrag_bereich` · § 6 Abs 8 · Docstring „zwischen 5 und 500 Euro“; der Satz beweist nur ≤ `obergrenze`. · Satz über `wohnbeihilfe` mit 500 ergänzen oder Docstring ändern.

## Klasse 4
- 4 · Ko `Antrag` · § 6 Abs 5: „61,54% des vereinbarten Mietzinses“ · Pauschalmiete fehlt, obwohl eine einfache Rechenregel. · Als Eingabe modellieren.
- 4 · Ko/Oö Beispiele · § 6 Abs 4 und § 2 Abs 3a · kein Beispiel genau bei 11,66 bzw. 8 Euro/m²; die Lesart „tatsächliche Fläche“ (Ko) ohne Unterschiedsbeispiel. · Ergänzen.

## Drei Fälle je Gesetz (Bewilligungsbeginn 2026, übrige Voraussetzungen erfüllt)
| Fall | aus dem Text | Modell |
|---|---|---|
| Ko (a): 1 Person, 45 m², 400 + 100 Euro, 1.000 Euro | 325 Euro | 325 Euro |
| Oö (b): 3 Personen, 80 m², 1.000 Euro, 3.000 Euro/Monat, keine Neuvermietung | 277,50 − 208,80 = 68,70 Euro | 68,70 Euro |
| Oö (b) als Neuvermietung, nicht gemeinnützig | nein (12,50 > 8) | `neuvermietungZuHoch` |
| Oö (c): 1 Person, 45 m², 600 Euro, 1.000 Euro/Monat, Untergrenze offen, keine Neuvermietung | offen: 166,50 oder 300 Euro | `nichtGeregelt` |
| Oö (c) als Neuvermietung, nicht gemeinnützig | nein | `nichtGeregelt` (abweichend) |

Stufen und Grenzen (Ko zumutbar bei 1.000/1.200/1.400/1.600/1.800/2.000 Euro: 0/60/140/240/360/500; 5, 500, 11,66 sowie Oö 7 und 300) stimmen.

In den drei Grundfällen stimme ich dem Modell zu; bei Neuvermietung in Fall (c) und bei Neuvermietungen vor 2023 nicht.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (Oö `hoehe`, Neuvermietung vor 2023 mit 7 Euro) | `Wohnung.neuvermietungAb2023` als Eingabe, Grenze 7 vor und 8 ab 2023; Beispiele beider Seiten (`OoeWBVO/Beihilfe.lean`) |
| 1 (Oö `hoehe`, Reihenfolge) | Ausschluss bei Neuvermietung steht vor der Untergrenze; Docstring und Kopf angepasst |
| 1 (Fragen, dreipersonen) | Frage nennt „keine Neuvermietung“ |
| 2 (Gewichtung Z 4, 5) | Kopf ohne wörtliche Anführung, Lesart beschrieben |
| 2 (Erwerbsgemindert) | Feldtext nennt die Bedingungen des Z 5 |
| 2 (Geltungsbeginn Oö) | Satz berichtigt: 109/2024 für Zeiträume vor 2026, 79/2025 für 2026 |
| 2 (Geltungsbeginn K-WBHG) | die drei Übergangsregeln der Anlage 1 einzeln genannt |
| 3 (`.nein` bei zumutbar) | `.nein` rechnet den negativen Wert; `.offen` gibt `none` |
| 3 (Lesart Pensionsbonus, Wortlaut) | „höchstens 4,70 Euro je m²“ |
| 3 (Oö `aufwand`) | Feldtext nennt Zuschüsse und § 14 Abs 1 Z 6 und 7 WGG |
| 3 (Oö § 4 Abs 5, Studierende) | im Kopf als nicht modelliert genannt; offen, siehe PR.md |
| 3 (Frage 12 000 Euro) | Annahmen genannt, Alternative richtig beschrieben |
| 3 (K-WBHG Eigentum) | Kreis nach § 4 Abs 1 Z 5 genannt, Aufrufer prüft |
| 3 (K-WBHG Kinder) | Begriff nach § 3 Z 5 und § 6 Abs 7 genannt |
| 3 (K-WBHG Nicht modelliert) | § 8 Abs 3 und Abs 4 getrennt genannt |
| 3 (`wbAusBetrag_bereich`) | Docstring an die Obergrenze angepasst |
| 4 (Pauschalmiete § 6 Abs 5) | nicht modelliert, mit Begründung; keine Eingabe |
| 4 (Beispiele an den Grenzen) | Grenzbeispiele für 7 Euro und 8 Euro je m² (Oö), 5 Euro (K-WBHG); für 11,66 Euro je m² steht nur ein Fall über der Grenze, kein Fall genau darauf |

Fall Oö (c) als Neuvermietung, nicht gemeinnützig, gibt jetzt `neuvermietungZuHoch` (Ausschluss vor der Untergrenze).
