import AustrianLawLean.BAO.Fristen
import AustrianLawLean.GrEStG.Steuerschuld
import AustrianLawLean.GrEStG.Uebergang

/-!
# Grunderwerbsteuer: Die Abgabenerklärung (§ 10 GrEStG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 10 (`NOR40269933`), im RIS
bis 31. 12. 2026; Fassung ab 1. 1. 2027 im Dokument `NOR40273544` (BGBl. I Nr. 97/2025, Verschiebung: § 18 Anm. 1).
Zum Vergleich gelesen: die Fassungen von 2010 (`NOR40025106`), 2013 (`NOR40143653`) und 2024 (`NOR40254512`). Frühere Fassungen wurden nicht gelesen.

Zitate:
* **§ 10 Abs 1 Satz 1 GrEStG** (bis 2026): „Erwerbsvorgänge, die diesem Bundesgesetz unterliegen, sind bis zum 15. Tag des auf den Kalendermonat, in dem die Steuerschuld entstanden ist, zweitfolgenden Monats beim Finanzamt Österreich mit einer Abgabenerklärung anzuzeigen;“
* **§ 10 Abs 1 Satz 2 GrEStG:** „Hierzu sind die in § 9 genannten Personen sowie die Notare, Rechtsanwälte und sonstigen Bevollmächtigten, die beim Erwerb des Grundstückes oder bei Errichtung der Vertragsurkunde über den Erwerb eines Grundstückes oder bei Übertragungen von Anteilen mitgewirkt haben, zur ungeteilten Hand verpflichtet.“
* **§ 10 Abs 1 Satz 3 GrEStG:** „Sind Erwerbsvorgänge von der Besteuerung ausgenommen, ist die Abgabenerklärung bis zum 15. Tag des auf den Kalendermonat, in dem die Steuerschuld entstanden wäre, zweitfolgenden Monats vorzulegen; in den Fällen des § 3 Abs. 1 Z 1 lit. b ist keine Abgabenerklärung vorzulegen.“
* **§ 10 Abs 1 Satz 4 GrEStG:** „Ist über den Erwerbsvorgang eine Schrift (Urkunde, Beschluss, usw.) ausgefertigt worden, so ist sie unter Angabe des im automationsunterstützten Verfahren vergebenen Ordnungsbegriffes (Erfassungsnummer) dem Finanzamt Österreich in Abschrift zu übermitteln.“
* **§ 10 Abs 1 Satz 5 GrEStG:** „Diese Verpflichtungen entfallen insgesamt bei Erwerbsvorgängen, für die gemäß § 11 eine Selbstberechnung der Steuer erfolgt.“
* **§ 10 Abs 1a GrEStG:** »bis zum 15. Tag des auf den Kalendermonat, in dem das Europäische Nachlasszeugnis ausgestellt wurde, zweitfolgenden Monats« (Wortlaut in `NOR40269933`).
* **§ 10 Abs 2 Satz 1 und 2 GrEStG:** „Die Abgabenerklärung ist durch einen Parteienvertreter im Sinne des § 11 vorzulegen und elektronisch zu übermitteln. In den Fällen des § 3 Abs. 1 Z 4 und 5 kann die Abgabenerklärung auch durch die in § 9 genannten Personen vorgelegt und elektronisch übermittelt werden.“
* **§ 10 Abs 2 Satz 5 GrEStG:** „Abweichend von Abs. 1 ist die Schrift nur über Verlangen der Abgabenbehörde vorzulegen;“
* **§ 10 Abs 3 GrEStG:** „Eine Abgabenerklärung (Abs. 1) ist bis zum 15. Tag des auf den Kalendermonat, in dem die Leistung gewährt wird, zweitfolgenden Monats jedenfalls dann vorzulegen, wenn“ (Z 1 bis 3: zusätzliche Leistungen, Leistungen für den Verzicht auf den Erwerb, Leistungen eines anderen an den Veräußerer).
* **§ 10 Abs 1 Satz 3 GrEStG ab 2027** (`NOR40273544`): „Diese Verpflichtung entfällt, wenn eine Selbstberechnung (§ 11) der Steuer erfolgt oder bei Anwendung der Befreiung gemäß § 3 Abs. 1 Z 1 lit. b.“
* **§ 108 Abs 3 BAO** (`NOR12043881`, siehe `BAO/Fristen`): Fällt das Fristende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist der nächste andere Tag der letzte Tag.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §10“ (0 Treffer), VfGH (1 Treffer, G 202/2014 vom 20. 11. 2014: Individualantrag gegen § 10 Abs 2 und
§ 11 Abs 1 als unzulässig zurückgewiesen, keine Aussage zur Sache), OGH aus der Vorbereitung (§ 10: 3 Treffer, RS0060927, RS0060940, RS0060919; alle zu Steuerbarkeit und Bauherrn, nicht zur Erklärung).
Keine davon trägt zu § 10 bei.

## Spannungen

**Wortlautfragen:**
* Abs 3 verlangt die Erklärung bei zusätzlichen Leistungen »jedenfalls«, Abs 1 Satz 5 lässt »diese Verpflichtungen« bei Selbstberechnung »insgesamt« entfallen. Ob die
  Zusatzleistung trotz Selbstberechnung eigens zu erklären ist, sagt der Text nicht eindeutig (`zusatzleistungPflicht` bleibt offen). In der Fassung ab 2027 steht
  »jedenfalls« nicht mehr.
* Abs 1 Satz 4 verlangt die Abschrift der Schrift, Abs 2 Satz 5 nur auf Verlangen (»Abweichend von Abs. 1«). Das Modul rechnet Satz 5 für die elektronische Erklärung.

## Befunde

* **Gleicher Tag in beiden Fassungen (`fristtag_nicht_von_der_fassung_abhaengig`):** Die Frist ist in beiden Fassungen der 15. Tag des zweitfolgenden Monats; die
  Fassung ändert sie nicht, nur das Übrige.
* **Freie Endtage rücken (`erklaerung_beispiele`):** Schuld im November 2026: der 15. Jänner 2027 ist ein Freitag. Schuld im März 2026: der 15. Mai 2026 (Freitag);
  Schuld im Juni 2026: der 15. August 2026 ist Samstag und Feiertag, die Frist endet am 17. August.
* **Ausgenommen heißt nicht frei von der Erklärung (`befreit_bleibt_erklaerungspflichtig`):** Nur die Befreiung des § 3 Abs 1 Z 1 lit b und die
  Selbstberechnung entbinden.
* **Europäisches Nachlasszeugnis zählt ab der Ausstellung (`nachlasszeugnis_statt_einantwortung`).**

**Annahmen:** Der Kalender ist Eingabe. § 108 Abs 3 BAO wird auf die Erklärungsfrist angewendet. Vor dem 1. Jänner 2010 liegende Ereignisse bleiben offen (älteste
gelesene Fassung 2010), Nachlasszeugnisse vor dem 1. Jänner 2024 ebenso (§ 18 Abs 2u).

## Nicht modelliert

* § 10 Abs 1 Satz 1 Halbsatz 2 und Abs 4 nF: Angaben in der Erklärung (Sozialversicherungs- oder Steuernummer, Art des Vorgangs), Formerfordernisse.
* § 10 Abs 2 Satz 3, 4 und 6: Urkundenarchiv, Zugriffscode, Verordnungsermächtigung.
* § 10 Abs 3 nF: Zustellungsbevollmächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 GrEStG (Abgabenerklärung: Frist, Verpflichtete, Selbstberechnung, Zusatzleistungen), § 108 Abs 3 BAO | `fristtag_nicht_von_der_fassung_abhaengig`, `befreit_bleibt_erklaerungspflichtig`, `nachlasszeugnis_statt_einantwortung`, `erklaerung_beispiele`

namespace AustrianLawLean.GrEStG.Erklaerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.GrEStG.Steuerschuld (Entstehung Vorgang entstehung)
open AustrianLawLean.GrEStG.Uebergang (Fassung verfahrensfassung)

/-- Wovon die Frist zählt. -/
inductive Anlass where
  /-- Die Steuerschuld (auch: die Schuld, die bei Befreiung entstanden wäre, § 10 Abs 1 Satz 3). -/
  | steuerschuld (v : Vorgang)
  /-- Europäisches Nachlasszeugnis ohne inländisches Verlassenschaftsverfahren (§ 10 Abs 1a). -/
  | nachlasszeugnis (ausgestellt : Datum)
  /-- Zusätzliche Leistung nach § 10 Abs 3 Z 1 bis 3. -/
  | zusatzleistung (gewaehrt : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis einer Fristfrage. -/
inductive Frist where
  /-- Die Frist endet am Tag `t`. -/
  | bis (t : Tag)
  /-- Keine Frist läuft: die Steuerschuld ist noch nicht entstanden. -/
  | laeuftNicht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- 15. Tag des auf den Monat von `d` zweitfolgenden Monats. -/
def zweitfolgender15 (d : Datum) : Datum :=
  let p := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 2
  ⟨p.jahr, p.monat, 15⟩

/-- Ende am 15. Tag des zweitfolgenden Monats, verschoben nach § 108 Abs 3 BAO (dieselben Tage nennt § 210 Abs 3 BAO). -/
def fristtag (k : Kalender) (d : Datum) : Tag :=
  BAO.Fristen.fristEnde k (.tage 0) (zweitfolgender15 d)

private def abJahr (k : Kalender) (S d : Datum) : Frist :=
  if Datum.lt d S then .offen else .bis (fristtag k d)

/-- Die Erklärungsfrist (§ 10 Abs 1, 1a und 3; Abs 2 nF).
    @key 10004531/p10/abs1/satz1, 10004531/p10/abs1/satz3, 10004531/p10/abs1a, 10004531/p10/abs3/satz1 -/
def erklaerungsFrist (k : Kalender) : Anlass → Frist
  | .steuerschuld v =>
    match entstehung v with
    | .am d => abJahr k ⟨2010, 1, 1⟩ d
    | .nochNicht => .laeuftNicht
    | .offen => .offen
  | .nachlasszeugnis a => abJahr k ⟨2024, 1, 1⟩ a
  | .zusatzleistung g => abJahr k ⟨2010, 1, 1⟩ g

/-- Befund: Ist die Steuerschuld entstanden, hängt das Fristende nur von ihrem Monat ab, nicht von der Fassung der §§ 10 bis 16: beide nennen
    denselben Tag. -/
theorem fristtag_nicht_von_der_fassung_abhaengig (k : Kalender) (j m a b : Nat) :
    fristtag k ⟨j, m, a⟩ = fristtag k ⟨j, m, b⟩ := rfl

/-- Befund (§ 10 Abs 1a): Beim Nachlasszeugnis zählt dessen Ausstellungsmonat. -/
theorem nachlasszeugnis_statt_einantwortung :
    erklaerungsFrist kalender2026 (.nachlasszeugnis ⟨2026, 3, 20⟩) = .bis (tagNr 2026 5 15) ∧
    erklaerungsFrist kalender2026 (.nachlasszeugnis ⟨2023, 12, 31⟩) = .offen := by
  decide

/-- Nicht-Leerheit: Frist über den Jahreswechsel (Schuld November 2026: 15. Jänner 2027; Dezember 2026: 15. Februar 2027), freier Endtag
    (Juni 2026: 17. August), Zusatzleistung, ungeklärte und alte Fälle. -/
theorem erklaerung_beispiele :
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2026, 11, 30⟩)) = .bis (tagNr 2027 1 15) ∧
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2026, 12, 1⟩)) = .bis (tagNr 2027 2 15) ∧
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2026, 6, 30⟩)) = .bis (tagNr 2026 8 17) ∧
    erklaerungsFrist kalender2026 (.zusatzleistung ⟨2026, 3, 2⟩) = .bis (tagNr 2026 5 15) ∧
    erklaerungsFrist kalender2026 (.steuerschuld (.genehmigungspflichtig none)) = .laeuftNicht ∧
    erklaerungsFrist kalender2026 (.steuerschuld (.erbanfall (some ⟨2013, 1, 1⟩))) = .offen ∧
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2009, 12, 31⟩)) = .offen := by
  decide

/-- Grenztage der gelesenen Fassungen: Steuerschuld und Zusatzleistung ab dem 1. Jänner 2010, Nachlasszeugnis ab dem 1. Jänner 2024. -/
theorem erklaerung_lesegrenzen :
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2010, 1, 1⟩)) ≠ .offen ∧
    erklaerungsFrist kalender2026 (.zusatzleistung ⟨2010, 1, 1⟩) ≠ .offen ∧
    erklaerungsFrist kalender2026 (.zusatzleistung ⟨2009, 12, 31⟩) = .offen ∧
    erklaerungsFrist kalender2026 (.nachlasszeugnis ⟨2024, 1, 1⟩) ≠ .offen := by
  decide

/-! ## Pflicht und Verpflichtete -/

/-- § 10 Abs 1 Satz 3 und 5: Muss erklärt werden? Die Befreiung des § 3 Abs 1 Z 1 lit b und die Selbstberechnung entbinden; die Befreiung an sich
    nicht. Sind die Angaben zur Selbstberechnung unrichtig, leben die Pflichten wieder auf (§ 11 Abs 3 Satz 2, `GrEStG/Selbstberechnung`).
    @key 10004531/p10/abs1/satz3, 10004531/p10/abs1/satz5 -/
def erklaerungPflicht (befreitZ1b selbstberechnet : Bool) : Bool := !befreitZ1b && !selbstberechnet

/-- Befund: Eine Befreiung außerhalb des § 3 Abs 1 Z 1 lit b lässt die Erklärungspflicht bestehen. -/
theorem befreit_bleibt_erklaerungspflichtig :
    erklaerungPflicht false false = true ∧ erklaerungPflicht true false = false ∧ erklaerungPflicht false true = false := by
  decide

/-- § 10 Abs 3: Erklärung der zusätzlichen Leistung. In der alten Fassung steht »jedenfalls« neben dem Entfall bei Selbstberechnung, daher offen;
    in der neuen entfällt sie nach Abs 1 bei Selbstberechnung. Ohne Fassung (Grenzfall 2026/2027) ist das Ergebnis bei Selbstberechnung offen.
    @key 10004531/p10/abs3/z1, 10004531/p10/abs3/z2, 10004531/p10/abs3/z3 -/
def zusatzleistungPflicht (f : Option Fassung) (selbstberechnet : Bool) : Wertung :=
  if !selbstberechnet then .ja
  else match f with
    | some .neuAb2027 => .nein
    | some .alt => .offen
    | none => .offen

/-- Befund: Ohne Selbstberechnung ist die Zusatzleistung immer zu erklären; mit ihr entscheidet nur die neue Fassung. -/
theorem zusatzleistung_beispiele :
    zusatzleistungPflicht (some .alt) false = .ja ∧ zusatzleistungPflicht (some .alt) true = .offen ∧
    zusatzleistungPflicht (some .neuAb2027) true = .nein ∧ zusatzleistungPflicht none true = .offen := by
  decide

/-- Wer am Erwerb mitgewirkt hat oder nach § 9 beteiligt ist. -/
inductive Person where
  /-- Eine in § 9 genannte Person. -/
  | steuerschuldnerin
  /-- Notariat, Rechtsanwaltschaft oder sonstige Bevollmächtigte mit der Angabe, ob sie beim Erwerb oder bei der Urkunde mitgewirkt haben. -/
  | bevollmaechtigte (mitgewirkt : Bool)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 2: Zur ungeteilten Hand zur Erklärung verpflichtet; `none`: der Satz nennt die Person nicht.
    @key 10004531/p10/abs1/satz2 -/
def verpflichtet : Person → Option Bool
  | .steuerschuldnerin => some true
  | .bevollmaechtigte m => if m then some true else none
  | .andere => none

/-- § 10 Abs 2 Satz 1 und 2: Wer darf die Erklärung übermitteln? Parteienvertreter (Rechtsanwälte und Notare); die Personen des § 9 nur bei den
    Befreiungen des § 3 Abs 1 Z 4 und 5.
    @key 10004531/p10/abs2/satz1, 10004531/p10/abs2/satz2 -/
def darfUebermitteln (p : Person) (parteienvertretung befreitZ4oder5 : Bool) : Bool :=
  parteienvertretung || (p == .steuerschuldnerin && befreitZ4oder5)

/-- Nicht-Leerheit: Verpflichtete und Befugte. -/
theorem uebermittlung_beispiele :
    verpflichtet .steuerschuldnerin = some true ∧ verpflichtet (.bevollmaechtigte true) = some true ∧
    verpflichtet (.bevollmaechtigte false) = none ∧ verpflichtet .andere = none ∧
    darfUebermitteln .steuerschuldnerin false false = false ∧ darfUebermitteln .steuerschuldnerin false true = true ∧
    darfUebermitteln .andere true false = true ∧ darfUebermitteln .andere false true = false := by
  decide

/-- § 10 Abs 1 Satz 4 und Abs 2 Satz 5: Ist die Schrift in Abschrift vorzulegen? Bei der elektronischen Erklärung nur auf Verlangen; die
    Erfassungsnummer steht auf der Schrift.
    @key 10004531/p10/abs1/satz4, 10004531/p10/abs2/satz5 -/
def schriftVorzulegen (schriftAusgefertigt verlangt : Bool) : Bool := schriftAusgefertigt && verlangt

/-- Nicht-Leerheit: nur bei ausgefertigter Schrift und Verlangen. -/
theorem schrift_beispiele :
    schriftVorzulegen true true = true ∧ schriftVorzulegen true false = false ∧ schriftVorzulegen false true = false := by
  decide

/-! @nicht-modelliert 10004531/p10/abs2/satz3: Einstellen der Urkunde in ein Urkundenarchiv; technisches Verfahren.
    @nicht-modelliert 10004531/p10/abs2/satz4: Lesezugriff der Abgabenbehörden auf die Urkunden.
    @nicht-modelliert 10004531/p10/abs2/satz6: Verordnungsermächtigung. -/

end AustrianLawLean.GrEStG.Erklaerung
