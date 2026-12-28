import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Überbrückungshilfe für ehemalige Bundesbedienstete (§§ 1, 2, 3, 6, 7 ÜHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Überbrückungshilfengesetz (ÜHG), Gesetzesnummer `10008193`, Stand 28. Dezember 2026, CC BY 4.0:
§ 1 (`NOR40160154`, ab 1. Jänner 2013), § 2 (`NOR40120392`, ab 1. Juli 2010), § 3 (`NOR40022420`, ab 1. Jänner 2002),
§ 6 (`NOR12113814`, ab 1. Juli 1997), § 7 (`NOR40120393`, ab 1. Juli 2010). Stammfassung BGBl. Nr. 174/1963.

Zitate:
* § 1 Abs 1: „Scheidet ein Bundesbediensteter, der von der Arbeitslosenversicherungspflicht gemäß § 1 Abs. 2 lit. a
  oder b des Arbeitslosenversicherungsgesetzes 1977 (AlVG), BGBl. Nr. 609, ausgenommen ist, nach dem Inkrafttreten
  dieses Bundesgesetzes aus dem Bundesdienstverhältnis aus, ohne daß ein Anspruch auf einen laufenden Ruhe- oder
  Versorgungsbezug besteht, so ist ihm auf Antrag für die Zeit, während der er das Arbeitslosengeld erhalten würde,
  wenn er während der Dauer des Bundesdienstverhältnisses arbeitslosenversicherungspflichtig gewesen wäre, eine
  Überbrückungshilfe zu gewähren.“
* § 1 Abs 2: „für die Zeit, während der er die Notstandshilfe erhalten würde, wenn er während der Dauer des
  Bundesdienstverhältnisses arbeitslosenversicherungspflichtig gewesen wäre, eine erweiterte Überbrückungshilfe
  gewährt werden.“
* § 2 Abs 2: „so ist bei der Ermittlung der Anwartschaftszeit für die Überbrückungshilfe und bei der Ermittlung der
  Bezugsdauer der Überbrückungshilfe die Dauer von vorangegangenen arbeitslosenversicherungspflichtigen
  Beschäftigungen der öffentlich-rechtlichen Dienstzeit zuzurechnen.“
* § 3: „§ 1 ist auf ehemalige Bundesbedienstete nur bis zu dem Zeitpunkt anzuwenden, in dem diese einen Anspruch auf
  entsprechende Leistungen nach dem AlVG erwerben.“
* § 6: „Die §§ 1 bis 5 finden sinngemäß auf Personen Anwendung, die gemäß § 1 Abs. 2 lit. a oder b AlVG von der
  Arbeitslosenversicherungspflicht ausgenommen sind“ und in einem Dienstverhältnis zu bestimmten Fonds, Stiftungen
  oder Anstalten standen (Z 1) oder Landeslehrer waren (Z 2).
* § 7: „Die im § 6 Z 1 angeführten Fonds, Stiftungen und Anstalten haben dem Bund die für ihre ehemaligen Bediensteten
  nach diesem Bundesgesetz entstandenen Kosten zu ersetzen.“

## Geltungsbeginn
§ 1 Abs 1 in der geltenden Fassung tritt „mit 1. Jänner 2013 in Kraft“ (§ 13). Für ein Ausscheiden vor diesem Tag
antwortet das Modell `offen`: Die frühere Fassung wird nicht gerechnet. Die Übergangsbestimmungen der §§ 11 und 12
(Karenzurlaubshilfe, Karenzhilfe bei Geburten vor 2002) betreffen ausgelaufene Leistungen und sind nicht modelliert.

## Lesarten
* „Würde das Arbeitslosengeld erhalten“ verweist auf das AlVG (§ 2 Abs 1 wendet es mit Ausnahmen an). Arbeitslos,
  arbeitsfähig und arbeitswillig sind Tatsachen, Anwartschaft und Bezugsdauer werden als Wertungen übernommen.
* § 3: Vor dem Tag, an dem der AlVG-Anspruch erworben wird, gilt § 1; am Tag selbst `offen`, danach nicht mehr.
* Ohne Antrag gewährt der Text nichts („auf Antrag“); eine Antragsfrist nennt er nicht, § 2 Abs 1 wendet aber
  Vorschriften des AlVG an (Geltendmachung), die hier nicht geprüft sind. Das Ergebnis heißt `antragNoetig`.

## Rechtsprechung
Trefferliste (Abruf 28. Dezember 2026): VwGH „Überbrückungshilfe“ 121 Treffer. Nicht im Volltext gelesen; ein
Rechtssatz wird nicht zitiert.

## Befunde
* `nach_alvg_nichts`: Nach dem Erwerb eines AlVG-Anspruchs gibt es keine Überbrückungshilfe (§ 3), auch mit Antrag.
* `zurechnung_nicht_kleiner`: Die Zurechnung des § 2 Abs 2 verkürzt die Zeit nie.
* `sonst_nicht_geregelt`: Für Dienstgeber, die weder § 1 noch § 6 nennt, sagt das Modell „nicht geregelt“, nicht
  „nein“.

## Nicht modelliert
* Höhe und Bezugsdauer (§ 2 Abs 1 verweist auf das AlVG), Zuschläge und Zuschüsse (§ 2 Abs 3).
* Die besondere Überbrückungshilfe und der besondere Versicherungsanspruch (§ 1 Abs 3).
* § 4 (Krankenversicherung), § 5 (Familienbeihilfe), § 8 (Landesrecht, Vorschuss des Bundes), § 9, § 10.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 6, 7 ÜHG | `nach_alvg_nichts`, `zurechnung_nicht_kleiner`, `sonst_nicht_geregelt`

namespace AustrianLawLean.UeberbrG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (lt)

/-- Der frühere Dienstgeber nach § 1 und § 6. -/
inductive Dienstgeber where
  /-- Bund (§ 1). -/
  | bund
  /-- Fonds, Stiftung oder Anstalt, verwaltet von Organen des Bundes oder von ihnen bestellten Personen (§ 6 Z 1). -/
  | fondsOderAnstalt
  /-- Landeslehrer (§ 6 Z 2). -/
  | landeslehrer
  | sonst
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 1 Abs 1. Alle Felder sind Pflichtfelder. -/
structure Fakten where
  dienstgeber : Dienstgeber
  /-- Nach § 1 Abs 2 lit a oder b AlVG von der Arbeitslosenversicherungspflicht ausgenommen. -/
  ausgenommen : Bool
  /-- Tag des Ausscheidens aus dem Dienstverhältnis. -/
  ausscheiden : Datum
  /-- Anspruch auf einen laufenden Ruhe- oder Versorgungsbezug. -/
  ruhebezug : Bool
  arbeitslos : Bool
  arbeitsfaehig : Bool
  arbeitswillig : Bool
  /-- Anwartschaft, wie sie bei Versicherungspflicht bestünde (mit der Zurechnung nach § 2 Abs 2). -/
  anwartschaft : Wertung
  /-- Der Tag liegt in der Zeit, für die das gedachte Arbeitslosengeld gebührte (Bezugsdauer). -/
  inBezugsdauer : Wertung
  antrag : Bool
  /-- § 3: Tag, an dem ein Anspruch auf entsprechende Leistungen nach dem AlVG erworben wird; `none`, wenn nicht. -/
  alvgAnspruchAb : Option Datum

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | zuGewaehren
  /-- Die Voraussetzungen liegen vor, es fehlt der Antrag. -/
  | antragNoetig
  | nichtZuGewaehren
  | offen
  /-- Weder § 1 noch § 6 nennt den Dienstgeber. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 3: Wie steht die Grenze am Tag `tag`: `ja` heißt, § 1 ist noch anzuwenden.
    @key 10008193/art1p3 -/
def vorAlvg (tag : Datum) : Option Datum → Wertung
  | none => ja
  | some a => if lt tag a then ja else if tag = a then Wertung.offen else nein

/-- Überbrückungshilfe am Tag `tag` (§ 1 Abs 1 mit §§ 3 und 6). Feststehende Ausschlüsse gehen offenen Fragen vor.
    `zuGewaehren` heißt dem Grunde nach; Höhe und Dauer richten sich nach dem AlVG (§ 2 Abs 1).
    @key 10008193/art1p1/abs1
    @nicht-modelliert 10008193/art1p1/abs3: besondere Überbrückungshilfe statt Übergangsgeld (§ 39a AlVG), Anspruchsvoraussetzungen liegen im AlVG
    @nicht-modelliert 10008193/art1p2/abs1: Anwendung des AlVG (Verweis)
    @nicht-modelliert 10008193/art1p2/abs3: Zuschläge und Zuschüsse wie beim AlVG, Verweis -/
def anspruch (f : Fakten) (tag : Datum) : Ergebnis :=
  if f.dienstgeber = .sonst then .nichtGeregelt
  else if lt f.ausscheiden { jahr := 2013, monat := 1, tag := 1 } then .offen
  else if !f.ausgenommen || f.ruhebezug || !f.arbeitslos || !f.arbeitsfaehig || !f.arbeitswillig
      || lt tag f.ausscheiden then .nichtZuGewaehren
  else match Wertung.und (Wertung.und f.anwartschaft f.inBezugsdauer) (vorAlvg tag f.alvgAnspruchAb) with
    | .nein => .nichtZuGewaehren
    | .offen => .offen
    | .ja => if f.antrag then .zuGewaehren else .antragNoetig

private def d (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

/-- Beispiel: ausgeschieden am 30. Juni 2025, alles erfüllt, Antrag gestellt. -/
def beispiel : Fakten :=
  { dienstgeber := .bund, ausgenommen := true, ausscheiden := d 2025 6 30, ruhebezug := false, arbeitslos := true,
    arbeitsfaehig := true, arbeitswillig := true, anwartschaft := ja, inBezugsdauer := ja, antrag := true,
    alvgAnspruchAb := none }

example : anspruch beispiel (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch beispiel (d 2025 6 29) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with antrag := false } (d 2025 7 1) = .antragNoetig := by decide
example : anspruch { beispiel with ruhebezug := true } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with ausgenommen := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitslos := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitsfaehig := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitswillig := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with anwartschaft := .offen } (d 2025 7 1) = .offen := by decide
example : anspruch { beispiel with inBezugsdauer := nein } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with ausscheiden := d 2012 12 31 } (d 2013 2 1) = .offen := by decide
example : anspruch { beispiel with dienstgeber := .landeslehrer } (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch { beispiel with dienstgeber := .fondsOderAnstalt } (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 7 31) = .zuGewaehren := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 1) = .offen := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 2) = .nichtZuGewaehren := by decide

/-- **§ 3.** Nach dem Erwerb eines AlVG-Anspruchs gibt es keine Überbrückungshilfe, auch mit Antrag. -/
theorem nach_alvg_nichts (f : Fakten) (tag a : Datum) (h : f.alvgAnspruchAb = some a) (h1 : lt tag a = false)
    (h2 : tag ≠ a) (hg : f.dienstgeber ≠ .sonst)
    (hs : lt f.ausscheiden { jahr := 2013, monat := 1, tag := 1 } = false) :
    anspruch f tag = .nichtZuGewaehren := by
  have hu : ∀ w : Wertung, Wertung.und w nein = nein := by intro w; cases w <;> rfl
  have hv : vorAlvg tag f.alvgAnspruchAb = nein := by simp [vorAlvg, h, h1, h2]
  simp [anspruch, hg, hs, hv, hu]

/-- Schweigen des Gesetzes ist nicht „nein“: Ein anderer Dienstgeber ist nicht geregelt. -/
theorem sonst_nicht_geregelt (f : Fakten) (tag : Datum) (h : f.dienstgeber = .sonst) :
    anspruch f tag = .nichtGeregelt := by
  simp [anspruch, h]

example : anspruch { beispiel with dienstgeber := .sonst } (d 2025 7 1) = .nichtGeregelt := by decide

/-- Ergebnis für die erweiterte Überbrückungshilfe (§ 1 Abs 2). -/
inductive Erweitert where
  /-- „kann … gewährt werden“: Ermessen. -/
  | ermessen
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 2: nach Ablauf des Zeitraums der Überbrückungshilfe nach Abs 1, auf Antrag, für die Zeit, während der er
    die Notstandshilfe erhalten würde. Ein Ermessen, kein Anspruch.
    @key 10008193/art1p1/abs2 -/
def erweitert (abs1ZeitraumAbgelaufen antrag : Bool) (notstandshilfeGedacht : Wertung) : Erweitert :=
  if !abs1ZeitraumAbgelaufen || !antrag then .nicht
  else match notstandshilfeGedacht with
    | .ja => .ermessen
    | .nein => .nicht
    | .offen => .offen

example : erweitert true true ja = .ermessen := by decide
example : erweitert false true ja = .nicht := by decide
example : erweitert true false ja = .nicht := by decide
example : erweitert true true nein = .nicht := by decide
example : erweitert true true .offen = .offen := by decide

/-- § 2 Abs 2: Zeit für Anwartschaft und Bezugsdauer in Tagen: Erfüllt die letzte öffentlich-rechtliche Dienstzeit
    allein die Anwartschaft nicht, kommen die früheren versicherungspflichtigen Beschäftigungen dazu.
    `noetig` ist die nach § 14 AlVG nötige Zeit (Eingabe).
    @key 10008193/art1p2/abs2 -/
def anwartschaftsZeit (dienstTage vorherTage noetig : Nat) : Nat :=
  if noetig ≤ dienstTage then dienstTage else dienstTage + vorherTage

example : anwartschaftsZeit 364 100 364 = 364 := by decide
example : anwartschaftsZeit 363 100 364 = 463 := by decide

/-- Die Zurechnung verkürzt die Zeit nie. -/
theorem zurechnung_nicht_kleiner (a b n : Nat) : a ≤ anwartschaftsZeit a b n := by
  unfold anwartschaftsZeit; split <;> omega

/-- § 7 Satz 2: Die Fonds, Stiftungen und Anstalten nach § 6 Z 1 ersetzen dem Bund die Kosten.
    @key 10008193/art1p7 -/
def ersetztKosten (g : Dienstgeber) : Bool := decide (g = .fondsOderAnstalt)

example : ersetztKosten .fondsOderAnstalt = true := by decide
example : ersetztKosten .landeslehrer = false := by decide

end AustrianLawLean.UeberbrG.Anspruch
