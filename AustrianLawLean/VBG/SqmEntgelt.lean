import AustrianLawLean.VBG.HochschulEntgelt
import AustrianLawLean.VBG.Nebengebuehren

/-!
# Vertragsbedienstete des Schulqualitätsmanagements: Entgelt, Vorrückung, Dienstzulage, Vergütung (§§ 48v bis 48y VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`)
§ 48v (`NOR40274542`), § 48w (`NOR40274543`), § 48x (`NOR40212549`), § 48y (`NOR40212550`). Die Beträge der §§ 48v und 48w gelten seit
1. Juli 2026; für frühere Tage geben die Betragsfunktionen keine Antwort.

Ergänzend gelesen: § 15 und § 15a des Gehaltsgesetzes 1956.

Personenkreis: Vertragsbedienstete des Bundes im Schulqualitätsmanagement und vorübergehend damit betraute Lehrpersonen (§ 48y); nicht
Beamtinnen und Beamte.

Zitate:
* **§ 48v Abs 1 VBG:** „Das Monatsentgelt der oder des Vertragsbediensteten des Schulqualitätsmanagements beträgt: in der Entlohnungsstufe Euro
  1 7 274,9 2 8 189,3 3 8 964,8“
* **§ 48v Abs 3 Satz 1 VBG:** „Die oder der Vertragsbedienstete des Schulqualitätsmanagements rückt nach jeweils fünf Jahren in die nächsthöhere
  für sie oder ihn vorgesehene Entlohnungsstufe vor.“
* **§ 48v Abs 4 VBG:** „Zeiten als Leiterin oder Leiter einer Schule (eines Schulclusters) … sind bis zum Höchstausmaß von fünf Jahren für die
  Vorrückung in die Fixgehaltsstufe 2 anzurechnen.“
* **§ 48v Abs 5 VBG:** „Bei einer Anrechnung gemäß Abs. 4 erhöht sich die Verweildauer in der Entlohnungsstufe 2 um die angerechneten Zeiten.
  Dies gilt nicht für Zeiten, in denen die oder der Vertragsbedienstete als Leiterin oder Leiter einer Schule (eines Schulclusters) in der
  Entlohnungsgruppe l 1 verwendet worden ist.“
* **§ 48w Abs 1 VBG:** „Der oder dem Vertragsbediensteten des Schulqualitätsmanagements in der Funktion Leitung einer Bildungsregion (§ 48s
  Abs. 2) gebührt eine Dienstzulage. Diese Dienstzulage beträgt Funktionsdauer Euro bis zu 5 Jahre 1 338,9 mehr als 5 Jahre 1 591,7“
* **§ 48x Abs 1 VBG:** „Der oder dem Vertragsbediensteten des Schulqualitätsmanagements gebührt eine monatliche Vergütung in der Höhe von 3,5%
  ihres oder seines Entgeltes.“
* **§ 48y Abs 2 VBG:** „Die Höhe der Dienstzulage ist gleich dem Unterschiedsbetrag zwischen dem Entgelt der Lehrperson (einschließlich allfälliger
  Dienstzulagen) und dem Monatsentgelt, auf das sie Anspruch hätte, wenn sie zur Vertragsbediensteten oder zum Vertragsbediensteten des
  Schulqualitätsmanagements bestellt worden wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §48v“ bis „§48y“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht
abgefragt.

## Spannungen

* **§ 48v Abs 4 und 5.** Reichen Leitungszeiten aus der Entlohnungsgruppe l 1 und andere Zeiten zusammen über fünf Jahre, sagt das Gesetz nicht,
  welche davon angerechnet werden. Davon hängt die Verweildauer in Stufe 2 ab.

## Befunde

Keine zusätzlichen Befunde über den Wortlaut hinaus.

## Annahmen und Lesarten

* „Entgelt“ in §§ 48x und 48y ist eine Eingabe (Monatsentgelt samt den dazugehörigen Zulagen); der Text erklärt den Begriff dort nicht.
* Die Rundung nennt das Gesetz nicht: die Funktionen geben den abgerundeten und den aufgerundeten Cent.
* Die Vorrückungszeit wird in ganzen Monaten gezählt.

## Nicht modelliert

Auszahlung im Voraus mit dem Monatsbezug (§ 15 Abs 4 GehG, sinngemäß), die Verwaltungsvorschriften zur Nebengebühr jenseits des Ruhens.

Mutationsprüfung (`tools/mutiere.py`): 83 von 86 gültigen Mutanten im ersten Lauf getötet; die drei Überlebenden (Deckel 60 Monate, Stufe 3 bei gemischten Zeiten, Stichtag 1. Juli 2026) sind durch Beispiele ergänzt. Ohne gültigen Mutanten: ruhen (reine Zuordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48v bis 48y VBG (Entgelt, Vorrückung, Leitungszulage, Vergütung Schulqualitätsmanagement), §§ 15, 15a GehG | `vbg_sqm_stufe_nie_ueber_drei`, `vbg_sqm_l1_zeiten_verkuerzen_stufe_zwei`

namespace AustrianLawLean.VBG.SqmEntgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.HochschulEntgelt (abUndAuf stand2026 ruhenszeitraum)

/-! ## Entgelt und Vorrückung (§ 48v) -/

/-- § 48v Abs 1: Monatsentgelt in Cent am Tag `tag` für Stufe 1 bis 3. `none`: andere Stufe oder vor dem 1. Juli 2026.
    @key p48v/abs1 -/
def monatsentgelt (tag : Datum) (stufe : Nat) : Option Nat :=
  if Datum.lt tag stand2026 then none
  else match stufe with
    | 1 => some 727490
    | 2 => some 818930
    | 3 => some 896480
    | _ => none

example : monatsentgelt ⟨2027, 1, 1⟩ 1 = some 727490 ∧ monatsentgelt ⟨2027, 1, 1⟩ 2 = some 818930 ∧
    monatsentgelt ⟨2027, 1, 1⟩ 3 = some 896480 ∧ monatsentgelt ⟨2027, 1, 1⟩ 4 = none ∧ monatsentgelt ⟨2027, 1, 1⟩ 0 = none ∧
    monatsentgelt ⟨2026, 7, 1⟩ 1 = some 727490 ∧ monatsentgelt ⟨2026, 6, 30⟩ 1 = none := by decide

/-- § 48v Abs 2 bis 5: Entlohnungsstufe nach `monate` in der Funktion (samt angerechneter Betrauungszeiten, Abs 3 Satz 2). `l1Monate`:
    Leitungszeiten in der Entlohnungsgruppe l 1; `sonstigeMonate`: die übrigen Zeiten des Abs 4. Angerechnet werden für Stufe 2 höchstens 60
    Monate; die Verweildauer in Stufe 2 verlängert sich um die angerechneten Zeiten ohne die l-1-Zeiten. `none`: die Aufteilung über 60
    Monate ist offen und entscheidet die Stufe.
    @key p48v/abs2 @key p48v/abs3/satz1 @key p48v/abs3/satz2 @key p48v/abs4 @key p48v/abs5/satz1 @key p48v/abs5/satz2 -/
def stufe (monate l1Monate sonstigeMonate : Nat) : Option Nat :=
  let a := min 60 (l1Monate + sonstigeMonate)
  let zusatzUnten := a - min a l1Monate
  let zusatzOben := min a sonstigeMonate
  if monate + a < 60 then some 1
  else if monate + a < 120 + zusatzUnten then some 2
  else if 120 + zusatzOben ≤ monate + a then some 3
  else none

/-- Befund: Die Stufe ist nie höher als 3. -/
theorem vbg_sqm_stufe_nie_ueber_drei (m l s n : Nat) (h : stufe m l s = some n) : 1 ≤ n ∧ n ≤ 3 := by
  unfold stufe at h
  dsimp only at h
  split at h
  · cases h; omega
  · split at h
    · cases h; omega
    · split at h
      · cases h; omega
      · cases h

example : stufe 0 0 0 = some 1 ∧ stufe 59 0 0 = some 1 ∧ stufe 60 0 0 = some 2 ∧ stufe 119 0 0 = some 2 ∧ stufe 120 0 0 = some 3 := by decide
-- Zeiten als Schulleitung in l 1: früher in Stufe 2, die Verweildauer dort wächst nicht, Stufe 3 also früher.
example : stufe 35 24 0 = some 1 ∧ stufe 36 24 0 = some 2 ∧ stufe 95 24 0 = some 2 ∧ stufe 96 24 0 = some 3 := by decide
-- Andere Zeiten des Abs 4: die Verweildauer in Stufe 2 wächst mit, Stufe 3 erst nach 120 Monaten.
example : stufe 36 0 24 = some 2 ∧ stufe 119 0 24 = some 2 ∧ stufe 120 0 24 = some 3 ∧ stufe 0 0 90 = some 2 := by decide
-- Gemischte Zeiten über 60 Monate: zwischen den Lesarten offen.
example : stufe 59 61 0 = some 2 ∧ stufe 99 40 40 = none ∧ stufe 60 40 40 = some 2 ∧ stufe 65 40 40 = some 2 ∧ stufe 80 40 40 = none ∧ stufe 100 40 40 = some 3 := by decide

/-- Befund: Zeiten als Schulleitung in l 1 (24 Monate) bringen bei 96 Monaten Funktion schon Stufe 3, dieselbe Dauer aus anderen
    Zeiten des Abs 4 erst Stufe 2. -/
theorem vbg_sqm_l1_zeiten_verkuerzen_stufe_zwei : stufe 96 24 0 = some 3 ∧ stufe 96 0 24 = some 2 := by decide

/-- § 48v Abs 6: Durch das Monatsentgelt sind Mehrleistungen abgegolten; 13,65 % gelten als Abgeltung für zeitliche Mehrleistungen (Cent,
    abgerundet und aufgerundet).
    @key p48v/abs6/satz1 @key p48v/abs6/satz2 -/
def zeitanteil (monatsentgeltCent : Nat) : Nat × Nat := abUndAuf (monatsentgeltCent * 1365) 10000

example : zeitanteil 727490 = (99302, 99303) ∧ zeitanteil 200000 = (27300, 27300) := by decide

/-! ## Dienstzulage der Leitung (§ 48w) -/

/-- Wer die Zulage bekommt: bestellte Leitung mit Funktionsdauer in Monaten, vorläufig Betraute (Abs 2), Organe der Schulaufsicht für das
    Minderheitenschulwesen mit der Abteilungsleitung oder als Landesschulinspektion (Abs 3). -/
inductive Leitungsart
  | bestellt (monate : Nat) | betraut | minderheitenAufsicht (monate : Nat)
  deriving DecidableEq, Repr

/-- § 48w: Dienstzulage in Cent. Bis fünf Jahre Funktionsdauer 1 338,9 €, darüber 1 591,7 €; vorläufig Betraute 1 338,9 €.
    @key p48w/abs1/satz1 @key p48w/abs1/satz2 @key p48w/abs2 @key p48w/abs3/satz1 -/
def leitungszulage (tag : Datum) (a : Leitungsart) : Option Nat :=
  if Datum.lt tag stand2026 then none
  else some (match a with
    | .betraut => 133890
    | .bestellt m | .minderheitenAufsicht m => if 60 < m then 159170 else 133890)

example : leitungszulage ⟨2027, 1, 1⟩ (.bestellt 60) = some 133890 ∧ leitungszulage ⟨2027, 1, 1⟩ (.bestellt 61) = some 159170 ∧
    leitungszulage ⟨2027, 1, 1⟩ .betraut = some 133890 ∧ leitungszulage ⟨2027, 1, 1⟩ (.minderheitenAufsicht 61) = some 159170 ∧
    leitungszulage ⟨2027, 1, 1⟩ (.minderheitenAufsicht 12) = some 133890 ∧ leitungszulage ⟨2026, 7, 1⟩ .betraut = some 133890 ∧ leitungszulage ⟨2026, 6, 30⟩ .betraut = none := by decide

/-! ## Vergütung (§ 48x) -/

/-- § 48x Abs 1: 3,5 % des Entgelts in Cent (abgerundet, aufgerundet).
    @key p48x/abs1 -/
def verguetung (entgeltCent : Nat) : Nat × Nat := abUndAuf (entgeltCent * 35) 1000

/-- § 48x Abs 2 Z 1 mit § 15 Abs 1 letzter Satz GehG: Anspruch nur für Zeiträume, für die auch Entgelt gebührt.
    @key p48x/abs2/satz1 @key p48x/abs2/z1 -/
def verguetungMitAnspruch (entgeltAnspruch : Bool) (entgeltCent : Nat) : Nat × Nat := if entgeltAnspruch then verguetung entgeltCent else (0, 0)

/-- § 48x Abs 2 Z 2 mit § 15 Abs 5 GehG: Ruhen bei Abwesenheit länger als ein Monat (`VBG.HochschulEntgelt.ruhenszeitraum`).
    @key p48x/abs2/z2 -/
def ruhen (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) := ruhenszeitraum beginn letzterTag ausgenommeneTage

/-- § 48x Abs 2 Z 3 mit § 15a Abs 2 GehG: Höhe bei Teilzeit: neu bemessen, außer bei Wiedereingliederungsteilzeit nach Dienstunfall oder
    psychischer Belastungsreaktion.
    @key p48x/abs2/z3 -/
def beiTeilzeit (neuBemessen voll : Nat) (wietNachUnfall : Bool) : Nat :=
  Nebengebuehren.pauschaleBeiTeilzeit .sonstige neuBemessen voll wietNachUnfall

example : verguetung 727490 = (25462, 25463) ∧ verguetung 200000 = (7000, 7000) ∧ verguetungMitAnspruch true 200000 = (7000, 7000) ∧
    verguetungMitAnspruch false 200000 = (0, 0) ∧ ruhen ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧
    ruhen ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ 0 = none ∧ beiTeilzeit 5000 7000 false = 5000 ∧ beiTeilzeit 5000 7000 true = 7000 := by
  decide +kernel

/-! ## Vorübergehende Betrauung einer Lehrperson (§ 48y) -/

/-- § 48y Abs 1 und 2: Dienstzulage in Cent: Monatsentgelt, das der Lehrperson als SQM zustünde, minus ihr Entgelt samt Dienstzulagen.
    `none`: die betraute Lehrperson verdient schon mindestens so viel; dazu sagt der Satz nichts.
    @key p48y/abs1 @key p48y/abs2 -/
def betrauungsZulage (betraut : Bool) (sqmMonatsentgeltCent lehrerEntgeltCent : Nat) : Option Nat :=
  if !betraut then some 0
  else if lehrerEntgeltCent < sqmMonatsentgeltCent then some (sqmMonatsentgeltCent - lehrerEntgeltCent) else none

/-- § 48y Abs 3: Vergütung von 3,5 % des Entgelts, das ihr als SQM zustünde; § 48x Abs 2 gilt.
    @key p48y/abs3/satz1 @key p48y/abs3/satz2 -/
def betrauungsVerguetung (betraut : Bool) (sqmEntgeltCent : Nat) : Nat × Nat := if betraut then verguetung sqmEntgeltCent else (0, 0)

/-- § 48y Abs 4: Dienstzulage und Vergütung gelten die Mehrleistungen ab; 30,89 % der Dienstzulage gelten als Abgeltung für zeitliche
    Mehrleistungen.
    @key p48y/abs4/satz1 @key p48y/abs4/satz2 -/
def betrauungsZeitanteil (zulageCent : Nat) : Nat × Nat := abUndAuf (zulageCent * 3089) 10000

example : betrauungsZulage true 727490 500000 = some 227490 ∧ betrauungsZulage true 500000 500000 = none ∧
    betrauungsZulage false 727490 500000 = some 0 ∧ betrauungsVerguetung true 727490 = (25462, 25463) ∧
    betrauungsVerguetung false 727490 = (0, 0) ∧ betrauungsZeitanteil 227490 = (70271, 70272) ∧ betrauungsZeitanteil 100000 = (30890, 30890) := by
  decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p48v/abs6/satz3: Anmerkung zum Außerkrafttreten des Abs 7; kein Normgehalt
@nicht-modelliert p48w/abs3/satz2: Anmerkung zum Außerkrafttreten des Abs 4; kein Normgehalt
-/

end AustrianLawLean.VBG.SqmEntgelt
