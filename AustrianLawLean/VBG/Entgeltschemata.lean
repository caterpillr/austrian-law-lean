import AustrianLawLean.VBG.Entlohnung

/-!
# Vertragsbedienstete des Bundes: Monatsentgelt in den Entlohnungsschemata I und II, Verwaltungsdienstzulage (§§ 11, 14, 22 Abs 2 und 3 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 11 (`NOR40274517`), § 14 (`NOR40274518`), § 22 (`NOR40274582`). Die Beträge gelten seit 1. Juli 2026 (Dienstrechts-Novelle 2025, BGBl. I
Nr. 100/2025). Zum 1. Jänner 2027 gibt es keine neuen Beträge: das RIS liefert für den 1. Jänner und den 1. September 2027 dieselben
Dokumente. Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete).

Zitate:
* **§ 11 Abs 2 VBG:** „Wird eine Vertragsbedienstete oder ein Vertragsbediensteter gemäß Abs. 1 vorübergehend, aber für einen sechs Monate überschreitenden Zeitraum mit einem Arbeitsplatz betraut, der einer höheren Entlohnungsgruppe des Entlohnungsschemas I zugeordnet ist, gebührt für die Dauer dieser Verwendung das Monatsentgelt dieser Entlohnungsgruppe.“ „Die Entlohnungsstufe ist nach Maßgabe des § 15 zu ermitteln.“
* **§ 14 Abs 4 VBG:** „Ergibt sich die Notwendigkeit, einen Vertragsbediensteten des Entlohnungsschemas II vorübergehend zu Arbeiten heranzuziehen, die von Vertragsbediensteten einer höheren Entlohnungsgruppe des Entlohnungsschemas II versehen werden, so gebührt ihm für die Dauer dieser Verwendung eine Ergänzungszulage auf das Monatsentgelt, auf das er in der höheren Entlohnungsgruppe Anspruch hätte, jedoch nur dann, wenn die vorübergehende Verwendung ununterbrochen länger als einen Monat dauert.“ „Die Dauer dieser Verwendung darf sechs Monate nicht überschreiten.“
* **§ 22 Abs 2 VBG:** „Den Vertragsbediensteten des Entlohnungsschemas I und des Entlohnungsschemas II gebührt eine Verwaltungsdienstzulage.“ Die Tabelle dazu: Entlohnungsgruppen p 1 bis p 5, e, d, c und b sowie a bis Stufe 7 (2. Jahr 6. Monat) 232,5 €, a ab Stufe 7 (2. Jahr 7. Monat) 296,2 €.
* **§ 22 Abs 3 VBG:** „Ein Anspruch auf Verwaltungsdienstzulage besteht nicht für Zeiträume, für die ein Anspruch auf die Heeresdienstzulage nach § 85 besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §11"` (1 Treffer, gelesen), `"VBG §14"` (4 Treffer, gelesen), Gericht Justiz; zu § 22 siehe
`VBG.Nebengebuehren`. VwGH und VfGH nicht abgefragt.
* **OGH RS0037882 (4 Ob 183/54 u. a.), zum Begriff Monatsentgelt:** »Unter dem Begriff des "Monatsentgeltes" im Sinne des § 9 VBG 1948 ist nicht - wie sonst im Arbeitsrecht - ein die gesamte Entlohnung umfassender Oberbegriff zu verstehen; er wird vielmehr den übrigen Entlohnungen nach diesem Gesetz« an die Seite gestellt (der Satz nennt § 9 VBG, der heute § 8a ist; Analogie).
* **OGH RS0082034 (4 Ob 78/67 u. a.), zu § 14 Abs 5 (heute Abs 4):** »Für die Gewährung einer Ergänzungszulage nach § 14 Abs 5 VBG 1948 gelten nicht dieselben Voraussetzungen, wie für die Einstufung in die entsprechende Entlohnungsgruppe, vor allem ist die Erlernung des entsprechenden Handwerks nicht vorausgesetzt.« Das Modell verlangt deshalb kein Ernennungserfordernis.

## Spannungen

### § 14 Abs 4 VBG: Höchstdauer und längere Verwendung
**Art:** Wortlaut
**Wortlaut:** Die Dauer „darf sechs Monate nicht überschreiten“; was gilt, wenn sie es doch tut, sagt der Text nicht.
**Rechtsprechung:** keine gefunden.
**Modell:** Über sechs Monate ist die Ergänzungszulage offen.

## Annahmen

Dauern in ganzen Monaten. Die Stufe in der höheren Gruppe nach § 15 bleibt Eingabe (der höhere Betrag ist ein Parameter). „2. Jahr 6. Monat“ der Stufe 7 ist der 18. Monat in der Stufe.

## Nicht modelliert

@nicht-modelliert p11/abs2/satz2: Die Stufe in der höheren Gruppe nach § 15 ist Eingabe (höherer Betrag als Parameter)
@nicht-modelliert p22/abs4/satz2: nur Anmerkung über das Außerkrafttreten des Abs 5, ohne Regel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14, 22 Abs 2 und 3 VBG (Monatsentgelt Entlohnungsschemata I und II, Ergänzungszulage, Verwaltungsdienstzulage) | `vbg_schema_eins_steigend`, `vbg_schema_zwei_steigend`, `vbg_verwaltungsdienstzulage_a_staffel`

namespace AustrianLawLean.VBG.Entgeltschemata

open AustrianLawLean.VBG.Entlohnung (monatsentgelt)

/-! ## Tabellen (§§ 11 Abs 1 und 14 Abs 1) -/

/-- Entlohnungsgruppen des Entlohnungsschemas I (§ 10). -/
inductive GruppeEins where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Entlohnungsgruppen des Entlohnungsschemas II (§ 13). -/
inductive GruppeZwei where
  | p1 | p2 | p3 | p4 | p5
  deriving DecidableEq, Repr

/-- § 11 Abs 1 VBG: Monatsentgelt des Schemas I in Cent je Stufe 1, 2, …; Stufen ohne Betrag („--“) fehlen am Ende. Beträge seit 1. Juli 2026.
    @key p11/abs1 -/
def tabelleEins : GruppeEins → List Nat
  | .a => [315030, 322340, 329680, 336970, 345560, 357770, 370250, 382700, 394900, 407230, 419520, 431720, 444210, 457530, 473570, 489920, 505980, 522160, 534530]
  | .b => [252650, 257880, 263140, 268500, 274110, 280000, 286030, 293870, 303020, 314480, 327090, 339410, 351880, 364090, 376550, 388880, 401190, 413540, 425850, 428880]
  | .c => [229190, 232990, 236940, 241010, 244820, 249080, 253450, 257880, 262220, 266920, 271760, 276600, 281830, 286930, 292050, 297280, 303140, 308890, 314480, 320350, 323210]
  | .d => [221760, 224780, 227900, 230930, 234050, 237050, 240060, 243190, 246320, 249720, 252920, 256460, 259850, 263510, 266920, 270720, 274380, 278420, 282370, 286420, 288380]
  | .e => [214240, 215970, 217720, 219330, 221190, 222800, 224530, 226290, 228010, 229750, 231500, 233120, 234960, 236710, 238320, 240060, 241930, 243530, 245300, 247040, 248200]

/-- § 14 Abs 1 VBG: Monatsentgelt des Schemas II in Cent je Stufe 1 bis 21. Beträge seit 1. Juli 2026. @key p14/abs1 -/
def tabelleZwei : GruppeZwei → List Nat
  | .p1 => [229990, 234050, 237850, 241930, 245930, 250230, 254620, 259210, 263770, 268340, 273210, 278300, 283410, 288620, 293870, 299260, 305150, 310900, 316770, 322510, 325370]
  | .p2 => [226180, 229640, 232990, 236460, 239830, 243310, 246680, 250490, 254230, 258160, 261950, 266000, 270210, 274250, 278570, 283010, 287580, 291920, 296500, 301430, 303880]
  | .p3 => [222580, 225590, 228830, 231850, 234960, 237980, 241110, 244110, 247330, 250720, 254100, 257620, 261020, 264550, 268230, 272010, 275810, 279860, 283790, 287850, 289820]
  | .p4 => [218760, 221300, 223610, 225930, 228480, 230790, 233120, 235660, 237980, 240420, 242860, 245180, 247950, 250490, 253190, 255930, 258670, 261300, 264180, 266920, 268340]
  | .p5 => [215050, 216800, 218520, 220150, 222010, 223720, 225470, 227090, 228930, 230690, 232430, 234280, 235900, 237640, 239370, 241110, 242860, 244570, 246440, 248460, 249340]

/-- Monatsentgelt des Schemas I in Stufe `stufe` (ab 1); `none`, wenn die Tabelle keinen Betrag nennt (dann greift § 19 Abs 1 Satz 2, siehe
    `VBG.Entlohnung.entgeltInStufe`). -/
def entgeltEins (g : GruppeEins) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (tabelleEins g)[stufe - 1]?

/-- Monatsentgelt des Schemas II in Stufe `stufe` (ab 1). -/
def entgeltZwei (g : GruppeZwei) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (tabelleZwei g)[stufe - 1]?

/-- Befund: Im Schema I steigt das Monatsentgelt in jeder Entlohnungsgruppe mit jeder Stufe. -/
theorem vbg_schema_eins_steigend (g : GruppeEins) :
    ((tabelleEins g).zip (tabelleEins g).tail).all (fun p => decide (p.1 < p.2)) = true := by
  cases g <;> decide

/-- Befund: Im Schema II steigt das Monatsentgelt in jeder Entlohnungsgruppe mit jeder Stufe. -/
theorem vbg_schema_zwei_steigend (g : GruppeZwei) :
    ((tabelleZwei g).zip (tabelleZwei g).tail).all (fun p => decide (p.1 < p.2)) = true := by
  cases g <;> decide

/-- Befund: Die Zeilensummen beider Schemata stimmen mit den Summen einer zweiten, getrennten Auslesung der HTML-Tabellen des RIS überein. -/
theorem vbg_schema_zeilensummen :
    (tabelleEins .a).sum = 7841570 ∧ (tabelleEins .b).sum = 6611040 ∧ (tabelleEins .c).sum = 5751020 ∧ (tabelleEins .d).sum = 5336110 ∧
    (tabelleEins .e).sum = 4860500 ∧ (tabelleZwei .p1).sum = 5783290 ∧ (tabelleZwei .p2).sum = 5533270 ∧ (tabelleZwei .p3).sum = 5359720 ∧
    (tabelleZwei .p4).sum = 5111060 ∧ (tabelleZwei .p5).sum = 4880830 := by decide

/-- Beispiele: erste Stufen aller Gruppen, letzte Stufen und Stufen ohne Betrag (a: 20 und 21, b: 21). -/
example : entgeltEins .a 1 = some 315030 ∧ entgeltEins .b 1 = some 252650 ∧ entgeltEins .c 1 = some 229190 ∧
    entgeltEins .d 1 = some 221760 ∧ entgeltEins .e 1 = some 214240 ∧ entgeltEins .a 19 = some 534530 ∧ entgeltEins .a 20 = none ∧
    entgeltEins .b 20 = some 428880 ∧ entgeltEins .b 21 = none ∧ entgeltEins .c 21 = some 323210 ∧ entgeltEins .a 0 = none ∧
    entgeltZwei .p1 1 = some 229990 ∧ entgeltZwei .p2 1 = some 226180 ∧ entgeltZwei .p3 1 = some 222580 ∧
    entgeltZwei .p4 1 = some 218760 ∧ entgeltZwei .p5 1 = some 215050 ∧ entgeltZwei .p5 21 = some 249340 ∧
    entgeltZwei .p1 22 = none ∧ entgeltZwei .p1 0 = none := by
  decide

/-! ## Höhere Verwendung (§ 11 Abs 2) und Ergänzungszulage im Schema II (§ 14 Abs 4) -/

/-- § 11 Abs 2 VBG: Entgelt bei vorübergehender Betrauung mit einem Arbeitsplatz der höheren Entlohnungsgruppe des Schemas I; erst nach **mehr als**
    sechs Monaten. `hoeher` ist das Entgelt in der höheren Gruppe, Stufe nach § 15 (Eingabe). Rechnet wie § 71 Abs 1a.
    @key p11/abs2/satz1 -/
def hoehereVerwendungEins (eigenes hoeher dauerMonate : Nat) : Nat := AustrianLawLean.VBG.Entlohnung.hoehereVerwendungEntgelt eigenes hoeher dauerMonate

/-- Beispiele (beide Ausgänge): nach genau sechs Monaten noch das eigene Entgelt, nach sieben das höhere. -/
example : hoehereVerwendungEins 252650 315030 6 = 252650 ∧ hoehereVerwendungEins 252650 315030 7 = 315030 := by decide

/-- § 14 Abs 4 VBG: Ergänzungszulage bei vorübergehender Verwendung in einer höheren Gruppe des Schemas II: die Differenz zum höheren Entgelt,
    wenn die Verwendung ununterbrochen länger als einen Monat dauert; länger als sechs Monate darf sie nicht dauern, dann `none` (offen).
    `ueberEinemMonat` meint: mehr als einen Monat. @key p14/abs4/satz1 @key p14/abs4/satz2 -/
def ergaenzungSchemaZwei (eigenes hoeher : Nat) (ueberEinemMonat : Bool) (ueberSechsMonate : Bool) : Option Nat :=
  if !ueberEinemMonat then some 0 else if ueberSechsMonate then none else some (hoeher - eigenes)

/-- Beispiele (alle Ausgänge). -/
example : ergaenzungSchemaZwei 229990 250230 false false = some 0 ∧ ergaenzungSchemaZwei 229990 250230 true false = some 20240 ∧
    ergaenzungSchemaZwei 229990 250230 true true = none := by decide

/-! ## Verwaltungsdienstzulage (§ 22 Abs 2 und 3) -/

/-- Entlohnungsgruppe für die Verwaltungsdienstzulage: Schema I oder II. -/
inductive Zulagengruppe where
  | eins (g : GruppeEins)
  | zwei (g : GruppeZwei)
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und 3 VBG: Verwaltungsdienstzulage in Cent. `stufe` die Entlohnungsstufe, `monatInStufe` der wievielte Monat in der Stufe (1 bis 24),
    nur für die Gruppe a erheblich; `heeresdienstzulage`: Anspruch nach § 85 besteht.
    @key p22/abs2/satz1 @key p22/abs2/satz2 @key p22/abs3 -/
def verwaltungsdienstzulage (g : Zulagengruppe) (stufe monatInStufe : Nat) (heeresdienstzulage : Bool) : Nat :=
  if heeresdienstzulage then 0
  else match g with
    | .eins .a => if stufe < 7 || (stufe = 7 && monatInStufe ≤ 18) then 23250 else 29620
    | _ => 23250

/-- Befund: In der Entlohnungsgruppe a steigt die Zulage erst nach 18 Monaten in der Stufe 7, ab dem 19. Monat dort. -/
theorem vbg_verwaltungsdienstzulage_a_staffel :
    verwaltungsdienstzulage (.eins .a) 7 18 false = 23250 ∧ verwaltungsdienstzulage (.eins .a) 7 19 false = 29620 := by
  decide

/-- Beispiele (alle Ausgänge): Gruppe a in Stufe 6 und 8, Gruppe b und p1 (unabhängig von der Stufe), Heeresdienstzulage. -/
example : verwaltungsdienstzulage (.eins .a) 6 24 false = 23250 ∧ verwaltungsdienstzulage (.eins .a) 8 1 false = 29620 ∧
    verwaltungsdienstzulage (.eins .b) 15 3 false = 23250 ∧ verwaltungsdienstzulage (.zwei .p1) 15 3 false = 23250 ∧
    verwaltungsdienstzulage (.eins .a) 10 5 true = 0 := by decide

end AustrianLawLean.VBG.Entgeltschemata
