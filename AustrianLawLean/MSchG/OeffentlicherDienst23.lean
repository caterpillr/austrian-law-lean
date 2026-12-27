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
(Abs 16); Abs 5 für Geburten ab 1. August 2019 (Abs 31); Abs 3, 4a und 17 für Geburten und Adoptionen ab 1. November 2023
(Abs 32); Abs 8, 11, 12, 16 und 18 für Elternteilzeit, die ab 1. November 2023 bekannt gegeben wird (Abs 33); Abs 13a
seit 5. Juli 2024 (Abs 35). Vor diesen Tagen antworten die Funktionen nicht.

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

* **Kein Betrieb, keine Dauer (`mschg_teilzeit_ohne_betrieb`):** Der Anspruch der Beamtinnen und Richterinnen nach
  Abs 8 und 11 hängt nicht an drei Dienstjahren, an mehr als 20 Dienstnehmern oder an der Bandbreite des § 15h Abs 1.
* **Kein vorzeitiges Karenzende (`mschg_karenz_ende`):** Für öffentlich-rechtliche Dienstnehmerinnen kann es nicht
  gewährt werden.
* **Grenze der Vertragslehrpersonen (`mschg_bandbreite_lehrperson`):** höchstens 80 und mindestens 30 Prozent der
  vollen Lehrverpflichtung.

## Annahmen

* ‚Die letzten vier Monate des Schuljahres‘ sind die vier Monate vor dem Beginn des nächsten Schuljahres (§ 2 SchZG: Das
  Schuljahr dauert bis zum Beginn des nächsten). Wann es beginnt, ist Eingabe, weil das Bundesland zählt
  (`SchZG.Schuljahr.schulbeginnTag`) und für Landesschulen Landesrecht gilt.
* Stundenmaße werden in Hundertstelstunden gerechnet.

## Nicht modelliert

* Die Folgen nach dem Dienstrecht (Bezüge, Zeitausgleich im Einzelnen, Bescheidverfahren).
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
open AustrianLawLean.MSchG.AdoptionKarenzRechte15c (Karenzfall)
open AustrianLawLean.MSchG.OeffentlicherDienst18

/-! ## Gruppen -/

/-- Die „im Abs. 8 angeführte Beamtin“ (Abs 10). -/
def beamtinNachAbs8 : Stellung → Wertung
  | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .klassenlehrerin => .ja
  | .schulaufsichtBeamtin | .sonstigeBeamtin | .sqmOderEvaluation | .unbekannt => .offen
  | .richterin | .richteramtsanwaerterin | .vertragsbedienstete | .vertragslehrperson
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

/-! ## Karenz (Abs 1, 13, 13a, 15, 16) -/

/-- Ergebnis zur Karenz nach Ablauf der Meldefrist. -/
inductive Nachfrist where
  /-- Der Dienstgeber kann gewähren (Ermessen, kein Anspruch). -/
  | ermessen
  /-- Zwingende dienstliche Gründe stehen entgegen. -/
  | dienstlichAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 (§§ 15 Abs 3 und 15a Abs 3, letzter Satz): Karenz nach Ablauf der Fristen.
    @key 10008464/p23/abs1 -/
def karenzNachFristablauf (t : Traeger) (zwingendeGruende : Wertung) : Nach18 Nachfrist :=
  unter18 t (match zwingendeGruende with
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
    Bedienstete beurlaubt und muss nur auf Begehren des Dienstgebers früher antreten.
    @key 10008464/p23/abs13/satz1, 10008464/p23/abs13/satz2, 10008464/p23/abs13/satz3, 10008464/p23/abs13/satz4 -/
def karenzNachAufhebung (t : Traeger) (aufgehoben antrittBegehrt : Bool) (tag urspruenglichesEnde : Datum) :
    Nach18 NachHaushalt :=
  unter18 t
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

/-- § 23 Abs 13a, seit 5. Juli 2024 (§ 40 Abs 35); vorher `none`.
    @key 10008464/p23/abs13a -/
def vorzeitigesEnde (t : Traeger) (s : Stellung) (am : Datum) : Option (Nach18 VorzeitigesEnde) :=
  if Datum.lt am ⟨2024, 7, 5⟩ then none
  else some (unter18 t (match oeffentlichRechtlich s with
    | .ja => .nichtGewaehrbar
    | .nein => .nachParagraph15f
    | .offen => .offen))

theorem mschg_karenz_ende :
    karenzNachFristablauf .bund .ja = .nach .dienstlichAusgeschlossen ∧
    karenzNachFristablauf .bund .nein = .nach .ermessen ∧ karenzNachFristablauf .bund .offen = .nach .offen ∧
    karenzNachFristablauf .privat .nein = .nichtNach18 ∧
    karenzNachAufhebung .bund true false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .nach .beurlaubt ∧
    karenzNachAufhebung .bund true false ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .nach .dienst ∧
    karenzNachAufhebung .bund true true ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .nach .dienstAntreten ∧
    karenzNachAufhebung .bund false true ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .nach .karenz ∧
    vorzeitigesEnde .bund .bundesbeamtin ⟨2024, 7, 5⟩ = some (.nach .nichtGewaehrbar) ∧
    vorzeitigesEnde .bund .bundesbeamtin ⟨2024, 7, 4⟩ = none ∧
    vorzeitigesEnde .bund .vertragsbedienstete ⟨2026, 1, 1⟩ = some (.nach .nachParagraph15f) ∧
    vorzeitigesEnde .bund .klassenlehrerin ⟨2026, 1, 1⟩ = some (.nach .offen) := by decide +kernel

/-- § 23 Abs 16: Die §§ 15i, 15j Abs 10, 15k und 15p gelten für öffentlich-rechtliche Dienstnehmerinnen nicht.
    @key 10008464/p23/abs16 -/
def vorschriftenAnwendbar16 (t : Traeger) (s : Stellung) : Nach18 Wertung :=
  unter18 t (Wertung.nicht (oeffentlichRechtlich s))

/-- § 23 Abs 15: § 15r gilt für öffentlich-rechtliche Dienstnehmerinnen und für Vertragsbedienstete mit Beginn vor
    2003 nicht; die Verordnung nach dem BMSVG bleibt offen.
    @key 10008464/p23/abs15/satz1, 10008464/p23/abs15/z1, 10008464/p23/abs15/z2 -/
theorem mschg_austritt_oeffentlich :
    KarenzErsatzAustritt15m.austrittsrecht .oeffentlichRechtlich = .nein ∧
    KarenzErsatzAustritt15m.austrittsrecht (.vertragsbedienstet ⟨2002, 12, 31⟩) = .offen ∧
    KarenzErsatzAustritt15m.austrittsrecht (.vertragsbedienstet ⟨2003, 1, 1⟩) = .ja ∧
    vorschriftenAnwendbar16 .bund .bundesbeamtin = .nach .nein ∧
    vorschriftenAnwendbar16 .bund .vertragsbedienstete = .nach .ja ∧
    vorschriftenAnwendbar16 .bund .klassenlehrerin = .nach .offen ∧
    vorschriftenAnwendbar16 .privat .bundesbeamtin = .nichtNach18 := by decide +kernel

/-! ## Aufgeschobene Karenz (Abs 2 bis 4a) -/

/-- Zu welcher Zeit die aufgeschobene Karenz verbraucht wird. -/
inductive Zeitpunkt where
  /-- Zu dem von ihr gewünschten Zeitpunkt. -/
  | wunsch
  /-- § 15b ohne die Maßgabe des Abs 2. -/
  | nachParagraph15b
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 2: Die Maßgabe nennt die Beamtin; bei Richterinnen ist offen, ob sie mitgemeint sind.
    @key 10008464/p23/abs2 -/
def aufgeschobeneZeitpunkt (t : Traeger) (s : Stellung) : Nach18 Zeitpunkt :=
  unter18 t (match s with
    | .richterin | .richteramtsanwaerterin => .offen
    | _ => match oeffentlichRechtlich s with
      | .ja => .wunsch
      | .nein => .nachParagraph15b
      | .offen => .offen)

/-- § 23 Abs 3: Sind § 15b Abs 3 (ab dem zweiten Satz) und Abs 4 (Satz 2 und 3) anzuwenden? Für Geburten und
    Adoptionen ab 1. November 2023; vorher `none`.
    @key 10008464/p23/abs3 -/
def verfahren15bAnwendbar (t : Traeger) (s : Stellung) (geburtOderAdoption : Datum) : Option (Nach18 Wertung) :=
  if Datum.lt geburtOderAdoption ⟨2023, 11, 1⟩ then none
  else some (unter18 t (match s with
    | .bundesbeamtin | .bundesbeamtinLehrerin | .landeslehrerin | .luFLandeslehrerin | .klassenlehrerin
    | .richteramtsanwaerterin | .richterin => .nein
    | .schulaufsichtBeamtin | .sqmOderEvaluation | .unbekannt => .offen
    | .sonstigeBeamtin | .vertragsbedienstete | .vertragslehrperson | .landesvertragslehrperson => .ja))

/-- § 23 Abs 4: Eine Lehrerin kann die aufgeschobene Karenz (`beginn` bis `ende`, beide eingeschlossen) nicht in den
    letzten vier Monaten des Schuljahres nehmen, das mit dem Tag vor `naechsterSchulbeginn` endet. `beginn` muss davor
    liegen, sonst `none`. `some false`: ausgeschlossen; `some true`: nicht durch Abs 4.
    @key 10008464/p23/abs4 -/
def nichtImSchuljahresEnde (beginn ende naechsterSchulbeginn : Datum) : Option Bool :=
  if Datum.lt ende beginn || Datum.le naechsterSchulbeginn beginn then none
  else some (Datum.lt ende (monateZurueck naechsterSchulbeginn 4))

/-- Schuljahr bis zum 14. September 2026: Die letzten vier Monate beginnen am 14. Mai. -/
theorem mschg_schuljahr :
    nichtImSchuljahresEnde ⟨2026, 2, 16⟩ ⟨2026, 5, 13⟩ ⟨2026, 9, 14⟩ = some true ∧
    nichtImSchuljahresEnde ⟨2026, 2, 17⟩ ⟨2026, 5, 14⟩ ⟨2026, 9, 14⟩ = some false ∧
    nichtImSchuljahresEnde ⟨2026, 9, 13⟩ ⟨2026, 12, 12⟩ ⟨2026, 9, 14⟩ = some false ∧
    nichtImSchuljahresEnde ⟨2026, 9, 14⟩ ⟨2026, 12, 13⟩ ⟨2026, 9, 14⟩ = none ∧
    nichtImSchuljahresEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 14⟩ = none ∧
    aufgeschobeneZeitpunkt .bund .bundesbeamtin = .nach .wunsch ∧
    aufgeschobeneZeitpunkt .bund .vertragsbedienstete = .nach .nachParagraph15b ∧
    aufgeschobeneZeitpunkt .bund .richterin = .nach .offen ∧
    aufgeschobeneZeitpunkt .bund .unbekannt = .nach .offen ∧
    verfahren15bAnwendbar .bund .richterin ⟨2023, 11, 1⟩ = some (.nach .nein) ∧
    verfahren15bAnwendbar .bund .richterin ⟨2023, 10, 31⟩ = none ∧
    verfahren15bAnwendbar .bund .vertragsbedienstete ⟨2024, 1, 1⟩ = some (.nach .ja) ∧
    verfahren15bAnwendbar .bund .unbekannt ⟨2024, 1, 1⟩ = some (.nach .offen) ∧
    nichtImSchuljahresEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 14⟩ = some true := by decide +kernel

/-! ## Beweislast und Begründung (Abs 4a und 18) -/

/-- Wer den anderen Kündigungsgrund beweisen muss. -/
inductive Beweislast where
  | dienstgeber
  /-- Abs 4a und 18 sagen nichts: Die Bedienstete ist nicht dieser Ansicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 23 Abs 4a Satz 2 (aufgeschobene Karenz) und Abs 18 Satz 2 (Teilzeit): Ist die Bedienstete der Ansicht, deswegen
    gekündigt worden zu sein, trägt der Dienstgeber die Beweislast.
    @key 10008464/p23/abs4a/satz2, 10008464/p23/abs18/satz2 -/
def beweislast (t : Traeger) (ansichtDerBediensteten : Bool) : Nach18 Beweislast :=
  unter18 t (if ansichtDerBediensteten then .dienstgeber else .nichtGeregelt)

/-- § 23 Abs 4a Satz 3 und Abs 18 Satz 3: Die §§ 15b Abs 7 und 15n Abs 2 (ab dem dritten Satz, Begründung) gelten nur,
    wenn das Dienstrecht keine schriftliche Begründung vorsieht.
    @key 10008464/p23/abs4a/satz3, 10008464/p23/abs18/satz3 -/
def begruendungNachMschg (t : Traeger) (dienstrechtVerlangtSchriftlich : Wertung) : Nach18 Wertung :=
  unter18 t (Wertung.nicht dienstrechtVerlangtSchriftlich)

theorem mschg_beweislast :
    beweislast .bund true = .nach .dienstgeber ∧ beweislast .bund false = .nach .nichtGeregelt ∧
    beweislast (.landGemeinde .nein) true = .nichtNach18 ∧
    begruendungNachMschg .bund .ja = .nach .nein ∧ begruendungNachMschg .bund .nein = .nach .ja ∧
    begruendungNachMschg .bund .offen = .nach .offen := by decide

/-! ## Anrechnung, Beschäftigung neben der Karenz (Abs 5 bis 7, 14) -/

/-- Wonach sich die Anrechnung der Karenz richtet. -/
inductive Anrechnung where
  /-- § 15f Abs 1 letzter Satz: volle Anrechnung bis zur Höchstdauer. -/
  | nachParagraph15f
  | nachDienstrecht
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 5, für Geburten ab 1. August 2019 (§ 40 Abs 31); vorher `none`.
    @key 10008464/p23/abs5 -/
def anrechnung (t : Traeger) (geburt : Datum) (dienstrechtBestimmtAnderes : Wertung) : Option (Nach18 Anrechnung) :=
  if Datum.lt geburt ⟨2019, 8, 1⟩ then none
  else some (unter18 t (match dienstrechtBestimmtAnderes with
    | .ja => .nachDienstrecht
    | .nein => .nachParagraph15f
    | .offen => .offen))

/-- § 23 Abs 6 und 14: Ist § 15e Abs 2 (bis 13 Wochen im Jahr über der Geringfügigkeitsgrenze) anwendbar?
    `leitungOderAufsicht`: eine in Abs 6 genannte Leitungsfunktion oder Schulaufsichtsfunktion.
    @key 10008464/p23/abs6, 10008464/p23/abs14 -/
def wochen13Anwendbar (t : Traeger) (s : Stellung) (leitungOderAufsicht : Wertung) : Nach18 Wertung :=
  unter18 t (match s with
    | .richterin | .schulaufsichtBeamtin | .sqmOderEvaluation => .nein
    | _ => match lehrerin s with
      | .ja => Wertung.nicht leitungOderAufsicht
      | .nein => .ja
      | .offen => .offen)

/-- § 23 Abs 7 Satz 1: Eine Beschäftigung nach § 15e Abs 3 (bei einem anderen Dienstgeber) braucht die Genehmigung der
    Dienstbehörde. `none`: keine solche Beschäftigung.
    @key 10008464/p23/abs7/satz1 -/
def andererDienstgeber (t : Traeger) (beschaeftigungNach15eAbs3 genehmigt : Bool) : Nach18 (Option Bool) :=
  unter18 t (if beschaeftigungNach15eAbs3 then some genehmigt else none)

theorem mschg_anrechnung_nebenbeschaeftigung :
    anrechnung .bund ⟨2019, 8, 1⟩ .nein = some (.nach .nachParagraph15f) ∧
    anrechnung .bund ⟨2019, 7, 31⟩ .nein = none ∧
    anrechnung .bund ⟨2020, 1, 1⟩ .ja = some (.nach .nachDienstrecht) ∧
    anrechnung .bund ⟨2020, 1, 1⟩ .offen = some (.nach .offen) ∧
    wochen13Anwendbar .bund .richterin .nein = .nach .nein ∧
    wochen13Anwendbar .bund .richteramtsanwaerterin .nein = .nach .ja ∧
    wochen13Anwendbar .bund .schulaufsichtBeamtin .nein = .nach .nein ∧
    wochen13Anwendbar .bund .landeslehrerin .ja = .nach .nein ∧
    wochen13Anwendbar .bund .landeslehrerin .nein = .nach .ja ∧
    wochen13Anwendbar .bund .bundesbeamtin .ja = .nach .ja ∧
    wochen13Anwendbar .bund .unbekannt .nein = .nach .offen ∧
    andererDienstgeber .bund true false = .nach (some false) ∧
    andererDienstgeber .bund true true = .nach (some true) ∧
    andererDienstgeber .bund false false = .nach none := by decide +kernel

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

/-- § 23 Abs 8 Satz 1 und Abs 11 Satz 1: Anspruch ohne Dienstdauer, Betriebsgröße und Bandbreite, bis zum Ablauf des
    achten Lebensjahres. `haushaltOderObsorge` und `vaterInKarenz` sind die Voraussetzungen des § 15j Abs 1. Für
    Bekanntgaben ab 1. November 2023 (§ 40 Abs 33); vorher `none`. Die Höchstdauer rechnet
    `Mutterschutz.hoechstdauerMonate`.
    @key 10008464/p23/abs8/satz1, 10008464/p23/abs11/satz1, 10008464/p23/abs11/z1/satz1 -/
def teilzeitAnspruch (t : Traeger) (s : Stellung) (bekanntgabe geburt am : Datum) (haushaltOderObsorge
    vaterInKarenz : Bool) : Option (Nach18 Teilzeit23) :=
  let voraussetzungen := haushaltOderObsorge && !vaterInKarenz && Datum.lt am (Datum.plusMonate geburt 96)
  if Datum.lt bekanntgabe ⟨2023, 11, 1⟩ then none
  else some (unter18 t
    (match beamtinNachAbs8 s, richterlich s with
    | .ja, _ => if voraussetzungen then .teilzeit else .keinAnspruch
    | _, .ja => if voraussetzungen then .teilauslastung else .keinAnspruch
    | .nein, .nein => .nachAbs12
    | _, _ => .offen))

/-- Die Beamtin hat den Anspruch ohne Angaben zu Dienstdauer und Betrieb; die Vertragsbedienstete fällt unter
    Abs 12. Mit dem achten Geburtstag endet er. -/
theorem mschg_teilzeit_ohne_betrieb :
    teilzeitAnspruch .bund .bundesbeamtin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false = some (.nach .teilzeit) ∧
    teilzeitAnspruch .bund .bundesbeamtin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2033, 3, 9⟩ true false = some (.nach .teilzeit) ∧
    teilzeitAnspruch .bund .bundesbeamtin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2033, 3, 10⟩ true false
      = some (.nach .keinAnspruch) ∧
    teilzeitAnspruch .bund .landeslehrerin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ false false
      = some (.nach .keinAnspruch) ∧
    teilzeitAnspruch .bund .richterin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false
      = some (.nach .teilauslastung) ∧
    teilzeitAnspruch .bund .richterin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true true
      = some (.nach .keinAnspruch) ∧
    teilzeitAnspruch .bund .vertragsbedienstete ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false
      = some (.nach .nachAbs12) ∧
    teilzeitAnspruch .bund .sonstigeBeamtin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false = some (.nach .offen) ∧
    teilzeitAnspruch .bund .bundesbeamtin ⟨2023, 10, 31⟩ ⟨2023, 3, 10⟩ ⟨2026, 1, 1⟩ true false = none ∧
    teilzeitAnspruch .bund .bundesbeamtin ⟨2023, 11, 1⟩ ⟨2023, 3, 10⟩ ⟨2026, 1, 1⟩ true false = some (.nach .teilzeit) ∧
    teilzeitAnspruch .bund .unbekannt ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false = some (.nach .offen) ∧
    teilzeitAnspruch .privat .bundesbeamtin ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 1, 1⟩ true false
      = some .nichtNach18 := by decide +kernel

/-! ## Ausmaß (Abs 8 Z 1 und 2, Abs 9, 9a, 11 Z 1) -/

/-- § 23 Abs 8 Z 1 und 2: Ist eine Herabsetzung von `voll` auf `neu` Hundertstelstunden zu gewähren? Bis auf die
    Hälfte; darunter nur, solange die Mutter Anspruch auf Kinderbetreuungsgeld hat; die verbleibende Zeit ist ein
    ganzzahliges Stundenausmaß. Vorausgesetzt ist der Anspruch nach `teilzeitAnspruch`.
    @key 10008464/p23/abs8/satz2, 10008464/p23/abs8/z1/satz1, 10008464/p23/abs8/z1/lita, 10008464/p23/abs8/z1/litb, 10008464/p23/abs8/z1/s1, 10008464/p23/abs8/z2/satz1, 10008464/p23/abs8/z2/satz2, 10008464/p23/abs8/z2/lita, 10008464/p23/abs8/z2/litb, 10008464/p23/abs8/z2/s1 -/
def ausmass (voll neu : Nat) (kinderbetreuungsgeld : Wertung) : Wertung :=
  if neu = 0 ∨ voll ≤ neu ∨ neu % 100 ≠ 0 then .nein
  else if voll ≤ 2 * neu then .ja
  else kinderbetreuungsgeld

/-- § 23 Abs 9: Lässt der Dienst das genaue Ausmaß nicht zu, ist es auf das nächste mögliche Maß (`schritt`,
    Hundertstelstunden) zu überschreiten.
    @key 10008464/p23/abs9 -/
def ueberschreiten (wunsch schritt : Nat) : Nat := (wunsch + schritt - 1) / schritt * schritt

/-- § 23 Abs 11 Z 1 Satz 2: Teilauslastung ist eine Ermäßigung bis auf die Hälfte.
    @key 10008464/p23/abs11/satz2, 10008464/p23/abs11/z1/satz2 -/
def teilauslastungAusmass (voll neu : Nat) : Bool := decide (neu < voll) && decide (voll ≤ 2 * neu)

/-- § 23 Abs 9a: Bandbreite der Vertragslehrpersonen und Landesvertragslehrpersonen: mindestens 20 vH weniger, nicht
    unter 30 vH. `none`: andere Stellung.
    @key 10008464/p23/abs9a -/
def bandbreiteLehrperson (s : Stellung) (voll neu : Nat) : Option Bool :=
  match s with
  | .vertragslehrperson | .landesvertragslehrperson =>
    some (decide (neu * 100 ≤ voll * 80) && decide (voll * 30 ≤ neu * 100))
  | _ => none

theorem mschg_ausmass :
    ausmass 4000 2000 .nein = .ja ∧ ausmass 4000 1900 .nein = .nein ∧ ausmass 4000 1900 .ja = .ja ∧
    ausmass 4000 1900 .offen = .offen ∧ ausmass 4000 3900 .nein = .ja ∧ ausmass 4000 4000 .ja = .nein ∧
    ausmass 4000 2050 .ja = .nein ∧ ausmass 4000 0 .ja = .nein ∧
    ueberschreiten 2000 100 = 2000 ∧ ueberschreiten 2001 100 = 2100 ∧ ueberschreiten 2050 100 = 2100 ∧ ueberschreiten 1000 300 = 1200 ∧
    teilauslastungAusmass 100 50 = true ∧ teilauslastungAusmass 100 49 = false ∧
    teilauslastungAusmass 100 100 = false := by decide

theorem mschg_bandbreite_lehrperson :
    bandbreiteLehrperson .vertragslehrperson 2000 1600 = some true ∧
    bandbreiteLehrperson .vertragslehrperson 2000 1601 = some false ∧
    bandbreiteLehrperson .landesvertragslehrperson 2000 600 = some true ∧
    bandbreiteLehrperson .landesvertragslehrperson 2000 599 = some false ∧
    bandbreiteLehrperson .landeslehrerin 2000 1000 = none := by decide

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
    begründen.
    @key 10008464/p23/abs8/z3/satz1, 10008464/p23/abs8/z3/satz2, 10008464/p23/abs12/z1 -/
def ablehnung (bisherigerPlatz andererPlatz : Wertung) (schriftlichBegruendet : Bool) : Ablehnung :=
  match Wertung.oder bisherigerPlatz andererPlatz with
  | .ja => .unzulaessig
  | .offen => .offen
  | .nein => if schriftlichBegruendet then .nichtAusgeschlossen else .begruendungFehlt

/-- § 23 Abs 8 Z 4: Der Kündigungs- und Entlassungsschutz, der bis `schutzEnde` dauert, gilt auch während eines
    Rechtsmittelverfahrens über die Ablehnung.
    @key 10008464/p23/abs8/z4 -/
def schutzBesteht (tag schutzEnde : Datum) (rechtsmittelLaeuft : Bool) : Bool :=
  Datum.le tag schutzEnde || rechtsmittelLaeuft

/-- § 23 Abs 8 Z 5 und Abs 12 Z 2: Welche Absätze des § 10 gelten über § 15n Abs 1 (mit den Änderungen der §§ 20 bis 22)?
    @key 10008464/p23/abs8/z5, 10008464/p23/abs12/z2 -/
def paragraph10Ueber15n (t : Traeger) (absatz : Nat) : Nach18 Bool := paragraph10Anwendbar t absatz

/-- Ergebnis zur Lage der Dienststunden. -/
inductive Ruecksicht where
  | persoenlicheVerhaeltnisse
  | dienstlicheInteressenGehenVor
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 8 Z 6: Rücksicht auf die persönlichen Verhältnisse, soweit nicht wichtige dienstliche Interessen
    entgegenstehen.
    @key 10008464/p23/abs8/z6 -/
def lageDerStunden (wichtigeInteressen : Wertung) : Ruecksicht :=
  match wichtigeInteressen with
  | .nein => .persoenlicheVerhaeltnisse
  | .ja => .dienstlicheInteressenGehenVor
  | .offen => .offen

/-- Ergebnis zu Änderung oder vorzeitiger Beendigung. -/
inductive Aenderung where
  /-- Die Dienstbehörde kann verfügen (Ermessen). -/
  | ermessen
  | nichtNachZ7
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 8 Z 7: auf Antrag, wenn keine wichtigen dienstlichen Interessen entgegenstehen.
    @key 10008464/p23/abs8/z7 -/
def aenderung (antrag : Bool) (wichtigeInteressen : Wertung) : Aenderung :=
  if !antrag then .nichtNachZ7
  else match wichtigeInteressen with
    | .nein => .ermessen
    | .ja => .nichtNachZ7
    | .offen => .offen

theorem mschg_ablehnung :
    ablehnung .ja .nein true = .unzulaessig ∧ ablehnung .nein .ja true = .unzulaessig ∧
    ablehnung .nein .nein true = .nichtAusgeschlossen ∧ ablehnung .nein .nein false = .begruendungFehlt ∧
    ablehnung .offen .nein true = .offen ∧
    schutzBesteht ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ false = true ∧ schutzBesteht ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false = false ∧
    schutzBesteht ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true = true ∧
    paragraph10Ueber15n .bund 3 = .nach false ∧ paragraph10Ueber15n .bund 1 = .nach true ∧
    lageDerStunden .nein = .persoenlicheVerhaeltnisse ∧ lageDerStunden .ja = .dienstlicheInteressenGehenVor ∧
    lageDerStunden .offen = .offen ∧ aenderung true .nein = .ermessen ∧ aenderung true .ja = .nichtNachZ7 ∧
    aenderung false .nein = .nichtNachZ7 ∧ aenderung true .offen = .offen := by decide +kernel

/-- Ergebnis für die übrigen Bediensteten. -/
inductive Uebrige where
  | unzulaessig
  /-- Die §§ 15h und 15i (`Mutterschutz.teilzeit`). -/
  | nachParagraph15h (a : Mutterschutz.Anspruch)
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 12: Für die nicht von Abs 8 und 11 Erfassten gelten die §§ 15h, 15i und 15j Abs 10; ohne verwendbaren
    Arbeitsplatz ist die Teilzeit jedenfalls unzulässig. Für öffentlich-rechtliche Dienstnehmerinnen entfällt § 15i
    (Abs 16), siehe `vorschriftenAnwendbar16`.
    @key 10008464/p23/abs12/satz1 -/
def uebrigeBedienstete (bisherigerPlatz andererPlatz : Wertung) (z : Mutterschutz.Teilzeit) : Uebrige :=
  match Wertung.oder bisherigerPlatz andererPlatz with
  | .nein => .unzulaessig
  | .offen => .offen
  | .ja => .nachParagraph15h (Mutterschutz.teilzeit z)

theorem mschg_uebrige_bedienstete :
    uebrigeBedienstete .nein .nein ⟨40, 25, 40, 30, 1, false, true, false⟩ = .unzulaessig ∧
    uebrigeBedienstete .offen .nein ⟨40, 25, 40, 30, 1, false, true, false⟩ = .offen ∧
    uebrigeBedienstete .ja .nein ⟨40, 25, 40, 30, 1, false, true, false⟩ = .nachParagraph15h .rechtsanspruch ∧
    uebrigeBedienstete .nein .ja ⟨35, 25, 40, 30, 1, false, true, false⟩ = .nachParagraph15h .nurVereinbarung := by
  decide

/-! ## Mehrdienst (Abs 10 und 10a) -/

/-- Ob eine teilzeitbeschäftigte Bedienstete zu zusätzlicher Dienstleistung herangezogen werden darf. -/
inductive Mehrdienst where
  | unzulaessig
  /-- Die notwendigen Voraussetzungen liegen vor. -/
  | nichtAusgeschlossen
  /-- Lehrerin mit höchstens 25 % Herabsetzung: Satz 1 gilt nicht. -/
  | satz1GiltNicht
  /-- Abs 10 und 10a nennen diese Stellung nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Die von Abs 10 und 10a Erfassten. -/
def von10Erfasst : Stellung → Wertung
  | .vertragsbedienstete | .vertragslehrperson | .landesvertragslehrperson => .ja
  | s => beamtinNachAbs8 s

/-- § 23 Abs 10 Satz 1 und 4, Abs 10a: nur, wenn zur Vermeidung eines Schadens unverzüglich notwendig und niemand mit
    voller Zeit verfügbar ist.
    @key 10008464/p23/abs10/satz1, 10008464/p23/abs10/satz4, 10008464/p23/abs10a -/
def mehrdienst (s : Stellung) (notwendig vollzeitVerfuegbar : Wertung) (voll neu : Nat) : Mehrdienst :=
  if lehrerin s = .ja ∧ voll * 75 ≤ neu * 100 then .satz1GiltNicht
  else match von10Erfasst s with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja => match Wertung.und notwendig (Wertung.nicht vollzeitVerfuegbar) with
      | .ja => .nichtAusgeschlossen
      | .nein => .unzulaessig
      | .offen => .offen

/-- Wie die zusätzliche Zeit abgegolten wird. -/
inductive Ausgleich where
  | freizeitOderBezahlung
  | nurBezahlung
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 10 Satz 2 und 3: Freizeit oder Bezahlung; bei Lehrerinnen kein Freizeitausgleich.
    @key 10008464/p23/abs10/satz2, 10008464/p23/abs10/satz3 -/
def ausgleich (s : Stellung) : Ausgleich :=
  match lehrerin s with
  | .ja => .nurBezahlung
  | .nein => .freizeitOderBezahlung
  | .offen => .offen

theorem mschg_mehrdienst :
    mehrdienst .bundesbeamtin .ja .nein 4000 2000 = .nichtAusgeschlossen ∧
    mehrdienst .bundesbeamtin .ja .ja 4000 2000 = .unzulaessig ∧
    mehrdienst .bundesbeamtin .nein .nein 4000 2000 = .unzulaessig ∧
    mehrdienst .vertragsbedienstete .offen .nein 4000 2000 = .offen ∧
    mehrdienst .landeslehrerin .nein .ja 2000 1500 = .satz1GiltNicht ∧
    mehrdienst .bundesbeamtin .ja .nein 4000 3000 = .nichtAusgeschlossen ∧
    mehrdienst .landeslehrerin .nein .ja 2000 1499 = .unzulaessig ∧
    mehrdienst .richterin .ja .nein 4000 2000 = .nichtGeregelt ∧
    mehrdienst .sonstigeBeamtin .ja .nein 4000 2000 = .offen ∧
    ausgleich .landeslehrerin = .nurBezahlung ∧ ausgleich .bundesbeamtin = .freizeitOderBezahlung ∧
    ausgleich .unbekannt = .offen := by decide

/-! ## Karenz statt Teilzeit nach Ablehnung (Abs 17) -/

/-- Was die Beamtin nach der Ablehnung statt der Teilzeit hat. -/
inductive Ersatz where
  /-- Karenz statt der Teilzeit oder bis zum rechtskräftigen Bescheid. -/
  | karenzBeanspruchbar
  /-- Abs 17 nennt nur die Beamtin und die Ablehnung nach Abs 8 Z 3. -/
  | nichtNachAbs17
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 17 Satz 1 (§ 15m), für Geburten ab 1. November 2023; vorher `none`.
    @key 10008464/p23/abs17/satz1 -/
def karenzStattTeilzeit (t : Traeger) (s : Stellung) (geburt : Datum) (abgelehntNachZ3 : Bool) :
    Option (Nach18 Ersatz) :=
  if Datum.lt geburt ⟨2023, 11, 1⟩ then none
  else some (unter18 t
    (if !abgelehntNachZ3 then .nichtNachAbs17
    else match beamtinNachAbs8 s with
      | .ja => .karenzBeanspruchbar
      | .nein => .nichtNachAbs17
      | .offen => .offen))

/-- § 23 Abs 17 Satz 2: Bekanntgabe binnen einer Woche nach Rechtskraft der Ablehnung, Karenz längstens bis zur
    Höchstdauer (`karenzEnde` innerhalb, `Karenzfall.reichtBis`). `none`: Meldung vor der Rechtskraft (dann gilt
    Satz 1) oder Geburt vor dem 1. November 2023.
    @key 10008464/p23/abs17/satz2 -/
def meldungNachRechtskraft (regel : Regel) (rechtskraft meldung karenzEnde : Datum) (kind : Karenzfall) :
    Option Wertung :=
  if Datum.lt meldung rechtskraft || Datum.lt kind.geburt ⟨2023, 11, 1⟩ then none
  else some (Wertung.und (kind.reichtBis karenzEnde)
    ((regel.ende (argKalender .offen) (rechtskraft.plusTage 7).toTag).rechtzeitig meldung.toTag))

theorem mschg_karenz_statt_teilzeit :
    karenzStattTeilzeit .bund .bundesbeamtin ⟨2025, 3, 10⟩ true = some (.nach .karenzBeanspruchbar) ∧
    karenzStattTeilzeit .bund .bundesbeamtin ⟨2025, 3, 10⟩ false = some (.nach .nichtNachAbs17) ∧
    karenzStattTeilzeit .bund .vertragsbedienstete ⟨2025, 3, 10⟩ true = some (.nach .nichtNachAbs17) ∧
    karenzStattTeilzeit .bund .richterin ⟨2025, 3, 10⟩ true = some (.nach .nichtNachAbs17) ∧
    karenzStattTeilzeit .bund .bundesbeamtin ⟨2023, 10, 31⟩ true = none ∧
    karenzStattTeilzeit .bund .bundesbeamtin ⟨2023, 11, 1⟩ true = some (.nach .karenzBeanspruchbar) ∧
    meldungNachRechtskraft .zivilrecht ⟨2024, 3, 5⟩ ⟨2024, 3, 5⟩ ⟨2025, 1, 1⟩ ⟨⟨2023, 11, 1⟩, none, false, false, false⟩
      = some .ja ∧
    meldungNachRechtskraft .zivilrecht ⟨2024, 3, 5⟩ ⟨2024, 3, 5⟩ ⟨2025, 1, 1⟩ ⟨⟨2023, 10, 31⟩, none, false, false, false⟩
      = none ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = some .ja ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ ⟨2027, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = some .offen ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = some .ja ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = some .nein ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2028, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = some .nein ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩
      = none ∧
    meldungNachRechtskraft .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2024, 1, 1⟩ ⟨⟨2023, 3, 10⟩, none, false, false, false⟩
      = none := by decide +kernel

end AustrianLawLean.MSchG.OeffentlicherDienst23
