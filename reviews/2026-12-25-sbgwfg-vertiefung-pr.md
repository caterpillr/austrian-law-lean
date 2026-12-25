# Zweites Review: Salzburger Wohnbauförderungsgesetz 2025, Vertiefung (§§ 3, 11, 12, 17 bis 19, 23 bis 27, 29, 31 bis 34, 37, 39, 49 bis 51)

Inoffiziell, keine Rechtsauskunft.

Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten und Grenztage nur aus dem Gesetzestext, den
Fragen und den Signaturen, dann Vergleich mit dem Modell. Frühere Fassungen der §§ 25 und 27 wurden verglichen. Kein Build; alle
Gegenbeispiele sind am Code von Hand nachgerechnet.

Rechtsprechung: Abfragen mit einzelnen Suchworten bzw. ohne UND wiederholt (Justiz, VwGH, VfGH, LVwG: ‚S.WFG‘,
‚Wohnbeihilfe‘, ‚Wohnbauförderungsgesetz‘, ‚Wohnbeihilfe Salzburg‘, ‚Wohnbauförderung Salzburg‘; dazu Entscheidungstexte Justiz
‚Salzburger Wohnbauförderungsgesetz‘, 7 Treffer). Die Treffer zum Salzburger Recht betreffen aufgehobene Gesetze und andere
Regeln (etwa OGH 10 Ob 29/22w zum Miet-Kauf nach § 38 S.WFG 1990). Bei den VwGH-Rechtssätzen zu ‚Wohnbeihilfe‘ (111 Treffer)
wurden nur die ersten 50 nach den Normen gesichtet; darunter war kein Salzburger Wohnbaugesetz. Keine Entscheidung zu den Funden
unten gefunden.

## Falsche Ergebnisse (Klasse 1)

### 1. Wohnbeihilfe ab dem Monatsersten des Antragsmonats gilt als rückwirkend

`AustrianLawLean/SbgWFG/Wohnbeihilfe.lean`, `rueckwirkendZulaessig`.
§ 34 Abs 1 Satz 1: „frühestens ab Beginn des Monats gewährt werden, in dem das Ansuchen gestellt wird und die
Hauptwohnsitzmeldung für die betreffende Wohnung vorliegt“.

Gegenbeispiel: Antrag am 20. März 2026, Beginn 1. März 2026, keine Glaubhaftmachung:
`rueckwirkendZulaessig ⟨2026,3,1⟩ ⟨2026,3,20⟩ .nein = .nein`. Nach Satz 1 ist dieser Beginn ohne weiteres zulässig. Die Funktion
widerspricht damit `fruehesterBeginn` im selben Modul.

Umgekehrt gibt sie `ja` für jeden Beginn ab dem Antragstag, auch wenn die Hauptwohnsitzmeldung erst Monate später vorliegt
(Klasse 2).

Vorschlag: die Meldung als Eingabe; `ja`, wenn der Beginn nicht vor `fruehesterBeginn antrag meldung` liegt; nur davor die
Sechsmonatsgrenze und die Glaubhaftmachung. Ob die Meldung auch bei Rückwirkung vorliegen muss, als offene Lesart führen. Sätze
für den 1. des Antragsmonats und den letzten Tag des Vormonats ergänzen.

### 2. Mietwohnung: Die Aufkündigung durch den Zuschussempfänger fehlt

`AustrianLawLean/SbgWFG/Vertrag.lean`, `z4Erfuellt`, `Grund.alteNichtAufgegeben`.
§ 39 Abs 1 Z 4: „innerhalb von sechs Monaten ab Androhung weder die Mieter das Recht an der bisherigen Wohnung aufgegeben noch die
Zuschussempfänger das Mietverhältnis aufgekündigt haben“.

Nur die erste Hälfte ist Eingabe. Gegenbeispiel: Androhung 1. April 2027, der Vermieter (Zuschussempfänger) kündigt das
Mietverhältnis im Mai 2027 auf: `z4Erfuellt true (some ⟨2027,4,1⟩) false false ⟨2026,3,2⟩ 12 ⟨2027,10,4⟩ = .ja`, obwohl die
Auflösung nicht ausgesprochen werden darf.

Vorschlag: Eingabe `aufgekuendigt` (bei Mietwohnungen innerhalb der sechs Monate schließt sie aus), mit Satz. Außerdem hat
`aufgegeben` keinen Tag: Eine Aufgabe erst nach Ablauf der sechs Monate ergibt `nein`; das als Annahme nennen oder den Tag führen.

### 3. „Bis zum fünften Jahr“: Die ersten Wochen des fünften Jahres sind fest auf „voll“ gesetzt

`AustrianLawLean/SbgWFG/Rueckzahlung.lean`, `nichtRueckzahlbar`, `betrag`, `sprung_nach_fuenf_jahren`, Lesart und Befund.
§ 19 Abs 1 Z 1 lit a: „in voller Höhe bis zum fünften Jahr, danach anteilig“.

Das Modell lässt das fünfte Jahr offen, rechnet aber mit vollendeten Monaten und `monate ≤ 48`. `monate = 48` umfasst auch die
Tage nach dem vierten Jahrestag, die schon im fünften Jahr liegen. Gegenbeispiel: Auszahlung 1. Jänner 2021, Auflösung
15. Jänner 2025: `monate = 48`, Ergebnis fest der volle Zuschuss. In der engen Lesart (voll nur bis zum Beginn des fünften Jahres)
wären es 84 %. Am oberen Ende ist ebenso der fünfte Jahrestag selbst schon fest anteilig.

Vorschlag: die Grenzen am Tag prüfen (voll bis `auszahlung.plusMonate 48`, offen bis `auszahlung.plusMonate 60`, danach
anteilig) und Sätze für beide Jahrestage und den Tag danach.

### 4. § 50 Abs 4 („können“, „keine Schlechterstellung“) wird zu einem festen „gilt“

`AustrianLawLean/SbgWFG/Vertrag.lean`, `gilt2025`.
§ 50 Abs 4: §§ 19 Abs 2 Z 2 und 39 „können auch auf noch aufrechte Förderverträge nach früheren Wohnbauförderungsgesetzen
angewendet werden, sofern dadurch keine Schlechterstellung für die Förderungsnehmer eintritt“.

`gilt2025 .kuendigung ⟨1995,1,1⟩ = true` und `gilt2025 .rechtsnachfolge ⟨1995,1,1⟩ = true`. Für Verträge nach Gesetzen vor dem
S.WFG 2015 ist das nach Abs 4 nur eine Befugnis unter einer Bedingung; dass Abs 1 sie ebenfalls erfasst, steht nicht fest (sonst
bliebe für Abs 4 bei ihnen nichts zu regeln). Auch die übrigen Bestimmungen der Z 1 geben für beliebig alte Tage `true`.
„Nicht modelliert“ nennt Abs 4, die Funktion antwortet aber trotzdem mit Ja.

Vorschlag: vor Inkrafttreten des S.WFG 2015 (Datum am RIS belegen) `offen` (Ergebnistyp `Wertung`), oder die Funktion auf das
Gesetz der Förderung statt auf den Tag stellen.

### 5. Wohnheime: Das Übergangsfenster des § 50 Abs 1 Z 3 fehlt

`AustrianLawLean/SbgWFG/Mietwohnung.lean`, `wohnheimFoerderbar`.
§ 50 Abs 1 Z 3: „Bei Objektförderungen, die bis 31. Jänner 2025 beantragt werden, ist das Salzburger Wohnbauförderungsgesetz 2015
anzuwenden, wenn der … Baubeginn … bis 31. Mai 2025 erfolgt.“ Wohnheime sind Objektförderung (§ 3 Abs 1 Z 14).

`errichtungFoerderbar` gibt in diesem Fenster `none`, `wohnheimFoerderbar` hat keinen Baubeginn und antwortet:
`wohnheimFoerderbar ⟨2025,1,15⟩ .bautraeger true none ⟨2024,1,1⟩ = some .ja`, auch wenn im März 2025 gebaut wird.

Vorschlag: Parameter `baubeginn`, `objektfoerderungNachAltemRecht` verwenden, Satz dazu.

## Unehrliche Aussagen (Klasse 2)

### 6. Fragen nennen die entscheidende Annahme nicht

`AustrianLawLean/Fragen/WohnbaufoerderungSalzburg.lean`.

* `frage_eigenanteil`: Die 187,50 € hängen am zumutbaren Satz von 20 % (§ 32 Abs 3, Verordnung). Die Antwort nennt ihn nicht.
* `frage_eineinhalbfach`: gilt nur beim nicht rückzahlbaren Zuschuss (§ 19 Abs 1 Z 1); beim Darlehen ist nach Z 2 nur der offene
  Betrag zurückzuzahlen. Die Antwort beginnt ohne diese Bedingung mit „Ja“.
* `frage_kaution`: gilt für nach dem S.WFG 2025 geförderte Wohnungen. Für vorher geförderte bleibt nach § 50 Abs 1 das S.WFG 2015;
  § 25 steht nicht in der Liste der Z 1. Die meisten geförderten Wohnungen sind älter.
* `frage_rueckzahlung_eigentum`: Wer nach zehn Jahren auflöst, hat eine Förderung nach altem Recht; § 19 Abs 1 Z 1 gilt dafür
  (§ 50 Abs 1 Z 1), die angenommene Förderungsdauer von 25 Jahren ist aber eine Annahme und gehört in die Antwort.

### 7. „Geltungsbeginn“ in `Mietwohnung.lean` verspricht zu viel

Der Kopf sagt, „Die Funktionen nehmen den Tag des Vertrags oder Ansuchens als `stichtag` und geben für die Zeit vor 2025 `none`“.
Das tun nur `errichtungFoerderbar`, `hausstandBefristungJahre`, `wohnheimFoerderbar` und `sanierungFoerderbar`.
`vermietungZulaessig`, `befristungZulaessig`, `kautionZulaessig`, `mietkaufMoeglich`, `finanzierungsbeitragZulaessig` und
`bankgarantieNoetig` haben keinen solchen Tag und antworten nach neuem Recht auch für Altförderungen
(`mietkaufMoeglich true ⟨2010,1,1⟩ ⟨2019,1,1⟩ = true`). Vorschlag: Satz berichtigen und die Annahme „Förderung nach dem
S.WFG 2025“ bei diesen Funktionen nennen.

## Fehlende Prüfungen (Klasse 3)

8. § 6 Abs 1 („Die … erforderlichen behördlichen Genehmigungen, Bewilligungen udgl müssen vorliegen.“): `errichtungFoerderbar`,
   `wohnheimFoerderbar` und `sanierungFoerderbar` geben `ja` bzw. `true`, ohne danach zu fragen; „Nicht modelliert“ nennt nur
   Abs 3. Eingabe ergänzen oder ausweisen.
9. `gilt2025 .wohnbeihilfe34` und der Kopf von `Wohnbeihilfe.lean`: § 50 Abs 1 Z 2 Satz 2 lässt für Wohnbeihilfen mit Beginn
   vor 2025 das S.WFG 2015 gelten, Z 1 ersetzt für Auszahlung, Einstellung und Rückzahlung § 38 S.WFG 2015 durch § 34. Das
   Verhältnis ist nicht selbstverständlich; das Modell folgt Z 1, ohne es als Lesart zu nennen.
10. `objektfoerderungNachAltemRecht`, `errichtungFoerderbar`: Der 31. Mai 2025 war ein Samstag. Ob ein Baubeginn am Montag,
    2. Juni, noch genügt, ist fest mit Nein entschieden; als Lesart nennen oder offen lassen.
11. `darfVorangehen`: § 17 Abs 2 Z 1 und 2 verlangen „Einmalkrediten, die zur Finanzierung förderbarer Maßnahmen“ aufgenommen
    werden. Beides ist keine Eingabe; der Docstring nennt nur den Zweck, nicht den Einmalkredit.

## Text (Klasse 4)

12. `Fragen`: Die Antworten sollen Alltagssprache sein. `frage_alleinerzieherin` („das Modell gibt 80 bis 90 m²“),
    `frage_kaution` („liest das Modell“) und `frage_rueckzahlung_eigentum` („Lesart:“) sind umzuformulieren.
13. `Wohnbeihilfe.meldefristEnde`: Der Docstring sagt „ob Sa, So oder Feiertag verschieben, ist offen“; `meldefrist_samstag`
    beweist, dass der Samstag fest auf Montag rückt. Offen ist nur, wo sich die beiden Regeln unterscheiden (Karfreitag,
    24. Dezember).
14. `Mietwohnung.befristungZulaessig`: Beginn 29. Februar 2028, letzter Tag 28. Februar 2038 gilt als „länger als zehn Jahre“
    (`offen`), weil `(plusJahre 10).vortag` der 27. ist. Randfall, als Lesart nennen.

## Ohne Befund

Die aus Daten gerechneten Fristen in `Vertrag.lean` (Annahme nach zwölf Monaten, Nachfrist, Bezugsfrist mit beiden Lesarten,
Kündigungsfrist, Wochenenden), die Grenzen der Personenbegriffe (drei Monate, drei Jahre, 45. Geburtstag), die fünf bzw.
fünfundzwanzig Jahre in `gefoerdert`, die 15 Jahre der Sanierung, der Wechsel von vier auf fünf Jahre am 16. Juli 2026 und die
frühere Fassung des § 27 stimmen mit den eigenen Antworten überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `rueckwirkendZulaessig` nimmt die Meldung; ab dem frühesten Beginn `ja`, fehlende Meldung `offen`; Satz `antragsmonat`. |
| 2 | Eingabe `aufgekuendigt` bei Mietwohnungen, mit Beispiel; Fristbezug von `aufgegeben` im Docstring genannt. |
| 3 | Voll unter 48 vollendeten Monaten, offen von 48 bis 60, danach anteilig. |
| 4 | `gilt2025` gibt eine `Wertung` und fragt, ob die Förderung älter als das S.WFG 2015 ist (dann `offen`). |
| 5 | `wohnheimFoerderbar` nimmt den Baubeginn; im Übergangsfenster `none`. |
| 6 | Fragen nennen die Annahmen. |
| 7 | Abschnitt „Geltungsbeginn“ berichtigt. |
| 8 | § 6 Abs 1 unter „Nicht modelliert“ ausgewiesen. |
| 9 | Verhältnis von Z 1 und Z 2 Satz 2 im Docstring von `gilt2025` als Lesart genannt. |
| 10 | Keine Aussage bei Baubeginn bis Montag, 2. Juni 2025. |
| 11, 14 | Voraussetzung bzw. Lesart im Docstring genannt. |
| 12, 13 | Antworten und Docstring umformuliert. |

Nachtrag der Schlussprüfung: § 23 Abs 1 Z 1 bis 4 und § 25 Abs 3 Z 1 stehen jetzt unter „Nicht modelliert“; `betrag` nennt die
Voraussetzung (Förderung nach dem S.WFG 2025 oder 2015), `objektfoerderungNachAltemRecht` den Samstag, 31. Mai 2025.
