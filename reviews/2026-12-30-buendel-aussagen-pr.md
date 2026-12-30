# Review Lean-Aussagen: Bündel Parteienförderung, Ingenieurgesetz, Landesarchive, Kultur, WHLKG

Nur gelesen (Diffs der fünf Pakete: Aussagen, Doc-Kommentare, Modulköpfe, Fragen), nichts gebaut, keine Webabfrage.
Klassen: 1 falsches Ergebnis, 2 inhaltlicher Mangel, 3 kleinere Modellschwäche, 4 Prosa.
Keine unerfüllbare Hypothese in den neuen Sätzen gefunden. Pfade relativ zu AustrianLawLean/.

## Klasse 1

A1 Fragen/ParteienLaender.lean, `frage_bgld_hoechstsumme`: Antwort „Nein. Die Höchstsumme … beträgt 300.000 Euro“. Laut Modulkopf sind die
Beträge des § 4 Ausgangsbeträge, die § 11 seit 2021 jährlich anhebt; 310.000 Euro können heute unter der Grenze liegen. Die erste Frage
derselben Datei sagt aus genau diesem Grund „offen“.
Fix: „Offen. Mit dem Ausgangsbetrag von 300.000 Euro wäre die Grenze überschritten; maßgeblich ist der nach § 11 angepasste Betrag, den das
Modell nicht kennt.“

## Klasse 2

B1 NOeAG/Schutzfrist.lean, Kopf „Fassung“: „die Funktion gibt dafür `offen`“ (sonstige personenbezogene Daten). `lage` wendet die allgemeine
Frist an; zwei Sätze später und unter „Befunde“ steht es richtig.
Fix: den `offen`-Satz streichen.

B2 Fragen/Kultur.lean, `frage_kuku_entscheidungsfrist`, und StmkKuKuFG/Foerderung.lean, „Befunde“ Punkt 1: „später ist offen, weil ein
Wochenende oder Feiertag das Ende verschieben kann“. Der 8. 6. 2026 ist ein Montag; `mitteilungInFrist` gibt die drei Tage pauschal als `offen`,
ohne Wochentag oder Feiertag zu prüfen.
Fix: `offen` nur, wenn das Ende auf Samstag, Sonntag oder Feiertag fällt (Beispiel 9. 6. dann `nein`), oder mindestens die Begründung ersetzen:
„Das Modell prüft Wochentag und Feiertag nicht und lässt die drei Folgetage immer offen.“

B3 Fragen/Kultur.lean, `frage_klmg_entlehnung`, und KLMG/Museum.lean, „Befunde“ Punkt 1: „Ohne Verlängerung ist die Entlehnung auf ein Jahr
begrenzt“ bzw. „über zwei Jahre nur mit … Verlängerung“. § 8 Abs 4 (`beispielAbs4`, `.keineHoechstdauer`) widerspricht.
Fix: „außer bei Ausstellungsleihen nach § 8 Abs 4“ ergänzen. In Befund Punkt 2 auch den Ausstellungszweck als Voraussetzung nennen.

B4 Fragen/WienHeizung.lean, `frage_wien_thermostate`: „Sie müssen das aber der Behörde … anzeigen und belegen“. Der dritte Konjunkt zeigt nur,
dass eine Anzeige am Vortag rechtzeitig ist; Anzeigepflicht und Beleg trägt kein Satz.
Fix: im Docstring als Wortlaut des § 14a Abs 3 ohne Satz kennzeichnen, „belegen“ nur mit Zitat. Ebenso `frage_wien_messung_jaehrlich`:
die laufende Überwachung über 10 MW (§ 21 Abs 1) ist nicht modelliert; im Docstring so sagen.

B5 Fragen/ParteienLaender.lean, `frage_bgld_jahresbetrag`, `frage_stmk_jahresbetrag`: Antwort „Das ist offen“, der Satz liefert `.cent`.
Fix: „Der Satz rechnet nur mit dem Ausgangsbetrag (bzw. ohne Wertsicherung); den angepassten Betrag kennt das Modell nicht.“

B6 WHLKG/Mittelgross.lean, `bestehend_gross_beginn`: rechts steht neben `lt s 2025` ein Disjunkt `(… z2 … z3 …) = .nochNicht`, der die
Definition abschreibt. Damit zeigt der Satz nicht, dass ab 2025 ein Wert gilt; der Befund beruft sich darauf.
Fix: `grenze s a q = .nochNicht ↔ Datum.lt s ⟨2025, 1, 1⟩ = true` beweisen. Im Docstring von `bestehend_beginn` den zweiten Halbsatz dorthin
verweisen.

B7 Fragen/Kultur.lean, `frage_kkfg_kunst_am_bau`: „Ja, mindestens ein Prozent“ und Satz 4 „ist offen“. Satz 4 erlaubt die Umschichtung unter
Voraussetzungen; offen ist nur, ob sie hier vorliegen. KKFG/Foerderung.lean, „Nicht modelliert“ § 4 Abs 4: „`nichtAnwendbar` aus (offen)“ ist
widersprüchlich.
Fix: „Ja, außer der Anteil wird nach Satz 4 umgeschichtet (nicht modelliert)“; „(offen)“ durch „nicht modelliert, keine Aussage“ ersetzen.

## Klasse 3

C1 IngG/Ingenieurgesetz2017.lean, `zulassungAm_vor_giltAb`, `befangenheit_nach_zwei_jahren`, `befangenheit_innerhalb_zwei_jahren`,
`rueckzahlung_verfall`; IngG/Durchfuehrung2018.lean, `taxeAm_vor_inkrafttreten`: der Docstring spricht allgemein („vor dem …“, „24 Monate oder
mehr“, „wer versäumt“), bewiesen ist je ein Tag oder Wert.
Fix: mit Hypothese verallgemeinern (`Datum.lt tag giltAb`, `24 ≤ m`, `m < 24`, `tage < 7`) oder „zum Beispiel“ schreiben. Bei „innerhalb“ den
verunglückten Satz neu fassen.

C2 IngG, `htlTaeuschung_unabhaengig`, `unwahr_strafbar`, `funktion_je_mitglied_haelfte`, `taxe_grenzfall`: entfalten nur die Definition, stehen
aber im Befund bzw. in der Modultabelle. `unwahr_strafbar` verspricht Strafbarkeit, obwohl Verschulden ungeprüft ist. Befund „weil beide
Kommissionsmitglieder gleich bezahlt werden“ ist die Definition selbst.
Fix: als Entfaltung kennzeichnen; umbenennen in `unwahr_tatbestand`; „weil“-Satz als Wortlaut des § 3 Satz 2 führen; in die Modultabellen
`praxis_vor_abschluss_nicht_ja` und `taxe_untere_schranke` statt der Beispiele.

C3 WHLKG/Strafen.lean, `ungenannte_pflichten`: liest nur die von Hand gesetzte Tabelle `genannt` ab, steht als Befund und Schlüsselsatz.
Der Befund nennt § 12 und § 14b, die Tabelle auch § 14, § 14a Abs 1 und § 14c.
Fix: „abgelesen aus `genannt`“ kennzeichnen und die fünf Vorschriften nennen.

C4 WHLKG/Mittelgross.lean, `ausserhalb`: Docstring auch „vor dem 26. Jänner 2019“, der Satz hat nur die Leistungshypothese (Datum nur als
`example`). Fix: Datumsteil streichen oder als Disjunkt beweisen.

C5 WHLKG/Grenzwerte.lean: `gas_co_warmwasser_doppelt` sagt „aller anderen Gasgeräte“, bewiesen nur `.uebrige` (Einzelofen fehlt);
`bhkw_250_stunden` nennt die 250-Stunden-Ausnahme „Ausfallreserve-Ausnahme“ (die ist im Modell davon unabhängig).
Fix: Konjunkt `.einzelofen` ergänzen; „Die Ausnahme für höchstens 250 nachgewiesene Stunden endet …“.

C6 Fragen/Landesarchive.lean, `frage_lar_klag_person`: „Ab dem Todestag steht die Antwort offen“; offen ist nur der Todestag selbst, und kein
Konjunkt belegt ihn. Fix: „Am Todestag selbst“ und Konjunkt `⟨2024, 5, 10⟩ = .offen`.

## Klasse 4

D1 Fragen ohne Konjunkt für einen Teil der Antwort: `frage_lar_wr_wertung` („Erst wenn … abgelaufen, offen“), `frage_kuku_entscheidungsfrist`
(„wenige Tage später offen“). Ungenannt im Text, aber bewiesen: Einwilligung (`frage_lar_klag_person`), nicht feststellbarer Tod
(`frage_lar_wr_person`). `frage_lar_wr_person`: den „späteren Tag“ als Lesart kennzeichnen. `frage_lar_noe_besonders`: „am 1. Juni 1930 geboren“.
`frage_bgld_hoechstsumme`: der Satz zum § 4 Abs 2 Schlussteil ist Wortlaut ohne Satz.
D2 BgldParteienfoerderung, „Befunde“ und `valorisiert_nah`: „Abweichung zum Ausgangsbetrag“. Gemeint ist der ungerundete valorisierte Betrag.
D3 KKFG, „Befunde“: „sagt das Modell `none`“; `kunstAmBau` gibt `.unrundet`.
D4 Befunde ohne Bedingungen: Landesarchive (20 bzw. 30 Jahre „gesperrt“: „soweit keine Ausnahme des Abs 1“); Effizienz (`automatisierung_stufen`:
Nicht-Wohngebäude, realisierbar, Beleuchtung über 290 kW bis Ende 2027); `messabstand_antiton` („im Bereich 1 bis unter 50 MW“).
D5 Als Sätze bzw. Schlüsselsätze geführte Entfaltungen und Einzelwerte kennzeichnen: `klag_vor_fassung`, `noe_vor_fassung`, `ooe_vor_fassung`,
`wr_vor_fassung`, `an_laeuft`, `an_abgelaufen`, `an_am_tag`, `aussetzung_braucht_beides`, `motor_fest_offen`, `turbine_last`,
`hoechstens_eine_wiederholung` (nur 0, 1, 2). `misch_darueber` ist nicht die „Gegenrichtung“ zu `misch_zwischen`.
`bhkw_stufen`: „höheren CO-Wert“ als „als Biogas“ fassen und den Vergleich bei 250 kW belegen oder streichen.

## Nachtrag

Das Ingenieurgesetz-Paket (Funde C1, C2) ist nicht Teil dieses Beitrags und folgt gesondert.
