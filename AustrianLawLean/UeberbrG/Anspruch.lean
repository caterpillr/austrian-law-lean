import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Ruhen
import AustrianLawLean.ARG.Feiertage

/-!
# Überbrückungshilfe für ehemalige Bundesbedienstete (§§ 1, 2, 3, 6, 7 ÜHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Überbrückungshilfengesetz (ÜHG), Gesetzesnummer `10008193`, Stand 28. Dezember 2026, CC BY 4.0:
§ 1 (`NOR40160154`, ab 1. Jänner 2013), § 2 (`NOR40120392`, ab 1. Juli 2010), § 3 (`NOR40022420`, ab 1. Jänner 2002),
§ 6 (`NOR12113814`, ab 1. Juli 1997), § 7 (`NOR40120393`, ab 1. Juli 2010), § 13 (`NOR40160155`). Stammfassung BGBl. Nr. 174/1963.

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
* „das Arbeitslosengeld erhalten würde“ verweist auf das AlVG (§ 2 Abs 1 wendet es mit Ausnahmen an). Arbeitslos,
  arbeitsfähig und arbeitswillig sind Tatsachen; Anwartschaft, Bezugsdauer, die Verfügbarkeit (§ 7 Abs 2 und 3 AlVG),
  der Ausschluss bei Altersleistungen (§ 22 AlVG) sowie Sperre und Ruhen (§§ 9 bis 11, 16 AlVG) werden als Wertungen
  übernommen.
* § 3: Vor dem Tag, an dem der AlVG-Anspruch erworben wird, gilt § 1; am Tag selbst `offen`, danach nicht mehr.
* Ohne Antrag gewährt der Text nichts („auf Antrag“); eine Antragsfrist nennt § 1 nicht. § 2 Abs 1 wendet aber das
  AlVG an, soweit das ÜHG nichts anderes bestimmt, und § 17 AlVG ist nicht ausgenommen: Die Hilfe gebührt frühestens ab
  Antragstellung (§ 17 Abs 1 AlVG), rückwirkend nur in den Fällen des § 17 Abs 2
  (gerechnet mit `AlVG.Ruhen.gebuehrtRueckwirkend` und dem Feiertagskalender des ARG). Nach Abs 3 kann die
  Landesgeschäftsstelle bei einem Fehler der Behörde zu einem früheren Beginn ermächtigen (Ermessen): `offen`.
* Welcher Tag als Antragstag gilt (Geltendmachung, § 46 AlVG), ist Eingabe.

## Rechtsprechung
Abfragen (29. Dezember 2026, Rechtssätze): „ÜHG §1“ beim VwGH und bei der Justiz je 0 Treffer. Die Suche nach dem Wort
‚Überbrückungshilfe‘ (VwGH, 121 Treffer) ist nicht im Volltext gelesen.

## Befunde
* `nach_alvg_nichts`: Nach dem Erwerb eines AlVG-Anspruchs ist bei den in §§ 1 und 6 genannten Dienstgebern keine
  Überbrückungshilfe nach § 1 Abs 1 zu gewähren (§ 3), auch mit Antrag.
* `zurechnung_nicht_kleiner`: Die Zurechnung des § 2 Abs 2 verkürzt die Zeit nie.
* `sonst_nicht_geregelt`: Für Dienstgeber, die weder § 1 noch § 6 nennt, sagt das Modell ‚nicht geregelt‘, nicht
  ‚nein‘.

## Nicht modelliert
* Die Regeln des AlVG über die Geltendmachung (§ 46 AlVG), die § 2 Abs 1 anwendet; der Antragstag ist Eingabe.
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

/-- Ein Fall der Hinderung nach § 17 Abs 2 AlVG: Grund, Beginn der Arbeitslosigkeit und (bei Z 2 und Z 3) der letzte
    Tag der Hinderung. -/
structure Hinderungsfall where
  grund : AustrianLawLean.AlVG.Ruhen.Hinderung
  beginn : Datum
  ende : Datum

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
  /-- § 7 Abs 2 und 3 AlVG (§ 2 Abs 1): kann und darf eine Beschäftigung aufnehmen (bereit zu einer zumutbaren
      versicherungspflichtigen Beschäftigung, berechtigter Aufenthalt). -/
  kannUndDarfAufnehmen : Wertung
  /-- § 22 AlVG (§ 2 Abs 1): bezieht eine Alterspension, ein Sonderruhegeld, einen Ruhegenuss oder eine vergleichbare
      ausländische Leistung oder erfüllt die Voraussetzungen einer Alterspension, ohne dass die Ausnahme zur
      Korridorpension (Abs 1 Satz 2) greift. Diese Ausnahme steht in der Fassung bis 31. Dezember 2026; die für 2027
      kundgemachte Fassung des § 22 Abs 1 (`NOR40280221`) enthält sie nicht mehr. Für Tage ab dem 1. Jänner 2027 ist die
      Wertung nach der neuen Fassung zu treffen. -/
  altersleistung : Wertung
  /-- Anwartschaft, wie sie bei Versicherungspflicht bestünde (mit der Zurechnung nach § 2 Abs 2). -/
  anwartschaft : Wertung
  /-- Der Tag liegt in der Zeit, für die das gedachte Arbeitslosengeld gebührte (Bezugsdauer). -/
  inBezugsdauer : Wertung
  /-- Am Tag gesperrt oder ruhend nach den §§ 9 bis 11 und 16 AlVG (§ 2 Abs 1), etwa nach Selbstkündigung. -/
  gesperrtOderRuhend : Wertung
  /-- Tag der Antragstellung (§ 17 Abs 1 AlVG mit § 46 AlVG); `none`, wenn noch kein Antrag gestellt ist. -/
  antragstag : Option Datum
  /-- § 17 Abs 2 AlVG: Grund, aus dem die rechtzeitige Antragstellung nicht möglich war; `none`, wenn keiner. -/
  hinderung : Option Hinderungsfall
  /-- § 17 Abs 3 AlVG: Die verspätete Antragstellung beruht auf einem Fehler der Behörde, der Amtshaftungsfolgen
      auslösen kann. -/
  behoerdenfehler : Wertung
  /-- § 3: Tag, an dem ein Anspruch auf entsprechende Leistungen nach dem AlVG erworben wird; `none`, wenn nicht. -/
  alvgAnspruchAb : Option Datum

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | zuGewaehren
  /-- Die Voraussetzungen liegen vor, es fehlt der Antrag. -/
  | antragNoetig
  /-- Der Tag liegt vor der Antragstellung und wird weder nach § 17 Abs 2 AlVG erfasst noch kommt eine Ermächtigung
      nach Abs 3 in Betracht (§ 17 Abs 1 AlVG). -/
  | vorAntrag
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

/-- Geltungsbeginn der geltenden Fassung des § 1 Abs 1 (§ 13 ÜHG).
    @key 10008193/art3p13 -/
def geltungsbeginn2013 : Datum := { jahr := 2013, monat := 1, tag := 1 }

/-- Ergebnis, wenn alle übrigen Voraussetzungen vorliegen: nach dem Antrag (§ 17 Abs 1 AlVG), rückwirkend nach
    § 17 Abs 2, sonst bei möglichem Behördenfehler (Abs 3, Ermessen) `offen`. -/
def abAntrag (f : Fakten) (a tag : Datum) : Ergebnis :=
  if Datum.le a tag then .zuGewaehren
  else if f.hinderung.any (fun h =>
      AustrianLawLean.AlVG.Ruhen.gebuehrtRueckwirkend AustrianLawLean.ARG.Feiertage.istFeiertag true false h.grund
        h.beginn h.ende a tag) then .zuGewaehren
  else if f.behoerdenfehler = nein then .vorAntrag else .offen

/-- Überbrückungshilfe am Tag `tag` (§ 1 Abs 1 mit §§ 3 und 6). Feststehende Ausschlüsse gehen offenen Fragen vor.
    `zuGewaehren` heißt dem Grunde nach; Höhe und Dauer richten sich nach dem AlVG (§ 2 Abs 1).
    @key 10008193/art1p1/abs1
    @key 10008193/art1p6
    @nicht-modelliert 10008193/art1p1/abs3: besondere Überbrückungshilfe statt Übergangsgeld (§ 39a AlVG), Anspruchsvoraussetzungen liegen im AlVG
    @nicht-modelliert 10008193/art1p2/abs1: Anwendung des AlVG (Verweis)
    @nicht-modelliert 10008193/art1p2/abs3: Zuschläge und Zuschüsse wie beim AlVG, Verweis -/
def anspruch (f : Fakten) (tag : Datum) : Ergebnis :=
  if f.dienstgeber = .sonst then .nichtGeregelt
  else if lt tag f.ausscheiden || vorAlvg tag f.alvgAnspruchAb = nein then .nichtZuGewaehren
  else if lt f.ausscheiden geltungsbeginn2013 then .offen
  else if !f.ausgenommen || f.ruhebezug || !f.arbeitslos || !f.arbeitsfaehig || !f.arbeitswillig then
    .nichtZuGewaehren
  else match Wertung.und
      (Wertung.und (Wertung.und (Wertung.und f.anwartschaft f.inBezugsdauer) (Wertung.nicht f.gesperrtOderRuhend))
        (Wertung.und f.kannUndDarfAufnehmen (Wertung.nicht f.altersleistung)))
      (vorAlvg tag f.alvgAnspruchAb) with
    | .nein => .nichtZuGewaehren
    | .offen =>
        if f.antragstag.any (fun a => decide (abAntrag f a tag = .vorAntrag)) then .vorAntrag else .offen
    | .ja => match f.antragstag with
      | none => .antragNoetig
      | some a => abAntrag f a tag

private def d (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

/-- Beispiel: ausgeschieden am 30. Juni 2025, alles erfüllt, Antrag gestellt. -/
def beispiel : Fakten :=
  { dienstgeber := .bund, ausgenommen := true, ausscheiden := d 2025 6 30, ruhebezug := false, arbeitslos := true,
    arbeitsfaehig := true, arbeitswillig := true, kannUndDarfAufnehmen := ja, altersleistung := nein, anwartschaft := ja, inBezugsdauer := ja,
    antragstag := some (d 2025 7 1), hinderung := none, behoerdenfehler := nein,
    gesperrtOderRuhend := nein, alvgAnspruchAb := none }

example : anspruch beispiel (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch beispiel (d 2025 6 29) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with antragstag := none } (d 2025 7 1) = .antragNoetig := by decide
/- § 17 Abs 1 AlVG: Antrag erst am 1. September: Juli und August sind verloren. -/
example : anspruch { beispiel with antragstag := some (d 2025 9 1) } (d 2025 7 1) = .vorAntrag := by decide
example : anspruch { beispiel with antragstag := some (d 2025 9 1) } (d 2025 9 1) = .zuGewaehren := by decide
example : anspruch { beispiel with antragstag := some (d 2025 9 1), anwartschaft := .offen } (d 2025 7 1)
    = .vorAntrag := by decide
/- § 17 Abs 2 Z 1: Ende am Freitag, 28. November 2025, Arbeitslosigkeit ab Samstag, Antrag am Montag. -/
example : anspruch
    { beispiel with
      ausscheiden := d 2025 11 28, antragstag := some (d 2025 12 1),
      hinderung := some ⟨.wochenendeFeiertag, d 2025 11 29, d 2025 11 29⟩ }
    (d 2025 11 29) = .zuGewaehren := by decide
example : anspruch
    { beispiel with
      ausscheiden := d 2025 11 28, antragstag := some (d 2025 12 2),
      hinderung := some ⟨.wochenendeFeiertag, d 2025 11 29, d 2025 11 29⟩ }
    (d 2025 11 29) = .vorAntrag := by decide
/- § 17 Abs 3: Behördenfehler, Ermessen. -/
example : anspruch { beispiel with antragstag := some (d 2025 9 1), behoerdenfehler := ja } (d 2025 7 1)
    = .offen := by decide
example : anspruch { beispiel with ruhebezug := true } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with ausgenommen := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitslos := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitsfaehig := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with arbeitswillig := false } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with anwartschaft := .offen } (d 2025 7 1) = .offen := by decide
example : anspruch { beispiel with altersleistung := ja } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with altersleistung := .offen } (d 2025 7 1) = .offen := by decide
example : anspruch { beispiel with kannUndDarfAufnehmen := nein } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with kannUndDarfAufnehmen := .offen } (d 2025 7 1) = .offen := by decide
example : anspruch { beispiel with inBezugsdauer := nein } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with gesperrtOderRuhend := ja } (d 2025 7 1) = .nichtZuGewaehren := by decide
example : anspruch { beispiel with gesperrtOderRuhend := .offen } (d 2025 7 1) = .offen := by decide
example : anspruch { beispiel with ausscheiden := d 2012 12 31, alvgAnspruchAb := some (d 2013 3 1) } (d 2013 6 1)
    = .nichtZuGewaehren := by decide
example : anspruch { beispiel with ausscheiden := d 2012 12 31 } (d 2013 2 1) = .offen := by decide
example : anspruch { beispiel with dienstgeber := .landeslehrer } (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch { beispiel with dienstgeber := .fondsOderAnstalt } (d 2025 7 1) = .zuGewaehren := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 7 31) = .zuGewaehren := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 1) = .offen := by decide
example : anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 2) = .nichtZuGewaehren := by decide

/-- **§ 3.** Nach dem Erwerb eines AlVG-Anspruchs ist nach § 1 Abs 1 nichts zu gewähren, auch mit Antrag. -/
theorem nach_alvg_nichts (f : Fakten) (tag a : Datum) (h : f.alvgAnspruchAb = some a) (h1 : lt tag a = false)
    (h2 : tag ≠ a) (hg : f.dienstgeber ≠ .sonst) : anspruch f tag = .nichtZuGewaehren := by
  have hv : vorAlvg tag f.alvgAnspruchAb = nein := by simp [vorAlvg, h, h1, h2]
  simp [anspruch, hg, hv]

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
    die Notstandshilfe erhalten würde. Ein Ermessen, kein Anspruch. `vorAlvgAnspruch` ist die Grenze des § 3, die für
    ganz § 1 gilt (`vorAlvg`).
    @key 10008193/art1p1/abs2 -/
def erweitert (abs1ZeitraumAbgelaufen antrag : Bool) (notstandshilfeGedacht vorAlvgAnspruch : Wertung) : Erweitert :=
  if !abs1ZeitraumAbgelaufen || !antrag then .nicht
  else match Wertung.und notstandshilfeGedacht vorAlvgAnspruch with
    | .ja => .ermessen
    | .nein => .nicht
    | .offen => .offen

example : erweitert true true ja ja = .ermessen := by decide
example : erweitert false true ja ja = .nicht := by decide
example : erweitert true false ja ja = .nicht := by decide
example : erweitert true true nein ja = .nicht := by decide
example : erweitert true true .offen ja = .offen := by decide
example : erweitert true true ja nein = .nicht := by decide

/-- § 2 Abs 2: Zeit für Anwartschaft und Bezugsdauer in Tagen: Erfüllt die letzte öffentlich-rechtliche Dienstzeit
    allein die Anwartschaft nicht, kommen die früheren versicherungspflichtigen Beschäftigungen dazu.
    `noetig` ist die nach § 14 AlVG nötige Zeit (Eingabe). Gezählt wird nur, was in die Rahmenfrist des § 14 AlVG
    fällt; `dienstTage` und `vorherTage` sind schon so beschränkt (Eingaben).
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
