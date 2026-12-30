import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Hinweisgeberschutzgesetz (K-HSchG): Meldestellen, Fristen, Schutz und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000454, Stand 30. Dezember 2026 (Dokumentnummern `LKT…`). Die Fristen der
§§ 10 und 14 gelten unverändert seit 11. November 2022; § 17 Abs 3 hat die Fassung vom 18. November 2025 (`LKT40020710`), die
frühere Fassung (11. November 2022 bis 17. November 2025) ist nicht gelesen.

Fassung: Gesetzesnummer `20000454`, § 2 (`LKT40020709`), § 3 (`LKT40017051`), § 4 (`LKT40017052`).

Zitate (Auszüge, im RIS geprüft):
* § 7 Abs 1 lit b (`LKT40017055`): „mit Ausnahme von Gemeinden mit weniger als 10.000 Einwohnern oder weniger als 50 Dienstnehmern“.
* § 10 Abs 2 (`LKT40017058`): „Das Einlangen einer Meldung ist binnen sieben Tagen ab ihrem Einlangen schriftlich zu bestätigen.“
* § 10 Abs 4 (`LKT40017058`): „Eine Rückmeldung hat spätestens drei Monate nach dem Einlangen der Meldung zu erfolgen.“
* § 14 Abs 7 (`LKT40017062`): „In hinreichend begründeten Fällen kann die Rückmeldung binnen sechs Monaten nach dem Einlangen der Meldung erfolgen.“
* § 17 Abs 3 (`LKT40020710`): „binnen sechs Monaten ab Kenntnis“.
* § 19 Abs 1 (`LKT40017067`): „mit einer Geldstrafe bis zu 5.000,- Euro, im Wiederholungsfall bis zu 10.000.- Euro“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Abgrenzung zum Bund:** Ein privater Arbeitgeber, der nicht zu den hier genannten Rechtsträgern gehört, und Bundesstellen fallen nicht unter
dieses Landesgesetz; für sie gilt das HinweisgeberInnenschutzgesetz (HSchG) des Bundes (§ 2 und § 3 Abs 1: Unternehmen und juristische Personen
des öffentlichen Sektors, siehe `HSchG`).

## Geltungsbeginn

§ 23 Abs 1: Das Gesetz gilt seit dem Tag nach der Kundmachung, für die §§ 7, 10, 14 und 19 seit 11. November 2022 unverändert. § 23 Abs 3
verlangte die Einrichtung der Meldekanäle binnen zwei Monaten (also bis Anfang 2023). Von § 17 Abs 3 ist nur die Fassung vom
18. November 2025 gelesen; eine Kenntnis davor ist `offen` (`anspruchRechtzeitig`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026 über den Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung zu § 7, § 10, § 14, § 17 Abs 3 oder § 19.

## Befunde

* **Gemeinden sind schon mit einer unterschrittenen Grenze befreit:** Eine Gemeinde ist nach dem Wortlaut erst dann von der Pflicht befreit, wenn sie unter 10.000
  Einwohner oder unter 50 Dienstnehmer hat. Pflichtig ist sie also nur, wenn beide Zahlen erreicht sind (`krnt_gemeinde_grenze`).
* **Fristen für anonyme Meldungen sind nicht geregelt:** Nach § 2 Abs 5 gilt das Gesetz nicht für anonyme Meldungen; § 10 Abs 1 Satz 2 nennt sie ausdrücklich für die Pflichten des Abs 1. Die Fristen der Abs 2 und 4 sind für sie ‚nicht geregelt‘: `none` (`krnt_anonym_keine_frist`).
* **Die Verlängerung auf sechs Monate gibt es nur extern:** § 10 Abs 4 kennt sie nicht, § 14 Abs 7 schon. Intern bleibt es bei drei Monaten
  (`krnt_rueckmeldung_grenze`, `krnt_externe_rueckmeldung`).
* **Rückmeldung nach Einlangen, nicht nach Bestätigung:** Anders als Oberösterreich zählt die Frist in Kärnten ab dem Einlangen der Meldung
  (`Meldung.einlangen`).

**Annahmen und Lesarten:**
* *Lesart (Fristen):* Der Tag des Einlangens wird nicht mitgerechnet; eine Frist in Monaten endet am gleichen Tag des Zielmonats, fehlt er,
  am letzten Tag dieses Monats (`plusMonate`). Dass der letzte Tag auf einen Feiertag fällt, verschiebt das Ende nicht sicher: beide Enden gelten,
  dazwischen `offen` (`fristEnde`, Grundlagen.Fristende).
* *Lesart (§ 7 Abs 1):* Die Zahl der Dienstnehmer ist der Durchschnitt der drei Monate mit dem höchsten Stand des Vorjahres (Satz 2 des
  Absatzes); sie ist eine Eingabe. Das Gesetz nennt keine Zählung der Einwohner; auch sie ist eine Eingabe.
* *Lesart (§ 17 Abs 3):* Die Frist beginnt mit der Kenntnis des Tages, der nicht mitgezählt wird.

## Nicht modelliert

§ 2 (Geltungsbereich, Abs 4 Landesvorrang, Abs 6 Ausnahmen für Verschlusssachen, Anwaltsgeheimnis, Beratungsgeheimnis, Strafprozess),
§ 3 (Begriffe), § 4 Abs 2 (Meldung an die Union), § 5 (Vertraulichkeit), § 6 und § 6a (Dokumentation und Offenlegung: die
Folgemaßnahmen der Stelle sind nicht als Eingabe geführt), § 8 und § 12 (Zugang), § 9 und § 13 (Anforderungen an die Kanäle), § 11 (Leiter
der externen Meldestelle, Bestellung, Ruhen), § 14 Abs 1 bis 3, 5, 6 und 8 bis 10 (Folgemaßnahmen, Weiterleitung), § 15 (Informationspflicht), § 16 (Evaluierung), § 17 Abs 1, 4 und 5 (Verbot der Vergeltung und geschützte Personen; nach Abs 5 nicht für Benachteiligungsverbote anderer Gesetze),
§ 18 (Beweislast, Haftungsbefreiung), § 19 Abs 2 (Versuch), § 20 (Datenschutz, Aufbewahrung ‚so lange … erforderlich‘ ohne feste Frist), § 21 (Verweisungen),
§ 22 (eigener Wirkungsbereich). § 23 Abs 3 (Einrichtung binnen zwei Monaten) liegt vor 2026 und ist nicht mehr zu prüfen.

@nicht-modelliert 20000454/p2/abs1-4: Sachlicher Geltungsbereich (Unionsrechtsbereiche); geht als Wertung in `schutzberechtigt` ein
@nicht-modelliert 20000454/p2/abs6-8: Ausnahmen vom Geltungsbereich, Personenbezeichnungen und Auslegungsregel
@nicht-modelliert 20000454/p4/abs2: Meldung an Stellen der Union unter den gleichen Voraussetzungen
@nicht-modelliert 20000454/p7/abs2: Heranziehung Dritter als Organisationsfrage, ohne Folge für die gerechneten Fristen und die Pflicht
@nicht-modelliert 20000454/p7/abs3: Einrichtung der Organisationseinheit nach Organisations- und Arbeitsrecht
@nicht-modelliert 20000454/p7/abs4: Zuweisung der internen Stelle des Landes an das Amt der Landesregierung; die Pflicht des Landes steht in Abs 1
@nicht-modelliert 20000454/p7/abs5: Gemeinsamer Betrieb ist eine Befugnis; an der Pflicht ändert er nichts
@nicht-modelliert 20000454/p10/abs1: Aufgaben der Stelle ohne Frist und Schwelle
@nicht-modelliert 20000454/p10/abs3: Ersuchen um weitere Angaben ohne Frist
@nicht-modelliert 20000454/p14/abs1-3: Aufgaben, Weiterleitung eingelangter Meldungen und Schulung, ohne die hier gerechnete Rückmeldefrist
@nicht-modelliert 20000454/p14/abs5-6: Prüfung der Meldung und Geheimnisschutz als Verfahrensregeln
@nicht-modelliert 20000454/p14/abs8-10: Mitteilung des Ergebnisses, Weiterleitung und Unterstützung ohne Frist in Tagen
@nicht-modelliert 20000454/p17@LKT40020710/abs1: Verbot der Vergeltungsmaßnahmen und sein Katalog (Wertungen)
@nicht-modelliert 20000454/p17@LKT40020710/abs4-5: Personenkreis und Vorrang anderer Benachteiligungsverbote
@nicht-modelliert 20000454/p19/abs2: Strafbarkeit des Versuchs ohne Betrag

## Mutationstest (Nacharbeit)

`tools/mutiere.py` über die geänderten Funktionen: Der einzige Überlebende vertauscht die Argumente von `Wertung.und` in `schutzberechtigt`
(kommutativ, gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7, 10, 14, 17 Abs 2 und 3, 19 K-HSchG | `krnt_gemeinde_grenze`, `krnt_rueckmeldung_grenze`, `krnt_bestaetigung_karfreitag`

namespace AustrianLawLean.KrntHSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zeitliche Geltung -/

/-- `Datum.toTag` zählt die Tage ab dem 1. Jänner 1600 (Grundlagen/Datum.lean); für ältere Jahre schneidet es ab. Die Funktionen, die den Tag prüfen, geben für nicht zählbare Daten `none` oder `offen` aus. `fristEnde` und die Ende-Funktionen prüfen nicht: nur mit zählbaren Daten aufrufen. -/
def zaehlbar (d : Datum) : Bool := 1600 ≤ d.jahr

/-- Tag des Inkrafttretens (Eingänge davor fallen nicht unter das Gesetz). -/
def inkrafttreten : Datum := ⟨2022, 11, 11⟩

/-! ## Interne Meldekanäle: wer ist verpflichtet (§ 7 Abs 1) -/

/-- Rechtsträger nach § 7 Abs 1. Die Zahlen sind Eingaben: die Zahl der Dienstnehmer ist der Durchschnitt nach § 7 Abs 1 Satz 2,
    die Einwohnerzahl ist eine Eingabe, weil das Gesetz keine Zählung nennt. -/
inductive Rechtstraeger where
  /-- Das Land (§ 7 Abs 1 lit a): immer verpflichtet. -/
  | land
  /-- Eine Gemeinde mit ihrer Einwohnerzahl und der Zahl der Dienstnehmer (§ 7 Abs 1 lit b). -/
  | gemeinde (einwohner dienstnehmer : Nat)
  /-- Ein Gemeindeverband mit seiner Zahl der Dienstnehmer und der Summe der Einwohner seiner Mitgliedsgemeinden (§ 7 Abs 1 lit c). -/
  | gemeindeverband (dienstnehmer mitgliederEinwohner : Nat)
  /-- Ein sonstiger durch Landesgesetz geregelter Selbstverwaltungskörper oder eine juristische Person mit ihrer Zahl der Arbeitnehmer
      (§ 7 Abs 1 lit d). -/
  | sonstige (arbeitnehmer : Nat)

/-- § 7 Abs 1 lit a bis d: Ist der Rechtsträger verpflichtet, einen internen Meldekanal einzurichten? Ausgenommen sind Gemeinden mit weniger als
    10.000 Einwohnern oder weniger als 50 Dienstnehmern, Gemeindeverbände mit weniger als 50 Dienstnehmern oder deren Mitgliedsgemeinden mit
    zusammen weniger als 10.000 Einwohnern, und sonstige Körperschaften mit weniger als 50 Arbeitnehmern. Die Befreiung steht fest, wenn die
    Zahlen sie tragen; sonst ist die Pflicht gegeben (`nein` nur bei Befreiung).
    @key 20000454/p7/abs1 -/
def internePflicht : Rechtstraeger → Wertung
  | .land => .ja
  | .gemeinde e d => if e < 10000 ∨ d < 50 then .nein else .ja
  | .gemeindeverband d e => if d < 50 ∨ e < 10000 then .nein else .ja
  | .sonstige a => if a < 50 then .nein else .ja

/-- § 7 Abs 1 lit b, Schwellen: 9 999 Einwohner oder 49 Dienstnehmer befreien, 10 000 und 50 nicht. Die Grenze ist scharf. -/
theorem krnt_gemeinde_grenze :
    internePflicht (.gemeinde 9999 60) = .nein ∧
    internePflicht (.gemeinde 10000 49) = .nein ∧
    internePflicht (.gemeinde 10000 50) = .ja := by decide +kernel

/-- § 7 Abs 1 lit c: Ein Gemeindeverband mit 50 Dienstnehmern ist pflichtig, wenn seine Mitgliedsgemeinden zusammen 10 000 Einwohner haben.
    Darunter befreit die Summe der Einwohner, und unter 50 Dienstnehmern befreit die Zahl der Dienstnehmer, auch bei 20 000 Einwohnern der
    Mitglieder. -/
theorem krnt_gemeindeverband_grenze :
    internePflicht (.gemeindeverband 50 10000) = .ja ∧
    internePflicht (.gemeindeverband 50 9999) = .nein ∧
    internePflicht (.gemeindeverband 49 20000) = .nein := by decide +kernel

/-- Sonstige Rechtsträger: 49 Arbeitnehmer befreien, 50 nicht. -/
theorem krnt_sonstige_grenze :
    internePflicht (.sonstige 49) = .nein ∧ internePflicht (.sonstige 50) = .ja := by decide +kernel

/-! ## Fristen der internen Meldestelle (§ 10) -/

/-- Eine eingegangene Meldung. `anonym` ist eine Tatsache (Pflichtfeld, kein Standardwert). -/
structure Meldung where
  /-- Tag des Einlangens. -/
  einlangen : Datum
  /-- Anonyme Meldungen fallen nicht unter § 10 Abs 1 Satz 2. -/
  anonym : Bool

/-- Hilfsfunktion: Aufgerufen nur von Funktionen, die vorher `zaehlbar` prüfen. Das Ende einer Frist mit dem rechnerischen letzten Tag `rechnerisch`. Ob ein Feiertag oder Wochenende das Ende nach § 33 Abs 2 AVG auf den
    nächsten Werktag verschiebt, steht im Wortlaut nicht; beide Enden gelten, dazwischen `offen` (Lesart, Grundlagen.Fristende). -/
def fristEnde (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- § 10 Abs 2: Das Einlangen ist binnen sieben Tagen ab dem Einlangen schriftlich zu bestätigen. Anonyme Meldungen: `none` (nicht geregelt).
    @key 20000454/p10/abs2 -/
def bestaetigungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some (fristEnde (m.einlangen.plusTage 7))

/-- § 10 Abs 4: Die Rückmeldung hat spätestens drei Monate nach dem Einlangen zu erfolgen. Intern gibt es keine Verlängerung auf sechs Monate
    (anders als § 14 Abs 7). Anonyme Meldungen: `none`.
    @key 20000454/p10/abs4 -/
def rueckmeldungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some (fristEnde (m.einlangen.plusMonate 3))

/-- Ist die Bestätigung am Tag `tag` noch rechtzeitig? `none` bei anonymen Meldungen. -/
def bestaetigungRechtzeitig (m : Meldung) (tag : Datum) : Option Wertung :=
  (bestaetigungEnde m).map (fun e => if zaehlbar tag then e.rechtzeitig tag.toTag else .offen)

/-- Ist die Rückmeldung am Tag `tag` noch rechtzeitig? `none` bei anonymen Meldungen. -/
def rueckmeldungRechtzeitig (m : Meldung) (tag : Datum) : Option Wertung :=
  (rueckmeldungEnde m).map (fun e => if zaehlbar tag then e.rechtzeitig tag.toTag else .offen)

/-- Die externe Rückmeldung (§ 14 Abs 7): drei Monate nach dem Einlangen, in hinreichend begründeten Fällen sechs Monate. `begruendet` ist die
    Wertung der Begründung; `offen` ergibt ein Ende zwischen beiden Fristen.
    @key 20000454/p14/abs7 -/
def externeRueckmeldungEnde (m : Meldung) (begruendet : Wertung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some <|
  match begruendet with
  | .ja => fristEnde (m.einlangen.plusMonate 6)
  | .nein => fristEnde (m.einlangen.plusMonate 3)
  | .offen => Ende.offen (fristEnde (m.einlangen.plusMonate 3)).frueh (fristEnde (m.einlangen.plusMonate 6)).spaet

/-- Beispiel: Eine Meldung, die am Montag, 2. März 2026 einlangt, ist bis Montag, 9. März 2026 zu bestätigen. Am 10. März ist es zu spät. -/
theorem krnt_bestaetigung_grenze :
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel

/-- Karfreitag als Fristende (2026: Karfreitag 3. April, Ostermontag 6. April): Einlangen am Freitag, 27. März 2026 ergibt den rechnerischen
    Tag 3. April. Ob die Bestätigung am Karfreitag oder erst am nächsten Werktag, Dienstag 7. April, fällig ist, lässt der Text offen. -/
theorem krnt_bestaetigung_karfreitag :
    bestaetigungRechtzeitig ⟨⟨2026, 3, 27⟩, false⟩ ⟨2026, 4, 3⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 27⟩, false⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 27⟩, false⟩ ⟨2026, 4, 8⟩ = some .nein := by decide +kernel

/-- Rückmeldung intern: Einlangen am 2. März 2026, drei Monate, also Dienstag 2. Juni 2026. Am 3. Juni ist sie zu spät. -/
theorem krnt_rueckmeldung_grenze :
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

/-- Monatsende: Einlangen am 31. Jänner 2026 ergibt drei Monate später den 30. April 2026 (Lesart: Monatsende, weil der 31. im April fehlt). -/
theorem krnt_rueckmeldung_monatsende :
    rueckmeldungRechtzeitig ⟨⟨2026, 1, 31⟩, false⟩ ⟨2026, 4, 30⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 1, 31⟩, false⟩ ⟨2026, 5, 1⟩ = some .nein := by decide +kernel

/-- Anonyme Meldungen: Der Text regelt für sie keine Bestätigung und keine Rückmeldung. `none` heißt ‚nicht geregelt‘, nicht ‚keine Frist‘. -/
theorem krnt_anonym_keine_frist :
    bestaetigungEnde ⟨⟨2026, 3, 2⟩, true⟩ = none ∧
    rueckmeldungEnde ⟨⟨2026, 3, 2⟩, true⟩ = none := by decide +kernel

/-- Externe Rückmeldung: Ohne Begründung endet die Frist am 2. Juni 2026; mit Begründung am 2. September 2026. Ist die Begründung offen, gilt
    jeder Tag dazwischen als offen. -/
theorem krnt_externe_rueckmeldung :
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 7, 1⟩ : Datum).toTag) = some .offen := by decide +kernel

/-- Extern wie intern: anonyme Meldungen und Eingänge vor dem Inkrafttreten geben `none`. -/
theorem krnt_extern_nicht_geregelt :
    externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, true⟩ .nein = none ∧
    externeRueckmeldungEnde ⟨⟨2021, 3, 2⟩, false⟩ .nein = none := by decide +kernel

/-! ## Externe Eingangsbestätigung -/

/-- § 14 Abs 4: Das Einlangen der Meldung bei der externen Meldestelle ist binnen sieben Tagen zu bestätigen, außer die hinweisgebende Person hat sich
    ausdrücklich dagegen ausgesprochen (`verzicht`) oder es besteht hinreichender Grund zur Annahme, dass die Bestätigung den Schutz ihrer
    Identität beeinträchtigen würde (`identitaetGefaehrdet`). `ja`: zu bestätigen; `nein`: davon ist abzusehen; `none`: nicht geregelt (anonyme
    Meldung oder Eingang vor dem Inkrafttreten).
    @key 20000454/p14/abs4 -/
def externeBestaetigungPflicht (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none
  else some (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet))

/-- § 14 Abs 4: Ende der sieben Tage ab dem Einlangen (nur die Obergrenze; „unverzüglich“ prüft das Modell nicht). `none`, wenn nicht zu bestätigen oder
    nicht geregelt; warum, sagt `externeBestaetigungPflicht`.
    @key 20000454/p14/abs4 -/
def externeBestaetigungEnde (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Ende :=
  match externeBestaetigungPflicht m verzicht identitaetGefaehrdet with
  | some .ja | some .offen => some (fristEnde (m.einlangen.plusTage 7))
  | _ => none

/-- Eingang am 2. März 2026: zu bestätigen, bis 9. März; mit Verzicht oder Gefahr für die Identität nicht; ist die Gefahr offen, ist offen. -/
theorem krnt_externe_bestaetigung :
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .nein = some .ja ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ true .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .ja = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .offen = some .offen ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, true⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 11, 10⟩, false⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 11, 11⟩, false⟩ false .nein = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .offen).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ true .nein = none := by decide +kernel

/-! ## Voraussetzungen des Schutzes -/

/-- § 4 Abs 1 mit § 3 Abs 5 und § 2 Abs 5: Ist die Person bei einer Meldung schutzberechtigt? Nötig sind Informationen aus dem beruflichen Zusammenhang (`beruflich`) und zum
    Zeitpunkt der Meldung hinreichender Grund zur Annahme, dass sie wahr sind (`wahrAnzunehmen`) und Verstöße im Geltungsbereich des Gesetzes
    betreffen (`geltungAnzunehmen`). Anonyme Meldende sind es nur, wenn ihre Identität ohne ihr Zutun bekannt wird (§ 2 Abs 5). Offenlegungen haben weitere Voraussetzungen und sind hier nicht gemeint.
    @key 20000454/p4/abs1
    @key 20000454/p2/abs5 -/
def schutzberechtigt (beruflich wahrAnzunehmen geltungAnzunehmen : Wertung) (anonym identitaetBekannt : Bool) : Wertung :=
  if anonym && !identitaetBekannt then .nein
  else Wertung.und beruflich (Wertung.und wahrAnzunehmen geltungAnzunehmen)

/-- Alle drei Voraussetzungen tragen den Schutz, jede fehlende verneint ihn; anonym gilt das erst, wenn die Identität ohne eigenes Zutun bekannt
    wird. -/
theorem krnt_schutz :
    schutzberechtigt .ja .ja .ja false false = .ja ∧
    schutzberechtigt .nein .ja .ja false false = .nein ∧
    schutzberechtigt .ja .nein .ja false false = .nein ∧
    schutzberechtigt .ja .ja .nein false false = .nein ∧
    schutzberechtigt .ja .offen .ja false false = .offen ∧
    schutzberechtigt .ja .ja .ja true false = .nein ∧
    schutzberechtigt .nein .ja .ja true false = .nein ∧
    schutzberechtigt .ja .ja .ja true true = .ja ∧
    schutzberechtigt .ja .nein .ja true true = .nein := by decide +kernel

/-! ## Wer an das Vergeltungsverbot gebunden ist (§ 17 Abs 2) -/

/-- Wer die Maßnahme setzt. -/
inductive Handelnder where
  /-- Organe des Landes (lit a). -/
  | landesorgan
  /-- Organe der Gemeinden und Gemeindeverbände (lit b). -/
  | gemeindeorgan
  /-- Mit Landes- oder Gemeindeverwaltung beauftragte Organe eines Selbstverwaltungskörpers, einer Anstalt, eines Fonds oder einer Körperschaft
      (lit c); `imRahmen`: im Rahmen der Beauftragung. -/
  | beauftragtesOrgan (imRahmen : Bool)
  /-- Mit Landes- oder Gemeindeverwaltung beauftragte Personen des Privatrechts (lit d). -/
  | beauftragtePrivate (imRahmen : Bool)
  /-- Alle anderen, etwa private Arbeitgeber ohne solchen Auftrag. -/
  | sonstige

/-- Die Art der Aufgabe, bei deren Besorgung die Maßnahme gesetzt wird. -/
inductive Aufgabe where
  /-- Hoheitsverwaltung in Angelegenheiten der Landesgesetzgebung. -/
  | hoheitLandessache
  /-- Hoheitsverwaltung in anderen Angelegenheiten. -/
  | hoheitSonst
  /-- Privatwirtschaftsverwaltung. -/
  | privatwirtschaft

/-- § 17 Abs 2: Gilt das Verbot der Vergeltungsmaßnahmen nach diesem Gesetz? Lesart: „durch“ a bis d bezieht sich auf Hoheits- und
    Privatwirtschaftsverwaltung. `ja`: es gilt; `nein`: nicht nach diesem Gesetz; bei Hoheitsverwaltung in Landessachen durch andere `offen`
    (dort ließe sich „durch“ auch nur auf die Privatwirtschaftsverwaltung beziehen). Andere Benachteiligungsverbote bleiben unberührt (Abs 5).
    @key 20000454/p17@LKT40020710/abs2 -/
def vergeltungsverbotGilt (h : Handelnder) (a : Aufgabe) : Wertung :=
  match h with
  | .landesorgan | .gemeindeorgan | .beauftragtesOrgan true | .beauftragtePrivate true =>
    match a with
    | .hoheitSonst => .nein
    | _ => .ja
  | _ =>
    match a with
    | .hoheitLandessache => .offen
    | _ => .nein

/-- Organe von Land und Gemeinde und Beauftragte im Rahmen ihres Auftrags sind gebunden, ein privater Arbeitgeber ohne Auftrag nach diesem Gesetz
    nicht. -/
theorem krnt_vergeltung_kreis :
    vergeltungsverbotGilt .landesorgan .privatwirtschaft = .ja ∧
    vergeltungsverbotGilt .gemeindeorgan .hoheitLandessache = .ja ∧
    vergeltungsverbotGilt .landesorgan .hoheitSonst = .nein ∧
    vergeltungsverbotGilt (.beauftragtesOrgan true) .privatwirtschaft = .ja ∧
    vergeltungsverbotGilt (.beauftragtesOrgan false) .privatwirtschaft = .nein ∧
    vergeltungsverbotGilt (.beauftragtePrivate true) .privatwirtschaft = .ja ∧
    vergeltungsverbotGilt (.beauftragtePrivate false) .privatwirtschaft = .nein ∧
    vergeltungsverbotGilt .sonstige .privatwirtschaft = .nein ∧
    vergeltungsverbotGilt .sonstige .hoheitSonst = .nein ∧
    vergeltungsverbotGilt .sonstige .hoheitLandessache = .offen := by decide

/-! ## Schutz vor Vergeltung (§ 17) und Strafen (§ 19) -/

/-- Die Fassung vom 18. November 2025 von § 17 Abs 3 ist gelesen; für eine Kenntnis davor ist die frühere Fassung nicht geprüft. -/
def fassungStichtag : Datum := ⟨2025, 11, 18⟩

/-- § 17 Abs 3: Die Ansprüche sind binnen sechs Monaten ab Kenntnis der Vergeltungsmaßnahme geltend zu machen. Der Tag der Kenntnis zählt nicht mit
    (Lesart). Vor dem 18. November 2025 `offen`: dort gilt die frühere Fassung, die nicht gelesen ist. Nur für Ansprüche nach diesem
    Abschnitt: spezifische Benachteiligungsverbote anderer Gesetze bleiben unberührt (Abs 5). Ansprüche gibt es nur, soweit das Verbot gilt
    (`vergeltungsverbotGilt`, Abs 2: etwa nicht gegen einen privaten Arbeitgeber ohne Auftrag der Verwaltung).
    @key 20000454/p17@LKT40020710/abs3 -/
def anspruchRechtzeitig (kenntnis tag : Datum) : Wertung :=
  if !(zaehlbar kenntnis && zaehlbar tag) || kenntnis.toTag < fassungStichtag.toTag then .offen
  else (fristEnde (kenntnis.plusMonate 6)).rechtzeitig tag.toTag

/-- Beispiel: Kenntnis am 2. März 2026, Frist bis 2. September 2026. Eine Kenntnis im Jahr 2025 vor der Fassung ist `offen`. -/
theorem krnt_anspruch_beispiel :
    anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein ∧
    anspruchRechtzeitig ⟨2025, 6, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- § 19 Abs 1: Verwaltungsstrafe bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, in Cent. Das sind Höchstbeträge (`bis zu`).
    @key 20000454/p19/abs1 -/
def hoechststrafeCent (wiederholt : Bool) : Nat :=
  if wiederholt then 1000000 else 500000

/-- Ausgewiesen (entfaltet nur die Definition): Die Wiederholung verdoppelt die Höchststrafe (500 000 und 1 000 000 Cent). -/
theorem krnt_strafe_doppelt :
    hoechststrafeCent false = 500000 ∧
    hoechststrafeCent true = 1000000 ∧
    hoechststrafeCent true = 2 * hoechststrafeCent false := by decide

end AustrianLawLean.KrntHSchG.Hinweisgeber
