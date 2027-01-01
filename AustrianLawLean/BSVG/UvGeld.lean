import AustrianLawLean.BSVG.UvRente
import AustrianLawLean.ASVG.Uebergangsrente211

/-!
# BSVG: Versehrtengeld, Übergangsrente und Integritätsabgeltung (§§ 149g, 149h, 149m)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 149g (`NOR40088303`), § 149h (`NOR40006234`), § 149m (`NOR40211479`).
BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen. Versehrtengeld je Tag 2026 15,83 Euro (RIS-Anmerkung), 2027 16,37 Euro
(BGBl. II Nr. 386/2026, Art 1 Z 38). Die Integritätsabgeltung ist nur für Versicherungsfälle ab 2020 gerechnet.

Personenkreis: in der bäuerlichen Unfallversicherung Versicherte, Betriebsführer (Z 1) oder andere (Z 2); kein Geburtsjahrgang.

**Vergleich mit dem ASVG:** § 149h gleicht § 211 ASVG ohne den Übergangsbetrag (gerechnet darüber). § 149g weicht stark von
§ 212 ASVG ab (Prognose 30 %, fester Tagsatz, Einmalzahlung bei erwarteter Schwerversehrtheit). § 149m gleicht § 213a ASVG,
aber die Schranke ist das 24fache der monatlichen Höchstbeitragsgrundlage nach § 23 Abs 9 lit a und Abs 2 Satz 2 knüpft an
den Betrag nach § 148f. Der Ausschluss der Fälle nach § 176 Abs 1 Z 2 ASVG und die Rechtsprechung zum Dienstgeberbereich
sind nicht übernommen.

Zitate:
* **§ 149g Abs 1 BSVG:** „noch eine Minderung der Erwerbsfähigkeit von zumindest 30% zu erwarten ist“
* **§ 149g Abs 3 BSVG:** „Dieses Versehrtengeld beträgt 60% der Bemessungsgrundlage nach 148f Abs. 1 bzw. 3.“
* **§ 149m Abs 2 BSVG:** „sie darf das 24fache der monatlichen bei Eintritt des Versicherungsfalles geltenden
  Höchstbeitragsgrundlage nach § 23 Abs. 9 lit. a nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §149g` 2 Treffer, `§149h` und `§149m` je 0. VwGH, VfGH, BVwG nicht
abgefragt.

* **OGH RS0118067** (`ECLI:AT:OGH0002:2003:RS0118067`): »diese Einschätzung bereits zum frühestmöglichen Zeitpunkt innerhalb des ersten Jahres prognostisch - unter der Prämisse eines komplikationsfreien Heilungsprozesses - vorzunehmen« (Eingabe `prognose`).
* **OGH RS0118068** (`ECLI:AT:OGH0002:2003:RS0118068`): »Für den Anspruch auf Versehrtengeld ist jeder Versicherungsfall für sich allein zu beurteilen. Keine analoge Heranziehung der Wertung des §149l BSVG.« (Die Prognose zählt nur den einen Versicherungsfall.)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 149g Abs 1 Z 2: „keinen Anspruch auf Arbeitsverdienst oder auf Krankengeld aus der gesetzlichen Krankenversicherung haben
  oder keine Einkünfte aus der die Versicherung begründenden Tätigkeit“. Gerechnet: entweder kein Anspruch auf beides, oder
  keine Einkünfte.
* § 149m Abs 2 Satz 2 will bei späterer Zuerkennung „der nach § 148f bei Eintritt des Versicherungsfalles jeweils geltende
  Betrag“ mit dem Faktor vervielfachen; die Höchstschranke davor ist die Höchstbeitragsgrundlage. Welcher Betrag
  vervielfacht wird, ist offen: gerechnet sind die Schranke mit und ohne Faktor, dazwischen offen.

## Befunde

* **Versehrtengeld bei erwarteter Schwerversehrtheit (`bsvg_uv_vg_einmal`):** Statt des Tagsatzes gibt es eine Einmalzahlung
  von 60 % der Bemessungsgrundlage.
* **Versehrtengeld 2027 (`bsvg_uv_vg_tagsatz`):** 16,37 Euro am Tag.

## Annahmen und Lesarten

* Die Prognose (Minderung, Schwerversehrtheit) ist die zu Beginn des ersten Jahres erwartete Lage.
* § 149g Abs 4: „aliquot“ als Abzug des Tageseinkommens vom Tagsatz; Absehen ist Ermessen des Trägers.
* Alle Beträge in Cent, abgerundet.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Äquivalent ist die Vertauschung in `gesamtbezug` (Summe).

## Nicht modelliert

* @nicht-modelliert p149m/abs2/satz3: Die Abstufung nach der Schwere regeln die Richtlinien (Abs 4); ohne sie ergibt sich aus dem Satz kein Betrag.
* @nicht-modelliert p149g/abs5/satz2: RIS-Anmerkung mit den aufgewerteten Beträgen; die Werte 2026 und 2027 sind in `tagsatz`.
* @nicht-modelliert p149m/abs4/satz1: Ermächtigung zu Richtlinien; die Höhe innerhalb der Schranke bestimmen die Richtlinien, nicht gelesen.
* @nicht-modelliert p149m/abs4/satz2: Inhaltsvorgaben für die Richtlinien.
* @nicht-modelliert p149m/abs4/satz3: Verlautbarung der Richtlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149g, 149h, 149m BSVG, OGH RS0118067, RS0118068 | `bsvg_uv_vg_einmal`, `bsvg_uv_vg_tagsatz`

namespace AustrianLawLean.BSVG.UvGeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 149g: Versehrtengeld -/

/-- § 149g Abs 2: Tagsatz in Cent. -/
def tagsatz : Nat → Option Nat
  | 2026 => some 1583
  | 2027 => some 1637
  | _ => none

/-- Die Lage der verletzten Person im ersten Jahr. -/
inductive Wer where
  /-- Z 1: führt den Betrieb auf eigene Rechnung und Gefahr; der Versicherungsfall bewirkt einen erheblichen Einkommensentfall,
  den Ersatzarbeitskräfte, Unterstützung und berufliche Maßnahmen nicht ausgleichen. -/
  | betriebsfuehrer (erheblicherEntfall : Wertung)
  /-- Z 2: andere Versehrte: Anspruch auf Arbeitsverdienst, auf Krankengeld, Einkünfte aus der Tätigkeit. -/
  | andere (anspruchVerdienst anspruchKrankengeld einkuenfte : Bool)
  deriving DecidableEq, Repr

/-- § 149g Abs 1 Z 1 und 2: Trifft eine der Fallgruppen zu?
    @key p149g/abs1/z1
    @key p149g/abs1/z2 -/
def fallgruppe : Wer → Wertung
  | .betriebsfuehrer e => e
  | .andere v k e => ofBool ((!v && !k) || !e)

/-- Was als Versehrtengeld gebührt. -/
inductive Geld where
  /-- Tagsatz in Cent (solange nötig). -/
  | taeglich (cent : Nat)
  /-- Einmalzahlung in Cent. -/
  | einmalig (cent : Nat)
  | keines
  | offen
  deriving DecidableEq, Repr

/-- § 149g Abs 1 bis 3 und 5: Das Versehrtengeld am `tag` zwischen Versicherungsfall und Anfall der Betriebsrente (`rentenAnfall`).
`grad30`: nach einem Jahr ausschließlich aus diesem Fall mindestens 30 % erwartet; `schwer`: Schwerversehrtheit nur aus
diesem Fall erwartet; dann Einmalzahlung von 60 % der Grundlage (`bgl`, Cent) ohne weitere Voraussetzung. Anfall ab dem Tag,
ab dem die Minderung vorliegt. Der Tagsatz gebührt nur, soweit und solange nötig (`noetig`).
    @key p149g/abs1/satz1
    @key p149g/abs2/satz1
    @key p149g/abs2/satz2
    @key p149g/abs3/satz1
    @key p149g/abs3/satz2
    @key p149g/abs5/satz1 -/
def versehrtengeld (jahr : Nat) (versFall tag rentenAnfall minderungAb : Datum) (grad30 schwer noetig : Wertung) (wer : Wer)
    (bgl : Nat) : Geld :=
  if Datum.lt versFall ⟨1999, 1, 1⟩ then .offen
  else if Datum.lt tag minderungAb || Datum.lt tag versFall || !Datum.lt tag rentenAnfall then .keines
  else match schwer with
    | .ja => .einmalig (bgl * 60 / 100)
    | .offen => .offen
    | .nein => match und grad30 (und noetig (fallgruppe wer)) with
      | .ja => match tagsatz jahr with
        | some c => .taeglich c
        | none => .offen
      | .nein => .keines
      | .offen => .offen

/-- § 149g Abs 2 Satz 3 iVm § 149i: Bei Anstaltspflege ruht das Versehrtengeld, soweit es nicht schon vorher gebührte.
    @key p149g/abs2/satz3 -/
def ruht (tag : Datum) (anstaltspflegeWegenFolgen : Bool) (geld vorher : Nat) : Option Nat :=
  BSVG.UvRente.ruht tag anstaltspflegeWegenFolgen geld vorher

/-- § 149g Abs 4: Anrechnung eines noch verfügbaren Einkommens (§ 140 Abs 3) auf den Tagsatz, ohne Unterhaltsansprüche und
Einkommen aus Land- und Forstwirtschaft; `absehen`: der Träger sieht aus besonderen Gründen ab (Cent je Tag, ganz oder teilweise:
`erlassen`).
    @key p149g/abs4/satz1
    @key p149g/abs4/satz2
    @key p149g/abs4/satz3 -/
def nachAnrechnung (taggeld einkommen unterhalt landForst erlassen : Nat) : Nat :=
  taggeld - (einkommen - unterhalt - landForst - erlassen)

/-! ## § 149h: Übergangsrente -/

/-- § 149h Abs 1: Übergangsrente höchstens zwei Jahre und bis zur Vollrente, wenn bei Fortsetzung der Beschäftigung eine
Berufskrankheit droht und sie den Übergang ermöglichen soll.
    @key p149h/abs1 -/
def uebergangsrente (tag : Datum) (gefahr uebergang : Wertung) (bgl jahresbetrag monate : Nat) :
    ASVG.Uebergangsrente211.Befugnis :=
  ASVG.Uebergangsrente211.renteZulaessig tag gefahr uebergang bgl jahresbetrag monate

/-- § 149h Abs 2: Die Betriebsrente gebührt daneben.
    @key p149h/abs2 -/
def gesamtbezug (betriebsrente uebergang : Nat) : Nat := ASVG.Uebergangsrente211.gesamtbezug betriebsrente uebergang

/-! ## § 149m: Integritätsabgeltung -/

/-- Die Tatsachen des § 149m Abs 1. -/
structure Integritaet where
  /-- Grob fahrlässige Außerachtlassung von Arbeitnehmerschutzvorschriften. -/
  grobFahrlaessig : Wertung
  ursaechlich : Wertung
  erheblich : Wertung
  dauernd : Wertung
  /-- Wegen der Folgen auch Anspruch auf Betriebsrente (§ 149d Abs 1). -/
  betriebsrente : Wertung

/-- § 149m Abs 1: Gebührt die Integritätsabgeltung? Vor 2020 offen.
    @key p149m/abs1 -/
def integritaetAnspruch (versFall : Datum) (f : Integritaet) : Wertung :=
  if Datum.lt versFall ⟨2020, 1, 1⟩ then offen
  else und f.grobFahrlaessig (und f.ursaechlich (und f.erheblich (und f.dauernd f.betriebsrente)))

/-- § 149m Abs 2 Satz 1 und 2, Abs 3: Hält sich der Betrag (Cent) an die Schranke? `hbgMonat`: monatliche
Höchstbeitragsgrundlage beim Versicherungsfall; `spaeter`: nicht im Kalenderjahr des Rentenanfalls zuerkannt; `bgJahrZuerkennung`,
`bgJahrUnfall`: Bemessungsgrundlagen nach § 148f. Unter der kleineren Schranke zulässig, über der größeren nicht, dazwischen offen.
    @key p149m/abs2/satz1
    @key p149m/abs2/satz2
    @key p149m/abs3 -/
def betragZulaessig (spaeter : Bool) (betrag hbgMonat bgJahrZuerkennung bgJahrUnfall : Nat) : Wertung :=
  let cap := 24 * hbgMonat
  if !spaeter then ofBool (decide (betrag ≤ cap))
  else if bgJahrUnfall = 0 then offen
  else if decide (betrag * bgJahrUnfall ≤ min (cap * bgJahrUnfall) (cap * bgJahrZuerkennung)) then ja
  else if decide (max (cap * bgJahrUnfall) (cap * bgJahrZuerkennung) < betrag * bgJahrUnfall) then nein
  else offen

/-! ## Sätze -/

theorem bsvg_uv_vg_tagsatz :
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 ∧
    versehrtengeld 2026 ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 1, 2⟩ ⟨2026, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1583 ∧
    versehrtengeld 2028 ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ ⟨2029, 1, 2⟩ ⟨2028, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .offen ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ nein nein ja (.betriebsfuehrer ja) 0 = .keines ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer nein) 0 = .keines ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.andere false false true) 0 = .taeglich 1637 := by
  decide

theorem bsvg_uv_vg_zeit :
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .keines ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 3, 2⟩ ja nein ja (.betriebsfuehrer ja) 0 = .keines ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2028, 1, 2⟩ ⟨2027, 3, 2⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 ∧
    versehrtengeld 2027 ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ ⟨2028, 2, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .keines ∧
    versehrtengeld 2027 ⟨1998, 12, 31⟩ ⟨1999, 3, 1⟩ ⟨2000, 1, 2⟩ ⟨1999, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .offen ∧
    versehrtengeld 2027 ⟨1999, 1, 1⟩ ⟨1999, 3, 1⟩ ⟨2000, 1, 2⟩ ⟨1999, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 := by
  decide

theorem bsvg_uv_vg_einmal :
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ nein ja ja (.betriebsfuehrer nein) 2776304
      = .einmalig 1665782 ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja offen ja (.betriebsfuehrer ja) 100 = .offen ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ offen nein ja (.betriebsfuehrer ja) 100 = .offen := by
  decide

theorem bsvg_uv_vg_noetig :
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein nein (.betriebsfuehrer ja) 0 = .keines ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein offen (.betriebsfuehrer ja) 0 = .offen := by
  decide

theorem bsvg_uv_vg_fallgruppe :
    fallgruppe (.andere false false true) = ja ∧ fallgruppe (.andere true false true) = nein ∧
    fallgruppe (.andere false true true) = nein ∧ fallgruppe (.andere true true false) = ja ∧
    fallgruppe (.betriebsfuehrer offen) = offen := by decide

theorem bsvg_uv_vg_mehr :
    ruht ⟨2027, 3, 1⟩ true 1637 1000 = some 637 ∧ nachAnrechnung 1637 1000 100 200 100 = 1037 ∧
    nachAnrechnung 1637 5000 0 0 0 = 0 ∧ uebergangsrente ⟨2027, 1, 1⟩ ja ja 3000000 2000000 24 = .kann ∧
    uebergangsrente ⟨2027, 1, 1⟩ ja ja 3000000 2000001 24 = .ausgeschlossen ∧
    uebergangsrente ⟨2027, 1, 1⟩ ja ja 3000000 1 25 = .ausgeschlossen ∧ gesamtbezug 400000 300000 = 700000 := by decide

/-- Beispiel: alle Merkmale liegen vor. -/
def musterfall : Integritaet := ⟨ja, ja, ja, ja, ja⟩

theorem bsvg_uv_integritaet :
    integritaetAnspruch ⟨2027, 1, 1⟩ musterfall = ja ∧
    integritaetAnspruch ⟨2027, 1, 1⟩ { musterfall with grobFahrlaessig := nein } = nein ∧
    integritaetAnspruch ⟨2027, 1, 1⟩ { musterfall with ursaechlich := nein } = nein ∧
    integritaetAnspruch ⟨2027, 1, 1⟩ { musterfall with erheblich := nein } = nein ∧
    integritaetAnspruch ⟨2027, 1, 1⟩ { musterfall with dauernd := nein } = nein ∧
    integritaetAnspruch ⟨2027, 1, 1⟩ { musterfall with betriebsrente := offen } = offen ∧
    integritaetAnspruch ⟨2019, 12, 31⟩ musterfall = offen ∧ integritaetAnspruch ⟨2020, 1, 1⟩ musterfall = ja := by decide

theorem bsvg_uv_integritaet_schranke :
    betragZulaessig false 24000 1000 0 0 = ja ∧ betragZulaessig false 24001 1000 0 0 = nein ∧
    betragZulaessig true 24000 1000 120 100 = ja ∧ betragZulaessig true 24001 1000 120 100 = offen ∧
    betragZulaessig true 28800 1000 120 100 = offen ∧ betragZulaessig true 28801 1000 120 100 = nein ∧
    betragZulaessig true 1 1000 120 0 = offen ∧
    betragZulaessig true 20000 1000 100 200 = offen := by decide

end AustrianLawLean.BSVG.UvGeld
