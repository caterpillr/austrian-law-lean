import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Versicherungsunterlagen und Mitwirkung anderer Stellen (§§ 457 bis 459i ASVG)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 457 (`NOR40211188`), § 458 (`NOR40211189`), § 459 (`NOR40211190`), § 459a (`NOR40190955`), § 459b (`NOR40190956`), § 459c (`NOR40121062`), § 459d (`NOR40211191`), § 459e (`NOR40211192`), § 459f (`NOR40279635`), § 459g (`NOR40211193`), § 459h (`NOR40190826`), § 459i (`NOR40167647`).

§ 459f gilt seit 1. Jänner 2027 mit dem neuen Abs 2 (BGBl. I Nr. 62/2026).

Zitate:
* **§ 458 Satz 1 ASVG:** „Die Behörden der Arbeitslosenversicherung sowie der Kriegsopferversorgung sind verpflichtet, den Trägern der Sozialversicherung und dem Dachverband alle Tatsachen aus ihrem Geschäftsbereich bekanntzugeben, die für die Pensionsansprüche aus der Pensionsversicherung von Bedeutung sind.“
* **§ 459f Abs 2 ASVG:** „in mindestens zwei Quartalen der vier vorangegangenen Kalenderjahre eine oder mehrere Krankenbehandlungen im Ausland in Anspruch genommen haben“
* **§ 459h Abs 4 ASVG:** „Das Arbeitsmarktservice darf die nach den Abs. 1 bis 3 übermittelten Daten nur dann verwenden, wenn die betroffene Person eine Leistung nach dem AlVG bezieht oder beantragt oder ihre Wiederbeschäftigung nach § 29 Abs. 4 AMSG gefördert werden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 457 bis 459i ist keine Entscheidung verarbeitet. Die Abfrage am 29. Dezember 2026 betraf die Justiz; VwGH und VfGH nicht abgefragt.

## Befunde

* **Ab 2027 melden die Krankenversicherungsträger der Pensionsversicherung Auslandsbehandlungen von Ausgleichszulagenbeziehern (`asvg_mw_auslandsbehandlung`):** Jeden Jänner, wenn in mindestens zwei Quartalen der vier vorangegangenen Jahre eine Krankenbehandlung im Ausland war.

## Annahmen und Lesarten

* ‚Die vier vorangegangenen Kalenderjahre‘ sind die vier Jahre vor dem Meldejahr; die Quartale werden über alle vier Jahre gezählt.
* Die Verwendungsbeschränkungen regeln die übermittelten Daten; über andere Daten sagen sie nichts.

## Geltung

Laut RIS gelten §§ 457 bis 459, 459d, 459e, 459g seit 1. Jänner 2020, §§ 459a und 459b seit 1. April 2017, § 459c seit 1. Jänner 2010, § 459h seit 1. Jänner 2017, § 459i seit 1. Jänner 2014, § 459f Abs 2 seit 1. Jänner 2027. Frühere Fassungen sind nicht gelesen; vor 2027 antwortet `auslandsbehandlungMelden` mit ‚nicht geregelt‘.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p459f/abs2/z1-3: Datenfelder der Meldung (Namen, Geburtsdatum, Versicherungsnummer, Datum und Staat der Behandlung); ob gemeldet wird, rechnet Satz 1.
* @nicht-modelliert 10008147/p457/abs2: Inhalt der Aufzeichnungen.
* @nicht-modelliert 10008147/p459/t1: Verordnungsermächtigung.
* @nicht-modelliert 10008147/p459a/abs3: Verfahren der Übermittlung durch Verordnung.
* @nicht-modelliert 10008147/p459b/abs3: Verfahren der Übermittlung.
* @nicht-modelliert 10008147/p459c/abs3: Verfahren der Übermittlung.
* @nicht-modelliert 10008147/p459e/abs3/satz4: Zugriffsverbot für Dritte, keine eigene Rechnung.
* @nicht-modelliert 10008147/p459g/abs3/satz1: Verfahren der Übermittlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 457 bis 459i ASVG | `asvg_mw_auslandsbehandlung`, `asvg_mw_ams_verwendung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Mitwirkung457

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 457 bis 459: Versicherungsunterlagen -/

/-- § 457 Abs 1: Muss der Krankenversicherungsträger die Unterlagen für den Zeitraum führen? Für Zeiträume bis 31. Dezember 1971, für Versicherte, für die er
    Pensionsbeiträge einhebt, soweit nichts anderes vorgesehen ist.
    @key 10008147/p457/abs1 -/
def unterlagenPflicht (hebtPensionsbeitraegeEin : Bool) (zeitraumEnde : Datum) : Wertung :=
  if hebtPensionsbeitraegeEin && zeitraumEnde.le ⟨1971, 12, 31⟩ then ja else offen

/-- § 457 Abs 3: Werden die Beiträge unmittelbar an den Pensionsversicherungsträger entrichtet, führt er die Aufzeichnungen selbst.
    @key 10008147/p457/abs3 -/
def aufzeichnendeStelle (beitraegeAnPvUnmittelbar : Bool) : String :=
  if beitraegeAnPvUnmittelbar then "Pensionsversicherungsträger" else "Krankenversicherungsträger"

/-- Behörden, die nach § 458 mitwirken. -/
inductive Behoerde where
  | arbeitslosenversicherung
  | kriegsopferversorgung
  | andere
  deriving DecidableEq, Repr

/-- § 458 Satz 1: Muss die Behörde Tatsachen bekanntgeben? Arbeitslosenversicherung und Kriegsopferversorgung alle für die Pensionsansprüche bedeutsamen;
    für andere Behörden regelt § 458 nichts.
    @key 10008147/p458/t1/satz1 -/
def mussBekanntgeben (b : Behoerde) (bedeutsamFuerPension : Bool) : Wertung :=
  match b with
  | .andere => offen
  | _ => ofBool bedeutsamFuerPension

/-- § 458 Satz 2: Die Krankenversicherungsträger nehmen diese Tatsachen in die Aufzeichnungen auf.
    @key 10008147/p458/t1/satz2 -/
def mussAufzeichnen (krankenversicherungstraeger mitgeteilt : Bool) : Bool := krankenversicherungstraeger && mitgeteilt

/-! ## §§ 459a bis 459c: Abgabenbehörden -/

/-- § 459a Abs 1: Die Daten zum land- und forstwirtschaftlichen Vermögen, die an die Pensionsversicherung gehen.
    @key 10008147/p459a/abs1/satz1
    @key 10008147/p459a/abs1/z1
    @key 10008147/p459a/abs1/z2
    @key 10008147/p459a/abs1/z3
    @key 10008147/p459a/abs1/z4
    @key 10008147/p459a/abs1/z5
    @key 10008147/p459a/abs1/z6 -/
def lufDaten : List String :=
  ["Ordnungsbegriff und Lage", "Eigentümer mit Anteil", "Einheitswert und Berechnungsgrundlagen", "Änderung des Einheitswertes",
   "Zustellungsbevollmächtigter", "Gesamtflächenänderungen"]

/-- § 459a Abs 2, § 459b Abs 2: Verwendung nur zur Feststellung von Bestand und Umfang von Leistungen nach dem ASVG.
    @key 10008147/p459a/abs2
    @key 10008147/p459b/abs2 -/
def verwendungNurLeistung (zweckLeistungsfeststellung : Bool) : Wertung := if zweckLeistungsfeststellung then offen else nein

/-- § 459b Abs 1: Übermittlung zu Familienbeihilfe-Kindern (FLAG § 2 Abs 1 lit b, c, f und § 8 Abs 4 bis 7) und Anspruchsberechtigten nach § 2 Abs 2 FLAG:
    Name, Versicherungsnummer, Anschrift.
    @key 10008147/p459b/abs1/satz1
    @key 10008147/p459b/abs1/z1
    @key 10008147/p459b/abs1/z2 -/
def familienbeihilfeDaten : List String := ["Name", "Versicherungsnummer", "Anschrift"]

/-- § 459c Abs 1: Auf Anfrage an die Pensionsversicherung: die Bezüge der Witwe oder des Witwers (oder eingetragenen Partners) in den letzten zwei, die des
    Verstorbenen in den letzten vier Kalenderjahren vor dem Todesjahr (nach Dienstgebern getrennt).
    @key 10008147/p459c/abs1/satz1
    @key 10008147/p459c/abs1/z1
    @key 10008147/p459c/abs1/z2 -/
def bezugsjahre (todesjahr : Nat) (hinterbliebene : Bool) : List Nat :=
  if hinterbliebene then [todesjahr - 2, todesjahr - 1] else [todesjahr - 4, todesjahr - 3, todesjahr - 2, todesjahr - 1]

/-- § 459c Abs 2: Nur für die Feststellung von Witwen-, Witwer- und Partnerpensionen.
    @key 10008147/p459c/abs2 -/
def verwendbarHinterbliebenenpension (zweckHinterbliebenenpension : Bool) : Wertung := if zweckHinterbliebenenpension then offen else nein

/-- § 459c Abs 4: Stellen nach § 264 Abs 5 gelten dafür als Versicherungsträger im Sinn des § 321.
    @key 10008147/p459c/abs4 -/
def giltAlsVersicherungstraeger (stelleNach264Abs5 zweckPensionshoehe : Bool) : Bool := stelleNach264Abs5 && zweckPensionshoehe

/-! ## § 459d: Kindererziehungszeiten -/

/-- § 459d Abs 1: Die Gesundheitskasse übermittelt als Kompetenzzentrum dem Dachverband die Daten des Kinderbetreuungsgeldes zur Feststellung der
    Ersatz- und Versicherungszeiten.
    @key 10008147/p459d/abs1/satz1
    @key 10008147/p459d/abs1/z1
    @key 10008147/p459d/abs1/z2
    @key 10008147/p459d/abs1/z3
    @key 10008147/p459d/abs1/z4
    @key 10008147/p459d/abs1/z5
    @key 10008147/p459d/abs1/z7
    @key 10008147/p459d/abs1/z8
    @key 10008147/p459d/abs1/z9
    @key 10008147/p459d/abs1/z10
    @key 10008147/p459d/abs1/z11 -/
def kindererziehungDaten : List String :=
  ["Bezieher", "Kinder", "nicht beziehende Elternteile", "Beginn", "Ende und Gründe", "ausländische Leistung", "Mehrlingsgeburt", "Alleinerziehende", "Leistungsart", "Drittempfänger"]

/-- § 459d Abs 2: Der Dachverband darf an die Pensionsversicherung weiterleiten; Verwendung nur für Leistungen nach ASVG, GSVG und BSVG.
    @key 10008147/p459d/abs2/satz1
    @key 10008147/p459d/abs2/satz2 -/
def kindererziehungVerwendbar (gesetz : String) : Bool := gesetz == "ASVG" || gesetz == "GSVG" || gesetz == "BSVG"

/-! ## § 459e: Gesundheitsdaten -/

/-- § 459e Abs 2 Satz 1: In welcher Form dürfen die Gesundheitsdaten verwendet werden? Anonymisiert, pseudonymisiert nur, wenn ein Bezug zur versicherten
    Person notwendig ist.
    @key 10008147/p459e/abs2/satz1
    @key 10008147/p459e/abs2/z1
    @key 10008147/p459e/abs2/z2
    @key 10008147/p459e/abs2/z3
    @key 10008147/p459e/abs2/z4
    @key 10008147/p459e/abs2/z5
    @key 10008147/p459e/abs2/z6 -/
def datenform (bezugNotwendig : Bool) : String := if bezugNotwendig then "pseudonymisiert" else "anonymisiert"

/-- § 459e Abs 1: Wozu dienen die Projekte und Verwaltungsabläufe?
    @key 10008147/p459e/abs1/satz1
    @key 10008147/p459e/abs1/satz2 -/
def projektzwecke : List String := ["Gesundheitsvorsorge", "medizinische Diagnostik", "Gesundheitsversorgung oder -behandlung", "Verwaltung von Gesundheitsdiensten"]

/-- § 459e Abs 3 Satz 1 bis 3: Direkt personenbezogene Daten nur, wenn für andere Zwecke schon verarbeitbar; Überlassung an eine sachkundige Stelle nur zur
    unverzüglichen Anonymisierung oder Pseudonymisierung; danach ist der Personenbezug unverzüglich zu löschen.
    @key 10008147/p459e/abs3/satz1
    @key 10008147/p459e/abs3/satz2
    @key 10008147/p459e/abs3/satz3 -/
def direkteDatenVerwendbar (schonFuerAndereZweckeVerarbeitbar : Bool) (personenbezugNachUmwandlungGeloescht : Bool) : Bool :=
  schonFuerAndereZweckeVerarbeitbar && personenbezugNachUmwandlungGeloescht

/-! ## §§ 459f, 459g -/

/-- § 459f Abs 1: Fremdenpolizei, Niederlassungs- und Aufenthaltsbehörden geben der Pensionsversicherung auf Anfrage Auskunft, soweit die Information
    vorliegt und für ihre Entscheidung relevant war.
    @key 10008147/p459f/abs1 -/
def aufenthaltsAuskunft (anfrage liegtVor warRelevant : Bool) : Bool := anfrage && liegtVor && warRelevant

/-- § 459f Abs 2 (ab 1. Jänner 2027): Meldet der Krankenversicherungsträger im Jänner? Für Bezieher einer Ausgleichszulage mit Krankenbehandlungen im Ausland
    in mindestens zwei Quartalen der vier Vorjahre; vor 2027 nicht geregelt (`none`).
    @key 10008147/p459f/abs2/satz1 -/
def auslandsbehandlungMelden (meldejahr : Nat) (ausgleichszulage : Bool) (quartaleMitAuslandsbehandlung : Nat) : Option Bool :=
  if meldejahr < 2027 then none else some (ausgleichszulage && decide (2 ≤ quartaleMitAuslandsbehandlung))

/-- **Ein Quartal genügt nicht, zwei genügen.** -/
theorem asvg_mw_auslandsbehandlung :
    auslandsbehandlungMelden 2027 true 1 = some false ∧ auslandsbehandlungMelden 2027 true 2 = some true ∧
    auslandsbehandlungMelden 2027 false 2 = some false ∧ auslandsbehandlungMelden 2026 true 8 = none := by decide

/-- § 459g Abs 1 und 2: Die Abgabenbehörden übermitteln zu Beziehern einer ausländischen Rente (auch früheren), die Anspruch auf Krankenversicherungsleistungen
    haben, Daten zur Leistungs- und Beitragsfeststellung.
    @key 10008147/p459g/abs1/satz1
    @key 10008147/p459g/abs1/z1
    @key 10008147/p459g/abs1/z2
    @key 10008147/p459g/abs1/z3
    @key 10008147/p459g/abs2 -/
def auslandsrenteUebermitteln (bezieht bezogenHat anspruchKv : Bool) : Bool := (bezieht || bezogenHat) && anspruchKv

/-- § 459g Abs 3 Satz 2: vollständig elektronisch im Wege des Dachverbandes.
    @key 10008147/p459g/abs3/satz2 -/
def auslandsrenteWeg : String := "elektronisch über den Dachverband"

/-! ## §§ 459h, 459i: Arbeitsmarktservice und Rehabilitationsgeld -/

/-- § 459h Abs 1: Die Pensionsversicherung übermittelt dem AMS bei Versicherten, die bei Antragstellung arbeitslos waren.
    @key 10008147/p459h/abs1/satz1
    @key 10008147/p459h/abs1/z1
    @key 10008147/p459h/abs1/z2
    @key 10008147/p459h/abs1/z3 -/
def amsDaten (arbeitslosBeiAntrag beantragtLeistung anordnungNichtEntsprochen bescheid367Abs4 : Bool) : List String :=
  if arbeitslosBeiAntrag then
    (if beantragtLeistung then ["Antragstellerdaten"] else []) ++
    (if anordnungNichtEntsprochen then ["Daten bei Nichtbefolgung"] else []) ++
    (if bescheid367Abs4 then ["Bescheid nach § 367 Abs 4"] else [])
  else []

/-- § 459h Abs 2: Gutachten und Feststellungen für Versicherte, die bei Antragstellung arbeitslos waren (Abs 1, auf den Satz 1 verweist; für Satz 2 und 3
    Lesart): mit dem Bescheid, bei zurückgezogenem Antrag nach der Begutachtung oder mangels Mitwirkung, und Feststellungen zumutbarer Rehabilitation samt
    Berufsfindung. `false`: Abs 2 verlangt keine Übermittlung.
    @key 10008147/p459h/abs2/satz1
    @key 10008147/p459h/abs2/satz2
    @key 10008147/p459h/abs2/satz3 -/
def gutachtenAnAms (arbeitslosBeiAntrag bescheid zurueckgezogenNachBegutachtung feststellungMangelsMitwirkungUnmoeglich rehaZumutbarFestgestellt : Bool) : Bool :=
  arbeitslosBeiAntrag && (bescheid || zurueckgezogenNachBegutachtung || feststellungMangelsMitwirkungUnmoeglich || rehaZumutbarFestgestellt)

/-- § 459h Abs 3: Nach dem Ende des Rehabilitationsgeldes auf Anfrage für arbeitslose Versicherte.
    @key 10008147/p459h/abs3/satz1
    @key 10008147/p459h/abs3/satz2 -/
def nachRehaGeld (rehaGeldBeendet arbeitslos anfrage : Bool) : Bool := rehaGeldBeendet && arbeitslos && anfrage

/-- § 459h Abs 4: Das AMS darf nur verwenden, wenn die Person eine AlVG-Leistung bezieht oder beantragt oder ihre Wiederbeschäftigung nach § 29 Abs 4 AMSG
    gefördert werden soll.
    @key 10008147/p459h/abs4 -/
def amsDarfVerwenden (beziehtOderBeantragtAlvg foerderungWiederbeschaeftigung : Bool) : Bool := beziehtOderBeantragtAlvg || foerderungWiederbeschaeftigung

/-- **Ohne Bezug, Antrag oder geplante Förderung darf das AMS die Daten nicht verwenden.** -/
theorem asvg_mw_ams_verwendung (a f : Bool) : amsDarfVerwenden a f = false ↔ a = false ∧ f = false := by
  cases a <;> cases f <;> decide

/-- Stand des Rehabilitationsgeldes. -/
inductive RehaStand where
  | antrag
  | fortbezugsPruefung
  | weiterhinAnspruch
  | keinAnspruchMehr
  deriving DecidableEq, Repr

/-- § 459i Abs 1 bis 4: Was geht zwischen Pensions- und Krankenversicherung (oder Krankenfürsorge)? (Abs 2 von der Krankenversicherung an die
    Pensionsversicherung.)
    @key 10008147/p459i/abs1/satz1
    @key 10008147/p459i/abs1/z1
    @key 10008147/p459i/abs1/z2
    @key 10008147/p459i/abs2
    @key 10008147/p459i/abs3
    @key 10008147/p459i/abs4 -/
def rehaUebermittlung : RehaStand → List String
  | .antrag => ["PV an KV: Feststellung zu Berechnung und Auszahlung", "PV an KV: Gutachten"]
  | .fortbezugsPruefung => ["KV an PV: Gutachten"]
  | .weiterhinAnspruch => ["PV an KV: Gutachten"]
  | .keinAnspruchMehr => ["PV an KV: Entziehungsbescheid"]

/-- § 459i Abs 5: Verwendung nur für Leistungen der Krankenversicherung oder Krankenfürsorge.
    @key 10008147/p459i/abs5 -/
def rehaDatenVerwendbar (fuerKvOderKfaLeistung : Bool) : Wertung := if fuerKvOderKfaLeistung then offen else nein

/-! ## Beispiele -/

theorem asvg_mw_unterlagen_beispiele :
    unterlagenPflicht true ⟨1971, 12, 31⟩ = .ja ∧ unterlagenPflicht true ⟨1972, 1, 1⟩ = .offen ∧ unterlagenPflicht false ⟨1970, 1, 1⟩ = .offen ∧
    aufzeichnendeStelle true = "Pensionsversicherungsträger" ∧ aufzeichnendeStelle false = "Krankenversicherungsträger" ∧
    mussBekanntgeben .arbeitslosenversicherung true = .ja ∧ mussBekanntgeben .kriegsopferversorgung true = .ja ∧
    mussBekanntgeben .arbeitslosenversicherung false = .nein ∧ mussBekanntgeben .andere true = .offen ∧
    mussAufzeichnen true true = true ∧ mussAufzeichnen true false = false ∧ mussAufzeichnen false true = false := by decide

theorem asvg_mw_abgaben_beispiele :
    lufDaten.length = 6 ∧ verwendungNurLeistung true = .offen ∧ verwendungNurLeistung false = .nein ∧ familienbeihilfeDaten.length = 3 ∧
    bezugsjahre 2027 true = [2025, 2026] ∧ bezugsjahre 2027 false = [2023, 2024, 2025, 2026] ∧
    verwendbarHinterbliebenenpension true = .offen ∧ verwendbarHinterbliebenenpension false = .nein ∧
    giltAlsVersicherungstraeger true true = true ∧ giltAlsVersicherungstraeger false true = false ∧ giltAlsVersicherungstraeger true false = false ∧
    kindererziehungDaten.length = 10 ∧ kindererziehungVerwendbar "ASVG" = true ∧ kindererziehungVerwendbar "GSVG" = true ∧
    kindererziehungVerwendbar "BSVG" = true ∧ kindererziehungVerwendbar "B-KUVG" = false := by decide

theorem asvg_mw_gesundheit_beispiele :
    datenform true = "pseudonymisiert" ∧ datenform false = "anonymisiert" ∧ projektzwecke.length = 4 ∧
    direkteDatenVerwendbar true true = true ∧ direkteDatenVerwendbar false true = false ∧ direkteDatenVerwendbar true false = false ∧
    aufenthaltsAuskunft true true true = true ∧ aufenthaltsAuskunft false true true = false ∧ aufenthaltsAuskunft true false true = false ∧
    aufenthaltsAuskunft true true false = false ∧ auslandsrenteUebermitteln true false true = true ∧
    auslandsrenteUebermitteln false true true = true ∧ auslandsrenteUebermitteln false false true = false ∧
    auslandsrenteUebermitteln true true false = false ∧ auslandsrenteWeg = "elektronisch über den Dachverband" := by decide

theorem asvg_mw_ams_beispiele :
    amsDaten true true false false = ["Antragstellerdaten"] ∧ amsDaten true false true false = ["Daten bei Nichtbefolgung"] ∧
    amsDaten true false false true = ["Bescheid nach § 367 Abs 4"] ∧ amsDaten false true true true = [] ∧
    gutachtenAnAms true true false false false = true ∧ gutachtenAnAms false true true true true = false ∧ gutachtenAnAms true false true false false = true ∧ gutachtenAnAms true false false true false = true ∧
    gutachtenAnAms true false false false true = true ∧ gutachtenAnAms true false false false false = false ∧
    nachRehaGeld true true true = true ∧ nachRehaGeld false true true = false ∧ nachRehaGeld true false true = false ∧
    nachRehaGeld true true false = false ∧ amsDarfVerwenden true false = true ∧ amsDarfVerwenden false true = true ∧
    rehaUebermittlung .antrag = ["PV an KV: Feststellung zu Berechnung und Auszahlung", "PV an KV: Gutachten"] ∧
    rehaUebermittlung .fortbezugsPruefung = ["KV an PV: Gutachten"] ∧ rehaUebermittlung .weiterhinAnspruch = ["PV an KV: Gutachten"] ∧
    rehaUebermittlung .keinAnspruchMehr = ["PV an KV: Entziehungsbescheid"] ∧ rehaDatenVerwendbar true = .offen ∧ rehaDatenVerwendbar false = .nein := by
  decide

end AustrianLawLean.ASVG.Mitwirkung457
