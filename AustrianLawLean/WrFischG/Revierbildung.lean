import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Fischereigesetz: Revierbildung und Eigenreviere

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 27. Dezember 2026, § 9 (`LWI40008639`), § 10 (`LWI40008640`), § 11 (`LWI40008641`),
§ 12 (`LWI40008642`), § 16 (`LWI40008646`); Gesetzesnummer `20000446`.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 9 Abs 3:** „In einem fließenden Gewässer darf die Reviergrenze nur senkrecht zur Flußrichtung gezogen werden, es wäre denn,
  daß die Stadtgrenze im Flußlaufe verläuft.“
* **§ 9 Abs 5:** „Künstliche Wasseransammlungen sind in die Revierbildung nicht einzubeziehen.“
* **§ 10 Abs 1:** Fischwässer mit ausschließlichem Recht einer oder ungeteilt mehrerer Personen „sind auf Antrag dieser
  Fischereiberechtigten als Eigenreviere vom Magistrat anzuerkennen, wenn und insolange diese Wässer den Erfordernissen des § 9,
  Abs. 2, entsprechen.“
* **§ 12 Abs 1:** Der Magistrat ist „nach erfolgter Androhung berechtigt, bis zur Dauer von zehn Jahren die Erklärung als
  Eigenrevier zu widerrufen“.
* **§ 12 Abs 3:** „ist jeweils nur die gelindere, noch zum Ziele führende Maßnahme anzuwenden.“

## Geltungsbeginn

Die gelesenen Fassungen stehen im RIS ab 1. Jänner 2014. Die Funktionen mit einem Tag antworten für frühere Tage mit `none`;
`entschaedigungJaehrlich` und `statthaft` kennen keinen Tag.

## Lesarten

* **§ 9 Abs 1, der Nebensatz zur Verbindung:** Der Nebensatz kann die künstlichen Gerinne mit erfassen oder nur Altwässer und
  Ausstände meinen: Für ein unverbundenes künstliches Gerinne ist offen, ob es
  einzuteilen ist; bei untergeordneter Bedeutung darf die Einbeziehung jedenfalls unterbleiben. Für ein unverbundenes Altwasser sagt Abs 1
  nichts; ist es selbst ein Fischwasser, ist es als solches einzugeben.
* **§ 9 Abs 3:** „nur senkrecht“ ist eine Schranke, keine Erlaubnis: `ja` heißt, Abs 3 steht nicht entgegen; die Reviere
  müssen daneben die Erfordernisse des Abs 2 erfüllen. Verläuft die Stadtgrenze im Flusslauf, steht Abs 3 der Grenze entlang
  der Stadtgrenze nicht entgegen. Ob dann auch eine andere schräge Linie in Betracht kommt, sagt der Text nicht: offen.
* **§ 10 Abs 2:** „kann … anerkannt werden, wenn“ gibt eine Befugnis: Die Voraussetzungen sind notwendig, erfüllt führen sie nicht
  zu einem Anspruch.
* **§ 10, § 12:** „Insolange“ (Fortdauer der Voraussetzungen) und die Androhung nach § 12 Abs 1 sind Eingaben.
* **§ 16 und § 12 Abs 3:** § 16 nennt von § 12 nur Abs 2; für Pachtreviere gibt es nur diese eine Maßnahme, Abs 3 wertet das
  Modell dort nicht aus.
* **§ 12 Abs 3:** Welche Maßnahme ‚gelinder‘ ist, sagt das Gesetz nicht; `gelinderesGenuegt` ist eine Eingabe des Aufrufers.

## Rechtsprechung

Abfragen am 27. Dezember 2026 wie in `WrFischG.Fischereirecht`. LVwG Niederösterreich LVwG-AV-555/001-2015 vom 16. Februar 2016
(ECLI:AT:LVWGNI:2016:LVwG.AV.555.001.2015) nennt §§ 9 und 10 und gibt sie wieder; sein Rechtssatz betrifft § 78 AVG. Zu §§ 11, 12
und 16 kein Treffer.

## Befunde

* **Teiche bleiben draußen (`teich_nie_im_revier`):** Eine künstliche Wasseransammlung wird in kein Revier einbezogen, auch wenn sie
  für die Fischerei bedeutend ist.
* **Nur im Weg über Niederösterreich ist es eine Befugnis (`noe_weg_nur_befugnis`):** Genügt das Wiener Gewässer allein, besteht
  Anspruch auf Anerkennung; genügt es nur zusammen mit dem niederösterreichischen Wasser, ‚kann‘ der Magistrat anerkennen.
* **Widerruf höchstens zehn Jahre (`widerruf_hoechstens_zehn_jahre`).**

## Nicht modelliert

* @nicht-modelliert 20000446/p9/abs1: Pflicht des Magistrats zur Einteilung in Reviere nach Anhörung der Berechtigten.
* @nicht-modelliert 20000446/p9/abs2: Erfordernisse eines Reviers (beste Gewähr für Nutzung, Bestand, Instandhaltung): eine
  Wertung, hier Eingabe von `anerkennung`.
* @nicht-modelliert 20000446/p9/abs6: Einrichtung des Betriebes in nicht einbezogenen Wässern bleibt den Berechtigten überlassen.
* § 11 Abs 2: Güte und Ertragswert als Maßstab der Festsetzung durch den Magistrat (keine Zahl).
* @nicht-modelliert 20000446/p12/abs2/satz2: Höhe des Entgelts wie nach § 11 Abs 2.
* § 14 (Bildung der Pachtreviere aus den übrigen Wässern, „tunlichst“ nach § 9 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 12, 16 Wiener Fischereigesetz: Revierbildung, Eigenrevier, Mitbewirtschaftung, Widerruf | `teich_nie_im_revier`, `noe_weg_nur_befugnis`, `widerruf_hoechstens_zehn_jahre`

namespace AustrianLawLean.WrFischG.Revierbildung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def giltAb : Datum := ⟨2014, 1, 1⟩

/-! ## Einbeziehung in die Reviere (§ 9) -/

/-- Art eines Wassers. -/
inductive Wasser where
  /-- Natürliches Fischwasser. -/
  | fischwasser
  /-- Künstliches Gerinne; mit einem Fischwasser verbunden? -/
  | kuenstlichesGerinne (verbunden : Bool)
  /-- Altwasser oder Ausstand; mit einem Fischwasser wenigstens zeitweise für den Fischwechsel geeignet verbunden? -/
  | altwasser (verbunden : Bool)
  | kuenstlicheAnsammlung
  deriving DecidableEq, Repr

/-- Was mit dem Wasser bei der Revierbildung geschieht. -/
inductive Einbeziehung where
  | einzuteilen
  /-- Die Einbeziehung kann unterbleiben (Abs 4). -/
  | darfUnterbleiben
  /-- Sie ist ausgeschlossen (Abs 5). -/
  | nicht
  /-- Für unverbundene Altwässer sagt der Text nichts. -/
  | nichtGeregelt
  /-- Offene Wertung oder offene Lesart. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1, 4 und 5. `untergeordnet`: nach ständiger Beschaffenheit für die Fischerei von untergeordneter Bedeutung.

@key p9/abs4
@key p9/abs5 -/
def einbeziehung (tag : Datum) (w : Wasser) (untergeordnet : Wertung) : Option Einbeziehung :=
  if Datum.lt tag giltAb then none else
    some (match w with
      | .kuenstlicheAnsammlung => .nicht
      | .altwasser false => .nichtGeregelt
      | .kuenstlichesGerinne false => if untergeordnet = ja then .darfUnterbleiben else .offen
      | _ => match untergeordnet with
        | ja => .darfUnterbleiben
        | nein => .einzuteilen
        | offen => .offen)

theorem teich_nie_im_revier (u : Wertung) : einbeziehung ⟨2026, 1, 1⟩ .kuenstlicheAnsammlung u = some .nicht := by
  cases u <;> decide

example : einbeziehung ⟨2026, 1, 1⟩ .fischwasser nein = some .einzuteilen ∧
    einbeziehung ⟨2026, 1, 1⟩ .fischwasser ja = some .darfUnterbleiben ∧
    einbeziehung ⟨2026, 1, 1⟩ .fischwasser offen = some .offen ∧
    einbeziehung ⟨2026, 1, 1⟩ (.altwasser true) nein = some .einzuteilen ∧
    einbeziehung ⟨2026, 1, 1⟩ (.altwasser false) nein = some .nichtGeregelt ∧
    einbeziehung ⟨2026, 1, 1⟩ (.kuenstlichesGerinne true) nein = some .einzuteilen ∧
    einbeziehung ⟨2026, 1, 1⟩ (.kuenstlichesGerinne false) nein = some .offen ∧
    einbeziehung ⟨2026, 1, 1⟩ (.kuenstlichesGerinne false) ja = some .darfUnterbleiben ∧
    einbeziehung ⟨2013, 12, 31⟩ .fischwasser nein = none := by decide +kernel

/-- Verlauf einer Reviergrenze. -/
inductive Grenzlinie where
  | senkrecht
  | entlangDerStadtgrenze
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 3: Steht der Absatz der Grenzziehung nicht entgegen? `ja` heißt nicht, dass die Grenze zulässig ist (Abs 2). `none`, wenn das Gewässer nicht fließt (dazu sagt der Satz nichts) oder vor 2014.

@key p9/abs3 -/
def grenzeStehtNichtEntgegen (tag : Datum) (fliessend stadtgrenzeImFlusslauf : Bool) (linie : Grenzlinie) : Option Wertung :=
  if Datum.lt tag giltAb || !fliessend then none else
    some (match linie with
      | .senkrecht => ja
      | .entlangDerStadtgrenze => ofBool stadtgrenzeImFlusslauf
      | .sonstige => if stadtgrenzeImFlusslauf then offen else nein)

example : grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ true false .senkrecht = some ja ∧
    grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ true false .sonstige = some nein ∧
    grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ true true .entlangDerStadtgrenze = some ja ∧
    grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ true false .entlangDerStadtgrenze = some nein ∧
    grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ true true .sonstige = some offen ∧
    grenzeStehtNichtEntgegen ⟨2026, 1, 1⟩ false false .sonstige = none := by decide +kernel

example : grenzeStehtNichtEntgegen ⟨2014, 1, 1⟩ true false .senkrecht = some ja := by decide +kernel

/-! ## Anerkennung als Eigenrevier (§ 10) -/

/-- Ausgang des Antrags. -/
inductive Anerkennung where
  /-- Es ist anzuerkennen (Abs 1). -/
  | anzuerkennen
  /-- Der Magistrat kann anerkennen (Abs 2). -/
  | befugnis
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Der Antrag. `allein` und `mitNoe`: entspricht das Wiener Wasser allein bzw. erst zusammen mit dem niederösterreichischen den
Erfordernissen des § 9 Abs 2? -/
structure Antrag where
  /-- Steht das Fischereirecht ausschließlich einer oder ungeteilt mehreren Personen zu? -/
  ausschliesslich : Bool
  beantragt : Bool
  /-- Ist es eine künstliche Wasseransammlung (§ 9 Abs 5)? -/
  kuenstlicheAnsammlung : Bool
  allein : Wertung
  mitNoe : Wertung
  /-- Gehört das niederösterreichische Wasser demselben Berechtigten und hängt es zusammen? -/
  noeDesselben : Bool
  /-- Ist es in Niederösterreich als Eigenrevier anerkannt? -/
  noeAnerkannt : Bool
  gemeinsamBewirtschaftet : Bool

/-- § 10 mit § 9 Abs 5: Feststehende Ausschlüsse gehen vor offenen Wertungen.

@key p10/abs1
@key p10/abs2 -/
def anerkennung (tag : Datum) (a : Antrag) : Option Anerkennung :=
  if Datum.lt tag giltAb then none else
    some (if !a.ausschliesslich || !a.beantragt || a.kuenstlicheAnsammlung then .keine
      else match a.allein with
        | ja => .anzuerkennen
        | nein =>
          if !(a.noeDesselben && a.noeAnerkannt && a.gemeinsamBewirtschaftet) then .keine
          else match a.mitNoe with
            | ja => .befugnis
            | nein => .keine
            | offen => .offen
        | offen => .offen)

/-- Ein Wiener Wasser, das allein nicht genügt, aber mit dem anerkannten niederösterreichischen Wasser desselben Berechtigten. -/
def beispielNoe : Antrag := ⟨true, true, false, nein, ja, true, true, true⟩

theorem noe_weg_nur_befugnis :
    anerkennung ⟨2026, 1, 1⟩ beispielNoe = some .befugnis ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with allein := ja } = some .anzuerkennen ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with noeAnerkannt := false } = some .keine ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with noeDesselben := false } = some .keine ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with gemeinsamBewirtschaftet := false } = some .keine := by decide +kernel

example : anerkennung ⟨2026, 1, 1⟩ { beispielNoe with mitNoe := nein } = some .keine ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with mitNoe := offen } = some .offen ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with allein := offen } = some .offen ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with allein := ja, ausschliesslich := false } = some .keine ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with allein := offen, beantragt := false } = some .keine ∧
    anerkennung ⟨2026, 1, 1⟩ { beispielNoe with allein := ja, kuenstlicheAnsammlung := true } = some .keine := by decide +kernel

/-! ## Mitbewirtschaftung benachbarter Wässer (§ 11) -/

/-- § 11 Abs 1 mit § 9 Abs 5: Muss der Berechtigte eines Eigenreviers das benachbarte Wasser aufnehmen? Eine künstliche
Wasseransammlung (`kuenstlicheAnsammlung`) wird nie einbezogen.

@key p11/abs1 -/
def aufnahmePflicht (tag : Datum) (eigenrevier auftragDesMagistrats kuenstlicheAnsammlung : Bool)
    (benachbart alleinUngeeignet : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (und (ofBool (eigenrevier && auftragDesMagistrats && !kuenstlicheAnsammlung)) (und benachbart alleinUngeeignet))

example : aufnahmePflicht ⟨2026, 1, 1⟩ true true false ja ja = some ja ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ true true true ja ja = some nein ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ true false false ja ja = some nein ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ false true false ja ja = some nein ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ true true false ja nein = some nein ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ true true false offen ja = some offen := by decide +kernel

example : aufnahmePflicht ⟨2014, 1, 1⟩ true true false ja ja = some ja := by decide +kernel

/-- § 11 Abs 2: die jährliche Entschädigung in Cent: das Übereinkommen, sonst die Festsetzung des Magistrats (`none`, solange es
keines von beiden gibt).

@key p11/abs2 -/
def entschaedigungJaehrlich (uebereinkommen festsetzung : Option Nat) : Option Nat :=
  match uebereinkommen with
  | some b => some b
  | none => festsetzung

/-- Ein Übereinkommen geht der Festsetzung vor. -/
theorem uebereinkommen_geht_vor (b : Nat) (f : Option Nat) : entschaedigungJaehrlich (some b) f = some b := rfl

example : entschaedigungJaehrlich none (some 50000) = some 50000 ∧ entschaedigungJaehrlich none none = none := by decide +kernel

/-! ## Widerruf und Entzug (§§ 12, 16) -/

/-- Art des Reviers. -/
inductive Revier where
  | eigenrevier
  | pachtrevier
  deriving DecidableEq, Repr

/-- Die beiden Maßnahmen des § 12. -/
inductive Massnahme where
  /-- Abs 1: Widerruf der Erklärung als Eigenrevier auf `monate` Monate. -/
  | widerruf (monate : Nat)
  /-- Abs 2: Entzug der Nutzung zugunsten eines anderen Bewirtschafters gegen Entgelt. -/
  | entzugDerNutzung
  deriving DecidableEq, Repr

/-- Gibt es die Maßnahme für diese Art von Revier und in dieser Dauer? Für Pachtreviere gilt nur Abs 2 sinngemäß (§ 16). -/
def statthaft : Revier → Massnahme → Bool
  | .eigenrevier, .widerruf m => decide (m ≤ 120)
  | .eigenrevier, .entzugDerNutzung => true
  | .pachtrevier, .widerruf _ => false
  | .pachtrevier, .entzugDerNutzung => true

/-- §§ 12, 16: Ist der Magistrat zur Maßnahme berechtigt? `verstoss`: die Pflichten dieses Gesetzes (insbesondere § 2) oder
Anordnungen werden nicht befolgt; `angedroht`; `gelinderesGenuegt`: eine gelindere Maßnahme führt noch zum Ziel (§ 12 Abs 3,
nur für Eigenreviere ausgewertet, § 16 nennt Abs 3 nicht).

@key p12/abs1
@key p12/abs2/satz1
@key p12/abs3
@key p16 -/
def befugt (tag : Datum) (revier : Revier) (m : Massnahme) (verstoss : Wertung) (angedroht : Bool)
    (gelinderesGenuegt : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (und (ofBool (statthaft revier m && angedroht))
      (und verstoss (if revier = .pachtrevier then ja else nicht gelinderesGenuegt)))

/-- Länger als zehn Jahre kann nicht widerrufen werden. -/
theorem widerruf_hoechstens_zehn_jahre (tag : Datum) (h : Datum.lt tag giltAb = false) (r : Revier) (m : Nat) (hm : 120 < m)
    (v : Wertung) (a : Bool) (g : Wertung) : befugt tag r (.widerruf m) v a g = some nein := by
  have : statthaft r (.widerruf m) = false := by
    cases r
    · simp [statthaft]; omega
    · rfl
  simp [befugt, h, this, und, ofBool]

example : befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 120) ja true nein = some ja ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 121) ja true nein = some nein ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 12) ja false nein = some nein ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 12) ja true ja = some nein ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 12) ja true offen = some offen ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier (.widerruf 12) nein true nein = some nein ∧
    befugt ⟨2026, 1, 1⟩ .pachtrevier (.widerruf 12) ja true nein = some nein ∧
    befugt ⟨2026, 1, 1⟩ .pachtrevier .entzugDerNutzung ja true nein = some ja ∧
    befugt ⟨2026, 1, 1⟩ .pachtrevier .entzugDerNutzung ja true ja = some ja ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier .entzugDerNutzung ja true ja = some nein ∧
    befugt ⟨2026, 1, 1⟩ .eigenrevier .entzugDerNutzung offen true nein = some offen ∧
    befugt ⟨2013, 1, 1⟩ .eigenrevier .entzugDerNutzung ja true nein = none := by decide +kernel

end AustrianLawLean.WrFischG.Revierbildung
