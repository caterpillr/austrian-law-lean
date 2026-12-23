import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Einrichtungen und Vereinigungen mit Betreuungsangebot (§§ 15 und 16 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 15 (`NOR40176822`), § 16 (`NOR12141025`).

Zitate:
* **§ 15 SMG:**
  * § 15 Abs 1: „Der Bundesminister oder die Bundesministerin für Gesundheit hat unter Berücksichtigung regionaler Erfordernisse für die Durchführung gesundheitsbezogener Maßnahmen im Hinblick auf Suchtgiftmissbrauch gemäß den §§ 11, 12, 35, 37 und 39 dieses Bundesgesetzes dafür zur Verfügung stehende Einrichtungen und Vereinigungen in ausreichender Zahl im Bundesgesetzblatt kundzumachen.“
  * § 15 Abs 2 Satz 1: „Einrichtungen und Vereinigungen gemäß Abs. 1 müssen“
  * § 15 Abs 2 Z 1: „bei ihrer Behandlungs-, Beratungs- und Betreuungstätigkeit im Rahmen von Maßnahmen gemäß § 11 Abs. 2 die Abstinenz von Suchtgift und die soziale Reintegration des Suchtkranken zum Ziel haben,“
  * § 15 Abs 2 Z 2: „über einen mit Fragen des Suchtgiftmissbrauchs hinreichend vertrauten Arzt verfügen und“
  * § 15 Abs 2 Z 3: „nach Maßgabe ihres Betreuungsangebots alle oder einzelne der im § 11 Abs. 2 Z 3 bis 5 genannten Maßnahmen durch entsprechend qualifiziertes und mit Fragen des Suchtgiftmissbrauchs hinreichend vertrautes Personal sicherstellen.“
  * § 15 Abs 3: „Einrichtungen und Vereinigungen gemäß Abs. 1 haben dem Bundesminister oder der Bundesministerin für Gesundheit Unterlagen über ihr Betreuungsangebot vorzulegen und eine Besichtigung an Ort und Stelle zu gestatten.“
  * § 15 Abs 4: „Jede Änderung bei den im Abs. 2 genannten Erfordernissen ist dem Bundesminister oder der Bundesministerin für Gesundheit unverzüglich anzuzeigen.“
  * § 15 Abs 5 Satz 1: „Die in Einrichtungen und Vereinigungen gemäß Abs. 1 beschäftigten Personen sind, soweit nicht § 8a anzuwenden ist, zur Verschwiegenheit über das, was ihnen im Rahmen dieser Tätigkeit bekannt geworden ist, verpflichtet.“
  * § 15 Abs 5 Satz 2: „Im Falle von Maßnahmen gemäß den §§ 11, 12, 35, 37 oder 39 sind auf Verlangen des Betreuten Bestätigungen über Beginn und Verlauf der gesundheitsbezogenen Maßnahme unverzüglich auszustellen.“
  * § 15 Abs 5 Satz 3: „Auf schriftliches Verlangen des Betreuten können Bestätigungen auch an die Bezirksverwaltungsbehörde als Gesundheitsbehörde, das Gericht oder die Staatsanwaltschaft übermittelt werden.“
  * § 15 Abs 6: „Die Einrichtungen und Vereinigungen gemäß Abs. 1 haben ihre Tätigkeit laufend zu dokumentieren und dem Bundesminister oder der Bundesministerin für Gesundheit bis zum 30. April jeden Jahres in der hiefür vom Bundesministerium für Gesundheit vorgesehenen Form einen schriftlichen Bericht über ihre Tätigkeit während des Vorjahres vorzulegen.“
  * § 15 Abs 7: „Die Einrichtungen und Vereinigungen gemäß Abs. 1 haben Personen, die ihre Tätigkeit in Anspruch nehmen, über bestehende Beratungs- und Betreuungseinrichtungen im Hinblick auf AIDS zu informieren.“
* **§ 16 SMG:**
  * § 16 Abs 1 Satz 1: „Die Tätigkeit von Einrichtungen oder Vereinigungen, die Personen im Hinblick auf Suchtgiftmißbrauch beraten und betreuen, kann vom Bund gefördert werden.“
  * § 16 Abs 1 Satz 2: „Ausgenommen von der Förderung sind Maßnahmen, für die als Krankenbehandlung ein Sozialversicherungsträger, eine Krankenfürsorgeanstalt oder ein Sozialhilfeträger aufzukommen hat.“
  * § 16 Abs 1 Satz 3: „Die Förderung hat durch die Gewährung von Zuschüssen nach Maßgabe der hiefür nach dem jeweiligen Bundesfinanzgesetz verfügbaren Bundesmittel zu erfolgen, wobei die Förderung von Zuschüssen aus Mitteln anderer Gebietskörperschaften abhängig zu machen ist.“
  * § 16 Abs 1 Satz 4: „Sofern Gebietskörperschaften Träger dieser Einrichtungen oder Vereinigungen sind, ist die Förderung durch den Bund an die Voraussetzung mindestens gleich hoher Zuschüsse anderer Gebietskörperschaften gebunden.“
  * § 16 Abs 2: „Zuschüsse nach Abs. 1 dürfen nur zur Errichtung und zum Betrieb solcher Einrichtungen oder Vereinigungen der im Abs. 1 bezeichneten Art gewährt werden, die mit Rücksicht auf die Zahl der Personen, die die dort gebotenen Hilfen in Anspruch nehmen, zweckmäßig und wirtschaftlich erscheinen.“
  * § 16 Abs 3: „Jeder geförderten Einrichtung oder Vereinigung muß ein mit Fragen des Suchtgiftmißbrauchs hinreichend vertrauter Arzt sowie sonstiges qualifiziertes Personal, das eine entsprechende Beratung und Betreuung gewährleistet, zur Verfügung stehen.“
  * § 16 Abs 4 Satz 1: „Vor der Gewährung von Zuschüssen hat sich der Förderungswerber dem Bund gegenüber zu verpflichten, zum Zweck der Überwachung der widmungsgemäßen Verwendung der Zuschüsse Organen des Bundes oder von diesen beauftragten Personen die Überprüfung der Durchführung durch Einsicht in die Aufzeichnungen und Belege sowie durch Besichtigung an Ort und Stelle zu gestatten und ihnen die erforderlichen Auskünfte zu erteilen.“
  * § 16 Abs 4 Satz 2: „Ferner hat sich der Empfänger zu verpflichten, bei nicht widmungsgemäßer Verwendung von Zuschüssen diese dem Bund zurückzuzahlen.“
  * § 16 Abs 5: „Die Bestimmungen des § 15 Abs. 5 und 7 über die Verschwiegenheitspflicht und über die Informationspflicht im Hinblick auf AIDS sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu §§ 15 und 16): 0 Treffer.

## Spannungen

Keine.

## Befunde

* **Die Anforderungen an Einrichtungen gelten kumulativ (`smgEinrichtungAlleDrei`).**
* **Ist § 8a anzuwenden, regelt § 15 Abs 5 Satz 1 den Fall nicht (`smgVerschwiegenheitNichtBeiSubstitution`):** Das heißt
  nicht, dass keine Verschwiegenheit besteht; § 8a begrenzt, was Beteiligte einander mitteilen dürfen.
* **Bestätigungen an Behörden nur auf schriftliches Verlangen, an den Betreuten auf Verlangen (`smgBestaetigungen`).**
* **Förderung durch den Bund darf bei Gebietskörperschaften als Träger die Zuschüsse der anderen nicht übersteigen (`smgFoerderungTraeger`).**

**Annahmen:** ‚zweckmäßig und wirtschaftlich‘ (§ 16 Abs 2), ‚hinreichend vertraut‘, ‚qualifiziert‘ und die verfügbaren
Bundesmittel sind Wertungen. Die Höhe der Zuschüsse ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p15/abs1: Organisatorische Kundmachungspflicht des Ministeriums, keine Regel über einen Einzelfall.
* @nicht-modelliert p15/abs3: Mitwirkungspflichten (Unterlagen, Besichtigung), keine Entscheidungsregel.
* @nicht-modelliert p15/abs7: Informationspflicht über Beratungsstellen zu AIDS.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16 SMG (Einrichtungen, Verschwiegenheit, Förderung) | `smgEinrichtungAlleDrei`, `smgVerschwiegenheitNichtBeiSubstitution`, `smgFoerderungTraeger`

namespace AustrianLawLean.SMG.Einrichtungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Eigenschaften einer Einrichtung (§ 15 Abs 2). -/
structure Einrichtung where
  /-- Ziel: Abstinenz von Suchtgift und soziale Reintegration (Z 1). -/
  zielAbstinenzUndReintegration : Bool
  /-- Ein hinreichend vertrauter Arzt (Z 2). Wertung. -/
  arzt : Wertung
  /-- Qualifiziertes und hinreichend vertrautes Personal für die Maßnahmen nach § 11 Abs 2 Z 3 bis 5 (Z 3). Wertung. -/
  personal : Wertung
  deriving DecidableEq, Repr

/-- § 15 Abs 2: die Anforderungen.

    @key p15/abs2/satz1
    @key p15/abs2/z1
    @key p15/abs2/z2
    @key p15/abs2/z3 -/
def erfuelltAnforderungen (tag : Datum) (e : Einrichtung) : Option Wertung :=
  Geltung.ab Geltung.ab1998 tag
    (Wertung.und (Wertung.ofBool e.zielAbstinenzUndReintegration) (Wertung.und e.arzt e.personal))

/-- § 15 Abs 4: Jede Änderung bei den Erfordernissen des Abs 2 ist unverzüglich anzuzeigen.

    @key p15/abs4 -/
def aenderungAnzuzeigen (tag : Datum) (vorher nachher : Einrichtung) : Option Bool :=
  Geltung.ab Geltung.ab1998 tag (vorher != nachher)

/-- Ergebnis zu § 15 Abs 5 Satz 1. -/
inductive Verschwiegenheit where
  /-- Die Person ist zur Verschwiegenheit verpflichtet. -/
  | verpflichtet
  /-- § 8a ist anzuwenden: Satz 1 nimmt den Fall aus, was gilt, regelt § 8a. -/
  | paragraf8aRegelt
  deriving DecidableEq, Repr

/-- § 15 Abs 5 Satz 1: Verschwiegenheit über Bekanntgewordenes, soweit nicht § 8a anzuwenden ist; nach § 16 Abs 5 auch bei
    geförderten Einrichtungen.

    @key p15/abs5/satz1
    @key p16/abs5 -/
def verschwiegen (tag : Datum) (paragraf8aAnzuwenden : Bool) : Option Verschwiegenheit :=
  Geltung.ab Geltung.ab2008 tag (if paragraf8aAnzuwenden then .paragraf8aRegelt else .verpflichtet)

/-- Empfänger einer Bestätigung über Beginn und Verlauf. -/
inductive Empfaenger where
  | betreuter
  | gesundheitsbehoerde
  | gericht
  | staatsanwaltschaft
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Bestaetigung where
  | pflicht
  | zulaessig
  | nicht
  /-- § 15 Abs 5 Satz 2 und 3 regeln diesen Fall nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 15 Abs 5 Satz 2 und 3: Bestätigungen nur bei Maßnahmen nach §§ 11, 12, 35, 37 oder 39.

    @key p15/abs5/satz2
    @key p15/abs5/satz3 -/
def bestaetigen (tag : Datum) (massnahmeNachGesetz : Bool) (an : Empfaenger)
    (verlangtDerBetreute schriftlich : Bool) : Option Bestaetigung :=
  Geltung.ab Geltung.ab1998 tag
    (if !massnahmeNachGesetz then .nichtErfasst
     else match an with
      | .betreuter => if verlangtDerBetreute then .pflicht else .nicht
      | .gesundheitsbehoerde | .gericht | .staatsanwaltschaft =>
          if verlangtDerBetreute && schriftlich then .zulaessig else .nicht
      | .andere => .nichtErfasst)

/-- § 15 Abs 6: Der Bericht über das Jahr `berichtsjahr` ist bis zum 30. April des Folgejahres vorzulegen.

    @key p15/abs6 -/
def berichtBis (tag : Datum) (berichtsjahr : Nat) : Option Datum :=
  Geltung.ab Geltung.ab1998 tag ⟨berichtsjahr + 1, 4, 30⟩

/-- Ein Förderungsantrag nach § 16. -/
structure Antrag where
  /-- Krankenbehandlung, für die Sozialversicherung, Krankenfürsorgeanstalt oder Sozialhilfeträger aufzukommen hat. -/
  krankenbehandlungAndererKostentraeger : Bool
  /-- Zweck: Errichtung oder Betrieb. -/
  errichtungOderBetrieb : Bool
  /-- Zweckmäßig und wirtschaftlich. -/
  zweckmaessigWirtschaftlich : Wertung
  /-- Ein hinreichend vertrauter Arzt steht zur Verfügung (§ 16 Abs 3). Wertung. -/
  arzt : Wertung
  /-- Sonstiges qualifiziertes Personal steht zur Verfügung (§ 16 Abs 3). Wertung. -/
  personal : Wertung
  /-- Verpflichtung zur Überprüfung (Einsicht, Besichtigung, Auskunft). -/
  verpflichtetZurUeberpruefung : Bool
  /-- Verpflichtung zur Rückzahlung bei nicht widmungsgemäßer Verwendung. -/
  verpflichtetZurRueckzahlung : Bool
  /-- Zuschuss des Bundes in Euro. -/
  bund : Nat
  /-- Zuschüsse anderer Gebietskörperschaften in Euro. -/
  andereGebietskoerperschaften : Nat
  /-- Träger ist eine Gebietskörperschaft. -/
  traegerGebietskoerperschaft : Bool
  /-- Die Zuschüsse halten sich im Rahmen der nach dem Bundesfinanzgesetz verfügbaren Bundesmittel (§ 16 Abs 1 Satz 3).
      Wertung. -/
  bundesmittelVerfuegbar : Wertung
  deriving DecidableEq, Repr

/-- § 16: Darf der Zuschuss gewährt werden? Die Förderung kann gewährt werden (Ermessen); dieses Ergebnis sagt nur, ob die
    Voraussetzungen vorliegen.

    @key p16/abs1/satz1
    @key p16/abs1/satz2
    @key p16/abs1/satz3
    @key p16/abs1/satz4
    @key p16/abs2
    @key p16/abs3
    @key p16/abs4/satz1
    @key p16/abs4/satz2 -/
def foerderungZulaessig (tag : Datum) (a : Antrag) : Option Wertung :=
  Geltung.ab Geltung.ab1998 tag
    (if a.krankenbehandlungAndererKostentraeger || !a.errichtungOderBetrieb
        || !a.verpflichtetZurUeberpruefung || !a.verpflichtetZurRueckzahlung
        || a.andereGebietskoerperschaften == 0
        || (a.traegerGebietskoerperschaft && decide (a.andereGebietskoerperschaften < a.bund)) then .nein
     else Wertung.und a.zweckmaessigWirtschaftlich
        (Wertung.und a.bundesmittelVerfuegbar (Wertung.und a.arzt a.personal)))

/-- Eine vollständige Einrichtung. -/
def voll : Einrichtung := ⟨true, .ja, .ja⟩

theorem smgEinrichtungAlleDrei :
    erfuelltAnforderungen heute voll = some .ja
      ∧ erfuelltAnforderungen heute { voll with zielAbstinenzUndReintegration := false } = some .nein
      ∧ erfuelltAnforderungen heute { voll with arzt := .nein } = some .nein
      ∧ erfuelltAnforderungen heute { voll with personal := .nein } = some .nein
      ∧ erfuelltAnforderungen heute { voll with arzt := .offen } = some .offen
      ∧ aenderungAnzuzeigen heute voll voll = some false
      ∧ aenderungAnzuzeigen heute voll { voll with arzt := .nein } = some true
      ∧ erfuelltAnforderungen ⟨1997, 12, 31⟩ voll = none ∧ erfuelltAnforderungen ⟨1998, 1, 1⟩ voll = some .ja
      ∧ aenderungAnzuzeigen ⟨1997, 12, 31⟩ voll voll = none := by decide

/-- § 15 Abs 5 Satz 1: verschwiegen, außer § 8a ist anzuwenden; dann sagt Satz 1 nichts, nie ‚nicht verschwiegen‘. -/
theorem smgVerschwiegenheitNichtBeiSubstitution :
    verschwiegen heute false = some .verpflichtet ∧ verschwiegen heute true = some .paragraf8aRegelt
      ∧ verschwiegen ⟨2008, 12, 19⟩ true = none ∧ verschwiegen ⟨2008, 12, 20⟩ false = some .verpflichtet := by decide

/-- § 15 Abs 5 Satz 2 und 3. -/
theorem smgBestaetigungen :
    bestaetigen heute true .betreuter true false = some .pflicht
      ∧ bestaetigen heute true .betreuter false true = some .nicht
      ∧ ([Empfaenger.gesundheitsbehoerde, .gericht, .staatsanwaltschaft].map fun e =>
          (bestaetigen heute true e true true, bestaetigen heute true e true false, bestaetigen heute true e false true))
        = List.replicate 3 (some .zulaessig, some .nicht, some .nicht)
      ∧ bestaetigen heute true .andere true true = some .nichtErfasst
      ∧ bestaetigen heute false .betreuter true true = some .nichtErfasst
      ∧ bestaetigen ⟨1997, 12, 31⟩ true .betreuter true true = none
      ∧ bestaetigen ⟨1998, 1, 1⟩ true .betreuter true true = some .pflicht := by decide

/-- § 15 Abs 6: Frist am 30. April des Folgejahres. -/
theorem smgBerichtBis :
    berichtBis heute 2026 = some ⟨2027, 4, 30⟩ ∧ berichtBis ⟨1997, 12, 31⟩ 2026 = none
      ∧ berichtBis ⟨1998, 1, 1⟩ 1998 = some ⟨1999, 4, 30⟩ := by decide

/-- Ein Antrag, der alles erfüllt. -/
def gut : Antrag := ⟨false, true, .ja, .ja, .ja, true, true, 100, 100, true, .ja⟩

/-- § 16 Abs 1 bis 4: jede Voraussetzung. -/
theorem smgFoerderungVoraussetzungen :
    foerderungZulaessig heute gut = some .ja
      ∧ foerderungZulaessig heute { gut with krankenbehandlungAndererKostentraeger := true } = some .nein
      ∧ foerderungZulaessig heute { gut with errichtungOderBetrieb := false } = some .nein
      ∧ foerderungZulaessig heute { gut with arzt := .nein } = some .nein
      ∧ foerderungZulaessig heute { gut with personal := .nein } = some .nein
      ∧ foerderungZulaessig heute { gut with arzt := .offen } = some .offen
      ∧ foerderungZulaessig heute { gut with bundesmittelVerfuegbar := .nein } = some .nein
      ∧ foerderungZulaessig heute { gut with bundesmittelVerfuegbar := .offen } = some .offen
      ∧ foerderungZulaessig ⟨1998, 1, 1⟩ gut = some .ja
      ∧ foerderungZulaessig heute { gut with verpflichtetZurUeberpruefung := false } = some .nein
      ∧ foerderungZulaessig heute { gut with verpflichtetZurRueckzahlung := false } = some .nein
      ∧ foerderungZulaessig heute { gut with zweckmaessigWirtschaftlich := .offen } = some .offen
      ∧ foerderungZulaessig heute { gut with zweckmaessigWirtschaftlich := .nein } = some .nein
      ∧ foerderungZulaessig ⟨1997, 12, 31⟩ gut = none := by decide

/-- § 16 Abs 1 Satz 3 und 4: nur mit Zuschüssen anderer; bei Gebietskörperschaften als Träger höchstens so viel wie sie. -/
theorem smgFoerderungTraeger :
    foerderungZulaessig heute { gut with andereGebietskoerperschaften := 0, traegerGebietskoerperschaft := false } = some .nein
      ∧ foerderungZulaessig heute { gut with andereGebietskoerperschaften := 99 } = some .nein
      ∧ foerderungZulaessig heute { gut with andereGebietskoerperschaften := 99, traegerGebietskoerperschaft := false }
        = some .ja := by decide

end AustrianLawLean.SMG.Einrichtungen
