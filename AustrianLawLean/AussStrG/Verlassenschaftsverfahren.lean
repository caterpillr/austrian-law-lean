import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.AussStrG.AbhandlungUnterbleiben
import AustrianLawLean.AussStrG.ZahlungsStatt

/-!
# Inventar, Einantwortung und Ausgang der Abhandlung (§§ 165, 177, 178 AußStrG)

Die Anlässe für ein Inventar, die Einantwortung und ein Gesamtmodell, ob die Abhandlung unterbleibt, die Aktiven an Zahlungs statt überlassen werden oder eingeantwortet wird. Die §§ 143 bis 164 stehen
in eigenen Modulen: `Todesfallverfahren`, `Nachlasssicherung`, `AbhandlungUnterbleiben`, `ZahlungsStatt`, `Erbantrittsverfahren` und `Erbrechtsfeststellung`.

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 165 (`NOR40173168`), § 177 (`NOR40046805`), § 178 (`NOR40263294`). Gilt ab: §§ 153 und 154 nach den Modulen, aus denen der
Gesamtausgang rechnet (Todesfälle ab 2005); § 165 in der geltenden Fassung, frühere Fassungen sind nicht modelliert.

Zitate:
* **§ 165 Abs 1 AußStrG:** „Ein Inventar ist zu errichten, 1. wenn eine bedingte Erbantrittserklärung
  abgegeben wurde; 2. wenn Personen, die als Pflichtteilsberechtigte in Frage kommen, minderjährig
  sind oder aus anderen Gründen einen gesetzlichen Vertreter benötigen; 3. wenn die Absonderung der
  Verlassenschaft (§ 812 ABGB) bewilligt wurde; 4. soweit auf eine Nacherbschaft Bedacht zu nehmen ist
  oder letztwillig eine Privatstiftung errichtet wurde; 5. wenn die Verlassenschaft dem Staat als
  erblos zufallen könnte (§ 184); 6. soweit eine dazu berechtigte Person oder der
  Verlassenschaftskurator dies beantragt; 7. wenn das Erbstatut die Haftung des Erben auf den Wert
  der Verlassenschaft beschränkt oder der Erbe durch Erklärung die Haftung darauf beschränkt.“
* **§ 177 AußStrG:** „Stehen die Erben und ihre Quoten fest und ist die Erfüllung der übrigen
  Voraussetzungen nachgewiesen, so hat das Gericht den Erben die Verlassenschaft einzuantworten
  (§ 797 ABGB).“
* **§ 178 Abs 1 AußStrG** (Stichworte): Der Einantwortungsbeschluss enthält Z 1 die Bezeichnung der
  Verlassenschaft, Z 2 die Bezeichnung der Erben, Z 3 „den Erbrechtstitel, die Erbquoten und den
  Hinweis auf ein allfälliges Erbteilungsübereinkommen“, Z 4 „die Art der abgegebenen
  Erbantrittserklärung (§ 800 ABGB)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Bedingt heißt Inventar (`bedingt_braucht_inventar`):** § 165 Abs 1 Z 1; minderjährige Pflichtteilsberechtigte lösen es auch bei unbedingter Erklärung aus (`minderjaehriger_pflichtteil`).
* **Der Gesamtausgang antwortet offen**, wenn die Klammerung des § 153 Abs 1 offen ist (`AbhandlungUnterbleiben.unterbleiben153`); vorher hatte das Modell dort die Lesart des Wortlauts gewählt.

**Annahmen:** Beträge in Cent (5 000 Euro = 500 000 Cent). Die Reihenfolge der Ausgänge in `ausgang` (Unterbleiben vor Überlassung vor Einantwortung) ist eine Modellentscheidung, das Gesetz ordnet die Fälle nicht.

## Nicht modelliert

* §§ 166 bis 176, 179 bis 189 AußStrG (Inventarerrichtung, Gläubigerkonvokation, Erbteilungsübereinkommen, Absonderung, Amtsbestätigung, Rechtsmittel).
* Die Kosten des Verfahrens und die Gebühren des Gerichtskommissärs; Bewertung der Aktiven.
* § 178 Abs 2 bis 7 (weiterer Inhalt und Zustellung des Einantwortungsbeschlusses).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 165, 177, 178 AußStrG (Inventar, Einantwortung, Ausgang) | `minderjaehriger_pflichtteil`, `ausgang_alle_ausgaenge`

namespace AustrianLawLean.AussStrG.Verlassenschaftsverfahren

open ABGB
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AussStrG.AbhandlungUnterbleiben (unterbleiben153)
open AustrianLawLean.AussStrG.ZahlungsStatt (ueberlassung154)

/-! ## Inventar und Einantwortung (§§ 165, 177) -/

/-- Die sieben Anlässe für ein Inventar nach § 165 Abs 1 AußStrG. -/
structure InventarAnlass where
  /-- Z 1: bedingte Erbantrittserklärung. -/
  bedingteErklaerung : Bool := false
  /-- Z 2: minderjährige oder vertretungsbedürftige Pflichtteilsberechtigte. -/
  schutzbeduerftigerPflichtteil : Bool := false
  /-- Z 3: Absonderung bewilligt (§ 812 ABGB). -/
  absonderung : Bool := false
  /-- Z 4: Nacherbschaft oder Privatstiftung. -/
  nacherbschaftOderStiftung : Bool := false
  /-- Z 5: Verlassenschaft könnte dem Staat erblos zufallen. -/
  erblos : Bool := false
  /-- Z 6: Antrag einer berechtigten Person oder des Kurators. -/
  antrag : Bool := false
  /-- Z 7: Haftung auf den Wert der Verlassenschaft beschränkt. -/
  haftungBeschraenkt : Bool := false
  deriving DecidableEq, Repr

/-- § 165 Abs 1: Ein Inventar ist zu errichten, wenn mindestens einer der Anlässe vorliegt. -/
def inventarErforderlich (a : InventarAnlass) : Bool :=
  a.bedingteErklaerung || a.schutzbeduerftigerPflichtteil || a.absonderung ||
    a.nacherbschaftOderStiftung || a.erblos || a.antrag || a.haftungBeschraenkt

/-- Anlass Z 1 aus der Art der Erbantrittserklärung (§ 800 ABGB). -/
def istBedingt : Erbantritt.Art → Bool
  | .bedingt => true
  | .unbedingt => false

/-- § 177: Einantwortung, wenn die Erben und ihre Quoten feststehen und die übrigen
    Voraussetzungen nachgewiesen sind. -/
def einzuantworten (erbenFest quotenFest voraussetzungenNachgewiesen : Bool) : Bool :=
  erbenFest && quotenFest && voraussetzungenNachgewiesen

/-! ## Ausgang des Verfahrens (Modell) -/

/-- Ausgang des Verfahrens. -/
inductive Ausgang where
  | abhandlungUnterbleibt
  | ueberlassungAnZahlungsStatt
  | einantwortung
  | verfahrenLaeuft
  /-- Offen, weil offen ist, ob die Abhandlung unterbleibt (§ 153 Abs 1). -/
  | offen
  deriving DecidableEq, Repr

/-- Lage der Verlassenschaft. -/
structure Lage where
  /-- Todestag: bestimmt die Fassung der §§ 153 und 154. -/
  todestag : Datum
  aktiven : Nat
  /-- Sind Eintragungen in die öffentlichen Bücher erforderlich (etwa eine Liegenschaft)? -/
  eintragungNoetig : Bool
  passiven : Nat := 0
  oesterreichischesRecht : Bool := true
  vonGesetzesWegen : Bool := false
  fortsetzungsantrag : Bool := false
  glaeubigerantrag : Bool := false
  unbedingteErbantritt : Bool := false
  antragErblos : Bool := false
  insolvenz : Bool := false
  einantwortungsreif : Bool := false
  deriving DecidableEq, Repr

/-- Modell: Unterbleiben (§ 153 Abs 1, `unterbleiben153`), sonst Überlassung (§ 154, `ueberlassung154`), sonst Einantwortung (§ 177), sonst läuft das Verfahren weiter. Die Reihenfolge ist
    Modellentscheidung. Ohne Ergebnis für Todesfälle vor 2005. -/
def ausgang (l : Lage) : Option Ausgang :=
  match unterbleiben153 l.todestag l.aktiven l.vonGesetzesWegen l.eintragungNoetig l.fortsetzungsantrag with
  | none => none
  | some .ja => some .abhandlungUnterbleibt
  | some .offen => some .offen
  | some .nein =>
    some (if ueberlassung154 l.todestag l.glaeubigerantrag l.aktiven l.passiven l.unbedingteErbantritt l.antragErblos l.oesterreichischesRecht l.insolvenz = some .besteht then
        .ueberlassungAnZahlungsStatt
      else if l.einantwortungsreif then .einantwortung
      else .verfahrenLaeuft)

/-! ## Sätze -/

/-- § 165 Abs 1 Z 1 und § 800 ABGB: Eine bedingte Erbantrittserklärung führt immer zum Inventar. -/
theorem bedingt_braucht_inventar (a : InventarAnlass) (art : Erbantritt.Art)
    (h : istBedingt art = true) :
    inventarErforderlich { a with bedingteErklaerung := istBedingt art } = true := by
  simp [inventarErforderlich, h]

/-- § 165 Abs 1 Z 2: Ein minderjähriger Pflichtteilsberechtigter löst das Inventar auch bei
    unbedingter Erbantrittserklärung aus; ohne jeden Anlass gibt es keines. -/
theorem minderjaehriger_pflichtteil :
    inventarErforderlich { bedingteErklaerung := istBedingt Erbantritt.Art.unbedingt,
                           schutzbeduerftigerPflichtteil := true } = true ∧
    inventarErforderlich {} = false := by
  decide

/-- § 177: Einantwortung braucht alle drei Voraussetzungen. -/
theorem einantwortung_braucht_alle :
    einzuantworten true true true = true ∧ einzuantworten false true true = false ∧
    einzuantworten true false true = false ∧ einzuantworten true true false = false := by
  decide

/-- Alle Ausgänge des Verfahrens kommen vor: kleiner Nachlass (Unterbleiben), mit Liegenschaft unter der Grenze offen, überschuldet auf Gläubigerantrag (Überlassung), werthaltig und reif (Einantwortung),
    werthaltig und nicht reif (läuft), Todesfall vor 2005 ohne Antwort. -/
theorem ausgang_alle_ausgaenge :
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 480000, eintragungNoetig := false } = some .abhandlungUnterbleibt ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 480000, eintragungNoetig := true } = some .offen ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, passiven := 5000000, glaeubigerantrag := true } = some .ueberlassungAnZahlungsStatt ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false, einantwortungsreif := true } = some .einantwortung ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 2000000, eintragungNoetig := false } = some .verfahrenLaeuft ∧
    ausgang { todestag := ⟨2004, 12, 31⟩, aktiven := 2000000, eintragungNoetig := false } = none := by
  decide

/-- **§ 165 Abs 1:** Jeder der sieben Anlässe genügt für sich; ohne Anlass kein Inventar. -/
theorem ausstr_inventar_je_anlass :
    inventarErforderlich {} = false ∧ inventarErforderlich { bedingteErklaerung := true } = true ∧
    inventarErforderlich { schutzbeduerftigerPflichtteil := true } = true ∧ inventarErforderlich { absonderung := true } = true ∧
    inventarErforderlich { nacherbschaftOderStiftung := true } = true ∧ inventarErforderlich { erblos := true } = true ∧
    inventarErforderlich { antrag := true } = true ∧ inventarErforderlich { haftungBeschraenkt := true } = true ∧
    istBedingt .bedingt = true ∧ istBedingt .unbedingt = false := by decide

end AustrianLawLean.AussStrG.Verlassenschaftsverfahren
