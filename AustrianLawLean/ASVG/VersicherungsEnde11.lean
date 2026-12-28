import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Ende der Pflichtversicherung (§§ 11 und 12 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 11 (`NOR40275033`), § 12
(`NOR40211016`).

Zitate:
* **§ 11 Abs 1 Satz 2 ASVG:** „Fällt jedoch der Zeitpunkt, an dem der Anspruch auf Entgelt endet, nicht mit dem Zeitpunkt
  des Endes des Beschäftigungsverhältnisses zusammen, so erlischt die Pflichtversicherung mit dem Ende des
  Entgeltanspruches.“
* **§ 11 Abs 2 Satz 4 ASVG, Auszug:** „so ist zur Bestimmung des maßgeblichen Zeitraumes zunächst die Kündigungsentschädigung
  heranzuziehen und im Anschluss daran die Ersatzleistung für Urlaubsentgelt“
* **§ 11 Abs 3 lit a ASVG:** „für die Zeit einer Arbeitsunterbrechung infolge Urlaubes ohne Entgeltzahlung, sofern dieser
  Urlaub die Dauer eines Monates nicht überschreitet“
* **§ 12 Abs 1 ASVG, Anfang:** „Die Pflichtversicherung der in § 10 Abs. 2 bezeichneten Personen erlischt mit dem Letzten
  des Kalendermonats, in dem die die Pflichtversicherung begründende Tätigkeit aufgegeben wird“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (ECLI:AT:OGH0002:1990:RS0083701): Die Frist des § 162 Abs 3 lit a ASVG verlängert sich für einen längeren unbezahlten Urlaub nicht.
* OGH (ECLI:AT:OGH0002:1982:RS0028264): Bei einer Kündigungsentschädigung endet die Versicherung mit dem Ende des Entgeltanspruchs.
* VwGH 29. 3. 2000, 98/08/0164 (ECLI:AT:VWGH:2000:1998080164.X02): »Bei der Lösung der entscheidenden privatrechtlichen Vorfrage, ob im Beschwerdefall eine Unterbrechung des Arbeitsverhältnisses oder eine bloße Karenzierung vorliegt, kommt es auf den nach § 914 ff ABGB zu ermittelnden Inhalt der - gegebenenfalls - zwischen den Arbeitsvertragspartnern abgeschlossenen Vereinbarung an.«
* VwGH 20. 11. 2019, Ro 2019/08/0016 (ECLI:AT:VWGH:2019:RO2019080016.J01), zum früheren Wortlaut des § 11 Abs 7: »… erlischt, wenn die Person der Aufforderung zum persönlichen Erscheinen beim Versicherungsträger nach § 43 Abs. 4 ASVG nicht oder nicht rechtzeitig nachkommt oder wenn sie nicht glaubhaft machen kann, dass sie tatsächlich Arbeitsleistungen verrichtet hat.« Die Z 1 und 2 sind also alternativ.

## Befunde

* **Unbezahlter Urlaub über einen Monat:** Der Wortlaut hält die Versicherung nur, „sofern dieser Urlaub die Dauer eines
  Monates nicht überschreitet“. Das Modell liest das so, dass lit a bei längerem Urlaub gar nicht gilt, auch nicht für den
  ersten Monat (Lesart; eine Entscheidung dazu wurde nicht gefunden).

## Spannungen

### § 12 Abs 5a nennt das Sonderwochengeld nicht
**Art:** Wertungswiderspruch
§ 10 Abs 6a lässt die Krankenversicherung der Bezieherinnen von Sonderwochengeld beginnen; das Ende nach § 12 Abs 5a
nennt nur Kinderbetreuungsgeld und Familienzeitbonus. Das Modell antwortet für Sonderwochengeld nicht (`offen`).

## Annahmen

* Antworten gelten für ein Ende ab dem 1. Jänner 2026 (Stand der gelesenen Fassung).
* Der Beitragszeitraum ist der Kalendermonat (§ 44 Abs 2 ASVG).
* Kündigungsentschädigung, Ersatzleistung für Urlaubsentgelt, Vergleich und Winterfeiertagsvergütung gehen als Tage ein, die
  sie abdecken (Umrechnung der Beträge ist nicht modelliert).

## Nicht modelliert

@nicht-modelliert p11/abs2/satz3: Umlegung der pauschalierten Kündigungsentschädigung auf die Kündigungsfrist, Umrechnung in Tage ist Eingabe
@nicht-modelliert p11/abs2/satz5: Zuständigkeit der ÖGK
@nicht-modelliert p11/abs2/satz7: Zuständigkeit der ÖGK
@nicht-modelliert p11/abs2/satz8: Dienstgeberanteil trägt die Bauarbeiter-Urlaubskasse, Beitragsrecht
@nicht-modelliert p11/abs2a: Winterfeiertagsvergütung: nur der Zeitraum des Bezuges ist Eingabe, Verweis auf die Regel der Urlaubsabfindung
@nicht-modelliert p12/abs4: Verweis auf § 10 Abs 5 letzter Satz (Verordnung nach § 9)
@nicht-modelliert p12/abs5b: Ende nach § 8 Abs 1 Z 2 lit g richtet sich nach § 227a Abs 3, dort nicht gelesen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 ASVG | `asvg_urlaub_genau_ein_monat`, `asvg_kuendigungsentschaedigung_vor_urlaubsersatz`, `asvg_entgeltende_geht_vor`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.VersicherungsEnde11

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)

/-- Das Beschäftigungsverhältnis am Ende (§ 11 Abs 1 und 2). Alle Zeiten sind Tage, die die jeweilige Zahlung abdeckt. -/
structure Beendigung where
  ende : Datum
  /-- Letzter Tag mit Anspruch auf Entgelt, wenn er vom Ende des Verhältnisses abweicht. -/
  entgeltEnde : Option Datum
  vergleichTage : Nat
  kuendigungsentschaedigungTage : Nat
  urlaubsersatzTage : Nat
  winterfeiertagsTage : Nat
  deriving DecidableEq, Repr

/-- Die zusätzlichen Tage nach § 11 Abs 2 und 2a: Vergleich, Kündigungsentschädigung, dann Urlaubsersatz, Winterfeiertage.
    @key p11/abs2/satz1, p11/abs2/satz2, p11/abs2/satz4 -/
def verlaengerungTage (b : Beendigung) : Nat :=
  b.vergleichTage + b.kuendigungsentschaedigungTage + b.urlaubsersatzTage + b.winterfeiertagsTage

/-- Der Zeitraum der Ersatzleistung für Urlaubsentgelt: nach der Kündigungsentschädigung (erster und letzter Tag). Die
    Reihenfolge zu einem Vergleichszeitraum regelt der Text nicht (`none`), ebenso bei abweichendem Entgeltende; `none`
    auch ohne Ersatzleistung und vor 2026.
    @key p11/abs2/satz4 -/
def urlaubsersatzZeitraum (b : Beendigung) : Option (Datum × Datum) :=
  if b.urlaubsersatzTage = 0 || b.vergleichTage != 0 || b.entgeltEnde.isSome then none
  else
    let start := b.ende.plusTage (b.kuendigungsentschaedigungTage + 1)
    abStichtag ⟨2026, 1, 1⟩ b.ende (start, start.plusTage (b.urlaubsersatzTage - 1))

/-- § 11 Abs 1 und 2: Der letzte Tag der Pflichtversicherung. Weicht das Ende des Entgeltanspruchs ab, zählt es; mit
    Entschädigungen oder Vergleich zählt das Verhältnisende zuzüglich der Tage (beides zugleich ist unklar: `none`).
    @key p11/abs1/satz1, p11/abs1/satz2 -/
def endeBeschaeftigung (b : Beendigung) : Option Datum :=
  let roh :=
    match b.entgeltEnde with
    | some e => if verlaengerungTage b = 0 then some e else none
    | none => some (b.ende.plusTage (verlaengerungTage b))
  match roh with
  | some d => abStichtag ⟨2026, 1, 1⟩ d d
  | none => none

/-- § 11 Abs 2 Satz 6: Bei Urlaubsabfindung durch die Bauarbeiter-Urlaubs- und Abfertigungskasse beginnt die Versicherung
    mit dem achten Tag nach der Zahlbarstellung.
    @key p11/abs2/satz6 -/
def buakBeginn (zahlbarstellung : Datum) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ zahlbarstellung (zahlbarstellung.plusTage 8)

/-- Die Arbeitsunterbrechung nach § 11 Abs 3. -/
inductive Unterbrechung where
  /-- lit a: unbezahlter Urlaub; `familienzeit`: zur Inanspruchnahme einer Familienzeit nach dem FamZeitbG. -/
  | unbezahlterUrlaub (beginn ende : Datum) (familienzeit : Bool)
  | fruehkarenz (beginn : Datum)
  | schoeffeOderGeschworener (beginn : Datum)
  | epidemieOderSeuchensperre (beginn : Datum)
  | bildungsfreistellung (beginn : Datum)
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Besteht die Pflichtversicherung während der Unterbrechung weiter? `beschaeftigungNichtBeendet`: das
    Verhältnis wird nicht früher beendet. Beim Urlaub zählt, dass er die Dauer eines Monates nicht überschreitet: letzter
    Tag vor dem Tag des Folgemonats mit derselben Zahl.
    @key p11/abs3/satz1, p11/abs3/lita, p11/abs3/litb, p11/abs3/litc, p11/abs3/litd, p11/abs3/lite -/
def weiterBeiUnterbrechung (u : Unterbrechung) (beschaeftigungNichtBeendet : Bool) : Wertung :=
  match u with
  | .unbezahlterUrlaub beginn ende familienzeit =>
      if ende.lt beginn then .offen
      else seit ⟨2026, 1, 1⟩ beginn
        (.ofBool (beschaeftigungNichtBeendet && !familienzeit && decide (ende.lt (beginn.plusMonate 1))))
  | .fruehkarenz b | .schoeffeOderGeschworener b | .epidemieOderSeuchensperre b | .bildungsfreistellung b =>
      seit ⟨2026, 1, 1⟩ b (.ofBool beschaeftigungNichtBeendet)

/-- § 11 Abs 4 und 6: Treten die Voraussetzungen einer Ausnahme nach § 5 oder einer Teilversicherung nach § 7 ein, endet
    die (Voll-)Versicherung mit dem Ende des laufenden Beitragszeitraums, bei Eintritt am Monatsersten mit dem Vortag.
    @key p11/abs4, p11/abs6 -/
def endeBeiAusnahme (eintritt : Datum) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ eintritt
    (if eintritt.tag = 1 then eintritt.vortag
     else ⟨eintritt.jahr, eintritt.monat, Datum.tageImMonat eintritt.jahr eintritt.monat⟩)

/-- § 11 Abs 5: Die Aufnahme in ein öffentlich-rechtliches Dienstverhältnis wirkt ab dem Tag des Dienstantritts.
    @key p11/abs5 -/
def oeffentlichAufnahmeWirksam (dienstantritt tag : Datum) : Wertung :=
  seit ⟨2026, 1, 1⟩ dienstantritt (.ofBool (dienstantritt.le tag))

/-- § 11 Abs 7: Nach Rechtskraft eines Scheinunternehmensbescheides erlischt die Versicherung rückwirkend mit dem im
    Bescheid festgesetzten Datum, wenn die Person der Aufforderung zum Erscheinen nicht rechtzeitig nachkommt oder die
    Arbeitsleistungen nicht glaubhaft macht. `some none`: erlischt nicht.
    @key p11/abs7 -/
def scheinunternehmen (bescheidRechtskraeftig nichtErschienen leistungNichtGlaubhaft : Bool) (ab : Datum) :
    Option (Option Datum) :=
  abStichtag ⟨2026, 1, 1⟩ ab
    (if bescheidRechtskraeftig && (nichtErschienen || leistungNichtGlaubhaft) then some ab else none)

/-- Der Tatbestand des Endes nach § 12. -/
inductive Ende12 where
  /-- Abs 1: Aufgabe der Tätigkeit (selbständig Erwerbstätige nach § 10 Abs 2), bei GSVG-Versicherten der Tag, an dem die
      GSVG-Versicherung endet. -/
  | aufgabeSelbstaendig (aufgabe : Datum) (gsvgEnde : Option Datum)
  /-- Abs 2 bis 4c: Entziehung, Enthebung, Ausscheiden, Ende der Tätigkeit, Wegfall des Tatbestandes oder der Leistung,
      Ende des Freiwilligen Integrationsjahres. -/
  | ereignis (tag : Datum)
  /-- Abs 5 Satz 1: letzte Auszahlung von Pension oder Übergangsgeld im Inland für diesen Monat. -/
  | pensionLetztmalig (monatsangabe : Datum)
  /-- Abs 5a: letzter Tag, für den Kinderbetreuungsgeld oder Familienzeitbonus gebührt. -/
  | kbgOderFamilienzeitbonus (letzterTag : Datum)
  /-- Abs 7: Dienstleistungsscheck: letzter Monat, für den ein Scheck eingelöst wurde. -/
  | dienstleistungsscheck (monatsangabe : Datum)
  deriving DecidableEq, Repr

/-- Der letzte Tag des Kalendermonats. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 12: Der letzte Tag der Versicherung.
    @key p12/abs1, p12/abs2, p12/abs3, p12/abs4a, p12/abs4b, p12/abs4c, p12/abs5/satz1, p12/abs5a
    @key p12/abs7 -/
def ende12Roh : Ende12 → Datum
  | .aufgabeSelbstaendig aufgabe gsvg => match gsvg with | some g => g | none => monatsletzter aufgabe
  | .ereignis t => t
  | .pensionLetztmalig m => monatsletzter m
  | .kbgOderFamilienzeitbonus t => t
  | .dienstleistungsscheck m => monatsletzter m

/-- § 12: Ende ab 2026 (sonst offen). -/
def ende12 (e : Ende12) : Option Datum := abStichtag ⟨2026, 1, 1⟩ (ende12Roh e) (ende12Roh e)

/-- § 12 Abs 5 Satz 2: Die vorläufige Krankenversicherung endet „spätestens“ mit der Zustellung des abweisenden Bescheids
    oder der Rechtskraft des Verfahrens. Danach besteht sie nicht mehr (`nein`); bis dahin ist offen, ob sie schon früher
    geendet hat.
    @key p12/abs5/satz2 -/
def vorlaeufigVersichert (zustellungOderRechtskraft tag : Datum) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag (if zustellungOderRechtskraft.lt tag then .nein else .offen)

/-- Die Unfall- und Pensionsversicherungen, nach denen § 12 Abs 6 unterscheidet. -/
inductive PflichtZweig where
  | unfallSelbstaendig
  | unfallSonst
  | pensionLitD
  | pensionSonst
  deriving DecidableEq, Repr

/-- § 12 Abs 6: Welche Versicherungen mit Antritt des Präsenz- oder Ausbildungsdienstes bestehen bleiben: Die
    Unfallversicherung der selbständig Erwerbstätigen (§ 8 Abs 1 Z 3 lit a) und die Pensionsversicherung nach § 8 Abs 1
    Z 2 lit d; alle anderen Unfall- und Pensionsversicherungen enden.
    Gerechnet ab 2026 (`antritt`: Tag des Dienstantritts).
    @key p12/abs6 -/
def bleibtNachDienstantritt (antritt : Datum) (z : PflichtZweig) : Option Bool :=
  abStichtag ⟨2026, 1, 1⟩ antritt
    (match z with
     | .unfallSelbstaendig => true
     | .unfallSonst => false
     | .pensionLitD => true
     | .pensionSonst => false)

/-- Befund (Frage ‚Drei Wochen unbezahlter Urlaub‘): Genau ein Monat hält, ein Tag mehr nicht. -/
theorem asvg_urlaub_genau_ein_monat :
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ false) true = .ja ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false) true = .nein := by
  decide

/-- Befund: Weicht das Ende des Entgeltanspruchs ab, gilt es, früher oder später als das Ende des Verhältnisses. -/
theorem asvg_entgeltende_geht_vor :
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, some ⟨2026, 5, 31⟩, 0, 0, 0, 0⟩ = some ⟨2026, 5, 31⟩ ∧
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, some ⟨2026, 7, 31⟩, 0, 0, 0, 0⟩ = some ⟨2026, 7, 31⟩ := by
  decide

set_option maxRecDepth 10000 in
/-- Befund (Frage ‚Urlaub ausbezahlt‘): Die Ersatzleistung folgt auf die Kündigungsentschädigung; die Versicherung reicht bis
    zum letzten Tag der Ersatzleistung. -/
theorem asvg_kuendigungsentschaedigung_vor_urlaubsersatz :
    urlaubsersatzZeitraum ⟨⟨2026, 6, 30⟩, none, 0, 10, 5, 0⟩ = some (⟨2026, 7, 11⟩, ⟨2026, 7, 15⟩) ∧
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, none, 0, 10, 5, 0⟩ = some ⟨2026, 7, 15⟩ := by
  decide

set_option maxRecDepth 10000 in
/-- Beispiele (Nicht-Leerheit). -/
example :
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, none, 0, 0, 0, 0⟩ = some ⟨2026, 6, 30⟩ ∧
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, some ⟨2026, 7, 31⟩, 0, 5, 0, 0⟩ = none ∧
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, none, 3, 0, 0, 2⟩ = some ⟨2026, 7, 5⟩ ∧
    endeBeschaeftigung ⟨⟨2025, 6, 30⟩, none, 0, 0, 0, 0⟩ = none ∧
    urlaubsersatzZeitraum ⟨⟨2026, 6, 30⟩, none, 0, 10, 0, 0⟩ = none ∧
    buakBeginn ⟨2026, 3, 1⟩ = some ⟨2026, 3, 9⟩ ∧
    buakBeginn ⟨2025, 12, 1⟩ = none ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩ true) true = .nein ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩ false) false = .nein ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ false) true = .offen := by
  decide

set_option maxRecDepth 10000 in
example :
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2025, 3, 1⟩ ⟨2025, 3, 21⟩ false) true = .offen ∧
    weiterBeiUnterbrechung (.bildungsfreistellung ⟨2026, 3, 1⟩) true = .ja ∧
    weiterBeiUnterbrechung (.bildungsfreistellung ⟨2025, 12, 31⟩) true = .offen ∧
    weiterBeiUnterbrechung (.fruehkarenz ⟨2026, 1, 1⟩) false = .nein ∧
    weiterBeiUnterbrechung (.fruehkarenz ⟨1990, 1, 1⟩) true = .offen ∧
    weiterBeiUnterbrechung (.schoeffeOderGeschworener ⟨2026, 1, 1⟩) true = .ja ∧
    weiterBeiUnterbrechung (.schoeffeOderGeschworener ⟨2025, 12, 31⟩) true = .offen ∧
    weiterBeiUnterbrechung (.epidemieOderSeuchensperre ⟨2026, 1, 1⟩) true = .ja ∧
    weiterBeiUnterbrechung (.epidemieOderSeuchensperre ⟨2025, 12, 31⟩) true = .offen ∧
    endeBeiAusnahme ⟨2026, 3, 1⟩ = some ⟨2026, 2, 28⟩ ∧
    endeBeiAusnahme ⟨2026, 3, 2⟩ = some ⟨2026, 3, 31⟩ ∧
    oeffentlichAufnahmeWirksam ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧
    oeffentlichAufnahmeWirksam ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    scheinunternehmen true true false ⟨2026, 3, 1⟩ = some (some ⟨2026, 3, 1⟩) ∧
    scheinunternehmen true false true ⟨2026, 3, 1⟩ = some (some ⟨2026, 3, 1⟩) ∧
    scheinunternehmen true false false ⟨2026, 3, 1⟩ = some none := by
  decide

set_option maxRecDepth 10000 in
example :
    scheinunternehmen false true true ⟨2026, 3, 1⟩ = some none ∧
    ende12 (.aufgabeSelbstaendig ⟨2026, 3, 10⟩ none) = some ⟨2026, 3, 31⟩ ∧
    ende12 (.aufgabeSelbstaendig ⟨2026, 3, 10⟩ (some ⟨2026, 3, 9⟩)) = some ⟨2026, 3, 9⟩ ∧
    ende12 (.ereignis ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    ende12 (.pensionLetztmalig ⟨2026, 2, 1⟩) = some ⟨2026, 2, 28⟩ ∧
    vorlaeufigVersichert ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein ∧
    vorlaeufigVersichert ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .offen ∧
    vorlaeufigVersichert ⟨2026, 3, 10⟩ ⟨2025, 12, 31⟩ = .offen ∧
    ende12 (.kbgOderFamilienzeitbonus ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧
    ende12 (.dienstleistungsscheck ⟨2028, 2, 1⟩) = some ⟨2028, 2, 29⟩ ∧
    ende12 (.ereignis ⟨2025, 12, 31⟩) = none ∧
    bleibtNachDienstantritt ⟨2026, 3, 1⟩ .unfallSelbstaendig = some true := by
  decide

set_option maxRecDepth 10000 in
example :
    bleibtNachDienstantritt ⟨2026, 3, 1⟩ .unfallSonst = some false ∧
    bleibtNachDienstantritt ⟨2026, 3, 1⟩ .pensionSonst = some false ∧
    bleibtNachDienstantritt ⟨2026, 1, 1⟩ .pensionLitD = some true ∧
    bleibtNachDienstantritt ⟨2025, 12, 31⟩ .pensionLitD = none ∧
    urlaubsersatzZeitraum ⟨⟨2026, 6, 30⟩, none, 1, 0, 5, 0⟩ = none ∧
    urlaubsersatzZeitraum ⟨⟨2026, 6, 30⟩, some ⟨2026, 6, 30⟩, 0, 0, 5, 0⟩ = none ∧
    urlaubsersatzZeitraum ⟨⟨2025, 6, 30⟩, none, 0, 0, 5, 0⟩ = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    endeBeschaeftigung ⟨⟨2026, 1, 1⟩, none, 0, 0, 0, 0⟩ = some ⟨2026, 1, 1⟩ ∧
    endeBeschaeftigung ⟨⟨2025, 12, 31⟩, none, 0, 0, 0, 0⟩ = none ∧
    buakBeginn ⟨2026, 1, 1⟩ = some ⟨2026, 1, 9⟩ ∧
    buakBeginn ⟨2025, 12, 31⟩ = none ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false) true = .ja ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ false) true = .offen ∧
    endeBeiAusnahme ⟨2026, 1, 1⟩ = some ⟨2025, 12, 31⟩ ∧
    endeBeiAusnahme ⟨2025, 12, 31⟩ = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    oeffentlichAufnahmeWirksam ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = .ja ∧
    oeffentlichAufnahmeWirksam ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = .offen ∧
    scheinunternehmen true true false ⟨2026, 1, 1⟩ = some (some ⟨2026, 1, 1⟩) ∧
    scheinunternehmen true true false ⟨2025, 12, 31⟩ = none ∧
    ende12 (.ereignis ⟨2026, 1, 1⟩) = some ⟨2026, 1, 1⟩ ∧
    ende12 (.ereignis ⟨2025, 12, 31⟩) = none := by
  decide

set_option maxRecDepth 10000 in
-- Stichtag für Urlaubsersatz und vorläufige Versicherung.
example :
    urlaubsersatzZeitraum ⟨⟨2026, 1, 1⟩, none, 0, 0, 1, 0⟩ = some (⟨2026, 1, 2⟩, ⟨2026, 1, 2⟩) ∧
    urlaubsersatzZeitraum ⟨⟨2025, 12, 31⟩, none, 0, 0, 1, 0⟩ = none ∧
    vorlaeufigVersichert ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ = .nein ∧
    vorlaeufigVersichert ⟨2025, 12, 1⟩ ⟨2025, 12, 31⟩ = .offen := by
  decide

end AustrianLawLean.ASVG.VersicherungsEnde11
