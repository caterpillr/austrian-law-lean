import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirGVBG.Vorrueckung

/-!
# G-VBG 2012 Tirol: Zulagen und besondere Vergütungen (§§ 46, 48, 49, 55, 55a, 55b, 57, 58, 68, 68a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
27. Dezember 2026. § 46 `LTI40053708` (seit 1. Juli 2026), § 48 `LTI40048681` (seit 1. Jänner 2023), § 49 `LTI40041544`
(seit 1. Jänner 2019), § 55 `LTI40051658` und § 55a `LTI40051659` (beide seit 1. Jänner 2025), § 55b `LTI40049422`
(seit 1. Oktober 2023), § 57 `LTI40047123` (seit 1. Jänner 2022), § 58 `LTI40051660`, § 68 `LTI40051661` und § 68a
`LTI40051685` (alle seit 1. Jänner 2025), § 106 `LTI40051665`, § 112 `LTI40051686`,
§ 113 `LTI40051669`, § 114 `LTI40051670`, § 53 `LTI40047121`, § 52 `LTI40051657`, § 121 `LTI40052241`.
§ 121: Für die Berufe des 8. Abschnitts (`TirGVBG.Vorrueckung.achterAbschnitt`) gelten §§ 46, 58, 68 und 68a nicht.
§ 106 Abs 3, § 112 Abs 3 (auch über § 113) und § 114 Abs 2: Pädagogischen Fachkräften, Assistenz- und Schulassistenzkräften
und Freizeitpädagogen gebühren die Zulagen nach §§ 47, 58, 68 und 68a nicht (Eingabe `kinderUndSchule`).
§ 52 Abs 10: Für Ärzte an Krankenanstalten sind Sonn- und Feiertagsvergütung samt Zulage und die Vergütung nach § 55b keine
Nebengebühren.

**§ 46 G-VBG:** Abs 1 Verwaltungsdienstzulage 261,5 Euro in den Gruppen p1 bis p5, e, d, c, b (Stufen 1 bis 20) und in a
bis Stufe 7, 324,4 Euro ab Stufe 8 der Gruppe a. Abs 2 Pflegedienstzulage „a) für Vertragsbedienstete des gehobenen
medizinisch-technischen Dienstes und des medizinisch-technischen Fachdienstes 210,0 Euro“, für Krankenpflege und
Hebammen 210,0 Euro „bis zur Entlohnungsstufe 9 der Entlohnungsgruppe b bzw. bis zur Entlohnungsstufe 8 der
Entlohnungsgruppe c“, darüber 252,2 Euro, für die Sanitätshilfsdienste 80,1 Euro. Abs 4 „zwölfmal jährlich in der Höhe
von 6,5 v. H.“

**§ 48 G-VBG:** Abs 2 „für jedes Kind, für das Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967 bezogen wird“;
Abs 3 erwerbsunfähige Kinder, wenn weder Kind noch Ehegatte Einkünfte haben, „die den Betrag nach § 5 Abs. 2 erster Satz
des Allgemeinen Sozialversicherungsgesetzes monatlich übersteigen.“ Abs 4 „gebührt die Kinderzulage nur der Person, deren
Haushalt das Kind angehört. Hierbei geht der früher entstandene Anspruch dem später entstandenen vor. Bei gleichzeitigem
Entstehen der Ansprüche geht der Anspruch der älteren Person vor.“ Abs 6 Meldung „binnen einem Monat“; Abs 7 bei
verspäteter Meldung erst „mit dem der Meldung nächstfolgenden Monatsersten oder, wenn die Meldung an einem Monatsersten
erstattet wurde, mit diesem Tag.“

**§ 49 G-VBG:** „gebührt der ihrer Wochendienstzeit entsprechende Teil des Monatsentgeltes, der Kinderzulage“.

**§ 55 G-VBG:** Abs 2 „bis einschließlich der achten Stunde 100 v. H. und ab der neunten Stunde 200 v. H. der
Grundvergütung.“ Abs 3 bei turnusmäßiger Einteilung mit Ersatzruhe „gilt der Dienst an dem Sonn- und Feiertag als
Werktagsdienst.“ Abs 4 „Sonn- und Feiertagszulage im Ausmaß von 0,18 v. H.“; die Grundvergütung steht in § 53 Abs 3:
„durch die Teilung des Monatsentgeltes durch die 4,33fache Anzahl“.

**§ 55a G-VBG:** Zulage „in der Höhe von 1,25 v. H.“; Abs 2 „mindestens sechs Stunden seiner dienstlichen Tätigkeit
nachgeht.“ **§ 55b:** „innerhalb eines Zeitraumes von 72 Stunden vor dessen Beginn angeordnet wird“, „0,86 v. H.“
**§ 57 Abs 4:** „25 v. H. der Überstundenvergütung nach § 53 Abs. 7“; § 53 Abs 7 teilt das Monatsentgelt durch 173,2.
**§ 58 Abs 2:** „darf 50 v. H dieses Betrages nicht übersteigen.“ **§ 68:** Abs 2 „darf dieses Gehalt nicht übersteigen.“,
Abs 3 „im Ausmaß von bis zu 50 v. H. der Leiterzulage“, Abs 4 „Die gleichzeitige Gewährung einer Leiterzulage und einer
Funktionszulage nach § 68a ist nicht zulässig.“ **§ 68a Abs 2:** „darf dieses Gehalt nicht übersteigen.“

„Gehalt V/2“ steht unten für das Gehalt eines Beamten der Allgemeinen Verwaltung der Dienstklasse V, Gehaltsstufe 2; seine
Höhe ist Eingabe. Beträge sind in Cent.

**Geltungsbereich (§ 1 G-VBG):** vorausgesetzt, nicht geprüft.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Rechtssätzen (Norm) der Justiz und des LVwG nach § 48 und nach dem Gesetz insgesamt:
keine Treffer.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung geben die Funktionen `none` (§ 46: 1. Juli 2026; § 48: 1. Jänner 2023;
§§ 55, 55a, 58, 68, 68a: 1. Jänner 2025; § 55b: 1. Oktober 2023; § 57 Abs 4: 1. Jänner 2022). Frühere Beträge sind nicht
modelliert.

## Befunde

* **Wer die Kinderzulage bekommt, entscheidet zuerst der Haushalt (`haushalt_vor_alter`):** Hat nur eine der beiden Personen
  das Kind im Haushalt, gebührt ihr die Zulage, auch wenn die andere älter ist oder früher anspruchsberechtigt war.
* **Ohne Haushalt bei beiden sagt das Gesetz nichts (`kinderzulage_ohne_haushalt_offen`).**
* **Eingeteilter Turnusdienst am Sonntag bringt keine Vergütung, der Einsatz in der Ersatzruhe schon
  (`turnus_ohne_verguetung`, `ersatzruhe_gilt_als_sonntagsdienst`):** Wer während der Ersatzruhe herangezogen wird, wird wie
  für einen Sonntagsdienst vergütet. Ob außerhalb des Turnus neben der
  Vergütung auch die Zulage nach Abs 4 gebührt, sagt der Wortlaut nicht klar (`zulageZusaetzlich` ist offen).

## Nicht modelliert

* § 157 Abs 5 (Verzicht auf die Verwaltungsdienstzulage zugunsten einer Pensionsvorsorge).
* § 157 Abs 7 (befristete Zulage für Gesundheits- und Sozialbetreuungsberufe durch Verordnung; dem Satz im RIS-Text fehlt das
  Zeitwort).
* §§ 132, 133 (SEG-Zulage und besondere Zuwendungen im 8. Abschnitt), § 109 (Überstunden in der Kinderbetreuung).
* § 46 Abs 3 (Funktions-Ausbildungszulage: Höhe durch den Gemeinderat), § 47 (besondere Zulage durch Verordnung), § 48 Abs 1
  Satz 2 (Höhe nach den Vorschriften für Landesbedienstete; der Betrag ist Eingabe) und Abs 5 (Haushaltszugehörigkeit).
* §§ 54, 56, 59 bis 63 (Pauschalvergütungen und Zulagen, deren Höhe die Gemeinde festsetzt), § 57 Abs 1 bis 3.
* §§ 52 Abs 2 bis 4 (Pauschalierung), § 53 und §§ 65 bis 66 (Überstunden, Jubiläumszuwendung, Treueabgeltung,
  Sonderzahlung).
* @nicht-modelliert 20000488/p46/abs3: Funktions-Ausbildungszulage: Höhe setzt die Gemeinde fest.
* @nicht-modelliert 20000488/p48/abs1/satz2: Höhe nach den Vorschriften für Landesbedienstete: Eingabe.
* @nicht-modelliert 20000488/p48/abs5: Haushaltszugehörigkeit: Eingabe.
* @nicht-modelliert 20000488/p55/abs5: Verweis auf § 53 Abs 6 (Abrechnung je Kalendermonat).
* @nicht-modelliert 20000488/p57/abs1: Dienststellenbereitschaft: Höhe nicht bestimmt.
* @nicht-modelliert 20000488/p57/abs2: Wohnungsbereitschaft: Höhe nicht bestimmt.
* @nicht-modelliert 20000488/p57/abs3: Rufbereitschaft: Höhe nicht bestimmt.
* @nicht-modelliert 20000488/p58/abs1: Ermessen.
* @nicht-modelliert 20000488/p68/abs1: Voraussetzung ist eine Wertung, Gewährung ist Ermessen.
* @nicht-modelliert 20000488/p68/abs2/satz2: Bemessung nach Mitarbeiterzahl und Verantwortung: Ermessen.
* @nicht-modelliert 20000488/p68/abs4/satz1: Neubemessung bei wesentlicher Änderung.
* @nicht-modelliert 20000488/p68a/abs1: Voraussetzung ist eine Wertung, Gewährung ist Ermessen.
* @nicht-modelliert 20000488/p68a/abs2/satz2: Bemessung nach der Verantwortung: Ermessen.
* @nicht-modelliert 20000488/p68a/abs3/satz1: Neubemessung bei wesentlicher Änderung.
-/

-- Modultabelle: §§ 46, 48, 49, 55 bis 58, 68, 68a G-VBG 2012 Tirol: Zulagen und Kinderzulage | `pflegezulage_stufengrenzen`, `vdz_sprung_a`

namespace AustrianLawLean.TirGVBG.Zulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Verwaltungsdienstzulage und Pflegedienstzulage (§ 46) -/

/-- Entlohnungsgruppen der Schemata I und II. -/
inductive Gruppe where
  | a
  | b
  | c
  | d
  | e
  | p (nr : Nat)
  deriving DecidableEq, Repr

/-- § 46 Abs 1: die Verwaltungsdienstzulage in Cent. Andere Entlohnungsschemata (§§ 100 ff) erfasst Abs 1 nicht. Vor dem
    1. Juli 2026: `none`; im 8. Abschnitt gibt § 46 nichts (§ 121).
    @key 20000488/p46/abs1 -/
def verwaltungsdienstzulage (stichtag : Datum) (abschnitt8 : Bool) (g : Gruppe) (stufe : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 7, 1⟩ then none
  else if abschnitt8 then some 0
  else if stufe == 0 || 20 < stufe then none
  else match g with
    | .a => some (if 8 ≤ stufe then 32440 else 26150)
    | .p n => if 1 ≤ n ∧ n ≤ 5 then some 26150 else none
    | _ => some 26150

/-- Der Dienst, in dem eine Person nach § 46 Abs 2 tätig ist. -/
inductive Dienst where
  | medizinischTechnisch
  | krankenpflegeOderHebamme
  | sanitaetshilfsdienst
  | medizinischerAssistenzberuf
  | anderer
  deriving DecidableEq, Repr

/-- § 46 Abs 2 und 5: die Pflegedienstzulage in Cent. `einrichtung` ist eine Krankenanstalt oder ein Altenwohn- und
    Pflegeheim. Für Krankenpflege und Hebammen außerhalb der Gruppen b und c nennt Abs 2 lit b keine Stufe: `none`. Für
    medizinische Assistenzberufe nach dem MABG, die Abs 2 nennt, aber in lit a bis c keinem Betrag zuordnet: `none`.
    Vor dem 1. Juli 2026: `none`.
    @key 20000488/p46/abs2
    @key 20000488/p46/abs5 -/
def pflegedienstzulage (stichtag : Datum) (abschnitt8 einrichtung : Bool) (dienst : Dienst) (g : Gruppe) (stufe : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2026, 7, 1⟩ then none
  else if abschnitt8 || !einrichtung then some 0
  else match dienst with
    | .medizinischTechnisch => some 21000
    | .sanitaetshilfsdienst => some 8010
    | .medizinischerAssistenzberuf => none
    | .anderer => some 0
    | .krankenpflegeOderHebamme =>
      match g with
      | .b => some (if stufe ≤ 9 then 21000 else 25220)
      | .c => some (if stufe ≤ 8 then 21000 else 25220)
      | _ => none

/-- § 46 Abs 4: die allgemeine Gefahren- und Erschwerniszulage je Monat, 6,5 v. H. des Gehaltes V/2, für
    Personen nach Abs 2 und 5 (Krankenanstalt oder Altenwohn- und Pflegeheim, `einrichtung`) außerhalb des 8. Abschnitts.
    Vor dem 1. Juli 2026: `none`.
    @key 20000488/p46/abs4 -/
def gefahrenErschwernisMonat (stichtag : Datum) (abschnitt8 einrichtung : Bool) (dienst : Dienst) (gehaltV2 : Nat) :
    Option Rat :=
  if Datum.lt stichtag ⟨2026, 7, 1⟩ then none
  else if abschnitt8 || !einrichtung || dienst == .anderer then some 0
  else some ((gehaltV2 : Rat) * 65 / 1000)

/-! ## Kinderzulage (§ 48) -/

/-- Verhältnis des Kindes zur anspruchsberechtigten Person. -/
inductive Kindschaft where
  | eigen
  | legitimiert
  | wahlkind
  | sonstiges (imHaushalt ueberwiegendUnterhalt : Bool)
  deriving DecidableEq, Repr

/-- § 48 Abs 2: ob das Kind als Kind gilt: eigene, legitimierte und Wahlkinder immer, sonstige nur mit Haushaltszugehörigkeit
    und überwiegender Kostentragung.
    @key 20000488/p48/abs2 -/
def giltAlsKind : Kindschaft → Bool
  | .sonstiges h u => h && u
  | _ => true

/-- § 48 Abs 4: eine Person, die für dasselbe Kind eine solche Leistung aus einem Dienstverhältnis beanspruchen könnte. -/
structure Anspruch where
  imHaushalt : Bool
  entstanden : Datum
  geburt : Datum
  deriving DecidableEq, Repr

/-- § 48 Abs 4: wem die Kinderzulage gebührt (`true`: Person 1, `false`: Person 2). Lebt das Kind nur bei einer Person, gebührt
    sie ihr; bei beiden entscheidet der frühere Anspruch, bei Gleichzeitigkeit die ältere Person. Lebt es bei keiner, oder
    sind auch Entstehung und Geburtstag gleich, sagt der Text nichts: `none`. Die Funktion hat keinen Stichtag und gibt die
    Regel der seit 2023 geltenden Fassung wieder.
    @key 20000488/p48/abs4 -/
def kinderzulageAn (p1 p2 : Anspruch) : Option Bool :=
  match p1.imHaushalt, p2.imHaushalt with
  | true, false => some true
  | false, true => some false
  | false, false => none
  | true, true =>
    if Datum.lt p1.entstanden p2.entstanden then some true
    else if Datum.lt p2.entstanden p1.entstanden then some false
    else if Datum.lt p1.geburt p2.geburt then some true
    else if Datum.lt p2.geburt p1.geburt then some false
    else none

/-- § 48 Abs 1 bis 4: ob die Kinderzulage für ein Kind gebührt. `aehnlicheZulage` ist eine gleichartige Zulage aus einem
    öffentlich-rechtlichen Dienstverhältnis, `beihilfe` die Familienbeihilfe (auch: nur wegen einer ausländischen Beihilfe
    nicht bezogen). Ist der Anspruch nach Abs 1 weggefallen, bleibt er bei `erwerbsunfaehig`, wenn weder Kind noch Ehegatte
    oder Partner Einkünfte über `grenzeCent` hat (genau die Grenze übersteigt sie nicht). `konkurrenz` ist `none`, wenn sonst
    niemand für das Kind einen Anspruch hat, sonst der eigene und der andere Anspruch (Abs 4, `kinderzulageAn`). Ein
    weggefallener Anspruch zusammen mit Familienbeihilfe ist unmöglich: `none`. Vor 2023: `none`.
    @key 20000488/p48/abs1/satz1
    @key 20000488/p48/abs3
    @key 20000488/p48/abs4/satz1 -/
def kinderzulageGebuehrt (stichtag : Datum) (aehnlicheZulage : Bool) (k : Kindschaft) (beihilfe anspruchWeggefallen
    erwerbsunfaehig : Bool) (einkommenKindCent einkommenPartnerCent grenzeCent : Nat)
    (konkurrenz : Option (Anspruch × Anspruch)) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if anspruchWeggefallen && beihilfe then none
  else if aehnlicheZulage then some false
  else if !giltAlsKind k then some false
  else
    let voraussetzungen :=
      if anspruchWeggefallen then
        erwerbsunfaehig && decide (einkommenKindCent ≤ grenzeCent) && decide (einkommenPartnerCent ≤ grenzeCent)
      else beihilfe
    if !voraussetzungen then some false
    else match konkurrenz with
      | none => some true
      | some (ich, anderer) => kinderzulageAn ich anderer

/-- Der erste Monatserste an oder nach dem Tag `d`. -/
def monatsersterAb (d : Datum) : Datum :=
  if d.tag == 1 then d else (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate 1

/-- § 48 Abs 6 und 7: ab wann die Kinderzulage gebührt. Bei rechtzeitiger Meldung (binnen einem Monat ab `beginnFrist`, dem
    Eintritt der Tatsache oder der späteren nachgewiesenen Kenntnis) ab dem Monat, in dem die Voraussetzungen entstehen;
    sonst ab dem Monatsersten an oder nach der Meldung. Die Verschiebung des Fristendes folgt der Regel des Zivilrechts
    (**Lesart**). Ist sie offen, bleibt das Ergebnis `none`, ebenso für Tatsachen vor 2023.
    @key 20000488/p48/abs6
    @key 20000488/p48/abs7 -/
def kinderzulageAb (entstehen beginnFrist meldung : Datum) : Option Datum :=
  if Datum.lt entstehen ⟨2023, 1, 1⟩ then none else
  match (Regel.zivilrecht.ende argKalender (beginnFrist.plusMonate 1).toTag).rechtzeitig meldung.toTag with
  | .ja => some ⟨entstehen.jahr, entstehen.monat, 1⟩
  | .nein => some (monatsersterAb meldung)
  | .offen => none

/-- § 49: der der Wochendienstzeit entsprechende Teil eines Betrages (Monatsentgelt, Kinderzulage, Sonderzahlung).
    @key 20000488/p49 -/
def anteilig (betragCent wochenstunden vollzeitstunden : Nat) : Rat :=
  (betragCent : Rat) * wochenstunden / vollzeitstunden

/-! ## Sonn- und Feiertagsvergütung (§ 55) -/

/-- § 53 Abs 3: die Grundvergütung je Stunde: Monatsentgelt durch 4,33 mal Wochenstunden. -/
def grundverguetung (monatsentgeltCent wochenstunden : Nat) : Rat :=
  (monatsentgeltCent : Rat) / (433 / 100 * wochenstunden)

/-- § 55 Abs 1 bis 3: die Vergütung für `stunden` Sonn- oder Feiertagsdienst in Cent. Voraussetzung (nicht geprüft): Der
    Dienst wird an einem Sonn- oder Feiertag geleistet, oder `waehrendErsatzruhe` (Abs 3 Satz 2: er gilt dann als
    Sonntagsdienst). Bei turnusmäßiger Einteilung mit Ersatzruhe (`turnusErsatzruhe`) gilt der eingeteilte Sonn- oder
    Feiertagsdienst als Werktagsdienst: keine Vergütung; das betrifft den Einsatz während der Ersatzruhe nicht. Für Ärzte an
    Krankenanstalten ist sie keine Nebengebühr (§ 52 Abs 10): 0.
    @key 20000488/p52/abs10
    @key 20000488/p55/abs1
    @key 20000488/p55/abs2
    @key 20000488/p55/abs3/satz1
    @key 20000488/p55/abs3/satz2 -/
def sonntagsverguetung (stichtag : Datum) (arztAnKrankenanstalt turnusErsatzruhe waehrendErsatzruhe : Bool)
    (monatsentgeltCent wochenstunden stunden : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if arztAnKrankenanstalt || (turnusErsatzruhe && !waehrendErsatzruhe) then some 0
  else some (grundverguetung monatsentgeltCent wochenstunden * (2 * (min stunden 8 : Nat) + 3 * ((stunden - 8 : Nat) : Rat)))

/-- § 55 Abs 4: die Sonn- und Feiertagszulage, 0,18 v. H. eines Landes-Monatsentgelts je Stunde. Voraussetzung (nicht
    geprüft): Dienst an einem Sonn- oder Feiertag. Für Ärzte an Krankenanstalten ist sie keine Nebengebühr (§ 52 Abs 10):
    0. Vor dem 1. Jänner 2025: `none`.
    @key 20000488/p55/abs4 -/
def sonntagszulage (stichtag : Datum) (arztAnKrankenanstalt : Bool) (landMonatsentgeltCent stunden : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if arztAnKrankenanstalt then some 0
  else some ((landMonatsentgeltCent : Rat) * 18 / 10000 * stunden)

/-- Ob neben der Vergütung nach Abs 1 auch die Zulage nach Abs 4 gebührt, sagt der Wortlaut nicht eindeutig. -/
def zulageZusaetzlich : Wertung := .offen

/-! ## Nachtdienstzulage, kurzfristiger Dienst, Rufbereitschaft (§§ 55a, 55b, 57) -/

/-- § 55a: die Zulage je Nachtdienst in Cent. Voraussetzung: Gesundheits- oder Sozialbetreuungsberuf in Krankenanstalt oder
    Altenwohn- oder Pflegeheim, nicht Arzt, Schicht- oder Wechseldienst, mindestens 360 Minuten Tätigkeit zwischen 22 und
    6 Uhr. Sonst 0.
    @key 20000488/p55a/abs1
    @key 20000488/p55a/abs2 -/
def nachtdienstzulage (stichtag : Datum) (berufInEinrichtung arzt schichtdienst : Bool) (nachtMinuten schemaGsCent : Nat) :
    Option Rat :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if berufInEinrichtung && !arzt && schichtdienst && decide (360 ≤ nachtMinuten) then
    some ((schemaGsCent : Rat) * 125 / 10000)
  else some 0

/-- § 55b: die Pauschalvergütung in Cent für einen nicht im Dienstplan vorgesehenen Schicht- oder Wechseldienst, der höchstens
    72 Stunden vor seinem Beginn angeordnet wird; nicht für Ärzte an Krankenanstalten (§ 52 Abs 10). Vor dem 1. Oktober 2023:
    `none`.
    @key 20000488/p55b -/
def kurzfristigeAnordnung (stichtag : Datum) (arztAnKrankenanstalt schichtplan nichtVorgesehen : Bool)
    (stundenVorBeginn gehaltV2 : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2023, 10, 1⟩ then none
  else if !arztAnKrankenanstalt && schichtplan && nichtVorgesehen && decide (stundenVorBeginn ≤ 72) then
    some ((gehaltV2 : Rat) * 86 / 10000)
  else some 0

/-- § 57 Abs 4: die Rufbereitschaftsentschädigung eines Arztes an einer Krankenanstalt je Stunde, 25 v. H. der
    Überstundenvergütung nach § 53 Abs 7 (Monatsentgelt durch 173,2). Wer eine Überstundenzuschlagspauschale bezieht (§§ 134,
    136), setzt als `monatsentgeltCent` das Monatsentgelt einschließlich dieser Pauschale ein. Dass je Stunde Rufbereitschaft gerechnet wird, ist eine
    **Lesart**.
    @key 20000488/p57/abs4 -/
def aerzteRufbereitschaft (stichtag : Datum) (monatsentgeltCent stunden : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2022, 1, 1⟩ then none
  else some ((monatsentgeltCent : Rat) / (1732 / 10) * 25 / 100 * stunden)

/-! ## Höchstgrenzen (§§ 58, 68, 68a) -/

/-- § 58 Abs 2 und 3: ob eine Zulage für wiederkehrende außerordentliche Leistungen die Höchstgrenze wahrt: 50 v. H. des
    Gehaltes V/2, bei Teilbeschäftigung davon der Anteil am Beschäftigungsausmaß (**Lesart** zu „im aliquoten Ausmaß“). Ob
    die Voraussetzungen des Abs 1 vorliegen, ist damit nicht gesagt. Keine Zulage (nur `0` wahrt die Grenze): 8. Abschnitt
    (§ 121), Kinderbetreuung und Schule (`kinderUndSchule`: §§ 106 Abs 3, 112 Abs 3, 114 Abs 2) und Ärzte an
    Krankenanstalten, deren Nebengebühren § 52 Abs 10 abschließend aufzählt. Vor 2025: `none`.
    @key 20000488/p58/abs2
    @key 20000488/p58/abs3 -/
def zulage58WahrtHoechstgrenze (stichtag : Datum) (abschnitt8 kinderUndSchule arztAnKrankenanstalt : Bool)
    (betragCent gehaltV2 wochenstunden vollzeitstunden : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if abschnitt8 || kinderUndSchule || arztAnKrankenanstalt then some (betragCent == 0)
  else some (decide (2 * betragCent * vollzeitstunden ≤ gehaltV2 * wochenstunden))

/-- § 68 Abs 2 und 4, § 68a Abs 2 und 3: ob Leiterzulage und Funktionszulage in diesen Höhen die Grenzen wahren: jede
    höchstens das Gehalt V/2, und nicht beide zugleich. `0` heißt nicht gewährt. Ob die Voraussetzungen vorliegen, ist
    damit nicht gesagt („kann“). Im 8. Abschnitt und in Kinderbetreuung und Schule gebühren beide nicht.
    @key 20000488/p68/abs2/satz1
    @key 20000488/p68/abs4/satz2
    @key 20000488/p68a/abs2/satz1
    @key 20000488/p68a/abs3/satz2 -/
def leitungsZulagenWahrenHoechstgrenze (stichtag : Datum) (abschnitt8 kinderUndSchule : Bool)
    (leiterCent funktionCent gehaltV2 : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if abschnitt8 || kinderUndSchule then some (leiterCent == 0 && funktionCent == 0)
  else some (decide (leiterCent ≤ gehaltV2) && decide (funktionCent ≤ gehaltV2) && (leiterCent == 0 || funktionCent == 0))

/-- § 68 Abs 3: die Leiterzulage einer Stellvertretung ist höchstens die Hälfte der Leiterzulage.
    @key 20000488/p68/abs3 -/
def stellvertreterWahrtHoechstgrenze (stichtag : Datum) (abschnitt8 kinderUndSchule : Bool) (stvCent leiterCent : Nat) :
    Option Bool :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if abschnitt8 || kinderUndSchule then some (stvCent == 0)
  else some (decide (2 * stvCent ≤ leiterCent))

/-! ## Sätze -/

/-- § 46 Abs 1: Die Zulage in der Gruppe a springt von Stufe 7 auf Stufe 8. -/
theorem vdz_sprung_a : verwaltungsdienstzulage ⟨2026, 9, 1⟩ false .a 7 = some 26150 ∧
    verwaltungsdienstzulage ⟨2026, 9, 1⟩ false .a 8 = some 32440 := by decide

/-- § 46 Abs 2: Die Grenze der höheren Pflegedienstzulage liegt in b nach Stufe 9, in c nach Stufe 8. -/
theorem pflegezulage_stufengrenzen :
    pflegedienstzulage ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme .b 9 = some 21000 ∧
    pflegedienstzulage ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme .b 10 = some 25220 ∧
    pflegedienstzulage ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme .c 8 = some 21000 ∧
    pflegedienstzulage ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme .c 9 = some 25220 := by decide

/-- § 48 Abs 4: Hat nur eine Person das Kind im Haushalt, gebührt ihr die Zulage, auch wenn die andere älter ist und früher
    anspruchsberechtigt war (folgt unmittelbar aus der Definition). -/
theorem haushalt_vor_alter (p1 p2 : Anspruch) (h1 : p1.imHaushalt = false) (h2 : p2.imHaushalt = true) :
    kinderzulageAn p1 p2 = some false := by
  simp [kinderzulageAn, h1, h2]

/-- § 48 Abs 4: Lebt das Kind bei keiner der beiden Personen, sagt der Text nicht, wem die Zulage gebührt. -/
theorem kinderzulage_ohne_haushalt_offen (p1 p2 : Anspruch) (h1 : p1.imHaushalt = false) (h2 : p2.imHaushalt = false) :
    kinderzulageAn p1 p2 = none := by
  simp [kinderzulageAn, h1, h2]

example : kinderzulageAn ⟨false, ⟨2020, 1, 1⟩, ⟨1970, 1, 1⟩⟩ ⟨true, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩ = some false :=
  haushalt_vor_alter _ _ rfl rfl
example : kinderzulageAn ⟨false, ⟨2020, 1, 1⟩, ⟨1970, 1, 1⟩⟩ ⟨false, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩ = none :=
  kinderzulage_ohne_haushalt_offen _ _ rfl rfl

/-- § 48 Abs 7: Wird an einem Monatsersten gemeldet, zählt schon dieser Tag. -/
theorem meldung_am_monatsersten (d : Datum) (h : d.tag = 1) : monatsersterAb d = d := by
  simp [monatsersterAb, h]

example : monatsersterAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ := meldung_am_monatsersten _ rfl

/-- § 55 Abs 3 Satz 1: Der eingeteilte Turnusdienst mit Ersatzruhe bringt keine Sonn- und Feiertagsvergütung. -/
theorem turnus_ohne_verguetung (t : Datum) (a : Bool) (m w s : Nat) (h : Datum.lt t ⟨2025, 1, 1⟩ = false) :
    sonntagsverguetung t a true false m w s = some 0 := by
  simp [sonntagsverguetung, h]

/-- § 55 Abs 3 Satz 2: Der Einsatz während der Ersatzruhe wird wie ein Sonntagsdienst ohne Turnus vergütet. -/
theorem ersatzruhe_gilt_als_sonntagsdienst (t : Datum) (a : Bool) (m w s : Nat) :
    sonntagsverguetung t a true true m w s = sonntagsverguetung t a false false m w s := by
  simp [sonntagsverguetung]

example : sonntagsverguetung ⟨2026, 1, 1⟩ false true false 300000 40 8 = some 0 := turnus_ohne_verguetung _ _ _ _ _ (by decide)
example : sonntagsverguetung ⟨2026, 1, 7⟩ false true true 173200 40 9 = some 19000 := by decide +kernel
example : sonntagsverguetung ⟨2026, 1, 7⟩ false true true 300000 40 8 = sonntagsverguetung ⟨2026, 1, 7⟩ false false false 300000 40 8 :=
  ersatzruhe_gilt_als_sonntagsdienst _ _ _ _ _

/-- § 68 (folgt unmittelbar aus der Definition): Beide Zulagen zugleich wahren die Grenzen nie. -/
theorem nie_beide_zulagen (t : Datum) (a8 k : Bool) (l f g : Nat) (hl : 0 < l) (hf : 0 < f)
    (h : Datum.lt t ⟨2025, 1, 1⟩ = false) : leitungsZulagenWahrenHoechstgrenze t a8 k l f g = some false := by
  have a : (l == 0) = false := by simp; omega
  have b : (f == 0) = false := by simp; omega
  cases a8 <;> cases k <;> simp [leitungsZulagenWahrenHoechstgrenze, h, a, b]

example : leitungsZulagenWahrenHoechstgrenze ⟨2026, 1, 1⟩ false false 100 100 1000 = some false :=
  nie_beide_zulagen _ _ _ 100 100 1000 (by decide) (by decide) (by decide)

/-! ## Beispiele -/

example : verwaltungsdienstzulage ⟨2026, 6, 30⟩ false .a 7 = none := by decide
example : verwaltungsdienstzulage ⟨2026, 9, 1⟩ false (.p 3) 20 = some 26150 := by decide
example : verwaltungsdienstzulage ⟨2026, 9, 1⟩ false (.p 6) 1 = none ∧ verwaltungsdienstzulage ⟨2026, 9, 1⟩ false .b 21 = none := by decide
example : pflegedienstzulage ⟨2026, 9, 1⟩ false false .medizinischTechnisch .b 1 = some 0 := by decide
example : pflegedienstzulage ⟨2026, 9, 1⟩ false true .sanitaetshilfsdienst .e 1 = some 8010 := by decide
example : pflegedienstzulage ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme .a 1 = none := by decide
example : gefahrenErschwernisMonat ⟨2026, 9, 1⟩ false true .krankenpflegeOderHebamme 300000 = some 19500 ∧
    gefahrenErschwernisMonat ⟨2026, 9, 1⟩ true true .krankenpflegeOderHebamme 300000 = some 0 ∧
    gefahrenErschwernisMonat ⟨2026, 9, 1⟩ false false .medizinischTechnisch 300000 = some 0 ∧
    gefahrenErschwernisMonat ⟨2026, 9, 1⟩ false true .anderer 300000 = some 0 ∧
    gefahrenErschwernisMonat ⟨2026, 6, 30⟩ false true .medizinischTechnisch 300000 = none := by decide +kernel
example : pflegedienstzulage ⟨2026, 9, 1⟩ false true .medizinischerAssistenzberuf .c 1 = none := by decide
example : giltAlsKind (.sonstiges true false) = false ∧ giltAlsKind .wahlkind = true := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true false false 0 0 55155 none = some true := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ true .eigen true false false 0 0 55155 none = some false := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false (.sonstiges false true) true false false 0 0 55155 none = some false := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen false true true 55155 0 55155 none = some true := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen false true true 55156 0 55155 none = some false := by decide
example : kinderzulageGebuehrt ⟨2022, 12, 31⟩ false .eigen true false false 0 0 55155 none = none := by decide
-- § 48 Abs 4: Konkurrenz; ohne Haushalt bei beiden offen.
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true false false 0 0 55155
      (some (⟨false, ⟨2020, 1, 1⟩, ⟨1970, 1, 1⟩⟩, ⟨true, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩)) = some false ∧
    kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true false false 0 0 55155
      (some (⟨true, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩, ⟨false, ⟨2020, 1, 1⟩, ⟨1970, 1, 1⟩⟩)) = some true ∧
    kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true false false 0 0 55155
      (some (⟨false, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩, ⟨false, ⟨2020, 1, 1⟩, ⟨1970, 1, 1⟩⟩)) = none ∧
    kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true true true 0 0 55155 none = none := by decide
example : kinderzulageAn ⟨true, ⟨2024, 1, 1⟩, ⟨1990, 1, 1⟩⟩ ⟨true, ⟨2025, 1, 1⟩, ⟨1970, 1, 1⟩⟩ = some true := by decide
example : kinderzulageAn ⟨true, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩ ⟨true, ⟨2025, 1, 1⟩, ⟨1970, 1, 1⟩⟩ = some false := by decide
example : kinderzulageAb ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel
example : kinderzulageAb ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = some ⟨2027, 5, 1⟩ := by decide +kernel
example : anteilig 300000 20 40 = 150000 := by decide +kernel
example : sonntagsverguetung ⟨2024, 12, 31⟩ false false false 300000 40 8 = none := by decide
example : sonntagsverguetung ⟨2026, 1, 4⟩ false false false 173200 40 9 = some 19000 := by decide +kernel
example : sonntagszulage ⟨2026, 1, 4⟩ false 400000 5 = some 3600 ∧ sonntagszulage ⟨2026, 1, 4⟩ true 400000 5 = some 0 ∧
    sonntagszulage ⟨2024, 12, 31⟩ false 400000 5 = none := by decide +kernel
example : nachtdienstzulage ⟨2026, 1, 1⟩ true false true 360 320000 = some 4000 := by decide +kernel
example : nachtdienstzulage ⟨2026, 1, 1⟩ true false true 359 320000 = some 0 := by decide +kernel
example : nachtdienstzulage ⟨2026, 1, 1⟩ true true true 480 320000 = some 0 := by decide +kernel
example : sonntagsverguetung ⟨2026, 1, 4⟩ true false false 173200 40 9 = some 0 := by decide +kernel
example : kurzfristigeAnordnung ⟨2026, 1, 1⟩ false true true 72 300000 = some 2580 ∧
    kurzfristigeAnordnung ⟨2026, 1, 1⟩ false true true 73 300000 = some 0 ∧
    kurzfristigeAnordnung ⟨2026, 1, 1⟩ true true true 1 300000 = some 0 ∧
    kurzfristigeAnordnung ⟨2023, 9, 30⟩ false true true 1 300000 = none := by decide +kernel
example : aerzteRufbereitschaft ⟨2026, 1, 1⟩ 692800 4 = some 4000 := by decide +kernel
example : zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false false false 150000 300000 40 40 = some true ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false false false 150001 300000 40 40 = some false ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false false false 75000 300000 20 40 = some true ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false false false 75001 300000 20 40 = some false ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ true false false 1 300000 40 40 = some false ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false true false 1 300000 40 40 = some false ∧
    zulage58WahrtHoechstgrenze ⟨2026, 1, 1⟩ false false true 1 300000 40 40 = some false := by decide
example : leitungsZulagenWahrenHoechstgrenze ⟨2026, 1, 1⟩ false false 300000 0 300000 = some true ∧
    leitungsZulagenWahrenHoechstgrenze ⟨2026, 1, 1⟩ false false 300001 0 300000 = some false ∧
    leitungsZulagenWahrenHoechstgrenze ⟨2026, 1, 1⟩ true false 1 0 300000 = some false ∧
    leitungsZulagenWahrenHoechstgrenze ⟨2026, 1, 1⟩ false true 1 0 300000 = some false ∧
    leitungsZulagenWahrenHoechstgrenze ⟨2024, 1, 1⟩ false false 1 0 300000 = none := by decide
example : stellvertreterWahrtHoechstgrenze ⟨2026, 1, 1⟩ false false 50 100 = some true ∧
    stellvertreterWahrtHoechstgrenze ⟨2026, 1, 1⟩ false false 51 100 = some false ∧
    stellvertreterWahrtHoechstgrenze ⟨2026, 1, 1⟩ false true 50 100 = some false := by decide
example : verwaltungsdienstzulage ⟨2026, 9, 1⟩ true .b 1 = some 0 ∧
    pflegedienstzulage ⟨2026, 9, 1⟩ true true .krankenpflegeOderHebamme .b 5 = some 0 := by decide

-- Grenztage und Grenzwerte.
example : kinderzulageGebuehrt ⟨2023, 1, 1⟩ false .eigen true false false 0 0 55155 none = some true := by decide
example : kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen false true true 0 55155 55155 none = some true := by decide
example : sonntagsverguetung ⟨2026, 1, 4⟩ false false false 173200 40 10 = some 22000 := by decide +kernel
example : sonntagszulage ⟨2025, 1, 1⟩ false 400000 5 = some 3600 := by decide +kernel

end AustrianLawLean.TirGVBG.Zulagen
