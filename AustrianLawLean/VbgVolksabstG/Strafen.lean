import AustrianLawLean.VbgVolksabstG.Abstimmung
import AustrianLawLean.VStG.Strafverfahren

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Verwaltungsübertretungen (§ 95)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung: § 95 `LVB40001112` (LGBl. Nr. 58/2001, 17/2004, 23/2008, 3/2012, 44/2013, 21/2014; seit 14. Mai 2014).

Wortlaut (Auszug):

* § 95 Abs 1: „Eine Übertretung begeht, wer“ „vorsätzlich sich mehr als einmal für ein Volksbegehren einträgt oder auf einer Eintragung eine
  Unterschrift fälscht,“ „vorsätzlich einen Antrag auf Durchführung einer Volksabstimmung oder einer Volksbefragung mehr als einmal unterstützt oder
  auf einer Unterstützungserklärung eine Unterschrift fälscht,“ „vorsätzlich in einer Erklärung nach § 50 Abs. 3 zweiter Satz bzw. Abs. 5 zweiter
  Satz unwahre Angaben macht oder vorsätzlich als Vertrauensperson nach § 50 Abs. 5 das Geheimnis einer brieflichen Stimmabgabe bricht,“
  „vorsätzlich einen Stimmberechtigten beim Ausfüllen eines Stimmzettels nach den §§ 50 Abs. 3, 80 Abs. 3 und 88 Abs. 3 beobachtet,“ „den Verboten
  der §§ 44, 67, 80 und 88 über Wahlwerbung, Ansammlungen und das Tragen von Waffen im Gebäude des Abstimmungslokals und in dessen Umkreis
  zuwiderhandelt,“ „sich den Anordnungen des Wahlleiters zur Aufrechterhaltung der Ruhe und Ordnung bei der Abstimmungshandlung widersetzt“,
  „unbefugt amtliche Stimmzettel oder Stimmkarten (§§ 46, 49, 68, 80 und 88) in Auftrag gibt, herstellt, vertreibt oder verteilt,“ „unbefugt auf
  Stimmkuverts oder Stimmzetteln Zeichen anbringt“.
* § 95 Abs 2: „Übertretungen nach Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 700 Euro zu bestrafen.“
* § 95 Abs 3: „Bei Übertretungen nach Abs. 1 lit. g und h können die betreffenden Stimmkuverts, Stimmzettel oder Stimmkarten für verfallen erklärt
  werden.“
* § 95 Abs 4: „Der Versuch ist strafbar.“

## Geltungsbeginn

Modelliert ist § 95 in der seit 14. Mai 2014 geltenden Fassung; für frühere Tattage gibt `strafbar` `none` (§ 1 Abs 2 VStG: früheres Recht ist
nicht modelliert).

## Lesarten (nicht im Wortlaut entschieden)

* **Gerichtliche Strafbarkeit.** Ein Teil der Taten (Fälschen von Unterschriften, unbefugtes Stimmen) kann den Tatbestand eines gerichtlich
  strafbaren Delikts bilden; dann ist nach § 22 Abs 1 VStG (Subsidiarität) keine Verwaltungsübertretung strafbar, soweit das Gesetz nichts anderes
  bestimmt. §§ 261 bis 268 StGB erfassen auch Volksabstimmungen, Volksbefragungen und Volksbegehren. Ob die Tat darunter fällt, ist die Eingabe
  `gerichtsdelikt`.
* **Vorsatz.** Die lit a bis d verlangen Vorsatz. Die lit e bis h nennen keine Schuldform; es genügt Fahrlässigkeit (§ 5 Abs 1 VStG), Anwendung.
* **Versuch (Abs 4).** Der Versuch ist wie die Tat zu behandeln; er setzt Vorsatz voraus, auch bei lit e bis h (§ 8 Abs 1 VStG).

## Befunde

* **Versuch:** Anders als sonst im Verwaltungsstrafrecht ist der Versuch ausdrücklich strafbar (§ 95 Abs 4).

## Nicht modelliert

Alter, Zurechnungsfähigkeit und Rechtfertigung (§§ 3 bis 6 VStG; `strafbar` setzt voraus, dass nichts davon die Strafbarkeit ausschließt),
die Verbote selbst (§§ 44, 67, 80, 88), die Mitwirkung der Bundespolizei (§ 94), Verfolgungs- und Strafbarkeitsverjährung (§ 31 VStG, siehe
`VStG.Verjaehrung`).
-/

-- Modultabelle: § 95 Vbg LVolksabstG: Verwaltungsübertretungen, Geldstrafe bis 700 Euro, Verfall, Versuch | `vorsatz_grenze`, `strafrahmen_und_verfall`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 95 Abs 1 lit a bis h. -/
inductive Uebertretung where
  | mehrfachEintragungOderFaelschung
  | mehrfachUnterstuetzungOderFaelschung
  | unwahreErklaerungOderGeheimnisbruch
  | beobachtenBeimAusfuellen
  | verbotszone
  | anordnungWiderstand
  | unbefugteStimmzettel
  | unbefugteZeichen
  deriving DecidableEq

/-- Die lit a bis d verlangen ausdrücklich Vorsatz. -/
def Uebertretung.verlangtVorsatz : Uebertretung → Bool
  | .mehrfachEintragungOderFaelschung | .mehrfachUnterstuetzungOderFaelschung | .unwahreErklaerungOderGeheimnisbruch
  | .beobachtenBeimAusfuellen => true
  | _ => false

/-- § 95 Abs 1 und 4 mit § 5 Abs 1, § 8 Abs 1 und § 22 Abs 1 VStG: Ist die Tat als Verwaltungsübertretung strafbar? `stichtag`: Tag der Tat; `tatbestand`: die Handlung nach der
    lit (bei Versuch: die auf sie gerichtete Ausführungshandlung), `vorsatz`, `fahrlaessig`, `versuch`, `gerichtsdelikt`.
    @key 20000076/p95/abs1
    @key 20000076/p95/abs4 -/
def strafbar (u : Uebertretung) (stichtag : Datum) (tatbestand vorsatz fahrlaessig gerichtsdelikt : Wertung) (versuch : Bool) : Option Wertung :=
  mitFassung ⟨2014, 5, 14⟩ stichtag
    (Wertung.und tatbestand
      (Wertung.und (if u.verlangtVorsatz || versuch then vorsatz else Wertung.oder vorsatz fahrlaessig) gerichtsdelikt.nicht))

/-- § 95 Abs 2: Höchststrafe in Cent.
    @key 20000076/p95/abs2 -/
def hoechststrafeCent : Nat := 70000

/-- § 95 Abs 3: Verfall ist nur bei lit g und h möglich.
    @key 20000076/p95/abs3 -/
def verfallMoeglich : Uebertretung → Bool
  | .unbefugteStimmzettel | .unbefugteZeichen => true
  | _ => false

/-- § 16 Abs 2 VStG: Da § 95 keine Ersatzfreiheitsstrafe festsetzt und keine Freiheitsstrafe androht, darf sie höchstens zwei Wochen betragen. -/
def ersatzfreiheitHoechstTage : Nat := AustrianLawLean.VStG.Strafverfahren.ersatzfreiheitsstrafeHoechstTage none none

/-- Der Versuch mit Vorsatz ist bei jeder lit strafbar. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem vbgvolksabstg_versuch_strafbar (u : Uebertretung) :
    strafbar u ⟨2027, 1, 1⟩ .ja .ja .nein .nein true = some .ja := by
  cases u <;> decide

/-- Bildet die Tat ein Gerichtsdelikt, ist sie nie als Verwaltungsübertretung strafbar, auch nicht mit Vorsatz. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem gerichtsdelikt_keine_uebertretung (u : Uebertretung) (t v f : Wertung) (s : Bool) :
    strafbar u ⟨2027, 1, 1⟩ t v f .ja s = some .nein := by
  have h : mitFassung ⟨2014, 5, 14⟩ (⟨2027, 1, 1⟩ : Datum)
      (Wertung.und t (Wertung.und (if u.verlangtVorsatz || s then v else Wertung.oder v f) Wertung.ja.nicht)) =
      some (Wertung.und t (Wertung.und (if u.verlangtVorsatz || s then v else Wertung.oder v f) Wertung.ja.nicht)) := by rfl
  unfold strafbar
  rw [h]
  generalize (if u.verlangtVorsatz || s then v else Wertung.oder v f) = w
  cases t <;> cases w <;> rfl

/-- Beispiele für das Vorsatzerfordernis (lit a, d, e und f), den Ausschluss bei gerichtlicher Zuständigkeit und die Fassungsgrenze. -/
theorem vorsatz_grenze :
    strafbar .verbotszone ⟨2027, 1, 1⟩ .ja .nein .ja .nein false = some .ja ∧
      strafbar .anordnungWiderstand ⟨2027, 1, 1⟩ .ja .nein .ja .nein false = some .ja ∧
      strafbar .beobachtenBeimAusfuellen ⟨2027, 1, 1⟩ .ja .nein .ja .nein false = some .nein ∧
      strafbar .mehrfachEintragungOderFaelschung ⟨2027, 1, 1⟩ .ja .nein .ja .nein false = some .nein ∧
      strafbar .verbotszone ⟨2027, 1, 1⟩ .ja .nein .ja .nein true = some .nein ∧
      strafbar .verbotszone ⟨2014, 5, 13⟩ .ja .ja .ja .nein false = none := by decide

/-- Geldstrafe 700 Euro, Ersatzfreiheitsstrafe höchstens 14 Tage; Verfall bei lit g und h, zum Beispiel nicht bei lit e. -/
theorem strafrahmen_und_verfall :
    hoechststrafeCent = 70000 ∧ ersatzfreiheitHoechstTage = 14 ∧
      verfallMoeglich .unbefugteStimmzettel = true ∧ verfallMoeglich .unbefugteZeichen = true ∧ verfallMoeglich .verbotszone = false := by
  decide

end AustrianLawLean.VbgVolksabstG
