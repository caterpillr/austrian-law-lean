Gemini nicht verfügbar (Kontingent); Prüfung durch ein Claude-Subagenten.

# Review: ForstG.WaldAllaussagen und Fragen.WaldBegriff (13. 12. 2026)

Geprüft: `AustrianLawLean/ForstG/WaldAllaussagen.lean`, `AustrianLawLean/Fragen/WaldBegriff.lean` gegen `AustrianLawLean/ForstG/Wald.lean` (unverändert) und `Grundlagen/Datum.lean`, `ForstG/Wiederbewaldung.lean` (`verjuengungGesichert`). Kein RIS- und Netzzugriff; Beweise nicht neu gebaut (die `.olean`-Dateien beider Module liegen vor).

## Ergebnis nach Prüfpunkten

1. **Prosa gegen Sätze:** Richtungen stimmen: `mindestmass_*` (`≤`, „mindestens“), `ausnahmeLitA_gdw` (60 ≤ Alter, Überschirmung < 30), `ausnahmeKurzumtrieb_gdw` (≤ 30), `naturverjuengung_*` (50 ≤ u, mh ≤ h), `hochlage_nie_frueher` („Hochlage macht Geltung nie früher“ = Geltung in Hochlage ⇒ Geltung außerhalb, richtig). Die Annahmen (gültiges Datum, Jahr ≥ 2000) stehen in Sätzen, Befunden und Modellannahmen. Kein verdrehter Satz gefunden.
2. **Zitate:** § 1a Abs 1, Abs 4 lit a, Abs 5 Satz 1, § 4 Abs 1 und Abs 2/3 stimmen mit dem Kopf von `ForstG.Wald` überein (Kürzungen mit „[…]“ gekennzeichnet). Abs 1a und § 4 Abs 1 Satz 2 sind nicht zitiert (siehe Fund 6).
3. **Lesart der Zehnjahresfrist:** als Lesart gekennzeichnet (Modellannahmen, Nicht modelliert, Docstring `aufforstung_gdw`, Frage `frage_aufforstung_schalttag`).
4. **Beispiele:** vorhanden für fast jeden Satz; Lücken in Fund 5.
5. **Definitionsentfaltungen:** nicht ausgewiesen (Fund 3).
6. **Fragen:** Rechnerisch und im Modell richtig (8 × 300 = 2 400; 29. 2. 2020 + 10 Jahre = 28. 2. 2030; Hochlage nach einem Jahr: nein). Einschränkung in Fund 2.

## Funde

| Nr | Datei / Deklaration | Klasse | Beschreibung |
|----|---------------------|--------|--------------|
| 1 | `ForstG/WaldAllaussagen.lean`, Abschnitt „Rechtsprechung“ | 3 | Der Text sagt, zur Zehnjahresfrist gebe es „keine Entscheidung“ (Abfrage `ris.py judikatur "ForstG 1975 §4" --gericht Vwgh` „im Rahmen von `ForstG.Wald`“). In `ForstG/Wald.lean` ist nur die Abfrage zu `§1a` dokumentiert; eine Abfrage zu § 4 steht dort nicht. „Keine Entscheidung“ ist damit nicht belegt (Nicht gefunden darf nicht als „gibt es nicht“ erscheinen). Vorschlag: Abfrage zu § 4 ForstG nachholen und mit Datum und Trefferzahl in beiden Köpfen festhalten, oder den Satz auf „nicht gelesen“ abschwächen. |
| 2 | `Fragen/WaldBegriff.lean`, `frage_aufforstung_schalttag` (auch `frage_foerderung_hochlage`) | 3 | Die Frage lautet „Unterliegt die Fläche dem Forstgesetz?“, die Antwort „Nein, noch nicht“. Nach § 4 Abs 1 Satz 2 (in `ForstG.Wald` zitiert und als nicht modelliert genannt) gelten die Bestimmungen des IV. Abschnitts schon ab dem Vorhandensein des Bewuchses. Das Modell beantwortet nur „Bestimmungen nach § 4 Abs 1 Z 1 ohne IV. Abschnitt“. Vorschlag: die Antwort um „abgesehen vom IV. Abschnitt (Waldschutz), der schon ab dem Bewuchs gilt und nicht modelliert ist“ ergänzen, bei der Hochlagenfrage entsprechend (dort „Waldboden“, Abs 3, aber ebenfalls nur nach Abs 3, nicht nach anderen Wegen). |
| 3 | `ForstG/WaldAllaussagen.lean`: `mindestmass_gdw`, `ausnahmeLitA_gdw`, `ausnahmeKurzumtrieb_gdw`, `naturverjuengung_gdw`, `ersatzaufforstung_gdw`, `gefoerdert_ohne_hochlage_gdw`, `gefoerdert_hochlage_gdw`, `waldeigenschaft_keinWald_gdw` | 4 | Diese Sätze entfalten nur die Definitionen in `ForstG.Wald` (Beweise `simp [Definition]`). Der Kopf nennt sie nicht so (anders als `ausnahme_geht_vor` in `ForstG.Wald`: „Definitionssatz, ausgewiesen“). Vorschlag: im Kopf oder in den Docstrings als Definitionsentfaltung ausweisen; nicht trivial sind `aufforstung_gdw` (Datum), `*_mono`, `mindestmass_fehlende_flaeche`. |
| 4 | `mindestmass_fehlende_flaeche` (Docstring) und Befund „Mindestmaß genau bei 1 000 m²“ | 4 | Der Docstring sagt „fehlt … genau dann nicht, wenn die eigene Fläche mindestens `1 000 - a` hat“; bewiesen werden nur die zwei Werte `1000 - a` (ja) und `999 - a` (nein). Das „genau dann“ liefert `mindestmass_gdw`. Der Docstring ist zudem schwer lesbar (doppelte Verneinung). Der Befund nennt „mehr angrenzender Fläche nie schwerer“, der Beleg `angrenzend_mono` steht aber in `ForstG.Wald`, nicht in diesem Modul, und fehlt in der Namensliste des Befunds. Vorschlag: Docstring auf „`1 000 - a` genügt, ein Quadratmeter weniger nicht“ kürzen, `angrenzend_mono` und `mindestmass_mono_eigene`, `mindestmass_mono_breite` im Befund nennen. |
| 5 | `ausnahmeLitA_mono`, `ausnahmeKurzumtrieb_mono`, `mindestmass_mono_eigene`, `mindestmass_mono_breite`, `aufforstung_monoton`, `aufforstung_fristende_gueltig` | 4 | Allgemeine Sätze ohne eigenes konkretes Beispiel für die Monotonie bzw. Ungleichung (die Beispiele zeigen nur Grenzwerte der `gdw`-Sätze). Vorschlag je ein `example`, etwa `ausnahmeLitA true 60 29 = true → ausnahmeLitA true 80 10 = true`, `aufforstung` am 15. 4. 2020 gilt am 16. 4. 2030 und am 1. 1. 2031, Fristende `⟨2020, 2, 29⟩` mit Tag 28 < 29 für `aufforstung_fristende_gueltig`. |
| 6 | `ForstG/WaldAllaussagen.lean`, Befund Naturverjüngung und Docstring `naturverjuengung_mono` | 4 | „Eine niedrigere festgelegte Mindesthöhe (Abs 1a)“: § 4 Abs 1a ist weder hier noch in `ForstG.Wald` wörtlich zitiert; `ForstG.Wald` sagt nur „abweichend festgelegt“. „Niedriger“ ist im Kopf nicht belegt. Der Satz selbst (Hypothese `m2 ≤ m1`) ist davon unberührt richtig. Vorschlag: Abs 1a wörtlich zitieren oder „abweichend“ schreiben. |
| 7 | `aufforstung_fristende` (Docstring) | 4 | „Der Tag wird nach der Klemmregel gekürzt (nur der 29. Februar kann wegfallen)“: bewiesen ist die Form `min d.tag (tageImMonat …)`; dass nur der 29. 2. betroffen ist, folgt weder aus dem Satz noch ist es als Beispiel belegt (nur 29. 2. 2020 und 29. 2. 2096 geprüft). Wahr, aber nicht mitbewiesen. Vorschlag: „(nur der 29. Februar kann in einem Nicht-Schaltjahr wegfallen, siehe Beispiele)“ oder einen Satz `d.tag ≤ 28 → plusJahre … .tag = d.tag` ergänzen. Gleiches im Befund („fällt … auf den 28. Februar“ stützt sich nur auf Beispiele). |
| 8 | Befund „Ausnahmen genau an ihren Zahlen“ und `ausnahmeKurzumtrieb_gdw` | 4 | „fristgerechter Meldung“: Das Modell hat nur ein `Bool gemeldet`; die Frist „binnen 10 Jahren“ (§ 1a Abs 5) ist nicht modelliert, und `waldeigenschaft` wertet `ausnahmeLitA` und `ausnahmeKurzumtrieb` gar nicht aus (die Ausnahme ist Eingabe). Das steht teils in den Modellannahmen, nicht aber im Befund. Vorschlag: im Befund „Meldung (Eingabe, Frist nicht gerechnet)“ und einen Hinweis, dass kein Satz die Rechenfunktionen mit `waldeigenschaft` verbindet. |
| 9 | Kopf von `ForstG/WaldAllaussagen.lean` („Fassung … 13. Dezember 2026 … unverändert gegenüber `ForstG.Wald`“) | 4 | `ForstG.Wald` nennt die Fassung vom 9. Dezember 2026. Dass die Normen am 13. Dezember unverändert sind, ist ohne RIS-Abfrage in dieser Prüfung nicht nachvollziehbar (hier nicht geprüft, kein Netzzugriff). Vorschlag: den Abgleich (z. B. `ris.py stand --norm "ForstG 1975 §1a" …`) bestätigen oder das Fassungsdatum des Moduls `ForstG.Wald` übernehmen. |

## Zahl der Funde je Klasse

* Klasse 1 (verdrehte Ungleichung/Rundung): 0
* Klasse 2 (sachlicher Widerspruch): 0
* Klasse 3 (überzogene/nicht belegte Behauptung): 2 (Funde 1, 2)
* Klasse 4 (kleinere Unschärfe): 7 (Funde 3 bis 9)

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Abfrage zu § 4 (VwGH) am 13. 12. 2026 nachgeholt, 56 Treffer, erste zehn nach Normenkette gesichtet, nicht im Volltext gelesen; Kopf von `ForstG/WaldAllaussagen.lean` sagt das und "nicht gefunden ≠ gibt es nicht". |
| 2 | Fragen `frage_aufforstung_schalttag`, `frage_foerderung_hochlage`: Hinweis auf den nicht modellierten IV. Abschnitt, Frage auf "Bestimmungen nach § 4 Abs 1 Z 1" bezogen. |
| 3 | Absatz "Ausgewiesen" am Anfang der Befunde: Definitionssätze benannt. |
| 4 | Docstring von `mindestmass_fehlende_flaeche` auf die zwei bewiesenen Werte beschränkt, Verweis auf `mindestmass_gdw`; `angrenzend_mono` (in `ForstG.Wald`) im Befund genannt. |
| 5 | Beispiele zu den Monotoniesätzen und zu `aufforstung_fristende_gueltig` ergänzt. |
| 6 | "Abweichend festgelegte, niedrigere Mindesthöhe": Abs 1a ist nicht zitiert, der Satz setzt nur `m2 ≤ m1` voraus; im Kopf gesagt. |
| 7 | Docstring: Wegfall des Tags nur für den 29. Februar ist durch Beispiele belegt, nicht durch einen Satz; so geschrieben. |
| 8 | Befund: "gemeldet" nur ein Bool, Frist nicht gerechnet, keine Verbindung zu `waldeigenschaft`. |
| 9 | Fassungsdatum auf das von `ForstG.Wald` (9. 12. 2026) gesetzt; kein erneuter RIS-Abgleich. |
