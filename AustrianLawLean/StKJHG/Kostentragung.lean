import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Kosten der Hilfen, Kostenzuschuss und Abgabenfreiheit (§§ 42, 43, 45)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 42 `LST40031540` (ab
1. 1. 2024), § 43 `LST40031267` (ab 1. 8. 2023), § 45 `LST40014831` (ab 31. 12. 2013). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Der Kostenersatz für volle Erziehung und junge Erwachsene (§ 44) steht in `StKJHG.JungeErwachsene`.

## Wortlaut

§ 42 Abs 1: „Die Inanspruchnahme von Beratungsleistungen im Rahmen der Präventivhilfen ist unentgeltlich. Die Kosten für
sonstige Präventivhilfen sind von den die Hilfeleistungen in Anspruch nehmenden Personen zu tragen. Zu diesen Kosten werden
nach Maßgabe des § 43 Kostenzuschüsse gewährt.“ Abs 3: „Die Inanspruchnahme von Erziehungshilfen gemäß § 27 ist unentgeltlich.“

§ 43 Abs 2: „Auf Antrag des Kindes/Jugendlichen oder seiner zivilrechtlich zum Unterhalt Verpflichteten sowie von Pflegepersonen
kann ein Kostenzuschuss gewährt werden, wenn damit eine eigenständige Wahrnehmung der Pflege und Erziehung zur Förderung der
Entwicklung des Kindes oder des Jugendlichen erwartet werden kann.“

§ 43 Abs 1 Satz 1: „Die Landesregierung hat durch Verordnung zu bestimmen, für welche Präventivhilfen ein Kostenzuschuss gewährt
werden kann.“ Abs 5 Satz 1: „Die gemäß Abs. 1 und 3 antragsberechtigten Personen sind verpflichtet, jede Änderung der
Voraussetzungen für die Zuerkennung eines Kostenzuschusses unverzüglich zu melden.“

§ 43 Abs 3 Satz 3: „Als Höchstgrenze für die Gewährung von Kostenzuschüssen gilt das durch Verordnung gemäß § 34 Abs. 3
festgelegte Pflegekindergeld.“ Abs 4: „Ein Kostenzuschuss wird erst ab Antragstellung gewährt.“

§ 43 Abs 5 Satz 2: „Die durch Verletzung dieser Meldepflicht zu Unrecht empfangenen Kostenzuschüsse sind vom Empfänger des
Kostenzuschusses zurückzuerstatten.“

§ 45: „Amtshandlungen, Eingaben an den Kinder- und Jugendhilfeträger, Beurkundungen und Ausfertigungen, die vom Kinder- und
Jugendhilfeträger errichtet und beurkundet werden sowie Vereinbarungen sind von den landesrechtlich vorgesehenen
Verwaltungsabgaben und Kommissionsgebühren befreit.“

## Rechtsprechung

* VwGH Ra 2017/11/0257 (15. 12. 2017), ECLI:AT:VWGH:2017:RA2017110257.L03 (Rechtssatz): Über den Kostenzuschuss nach § 43 Abs 3
  wird nicht mit Bescheid entschieden (Privatwirtschaftsverwaltung, § 5 Abs 2). Wer ihn begehrt, bekommt also keinen Bescheid;
  das Modell kennt keinen. Die Entscheidung erging zur Fassung vor dem 19. 12. 2017.
* Suchen (28. 12. 2026) nach den Normen `KJHG Stmk 2013` (Vwgh, Lvwg): keine Entscheidung zu § 45. Die OGH-Rechtssätze RS0134319 und RS0135490
  betreffen den Kostenersatz (§ 44, `StKJHG.JungeErwachsene`).

## Lesarten

* **Kostenzuschuss ist Ermessen.** Abs 2 („kann“) macht die Voraussetzungen notwendig; sind sie erfüllt, ist die Antwort
  `offen`. Die Verordnung nach Abs 1 (Arten, Höhe, weitere Voraussetzungen) ist nicht gelesen.
* **Ab Antragstellung.** Der Tag des Antrags zählt mit.
* **Rückerstattung.** Zurückzuerstatten ist, was *durch* die Verletzung der Meldepflicht zu Unrecht empfangen wurde. Für Beträge,
  die aus anderen Gründen zu Unrecht gezahlt wurden, ordnet Abs 5 nichts an (`none`).
* **Wer melden muss.** Abs 5 nennt die nach ‚Abs. 1 und 3‘ Antragsberechtigten. Abs 1 der geltenden Fassung ist eine reine
  Verordnungsermächtigung ohne Antragsberechtigte, der Antrag steht in Abs 2. Die Gegenlesart (ein bei der Umstellung der
  Absätze nicht angepasster Verweis, gemeint ist Abs 2) ist deutlich stärker, weil der Verweis sonst ins Leere geht. Weil der
  Wortlaut Antragsteller nach Abs 2 aber nicht nennt, geben `meldepflicht` und `rueckerstattung` für sie `offen` bzw. `none`,
  nicht `nein`. Bis 18. 12. 2017 stand der Antrag des Kindes und der Unterhaltspflichtigen in Abs 1 (`LST40014829`); damals
  erfasste der Verweis alle Antragsteller.
* **Andere Rückforderung.** `none` betrifft nur § 43 Abs 5. Zu Unrecht Empfangenes kann außerdem nach Bereicherungsrecht
  zurückverlangt werden (Privatwirtschaftsverwaltung); das ist nicht modelliert.

## Geltungsbeginn

§ 42 seit 31. 12. 2013; Abs 2 in der heutigen Fassung seit 1. 1. 2024 (§ 51a Abs 5). Die frühere Fassung (`LST40014828`) wurde
gelesen: Der Rückersatz nach § 44 galt schon, die Kosten trugen zunächst Sozialhilfeverbände oder Städte mit eigenem Statut.
§ 43 Abs 2 in der heutigen Gestalt seit 19. 12. 2017 (davor, `LST40014829`, keine Anträge von Pflegepersonen nach Abs 1;
`zuschussMoeglich` gibt davor `offen`). Die Höchstgrenze für Pflegepersonen mit übertragenem Erziehungsrecht (heute Abs 3) stand
schon in der Stammfassung (`LST40014829`, mit Verweis auf § 34 Abs 2), ebenso Abs 4 und 5 (seit 31. 12. 2013).
Vor diesen Tagen geben die Funktionen `offen` oder `none`.

## Nicht modelliert

* § 43 Abs 1 und 2 Satz 2 (Verordnung; Kostenzuschuss für Qualifizierungsmaßnahmen künftiger Pflegepersonen) und Abs 3 Satz 2
  (sinngemäße Geltung des § 34).
* § 41 (Kostentragung zwischen Land und Stadt Graz nach dem StSPLFG).
* Gebühren nach Bundesrecht (§ 45 befreit nur von landesrechtlichen Abgaben).
-/

-- Modultabelle: §§ 42, 43, 45 StKJHG | `stkjhg_beratung_immer_unentgeltlich`, `stkjhg_zuschuss_nie_vor_antrag`, `stkjhg_zuschuss_hoechstens_pflegekindergeld`

namespace AustrianLawLean.StKJHG.Kostentragung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art der Leistung. -/
inductive Leistung where
  /-- Beratung im Rahmen der Präventivhilfen. -/
  | praeventivBeratung
  /-- Sonstige Präventivhilfen. -/
  | sonstigePraeventivhilfe
  /-- § 27: Unterstützung der Erziehung. -/
  | unterstuetzungDerErziehung
  /-- § 28: volle Erziehung. -/
  | volleErziehung
  /-- § 31: Betreuung junger Erwachsener. -/
  | jungeErwachsene
  deriving DecidableEq, Repr

/-- Wer die Kosten trägt. -/
inductive Traegt where
  | unentgeltlich
  /-- § 42 Abs 1 Satz 2: die Personen, die die Hilfe in Anspruch nehmen (mit Zuschüssen nach § 43). -/
  | inanspruchnehmende
  /-- § 42 Abs 2: Kostenrückersatz der zum Unterhalt Verpflichteten nach § 44. -/
  | rueckersatzUnterhaltspflichtige
  deriving DecidableEq, Repr

/-- § 42 Abs 1 bis 3: Wer trägt die Kosten? Bis 31. 12. 2023 gingen die Kosten der vollen Erziehung und der jungen Erwachsenen
zunächst an Sozialhilfeverbände oder Städte; der Rückersatz durch die Unterhaltspflichtigen galt schon damals. `none` vor dem
31. 12. 2013. -/
def kosten (stichtag : Datum) (l : Leistung) : Option Traegt :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else match l with
    | .praeventivBeratung => some .unentgeltlich
    | .sonstigePraeventivhilfe => some .inanspruchnehmende
    | .unterstuetzungDerErziehung => some .unentgeltlich
    | .volleErziehung | .jungeErwachsene => some .rueckersatzUnterhaltspflichtige

/-- Antrag auf Kostenzuschuss (§ 43 Abs 2 und 4). -/
structure Antrag where
  /-- Kind/Jugendlicher, zum Unterhalt Verpflichtete oder Pflegeperson. -/
  antragsberechtigt : Bool
  /-- Eine eigenständige Wahrnehmung der Pflege und Erziehung ist zu erwarten. -/
  eigenstaendigkeitErwartet : Wertung
  /-- Tag des Antrags, `none`: kein Antrag. -/
  eingebracht : Option Datum

/-- § 43 Abs 2 und 4: Kann für den Zeitraum am Tag `tag` ein Zuschuss gewährt werden? Ohne Antrag, ohne Berechtigung, ohne
Erwartung der Eigenständigkeit oder vor dem Antrag nein; sonst Ermessen (`offen`). Nur für den Zuschuss nach Satz 1, nicht für
Qualifizierungsmaßnahmen künftiger Pflegepersonen (Satz 2). -/
def zuschussMoeglich (tag : Datum) (a : Antrag) : Wertung :=
  if Datum.lt tag ⟨2017, 12, 19⟩ then .offen
  else match a.eingebracht with
    | none => .nein
    | some t =>
      if !a.antragsberechtigt || Datum.lt tag t then .nein
      else Wertung.und a.eigenstaendigkeitErwartet .offen

/-- § 43 Abs 3: Höchstbetrag des Zuschusses für frühere Pflegepersonen, denen das Gericht das Erziehungsrecht übertragen hat
(Kind war in voller Erziehung bei ihnen): das durch Verordnung festgelegte Pflegekindergeld, beide Beträge für denselben
Zeitraum wie dieses. Ein höherer Betrag wird gedeckelt.
`none` vor dem 31. 12. 2013. -/
def zuschussHoechstens (tag : Datum) (pflegekindergeldCent betragCent : Nat) : Option Nat :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none else some (min betragCent pflegekindergeldCent)

/-- § 43 Abs 5 Satz 1: Muss jede Änderung der Voraussetzungen unverzüglich gemeldet werden? `antragNachAbs3`: wie bei
`rueckerstattung`. Ja für Antragsteller nach Abs 3 und bis 18. 12. 2017 für alle; für Antragsteller nach Abs 2 seit 19. 12. 2017
`offen` (siehe Lesarten). `offen` vor dem 31. 12. 2013. -/
def meldepflicht (tag : Datum) (antragNachAbs3 : Bool) : Wertung :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then .offen
  else if antragNachAbs3 || Datum.lt tag ⟨2017, 12, 19⟩ then .ja else .offen

/-- § 43 Abs 5: Rückerstattung. `antragNachAbs3`: der Empfänger war nach Abs 3 antragsberechtigt (bis 18. 12. 2017 ohne
Bedeutung: Der Verweis auf Abs 1 und 3 erfasste damals alle Antragsteller). `some true`: der Betrag wurde durch Verletzung der
Meldepflicht zu Unrecht empfangen; `none`: Abs 5 ordnet nach seinem Wortlaut nichts an (nicht zu Unrecht, nicht durch die
Verletzung, oder seit 19. 12. 2017 Antragsteller nach Abs 2, siehe Lesarten). -/
def rueckerstattung (tag : Datum) (antragNachAbs3 zuUnrecht durchMeldeverletzung : Bool) : Option Bool :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none
  else if (antragNachAbs3 || Datum.lt tag ⟨2017, 12, 19⟩) && zuUnrecht && durchMeldeverletzung then some true else none

/-- Gegenstand nach § 45. -/
inductive Akt where
  | amtshandlung
  | eingabeAnTraeger
  | urkundeDesTraegers
  | vereinbarung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 45: Befreiung von landesrechtlichen Verwaltungsabgaben und Kommissionsgebühren. `sonstiges` ist nicht genannt (`none`). -/
def abgabenfrei (tag : Datum) (a : Akt) : Option Bool :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none
  else match a with
    | .sonstiges => none
    | _ => some true

/-! ## Sätze und Beispiele -/

/-- Beratung im Rahmen der Präventivhilfen kostet seit Geltung des Gesetzes nichts. -/
theorem stkjhg_beratung_immer_unentgeltlich (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) :
    kosten stichtag .praeventivBeratung = some .unentgeltlich := by
  simp [kosten, h]

/-- Für einen Tag vor dem Antrag gibt es nie einen Zuschuss. -/
theorem stkjhg_zuschuss_nie_vor_antrag (tag t : Datum) (a : Antrag) (h : Datum.lt tag ⟨2017, 12, 19⟩ = false)
    (ha : a.eingebracht = some t) (v : Datum.lt tag t = true) : zuschussMoeglich tag a = .nein := by
  simp [zuschussMoeglich, h, ha, v]

/-- Der Höchstbetrag wird nie überschritten. -/
theorem stkjhg_zuschuss_hoechstens_pflegekindergeld (tag : Datum) (g b r : Nat) (h : zuschussHoechstens tag g b = some r) :
    r ≤ g ∧ r ≤ b := by
  unfold zuschussHoechstens at h
  split at h
  · simp at h
  · simp at h; omega

def musterAntrag : Antrag := ⟨true, .ja, some ⟨2026, 3, 10⟩⟩

example : zuschussMoeglich ⟨2026, 3, 9⟩ musterAntrag = .nein :=
  stkjhg_zuschuss_nie_vor_antrag _ ⟨2026, 3, 10⟩ _ (by decide) rfl (by decide)
example : zuschussMoeglich ⟨2026, 3, 10⟩ musterAntrag = .offen := by decide
example : zuschussMoeglich ⟨2026, 3, 10⟩ { musterAntrag with eingebracht := none } = .nein := by decide
example : zuschussMoeglich ⟨2026, 3, 10⟩ { musterAntrag with antragsberechtigt := false } = .nein := by decide
example : zuschussMoeglich ⟨2026, 3, 10⟩ { musterAntrag with eigenstaendigkeitErwartet := .nein } = .nein := by decide
example : zuschussHoechstens ⟨2026, 3, 10⟩ 60000 70000 = some 60000 := by decide
example : zuschussHoechstens ⟨2026, 3, 10⟩ 60000 50000 = some 50000 := by decide
example : zuschussHoechstens ⟨2017, 12, 18⟩ 60000 70000 = some 60000 := by decide
example : zuschussHoechstens ⟨2013, 12, 30⟩ 60000 50000 = none := by decide
example : kosten ⟨2026, 1, 1⟩ .unterstuetzungDerErziehung = some .unentgeltlich := by decide
example : kosten ⟨2026, 1, 1⟩ .sonstigePraeventivhilfe = some .inanspruchnehmende := by decide
example : kosten ⟨2026, 1, 1⟩ .volleErziehung = some .rueckersatzUnterhaltspflichtige := by decide
example : kosten ⟨2023, 12, 31⟩ .jungeErwachsene = some .rueckersatzUnterhaltspflichtige := by decide
example : kosten ⟨2013, 12, 30⟩ .praeventivBeratung = none := by decide
example : rueckerstattung ⟨2026, 1, 1⟩ true true true = some true := by decide
example : rueckerstattung ⟨2026, 1, 1⟩ true true false = none := by decide
example : rueckerstattung ⟨2026, 1, 1⟩ false true true = none := by decide
example : rueckerstattung ⟨2017, 12, 18⟩ false true true = some true := by decide
example : rueckerstattung ⟨2017, 12, 19⟩ false true true = none := by decide
example : rueckerstattung ⟨2013, 12, 30⟩ true true true = none := by decide
example : meldepflicht ⟨2026, 1, 1⟩ true = .ja := by decide
example : meldepflicht ⟨2026, 1, 1⟩ false = .offen := by decide
example : meldepflicht ⟨2017, 12, 18⟩ false = .ja := by decide
example : meldepflicht ⟨2017, 12, 19⟩ false = .offen := by decide
example : meldepflicht ⟨2013, 12, 30⟩ true = .offen := by decide
example : meldepflicht ⟨2013, 12, 31⟩ false = .ja := by decide
example : abgabenfrei ⟨2026, 1, 1⟩ .vereinbarung = some true := by decide
example : abgabenfrei ⟨2026, 1, 1⟩ .sonstiges = none := by decide

end AustrianLawLean.StKJHG.Kostentragung
