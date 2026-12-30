import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Luftqualitätspläne und Übergang der Verordnungen (§§ 13, 16, 17, 19, 20, 21, 23, 54, 55 Abs 1 bis 3 und 5)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 13 (`NOR40283357`), § 16 (`NOR40283360`), § 17 (`NOR40283361`), § 19 (`NOR40283363`), § 20 (`NOR40283364`), § 21 (`NOR40283365`), § 23 (`NOR40283367`), § 54 (`NOR40283398`), § 55 (`NOR40283399`). In Kraft seit 29. Dezember 2026 (§ 54 Abs 1).

Zitate:
* **§ 13:** „Sofern eine Überschreitung einer in der Anlage 1 bis Anlage 5 festgelegten Luftqualitätsnorm festgestellt wird, hat der Landeshauptmann diese Überschreitung entsprechend der Verordnung gemäß § 6 auszuweisen und festzustellen, ob die Überschreitung eines Immissionsgrenz- oder -zielwerts, einer Verpflichtung zur Reduktion der durchschnittlichen Exposition, von kritischen Werten zum Schutz der Ökosysteme und der Vegetation sowie von Alarmschwellen auf“ 1. „einen Störfall,“ 2. „eine andere in absehbarer Zeit nicht wiederkehrende erhöhte Immission,“ 3. „Emissionsbeiträge aus natürlichen Quellen (§ 14) oder“ 4. „die Aufwirbelung von Partikeln (PM 10) nach der Ausbringung von Streusand oder Streusalz auf Straßen im Winterdienst (§ 14)“ „zurückzuführen ist.“
* **§ 16 Abs 1:** „Liegen die Luftschadstoffwerte ab dem 1. Jänner 2026 bis zum 31. Dezember 2029 über den Immissionsgrenz- oder -zielwerten gemäß Anlage 1 Punkt 1.2 oder Anlage 2 Punkt 2, hat der Landeshauptmann, ausgenommen in den Fällen des § 20 Abs. 5 und 6, so bald wie möglich, spätestens jedoch zwei Jahre nach Ablauf des Kalenderjahres, in dem die Überschreitung festgestellt wurde, einen Luftqualitätsplan zu erstellen.“ **Abs 3:** „Von der Erstellung eines Luftqualitätsplans gemäß Abs. 1 kann abgesehen werden, wenn das Basisszenario nach den erforderlichen Informationen gemäß Anhang VIII Abschnitt A Z 5 der Richtlinie (EU) 2024/2881 zeigt, dass der Immissionsgrenz- oder -zielwert mit den bereits geltenden Maßnahmen erreicht wird, auch wenn die Überschreitung auf vorübergehende Tätigkeiten zurückzuführen ist, die die Luftschadstoffwerte in einem einzigen Jahr beeinflussen.“
* **§ 17 Abs 1:** „Überschreiten die Luftschadstoffwerte ab dem 1. Jänner 2030 eine Luftqualitätsnorm gemäß Anlage 1 Punkt 1.2, Anlage 2 Punkt 2 oder Anlage 3 Punkt 2, hat der Landeshauptmann, ausgenommen in den Fällen des § 20 Abs. 5 und 6, so bald wie möglich, spätestens jedoch zwei Jahre nach Ablauf des Kalenderjahres, in dem die Überschreitung der Luftqualitätsnorm festgestellt wurde, einen Luftqualitätsplan zu erstellen.“ **Abs 2:** „Im Luftqualitätsplan gemäß Abs. 1 sind geeignete Maßnahmen (§ 18 Abs. 3) festzulegen, mit denen die jeweilige Luftqualitätsnorm erreicht und der Zeitraum der Überschreitung so kurz wie möglich, bei Immissionsgrenzwerten jedoch nicht länger als vier Jahre nach dem Ablauf des Kalenderjahres, in dem die erste Überschreitung festgestellt wurde, gehalten werden kann.“
* **§ 19 Satz 1:** „Werden im dritten Kalenderjahr nach Ablauf der Frist für die Erstellung von Luftqualitätsplänen gemäß § 16 oder § 17 weiterhin Luftqualitätsnormen überschritten, hat der Landeshauptmann den Luftqualitätsplan und die darin enthaltenen Maßnahmen, einschließlich ihrer Auswirkungen auf die prognostizierten Emissionen und Konzentrationen, bis spätestens fünf Jahre nach Ablauf der Frist für die Erstellung des Luftqualitätsplans zu aktualisieren.“
* **§ 20 Abs 5:** „Die Verpflichtung zu Erstellung eines Luftqualitätsplans entfällt, wenn die Überschreitung einer Luftqualitätsnorm auf einen der in § 13 Z 1 bis 4 genannten Gründe zurückzuführen ist.“ **Abs 6 Satz 1:** „Von der Erstellung eines Luftqualitätsplans für Ozon kann abgesehen werden, wenn in Anbetracht der geografischen und meteorologischen Bedingungen kein erhebliches Potenzial zur Verringerung der Ozonkonzentrationen besteht und die Maßnahmen unverhältnismäßige Kosten verursachen würden.“
* **§ 21 Abs 1:** „Ein Entwurf des – gegebenenfalls aktualisierten – Luftqualitätsplans sowie die seiner Erstellung zugrundeliegenden Studien und wesentlichen Grundlagen sind spätestens sechs Monate vor Ablauf der Frist für die Erstellung oder Aktualisierung des Luftqualitätsplans auf der Internetseite der zuständigen Behörde zu veröffentlichen.“ **Abs 3 Satz 1:** „Jede Person kann zum Entwurf binnen sechs Wochen Stellung nehmen.“
* **§ 54 Abs 2:** „Mit Inkrafttreten dieses Bundesgesetzes treten nachstehende Rechtsvorschriften außer Kraft:“ Z 1: Art. I und VII des IG-L, „in der Fassung BGBl. I Nr. 73/2018, unbeschadet § 55 Abs. 4“; Z 2: das Ozongesetz, BGBl. Nr. 210/1992, „in der Fassung BGBl. I Nr. 34/2003.“ **Abs 3:** „Mit Inkrafttreten dieses Bundesgesetzes treten nachstehende Verordnungen außer Kraft:“ die Emissionskatasterverordnung (BGBl. II Nr. 214/2002), die Verordnung über Grenz- und Zielwerte zum Schutz der Ökosysteme und der Vegetation (BGBl. II Nr. 298/2001), die Aktionsplanverordnung (BGBl. II Nr. 207/2002) und die IG-L – Winterstreuverordnung (BGBl. II Nr. 131/2012).
* **§ 55 Abs 1 Satz 1:** „Die auf Grund des IG-L vor Inkrafttreten dieses Bundesgesetzes erlassenen Verordnungen des Bundesministers für Land- und Forstwirtschaft, Klima- und Umweltschutz, Regionen und Wasserwirtschaft bleiben bis zur Neuregelung der entsprechenden Sachgebiete durch Verordnungen auf Grund dieses Bundesgesetzes in Geltung.“
* **§ 55 Abs 2:** „Bei im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bestehender Überschreitung eines Immissionsgrenzwerts gemäß Anlage 1 Punkt 1.2, der bis zum 1. Jänner 2030 zu erreichen ist, dürfen die auf Grund des IG-L vor Inkrafttreten dieses Bundesgesetzes durch den Landeshauptmann erlassenen Verordnungen erst aufgehoben werden, wenn die Einhaltung der Immissionsgrenzwerte gemäß Anlage 1 Punkt 1.2 dauerhaft gewährleistet ist oder eine Neuregelung der entsprechenden Regelungsinhalte durch Verordnungen auf Grund dieses Bundesgesetzes erfolgt ist.“
* **§ 55 Abs 3 Satz 1:** „Ein gemäß § 9a IG-L in der Fassung BGBl. I Nr. 73/2018 erstelltes Programm bleibt bei im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bestehender Überschreitung eines Immissionsgrenzwerts gemäß Anlage 1 Punkt 1.2, der bis zum 1. Jänner 2030 zu erreichen ist, in Geltung und ist, ausgenommen in Fällen des § 16 Abs. 3, bis spätestens 31. Dezember 2028 in einen Luftqualitätsplan gemäß § 16 dieses Bundesgesetzes zu überführen.“
* **§ 55 Abs 5:** „§ 23 Abs. 5 zweiter Satz tritt mit Ablauf des Tages in Kraft, an dem gemäß § 82 Abs. 27 Z 2 Allgemeines Verwaltungsverfahrensgesetz 1991 (AVG), BGBl. Nr. 51/1991 (WV), die Verfügbarkeit der Verlautbarung im Rechtsinformationssystem des Bundes (RIS) gemäß § 41 Abs. 1 Z 1, § 44a Abs. 3 erster Satz, § 44c Abs. 1, § 44d Abs. 1 und § 44f Abs. 1 zweiter Satz AVG in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2025 vom Bundeskanzler im BGBl. I kundgemacht wird.“ „Bis zur Kundmachung der Verfügbarkeit der Verlautbarung im Rechtsinformationssystem des Bundes (RIS) ist die Veröffentlichung von Umweltbericht und Entwurf des Luftqualitätsplans in zwei weit verbreiteten Tageszeitungen bekannt zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zu diesen Bestimmungen ist keine Entscheidung zum neuen Gesetz ausgewertet. Zum alten IG-L sagte der VwGH zur Maßnahmenverordnung aufgrund eines Programms (Ro 2014/07/0096, Rechtssatz `J02`), siehe `IGL.Verfahren`; der Wortlaut von § 25 ist geändert, der Satz ist hier nicht übertragen.

## Spannungen

**Offene Wortlautfragen:**
* § 16 und § 17 knüpfen die Planpflicht an die Tabelle 1.2 der Anlage 1, an Anlage 2 Punkt 2 (und ab 2030 an Anlage 3 Punkt 2). Eine Überschreitung allein der Tabelle 1.1 löst nach dem Wortlaut keine Planpflicht aus, auch nicht beim Schwefeldioxid-Tagesmittel, wo Tabelle 1.1 strenger sein kann.
* § 55 Abs 2 regelt nur, wann Verordnungen des Landeshauptmanns aufgehoben werden dürfen, und nur bei Überschreitung bei Inkrafttreten. Ob sie ohne solche Überschreitung weitergelten, sagt das Gesetz nicht.

## Befunde

* **Eine Überschreitung im Jahr 2027 verlangt einen Plan bis Ende 2029, wenn sie 2027 festgestellt wird (`igl27_plan_fristen`).**
* **Ursachen nach § 13 Z 1 bis 4 lassen die Planpflicht entfallen (`igl27_ursache_entfaellt`)**, das Basisszenario erlaubt nur, davon abzusehen.
* **Die Aktionsplanverordnung, die Winterstreuverordnung und zwei weitere alte Verordnungen sind seit 29. Dezember 2026 außer Kraft, obwohl § 55 Abs 1 Verordnungen des Bundesministers weiterlaufen lässt (`igl27_aufgehobene_verordnungen`).**

**Annahmen:** (1) Wann die Überschreitung festgestellt wurde, und im Jahr welche Werte sie betrifft, ist Eingabe; ‚zwei Jahre nach Ablauf des Kalenderjahres‘ ist der 31. Dezember des übernächsten Jahres. (2) ‚Spätestens sechs Monate vor Ablauf‘ einer am 31. Dezember endenden Frist: Lesart 30. Juni. (3) Die Sechs-Wochen-Stellungnahmefrist des § 21 Abs 3 beginnt mit der Veröffentlichung (Eingabe); ob sie nach § 33 AVG oder nach Art 5 EuFrÜb verschoben wird, bleibt offen (`Grundlagen.Fristende.endeAvgOderArt5`). (4) § 55 Abs 5: ‚Mit Ablauf des Tages‘: Am Tag der Kundmachung gilt noch die Zeitungsbekanntmachung.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 122 gültige Mutanten, alle getötet; kein Satz ohne Mutanten, keine Definition ohne Killer.

## Nicht modelliert

* Der Inhalt der Pläne (§ 16 Abs 2 und 4, § 17 Abs 3, § 18, § 19 Satz 2), die Zuständigkeit des Bundesministers und die Abstimmung der Länder (§ 20 Abs 1 bis 4, 7), das Verfahren der Konsultation (§ 21 Abs 2, 3 Satz 2 und 3, Abs 5), die Strategische Umweltprüfung (§§ 23, 24, Anlage 8) außer der Verlautbarung nach § 55 Abs 5, die Vollziehungs- und Verweisungsbestimmungen (§§ 41, 50 bis 53), § 49.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 16, 17, 19, 20 Abs 5 und 6, 21, 54, 55 Abs 1 bis 3 und 5 IG-L 2027 | `igl27_plan_fristen`, `igl27_ursache_entfaellt`, `igl27_aufgehobene_verordnungen`, `igl27_lh_verordnung`

namespace AustrianLawLean.IGL2027.Plaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)

/-- Die Ursachen des § 13; `sonstige`: keine davon.

@key p13/t1/satz1
@key p13/z1
@key p13/z2
@key p13/z3
@key p13/z4
@key p13/s1 -/
inductive Ursache where
  | stoerfall
  | einmaligErhoeht
  | natuerlich
  | winterdienst
  | sonstige
  deriving DecidableEq, Repr

/-- Welche Norm überschritten ist. -/
inductive Norm where
  /-- Immissionsgrenzwert nur der Tabelle 1.1. -/
  | nurTabelle11
  /-- Immissionsgrenzwert der Tabelle 1.2 (Anlage 1 Punkt 1.2). -/
  | tabelle12
  /-- Zielwert für Ozon (Anlage 2 Punkt 2). -/
  | ozonZielwert
  /-- Verpflichtung zur Verringerung der Exposition (Anlage 3 Punkt 2). -/
  | exposition
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Planpflicht. -/
inductive Planfolge where
  /-- §§ 16 und 17 erfassen diese Überschreitung nicht. -/
  | nichtGeregelt
  /-- Die Pflicht entfällt (§ 20 Abs 5). -/
  | entfaellt
  /-- Von der Erstellung kann abgesehen werden; sonst bis zu diesem Tag. -/
  | kannAbsehen (sonstBis : Datum)
  /-- Plan spätestens bis zu diesem Tag (einschließlich). -/
  | pflicht (bis_ : Datum)
  /-- Ob abgesehen werden darf, ist offen; sonst bis zu diesem Tag. -/
  | offen (sonstBis : Datum)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 (Werte 2026 bis 2029) und § 17 Abs 1 (ab 2030): Planpflicht bis zum 31. Dezember des übernächsten Jahres nach der Feststellung. `basisszenarioErreicht` (§ 16 Abs 3, nur bei § 16), `ozonKeinPotenzial` und `ozonUnverhaeltnismaessig` (§ 20 Abs 6, nur beim Ozonzielwert). `none`: Die Feststellung liegt vor dem Jahr der Werte.

@key p16/abs1
@key p16/abs3
@key p17/abs1
@key p20/abs5
@key p20/abs6/satz1 -/
def planPflicht (norm : Norm) (wertJahr feststellJahr : Nat) (ursache : Ursache)
    (basisszenarioErreicht ozonKeinPotenzial ozonUnverhaeltnismaessig : Wertung) : Option Planfolge :=
  if feststellJahr < wertJahr then none
  else if wertJahr < 2026 ∨ norm = .nurTabelle11 ∨ (norm = .exposition ∧ wertJahr < 2030) then some .nichtGeregelt
  else if ursache ≠ .sonstige then some .entfaellt
  else
    let bis_ : Datum := ⟨feststellJahr + 2, 12, 31⟩
    let ozon := if norm = .ozonZielwert then ozonKeinPotenzial.und ozonUnverhaeltnismaessig else .nein
    let basis := if wertJahr < 2030 then basisszenarioErreicht else .nein
    some (match ozon.oder basis with
      | .ja => .kannAbsehen bis_
      | .nein => .pflicht bis_
      | .offen => .offen bis_)

/-- § 19 Satz 1: Wird im dritten Kalenderjahr nach Ablauf der Frist weiterhin überschritten, ist bis fünf Jahre nach Fristablauf zu aktualisieren. `planFristJahr` ist das Jahr, mit dessen 31. Dezember die Erstellungsfrist ablief.

@key p19/t1/satz1 -/
def aktualisierungBis (planFristJahr : Nat) (weiterUeberschrittenImDrittenJahr : Bool) : Option Datum :=
  if weiterUeberschrittenImDrittenJahr then some ⟨planFristJahr + 5, 12, 31⟩ else none

/-- § 17 Abs 2: Bei Immissionsgrenzwerten darf die Überschreitung nicht länger als vier Jahre nach dem Ablauf des Jahres der ersten Feststellung dauern.

@key p17/abs2 -/
def ueberschreitungSpaetestensBis (erstesFeststellJahr : Nat) : Datum := ⟨erstesFeststellJahr + 4, 12, 31⟩

/-- § 21 Abs 1: Entwurf spätestens sechs Monate vor Ablauf einer am 31. Dezember endenden Frist (Lesart: 30. Juni).

@key p21/abs1 -/
def entwurfBis (fristJahr : Nat) : Datum := ⟨fristJahr, 6, 30⟩

/-- § 21 Abs 3 und 4: Ende der sechs Wochen für Stellungnahmen; bei einer nicht wesentlichen Aktualisierung gibt es das Verfahren nicht.

@key p21/abs3/satz1
@key p21/abs4 -/
def stellungnahmeEnde (veroeffentlicht : Datum) (nichtWesentlicheAktualisierung : Bool) : Option Ende :=
  if nichtWesentlicheAktualisierung then none
  else some (endeAvgOderArt5 (Datum.plusTage veroeffentlicht 42))

/-- Die Verordnungen, die vor dem 29. Dezember 2026 auf Grund des IG-L vom Bundesminister erlassen wurden. -/
inductive BmVerordnung where
  | emissionskataster
  | oekosystemGrenzwerte
  | aktionsplan
  | winterstreu
  | sonstige
  deriving DecidableEq, Repr

/-- § 54 Abs 3: die ausdrücklich aufgehobenen.

@key p54/abs3/satz1
@key p54/abs3/z1
@key p54/abs3/z2
@key p54/abs3/z3
@key p54/abs3/z4 -/
def ausdruecklichAufgehoben : BmVerordnung → Bool
  | .sonstige => false
  | _ => true

/-- § 54 Abs 3 und § 55 Abs 1 Satz 1: Gilt die alte Verordnung des Bundesministers am Tag `tag` noch? Vor dem 29. Dezember 2026 ist das hier nicht geprüft (`none`); die ausdrücklich genannten nicht mehr, die übrigen bis zur Neuregelung.

@key p54/abs1
@key p55/abs1/satz1 -/
def bmVerordnungGilt (tag : Datum) (v : BmVerordnung) (neuGeregelt : Bool) : Option Bool :=
  if Datum.lt tag ⟨2026, 12, 29⟩ then none
  else some (!ausdruecklichAufgehoben v && !neuGeregelt)

/-- § 55 Abs 2: Darf eine Verordnung des Landeshauptmanns aufgehoben werden? Bei Überschreitung eines Grenzwerts der Tabelle 1.2 bei Inkrafttreten nur nach dauerhafter Einhaltung oder Neuregelung. Ohne Überschreitung regelt § 55 Abs 2 nichts.

@key p55/abs2 -/
def lhAufhebungZulaessig (ueberschreitungBeiInkrafttreten dauerhaftGewaehrleistet neuGeregelt : Bool) : Wertung :=
  if ueberschreitungBeiInkrafttreten then (if dauerhaftGewaehrleistet || neuGeregelt then .ja else .nein)
  else .offen

/-- Gilt eine vor dem 29. Dezember 2026 erlassene Verordnung des Landeshauptmanns noch? Bei Überschreitung bei Inkrafttreten setzt § 55 Abs 2 ihre Fortgeltung voraus, solange sie nicht aufgehoben ist; sonst offen. -/
def lhVerordnungGilt (ueberschreitungBeiInkrafttreten aufgehoben : Bool) : Wertung :=
  if aufgehoben then .nein else if ueberschreitungBeiInkrafttreten then .ja else .offen

/-- Folge für ein Programm nach § 9a IG-L alt. -/
inductive Programmfolge where
  /-- Es bleibt in Geltung und ist bis zu diesem Tag in einen Luftqualitätsplan nach § 16 zu überführen. -/
  | giltUeberfuehrenBis (bis_ : Datum)
  /-- Es bleibt in Geltung; in den Fällen des § 16 Abs 3 entfällt die Überführung. -/
  | giltOhneUeberfuehrung
  /-- Ob die Überführung entfällt, ist offen. -/
  | giltUeberfuehrungOffen
  /-- § 55 Abs 3 lässt es ohne Überschreitung nicht weiterlaufen; der Text sagt sonst nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wer den Luftqualitätsplan erstellt. -/
inductive Planersteller where
  | bundesminister
  | landeshauptmann
  | landeshauptleuteGemeinsam
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 2: Weist die Verordnung nach § 6 nur ein Untersuchungsgebiet aus, der Bundesminister; umfasst ein Gebiet mehrere Länder, die Landeshauptleute gemeinsam; sonst der Landeshauptmann.

@key p20/abs1
@key p20/abs2 -/
def planZustaendig (nurEinGebiet mehrereLaender : Bool) : Planersteller :=
  if nurEinGebiet then .bundesminister
  else if mehrereLaender then .landeshauptleuteGemeinsam else .landeshauptmann

/-- § 20 Abs 6 Satz 4: Das Potenzial zur Verringerung der Ozonkonzentrationen ist spätestens fünf Jahre nach der letzten Prüfung neu zu prüfen.

@key p20/abs6/satz4 -/
def ozonPotenzialPruefungBis (letztePruefung : Datum) : Datum := Datum.plusJahre letztePruefung 5

/-- § 54 Abs 2: Sind das IG-L (Art I und VII) und das Ozongesetz am Tag `tag` außer Kraft? Für das alte IG-L gilt § 55 Abs 4 weiter.

@key p54/abs2 -/
def altesGesetzAusserKraft (tag : Datum) : Bool := !Datum.lt tag ⟨2026, 12, 29⟩

/-- Ergebnis zur Umweltprüfung. -/
inductive Umweltpruefung where
  /-- Eine Umweltprüfung mit Umweltbericht ist durchzuführen. -/
  | erforderlich
  | nichtErforderlich
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 bis 4: `natura2000`, `uvpRahmen` und `sonstigerRahmenErheblich` sind Z 1 bis 3; `nurRahmenOderUnwesentlich` löst die Vorprüfung nach Abs 2 aus, deren Ergebnis `screeningErheblich` ist. Sagt Abs 1 ja und die Vorprüfung nein, sagt der Text nicht, was vorgeht: offen.

@key p23/abs1
@key p23/abs2/satz1
@key p23/abs4/satz1 -/
def umweltpruefung (natura2000 uvpRahmen sonstigerRahmenErheblich : Wertung) (nurRahmenOderUnwesentlich : Bool)
    (screeningErheblich : Wertung) : Umweltpruefung :=
  let abs1 := (natura2000.oder uvpRahmen).oder sonstigerRahmenErheblich
  let ergebnis : Wertung :=
    if !nurRahmenOderUnwesentlich then abs1
    else match screeningErheblich with
      | .ja => .ja
      | .nein => (match abs1 with | .nein => .nein | _ => .offen)
      | .offen => .offen
  match ergebnis with
  | .ja => .erforderlich
  | .nein => .nichtErforderlich
  | .offen => .offen

/-- § 23 Abs 5 Satz 3: Ende der sechs Wochen ab der Bekanntmachung für Stellungnahmen zum Umweltbericht.

@key p23/abs5/satz3 -/
def umweltberichtStellungnahmeEnde (bekanntgemacht : Datum) : Ende := endeAvgOderArt5 (Datum.plusTage bekanntgemacht 42)

/-- § 55 Abs 3 Satz 1.

@key p55/abs3/satz1 -/
def programm9a (ueberschreitungBeiInkrafttreten : Bool) (fallDes16Abs3 : Wertung) : Programmfolge :=
  if ueberschreitungBeiInkrafttreten then
    match fallDes16Abs3 with
    | .ja => .giltOhneUeberfuehrung
    | .nein => .giltUeberfuehrenBis ⟨2028, 12, 31⟩
    | .offen => .giltUeberfuehrungOffen
  else .nichtGeregelt

/-- Wie Umweltbericht und Planentwurf bekannt zu machen sind. -/
inductive Verlautbarungsweg where
  | zweiTageszeitungen
  | risVerlautbarung
  deriving DecidableEq, Repr

/-- § 55 Abs 5: `kundgemacht` ist der Tag, an dem die Verfügbarkeit der RIS-Verlautbarung im BGBl. I kundgemacht wird (`none`: noch nicht). Danach gilt § 23 Abs 5 Satz 2, bis dahin die Zeitungsbekanntmachung.

@key p55/abs5/satz1
@key p55/abs5/satz2
@key p23/abs5/satz2 -/
def verlautbarung (tag : Datum) (kundgemacht : Option Datum) : Verlautbarungsweg :=
  match kundgemacht with
  | some k => if Datum.lt k tag then .risVerlautbarung else .zweiTageszeitungen
  | none => .zweiTageszeitungen

/-! ## Sätze -/

/-- Werte 2027, Feststellung 2027: Plan bis 31. Dezember 2029; Werte 2031, Feststellung 2032: bis 31. Dezember 2034 (§ 17). -/
theorem igl27_plan_fristen :
    planPflicht .tabelle12 2027 2027 .sonstige .nein .nein .nein = some (.pflicht ⟨2029, 12, 31⟩) ∧
    planPflicht .tabelle12 2029 2030 .sonstige .nein .nein .nein = some (.pflicht ⟨2032, 12, 31⟩) ∧
    planPflicht .tabelle12 2031 2032 .sonstige .nein .nein .nein = some (.pflicht ⟨2034, 12, 31⟩) ∧
    planPflicht .tabelle12 2028 2027 .sonstige .nein .nein .nein = none ∧
    planPflicht .tabelle12 2025 2026 .sonstige .nein .nein .nein = some .nichtGeregelt ∧
    planPflicht .tabelle12 2026 2027 .sonstige .nein .nein .nein = some (.pflicht ⟨2029, 12, 31⟩) := by decide

/-- Nur die Tabelle 1.1 verletzt oder die Exposition vor 2030: nicht geregelt; Exposition ab 2030: Plan. -/
theorem igl27_norm_erfasst :
    planPflicht .nurTabelle11 2027 2027 .sonstige .nein .nein .nein = some .nichtGeregelt ∧
    planPflicht .exposition 2029 2029 .sonstige .nein .nein .nein = some .nichtGeregelt ∧
    planPflicht .exposition 2030 2030 .sonstige .nein .nein .nein = some (.pflicht ⟨2032, 12, 31⟩) := by decide

/-- § 20 Abs 5 lässt die Pflicht bei jeder der vier Ursachen entfallen. -/
theorem igl27_ursache_entfaellt :
    planPflicht .tabelle12 2027 2027 .stoerfall .nein .nein .nein = some .entfaellt ∧
    planPflicht .tabelle12 2027 2027 .einmaligErhoeht .nein .nein .nein = some .entfaellt ∧
    planPflicht .tabelle12 2027 2027 .natuerlich .nein .nein .nein = some .entfaellt ∧
    planPflicht .ozonZielwert 2031 2031 .winterdienst .nein .nein .nein = some .entfaellt := by decide

/-- Absehen: beim Basisszenario nur nach § 16 (Werte bis 2029), beim Ozon nur mit beiden Voraussetzungen; offen bleibt offen. -/
theorem igl27_absehen :
    planPflicht .tabelle12 2029 2029 .sonstige .ja .nein .nein = some (.kannAbsehen ⟨2031, 12, 31⟩) ∧
    planPflicht .tabelle12 2030 2030 .sonstige .ja .nein .nein = some (.pflicht ⟨2032, 12, 31⟩) ∧
    planPflicht .tabelle12 2029 2029 .sonstige .offen .nein .nein = some (.offen ⟨2031, 12, 31⟩) ∧
    planPflicht .ozonZielwert 2030 2030 .sonstige .nein .ja .ja = some (.kannAbsehen ⟨2032, 12, 31⟩) ∧
    planPflicht .ozonZielwert 2030 2030 .sonstige .nein .ja .nein = some (.pflicht ⟨2032, 12, 31⟩) ∧
    planPflicht .ozonZielwert 2030 2030 .sonstige .nein .ja .offen = some (.offen ⟨2032, 12, 31⟩) ∧
    planPflicht .tabelle12 2030 2030 .sonstige .nein .ja .ja = some (.pflicht ⟨2032, 12, 31⟩) := by decide

/-- Fristen um die Aktualisierung: Plan bis 31. Dezember 2029 fällig, 2032 weiter überschritten, Aktualisierung bis 31. Dezember 2034. -/
theorem igl27_aktualisierung :
    aktualisierungBis 2029 true = some ⟨2034, 12, 31⟩ ∧ aktualisierungBis 2029 false = none ∧
    ueberschreitungSpaetestensBis 2027 = ⟨2031, 12, 31⟩ ∧ entwurfBis 2029 = ⟨2029, 6, 30⟩ := by decide

/-- Stellungnahme: Veröffentlichung am 1. März 2029, sechs Wochen enden am 12. April 2029; bei nicht wesentlicher Aktualisierung entfällt die Beteiligung. -/
theorem igl27_stellungnahme :
    stellungnahmeEnde ⟨2029, 3, 1⟩ false = some (.am (Datum.toTag ⟨2029, 4, 12⟩)) ∧ stellungnahmeEnde ⟨2029, 3, 1⟩ true = none := by decide +kernel

/-- Die vier ausdrücklich genannten Verordnungen sind aufgehoben, andere Verordnungen des Bundesministers gelten bis zur Neuregelung weiter; vor dem 29. Dezember 2026 antwortet die Funktion nicht. -/
theorem igl27_aufgehobene_verordnungen :
    bmVerordnungGilt ⟨2026, 12, 29⟩ .aktionsplan false = some false ∧
    bmVerordnungGilt ⟨2027, 1, 1⟩ .winterstreu false = some false ∧
    bmVerordnungGilt ⟨2027, 1, 1⟩ .emissionskataster false = some false ∧
    bmVerordnungGilt ⟨2027, 1, 1⟩ .oekosystemGrenzwerte false = some false ∧
    bmVerordnungGilt ⟨2026, 12, 29⟩ .sonstige false = some true ∧
    bmVerordnungGilt ⟨2027, 1, 1⟩ .sonstige true = some false ∧
    bmVerordnungGilt ⟨2026, 12, 28⟩ .sonstige false = none := by decide

/-- Verordnungen des Landeshauptmanns: bei Überschreitung gelten sie fort und dürfen nur unter den beiden Voraussetzungen aufgehoben werden; sonst ist beides offen. -/
theorem igl27_lh_verordnung :
    lhVerordnungGilt true false = .ja ∧ lhVerordnungGilt false false = .offen ∧ lhVerordnungGilt true true = .nein ∧
    lhAufhebungZulaessig true false false = .nein ∧ lhAufhebungZulaessig true true false = .ja ∧
    lhAufhebungZulaessig true false true = .ja ∧ lhAufhebungZulaessig false false false = .offen := by decide

/-- Programme nach § 9a. -/
theorem igl27_programm :
    programm9a true .nein = .giltUeberfuehrenBis ⟨2028, 12, 31⟩ ∧ programm9a true .ja = .giltOhneUeberfuehrung ∧
    programm9a true .offen = .giltUeberfuehrungOffen ∧ programm9a false .nein = .nichtGeregelt := by decide

/-- Bekanntmachung: Ohne Kundmachung zwei Tageszeitungen; am Tag der Kundmachung noch, am Tag danach RIS. -/
theorem igl27_verlautbarung :
    verlautbarung ⟨2027, 5, 3⟩ none = .zweiTageszeitungen ∧
    verlautbarung ⟨2027, 5, 3⟩ (some ⟨2027, 5, 3⟩) = .zweiTageszeitungen ∧
    verlautbarung ⟨2027, 5, 4⟩ (some ⟨2027, 5, 3⟩) = .risVerlautbarung := by decide

/-- Zuständigkeit: ein Gebiet ist Sache des Bundesministers, mehrere Länder gemeinsam. Die Ozon-Prüfung nach fünf Jahren; altes Recht bis 28. Dezember 2026. -/
theorem igl27_plan_zustaendig :
    planZustaendig true true = .bundesminister ∧ planZustaendig false true = .landeshauptleuteGemeinsam ∧
    planZustaendig false false = .landeshauptmann ∧ ozonPotenzialPruefungBis ⟨2027, 4, 1⟩ = ⟨2032, 4, 1⟩ ∧
    altesGesetzAusserKraft ⟨2026, 12, 28⟩ = false ∧ altesGesetzAusserKraft ⟨2026, 12, 29⟩ = true := by decide +kernel

/-- Umweltprüfung: ein Grund nach Abs 1 genügt; bei der Vorprüfung entscheidet deren Ergebnis, der Widerspruch bleibt offen. -/
theorem igl27_umweltpruefung :
    umweltpruefung .ja .nein .nein false .nein = .erforderlich ∧ umweltpruefung .nein .ja .nein false .nein = .erforderlich ∧
    umweltpruefung .nein .nein .ja false .nein = .erforderlich ∧ umweltpruefung .nein .nein .nein false .ja = .nichtErforderlich ∧
    umweltpruefung .offen .nein .nein false .nein = .offen ∧ umweltpruefung .nein .nein .nein true .ja = .erforderlich ∧
    umweltpruefung .nein .nein .nein true .nein = .nichtErforderlich ∧ umweltpruefung .ja .nein .nein true .nein = .offen ∧
    umweltpruefung .nein .nein .nein true .offen = .offen ∧
    umweltberichtStellungnahmeEnde ⟨2029, 3, 1⟩ = .am (Datum.toTag ⟨2029, 4, 12⟩) := by decide +kernel

/-! ## Stellen ohne Rechenregel

@nicht-modelliert p16/abs2: Inhalt des Plans (Maßnahmen)
@nicht-modelliert p16/abs4: Begründung und Berichtspflicht nach dem Absehen
@nicht-modelliert p17/abs3: Pflicht, die Eignung bestehender Maßnahmen sicherzustellen und gegebenenfalls zu ergänzen; Eignung ist Wertung
@nicht-modelliert p19/t1/satz2: Inhalt des aktualisierten Plans
@nicht-modelliert p20/abs3: ‚kann‘: integrierter Plan
@nicht-modelliert p20/abs4: Abstimmung zwischen den Ländern
@nicht-modelliert p20/abs6/satz2-3: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p20/abs7: Pflicht zum Inhalt des nationalen Luftreinhalteprogramms nach dem EG-L 2018
@nicht-modelliert p21/abs2: Veröffentlichung von Verordnungsentwürfen
@nicht-modelliert p21/abs3/satz2-3: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p21/abs5: Veröffentlichung des Plans; die Frist dafür ist die der §§ 16, 17 und 19
@nicht-modelliert p23/abs2/satz2: Gelegenheit zur Stellungnahme für die Umweltstellen ohne Frist
@nicht-modelliert p23/abs3: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p23/abs4/satz2-4: Inhalt des Umweltberichts
@nicht-modelliert p23/abs5/satz1: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p23/abs5/satz4-5: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p23/abs6: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p23/abs7: Überwachung der Umweltauswirkungen
@nicht-modelliert p55/abs1/satz2: Fortgeltung bei einer künftigen Novelle; ändert heute kein Ergebnis
-/

end AustrianLawLean.IGL2027.Plaene
