import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsüberprüfung, Maßnahmen bei Gefahr, Personal und Arzneimittelvermittler (§§ 67 bis 71a, 94i Abs 5 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer 10010441), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 67 (`NOR40256836`), § 68 (`NOR40256837`), § 69 (`NOR40256838`), § 69a
(`NOR40071275`), § 70 (`NOR40068836`), § 71 (`NOR40027572`), § 71a (`NOR40148028`), § 94i (`NOR40153271`).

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

Nicht abgefragt.

## Spannungen

Keine gefunden.

## Annahmen

* **Zwei Wochen (§ 69 Abs 2):** Fällt das Ende auf einen freien Tag, ist offen, ob es rückt; „als aufgehoben gilt“ tritt mit Ablauf der Frist ein.
* **Betrieb mit mehreren Tätigkeiten:** Es gilt das kürzeste Prüfintervall.
* **Bescheid:** zählt mit dem Tag seiner Erlassung.

## Nicht modelliert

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

/-- § 68 Abs 3: Gebührt Entschädigung für amtlich gezogene Proben?
    * @key p68/abs3 -/
def probenEntschaedigung : Bool := false

/-- § 68 Abs 5: Was folgt aus einer Überprüfung? `entspricht`: Der Betrieb entspricht Abschnitt, Verordnungen und Bewilligung. Innerhalb von 90 Tagen Zertifikat oder Bescheid.
    * @key p68/abs5/satz1
    * @key p68/abs5/satz2
    * @key p68/abs5/satz3 -/
def zertifikat (entspricht : Wertung) : Wertung := entspricht

/-- § 68 Abs 5: War Zertifikat oder Bescheid rechtzeitig (90 Tage nach Abschluss)?
    * @key p68/abs5/satz1 -/
def zertifikatFristGewahrt (abschluss am : Datum) : Wertung :=
  if Datum.lt am abschluss then .offen else rechtzeitigMitOderOhneVerschiebung (Datum.ofTag (abschluss.toTag + 90)) am

/-- § 68 Abs 5 Satz 4 und 5: Ist das Zertifikat zurückzunehmen oder zu widerrufen?
    * @key p68/abs5/satz4
    * @key p68/abs5/satz5 -/
def zertifikatEntziehen (fehltenVonAnfang nichtMehrGegeben : Bool) : Bool := fehltenVonAnfang || nichtMehrGegeben

/-- Welche Maßnahme. -/
inductive Massnahme where
  /-- Schließung, Stilllegung oder sonstige Verhinderung (Z 1). -/
  | schliessungOderStilllegung
  /-- Auflagen (Z 2). -/
  | auflagen
  deriving DecidableEq, Repr

/-- § 69 Abs 1: Bei drohender Gefahr ist entsprechend dem Ausmaß eine der Maßnahmen zu verfügen; welche, entscheidet das Ausmaß. Ohne drohende Gefahr greift § 69 nicht.
    * @key p69/abs1/satz1
    * @key p69/abs1/z1
    * @key p69/abs1/z2 -/
def massnahmeMoeglich (drohendeGefahr : Wertung) (_ : Massnahme) : Wertung := drohendeGefahr

/-- § 69 Abs 2: Darf ohne vorausgegangenes Verfahren an Ort und Stelle gehandelt werden? Bei unmittelbar drohender Gefahr.
    * @key p69/abs2 -/
def sofortOhneVerfahren (unmittelbarDrohend : Wertung) : Wertung := unmittelbarDrohend

/-- Ist die ohne Verfahren getroffene Maßnahme am Tag `heute` noch wirksam? `bescheid`: Tag des schriftlichen Bescheids. Der letzte Tag der zwei Wochen ist `massnahme + 14`. -/
def massnahmeWirksam (massnahme heute : Datum) (bescheid : Option Datum) : Wertung :=
  if Datum.lt heute massnahme then .offen
  else
    let ende := Datum.ofTag (massnahme.toTag + 14)
    match bescheid with
    | some b => oder (rechtzeitigAvgOderArt5 ende b) (if Datum.lt b massnahme then .offen else .nein)
    | none => match rechtzeitigAvgOderArt5 ende heute with
        | .ja => .ja
        | .nein => .nein
        | .offen => .offen

/-- § 69a Abs 1 und § 70 Abs 1: Darf jemand als sachkundige Person, Herstellungs- oder Kontrolllaborleiter betraut werden? Nur mit Berufsvorbildung und praktischer Ausbildung; ob sie den Verordnungen
    genügen, ist damit nicht entschieden (`offen`).
    * @key p69a/abs1
    * @key p70/abs1 -/
def betrauung (berufsvorbildung praktischeAusbildung : Bool) : Wertung := if berufsvorbildung && praktischeAusbildung then .offen else .nein

/-- § 71 Abs 1: Muss die beschäftigte Person unverzüglich melden? Wenn eine der Z 1 bis 3 zutrifft: Krankheit, die die Beschaffenheit beeinflussen kann; Ansteckung ausgesetzt oder Verbreitungsgefahr
    einer anzeigepflichtigen Krankheit; Verdacht darauf.
    * @key p71/abs1/satz1
    * @key p71/abs1/z1
    * @key p71/abs1/z2
    * @key p71/abs1/z3 -/
def krankheitsmeldung (krankheitBeeintraechtigt ansteckungAusgesetzt verdacht : Bool) : Bool := krankheitBeeintraechtigt || ansteckungAusgesetzt || verdacht

/-- § 71 Abs 1 Schlussteil: Darf die Person wieder arbeiten? Erst wenn die Leitung sich durch ein ärztliches Zeugnis überzeugt hat.
    * @key p71/abs1/s1 -/
def wiederaufnahme (zeugnisUeberzeugt : Bool) : Bool := zeugnisUeberzeugt

/-- § 71 Abs 2: Ist die ärztliche Untersuchung erfüllt? Vor Aufnahme und danach einmal jährlich; `untersuchtVorBeginn`, `jaehrlich`.
    * @key p71/abs2 -/
def untersuchungErfuellt (untersuchtVorBeginn jaehrlichUntersucht : Bool) : Bool := untersuchtVorBeginn && jaehrlichUntersucht

/-- § 71 Abs 3: Nachweisliche Belehrung zu Beginn des Dienstverhältnisses.
    * @key p71/abs3 -/
def belehrungErfuellt (zuBeginnNachweislich : Bool) : Bool := zuBeginnNachweislich

/-- § 71a Abs 1: Muss sich der Vermittler beim Bundesamt melden? Mit Sitz in Österreich.
    * @key p71a/abs1/satz1
    * @key p71a/abs1/satz3
    * @key p71a/abs1/satz4 -/
def vermittlerMeldung (sitzInOesterreich : Bool) : Bool := sitzInOesterreich

/-- § 71a Abs 1 Satz 2: Muss eine Änderung der Daten unverzüglich gemeldet werden?
    * @key p71a/abs1/satz2 -/
def vermittlerAenderung (sitzInOesterreich datenGeaendert : Bool) : Bool := sitzInOesterreich && datenGeaendert

/-- § 71a Abs 2: Ist die Registrierung zu versagen oder zu löschen? Wenn die Voraussetzungen fehlen oder nachträglich weggefallen sind.
    * @key p71a/abs2/satz2 -/
def vermittlerRegistrierungAblehnen (voraussetzungenErfuellt : Bool) : Bool := !voraussetzungenErfuellt

/-- § 71a Abs 2 Satz 1: Eine Bestätigung über die Registrierung gibt es auf Antrag.
    * @key p71a/abs2/satz1 -/
def bestaetigungAufAntrag (registriert antrag : Bool) : Bool := registriert && antrag

/-- § 94i Abs 5: War die Registrierung eines schon vorher tätigen Vermittlers rechtzeitig (zwei Monate nach Kundmachung am 12. März 2013)? Der 12. Mai 2013 ist ein Sonntag.
    * @key p94i/abs5 -/
def altvermittlerRechtzeitig (registriertAm : Datum) : Wertung := rechtzeitigAvgOderArt5 ⟨2013, 5, 12⟩ registriertAm

/-- Eine Maßnahme ohne Verfahren gilt ohne schriftlichen Bescheid binnen zwei Wochen als aufgehoben: Am 14. Tag wirkt sie noch, danach nicht; ein rechtzeitiger Bescheid hält sie. -/
theorem amg_massnahme_ohne_bescheid_faellt :
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none = .ja ∧ massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none = .nein ∧
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none = .offen ∧ massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 15⟩) = .ja ∧
    massnahmeWirksam ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 16⟩) = .nein := by
  decide +kernel

/-- Prüfintervalle und Ankündigung. -/
theorem amg_pruefintervalle :
    pruefintervallJahre true false = 3 ∧ pruefintervallJahre false false = 5 ∧ pruefintervallJahre false true = 2 ∧ pruefintervallJahre true true = 2 ∧
    vorabPruefung true false = true ∧ vorabPruefung false false = false ∧ vorabPruefung false true = true ∧
    ankuendigungPflicht .nein .nein = .ja ∧ ankuendigungPflicht .ja .nein = .nein ∧ ankuendigungPflicht .nein .ja = .nein ∧
    ankuendigungPflicht .offen .nein = .offen := by
  decide

/-- Rechte der Prüfer, Zertifikat und Fristen. -/
theorem amg_amtshandlungen :
    amtshandlungZulaessig false false true false = true ∧ amtshandlungZulaessig false false false false = false ∧ amtshandlungZulaessig false false false true = true ∧
    amtshandlungZulaessig true false true false = false ∧ amtshandlungZulaessig true true true false = true ∧ probenEntschaedigung = false ∧
    zertifikat .ja = .ja ∧ zertifikat .nein = .nein ∧ zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 5, 28⟩ = .ja ∧ zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧
    zertifikatFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ zertifikatEntziehen false true = true ∧ zertifikatEntziehen true false = true ∧
    zertifikatEntziehen false false = false ∧ massnahmeMoeglich .nein .auflagen = .nein ∧ massnahmeMoeglich .ja .schliessungOderStilllegung = .ja ∧
    sofortOhneVerfahren .nein = .nein ∧ sofortOhneVerfahren .ja = .ja := by
  decide +kernel

/-- Personal und Vermittler. -/
theorem amg_personal_und_vermittler :
    betrauung true true = .offen ∧ betrauung false true = .nein ∧ betrauung true false = .nein ∧ krankheitsmeldung false false false = false ∧
    krankheitsmeldung true false false = true ∧ krankheitsmeldung false true false = true ∧ krankheitsmeldung false false true = true ∧
    wiederaufnahme false = false ∧ wiederaufnahme true = true ∧ untersuchungErfuellt true true = true ∧ untersuchungErfuellt false true = false ∧
    untersuchungErfuellt true false = false ∧ belehrungErfuellt false = false ∧ belehrungErfuellt true = true ∧ vermittlerMeldung false = false ∧
    vermittlerMeldung true = true ∧ vermittlerAenderung true true = true ∧ vermittlerAenderung false true = false ∧ vermittlerAenderung true false = false ∧
    vermittlerRegistrierungAblehnen true = false ∧ vermittlerRegistrierungAblehnen false = true ∧ bestaetigungAufAntrag true true = true ∧
    bestaetigungAufAntrag false true = false ∧ bestaetigungAufAntrag true false = false ∧ altvermittlerRechtzeitig ⟨2013, 5, 10⟩ = .ja ∧
    altvermittlerRechtzeitig ⟨2013, 5, 12⟩ = .ja ∧ altvermittlerRechtzeitig ⟨2013, 5, 13⟩ = .ja ∧ altvermittlerRechtzeitig ⟨2013, 5, 14⟩ = .nein := by
  decide +kernel

end AustrianLawLean.AMG.Betriebsaufsicht
