import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Steiermark: Kostenhöchstsätze, Unterbringung Minderjähriger, Betreten organisierter Unterkünfte (StGVG-DVO)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer 20001338 („Stmk. Grundversorgungsgesetz-Durchführungsverordnung – StGVG-DVO“), Dokumentnummer
LST40020462 (§ 0), geltende Fassung am 31. Dezember 2026 (Textstand des RIS vom 30. Dezember 2026). Die Verordnung ist die
Durchführung des Steiermärkischen Grundversorgungsgesetzes (StGVG); dessen § 9 Abs 3 und § 2 Z 11 sind hier nur als Verweis
wiedergegeben, nicht gelesen.

Zitate (wörtlich, Auszüge; RIS-Text in `.ris-cache`):
* **§ 1 Z 4 (LST40029916):** Taschengeld pro Person und Monat, Höchstsatz 40,00 € (Tabelle der Verordnung; die Beträge sind hier nicht wörtlich zitiert).
* **§ 1a Abs 1 (LST40021007):** „Unbegleitete minderjährige Fremde unter 14 Jahren sind bei geeigneten Pflegepersonen oder in
  sozialpädagogischen Einrichtungen der Kinder- und Jugendhilfe unterzubringen.“
* **§ 3 Abs 2 (LST40036306), Auszug:** „Das Betreten von organisierten Unterkünften durch Organe des UNHCR und behördlichen Organen,
  die in Vollziehung des StGVG tätig werden, ist niemals unbefugt.“
* **§ 6 Abs 4 (LST40036308), Auszug:** „In der Fassung der Verordnung, LGBl. Nr. 64/2026 treten § 3, § 4 und die Anlage 2 mit
  1. Juli 2026 in Kraft.“

Gliederung: § 1 (Kostenhöchstsätze, Z 1 bis 11, Fassungen 2017, 2020 und 2022), § 1a (Unterbringung unbegleiteter Minderjähriger),
§ 2 (Eignung von Wohnheimen, Verweis auf Anlage 1), § 3 (Betreten organisierter Unterkünfte, Fassung 2026), § 4 (Hausordnung,
Fassung 2026, Verweis auf Anlage 2), § 5 und § 6 (Inkrafttreten und Novellen), Anlage 1 und Anlage 2 (PDF).

Stand der Beträge: Die Anmerkung nennt als letzte Änderung von § 1 die Fassung LGBl. Nr. 71/2022; § 1 Z 1 lit a und b gilt seit
1. März 2022, Z 2 lit a bis c und Z 3 lit a und b seit 1. November 2022 (§ 6 Abs 3). Das Modell gibt die Beträge deshalb nur für
Tage ab dem 1. November 2022 aus und sonst `none` (siehe `hoechstsatz`). Für die Zeit davor ist der Wortlaut der früheren Fassungen
nicht gelesen.

## Geltungsbeginn

Die Verordnung gilt seit 10. September 2016 (§ 5). § 1 hat die Fassungen 2017, 2020 und 2022; die Beträge gelten im Modell nur ab
dem 1. November 2022 (`betragStand`, `hoechstsatz`), davor `none`. § 3 und § 4 gelten seit dem 1. Juli 2026 (§ 6 Abs 4); davor
gibt `befugt` `offen`. Die Fassungen vor diesen Tagen sind nicht gelesen.

Nicht modelliert: die Einheit des Zusatzpakets (§ 1 Z 7 lit ca) ist im Text nicht ausdrücklich genannt; das Modell liest sie als
Betrag pro Person und Tag (Lesart);
§ 1 Z 10 gilt nur für die Gesamtheit der Unterrichtseinheiten (Obergrenze 200, Betrag je Einheit: nur der Betrag ist modelliert);
§ 2 (Eignung nach StGVG § 9 Abs 3 und Anlage 1, Feststellung durch die Behörde); § 4 (Hausordnung, Anlage 2, eine Pflicht zur
Meldung von Verstößen); § 1a Abs 2 Satz 2 wird nur als Wertung ‚besondere Bedürfnisse‘ geführt, nicht nach Diagnosen.
-/
-- Modultabelle: §§ 1, 1a, 3 Stmk. StGVG-DVO (Höchstsätze, Unterbringung Minderjähriger, Betreten von Unterkünften) | `organe_niemals_unbefugt`

namespace AustrianLawLean.StmkGrvGDVO.Verordnung

open Grundlagen
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Beginn des Beträge-Stands (§ 6 Abs 3 Z 2: Z 2 und 3 seit 1. November 2022; die übrigen Ziffern wurden davor zuletzt geändert). -/
def betragStand : Datum := ⟨2022, 11, 1⟩

/-- Die Leistungen, deren Höchstsätze § 1 festlegt (Z 1 bis 11, mit den Buchstaben als eigene Fälle). -/
inductive Leistung where
  /-- Z 1 lit a: organisierte Unterkunft pro Person und Tag mit Verpflegung. -/
  | unterbringungMitVerpflegung
  /-- Z 1 lit b: organisierte Unterkunft pro Person und Tag ohne Verpflegung. -/
  | unterbringungOhneVerpflegung
  /-- Z 2 lit a: Verpflegung bei individueller Unterbringung, Erwachsene, pro Monat. -/
  | verpflegungErwachsene
  /-- Z 2 lit b: Verpflegung bei individueller Unterbringung, Minderjährige, pro Monat. -/
  | verpflegungMinderjaehrige
  /-- Z 2 lit c: Verpflegung bei individueller Unterbringung, unbegleitete Minderjährige, pro Monat. -/
  | verpflegungUnbegleitete
  /-- Z 3 lit a: Miete bei individueller Unterbringung, eine Einzelperson, pro Monat. -/
  | mieteEinzelperson
  /-- Z 3 lit b: Miete bei individueller Unterbringung, Familien ab zwei Personen, gesamt, pro Monat. -/
  | mieteFamilie
  /-- Z 4: Taschengeld pro Person und Monat. -/
  | taschengeld
  /-- Z 5: Überbrückungshilfe bei Rückkehr, einmalig pro Person. -/
  | ueberbrueckung
  /-- Z 6: Sonderunterbringung für pflegebedürftige Personen pro Person und Monat. -/
  | sonderunterbringung
  /-- Z 7 lit a: unbegleitete Minderjährige, betreutes Wohnen (1:20) oder sonstige organisierte Unterkunft, pro Person und Tag. -/
  | minderjaehrigBetreutesWohnen
  /-- Z 7 lit b: unbegleitete Minderjährige, Wohnheim (1:15), pro Person und Tag. -/
  | minderjaehrigWohnheim
  /-- Z 7 lit c: unbegleitete Minderjährige, Wohngruppe (1:10), pro Person und Tag. -/
  | minderjaehrigWohngruppe
  /-- Z 7 lit d: unbegleitete Minderjährige, Wohngruppe mit mobiler Betreuung (1:5), pro Person und Tag. -/
  | minderjaehrigMobil
  /-- Z 7 lit ca „Zusatzpaket Sonderbetreuung“ (18,00 €); Lesart: der Betrag gilt pro Person und Tag wie die Z 7. -/
  | zusatzpaketSonderbetreuung
  /-- Z 8: Schulbedarf pro Kind und Jahr. -/
  | schulbedarf
  /-- Z 9: Freizeitaktivitäten in organisierten Quartieren pro Person und Monat. -/
  | freizeit
  /-- Z 10: Deutschkurse für unbegleitete Minderjährige, pro Unterrichtseinheit (höchstens 200 Einheiten). -/
  | deutschkurs
  /-- Z 11: notwendige Bekleidungshilfe pro Person und Jahr. -/
  | bekleidung
  deriving DecidableEq

/-- Der Höchstsatz in Cent nach § 1 (Fassung LGBl. Nr. 71/2022). -/
def betrag : Leistung → Nat
  | .unterbringungMitVerpflegung => 2500
  | .unterbringungOhneVerpflegung => 1600
  | .verpflegungErwachsene => 26000
  | .verpflegungMinderjaehrige => 14500
  | .verpflegungUnbegleitete => 26000
  | .mieteEinzelperson => 16500
  | .mieteFamilie => 33000
  | .taschengeld => 4000
  | .ueberbrueckung => 37000
  | .sonderunterbringung => 248000
  | .minderjaehrigBetreutesWohnen => 3900
  | .minderjaehrigWohnheim => 6200
  | .minderjaehrigWohngruppe => 9500
  | .minderjaehrigMobil => 7700
  | .zusatzpaketSonderbetreuung => 1800
  | .schulbedarf => 20000
  | .freizeit => 1000
  | .deutschkurs => 363
  | .bekleidung => 15000

/-- Der Höchstsatz am Tag `t`: `none` vor dem 1. November 2022 (dann ist der Wortlaut der früheren Fassungen nicht gelesen),
    sonst der Betrag in Cent. -/
def hoechstsatz (t : Datum) (l : Leistung) : Option Nat :=
  if Datum.lt t betragStand then none else some (betrag l)

/-- § 1a Abs 1 und 2: Unterbringung unbegleiteter Minderjähriger nach dem Alter. -/
inductive Unterbringung where
  /-- Pflegepersonen oder sozialpädagogische Einrichtungen der Kinder- und Jugendhilfe (§ 1a Abs 1). -/
  | pflegeOderSozialpaed
  /-- betreutes Wohnen (§ 1a Abs 2). -/
  | betreutesWohnen
  /-- sonstige geeignete organisierte Unterkunft (§ 1a Abs 2). -/
  | sonstigeUnterkunft
  /-- Wohnheim (§ 1a Abs 2). -/
  | wohnheim
  /-- Wohngruppe (§ 1a Abs 2). -/
  | wohngruppe
  /-- andere, für die besonderen Bedürfnisse geeignete Einrichtung (§ 1a Abs 2 zweiter Satz). -/
  | andereEinrichtung
  deriving DecidableEq

/-- Die Unterbringungsformen des § 1a Abs 2 erster Satz. -/
def regulaer : Unterbringung → Bool
  | .betreutesWohnen => true
  | .sonstigeUnterkunft => true
  | .wohnheim => true
  | .wohngruppe => true
  | _ => false

/-- § 1a: Ist die Unterbringung nach dem Alter und den besonderen Bedürfnissen zulässig? Nur für unbegleitete
    Minderjährige (`unbegleitet`, Tatsache); sonst `offen`, weil § 1a dann nicht gilt.
    `unter14`: Tatsache (Alter unter 14 Jahren am maßgeblichen Tag), `besonders`: Wertung (schwere Beeinträchtigung,
    akute Abhängigkeit, selbst- oder fremdgefährdendes Verhalten, schwere StGB-Vergehen). Bei `besonders = ja` ist eine
    Pflegeperson oder sozialpädagogische Einrichtung nur dann eine „andere“ Einrichtung, wenn sie geeignet ist: `offen`. 
    Unter 14 Jahren ist für eine andere Einrichtung bei (möglichen) besonderen Bedürfnissen `offen`: § 1a Abs 2 Satz 2 nennt
    selbst kein Alter. -/
def unterbringungPasst (unbegleitet unter14 : Bool) (besonders : Wertung) (art : Unterbringung) : Wertung :=
  if !unbegleitet then offen
  else if unter14 then
    (if art = .pflegeOderSozialpaed then ja
     else if art = .andereEinrichtung && besonders != nein then offen
     else nein)
  else
    match besonders with
    | ja => if art = .andereEinrichtung then ja else if art = .pflegeOderSozialpaed then offen else nein
    | nein => if regulaer art then ja else nein
    | offen => offen

/-- Das Alter unter 14 Jahren am Tag `stichtag` (§ 1a Abs 1, Alter in Vollendung, Lebensalter nach `Datum.lebensalter`). -/
def unter14 (geburt stichtag : Datum) : Bool := Datum.lebensalter geburt stichtag < 14

/-- § 3 Abs 3: der Zweck, aus dem jemand eine organisierte Unterkunft betritt. -/
inductive Zweck where
  /-- Z 1: als Arbeitsstelle. -/
  | arbeitsstelle
  /-- Z 2: als Organ oder Vertreter einer Organisation zur Erfüllung von beauftragten Betreuungsleistungen. -/
  | betreuungsorgan
  /-- Z 3: als ausgewiesener berufsmäßiger Parteienvertreter. -/
  | parteienvertreter
  /-- Z 4: als Bevollmächtigter eines betreuten Leistungsberechtigten. -/
  | bevollmaechtigter
  /-- Z 5: als Familienangehöriger. `glaubhaft`: die Angehörigkeit ist vor dem Betreten glaubhaft gemacht. Ob der Besuch nur
      vorgeschoben ist, bleibt offen. -/
  | familienangehoeriger (glaubhaft : Bool)
  /-- Z 6: auf Grund einer ausdrücklichen Erlaubnis der Leitung der Unterkunft. -/
  | erlaubnis
  /-- Ein anderer Grund: die Aufzählung des Abs 3 ist mit „insbesondere“ nicht abschließend. -/
  | sonstig
  /-- Betreten durch Organe des UNHCR oder behördliche Organe in Vollziehung des StGVG (§ 3 Abs 2 letzter Satz). -/
  | behoerdeOderUnhcr
  deriving DecidableEq

/-- § 3 Abs 2 und 3: Ist das Betreten und der Aufenthalt befugt? `eingang`: die Tatsache, dass die Unterkunft durch einen dafür
    vorgesehenen Eingang betreten wird. `weggewiesen`: gegen die Person als Familienangehörigen wurde eine Wegweisung
    ausgesprochen (Z 5 letzter Satz: „darf dieser die organisierte Unterkunft nicht mehr betreten“); Lesart: Das gilt dann auch
    bei einem anderen Zweck. Gilt seit 1. Juli 2026 (§ 6 Abs 4); davor `offen`, weil die frühere Fassung nicht gelesen ist. -/
def befugt (t : Datum) (eingang weggewiesen : Bool) (z : Zweck) : Wertung :=
  if Datum.lt t ⟨2026, 7, 1⟩ then offen
  else if z = .behoerdeOderUnhcr then ja
  else if !eingang || weggewiesen then nein
  else match z with
    | .sonstig => offen
    | .familienangehoeriger glaubhaft => if !glaubhaft then nein else offen
    | _ => ja

/-! Sätze und Beispiele -/

/-- Das Betreten durch Organe des UNHCR und behördliche Organe ist nach § 3 Abs 2 letzter Satz niemals unbefugt; Lesart: auch
    ohne den vorgesehenen Eingang (ab 1. Juli 2026). Der Satz nennt nur das Betreten; `befugt` fasst Betreten und Aufenthalt
    zusammen, für den Aufenthalt ist das eine Lesart. -/
theorem organe_niemals_unbefugt (t : Datum) (eingang weggewiesen : Bool) (h : Datum.lt t ⟨2026, 7, 1⟩ = false) :
    befugt t eingang weggewiesen .behoerdeOderUnhcr = ja := by
  unfold befugt
  simp [h]

/-- Beispiel: Ein Arbeiter ohne den vorgesehenen Eingang ist unbefugt, ein Organ ohne Eingang nicht. -/
example : befugt ⟨2026, 12, 31⟩ false false .arbeitsstelle = nein := by decide

example : befugt ⟨2026, 12, 31⟩ false false .behoerdeOderUnhcr = ja := by decide

/-- Beispiel: die Aufzählung ist nicht abschließend; ein sonstiger Grund bleibt offen. -/
example : befugt ⟨2026, 12, 31⟩ true false .sonstig = offen := by decide

/-- Beispiel: vor dem 1. Juli 2026 ist die Fassung von § 3 nicht gelesen. -/
example : befugt ⟨2026, 6, 30⟩ true false .arbeitsstelle = offen := by decide

/-- Beispiel: Die Familie ist nach dem Tarif gesamt, nicht je Person: der Familienbetrag ist das Doppelte einer Einzelperson. -/
example : betrag .mieteFamilie = 2 * betrag .mieteEinzelperson := by decide

/-- Beispiel: Taschengeld 40 Euro im Monat ab dem 1. November 2022. -/
example : hoechstsatz ⟨2026, 12, 31⟩ .taschengeld = some 4000 := by decide

/-- Beispiel: am 31. Oktober 2022 ist der Stand nicht gelesen. -/
example : hoechstsatz ⟨2022, 10, 31⟩ .taschengeld = none := by decide

/-- Beispiel (Grenze unter 14): Geburt am 15. Juni 2010, am 14. Juni 2024 ist das Kind 13 Jahre alt. -/
example : unter14 ⟨2010, 6, 15⟩ ⟨2024, 6, 14⟩ = true := by decide

/-- Beispiel (Grenze 14): am 15. Juni 2024 ist es 14 und nicht mehr unter 14 Jahren. -/
example : unter14 ⟨2010, 6, 15⟩ ⟨2024, 6, 15⟩ = false := by decide

/-- Beispiel: Ein Kind unter 14 Jahren in einem Wohnheim ist nicht zulässig; bei einer Pflegeperson schon. -/
example : unterbringungPasst true true nein .wohnheim = nein ∧ unterbringungPasst true true nein .pflegeOderSozialpaed = ja :=
  ⟨by decide, by decide⟩

/-- Beispiel: Ab 14 Jahren ist eine Pflegeperson nach dem Text nicht genannt. -/
example : unterbringungPasst true false nein .pflegeOderSozialpaed = nein := by decide

/-- Beispiel: Ein Erwachsener ist kein unbegleiteter Minderjähriger; § 1a gibt dafür keinen Befund (`offen`). -/
example : unterbringungPasst false false nein .wohnheim = offen := by decide

/-- Beispiel: 16 Jahre, akute Sucht: eine sozialpädagogische Einrichtung ist nur bei Eignung zulässig (`offen`). -/
example : unterbringungPasst true false ja .pflegeOderSozialpaed = offen := by decide

end AustrianLawLean.StmkGrvGDVO.Verordnung
