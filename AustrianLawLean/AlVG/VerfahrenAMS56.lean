import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.SonstigeAbaenderungBescheiden
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Verfahren vor dem AMS: Zuständigkeit, Beschwerde, Nichtigkeit (§§ 56, 57, 58 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 3 § 56 (`NOR40168302`), Art. 3 § 57 (`NOR12115453`), Art. 3 § 58 (`NOR12113802`).

Zitate:
* **Art. 3 § 56 AlVG:**
  * Art 3 § 56 Abs 1 Satz 1: „Über Ansprüche auf Leistungen entscheidet die regionale Geschäftsstelle.“
  * Art 3 § 56 Abs 1 Satz 2: „Über die Anerkennung von Maßnahmen gemäß § 18 Abs. 6 entscheidet die Landesgeschäftsstelle.“
  * Art 3 § 56 Abs 2 Satz 1: „Über Beschwerden gegen Bescheide einer Geschäftsstelle entscheidet das Bundesverwaltungsgericht durch einen Senat, dem zwei fachkundige Laienrichter angehören, je einer aus dem Kreis der Arbeitgeber und aus dem Kreis der Arbeitnehmer.“
  * Art 3 § 56 Abs 2 Satz 2: „Die Frist zur Erlassung einer Beschwerdevorentscheidung durch die Geschäftsstelle beträgt zehn Wochen.“
  * Art 3 § 56 Abs 4 Satz 1: „Das Vorschlagsrecht für die Bestellung der erforderlichen Anzahl fachkundiger Laienrichter und Ersatzrichter steht für den Kreis der Arbeitgeber der Wirtschaftskammer Österreich und für den Kreis der Arbeitnehmer der Bundeskammer für Arbeiter und Angestellte zu.“
  * Art 3 § 56 Abs 4 Satz 2: „Die vorgeschlagenen Personen müssen über besondere fachliche Kenntnisse betreffend den Arbeitsmarkt und die Arbeitslosenversicherung verfügen.“
  * Art 3 § 56 Abs 4 Satz 3: „Im Übrigen gelten die Bestimmungen des Bundesverwaltungsgerichtsgesetzes (BGBl. I Nr. 10/2013).“
* **Art. 3 § 57 AlVG:**
  * Art 3 § 57: „Bescheide der regionalen Geschäftsstellen und der Landesgeschäftsstellen, die zu diesem Bundesgesetz oder zu einer auf Grund dieses Bundesgesetzes erlassenen Verordnung im Widerspruch stehen oder mit denen ein dem Sinne dieses Bundesgesetzes widersprechender Ermessensakt gesetzt wurde, leiden an einem mit Nichtigkeit bedrohten Fehler (§ 68 Abs. 4 Z 4 AVG).“
* **Art. 3 § 58 AlVG:**
  * Art 3 § 58: „Auf das Verfahren in Angelegenheiten der Notstandshilfe ist dieser Artikel mit der Maßgabe anzuwenden, daß an die Stelle des Arbeitslosengeldes die Notstandshilfe tritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §56“, „AlVG §57“ und „AlVG §58“, jeweils mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: 0 Treffer
(das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet). VwGH, Abfrage „AlVG 1977 §56“ (86 Treffer), „AlVG 1977 §57“ (0 Treffer)
und „AlVG 1977 §58“ (19 Treffer), jeweils die ersten zehn gesehen und gelesen:
* VwGH Ro 2018/09/0010 (ECLI:AT:VWGH:2019:RO2018090010.J01): »stellt der Tatbestand, aus dem sich die Senatszuständigkeit ableitet, nur auf die bescheiderlassende Behörde und nicht etwa darauf ab, worüber sie entschieden hat.« Ebenso VwGH Ra 2017/08/0065 (ECLI:AT:VWGH:2017:RA2017080065.L01): »Der Tatbestand, aus dem sich die Senatszuständigkeit ableitet, stellt nur auf die bescheiderlassende Behörde und nicht etwa darauf ab, worüber sie entschieden hat.« Das Modell bildet die Senatszusammensetzung ab (`senatEntspricht`), nicht die Frage der Senatszuständigkeit gegenüber dem Einzelrichter.
* VwGH Ra 2017/08/0081 (ECLI:AT:VWGH:2017:RA2017080081.L01): »Auch über Beschwerden gegen Bescheide der regionalen Geschäftsstelle des AMS, mit denen die aufschiebende Wirkung ausgeschlossen wurde, ist gemäß § 56 Abs. 2 AlVG durch einen Senat zu entscheiden« (Anwendung von Abs 2 Satz 1, im Modell nicht eigens abgebildet).
* VwGH Ra 2019/08/0135 (ECLI:AT:VWGH:2020:RA2019080135.L01): Belangte Behörde sei nach § 9 Abs 2 VwGVG die Behörde, die den angefochtenen Bescheid erlassen hat; im Fall hat die regionale Geschäftsstelle »im Sinn des § 56 Abs. 1 AlVG mit Bescheid über den Anspruch des Mitbeteiligten auf Arbeitslosengeld entschieden« (bestätigt die Zuständigkeit nach Abs 1 Satz 1).
* VwGH Ra 2024/04/0008 (ECLI:AT:VWGH:2025:RA2024040008.L02): Dem AMS Wien sind im AlVG behördliche Aufgaben übertragen; datenschutzrechtliche Verantwortlicheneigenschaft (nicht Gegenstand des Modells).
* VwGH Ro 2013/08/0109 (ECLI:AT:VWGH:2014:2013080109.X01): »sind die Bestimmungen des § 46 Abs. 5 und 6 sowie des § 58 AlVG auch auf die Bevorschussung von Leistungen aus der Pensionsversicherung anzuwenden.« Das Modell kennt die Bevorschussung nicht (§ 23 ist nicht Gegenstand dieses Pakets).
* VwGH 2010/08/0191 (ECLI:AT:VWGH:2010:2010080191.X01): Es bestehe kein Recht auf einen »ununterbrochenen Leistungsbezug« von Notstandshilfe; sie sei nach § 46 in Verbindung mit § 58 AlVG persönlich geltend zu machen (nicht Gegenstand des Modells).
* Gelesen und nicht übernommen: die Rechtssätze zur Rechtslage bis 2013 (Berufung an die Landesgeschäftsstelle, Ausschuss für Leistungsangelegenheiten, Landesgeschäftsführer: 2011/08/0128, 2012/08/0311, 2011/08/0347, 2007/08/0248, 2008/08/0019, 2006/08/0251, 96/08/0196), weil die Fassung vor der Verwaltungsgerichtsbarkeits-Novelle nicht mehr gilt; die Rechtssätze zu § 29 Abs 2 (95/08/0265) und § 46 Abs 5 (98/08/0251), die nur § 58 als Norm angeben, ohne ihn auszulegen; Ro 2015/08/0026 zu § 76 Abs 1 (siehe das Modul `AustrianLawLean.AlVG.Uebergang74bis78`).
Mehr als zehn Treffer bei § 56 (86) und § 58 (19): nur die ersten zehn gesehen. VfGH: nicht abgefragt (die Aufhebung von § 56 Abs 3 durch den
VfGH steht nur als Anmerkung des RIS im Text, BGBl. I Nr. 28/2015; die Entscheidung selbst wurde nicht gelesen). Das Modell enthält keinen
Rechtsprechungssatz im Sinn von AGENTS.md (Satz, der über den Gesetzestext hinausgeht).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Beginn der Frist der Beschwerdevorentscheidung (§ 56 Abs 2 Satz 2):** Der Satz nennt zehn Wochen, aber nicht, ab wann sie laufen.
  Das Modell nimmt den Beginn als Parameter (`bveFristEnde`), legt keinen fest und rechnet das Ende nach § 32 Abs 2 AVG (Wochen).
* **Verschiebung des Fristendes (§ 33 Abs 2 AVG):** Ob die Verschiebung auf den nächsten Werktag auch für diese Frist der Behörde gilt,
  sagt § 56 nicht. Das Modell wendet sie an, wie das Modell zu § 14 VwGVG bei der Frist der Beschwerdevorentscheidung
  (`AustrianLawLean.VwGVG.Vorverfahren.bveFristEnde`, Analogie bei einer Behördenfrist).
* **Zehn Wochen und zwei Monate:** § 14 Abs 1 VwGVG nennt für die Beschwerdevorentscheidung zwei Monate, § 56 Abs 2 Satz 2 zehn Wochen. Das
  Verhältnis (Sonderregel) steht nicht im Text; das Modell führt beide Fristen und zeigt, dass die zehn Wochen bei den Beispielen später
  enden (`bve_zehn_wochen_beispiele`). Ob § 56 die Frist des VwGVG verdrängt, ist nicht entschieden.
* **Vorschlagsrecht (§ 56 Abs 4 Satz 1):** Der Satz sagt, wem das Vorschlagsrecht zusteht, nicht ausdrücklich, dass andere Stellen
  keines haben. Das Modell lässt den Vorschlag einer anderen Stelle offen (`vorschlagZulaessig`).
* **Besetzung des Senats (§ 56 Abs 2 Satz 1):** Der Satz nennt nur die zwei Laienrichter; die Zahl der Berufsrichter steht in § 56 nicht.
  Das Modell prüft nur die Laienrichter (`senatEntspricht`).
* **Nichtigkeit (§ 57):** „Leiden an einem mit Nichtigkeit bedrohten Fehler“ heißt nach dem Verweis auf § 68 Abs 4 Z 4 AVG, dass die
  Oberbehörde den Bescheid für nichtig erklären kann, nicht dass er von selbst unwirksam ist; das Modell führt nur den Grund (Z 4).

## Befunde

* **Zuständigkeit (`zustaendigkeit_beispiele`):** Über Ansprüche auf Leistungen entscheidet die regionale Geschäftsstelle, über die
  Anerkennung von Maßnahmen nach § 18 Abs 6 die Landesgeschäftsstelle; für andere Angelegenheiten sagt § 56 Abs 1 nichts (`none`).
* **Beschwerde (`senat_beispiele`, `bve_frist_beispiele`, `bve_zehn_wochen_beispiele`):** Der Senat hat zwei Laienrichter, einen je Kreis;
  die Beschwerdevorentscheidung ist zehn Wochen lang möglich, ein auf einen Samstag fallendes Ende rückt auf den Montag
  (Beginn Samstag, 5. 12. 2026: Ende Montag, 15. 2. 2027, einen Tag später nicht mehr möglich).
* **Vorschlagsrecht (`vorschlag_beispiele`, `vorschlag_monoton`):** Wirtschaftskammer für Arbeitgeber, Bundesarbeitskammer für
  Arbeitnehmer; fehlende Fachkenntnis schließt feststehend aus, auch bei einer anderen Stelle.
* **Nichtigkeit (`paragraf57_beispiele`, `nichtigkeit_z4_ohne_frist`):** Ein dem Gesetz oder dem Sinn des Gesetzes widersprechender
  Bescheid einer Geschäftsstelle ist mit einem Nichtigkeitsgrund nach § 68 Abs 4 Z 4 AVG behaftet; die Nichtigerklärung ist dann ohne
  die Dreijahresfrist des § 68 Abs 5 AVG möglich.
* **Notstandshilfe (`notstandshilfe_wie_arbeitslosengeld`):** Das Verfahren verläuft gleich, nur die Leistung ist eine andere.

**Annahmen:** (1) Der Beginn der Frist (Einlangen der Beschwerde) ist Eingabe. (2) Die Verschiebung nach § 33 Abs 2 AVG gilt für die
Frist der Behörde (Analogie, siehe oben). (3) Widerspruch zum Gesetz und widersprechender Ermessensakt sind Wertungen (unbestimmte
Rechtsbegriffe); der Wert ist Eingabe, Voreinstellung gibt es nicht. (4) Die Tage zählen als Tageszahlen (`AVG.Fristen.Tag`)
(`AustrianLawLean.AVG.Fristen.Tag`), der Kalender der Feiertage ist Eingabe.

## Mutationstest

`tools/mutiere.py`, 36 Mutanten, 33 gültig, 31 getötet, 2 überlebt, 3 ungültig (nach der Überarbeitung von `notstandshilfe_wie_arbeitslosengeld` unverändert). Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer. Überlebende, beide äquivalent:
* `vorschlagZulaessig` (Argumente vertauscht): `Wertung.und` ist kommutativ, der Mutant berechnet dasselbe.
* `nichtigerklaerungBefugt` (Argumente von `paragraf57Fehler` vertauscht): `paragraf57Fehler` ist in `widerspruch` und `ermessensakt` symmetrisch (`Wertung.oder`).

## Nicht modelliert

* @nicht-modelliert art3p56/abs2/satz3: Anmerkung des RIS zum aufgehobenen Abs 3 (aufgehoben durch VfGH, BGBl. I Nr. 28/2015), kein geltender Normtext. Nur zitiert.
* @nicht-modelliert art3p56/abs4/satz3: Verweis auf die Bestimmungen des Bundesverwaltungsgerichtsgesetzes (BGBl. I Nr. 10/2013) für alles Übrige; Inhalt und Fristen dieses Gesetzes sind nicht Gegenstand dieses Pakets.
* Die Auswahl und Bestellung der Laienrichter im Einzelnen (BVwGG), die Zahl der Berufsrichter, das Verfahren vor dem Bundesverwaltungsgericht (siehe VwGVG), die Inhalte der Bescheide.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 57, 58 AlVG, VwGH Ro 2018/09/0010, Ra 2017/08/0065, Ra 2019/08/0135, Ra 2024/04/0008 | `zustaendigkeit_beispiele`, `senat_beispiele`, `bve_frist_beispiele`, `bve_binnen_70_tagen`, `bve_zehn_wochen_beispiele`, `vorschlag_beispiele`

namespace AustrianLawLean.AlVG.VerfahrenAMS56

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen

/-! ## § 56 Abs 1: Zuständigkeit im Verwaltungsverfahren -/

/-- Die Stellen des Arbeitsmarktservice, die nach § 56 Abs 1 entscheiden. -/
inductive Stelle where
  /-- Die regionale Geschäftsstelle. -/
  | regionaleGeschaeftsstelle
  /-- Die Landesgeschäftsstelle. -/
  | landesgeschaeftsstelle
  deriving DecidableEq, Repr

/-- Gegenstand einer Entscheidung, soweit § 56 Abs 1 ihn unterscheidet. -/
inductive Gegenstand where
  /-- Ein Anspruch auf Leistungen (Satz 1). -/
  | leistungsanspruch
  /-- Die Anerkennung von Maßnahmen gemäß § 18 Abs 6 (Satz 2). -/
  | anerkennungMassnahme
  /-- Jede andere Angelegenheit: § 56 Abs 1 sagt dazu nichts. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 56 Abs 1 AlVG: Über Ansprüche auf Leistungen entscheidet die regionale Geschäftsstelle (Satz 1), über die Anerkennung von Maßnahmen nach
    § 18 Abs 6 die Landesgeschäftsstelle (Satz 2). `none`: § 56 Abs 1 regelt die Zuständigkeit nicht (andere Angelegenheit).
    @key art3p56/abs1/satz1
    @key art3p56/abs1/satz2 -/
def zustaendigkeit : Gegenstand → Option Stelle
  | .leistungsanspruch => some .regionaleGeschaeftsstelle
  | .anerkennungMassnahme => some .landesgeschaeftsstelle
  | .sonstige => none

/-- **Satz (Beispiele, alle Ausgänge):** Leistungsanspruch: regionale Geschäftsstelle; Anerkennung einer Maßnahme: Landesgeschäftsstelle; sonst nicht geregelt. -/
theorem zustaendigkeit_beispiele :
    zustaendigkeit .leistungsanspruch = some .regionaleGeschaeftsstelle ∧
    zustaendigkeit .anerkennungMassnahme = some .landesgeschaeftsstelle ∧ zustaendigkeit .sonstige = none := by
  decide

/-! ## § 56 Abs 2: Beschwerde an das Bundesverwaltungsgericht -/

/-- Besetzung des Senats des Bundesverwaltungsgerichts, soweit § 56 Abs 2 sie nennt: die Zahl der Laienrichter je Kreis. -/
structure Senat where
  /-- Fachkundige Laienrichter aus dem Kreis der Arbeitgeber. -/
  laienrichterArbeitgeber : Nat
  /-- Fachkundige Laienrichter aus dem Kreis der Arbeitnehmer. -/
  laienrichterArbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- § 56 Abs 2 Satz 1 AlVG: Der Senat, dem zwei fachkundige Laienrichter angehören, je einer aus dem Kreis der Arbeitgeber und aus dem Kreis
    der Arbeitnehmer.
    @key art3p56/abs2/satz1 -/
def senatEntspricht (s : Senat) : Bool := s.laienrichterArbeitgeber == 1 && s.laienrichterArbeitnehmer == 1

/-- **Satz (Beispiele, beidseitig):** Je ein Laienrichter genügt; zwei aus einem Kreis, keiner oder einer zu viel genügt nicht. -/
theorem senat_beispiele :
    senatEntspricht ⟨1, 1⟩ = true ∧ senatEntspricht ⟨2, 0⟩ = false ∧ senatEntspricht ⟨0, 2⟩ = false ∧
    senatEntspricht ⟨1, 0⟩ = false ∧ senatEntspricht ⟨0, 1⟩ = false ∧ senatEntspricht ⟨2, 1⟩ = false ∧
    senatEntspricht ⟨1, 2⟩ = false := by
  decide

/-- § 56 Abs 2 Satz 2 AlVG: Die Frist zur Erlassung einer Beschwerdevorentscheidung durch die Geschäftsstelle beträgt zehn Wochen. -/
def bveWochen : Nat := 10

/-- § 56 Abs 2 Satz 2 AlVG: Ende der Frist: zehn Wochen ab `beginn` (der Beginn steht nicht im Satz, siehe Spannungen), nach § 32 Abs 2 AVG und mit
    der Verschiebung nach § 33 Abs 2 AVG (Analogie bei einer Behördenfrist).
    @key art3p56/abs2/satz2 -/
def bveFristEnde (k : Kalender) (beginn : Tag) : Tag := fristEndeWochen k beginn bveWochen

/-- Die Geschäftsstelle kann die Beschwerdevorentscheidung bis zum Ende der Frist erlassen (`false`: die Frist ist abgelaufen; ob eine spätere
    Entscheidung wirksam ist, sagt § 56 nicht). -/
def bveMoeglich (k : Kalender) (beginn heute : Tag) : Bool := decide (heute ≤ bveFristEnde k beginn)

/-- **Satz (Beispiele, beidseitig):** Beginn am Freitag, 4. 12. 2026: zehn Wochen später ist Freitag, 12. 2. 2027, ein Werktag. Dort ist die
    Beschwerdevorentscheidung noch möglich, am Tag danach nicht. Beginn am Samstag, 5. 12. 2026: Zehn Wochen später ist Samstag, 13. 2. 2027, das
    Ende rückt auf Montag, 15. 2. 2027 (§ 33 Abs 2 AVG); an diesem Tag ist sie noch möglich, am 16. 2. nicht. -/
theorem bve_frist_beispiele :
    bveFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 2 12 ∧
    bveMoeglich kalender2026 (tagNr 2026 12 4) (tagNr 2027 2 12) = true ∧
    bveMoeglich kalender2026 (tagNr 2026 12 4) (tagNr 2027 2 13) = false ∧
    bveFristEnde kalender2026 (tagNr 2026 12 5) = tagNr 2027 2 15 ∧
    bveMoeglich kalender2026 (tagNr 2026 12 5) (tagNr 2027 2 15) = true ∧
    bveMoeglich kalender2026 (tagNr 2026 12 5) (tagNr 2027 2 16) = false := by
  decide

/-- **Satz (nie vor dem rechnerischen Ende):** Die Verschiebung nach § 33 Abs 2 AVG rückt das Ende nur nach hinten; wer binnen 70 Tagen
    entscheidet, ist stets rechtzeitig. -/
theorem bve_binnen_70_tagen (k : Kalender) (beginn heute : Tag) (h : heute ≤ beginn + 70) :
    bveMoeglich k beginn heute = true := by
  have hv : beginn + 7 * bveWochen ≤ verschiebe k maxVerschiebung (beginn + 7 * bveWochen) :=
    verschiebe_nie_frueher k maxVerschiebung _
  have h7 : beginn + 7 * bveWochen = beginn + 70 := rfl
  rw [h7] at hv
  simp only [bveMoeglich, bveFristEnde, fristEndeWochen, h7, decide_eq_true_eq]
  exact Nat.le_trans h hv

/-- **Satz (zehn Wochen und zwei Monate, Beispiele):** Die zehn Wochen des § 56 enden bei diesen Beginn-Tagen nicht früher als die zwei Monate des
    § 14 Abs 1 VwGVG (Beginn am 4. 12. 2026: 12. 2. gegenüber 4. 2. 2027; Beginn am 31. 12. 2026: 11. 3. gegenüber 1. 3. 2027, jeweils
    ohne Verschiebung gerechnet bzw. mit ihr, wie die Funktionen sie führen). -/
theorem bve_zehn_wochen_beispiele :
    VwGVG.Vorverfahren.bveFristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 2 4 ∧
    bveFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 2 12 ∧
    VwGVG.Vorverfahren.bveFristEnde kalender2026 ⟨2026, 12, 31⟩ = tagNr 2027 3 1 ∧
    bveFristEnde kalender2026 (tagNr 2026 12 31) = tagNr 2027 3 11 := by
  decide +kernel

/-! ## § 56 Abs 4: Vorschlagsrecht für die Laienrichter -/

/-- Der Kreis, aus dem ein Laienrichter stammt. -/
inductive Kreis where
  /-- Kreis der Arbeitgeber. -/
  | arbeitgeber
  /-- Kreis der Arbeitnehmer. -/
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- Eine Stelle, die einen Laienrichter vorschlagen könnte. -/
inductive Vorschlagsstelle where
  /-- Die Wirtschaftskammer Österreich. -/
  | wirtschaftskammer
  /-- Die Bundeskammer für Arbeiter und Angestellte. -/
  | arbeiterkammer
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- § 56 Abs 4 Satz 1 AlVG: Das Vorschlagsrecht steht für den Kreis der Arbeitgeber der Wirtschaftskammer Österreich und für den Kreis der
    Arbeitnehmer der Bundeskammer für Arbeiter und Angestellte zu.
    @key art3p56/abs4/satz1 -/
def vorschlagsrecht : Kreis → Vorschlagsstelle
  | .arbeitgeber => .wirtschaftskammer
  | .arbeitnehmer => .arbeiterkammer

/-- § 56 Abs 4 Satz 1 und 2 AlVG: Ein Vorschlag ist zulässig, wenn ihn die Stelle macht, der das Vorschlagsrecht für den Kreis zusteht, und die
    vorgeschlagene Person besondere fachliche Kenntnisse betreffend den Arbeitsmarkt und die Arbeitslosenversicherung hat (Wertung). Die
    zuständige Stelle mit feststehender Kenntnis entscheidet; fehlt die Kenntnis feststehend, ist der Vorschlag nicht zulässig, auch wenn die
    Stelle offen ist; macht der Vorschlag eine andere Stelle, bleibt er offen (der Satz sagt nicht, dass andere Stellen kein Recht haben).
    `ja`: zulässig; `nein`: unzulässig; `offen`: offen.
    @key art3p56/abs4/satz2 -/
def vorschlagZulaessig (kreis : Kreis) (stelle : Vorschlagsstelle) (fachKenntnisse : Wertung) : Wertung :=
  Wertung.und (if stelle = vorschlagsrecht kreis then .ja else .offen) fachKenntnisse

/-- **Satz (Beispiele, alle Ausgänge):** Die berechtigte Stelle mit Kenntnis: zulässig; mit offener Kenntnis: offen; ohne Kenntnis: unzulässig;
    die falsche Stelle (Arbeiterkammer für Arbeitgeber): offen, bei fehlender Kenntnis unzulässig, bei vorhandener Kenntnis offen. -/
theorem vorschlag_beispiele :
    vorschlagZulaessig .arbeitgeber .wirtschaftskammer .ja = .ja ∧
    vorschlagZulaessig .arbeitnehmer .arbeiterkammer .ja = .ja ∧
    vorschlagZulaessig .arbeitgeber .wirtschaftskammer .offen = .offen ∧
    vorschlagZulaessig .arbeitgeber .wirtschaftskammer .nein = .nein ∧
    vorschlagZulaessig .arbeitgeber .arbeiterkammer .ja = .offen ∧
    vorschlagZulaessig .arbeitnehmer .wirtschaftskammer .ja = .offen ∧
    vorschlagZulaessig .arbeitgeber .andere .nein = .nein := by
  decide

/-- Der Ergebnistyp ist `Wertung`; der Vorschlag ist eine Wertung der Fachkenntnis. -/
theorem vorschlag_monoton (kreis : Kreis) (stelle : Vorschlagsstelle) :
    Monoton (fun w : Wertung => vorschlagZulaessig kreis stelle w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show vorschlagZulaessig kreis stelle a = .offen ∨ vorschlagZulaessig kreis stelle a = vorschlagZulaessig kreis stelle a'
  rcases h' with rfl | rfl
  · by_cases hs : stelle = vorschlagsrecht kreis <;> simp [vorschlagZulaessig, hs, Wertung.und]
  · exact Or.inr rfl

/-! ## § 57: Nichtigkeit rechtswidriger Bescheide der Geschäftsstellen -/

/-- Von wem ein Bescheid stammt, soweit § 57 es unterscheidet. -/
inductive Urheber where
  /-- Eine regionale Geschäftsstelle. -/
  | regionaleGeschaeftsstelle
  /-- Eine Landesgeschäftsstelle. -/
  | landesgeschaeftsstelle
  /-- Eine andere Behörde. -/
  | andere
  deriving DecidableEq, Repr

/-- § 57 AlVG: Bescheide der regionalen Geschäftsstellen und der Landesgeschäftsstellen, die dem Gesetz oder einer Verordnung auf Grund dieses
    Gesetzes widersprechen (`widerspruch`) oder mit denen ein dem Sinn des Gesetzes widersprechender Ermessensakt gesetzt wurde (`ermessensakt`),
    leiden an einem mit Nichtigkeit bedrohten Fehler. `ja`: § 57 ordnet den Fehler an; `nein`: § 57 ordnet ihn nicht an (anderer Urheber oder
    weder Widerspruch noch widersprechender Ermessensakt; das heißt nicht, dass der Bescheid rechtmäßig ist); `offen`: von den Wertungen abhängig.
    @key art3p57/t1 -/
def paragraf57Fehler (u : Urheber) (widerspruch ermessensakt : Wertung) : Wertung :=
  match u with
  | .andere => .nein
  | _ => Wertung.oder widerspruch ermessensakt

/-- **Satz (Beispiele, alle Ausgänge):** Ein Widerspruch zum Gesetz oder ein widersprechender Ermessensakt genügt; ohne beides greift § 57 nicht;
    ein feststehender Widerspruch schlägt den offenen Ermessensakt; ein anderer Urheber ist nicht erfasst. -/
theorem paragraf57_beispiele :
    paragraf57Fehler .regionaleGeschaeftsstelle .ja .nein = .ja ∧ paragraf57Fehler .landesgeschaeftsstelle .nein .ja = .ja ∧
    paragraf57Fehler .regionaleGeschaeftsstelle .nein .nein = .nein ∧ paragraf57Fehler .regionaleGeschaeftsstelle .ja .offen = .ja ∧
    paragraf57Fehler .regionaleGeschaeftsstelle .offen .nein = .offen ∧ paragraf57Fehler .andere .ja .ja = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man eine der beiden Wertungen, verfeinert sich das Ergebnis. -/
theorem paragraf57_mono {a a' b b' : Wertung} (u : Urheber) (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') :
    Wertung.Verfeinert (paragraf57Fehler u a b) (paragraf57Fehler u a' b') := by
  cases u <;> simp only [paragraf57Fehler]
  · exact Wertung.oder_mono ha hb
  · exact Wertung.oder_mono ha hb
  · exact Wertung.verfeinert_refl _

/-- § 57 AlVG mit § 68 Abs 4 Z 4 AVG: Der Fehler nach § 57 ist ein durch gesetzliche Vorschrift ausdrücklich mit Nichtigkeit bedrohter Fehler im Sinn der Z 4;
    die Oberbehörde ist zur Nichtigerklärung befugt (Z 4). Die anderen Gründe bleiben außer Betracht (`nein`).
    @key art3p57/t1 -/
def nichtigerklaerungBefugt (k : Kalender) (l : AVG.SonstigeAbaenderungBescheiden.Lesart) (zeitpunkt heute : Tag) (u : Urheber)
    (widerspruch ermessensakt : Wertung) : Wertung :=
  AVG.SonstigeAbaenderungBescheiden.befugtNichtigerklaerung k l .oberbehoerde zeitpunkt heute .nein .nein .nein
    (paragraf57Fehler u widerspruch ermessensakt)

/-- **Satz (Z 4 ohne Frist des § 68 Abs 5 AVG):** Auch lange nach drei Jahren bleibt die Nichtigerklärung wegen eines Fehlers nach § 57 möglich
    (Zustellung am 4. 12. 2026, Nichtigerklärung am 1. 1. 2040); ohne Fehler nach § 57 ist sie aus diesem Grund nicht möglich. -/
theorem nichtigkeit_z4_ohne_frist :
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2040 1 1) .regionaleGeschaeftsstelle .ja .nein = .ja ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2040 1 1) .landesgeschaeftsstelle .nein .ja = .ja ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2040 1 1) .regionaleGeschaeftsstelle .nein .nein = .nein ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2040 1 1) .andere .ja .ja = .nein ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2027 1 1) .regionaleGeschaeftsstelle .offen .nein = .offen ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2027 1 1) .regionaleGeschaeftsstelle .nein .nein = .nein ∧
    nichtigerklaerungBefugt kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2027 1 1) .andere .ja .ja = .nein := by
  decide +kernel

/-! ## § 58: Verfahren in Angelegenheiten der Notstandshilfe -/

/-- Die Leistung, um die es im Verfahren geht. -/
inductive Leistung where
  /-- Arbeitslosengeld. -/
  | arbeitslosengeld
  /-- Notstandshilfe (§ 58: tritt an die Stelle des Arbeitslosengeldes). -/
  | notstandshilfe
  deriving DecidableEq, Repr

/-- Die Verfahrensregeln dieses Artikels für eine Leistung: zuständige Stelle für den Anspruch, Laienrichter und Frist der Beschwerdevorentscheidung. -/
structure Verfahrensregel where
  /-- Die Stelle, die über den Anspruch entscheidet. -/
  stelle : Option Stelle
  /-- Der Senat des Bundesverwaltungsgerichts. -/
  senat : Senat
  /-- Die Frist der Beschwerdevorentscheidung in Wochen. -/
  wochen : Nat
  deriving DecidableEq, Repr

/-- § 58 AlVG: Auf das Verfahren in Angelegenheiten der Notstandshilfe ist dieser Artikel mit der Maßgabe anzuwenden, dass an die Stelle des
    Arbeitslosengeldes die Notstandshilfe tritt: die Regeln der §§ 56 und 57 sind für beide Leistungen dieselben; die Leistung wirkt nicht auf sie.
    @key art3p58/t1 -/
def verfahrensregel (_ : Leistung) : Verfahrensregel :=
  ⟨zustaendigkeit .leistungsanspruch, ⟨1, 1⟩, bveWochen⟩

/-- **Satz (Notstandshilfe wie Arbeitslosengeld; gilt per Konstruktion):** § 58 ordnet die Gleichheit an, die Definition `verfahrensregel` setzt sie um (der Parameter ist ungenutzt). Der Satz ist daher
    kein unabhängiger Test der Leistung, sondern bindet für beide Leistungen jedes Feld an die Bausteine der §§ 56 und 57 (`zustaendigkeit`, `bveWochen`, ein Laienrichter je Kreis) und an die Werte
    (regionale Geschäftsstelle, ein Laienrichter je Kreis, zehn Wochen). -/
theorem notstandshilfe_wie_arbeitslosengeld :
    verfahrensregel .notstandshilfe = verfahrensregel .arbeitslosengeld ∧
    verfahrensregel .notstandshilfe = ⟨some .regionaleGeschaeftsstelle, ⟨1, 1⟩, 10⟩ ∧
    (∀ l : Leistung, (verfahrensregel l).stelle = zustaendigkeit .leistungsanspruch ∧ (verfahrensregel l).wochen = bveWochen) := by
  refine ⟨by decide, by decide, fun l => ⟨rfl, rfl⟩⟩

end AustrianLawLean.AlVG.VerfahrenAMS56
