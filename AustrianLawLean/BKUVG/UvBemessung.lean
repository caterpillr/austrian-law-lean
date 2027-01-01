import AustrianLawLean.ASVG.Rentenaenderung183
import AustrianLawLean.BKUVG.UvAllgemein

/-!
# B-KUVG Unfallversicherung: Bemessungsgrundlage und Neufeststellung der Renten (§§ 93, 93a, 94)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 93 (`NOR40243381`), § 93a (`NOR40211636`), § 94 (`NOR12095574`).

Zitate:
* **§ 93 Abs 1 Satz 2:** „Kürzungen des Gehaltes (des sonstigen monatlichen Bezuges) im Einzelfall auf Grund dienstrechtlicher Vorschriften bleiben außer Betracht.“
* **§ 93 Abs 3:** „Bemessungsgrundlage für die in § 1 Abs. 1 Z. 10 lit. b, 13 und 15 genannten Versicherten ist der Betrag von 188,95 €.“
* **§ 93 Abs 4:** „ändert sich jeweils um den auf eine Dezimalstelle gerundeten Hundertsatz, um den sich der Referenzbetrag nach § 3 Abs. 4 des Gehaltsgesetzes 1956 ändert.“
* **§ 93a Abs 2:** „sofern die Errechnung der Bemessungsgrundlage auf diese Art für die versicherte Person günstiger ist.“
* **§ 94 Abs 1 Satz 2:** „Als wesentlich gilt eine Änderung der Verhältnisse nur, wenn durch sie die Minderung der Erwerbsfähigkeit des Versehrten durch mehr als drei Monate um mindestens 10 vH geändert wird, durch die Änderung ein Rentenanspruch entsteht oder wegfällt (§§ 101, 108 Abs. 1) oder die Schwerversehrtheit entsteht oder wegfällt (§ 103 Abs. 3).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz, Rechtssätze) abgefragt zu §§ 93 (5 Treffer) und 94 (3 Treffer); § 93a nicht mit der richtigen Normbezeichnung abgefragt; VwGH nicht abgefragt. Gelesen sind die
Rechtssatztexte, nicht die Entscheidungen.
* OGH RS0086032 (ECLI:AT:OGH0002:1994:RS0086032): »Die Bemessungsgrundlage nach § 93 Abs 1 B-KUVG ist das Gehalt des Versicherten im Zeitpunkt des Dienstunfalles einschließlich allfälliger in dieser Gesetzesstelle aufgezählten Zulagen.«
* OGH RS0116475 (ECLI:AT:OGH0002:2002:RS0116475): »Die Herabsetzung der Lehrverpflichtung mit geblockter Dienstleistung nach § 213a BDG stellt keine Kürzung des Gehalts im Einzelfall auf Grund dienstrechtlicher Vorschriften im Sinn des § 93 Abs 1 letzter Satz B-KUVG dar«. Deshalb ist bei `bezugsbasis` die Teilbeschäftigung keine Kürzung: sie fließt in das Gehalt ein.
* OGH RS0116476 (ECLI:AT:OGH0002:2002:RS0116476): »Keine analoge Anwendung der Bestimmung des §44 Abs 1 Z 10 ASVG (hinsichtlich der durchaus unterschiedlich geregelten Altersteilzeit) bei einer Herabsetzung der Lehrverpflichtung mit geblockter Dienstleistung nach §213a BDG.«
* OGH RS0116477 (ECLI:AT:OGH0002:2002:RS0116477): die Höhe der Bemessungsgrundlage ist allein nicht feststellungsfähig (Verfahrensfrage, nicht gerechnet).
* OGH RS0104897: keine verfassungsrechtlichen Bedenken gegen § 93 Abs 1.
* OGH RS0084151 (ECLI:AT:OGH0002:1987:RS0084151): Vergleichsmaßstab ist der Tatsachenkomplex der letzten rechtskräftigen Entscheidung. RS0084142: »Eine früher unrichtigen Einschätzung der Minderung der Erwerbsfähigkeit kann nicht im Wege des § 183 Abs 1 ASVG korrigiert werden.« RS0110119 (ECLI:AT:OGH0002:1998:RS0110119): nur eine tatsächliche Änderung durchbricht die Rechtskraft. Das Modell übernimmt das über `ASVG.Rentenaenderung183.wesentlich` (Eingabe tatsaechlich).

## Befunde

* **Die Bemessungsgrundlage ist bei Bundes- und Landesbeamten das Gehalt beim Versicherungsfall samt Zulagen, Nebengebühren zählen nicht (`bkuvg_93_nebengebuehren`).**
* **Wer noch in Ausbildung ist, bekommt ab dem voraussichtlichen Abschluss die Grundlage der gleich Ausgebildeten (`bkuvg_93a_ausbildung`).**
* **Eine Rente wird nur bei einer wesentlichen Änderung neu festgestellt, nach zwei Jahren höchstens einmal im Jahr (`bkuvg_94_wesentlich`).**

## Annahmen und Lesarten

* Beträge in Cent je Monat; die Bemessungsgrundlage ist die des Eintritts des Versicherungsfalles.
* § 93 Abs 4: Der Wortlaut regelt die Rundung des Hundertsatzes (eine Dezimalstelle, hier kaufmännisch), nicht die des Ergebnisses; beide Lesarten (abgerundet, kaufmännisch) werden ausgegeben.
* § 93 Abs 3: Der Betrag von 188,95 € ist der Gesetzeswortlaut; wie hoch er nach den Änderungen nach Abs 4 heute ist, steht nicht im Gesetz und ist nicht ermittelt.
* § 93 Abs 3b: Für Personen nach § 91 Abs 2 ohne Unfallversicherung verweist das Gesetz auf § 181a Abs 2 erster Satz ASVG oder auf § 182 ASVG; welche Regel greift, ist nicht gerechnet (`none`).
* § 93a Abs 2 „entsprechend“: Ab wann die günstigere Berechnung wirkt, wenn keine Ausbildung läuft, sagt der Text nicht; das Modell rechnet nur, welche der beiden Grundlagen günstiger ist.
* Mutationsprüfung: `bkuvg_93_nebengebuehren` ist eine Unabhängigkeitsaussage und bricht an keinem Mutanten.

## Nicht modelliert

* @nicht-modelliert 10008215/p93/abs4/satz2: Verfahrenspflicht, die Renten von Amts wegen mit der neuen Grundlage festzustellen; die Höhe rechnet der Satz davor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93, 93a, 94 B-KUVG (Bemessungsgrundlage, Neufeststellung) | `bkuvg_93_nebengebuehren`, `bkuvg_93_gruppen`, `bkuvg_93a_ausbildung`, `bkuvg_93_aenderung`, `bkuvg_94_wesentlich`

namespace AustrianLawLean.BKUVG.UvBemessung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)
open AustrianLawLean.BKUVG.UvAllgemein (regime)

/-! ## Bemessungsgrundlage (§ 93) -/

/-- Die Bezüge eines Versicherten im Zeitpunkt des Versicherungsfalles (Cent je Monat). -/
structure Bezug where
  /-- Gehalt, sonstiger Bezug oder Entschädigung ohne Kürzung im Einzelfall; bei Wiedereingliederungsteilzeit das Gehalt ohne diese (Abs 1a). -/
  grundbezug : Nat
  /-- Ruhegenussfähige Zulagen, Zulagen mit Anspruch auf Zulage zum Ruhegenuss, Teuerungszulagen. -/
  zulagen : Nat
  /-- Finanzielle Zuwendungen einer (ausgegliederten) Einrichtung. -/
  zuwendungen : Nat
  /-- Anspruchsbegründende Nebengebühren nach dem Pensionsgesetz 1965 (zählen nicht). -/
  nebengebuehren : Nat

/-- § 93 Abs 1 und 1a: Grundbezug samt Zulagen und Zuwendungen; die anspruchsbegründenden Nebengebühren bleiben außer Betracht.
    @key p93/abs1 @key p93/abs1a -/
def bezugsbasis (b : Bezug) : Nat := b.grundbezug + b.zulagen + b.zuwendungen

/-- Befund: Die anspruchsbegründenden Nebengebühren ändern die Grundlage nicht. -/
theorem bkuvg_93_nebengebuehren (g z u a b : Nat) : bezugsbasis ⟨g, z, u, a⟩ = bezugsbasis ⟨g, z, u, b⟩ := rfl

/-- Welche Regel des § 93 die Grundlage bestimmt. -/
inductive Grundlage where
  /-- Abs 1: Bezug samt Zulagen. -/
  | bezug
  /-- Abs 2: Dienstbezug als Ruhegenussermittlungsgrundlage nach dem Bundestheaterpensionsgesetz (Z 3). -/
  | theaterbezug
  /-- Abs 3: der feste Betrag (Z 10 lit b, 13, 15). -/
  | festbetrag
  /-- Abs 3a: Entgelt nach § 49 ASVG im Monat des Versicherungsfalles (Z 17, 21, 22, 39). -/
  | entgeltAsvg
  /-- Abs 3b: Personen nach § 91 Abs 2 ohne Unfallversicherung: §§ 181a Abs 2 oder 182 ASVG. -/
  | asvgKse
  /-- Abs 3c: Personen nach § 7 Abs 3: die letzte Beitragsgrundlage vor der Karenzierung. -/
  | letzteBeitragsgrundlage
  deriving DecidableEq, Repr

/-- § 93 Abs 1 bis 3c: Welche Regel gilt? `z10LitB`: bei Z 10 die lit b; `kseOhneUnfallversicherung`: Person nach § 91 Abs 2 ohne Unfallversicherung; `karenzNach7Abs3`: Person nach § 7 Abs 3. `none` für § 1 Abs 1 Z 25
    bis 37 (§ 117).
    @key p93/abs2 @key p93/abs3a @key p93/abs3b @key p93/abs3c -/
def grundlageArt (nr : Nr) (z10LitB kseOhneUnfallversicherung karenzNach7Abs3 : Bool) : Option Grundlage :=
  if kseOhneUnfallversicherung then some .asvgKse
  else if regime nr ≠ .dieses then none
  else if karenzNach7Abs3 then some .letzteBeitragsgrundlage
  else if nr = .z 3 then some .theaterbezug
  else if nr = .z 13 || nr = .z 15 || (nr = .z 10 && z10LitB) then some .festbetrag
  else if nr = .z 17 || nr = .z 21 || nr = .z 22 || nr = .z 39 then some .entgeltAsvg
  else some .bezug

/-- Befund: Jede Ziffer führt zu ihrer Regel; § 91 Abs 2 geht vor, dann die Karenzierung. -/
theorem bkuvg_93_gruppen :
    grundlageArt (.z 1) false false false = some .bezug ∧ grundlageArt (.z 3) false false false = some .theaterbezug ∧
    grundlageArt (.z 10) true false false = some .festbetrag ∧ grundlageArt (.z 10) false false false = some .bezug ∧
    grundlageArt (.z 13) false false false = some .festbetrag ∧ grundlageArt (.z 15) false false false = some .festbetrag ∧
    grundlageArt (.z 11) false false false = some .bezug ∧
    grundlageArt (.z 17) false false false = some .entgeltAsvg ∧ grundlageArt (.z 21) false false false = some .entgeltAsvg ∧
    grundlageArt (.z 22) false false false = some .entgeltAsvg ∧ grundlageArt (.z 39) false false false = some .entgeltAsvg ∧
    grundlageArt (.z 1) false true false = some .asvgKse ∧ grundlageArt (.z 25) false true false = some .asvgKse ∧
    grundlageArt (.z 17) false false true = some .letzteBeitragsgrundlage ∧ grundlageArt (.z 25) false false false = none := by decide

/-- § 93 Abs 3: der feste Betrag in Cent (188,95 €, vor den Änderungen nach Abs 4).
    @key p93/abs3 -/
def festbetragCent : Nat := 18895

/-- § 93 Abs 4 Satz 1: Hundertsatz der Änderung des Referenzbetrags nach § 3 Abs 4 GehG, auf eine Dezimalstelle kaufmännisch gerundet, in Zehnteln eines Prozents.
    Nur Erhöhungen (`alt ≤ neu`, `alt ≠ 0`), sonst `none`. -/
def hundertsatzZehntel (alt neu : Nat) : Option Nat :=
  if alt = 0 ∨ neu < alt then none else some (((neu - alt) * 2000 + alt) / (2 * alt))

/-- § 93 Abs 4 Satz 1: die neue Bemessungsgrundlage, abgerundet und kaufmännisch gerundet (Lesarten, Rundung nicht geregelt).
    @key p93/abs4/satz1 -/
def angepasst (bgl prozentZehntel : Nat) : Nat × Nat :=
  (bgl * (1000 + prozentZehntel) / 1000, (bgl * (1000 + prozentZehntel) + 500) / 1000)

/-- Befund: Der Hundertsatz wird auf eine Dezimalstelle gerundet, die Grundlage steigt um genau diesen Satz. -/
theorem bkuvg_93_aenderung :
    hundertsatzZehntel 300000 310350 = some 35 ∧ hundertsatzZehntel 300000 309000 = some 30 ∧ hundertsatzZehntel 300000 310100 = some 34 ∧
    hundertsatzZehntel 1000 1000 = some 0 ∧ hundertsatzZehntel 1000 999 = none ∧ hundertsatzZehntel 0 10 = none ∧
    hundertsatzZehntel 1000 3000 = some 2000 ∧ angepasst 1 499 = (1, 1) ∧ angepasst 1 500 = (1, 2) ∧
    festbetragCent = 18895 ∧ bezugsbasis ⟨10000, 2000, 500, 900⟩ = 12500 ∧
    angepasst 18895 30 = (19461, 19462) ∧ angepasst 200000 35 = (207000, 207000) := by decide

/-! ## Personen unter 30 (§ 93a) -/

/-- § 93a Abs 1: Stand die Person beim Versicherungsfall in Ausbildung, gilt ab dem voraussichtlichen Abschluss die Grundlage gleich Ausgebildeter (`vergleich`, ohne
    Erhöhungen nach dem 30. Lebensjahr); davor die eigene (`eigene`).
    @key p93a/abs1 -/
def grundlageInAusbildung (abschlussErreicht : Bool) (eigene vergleich : Nat) : Nat := if abschlussErreicht then vergleich else eigene

/-- § 93a Abs 2: Wer beim Versicherungsfall noch nicht 30 war (ohne Ausbildung), bekommt die Vergleichsgrundlage, wenn sie günstiger ist; sonst die eigene.
    @key p93a/abs2 -/
def grundlageUnter30 (unter30 : Bool) (eigene vergleich : Nat) : Nat := if unter30 then max eigene vergleich else eigene

/-- Befund: In Ausbildung gilt ab dem Abschluss die Vergleichsgrundlage, auch wenn sie niedriger ist; ohne Ausbildung nur, wenn sie höher ist. -/
theorem bkuvg_93a_ausbildung :
    grundlageInAusbildung false 200000 300000 = 200000 ∧ grundlageInAusbildung true 200000 300000 = 300000 ∧
    grundlageInAusbildung true 300000 200000 = 200000 ∧ grundlageUnter30 true 300000 200000 = 300000 ∧
    grundlageUnter30 true 200000 300000 = 300000 ∧ grundlageUnter30 false 200000 300000 = 200000 := by decide

/-! ## Neufeststellung (§ 94) -/

/-- § 94 Abs 1: Wesentliche Änderung der Verhältnisse (für die nach diesem Gesetz Unfallversicherten); die Merkmale wie in `ASVG.Rentenaenderung183.wesentlich`: mindestens
    10 v. H., oder Anspruch beziehungsweise Schwerversehrtheit entstehen oder wegfallen; die Dauer von mehr als drei Monaten gilt in allen drei Fällen (OGH RS0084203 zum gleichen Wortlaut des § 183 ASVG). Für die Z 25 bis 37 `offen`.
    @key p94/abs1/satz1 @key p94/abs1/satz2 -/
def wesentlich (nr : Nr) (stichtag : Datum) (a : ASVG.Rentenaenderung183.Aenderung) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr (ASVG.Rentenaenderung183.wesentlich stichtag a)

/-- § 94 Abs 2: Ist nach zwei Jahren oder nach der Dauerrente eine neue Feststellung wegen der Jahresfrist möglich? `heilbehandlung`, `behoben`: In der Zwischenzeit wurde eine
    Heilbehandlung abgeschlossen oder eine vorübergehende Verschlimmerung behoben (Satz 2).
    @key p94/abs2/satz1 @key p94/abs2/satz2 -/
def neuFeststellbar (nr : Nr) (versFall letzte tag : Datum) (dauerrente : Option Datum) (heilbehandlung behoben : Bool) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr (ASVG.Rentenaenderung183.zeitschrankeFrei versFall letzte tag dauerrente heilbehandlung behoben)

/-- Befund: Ein Anstieg um 10 v. H. über mehr als drei Monate ist wesentlich, um 9 nicht; innerhalb der ersten zwei Jahre gilt die Jahresfrist noch nicht, danach ohne Heilbehandlung schon. -/
theorem bkuvg_94_wesentlich :
    wesentlich (.z 1) ⟨2027, 6, 1⟩ (ASVG.Rentenaenderung183.muster 30 40 ⟨2027, 12, 31⟩) = ja ∧
    wesentlich (.z 1) ⟨2027, 6, 1⟩ (ASVG.Rentenaenderung183.muster 30 39 ⟨2027, 12, 31⟩) = nein ∧
    wesentlich (.z 25) ⟨2027, 6, 1⟩ (ASVG.Rentenaenderung183.muster 30 40 ⟨2027, 12, 31⟩) = offen ∧
    neuFeststellbar (.z 1) ⟨2024, 1, 10⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none false false = nein ∧
    neuFeststellbar (.z 1) ⟨2024, 1, 10⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none true false = ja ∧
    neuFeststellbar (.z 1) ⟨2024, 1, 10⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none false true = ja ∧
    neuFeststellbar (.z 1) ⟨2024, 1, 10⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ none false false = ja ∧
    neuFeststellbar (.z 1) ⟨2026, 6, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none false false = ja ∧
    neuFeststellbar (.z 25) ⟨2026, 6, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none false false = offen := by decide

end AustrianLawLean.BKUVG.UvBemessung
