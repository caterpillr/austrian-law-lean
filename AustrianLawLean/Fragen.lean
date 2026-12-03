import AustrianLawLean.ABGB.Eigentum
import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.NRWO.Wahlrecht

/-!
# Fragen an das Gesetz

Eine Frage an das Gesetz wird zu einer Aussage in Lean. Ist die Antwort „ja“, steht hier ein Beweis
der Aussage, ist sie „nein“, ein Beweis ihrer Verneinung. Lean prüft jeden Beweis; eine falsche
Antwort würde den Build scheitern lassen.

Konkrete Fragen („meine Tochter ist am Wahltag 16“) rechnet Lean mit `decide` einfach aus.
Allgemeine Fragen („kann *irgendjemand* …“) brauchen einen echten Beweis, meist mit einem Satz aus
dem jeweiligen Modul.

Die Antworten gelten **im Modell**, nicht unbedingt im echten Recht: Was ein Modul nicht modelliert,
steht in dessen Dateikopf. Keine Rechtsauskunft. Siehe README.

Diese Datei ist die Quelle der Beispiele auf der Webseite.
-/

namespace AustrianLawLean.Fragen

/-! ## Wahlrecht -/

open NRWO.Wahlrecht in
/-- **Frage:** Meine Tochter ist österreichische Staatsbürgerin und am Tag der Nationalratswahl
    16 Jahre alt. Ein Gericht hat sie nicht vom Wahlrecht ausgeschlossen. Darf sie wählen?
    **Antwort:** Ja. -/
theorem tochter_16_darf_waehlen :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 16, ausgeschlossen := false }
      = true := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Darf sie bei dieser Wahl auch für den Nationalrat kandidieren?
    **Antwort:** Nein, wählbar ist man erst mit 18 (Art 26 Abs 4 B-VG). -/
theorem tochter_16_darf_nicht_kandidieren :
    waehlbar { staatsbuergerAmStichtag := true, alterAmWahltag := 16, ausgeschlossen := false }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Mein Sohn wird am Tag *nach* der Wahl 16. Darf er wählen?
    **Antwort:** Nein. Es zählt das Alter am Wahltag, und da ist er noch 15. -/
theorem sohn_wird_erst_danach_16 :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 15, ausgeschlossen := false }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Ich bin 40 und Österreicher. Darf ich wählen?
    **Antwort:** Das hängt von etwas ab, das das Modell nicht weiß: ob ein Gericht mich vom
    Wahlrecht ausgeschlossen hat (§ 22 NRWO, eine Ermessensentscheidung). Beide Fälle sind möglich,
    und genau dieser Umstand entscheidet. -/
theorem vierzig_haengt_vom_ausschluss_ab :
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 40, ausgeschlossen := false }
      = true ∧
    wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 40, ausgeschlossen := true }
      = false := by
  decide

open NRWO.Wahlrecht in
/-- **Frage:** Kann jemand in den Nationalrat gewählt werden, der selbst nicht wählen darf?
    **Antwort:** Nein, für keine Person. Das ist keine Rechnung mehr, sondern ein Beweis über alle
    denkbaren Personen. -/
theorem niemand_waehlbar_ohne_wahlrecht :
    ¬ ∃ p : Person, waehlbar p = true ∧ wahlberechtigt p = false := by
  rintro ⟨p, hw, hb⟩
  have := waehlbar_dann_wahlberechtigt p hw
  simp_all

/-! ## Eigentum -/

/-- Die Beteiligten im Beispiel. -/
inductive Beteiligte
  | ich
  | dieb
  | haendler
  | eigentuemerin
  deriving DecidableEq, Repr

/-- Die Sache im Beispiel. -/
inductive Ding
  | fahrrad
  deriving DecidableEq, Repr

/-- Vorher gehört das Fahrrad der Eigentümerin. -/
def vorher : ABGB.Eigentum.Zustand Beteiligte Ding := fun _ => .eigentuemerin

/-- Ich kaufe das Fahrrad redlich und gegen Geld, mit Kaufvertrag und Übergabe, von `von` in der
    Situation `umstand`. -/
def kauf (von : Beteiligte) (umstand : ABGB.Eigentum.Umstand) : ABGB.Eigentum.Erwerb Beteiligte Ding :=
  { von, an := .ich, sache := .fahrrad, titel := true, modus := true, redlich := true,
    entgelt := true, umstand }

/-- **Frage:** Ich habe einem Dieb ein gestohlenes Fahrrad abgekauft. Ich wusste nichts davon und
    habe dafür bezahlt. Gehört es jetzt mir?
    **Antwort:** Nein, es gehört weiter der Eigentümerin. Der Kauf vom Dieb fällt unter keinen Fall
    des § 367 ABGB. -/
theorem vom_dieb_gekauft :
    ABGB.Eigentum.anwenden vorher (kauf .dieb .sonstig) .fahrrad = .eigentuemerin := by
  decide

/-- **Frage:** Und wenn ich es redlich und gegen Geld bei einem Händler im gewöhnlichen
    Geschäftsbetrieb gekauft habe, dem es auch nicht gehörte?
    **Antwort:** Ja, dann gehört es mir (§ 367 Abs 1 ABGB). -/
theorem beim_haendler_gekauft :
    ABGB.Eigentum.anwenden vorher (kauf .haendler .unternehmer) .fahrrad = .ich := by
  decide

/-! ## Verfassungsgesetze -/

/-- **Frage:** Alle 183 Abgeordneten sind anwesend, 120 stimmen mit Ja, 63 mit Nein. Ist das
    Verfassungsgesetz beschlossen?
    **Antwort:** Nein. Zwei Drittel von 183 abgegebenen Stimmen sind 122. -/
theorem verfassungsgesetz_120_zu_63 : ¬ BVG.Verfassungsgesetz.beschlossen 183 120 63 := by
  decide

/-- **Frage:** Und mit 122 zu 61?
    **Antwort:** Ja. -/
theorem verfassungsgesetz_122_zu_61 : BVG.Verfassungsgesetz.beschlossen 183 122 61 := by
  decide

/-! ## Einkommensteuer -/

/-- **Frage:** Beträgt die Tarifsteuer nach § 33 Abs 1 EStG für ein Einkommen von 30 000 Euro im
    Jahr 2026 mehr als 4 000 Euro?
    **Antwort:** Ja, sie beträgt 4 093 Euro. (Nur der Tarif: Absetzbeträge sind nicht abgezogen,
    und das Einkommen ist nicht dasselbe wie das Bruttogehalt.) -/
theorem tarifsteuer_30000 : EStG.Tarif.festgesetzt EStG.Tarif.tarif2026 3000000 > 4000 := by
  decide

/-- **Frage:** Kann mehr Einkommen weniger netto bedeuten?
    **Antwort:** Ja, aber nur wegen der Rundung auf volle Euro (§ 39 Abs 3 EStG): ein Cent mehr
    Einkommen kann 99 Cent weniger netto bedeuten. -/
theorem mehr_einkommen_weniger_netto :
    ∃ x y, x < y ∧ EStG.Tarif.netto EStG.Tarif.tarif2026 y < EStG.Tarif.netto EStG.Tarif.tarif2026 x :=
  ⟨1354149, 1354150, by decide, by have := EStG.Tarif.ein_cent_mehr; omega⟩

/-- **Frage:** Kann mehr Einkommen einen Euro oder mehr netto kosten, in irgendeinem Jahr, bei
    irgendeinem Einkommen?
    **Antwort:** Nein, für jeden Tarif dieser Form. -/
theorem nie_ein_euro_weniger :
    ¬ ∃ (t : EStG.Tarif.Tarif) (x y : Nat), x ≤ y ∧ EStG.Tarif.netto t y + 100 ≤ EStG.Tarif.netto t x := by
  rintro ⟨t, x, y, h, hn⟩
  have := EStG.Tarif.rundung_kostet_weniger_als_einen_euro t h
  omega

/-! ## Zuständigkeit von Bund und Ländern -/

/-- **Frage:** Kann es eine Angelegenheit geben, für die weder der Bund noch die Länder zuständig
    sind?
    **Antwort:** Nein, gleich wie die Kompetenzkataloge der Art 10 bis 14 B-VG aussehen
    (Generalklausel des Art 15 Abs 1 B-VG). -/
theorem keine_kompetenzluecke {A : Type} (bundesKompetenz : A → Bool) :
    ¬ ∃ a, BVG.Kompetenz.zustaendig bundesKompetenz a ≠ .bund ∧
      BVG.Kompetenz.zustaendig bundesKompetenz a ≠ .land := by
  rintro ⟨a, h1, h2⟩
  rcases BVG.Kompetenz.lueckenlos bundesKompetenz a with h | h <;> contradiction

end AustrianLawLean.Fragen
