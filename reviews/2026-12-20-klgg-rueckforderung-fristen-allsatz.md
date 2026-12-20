# Review: KlGG Rückforderungsfristen, Allsätze (`AustrianLawLean/KlGG/PachtzinsAllaussagen.lean`)

Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: `abloese_ja_pachtzins_ja`, `pachtzins_nein_abloese_nein`,
`pachtzins_ja_nicht_abloese_ja`, `ende_jahre_mono`, `rechtzeitig_ja_le_frueh`, das `example`, dazu die Definitionen
`rueckforderungInFrist`, `abloeseRueckforderbar`, `pachtzinsRueckforderbar` in `KlGG/Pachtzins.lean`.
Normtext: `.ris-cache/GF_10011324_2026-12-17.html` (KlGG, Fassung Dezember 2026), keine RIS-Abfrage. Build von
`AustrianLawLean.KlGG.PachtzinsAllaussagen --wfail` grün.

## Ergebnis

Keine Klasse-1- oder Klasse-2-Funde. Die Sätze beweisen, was ihre Typen sagen, und die Quantoren stimmen mit der Kopfprosa überein.
Zwei Aussagen sind überzogen (Klasse 3), vier Unschärfen (Klasse 4).

Richtungstest (mechanisch gelesen):
* `abloese_ja_pachtzins_ja`: Liegt das Ende der Ein-Jahres-Frist am Stichtag nicht vor dem Stichtag (frühester Rand), dann auch das der
  Drei-Jahres-Frist; Beweis über `frueh₁ ≤ frueh₃`. Richtung stimmt (Ein-Jahres-Ende nicht nach Drei-Jahres-Ende).
* `pachtzins_nein_abloese_nein`: `spaet₃ < tag` mit `spaet₁ ≤ spaet₃` gibt `spaet₁ < tag`. Richtung stimmt; `ende_frueh_le_spaet` ist
  für den Hilfssatz nötig und vorhanden.
* `pachtzins_ja_nicht_abloese_ja`: ein Paar (10. 5. 2027 / 10. 5. 2029) mit Pachtzins `ja`, Ablöse `≠ ja` (tatsächlich `nein`).
  Der Name sagt „nicht für alle“, bewiesen ist die Existenz eines Gegenbeispiels; das ist deckungsgleich.
* Hypothesen `gueltig = true` und `2000 ≤ jahr` werden nur von `Datum.plusMonate_mono_monate` verlangt und stehen in allen Sätzen;
  das `example` erfüllt sie mit `decide`. Die Quantoren (jede Regel `r`, jeder Kalender `k`, jeder Stichtag) sind echte Allquantoren,
  also auch `karfreitagNotifiziert = .offen`. Der Kopf („auch bei offener Notifikation des Karfreitags“) stimmt.

Normtext gegen Modell: § 11 Abs 5 Satz 2 „innerhalb eines Jahres, gerechnet vom Zeitpunkt der Leistung“, § 11 Abs 6 Satz 1 und
§ 5 Abs 4 Satz 1 „verjährt in jedem Fall innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung“. Beide knüpfen an denselben Tag
(Leistung), das Modell rechnet beide mit `rueckforderungInFrist` (1 bzw. 3 Jahre). Passt zum Text.

Fristbeginn: Die Lesart (Leistungstag zählt nicht mit, Ende am gleichnamigen Kalendertag mit Klemmregel, Lesart § 902 ABGB) steht in
`rueckforderungInFrist` ausdrücklich und im Modulkopf als Übernahme aus dem Grundmodul. Das ist ehrlich. Der Beweis hängt daran, dass beide
Fristen dieselbe Beginnregel haben; für andere Lesarten (etwa Ende am Vortag des gleichnamigen Tages) gilt der Satz nicht automatisch.
Der Kopf sagt das nicht, er sagt nur „keine neue Lesart“ (siehe 4.2).

## Klasse 3: überzogene Behauptungen

**3.1 `abloese_ja_pachtzins_ja`, Docstring: „… dann ist es die des überhöhten Pachtzinses aus derselben Leistung auch.“**
Rechtlich sind Ablöse (§ 11 Abs 5, Entschädigung an den Vorpächter) und Unterpachtzins (§ 11 Abs 6, § 5 Abs 4) verschiedene Ansprüche
aus verschiedenen Leistungen; „aus derselben Leistung“ unterstellt, dass eine Leistung beides ist. Bewiesen ist nur eine Aussage über die
Fristende-Arithmetik zweier Fristen ab demselben Datum. Auch Satz- und Modulname (`abloese_ja_pachtzins_ja`) lesen sich wie ein
rechtlicher Schluss. Vorschlag: „Eine Leistung vom Datum `leistung`, gerechnet einmal mit der Ein-Jahres-Frist (§ 11 Abs 5 Satz 2) und
einmal mit der Drei-Jahres-Frist (§ 11 Abs 6 Satz 1): Liegt der Stichtag in der ersten …“. Im Kopf entsprechend „die Frist für Ablöse ist
in der für Pachtzins enthalten“ nur als Aussage über die Fristen.

**3.2 `pachtzins_nein_abloese_nein`: Hemmung nicht genannt.** § 5 Abs 4 Satz 2 und § 11 Abs 6 Satz 2 hemmen die Verjährung des
Pachtzins-Anspruchs, solange ein Verfahren zur Festsetzung des Pachtzinses anhängig ist; `Pachtzins.lean` führt das als
`@nicht-modelliert` und sagt selbst, `rueckforderungInFrist` gebe „bei Hemmung zu früh das Ende der Frist“ an. Ein modelliertes „nein“ für
den Pachtzins ist daher bei anhängigem Verfahren nicht „verfristet“; die Aussage „Pachtzins verfristet (`nein`) → Ablöse verfristet“ gilt
nur im Modell ohne Hemmung. Der Modulkopf („Hemmung … siehe Grundmodul“, unter `## Nicht modelliert`) und der Docstring des Satzes
sollten den Vorbehalt dort nennen, wo das `nein` gelesen wird („ohne Hemmung“). Die Richtung `abloese_ja → pachtzins_ja` bleibt auch mit
Hemmung richtig (Hemmung verlängert nur), die andere nicht.

## Klasse 4: kleinere Unschärfen

**4.1 Veralteter Docstring in `KlGG/Pachtzins.lean`, `rueckforderung_fristen_vergleich`: „(nicht allgemein bewiesen)“.** Mit dem neuen
Modul stimmt das nicht mehr; Verweis auf `abloese_ja_pachtzins_ja` und `pachtzins_nein_abloese_nein` ergänzen (nur die Beispielfälle sind
Zahlenbeispiele). Der Kopf von `PachtzinsAllaussagen` zitiert diese Stelle zutreffend für den Zeitpunkt davor.

**4.2 Kopf nennt die Hypothesen nur teilweise.** „für jede Leistung ab dem Jahr 2000“ stimmt mit `2000 ≤ leistung.jahr`, aber `gueltig`
(gültiges Datum) fehlt im Kopf, und es fehlt der Grund der Jahresgrenze (Beweisvoraussetzung von `Datum.plusMonate_mono_monate`, kein
Rechtsgrund). Ein Satz „2000 und Gültigkeit sind Voraussetzungen des Hilfssatzes aus `Grundlagen.Datum`, keine Rechtsfrage“ genügt. Ebenso
fehlt der Satz, dass der Beweis an der gemeinsamen Beginnregel hängt (siehe oben).

**4.3 Offen-Ausgang nicht behandelt.** Beide Hauptsätze betreffen nur `ja` und `nein`. Der Kopf sagt „auch bei offener Notifikation“, aber
nicht, was bei `offen` gilt. Aus `frueh₁ ≤ spaet₁ ≤ spaet₃` folgt: Ablöse `offen` ⇒ Pachtzins `≠ nein`; Pachtzins `offen` ⇒ Ablöse `≠ ja`.
Kleiner Zusatzsatz oder ein Satz im Kopf, dass die offenen Fälle bewusst nicht behauptet werden. Als Monotonie-Aussage („Verfeinerung der
Notifikation …“) wäre sie nach `Grundlagen.WertungSchnittstelle` ohnehin üblich; der Satz ist aber kein neuer Fachergebnistyp, daher nur
Anregung.

**4.4 Platzierung des Hilfssatzes und der Modultabellen-Zeile.**
* `rechtzeitig_ja_le_frueh` ist die Umkehrung von `Fristende.rechtzeitig_ja_wenn_le_frueh`, das Gegenstück
  `Fristende.spaet_lt_of_rechtzeitig_nein` steht im Grundmodul. Beide gehören nach `Grundlagen/Fristende.lean`; der Docstring „ausgewiesen:
  Entfaltung von `Ende.rechtzeitig`“ untertreibt, der Beweis verlangt Fallunterscheidung über beide Konstruktoren. Es besteht ein
  Namenskonflikt-Risiko im Namensraum `KlGG.Pachtzins` nicht, wohl aber Duplikationsrisiko, sobald ein anderes Modul dasselbe braucht.
* Die Zeile `-- Modultabelle: …` steht innerhalb des Blockkommentars `/-! … -/` (Zeile 19). Der Erzeuger liest sie (`site/module.md` hat die
  Zeile), aber sie erscheint dadurch als Text im Modulkopf der API-Dokumentation. Üblich ist sie direkt unter dem Blockkommentar (etwa
  `KlGG/Pachtzins.lean`, `ASVG/BeitragsgrundlageAllaussagen.lean`).

## Zitatstil, Prosa, Sonstiges

* „…“ kommt in der Datei nirgends vor; die Anführungen ‚…‘ stehen für eigene Wörter bzw. einen Docstring-Hinweis. Hausstil eingehalten.
* Keine falsche Rechenaussage gefunden; das Beispiel (10. 5. 2027, Stichtage 10. 5. 2028, 11. 5. 2030, 10. 5. 2029) stimmt mit den
  Sätzen in `Pachtzins.lean` überein (10. 5. 2028 Mittwoch, 10. 5. 2030 Freitag, jeweils kein freier Tag). Der Docstring des `example`
  nennt „Stichtag 11. Mai 2030 (Pachtzins `nein`, damit Ablöse `nein`)“; der Code prüft Ablöse mit Leistung 2027 und Stichtag 2030-05-11
  = `nein`, das Pachtzins-`nein` ist dort nicht eigens als Satz aufgeführt, folgt aber aus dem Beweis. Unkritisch.
* Beweislast: Keine Rechtsprechung im Modul. Das ist hier angemessen (reine Rechenaussage), der Kopf dürfte es in einem Satz
  ausdrücklich sagen (`## Rechtsprechung`: keine, Verweis auf `Pachtzins`).
* Mutationsfestigkeit nicht geprüft (nur Review); die beiden Hauptsätze folgen aus den Grundlagenlemmas, das Gegenbeispiel kippt, wenn
  eine der Fristen vertauscht wird. Ein Satz „drei Jahre ≠ ein Jahr“ steht nicht eigens, ist aber durch `pachtzins_ja_nicht_abloese_ja`
  gedeckt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 „aus derselben Leistung“ | Docstring und Kopf: Aussage über die Fristen ab demselben Leistungsdatum, nicht über einen gemeinsamen Anspruch. |
| 3.2 Hemmung | Vorbehalt „ohne Hemmung“ im Kopf und im Docstring von `pachtzins_nein_abloese_nein`. |
| 4.1 veralteter Docstring | `rueckforderung_fristen_vergleich` in `KlGG/Pachtzins.lean` verweist auf die Allsätze (nur Docstring). |
| 4.2 Hypothesen | Kopf nennt Gültigkeit, Jahresgrenze (Hilfssatz, keine Rechtsfrage) und die gemeinsame Beginnregel. |
| 4.3 offen | Neu `abloese_offen_pachtzins_nicht_nein`, `pachtzins_offen_abloese_nicht_ja`. |
| 4.4 Platzierung | Modultabellen-Zeile unter den Blockkommentar verschoben. Der Hilfssatz bleibt im Modul (um `Grundlagen/Fristende.lean`, eine häufig berührte Datei, nicht anzufassen). |
| Rechtsprechung | Kopf: keine eigene. |
