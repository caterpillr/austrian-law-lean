import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Meldefristen und Überprüfung nach dem Burgenländischen EU-Berufsangelegenheiten-Gesetz (§ 9)

Landesrecht Burgenland, Gesetzesnummer 20001056 (RIS: Burgenländisches EU-Berufsangelegenheiten-Gesetz). Modelliert
ist die Frist „spätestens drei Tage nach einer Entscheidung“ in zwei Fällen: die Übermittlung an die zuständigen
Behörden der anderen EU-Mitgliedstaaten, der EWR-Vertragsstaaten und der Schweiz nach einer Entscheidung über die
vollständige oder teilweise Beschränkung oder Untersagung der Berufsausübung (§ 9 Abs 2; verpflichtet ist die jeweils zuständige Behörde, im
Wege der Verbindungsstelle, gegenüber der Schweiz nur, „sobald diese am EU-Binnenmarkt-Informationssystem (IMI) teilnimmt“, § 9 Abs 1) und die Benachrichtigung
nach einer rechtskräftigen gerichtlichen Entscheidung über gefälschte Berufsqualifikationsnachweise („binnen drei
Tagen nach Vorliegen einer rechtskräftig gerichtlichen Entscheidung“, § 9 Abs 4). Dazu die Rechte nach § 9 Abs 5: Die Behörde
informiert „unverzüglich schriftlich“ über die Meldung; die Betroffenen „kann eine Überprüfung der Rechtmäßigkeit der Meldung“
beantragen, bei Rechtswidrigkeit ist die Meldung richtig zu stellen oder zurückzuziehen. Abs 5 ist in der Fassung seit 2016
unverändert. Fassung: LBG40020038, in Kraft
seit 25. 5. 2018; Vorfassung `LBG40017671` (in Kraft vom 18. 1. 2016 bis 24. 5. 2018).

Fassung: Gesetzesnummer 20001056. Quellen (RIS): § 9 (`LBG40020038`, in Kraft seit 25. 5. 2018; Vorfassung `LBG40017671` in Kraft seit 18. 1. 2016).

@nicht-modelliert 20001056/p9@LBG40020038/abs1: welche Berufe und Fälle die Vorwarnung betrifft (Tatbestand); gerechnet ist nur die Frist, sobald eine Entscheidung vorliegt.
@nicht-modelliert 20001056/p9@LBG40020038/abs2/z1: Inhalt der Meldung.
@nicht-modelliert 20001056/p9@LBG40020038/abs2/z2: Inhalt der Meldung.
@nicht-modelliert 20001056/p9@LBG40020038/abs2/z3: Inhalt der Meldung.
@nicht-modelliert 20001056/p9@LBG40020038/abs2/z4: Inhalt der Meldung.
@nicht-modelliert 20001056/p9@LBG40020038/abs3: unverzügliche Unterrichtung nach Ablauf der Geltung: keine Zahl der Tage, ein Versäumnis bewertet das Modul nicht.
@nicht-modelliert 20001056/p9@LBG40020038/abs5/satz1: unverzügliche schriftliche Information der Betroffenen: keine Zahl der Tage.

## Geltungsbeginn

Das Gesetz gilt ab dem 18. 1. 2016 (§ 15 Abs 1). Die Vorfassung (bis 24. 5. 2018) hat für Abs 2 und Abs 4 dieselbe
Frist „drei Tage“; die geltende Fassung (LGBl. Nr. 40/2018) ergänzt in § 9 Abs 2 nur, dass die anzuschließenden Daten „personenbezogener“
Daten sind (am Wortlaut beider Fassungen verglichen). Vor dem 18. 1. 2016 gibt `rechtzeitigAb` kein Ergebnis (`none`); `rechtzeitig`
selbst rechnet für jedes Datum.

## Lesarten

* **Tage (Lesart).** Gezählt werden Kalendertage. Der Tag des Ereignisses zählt nicht mit, der dritte Tag danach ist der
  letzte. Der Text sagt nicht, ob Werktage gemeint sind; das Modell folgt dem Wortlaut „Tage“. Das Gesetz nennt an anderer Stelle den
  „Werktag“ (§ 2 Abs 5, Beginn der Entscheidungsfristen), hier aber „Tage“; das stützt die Lesart.
* **Ereignis (Lesart).** Bei Abs 2 ist es der Tag der Entscheidung. Bei Abs 4 nimmt das Modell den Tag des Vorliegens als den Tag
  an, an dem die Entscheidung bei der Behörde einlangt. Der Wortlaut sagt nur „nach Vorliegen“; ob die Rechtskraft oder die
  Ausstellung gemeint ist, ist offen und hier nicht entschieden.
* **Ende auf einem Samstag, Sonntag oder Feiertag (nicht geregelt).** Das Landesgesetz sagt nicht, ob das Ende auf den
  nächsten Werktag rückt. Das Modell rechnet deshalb beide Enden (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`,
  Kalender und Verschiebung wie § 33 Abs 2 AVG): `ja` bis zum dritten Tag, `offen` bis zum nächsten Werktag, danach `nein`.
* **Frühjahr 2020.** Berührt die Frist die Zeit vom 22. 3. bis 30. 4. 2020 (`fruehjahr2020Beruehrt`), kann sie nach § 1 Abs 1
  COVID-19-VwBG unterbrochen gewesen und mit 1. 5. 2020 neu gelaufen sein; sie endet dann spätestens am 4. 5. 2020. Ob das
  COVID-19-VwBG auf diese Meldepflicht der Behörde anzuwenden ist, ist nicht geprüft: Nach dem rechnerischen Ende ist eine
  Meldung bis zum 4. 5. 2020 `offen`.

## Nicht modelliert

* § 9 Abs 1: welche Berufe und Fälle der Vorwarnung unterliegen (Beschränkung oder Untersagung im Bereich Pflege und Erziehung
  Minderjähriger, landesgesetzlich geregelte Berufe). Der Tatbestand ist eine Rechtsfrage, keine Frist.
* § 9 Abs 2 Z 1 bis 4: die anzuschließenden Daten (Identität, Beruf, entscheidende Behörde oder Gericht, Umfang).
* § 9 Abs 3 (unverzügliche Unterrichtung der Behörden der anderen EU-Staaten nach Ablauf der Geltungsdauer) und § 9 Abs 5
  Satz 1 (unverzügliche schriftliche Information der Betroffenen): „unverzüglich“ ist keine Zahl der Tage. Für den Antrag auf
  Überprüfung nennt das Gesetz keine Frist.
* § 8 (Verwaltungszusammenarbeit, Informationsaustausch nach Art. 8, Art. 56 Abs 2 und Art. 10 der Richtlinie 2018/958/EU), § 10
  (Abwicklung über das IMI) und § 11 (Verbindungsstelle).
* §§ 11a bis 11g (Verhältnismäßigkeitsprüfung vor neuen Berufsreglementierungen, Begutachtungsfrist in § 11f) und § 14
  (Umsetzungshinweise). Die Begutachtungsfrist ist nicht in Tagen bestimmt.
* Rechtsprechung: Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab keine Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Meldefristen § 9 Abs 2 und 4 Burgenländisches EU-Berufsangelegenheiten-Gesetz (drei Tage), Abs 5 (Überprüfung) | `bgldeubag_rechtzeitig_bis_ende`, `bgldeubag_wochenende_offen`

namespace AustrianLawLean.BgldEUBAG.Vorwarnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Frist „spätestens drei Tage nach …“ in § 9 Abs 2 und Abs 4. -/
def fristTage : Nat := 3

/-- Der letzte Tag der Frist: der dritte Tag nach dem Ereignis (Lesart, siehe Dateikopf). -/
def fristEnde (ereignis : Datum) : Datum := Datum.plusTage ereignis fristTage

/-- Der Tag, mit dem eine nach § 1 Abs 1 COVID-19-VwBG unterbrochene Frist von drei Tagen nach dem Neubeginn am 1. 5. 2020 endet. -/
def neuesEnde2020 : Datum := fristEnde ⟨2020, 5, 1⟩

/-- Die Frist berührt die Zeit vom 22. 3. bis 30. 4. 2020 (auch mit dem auf den nächsten Werktag verschobenen Ende): Das Ereignis
    liegt spätestens am 30. 4., das Ende frühestens am 22. 3. (Lesart, siehe Dateikopf). -/
def fruehjahr2020Beruehrt (ereignis : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 (fristEnde ereignis)) && Datum.le ereignis ⟨2020, 4, 30⟩

/-- Die Frist des § 9 Abs 2 und Abs 4 (Burgenland). `none`, wenn die Meldung vor dem Ereignis liegt (unmögliche Eingabe).
    Sonst `ja` bis zum dritten Tag. Danach: in der Frühjahr-2020-Zeit `offen` bis zum 4. 5. 2020; sonst `offen` bis zum
    nächsten Werktag, wenn das Ende kein Werktag ist, und `nein` danach.
@key 20001056/p9@LBG40020038/abs2/satz1
@key 20001056/p9@LBG40020038/abs4 -/
def rechtzeitig (ereignis meldung : Datum) : Option Wertung :=
  if Datum.lt meldung ereignis then none
  else if Datum.le meldung (fristEnde ereignis) then some .ja
  else if fruehjahr2020Beruehrt ereignis then
    some (if Datum.le meldung neuesEnde2020 then .offen else .nein)
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (fristEnde ereignis) meldung)

/-- Das Inkrafttreten des Gesetzes (§ 15 Abs 1: 18. 1. 2016). -/
def fassungAb : Datum := ⟨2016, 1, 18⟩

/-- Die Frist mit dem Inkrafttreten des Gesetzes: vor dem Inkrafttreten `none`. -/
def rechtzeitigAb (inkraft ereignis meldung : Datum) : Option Wertung :=
  if Datum.lt ereignis inkraft then none else rechtzeitig ereignis meldung

/-- Wo der Antrag auf Überprüfung einer Meldung zu stellen ist. -/
inductive Pruefstelle where
  /-- Bei der Behörde, die die Meldung erstattet hat. -/
  | meldendeBehoerde
  /-- Bei der im Verfahren belangten Behörde (Meldung des Landesverwaltungsgerichts). -/
  | belangteBehoerde
  deriving DecidableEq, Repr

/-- § 9 Abs 5 Satz 2 und 3: Bei wem ist die Überprüfung der Meldung zu beantragen?
@key 20001056/p9@LBG40020038/abs5/satz2
@key 20001056/p9@LBG40020038/abs5/satz3 -/
def pruefstelle (meldungVomLandesverwaltungsgericht : Bool) : Pruefstelle :=
  if meldungVomLandesverwaltungsgericht then .belangteBehoerde else .meldendeBehoerde

/-- § 9 Abs 5 Satz 4: Muss die Behörde die Meldung richtig stellen oder zurückziehen? Bei festgestellter Rechtswidrigkeit ja;
sonst ordnet der Text nichts an (`offen`, auch wenn die Rechtswidrigkeit verneint wird).
@key 20001056/p9@LBG40020038/abs5/satz4 -/
def berichtigungPflicht (rechtswidrig : Wertung) : Wertung := if rechtswidrig = .ja then .ja else .offen

/-- Eine rechtswidrige Meldung ist richtig zu stellen oder zurückzuziehen. -/
theorem bgldeubag_berichtigung : berichtigungPflicht .ja = .ja ∧ berichtigungPflicht .nein = .offen ∧
    berichtigungPflicht .offen = .offen := by decide

example : pruefstelle true = .belangteBehoerde ∧ pruefstelle false = .meldendeBehoerde := by decide

/-- Jede Meldung vom Tag des Ereignisses bis zum dritten Tag danach ist rechtzeitig. -/
theorem bgldeubag_rechtzeitig_bis_ende (e m : Datum) (hvor : Datum.lt m e = false) (h : Datum.le m (fristEnde e) = true) :
    rechtzeitig e m = some .ja := by
  unfold rechtzeitig
  simp [hvor, h]

/-- Entscheidung am Mittwoch, 3. 3. 2027, Ende am Samstag, 6. 3.: am Montag, 8. 3., ist die Meldung `offen`, am Dienstag,
    9. 3., `nein`. -/
theorem bgldeubag_wochenende_offen :
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ = some .offen ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 9⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Die Entscheidung vom Montag, 1. 3. 2027, hat ihr Ende am Donnerstag, 4. 3.; am 5. 3. ist die Meldung `nein`. -/
example : fristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 4⟩ ∧ rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Vor dem Inkrafttreten kein Ergebnis, am Tag des Inkrafttretens eines. -/
example : rechtzeitigAb fassungAb ⟨2016, 1, 17⟩ ⟨2016, 1, 18⟩ = none ∧
    rechtzeitigAb fassungAb ⟨2016, 1, 18⟩ ⟨2016, 1, 21⟩ = some .ja := by
  decide +kernel

/-- Beispiel: Entscheidung am 20. 3. 2020: Die Meldung am 4. 5. 2020 ist `offen`, am 5. 5. 2020 `nein`. -/
example : rechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 4⟩ = some .offen ∧
    rechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 5⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Eine Meldung vor dem Ereignis ist eine unmögliche Eingabe: kein Ergebnis. -/
example : rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = none := by
  decide +kernel

end AustrianLawLean.BgldEUBAG.Vorwarnung
