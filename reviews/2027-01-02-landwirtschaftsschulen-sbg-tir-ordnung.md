# Review: Landwirtschaftsschulen Salzburg und Tirol, Schulverhältnis (2. 1. 2027)

Geprüft: `TirLWSchG/Schulverhaeltnis.lean`, `SbgLWSchG/Schulverhaeltnis.lean`, die Schulverhältnis-Fragen in `Fragen/LandwirtschaftsschulenSbgTir.lean`, gegen die geltenden Landesgesetze. Keine Rechtsauskunft.

## Funde

**1. Klasse 1: Nachtragsprüfung, die Nachfrist der Erziehungsberechtigten fehlt (beide Länder).** `antragNachtragRechtzeitig` gibt nach dem dritten (Werk-)Tag `nein`. Sbg § 94 Abs 2 lit f nennt den „Antrag auf Zulassung zu einer Wiederholung der Nachtragsprüfung (§ 54 Abs 3)“, Tir § 5 Abs 3 lit g das „Ansuchen um Zulassung zur Wiederholung von Prüfungen“. Für beide gilt: Bei Minderjährigen „entsteht“ die Befugnis der Erziehungsberechtigten „mit dem Fristablauf und erlischt nach dem Ablauf von drei Werktagen“ (Sbg § 94 Abs 4, Tir § 5 Abs 4). Beispiel Tirol: Prüfung 8. 6. 2026, Antrag der Erziehungsberechtigten am 12. 6.: Modell `nein`.
Vorschlag: Eingaben Volljährigkeit und handelnde Person (Tir zusätzlich: Kenntnisnahme nachgewiesen, Abs 3), Nachfrist mit beiden Werktagszählungen. Die Einstufung von § 94 Sbg und § 5 Tir als „ohne Wirkung auf ein Ergebnis“ trifft nicht zu.

**2. Klasse 1: `TirLWSchG…ausschlussAntrag` bejaht, obwohl gelindere Maßnahmen ausreichen.** § 106 Abs 2: „Kann mit einer solchen Maßnahme nicht das Auslangen gefunden werden, insbesondere weil … oder weil das Verhalten eines Schülers eine dauernde Gefährdung … darstellt“. Das Nicht-Auslangen ist die Voraussetzung, die beiden „weil“-Fälle sind Beispiele dafür. `ausschlussAntrag .nein .nein .ja .nein = .ja` (auch als `example`), also Ja bei „mildere Maßnahmen reichen“. Vorschlag: `mildereReichenNicht = .nein` ergibt `.nein`; wie die Beispiele die Voraussetzung tragen, als Lesart nennen. Salzburg (§ 76 Abs 1) ist anders gebaut und richtig.

**3. Klasse 1: `freiwilligBewilligen` widerspricht `wiederholen` nach einer Verlängerung (beide Länder).** Tir § 90 Abs 2 und Sbg § 59 Abs 2: Die freiwillige Wiederholung wird einmal bewilligt, „wenn eine Wiederholung nach Abs. 3 nicht ausgeschlossen ist“. Nach bewilligter Verlängerung ist sie das nicht: `wiederholen false 1 true = .darf`. `freiwilligBewilligen .ja .ja false 1` gibt trotzdem `.nein`, weil es keine Verlängerung kennt. Vorschlag: Parameter `verlaengert`, `.nein` nur bei schon freiwillig wiederholt oder verbrauchter, nicht verlängerter Wiederholung. Dabei auch die Aufstiegsberechtigung („der zum Aufsteigen … berechtigt ist“) als Eingabe oder Annahme führen.

**4. Klasse 1: Tirol, `aufsteigen` gibt `offen`, wo `nein` feststeht.** Bei `alleBeurteilt = false` und einem „Nicht genügend“ liefert `nachNoten` immer `.offen`. Scheidet aber Abs 2 aus (keine Wiederholung oder vorher nicht „Befriedigend“) und fehlt eine Voraussetzung des Abs 3 (§ 89 Abs 3 lit a „nicht auch schon im Jahreszeugnis des vorangegangenen Schuljahres“, lit b, lit c `konferenz = .nein`), dann scheiden Abs 1 bis 3 alle aus. Beispiel: `{muster with alleBeurteilt := false, vorjahrGleicherGegenstand := true}` ergibt `offen`; das Salzburger Modul gibt im gleichen Fall `nichtBerechtigt`. Vorschlag: die feststehenden Ausschlüsse vor `alleBeurteilt` prüfen.

**5. Klasse 1: Stundung an (lehrgangsmäßigen) Berufsschulen.** Tir § 81 Abs 3 und Sbg § 54 Abs 3: dort „höchstens bis zum Beginn des nächsten … Lehrganges“. `stundungZulaessig 84 true = .ja`, auch wenn der nächste Lehrgang früher beginnt; die Grenze ist laut Docstring nicht gerechnet. Vorschlag: Für Berufsschulen die Tage bis zum Lehrgangsbeginn als Eingabe oder ab 56 Tagen `.offen`. Außerdem prüft die Funktion nur die Dauer, nicht „ohne eigenes Verschulden“ und die Erfolgsprognose; das im Namen oder Docstring sagen.

**6. Klasse 3: Salzburg, Bedingung der Verlängerung fehlt.** § 60 Abs 2 erlaubt sie nur, „wenn der längere Schulbesuch durch Krankheit, Wiederholung einer Schulstufe nach § 59 Abs 2 oder gleichwertige Gründe bedingt ist“. `@key p60/abs2` steht an `wiederholen`, das `verlaengert` nur als Eingabe nimmt; ein Gegenstück zu Tirols `verlaengerungMoeglich` gibt es nicht.

**7. Klasse 4: Docstring von `beschwerde_kurz` ist falsch.** „sieben Tage nach der Zustellung im Juni 2026 ist sie abgelaufen“. Bei Zustellung am 8. 6. ist der siebte Tag der 15. 6., und `beschwerde ⟨2026,6,8⟩ ⟨2026,6,15⟩ = some .ja` (so auch `frage_tir_beschwerde`). Der Satz zeigt `nein` erst für den 16. 6., den achten Tag. Vorschlag: „am achten Tag“. Er steht als Fundstelle der Tiroler Fristzeile; die Salzburger Zeilen sollten ebenso an einen Satz gebunden werden.

**8. Klasse 4: `@key 20000515/p106/abs1` deckt die nicht modellierte lit a mit ab.** `internatAusschluss` bildet nur lit b ab; Schlüssel auf `…/abs1/litb` setzen und lit a als `@nicht-modelliert` führen.

## Ohne Fund

* Die sechs Antworten zum Schulverhältnis stimmen mit dem Wortlaut; `frage_sbg_ein_fleck_berufsschule` könnte ergänzen, dass nach bestandener Wiederholungsprüfung ein neues Zeugnis gilt (§ 56 Abs 5).
* Fristen der Beschwerde (fünf Tage, zwei Wochen), Widerspruch, Entscheidungsfristen, Erkenntnis, Suspendierung, Abmeldung: keine Abweichung.
* Leistungsbeurteilungsverordnung Tirol, §§ 11 bis 19 gelesen (der Dateikopf sagt „nicht gelesen“): § 18 Abs 10 und § 19 ändern kein abgebildetes Ergebnis. Die übrigen verwandten Verordnungen betreffen Aufnahme, Veranstaltungen, Aufsicht oder andere Materien (nach Titel beurteilt).
* Erneut gelesen: Tir § 5 (siehe Fund 1), Sbg §§ 129 und 132 (keine Wirkung, bestätigt).
* Volltextsuche „Landwirtschaftlichen Schulgesetzes“ wiederholt (VwGH, LVwG): je drei Treffer wie angegeben, nach Kopfdaten keiner zu den abgebildeten Bestimmungen.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Behoben in beiden Modulen. `antragNachtragRechtzeitig` nimmt jetzt einen `Antrag` mit Volljährigkeit, handelnder Person und (Tirol) Kenntnisnahme bzw. (Salzburg) Einschränkung der Handlungsfähigkeit; die Nachfrist der Erziehungsberechtigten (Tir § 5 Abs 4, Sbg § 94 Abs 4) wird mit beiden Werktagszählungen gerechnet. Vor dem Fristablauf gibt es für sie `offen`. Beide Paragraphen sind in Kopf und Stand aufgenommen. |
| 2 | Behoben: `ausschlussAntrag` gibt bei `mildereReichenNicht = .nein` immer `.nein` (`kein_antrag_wenn_milderes_reicht`); die Rolle der beiden „weil“-Fälle steht als Lesart im Docstring. |
| 3 | Behoben in beiden Modulen: `freiwilligBewilligen` fragt jetzt `wiederholen` samt Verlängerung; dass das Ansuchen von einer zum Aufsteigen berechtigten Person kommt, steht als Annahme im Docstring. |
| 4 | Behoben: Steht bei einem nicht beurteilten Gegenstand fest, dass Abs 2 und 3 ausscheiden, gibt `nachNoten` `.nichtBerechtigt` (drei neue Beispiele). |
| 5 | Behoben in beiden Modulen: `stundungZulaessig` nimmt die Tage bis zum nächsten Lehrgang; der Docstring sagt, dass nur die Dauer geprüft wird. |
| 6 | Behoben: `verlaengerungMoeglich` auch für Salzburg (§ 60 Abs 2). |
| 7 | Docstring von `beschwerde_kurz` berichtigt; für Salzburg und den Widerspruch gibt es Sätze (`sbg_beschwerde_zwei_wochen`, `sbg_widerspruch_fuenf_werktage`, `tir_widerspruch_fuenf_tage`). |
| 8 | Behoben: Schlüssel `p106/abs1/litb`; lit a steht als nicht modelliert im Kopf. |

