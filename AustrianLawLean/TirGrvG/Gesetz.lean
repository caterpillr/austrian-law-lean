import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Grundversorgungsgesetz: Anspruchsberechtigte, Notlage, Rechtsanspruch, Ausreise, Kostenersatz

Fassung: RIS, Gesetzesnummer 20000350, Dokumentnummer des Gesetzes LTI30000352, geltende Fassung am 28. Dezember 2026
(LGBl. Nr. 21/2006, zuletzt geändert durch LGBl. Nr. 61/2026). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 2 Abs 2 (LTI40055362), Auszug:** „Ein Anspruch auf die Unterbringung in einer bestimmten Unterkunft besteht nicht.“
* **§ 2 Abs 3 (LTI40055362):** Die Grundversorgung wird Fremden gewährt, „die in Tirol ihren Hauptwohnsitz oder, in Ermangelung eines
  solchen, ihren Aufenthalt haben“.
* **§ 2 Abs 5 und 6 (LTI40055362):** „Auf die Gewährung von Leistungen der Grundversorgung besteht kein Rechtsanspruch, soweit im
  Abs. 6 nichts anderes bestimmt ist.“ Und: „Auf Leistungen der Grundversorgung nach § 5 Abs. 1 lit. a, b, c, d, l und m sowie nach
  § 7 Abs. 1 und 3 besteht für Fremde nach § 4 lit. c, d und e ein Rechtsanspruch.“
* **§ 2 Abs 7 (LTI40055362), Auszug:** Leistungen ohne Rechtsanspruch, ihre Kürzung und ihr Entzug erfolgen „im Weg der
  Privatwirtschaftsverwaltung“ nach Richtlinien der Landesregierung.
* **§ 2 Abs 8 (LTI40055362):** „Die Grundversorgung für Fremde, die angehalten werden, ruht für die Dauer der Anhaltung.“
* **§ 2 Abs 9 (LTI40055362):** „Die Grundversorgung endet jedenfalls mit dem nicht nur kurzfristigen Verlassen des Landesgebietes, es
  sei denn, das Verlassen des Landesgebietes ist zur Durchführung der Grundversorgung erforderlich oder es sprechen besonders
  berücksichtigungswürdige Umstände gegen die Einstellung der Grundversorgung oder Österreich ist durch internationale Normen zur
  Rückübernahme verpflichtet.“
* **§ 2 Abs 10 (LTI40055362):** „Eine Notlage liegt nicht vor, wenn der Fremde in einer Betreuungseinrichtung des Bundes oder eines
  anderen Bundeslandes tatsächlich untergebracht ist und dort versorgt wird, eine angebotene Leistung ablehnt, eine geeignete
  organisierte oder individuelle Unterkunft nicht in Anspruch nimmt oder die organisierte oder individuelle Unterkunft unbegründet
  oder ohne begründete Abmeldung für mehr als drei Tage verlässt.“
* **§ 4 (LTI40055363), Eingang und Auszug:** „Die Grundversorgung wird folgenden Personen gewährt, sofern sie sich in einer Notlage
  befinden:“ lit b: „Fremden ohne Aufenthaltsrecht, die aus rechtlichen oder tatsächlichen Gründen nicht abschiebbar sind“; lit c:
  Asylwerber, „denen der Status subsidiären Schutzes […] nicht zuerkannt wurde“; lit d: Asylwerber mit subsidiärem Schutz; lit e:
  Fremde mit rechtskräftig abgeschlossenem Verfahren, denen subsidiärer Schutz oder Schutz nach § 8 AsylG 2005 zuerkannt wurde. „Das
  Vorliegen einer Notlage wird bei diesen Personen bis zum Beweis des Gegenteils vermutet.“
* **§ 6 Abs 1 (LTI40055365), Auszug:** Die Grundversorgung „kann gekürzt werden, wenn der Fremde“ a) trotz Aufforderung nicht an der
  Identitätsfeststellung mitwirkt; […] d) „die Aufrechterhaltung der Ordnung in einer Unterkunft durch sein Verhalten grob oder
  fortgesetzt gefährdet“; […] f) nach § 38a SPG weggewiesen wird; […] i) „schuldhaft nicht an staatlich angebotenen oder geförderten
  obligatorischen Integrationsmaßnahmen teilnimmt.“
* **§ 10 Abs 1 (LTI40055367):** Der Empfänger ist zum Ersatz verpflichtet, „wenn a) er zu Einkommen oder Vermögen gelangt, sodass er
  sich in keiner Notlage mehr befindet, oder b) nachträglich bekannt wird, dass er zur Zeit der Gewährung der Grundversorgung
  Einkommen oder Vermögen hatte und sich in keiner Notlage befand.“ Lit a gilt bei § 4 lit d und e mit der Maßgabe, „dass das
  Einkommen oder Vermögen nicht aus eigener Erwerbstätigkeit erwirtschaftet wurde.“
* **§ 12 Abs 1 (LTI40017649):** Ersatzansprüche nach §§ 10 und 11 „können nicht mehr geltend gemacht werden, wenn seit dem Ablauf des
  Kalenderjahres, in dem die Grundversorgung gewährt worden ist, mehr als drei Jahre vergangen sind.“
* **§ 16 (LTI40017653):** Änderungen „binnen zwei Wochen der Landesregierung anzuzeigen“.
* **§ 21 Abs 2 (LTI40055370):** „ist ein Bescheid nur zu erlassen, wenn a) die Leistung nicht oder nicht vollständig gewährt wird
  oder b) dies der Antragsteller begehrt.“ Die Erlassung „kann […] innerhalb eines Jahres vom Tag der Mitteilung der Entscheidung
  an verlangt werden.“
* **§ 21a Abs 3 (LTI40055371):** „Ein Anspruch nach Abs. 1 besteht jedenfalls nicht, wenn der Fremde über ausreichende finanzielle
  Mittel für die Beauftragung eines Rechtsvertreters verfügt.“
* **§ 23 Abs 1 (LTI40050173):** Das Gesetz tritt „mit 1. März 2006 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 in der Normsuche der RIS-Judikatur mit ‚GrundversorgungsG Tir 2006‘: VwGH 6 Treffer
(Rechtssätze gelesen), VfGH keine, LVwG 9 (nur an den Stellen zu §§ 2, 4, 6, 11 und 12 angesehen). Keine angesehene Stelle
widerspricht einem modellierten Ergebnis.

* **VwGH 2008/18/0772, 20. Oktober 2011** (frühere Fassung): Ein Bescheid ist nur über Leistungen mit Rechtsanspruch zu
  erlassen; damals hatten ihn nur Asylwerber, nicht Abschiebbare nicht. `bescheidNoetig` hat deshalb die Gruppe als Eingabe.
* **VwGH 2009/18/0006 und 2012/01/0025** (frühere Fassung): Für den Kostenersatz nach § 10 Abs 1 kommt es auf das Einkommen im
  jeweiligen Monat an (die Berechnung ist nicht modelliert).

## Geltungsbeginn

§§ 2, 4, 10, 21 und 21a gelten in der Fassung LGBl. Nr. 61/2026 seit 8. August 2026; vorher `offen`. § 12 gilt seit 1. März 2006
unverändert. Die früheren Fassungen sind nicht verglichen. Nach § 23 Abs 3 sind vor 2006 nach dem Sozialhilfegesetz gewährte
Leistungen weiter zu gewähren (nicht modelliert).

## Befunde

* **Rechtsanspruch nur für c bis e:** § 2 Abs 5 und 6, und nur für einen Teil der Leistungen.
* **Vier Monate:** Asylberechtigte nur während der ersten vier Monate; besondere Titel ohne diese Grenze (§ 4 lit a, Lesart der
  Satzgliederung).
* **Vermutete Notlage:** Lesart: Der Schlussteil des § 4 gilt für alle Gruppen lit a bis e; die Notlage wird vermutet, bis der
  Gegenbeweis geführt ist.
* **Keine Notlage (`ausschluss_geht_vor`):** Der Satz beweist es für die Versorgung beim Bund oder in einem anderen Land; § 2 Abs 10
  nennt daneben Ablehnung, nicht genutzte Unterkunft und Verlassen für mehr als drei Tage.
* **Ausreise:** Sie beendet die Versorgung, außer eine der drei Ausnahmen des § 2 Abs 9 greift.
* **Kostenersatz:** Für Leistungen vor der Volljährigkeit nie (§ 10 Abs 3); Einkommen aus eigener Arbeit zählt bei d und e nicht nach
  lit a.
* **Verjährung (`verjaehrung_drei_jahre`):** Mehr als drei Jahre seit Ablauf des Leistungsjahres.
* **Bescheid:** Ohne Bescheid kann er binnen eines Jahres verlangt werden (§ 21 Abs 2).

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung; Monate vollendet (Lesart).

## Nicht modelliert

* Umfang (§ 5), Kürzung und Entzug (§ 6, §§ 21 Abs 1), Minderjährige und Massenflucht (§§ 7, 8), Höchstsätze (§ 9).
* Raten und Nachlass (§ 10 Abs 1 und 2), Unterhaltspflichtige und Übergang (§§ 11, 13, 14), Anzeigepflicht (§ 16).
* §§ 3, 15, 17 bis 20, 22.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 2, 3, 5 bis 10, § 4 lit a bis e, § 10 Abs 1, § 12 Abs 1, § 21 Abs 2, § 21a Abs 3 Tiroler GVG | `ausschluss_geht_vor`, `verjaehrung_drei_jahre`

namespace AustrianLawLean.TirGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen Grundlagen.Fristende

/-- Gruppe nach § 4 lit a bis e (Tatsachen). -/
inductive Gruppe where
  /-- lit a erster Fall: Asylberechtigte, `monate` vollendete Monate nach Zuerkennung (Lesart). -/
  | asylberechtigt (monate : Nat)
  /-- lit a: Aufenthaltsberechtigung nach § 57 Abs 1 AsylG, Aufenthaltsrecht nach einer Verordnung nach § 62 oder Titel nach
      § 41a Abs 10 NAG. -/
  | besondererTitel
  /-- lit b: ohne Aufenthaltsrecht, nicht abschiebbar. -/
  | nichtAbschiebbar
  /-- lit c: Asylwerber ohne zuerkannten subsidiären Schutz. -/
  | asylwerber
  /-- lit d: Asylwerber mit zuerkanntem subsidiären Schutz. -/
  | asylwerberSubsidiaer
  /-- lit e: rechtskräftig abgeschlossenes Verfahren, subsidiärer Schutz oder § 8 AsylG 2005 zuerkannt. -/
  | abgeschlossenSchutz
  /-- Keine der Gruppen. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 2 Abs 5 und 6: Ein Rechtsanspruch besteht nur für die Gruppen c, d und e. -/
def rechtsanspruchMoeglich : Gruppe → Bool
  | .asylwerber => true
  | .asylwerberSubsidiaer => true
  | .abgeschlossenSchutz => true
  | _ => false

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 4: Gruppe. -/
  gruppe : Gruppe
  /-- § 2 Abs 3: Hauptwohnsitz oder, mangels eines solchen, Aufenthalt in Tirol. -/
  inTirol : Bool
  /-- § 4 letzter Satz: Beweis des Gegenteils der vermuteten Notlage (Wertung). -/
  gegenbeweis : Wertung
  /-- § 2 Abs 10: Unterbringung beim Bund oder in einem anderen Land, mit Versorgung. -/
  betreuungAnders : Bool
  /-- § 2 Abs 10: angebotene Leistung abgelehnt. -/
  leistungAbgelehnt : Bool
  /-- § 2 Abs 10: eine geeignete Unterkunft wird nicht in Anspruch genommen (ohne Frist). -/
  unterkunftNichtGenutzt : Bool
  /-- § 2 Abs 10: Unterkunft unbegründet oder ohne begründete Abmeldung verlassen, Tage. -/
  abwesendTage : Nat
  /-- § 2 Abs 8: angehalten. -/
  angehalten : Bool
  /-- § 2 Abs 9: nicht nur kurzfristig Landesgebiet verlassen. -/
  nichtNurKurz : Bool
  /-- § 2 Abs 9: Verlassen zur Durchführung der Grundversorgung. -/
  zurDurchfuehrung : Bool
  /-- § 2 Abs 9: besonders berücksichtigungswürdige Umstände (Wertung). -/
  beruecksichtigungswuerdig : Wertung
  /-- § 2 Abs 9: Österreich ist durch internationale Normen zur Rückübernahme verpflichtet. -/
  rueckuebernahme : Bool

/-- § 4 letzter Satz (Schlussteil zu lit a bis e): Die Notlage wird vermutet, bis der Gegenbeweis geführt ist. Ohne Gegenbeweis `ja`, mit Gegenbeweis `nein`. -/
def notlageVermutung (gegenbeweis : Wertung) : Wertung :=
  nicht gegenbeweis

/-- **Satz (Vermutete Notlage):** Ist der Gegenbeweis geführt, besteht die vermutete Notlage nicht mehr. -/
theorem notlage_vermutung (w : Wertung) (h : w = ja) : notlageVermutung w = nein := by
  simp [notlageVermutung, h, nicht]

/-- § 2 Abs 10: Keine Notlage bei Unterbringung beim Bund oder in einem anderen Land, bei Ablehnung einer Leistung bei Nichtnutzung einer geeigneten
    Unterkunft oder wenn sie für mehr als drei Tage ohne Grund oder begründete Abmeldung verlassen wird. -/
def keineNotlageAusschluss (f : Fall) : Bool :=
  f.betreuungAnders || f.leistungAbgelehnt || f.unterkunftNichtGenutzt || decide (f.abwesendTage > 3)

/-- § 2 Abs 9: Die Grundversorgung endet mit dem nicht nur kurzfristigen Verlassen, außer die Ausreise dient der Versorgung oder
    Österreich ist zur Rückübernahme verpflichtet (Tatsachen); berücksichtigungswürdige Umstände sind eine Wertung. Das Ergebnis
    `ja` heißt: die Ausreise beendet die Grundversorgung. -/
def ausreiseEndet (f : Fall) : Wertung :=
  und (ofBool (f.nichtNurKurz && !f.zurDurchfuehrung && !f.rueckuebernahme)) (nicht f.beruecksichtigungswuerdig)

/-- Die Notlage: für alle Gruppen des § 4 vermutet, bis der Gegenbeweis geführt ist. -/
def notlageWert (f : Fall) : Wertung :=
  notlageVermutung f.gegenbeweis

/-- §§ 2, 4, 10, 21 und 21a gelten in der Fassung LGBl. Nr. 61/2026 seit 8. August 2026. -/
def stand61 : Datum := ⟨2026, 8, 8⟩

/-- § 12 (LTI40017649) gilt unverändert seit 1. März 2006. -/
def stand12 : Datum := ⟨2006, 3, 1⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- Steht die Gruppe aus den Tatsachen fest? Asylberechtigte nur während der ersten vier Monate (§ 4 lit a). -/
def gruppeFeststehend : Gruppe → Bool
  | .keiner => false
  | .asylberechtigt monate => decide (monate < 4)
  | _ => true

/-- § 2 Abs 3 bis 10 und § 4: Wird die Grundversorgung gewährt? (`nein` bei Anhaltung heißt: sie ruht, § 2 Abs 8.) Vor `stand61` offen. Ausschluss aus den Tatsachen, Anhaltung,
    fehlende Gruppe oder Wohnsitz ergeben `nein`; eine beendende Ausreise `nein`, eine offene Ausnahme `offen`; sonst
    entscheidet die Notlage. Ein Rechtsanspruch besteht nur für die Gruppen c bis e und bestimmte Leistungen (§ 2 Abs 5 und 6). -/
def grundversorgung (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand61 then offen
  else if !f.inTirol || keineNotlageAusschluss f || f.angehalten || !gruppeFeststehend f.gruppe then nein
  else und (nicht (ausreiseEndet f)) (notlageWert f)

/-- **Satz (Ausschluss geht vor):** Wer beim Bund oder in einem anderen Land untergebracht ist und dort versorgt wird, hat keine
    Notlage im Sinne des § 2 Abs 10. -/
theorem ausschluss_geht_vor (stichtag : Datum) (ht : Datum.lt stichtag stand61 = false) (f : Fall) (h : f.betreuungAnders = true) :
    grundversorgung stichtag f = nein := by
  simp [grundversorgung, keineNotlageAusschluss, ht, h]

/-- Rechtsanspruch nur für c bis e (§ 2 Abs 5 und 6). -/
example : rechtsanspruchMoeglich (.asylberechtigt 1) = false ∧ rechtsanspruchMoeglich .nichtAbschiebbar = false ∧
    rechtsanspruchMoeglich .asylwerber = true := by
  decide

/-- Beispiel: Ein Asylwerber (Gruppe c) in Tirol mit Notlage. -/
def beispielAsylwerber : Fall :=
  { gruppe := .asylwerber, inTirol := true,  gegenbeweis := nein, betreuungAnders := false,
    leistungAbgelehnt := false, unterkunftNichtGenutzt := false, abwesendTage := 0, angehalten := false, nichtNurKurz := false,
    zurDurchfuehrung := false, beruecksichtigungswuerdig := nein, rueckuebernahme := false }

example : grundversorgung heute beispielAsylwerber = ja := by decide
example : grundversorgung ⟨2026, 8, 7⟩ beispielAsylwerber = offen ∧ grundversorgung ⟨2026, 8, 8⟩ beispielAsylwerber = ja := by
  decide
example : grundversorgung heute { beispielAsylwerber with gruppe := .asylberechtigt 3 } = ja ∧
    grundversorgung heute { beispielAsylwerber with gruppe := .asylberechtigt 4 } = nein := by decide
example : grundversorgung heute { beispielAsylwerber with gruppe := .abgeschlossenSchutz } = ja := by decide
example : grundversorgung heute { beispielAsylwerber with gegenbeweis := ja } = nein := by decide
example : grundversorgung heute { beispielAsylwerber with gegenbeweis := offen } = offen := by decide
example : grundversorgung heute { beispielAsylwerber with unterkunftNichtGenutzt := true } = nein := by decide

/-- § 2 Abs 10: Die Grenze für die Abwesenheit liegt bei mehr als drei Tagen. -/
example : keineNotlageAusschluss { beispielAsylwerber with abwesendTage := 3 } = false := by decide
example : keineNotlageAusschluss { beispielAsylwerber with abwesendTage := 4 } = true := by decide

/-- § 2 Abs 9: Die nicht nur kurzfristige Ausreise beendet die Grundversorgung, außer eine Ausnahme greift. -/
example : grundversorgung heute { beispielAsylwerber with nichtNurKurz := true } = nein := by decide
example : grundversorgung heute { beispielAsylwerber with nichtNurKurz := true, rueckuebernahme := true } = ja := by decide
example : grundversorgung heute { beispielAsylwerber with nichtNurKurz := true, beruecksichtigungswuerdig := offen } = offen := by
  decide

/-- § 2 Abs 8: Angehaltene Personen erhalten für die Dauer der Anhaltung keine Grundversorgung. -/
example : grundversorgung heute { beispielAsylwerber with angehalten := true } = nein := by decide

/-- § 21 Abs 2: Bei Entscheidungen im Verwaltungsweg ist ein Bescheid nur zu erlassen, wenn die Leistung nicht oder nicht
    vollständig gewährt wird oder der Antragsteller ihn begehrt. Im Verwaltungsweg wird nur über Leistungen mit Rechtsanspruch
    entschieden (§ 2 Abs 6 und 7): Für die Gruppen ohne Rechtsanspruch ist es `nein`. Ob die einzelne Leistung zu den in Abs 6
    genannten gehört, ist vorausgesetzt. -/
def bescheidNoetig (stichtag : Datum) (gruppe : Gruppe) (nichtOderTeilweise verlangt : Bool) : Wertung :=
  if Datum.lt stichtag stand61 then offen
  else ofBool (rechtsanspruchMoeglich gruppe && (nichtOderTeilweise || verlangt))

example : bescheidNoetig heute .asylwerber false false = nein ∧ bescheidNoetig heute .asylwerber true false = ja ∧
    bescheidNoetig heute .asylwerber false true = ja ∧ bescheidNoetig heute .nichtAbschiebbar true true = nein ∧
    bescheidNoetig ⟨2026, 8, 7⟩ .asylwerber true true = offen := by decide

/-- § 21 Abs 2 dritter Satz: Ist kein Bescheid erlassen worden, kann er innerhalb eines Jahres vom Tag der Mitteilung an verlangt
    werden. `ja` bis zum Jahrestag, `nein` nach dem nächsten Werktag, dazwischen `offen`. Setzt voraus, dass es um eine Leistung
    mit Rechtsanspruch geht (siehe `bescheidNoetig`). -/
def bescheidVerlangenRechtzeitig (mitteilung verlangt : Datum) : Wertung :=
  if Datum.lt mitteilung stand61 then offen else rechtzeitigMitOderOhneVerschiebung (mitteilung.plusJahre 1) verlangt

example : bescheidVerlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = ja ∧
    bescheidVerlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = nein ∧
    bescheidVerlangenRechtzeitig ⟨2026, 8, 7⟩ ⟨2026, 8, 8⟩ = offen := by decide

/-- § 12 Abs 1: Ersatzansprüche nach §§ 10 und 11 können nicht mehr geltend gemacht werden, wenn seit Ablauf des Kalenderjahres
    der Gewährung mehr als drei Jahre vergangen sind. `ja`: nicht mehr geltend zu machen. Bis zum 31. Dezember des dritten
    Folgejahres `nein`, nach dem nächsten Werktag `ja`, dazwischen `offen`. Ob Fristen, die 2020 liefen, durch die
    COVID-19-Gesetze gehemmt waren, ist nicht geprüft. -/
def verjaehrt (leistung heute : Datum) : Wertung :=
  if Datum.lt leistung stand12 then offen
  else nicht (rechtzeitigMitOderOhneVerschiebung ⟨leistung.jahr + 3, 12, 31⟩ heute)

/-- **Satz (Verjährung nach drei Jahren):** Leistung 2025: am 31. Dezember 2028 noch geltend zu machen, am 1. Februar 2029
    nicht mehr. -/
theorem verjaehrung_drei_jahre : verjaehrt ⟨2025, 3, 1⟩ ⟨2028, 12, 31⟩ = nein ∧ verjaehrt ⟨2025, 3, 1⟩ ⟨2029, 2, 1⟩ = ja ∧
    verjaehrt ⟨2005, 3, 1⟩ ⟨2029, 2, 1⟩ = offen := by
  decide

/-- § 10 Abs 1 und 3: Ist der Empfänger zum Kostenersatz verpflichtet? Lit a: Er gelangt zu Einkommen oder Vermögen, sodass
    keine Notlage mehr besteht; bei den Gruppen d und e nur, soweit es nicht aus eigener Erwerbstätigkeit stammt. Lit b: Es wird
    nachträglich bekannt, dass er bei der Gewährung Einkommen oder Vermögen hatte und nicht in Notlage war. Für Leistungen vor
    der Volljährigkeit ist nichts zu ersetzen (Abs 3). -/
def kostenersatzPflicht (stichtag : Datum) (gruppe : Gruppe) (vorVolljaehrigkeit gelangtOhneNotlage ausEigenerArbeit
    nachtraeglichBekannt : Bool) : Wertung :=
  if Datum.lt stichtag stand61 then offen
  else
    let gesperrt := (gruppe = .asylwerberSubsidiaer || gruppe = .abgeschlossenSchutz) && ausEigenerArbeit
    ofBool (!vorVolljaehrigkeit && ((gelangtOhneNotlage && !gesperrt) || nachtraeglichBekannt))

/-- Beispiel: Eigene Arbeit löst bei Gruppe d keinen Ersatz nach lit a aus, bei Gruppe c schon; Leistungen vor der
    Volljährigkeit sind nie zu ersetzen. -/
example : kostenersatzPflicht heute .asylwerberSubsidiaer false true true false = nein ∧
    kostenersatzPflicht heute .asylwerber false true true false = ja ∧
    kostenersatzPflicht heute .abgeschlossenSchutz false true true false = nein ∧
    kostenersatzPflicht heute .abgeschlossenSchutz false false false true = ja ∧
    kostenersatzPflicht heute .asylwerber true true false true = nein := by
  decide

/-- § 21a Abs 1 und 3: Unentgeltliche Rechtsberatung und -vertretung für die Gruppen c bis e gegen Bescheide, mit denen eine
    Leistung nicht oder nicht vollständig gewährt wird, soweit erforderlich und nicht schon verfahrensrechtlich gewährleistet
    (Wertung `erforderlich`). Bei ausreichenden Mitteln jedenfalls nicht. -/
def rechtsvertretungAnspruch (stichtag : Datum) (gruppe : Gruppe) (bescheidVersagend : Bool) (erforderlich : Wertung)
    (ausreichendeMittel : Bool) : Wertung :=
  if Datum.lt stichtag stand61 then offen
  else und (ofBool (rechtsanspruchMoeglich gruppe && bescheidVersagend && !ausreichendeMittel)) erforderlich

example : rechtsvertretungAnspruch heute .asylwerber true ja false = ja ∧
    rechtsvertretungAnspruch heute .asylwerber true ja true = nein ∧
    rechtsvertretungAnspruch heute .nichtAbschiebbar true ja false = nein ∧
    rechtsvertretungAnspruch heute .asylwerber true offen false = offen ∧
    rechtsvertretungAnspruch ⟨2026, 8, 7⟩ .asylwerber true ja false = offen := by decide

end AustrianLawLean.TirGrvG.Gesetz
