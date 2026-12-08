import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Umlage der Landarbeiterkammern (Landesrecht): Höchstsätze auf die Krankenversicherungs-Beitragsgrundlage

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026 (gleichlautend mit dem Abruf vom 8. Dezember), CC BY 4.0. Die Paragraphenfassungen lauten im RIS zum 1. Jänner 2027 und zum 1. Jänner 2028 gleich. Gelesen sind die Bestimmungen über die Kammerumlage (Kammerbeitrag) der Landarbeiterkammern von **sieben Ländern** (Burgenland und Wien: keine Landarbeiterkammer im RIS, siehe unten); **keine Vollständigkeitsbehauptung**. Die Hundertsätze
beschließen die Vollversammlungen und stehen nicht im RIS; das Modell prüft nur gegen die gesetzlichen Höchstsätze. Die gelesenen Bestimmungen (RIS-Dokumentnummern):

| Land | Gesetz, Bestimmung | RIS-Dokument |
|---|---|---|
| Kärnten | Landarbeiterkammergesetz 1979, § 34 Kammerumlage | `LKT40009393` |
| Niederösterreich | NÖ Landarbeiterkammergesetz, § 30 Kammerbeiträge | `LNO40009378` |
| Oberösterreich | Oö. Landarbeiterkammergesetz 1996, § 50 Kammerumlage | `LOO40015626` |
| Salzburg | Salzburger Landarbeiterkammergesetz 2000, § 40 Kammerumlage | `LSB40015693` |
| Steiermark | Steiermärkisches Landarbeiterkammergesetz 1991, § 27 Kammerbeiträge | `LST40005089` |
| Tirol | Tiroler Landwirtschaftskammer- und Landarbeiterkammergesetz, § 51 Umlage der Landarbeiterkammer | `LTI40044717` |
| Vorarlberg | Landwirtschaftskammergesetz, § 27 Abs 3 (Beiträge der Sektion der land- und forstwirtschaftlichen Dienstnehmer) | `LVB40008606` |

**Burgenland und Wien:** Die Suche im Landesrecht (Suchworte „Landarbeiterkammer“, „Landarbeiterkammergesetz“, „Landarbeiter“, `--land Burgenland` und `--land Wien`, konsolidiertes Landesrecht und Landesgesetzblatt) fand keine Norm über eine Landarbeiterkammer; gefunden
wurden nur das Burgenländische Landarbeitsrechtsorganisationsgesetz 2022 und Wiener Verordnungen und Berufsausbildungsordnungen ohne Bezug zur Umlage. Die Länder haben nach Wegweisern (Austria-Forum, Arbeiterkammer Wien; keine Belege) keine Landarbeiterkammer errichtet; die land- und
forstwirtschaftlichen Arbeitnehmer gehören dort der Arbeiterkammer an. Im RIS stützt das nur mittelbar § 10 Abs 2 Z 6 AKG: Land- und forstwirtschaftliche Arbeiter und Angestellte gehören der Arbeiterkammer nicht an, „unbeschadet des § 101 Abs. 2“; nach dieser Übergangsbestimmung bleibt die
„sich aus dem Verfassungsgesetz vom 12. Oktober 1945, StGBl. Nr. 196, in Verbindung mit dem Arbeiterkammergesetz, StGBl. Nr. 95/1945, ergebende Zugehörigkeit von land- und forstwirtschaftlichen Arbeitnehmern zur Arbeiterkammer […] unberührt“. Das Modell gibt für beide Länder `none` (keine
Landarbeiterkammerumlage im RIS gefunden), nicht „keine Umlage“: Die Arbeiterkammerumlage (`AKG.Umlage`) kommt dort in Betracht.

Zitate:
* **Kärnten, § 34 Abs 2 (`LKT40009393`):** „Bemessungsgrundlage der Kammerumlage ist das krankenversicherungspflichtige Entgelt. Die Höhe der Umlage bestimmt die Vollversammlung. Ist eine höhere Umlage als 3/4 Prozent der Bemessungsgrundlage erforderlich, muß die Zustimmung der Landesregierung eingeholt werden, welche
  bis zu 1 1/2 Prozent der Bemessungsgrundlage die Zustimmung erteilen kann.“
* **Niederösterreich, § 30 Abs 1 und 2 (`LNO40009378`):** „Die NÖ Landarbeiterkammer hat von den Kammerzugehörigen, mit Ausnahme der Lehrlinge und der Kammerzugehörigen gemäß § 2 Abs. 2, einen Beitrag einzuheben, dessen Höhe von der Vollversammlung festzusetzen ist und der höchstens ein Prozent der Beitragsgrundlage nach
  Abs. 2 betragen darf.“ „Die Beitragsgrundlage bildet das aus einem die Kammerzugehörigkeit begründenden Dienstverhältnis erzielte krankenversicherungspflichtige Entgelt.“
* **Oberösterreich, § 50 Abs 1 und 2 (`LOO40015626`):** „Die Kammerumlage ist von allen Mitgliedern zu entrichten. Ausgenommen davon sind Lehrlinge, Arbeitslose gemäß § 3 Abs. 1 und Personen in Karenz.“ „Die Höhe der Umlage ist von der Vollversammlung festzusetzen. Sie darf höchstens 1% der für die gesetzliche Krankenversicherung
  der Allgemeinen Sozialversicherung geltenden allgemeinen Beitragsgrundlage betragen, wobei jeweils nur das Einkommen aus dem die Mitgliedschaft zur Landarbeiterkammer begründenden Dienstverhältnis bis zur Höchstbeitragsgrundlage heranzuziehen ist.“
* **Salzburg, § 40 Abs 1 und 2 (`LSB40015693`):** „Die Kammerumlage ist von allen Mitgliedern der Landarbeiterkammer, die in einem aufrechten Dienstverhältnis beschäftigt sind, mit Ausnahme der Lehrlinge zu entrichten.“ „Die Höhe der Umlage ist von der Vollversammlung festzusetzen. Sie darf höchstens 1 % der für die gesetzliche
  Krankenversicherung geltenden allgemeinen Beitragsgrundlage betragen. Als Berechnungsbasis ist nur das Einkommen aus dem die Mitgliedschaft zur Landarbeiterkammer begründenden Dienstverhältnis bis zur Höchstbeitragsgrundlage heranzuziehen.“
* **Steiermark, § 27 Abs 1 (`LST40005089`):** „Die Steiermärkische Landarbeiterkammer erhebt von den Kammerzugehörigen Beiträge, deren Höhe alljährlich für das folgende Finanzjahr von der Vollversammlung festgesetzt wird und höchstens 1 Prozent der Beitragsgrundlage betragen darf. Die Beitragsgrundlage bildet das der Beitragsbemessung
  für die gesetzliche Krankenversicherung zugrundeliegende Einkommen.“
* **Tirol, § 51 Abs 1 und 2 (`LTI40044717`):** „Die Kammerumlage ist von den Mitgliedern nach § 32 zu entrichten. Sie besteht in einem mit Beschluss der Vollversammlung festzusetzenden Hundertsatz der für die gesetzliche Krankenversicherung geltenden Beitragsgrundlage. Die Umlage darf 1 v. H. der Beitragsgrundlage nicht übersteigen.“
  Ausgenommen sind unter anderem „Dienstnehmer, die sich als Lehrling oder in sonstiger Weise nach dem Tiroler land- und forstwirtschaftlichen Berufsausbildungsgesetz 2000, LGBl. Nr. 32, in der jeweils geltenden Fassung, oder nach anderen Ausbildungsvorschriften in der Berufsausbildung befinden“.
* **Vorarlberg, § 27 Abs 3 (`LVB40008606`):** „Die Beiträge der Berufsangehörigen gemäß § 5 Abs. 2 lit. a bis d sind von der Sektion der land- und forstwirtschaftlichen Dienstnehmer alljährlich in einem Prozentsatz der für die gesetzliche Krankenversicherung maßgeblichen Bemessungsgrundlage festzusetzen. Er darf 1 v.H. der Bemessungsgrundlage nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung gelesen (Suche nach den Landesnormen: kein Treffer in der Rechtsprechung des VwGH und VfGH zu diesen Bestimmungen; nicht erschöpfend geprüft).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **In sechs Ländern höchstens ein Prozent, in Kärnten 0,75 Prozent (`hoechstsatz_tabelle`, `kaernten_zustimmung`):** Kärnten lässt mit Zustimmung der Landesregierung bis 1,5 Prozent zu, also mehr als in jedem anderen gelesenen Land. Die Arbeiterkammerumlage beträgt höchstens 0,5 Prozent (`AKG.Umlage.hoechstBp`); die
  Landarbeiterkammern können das Doppelte und mehr verlangen.
* **Auf der Höchstbeitragsgrundlage 2026 sind ein Prozent höchstens 69,30 Euro im Monat (`hoechst_2026`).**

**Annahmen:** (1) Beträge in Cent, Sätze in Basispunkten (1 Prozent sind 100). (2) Lesart: Die Beitragsgrundlage ist in allen sieben Ländern die allgemeine Beitragsgrundlage der Krankenversicherung bis zur Höchstbeitragsgrundlage (`ASVG.Beitragsgrundlage.beitragsgrundlageMonat`); nur in Oberösterreich und Salzburg steht die
Höchstbeitragsgrundlage ausdrücklich, in den übrigen Ländern folgt sie aus dem Anknüpfen an die Beitragsgrundlage der Krankenversicherung. (3) Beträge werden auf Cent abgerundet.

## Nicht modelliert

* Die Ausnahmen von der Umlagepflicht (Lehrlinge, Arbeitslose, Karenz; die gelesenen Bestimmungen nennen sie ungleich), die Einhebung durch die Krankenversicherungsträger und die Haftung der Dienstgeber, Burgenland und Wien (keine Landarbeiterkammer im RIS), die tatsächlichen Umlagesätze.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LWKammer.Landarbeiterkammer

open ASVG.Beitragsgrundlage

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Der Höchstsatz der Umlage in Basispunkten der Beitragsgrundlage nach dem gelesenen Landesrecht; `none`: keine Landarbeiterkammer im RIS gefunden (Burgenland, Wien). Kärnten: 75 (3/4 Prozent) ohne Zustimmung der Landesregierung. -/
def hoechstsatz : Land → Option Nat
  | .kaernten => some 75
  | .niederoesterreich => some 100
  | .oberoesterreich => some 100
  | .salzburg => some 100
  | .steiermark => some 100
  | .tirol => some 100
  | .vorarlberg => some 100
  | .burgenland => none
  | .wien => none

/-- Kärnten: mit Zustimmung der Landesregierung bis 1 1/2 Prozent (150 Basispunkte). -/
def kaerntenMitZustimmung : Nat := 150

/-- Ist ein Beschluss (Satz in Basispunkten) im Rahmen des gelesenen Landesrechts zulässig? `zustimmung`: in Kärnten hat die Landesregierung einer höheren Umlage zugestimmt; `none`: keine Landarbeiterkammer im RIS gefunden (Burgenland, Wien). -/
def zulaessig (l : Land) (bp : Nat) (zustimmung : Bool) : Option Bool :=
  match hoechstsatz l with
  | none => none
  | some m =>
    match l with
    | .kaernten => some (decide (bp ≤ m) || (zustimmung && decide (bp ≤ kaerntenMitZustimmung)))
    | _ => some (decide (bp ≤ m))

/-- Die Umlage eines vollen Kalendermonats in Cent: `bp` Basispunkte der Beitragsgrundlage (laufendes Entgelt bis zur Höchstbeitragsgrundlage `hbgTag` mal 30). -/
def umlage (bp hbgTag : Nat) (e : Entgelt) : Nat := beitrag (beitragsgrundlageMonat hbgTag e) bp

/-! ## Sätze -/

/-- Die gelesenen Höchstsätze: ein Prozent in Niederösterreich, Oberösterreich, Salzburg, Steiermark, Tirol und Vorarlberg, 0,75 Prozent in Kärnten (Definitionssatz, ausgewiesen: setzt die Tabelle ein); Burgenland und Wien: keine Landarbeiterkammer im RIS gefunden. -/
theorem hoechstsatz_tabelle :
    hoechstsatz .kaernten = some 75 ∧ hoechstsatz .niederoesterreich = some 100 ∧ hoechstsatz .oberoesterreich = some 100 ∧
    hoechstsatz .salzburg = some 100 ∧ hoechstsatz .steiermark = some 100 ∧ hoechstsatz .tirol = some 100 ∧
    hoechstsatz .vorarlberg = some 100 ∧ hoechstsatz .burgenland = none ∧ hoechstsatz .wien = none := by
  decide

/-- Kärnten: 0,75 Prozent ohne Zustimmung der Landesregierung, mit Zustimmung bis 1,5 Prozent, nie darüber; in Tirol 1 Prozent, 1,01 Prozent nicht; Burgenland: keine Landarbeiterkammer im RIS gefunden. -/
theorem kaernten_zustimmung :
    zulaessig .kaernten 75 false = some true ∧ zulaessig .kaernten 76 false = some false ∧
    zulaessig .kaernten 150 true = some true ∧ zulaessig .kaernten 151 true = some false ∧
    zulaessig .tirol 100 false = some true ∧ zulaessig .tirol 101 false = some false ∧
    zulaessig .burgenland 50 false = none := by
  decide

/-- In allen gelesenen Ländern außer Kärnten ist jeder Satz bis ein Prozent zulässig (Definitionssatz, ausgewiesen: entfaltet `zulaessig`). -/
theorem ein_prozent_zulaessig (l : Land) (m : Nat) (h : hoechstsatz l = some m) (hk : l ≠ .kaernten) (bp : Nat) (hb : bp ≤ m) :
    zulaessig l bp false = some true := by
  cases l <;> simp_all [zulaessig, hoechstsatz]

/-- Mehr Entgelt führt nie zu einer niedrigeren Umlage. -/
theorem umlage_monoton (bp hbgTag : Nat) {e e' : Entgelt} (h : e.laufend ≤ e'.laufend) : umlage bp hbgTag e ≤ umlage bp hbgTag e' := by
  unfold umlage beitrag beitragsgrundlageMonat
  exact Nat.div_le_div_right (Nat.mul_le_mul_right bp (beitragsgrundlage_monoton hbgTag 30 e e' h).1)

/-- Auf der Höchstbeitragsgrundlage 2026 (6 930 Euro im Monat) sind ein Prozent 69,30 Euro; bei 3 000 Euro 30,00 Euro; darüber bleibt es bei 69,30 Euro. -/
theorem hoechst_2026 :
    umlage 100 hbgTag2026 ⟨693000, 0⟩ = 6930 ∧ umlage 100 hbgTag2026 ⟨300000, 0⟩ = 3000 ∧ umlage 100 hbgTag2026 ⟨900000, 0⟩ = 6930 := by
  decide

end AustrianLawLean.LWKammer.Landarbeiterkammer
