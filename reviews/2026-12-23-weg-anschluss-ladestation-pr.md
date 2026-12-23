# Zweites Review: § 16 Abs 2 Z 2 WEG 2002, Anschlussbedingung (Langsamladen, Balkon-Photovoltaik)

Stand 23. Dezember 2026. Zuerst Gesetz, Materialienauszüge und Signaturen gelesen und eigene Antworten notiert, dann Diff und
die gespeicherten RIS-Seiten, zuletzt das frühere Review. Kein Netzzugriff, kein `lake`. Keine Rechtsauskunft.

## Ergebnis
Kein Fund der Klasse 1 oder 2. Drei Funde der Klasse 3, sechs der Klasse 4.
Eigene Antworten und Modell stimmen überein: Anschluss möglich und zumutbar: kein „jedenfalls“, Übung oder wichtiges Interesse
nötig; nicht möglich oder nicht zumutbar: „jedenfalls“ (Z 1 und Z 3 bleiben); unbekannt: offen; Schnellladen: nie; Balkon-PV
ohne Stecker: Z 2 unter Vorbehalt, keine Fiktion; Fiktion nach Abs 5 ohne Anschlussbedingung. Abweichend nur Fund 1 und 3.

**Rechtsprechung gegen den gespeicherten Volltext:** Das Zitat aus 5 Ob 158/23f Rn 8 ist wortgleich; ‚Gegenausnahme einer
(zumutbaren) Anschlussmöglichkeit‘ und »eindeutig« stehen dort. 5 Ob 152/23y Rn 11 trägt ‚3,68 kW ist Langsamladen‘.
Die Materialienzitate stimmen mit den Auszügen. **Prüfungsbericht:** Text und Schnappschuss nennen die Bedingung. In
`AustrianLawLean/` fand ich keine Stelle mehr, die Wallbox oder Balkon-PV ohne Bedingung bevorzugt (zu `balkonBericht`: Fund 7).

## Klasse 3
1. **Befund weiter als die Entscheidung** (`WEG/Aenderung.lean`, `## Befunde` „Eine nur beschlossene Gemeinschaftsanlage hindert
   die Wallbox nicht“; Satz `beschlossene_anlage_hindert_nicht`). OGH 5 Ob 158/23f Rn 10 sagt ausdrücklich, nicht geprüft sei,
   ob die beschlossene Anlage nach Z 1 schutzwürdige Interessen der anderen beeinträchtigen kann. Entschieden ist nur, dass sie
   keine „bestehende Einrichtung“ ist. Der Satz setzt `keineSchaedigung = ja` voraus; die Überschrift und der Absatz unter
   `## Rechtsprechung` sagen den Vorbehalt nicht.
   Vorschlag: „… steht der ‚jedenfalls‘-Regel nicht entgegen; ob sie nach Z 1 schadet, ließ der OGH offen (Rn 10).“
2. **Rechtsprechungssatz folgt aus der eigenen Definition** (`anschlussNichtMoeglich`, `beschlossene_anlage_hindert_nicht`).
   `_anlageBeschlossen` wird nicht gelesen; dass der Beschluss nichts ändert, ist eingebaut, nicht bewiesen. Das Modell ruft die
   Funktion nirgends auf (`ladePvAnschlussUnmoeglich` bleibt freie Eingabe). AGENTS.md verlangt für „unerheblich“ einen Satz
   `f … true = f … false` und hält entfaltende Sätze aus Befund und Modultabelle heraus.
   Vorschlag: diesen Satz ergänzen, im Docstring „folgt aus der Definition“ ausweisen und `beschlossene_anlage_hindert_nicht`
   nicht als Schlüsselsatz in Modultabelle und Befund führen (oder als Lesart im Docstring statt als eigene Funktion).
3. **`## Geltungsbeginn` unvollständig** (`WEG/Aenderung.lean`). „§ 16 Abs 2 bis 8 … gilt seit 1. Jänner 2022 (§ 58g Abs 1)“
   lässt § 58g Abs 3 weg: Abs 8 gilt nur für Einzelladestationen, die nach dem 31. Dezember 2021 errichtet werden.
   Gegenbeispiel: Station von 2019, Beschluss, Anlage in Betrieb, 61 Monate: `muss_unterlassen` gibt `true`, das Gesetz verlangt
   nichts; `WEG.UebergangNovelle2022.ladestation58g` gibt dort richtig `none`. `muss_unterlassen` ist älter, der Satz ist neu.
   Vorschlag: „Abs 8 nur für Stationen, die nach dem 31. 12. 2021 errichtet wurden (§ 58g Abs 3, `ladestation58g`).“

## Klasse 4
4. **`z2Wertung_entschieden`:** Der Docstring sagt „(außer beim Rundfunk) die Unmöglichkeit des Anschlusses“; die Hypothese `hm`
   wird für jede Art verlangt. Vorschlag: Klammer streichen (oder Hypothese abschwächen).
5. **`## Befunde`, „Kein Vorrang beim Gericht …“:** Für die steckerfertige Anlage (Schweigen trotz möglichem Anschluss) sind
   `wallbox_anschluss_moeglich` und `vorbehalt_grenzen` genannt, keiner prüft `pvSteckerfertig`.
   Vorschlag: in `vorbehalt_grenzen` `ausgang { a with art := .pvSteckerfertig } [(zugangJaenner, .still)] … = .zugestimmt`.
6. **`## Materialien`:** „ohne Anschlussbedingung“ (zu 5 Ob 173/19f) steht nicht im Auszug; er sagt nur, dass die Wallbox als
   Stromleitung samt ähnlicher Einrichtung angesehen wurde. Als eigenen Schluss kennzeichnen.
7. **`Pruefungen/Wohnungseigentumsvertrag.lean`, `balkonBericht`** (älter): über 800 W „das Gericht kann sie ersetzen (§ 16
   Abs 2 WEG)“ ohne „unter Voraussetzungen“; bei der Vermietung steht es. Ergänzen und Schnappschuss erneuern.
8. **`## Rechtsprechung`:** Das »…«-Zitat steht nicht in der Zeile der ECLI, `tools/hinweise.py` vergleicht es so nicht
   (von Hand geprüft: richtig). Bei Rn 11 fehlt, dass das Langsamladen dort unbestritten war (Zurückweisungsbeschluss).
9. **Prüfblatt (nicht im Repo), Abschnitt 3:** „seit 2022“ passt nicht zu den Zahlen 3, 17, 6, 67: Die Suche hatte nur ein Bis-Datum, die
   Treffer reichen weiter zurück; nur die Sichtung nach WEG ging nach Datum. Nicht genannt: Der Rechtssatz zu 5 Ob 173/19f wurde
   nicht abgerufen. Die Aussage „keine Entscheidung zum Vorbehalt bei Balkon-PV gefunden“ gilt damit nur für das Gelesene.
   § 58g Abs 3 fehlt in Abschnitt 1 (Fund 3).

## Prüfblatt: „ohne Wirkung“
§ 16 Abs 5 (keine Anschlussbedingung; richtig) und § 16 Abs 8 (Text unberührt; richtig, die Geltung aber Fund 3) nachgelesen.
Als dritte Stelle § 16 Abs 3 (Mitwirkung; keine Wirkung auf den Vorbehalt). § 52 liegt nicht offline vor, nicht geprüft.

## Nicht geprüft
Bau, Beweise und Mutationen (Gate lief); Webseitenbau; § 52 WEG; der Wortlaut von § 58h außerhalb des Materialienauszugs;
5 Ob 114/24m und 5 Ob 173/19f (nicht gespeichert); die übrigen Treffer der Volltextsuche (nur Listen und Stichworte);
5 Ob 137/21i, 5 Ob 42/25z, 5 Ob 109/25b und OLG Linz 4 R 86/26h nur nach Stichworten; Materialien nur in den Auszügen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Befund und Abschnitt „Rechtsprechung“ in `WEG/Aenderung.lean` sagen, dass der OGH Z 1 offenließ (Rn 10). |
| 2 | Satz `anschluss_beschluss_unerheblich` ergänzt und als aus der Definition folgend ausgewiesen; `beschlossene_anlage_hindert_nicht` steht nicht mehr in Modultabelle und Befund. |
| 3 | `## Geltungsbeginn` nennt § 58g Abs 3 und `ladestation58g`. |
| 4 | Docstring von `z2Wertung_entschieden` berichtigt. |
| 5 | `vorbehalt_grenzen` prüft auch die steckerfertige Anlage. |
| 6 | Als eigener Schluss gekennzeichnet. |
| 7 | `balkonBericht`: „unter Voraussetzungen ersetzen“; Schnappschuss erneuert. |
| 8 | Zitat steht in der Zeile der ECLI; Hinweis zu Rn 11 ergänzt. |
| 9 | Prüfblatt berichtigt. |
