# Review der Lean-Aussagen (nur Aussagen und Befunde, keine Rechtsprüfung, kein Build)
Klasse 1 (verdrehte Ungleichung/Rundung): 0. Klasse 2: 6. Klasse 3: 3. Klasse 4: 10. Funde zu einem nicht mehr enthaltenen Paket sind gestrichen.

## Klasse 2: Widersprüche zwischen Prosa und Code
- 2.1 SbgArchivG/Schutzfrist und TirArchivG/Schutzfrist, Kopf "Lesarten" (Funktionsunterlagen): "Regel nach Abs 3 ist nicht modelliert". `sperrfristFunktion` modelliert sie aber (so auch der Docstring). Gegenbeispiel: `sperrfristFunktion {beispielBesonders with tod := .lebt} ⟨2010,6,1⟩ ⟨2026,1,1⟩ = .gesperrtBisTod`.
- 2.2 TirArchivG, Kopf und `bereitstellenSpaetestens`: "für Unterlagen, die vor dem 1.9.2025 nicht mehr benötigt wurden, `none`". Der Code prüft das Fristende: `bereitstellenSpaetestens ⟨2020,1,1⟩ = some ⟨2040,1,1⟩`.
- 2.3 Fragen/ArchivSbgTirVlbg, `frage_archiv_sbg_akte`: Die Frage nennt die ÜBERNAHME am 1.1.2026, der Satz rechnet mit der letzten BEARBEITUNG 2026. Bei Bearbeitung 2000 und Übernahme 2026 ist die Frist 2046 längst abgelaufen, nicht "offen".
- 2.4 OoeLKFG `gesamtbetragAm`: Die Aussetzung für 2027 (LGBl 122/2026, laut Kopf "ab 1.1.2027") gilt auch an früheren Stichtagen: `gesamtbetragAm ⟨2026,6,1⟩ 2027 121090000 110 100 = some 121090000`; nach der damals geltenden Fassung wäre angepasst worden (133199000).
- 2.5 WienWIWG/Rechtsschutz, "Geltungsbeginn": Maßgeblich sei der Tag der ANTRAGSTELLUNG, "nicht der Zugang". `antragFristAb` prüft `stichtag ≤ zugang`: Zugang 1.7.2022, Antrag 11.7.2022 ergibt `none`.
- 2.6 IWG/Gemeinsam, "Geltungsbeginn": "wo eine Funktion ein Datum nimmt, gibt sie `none`" (vor der Fassung). Keine tut das, alle liefern Bool: `zweiMonateVorher ⟨2001,1,1⟩ ⟨2001,6,1⟩ = true`.

## Klasse 3: Überzogen oder nicht mitbewiesen
- 3.4 OoeStBesG, Befunde: "die beiden Begriffe überschneiden sich nicht". Das hängt nur am frei gesetzten Bool: `ooeLandesunternehmung true 0 100 50 40 = true` und `ooeGemeindeunternehmung true false 60 50 0 0 = true` (Gemeinden 40+20). `beispiel_nicht_beides` entfaltet nur den Parameter.
- 3.5 BgldVertragsschablonenV `kuendigungsEnde_quartal`: "immer ein Quartalsletzter", bewiesen ist nur Monat in {3,6,9,12}; ⟨j,3,1⟩ erfüllte den Satz auch. Der Tag fehlt.
- 3.6 WienWIWG `verlaengerteBearbeitungsEnde`: `none` heißt sowohl "keine Verlängerung" (verspätet) als auch "offen/nicht gerechnet" (`vorrang = some _`).

## Klasse 4: Kleinere Unschärfen
- 4.1 IWG `einnahmenZulaessig`, Docstring: Höchstbetrag "kosten * (zins + 500) / 10000"; Code und Beispiel rechnen kosten * (10000 + zins + 500) / 10000.
- 4.2 Unmögliche Eingaben ergeben ein Ja: `massgeblicheSchablone ⟨2026,3,2⟩ ⟨99,false,0⟩ [] none = ja` (g nicht in `alle`); `ueberpruefungRechtzeitig ⟨2026,1,1⟩ ⟨2020,1,1⟩ = true`; `befreiungZulaessig` mit Ende vor dem Rechtsakt = true; `befristungZulaessig d none 0 = ja`.
- 4.3 SbgObjV: `endauswahl` prüft `endbewertungZulaessig` nicht (⟨999,0⟩ gewinnt); `vorauswahlAusscheiden d [] 5 = nein`, ohne dass p in der Liste ist.
- 4.4 SbgObjV: `frauenVorzug` ohne Gutachten und `ausnahme = ja` gibt `offen` (obwohl ein Vorzug dann jedenfalls ausscheidet); `endauswahl` gibt ohne Gutachten `.offen`, auch wenn die Frau nach Z 2 ohnehin vorne liegt (arbeitslos, Mann nicht).
- 4.5 Datum fehlt oder Prosa passt nicht: `internBewerbenZulaessig` (Kopf: "§ 2 ab 1.9.2017"); TirIWG-Kopf "prüft kein Datum", aber `bearbeitungsFristAb` (mit frei wählbarem `stichtag`, ebenso Wien `…Ab`).
- 4.6 Fragen/Weiterverwendung `frage_wiwg_ablehnung_antrag`: "vor diesem Tag der Post übergeben"; der Satz lässt den 29.12. selbst zu.
- 4.7 WienWIWG/Rechtsschutz `bescheidFrist_nie_frueher`: Docstring "Bescheid- oder Antragsende", Satz nur über `bescheidFrist`.
- 4.8 StBesG, Befund "hängt nur an der gemeinsamen Beteiligung": `bgld_geltung_nur_gemeinsam` ist nur eine Richtung; Rechnungshofkontrolle zählt auch.
- 4.9 Fragen: `frage_bgld_termine` ("vier gleich große Teilbeträge") und `frage_ooe_2026_2027` ("ab 2028 wieder angepasst") behaupten mehr als der Satz; `frage_archiv_sbg_person` sagt "offen", der Satz `.laeuft` (gemeint wohl der IFG-Zugang).
- 4.10 Modultabellen nennen bloße Entfaltungen als Schlüsselsätze (`vlbg_zugriff_vor_fassung`, `vlbg_zugriff_uebergabe_vor`, `endauswahl_punkte_vor`, `*_lebend_gesperrt`).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1 bis 2.6 | wie in den Berichten zu den Paketen behoben. |
| 3.4, 3.5 | Prosa eingeschränkt. |
| 3.6, 4.6, 4.7 | Docstring bzw. Frage berichtigt. |
| 4.1 | Formel berichtigt. |
| 4.2 bis 4.5, 4.8 bis 4.10 | nicht geändert: vorsichtige Antworten (offen) bzw. unmögliche Eingaben ohne Bezug zum Gesetzestext; als offene Punkte genannt. |

## Nachtrag: letzte Durchsicht gegen die Gesetzestexte

| Stelle | Fund | Was geschah |
| --- | --- | --- |
| Befundseite, Archive | Klasse 2: Der Befund sagte, ein Landesverwaltungsgericht halte § 15 Abs 2 Vorarlberger Archivgesetz für verfassungswidrig. Das war das Vorbringen der Beschwerde; LVwG-383-1/2025-R12 hält die Regel für gerechtfertigt (6.3). | berichtigt; Schutzfristen je Land getrennt beschrieben. |
| `OoeLKFG.landesbeitragCent?` | Klasse 2: § 2 Abs 3 zählt den Frauenanteil nur unter den Mitgliedern des Landtags im Klub, das Modell zählte alle Klubmitglieder. Gegenbeispiel: 2 Frauen unter 4 Abgeordneten, 5 Klubmitglieder. | eigene Eingabe `abgeordnete`, Gegenbeispiel im Modul. |
| `SbgObjV.frauenVorzug` (4.4) | Überwiegen die Kriterien für den Bewerber, scheidet der Vorzug auch ohne Gutachten aus. | `nein` statt `offen`. |
| Fragen | Fehlende Tatsachen: Zugang der Ablehnung und Einlangen (Wien, Tirol), Regierungsmitglied (NÖ), höchste Punktezahl (Salzburg), Klausel im Vertrag (Burgenland). | ergänzt. |
| `IWG.Gemeinsam` | Tirol § 13 Abs 7 verweist auf andere Absätze als Wien § 13 Abs 5. | berichtigt. |
