# Review: Verjährung, Fristende an einem freien Tag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb)

Gegenstand: `ABGB/Verjaehrung.lean` (`letzterTag`, `verschoben`, `grundEnde`, `Stand.fristendeOffen`, `Ausgang.fristendeOffen`), die Änderungen in
`Faelle/Geldboerse.lean` und `Fragen/FundUndVerjaehrung.lean`. Zuerst eigene Antworten aus §§ 902, 903 ABGB, Art 5 EuFrÜb und den
Rechtsprechungsabschnitten im Kopf von `Grundlagen/Fristende.lean`, dann Vergleich mit dem Code. RIS und Netz nicht abgefragt; die abweichenden
Werte mit `#eval` nachgerechnet.

## Eigene Antworten und Vergleich

| Fall | Eigene Antwort | Modell |
|---|---|---|
| a) drei Jahre ab 5. 12. 2023 | Sa 5. 12. 2026, letzter Tag Mo 7. 12. | gleich |
| b) ab 26. 3. 2024 | Karfreitag 26. 3. 2027; mit notifiziertem Karfreitag Di 30. 3. | 26. bis 30. 3. offen (Projektlinie) |
| c) ab 20. 11. 2023 | Fr 20. 11. 2026, keine Verschiebung | gleich |
| c) ab 5. 12. 2023, Anerkenntnis So 6. 12. 2026 | unterbricht: die Frist ist bis Mo 7. 12. verlängert | offen, Fund 1 |
| d) ab 29. 2. 2024 | So 28. 2. 2027, letzter Tag Mo 1. 3. | gleich |
| e) § 1494 Abs 3, Ende an einem Sonntag | nächster Werktag | gleich |

Wo das Gesetz anders ausgeht als erwartet: abweichende Vereinbarung oder abweichendes Gesetz (§ 903 Satz 3, RS0028167; im Modell `regel`),
zurückberechnete Fristen (Art 1 EuFrÜb), Anerkenntnis während der Ablaufhemmung (Fund 2), COVID-Fortlaufshemmung 2020 (im Modul unter „Nicht
modelliert“ ausgewiesen: Beginn 1. 4. 2017, Stichtag 15. 4. 2020 ergibt dennoch `verjaehrt`).

**Ergebnis:** Kein Fund der Klasse 1. Die Daten in `samstag_klage_am_montag`, `karfreitag_ende_offen`, der neuen Frage und `variante_f` stimmen.
`ende` wird im Code nirgends als letzter Tag für Klage oder Stand verwendet, in der Prosa an einer Stelle (Fund 5).

## Funde

1. **Klasse 2, offen, wo das Ergebnis feststeht (`letzterTag`, `endeNachAnerkenntnis`, `anerkenntnis_im_verschobenen_zeitraum_offen`).** Beginn
   5. 12. 2023, Anerkenntnis am **Montag, 7. 12. 2026**: Dieser Tag ist nach `letzterTag` ohne Anerkenntnis der letzte Tag der Frist, ein Werktag, eine
   Klage an ihm ergibt `ja`. Mit dem Anerkenntnis ergibt sich `offen (7. 12. 2026, 7. 12. 2029)` und am 5. 1. 2027 `fristendeOffen`. § 1497 verlangt ein
   Anerkenntnis »vor dem Verlaufe der Verjährungszeit«; nach Art 5 wird „die Frist“ verlängert, nach § 903 Satz 2 treten die Folgen erst mit Ablauf
   des letzten Tages ein. Befundtitel, Docstring von `Stand.fristendeOffen` und der Satz über den 6. 12. sprechen vom Anerkenntnis „am freien Tag“,
   der Montag ist keiner. Für So 6. 12. gilt dasselbe Argument: Das Modell selbst nennt die Forderung an diesem Tag nicht verjährt. Die Gegenlesart
   (Art 5 verlängert nur für eine vom Berechtigten vorzunehmende Handlung) stützt kein angeführter Beleg. Vorschlag: auch die frühe Lesart zählt
   Anerkenntnisse bis zum verschobenen Ende; bleibt die Gegenlesart, dann höchstens für den freien Tag, nicht für den Werktag.
2. **Klasse 2, `verjaehrt` trotz rechtzeitigen Anerkenntnisses (`letzterTag`, Zweig `weggefallen`; schon vor der Änderung).** Die Anerkenntnisse werden
   nur gegen die Grundfrist geprüft, nicht gegen die nach § 1494 Abs 3 verlängerte Zeit. Beginn 5. 12. 2023, Hindernis weggefallen am 1. 1. 2026
   (letzter Tag 3. 1. 2028), Anerkenntnis am 1. 6. 2027: Stand am 1. 6. 2028 `verjaehrt`. Nach § 1497 lief die Verjährungszeit beim Anerkenntnis noch,
   es unterbricht. Vorschlag: die Hemmung in die Faltung einbeziehen oder diesen Fall `offen` lassen und nennen.
3. **Klasse 2, Kopf widerspricht den Sätzen (Abschnitt „Wertungen (AP 177)“).** Dort steht: nach dem Fristende (`ende v = some e` mit `e < k`) `nein`,
   auch bei offener Fortsetzung. Gegenbeispiel `samstag_klage_am_montag`: `ende` = 5. 12., Klage am 7. 12., Ergebnis `ja`. Auch „bei noch laufender
   Frist (`heute` nicht nach dem Fristende)“ und „nach einem feststehenden Fristende (`some e` mit `e < heute`)“ meinen jetzt `letzterTag`
   (`frueh`, `spaet`), und der neue Ausgang `fristendeOffen` fehlt. Vorschlag: Absatz auf `letzterTag` umschreiben.
4. **Klasse 2, Docstring von `Ausgang.klageFortsetzungOffen` falsch.** Er nennt nur die offene gehörige Fortsetzung. Beginn 26. 3. 2024, Klage am
   30. 3. 2027, `klageGehoerigFortgesetzt := .ja`: `stand` und `ausgang` liefern `klageFortsetzungOffen`, offen ist aber die Rechtzeitigkeit.
   Nur der Docstring von `Stand.klageFortsetzungOffen` wurde angepasst. Vorschlag: ebenso ergänzen.
5. **Klasse 2, rechnerisches Ende als letzter Tag (Docstring von `anerkenntnis_beispiele`).** „hält die Frist bis 1. Jänner 2028 offen“: Der 1. 1. 2028
   ist ein Samstag und Feiertag, `letzterTag` ist der 3. 1. 2028. Vorschlag: „rechnerisch bis 1. Jänner 2028, letzter Tag 3. Jänner“.
6. **Klasse 3, `site/module.md` nicht neu erzeugt.** Die Zeile `-- Modultabelle:` wurde geändert; `python3 tools/module_erzeugen.py --pruefen`
   scheitert. Vorschlag: erzeugen und mitcommitten.
7. **Klasse 4, Befund „Anerkenntnis verlängert, wenn rechtzeitig“ und Kopf von `Faelle/Geldboerse.lean`.** „ein späteres belebt die verjährte Forderung
   nach dem Modell nicht“ gilt nicht mehr uneingeschränkt (Anerkenntnis am 6. 12. 2026: offen; hängt an Fund 1). In `Geldboerse` steht „endet am
   15. September 2029“; letzter Tag ist laut `variante_f` der 17.
8. **Klasse 4, Docstring von `letzterTag_nie_vor_rechnerisch`.** „Beide Enden … liegen, wenn das Modell das frühe nennt“ ist unverständlich; bewiesen
   ist nur `t ≤ e.frueh`. Vorschlag: „Das frühe Ende liegt nie vor dem rechnerischen.“
9. **Klasse 4, Prüfblatt.** Es verweist für das Anerkenntnis auf eine Datei `RIS-WEB.md`, vorhanden ist nur `RIS-WANT.md` mit offenen Abfragen.
   Die Rechtsprechung zu Fund 1 wurde also nicht gesucht.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: Anerkenntnisse zählen bis zum verschobenen Ende (`endeNachAnerkenntnisMit`), als Anwendung von Art 5 EuFrÜb bezeichnet; `anerkenntnis_bis_zum_verschobenen_ende` zeigt Sonntag, Montag, Dienstag und den Karfreitag. Im RIS keine Entscheidung dazu gefunden (im Modulkopf vermerkt). |
| 2 | Behoben: nach weggefallenem Hindernis zählen Anerkenntnisse auch während der Ablaufhemmung (`endeRechnerisch`, `anerkenntnis_waehrend_ablaufhemmung`). |
| 3 | Absatz „Wertungen (AP 177)“ auf `letzterTag` umgeschrieben. |
| 4 | Docstring von `Ausgang.klageFortsetzungOffen` ergänzt. |
| 5 | Docstring von `anerkenntnis_beispiele` berichtigt. |
| 6 | `site/module.md` neu erzeugt. |
| 7 | Befund und Kopf von `Faelle/Geldboerse.lean` berichtigt. |
| 8 | Docstring berichtigt. |
| 9 | Abfrage ausgeführt, Ergebnis im Modulkopf und im Prüfblatt. |
