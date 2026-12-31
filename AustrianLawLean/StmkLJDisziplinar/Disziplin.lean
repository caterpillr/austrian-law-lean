import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Disziplinarordnung der Steirischen Landesjägerschaft: Strafen, Verjährung, Abstimmung und Fristen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000851, geltende Fassung am 31. Dezember 2026. Dokumentnummern der
geltenden Fassung: § 1 (`LST40013490`), § 2 (`LST40012170`, seit 1. Jänner 2002; die frühere Fassung ist nicht gelesen),
§ 4 (`LST40012172`), § 5 (`LST40013491`), § 12 (`LST40021373`), § 14 (`LST40012182`), § 18 (`LST40013497`), § 19 (`LST40012187`),
§ 22 (`LST40013499`); Stammfassung seit 1. April 1993 (`LST40012192`, § 0).

Zitate (wörtlich, gekürzt):
* **§ 2 lit b:** „die Geldbuße bis zu EUR 3.750,–“
* **§ 2 lit c:** „der zeitliche Ausschluß aus der Steirischen Landesjägerschaft für die Dauer von höchstens fünf Jahren;“
* **§ 4 Abs 1:** „Die Verfolgung eines Mitgliedes der Steirischen Landesjägerschaft wegen eines Disziplinarvergehens ist unzulässig,
  wenn innerhalb von drei Jahren nach Beendigung des Disziplinarvergehens vom Disziplinarrat keine Verfolgungshandlung (Ladung,
  Vernehmung, Ersuchen um Vernehmung, Ersuchen um Ausforschung u. dgl.) vorgenommen wurde.“
* **§ 4 Abs 2:** „Sind fünf Jahre seit der Beendigung des Disziplinarvergehens verstrichen, dürfen Disziplinarvergehen nicht mehr
  bestraft werden.“
* **§ 4 Abs 3 (Auszug):** „so wird die Verjährung so lange unterbrochen, bis ein Wiedereintritt in die Steirische Landesjägerschaft
  erfolgt.“
* **§ 5 Abs 2 (Auszug):** „Der Disziplinarrat besteht aus einem rechtskundigen Vorsitzenden und zwei Beisitzern, von denen einer
  dem Stande der Berufsjäger angehören muss.“
* **§ 5 Abs 4:** „Der Disziplinarrat hat mit Stimmenmehrheit zu entscheiden. Die Disziplinarstrafe des dauernden Ausschlusses aus der
  Steirischen Landesjägerschaft kann nur einstimmig verhängt werden. Eine Stimmenthaltung ist unzulässig.“
* **§ 12 Abs 1 (Auszug):** „Die mündliche Verhandlung ist so anzuberaumen, daß zwischen ihr und der Zustellung des Beschlusses ein
  Zeitraum von mindestens zwei Wochen liegt.“
* **§ 14 Abs 3:** „Eine schriftliche Ausfertigung des Disziplinarerkenntnisses ist den Parteien längstens innerhalb von vier Wochen
  zuzustellen.“
* **§ 18 Abs 3 (Auszug):** „Diese Pauschalkosten dürfen EUR 750,– nicht übersteigen.“
* **§ 19 Abs 3:** „Die Geldbuße und die Verfahrenskosten sind innerhalb von vier Wochen nach Rechtskraft des Erkenntnisses vom
  Bestraften bei der Steirischen Landesjägerschaft in Graz zu erlegen.“
* **§ 19 Abs 6:** „Der Disziplinarrat darf die Abstattung einer Geldbuße in höchstens zwölf Monatsraten bewilligen.“
* **§ 22 Abs 3:** „Dieses Gesetz ist nur auf Disziplinarvergehen anzuwenden, die nach Inkrafttreten dieses Gesetzes begangen wurden.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Fristende (§ 4 Abs 1 und 2):** Die Frist endet am gleichnamigen Tag (`Datum.plusJahre`). Die Ordnung sagt das nicht ausdrücklich;
  § 10 verweist für das Verfahren auf das AVG, dessen Fristregel (§ 32 Abs 2 AVG) hier nicht geprüft ist. Der Tag selbst ist
  deshalb als Grenzfall mit `ja` (innerhalb) gerechnet und als Lesart markiert.
* **Maßgeblicher Tag der Strafe (§ 4 Abs 2):** Der Tag des Erkenntnisses (`erkenntnis`). Der Wortlaut sagt „bestraft werden“, nicht,
  an welchem Tag das geschieht; Lesart.
* **Verjährung bei Austritt (§ 4 Abs 3):** Scheidet das Mitglied aus, ruht die Verjährung bis zum Wiedereintritt. Die Tage der
  Ruhezeit rechnet das Modell nicht; deshalb ist das Ergebnis dann `offen`, außer eine Verfolgungshandlung liegt schon innerhalb der
  Frist.
* **Senat (§ 5 Abs 2, Abs 4):** Drei Stimmen. Eine andere Zahl ist nicht geregelt und gibt `offen`.
* **Fassung vor 2002 (§ 2 lit b):** Die Geldbuße vor dem 1. Jänner 2002 (frühere Fassung) ist nicht geprüft; `imRahmen` gilt für die
  Fassung ab 2002.

## Geltungsbeginn

Die Stammfassung gilt seit 1. April 1993 (RIS-Datum der Fassung; § 22 Abs 1: Inkrafttreten am Tag nach der Kundmachung). Für
Disziplinarvergehen vor diesem Tag ist `diesesGesetzAnwendbar` `nein`, weil § 22 Abs 3 nur die später begangenen Vergehen erfasst; die
Rechtslage davor (§ 22 Abs 2) ist nicht modelliert. Die Geldbuße (§ 2 lit b) gilt in der Fassung seit 1. Jänner 2002 (LGBl. Nr. 58/2000,
§ 23 Abs 1); für Strafen vor 2002 ist `imRahmen` nicht geprüft. Die Änderungen von 2014 (§ 5, § 18 Abs 3) und 2017 (§ 12 Abs 3) sind in den zitierten Dokumenten schon enthalten; die Vorfassungen
sind nicht gelesen.

Frühjahr 2020: Die Verjährung (§ 4) ist materielles Recht und wird hier nicht nach der COVID-19-Hemmung verlängert (Lesart; die
Hemmung betrifft Fristen vor Behörden und Gerichten). Die Verfahrensfristen § 12 Abs 1, § 14 Abs 3 und die Zahlungsfrist § 19 Abs 3 sind
nicht um die Hemmung 2020 bereinigt: ein Fall, dessen Frist in den Zeitraum 2020-03-22 bis 2020-04-30 fällt, ist von Hand zu prüfen.

## Rechtsprechung

* Vwgh, AW 2007/03/0013, 23. April 2007, ECLI:AT:VWGH:2007:AW2007030013.A01 (Rechtssatz im RIS, Stichwort „Nichtstattgebung“): Der
  Antrag auf aufschiebende Wirkung gegen eine Rüge (§ 2 lit a) wegen eines Abschussplan-Verstoßes wurde abgewiesen. Der Rechtssatz
  betrifft die Interessenabwägung im Verfahren über die aufschiebende Wirkung, nicht die Strafbemessung. Das Modell nimmt daraus
  keine Regel; Beschwerdefrist und Strafrahmen bleiben unberührt.

## Spannungen

Keine.

## Befunde

* Die Verjährungsfrist für die Verfolgung (drei Jahre, § 4 Abs 1) und die für die Bestrafung (fünf Jahre, § 4 Abs 2) laufen beide
  ab Beendigung des Vergehens. Vor der Frist eingeleitet ist eine Verfolgung zulässig; danach nicht mehr, außer wenn eine Ruhezeit
  nach § 4 Abs 3 gilt (dann `offen`).
* Der dauernde Ausschluss braucht drei Stimmen von drei (§ 5 Abs 4). Eine einzige Gegenstimme genügt, ihn zu verhindern. Das Modell
  gibt dafür `nein`, weil der Ausschluss dann nicht verhängt werden kann.
* Der Rahmen der Geldbuße und der Ausschluss (§ 2) sind Obergrenzen. Die Strafe innerhalb des Rahmens bemisst der Disziplinarrat
  nach dem Gesetz; die Bemessungsregel ist nicht modelliert.

## Nicht modelliert

* § 1 Abs 1 und 2 (Zuständigkeit, Verfahren neben Gericht und Behörde), § 3 (Zusammentreffen mehrerer Vergehen: eine Strafe nach dem
  schwersten, Bemessung; keine Rechenregel), § 5 Abs 1, 3, 5 (Einberufung, Verschwiegenheit), § 6 bis § 9 (Parteien, Disziplinaranwalt,
  Verteidiger, Zustellung zu eigenen Händen), § 10 (anzuwendendes AVG und Zustellgesetz: Verweis, nicht gelesen), § 11 (Einleitung,
  Einstellung), § 13 (Vertagung), § 15 und § 16 (Beschwerde, Senat des Landesverwaltungsgerichts), § 18 Abs 1, 2 und 4 bis 6 (Kosten,
  außer der Obergrenze in Abs 3), § 19 Abs 1, 2, 4, 5, 7 bis 9 (Vollzug, Veröffentlichung, Verwendung der Geldbußen), § 20, § 21
  (Anzeigepflicht).
* § 17 Abs 1 (Wiederaufnahme: die Fristen des § 69 Abs 2 und 3 AVG betragen fünf statt drei Jahre): § 69 AVG ist hier nicht gelesen.
* § 12 Abs 2 bis 11 (Ablauf der mündlichen Verhandlung), § 14 Abs 1 und 2 (Inhalt des Spruchs): Verfahrensregeln ohne eigene
  Frist oder Grenze.
* § 22 Abs 2 (Außerkrafttreten von § 48 und einem Klammerausdruck im Jagdgesetz 1986): erledigt, ohne Wirkung auf heutige Vergehen.
-/

namespace AustrianLawLean.StmkLJDisziplinar

open AustrianLawLean.Grundlagen

/-- Disziplinarstrafen nach § 2 lit a bis d. -/
inductive Strafe where
  | ruege
  | geldbusse (cent : Nat)
  | zeitlicherAusschluss (jahre : Nat)
  | dauerndAusschluss
  deriving DecidableEq, Repr

/-- § 2: die Geldbuße höchstens EUR 3.750,– (375 000 Cent), der zeitliche Ausschluss höchstens fünf Jahre. Die Rüge und der
    dauernde Ausschluss haben im Wortlaut keine Grenze. -/
def imRahmen : Strafe → Bool
  | .ruege => true
  | .geldbusse c => c ≤ 375000
  | .zeitlicherAusschluss j => j ≤ 5
  | .dauerndAusschluss => true

example : imRahmen (.geldbusse 375000) = true := by decide +kernel
example : imRahmen (.geldbusse 375001) = false := by decide +kernel
example : imRahmen (.zeitlicherAusschluss 5) = true := by decide +kernel
example : imRahmen (.zeitlicherAusschluss 6) = false := by decide +kernel

/-- Frist für die erste Verfolgungshandlung: drei Jahre nach Beendigung (§ 4 Abs 1). -/
def verfolgungsfrist (beendet : Datum) : Datum := beendet.plusJahre 3

/-- Frist für die Bestrafung: fünf Jahre nach Beendigung (§ 4 Abs 2). -/
def bestrafungsfrist (beendet : Datum) : Datum := beendet.plusJahre 5

/-- Verfolgung nach § 4 Abs 1. `handlung`: Tag der ersten Verfolgungshandlung, falls schon gesetzt. `heute`: Prüfungstag.
    `ausgeschieden`: Das Mitglied ist ausgeschieden; die Ruhezeit nach § 4 Abs 3 rechnet das Modell nicht, deshalb `offen`, außer
    wenn die Handlung innerhalb der Frist liegt. -/
def verfolgung (beendet : Datum) (handlung : Option Datum) (heute : Datum) (ausgeschieden : Bool) : Wertung.Wertung :=
  match handlung with
  | some h =>
    if Datum.le h (verfolgungsfrist beendet) then .ja
    else if ausgeschieden then .offen else .nein
  | none =>
    if ausgeschieden then .offen
    else if Datum.le heute (verfolgungsfrist beendet) then .offen else .nein

/-- Bestrafung nach § 4 Abs 2: der Tag des Erkenntnisses (`erkenntnis`) muss vor dem Ablauf von fünf Jahren liegen. Bei Ausscheiden
    `offen` (Ruhezeit, § 4 Abs 3). -/
def strafeZulaessig (beendet erkenntnis : Datum) (ausgeschieden : Bool) : Wertung.Wertung :=
  if ausgeschieden then .offen
  else if Datum.lt erkenntnis (bestrafungsfrist beendet) then .ja else .nein

/-- Ausgewiesen: Nach fünf Jahren seit der Beendigung (ohne Ausscheiden) ist keine Bestrafung mehr zulässig, und zwar schon am Tag
    selbst, an dem die fünf Jahre verstrichen sind. -/
theorem disz_bestrafung_nach_fuenf_jahren_nein (b e : Datum) (h : Datum.le (bestrafungsfrist b) e = true) :
    strafeZulaessig b e false = .nein := by
  unfold strafeZulaessig
  simp [Datum.lt_eq_false_of_le e (bestrafungsfrist b) h]

example : verfolgung ⟨2020, 3, 1⟩ (some ⟨2023, 3, 1⟩) ⟨2023, 3, 1⟩ false = .ja := by decide +kernel
example : verfolgung ⟨2020, 3, 1⟩ (some ⟨2023, 3, 2⟩) ⟨2023, 3, 2⟩ false = .nein := by decide +kernel
example : verfolgung ⟨2020, 3, 1⟩ none ⟨2023, 3, 1⟩ false = .offen := by decide +kernel
example : verfolgung ⟨2020, 3, 1⟩ none ⟨2023, 3, 2⟩ false = .nein := by decide +kernel
example : verfolgung ⟨2020, 3, 1⟩ (some ⟨2021, 1, 1⟩) ⟨2021, 1, 1⟩ true = .ja := by decide +kernel
example : verfolgung ⟨2020, 3, 1⟩ none ⟨2021, 1, 1⟩ true = .offen := by decide +kernel
example : strafeZulaessig ⟨2020, 3, 1⟩ ⟨2025, 2, 28⟩ false = .ja := by decide +kernel
example : strafeZulaessig ⟨2020, 3, 1⟩ ⟨2025, 3, 1⟩ false = .nein := by decide +kernel
example : strafeZulaessig ⟨2020, 3, 1⟩ ⟨2025, 2, 28⟩ true = .offen := by decide +kernel

/-- Stimme im Disziplinarrat. Eine Stimmenthaltung gibt es nicht (§ 5 Abs 4). -/
inductive Votum where
  | ja
  | nein
  deriving DecidableEq, Repr

/-- § 5 Abs 4: Mehrheit der drei Stimmen. Eine andere Zahl Stimmen als drei ist nicht geregelt: `offen`. -/
def schuldspruch (stimmen : List Votum) : Wertung.Wertung :=
  if stimmen.length = 3 then
    if 2 ≤ (stimmen.filter (fun v => decide (v = Votum.ja))).length then .ja else .nein
  else .offen

/-- § 5 Abs 4: der dauernde Ausschluss nur einstimmig, also drei Stimmen von drei. -/
def dauerndAusschlussMoeglich (stimmen : List Votum) : Wertung.Wertung :=
  if stimmen.length = 3 then
    if stimmen.all (fun v => decide (v = Votum.ja)) then .ja else .nein
  else .offen

/-- Ausgewiesen: Ein dauernder Ausschluss ist nur möglich, wenn jedes Mitglied dafür gestimmt hat. -/
theorem disz_dauernd_nur_einstimmig (s : List Votum) (h : dauerndAusschlussMoeglich s = .ja) :
    ∀ v ∈ s, v = Votum.ja := by
  unfold dauerndAusschlussMoeglich at h
  split at h
  · split at h
    · rename_i ha
      intro v hv
      have := List.all_eq_true.mp ha v hv
      simpa using this
    · cases h
  · cases h

example : schuldspruch [.ja, .ja, .nein] = .ja := by decide +kernel
example : schuldspruch [.ja, .nein, .nein] = .nein := by decide +kernel
example : schuldspruch [.ja, .ja] = .offen := by decide +kernel
example : dauerndAusschlussMoeglich [.ja, .ja, .nein] = .nein := by decide +kernel
example : dauerndAusschlussMoeglich [.ja, .ja, .ja] = .ja := by decide +kernel

/-- § 12 Abs 1: zwischen Zustellung des Verhandlungsbeschlusses und der Verhandlung liegen mindestens zwei Wochen (Lesart: Tag der
    Zustellung zählt nicht mit). -/
def verhandlungFrueh (zugestellt verhandlung : Datum) : Wertung.Wertung :=
  if Datum.le (zugestellt.plusTage 14) verhandlung then .ja else .nein

example : verhandlungFrueh ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = .ja := by decide +kernel
example : verhandlungFrueh ⟨2026, 3, 1⟩ ⟨2026, 3, 14⟩ = .nein := by decide +kernel

/-- § 14 Abs 3: die schriftliche Ausfertigung „längstens innerhalb von vier Wochen“ nach der Verkündung (Lesart: ab Verkündung). -/
def ausfertigungInFrist (verkuendet zugestellt : Datum) : Wertung.Wertung :=
  if Datum.le zugestellt (verkuendet.plusTage 28) then .ja else .nein

example : ausfertigungInFrist ⟨2026, 5, 1⟩ ⟨2026, 5, 29⟩ = .ja := by decide +kernel
example : ausfertigungInFrist ⟨2026, 5, 1⟩ ⟨2026, 5, 30⟩ = .nein := by decide +kernel

/-- § 19 Abs 3: Geldbuße und Verfahrenskosten innerhalb von vier Wochen nach Rechtskraft (Lesart: ab Rechtskraft). -/
def zahlungInFrist (rechtskraft zahlung : Datum) : Wertung.Wertung :=
  if Datum.le zahlung (rechtskraft.plusTage 28) then .ja else .nein

example : zahlungInFrist ⟨2026, 5, 1⟩ ⟨2026, 5, 29⟩ = .ja := by decide +kernel
example : zahlungInFrist ⟨2026, 5, 1⟩ ⟨2026, 5, 30⟩ = .nein := by decide +kernel

/-- § 19 Abs 6: eine Ratenzahlung in höchstens zwölf Monatsraten darf bewilligt werden (Befugnis, keine Pflicht). -/
def ratenMoeglich (raten : Nat) : Bool := raten ≤ 12

example : ratenMoeglich 12 = true := by decide +kernel
example : ratenMoeglich 13 = false := by decide +kernel

/-- § 18 Abs 3: Pauschalkosten höchstens EUR 750,– (75 000 Cent). -/
def pauschalkostenZulaessig (cent : Nat) : Bool := cent ≤ 75000

example : pauschalkostenZulaessig 75000 = true := by decide +kernel
example : pauschalkostenZulaessig 75001 = false := by decide +kernel

/-- § 1 Abs 3: Die Standespflicht ist verletzt, wenn gegen Jagdvorschriften verstoßen oder das Ansehen der Jägerschaft gröblich
    verletzt wurde (lit a oder lit b). -/
def standespflichtVerletzt (jagdvorschrift ansehen : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.oder jagdvorschrift ansehen

example : standespflichtVerletzt .ja .offen = .ja := by decide +kernel
example : standespflichtVerletzt .nein .offen = .offen := by decide +kernel
example : standespflichtVerletzt .nein .nein = .nein := by decide +kernel

/-- § 22 Abs 3: Das Gesetz gilt nur für Disziplinarvergehen, die nach seinem Inkrafttreten begangen wurden. Für frühere gilt die
    Rechtslage nach § 22 Abs 2 (nicht modelliert), also nicht dieses Gesetz. `inkrafttreten`: Tag der Stammfassung, 1. April 1993. -/
def diesesGesetzAnwendbar (tat inkrafttreten : Datum) : Wertung.Wertung :=
  if Datum.le inkrafttreten tat then .ja else .nein

example : diesesGesetzAnwendbar ⟨1993, 3, 31⟩ ⟨1993, 4, 1⟩ = .nein := by decide +kernel
example : diesesGesetzAnwendbar ⟨1993, 4, 1⟩ ⟨1993, 4, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.StmkLJDisziplinar
