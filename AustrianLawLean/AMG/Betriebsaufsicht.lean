import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsüberprüfung, Maßnahmen bei Gefahr, Personal und Arzneimittelvermittler (§§ 67 bis 71a, 94i Abs 5 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 67 (`NOR40256836`), § 68 (`NOR40256837`), § 69 (`NOR40256838`), § 69a
(`NOR40071275`), § 70 (`NOR40068836`), § 71 (`NOR40027572`), § 71a (`NOR40148028`), § 94i (`NOR40148039`).

* **§ 67 Abs 1, 2:** Überprüfung vor der Bewilligung und danach risikobasiert; Herstell- und Kontrollbetriebe „wenigstens einmal in drei Jahren“, Blutbetriebe „einmal in zwei Jahren“, andere
  „wenigstens einmal in fünf Jahren“; vorher anzukündigen, außer bei Gefahr im Verzug oder Gefährdung der Wirksamkeit.
* **§ 68:** Betretungs-, Proben- und Einsichtsrechte, außer bei Gefahr im Verzug während der Betriebszeiten; für Proben „gebührt keine Entschädigung“; Zertifikat „innerhalb von 90 Tagen“ nach Abschluss.
* **§ 69 Abs 1:** bei drohender Gefahr Schließung, Stilllegung oder Auflagen; Abs 2: bei unmittelbarer Gefahr Maßnahmen ohne Verfahren, „binnen zwei Wochen ein schriftlicher Bescheid …,
  widrigenfalls die getroffene Maßnahme als aufgehoben gilt“.
* **§§ 69a, 70:** sachkundige Person, Herstellungsleitung und Kontrolllaborleitung nur mit Berufsvorbildung und praktischer Ausbildung.
* **§ 71:** Krankheitsmeldung, Wiederaufnahme, ärztliche Untersuchung vor Beginn und jährlich, Belehrung.
* **§ 71a Abs 1:** Vermittler mit Sitz in Österreich melden Name, Firmenname und Anschrift; Änderungen unverzüglich. **§ 94i Abs 5:** wer schon vorher tätig war, „innerhalb von zwei Monaten nach
  Kundmachung“ von BGBl. I Nr. 48/2013 (kundgemacht am 12. März 2013).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu §§ 67 bis 71a:

* VwGH 2002/10/0175 (ECLI:AT:VWGH:2005:2002100175.X01 bis X04): Der Entzug der Berechtigung nach §§ 69 und 78 wegen der bei der Betriebsprüfung festgestellten Mängel war nicht rechtswidrig, auch wenn die Behörde keine gelinderen Mittel als gegeben ansah; auf spätere Einstellung eines Präparats kommt es nicht an.

Zu §§ 67, 68, 70, 71 und 71a kein Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Zwei Wochen (§ 69 Abs 2):** Fällt das Ende auf einen freien Tag, ist offen, ob es rückt; „als aufgehoben gilt“ tritt mit Ablauf der Frist ein.
* **Betrieb mit mehreren Tätigkeiten:** Es gilt das kürzeste Prüfintervall.
* **Bescheid:** zählt mit dem Tag seiner Erlassung.

## Nicht modelliert

* @nicht-modelliert p71a/abs1/satz3: Register des Bundesamts.
* @nicht-modelliert p71a/abs1/satz4: Veröffentlichung des Registers.
* @nicht-modelliert p67/abs1/satz2: Verordnungsermächtigung für die Landeshauptleute.
* @nicht-modelliert p67/abs1a: Inspektions- und Probenplan zwischen Bundesamt und Minister (Genehmigungsfiktion unter Behörden); keine Rechtsfolge für Betriebe.
* @nicht-modelliert p67/abs1b: Inspektion der Anstaltsapotheken bei Prüfpräparaten; Zuständigkeit.
* @nicht-modelliert p67/abs2/satz3: Überprüfungen nach der Richtlinie 96/22/EG ohne Ankündigung.
* @nicht-modelliert p67/abs3: Ermächtigung zu Verwaltungsübereinkommen.
* @nicht-modelliert p67/abs4: Überprüfungen in Drittländern; Zuständigkeit und Koordination.
* @nicht-modelliert p67/abs5: Überprüfung bei Verdacht bei Hilfsstoffherstellern und in Räumen von Inhabern; Ermessen der Behörde.
* @nicht-modelliert p67/abs5a: Überprüfung bei Verdacht auf Betrieb ohne Bewilligung.
* @nicht-modelliert p67/abs6: Überprüfungen auf Ersuchen; Aufforderung an Drittlandhersteller.
* @nicht-modelliert p67/abs7: Durchführung nach Leitlinien der Kommission.
* @nicht-modelliert p67/abs8: Qualitätssystem der Behörde.
* @nicht-modelliert p68/abs2: Rücksicht auf den Betriebsablauf; Verhaltensgebot ohne Rechtsfolge.
* @nicht-modelliert p68/abs4: Niederschrift und ihre Übermittlung.
* @nicht-modelliert p68/abs6: Eintragung in die EU-Datenbank.
* @nicht-modelliert p69a/abs2: Verordnungsermächtigung.
* @nicht-modelliert p70/abs2: Verordnungsermächtigung.
* @nicht-modelliert p71a/abs3: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67–71a, 94i Abs 5 AMG: Überprüfungen, Maßnahmen bei Gefahr, Personal, Arzneimittelvermittler | `amg_massnahme_ohne_bescheid_faellt`, `amg_pruefintervalle`

namespace AustrianLawLean.AMG.Betriebsaufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)
open Grundlagen.Wertung.Wertung

/-- § 67 Abs 2 Satz 1: Höchstabstand der wiederkehrenden Überprüfung in Jahren.
    * @key p67/abs2/satz1 -/
def pruefintervallJahre (stellHerOderKontrolliert blutbetrieb : Bool) : Nat := if blutbetrieb then 2 else if stellHerOderKontrolliert then 3 else 5

/-- § 67 Abs 1 Satz 1: Ist vor der Erteilung zu überprüfen? Vor der Bewilligung immer, vor einer Änderung nur, wenn erforderlich.
    * @key p67/abs1/satz1 -/
def vorabPruefung (neueBewilligung erforderlich : Bool) : Bool := neueBewilligung || erforderlich

/-- § 67 Abs 2 Satz 2: Muss die Überprüfung angekündigt werden?
    * @key p67/abs2/satz2 -/
def ankuendigungPflicht (gefahrImVerzug wirksamkeitGefaehrdet : Wertung) : Wertung := nicht (oder gefahrImVerzug wirksamkeitGefaehrdet)

/-- § 68 Abs 1: Dürfen die Organe und Sachverständigen betreten, prüfen, Proben nehmen, einsehen, kopieren und fotografieren? `beweissicherungNoetig` gilt nur für Fotos, Videos und Kopien
    (`aufnahmen`).
    * @key p68/abs1/satz1
    * @key p68/abs1/z1
    * @key p68/abs1/z2
    * @key p68/abs1/s1/satz1
    * @key p68/abs1/s1/satz2
    * @key p68/abs1/s1/satz3 -/
def amtshandlungZulaessig (aufnahmen beweissicherungNoetig betriebszeit gefahrImVerzug : Bool) : Bool :=
  (betriebszeit || gefahrImVerzug) && (!aufnahmen || beweissicherungNoetig)

/-- § 68 Abs 3: Gebührt Entschädigung für eine nach Abs 1 genommene Probe? Für andere Proben sagt die Stelle nichts.
    * @key p68/abs3 -/
def probenEntschaedigung (nachAbs1Genommen : Bool) : Wertung := if nachAbs1Genommen then .nein else .offen

/-- Stand des Zertifikats. -/
inductive Zertifikat where
  /-- Zertifikat auszustellen. -/
  | ausstellen
  /-- Mit Bescheid festzustellen, dass die Voraussetzungen fehlen. -/
  | negativerBescheid
  /-- Zurückzunehmen (Voraussetzungen fehlten). -/
  | zuruecknehmen
  /-- Zu widerrufen (nicht mehr gegeben). -/
  | widerrufen
  | offen
  deriving DecidableEq, Repr

/-- § 68 Abs 5: Was folgt aus einer Überprüfung? `entspricht`: Der Betrieb entspricht Abschnitt, Verordnungen und Bewilligung; `fehltenVonAnfang` und `nichtMehrGegeben` betreffen ein schon
    ausgestelltes Zertifikat.
    * @key p68/abs5/satz1
    * @key p68/abs5/satz3
    * @key p68/abs5/satz4
    * @key p68/abs5/satz5 -/
def zertifikat (entspricht : Wertung) (fehltenVonAnfang nichtMehrGegeben : Bool) : Zertifikat :=
  if fehltenVonAnfang then .zuruecknehmen else if nichtMehrGegeben then .widerrufen
  else match entspricht with
    | .ja => .ausstellen
    | .nein => .negativerBescheid
    | .offen => .offen

/-- § 68 Abs 5: War Zertifikat oder Bescheid rechtzeitig (90 Tage nach Abschluss)?
    * @key p68/abs5/satz2 -/
def zertifikatFristGewahrt (abschluss am : Datum) : Wertung :=
  if Datum.lt am abschluss then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.ofTag (abschluss.toTag + 90)) am

/-- Wie bei Gefahr vorzugehen ist. -/
inductive Gefahrreaktion where
  /-- Keine drohende Gefahr: § 69 greift nicht. -/
  | keine
  /-- Maßnahmen nach Abs 1 (Schließung, Stilllegung oder Auflagen) nach dem Ausmaß der Gefährdung. -/
  | massnahmen
  /-- Auch ohne vorausgegangenes Verfahren an Ort und Stelle (Abs 2). -/
  | sofort
  | offen
  deriving DecidableEq, Repr

/-- § 69 Abs 1 und 2: Was darf oder muss das Bundesamt? `drohend`: drohende Gefahr für die Gesundheit; `unmittelbar`: unmittelbar drohende Gefahr.
    * @key p69/abs1/satz1
    * @key p69/abs1/z1
    * @key p69/abs1/z2
    * @key p69/abs2 -/
def gefahrReaktion (drohend unmittelbar : Wertung) : Gefahrreaktion :=
  if unmittelbar = .ja then .sofort
  else match drohend with
    | .ja => .massnahmen
    | .nein => .keine
    | .offen => .offen

/-- Ist die ohne Verfahren getroffene Maßnahme am Tag `heute` noch wirksam? `bescheid`: Tag des schriftlichen Bescheids. Der letzte Tag der zwei Wochen ist `massnahme + 14`.
    Ein Bescheid nach `heute` zählt noch nicht; ein verspäteter Bescheid hält die Sofortmaßnahme nicht, kann aber selbst eine Maßnahme nach Abs 1 verfügen. -/
def massnahmeWirksam (massnahme heute : Datum) (bescheid : Option Datum) : Wertung :=
  if Datum.lt heute massnahme then .offen
  else
    let ende := Datum.ofTag (massnahme.toTag + 14)
    match bescheid with
    | some b => if Datum.lt b massnahme then .offen else rechtzeitigMitOderOhneVerschiebung ende (if Datum.lt heute b then heute else b)
    | none => rechtzeitigMitOderOhneVerschiebung ende heute

/-- § 69a Abs 1 und § 70 Abs 1: Darf jemand als sachkundige Person, Herstellungs- oder Kontrolllaborleiter betraut werden? Nur mit Berufsvorbildung und praktischer Ausbildung; ob sie den Verordnungen
    genügen, ist damit nicht entschieden (`offen`).
    * @key p69a/abs1
    * @key p70/abs1 -/
def betrauung (berufsvorbildung praktischeAusbildung : Bool) : Wertung := if berufsvorbildung && praktischeAusbildung then .offen else .nein

/-- § 71 Abs 1: Muss die beschäftigte Person, die mit Arzneimitteln, Behältnissen oder Herstellungsstoffen in Berührung kommt, unverzüglich melden? Wenn eine der Z 1 bis 3 zutrifft: Krankheit, die die Beschaffenheit beeinflussen kann; Ansteckung ausgesetzt oder Verbreitungsgefahr
    einer anzeigepflichtigen Krankheit; Verdacht darauf.
    * @key p71/abs1/satz1
    * @key p71/abs1/z1
    * @key p71/abs1/z2
    * @key p71/abs1/z3 -/
def krankheitsmeldung (krankheitBeeintraechtigt ansteckungAusgesetzt verdacht : Bool) : Bool := krankheitBeeintraechtigt || ansteckungAusgesetzt || verdacht

/-- § 71 Abs 1 Schlussteil: Darf die Person arbeiten? Ohne Meldegrund ja; mit Meldegrund erst wieder, wenn sich die Leitung durch ein ärztliches Zeugnis überzeugt hat.
    * @key p71/abs1/s1 -/
def darfArbeiten (meldegrund zeugnisUeberzeugt : Bool) : Bool := !meldegrund || zeugnisUeberzeugt

/-- § 71 Abs 2 und 3: Sind die Pflichten der Leitung erfüllt? Ärztliche Untersuchung vor Aufnahme und einmal jährlich, nachweisliche Belehrung zu Beginn.
    * @key p71/abs2
    * @key p71/abs3 -/
def leitungspflichtenErfuellt (untersuchtVorBeginn jaehrlichUntersucht belehrtNachweislich : Bool) : Bool := untersuchtVorBeginn && jaehrlichUntersucht && belehrtNachweislich

/-- Anlass einer Meldung des Vermittlers. -/
inductive Meldeanlass where
  /-- Die Tätigkeit selbst. -/
  | taetigkeit
  /-- Änderung der gemeldeten Daten. -/
  | aenderung
  deriving DecidableEq, Repr

/-- Was zu melden ist. -/
inductive Vermittlermeldung where
  | keine
  /-- Name, Firmenname und Anschrift melden (Satz 1 nennt keine Frist). -/
  | melden
  /-- Unverzüglich melden. -/
  | unverzueglich
  deriving DecidableEq, Repr

/-- § 71a Abs 1: Was muss der Vermittler dem Bundesamt melden? Mit Sitz in Österreich.
    * @key p71a/abs1/satz1
    * @key p71a/abs1/satz2 -/
def vermittlerMeldung (sitzInOesterreich : Bool) : Meldeanlass → Vermittlermeldung
  | .taetigkeit => if sitzInOesterreich then .melden else .keine
  | .aenderung => if sitzInOesterreich then .unverzueglich else .keine

/-- Ergebnis der Registrierung. -/
inductive Registrierung where
  /-- Mit Bescheid zu versagen oder zu löschen. -/
  | versagenOderLoeschen
  | registriert
  /-- Registriert, mit Bestätigung auf Antrag. -/
  | registriertMitBestaetigung
  deriving DecidableEq, Repr

/-- § 71a Abs 2: Registrierung und Bestätigung.
    * @key p71a/abs2/satz1
    * @key p71a/abs2/satz2 -/
def vermittlerRegistrierung (voraussetzungenErfuellt bestaetigungBeantragt : Bool) : Registrierung :=
  if !voraussetzungenErfuellt then .versagenOderLoeschen else if bestaetigungBeantragt then .registriertMitBestaetigung else .registriert

/-- § 94i Abs 5: War die Registrierung eines schon vorher tätigen Vermittlers rechtzeitig (zwei Monate nach Kundmachung am 12. März 2013)? Der 12. Mai 2013 ist ein Sonntag.
    * @key p94i/abs5 -/
def altvermittlerRechtzeitig (registriertAm : Datum) : Wertung := rechtzeitigAvgOderArt5 ⟨2013, 5, 12⟩ registriertAm

/-- Eine Maßnahme ohne Verfahren gilt ohne schriftlichen Bescheid binnen zwei Wochen als aufgehoben: Am 14. Tag wirkt sie noch, danach nicht; ein rechtzeitiger Bescheid hält sie. -/
theorem amg_massnahme_ohne_bescheid_faellt :
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none = .ja ∧ massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none = .nein ∧
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none = .offen ∧ massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 15⟩) = .ja ∧
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 16⟩) = .nein ∧ massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 3, 20⟩) = .ja := by
  decide +kernel

/-- Prüfintervalle und Ankündigung. -/
theorem amg_pruefintervalle :
    pruefintervallJahre true false = 3 ∧ pruefintervallJahre false false = 5 ∧ pruefintervallJahre false true = 2 ∧ pruefintervallJahre true true = 2 ∧
    vorabPruefung true false = true ∧ vorabPruefung false false = false ∧ vorabPruefung false true = true ∧
    ankuendigungPflicht .nein .nein = .ja ∧ ankuendigungPflicht .ja .nein = .nein ∧ ankuendigungPflicht .nein .ja = .nein ∧
    ankuendigungPflicht .offen .nein = .offen := by
  decide

/-- Rechte der Prüfer, Zertifikat und Gefahr. -/
theorem amg_amtshandlungen :
    amtshandlungZulaessig false false true false = true ∧ amtshandlungZulaessig false false false false = false ∧ amtshandlungZulaessig false false false true = true ∧
    amtshandlungZulaessig true false true false = false ∧ amtshandlungZulaessig true true true false = true ∧ probenEntschaedigung true = .nein ∧ probenEntschaedigung false = .offen ∧
    zertifikat .ja false false = .ausstellen ∧ zertifikat .nein false false = .negativerBescheid ∧ zertifikat .offen false false = .offen ∧
    zertifikat .ja true false = .zuruecknehmen ∧ zertifikat .ja false true = .widerrufen ∧ zertifikat .nein true true = .zuruecknehmen ∧
    zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 5, 28⟩ = .ja ∧ zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧ zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    gefahrReaktion .nein .nein = .keine ∧ gefahrReaktion .ja .nein = .massnahmen ∧ gefahrReaktion .ja .ja = .sofort ∧ gefahrReaktion .offen .nein = .offen ∧
    gefahrReaktion .ja .offen = .massnahmen := by
  decide +kernel

/-- Personal und Vermittler. -/
theorem amg_personal_und_vermittler :
    betrauung true true = .offen ∧ betrauung false true = .nein ∧ betrauung true false = .nein ∧ krankheitsmeldung false false false = false ∧
    krankheitsmeldung true false false = true ∧ krankheitsmeldung false true false = true ∧ krankheitsmeldung false false true = true ∧
    darfArbeiten false false = true ∧ darfArbeiten true false = false ∧ darfArbeiten true true = true ∧ leitungspflichtenErfuellt true true true = true ∧
    leitungspflichtenErfuellt false true true = false ∧ leitungspflichtenErfuellt true false true = false ∧ leitungspflichtenErfuellt true true false = false ∧
    vermittlerMeldung false .taetigkeit = .keine ∧ vermittlerMeldung true .taetigkeit = .melden ∧ vermittlerMeldung true .aenderung = .unverzueglich ∧
    vermittlerMeldung false .aenderung = .keine ∧ vermittlerRegistrierung false true = .versagenOderLoeschen ∧ vermittlerRegistrierung true false = .registriert ∧
    vermittlerRegistrierung true true = .registriertMitBestaetigung ∧ altvermittlerRechtzeitig ⟨2013, 5, 10⟩ = .ja ∧ altvermittlerRechtzeitig ⟨2013, 5, 13⟩ = .ja ∧
    altvermittlerRechtzeitig ⟨2013, 5, 14⟩ = .nein := by
  decide +kernel

/-- Randtage: 90. Tag für das Zertifikat, 14. Tag für den Bescheid nach einer Sofortmaßnahme. -/
theorem amg_aufsicht_randtage :
    zertifikatFristGewahrt ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ = .ja ∧ zertifikatFristGewahrt ⟨2027, 3, 3⟩ ⟨2027, 6, 1⟩ = .ja ∧ zertifikatFristGewahrt ⟨2027, 3, 3⟩ ⟨2027, 6, 2⟩ = .nein ∧
    massnahmeWirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ none = .ja ∧ massnahmeWirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ none = .ja ∧ massnahmeWirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ none = .nein ∧
    massnahmeWirksam ⟨2027, 2, 27⟩ ⟨2027, 3, 13⟩ none = .ja ∧ massnahmeWirksam ⟨2027, 2, 27⟩ ⟨2027, 3, 15⟩ none = .offen ∧ massnahmeWirksam ⟨2027, 2, 27⟩ ⟨2027, 3, 16⟩ none = .nein ∧
    massnahmeWirksam ⟨2027, 2, 27⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 15⟩) = .offen ∧
    massnahmeWirksam ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 2⟩) = .ja ∧ massnahmeWirksam ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = .offen := by
  decide +kernel

end AustrianLawLean.AMG.Betriebsaufsicht
