import AustrianLawLean.Grundlagen.Fristende

/-!
# Flurverfassung: Fristen für Anträge, Beschwerde, Wertausgleich und Kündigung (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Rechnet die Fristen, die die Flurverfassungs-Landesgesetze des Burgenlandes, Kärntens und Oberösterreichs gleich anordnen. Der
Wortlaut und die Fassungsdaten stehen in den Modulen der Länder (`AustrianLawLean/BgldFLG/Abfindung.lean`,
`AustrianLawLean/KtnFLG/Abfindung.lean`, `AustrianLawLean/OoeFLG/Abfindung.lean`). Die Kalenderrechnung kommt aus
`AustrianLawLean/Grundlagen/Fristende.lean`. Deren Feiertagskalender ist der heutige Stand; Landesfeiertage zählen nicht.

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; die Module der Länder prüfen den Stichtag, bevor sie ihn aufrufen.

## Lesarten

* **Anträge bei der Agrarbehörde und Beschwerde (Lesart):** Das Ende rückt nach § 33 Abs 2 AVG auf den nächsten Werktag. Die
  Agrarbehörden wenden das AVG an; die Landesgesetze selbst sagen zum Fristende nichts.
* **Ansprüche zwischen den Parteien (Lesart, offen):** Ob eine Frist, binnen der die neue Eigentümerin oder der neue
  Eigentümer vom früheren etwas „begehren“ kann, nach § 33 Abs 2 AVG oder nach Art 5 EuFrÜb läuft, lässt der Wortlaut offen;
  das Modell rechnet beide.
* **Kündigungsfrist der Pacht und der Miete (Lesart):** Die Kündigung ist eine Erklärung an die andere Vertragspartei; die
  Frist rechnet das Modell nach Art 5 EuFrÜb, nicht nach dem AVG.
* **„Binnen“ Monaten und Wochen:** Die Monatsfrist endet am Tag mit derselben Zahl (§ 32 Abs 2 AVG), bei fehlendem Tag am
  Monatsletzten; die Frist von vier Wochen am selben Wochentag.

* **Handlung vor dem Fristbeginn (Lesart):** Ein Antrag oder Begehren vor der Übernahme gilt als rechtzeitig; „binnen zwei
  Monaten nach“ wird nur als Ende der Frist gelesen.

## Befunde

* **Verschobenes Ende (`antragsfrist_wochenende`):** Endet die zweimonatige Antragsfrist auf einem Samstag, ist zum Beispiel der
  folgende Montag noch rechtzeitig (allgemein: der nächste Werktag).
* **Ende des Vertrages bei später Kündigung (`ende_naechstes_jahr_offen`):** Endet das laufende Pachtjahr früher als drei Monate
  nach der Kündigung, sagt der Wortlaut nur, dass das Verhältnis frühestens nach drei Monaten endet; wann danach, bleibt offen.

## Nicht modelliert

* Die Zustellung und die Hemmung von Fristen. Die Aussetzung wegen COVID-19 (22. März bis 30. April 2020) wird nur erkannt
  (`aussetzung2020`), nicht gerechnet; ihre Rechtsgrundlagen sind nicht gelesen.
* Fristen, die vor dem Jahr 2000 beginnen: Die Tageszählung gilt erst ab 2000 (`zaehlbar`), davor antwortet das Modell nicht.
* Der Postlauf: Die Eingabe ist der maßgebliche Tag (§ 33 Abs 3 AVG).
-/

namespace AustrianLawLean.Flurverfassung.Fristen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung

/-- Ob eine Frist von `beginn` bis `ende` die Zeit vom 22. März bis 30. April 2020 berührt, in der Fristen wegen COVID-19
unterbrochen oder gehemmt waren. Das Modell rechnet diese Unterbrechung nicht; die Module der Länder antworten dann nicht. -/
def aussetzung2020 (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Grenztage der Aussetzung 2020: eine Frist, die am 21. März 2020 endet oder am 1. Mai 2020 beginnt, ist nicht berührt. -/
theorem flurAussetzung_grenzen :
    aussetzung2020 ⟨2020, 1, 1⟩ ⟨2020, 3, 21⟩ = false ∧ aussetzung2020 ⟨2020, 1, 1⟩ ⟨2020, 3, 22⟩ = true ∧
      aussetzung2020 ⟨2020, 4, 30⟩ ⟨2020, 6, 30⟩ = true ∧ aussetzung2020 ⟨2020, 5, 1⟩ ⟨2020, 6, 30⟩ = false := by decide

/-- Ob die Tageszählung für dieses Datum gilt: ab dem Jahr 2000. Davor rechnet dieser Baustein keine Frist. -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- Ende der Frist von vier Wochen ab `beginn` (Beschwerde wegen gesetzwidriger Abfindung). -/
def vierWochenEnde (beginn : Datum) : Datum := fristendeAvg33 (beginn.plusTage 28)

/-- Ende der Frist von zwei Monaten für einen Antrag an die Agrarbehörde (§ 33 Abs 2 AVG). -/
def antragsfristEnde (uebernahme : Datum) : Datum := fristendeAvg33 (uebernahme.plusMonate 2)

/-- Ob ein am Tag `tag` gestellter Antrag an die Agrarbehörde rechtzeitig ist; `none` für eine Übernahme vor 2000. -/
def antragRechtzeitig (uebernahme tag : Datum) : Option Bool :=
  if zaehlbar uebernahme then some (Datum.le tag (antragsfristEnde uebernahme)) else none

/-- Ob ein Begehren an die frühere Eigentümerin oder den früheren Eigentümer binnen zwei Monaten nach der Übernahme rechtzeitig
ist: `offen`, wo § 33 Abs 2 AVG und Art 5 EuFrÜb auseinandergehen, und für Tage vor 2000. -/
def begehrenRechtzeitig (uebernahme tag : Datum) : Wertung :=
  if zaehlbar uebernahme && zaehlbar tag then rechtzeitigAvgOderArt5 (uebernahme.plusMonate 2) tag else .offen

/-- Ob eine Kündigung am Tag `tag` innerhalb der Frist von `monate` Monaten ab der Rechtskraft liegt; `offen` für Tage vor 2000. -/
def kuendigungRechtzeitig (monate : Nat) (rechtskraft tag : Datum) : Wertung :=
  if zaehlbar rechtskraft && zaehlbar tag then
    (Regel.zivilrecht.ende (argKalender .offen) (rechtskraft.plusMonate monate).toTag).rechtzeitig tag.toTag
  else .offen

/-- Ende des Vertrages nach der Kündigung: mit dem laufenden Pachtjahr (oder dem sonst maßgebenden Zeitraum) `laufendEnde`,
jedoch frühestens `minMonate` Monate nach der Kündigung. Eine abweichende Vereinbarung geht vor. Endet das laufende Jahr zu
früh, ist das Ergebnis offen zwischen dem frühesten Tag und dem Ende des folgenden Jahres. `none`, wenn ein Datum vor 2000 liegt oder
auch das folgende Jahr vor dem frühesten Tag endet (dann passt `laufendEnde` nicht zur Kündigung). -/
def vertragsEnde (minMonate : Nat) (kuendigung laufendEnde : Datum) (vereinbart : Option Datum) : Option Ende :=
  if zaehlbar kuendigung && zaehlbar laufendEnde && vereinbart.all zaehlbar
      && (vereinbart.isSome || !Datum.lt (laufendEnde.plusJahre 1) (kuendigung.plusMonate minMonate)) then
    some (match vereinbart with
    | some d => .am d.toTag
    | none =>
      if Datum.le (kuendigung.plusMonate minMonate) laufendEnde then .am laufendEnde.toTag
      else .offen (kuendigung.plusMonate minMonate).toTag (laufendEnde.plusJahre 1).toTag)
  else none

/-- Ist das laufende Jahr lang genug, endet der Vertrag mit ihm, für jedes Datum ab dem Jahr 2000 und, soweit das folgende Jahr
nicht vor dem frühesten Tag endet. -/
theorem ende_mit_laufendem_jahr (m : Nat) (k l : Datum) (hk : zaehlbar k = true) (hl : zaehlbar l = true)
    (h : Datum.le (k.plusMonate m) l = true) (hp : Datum.lt (l.plusJahre 1) (k.plusMonate m) = false) :
    vertragsEnde m k l none = some (.am l.toTag) := by
  simp [vertragsEnde, hk, hl, h, hp]

/-- Eine Vereinbarung geht vor, für jedes Datum ab dem Jahr 2000. -/
theorem ende_vereinbart (m : Nat) (k l d : Datum) (hk : zaehlbar k = true) (hl : zaehlbar l = true) (hd : zaehlbar d = true) :
    vertragsEnde m k l (some d) = some (.am d.toTag) := by
  simp [vertragsEnde, hk, hl, hd]

/-- Kündigt man am 1. Oktober 2026 und endet das Pachtjahr am 31. Dezember 2026, endet die Pacht nach drei Monaten am
1. Jänner 2027 nicht mit diesem Jahr: offen. -/
theorem ende_naechstes_jahr_offen :
    vertragsEnde 3 ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩ none =
      some (.offen (Datum.toTag ⟨2027, 1, 1⟩) (Datum.toTag ⟨2027, 12, 31⟩)) := by decide +kernel

/-- Vor 2000 wird keine Frist gerechnet. -/
example : antragRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = none ∧ antragRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 4⟩ = some true ∧
    kuendigungRechtzeitig 3 ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen ∧
    vertragsEnde 3 ⟨1999, 12, 31⟩ ⟨2000, 12, 31⟩ none = none ∧ vertragsEnde 3 ⟨2026, 10, 1⟩ ⟨2025, 6, 30⟩ none = none := by decide +kernel

/-- Zwei Monate nach dem 5. August 2026 enden am Montag, 5. Oktober 2026. -/
example : antragsfristEnde ⟨2026, 8, 5⟩ = ⟨2026, 10, 5⟩ := by decide +kernel

/-- Zwei Monate nach dem 5. Juli 2026 enden rechnerisch am Samstag, 5. September 2026: Montag, der 7., ist rechtzeitig,
der 8. nicht. -/
theorem antragsfrist_wochenende :
    antragRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 9, 7⟩ = some true ∧ antragRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 9, 8⟩ = some false := by
  decide +kernel

/-- Vier Wochen ab Freitag, 6. März 2026, enden rechnerisch am 3. April 2026 (Karfreitag): das Ende rückt auf Dienstag, den 7. April. -/
example : vierWochenEnde ⟨2026, 3, 6⟩ = ⟨2026, 4, 7⟩ := by decide +kernel

end AustrianLawLean.Flurverfassung.Fristen
