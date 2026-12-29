import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Leistungshoehe

/-!
# Sonderunterstützung: Ruhen, Anrechnung, Sonderzahlung, Beiträge (§§ 2, 5, 7, 10, 13, 18 SUG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Sonderunterstützungsgesetz (SUG), Gesetzesnummer `10008279`, Stand 28. Dezember 2026, CC BY 4.0:
§ 2 (`NOR40009822`, ab 1. Jänner 2001), § 5 (`NOR40124850`, ab 1. Jänner 2011), § 7 (`NOR40210887`, ab 1. Jänner
2020), § 10 (`NOR40210890`), § 13 (`NOR40108836`, ab 1. August 2009), § 18 (`NOR40210893`);
Allgemeines Sozialversicherungsgesetz (Gesetzesnummer `10008147`), § 105 (`NOR40270808`).

Zitate:
* § 2: „Weiters ruht die Sonderunterstützung während des Zeitraumes, für den Kündigungsentschädigung oder eine
  Ersatzleistung für Urlaubsentgelt (Urlaubsabfindung, Urlaubsentschädigung) gebührt.“
* § 5 Abs 3: „Jedes Einkommen des Arbeitslosen ist auf die Sonderunterstützung anzurechnen“, ausgenommen die
  Einkommen nach § 292 Abs 4 ASVG, die Geldleistungen der Unfallversicherung und Witwen(witwer)pensionen; „Einkommen,
  die bereits bei der Festsetzung der Sonderunterstützung gemäß Abs. 2 berücksichtigt wurden, sind nicht anzurechnen.“
* § 13: „Bei der Anrechnung von Einkommen aus einer vorübergehenden Beschäftigung sind Sonderzahlungen von der
  Anrechnung ausgenommen.“ Nach Satz 1 gilt auch § 21a AlVG (Anrechnung nach Abzug der Geringfügigkeitsgrenze zu
  90 vH, siehe `AlVG/Leistungshoehe`).
* § 105 Abs 3a ASVG (nach § 5 Abs 4 Satz 2 „entsprechend anzuwenden“): „dabei verringert sich die Höhe der
  Sonderzahlung je Kalendermonat ohne Pensionsbezug um ein Sechstel.“
* § 5 Abs 4: „Zu den Sonderunterstützungen für die Monate April und Oktober gebührt je eine Sonderzahlung in der Höhe
  der für diese Monate ausgezahlten Sonderunterstützung.“
* § 7 Abs 1 Z 2: „der Beitrag zur Krankenversicherung 7,45 vH beträgt“; § 7 Abs 4: „in den Jahren 2005 bis 2007
  7,5 vH und ab dem Jahr 2008 7,65 vH.“
* § 10 Abs 2: „ohne hiefür einen triftigen Grund glaubhaft zu machen, gebührt ab dem Tag der versäumten
  Kontrollmeldung bis zur Geltendmachung des Fortbezuges keine Sonderunterstützung.“
* § 18 Abs 3: „ein Beitrag in der Höhe von 6 vH zur teilweisen Abgeltung der Berücksichtigung in der
  Pensionsversicherung einzubehalten.“; § 18 Abs 4: „einen Beitrag in der Höhe von 12,55 vH der ausbezahlten
  Sonderunterstützung“.

## Geltungsbeginn
§ 7 Abs 4 hat mehrere Fassungen (Art. V Abs 18, 20, 26). Die Sätze 7,5 vH (2005 bis 2007) und 7,65 vH (ab 2008)
stehen in der geltenden Fassung; vor 2005 rechnet das Modell nicht. Zur Fassung ab 2013 sagt die Beachte zu § 7: ‚Abs. 4 tritt mit dem durch
Verordnung des Bundesministers für Gesundheit gemäß § 675 Abs. 3 ASVG festgestellten Zeitpunkt außer Kraft‘ (vgl. Art. V
Abs 26). Diese Verordnung ist nicht gelesen: Der Stand ist eine Eingabe, und unbekannt heißt `none`. § 18 Abs 3 und 4
in den geltenden Sätzen ab 1. Jänner 2011 (Art. V Abs 24); für frühere Zeiten nicht modelliert.

## Rechtsprechung
Abfrage (29. Dezember 2026, Rechtssätze): OGH „SUG §5“ 3 Treffer. RS0109688 (10ObS75/98x): § 292 ASVG ist bei der
Ermittlung des Ausmaßes analog anzuwenden, die nach dem Ausgleichszulagenrecht anzurechnenden Einkünfte sind auch hier
anzurechnen. RS0072837 (10ObS12/88): § 292 Abs 8 ASVG (bzw. die Parallelbestimmungen des GSVG und BSVG) ist beim
anzurechnenden Einkommen immer anzuwenden. RS0050739 betrifft die Rückforderung (§ 25 AlVG), nichts Modelliertes. Zu den
übrigen hier gerechneten Bestimmungen ist keine Entscheidung gelesen.

## Befunde
* `jahresbetrag`: Bei durchgehendem Bezug und gleichbleibender Leistung ergeben sich im Jahr vierzehn Monatsbeträge
  (§ 5 Abs 4).
* Erste Sonderzahlung bei lückenhaftem Bezug: Der Wortlaut des § 5 Abs 4 Satz 1 und § 105 Abs 3a ASVG gehen
  auseinander; das Modell gibt beide (`Sonderzahlung.offen`).
* `kv_ausser_kraft`: Tritt § 7 Abs 4 außer Kraft, gilt wieder der Satz des Abs 1 Z 2 (7,45 vH) (Lesart: der Text des
  Abs 1 Z 2 wird durch Abs 4 nur verdrängt).

## Nicht modelliert
* Die Höhe (§ 5 Abs 1 und 2) nach fiktiven Pensionen; die Anpassung (§ 5 Abs 5, § 108h ASVG); § 5 Abs 6
  (Familienbeihilfe).
* Ruhen bei Haft und Auslandsaufenthalt (§ 2 Satz 1 mit § 89 ASVG).
* § 7 Abs 1 Z 1, Z 3, Z 4 und Abs 2 (Kassenzuständigkeit, Beitragsgrundlage, vorläufige Versicherung); § 7 Abs 3
  (Einbehalt des Versicherten-Beitrags): der Satz richtet sich nach dem ASVG und ist Eingabe.
* § 73 GSVG und § 69 BSVG (in § 5 Abs 4 neben § 105 ASVG genannt), nicht gelesen.
* § 10 Abs 1 und 3 (Vorschreibung der Meldung, Sperre nach § 10 AlVG).
* § 18 Abs 1 und 2 (Versicherungs- und Ersatzzeiten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 7, 10, 13, 18 SUG | `jahresbetrag`, `kv_ausser_kraft`, `abzuege_hoechstens_brutto`

namespace AustrianLawLean.SUG.Leistung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (lt)

/-- § 2: Ruht die Leistung für einen Zeitraum? `ruhenAsvg` steht für Haft und Auslandsaufenthalt nach § 89 ASVG, den das
    Modell nicht prüft, sondern als Wertung übernimmt.
    @key 10008279/p2 -/
def ruht (kuendigungsentschaedigung urlaubsersatzleistung : Bool) (ruhenAsvg : Wertung) : Wertung :=
  if kuendigungsentschaedigung || urlaubsersatzleistung then ja else ruhenAsvg

example : ruht false true offen = ja := by decide
example : ruht true false nein = ja := by decide
example : ruht false false nein = nein := by decide
example : ruht false false offen = offen := by decide

/-- Art eines Einkommens nach § 5 Abs 3 und § 13. -/
inductive Einkommen where
  | nach292Abs4Asvg
  | unfallversicherung
  | witwenpension
  | sonderzahlungAusVoruebergehenderBeschaeftigung
  | sonstiges
  deriving DecidableEq, Repr

/-- Anzurechnender Betrag eines Kalendermonats in Cent. `beiFestsetzung`: schon bei der Festsetzung nach Abs 2
    berücksichtigt. Ein nach § 292 Abs 8 ASVG pauschal anzusetzendes Einkommen aus einem übergebenen land- und
    forstwirtschaftlichen Betrieb (RS0072837) muss in `cent` schon enthalten sein. Einkommen aus vorübergehender
    Erwerbstätigkeit: `anrechnungVoruebergehend`.
    @key 10008279/p5/abs3
    @nicht-modelliert 10008279/p5/abs1: Höhe nach fiktiver Pension, Versicherungsverlauf keine Eingabe
    @nicht-modelliert 10008279/p5/abs2: Ausgleichszulage nach §§ 292 bis 296 ASVG
    @nicht-modelliert 10008279/p5/abs5: Anpassungsfaktor nach § 108h ASVG
    @nicht-modelliert 10008279/p5/abs6: Familienbeihilfe, wirkt auf das FLAG -/
def anrechnung (cent : Nat) (art : Einkommen) (beiFestsetzung : Bool) : Nat :=
  if beiFestsetzung then 0 else match art with
    | .sonstiges => cent
    | _ => 0

example : anrechnung 50000 .sonstiges false = 50000 := by decide
example : anrechnung 50000 .sonstiges true = 0 := by decide
example : anrechnung 50000 .witwenpension false = 0 := by decide
example : anrechnung 50000 .unfallversicherung false = 0 := by decide
example : anrechnung 50000 .nach292Abs4Asvg false = 0 := by decide
example : anrechnung 50000 .sonderzahlungAusVoruebergehenderBeschaeftigung false = 0 := by decide
/-- § 13 Satz 1 mit § 21a Abs 1 und 3 AlVG: Anrechnung von Nettoeinkommen aus vorübergehender Erwerbstätigkeit. Der
    tägliche Anrechnungsbetrag (`AlVG.Leistungshoehe.anrechnungTag`: 90 vH des Einkommens über der
    Geringfügigkeitsgrenze, geteilt durch die Tage des Kalendermonats) wird an den verbleibenden Anspruchstagen
    angerechnet. Ergebnis als Bruch (Zähler, Nenner) in Cent; der Text nennt keine Rundung. Die Deckelung je Tag auf
    die Höhe der Leistung ist nicht gerechnet.
    @key 10008279/p13 -/
def anrechnungVoruebergehend (netto geringfuegigkeitsgrenze jahr monat resttage : Nat) : Nat × Nat :=
  let tag := AustrianLawLean.AlVG.Leistungshoehe.anrechnungTag netto geringfuegigkeitsgrenze jahr monat
  (tag.1 * resttage, tag.2)

/-- 100 Euro über der Grenze, April, 20 verbleibende Anspruchstage: 60 Euro (180 000 / 30 Cent je 100). -/
example : anrechnungVoruebergehend 65110 55110 2026 4 20 = (18000000, 3000) := by decide
/-- An der Grenze und darunter bleibt nichts anzurechnen. -/
example : (anrechnungVoruebergehend 55110 55110 2026 4 20).1 = 0 := by decide
example : (anrechnungVoruebergehend 30000 55110 2026 4 20).1 = 0 := by decide

/-- Sonderzahlung eines April oder Oktober. -/
inductive Sonderzahlung where
  /-- Die volle Höhe, in Cent. -/
  | voll (cent : Nat)
  /-- Erste Sonderzahlung bei lückenhaftem Bezug: nach dem Wortlaut des § 5 Abs 4 Satz 1 die volle Höhe, nach § 105
      Abs 3a ASVG (Satz 2: „entsprechend anzuwenden“) nur `sechstelCent` Sechstel-Cent. -/
  | offen (vollCent sechstelCent : Nat)
  deriving DecidableEq, Repr

/-- § 5 Abs 4: Sonderzahlung für April und Oktober. `erstmalig`: es ist die erste Sonderzahlung; `monateOhneBezug`:
    Kalendermonate ohne Bezug unter dem Sonderzahlungsmonat und den fünf Monaten davor.
    @key 10008279/p5/abs4
    @key 10008147/p105/abs3a
    @nicht-modelliert 10008147/p105/abs1: Sonderzahlungen zu Pensionen; hier gilt § 5 Abs 4 SUG
    @nicht-modelliert 10008147/p105/abs2: Überweisung an eine andere Person oder Stelle
    @nicht-modelliert 10008147/p105/abs3: Höhe bei Pensionen; hier gilt § 5 Abs 4 Satz 1 SUG
    @nicht-modelliert 10008147/p105/abs4: nur Pensionen und Renten
    @nicht-modelliert 10008147/p105/abs5: nur Pensionen und Renten -/
def sonderzahlung (monat ausgezahltCent : Nat) (erstmalig : Bool) (monateOhneBezug : Nat) : Sonderzahlung :=
  if monat = 4 ∨ monat = 10 then
    if erstmalig && decide (0 < monateOhneBezug) then
      .offen ausgezahltCent (ausgezahltCent * (6 - monateOhneBezug))
    else .voll ausgezahltCent
  else .voll 0

example : sonderzahlung 4 100000 false 0 = .voll 100000 := by decide
example : sonderzahlung 10 100000 true 0 = .voll 100000 := by decide
/-- Bezug ab Jänner, erste Sonderzahlung im April: November und Dezember fehlen, vier Sechstel. -/
example : sonderzahlung 4 100000 true 2 = .offen 100000 400000 := by decide
example : sonderzahlung 4 100000 false 2 = .voll 100000 := by decide
example : sonderzahlung 5 100000 true 2 = .voll 0 := by decide

/-- Der volle Betrag einer Sonderzahlung. -/
def Sonderzahlung.vollCent : Sonderzahlung → Nat
  | .voll c => c
  | .offen c _ => c

/-- Die Summe eines Kalenderjahres bei Monatsbeträgen `betrag m` (m von 1 bis 12) samt Sonderzahlungen, bei
    durchgehendem Bezug seit November des Vorjahres (keine anteilige erste Sonderzahlung). -/
def jahresSumme (betrag : Nat → Nat) : Nat :=
  (List.range 12).foldl
    (fun acc i => acc + betrag (i + 1) + (sonderzahlung (i + 1) (betrag (i + 1)) false 0).vollCent) 0

/-- Bei durchgehendem Bezug und gleichbleibender Leistung sind es vierzehn Monatsbeträge im Jahr. -/
theorem jahresbetrag (b : Nat) : jahresSumme (fun _ => b) = 14 * b := by
  simp [jahresSumme, sonderzahlung, Sonderzahlung.vollCent, List.range, List.range.loop]
  omega

example : jahresSumme (fun _ => 100000) = 1400000 := by decide
/-- Maßgeblich ist der Betrag des April und des Oktober selbst. -/
example : jahresSumme (fun m => if m = 4 then 200000 else 100000) = 1600000 := by decide

/-- Stand des § 7 Abs 4 in der Fassung ab 2013 (Art. V Abs 26). -/
inductive Abs4 where
  | inKraft
  | ausserKraftSeit (tag : Datum)
  | unbekannt

/-- KV-Beitragssatz in Hundertstelprozent. `none` vor 2005 und, ab 2013, wenn der Stand des Abs 4 unbekannt ist.
    @key 10008279/p7/abs1/z2
    @nicht-modelliert 10008279/p7/abs1/satz1: Einleitungssatz zur Krankenversicherung nach dem AlVG (Verweis)
    @nicht-modelliert 10008279/p7/abs2: vorläufige Krankenversicherung (Verweis auf ASVG, GSVG, BSVG)
    @nicht-modelliert 10008279/p7/abs3: Einbehalt in Höhe des ASVG-Pensionistenbeitrags, Satz ist Eingabe in nachAbzug
    @nicht-modelliert 10008279/p7/abs1/z1: Kassenzuständigkeit
    @nicht-modelliert 10008279/p7/abs1/z3: Beitragsgrundlage
    @nicht-modelliert 10008279/p7/abs1/z4: Gleichstellung in der Krankenversicherung
    @key 10008279/p7/abs4 -/
def kvSatz (abs4 : Abs4) (tag : Datum) : Option Nat :=
  if tag.jahr < 2005 then none
  else if tag.jahr ≤ 2007 then some 750
  else if tag.jahr ≤ 2012 then some 765
  else match abs4 with
    | .inKraft => some 765
    | .ausserKraftSeit a => if lt tag a then some 765 else if tag = a then none else some 745
    | .unbekannt => none

private def d (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

example : kvSatz .unbekannt (d 2004 12 31) = none := by decide
example : kvSatz .unbekannt (d 2005 1 1) = some 750 := by decide
example : kvSatz .unbekannt (d 2007 12 31) = some 750 := by decide
example : kvSatz .unbekannt (d 2008 1 1) = some 765 := by decide
example : kvSatz .unbekannt (d 2012 12 31) = some 765 := by decide
example : kvSatz .unbekannt (d 2013 1 1) = none := by decide
example : kvSatz .inKraft (d 2026 3 1) = some 765 := by decide
example : kvSatz (.ausserKraftSeit (d 2030 1 1)) (d 2029 12 31) = some 765 := by decide

/-- **§ 7 Abs 1 Z 2 und Art. V Abs 26.** Ab dem Außerkrafttreten des Abs 4 gilt wieder der Satz von 7,45 vH (Lesart). -/
theorem kv_ausser_kraft (a tag : Datum) (h : 2013 ≤ tag.jahr) (ha : lt tag a = false) (hne : tag ≠ a) :
    kvSatz (.ausserKraftSeit a) tag = some 745 := by
  unfold kvSatz
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
  simp [ha, hne]

/-- Am festgestellten Tag selbst ist offen, ob Abs 4 noch gilt. -/
example : kvSatz (.ausserKraftSeit (d 2030 1 1)) (d 2030 1 1) = none := by decide
example : kvSatz (.ausserKraftSeit (d 2030 1 1)) (d 2030 1 2) = some 745 := by decide

/-- § 18 Abs 3: Einbehalt von 6 vH zur Pensionsversicherung, in Zehntausendstel Cent (ohne Rundung; der Text nennt
    keine).
    @key 10008279/p18/abs3
    @nicht-modelliert 10008279/p18/abs1: Versicherungs- und Ersatzzeiten nach dem ASVG
    @nicht-modelliert 10008279/p18/abs2: Gleichstellung nach § 2a BSVG -/
def pvEinbehalt (cent : Nat) : Nat := cent * 600

/-- § 18 Abs 4: Beitrag des früheren Arbeitgebers, 12,55 vH der ausgezahlten Leistung, in Zehntausendstel Cent.
    @key 10008279/p18/abs4 -/
def arbeitgeberBeitrag (cent : Nat) : Nat := cent * 1255

/-- Auszahlung nach Abzug von Pensionseinbehalt (§ 18 Abs 3) und Krankenversicherungsbeitrag (§ 7 Abs 3, Satz als
    Eingabe in Hundertstelprozent), in Zehntausendstel Cent. -/
def nachAbzug (cent kvHundertstelProzent : Nat) : Nat :=
  cent * 10000 - pvEinbehalt cent - cent * kvHundertstelProzent

/-- Bei einem Beitragssatz bis 94 vH übersteigen die Abzüge die Leistung nie, die Summe geht genau auf. -/
theorem abzuege_hoechstens_brutto (cent kv : Nat) (h : kv ≤ 9400) :
    nachAbzug cent kv + pvEinbehalt cent + cent * kv = cent * 10000 := by
  have h1 : cent * kv ≤ cent * 9400 := Nat.mul_le_mul_left _ h
  unfold nachAbzug pvEinbehalt
  omega

/-- 1 000 Euro, 6 vH (Pensionistensatz des § 73 Abs 1 ASVG ab 1. Juni 2025): 880 Euro. -/
example : nachAbzug 100000 600 = 88000 * 10000 := by decide
example : arbeitgeberBeitrag 100000 = 12550 * 10000 := by decide

/-- § 10 Abs 2: Gebührt wegen einer versäumten Kontrollmeldung am Tag `tag` nichts? Vorausgesetzt sind die Belehrung
    über die Rechtsfolgen, die Unterlassung und kein glaubhaft gemachter triftiger Grund; die Sperre läuft vom Tag der
    versäumten Meldung bis zur Geltendmachung des Fortbezugs (der Tag der Geltendmachung selbst ist `offen`).
    @key 10008279/p10/abs2
    @nicht-modelliert 10008279/p10/abs1: Vorschreibung und Verständigung (Verfahren)
    @nicht-modelliert 10008279/p10/abs3: Sperre nach § 10 AlVG, Verweis -/
def gesperrt (belehrt unterlassen : Bool) (triftigerGrund : Wertung) (versaeumt : Datum)
    (fortbezugGeltend : Option Datum) (tag : Datum) : Wertung :=
  if !belehrt || !unterlassen || lt tag versaeumt then nein
  else
    let zeit : Wertung := match fortbezugGeltend with
      | none => ja
      | some g => if lt tag g then ja else if tag = g then offen else nein
    Wertung.und zeit (Wertung.nicht triftigerGrund)

example : gesperrt true true nein (d 2026 3 2) none (d 2026 3 2) = ja := by decide
example : gesperrt true true nein (d 2026 3 2) none (d 2026 3 1) = nein := by decide
example : gesperrt false true nein (d 2026 3 2) none (d 2026 3 5) = nein := by decide
example : gesperrt true false nein (d 2026 3 2) none (d 2026 3 5) = nein := by decide
example : gesperrt true true ja (d 2026 3 2) none (d 2026 3 5) = nein := by decide
example : gesperrt true true offen (d 2026 3 2) none (d 2026 3 5) = offen := by decide
example : gesperrt true true nein (d 2026 3 2) (some (d 2026 3 9)) (d 2026 3 8) = ja := by decide
example : gesperrt true true nein (d 2026 3 2) (some (d 2026 3 9)) (d 2026 3 9) = offen := by decide
example : gesperrt true true nein (d 2026 3 2) (some (d 2026 3 9)) (d 2026 3 10) = nein := by decide

end AustrianLawLean.SUG.Leistung
