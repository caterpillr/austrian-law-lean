import AustrianLawLean.Grundlagen.Datum

/-!
# Hausbesorgergesetz: Geltungsbereich und Stichtag für Altverträge (§§ 1, 2 Z 1, 31 Abs 5 HbG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970, zuletzt geändert
durch BGBl. I Nr. 138/2013 (Gesetzesnummer `10008251`): § 1 (`NOR12096137`, in Kraft seit 1. 1. 1985), § 2 (`NOR12096138`),
§ 31 (`NOR40124809`, in Kraft seit 31. 12. 2010).

Zitate:
* **§ 1 HbG:** „(1) Die Vorschriften dieses Bundesgesetzes gelten für das privatrechtliche Dienstverhältnis von Hausbesorgern,
  soweit Abs. 2 nichts anderes bestimmt. (2) Die Vorschriften dieses Bundesgesetzes finden keine Anwendung auf das
  Dienstverhältnis von Personen, die Dienste eines Hausbesorgers a) in Vertretung eines Hausbesorgers zu verrichten haben (§ 17),
  b) in einem Hause verrichten, das den Zwecken einer der Gewerbeordnung unterliegenden Tätigkeit dient, c) neben Diensten für
  den land- oder forstwirtschaftlichen Betrieb des Hauseigentümers gegen Entgelt verrichten, d) in einem Gebäude verrichten, das
  ausschließlich oder überwiegend unmittelbar Amtszwecken einer Gebietskörperschaft dient, sofern diese Personen in einem
  Dienstverhältnis zu dieser Gebietskörperschaft stehen, e) in einem Gebäude verrichten, das ausschließlich oder überwiegend
  Schulzwecken einer Gebietskörperschaft dient, sofern diese Personen in einem Dienstverhältnis zu dieser Gebietskörperschaft
  stehen.“
* **§ 2 Z 1 HbG:** „Im Sinne dieses Bundesgesetzes sind: 1. Hausbesorger Personen, die sowohl die Reinhaltung als auch die Wartung
  und Beaufsichtigung eines Hauses im Auftrag des Hauseigentümers gegen Entgelt zu verrichten haben,“
* **§ 31 Abs 5 HbG:** „Dieses Bundesgesetz ist auf Dienstverhältnisse, die nach dem 30. Juni 2000 abgeschlossen werden, nicht mehr
  anzuwenden. Es ist jedoch einschließlich künftiger Änderungen weiterhin auf Dienstverhältnisse anzuwenden, die vor dem 1. Juli
  2000 abgeschlossen wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026 im RIS: Justiz mit der Norm „HbG §1“ (fünf Rechtssätze, die drei hier benutzten sind gelesen);
„HbG §31“ (keine Treffer); „HbG §2“ (13 Treffer, darunter RS0062815).

* **OGH RS0062815** (4 Ob 20/82 und weitere; ECLI:AT:OGH0002:1983:RS0062815): „Wer die in § 2 Z 1 HbG genannten drei wesentlichen
  Hausbesorgerpflichten - kumulativ - übernommen hat, erlangt nach herrschender Rechtsprechung die Stellung eines Hausbesorgers;
  seine Rechtsbeziehungen aus diesem Arbeitsverhältnis richten sich, soweit § 1 Abs 2 HbG nichts anderes bestimmt, nach diesem
  Gesetz. Dabei ist dem Gesetz auch dann entsprochen, wenn keine Dienstleistungspflichten im vollen Umfang zu erfüllen sind.“
  Quelle für `hausbesorger_kumulativ`, **kein Rechtsprechungssatz**: Das „kumulativ“ sagt schon der Wortlaut „sowohl … als auch“;
  was der Rechtssatz darüber hinaus sagt (ein geringerer Umfang schadet nicht), bildet das Modell nicht ab, es kennt nur das Ja oder
  Nein der drei Pflichten (Reinhaltung, Wartung, Beaufsichtigung) und des Auftrags gegen Entgelt.
* **OGH RS0062824** (9 ObA 139/88; ECLI:AT:OGH0002:1988:RS0062824): „§ 1 Abs 2 lit b HbG ist nicht anwendbar, wenn das Haus nur
  zum Teil gewerblichen Tätigkeiten dient.“ **Auslegung der Ausnahme**, kein Satz in Lean (die Ausnahme geht als Tatsache ein):
  `Ausnahme.gewerblichesHaus` ist nur zu setzen, wenn das Haus **ganz** einer gewerblichen Tätigkeit dient.
* **OGH RS0062802** (4 Ob 46/74, 14 Ob 156/86; ECLI:AT:OGH0002:1974:RS0062802): Wer als Mieter des größten Teils eines Hauses
  übernimmt, die Obliegenheiten eines Hausbesorgers vornehmen zu lassen, handelt beim Dienstvertrag als „mittelbarer Stellvertreter
  des Hauseigentümers“; „Auf den Dienstvertrag sind die Vorschriften des HbG anzuwenden.“ Im Modell steht das Merkmal „im Auftrag des
  Hauseigentümers“ (`Dienstverhaeltnis.imAuftragDesEigentuemers`) als Tatsache; die Zurechnung selbst ist nicht modelliert.

## Befunde

* **Der Stichtag trennt scharf** (`stichtag_grenze`, `nach_stichtag_nie`): Ein am 30. Juni 2000 geschlossener Vertrag unterliegt dem
  Gesetz, ein am 1. Juli 2000 geschlossener nicht; für jeden Vertrag ab dem 1. Juli 2000 ist das Ergebnis nie `Ergebnis.gilt`.
  Wer heute ein Dienstverhältnis als Hausbesorger beginnt, fällt also nie unter das Gesetz, auch wenn er genau diese Dienste leistet.
* **Alle Voraussetzungen zusammen** (`pruefen_gilt_gdw`): Das Gesetz gilt genau dann, wenn der Vertrag vor dem 1. Juli 2000
  geschlossen wurde, ein privatrechtliches Dienstverhältnis vorliegt, alle drei Pflichten des § 2 Z 1 (Reinhaltung, Wartung, Beaufsichtigung) im Auftrag gegen Entgelt übernommen sind und keine
  Ausnahme des § 1 Abs 2 greift.

**Annahmen:** (1) „Abgeschlossen“ in § 31 Abs 5 ist der Tag des Vertragsschlusses (Lesart; das Gesetz sagt nichts zu
Vertragsänderungen oder Betriebsübergang). (2) Die Ausnahmen des § 1 Abs 2 gehen als festgestellte Tatsache ein, nicht als
Wertung; bei den Ausnahmen d und e liegt in der Tatsache die Bedingung „sofern … Dienstverhältnis zu dieser Gebietskörperschaft“.
(3) Trifft mehr als ein Grund gegen die Geltung zu, nennt das Ergebnis nur den ersten in der Reihenfolge Stichtag, Dienstverhältnis,
Hausbesorger, Ausnahme.

## Nicht modelliert

* Ob eine Person „im Auftrag des Hauseigentümers“ handelt (RS0062802: mittelbare Stellvertretung des Mieters), ob Dienstleistungspflichten
  „im vollen Umfang“ bestehen (RS0062815) und die Abgrenzung des Dienstverhältnisses vom Werkvertrag.
* Der Übergang des Dienstverhältnisses beim Erwerb des Hauses (RS0062793, § 3 AVRAG) und das Verhältnis zum Hausbetreuungsgesetz, das
  für nach dem 30. Juni 2000 geschlossene Verträge die Betreuung von Wohnhäusern anders regelt (kein Modul).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HbG.Geltung

open AustrianLawLean.Grundlagen

/-- Die Ausnahmen des § 1 Abs 2 lit a bis e HbG. -/
inductive Ausnahme where
  /-- § 1 Abs 2 lit a: Dienste in Vertretung eines Hausbesorgers (§ 17). -/
  | vertretung
  /-- § 1 Abs 2 lit b: Das Haus dient (ganz) den Zwecken einer der Gewerbeordnung unterliegenden Tätigkeit (RS0062824: nicht,
      wenn es nur zum Teil gewerblichen Tätigkeiten dient). -/
  | gewerblichesHaus
  /-- § 1 Abs 2 lit c: Dienste neben Diensten für den land- oder forstwirtschaftlichen Betrieb des Hauseigentümers gegen Entgelt. -/
  | landForstwirtschaft
  /-- § 1 Abs 2 lit d: Gebäude, das ausschließlich oder überwiegend unmittelbar Amtszwecken einer Gebietskörperschaft dient, und
      Dienstverhältnis zu dieser Gebietskörperschaft. -/
  | amtsgebaeude
  /-- § 1 Abs 2 lit e: Gebäude, das ausschließlich oder überwiegend Schulzwecken einer Gebietskörperschaft dient, und
      Dienstverhältnis zu dieser Gebietskörperschaft. -/
  | schulgebaeude
  deriving DecidableEq, Repr

/-- Ein Dienstverhältnis, dessen Geltungsbereich geprüft wird. Alle Felder sind Pflichtfelder (Tatsachen). -/
structure Dienstverhaeltnis where
  /-- Tag des Vertragsschlusses (§ 31 Abs 5, Lesart: „abgeschlossen“ ist der Vertragsschluss). -/
  abgeschlossenAm : Datum
  /-- § 1 Abs 1: ein privatrechtliches Dienstverhältnis. -/
  privatrechtlich : Bool
  /-- § 2 Z 1: Die Reinhaltung ist zu verrichten. -/
  reinhaltung : Bool
  /-- § 2 Z 1: Die Wartung des Hauses ist zu verrichten. -/
  wartung : Bool
  /-- § 2 Z 1: Die Beaufsichtigung des Hauses ist zu verrichten. -/
  beaufsichtigung : Bool
  /-- § 2 Z 1: im Auftrag des Hauseigentümers gegen Entgelt (Auftrag und Entgelt zusammen als eine Tatsache). -/
  imAuftragDesEigentuemers : Bool
  /-- § 1 Abs 2: die festgestellte Ausnahme, falls eine vorliegt. -/
  ausnahme : Option Ausnahme

/-- § 31 Abs 5 Satz 1 und 2: Der Vertrag wurde nach dem 30. Juni 2000 geschlossen, das Gesetz ist auf ihn nicht mehr
    anzuwenden. -/
def nachStichtag (abgeschlossenAm : Datum) : Bool := Datum.le ⟨2000, 7, 1⟩ abgeschlossenAm

/-- Ergebnis der Prüfung des Geltungsbereichs. Die Ausgänge sind keine Wertung: „gilt nicht“ heißt nur, dass das HbG nicht
    anwendbar ist, nicht, dass der Person Rechte fehlen (andere Gesetze, etwa das Hausbetreuungsgesetz oder das
    Angestelltengesetz, können gelten). -/
inductive Ergebnis where
  /-- Das HbG gilt für das Dienstverhältnis. -/
  | gilt
  /-- § 31 Abs 5: nach dem 30. Juni 2000 geschlossen. -/
  | nachStichtagGeschlossen
  /-- § 1 Abs 1: kein privatrechtliches Dienstverhältnis. -/
  | keinPrivatrechtlichesDienstverhaeltnis
  /-- § 2 Z 1: nicht alle drei Pflichten (Reinhaltung, Wartung, Beaufsichtigung) im Auftrag des Hauseigentümers gegen Entgelt. -/
  | keinHausbesorger
  /-- § 1 Abs 2: Ausnahme. -/
  | ausgenommen (grund : Ausnahme)
  deriving DecidableEq, Repr

/-- § 2 Z 1: Hausbesorger ist, wer die Reinhaltung **sowohl** als auch die Wartung und Beaufsichtigung im Auftrag des
    Hauseigentümers gegen Entgelt zu verrichten hat (kumulativ, RS0062815). -/
def istHausbesorger (d : Dienstverhaeltnis) : Bool :=
  d.reinhaltung && d.wartung && d.beaufsichtigung && d.imAuftragDesEigentuemers

/-- § 1 Abs 1 und 2, § 2 Z 1, § 31 Abs 5: Gilt das HbG? Reihenfolge der Gründe: Stichtag, Dienstverhältnis, Hausbesorger, Ausnahme
    (Annahme 3 im Dateikopf). -/
def pruefen (d : Dienstverhaeltnis) : Ergebnis :=
  if nachStichtag d.abgeschlossenAm then .nachStichtagGeschlossen
  else if !d.privatrechtlich then .keinPrivatrechtlichesDienstverhaeltnis
  else if !istHausbesorger d then .keinHausbesorger
  else match d.ausnahme with
    | some a => .ausgenommen a
    | none => .gilt

/-- **Satz (alle Voraussetzungen zusammen):** Das HbG gilt genau dann, wenn der Vertrag vor dem 1. Juli 2000 geschlossen wurde,
    ein privatrechtliches Dienstverhältnis vorliegt, die drei Pflichten des § 2 Z 1 übernommen sind und keine Ausnahme des § 1
    Abs 2 greift. -/
theorem pruefen_gilt_gdw (d : Dienstverhaeltnis) :
    pruefen d = .gilt ↔
      (nachStichtag d.abgeschlossenAm = false ∧ d.privatrechtlich = true ∧ istHausbesorger d = true ∧ d.ausnahme = none) := by
  unfold pruefen
  cases h1 : nachStichtag d.abgeschlossenAm <;> cases h2 : d.privatrechtlich <;> cases h3 : istHausbesorger d <;>
    cases h4 : d.ausnahme <;> simp

/-- **Satz (Stichtag, alle Verträge ab dem 1. Juli 2000):** Für jedes Datum ab dem 1. Juli 2000 ist ein dann geschlossener Vertrag
    nie vom Gesetz erfasst (`Ergebnis.gilt` kommt nicht vor), ganz gleich, wer welche Dienste leistet. -/
theorem nach_stichtag_nie (d : Dienstverhaeltnis) (h : Datum.le ⟨2000, 7, 1⟩ d.abgeschlossenAm = true) :
    pruefen d = .nachStichtagGeschlossen := by
  unfold pruefen nachStichtag
  rw [h]; rfl

/-- **Satz (Stichtag, scharf):** Der 30. Juni 2000 liegt vor dem Stichtag, der 1. Juli 2000 nicht (§ 31 Abs 5). -/
theorem stichtag_grenze :
    nachStichtag ⟨2000, 6, 30⟩ = false ∧ nachStichtag ⟨2000, 7, 1⟩ = true := by decide

/-- Beispiel (alle Ausgänge): Ein Vertrag vom 30. Juni 2000, in dem alle drei Pflichten übernommen sind (Annahmen: Dienstverhältnis
    privatrechtlich, keine Ausnahme), gilt; derselbe Vertrag einen Tag später nicht. -/
theorem beispiel_geltung :
    pruefen { abgeschlossenAm := ⟨2000, 6, 30⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .gilt ∧
    pruefen { abgeschlossenAm := ⟨2000, 7, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .nachStichtagGeschlossen ∧
    pruefen { abgeschlossenAm := ⟨1985, 3, 1⟩, privatrechtlich := false, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .keinPrivatrechtlichesDienstverhaeltnis ∧
    pruefen { abgeschlossenAm := ⟨1985, 3, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := false, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .keinHausbesorger ∧
    pruefen { abgeschlossenAm := ⟨1985, 3, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := some .schulgebaeude } = .ausgenommen .schulgebaeude := by
  decide

/-- **Satz (Wortlaut „sowohl … als auch“, bestätigt von OGH RS0062815):** Wer nur die Reinhaltung übernimmt, aber nicht Wartung und Beaufsichtigung, ist kein
    Hausbesorger (die Pflichten gelten kumulativ). Ein Vertrag vor dem Stichtag ohne Ausnahme gilt nicht, sobald Reinhaltung,
    Wartung oder Beaufsichtigung oder der Auftrag gegen Entgelt fehlt. -/
theorem hausbesorger_kumulativ (d : Dienstverhaeltnis) (h0 : nachStichtag d.abgeschlossenAm = false)
    (h1 : d.privatrechtlich = true) (h : d.reinhaltung = false ∨ d.wartung = false ∨
      d.beaufsichtigung = false ∨ d.imAuftragDesEigentuemers = false) :
    pruefen d = .keinHausbesorger := by
  unfold pruefen
  have : istHausbesorger d = false := by
    unfold istHausbesorger
    rcases h with h | h | h | h <;> simp [h]
  simp [h0, h1, this]

end AustrianLawLean.HbG.Geltung
