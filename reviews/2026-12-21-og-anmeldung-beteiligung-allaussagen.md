# Review: UGB §§ 106 bis 109, Allaussagen und Fragen (21. 12. 2026)

Gegenstand: `AustrianLawLean/UGB/OGAnmeldungBeteiligungAllaussagen.lean`, `AustrianLawLean/Fragen/OGAnmeldungBeteiligung.lean` (Ausgangsmodul `AustrianLawLean/UGB/OGAnmeldungBeteiligung.lean` unverändert, Wortlaut aus dessen Kopf). Maßstab: `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3. Kein RIS-Zugriff.

Bau: `lake build AustrianLawLean.UGB.OGAnmeldungBeteiligungAllaussagen AustrianLawLean.Fragen.OGAnmeldungBeteiligung --wfail` grün. Kein `sorry`, `axiom`, `native_decide` (grep). Beide Module stehen in `AustrianLawLean.lean` und `site/module.md`.

Gesamturteil: Die Sätze sind richtig und beweisen im Kern, was die Docstrings sagen. Keine verdrehte Ungleichung (Klasse 1), kein sachlicher Widerspruch zum Gesetzestext (Klasse 2). Es gibt aber einen Satz, dessen Name und Docstring mehr behaupten als der Beweis (Klasse 3), und zwei Fragen, deren Antworttext über ihren Lean-Satz hinausgeht.

## Klasse 1: verdrehte Ungleichungen, Rundung

Keine. `nachschuss_verteilung_summe_le` (Summe der abgerundeten Anteile höchstens der Betrag) ist in der richtigen Richtung bewiesen: Abrunden kann nur weniger verteilen. Das Beispiel 1001 bei 60 : 40 (600 + 400 = 1000, Rest 1) zeigt es. `vollstaendig_mono_vorliegend` ist richtig gelesen (vollständig für mehr vorliegende Tatsachen, dann auch für weniger).

## Klasse 2: sachliche Widersprüche

Keine.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

1. **`beteiligung_gleiche_teile_nur_null`** (Allaussagen, Satz bei Zeile 248; Befund § 109 Abs 1, Zeile 27 bis 29). Name und Docstring („Gleiche Teile gibt es nur, wenn alle Werte null sind“) sowie der Befund („gleiche Teile gibt es nur, wenn alle Werte null sind“) behaupten eine Aussage über die Werte. Bewiesen wird nur `k = beitraege.length` aus `beteiligung beitraege = .gleicheTeile k`. Dass dann alle Kapitalanteile null sind, steht nirgends. Vorschlag: Schlussfolgerung ergänzen (`∀ b ∈ beitraege, b.kapitalanteil = some 0`) oder Name, Docstring und Befund auf „die Zahl der Teile ist die Zahl der Beiträge“ kürzen. Dazu: Der Docstring nennt die Lesart zu ‚im Zweifel‘ nicht (der Befund tut es im Klammersatz); bei Ergänzung die Lesart (Annahme 3 des Ausgangsmoduls) dort nennen, wo der Satz steht.

2. **`frage_beteiligung_arbeitsgesellschafter`** (Fragen, Antwort): „Haben dagegen alle Beiträge einen bestimmten Wert, ist die Beteiligung nie offen.“ Der Satz beweist das nur für `ws.map Beitrag.einlage`, also für reine Einlagen. Ein Beitrag `.dienste (some k)` hat auch einen bestimmten Wert und ist nicht erfasst. Der passende Satz `beteiligung_offen_gdw` liegt vor: Die Aussage mit `∀ beitraege, (∀ b ∈ beitraege, b.kapitalanteil ≠ none) → beteiligung beitraege ≠ .offen` ist daraus ableitbar. Alternativ die Antwort auf „reine Einlagen“ beschränken.

3. **`frage_nachschuss_offen_oder_keine`** (Fragen): Die Antwort sagt „(oder fehlt die Mehrheit)“ führe sicher zu keiner Pflicht. Der Lean-Satz enthält den Fall `a = .nein` nicht (nur `(.ja, .offen)`, `(.ja, .nein)`, `(.offen, .nein)`); `.offen .nein` ist „Mehrheit offen, Fortführung fehlt“, nicht „Mehrheit fehlt“. Der Fall folgt aus `nachschuss_keine_gdw`, steht aber nicht im Frage-Satz. Außerdem nennt die Antwort das Beispiel „1001 Cent bei 60 : 40 ergeben 600 und 400 Cent“, im Frage-Satz steht nur die Allaussage (`≤ betrag`), das Zahlenbeispiel steht allein als `example` im Allaussagen-Modul. Und es beantwortet nicht die gestellte Frage (Pflicht ja oder nein), sondern ist ein Anhang. Vorschlag: Konjunkt `nachschusspflicht false .nein .offen = .keine` (oder die Allaussage `nachschuss_keine_gdw`) aufnehmen; das Verteilungsbeispiel entweder in den Satz aufnehmen oder aus der Antwort streichen.

4. **`frage_anmeldung_alle_gesellschafter`** (Fragen): Die Antwort „Nein“ gilt im Modell nur unter einer nicht genannten Annahme, dass der Steuerberater nicht als Bevollmächtigter für den dritten Gesellschafter handelt. Das Modell kennt keine Vertretung bei der Anmeldung (`alleHabenAngemeldet` vergleicht Personen). Das Gesetz (§ 107 Abs 1: „Die Anmeldungen sind von sämtlichen Gesellschaftern zu bewirken.“) sagt zu Vertretung nichts; ein Umkehrschluss („Vertretung ausgeschlossen“) ist es nicht, aber die Antwort liest sich so. Die Annahme (1) des Ausgangsmoduls nennt nur die feststehende Gesellschafterliste. Vorschlag: In der Antwort ergänzen: Annahme, der Berater handelt nicht für den dritten Gesellschafter (Vertretung nicht modelliert, Wortlautfrage ohne Rechtssatz), oder die Frage umformulieren („nur als Fremder“).

## Klasse 4: kleinere Unschärfen

5. **`nachschuss_verteilung_summe_le`** (Docstring): „… und gibt jedem Anteil einen Betrag“. Das beweist erst `nachschuss_verteilung_laenge`; der Satz selbst zeigt nur `≤ betrag`. Zweiten Halbsatz streichen oder auf den Längensatz verweisen. Im Befund (Zeile 30 bis 33) stehen beide Namen, dort ist es richtig.

6. **`verzicht_nie_wirksam_festgestellt`** (Docstring): „im Vorhinein ist er unwirksam“ ist nicht Teil des Satzes (er beweist nur `≠ .ja`, auch für `true`/`false`). Der Teilsatz gehört zu `og_anmeldung_verzicht_beispiele` im Ausgangsmodul. Der Satz ist als ‚ausgewiesen‘ geführt, das ist richtig; nur den Halbsatz bereinigen.

7. **Sätze, die nur eine Definition entfalten, aber als Befund geführt sind** (AGENTS 3.2: im Docstring ‚ausgewiesen‘ kennzeichnen, nicht als Schlüsselsatz führen):
   * `massgeblich_vertrag_vor_gesetz` (`⟨rfl, rfl⟩`, nicht als ‚ausgewiesen‘ geführt, steht im Befund § 108). Der Docstring „geht der gesetzlichen immer vor“ steht zudem in Spannung zu `quelle_zwingend_gesetz` (dort geht das Gesetz bei zwingender Vorschrift vor); gemeint ist nur der Baustein ohne die Zwingend-Ausnahme. Das im Docstring sagen oder den Satz zu den ‚ausgewiesenen‘ stellen.
   * `nachschuss_vertrag_besteht`, `quelle_zwingend_gesetz`, `quelle_ohne_abrede_gesetz`, `nachschuss_verteilung_laenge`, `pflichtziffern_immer_erforderlich` (jeweils `simp [def]` bzw. `Or.inl`): Entfaltungen der Definition. Sie sind als Zeile im Befund hilfreich, aber nicht als ‚ausgewiesen‘ gekennzeichnet; der erste Teil von `beteiligung_kapital_summe` (`n = z.sum`) ist es ebenso, der tragende Teil ist `z.length = beitraege.length`.
   * Als Schlüsselsatz in der Modultabelle stehen `anmeldung_vollstaendig_gdw` und `alle_angemeldet_gdw`; beide übersetzen eine Bool-Funktion in die Prop-Form (`List.all`/`filter`, im Kern Entfaltung). Das ist als Spezifikation vertretbar, sollte aber als solche im Docstring stehen (‚Spezifikationssatz, entfaltet die Definition‘); die Sätze, die etwas Neues zeigen (`nachschuss_keine_gdw`, `beteiligung_offen_gdw`, `nachschuss_verteilung_summe_le`), tragen die Tabelle.

8. **Satznamen nicht projektweit eindeutig:** `summe_anteile_le` kommt auch in `EO/Unterhaltsexekution.lean` und `KatFG/Landesmittel.lean` vor (verschiedene Namensräume, der Bau läuft). AGENTS 3.2 verlangt Eindeutigkeit im ganzen Projekt. Umbenennen, z. B. `nachschuss_summe_anteile_le`. (Sonst sind die Namen eindeutig; geprüft für `fehlend_leer_gdw`, `filterMap_id_length`, `alle_angemeldet_*`, `quelle_gdw_bereich`, `nachschuss_*`, `austritt_nur_ohne_zustimmung`, `mitwirkung_ohne_abrede`, `beteiligung_offen_gdw`.)

9. **`austritt_nur_ohne_zustimmung`**: Der Satz ist eine Äquivalenz (`isSome ↔ …`), der Name sagt nur eine Richtung; unschädlich, weil schwächer als bewiesen. Der Docstring „gibt es nur … sonst gibt der Satz nichts (`none`)“ ist richtig; er sagt aber „ein Austrittsrecht gibt es“, bewiesen ist nur, dass die Definition einen Wert liefert (`some .nein`, `some .offen`, `some .ja`: das Recht hängt noch an der Wertung ‚angemessene Frist‘). Besser: „Satz 2 gibt nur dann eine Aussage (`some`), wenn …“. Die Klage-Alternative (`ausschlussVoraussetzungen`) deckt kein Satz ab, der Befund nennt nur das Austrittsrecht (kein Fehler).

10. **`zeichnungspflichtige_teilmenge`** (Docstring und Befund): „Zeichnen müssen nur Gesellschafter … genau die mit dem Merkmal ‚soll vertreten‘.“ Der Text des § 107 Abs 2 nennt die Pflicht der Vertretenden; für die übrigen schweigt er. „Nur“ ist im Modell richtig (Filter), im Docstring der Satz „Zeichnen müssen nur …“ liest sich als Umkehrschluss. Auf „im Modell sind zeichnungspflichtig genau die mit dem Merkmal“ umformulieren. Der Teil `length ≤ length` ist trivial (Filter), der Befund hebt ihn als Inhalt hervor.

11. **Mutationstest-Absatz** (Kopf, „Jeder Satz hängt an den Definitionen des Ausgangsmoduls, dessen Mutationstest dort steht“): Das ist keine Prüfung der neuen Sätze; laut Ausgangsmodul gab es für `alleHabenAngemeldet`, `zeichnungspflichtige`, `massgeblich` keinen gültigen Werkzeug-Mutanten. Für Handmutanten (z. B. `all` zu `any`, Filter umgekehrt, Bereich 109 bis 122 verschoben) kann man gezielt prüfen, ob die neuen Sätze brechen (`tools/mutiere.py … --saetze-in`); mindestens den Satz so formulieren: ‚nicht gelaufen; nicht geprüft, ob die neuen Sätze Mutanten töten‘. Aus meiner Durchsicht: `alle_angemeldet_gdw` und `quelle_gdw_bereich` würden Mutanten dieser Art töten.

12. **Hausstil:** Fragen, Antwort 1: „Die Anmeldungen sind von sämtlichen Gesellschaftern zu bewirken“ steht wörtlich ohne „…“ in Klammern; entweder als Normzitat in „…“ (dann prüft das Gate den Wortlaut, er stimmt mit dem Kopf überein) oder als eigene Wörter umschreiben. Sonst durchgehend richtig: Rechtsprechung kommt nicht vor, ‚…‘ für Begriffe und Lesarten.

13. **Optional (AGENTS 3.2, Schnittstelle für Offen-Ausgänge):** Für `nachschusspflicht` fehlt ein Satz `… : Monoton …` (Verfeinerung einer offenen Wertung ändert nie ein feststehendes Ergebnis); `nachschuss_keine_gdw` und `nachschuss_besteht_gdw` sind die Hälften davon. Rückwirkender Zwang ist es nicht; bei einer weiteren Berührung nachziehen.

## Was geprüft und in Ordnung befunden wurde

* Wortlaut: Die Docstrings der Sätze folgen dem Wortlaut im Kopf des Ausgangsmoduls (§ 106 Satz 2: Pflichtziffern 2, 3, 4, 5, 7, 8, 16 sind sieben; bedingte 6, 9, 11, 15 und § 4 Z 2, 3, 5, 7; § 107 Abs 1 und 2; § 108 Bereich 109 bis 122; § 109 Abs 1, 3, 4).
* Lesarten: Abrunden (Kopf, Fragen-Kopf), ‚im Zweifel‘ bei Arbeitsgesellschaftern (Befund und Fragen-Antwort 2), ‚Beteiligung offen‘ sind gekennzeichnet und im Code nicht entschieden (`.offen`).
* Feststehend schlägt offen: `nachschuss_keine_gdw` ist richtig (`nein` links oder rechts → `keine`, Beispiel `.offen .nein = .keine`).
* Umkehrschluss: `austritt_nur_ohne_zustimmung` (`none`, nicht `nein`) und `quelle_gdw_bereich` (`none`, nicht ‚Gesetz‘) sind ehrlich.
* Keine toten Hilfssätze: `fehlend_leer_gdw`, `filterMap_id_length` und `summe_anteile_le` werden benutzt; `alle_angemeldet_mono` hat ein eigenes Beispiel; die ‚ausgewiesenen‘ Sätze sind im Kopf genannt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `beteiligung_gleiche_teile_summe_null` beweist jetzt auch, dass die Summe der bestimmten Werte null ist; Name, Docstring und Kopf angepasst. |
| 2 | `frage_beteiligung_arbeitsgesellschafter` nutzt `beteiligung_offen_gdw` für alle Beitragslisten mit bestimmtem Wert. |
| 3 | Frage zerlegt: `frage_nachschuss_offen_oder_keine` mit Satz zu fehlender Mehrheit, Verteilung als eigene Frage `frage_nachschuss_verteilung`. |
| 4 | Annahme (kein Bevollmächtigter, Vertretung nicht modelliert) in der Antwort genannt. |
| 5, 6, 9, 10 | Docstrings an den Beweis angepasst; `austritt_nur_ohne_zustimmung` heißt `austritt_gdw_ohne_zustimmung`. |
| 7 | Entfaltende Sätze als ausgewiesen gekennzeichnet; Docstring von `massgeblich_vertrag_vor_gesetz` ohne „immer“. Modultabelle nennt nun andere Sätze. |
| 8 | Hilfssatz in `nachschuss_anteile_summe_le` umbenannt. |
| 11 | Absatz zum Mutationstest ehrlich umformuliert. |
| 12 | Normwortlaut in Frage 1 steht in ‚…‘ als eigene Wiedergabe. |
| 13 | Nicht umgesetzt (Anregung); `nachschusspflicht` hat keine `Monoton`-Instanz im Ausgangsmodul. |
