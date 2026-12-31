import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Meldefristen nach dem Burgenländischen EU-Berufsangelegenheiten-Gesetz (§ 9)

Landesrecht Burgenland, Gesetzesnummer 20001056 (RIS: Burgenländisches EU-Berufsangelegenheiten-Gesetz). Modelliert
ist die Frist „spätestens drei Tage nach einer Entscheidung“ in zwei Fällen: die Übermittlung an die zuständigen
Behörden der anderen EU-Mitgliedstaaten, der EWR-Vertragsstaaten und der Schweiz nach einer Entscheidung über die
vollständige oder teilweise Beschränkung oder Untersagung der Berufsausübung (§ 9 Abs 2) und die Benachrichtigung
nach einer rechtskräftigen gerichtlichen Entscheidung über gefälschte Berufsqualifikationsnachweise („binnen drei
Tagen nach Vorliegen einer rechtskräftig gerichtlichen Entscheidung“, § 9 Abs 4). Fassung: LBG40020038, in Kraft
seit 25. 5. 2018; Vorfassung (in Kraft vom 18. 1. 2016 bis 24. 5. 2018, Dokumentnummer im PR-Text).

Fassung: Gesetzesnummer 20001056. Quellen (RIS): § 9 (`LBG40020038`, in Kraft seit 25. 5. 2018; Vorfassung in Kraft seit 18. 1. 2016, Dokumentnummer im PR-Text).

## Geltungsbeginn

Das Gesetz gilt ab dem 18. 1. 2016 (§ 15 Abs 1). Die Vorfassung (bis 24. 5. 2018) hat für Abs 2 und Abs 4 dieselbe
Frist „drei Tage“; geändert hat § 15 Abs 2 mit der Fassung LGBl. Nr. 40/2018 die Angaben, die zu übermitteln sind, nicht die Frist
(am Wortlaut der Vorfassung geprüft). Vor dem 18. 1. 2016 gibt `rechtzeitigAb` kein Ergebnis (`none`); `rechtzeitig` selbst rechnet für jedes Datum.

## Lesarten

* **Tage (Lesart).** Gezählt werden Kalendertage. Der Tag des Ereignisses zählt nicht mit, der dritte Tag danach ist der
  letzte. Der Text sagt nicht, ob Werktage gemeint sind; das Modell folgt dem Wortlaut „Tage“. Das Gesetz nennt an anderer Stelle den
  „Werktag“ (§ 2 Abs 5, Beginn der Entscheidungsfristen), hier aber „Tage“; das stützt die Lesart.
* **Ereignis (Lesart).** Bei Abs 2 ist es der Tag der Entscheidung. Bei Abs 4 nimmt das Modell den Tag des Vorliegens als den Tag
  an, an dem die Entscheidung bei der Behörde einlangt. Der Wortlaut sagt nur „nach Vorliegen“; ob die Rechtskraft oder die
  Ausstellung gemeint ist, ist offen und hier nicht entschieden.
* **Ende auf einem Samstag, Sonntag oder Feiertag (Annahme, nicht geregelt).** Das Landesgesetz sagt nicht, ob das Ende auf den
  nächsten Werktag rückt. Das Modell rechnet deshalb beide Enden: Eine Meldung bis zum nächsten Werktag, also innerhalb einer
  Woche nach dem Ende (Annahme: ein Wochenende und ein Feiertag), ist `offen`; danach ist sie `nein`.
* **Feiertage** sind Tatsachen und werden nicht gerechnet: Die Eingabe `feiertagAmEnde` ist ein Pflichtfeld. Karfreitag und der
  24. Dezember sind für die Eingabe wie ein Feiertag zu behandeln, wenn sie nicht als Werktag gelten; dann ist die Meldung am
  Werktag danach `offen`, nicht `nein`.
* **Frühjahr 2020.** Eine Frist, die in die Zeit vom 22. 3. bis 30. 4. 2020 fällt, kann durch die COVID-19-Regeln gehemmt sein
  (`fruehjahr2020Beruehrt`). Ob das COVID-19-VwBG auf diese Meldepflicht der Behörde anzuwenden ist, ist nicht geprüft und
  deshalb `offen`; wird die Frist gehemmt, verlängert sie sich um höchstens 40 Tage (die Zeit vom 22. 3. bis 30. 4.).

## Nicht modelliert

* § 9 Abs 1: welche Berufe und Fälle der Vorwarnung unterliegen (Beschränkung oder Untersagung im Bereich Pflege und Erziehung
  Minderjähriger, landesgesetzlich geregelte Berufe). Der Tatbestand ist eine Rechtsfrage, keine Frist.
* § 9 Abs 3 (unverzügliche Unterrichtung der Behörden der anderen EU-Staaten nach Ablauf der Geltungsdauer) und § 9 Abs 5
  (unverzügliche schriftliche Information des Berufsangehörigen, Antrag auf Überprüfung, Richtigstellung): „unverzüglich“ ist keine
  Zahl der Tage.
* § 8 (Verwaltungszusammenarbeit, Informationsaustausch nach Art. 8, Art. 56 Abs 2 und Art. 10 der Richtlinie 2018/958/EU), § 10
  (Abwicklung über das IMI) und § 11 (Verbindungsstelle).
* §§ 11a bis 11g (Verhältnismäßigkeitsprüfung vor neuen Berufsreglementierungen, Begutachtungsfrist in § 11f) und § 14
  (Umsetzungshinweise). Die Begutachtungsfrist ist nicht in Tagen bestimmt.
* Rechtsprechung: Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab keine Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Meldefristen § 9 Abs 2 und 4 Burgenländisches EU-Berufsangelegenheiten-Gesetz (drei Tage) | `rechtzeitig`, `feiertag_macht_offen`

namespace AustrianLawLean.BgldEUBAG.Vorwarnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Frist „spätestens drei Tage nach …“ in § 9 Abs 2 und Abs 4. -/
def fristTage : Nat := 3

/-- Der letzte Tag der Frist: der dritte Tag nach dem Ereignis (Lesart, siehe Dateikopf). -/
def fristEnde (ereignis : Datum) : Datum := Datum.plusTage ereignis fristTage

/-- Ein Tag ist Werktag, wenn er nicht Samstag (`wochentag` 5) oder Sonntag (6) ist und kein Feiertag. -/
def istWerktag (t : Datum) (feiertag : Bool) : Bool :=
  decide (Datum.wochentag t < 5) && !feiertag

/-- Annahme: Nach einem Ende auf einem Nicht-Werktag rückt die Frist nach Lesart höchstens eine Woche weit. -/
def verschiebePuffer : Nat := 7

/-- Die Hemmung im Frühjahr 2020 verlängert eine Frist höchstens um die Tage ihrer Überlappung mit dem 22. 3. bis 30. 4. 2020 (40 Tage). -/
def hemmungPuffer : Nat := 40

/-- Die Frist läuft in die Zeit vom 22. 3. bis 30. 4. 2020, in der die COVID-19-Regeln Fristen vor Behörden gehemmt haben
    können (Lesart, siehe Dateikopf). -/
def fruehjahr2020Beruehrt (ereignis : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (fristEnde ereignis) && Datum.le ereignis ⟨2020, 4, 30⟩

/-- Wie weit nach dem Ende eine Meldung noch `offen` ist: die Hemmung (wenn die Frist sie berührt) und die Verschiebung
    (wenn das Ende kein Werktag ist). -/
def offenFenster (ereignis : Datum) (feiertagAmEnde : Bool) : Nat :=
  (if fruehjahr2020Beruehrt ereignis then hemmungPuffer else 0) +
  (if istWerktag (fristEnde ereignis) feiertagAmEnde then 0 else verschiebePuffer)

/-- Die Frist des § 9 Abs 2 und Abs 4 (Burgenland). `none`, wenn die Meldung vor dem Ereignis liegt (unmögliche Eingabe).
    Sonst `ja`, wenn die Meldung spätestens am letzten Tag ergeht; `offen`, wenn sie nach dem Ende, aber noch innerhalb des
    Fensters von `offenFenster` ergeht (Verschiebung oder Hemmung nicht entschieden); sonst `nein`. -/
def rechtzeitig (ereignis meldung : Datum) (feiertagAmEnde : Bool) : Option Wertung :=
  if Datum.lt meldung ereignis then none
  else if Datum.le meldung (fristEnde ereignis) then some .ja
  else if Datum.le meldung (Datum.plusTage (fristEnde ereignis) (offenFenster ereignis feiertagAmEnde)) then some .offen
  else some .nein

/-- Das Inkrafttreten des Gesetzes (§ 15 Abs 1: 18. 1. 2016). -/
def fassungAb : Datum := ⟨2016, 1, 18⟩

/-- Die Frist mit dem Inkrafttreten des Gesetzes: vor dem Inkrafttreten `none`. -/
def rechtzeitigAb (inkraft ereignis meldung : Datum) (feiertagAmEnde : Bool) : Option Wertung :=
  if Datum.lt ereignis inkraft then none else rechtzeitig ereignis meldung feiertagAmEnde

/-- Ein Feiertag am Ende der Frist (ohne Hemmung) macht eine Meldung bis zum nächsten Werktag `offen` statt `nein`: Der Wortlaut
    sagt nicht, ob die Frist auf den nächsten Werktag rückt. Vorausgesetzt ist, dass die Meldung nicht vor dem Ereignis liegt,
    nach dem Ende liegt und höchstens eine Woche nach dem Ende. Danach gilt die Annahme aus `verschiebePuffer` nicht mehr. -/
theorem feiertag_macht_offen (e m : Datum) (hvor : Datum.lt m e = false)
    (hspaet : Datum.le m (fristEnde e) = false)
    (hfenster : Datum.le m (Datum.plusTage (fristEnde e) verschiebePuffer) = true)
    (hfr : fruehjahr2020Beruehrt e = false) :
    rechtzeitig e m true = some .offen := by
  unfold rechtzeitig offenFenster
  simp [hvor, hspaet, hfr, hfenster, istWerktag]

/-- Beispiel: Entscheidung am Montag, 1. 3. 2027. Das Ende ist der 4. 3. 2027 (Donnerstag, ein Werktag). -/
example : fristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 4⟩ := by decide +kernel

/-- Beispiel: Die Meldung am letzten Tag ist rechtzeitig; am nächsten Tag ist sie bei einem Werktag als Ende `nein`. -/
example : rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ false = some .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ false = some .nein := by
  decide +kernel

/-- Beispiel: Ende am Feiertag, dann `offen`. -/
example : rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ true = some .offen := by
  decide +kernel

/-- Beispiel: Entscheidung am Mittwoch, 3. 3. 2027; das Ende fällt auf den Samstag, 6. 3. 2027. Am Samstag ist die Meldung `ja`,
    am Montag, 8. 3. 2027, `offen`; erst am Sonntag, 14. 3. 2027, ist sie `nein`. -/
example : rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ false = some .ja ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ false = some .offen ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 14⟩ false = some .nein := by
  decide +kernel

/-- Beispiel: Vor dem Inkrafttreten kein Ergebnis, am Tag des Inkrafttretens eines. -/
example : rechtzeitigAb fassungAb ⟨2016, 1, 17⟩ ⟨2016, 1, 18⟩ false = none ∧
    rechtzeitigAb fassungAb ⟨2016, 1, 18⟩ ⟨2016, 1, 21⟩ false = some .ja := by
  decide +kernel

/-- Beispiel: Entscheidung am Montag, 6. 4. 2020, in der Frühjahr-2020-Zeit. Ende Donnerstag, 9. 4. 2020; die Meldung am Freitag,
    10. 4. 2020, ist `offen` (ohne die Hemmung wäre sie `nein`). -/
example : rechtzeitig ⟨2020, 4, 6⟩ ⟨2020, 4, 10⟩ false = some .offen := by
  decide +kernel

/-- Beispiel: Eine Meldung vor dem Ereignis ist eine unmögliche Eingabe: kein Ergebnis. -/
example : rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ false = none := by
  decide +kernel

end AustrianLawLean.BgldEUBAG.Vorwarnung
