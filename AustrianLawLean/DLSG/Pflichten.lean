import AustrianLawLean.DLSG.Geltungsbereich
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Dienstleistungsscheckgesetz: Frist zur Einreichung der Schecks und Verwaltungsübertretung (§§ 3, 10 DLSG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Dienstleistungsscheckgesetz (DLSG), BGBl. I Nr. 45/2005,
Gesetzesnummer `20004105`: § 3 (`NOR40210866`, in Kraft seit 1. Jänner 2020), § 10 (`NOR40064831`, in Kraft seit 1. Jänner 2006).

Zitate:
* **§ 3 Abs 2 DLSG:** „Der Arbeitnehmer hat die in einem Kalendermonat erhaltenen Dienstleistungsschecks spätestens bis zum
  Ablauf des nächsten Kalendermonates der Österreichischen Gesundheitskasse zu übermitteln.“
* **§ 10 DLSG:** „Wer als Arbeitgeber ein Arbeitsverhältnis im Sinne des § 1 Abs. 1 mit einem Arbeitnehmer, der nicht gemäß § 1
  Abs. 2 arbeitsberechtigt ist, eingeht, begeht eine Verwaltungsübertretung. Bei erstmaliger Übertretung ist der Arbeitgeber von
  der Bezirksverwaltungsbehörde unter Hinweis auf die Rechtswidrigkeit seines Verhaltens mit Bescheid zu ermahnen und von einer
  Strafe abzusehen. Bei jeder weiteren Übertretung ist der Arbeitgeber von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu
  200 Euro zu bestrafen. § 28 des Ausländerbeschäftigungsgesetzes (AuslBG), BGBl. Nr. 218/1975, ist auf solche
  Verwaltungsübertretungen nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "DLSG §1"` (VwGH, 3 Rechtssätze), siehe `DLSG.Geltungsbereich`; Justiz 0 Treffer.

* **VwGH 20. 3. 2019, Ro 2018/09/0007** (ECLI:AT:VWGH:2019:RO2018090007.J02), wörtlich: „Da § 10 DLSG 2006 nur das Eingehen
  eines Arbeitsverhältnisses nach § 1 Abs. 1 DLSG 2006 (mit einem Arbeitnehmer, der nicht nach § 1 Abs. 2 DLSG 2006
  arbeitsberechtigt ist) erfasst und von einer Strafbarkeit nach § 28 AuslBG ausnimmt, ist die Anwendung dieser privilegierten
  Strafbestimmung ausgeschlossen und eine Übertretung nach § 28 AuslBG zu prüfen.“ Das geht über den Wortlaut hinaus: Fällt das
  Arbeitsverhältnis nicht unter § 1 Abs 1 (dort: Bauarbeiten außen, J01), gilt die Privilegierung nicht. Das Modell setzt das in
  `folge` um (Rechtsprechungssatz `ausserhalb_abs1_ist_auslbg`); die Übertragung auf jedes fehlende übrige Merkmal (nicht nur die
  Haushaltstypik, die der Rechtssatz entscheidet) ist **Analogie**.

## Spannungen

### Wortlaut „Arbeitsverhältnis im Sinne des § 1 Abs 1 mit einem Arbeitnehmer, der nicht arbeitsberechtigt ist“
**Art:** Höchstgericht

**Wortlaut:** § 1 Abs 1 DLSG „von arbeitsberechtigten Arbeitnehmern“ (`NOR40064822`); § 10 DLSG „ein Arbeitsverhältnis im Sinne
des § 1 Abs. 1 mit einem Arbeitnehmer, der nicht gemäß § 1 Abs. 2 arbeitsberechtigt ist“ (`NOR40064831`)

**Rechtsprechung:** VwGH Ro 2018/09/0007, 20. 3. 2019: „§ 10 DLSG 2006 [erfasst] nur das Eingehen eines Arbeitsverhältnisses
nach § 1 Abs. 1 DLSG 2006 (mit einem Arbeitnehmer, der nicht nach § 1 Abs. 2 DLSG 2006 arbeitsberechtigt ist)“

**Modell:** Wörtlich ist § 10 leer, denn ein Arbeitsverhältnis „im Sinne des § 1 Abs. 1“ setzt Arbeitsberechtigung voraus. Das
Modell liest § 10 (wie der VwGH) so, dass alle übrigen Merkmale des § 1 Abs 1 gemeint sind (Eingabe `uebrigeMerkmale`, Lesart).

## Befunde

* **Die Frist läuft bis zum Ende des Folgemonats (`beispiel_frist`):** Wer den Scheck am 31. Jänner 2026 erhält, muss ihn bis
  28. Februar 2026 einreichen (28 Tage), wer ihn am 1. Dezember 2026 erhält, bis 31. Jänner 2027 (61 Tage). Der Tag der
  Einreichung spielt innerhalb eines Monats keine Rolle (`frist_gleich_im_monat`).
* **Die Frist ist inklusive (`rechtzeitig_grenze`):** Am letzten Tag des Folgemonats ist es noch rechtzeitig, am nächsten Tag
  nicht mehr (Lesart: „Ablauf des nächsten Kalendermonates“ endet mit dem letzten Tag).
* **Beim ersten Mal nur Ermahnung, danach bis 200 Euro (`beispiel_folgen`):** Wer erstmals einen nicht arbeitsberechtigten
  Arbeitnehmer beschäftigt, wird ermahnt und nicht bestraft; jede weitere Übertretung kostet bis zu 200 Euro. Ist der
  Arbeitnehmer arbeitsberechtigt, liegt keine Übertretung vor (`arbeitsberechtigt_keine_uebertretung`).
* **Außerhalb des Gesetzes gilt § 28 AuslBG (`ausserhalb_abs1_ist_auslbg`, Rechtsprechungssatz, VwGH Ro 2018/09/0007):** Wer
  eine nicht haushaltstypische Arbeit mit einem nicht Arbeitsberechtigten vereinbart, wird nicht nach § 10 DLSG behandelt, auch nicht
  „milder“; das Modell zeigt dann nur den Verweis auf § 28 AuslBG (`auslbgPruefen`), ohne ihn zu berechnen.
* **Feststehend schlägt offen (`folge_monoton`):** Die Folge ist in der Wertung „übrige Merkmale“ monoton; ist der
  Arbeitnehmer berechtigt, ist sie auch bei offener Wertung entschieden.

## Lesarten

* **„Erstmalig“ (Lesart):** Erstmalig ist eine Übertretung, wenn der Arbeitgeber bisher keine Übertretung nach § 10 begangen hat
  (`bisherigeUebertretungen = 0`). Wann eine frühere Übertretung zählt (Bescheid, Rechtskraft), sagt das Gesetz nicht.
* **Frist (Lesart):** „Ablauf des nächsten Kalendermonates“ ist der letzte Tag des Kalendermonats, der auf den Monat des
  Erhalts folgt; die Übermittlung am letzten Tag ist rechtzeitig. Bei mehreren Schecks in einem Monat gilt die Frist für alle gleich.

## Nicht modelliert

* Die Mitwirkungsfrist von 14 Tagen (§ 8), weil das Gesetz den Beginn der Frist nicht nennt; die Prüfung der
  Arbeitsberechtigung durch das AMS (§ 9) und die übrigen Pflichten des Arbeitgebers (§ 2 Abs 1, 2, 4 bis 7).
* Die Höhe der Geldstrafe im Einzelfall (Ermessen bis 200 Euro), das Verwaltungsstrafverfahren (VStG), die Zuständigkeit.
* Der Fall mehrerer Arbeitnehmer in einer Übertretung und das Zusammentreffen mit § 28 AuslBG bei Arbeitnehmern außerhalb des § 1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DLSG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Frist zur Übermittlung der Schecks (§ 3 Abs 2) -/

/-- § 3 Abs 2 DLSG: Der letzte Tag der Frist für Schecks, die am Tag `erhalten` empfangen wurden: der letzte Tag des
    Kalendermonats, der auf den Monat des Erhalts folgt (Lesart, siehe Dateikopf). -/
def uebermittlungsfrist (erhalten : Datum) : Datum :=
  vortag (plusMonate ⟨erhalten.jahr, erhalten.monat, 1⟩ 2)

/-- § 3 Abs 2 DLSG: Ist die Übermittlung am Tag `abgabe` für am Tag `erhalten` empfangene Schecks rechtzeitig? -/
def rechtzeitig (erhalten abgabe : Datum) : Bool := le erhalten abgabe && le abgabe (uebermittlungsfrist erhalten)

/-- Ausgewiesen (entfaltet die Definition): Innerhalb desselben Kalendermonats ist der Tag des Erhalts für die Frist ohne
    Bedeutung. -/
theorem frist_gleich_im_monat (j m t t' : Nat) :
    uebermittlungsfrist ⟨j, m, t⟩ = uebermittlungsfrist ⟨j, m, t'⟩ := rfl

/-- Beispiele (Nicht-Leerheit, Rechnung): Frist für Schecks vom 31. Jänner 2026: 28. Februar 2026 (28 Tage); vom
    1. Dezember 2026: 31. Jänner 2027 (61 Tage); vom 15. Jänner 2028: 29. Februar 2028 (Schaltjahr). -/
theorem beispiel_frist :
    uebermittlungsfrist ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ ∧
    toTag (uebermittlungsfrist ⟨2026, 1, 31⟩) = toTag ⟨2026, 1, 31⟩ + 28 ∧
    uebermittlungsfrist ⟨2026, 12, 1⟩ = ⟨2027, 1, 31⟩ ∧
    toTag (uebermittlungsfrist ⟨2026, 12, 1⟩) = toTag ⟨2026, 12, 1⟩ + 61 ∧
    uebermittlungsfrist ⟨2028, 1, 15⟩ = ⟨2028, 2, 29⟩ := by
  decide

/-- **Satz (Grenze beidseitig):** Für Schecks vom 15. März 2026 ist die Übermittlung am 30. April 2026 noch rechtzeitig,
    am 1. Mai 2026 nicht mehr; vor dem Ende des Erhaltsmonats ist sie es ebenso. -/
theorem rechtzeitig_grenze :
    rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 30⟩ = true ∧ rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 1⟩ = false ∧
    rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ = true := by
  decide

/-! ## Verwaltungsübertretung (§ 10) -/

/-- Die Folge für den Arbeitgeber nach § 10 DLSG. -/
inductive Folge where
  /-- Keine Verwaltungsübertretung nach § 10 (der Arbeitnehmer ist arbeitsberechtigt). -/
  | keineUebertretung
  /-- Erstmalige Übertretung: Ermahnung mit Bescheid, Absehen von der Strafe (§ 10 Satz 2). -/
  | ermahnung
  /-- Jede weitere Übertretung: Geldstrafe bis zu diesem Höchstbetrag in Cent (§ 10 Satz 3). -/
  | geldstrafeBis (hoechstbetragCent : Nat)
  /-- Das Arbeitsverhältnis fällt nicht unter § 1 Abs 1: § 10 gilt nicht, § 28 AuslBG ist zu prüfen (VwGH Ro 2018/09/0007). -/
  | auslbgPruefen
  /-- Nicht entschieden: ob die übrigen Merkmale des § 1 Abs 1 vorliegen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Folge := Verfeinerbar.flach Folge.offen

/-- Der Höchstbetrag der Geldstrafe nach § 10 Satz 3 DLSG: 200 Euro in Cent. -/
def geldstrafeHoechst : Nat := 20000

/-- § 10 DLSG: Die Folge für den Arbeitgeber. `arbeitsberechtigt`: der Arbeitnehmer ist nach § 1 Abs 2 arbeitsberechtigt
    (Tatsache); `uebrigeMerkmale`: die übrigen Merkmale des § 1 Abs 1 liegen vor (Wertung, aus dem Einsatz: `Geltungsbereich.uebrigeMerkmale`; Lesart: die „im Sinne des § 1 Abs. 1“ gelesen
    ohne die Arbeitsberechtigung); `bisherigeUebertretungen`: frühere Übertretungen nach § 10 desselben Arbeitgebers.
    Ist der Arbeitnehmer berechtigt, steht „keine Übertretung“ fest, auch bei offener Wertung. -/
def folge (arbeitsberechtigt : Bool) (uebrigeMerkmale : Wertung) (bisherigeUebertretungen : Nat) : Folge :=
  if arbeitsberechtigt then .keineUebertretung
  else match uebrigeMerkmale with
    | .nein => .auslbgPruefen
    | .offen => .offen
    | .ja => if bisherigeUebertretungen = 0 then .ermahnung else .geldstrafeBis geldstrafeHoechst

/-- **Satz (Monotonie):** Entscheidet man die Wertung „übrige Merkmale“, verfeinert sich die Folge. -/
theorem folge_monoton (b : Bool) (n : Nat) : Monoton (fun w : Wertung => folge b w n) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  rcases h' with rfl | rfl
  · cases b
    · exact Or.inl (by simp [folge])
    · exact Or.inr (by simp [folge])
  · exact Or.inr rfl

/-- **Satz (feststehend schlägt offen):** Bei arbeitsberechtigtem Arbeitnehmer liegt keine Übertretung vor, gleich wie die
    Wertung ausgeht, auch bei offener. -/
theorem arbeitsberechtigt_keine_uebertretung (w : Wertung) (n : Nat) : folge true w n = .keineUebertretung := rfl

/-- **Rechtsprechungssatz (VwGH Ro 2018/09/0007, J02):** Fällt das Arbeitsverhältnis nicht unter § 1 Abs 1 (Wertung
    `nein`), ist auch bei fehlender Arbeitsberechtigung weder Ermahnung noch Geldstrafe nach § 10 die Folge, sondern
    § 28 AuslBG zu prüfen. -/
theorem ausserhalb_abs1_ist_auslbg (n : Nat) : folge false .nein n = .auslbgPruefen := rfl

/-- **Satz (§ 10 Satz 3, Grenze beidseitig):** Die zweite Übertretung ist keine Ermahnung mehr, sondern kostet bis zu 200 Euro;
    die erste ist keine Geldstrafe. -/
theorem ermahnung_dann_geldstrafe :
    folge false .ja 0 = .ermahnung ∧ folge false .ja 1 = .geldstrafeBis 20000 ∧ folge false .ja 7 = .geldstrafeBis 20000 := by
  decide

/-- Beispiele (Nicht-Leerheit, jeder Ausgang): berechtigt, erstmalig, wiederholt, außerhalb des Abs 1 und offen. -/
theorem beispiel_folgen :
    folge true .ja 0 = .keineUebertretung ∧ folge false .ja 0 = .ermahnung ∧
    folge false .ja 3 = .geldstrafeBis geldstrafeHoechst ∧ folge false .nein 0 = .auslbgPruefen ∧
    folge false .offen 0 = .offen := by
  decide

end AustrianLawLean.DLSG.Pflichten
