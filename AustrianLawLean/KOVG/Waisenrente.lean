import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.KOVG.Witwenrente
import AustrianLawLean.KOVG.Leistungsbeginn

/-!
# Waisenrente (§§ 39 bis 43 KOVG 1957)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 39 (`NOR12094327`, seit 12. 7. 1957), § 40 (`NOR12094328`, seit 1. 7. 1964), § 41
(`NOR12113138`, seit 1. 9. 1996), § 42 (`NOR40019706`) und § 43 (`NOR40019707`, beide seit 1. 1. 2002). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 39 KOVG:** „Waisenrenten erhalten die ehelichen Kinder des Verstorbenen bis zur Vollendung des 18. Lebensjahres.“
* **§ 40 Abs 1 Z 1 KOVG:** „seine unehelichen Kinder und die Stiefkinder, wenn er für deren Unterhalt gesorgt hat“.
* **§ 41 Abs 2 KOVG:** „Der Anspruch auf Waisenrente erlischt mit der Verehelichung, wenn der Waise hiedurch gegenüber ihrem
  Ehegatten ein Anspruch auf Unterhalt erwächst.“
* **§ 52 Abs 2 Satz 1 und Abs 3 Satz 1 KOVG** (Zahlungsende, `NOR40067157`): „Wenn eine Voraussetzung für die Leistung von
  Beschädigtenrente oder Hinterbliebenenrente wegfällt, ist die Rente einzustellen“; die Einstellung „wird mit dem auf die
  maßgebende Veränderung folgenden Monate wirksam“.
* **§ 42 Abs 2 KOVG:** „Beim Zusammentreffen mehrerer Ansprüche auf Waisenversorgung nach diesem Bundesgesetz gebührt nur
  eine Waisenrente.“

## Geltungsbeginn

Gerechnet wird mit den oben genannten Fassungen (§ 42 und § 43 seit 1. 1. 2002, § 115 Abs 6 Z 2; § 41 Abs 1 Z 1 seit
1. 9. 1996, § 115 Abs 4 Z 1); für Tage vor dem 1. 1. 2002 geben die Funktionen `none`.

## Rechtsprechung

* VwGH 89/09/0070, 18. 1. 1990: Ein Verfahren auf Zuerkennung der Waisenrente darf nur auf Antrag durchgeführt werden.

## Befunde

* **Die Voraussetzungen und die Zahlung sind zwei Fragen:** `voraussetzungenErfuellt` gilt für den Tag; gezahlt wird bis zum
  Ende des Monats, in dem eine Voraussetzung wegfällt (`kovg_waisenrente_bis_monatsende`,
  `KOVG.Leistungsbeginn.gezahltNachWegfall`).
* **Nach dem 18. Geburtstag läuft die Rente nur auf Antrag weiter, höchstens bis 27 bei Ausbildung, ohne Altersgrenze bei
  früh eingetretener Erwerbsunfähigkeit (`kovg_waisen_alter_grenzen`, `gebrechen_ohne_hoechstalter`).**
* **Die Verehelichung beendet den Anspruch nur, wenn daraus ein Unterhaltsanspruch erwächst (`ehe_ohne_unterhalt`).** Ob
  die Rente für den Rest des Monats der Heirat noch gezahlt wird, ist offen (`KOVG.Leistungsbeginn.gezahltNachErloeschen`).

**Annahmen:** (1) Ein Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet (Lesart wie in `KOVG/Rente.lean`).
(2) Die Voraussetzungen des § 41 Abs 1 Z 1 (Ausbildung, sich noch nicht selbst erhalten können, bei Einrichtungen nach § 3
StudFG ernsthaftes und zielstrebiges Studium) und der Z 2 (dauerndes Außerstandesein, Eintritt vor 18 oder während der
Ausbildung) sind Eingaben. (3) Die erhöhte Waisenrente nach § 42 Abs 3 rechnet die Grenze als 52 bzw. 78 vH des Richtsatzes
(Eingabe), auf 10 Cent gerundet, minus das Einkommen. Ob die Waisenrente selbst zum Einkommen zählt, sagt § 42 Abs 3 nicht;
das Einkommen nach § 13 ist Eingabe. Beträge werden nur bei der Erstfestsetzung gerechnet (§ 113j Abs 1 Z 1 bis 3),
sonst `none`; gerundet nach § 67. § 111 Abs 2 erstreckt § 41 auf eingetragene Partner.

## Nicht modelliert

* § 40 Abs 2 (Glaubhaftmachung des Verhältnisses): Verfahren.
* § 42 Abs 4 (aufgehoben); § 61 Abs 3 (Ruhen) steht in `KOVG/Leistungsbeginn.lean`.

@nicht-modelliert 10008166/p40/abs2: Glaubhaftmachung, Beweisregel ohne Rechenschritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 43, 52 KOVG, VwGH 89/09/0070: Voraussetzungen der Waisenrente, Zahlung bis zum Monatsende | `kovg_waisen_alter_grenzen`, `gebrechen_ohne_hoechstalter`, `beitraege_2026`, `kovg_waisenrente_bis_monatsende`

namespace AustrianLawLean.KOVG.Waisenrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.KOVG.Leistungsbetrag (zeitpunkt)
open AustrianLawLean.KOVG.Witwenrente (runden10)

/-- § 39 und § 40 Abs 1 KOVG: das Verhältnis zum Verstorbenen. -/
inductive Kind where
  | ehelich
  /-- Uneheliches Kind oder Stiefkind; `gesorgt`: der Verstorbene sorgte für den Unterhalt (§ 40 Abs 1 Z 1). -/
  | unehelichOderStief (gesorgt : Bool)
  /-- Wahl- oder Pflegekind; `unentgeltlichBisTod`: er sorgte bis zum Ableben für die unentgeltliche Pflege (Z 2). -/
  | wahlOderPflege (unentgeltlichBisTod : Bool)
  deriving DecidableEq, Repr

/-- § 39 und § 40 Abs 1 KOVG: Gehört das Kind zum Kreis der Waisen?
@key 10008166/p39
@key 10008166/p40/abs1 -/
def istWaise : Kind → Bool
  | .ehelich => true
  | .unehelichOderStief g => g
  | .wahlOderPflege u => u

/-- § 40 Abs 1: nur mit Sorge um den Unterhalt bzw. die Pflege. -/
theorem waisenkreis_beispiele :
    istWaise .ehelich = true ∧ istWaise (.unehelichOderStief true) = true ∧ istWaise (.unehelichOderStief false) = false ∧
    istWaise (.wahlOderPflege true) = true ∧ istWaise (.wahlOderPflege false) = false := by decide

/-- § 39 bis § 41 KOVG: die Lage der Waise am Stichtag. `ausbildung`: Voraussetzungen des § 41 Abs 1 Z 1;
`gebrechen`: die der Z 2; `antrag`: Antrag auf Leistung nach Vollendung des 18. Lebensjahres (§ 41 Abs 1);
`jeVerheiratetMitUnterhalt`: war irgendwann verehelicht (oder in eingetragener Partnerschaft, § 111 Abs 2) und daraus gegen
den Ehegatten oder Partner unterhaltsberechtigt; der Anspruch ist dann erloschen (§ 41 Abs 2) und lebt durch eine Scheidung
nicht wieder auf. -/
structure Waise where
  kind : Kind
  geburt : Datum
  ausbildung : Bool
  gebrechen : Bool
  antrag : Bool
  jeVerheiratetMitUnterhalt : Bool
  deriving DecidableEq, Repr

/-- § 34, § 39 bis 41 und § 43 KOVG: Sind die Voraussetzungen der Waisenrente am Stichtag erfüllt? Das ist nicht das Ende der
Zahlung: Fällt eine weg, wird bis zum Monatsende gezahlt (§ 52 Abs 3, `Leistungsbeginn.gezahltNachWegfall`). `tod` ist
`Witwenrente.todZaehlt` (§ 43 wie § 36 für Schwerbeschädigte). `none` vor dem 1. 1. 2002 (Fassung des § 43) und vor der
Geburt.
@key 10008166/p41/abs1/z1
@key 10008166/p41/abs1/z2
@key 10008166/p41/abs2
@key 10008166/p43 -/
def voraussetzungenErfuellt (stichtag : Datum) (tod : Bool) (w : Waise) : Option Bool :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ || Datum.lt stichtag w.geburt then none
  else some (
    tod && istWaise w.kind && !w.jeVerheiratetMitUnterhalt &&
      (!Datum.vollendetAmAnfang w.geburt stichtag 18 ||
        (w.antrag && ((w.ausbildung && !Datum.vollendetAmAnfang w.geburt stichtag 27) || w.gebrechen))))

/-- Geboren am 15. 5. 2008, sonst nichts. -/
def musterWaise : Waise :=
  { kind := .ehelich, geburt := ⟨2008, 5, 15⟩, ausbildung := false, gebrechen := false, antrag := false,
    jeVerheiratetMitUnterhalt := false }

/-- § 39 und § 41 Abs 1: beide Seiten von 18 und 27. -/
theorem kovg_waisen_alter_grenzen :
    voraussetzungenErfuellt ⟨2026, 5, 14⟩ true musterWaise = some true ∧ voraussetzungenErfuellt ⟨2026, 5, 15⟩ true musterWaise = some false ∧
    voraussetzungenErfuellt ⟨2026, 5, 15⟩ true { musterWaise with ausbildung := true, antrag := true } = some true ∧
    voraussetzungenErfuellt ⟨2026, 5, 15⟩ true { musterWaise with ausbildung := true } = some false ∧
    voraussetzungenErfuellt ⟨2035, 5, 14⟩ true { musterWaise with ausbildung := true, antrag := true } = some true ∧
    voraussetzungenErfuellt ⟨2035, 5, 15⟩ true { musterWaise with ausbildung := true, antrag := true } = some false ∧
    voraussetzungenErfuellt ⟨2026, 5, 14⟩ false musterWaise = some false ∧ voraussetzungenErfuellt ⟨2001, 12, 31⟩ true musterWaise = none := by decide

/-- § 41 Abs 1 mit § 52 Abs 3: Wird ein Kind 18 (ohne Ausbildung und Antrag), wird bis zum Ende dieses Monats gezahlt. Geboren
am Tag vor Monatsende, am Monatsletzten und am Monatsersten (dort vollendet es das Jahr mit dem Vormonat, Annahme 1). -/
theorem kovg_waisenrente_bis_monatsende :
    voraussetzungenErfuellt ⟨2026, 5, 31⟩ true musterWaise = some false ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 5, 31⟩ (Datum.vortag ⟨2026, 5, 15⟩) = some true ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 6, 1⟩ (Datum.vortag ⟨2026, 5, 15⟩) = some false ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 5, 31⟩ (Datum.vortag ⟨2026, 5, 30⟩) = some true ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 6, 1⟩ (Datum.vortag ⟨2026, 5, 31⟩) = some false ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 6, 1⟩ (Datum.vortag ⟨2026, 6, 1⟩) = some false := by decide

/-- § 41 Abs 1 Z 2: Mit Gebrechen und Antrag gibt es keine Altersgrenze. -/
theorem gebrechen_ohne_hoechstalter :
    voraussetzungenErfuellt ⟨2080, 1, 1⟩ true { musterWaise with gebrechen := true, antrag := true } = some true := by decide

/-- § 41 Abs 2: Die Verehelichung ohne Unterhaltsanspruch lässt den Anspruch bestehen, mit Unterhaltsanspruch erlischt er. -/
theorem ehe_ohne_unterhalt :
    voraussetzungenErfuellt ⟨2026, 1, 1⟩ true musterWaise = some true ∧
    voraussetzungenErfuellt ⟨2026, 1, 1⟩ true { musterWaise with jeVerheiratetMitUnterhalt := true } = some false := by decide

/-! ## Höhe (§ 42) -/

/-- § 42 Abs 1 KOVG mit den Anmerkungen des RIS: Waisenrente in Cent bei der Erstfestsetzung; `none` für andere Jahre als 2025
bis 2027 (2027: BGBl. II Nr. 409/2026, Art. I § 2 Z 9) und, seit § 113j gilt, außer bei der Erstfestsetzung.
@key 10008166/p42/abs1 -/
def renteCent (stichtag : Datum) (erstfestsetzung doppelwaise : Bool) : Option Nat :=
  if !erstfestsetzung && Datum.le zeitpunkt stichtag then none
  else if stichtag.jahr = 2025 then some (if doppelwaise then 27470 else 13800)
  else if stichtag.jahr = 2026 then some (if doppelwaise then 28210 else 14170)
  else if stichtag.jahr = 2027 then some (if doppelwaise then 29170 else 14650)
  else none

/-- § 42 Abs 1: 141,70 € und 282,10 € im Jahr 2026. -/
theorem beitraege_2026 :
    renteCent ⟨2026, 1, 1⟩ true false = some 14170 ∧ renteCent ⟨2026, 1, 1⟩ true true = some 28210 ∧
    renteCent ⟨2026, 1, 1⟩ false false = none ∧ renteCent ⟨2028, 1, 1⟩ true false = none := by decide

/-- § 42 Abs 1 nach der Verordnung BGBl. II Nr. 409/2026: Am 31. Dezember 2026 gelten die Beträge 2026, ab 1. Jänner 2027
146,50 € und 291,70 €. -/
theorem kovg_waisenrente_jahreswechsel_2027 :
    renteCent ⟨2026, 12, 31⟩ true false = some 14170 ∧ renteCent ⟨2027, 1, 1⟩ true false = some 14650 ∧
    renteCent ⟨2027, 1, 1⟩ true true = some 29170 ∧ renteCent ⟨2027, 1, 1⟩ false true = none := by decide

/-- § 42 Abs 2 KOVG (ausgewiesen, die Funktion ist nur `min`): Bei mehreren Ansprüchen gebührt nur eine Waisenrente.
@key 10008166/p42/abs2 -/
def anzahlRenten (ansprueche : Nat) : Nat := min ansprueche 1

/-- § 42 Abs 2: zwei Ansprüche, eine Rente. -/
theorem nur_eine_waisenrente : anzahlRenten 2 = 1 ∧ anzahlRenten 0 = 0 := by decide

/-- § 42 Abs 3 KOVG: die Einkommensgrenze in Cent: 52 vH des Richtsatzes, bei Doppelwaisen 78 vH, auf 10 Cent gerundet. -/
def grenzeCent (richtsatz : Nat) (doppelwaise : Bool) : Nat :=
  (richtsatz * (if doppelwaise then 78 else 52) / 100 + 5) / 10 * 10

/-- § 42 Abs 3 KOVG: die Erhöhung in Cent. Sie gebührt der Waise, die nach dem 18. Lebensjahr wegen Selbsterhaltungsunfähigkeit
nach § 41 Abs 1 die Rente bezieht (`ueberAchtzehn`), und jeder Doppelwaise, soweit das Einkommen die Grenze nicht erreicht.
Sonst `some 0`. `none` vor dem 1. 1. 2002 und, seit § 113j gilt, außer bei der Erstfestsetzung. Lesart: Z 1 und Z 2 des § 41 Abs 1 sind beide „Selbsterhaltungsunfähigkeit“.
@key 10008166/p42/abs3
@key 10008166/p42/abs3/z1
@key 10008166/p42/abs3/z2 -/
def erhoehungCent (stichtag : Datum) (erstfestsetzung ueberAchtzehn doppelwaise : Bool) (richtsatz einkommen : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ || (!erstfestsetzung && Datum.le zeitpunkt stichtag) then none
  else some (if ueberAchtzehn || doppelwaise then runden10 (grenzeCent richtsatz doppelwaise - einkommen) else 0)

/-- § 42 Abs 3 mit angenommenem Richtsatz 1 300 €: Grenzen 676 € (einfach) und 1 014 € (doppelt). -/
theorem kovg_erhoehung_beispiele :
    erhoehungCent ⟨2026, 1, 1⟩ true true false 130000 50000 = some 17600 ∧
    erhoehungCent ⟨2026, 1, 1⟩ true false false 130000 0 = some 0 ∧
    erhoehungCent ⟨2026, 1, 1⟩ true false true 130000 50000 = some 51400 ∧
    erhoehungCent ⟨2026, 1, 1⟩ true true true 130000 101400 = some 0 ∧
    erhoehungCent ⟨2026, 1, 1⟩ false true false 130000 0 = none := by decide

/-- § 42 Abs 1: die Beträge 2025. -/
theorem kovg_waisenrente_2025 :
    renteCent ⟨2025, 12, 31⟩ true false = some 13800 ∧ renteCent ⟨2025, 12, 31⟩ true true = some 27470 := by decide

end AustrianLawLean.KOVG.Waisenrente
