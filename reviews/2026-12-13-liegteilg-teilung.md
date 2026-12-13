Gemini nicht verfügbar (Kontingent erschöpft); Gegenprüfung durch einen Claude-Subagenten.

# Review: LiegTeilG, Abschreibung geringwertiger Trennstücke und Aufforderungsverfahren

Geprüft: `AustrianLawLean/LiegTeilG/Abschreibung.lean`, `AustrianLawLean/LiegTeilG/Aufforderung.lean`,
`AustrianLawLean/Fragen/Grundstuecksteilung.lean`, `AustrianLawLean/Faelle/Grundstuecksabtrennung.lean`.
Quellen: Gesetzestext (RIS, Fassung 13. 12. 2026) und Rechtssätze (RS0121708, RS0122077, RS0127270, RS0018226) aus den
abgelegten Abfragen des Arbeitsordners; kein RIS-Zugriff, keine Netzabfrage. Die drei Module bauen mit `--wfail` ohne Warnung.
Maßstab: `.agents/skills/semantische-pruefung/SKILL.md`.

## Ergebnis

Keine Funde der Klassen 1 und 2: Alle Ungleichungsrichtungen, Grenzen (inklusive 2 000 Euro, 5 Prozent, Fünfjahresfenster) und
die Rechnung der Verringerung in Abs 4 Z 1 (`vorher - (verbleibend + zugeschrieben)`) stimmen mit dem Wortlaut überein. Die Unterscheidung
„jedes einzelne Trennstück“ (Abs 3, `abs3Alle`) gegen „insgesamt“ (Abs 4 Z 1) ist richtig umgesetzt und als Lesart gekennzeichnet.
Die Kleene-Logik gibt bei feststehend fehlender Voraussetzung `nein` (geprüft mit Fläche 6 Prozent plus offener Z 4, und mit
überschrittener Zahl bei nicht offenbarem Wert). Die Wochentage und Daten in Prosa und Sätzen stimmen (7. 9. 2026 Montag, 13. 10. 2026
Dienstag, 5. 12. 2026 Samstag, 26. 3. 2027 Karfreitag, 30. 3. 2027 Dienstag nach Ostermontag; 730 und 731 Tage bei der Anmerkung).
Zwei Funde der Klasse 3 (Rechtssätze über ihren Wortlaut hinaus ausgelegt beziehungsweise tautologisch modelliert) und sieben der Klasse 4.

## Funde

| Nr | Klasse | Datei / Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 3 | `Aufforderung.lean`: `einspruch20Grund`, `rs0127270_einspruchsgrund` | `einspruch20Grund` ist die Identität auf `Bool`; der Satz folgt aus der Definition und zeigt den Ausschluss anderer Gründe nicht, den RS0127270 behauptet („auf die Behauptung des fehlenden Einvernehmens ... beschränkt“). Der Docstring nennt als Beispiel „etwa weil die Voraussetzungen des § 13 Abs 4 nicht vorlagen“: das steht nicht im Rechtssatz (Wortlauttreue) und steht in Spannung zu § 20 Abs 1 Satz 2, wo diese Voraussetzungen gerade über die Begründetheit mitentscheiden. | Beispiel streichen oder als Schluss/Analogie kennzeichnen; den Grund als `inductive` (`fehlendesEinvernehmen`, `andererGrund`) modellieren, damit der Satz den Ausschluss wirklich zeigt, oder den Satz als „folgt aus der Definition“ ausweisen und nicht „Rechtsprechungssatz“ nennen. |
| 2 | 3 | `Aufforderung.lean`: `Gemeinschaft`, `lastenfreiMoeglich`, `rs0122077_einer_genuegt`, Befund „Ein Mitberechtigter genügt“ | RS0122077 betrifft ein Servitutsrecht, das allen Mit- und Wohnungseigentümern der herrschenden Liegenschaft zusteht. Befund und Typ sprechen allgemein von „Gemeinschaft von Buchberechtigten“; der Rückschluss „niemand widerspricht, dann möglich“ (`lastenfreiMoeglich = true`) steht nicht im Rechtssatz. Die Frage `frage_gemeinschaft` ist dagegen korrekt auf das Servitut zugeschnitten. | Befund und Docstring auf „Servitutsrecht der Mit- und Wohnungseigentümer der herrschenden Liegenschaft“ eingrenzen; Übertragung auf andere Gemeinschaften als Analogie kennzeichnen; `lastenfreiMoeglich` als „nicht durch Widerspruch verhindert“ benennen oder kommentieren. |
| 3 | 4 | `Abschreibung.lean`: `abs3`, `abs4Z1`, Kopf Annahme (2) | Der Kopf sagt „Ist der Wert nicht offenbar, bleibt das Ergebnis offen“. Bei `offenbar := .nein` liefert der Code aber `nein` (geprüft: `abs3 ⟨0, 100, .nein⟩ = .nein`), nur bei `.offen` kommt `offen`. Dieser Zweig ist in keinem Satz ausgeführt. | Annahme (2) genauer fassen (`.nein` heißt: Offenbarkeit verneint, Zulässigkeit nein; `.offen`: nicht entschieden) und ein Beispiel für `abs3 ⟨0, 100, .nein⟩ = .nein` ergänzen. |
| 4 | 4 | `Fragen/Grundstuecksteilung.lean`: `frage_einspruch_post`; `Aufforderung.lean` Befund „Die Postlaufzeit hilft nicht“ | Die Antwort „Nein“ stützt sich allein auf die Lesart, „die Tage des Postenlaufes nicht abgerechnet“ bedeute, der Absender trage das Risiko; Befund und Annahmen kennzeichnen das als Lesart, die Frage selbst nicht. Eine Fundstelle (Entscheidung, Materialien) dazu ist nicht genannt; das Verhältnis zur allgemeinen Regel über die Postaufgabe im gerichtlichen Verfahren wurde hier ohne RIS-Zugriff nicht geprüft. | In der Antwort „Lesart“ nennen; vor dem Merge die allgemeine Postlaufregel im RIS nachlesen und je nach Ergebnis eine Spannung (Abschnitt 8 der AGENTS) oder einen Hinweis anlegen. |
| 5 | 4 | `Aufforderung.lean`: `verjaehrungLetzterTag` (Fall `kenntnis = none`) | Bei unbekanntem Schaden gilt nur „zehn Jahre nach Entstehung“; die Untergrenze „keinesfalls vor einem Jahr nach Rechtskraft“ (Satz 2) wird nicht angewandt. Gegenbeispiel: `verjaehrungLetzterTag none ⟨2037,1,1⟩ ⟨2026,5,1⟩ false` ergibt den 1. 5. 2036, also vor einem Jahr nach der Rechtskraft. Lesart (4) behandelt nur „Verbrechen und bekannt“. | Entweder `max` mit `plusJahre rechtskraft 1` auch hier, oder die Auslassung als Lesart (5) ausdrücklich nennen. |
| 6 | 4 | `Aufforderung.lean`: `loeschungSpaetestens`, Befund „Die Anmerkung hält höchstens zwei Jahre“ | Die Lesart, dass der Tag zwei Jahre nach der Bewilligung noch zulässig ist (Klemmregel am 29. Februar), fehlt in der Liste der Lesarten. „hält höchstens zwei Jahre“ ist stärker als der Wortlaut („ist ... spätestens aber zwei Jahre nach der Bewilligung ... zu löschen“: Pflicht des Gerichts, Frist). | Lesart aufnehmen; Befund wörtlicher formulieren („ist spätestens zu löschen“). |
| 7 | 4 | `Abschreibung.lean`: `abs4Z3`; `Aufforderung.lean`: `einspruchBuchberechtigterUnbegruendet` | `abs4Z3` ist für ein `fruehere` nach der Bewilligung `false` (geprüft mit 1. 1. 2027 und Bewilligung 13. 12. 2026): ein späterer Vorgang ist nicht „vor der Bewilligung“ und dürfte die Frist nicht auslösen. Zudem nennt § 20 Abs 1 Satz 2 keinen Bezugstag für „innerhalb eines Zeitraums von fünf Jahren“; die Annahme (5) übernimmt die Bewilligung ohne zu sagen, dass der Wortlaut dazu schweigt. | Eingabe als unmöglich dokumentieren oder Voraussetzung `fruehere ≤ bewilligung` verlangen; in Annahme (5) den fehlenden Bezugstag ausdrücklich nennen. |
| 8 | 4 | `Faelle/Grundstuecksabtrennung.lean` (Kopf, Import); `Abschreibung.lean` (Kopf) | Der Fall importiert `LiegTeilG.Aufforderung` und nennt „die Einspruchsfrist der §§ 4 bis 7“ unter „Verwendete Normen“, verwendet aber nichts daraus. Im Kopf von `Abschreibung.lean` heißt es, § 4 liefere „Verweise des § 13 Abs 5“; Abs 5 verweist auf § 3 und § 12 GBG, § 4 wird in Abs 2 genannt. | Import und Satz im Fall streichen oder den Einspruch der Bank tatsächlich rechnen; Satz im Kopf berichtigen. |
| 9 | 4 | `Abschreibung.lean`: `Trennstueck.wertverlustCent`, `Gesamtwert`, `Fall` | Der Wertverlust je Trennstück (Abs 3) und die Gesamtwerte (Abs 4 Z 1) sind voneinander unabhängige Eingaben; widersprüchliche Eingaben sind möglich und werden nicht erkannt. Beispiele und Fall sind konsistent (Fall: 1 800 Euro = 50 000 minus 48 200 Euro). | Im Kopf unter „Nicht modelliert“ vermerken, dass die Konsistenz der Wertangaben Sache des Aufrufers ist. |

## Geprüft ohne Fund

* **§ 13 Abs 3:** `wertverlustCent ≤ 200000` (inklusiv, „nicht mehr als“), je Trennstück; `abs3_grenze` sichert 200 000 und 200 001 Cent
  beidseitig, auch für nicht offenbaren Wert. `abs3Alle` ist ein `foldl` mit Kleene-„und“ ab `.ja` (`abs3Alle_ja_iff` bewiesen); die leere
  Liste ist `ja` und steht im Befund.
* **§ 13 Abs 4 Z 1:** Richtung und Klammer der Verringerung stimmen, Grenzfall 200 000 gegen 200 001 Cent ist beidseitig belegt
  (`abs4Z1_grenze`). Z 2: `100 * Summe ≤ 5 * Fläche` entspricht „nicht übersteigt“ (`flaeche_iff`, `flaeche_grenze` 500 und 501 bei 10 000).
  Z 3: 13. 12. 2021 liegt im Zeitraum, 12. 12. 2021 nicht (`frist_fuenf_jahre_grenze`); die Lesart ist im Kopf als solche genannt.
  Z 4: Wertung ohne Voreinstellung.
* **§ 13 Abs 5:** `giltAlsBelastung` ist die Verneinung der Oder-Verknüpfung der drei Ausnahmen; `zustimmung_macht_unbelastet`,
  `zulaessig_ohne_last` und `zulaessig_ja_abs3_ja` beweisen, was Docstring und Befunde sagen. Abs 4 gilt nur bei belastetem Körper
  (`frist_wirkt_nur_bei_belastung`).
* **Kleene (Prüfpunkt 4):** `beispiel_offen_und_nein` und `beispiel_zustimmung` zeigen: feststehend fehlende Fläche gibt `nein` auch bei offener
  Z 4; Zustimmung macht Abs 4 entbehrlich. Alle drei Ausgänge von `zulaessig` sind durch Beispiele erreicht.
* **Befund „Summe nur bei Belastung begrenzt“:** `unbelastet_summe_unbeschraenkt` (6 000 Euro zulässig) und `belastet_summe_begrenzt`
  (`nein`) belegen die Aussage; als Lesart des Wortlauts („je“ in Abs 3, „insgesamt“ in Abs 4 Z 1) ehrlich gekennzeichnet.
* **Fristen (§ 4, § 14, § 20 Abs 1):** 30 Tage ab Zustellung ohne den Zustellungstag (Lesart 1, § 902 Abs 1 ABGB zitiert), Fristende über
  `Regel.zivilrecht` (gleich `Regel.art5`) mit ARG-Kalender; `einspruch_vor_ende_hemmt`, `einspruch_grenze`, `einspruch_tag_30`,
  `einspruch_samstag`, `einspruch_karfreitag` stimmen mit den Wochentagen in den Docstrings überein; das Offen-Ergebnis zum Karfreitag ist
  nur dort `offen`, wo es zwischen frühestem und spätestem Ende liegt. Die Lesart (RS0060996 im Grundbuchsverfahren, keine Entscheidung zu
  den LiegTeilG-Fristen) ist offengelegt.
* **§ 5 Abs 2:** `anmerkung_laenge` und `anmerkung_zwei_jahre` (730 und 731 Tage) stimmen mit dem Kalender.
* **§ 20 Abs 2:** Drei Jahre „nach Ablauf des Tages“ der Kenntnis endet mit dem gleichnamigen Tag, die Rechenbeispiele und beide Seiten der
  Grenzen stimmen (3 Jahre, 1 Jahr nach Rechtskraft, 10 Jahre; `verjaehrung_drei_jahre_dominiert` mit den Hypothesen `le` und ab 2000
  entspricht dem Befund). Lesarten (3) und (4) sind ehrlich genannt.
* **Rechtssätze:** Zitate, ECLI, Geschäftszahlen und Daten von RS0121708, RS0122077, RS0127270 und RS0018226 stimmen mit den Abfragen
  überein. RS0121708 (`aufforderungAnwendbar`) und RS0018226 (nur Quelle, „Buchberechtigter als Eingabe“) sind nicht überdehnt; RS0066360 und
  RS0109103 sind richtig als „nicht übertragen“ geführt.
* **Befund-Bezeichner:** Alle in `## Befunde` genannten Deklarationen existieren unter genau diesem Namen und beweisen das daneben Stehende.
* **Fragen und Fall:** Alle Zahlen (10 000 m², 200 und 600 m², 1 500 und 1 800 Euro, 4 Prozent, 500 m²) und Kalenderangaben stimmen mit den
  Lean-Sätzen überein; `fall_unzulaessig`, `fall_zustimmung`, `fall_nach_fuenf_jahren` entsprechen der Prosa.
* **Kernlogik-Regeln:** Keine `Bool := true/false`-Voreinstellungen in den neuen Strukturen, `Wertung` ohne `.ja`/`.nein` als Voreinstellung,
  kein `sorry` und kein `axiom` in den vier Dateien.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | `einspruch20Grund` ersetzt durch `Einspruchsgrund` (`fehlendesEinvernehmen`, `anderer`) und `einspruch20Traegt`; `rs0127270_einspruchsgrund` ist jetzt die Äquivalenz „trägt genau dann, wenn fehlendes Einvernehmen“; das nicht belegte Beispiel zu § 13 Abs 4 ist gestrichen. |
| 2 | Befund und Rechtsprechungsabschnitt auf das Servitutsrecht der herrschenden Liegenschaft eingegrenzt, Übertragung als Analogie gekennzeichnet; `lastenfreiMoeglich` im Befund erklärt (nur „nicht durch Widerspruch verhindert“). Die Frage nennt jetzt das Servitutsrecht. |
| 3 | Annahme (2) präzisiert, Satz `abs3_nicht_offenbar` (beide Zweige `.nein` und `.offen`) ergänzt. |
| 4 | Antwort in `frage_einspruch_post` als Lesart gekennzeichnet; Annahme (9) und offener Punkt im PR-Text: allgemeine Postlaufregel nicht nachgelesen. |
| 5 | Als Lesart (7) ausdrücklich genannt (Untergrenze gehört zur Dreijahresfrist); Code unverändert. |
| 6 | Lesart (8) aufgenommen, Befund wörtlicher („spätestens zu löschen“, Pflicht des Gerichts). |
| 7 | Annahme (5) nennt den fehlenden Bezugstag; Eingabefehler (spätere Abschreibung) als Annahme (5) im Kopf von `Abschreibung.lean` dokumentiert. |
| 8 | Import und Verweis auf die Einspruchsfrist aus dem Fall entfernt; Kopf von `Abschreibung.lean` berichtigt (Abs 2 nennt § 4, Abs 5 verweist auf § 3 und § 12 GBG). |
| 9 | Unabhängigkeit der Wertangaben als Annahme (4) im Kopf vermerkt. |
