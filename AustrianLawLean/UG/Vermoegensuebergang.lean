import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergang von Vermögen und Rechten auf die Universitäten (§§ 136 bis 140 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 136 (`NOR40034030`), § 137 (`NOR40034031`), § 138 (`NOR40034032`), § 139 (`NOR40034033`), § 140 (`NOR40034034`).

Zitate:
* **§ 136 UG:**
  * § 136 Abs 1: „Die im § 6 Z 1 bis 3 angeführten Universitäten werden mit dem Zeitpunkt des vollen Wirksamwerdens dieses Bundesgesetzes an der Universität Gesamtrechtsnachfolgerinnen der jeweiligen gleichnamigen Universität (einschließlich ihrer teilrechtsfähigen Organisationseinheiten) gemäß § 5 UOG 1993. Diese Universitäten werden einerseits in ihre gleichnamige Nachfolgeuniversität und andererseits in die Medizinische Universität aufgespalten.“
  * § 136 Abs 2: „Die im § 6 Z 4 bis 6 angeführten Medizinischen Universitäten Wien, Graz und Innsbruck sind Gesamtrechtsnachfolgerinnen der Medizinischen Fakultät (einschließlich ihrer teilrechtsfähigen Organisationseinheiten) der Universität des jeweiligen Standorts.“
  * § 136 Abs 3: „Die im § 6 Z 7 bis 21 angeführten Universitäten sind Gesamtrechtsnachfolgerinnen der jeweiligen gleichnamigen Universität (einschließlich ihrer teilrechtsfähigen Organisationseinheiten) gemäß § 5 UOG 1993 oder Universität der Künste (einschließlich ihrer teilrechtsfähigen Organisationseinheiten) gemäß § 6 Z 1 bis 6 KUOG.“
  * § 136 Abs 4: „Die Universität Klagenfurt ist die Gesamtrechtsnachfolgerin des Instituts für Interdisziplinäre Forschung und Fortbildung der Universitäten Klagenfurt, Wien, Innsbruck und Graz – IFF.“
  * § 136 Abs 5 Satz 1: „Die Universität für Bodenkultur Wien ist die Gesamtrechtsnachfolgerin des Interuniversitären Forschungsinstituts für Agrarbiotechnologie Tulln.“
  * § 136 Abs 5 Satz 2: „Die an dieser Interuniversitären Einrichtung beteiligten Universitäten haben bis spätestens 31. Dezember 2003 basierend auf ihrer Zusammenarbeit und ihren daraus resultierenden Rechten und Pflichten mit Wirksamkeit vom 1. Jänner 2004 einen Vertrag über die weitere Zusammenarbeit auf diesem Fachgebiet abzuschließen.“
  * § 136 Abs 5 Satz 3: „Kommt dieser Vertrag nicht zeitgerecht zustande, ist das Vermögen der Interuniversitären Einrichtung mit 1. Jänner 2004 entsprechend den von den beteiligten Universitäten bis zum 31. Dezember 2003 eingebrachten Ressourcen aufzuteilen.“
  * § 136 Abs 6: „Die Universität Linz ist die Gesamtrechtsnachfolgerin des Interuniversitären Instituts für Informationssysteme zur Unterstützung sehgeschädigter Studierender.“
  * § 136 Abs 7: „Die Technische Universität Wien ist die Gesamtrechtsnachfolgerin des Interuniversitären Instituts für Technologie Management (ITM).“
  * § 136 Abs 8: „Die Universität Graz ist die Gesamtrechtsnachfolgerin der Interuniversitären Koordinationsstelle für Frauen- und Geschlechterforschung Graz.“
  * § 136 Abs 9: „Die Universität Wien ist die Gesamtrechtsnachfolgerin der Österreichischen Zentralbibliothek für Physik.“
  * § 136 Abs 10: „Die Medizinische Universität Wien ist die Gesamtrechtsnachfolgerin der Österreichischen Zentralbibliothek Medizin.“
  * § 136 Abs 11: „Die Universität Graz ist die Gesamtrechtsnachfolgerin des Interuniversitären Universitäts-Sportinstituts in Graz.“
* **§ 137 UG:**
  * § 137 Abs 1: „Die Mietrechte an den vom Bund, einer Universität oder einer teilrechtsfähigen Organisationseinheit einer Universität angemieteten Liegenschaften, Bauwerken und Räumlichkeiten gehen mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an der Universität (Stichtag) unter Ausschluss der Rechtsfolgen der §§ 12a und 46a des Mietrechtsgesetzes im Wege der Gesamtrechtsnachfolge auf die am Tag vor dem Stichtag nutzende Universität oder Medizinische Fakultät über.“
  * § 137 Abs 2: „Zu dem im Abs. 1 genannten Stichtag tritt die Universität auch als Verpächterin oder Leihgeberin an Stelle des Bundes in die bestehenden Pacht- und Leihverträge ein.“
* **§ 138 UG:**
  * § 138 Satz 1: „Das Mietrecht geht auf jene Universität über, der die Liegenschaft, das Gebäude oder die einzelnen Räumlichkeiten am Tag vor dem Stichtag zur ausschließlichen und dauerhaften Nutzung zugeordnet war oder waren.“
  * § 138 Satz 2: „Ist eine Liegenschaft, ein Bauwerk oder sind einzelne Räumlichkeiten mehreren Universitäten zur gemeinsamen dauerhaften Nutzung überlassen, geht das Mietrecht auf jene Universität über, die das Objekt im Beobachtungszeitraum zwischen 1. Jänner 2001 und 30. September 2003 überwiegend genutzt hat.“
  * § 138 Satz 3: „Für die Medizinischen Universitäten gelten für diesen Beobachtungszeitraum die Nutzungen der jeweiligen Medizinischen Fakultät.“
  * § 138 Satz 4: „Ist eine Liegenschaft, ein Bauwerk oder sind einzelne Räumlichkeiten mehreren Universitäten zur gemeinsamen dauerhaften Nutzung überlassen, wird jener Universität das Hauptmietrecht eingeräumt, die das Objekt im Beobachtungszeitraum zwischen dem 1. Jänner 2001 und dem 30. September 2003 überwiegend genutzt hat.“
  * § 138 Satz 5: „Die anderen Universitäten erhalten ein Untermietrecht und bezahlen einen Untermietzins in der Höhe des Hauptmietzinses.“
* **§ 139 UG:**
  * § 139 Abs 1 Satz 1: „Das Eigentumsrecht an dem beweglichen Vermögen des Bundes, das am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes den Universitäten und Universitäten der Künste zur Nutzung überlassen ist, geht einschließlich aller zugehörenden Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem folgenden Tag (Stichtag) im Wege der Gesamtrechtsnachfolge auf die nutzende Universität über.“
  * § 139 Abs 1 Satz 2: „Die Gesamtrechtsnachfolge ist im Mitteilungsblatt der Universität kundzumachen (§ 20 Abs. 6).“
  * § 139 Abs 2 Satz 1: „Das Eigentumsrecht an dem beweglichen Vermögen des Bundes, das am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes einer Medizinischen Fakultät oder einer ihrer Organisationseinheiten zur Nutzung überlassen ist, geht einschließlich aller zugehörenden Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem folgenden Tag (Stichtag) im Wege der Gesamtrechtsnachfolge auf jene Medizinische Universität über, welche die Gesamtrechtsnachfolgerin der Medizinischen Fakultät ist.“
  * § 139 Abs 2 Satz 2: „Die Gesamtrechtsnachfolge ist im Mitteilungsblatt der Universität kundzumachen.“
  * § 139 Abs 3 Satz 1: „Das Eigentumsrecht an dem beweglichen Vermögen des Bundes, das am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes einer Interuniversitären Einrichtung gemäß § 136 Abs. 4 bis 11 zur Nutzung überlassen ist, geht einschließlich aller zugehörenden Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem folgenden Tag (Stichtag) im Wege der Gesamtrechtsnachfolge auf die in diesen Gesetzesstellen jeweils genannte Universität über.“
  * § 139 Abs 3 Satz 2: „Die Gesamtrechtsnachfolge ist im Mitteilungsblatt der Universität kundzumachen.“
  * § 139 Abs 3 Satz 3: „Diese Vermögenswerte sind von den als Nachfolgeeinrichtungen bestimmten Universitäten zur Weiterführung der Aufgaben der bisherigen Interuniversitären Einrichtungen zu verwenden.“
  * § 139 Abs 4 Satz 1: „Abweichend von Abs. 1 bis 3 verbleiben die Bestände der Universitätsbibliotheken, die aus geschichtlichem, künstlerischem und sonstigem kulturellen oder wissenschaftlichen Zusammenhang ein Ganzes bilden, im Eigentum des Bundes.“
  * § 139 Abs 4 Satz 2: „Weiters verbleiben die Mobilien im Eigentum des Bundes, die einzelnen Universitäten insbesondere zu Zwecken zur Repräsentation oder zur künstlerischen Ausgestaltung leihweise vorübergehend zur Nutzung überlassen worden sind.“
  * § 139 Abs 4 Satz 3: „Jede Universität hat bis 30. September 2003 ein Verzeichnis dieser Bestände anzulegen.“
  * § 139 Abs 5: „Hinsichtlich des Eigentums an den Sammlungen der Gemäldegalerie und des Kupferstichkabinetts der Akademie der bildenden Künste Wien tritt abweichend von Abs. 1 bis 3 keine Änderung ein.“
* **§ 140 UG:**
  * § 140 Abs 1: „Das Eigentumsrecht am beweglichen und unbeweglichen Vermögen der teilrechtsfähigen Einrichtungen der Universitäten und Universitäten der Künste geht einschließlich aller zugehörigen Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an der betreffenden Universität im Wege der Gesamtrechtsnachfolge auf die jeweilige Universität über.“
  * § 140 Abs 2: „Das Eigentumsrecht am beweglichen und unbeweglichen Vermögen einer teilrechtsfähigen Medizinischen Fakultät oder einer ihrer teilrechtsfähigen Einrichtungen geht einschließlich aller zugehörigen Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an der Medizinischen Universität im Wege der Gesamtrechtsnachfolge auf die Medizinische Universität über, welche die Nachfolgeeinrichtung der betreffenden Medizinischen Fakultät ist.“
  * § 140 Abs 3: „Das Eigentumsrecht am beweglichen und unbeweglichen Vermögen der teilrechtsfähigen Interuniversitären Einrichtungen gemäß § 136 Abs. 4 bis 11 geht einschließlich aller zugehörigen Rechte und Rechtsverhältnisse, Forderungen und Schulden mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes im Wege der Gesamtrechtsnachfolge auf die in diesen Gesetzesstellen jeweils genannte Universität über.“
  * § 140 Abs 4 Satz 1: „Die Universitäten haben dafür zu sorgen, dass bestehenden Auflagen, Bedingungen und Widmungen bestmöglich entsprochen wird.“
  * § 140 Abs 4 Satz 2: „Eine interne personenbezogene Drittmittel-Zuweisung des damit verbundenen Vermögenswertes ist dadurch nicht ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** §§ 136 bis 140 regeln den einmaligen Übergang beim vollen Wirksamwerden des Gesetzes am 1. Jänner 2004. Er ist vollzogen; gerechnet ist nur, an wen die beweglichen Sachen des Bundes damals übergingen.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz, VwGH und VfGH, zu §§ 136 bis 140: kein Rechtssatz (Justiz mit der Abfrage ‚UG §‘, VwGH und VfGH mit ‚UniversitätsG 2002 §‘).

## Spannungen

## Befunde

**Annahmen:** Der Stichtag ist der 1. Jänner 2004.

## Nicht modelliert

* @nicht-modelliert 20002128/p136/abs1: Gesamtrechtsnachfolge, mit 1. Jänner 2004 vollzogen.
* @nicht-modelliert 20002128/p136/abs2: Gesamtrechtsnachfolge der Medizinischen Universitäten, vollzogen.
* @nicht-modelliert 20002128/p136/abs3: Gesamtrechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs4: Rechtsnachfolge einer Einrichtung, vollzogen.
* @nicht-modelliert 20002128/p136/abs5/satz1: Rechtsnachfolge einer Einrichtung, vollzogen.
* @nicht-modelliert 20002128/p136/abs5/satz2: Vertragspflicht bis 31. Dezember 2003, abgelaufen.
* @nicht-modelliert 20002128/p136/abs5/satz3: Vermögensteilung zum 1. Jänner 2004, abgelaufen.
* @nicht-modelliert 20002128/p136/abs6: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs7: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs8: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs9: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs10: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p136/abs11: Rechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p137/abs1: Übergang der Mietrechte zum 1. Jänner 2004, ohne die Folgen der §§ 12a und 46a Mietrechtsgesetz; vollzogen. Für künftige Vereinigungen rechnet `UG.Vereinigung` dieselbe Ausnahme.
* @nicht-modelliert 20002128/p137/abs2: Eintritt in Pacht- und Leihverträge, vollzogen.
* @nicht-modelliert 20002128/p138/t1/satz1: Zuordnung der Mietrechte zum Stichtag, vollzogen.
* @nicht-modelliert 20002128/p138/t1/satz2: Zuordnung nach Nutzung im Zeitraum 2001 bis 2003, vollzogen.
* @nicht-modelliert 20002128/p138/t1/satz3: Zurechnung der Nutzung, vollzogen.
* @nicht-modelliert 20002128/p138/t1/satz4: Hauptmietrecht nach Nutzung 2001 bis 2003, vollzogen.
* @nicht-modelliert 20002128/p138/t1/satz5: Untermietzins in Höhe des Hauptmietzinses, eine Gleichsetzung ohne Voraussetzung.
* @nicht-modelliert 20002128/p139/abs1/satz2: Kundmachung im Mitteilungsblatt (Organisation).
* @nicht-modelliert 20002128/p139/abs2/satz2: Kundmachung (Organisation).
* @nicht-modelliert 20002128/p139/abs3/satz2: Kundmachung (Organisation).
* @nicht-modelliert 20002128/p139/abs3/satz3: Verwendungsbindung ohne Maß.
* @nicht-modelliert 20002128/p139/abs4/satz3: Verzeichnis bis 30. September 2003, abgelaufen.
* @nicht-modelliert 20002128/p140/abs1: Gesamtrechtsnachfolge in das Vermögen der teilrechtsfähigen Einrichtungen, vollzogen.
* @nicht-modelliert 20002128/p140/abs2: Gesamtrechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p140/abs3: Gesamtrechtsnachfolge, vollzogen.
* @nicht-modelliert 20002128/p140/abs4/satz1: Widmungen bestmöglich entsprechen, ohne Maß.
* @nicht-modelliert 20002128/p140/abs4/satz2: Erlaubnis zur internen Zuweisung (‚nicht ausgeschlossen‘).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 139 UG: Übergang der beweglichen Sachen des Bundes 2004 samt Ausnahmen für Bibliotheken, Leihgaben und Akademiesammlungen | `uni_vermoegen_mobilien`

set_option autoImplicit false

namespace AustrianLawLean.UG.Vermoegensuebergang

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wem die Sache mit dem Übergang gehörte. -/
inductive Eigentuemer where
  | universitaet
  | bund
  deriving DecidableEq, Repr

/-- Eine bewegliche Sache des Bundes, die am 31. Dezember 2003 einer Universität, Medizinischen Fakultät oder
    Interuniversitären Einrichtung zur Nutzung überlassen war. -/
structure Mobilie where
  /-- Bestand einer Universitätsbibliothek, der aus geschichtlichem, künstlerischem, kulturellem oder wissenschaftlichem
      Zusammenhang ein Ganzes bildet. -/
  geschlossenerBibliotheksbestand : Bool
  /-- Nur vorübergehend leihweise überlassen, etwa zur Repräsentation oder künstlerischen Ausgestaltung. -/
  nurLeihweise : Bool
  /-- Gehört zu den Sammlungen der Gemäldegalerie oder des Kupferstichkabinetts der Akademie der bildenden Künste Wien. -/
  akademieSammlung : Bool

/-- § 139 Abs 1 bis 5: An wen ging am 1. Jänner 2004 das Eigentum an den überlassenen beweglichen Sachen des Bundes (samt
    Rechten, Forderungen und Schulden)? An die nutzende Universität, außer bei geschlossenen Bibliotheksbeständen und
    vorübergehenden Leihgaben (Abs 4). Bei den Sammlungen der Akademie ändert sich nichts (Abs 5); dass sie dem Bund
    gehören, folgt nur aus der Vorgabe, dass es Sachen des Bundes waren. Spätere Veräußerungen sind nicht erfasst.
    * @key 20002128/p139/abs1/satz1
    * @key 20002128/p139/abs2/satz1
    * @key 20002128/p139/abs3/satz1
    * @key 20002128/p139/abs4/satz1
    * @key 20002128/p139/abs4/satz2
    * @key 20002128/p139/abs5 -/
def eigentumsuebergang2004 (m : Mobilie) : Eigentuemer :=
  if m.akademieSammlung || m.geschlossenerBibliotheksbestand || m.nurLeihweise then .bund else .universitaet

/-- **Mobilien.** -/
theorem uni_vermoegen_mobilien :
    eigentumsuebergang2004 ⟨false, false, false⟩ = .universitaet ∧ eigentumsuebergang2004 ⟨true, false, false⟩ = .bund ∧
    eigentumsuebergang2004 ⟨false, true, false⟩ = .bund ∧ eigentumsuebergang2004 ⟨false, false, true⟩ = .bund ∧
    eigentumsuebergang2004 ⟨true, true, true⟩ = .bund := by decide

end AustrianLawLean.UG.Vermoegensuebergang
