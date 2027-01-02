import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rücknahme und Erlöschen der Konzession, Auflösung eines Kreditinstituts (§§ 6, 7, 7a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 6 (`NOR40281344`), § 7 (`NOR40078749`), § 7a (`NOR40234561`).

Zitate:
* **§ 6 Abs 1:** „Die FMA kann die Konzession zurücknehmen, wenn: […]“.
* **§ 6 Abs 2:** „Die FMA hat die Konzession zurückzunehmen, wenn […]“.
* **§ 6 Abs 4:** „Ein Bescheid, mit dem die Konzession zurückgenommen wird, wirkt wie ein Auflösungsbeschluß des
  Kreditinstitutes, wenn nicht binnen drei Monaten nach Rechtskraft des Bescheides die Geschäfte nach § 1 Abs. 1 als
  Unternehmensgegenstand aufgegeben werden und die Firma nicht entsprechend dem § 94 geändert wird.“
* **§ 7 Abs 3:** „Die Zurücklegung einer Konzession (Abs. 1 Z 3) ist nur schriftlich zulässig und nur dann, wenn zuvor
  sämtliche Bankgeschäfte abgewickelt worden sind.“
* **§ 7a Abs 5:** „Jeder Gläubiger, der seinen Wohnsitz, gewöhnlichen Aufenthalt oder Sitz in einem anderen Mitgliedstaat als
  Österreich hat, kann seine Forderung in der Amtssprache dieses Staates anmelden und erläutern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 6 in dieser Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026: Abs 2 Z 3, 6, 7).

## Spannungen

### Aufhebungsbeschluss statt Auflösungsbeschluss

**Art:** Wortlaut

**Wortlaut:** § 7a Abs 1 lässt die FMA „innerhalb einer Frist von drei Jahren ab Eintragung des Aufhebungsbeschlusses im
Firmenbuch“ klagen; der Absatz handelt sonst vom Auflösungsbeschluss. So steht es schon
in der vorigen Fassung im RIS (`NOR40041816`); BGBl. I Nr. 98/2021 hat nur die Überschrift eingefügt. Die erste Kundmachung wurde nicht geprüft.

**Rechtsprechung:** Keine gefunden.

**Modell:** Liest den Auflösungsbeschluss (`fmaKlageMoeglich`).

## Rechtsprechung

OGH RS0133441 (6Ob119/20y) zu § 6 Abs 4: »Auf gesellschaftsrechtlicher Ebene sieht § 6 Abs 4 BWG eine bedingte Rechtsfolge vor:
Der Entzug der Konzession führt nicht automatisch zur Auflösung.« Die Auflösung verlange das Gesetz dann nicht, »wenn die
Vorgaben des § 6 Abs 4 BWG, also die Änderung des Unternehmensgegenstands und der Firma, eingehalten werden« (übernommen).

Abgefragt: Justiz „BWG §6“ (RS0133441), VwGH „BWG §6“ (2000/17/0237 zur Wirkung des Abs 4; aufschiebende-Wirkung-Beschlüsse
AW 2012/17/0056 und AW 2001/17/0045 nicht übernommen, weil sie nur den vorläufigen Rechtsschutz betreffen), VfGH „BWG §6“
(G 224/2021 zur Amtshaftung nach dem FMABG, nicht übernommen), Justiz zu § 7 und § 7a, VwGH zu § 7a und VfGH zu §§ 7 und 7a ohne Treffer; VwGH zu § 7 ein
Treffer (VwGH 2013/17/0199: Erlöschen nach § 93 Abs 1 bei Ausscheiden aus der Einlagensicherung, nach früherer Fassung; der
geltende § 93 ordnet kein Erlöschen an, nicht übernommen).

**Annahmen:** Die Fristen nach § 6 Abs 1 beginnen mit dem Tag der Erteilung bzw. dem ersten Tag ohne Geschäftsbetrieb; das Gesetz
regelt den Beginn der sechs Monate nicht ausdrücklich. Die drei Wochen nach § 7a Abs 1 werden als 21 Tage vor dem Tag der
Versammlung gezählt, der Versammlungstag nicht mit.

## Nicht modelliert

* @nicht-modelliert p7/abs1/z4: aufgehoben.
* @nicht-modelliert p7/abs1/z5: aufgehoben.
* @nicht-modelliert p6/abs4/satz2: Zustellung an Firmenbuchgericht und Aufsichtsbehörde, Eintragung.
* @nicht-modelliert p7a/abs1/satz4: Bestätigung der FMA als Beilage der Firmenbuchanmeldung; reine Formvorschrift.
* @nicht-modelliert p7a/abs3: Bekanntmachung der Auflösung durch die Abwickler im Amtsblatt und in Zeitungen.
* @nicht-modelliert p7a/abs6/satz1: Jährliche öffentliche Unterrichtung über den Stand der Abwicklung.
* @nicht-modelliert p7a/abs2: Mitteilung der FMA an den Aufnahmemitgliedstaat.
* @nicht-modelliert p8: Mitteilungen der FMA an die EBA; keine Rechtsfolge für Institute oder Kunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 7a BWG: Rücknahme (Ermessen und Pflicht), Wirkung wie Auflösung, Erlöschen, Zurücklegung, Auflösungsbeschluss, Gläubiger im Ausland | `bwg_ruecknahme_ermessen`, `bwg_ruecknahme_pflicht`, `bwg_zuruecklegung`, `bwg_aufloesungsbeschluss`

namespace AustrianLawLean.BWG.Erloeschen

open Grundlagen Grundlagen.Wertung

/-! ## Rücknahme nach Ermessen (§ 6 Abs 1) -/

/-- § 6 Abs 1 Z 1: Liegt der Rücknahmegrund vor, dass nicht begonnen wurde? `aufgenommen` ist der Tag der Aufnahme, falls es
    einen gab; `heute` der Tag der Entscheidung. Eine Aufnahme nach `heute` zählt noch nicht. Liegt die Aufnahme oder der Tag
    vor der Erteilung, ist es `offen`.
    * @key p6/abs1/satz1
    * @key p6/abs1/z1 -/
def nichtAufgenommen (erteilt : Datum) (aufgenommen : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt heute erteilt || aufgenommen.any (fun t => Datum.lt t erteilt) then .offen
  else
    let ende := erteilt.plusMonate 12
    match aufgenommen.filter (fun t => Datum.le t heute) with
    | some t => Wertung.ofBool (Datum.lt ende t)
    | none => Wertung.ofBool (Datum.lt ende heute)

/-- § 6 Abs 1 Z 2: Wurde der Geschäftsbetrieb mehr als sechs Monate lang nicht ausgeübt? `seit` ist der erste Tag ohne Betrieb,
    `heute` der Tag der Entscheidung; ein Tag vor `seit` ergibt `offen`. * @key p6/abs1/z2 -/
def langeRuhend (seit heute : Datum) : Wertung :=
  if Datum.lt heute seit then .offen else Wertung.ofBool (Datum.lt (seit.plusMonate 6) heute)

/-- **Zwölf und sechs Monate:** Am letzten Tag der Frist ist noch keine Rücknahme möglich, danach schon; ein Ereignis vor
    dem Beginn lässt die Frage offen. -/
theorem bwg_ruecknahme_ermessen :
    nichtAufgenommen ⟨2027, 1, 15⟩ none ⟨2028, 1, 15⟩ = .nein ∧ nichtAufgenommen ⟨2027, 1, 15⟩ none ⟨2028, 1, 16⟩ = .ja ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2027, 6, 1⟩) ⟨2029, 1, 1⟩ = .nein ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2028, 2, 1⟩) ⟨2029, 1, 1⟩ = .ja ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2028, 2, 1⟩) ⟨2027, 6, 1⟩ = .nein ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2028, 2, 1⟩) ⟨2028, 2, 1⟩ = .ja ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ none ⟨2027, 1, 14⟩ = .offen ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2027, 1, 14⟩) ⟨2028, 1, 16⟩ = .offen ∧
    langeRuhend ⟨2027, 1, 31⟩ ⟨2027, 7, 31⟩ = .nein ∧ langeRuhend ⟨2027, 1, 31⟩ ⟨2027, 8, 1⟩ = .ja ∧
    langeRuhend ⟨2027, 1, 31⟩ ⟨2027, 1, 30⟩ = .offen ∧ langeRuhend ⟨2027, 1, 31⟩ ⟨2027, 1, 31⟩ = .nein ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ none ⟨2027, 1, 15⟩ = .nein ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2027, 1, 15⟩) ⟨2028, 1, 16⟩ = .nein := by
  decide

/-! ## Rücknahme als Pflicht (§ 6 Abs 2, 3) -/

/-- Die Sachverhalte, die zur Rücknahme verpflichten. -/
structure Lage where
  /-- Z 1: durch unrichtige Angaben, Täuschung oder sonst erschlichen. -/
  erschlichen : Bool
  /-- Z 2: Aufsichtsanforderungen (Teil 3, 4, 6 CRR, §§ 70b, 70d; nicht Art 92a, 92b) oder Gläubigerpflichten nicht erfüllt. -/
  anforderungenVerletzt : Bool
  /-- Z 3: Voraussetzungen des § 70 Abs 4 Z 4 oder Abs 4b Z 3. -/
  paragraph70 : Bool
  /-- Z 4: Konkursverfahren eröffnet. -/
  konkurs : Bool
  /-- Z 5: Auflösung beschlossen. -/
  aufloesungBeschlossen : Bool
  /-- Z 5: sämtliche Bankgeschäfte abgewickelt. -/
  alleAbgewickelt : Bool
  /-- Z 6: Konzession nur zum Handel (§ 1 Abs 1 Z 7, 7a) oder Loroemission (Z 11) genutzt. -/
  nurHandelOderLoroemission : Bool
  /-- Z 6: Durchschnittliche Vermögenswerte fünf aufeinanderfolgende Jahre unter den Schwellen des Art 4 Abs 1 Nr 1 lit b CRR. -/
  fuenfJahreUnterSchwellen : Bool
  /-- Z 7 lit a: Ausfall oder wahrscheinlicher Ausfall festgestellt. -/
  ausfallFestgestellt : Bool
  /-- Z 7 lit b: Nach Auffassung der Abwicklungsbehörde ist die zweite Abwicklungsvoraussetzung (keine Alternative) erfüllt. -/
  keineAlternative : Bool
  /-- Z 7 lit c: Nach Auffassung der Abwicklungsbehörde ist die dritte Voraussetzung (öffentliches Interesse) erfüllt. -/
  oeffentlichesInteresse : Bool
  deriving DecidableEq, Repr

/-- Keine der Voraussetzungen erfüllt. -/
def musterLage : Lage := ⟨false, false, false, false, false, false, false, false, false, false, false⟩

/-- § 6 Abs 2: Muss die FMA zurücknehmen? * @key p6/abs2/satz1
    * @key p6/abs2/z1
    * @key p6/abs2/z2
    * @key p6/abs2/z3
    * @key p6/abs2/z4
    * @key p6/abs2/z5
    * @key p6/abs2/z6/satz1
    * @key p6/abs2/z7/satz1
    * @key p6/abs2/z7/lita
    * @key p6/abs2/z7/litb
    * @key p6/abs2/z7/litc -/
def ruecknahmePflicht (l : Lage) : Bool :=
  l.erschlichen || l.anforderungenVerletzt || l.paragraph70 || l.konkurs || (l.aufloesungBeschlossen && l.alleAbgewickelt) ||
  (l.nurHandelOderLoroemission && l.fuenfJahreUnterSchwellen) ||
  (l.ausfallFestgestellt && l.keineAlternative && !l.oeffentlichesInteresse)

/-- § 6 Abs 2 Z 6 Satz 2: Ist die Konzession in eine WAG-Konzession überzuführen? `wagVoraussetzungen`: § 3 Abs 5 WAG 2018.
    * @key p6/abs2/z6/satz2 -/
def inWagKonzessionUeberzufuehren (l : Lage) (wagVoraussetzungen : Bool) : Bool :=
  l.nurHandelOderLoroemission && l.fuenfJahreUnterSchwellen && wagVoraussetzungen

/-- § 6 Abs 3: Zweigstelle eines ausländischen Instituts, dessen Hauptniederlassung die Konzession entzogen wurde.
    * @key p6/abs3 -/
def zweigstellenRuecknahme (auslaendischeZweigstelle hauptniederlassungEntzogen : Bool) : Bool :=
  auslaendischeZweigstelle && hauptniederlassungEntzogen

/-- **Pflicht zur Rücknahme:** Jeder Grund allein genügt; Auflösung erst nach Abwicklung; der Ausfall nur ohne öffentliches
    Interesse an einer Abwicklung; der Handel nur nach fünf Jahren unter den Schwellen. -/
theorem bwg_ruecknahme_pflicht :
    ruecknahmePflicht musterLage = false ∧ ruecknahmePflicht { musterLage with konkurs := true } = true ∧
    ruecknahmePflicht { musterLage with erschlichen := true } = true ∧
    ruecknahmePflicht { musterLage with anforderungenVerletzt := true } = true ∧
    ruecknahmePflicht { musterLage with paragraph70 := true } = true ∧
    ruecknahmePflicht { musterLage with aufloesungBeschlossen := true } = false ∧
    ruecknahmePflicht { musterLage with aufloesungBeschlossen := true, alleAbgewickelt := true } = true ∧
    ruecknahmePflicht { musterLage with nurHandelOderLoroemission := true } = false ∧
    ruecknahmePflicht { musterLage with nurHandelOderLoroemission := true, fuenfJahreUnterSchwellen := true } = true ∧
    ruecknahmePflicht { musterLage with ausfallFestgestellt := true, keineAlternative := true } = true ∧
    ruecknahmePflicht { musterLage with ausfallFestgestellt := true, keineAlternative := true, oeffentlichesInteresse := true } = false ∧
    ruecknahmePflicht { musterLage with ausfallFestgestellt := true } = false ∧
    inWagKonzessionUeberzufuehren { musterLage with nurHandelOderLoroemission := true, fuenfJahreUnterSchwellen := true } true = true ∧
    inWagKonzessionUeberzufuehren musterLage true = false ∧ zweigstellenRuecknahme true true = true ∧
    zweigstellenRuecknahme true false = false := by
  decide

/-! ## Wirkung wie ein Auflösungsbeschluss (§ 6 Abs 4, 5; § 7 Abs 2) -/

/-- § 6 Abs 4: Wirkt der Bescheid wie ein Auflösungsbeschluss? `gegenstandAufgegeben` und `firmaGeaendert` sind die Tage,
    falls geschehen; beides muss binnen drei Monaten nach Rechtskraft erfolgen. Die Wirkung tritt nicht ein, solange die Frist
    läuft. Ein Schritt vor der Rechtskraft oder ein Tag davor ergibt `offen`. * @key p6/abs4/satz1 -/
def wirktWieAufloesung (rechtskraft : Datum) (gegenstandAufgegeben firmaGeaendert : Option Datum) (heute : Datum) : Wertung :=
  let vorher := fun (t : Option Datum) => t.any (fun x => Datum.lt x rechtskraft)
  if Datum.lt heute rechtskraft || vorher gegenstandAufgegeben || vorher firmaGeaendert then .offen
  else
    let ende := rechtskraft.plusMonate 3
    let fristgerecht := fun (t : Option Datum) => t.any (fun x => Datum.le x ende)
    Wertung.ofBool (Datum.lt ende heute && !(fristgerecht gegenstandAufgegeben && fristgerecht firmaGeaendert))

/-- § 6 Abs 5: Abwickler bestellt das Gericht auf Antrag der FMA, wenn die berufenen Personen keine Gewähr bieten; die FMA
    muss ihn dann stellen. * @key p6/abs5 -/
def abwicklerAntrag (berufeneBietenGewaehr : Bool) : Bool := !berufeneBietenGewaehr

/-- **Auflösung:** Nur wer nicht binnen drei Monaten beides tut, dessen Gesellschaft gilt als aufgelöst; Schritte vor der
    Rechtskraft lassen die Frage offen. -/
theorem bwg_wirkung_wie_aufloesung :
    let r : Datum := ⟨2027, 1, 31⟩
    wirktWieAufloesung r none none ⟨2027, 4, 30⟩ = .nein ∧ wirktWieAufloesung r none none ⟨2027, 5, 1⟩ = .ja ∧
    wirktWieAufloesung r (some ⟨2027, 3, 1⟩) none ⟨2027, 5, 1⟩ = .ja ∧
    wirktWieAufloesung r (some ⟨2027, 3, 1⟩) (some ⟨2027, 4, 30⟩) ⟨2027, 5, 1⟩ = .nein ∧
    wirktWieAufloesung r (some ⟨2027, 3, 1⟩) (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ = .ja ∧
    wirktWieAufloesung r (some ⟨2027, 1, 30⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 5, 1⟩ = .offen ∧
    wirktWieAufloesung r (some ⟨2027, 3, 1⟩) (some ⟨2027, 1, 30⟩) ⟨2027, 5, 1⟩ = .offen ∧
    wirktWieAufloesung r none none ⟨2027, 1, 30⟩ = .offen ∧ wirktWieAufloesung r none none r = .nein ∧
    wirktWieAufloesung r (some r) (some r) ⟨2027, 5, 1⟩ = .nein ∧ abwicklerAntrag false = true ∧ abwicklerAntrag true = false := by
  decide

/-! ## Erlöschen und Zurücklegung (§ 7) -/

/-- Ein Grund für das Erlöschen. -/
inductive Erloeschensgrund where
  /-- Z 1: Zeitablauf. -/
  | zeitablauf
  /-- Z 2: Eintritt einer auflösenden Bedingung. -/
  | aufloesendeBedingung
  /-- Z 3: Zurücklegung. -/
  | zuruecklegung
  /-- Z 6: Eintragung der Verschmelzung, Spaltung oder Einbringung (§ 92) im Firmenbuch; bei der Einbringung nur für den
      doppelten oder mehrfachen Konzessionsbestand. -/
  | verschmelzungSpaltungEinbringung
  /-- Z 7: Eintragung der SE oder SCE im neuen Sitzstaat. -/
  | sitzverlegungSeSce
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Ist die Zurücklegung wirksam? Nur schriftlich und erst nach Abwicklung aller Bankgeschäfte.
    * @key p7/abs1/z3
    * @key p7/abs3 -/
def zuruecklegungZulaessig (schriftlich alleBankgeschaefteAbgewickelt : Bool) : Bool :=
  schriftlich && alleBankgeschaefteAbgewickelt

/-- Erlischt die Konzession? Für die Zurücklegung kommt Abs 3 dazu. Das Erlöschen stellt die FMA mit Bescheid fest; § 6 Abs 4
    und 5 gelten dann auch. * @key p7/abs1/satz1
    * @key p7/abs1/z1
    * @key p7/abs1/z2
    * @key p7/abs1/z6
    * @key p7/abs1/z7
    * @key p7/abs2/satz1
    * @key p7/abs2/satz2 -/
def erlischt : Erloeschensgrund → Bool → Bool → Bool
  | .zeitablauf, _, _ => true
  | .aufloesendeBedingung, _, _ => true
  | .zuruecklegung, schriftlich, abgewickelt => zuruecklegungZulaessig schriftlich abgewickelt
  | .verschmelzungSpaltungEinbringung, _, _ => true
  | .sitzverlegungSeSce, _, _ => true

/-- **Zurücklegung:** nur schriftlich und nach Abwicklung; die anderen Gründe wirken von selbst. -/
theorem bwg_zuruecklegung :
    erlischt .zuruecklegung true true = true ∧ erlischt .zuruecklegung true false = false ∧
    erlischt .zuruecklegung false true = false ∧ erlischt .zeitablauf false false = true := by
  decide

/-- **Jeder Erlöschensgrund:** Zeitablauf, auflösende Bedingung, Verschmelzung und Sitzverlegung wirken ohne Weiteres;
    Aufnahme am letzten Tag ist rechtzeitig; die WAG-Überleitung braucht Beschränkung und Schwellen zusammen. -/
theorem bwg_erloeschen_je_grund :
    erlischt .aufloesendeBedingung false false = true ∧ erlischt .verschmelzungSpaltungEinbringung false false = true ∧
    erlischt .sitzverlegungSeSce false false = true ∧
    nichtAufgenommen ⟨2027, 1, 15⟩ (some ⟨2028, 1, 15⟩) ⟨2029, 1, 1⟩ = .nein ∧
    inWagKonzessionUeberzufuehren { musterLage with fuenfJahreUnterSchwellen := true } true = false ∧
    inWagKonzessionUeberzufuehren { musterLage with nurHandelOderLoroemission := true } true = false := by
  decide

/-! ## Auflösungsbeschluss (§ 7a) -/

/-- § 7a Abs 1: Letzter Tag, an dem die FMA schriftlich zu informieren ist. * @key p7a/abs1/satz1 -/
def spaetesterInformationstag (versammlung : Datum) : Datum := Datum.ofTag (versammlung.toTag - 21)

/-- § 7a Abs 1: Ist der Auflösungsbeschluss deshalb nichtig? Die Heilung nach § 200 Abs 2 AktG ist nicht gerechnet. `informiertAm` ist der Tag der schriftlichen Information;
    `stellungnahmeZugestellt` und `verlesen` betreffen die Stellungnahme der FMA; `fmaZustimmtNachtraeglich` heilt.
    Sinngemäß auch für andere Rechtsformen. * @key p7a/abs1/satz2
    * @key p7a/abs1/satz3
    * @key p7a/abs1/satz6 -/
def beschlussNichtig (versammlung : Datum) (informiertAm : Option Datum)
    (stellungnahmeZugestellt verlesen fmaZustimmtNachtraeglich : Bool) : Bool :=
  let informiert := informiertAm.any (fun t => Datum.le t (spaetesterInformationstag versammlung))
  (!informiert || (stellungnahmeZugestellt && !verlesen)) && !fmaZustimmtNachtraeglich

/-- § 7a Abs 1: Bis wann kann die FMA auf Nichtigkeit klagen? Drei Jahre ab Eintragung im Firmenbuch; ein Klagetag vor der
    Eintragung ergibt `offen`. Die COVID-Fristenunterbrechung 2020 ist nicht berücksichtigt.
    * @key p7a/abs1/satz5 -/
def fmaKlageMoeglich (eintragung klagetag : Datum) : Wertung :=
  if Datum.lt klagetag eintragung then .offen else Wertung.ofBool (Datum.le klagetag (eintragung.plusJahre 3))

set_option maxRecDepth 10000 in
/-- **Drei Wochen:** Am 21. Tag vorher ist rechtzeitig, einen Tag später nicht; auch das Verlesen zählt, und die Zustimmung
    der FMA heilt. -/
theorem bwg_aufloesungsbeschluss :
    let v : Datum := ⟨2027, 6, 22⟩
    spaetesterInformationstag v = ⟨2027, 6, 1⟩ ∧ beschlussNichtig v (some ⟨2027, 6, 1⟩) false false false = false ∧
    beschlussNichtig v (some ⟨2027, 6, 2⟩) false false false = true ∧ beschlussNichtig v none false false false = true ∧
    beschlussNichtig v (some ⟨2027, 5, 1⟩) true false false = true ∧ beschlussNichtig v (some ⟨2027, 5, 1⟩) true true false = false ∧
    beschlussNichtig v none false false true = false ∧ fmaKlageMoeglich ⟨2027, 7, 1⟩ ⟨2030, 7, 1⟩ = .ja ∧
    fmaKlageMoeglich ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ = .offen ∧
    fmaKlageMoeglich ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    fmaKlageMoeglich ⟨2027, 7, 1⟩ ⟨2030, 7, 2⟩ = .nein := by
  decide

/-! ## Gläubiger (§ 7a Abs 3 bis 6) -/

/-- § 7a Abs 4 und Abs 6 Satz 2: Muss der Gläubiger einzeln verständigt werden? `bekannt`: den Abwicklern bekannt;
    `inAnderemMitgliedstaat`: gewöhnlicher Aufenthalt, Wohnsitz oder Sitz in einem anderen Mitgliedstaat als Österreich.
    * @key p7a/abs4
    * @key p7a/abs6/satz2 -/
def einzelverstaendigung (bekannt inAnderemMitgliedstaat : Bool) : Bool := bekannt && inAnderemMitgliedstaat

/-- § 7a Abs 5: Darf ein Gläubiger die Forderung in dieser Sprache anmelden? `amtsspracheSeinesStaates`: Amtssprache des
    Mitgliedstaates, in dem er wohnt oder sitzt; mit deutscher Überschrift. Die Abwickler dürfen eine Übersetzung verlangen.
    * @key p7a/abs5 -/
def anmeldungInEigenerSprache (wohntInAnderemMitgliedstaat amtsspracheSeinesStaates deutscheUeberschrift : Bool) : Bool :=
  wohntInAnderemMitgliedstaat && amtsspracheSeinesStaates && deutscheUeberschrift

/-- **Auslandsgläubiger:** Anmeldung in der eigenen Amtssprache nur mit deutscher Überschrift; Einzelverständigung nur für
    bekannte Gläubiger in einem anderen Mitgliedstaat (das ist nach § 2 Z 5 jeder EWR-Staat). -/
theorem bwg_glaeubiger_im_ausland :
    anmeldungInEigenerSprache true true true = true ∧ anmeldungInEigenerSprache true true false = false ∧
    anmeldungInEigenerSprache false true true = false ∧ einzelverstaendigung true true = true ∧
    einzelverstaendigung false true = false ∧ einzelverstaendigung true false = false := by
  decide

end AustrianLawLean.BWG.Erloeschen
