import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Abtretung von Übereignungsansprüchen und von Rechten aus Anboten (GrEStG § 1 Abs 1 Z 3 bis 5)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 1 (`NOR40269926`).
Der Wortlaut des Abs 1 ist in den Fassungen ab 1. Jänner 2002 (`NOR12049297`, `NOR40173902`, `NOR40205216`) gleich; frühere Fassungen sind nicht
gelesen. Die Funktionen haben deshalb keinen Stichtag.

Zitate:
* **§ 1 Abs 1 Z 3 GrEStG:** „ein Rechtsgeschäft, das den Anspruch auf Abtretung eines Übereignungsanspruches begründet,“
* **§ 1 Abs 1 Z 4 GrEStG:** „ein Rechtsgeschäft, das den Anspruch auf Abtretung der Rechte aus einem Kaufanbot begründet. Dem Kaufanbot steht ein
  Anbot zum Abschluß eines anderen Vertrages gleich, kraft dessen die Übereignung verlangt werden kann,“
* **§ 1 Abs 1 Z 5 GrEStG:** „der Erwerb eines der in den Z 3 und 4 bezeichneten Rechte, wenn kein Rechtsgeschäft vorausgegangen ist, das den
  Anspruch auf Erwerb der Rechte begründet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: alle 324 VwGH-Rechtssätze zu „GrEStG 1987 §1“ geholt, die zu Z 3 bis 5 gelesen; die Suchworte
»'§ 1 Abs. 1 Z 3' UND GrEStG« (6 Treffer, gelesen).
* VwGH 24. 9. 2009, 2007/16/0097 (ECLI:AT:VWGH:2009:2007160097.X02): »Der Tatbestand gemäß § 1 Abs. 1 Z. 3 GrEStG 1987 fordert nicht die
  Entgeltlichkeit des Abtretungsvorganges.« Die Funktionen haben deshalb keinen Parameter für ein Entgelt.
* VwGH 30. 8. 1995, 94/16/0233 (ECLI:AT:VWGH:1995:1994160233.X01): Mit einem Erbschaftskaufvertrag erwirbt der Käufer den Anspruch auf Abtretung
  des dem Erben zustehenden Übereignungsanspruches auf die Nachlassliegenschaft (Z 3).
* VwGH 26. 6. 2014, 2012/16/0138 (ECLI:AT:VWGH:2014:2012160138.X02): Die Abtretung eines Optionsrechtes erfüllt Z 4; ob der Übertragung ein
  Rechtsgeschäft vorausging, ändert für das Entstehen der Steuerschuld nichts (Z 4 und Z 5). Derselbe Akt, Rechtssatz
  ECLI:AT:VWGH:2014:2012160138.X01: »Die Einräumung einer Option auf die Erwerbung eines Grundstückes ist grundsätzlich noch kein Tatbestand,
  der die Grunderwerbsteuerpflicht auslöst.« Die Einräumung ist deshalb kein Fall dieses Moduls; die Ausübung ist ein Kauf (§ 1 Abs 1 Z 1).
* VwGH 27. 6. 1991, 90/16/0169 (ECLI:AT:VWGH:1991:1990160169.X06): Im Bauherrenmodell sind der Verkauf des unbebauten Grundstücks (Z 1) und
  die Verschaffung der Möglichkeit zum Kaufabschluss (Z 4 und 5 iVm Abs 2) zwei getrennte Steuerfälle.

## Befunde

* **Z 3, Z 4 und Z 5 schließen einander aus (`abtretung_nie_zwei_ziffern`):** Ein Vorgang fällt unter höchstens eine der drei Ziffern.
* **Nach einer Verpflichtung zum Erwerb der Rechte gibt es keine zweite Steuer nach Z 5 (`erwerb_nach_verpflichtung_nicht_z5`):** Z 5 gilt nur, wenn
  kein Rechtsgeschäft vorausging, das den Anspruch auf Erwerb der Rechte begründet.
* **Das Anbot über einen anderen Vertrag zählt nur mit dem Recht auf Übereignung (`anderes_anbot_braucht_uebereignung`).**

**Annahmen:** Der Gegenstand ist schon rechtlich eingeordnet (Übereignungsanspruch, Kaufanbot, anderes Anbot); ob kraft eines anderen Anbots die
Übereignung verlangt werden kann, ist eine Wertung.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Auslegung, ob ein Geschäft den Anspruch auf Abtretung begründet oder nur die Option einräumt (Eingabe).
* Die Bemessungsgrundlage (§§ 4, 5) und die Steuerschuld (§ 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 Z 3 bis 5 GrEStG (Abtretung eines Übereignungsanspruches und der Rechte aus einem Anbot) | `abtretung_nie_zwei_ziffern`, `erwerb_nach_verpflichtung_nicht_z5`, `anderes_anbot_braucht_uebereignung`

namespace AustrianLawLean.GrEStG.Abtretung

open AustrianLawLean.Grundlagen.Wertung

/-!
@nicht-modelliert 10004531/p1/abs1/z1: siehe GrEStG/Steuer (`steuerbar`, dort gerechnet).
@nicht-modelliert 10004531/p1/abs1/z2: siehe GrEStG/Steuer (`steuerbar`, dort gerechnet).
-/

/-- Das Anbot: ein Kaufanbot oder ein Anbot zum Abschluss eines anderen Vertrages. -/
inductive Anbot where
  | kaufanbot
  /-- Ein anderer Vertrag; die Angabe: kann kraft dessen die Übereignung verlangt werden? -/
  | andererVertrag (uebereignungVerlangbar : Wertung)
  deriving DecidableEq, Repr

/-- Was abgetreten oder erworben wird. -/
inductive Gegenstand where
  /-- Ein Anspruch auf Übereignung (Z 3). -/
  | uebereignungsanspruch
  /-- Die Rechte aus einem Anbot (Z 4). -/
  | rechteAusAnbot (a : Anbot)
  /-- Ein anderes Recht (etwa ein Mietrecht). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Der Vorgang. -/
inductive Akt where
  /-- Ein Rechtsgeschäft, das den Anspruch auf Abtretung bzw. Erwerb der Rechte begründet. -/
  | verpflichtung
  /-- Der Erwerb der Rechte; die Angabe: ging ein Rechtsgeschäft voraus, das den Anspruch auf den Erwerb begründet? -/
  | erwerb (verpflichtungVorausgegangen : Bool)
  deriving DecidableEq, Repr

/-- Gehört der Gegenstand zu den Rechten der Z 3 (`true` in der ersten Stelle) oder der Z 4? Das Anbot zu einem anderen Vertrag steht dem Kaufanbot
    gleich, wenn kraft dessen die Übereignung verlangt werden kann.
    @key 10004531/p1/abs1/z4/satz2 -/
def kaufanbotGleich : Anbot → Wertung
  | .kaufanbot => .ja
  | .andererVertrag v => v

/-- § 1 Abs 1 Z 3: das Rechtsgeschäft, das den Anspruch auf Abtretung eines Übereignungsanspruches begründet.
    @key 10004531/p1/abs1/satz1, 10004531/p1/abs1/z3 -/
def z3 (inland : Bool) (g : Gegenstand) (a : Akt) : Wertung :=
  match g, a with
  | .uebereignungsanspruch, .verpflichtung => Wertung.ofBool inland
  | _, _ => .nein

/-- § 1 Abs 1 Z 4: das Rechtsgeschäft, das den Anspruch auf Abtretung der Rechte aus einem (Kauf-)Anbot begründet.
    @key 10004531/p1/abs1/z4/satz1 -/
def z4 (inland : Bool) (g : Gegenstand) (a : Akt) : Wertung :=
  match g, a with
  | .rechteAusAnbot an, .verpflichtung => Wertung.und (.ofBool inland) (kaufanbotGleich an)
  | _, _ => .nein

/-- § 1 Abs 1 Z 5: der Erwerb eines der Rechte aus Z 3 oder 4 ohne vorausgegangenes Verpflichtungsgeschäft.
    @key 10004531/p1/abs1/z5 -/
def z5 (inland : Bool) (g : Gegenstand) (a : Akt) : Wertung :=
  match a with
  | .erwerb false =>
      match g with
      | .uebereignungsanspruch => .ofBool inland
      | .rechteAusAnbot an => Wertung.und (.ofBool inland) (kaufanbotGleich an)
      | .sonstiges => .nein
  | _ => .nein

/-- Ob irgendeine der Z 3 bis 5 erfüllt ist. -/
def abtretungsTatbestand (inland : Bool) (g : Gegenstand) (a : Akt) : Wertung :=
  Wertung.oder (z3 inland g a) (Wertung.oder (z4 inland g a) (z5 inland g a))

/-- Befund: Höchstens eine der drei Ziffern ist bejaht. -/
theorem abtretung_nie_zwei_ziffern (i : Bool) (g : Gegenstand) (a : Akt) :
    ¬ (z3 i g a = .ja ∧ z4 i g a = .ja) ∧ ¬ (z3 i g a = .ja ∧ z5 i g a = .ja) ∧ ¬ (z4 i g a = .ja ∧ z5 i g a = .ja) := by
  cases g with
  | uebereignungsanspruch => cases a <;> simp [z3, z4, z5]
  | sonstiges => cases a <;> simp [z3, z4, z5] <;> split <;> simp
  | rechteAusAnbot an => cases a <;> simp [z3, z4, z5] <;> split <;> simp

/-- Befund (Z 5): Ging dem Erwerb ein Verpflichtungsgeschäft voraus, ist keine der drei Ziffern für den Erwerb erfüllt. -/
theorem erwerb_nach_verpflichtung_nicht_z5 (i : Bool) (g : Gegenstand) :
    abtretungsTatbestand i g (.erwerb true) = .nein := by
  cases g <;> simp [abtretungsTatbestand, z3, z4, z5, Wertung.oder]

/-- Befund (Z 4 Satz 2): Ohne die Möglichkeit, die Übereignung zu verlangen, ist die Abtretung des Anbots kein Tatbestand; ist sie offen, bleibt die
    Antwort offen. -/
theorem anderes_anbot_braucht_uebereignung :
    z4 true (.rechteAusAnbot (.andererVertrag .nein)) .verpflichtung = .nein ∧
    z4 true (.rechteAusAnbot (.andererVertrag .ja)) .verpflichtung = .ja ∧
    z4 true (.rechteAusAnbot (.andererVertrag .offen)) .verpflichtung = .offen ∧
    z5 true (.rechteAusAnbot (.andererVertrag .offen)) (.erwerb false) = .offen ∧
    z4 false (.rechteAusAnbot .kaufanbot) .verpflichtung = .nein := by
  decide

/-- Nicht-Leerheit: Z 3, Z 4 und Z 5 je einmal; ein Erwerb eines Übereignungsanspruches ohne Verpflichtung fällt unter Z 5, mit Verpflichtung nicht; ein
    Mietrecht fällt nie darunter. -/
theorem grestg_abtretung_beispiele :
    z3 true .uebereignungsanspruch .verpflichtung = .ja ∧ z3 false .uebereignungsanspruch .verpflichtung = .nein ∧
    z4 true (.rechteAusAnbot .kaufanbot) .verpflichtung = .ja ∧
    z5 true .uebereignungsanspruch (.erwerb false) = .ja ∧ z5 true (.rechteAusAnbot .kaufanbot) (.erwerb false) = .ja ∧
    z5 true .uebereignungsanspruch (.erwerb true) = .nein ∧ z5 false .uebereignungsanspruch (.erwerb false) = .nein ∧
    abtretungsTatbestand true .sonstiges .verpflichtung = .nein ∧ abtretungsTatbestand true .sonstiges (.erwerb false) = .nein := by
  decide

/-- Grenzfälle der Zusammenfassung: Jede der drei Ziffern genügt für sich, ohne Inlandsgrundstück keine. -/
theorem grestg_abtretung_zusammen :
    abtretungsTatbestand true .uebereignungsanspruch .verpflichtung = .ja ∧
    abtretungsTatbestand true (.rechteAusAnbot .kaufanbot) .verpflichtung = .ja ∧
    abtretungsTatbestand true .uebereignungsanspruch (.erwerb false) = .ja ∧
    abtretungsTatbestand false .uebereignungsanspruch .verpflichtung = .nein ∧
    abtretungsTatbestand false (.rechteAusAnbot .kaufanbot) .verpflichtung = .nein ∧
    abtretungsTatbestand false .uebereignungsanspruch (.erwerb false) = .nein := by
  decide

end AustrianLawLean.GrEStG.Abtretung
