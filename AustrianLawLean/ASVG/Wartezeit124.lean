import AustrianLawLean.ASVG.Angehoerige123
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wartezeit in der Krankenversicherung: Anrechnung und Selbstversicherte (§ 121 Abs 4 und § 124 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 121 (`NOR40178765`), § 124
(`NOR40178768`).

Zitate:
* **§ 121 Abs 4 Schlussteil ASVG:** „Zeiten der in der Z. 1 bis 7 genannten Art, die sich zeitlich decken, sind nur einfach zu zählen.“
* **§ 124 Abs 1 Satz 1 und 3 ASVG:** „Bei den Selbstversicherten in der Krankenversicherung ist die Leistungspflicht allgemein, soweit
  nicht für einzelne Leistungen eine längere Wartezeit vorgesehen ist, von der Erfüllung einer Wartezeit von drei Monaten unmittelbar
  vor Eintritt des Versicherungsfalles abhängig.“ „Durch die Satzung kann die Wartezeit auf sechs Monate unmittelbar vor Eintritt des
  Versicherungsfalles erweitert werden.“
* **§ 124 Abs 2 Satz 1 ASVG:** „Das Erfordernis der Erfüllung der Wartezeit entfällt, wenn der Selbstversicherte in den dem Beginn der
  Selbstversicherung unmittelbar vorangegangenen zwölf Monaten mindestens 26 Wochen oder unmittelbar vorher mindestens sechs Wochen
  nach diesem oder einem anderen Bundesgesetz krankenversichert war oder für ihn eine Anspruchsberechtigung in einer solchen
  Krankenversicherung bestand;“
* **§ 124 Abs 3 ASVG:** „Ist der Rentner (§ 8 Abs. 1 Z. 1) oder ein Angehöriger des Rentners (§ 123) in einer Versorgungsanstalt oder in
  einer Anstalt der Sozialhilfe, in der er im Rahmen seiner gesamten Betreuung ärztliche Hilfe und Heilmittel erhält, untergebracht,
  so besteht während der Dauer dieser Unterbringung für seine Person kein Anspruch auf diese Leistungen der Krankenversicherung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §124‘: 1 Treffer). VwGH und VfGH nicht abgefragt.
* **OGH RS0084797** (`ECLI:AT:OGH0002:1990:RS0084797`): »Für einen in einer im § 124 Abs 3 genannten Anstalt untergebrachten Pensionisten besteht nur insoweit kein Anspruch auf ärztliche Hilfe und Heilmittel gegen den Träger der Krankenversicherung, als er im Rahmen seiner gesamten Antstaltsbetreuung ärztliche Hilfe und Heilmittel im ausreichenden und zweckmäßigen Ausmaß (tatsächlich) erhält.«

## Annahmen und Lesarten

* Zeiten sind Intervalle von Tagen (Tageszahl, beide Enden eingeschlossen); Überschneidungen zählen einmal.
* ‚Drei Monate unmittelbar vor Eintritt‘: das Fenster vom Tag drei Monate davor bis zum Vortag. Ist es ganz belegt, `ja`; ist kein
  Tag belegt, `nein`; bei Lücken `offen`.
* 26 Wochen sind 182 Tage, sechs Wochen 42 Tage.
* Berührt ein Sachverhalt das Ausland: In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor, mit manchen
  Staaten bestehen Abkommen über soziale Sicherheit. Beides rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121 Abs 4, 124 ASVG (Wartezeit der Selbstversicherten), OGH RS0084797 | `asvg_ueberschneidung_einfach`, `asvg_wartezeit_entfaellt_182_tage`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Wartezeit124

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-! ## § 121 Abs 4: welche Zeiten zählen -/

/-- Die Arten der Zeiten nach § 121 Abs 4. -/
inductive Zeitart where
  /-- Z 1: Krankenversicherung nach diesem oder einem anderen Bundesgesetz. -/
  | krankenversicherung
  /-- Z 2: Zugehörigkeit zu einer Krankenfürsorgeeinrichtung. -/
  | krankenfuersorge
  /-- Z 3: Anspruch aus Krankheit, Arbeitsunfähigkeit oder Mutterschaft (lit a bis d); `ausSchutzfrist`, wenn er nach § 122 Abs 2 Z 2
  oder Abs 3 entstanden ist. -/
  | leistungsanspruch (ausSchutzfrist : Bool)
  /-- Z 4: Zeiten, in denen die Voraussetzungen der Angehörigeneigenschaft erfüllt waren. -/
  | angehoerig
  /-- Z 7: Zeiten nach Z 1 bis 3 des Versicherten; `aufnahmeBinnenSechsWochen`, wenn die Selbstversicherung binnen sechs Wochen nach
  Tod, Auflösung der Ehe oder Partnerschaft oder Auslandstätigkeit des Versicherten aufgenommen wurde. -/
  | zeitenDesVersicherten (aufnahmeBinnenSechsWochen : Bool)
  deriving DecidableEq, Repr

/-- § 121 Abs 4 Z 1 bis 4 und Z 7: wird die Zeit auf eine Wartezeit angerechnet?
    @key 10008147/p121/abs4 -/
def anrechenbar : Zeitart → Bool
  | .krankenversicherung => true
  | .krankenfuersorge => true
  | .leistungsanspruch ausSchutzfrist => !ausSchutzfrist
  | .angehoerig => true
  | .zeitenDesVersicherten binnen => binnen

/-- Leistungsansprüche aus der Schutzfrist zählen nicht; Zeiten des Versicherten nur bei rechtzeitiger Aufnahme. -/
theorem asvg_anrechnung_ausnahmen :
    anrechenbar (.leistungsanspruch true) = false ∧ anrechenbar (.leistungsanspruch false) = true ∧
    anrechenbar (.zeitenDesVersicherten false) = false ∧ anrechenbar (.zeitenDesVersicherten true) = true := by decide

/-- Eine Zeit von Tag `von` bis Tag `bis` (beide eingeschlossen) und ihre Art. -/
structure Zeit where
  von : Nat
  bis : Nat
  art : Zeitart

/-- Ist der Tag `t` durch eine anrechenbare Zeit belegt? -/
def belegt (zeiten : List Zeit) (t : Nat) : Bool := zeiten.any fun z => anrechenbar z.art && z.von ≤ t && t ≤ z.bis

/-- § 121 Abs 4 Schlussteil: Zahl der anrechenbaren Tage von `ab` bis `bis`; sich deckende Zeiten zählen einmal. -/
def tage (zeiten : List Zeit) (ab bis : Nat) : Nat := (List.range (bis + 1 - ab)).countP fun i => belegt zeiten (ab + i)

/-- Zwei Zeiten, die sich um fünf Tage decken, zählen nur einmal; eine nicht anrechenbare zählt nicht. -/
theorem asvg_ueberschneidung_einfach :
    tage [⟨1, 10, .krankenversicherung⟩, ⟨6, 15, .angehoerig⟩] 1 30 = 15 ∧
    tage [⟨1, 10, .leistungsanspruch true⟩] 1 30 = 0 := by decide

/-! ## § 124 Abs 1: die Wartezeit der Selbstversicherten -/

/-- § 124 Abs 1 Satz 2: keine Wartezeit für die Personen des § 16 Abs 2 mit der Beitragsgrundlage nach § 76 Abs 1 Z 2 erster Halbsatz
und für die des § 16 Abs 2a und 2b.
    @key 10008147/p124/abs1/satz2 -/
def ohneWartezeit (abs2MitNiedrigerGrundlage abs2aOder2b : Bool) : Bool := abs2MitNiedrigerGrundlage || abs2aOder2b

/-- § 124 Abs 1 Satz 1 und 3: Ist die Wartezeit erfüllt? `monate` ist drei oder, nach der Satzung, sechs; sonst `none`.
    @key 10008147/p124/abs1/satz1
    @key 10008147/p124/abs1/satz3 -/
def wartezeitErfuellt (monate : Nat) (vf : Datum) (zeiten : List Zeit) : Option Wertung :=
  if monate = 3 ∨ monate = 6 then
    let ab := (monateZurueck vf monate).toTag
    let bis := vf.vortag.toTag
    some (if tage zeiten ab bis = bis + 1 - ab then ja else if tage zeiten ab bis = 0 then nein else offen)
  else none

/-- Vor dem 1. Juli 2026: April bis Juni ganz belegt `ja`; nichts `nein`; Lücke `offen`; zwei oder sieben Monate gibt es nicht. -/
theorem asvg_wartezeit_drei_monate :
    wartezeitErfuellt 3 ⟨2026, 7, 1⟩ [⟨Datum.toTag ⟨2026, 4, 1⟩, Datum.toTag ⟨2026, 6, 30⟩, .krankenversicherung⟩] = some ja ∧
    wartezeitErfuellt 3 ⟨2026, 7, 1⟩ [] = some nein ∧
    wartezeitErfuellt 3 ⟨2026, 7, 1⟩ [⟨Datum.toTag ⟨2026, 5, 1⟩, Datum.toTag ⟨2026, 6, 30⟩, .krankenversicherung⟩] = some offen ∧
    wartezeitErfuellt 2 ⟨2026, 7, 1⟩ [] = none ∧ wartezeitErfuellt 4 ⟨2026, 7, 1⟩ [] = none ∧
    wartezeitErfuellt 6 ⟨2026, 7, 1⟩ [] = some nein ∧ wartezeitErfuellt 7 ⟨2026, 7, 1⟩ [] = none := by decide +kernel

/-! ## § 124 Abs 2: Entfall der Wartezeit -/

/-- § 124 Abs 2: Die Wartezeit entfällt nach 182 Tagen in den zwölf Monaten vor Beginn der Selbstversicherung (um `verlaengerung` Tage
Anstaltspflege, Kranken- oder Wochengeld erweitert) oder nach 42 Tagen unmittelbar davor oder nach Aussperrung oder Streik. Der
Zeitraum zählt nur Krankenversicherung und Anspruchsberechtigung als Angehörige.
    @key 10008147/p124/abs2 -/
def wartezeitEntfaellt (beginn : Datum) (verlaengerung : Nat) (aussperrungOderStreik : Bool) (zeiten : List Zeit) : Bool :=
  let ende := beginn.vortag.toTag
  let ab := (monateZurueck beginn 12).toTag - verlaengerung
  let kv := zeiten.filter fun z => z.art == .krankenversicherung || z.art == .angehoerig
  aussperrungOderStreik || decide (182 ≤ tage kv ab ende) || decide (tage kv (ende - 41) ende = 42)

/-- 182 Tage in zwölf Monaten genügen, 181 nicht; 42 Tage unmittelbar davor genügen, 41 nicht. -/
theorem asvg_wartezeit_entfaellt_182_tage :
    let t := Datum.toTag ⟨2026, 1, 1⟩
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨t - 200, t - 3, .krankenversicherung⟩] = true ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨t - 200, t - 4, .krankenversicherung⟩] = false ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨t + 139, t + 180, .angehoerig⟩] = true ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨t + 140, t + 180, .angehoerig⟩] = false ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 true [] = true ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨t - 200, t + 180, .krankenfuersorge⟩] = false := by decide +kernel

/-! ## § 124 Abs 1 Satz 4 und Abs 3 -/

/-- § 124 Abs 1 Satz 4: Darf die Satzung diese Angehörigen für Selbstversicherte ausschließen? Kinder, Ehegatten und eingetragene
Partner nicht.
    @key 10008147/p124/abs1/satz4 -/
def satzungDarfAusschliessen : Angehoerige123.Kategorie → Bool
  | .partner => false
  | .kindUndEnkel => false
  | .haushaltsfuehrend => true
  | .pflegend => true
  | .satzung => true

theorem asvg_kinder_und_partner_geschuetzt (k : Angehoerige123.Kategorie) :
    satzungDarfAusschliessen k = false ↔ k = .partner ∨ k = .kindUndEnkel := by
  cases k <;> decide

/-- § 124 Abs 3 mit RS0084797: Für Rentnerin oder Rentner (oder Angehörige) in einer Versorgungs- oder Sozialhilfeanstalt besteht
kein Anspruch auf ärztliche Hilfe und Heilmittel, soweit sie dort tatsächlich ausreichend erhalten werden.
    @key 10008147/p124/abs3 -/
def keinAnspruchInAnstalt (untergebracht erhaeltDortAusreichend : Wertung) : Wertung := und untergebracht erhaeltDortAusreichend

theorem asvg_anstalt_nur_soweit_erhalten (e : Wertung) :
    keinAnspruchInAnstalt nein e = nein ∧ keinAnspruchInAnstalt ja nein = nein ∧ keinAnspruchInAnstalt ja ja = ja := by
  cases e <;> decide

/-! ## Weitere Grenzfälle -/

example : anrechenbar .krankenfuersorge = true ∧ tage [⟨1, 30, .krankenversicherung⟩] 1 10 = 10 ∧
    ohneWartezeit false false = false ∧ ohneWartezeit true false = true ∧ ohneWartezeit false true = true := by decide

/-- Die Verlängerung der zwölf Monate (Abs 2 Satz 2) holt ältere Zeiten herein; 100 Tage unmittelbar davor genügen. -/
example :
    let ab := Datum.toTag ⟨2025, 7, 1⟩
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 50 false [⟨ab - 50, ab + 131, .krankenversicherung⟩] = true ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨ab - 50, ab + 131, .krankenversicherung⟩] = false ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨ab + 265, ab + 364, .krankenversicherung⟩] = true := by decide +kernel

end AustrianLawLean.ASVG.Wartezeit124
