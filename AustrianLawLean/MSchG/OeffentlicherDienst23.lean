import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.AdoptionKarenzRechte15c
import AustrianLawLean.MSchG.KarenzErsatzAustritt15m
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.MSchG.OeffentlicherDienst18

/-!
# Mutterschutzgesetz 1979: Karenz und Teilzeit im öffentlichen Dienst (§ 23)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 23 (`NOR40274675`). Er gilt nur im Dienstverhältnis des § 18 (`OeffentlicherDienst18.unter18`).

Zitate:
* **§ 23 MSchG 1979:**
  * § 23 Abs 1: „§ 15 Abs. 3 letzter Satz und § 15a Abs. 3 letzter Satz sind mit der Maßgabe anzuwenden, dass Karenz gewährt werden kann, sofern nicht zwingende dienstliche Gründe entgegenstehen.“
  * § 23 Abs 2: „§ 15b ist mit der Maßgabe anzuwenden, dass die Beamtin aufgeschobene Karenz zu dem von ihr gewünschten Zeitpunkt in Anspruch nehmen kann.“
  * § 23 Abs 3: „§ 15b Abs. 3 zweiter bis letzter Satz und Abs. 4 zweiter und dritter Satz ist auf Bundesbeamtinnen, Landeslehrerinnen (§ 1 Abs. 1 LDG 1984), Land- und forstwirtschaftliche Landeslehrerinnen (§ 1 Abs. 1 LLDG 1985), Klassenlehrerinnen, Richteramtsanwärterinnen und Richterinnen nicht anzuwenden.“
  * § 23 Abs 4: „Lehrerinnen können aufgeschobene Karenz nicht in den letzten vier Monaten des Schuljahres in Anspruch nehmen.“
  * § 23 Abs 4a Satz 1: „§ 15b Abs. 7 zweiter Satz ist nicht anzuwenden.“
  * § 23 Abs 4a Satz 2: „Ist die Bedienstete der Ansicht wegen der beabsichtigten oder tatsächlich in Anspruch genommenen aufgeschobenen Karenz gekündigt worden zu sein, hat der Dienstgeber die Beweislast dafür zu tragen, dass die Kündigung aus anderen Gründen erfolgt ist.“
  * § 23 Abs 4a Satz 3: „§ 15b Abs. 7 dritter bis letzter Satz ist nur dann anzuwenden, wenn dienstrechtliche Vorschriften bei der Kündigung keine schriftliche Begründung vorsehen.“
  * § 23 Abs 5: „§ 15f Abs. 1 letzter Satz ist anzuwenden, soweit dienst- und besoldungsrechtliche Vorschriften nicht anderes bestimmen.“
  * § 23 Abs 6: „§ 15e Abs. 2 ist auf Lehrerinnen, die eine im § 8 Abs. 1 BDG 1979, BGBl. Nr. 333, im § 55 Abs. 4 oder 5 LDG 1984, BGBl. Nr. 302, oder im § 56 LLDG 1985, BGBl. Nr. 296, angeführte Leitungsfunktion ausüben oder mit einer Schulaufsichtsfunktion betraut sind, auf Beamtinnen des Schulaufsichtsdienstes, auf Bedienstete des Schulqualitätsmanagements und auf Bedienstete in der Schulevaluation nicht anzuwenden.“
  * § 23 Abs 7 Satz 1: „Eine Beschäftigung im Sinne des § 15e Abs. 3 bedarf der Genehmigung durch die Dienstbehörde (Personalstelle).“
  * § 23 Abs 7 Satz 2: „§ 56 Abs. 4 BDG 1979 ist anzuwenden.“
  * § 23 Abs 8 Satz 1: „§ 15h Abs. 1 ist auf Bundesbeamtinnen, Landeslehrerinnen (§ 1 Abs. 1 LDG 1984), Land- und forstwirtschaftliche Landeslehrerinnen (§ 1 Abs. 1 LLDG 1985) und Klassenlehrerinnen mit der Maßgabe anzuwenden, dass diese Beamtinnen einen Anspruch auf Teilzeitbeschäftigung in dem im § 15h Abs. 1 erster bis dritter Satz angeführten Zeitraum und Höchstausmaß haben.“
  * § 23 Abs 8 Satz 2: „Die Bestimmungen des § 15h Abs. 1 betreffend Ausmaß und Lage der Teilzeitbeschäftigung und § 15j Abs. 5 und 6 sind mit folgenden Abweichungen anzuwenden:“
  * § 23 Abs 8 Z 1 Satz 1: „Eine Teilzeitbeschäftigung ist im Ausmaß einer Herabsetzung“
  * § 23 Abs 8 Z 1 lit a: „bis auf die Hälfte der für eine Vollbeschäftigung vorgesehenen Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) oder“
  * § 23 Abs 8 Z 1 lit b: „unter die Hälfte der für eine Vollbeschäftigung vorgesehenen Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) für die beantragte Dauer, während der die Mutter Anspruch auf Kinderbetreuungsgeld hat,“
  * § 23 Abs 8 Z 1 Schlussteil: „zu gewähren.“
  * § 23 Abs 8 Z 2 Satz 1: „Das Ausmaß der Herabsetzung ist so festzulegen, dass die verbleibende regelmäßige Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) ein ganzzahliges Stundenausmaß (bei Lehrerinnen ganze Unterrichtsstunden) umfasst.“
  * § 23 Abs 8 Z 2 Satz 2: „Die verbleibende regelmäßige Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) gemäß Z 1 lit. a“
  * § 23 Abs 8 Z 2 lit a: „darf nicht unter der Hälfte der für eine Vollbeschäftigung erforderlichen regelmäßigen Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) und“
  * § 23 Abs 8 Z 2 lit b: „muss unter der für eine Vollbeschäftigung erforderlichen regelmäßigen Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm)“
  * § 23 Abs 8 Z 2 Schlussteil: „liegen.“
  * § 23 Abs 8 Z 3 Satz 1: „Eine Teilzeitbeschäftigung darf von der Dienstbehörde nur dann abgelehnt werden, wenn die Beamtin infolge der Teilzeitbeschäftigung aus wichtigen dienstlichen Gründen weder im Rahmen ihres bisherigen Arbeitsplatzes noch auf einem anderen ihrer dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz verwendet werden könnte.“
  * § 23 Abs 8 Z 3 Satz 2: „Die Ablehnung ist schriftlich zu begründen.“
  * § 23 Abs 8 Z 4: „Die Bestimmungen über den Kündigungs- und Entlassungsschutz gelten auch während eines Rechtsmittelverfahrens betreffend die Ablehnung der Teilzeitbeschäftigung.“
  * § 23 Abs 8 Z 5: „Im § 15n Abs. 1 ist die Verweisung auf die §§ 10 und 12 mit den Änderungen anzuwenden, die sich aus den §§ 20 bis 22 ergeben.“
  * § 23 Abs 8 Z 6: „Bei der stundenmäßigen Festlegung der Zeiträume, in denen die Beamtin Dienst zu versehen hat, ist auf die persönlichen Verhältnisse der Beamtin, insbesondere auf die Gründe, die zur Teilzeitbeschäftigung geführt haben, so weit Rücksicht zu nehmen, als nicht wichtige dienstliche Interessen entgegenstehen.“
  * § 23 Abs 8 Z 7: „Die Dienstbehörde kann auf Antrag der Beamtin eine Änderung des Ausmaßes oder die vorzeitige Beendigung der Teilzeitbeschäftigung verfügen, wenn keine wichtigen dienstlichen Interessen entgegenstehen.“
  * § 23 Abs 8 Z 8: „Auf Landeslehrerinnen, die Teilzeitbeschäftigung in Anspruch nehmen, ist § 47 Abs. 3 und 3a LDG 1984 anzuwenden.“
  * § 23 Abs 9: „Lassen bei den in Abs. 8 angeführten Beamtinnen die besonderen Umstände des Dienstes eine genaue Einhaltung eines ganzzahligen Ausmaßes an Stunden (bei Lehrerinnen an Unterrichtsstunden) nicht zu, so ist es so weit zu überschreiten, als es nötig ist, um seine Unterschreitung zu vermeiden.“
  * § 23 Abs 9a: „Die Bestimmungen über die Bandbreite bei der Teilzeitbeschäftigung sind auf Vertragslehrpersonen nach dem VBG, Landesvertragslehrpersonen nach dem Landesvertragslehrpersonengesetz 1966 - LVG, BGBl. Nr. 172/1966, und dem Land- und forstwirtschaftlichen Landesvertragslehrpersonengesetz - LLVG, BGBl. Nr. 244/1969, mit der Maßgabe anzuwenden, dass die für eine Vollbeschäftigung vorgesehene Lehrverpflichtung bzw. Jahresnorm um mindestens 20 vH reduziert wird und 30 vH nicht unterschreitet.“
  * § 23 Abs 10 Satz 1: „Eine im Abs. 8 angeführte Beamtin kann über die für sie maßgebende Wochendienstzeit hinaus zur Dienstleistung nur herangezogen werden, wenn die Dienstleistung zur Vermeidung eines Schadens unverzüglich notwendig ist und ein Bediensteter, dessen Wochendienstzeit (Lehrverpflichtung bzw. Jahresnorm) nicht herabgesetzt ist, nicht zur Verfügung steht.“
  * § 23 Abs 10 Satz 2: „Die Zeit einer solchen zusätzlichen Dienstleistung ist entweder durch Freizeit auszugleichen oder nach den besoldungsrechtlichen Vorschriften abzugelten.“
  * § 23 Abs 10 Satz 3: „Bei Lehrerinnen ist ein solcher Freizeitausgleich unzulässig.“
  * § 23 Abs 10 Satz 4: „Der erste Satz ist auf Lehrerinnen nicht anzuwenden, deren Lehrverpflichtung um höchstens 25% herabgesetzt ist.“
  * § 23 Abs 10a: „Abs. 10 ist auf Vertragsbedienstete und auf Landesvertragslehrpersonen nach dem Landesvertragslehrpersonengesetz 1966 (LVG), BGBl. Nr. 172 und dem Land- und forstwirtschaftlichen Landesvertragslehrpersonengesetz (LLVG), BGBl. Nr. 244/1969 sinngemäß anzuwenden.“
  * § 23 Abs 11 Satz 1: „§ 15h Abs. 1 ist auf Richteramtsanwärterinnen und Richterinnen mit der Maßgabe anzuwenden, dass sie Anspruch auf Teilzeitbeschäftigung in dem im § 15h Abs. 1 erster bis dritter Satz angeführten Zeitraum und Höchstausmaß haben.“
  * § 23 Abs 11 Satz 2: „Die Bestimmungen des § 15h Abs. 1 betreffend Ausmaß der Teilzeitbeschäftigung und des § 15j Abs. 5 und 6 sind auf Richteramtsanwärterinnen und Richterinnen mit folgenden Abweichungen anzuwenden:“
  * § 23 Abs 11 Z 1 Satz 1: „An die Stelle der Teilzeitbeschäftigung tritt die Teilauslastung.“
  * § 23 Abs 11 Z 1 Satz 2: „Unter Teilauslastung ist eine Ermäßigung des regelmäßigen Dienstes bis auf die Hälfte zu verstehen.“
  * § 23 Abs 11 Z 2: „Für die vorzeitige Beendigung einer Teilauslastung gilt § 76c RStDG.“
  * § 23 Abs 12 Satz 1: „Auf die übrigen von den Abs. 8 und 11 nicht erfassten Bediensteten sind die §§ 15h, 15i und 15j Abs. 10 mit der Maßgabe anzuwenden, dass“
  * § 23 Abs 12 Z 1: „eine Teilzeitbeschäftigung jedenfalls nicht zulässig ist, wenn die Bedienstete infolge der Teilzeitbeschäftigung aus wichtigen dienstlichen Gründen weder im Rahmen ihres bisherigen Arbeitsplatzes noch auf einem anderen ihrer dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz verwendet werden könnte, wobei die Ablehnung schriftlich zu begründen ist, und“
  * § 23 Abs 12 Z 2: „im § 15n Abs. 1 die Verweisung auf die §§ 10 und 12 mit den Änderungen anzuwenden ist, die sich aus den §§ 20 bis 22 ergeben.“
  * § 23 Abs 13 Satz 1: „§ 15f Abs. 4 ist nicht anzuwenden.“
  * § 23 Abs 13 Satz 2: „Wird der gemeinsame Haushalt der Mutter mit dem Kind aufgehoben, so endet die Karenz nach diesem Bundesgesetz.“
  * § 23 Abs 13 Satz 3: „Die Bedienstete gilt ab diesem Zeitpunkt bis zum Ende der ursprünglich nach diesem Bundesgesetz gewährten Karenz als gegen Entfall der Bezüge im Sinne der dienstrechtlichen Vorschriften beurlaubt.“
  * § 23 Abs 13 Satz 4: „Wenn es der Dienstgeber jedoch begehrt, hat die Bedienstete vorzeitig den Dienst anzutreten.“
  * § 23 Abs 13a: „§ 15f Abs. 4a ist auf öffentlich-rechtliche Dienstnehmerinnen mit der Maßgabe anzuwenden, dass ein vorzeitiges Ende der Karenz nicht gewährt werden kann.“
  * § 23 Abs 14: „§ 15e Abs. 2 ist auf Richterinnen nicht anzuwenden.“
  * § 23 Abs 15 Satz 1: „§ 15r ist nicht anzuwenden auf“
  * § 23 Abs 15 Z 1: „öffentlich-rechtliche Dienstnehmerinnen und“
  * § 23 Abs 15 Z 2: „Vertragsbedienstete, deren Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, soweit nicht durch Verordnung gemäß § 46 Abs. 1 letzter Satz des Betrieblichen Mitarbeiter- und Selbständigenvorsorgegesetzes (BMSVG), BGBl. I Nr. 100/2002, etwas anderes angeordnet wird.“
  * § 23 Abs 16: „§§ 15i, 15j Abs. 10, 15k und 15p sind auf öffentlich-rechtliche Dienstnehmerinnen nicht anzuwenden.“
  * § 23 Abs 17 Satz 1: „§ 15m ist auf Beamtinnen mit der Maßgabe anzuwenden, dass bei Ablehnung der Teilzeitbeschäftigung durch die Dienstbehörde gemäß Abs. 8 Z 3 die Dienstnehmerin an Stelle der Teilzeitbeschäftigung oder bis zur rechtskräftigen Bescheiderlassung Karenz beanspruchen kann.“
  * § 23 Abs 17 Satz 2: „Wurde die Teilzeitbeschäftigung rechtskräftig abgelehnt, kann die Beamtin binnen einer Woche nach Rechtskraft bekannt geben, dass sie Karenz längstens bis zu den in § 15 Abs. 1, 1a und 3a und § 15a Abs. 1 genannten Zeitpunkten in Anspruch nimmt.“
  * § 23 Abs 18 Satz 1: „§ 15n Abs. 2 zweiter Satz ist nicht anzuwenden.“
  * § 23 Abs 18 Satz 2: „Ist die Bedienstete der Ansicht wegen der beabsichtigten oder tatsächlich in Anspruch genommenen Teilzeitbeschäftigung gekündigt worden zu sein, hat der Dienstgeber die Beweislast dafür zu tragen, dass die Kündigung aus anderen Gründen erfolgt ist.“
  * § 23 Abs 18 Satz 3: „§ 15n Abs. 2 dritter bis letzter Satz ist nur dann anzuwenden, wenn dienstrechtliche Vorschriften bei der Kündigung keine schriftliche Begründung vorsehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Übergang (§ 40): Abs 8, 11, 12 und 16 bis 18 gelten in dieser Gestalt für Geburten nach dem 30. Juni 2004
(Abs 16); Abs 9a für Geburten und Adoptionen ab 1. Jänner 2016 (Abs 26); Abs 5 für Geburten und Adoptionen ab
1. August 2019 (Abs 31); Abs 3, 4a und 17 für Geburten und Adoptionen ab 1. November 2023 (Abs 32); Abs 8, 11, 12, 16 und
18 für Elternteilzeit, die ab 1. November 2023 bekannt gegeben wird (Abs 33); Abs 13a seit 5. Juli 2024 (Abs 35). Bei
Adoption und Pflege zählt der Tag der Aufnahme. Vor diesen Tagen antworten die Funktionen `vorStichtag`. Ohne Stichtag,
also nach geltendem Recht, antworten die Funktionen zu Abs 1, 2, 4, 6, 7, 10, 10a, 13, 14 und 15.

Jede Regelfunktion prüft zuerst § 18 (Träger), dann die Stellung, dann den Stichtag (`pruefe`). Die Gruppen und
Rechenkerne (`beamtinNachAbs8`, `ausmassKern`, `ueberschreiten` und so weiter) sind Hilfen ohne diese Prüfung.

Die Verweise auf das Dienstrecht (§§ 8 und 56 BDG 1979, §§ 47 und 55 LDG 1984, § 56 LLDG 1985, § 76c RStDG, LVG, LLVG)
werden nicht nachgebildet; ob eine Dienstnehmerin die genannte Funktion ausübt, ist Eingabe.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `Justiz` `MuttSchG §23` und `MSchG 1979 §23` (je 0 Treffer), `VwGH`
`MutterschutzG 1979 §23` (0), `VfGH` `MutterschutzG §23` (1).
* **VwGH 2003/12/0001** (ECLI:AT:VWGH:2004:2003120001.X03), zur Teilzeit bei einem gemischt verwendeten Arbeitsplatz
  (damals § 23 Abs 4 Z 2, heute Abs 8 Z 3): Eine Änderung der Aufgabenanteile innerhalb des bisherigen Arbeitsplatzes
  ist nicht von vornherein ausgeschlossen.
* **VfGH G379/2021** (ECLI:AT:VFGH:2022:G379.2021) betrifft den Mehrdienstzuschlag teilausgelasteter Richterinnen nach
  § 16 GehG und gibt § 23 Abs 10 und 11 nur wieder.

## Befunde

* **Kein Betrieb, keine Dauer (`mschg_teilzeit_ohne_betrieb`):** Beamtinnen an Bundesstellen, Landeslehrerinnen,
  Klassenlehrerinnen und Richterinnen brauchen weder drei Dienstjahre noch eine Mindestgröße. Das Höchstausmaß von
  sieben Jahren abzüglich Schutzfrist und Karenz gilt aber auch für sie.
* **Kein vorzeitiges Karenzende (`mschg_karenz_ende`):** Für öffentlich-rechtliche Dienstnehmerinnen kann es nicht
  gewährt werden.
* **Grenze der Vertragslehrpersonen (`mschg_bandbreite_lehrperson`):** höchstens 80 und mindestens 30 Prozent der
  vollen Lehrverpflichtung; darauf kommt es auch für den Rechtsanspruch an (`mschg_uebrige_bedienstete`).

## Offene Fragen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 17 Satz 1 ordnet die Karenz nach Ablehnung der Teilzeit „bis zur rechtskräftigen Bescheiderlassung“ an und wendet
  § 15m mit Maßgabe an. § 15m Abs 1 gibt eine Woche. Eine Lesart: Die Woche läuft schon ab der ersten, noch nicht
  rechtskräftigen Ablehnung. Andere Lesart: Die Maßgabe ersetzt sie, und eine Frist läuft erst nach Satz 2 ab der
  Rechtskraft. Das Modell nennt für Satz 1 keine Frist.
* Abs 8 nennt Klassenlehrerinnen „diese Beamtinnen“. Das trägt Abs 8 bis 10; für die übrigen Absätze, die auf die
  öffentlich-rechtliche Stellung abstellen, bleibt ihre Rechtsform offen.

## Annahmen

* ‚Die letzten vier Monate des Schuljahres‘ sind die vier Monate vor dem Beginn des nächsten Schuljahres (§ 2 SchZG: Das
  Schuljahr dauert bis zum Beginn des nächsten). Wann es beginnt, ist Eingabe, weil das Bundesland zählt
  (`SchZG.Schuljahr.schulbeginnTag`) und für Landesschulen Landesrecht gilt.
* Stundenmaße werden in Hundertstelstunden gerechnet.

## Nicht modelliert

* Die Folgen nach dem Dienstrecht (Bezüge, Zeitausgleich im Einzelnen, Bescheidverfahren).
* § 15j Abs 5 und 6 (einmalige Änderung), die Abs 8 und 11 mit Abweichungen anwenden.
* Die in § 23 verwiesenen Vorschriften außerhalb des MSchG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 MSchG 1979 (öffentlicher Dienst) | `mschg_teilzeit_ohne_betrieb`, `mschg_karenz_ende`, `mschg_bandbreite_lehrperson`

set_option autoImplicit false

/-! @nicht-modelliert 10008464/p23/abs4a/satz1: Nichtanwendung von § 15b Abs 7 Satz 2; an seine Stelle tritt Satz 2 hier.
    @nicht-modelliert 10008464/p23/abs7/satz2: Verweis auf § 56 Abs 4 BDG 1979.
    @nicht-modelliert 10008464/p23/abs8/z8: Verweis auf § 47 Abs 3 und 3a LDG 1984.
    @nicht-modelliert 10008464/p23/abs11/z2: Verweis auf § 76c RStDG.
    @nicht-modelliert 10008464/p23/abs18/satz1: Nichtanwendung von § 15n Abs 2 Satz 2; an seine Stelle tritt Satz 2 hier. -/

namespace AustrianLawLean.MSchG.OeffentlicherDienst23

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.MSchG.AdoptionKarenzRechte15c (Karenzfall massgeblicherTag)
open AustrianLawLean.MSchG.OeffentlicherDienst18

/-! ## Gruppen und gemeinsame Voraussetzungen -/

/-- Die „im Abs. 8 angeführte Beamtin“ (Abs 10): Abs 8 zählt vier Gruppen auf. Eine Beamtin, die keinem der anderen Fälle
    zugeordnet ist (`sonstigeBeamtin`), ist keine davon; für sie gilt Abs 12. Bei Schulaufsicht, Schulevaluation und
    unbekannter Stellung bleibt es offen, weil sie auch Bundesbeamtinnen sein können. -/
def beamtinNachAbs8 : Stellung → Wertung
  | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .klassenlehrerin => .ja
  | .schulaufsichtBeamtin | .sqmOderEvaluation | .unbekannt => .offen
  | .richterin | .richteramtsanwaerterin | .sonstigeBeamtin | .vertragsbedienstete | .vertragslehrperson
  | .landesvertragslehrperson => .nein

/-- Richterinnen und Richteramtsanwärterinnen (Abs 11). -/
def richterlich : Stellung → Wertung
  | .richterin | .richteramtsanwaerterin => .ja
  | .unbekannt => .offen
  | _ => .nein

/-- Lehrerinnen (Abs 4, Abs 10). -/
def lehrerin : Stellung → Wertung
  | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .klassenlehrerin | .vertragslehrperson
  | .landesvertragslehrperson => .ja
  | .unbekannt => .offen
  | _ => .nein

/-- Die Vertragslehrpersonen und Landesvertragslehrpersonen, für die Abs 9a die Bandbreite ändert. -/
def lehrperson9a : Stellung → Wertung
  | .vertragslehrperson | .landesvertragslehrperson => .ja
  | .unbekannt => .offen
  | _ => .nein

/-- Ergebnis einer Regel des § 23. Geprüft wird in dieser Reihenfolge: § 18 (Träger), Kreis (Stellung), Stichtag. -/
inductive Fall (α : Type) where
  | nichtNach18
  | offen18
  /-- Die Bestimmung nennt diese Stellung nicht. -/
  | nichtErfasst
  | stellungOffen
  /-- Die Fassung gilt noch nicht; die frühere wird nicht beantwortet. -/
  | vorStichtag
  | regel (x : α)
  deriving DecidableEq, Repr

/-- Der gemeinsame Baustein der Voraussetzungen. -/
def pruefe {α : Type} (t : Traeger) (kreis : Wertung) (abStichtag : Bool) (x : α) : Fall α :=
  match erfasst18 t with
  | .nein => .nichtNach18
  | .offen => .offen18
  | .ja => match kreis with
    | .nein => .nichtErfasst
    | .offen => .stellungOffen
    | .ja => if abStichtag then .regel x else .vorStichtag

/-- § 40 Abs 32 und 33: ab dem 1. November 2023. -/
def ab2023 (tag : Datum) : Bool := Datum.le ⟨2023, 11, 1⟩ tag

/-- Alle außer Richterinnen und Richteramtsanwärterinnen (Abs 8 Z 3 und 5, Abs 12). -/
def nichtRichterlich (s : Stellung) : Wertung := Wertung.nicht (richterlich s)

/-- Die „übrigen von den Abs. 8 und 11 nicht erfassten Bediensteten“ (Abs 12). -/
def uebrigeKreis (s : Stellung) : Wertung := Wertung.nicht (Wertung.oder (beamtinNachAbs8 s) (richterlich s))

/-! ## Karenz (Abs 1, 13, 13a, 15, 16) -/

/-- Ergebnis zur Karenz nach Ablauf der Meldefrist. -/
inductive Nachfrist where
  /-- Der Dienstgeber kann gewähren (Ermessen, kein Anspruch). -/
  | ermessen
  /-- Zwingende dienstliche Gründe stehen entgegen. -/
  | dienstlichAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 (§§ 15 Abs 3 und 15a Abs 3, letzter Satz): Karenz nach Ablauf der Fristen (geltendes Recht).
    @key 10008464/p23/abs1 -/
def karenzNachFristablauf (t : Traeger) (zwingendeGruende : Wertung) : Fall Nachfrist :=
  pruefe t .ja true (match zwingendeGruende with
    | .ja => .dienstlichAusgeschlossen
    | .nein => .ermessen
    | .offen => .offen)

/-- Wo die Karenz nach Aufhebung des gemeinsamen Haushalts steht (Abs 13). -/
inductive NachHaushalt where
  /-- Der Haushalt besteht: nichts ändert sich. -/
  | karenz
  /-- Gegen Entfall der Bezüge beurlaubt bis zum ursprünglichen Ende. -/
  | beurlaubt
  /-- Der Dienstgeber begehrt den Antritt. -/
  | dienstAntreten
  /-- Nach dem ursprünglichen Ende der Karenz. -/
  | dienst
  deriving DecidableEq, Repr

/-- § 23 Abs 13: § 15f Abs 4 gilt nicht. Mit dem Haushalt endet die Karenz; bis zu ihrem ursprünglichen Ende ist die
    Bedienstete beurlaubt und muss nur auf Begehren des Dienstgebers früher antreten (geltendes Recht).
    @key 10008464/p23/abs13/satz1, 10008464/p23/abs13/satz2, 10008464/p23/abs13/satz3, 10008464/p23/abs13/satz4 -/
def karenzNachAufhebung (t : Traeger) (aufgehoben antrittBegehrt : Bool) (tag urspruenglichesEnde : Datum) :
    Fall NachHaushalt :=
  pruefe t .ja true
    (if Datum.lt urspruenglichesEnde tag then .dienst
    else if !aufgehoben then .karenz
    else if antrittBegehrt then .dienstAntreten
    else .beurlaubt)

/-- Ob ein vorzeitiges Ende der Karenz vereinbart werden kann. -/
inductive VorzeitigesEnde where
  | nichtGewaehrbar
  /-- § 15f Abs 4a gilt unverändert. -/
  | nachParagraph15f
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 13a, seit 5. Juli 2024 (§ 40 Abs 35).
    @key 10008464/p23/abs13a -/
def vorzeitigesEnde (t : Traeger) (s : Stellung) (am : Datum) : Fall VorzeitigesEnde :=
  pruefe t .ja (Datum.le ⟨2024, 7, 5⟩ am) (match oeffentlichRechtlich s with
    | .ja => .nichtGewaehrbar
    | .nein => .nachParagraph15f
    | .offen => .offen)

theorem mschg_karenz_ende :
    karenzNachFristablauf .bund .ja = .regel .dienstlichAusgeschlossen ∧
    karenzNachFristablauf .bund .nein = .regel .ermessen ∧ karenzNachFristablauf .bund .offen = .regel .offen ∧
    karenzNachFristablauf .privat .nein = .nichtNach18 ∧ karenzNachFristablauf .unbekannt .nein = .offen18 ∧
    karenzNachAufhebung .bund true false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .regel .beurlaubt ∧
    karenzNachAufhebung .bund true false ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .regel .dienst ∧
    karenzNachAufhebung .bund true true ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .regel .dienstAntreten ∧
    karenzNachAufhebung .bund false true ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .regel .karenz ∧
    vorzeitigesEnde .bund .bundesbeamtin ⟨2024, 7, 5⟩ = .regel .nichtGewaehrbar ∧
    vorzeitigesEnde .bund .bundesbeamtin ⟨2024, 7, 4⟩ = .vorStichtag ∧
    vorzeitigesEnde .bund .vertragsbedienstete ⟨2026, 1, 1⟩ = .regel .nachParagraph15f ∧
    vorzeitigesEnde .bund .klassenlehrerin ⟨2026, 1, 1⟩ = .regel .offen := by decide +kernel

/-- § 23 Abs 16: Die §§ 15i, 15j Abs 10, 15k und 15p gelten für öffentlich-rechtliche Dienstnehmerinnen nicht; für
    Elternteilzeit, die ab dem 1. November 2023 bekannt gegeben wird (§ 40 Abs 33).
    @key 10008464/p23/abs16 -/
def vorschriftenAnwendbar16 (t : Traeger) (s : Stellung) (bekanntgabe : Datum) : Fall Wertung :=
  pruefe t .ja (ab2023 bekanntgabe) (Wertung.nicht (oeffentlichRechtlich s))

/-- § 23 Abs 15: § 15r gilt für öffentlich-rechtliche Dienstnehmerinnen und für Vertragsbedienstete mit Beginn vor
    2003 nicht; die Verordnung nach dem BMSVG bleibt offen (`KarenzErsatzAustritt15m.austrittsrecht`).
    @key 10008464/p23/abs15/satz1, 10008464/p23/abs15/z1, 10008464/p23/abs15/z2 -/
def austrittsrecht23 (t : Traeger) (d : KarenzErsatzAustritt15m.Dienst) : Fall Wertung :=
  pruefe t .ja true (KarenzErsatzAustritt15m.austrittsrecht d)

theorem mschg_oeffentlich_austritt_ausgeschlossen :
    austrittsrecht23 .bund .oeffentlichRechtlich = .regel .nein ∧
    austrittsrecht23 .bund (.vertragsbedienstet ⟨2002, 12, 31⟩) = .regel .offen ∧
    austrittsrecht23 .bund (.vertragsbedienstet ⟨2003, 1, 1⟩) = .regel .ja ∧
    austrittsrecht23 .privat .oeffentlichRechtlich = .nichtNach18 ∧
    vorschriftenAnwendbar16 .bund .bundesbeamtin ⟨2026, 1, 1⟩ = .regel .nein ∧
    vorschriftenAnwendbar16 .bund .vertragsbedienstete ⟨2023, 11, 1⟩ = .regel .ja ∧
    vorschriftenAnwendbar16 .bund .vertragsbedienstete ⟨2023, 10, 31⟩ = .vorStichtag ∧
    vorschriftenAnwendbar16 .bund .klassenlehrerin ⟨2026, 1, 1⟩ = .regel .offen ∧
    vorschriftenAnwendbar16 .privat .bundesbeamtin ⟨2026, 1, 1⟩ = .nichtNach18 := by decide +kernel

/-! ## Aufgeschobene Karenz (Abs 2 bis 4a) -/

/-- Zu welcher Zeit die aufgeschobene Karenz verbraucht wird. -/
inductive Zeitpunkt where
  /-- Zu dem von ihr gewünschten Zeitpunkt. -/
  | wunsch
  /-- § 15b ohne die Maßgabe des Abs 2. -/
  | nachParagraph15b
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 2: Die Maßgabe nennt die Beamtin; bei Richterinnen ist offen, ob sie mitgemeint sind (geltendes Recht).
    @key 10008464/p23/abs2 -/
def aufgeschobeneZeitpunkt (t : Traeger) (s : Stellung) : Fall Zeitpunkt :=
  pruefe t .ja true (match s with
    | .richterin | .richteramtsanwaerterin => .offen
    | _ => match oeffentlichRechtlich s with
      | .ja => .wunsch
      | .nein => .nachParagraph15b
      | .offen => .offen)

/-- § 23 Abs 3: Sind § 15b Abs 3 (ab dem zweiten Satz) und Abs 4 (Satz 2 und 3) anzuwenden? Für Geburten und
    Adoptionen ab 1. November 2023 (§ 40 Abs 32; bei Aufnahme zählt ihr Tag).
    @key 10008464/p23/abs3 -/
def verfahren15bAnwendbar (t : Traeger) (s : Stellung) (geburt : Datum) (aufnahme : Option Datum) : Fall Wertung :=
  pruefe t .ja (ab2023 (massgeblicherTag geburt aufnahme)) (match s with
    | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .klassenlehrerin
    | .richteramtsanwaerterin | .richterin => .nein
    | .schulaufsichtBeamtin | .sqmOderEvaluation | .unbekannt => .offen
    | .sonstigeBeamtin | .vertragsbedienstete | .vertragslehrperson | .landesvertragslehrperson => .ja)

/-- § 23 Abs 4: Eine Lehrerin kann die aufgeschobene Karenz (`beginn` bis `ende`, beide eingeschlossen) nicht in den
    letzten vier Monaten des Schuljahres nehmen, das mit dem Tag vor `naechsterSchulbeginn` endet. `beginn` muss davor
    liegen, sonst `none`. `some false`: ausgeschlossen; `some true`: nicht durch Abs 4.
    @key 10008464/p23/abs4 -/
def nichtImSchuljahresEnde (t : Traeger) (s : Stellung) (beginn ende naechsterSchulbeginn : Datum) :
    Fall (Option Bool) :=
  pruefe t (lehrerin s) true
    (if Datum.lt ende beginn || Datum.le naechsterSchulbeginn beginn then none
    else some (Datum.lt ende (monateZurueck naechsterSchulbeginn 4)))

/-- Schuljahr bis zum 14. September 2026: Die letzten vier Monate beginnen am 14. Mai. -/
theorem mschg_schuljahr :
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 2, 16⟩ ⟨2026, 5, 13⟩ ⟨2026, 9, 14⟩ = .regel (some true) ∧
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 2, 17⟩ ⟨2026, 5, 14⟩ ⟨2026, 9, 14⟩ = .regel (some false) ∧
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 9, 13⟩ ⟨2026, 12, 12⟩ ⟨2026, 9, 14⟩ = .regel (some false) ∧
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 9, 14⟩ ⟨2026, 12, 13⟩ ⟨2026, 9, 14⟩ = .regel none ∧
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 14⟩ = .regel none ∧
    nichtImSchuljahresEnde .art14Abs2 .landeslehrerin ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 14⟩ = .regel (some true) ∧
    nichtImSchuljahresEnde .bund .bundesbeamtin ⟨2026, 2, 17⟩ ⟨2026, 5, 14⟩ ⟨2026, 9, 14⟩ = .nichtErfasst ∧
    aufgeschobeneZeitpunkt .bund .bundesbeamtin = .regel .wunsch ∧
    aufgeschobeneZeitpunkt .bund .vertragsbedienstete = .regel .nachParagraph15b ∧
    aufgeschobeneZeitpunkt .bund .richterin = .regel .offen ∧
    aufgeschobeneZeitpunkt .bund .unbekannt = .regel .offen ∧
    verfahren15bAnwendbar .bund .richterin ⟨2023, 11, 1⟩ none = .regel .nein ∧
    verfahren15bAnwendbar .bund .richterin ⟨2023, 10, 31⟩ none = .vorStichtag ∧
    verfahren15bAnwendbar .bund .richterin ⟨2023, 10, 31⟩ (some ⟨2023, 11, 1⟩) = .regel .nein ∧
    verfahren15bAnwendbar .bund .vertragsbedienstete ⟨2024, 1, 1⟩ none = .regel .ja ∧
    verfahren15bAnwendbar .bund .unbekannt ⟨2024, 1, 1⟩ none = .regel .offen := by decide +kernel

/-! ## Beweislast und Begründung (Abs 4a und 18) -/

/-- Worum es geht: aufgeschobene Karenz (Abs 4a, Geburten und Adoptionen ab 1. November 2023, § 40 Abs 32) oder
    Teilzeit (Abs 18, Bekanntgaben ab 1. November 2023, § 40 Abs 33). -/
inductive Anlass23 where
  | aufgeschobeneKarenz (geburt : Datum) (aufnahme : Option Datum)
  | teilzeit (bekanntgabe : Datum)
  deriving DecidableEq, Repr

/-- Gilt die Regel für diesen Anlass schon? -/
def gilt23 : Anlass23 → Bool
  | .aufgeschobeneKarenz g a => ab2023 (massgeblicherTag g a)
  | .teilzeit b => ab2023 b

/-- Wer den anderen Kündigungsgrund beweisen muss. -/
inductive Beweislast where
  | dienstgeber
  /-- Abs 4a und 18 sagen nichts: Die Bedienstete ist nicht dieser Ansicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 23 Abs 4a Satz 2 (aufgeschobene Karenz) und Abs 18 Satz 2 (Teilzeit): Ist die Bedienstete der Ansicht, deswegen
    gekündigt worden zu sein, trägt der Dienstgeber die Beweislast.
    @key 10008464/p23/abs4a/satz2, 10008464/p23/abs18/satz2 -/
def beweislast (t : Traeger) (anlass : Anlass23) (ansichtDerBediensteten : Bool) : Fall Beweislast :=
  pruefe t .ja (gilt23 anlass) (if ansichtDerBediensteten then .dienstgeber else .nichtGeregelt)

/-- § 23 Abs 4a Satz 3 und Abs 18 Satz 3: Die §§ 15b Abs 7 und 15n Abs 2 (ab dem dritten Satz, Begründung) gelten nur,
    wenn das Dienstrecht keine schriftliche Begründung vorsieht.
    @key 10008464/p23/abs4a/satz3, 10008464/p23/abs18/satz3 -/
def begruendungNachMschg (t : Traeger) (anlass : Anlass23) (dienstrechtVerlangtSchriftlich : Wertung) : Fall Wertung :=
  pruefe t .ja (gilt23 anlass) (Wertung.nicht dienstrechtVerlangtSchriftlich)

theorem mschg_beweislast :
    beweislast .bund (.teilzeit ⟨2026, 1, 1⟩) true = .regel .dienstgeber ∧
    beweislast .bund (.teilzeit ⟨2026, 1, 1⟩) false = .regel .nichtGeregelt ∧
    beweislast .bund (.teilzeit ⟨2023, 10, 31⟩) true = .vorStichtag ∧
    beweislast .bund (.teilzeit ⟨2023, 11, 1⟩) true = .regel .dienstgeber ∧
    beweislast .bund (.aufgeschobeneKarenz ⟨2023, 10, 31⟩ none) true = .vorStichtag ∧
    beweislast .bund (.aufgeschobeneKarenz ⟨2023, 10, 31⟩ (some ⟨2023, 11, 1⟩)) true = .regel .dienstgeber ∧
    beweislast (.landGemeinde .nein) (.teilzeit ⟨2026, 1, 1⟩) true = .nichtNach18 ∧
    begruendungNachMschg .bund (.teilzeit ⟨2026, 1, 1⟩) .ja = .regel .nein ∧
    begruendungNachMschg .bund (.teilzeit ⟨2026, 1, 1⟩) .nein = .regel .ja ∧
    begruendungNachMschg .bund (.teilzeit ⟨2026, 1, 1⟩) .offen = .regel .offen := by decide +kernel

/-! ## Anrechnung, Beschäftigung neben der Karenz (Abs 5 bis 7, 14) -/

/-- Wonach sich die Anrechnung der Karenz richtet. -/
inductive Anrechnung where
  /-- § 15f Abs 1 letzter Satz: volle Anrechnung bis zur Höchstdauer. -/
  | nachParagraph15f
  | nachDienstrecht
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 5, für Geburten und Adoptionen ab 1. August 2019 (§ 40 Abs 31; bei Aufnahme zählt ihr Tag).
    @key 10008464/p23/abs5 -/
def anrechnung (t : Traeger) (geburt : Datum) (aufnahme : Option Datum) (dienstrechtBestimmtAnderes : Wertung) :
    Fall Anrechnung :=
  pruefe t .ja (Datum.le ⟨2019, 8, 1⟩ (massgeblicherTag geburt aufnahme)) (match dienstrechtBestimmtAnderes with
    | .ja => .nachDienstrecht
    | .nein => .nachParagraph15f
    | .offen => .offen)

/-- § 23 Abs 6 und 14: Ist § 15e Abs 2 (bis 13 Wochen im Jahr über der Geringfügigkeitsgrenze) anwendbar?
    `leitungOderAufsicht`: eine in Abs 6 genannte Leitungsfunktion oder Schulaufsichtsfunktion (geltendes Recht).
    @key 10008464/p23/abs6, 10008464/p23/abs14 -/
def wochen13Anwendbar (t : Traeger) (s : Stellung) (leitungOderAufsicht : Wertung) : Fall Wertung :=
  pruefe t .ja true (match s with
    | .richterin | .schulaufsichtBeamtin | .sqmOderEvaluation => .nein
    | _ => match lehrerin s with
      | .ja => Wertung.nicht leitungOderAufsicht
      | .nein => .ja
      | .offen => .offen)

/-- § 23 Abs 7 Satz 1: Eine Beschäftigung nach § 15e Abs 3 (bei einem anderen Dienstgeber) braucht die Genehmigung der
    Dienstbehörde. `none`: keine solche Beschäftigung (geltendes Recht).
    @key 10008464/p23/abs7/satz1 -/
def andererDienstgeber (t : Traeger) (beschaeftigungNach15eAbs3 genehmigt : Bool) : Fall (Option Bool) :=
  pruefe t .ja true (if beschaeftigungNach15eAbs3 then some genehmigt else none)

theorem mschg_anrechnung_nebenbeschaeftigung :
    anrechnung .bund ⟨2019, 8, 1⟩ none .nein = .regel .nachParagraph15f ∧
    anrechnung .bund ⟨2019, 7, 31⟩ none .nein = .vorStichtag ∧
    anrechnung .bund ⟨2018, 1, 1⟩ (some ⟨2019, 8, 1⟩) .nein = .regel .nachParagraph15f ∧
    anrechnung .bund ⟨2020, 1, 1⟩ none .ja = .regel .nachDienstrecht ∧
    anrechnung .bund ⟨2020, 1, 1⟩ none .offen = .regel .offen ∧
    wochen13Anwendbar .bund .richterin .nein = .regel .nein ∧
    wochen13Anwendbar .bund .richteramtsanwaerterin .nein = .regel .ja ∧
    wochen13Anwendbar .bund .schulaufsichtBeamtin .nein = .regel .nein ∧
    wochen13Anwendbar .bund .landeslehrerin .ja = .regel .nein ∧
    wochen13Anwendbar .bund .landeslehrerin .nein = .regel .ja ∧
    wochen13Anwendbar .bund .bundesbeamtin .ja = .regel .ja ∧
    wochen13Anwendbar .bund .unbekannt .nein = .regel .offen ∧
    andererDienstgeber .bund true false = .regel (some false) ∧
    andererDienstgeber .bund true true = .regel (some true) ∧
    andererDienstgeber .bund false false = .regel none := by decide +kernel

/-! ## Anspruch auf Teilzeit und Teilauslastung (Abs 8 Satz 1, Abs 11) -/

/-- Ergebnis zum Anspruch. -/
inductive Teilzeit23 where
  /-- Anspruch auf Teilzeitbeschäftigung (Abs 8). -/
  | teilzeit
  /-- Anspruch auf Teilauslastung (Abs 11). -/
  | teilauslastung
  /-- Weder Abs 8 noch Abs 11: Abs 12 mit den §§ 15h und 15i. -/
  | nachAbs12
  /-- Eine Voraussetzung nach Abs 8 oder 11 fehlt. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- Der Sachverhalt für den Anspruch. -/
structure Teilzeitfall23 where
  /-- Tag, an dem die Absicht der Elternteilzeit bekannt gegeben wird (§ 40 Abs 33). -/
  bekanntgabe : Datum
  geburt : Datum
  am : Datum
  /-- § 15j Abs 1. -/
  haushaltOderObsorge : Bool
  vaterInKarenz : Bool
  /-- Dauer des Beschäftigungsverbots nach § 5 Abs 1, in Monaten (§ 15h Abs 1 Satz 2). -/
  verbotMonate : Nat
  /-- Karenz beider Eltern für dieses Kind, in Monaten. -/
  karenzBeiderMonate : Nat
  /-- Monate vom siebten Geburtstag bis zum späteren Schuleintritt (§ 15h Abs 1 Satz 3). -/
  zusatzSchuleintritt : Nat
  /-- § 15j Abs 2: Teilzeit für dieses Kind schon einmal in Anspruch genommen. -/
  schonFuerDiesesKind : Bool
  deriving DecidableEq, Repr

/-- § 15j Abs 1 und 2 und § 15h Abs 1: Haushalt oder Obsorge, Vater nicht in Karenz, Kind unter acht, noch nicht für
    dieses Kind genommen, und vom Höchstausmaß (`Mutterschutz.hoechstdauerMonate`) bleiben mindestens die zwei Monate,
    die eine Teilzeit dauern muss. § 23 nimmt § 15j Abs 2 nicht aus (Abs 16 schließt nur Abs 10 aus). -/
def voraussetzungen23 (f : Teilzeitfall23) : Bool :=
  f.haushaltOderObsorge && !f.vaterInKarenz && Datum.lt f.am (Datum.plusMonate f.geburt 96) &&
    !f.schonFuerDiesesKind &&
    decide (2 ≤ Mutterschutz.hoechstdauerMonate f.verbotMonate f.karenzBeiderMonate f.zusatzSchuleintritt)

/-- § 23 Abs 8 Satz 1 und Abs 11 Satz 1: Anspruch ohne Dienstdauer, Betriebsgröße und Bandbreite, im Zeitraum bis zum
    Ablauf des achten Lebensjahres und im Höchstausmaß. Für Bekanntgaben ab 1. November 2023 (§ 40 Abs 33).
    @key 10008464/p23/abs8/satz1, 10008464/p23/abs11/satz1, 10008464/p23/abs11/z1/satz1 -/
def teilzeitAnspruch (t : Traeger) (s : Stellung) (f : Teilzeitfall23) : Fall Teilzeit23 :=
  pruefe t .ja (ab2023 f.bekanntgabe)
    (match beamtinNachAbs8 s, richterlich s with
    | .ja, _ => if voraussetzungen23 f then .teilzeit else .keinAnspruch
    | _, .ja => if voraussetzungen23 f then .teilauslastung else .keinAnspruch
    | .nein, .nein => .nachAbs12
    | _, _ => .offen)

/-- Die Beamtin hat den Anspruch ohne Angaben zu Dienstdauer und Betrieb; die Vertragsbedienstete fällt unter
    Abs 12. Er endet mit dem achten Geburtstag und mit dem verbrauchten Höchstausmaß (84 Monate abzüglich Schutzfrist
    und Karenz; mindestens zwei Monate müssen bleiben). -/
theorem mschg_teilzeit_ohne_betrieb :
    let f : Teilzeitfall23 := ⟨⟨2026, 1, 1⟩, ⟨2025, 3, 10⟩, ⟨2026, 1, 1⟩, true, false, 2, 22, 0, false⟩
    teilzeitAnspruch .bund .bundesbeamtin f = .regel .teilzeit ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with am := ⟨2033, 3, 9⟩ } = .regel .teilzeit ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with am := ⟨2033, 3, 10⟩ } = .regel .keinAnspruch ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with karenzBeiderMonate := 80 } = .regel .teilzeit ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with karenzBeiderMonate := 81 } = .regel .keinAnspruch ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with karenzBeiderMonate := 81, zusatzSchuleintritt := 1 }
      = .regel .teilzeit ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with schonFuerDiesesKind := true } = .regel .keinAnspruch ∧
    teilzeitAnspruch .bund .landeslehrerin { f with haushaltOderObsorge := false } = .regel .keinAnspruch ∧
    teilzeitAnspruch .bund .richterin f = .regel .teilauslastung ∧
    teilzeitAnspruch .bund .richterin { f with vaterInKarenz := true } = .regel .keinAnspruch ∧
    teilzeitAnspruch .bund .vertragsbedienstete f = .regel .nachAbs12 ∧
    teilzeitAnspruch .bund .sonstigeBeamtin f = .regel .nachAbs12 ∧
    teilzeitAnspruch .bund .schulaufsichtBeamtin f = .regel .offen ∧
    teilzeitAnspruch .bund .unbekannt f = .regel .offen ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with bekanntgabe := ⟨2023, 10, 31⟩ } = .vorStichtag ∧
    teilzeitAnspruch .bund .bundesbeamtin { f with bekanntgabe := ⟨2023, 11, 1⟩ } = .regel .teilzeit ∧
    teilzeitAnspruch .privat .bundesbeamtin f = .nichtNach18 := by decide +kernel

/-! ## Ausmaß (Abs 8 Z 1 und 2, Abs 9, 9a, 11 Z 1) -/

/-- Rechenkern zu Abs 9: auf das nächste Vielfache von `schritt` aufrunden. Alle Werte in Hundertstelstunden
    (1150 sind 11,5 Stunden). `aufSchritt n 100 = n` heißt: ein ganzzahliges Stundenausmaß. -/
def ueberschreiten (wunsch schritt : Nat) : Nat := (wunsch + schritt - 1) / schritt * schritt

/-- Rechenkern zu Abs 8 Z 1 und 2 und Abs 9. `voll`, `neu` in Hundertstelstunden. -/
def ausmassKern (voll neu : Nat) (kinderbetreuungsgeld genauNichtMoeglich : Wertung) : Wertung :=
  if neu = 0 ∨ voll ≤ neu then .nein
  else Wertung.und (if ueberschreiten neu 100 = neu then .ja else genauNichtMoeglich)
    (if voll ≤ 2 * neu then .ja else kinderbetreuungsgeld)

/-- § 23 Abs 8 Z 1 und 2 und Abs 9: Ist eine Herabsetzung von `voll` auf `neu` (Hundertstelstunden) zu gewähren?
    Bis auf die Hälfte; darunter nur, solange die Mutter Anspruch auf Kinderbetreuungsgeld hat. Die verbleibende Zeit
    ist grundsätzlich ein ganzzahliges Stundenausmaß. Lässt der Dienst das nicht zu (`genauNichtMoeglich`), darf es so
    weit überschritten werden, wie nötig (`ueberschreiten`); ob mehr als nötig überschritten wird, prüft die Funktion
    nicht. Vorausgesetzt ist der Anspruch nach `teilzeitAnspruch`.
    @key 10008464/p23/abs8/satz2, 10008464/p23/abs8/z1/satz1, 10008464/p23/abs8/z1/lita, 10008464/p23/abs8/z1/litb, 10008464/p23/abs8/z1/s1, 10008464/p23/abs8/z2/satz1, 10008464/p23/abs8/z2/satz2, 10008464/p23/abs8/z2/lita, 10008464/p23/abs8/z2/litb, 10008464/p23/abs8/z2/s1, 10008464/p23/abs9 -/
def ausmass (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (voll neu : Nat)
    (kinderbetreuungsgeld genauNichtMoeglich : Wertung) : Fall Wertung :=
  pruefe t (beamtinNachAbs8 s) (ab2023 bekanntgabe) (ausmassKern voll neu kinderbetreuungsgeld genauNichtMoeglich)

/-- § 23 Abs 11 Z 1 Satz 2: Teilauslastung ist eine Ermäßigung bis auf die Hälfte.
    @key 10008464/p23/abs11/satz2, 10008464/p23/abs11/z1/satz2 -/
def teilauslastungAusmass (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (voll neu : Nat) : Fall Bool :=
  pruefe t (richterlich s) (ab2023 bekanntgabe) (decide (neu < voll) && decide (voll ≤ 2 * neu))

/-- Rechenkern zu Abs 9a: mindestens 20 vH weniger als die volle Lehrverpflichtung, nicht unter 30 vH. -/
def bandbreite9a (voll neu : Nat) : Bool := decide (neu * 100 ≤ voll * 80) && decide (voll * 30 ≤ neu * 100)

/-- § 23 Abs 9a: Bandbreite der Vertragslehrpersonen und Landesvertragslehrpersonen, für Geburten und Adoptionen ab
    1. Jänner 2016 (§ 40 Abs 26).
    @key 10008464/p23/abs9a -/
def bandbreiteLehrperson (t : Traeger) (s : Stellung) (geburt : Datum) (aufnahme : Option Datum) (voll neu : Nat) :
    Fall Bool :=
  pruefe t (lehrperson9a s) (Datum.le ⟨2016, 1, 1⟩ (massgeblicherTag geburt aufnahme)) (bandbreite9a voll neu)

theorem mschg_ausmass :
    let am : Datum := ⟨2026, 1, 1⟩
    let k := fun n g gn => ausmass .bund .bundesbeamtin am 4000 n g gn
    k 2000 .nein .nein = .regel .ja ∧ k 1900 .nein .nein = .regel .nein ∧ k 1900 .ja .nein = .regel .ja ∧
    k 1900 .offen .nein = .regel .offen ∧ k 3900 .nein .nein = .regel .ja ∧ k 4000 .ja .ja = .regel .nein ∧
    k 0 .ja .ja = .regel .nein ∧ k 2050 .ja .nein = .regel .nein ∧ k 2050 .ja .ja = .regel .ja ∧
    k 2050 .ja .offen = .regel .offen ∧ k 1950 .nein .ja = .regel .nein ∧ k 1950 .offen .ja = .regel .offen ∧
    ausmass .bund .richterin am 4000 2000 .nein .nein = .nichtErfasst ∧
    ausmass .bund .bundesbeamtin ⟨2023, 10, 31⟩ 4000 2000 .nein .nein = .vorStichtag ∧
    ueberschreiten 2000 100 = 2000 ∧ ueberschreiten 2001 100 = 2100 ∧ ueberschreiten 2050 100 = 2100 ∧
    ueberschreiten 1000 300 = 1200 ∧
    teilauslastungAusmass .bund .richterin am 100 50 = .regel true ∧
    teilauslastungAusmass .bund .richterin am 100 49 = .regel false ∧
    teilauslastungAusmass .bund .richterin am 100 100 = .regel false ∧
    teilauslastungAusmass .bund .bundesbeamtin am 100 50 = .nichtErfasst := by decide +kernel

theorem mschg_bandbreite_lehrperson :
    let g : Datum := ⟨2025, 1, 1⟩
    let k := fun s n => bandbreiteLehrperson .bund s g none 2000 n
    k .vertragslehrperson 1600 = .regel true ∧ k .vertragslehrperson 1601 = .regel false ∧
    k .landesvertragslehrperson 600 = .regel true ∧ k .landesvertragslehrperson 599 = .regel false ∧
    k .landeslehrerin 1000 = .nichtErfasst ∧ k .unbekannt 1000 = .stellungOffen ∧
    bandbreiteLehrperson .bund .vertragslehrperson ⟨2015, 12, 31⟩ none 2000 1000 = .vorStichtag ∧
    bandbreiteLehrperson .bund .vertragslehrperson ⟨2016, 1, 1⟩ none 2000 1000 = .regel true := by decide +kernel

/-! ## Ablehnung, Rücksicht, Änderung (Abs 8 Z 3 bis 7, Abs 12) -/

/-- Ergebnis zur Ablehnung. -/
inductive Ablehnung where
  | unzulaessig
  /-- Die Schriftform der Begründung fehlt. -/
  | begruendungFehlt
  /-- Die notwendige Voraussetzung liegt vor; mehr sagt Z 3 nicht. -/
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 8 Z 3 und Abs 12 Z 1: Abgelehnt werden darf nur, wenn die Verwendung aus wichtigen dienstlichen Gründen
    weder im bisherigen noch auf einem zumindest entsprechenden anderen Arbeitsplatz möglich ist; schriftlich zu
    begründen. Für Richterinnen nennt § 23 das nicht.
    @key 10008464/p23/abs8/z3/satz1, 10008464/p23/abs8/z3/satz2, 10008464/p23/abs12/z1 -/
def ablehnung (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (bisherigerPlatz andererPlatz : Wertung)
    (schriftlichBegruendet : Bool) : Fall Ablehnung :=
  pruefe t (nichtRichterlich s) (ab2023 bekanntgabe) (match Wertung.oder bisherigerPlatz andererPlatz with
    | .ja => .unzulaessig
    | .offen => .offen
    | .nein => if schriftlichBegruendet then .nichtAusgeschlossen else .begruendungFehlt)

/-- § 23 Abs 8 Z 4: Der Kündigungs- und Entlassungsschutz, der bis `schutzEnde` dauert, gilt auch während eines
    Rechtsmittelverfahrens über die Ablehnung.
    @key 10008464/p23/abs8/z4 -/
def schutzBesteht (t : Traeger) (s : Stellung) (bekanntgabe tag schutzEnde : Datum) (rechtsmittelLaeuft : Bool) :
    Fall Bool :=
  pruefe t (beamtinNachAbs8 s) (ab2023 bekanntgabe) (Datum.le tag schutzEnde || rechtsmittelLaeuft)

/-- § 23 Abs 8 Z 5 und Abs 12 Z 2: Welche Absätze des § 10 gelten über § 15n Abs 1 (mit den Änderungen der §§ 20 bis 22)?
    @key 10008464/p23/abs8/z5, 10008464/p23/abs12/z2 -/
def paragraph10Ueber15n (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (absatz : Nat) : Fall Bool :=
  pruefe t (nichtRichterlich s) (ab2023 bekanntgabe) (gilt10 absatz)

/-- § 23 Abs 8 Z 5 und Abs 12 Z 2 zu § 12: Über § 15n Abs 1 gilt § 12 mit der Änderung des § 22 Abs 1.
    @key 10008464/p23/abs8/z5, 10008464/p23/abs12/z2 -/
def paragraph12Ueber15n (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (a : Beendigungsart) : Fall Bool :=
  pruefe t (nichtRichterlich s) (ab2023 bekanntgabe) (gilt12 a)

/-- Ergebnis zur Lage der Dienststunden. -/
inductive Ruecksicht where
  | persoenlicheVerhaeltnisse
  | dienstlicheInteressenGehenVor
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 8 Z 6: Rücksicht auf die persönlichen Verhältnisse, soweit nicht wichtige dienstliche Interessen
    entgegenstehen.
    @key 10008464/p23/abs8/z6 -/
def lageDerStunden (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (wichtigeInteressen : Wertung) :
    Fall Ruecksicht :=
  pruefe t (beamtinNachAbs8 s) (ab2023 bekanntgabe) (match wichtigeInteressen with
    | .nein => .persoenlicheVerhaeltnisse
    | .ja => .dienstlicheInteressenGehenVor
    | .offen => .offen)

/-- Ergebnis zu Änderung oder vorzeitiger Beendigung. -/
inductive Aenderung where
  /-- Die Dienstbehörde kann verfügen (Ermessen). -/
  | ermessen
  | nichtNachZ7
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 8 Z 7: auf Antrag, wenn keine wichtigen dienstlichen Interessen entgegenstehen.
    @key 10008464/p23/abs8/z7 -/
def aenderung (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (antrag : Bool) (wichtigeInteressen : Wertung) :
    Fall Aenderung :=
  pruefe t (beamtinNachAbs8 s) (ab2023 bekanntgabe)
    (if !antrag then .nichtNachZ7
    else match wichtigeInteressen with
      | .nein => .ermessen
      | .ja => .nichtNachZ7
      | .offen => .offen)

theorem mschg_ablehnung :
    let am : Datum := ⟨2026, 1, 1⟩
    let a := fun x y z => ablehnung .bund .bundesbeamtin am x y z
    a .ja .nein true = .regel .unzulaessig ∧ a .nein .ja true = .regel .unzulaessig ∧
    a .nein .nein true = .regel .nichtAusgeschlossen ∧ a .nein .nein false = .regel .begruendungFehlt ∧
    a .offen .nein true = .regel .offen ∧
    ablehnung .bund .vertragsbedienstete am .ja .nein true = .regel .unzulaessig ∧
    ablehnung .bund .richterin am .ja .nein true = .nichtErfasst ∧
    schutzBesteht .bund .bundesbeamtin am ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ false = .regel true ∧
    schutzBesteht .bund .bundesbeamtin am ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false = .regel false ∧
    schutzBesteht .bund .bundesbeamtin am ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true = .regel true ∧
    schutzBesteht .bund .vertragsbedienstete am ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true = .nichtErfasst ∧
    paragraph10Ueber15n .bund .bundesbeamtin am 3 = .regel false ∧
    paragraph10Ueber15n .bund .vertragsbedienstete am 1 = .regel true ∧
    paragraph12Ueber15n .bund .bundesbeamtin am .entlassung = .regel true ∧
    paragraph12Ueber15n .bund .bundesbeamtin am .erloeschenKraftGesetzes = .regel false ∧
    paragraph12Ueber15n .bund .richterin am .entlassung = .nichtErfasst ∧
    lageDerStunden .bund .bundesbeamtin am .nein = .regel .persoenlicheVerhaeltnisse ∧
    lageDerStunden .bund .bundesbeamtin am .ja = .regel .dienstlicheInteressenGehenVor ∧
    lageDerStunden .bund .bundesbeamtin am .offen = .regel .offen ∧
    aenderung .bund .bundesbeamtin am true .nein = .regel .ermessen ∧
    aenderung .bund .bundesbeamtin am true .ja = .regel .nichtNachZ7 ∧
    aenderung .bund .bundesbeamtin am false .nein = .regel .nichtNachZ7 ∧
    aenderung .bund .bundesbeamtin am true .offen = .regel .offen := by decide +kernel

/-! ## Die übrigen Bediensteten (Abs 12) -/

/-- Ergebnis für die übrigen Bediensteten. -/
inductive Uebrige where
  | unzulaessig
  /-- Die §§ 15h und 15i (`Mutterschutz.teilzeit`). -/
  | nachParagraph15h (a : Mutterschutz.Anspruch)
  /-- Kein Rechtsanspruch nach § 15h; § 15i und § 15j Abs 10 gelten für öffentlich-rechtliche Dienstnehmerinnen nicht
      (Abs 16). -/
  | ohneVereinbarungsweg
  | offen
  deriving DecidableEq, Repr

/-- § 15h Abs 1 und § 15j Abs 1 für Vertragslehrpersonen: an die Stelle der Bandbreite des § 15h Abs 1 Z 3 (20 vH von
    der bisherigen Zeit, mindestens zwölf Stunden) tritt Abs 9a (von der vollen Lehrverpflichtung `voll`, in derselben
    Einheit wie `stundenNeu`). -/
def lehrpersonTeilzeit (voll : Nat) (z : Mutterschutz.Teilzeit) : Mutterschutz.Anspruch :=
  if !Mutterschutz.gemeinsameVoraussetzungen z || !Mutterschutz.echteVerringerung z then .ausgeschlossen
  else if 36 ≤ z.dienstverhaeltnisMonate && 20 < z.dienstnehmerImBetrieb && !z.lehrling && bandbreite9a voll z.stundenNeu
  then .rechtsanspruch else .nurVereinbarung

/-- § 23 Abs 12 und 9a: Für die nicht von Abs 8 und 11 Erfassten gelten die §§ 15h, 15i und 15j Abs 10; ohne
    verwendbaren Arbeitsplatz ist die Teilzeit jedenfalls unzulässig. Für Vertragslehrpersonen gilt die Bandbreite des
    Abs 9a (`volleLehrverpflichtung` zählt nur dort), für öffentlich-rechtliche entfällt der Weg über die Vereinbarung
    (Abs 16). Für Bekanntgaben ab 1. November 2023.
    @key 10008464/p23/abs12/satz1, 10008464/p23/abs9a -/
def uebrigeBedienstete (t : Traeger) (s : Stellung) (bekanntgabe : Datum) (bisherigerPlatz andererPlatz : Wertung)
    (volleLehrverpflichtung : Nat) (z : Mutterschutz.Teilzeit) : Fall Uebrige :=
  let a := if lehrperson9a s = .ja then lehrpersonTeilzeit volleLehrverpflichtung z else Mutterschutz.teilzeit z
  pruefe t (uebrigeKreis s) (ab2023 bekanntgabe) (match Wertung.oder bisherigerPlatz andererPlatz with
    | .nein => .unzulaessig
    | .offen => .offen
    | .ja => if a = .nurVereinbarung then match oeffentlichRechtlich s with
        | .ja => .ohneVereinbarungsweg
        | .offen => .offen
        | .nein => .nachParagraph15h a
      else .nachParagraph15h a)

theorem mschg_uebrige_bedienstete :
    let am : Datum := ⟨2026, 1, 1⟩
    let z : Mutterschutz.Teilzeit := ⟨40, 25, 40, 30, 1, false, true, false⟩
    let l : Mutterschutz.Teilzeit := ⟨40, 25, 20, 10, 1, false, true, false⟩
    uebrigeBedienstete .bund .vertragsbedienstete am .nein .nein 0 z = .regel .unzulaessig ∧
    uebrigeBedienstete .bund .vertragsbedienstete am .offen .nein 0 z = .regel .offen ∧
    uebrigeBedienstete .bund .vertragsbedienstete am .ja .nein 0 z = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragsbedienstete am .nein .ja 0 { z with stundenNeu := 35 }
      = .regel (.nachParagraph15h .nurVereinbarung) ∧
    uebrigeBedienstete .bund .sonstigeBeamtin am .ja .nein 0 { z with stundenNeu := 35 }
      = .regel .ohneVereinbarungsweg ∧
    uebrigeBedienstete .bund .sonstigeBeamtin am .ja .nein 0 z = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 l = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .landesvertragslehrperson am .ja .nein 20 { l with stundenNeu := 16 }
      = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with stundenNeu := 17 }
      = .regel (.nachParagraph15h .nurVereinbarung) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with stundenNeu := 6 }
      = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with stundenNeu := 5 }
      = .regel (.nachParagraph15h .nurVereinbarung) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with stundenNeu := 20 }
      = .regel (.nachParagraph15h .ausgeschlossen) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with dienstverhaeltnisMonate := 36 }
      = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with dienstverhaeltnisMonate := 35 }
      = .regel (.nachParagraph15h .nurVereinbarung) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with dienstnehmerImBetrieb := 21 }
      = .regel (.nachParagraph15h .rechtsanspruch) ∧
    uebrigeBedienstete .bund .vertragslehrperson am .ja .nein 20 { l with dienstnehmerImBetrieb := 20 }
      = .regel (.nachParagraph15h .nurVereinbarung) ∧
    uebrigeBedienstete .bund .bundesbeamtin am .ja .nein 0 z = .nichtErfasst ∧
    uebrigeBedienstete .bund .richterin am .ja .nein 0 z = .nichtErfasst ∧
    uebrigeBedienstete .bund .unbekannt am .ja .nein 0 z = .stellungOffen ∧
    uebrigeBedienstete .bund .vertragsbedienstete ⟨2023, 10, 31⟩ .ja .nein 0 z = .vorStichtag := by decide +kernel

/-! ## Mehrdienst (Abs 10 und 10a) -/

/-- Ob eine teilzeitbeschäftigte Bedienstete zu zusätzlicher Dienstleistung herangezogen werden darf. -/
inductive Mehrdienst where
  | unzulaessig
  /-- Die notwendigen Voraussetzungen liegen vor. -/
  | nichtAusgeschlossen
  /-- Lehrerin mit höchstens 25 % Herabsetzung: Satz 1 gilt nicht. -/
  | satz1GiltNicht
  /-- Keine Herabsetzung: Abs 10 betrifft nur die herabgesetzte Zeit. -/
  | keineTeilzeit
  | offen
  deriving DecidableEq, Repr

/-- Die von Abs 10 und 10a Erfassten. -/
def von10Erfasst : Stellung → Wertung
  | .vertragsbedienstete | .vertragslehrperson | .landesvertragslehrperson => .ja
  | s => beamtinNachAbs8 s

/-- § 23 Abs 10 Satz 1 und 4, Abs 10a: nur, wenn zur Vermeidung eines Schadens unverzüglich notwendig und niemand mit
    voller Zeit verfügbar ist. `voll` und `neu` in derselben Einheit (geltendes Recht).
    @key 10008464/p23/abs10/satz1, 10008464/p23/abs10/satz4, 10008464/p23/abs10a -/
def mehrdienst (t : Traeger) (s : Stellung) (notwendig vollzeitVerfuegbar : Wertung) (voll neu : Nat) :
    Fall Mehrdienst :=
  pruefe t (von10Erfasst s) true
    (if neu = 0 ∨ voll ≤ neu then .keineTeilzeit
    else if lehrerin s = .ja ∧ voll * 75 ≤ neu * 100 then .satz1GiltNicht
    else match Wertung.und notwendig (Wertung.nicht vollzeitVerfuegbar) with
      | .ja => .nichtAusgeschlossen
      | .nein => .unzulaessig
      | .offen => .offen)

/-- Wie die zusätzliche Zeit abgegolten wird. -/
inductive Ausgleich where
  | freizeitOderBezahlung
  | nurBezahlung
  | keineTeilzeit
  deriving DecidableEq, Repr

/-- § 23 Abs 10 Satz 2 und 3, Abs 10a: Freizeit oder Bezahlung; bei Lehrerinnen kein Freizeitausgleich.
    @key 10008464/p23/abs10/satz2, 10008464/p23/abs10/satz3 -/
def ausgleich (t : Traeger) (s : Stellung) (voll neu : Nat) : Fall Ausgleich :=
  pruefe t (von10Erfasst s) true
    (if neu = 0 ∨ voll ≤ neu then .keineTeilzeit
    else if lehrerin s = .ja then .nurBezahlung
    else .freizeitOderBezahlung)

theorem mschg_mehrdienst :
    let m := fun s x y n => mehrdienst .bund s x y 4000 n
    m .bundesbeamtin .ja .nein 2000 = .regel .nichtAusgeschlossen ∧
    m .bundesbeamtin .ja .ja 2000 = .regel .unzulaessig ∧
    m .bundesbeamtin .nein .nein 2000 = .regel .unzulaessig ∧
    m .vertragsbedienstete .offen .nein 2000 = .regel .offen ∧
    m .bundesbeamtin .ja .nein 3000 = .regel .nichtAusgeschlossen ∧
    m .bundesbeamtin .nein .nein 4000 = .regel .keineTeilzeit ∧
    m .bundesbeamtin .nein .nein 0 = .regel .keineTeilzeit ∧
    mehrdienst .bund .landeslehrerin .nein .ja 2000 1500 = .regel .satz1GiltNicht ∧
    mehrdienst .bund .landeslehrerin .nein .ja 2000 1499 = .regel .unzulaessig ∧
    m .richterin .ja .nein 2000 = .nichtErfasst ∧
    m .sonstigeBeamtin .ja .nein 2000 = .nichtErfasst ∧
    ausgleich .art14Abs2 .landeslehrerin 2000 1000 = .regel .nurBezahlung ∧
    ausgleich .bund .vertragsbedienstete 4000 2000 = .regel .freizeitOderBezahlung ∧
    ausgleich .bund .bundesbeamtin 4000 0 = .regel .keineTeilzeit ∧
    ausgleich .bund .bundesbeamtin 4000 2000 = .regel .freizeitOderBezahlung ∧
    ausgleich .bund .bundesbeamtin 4000 4000 = .regel .keineTeilzeit ∧
    ausgleich .bund .richterin 4000 2000 = .nichtErfasst ∧
    ausgleich .bund .unbekannt 4000 2000 = .stellungOffen := by decide +kernel

/-! ## Karenz statt Teilzeit nach Ablehnung (Abs 17) -/

/-- Was die Beamtin nach der Ablehnung statt der Teilzeit hat. -/
inductive Ersatz where
  /-- Karenz statt der Teilzeit oder bis zum rechtskräftigen Bescheid. -/
  | karenzBeanspruchbar
  /-- Abs 17 setzt die Ablehnung nach Abs 8 Z 3 voraus. -/
  | nichtNachAbs17
  deriving DecidableEq, Repr

/-- § 23 Abs 17 Satz 1 (§ 15m), für Geburten und Adoptionen ab 1. November 2023 (§ 40 Abs 32; bei Aufnahme zählt ihr
    Tag). Ob die Wochenfrist des § 15m Abs 1 auch für die noch nicht rechtskräftige Ablehnung läuft, ist offen (Kopf).
    @key 10008464/p23/abs17/satz1 -/
def karenzStattTeilzeit (t : Traeger) (s : Stellung) (geburt : Datum) (aufnahme : Option Datum)
    (abgelehntNachZ3 : Bool) : Fall Ersatz :=
  pruefe t (beamtinNachAbs8 s) (ab2023 (massgeblicherTag geburt aufnahme))
    (if abgelehntNachZ3 then .karenzBeanspruchbar else .nichtNachAbs17)

/-- Die Bekanntgabe nach Rechtskraft. -/
inductive Meldung23 where
  | nichtNachAbs17
  /-- Vor der Rechtskraft gilt Satz 1. -/
  | vorRechtskraft
  | bekanntgabe (rechtzeitig : Wertung)
  deriving DecidableEq, Repr

/-- § 23 Abs 17 Satz 2: Bekanntgabe binnen einer Woche nach Rechtskraft der Ablehnung, Karenz längstens bis zur
    Höchstdauer (`karenzEnde` innerhalb, `Karenzfall.reichtBis`). Voraussetzungen wie in Satz 1.
    @key 10008464/p23/abs17/satz2 -/
def meldungNachRechtskraft (t : Traeger) (s : Stellung) (abgelehntNachZ3 : Bool) (regel : Regel)
    (rechtskraft meldung karenzEnde : Datum) (kind : Karenzfall) : Fall Meldung23 :=
  pruefe t (beamtinNachAbs8 s) (ab2023 (massgeblicherTag kind.geburt kind.aufnahme))
    (if !abgelehntNachZ3 then .nichtNachAbs17
    else if Datum.lt meldung rechtskraft then .vorRechtskraft
    else .bekanntgabe (Wertung.und (kind.reichtBis karenzEnde)
      ((regel.ende (argKalender .offen) (rechtskraft.plusTage 7).toTag).rechtzeitig meldung.toTag)))

theorem mschg_beamtin_karenz_statt_teilzeit :
    let k := fun s g a z => karenzStattTeilzeit .bund s g a z
    k .bundesbeamtin ⟨2025, 3, 10⟩ none true = .regel .karenzBeanspruchbar ∧
    k .bundesbeamtin ⟨2025, 3, 10⟩ none false = .regel .nichtNachAbs17 ∧
    k .vertragsbedienstete ⟨2025, 3, 10⟩ none true = .nichtErfasst ∧
    k .richterin ⟨2025, 3, 10⟩ none true = .nichtErfasst ∧
    k .bundesbeamtin ⟨2023, 10, 31⟩ none true = .vorStichtag ∧
    k .bundesbeamtin ⟨2023, 10, 31⟩ (some ⟨2023, 11, 1⟩) true = .regel .karenzBeanspruchbar ∧
    k .bundesbeamtin ⟨2023, 11, 1⟩ none true = .regel .karenzBeanspruchbar ∧
    karenzStattTeilzeit .privat .bundesbeamtin ⟨2025, 3, 10⟩ none true = .nichtNach18 := by decide +kernel

/-- Die Woche nach Rechtskraft; das Kind ist ab 1. November 2023 geboren oder adoptiert. -/
theorem mschg_meldung_nach_rechtskraft :
    let kind : Karenzfall := ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
    let m := fun rk mel ende => meldungNachRechtskraft .bund .bundesbeamtin true .zivilrecht rk mel ende kind
    meldungNachRechtskraft .bund .bundesbeamtin true .zivilrecht ⟨2024, 3, 5⟩ ⟨2024, 3, 5⟩ ⟨2025, 1, 1⟩
      ⟨⟨2023, 11, 1⟩, none, false, false, false⟩ = .regel (.bekanntgabe .ja) ∧
    meldungNachRechtskraft .bund .bundesbeamtin true .zivilrecht ⟨2024, 3, 5⟩ ⟨2024, 3, 5⟩ ⟨2025, 1, 1⟩
      ⟨⟨2023, 10, 31⟩, none, false, false, false⟩ = .vorStichtag ∧
    meldungNachRechtskraft .bund .bundesbeamtin true .zivilrecht ⟨2024, 3, 5⟩ ⟨2024, 3, 5⟩ ⟨2025, 1, 1⟩
      ⟨⟨2023, 10, 1⟩, some ⟨2023, 11, 1⟩, false, false, false⟩ = .regel (.bekanntgabe .ja) ∧
    m ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ = .regel (.bekanntgabe .ja) ∧
    m ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ ⟨2027, 1, 1⟩ = .regel (.bekanntgabe .offen) ∧
    m ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ = .regel (.bekanntgabe .ja) ∧
    m ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ = .regel (.bekanntgabe .nein) ∧
    m ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2028, 1, 1⟩ = .regel (.bekanntgabe .nein) ∧
    m ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = .regel .vorRechtskraft ∧
    meldungNachRechtskraft .bund .bundesbeamtin false .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ kind
      = .regel .nichtNachAbs17 ∧
    meldungNachRechtskraft .bund .vertragsbedienstete true .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ kind
      = .nichtErfasst := by decide +kernel

end AustrianLawLean.MSchG.OeffentlicherDienst23
