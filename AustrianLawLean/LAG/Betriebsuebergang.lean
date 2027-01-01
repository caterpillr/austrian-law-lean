import AustrianLawLean.AVRAG.Betriebsuebergang
import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Betriebsübergang (§§ 82 bis 85 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 82 (`NOR40232701`), § 83 (`NOR40232702`), § 84 (`NOR40232703`), § 85 (`NOR40232704`).

Zitate:
* **§ 82 Abs 2 LAG:** „Abs. 1 gilt nicht im Fall eines Sanierungsverfahrens ohne Eigenverwaltung oder eines Konkursverfahrens der Veräußerin bzw. des Veräußerers.“
* **§ 82 Abs 4 Satz 1 LAG:** „Die Arbeitnehmerin bzw. der Arbeitnehmer kann innerhalb eines Monats nach Verständigung vom beabsichtigten Betriebsübergang erklären, das Arbeitsverhältnis nicht mit der Erwerberin bzw. dem Erwerber fortzusetzen.“
* **§ 82 Abs 7 Satz 2 LAG:** „Der Widerspruch hat innerhalb von sechs Wochen“
* **§ 82 Abs 8 Satz 1 LAG:** „so kann die Arbeitnehmerin bzw. der Arbeitnehmer innerhalb von sechs Wochen ab dem Zeitpunkt, ab dem sie bzw. er die Verschlechterung erkannte oder erkennen musste, das Arbeitsverhältnis unter Einhaltung der gesetzlichen oder der kollektivvertraglichen Kündigungsfristen und -termine lösen.“
* **§ 85 Abs 3 LAG:** „dann haftet die Erwerberin bzw. der Erwerber für einen Abfertigungsanspruch der Arbeitnehmerin bzw. des Arbeitnehmers nur insoweit, als auf Grund der bei ihr bzw. bei ihm zurückgelegten Dienstzeit ein Abfertigungsanspruch entstanden ist oder sich erhöht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §82“ bis „LAG §85“ (Justiz, erste 10 Treffer): keine Treffer. Die Judikatur zum AVRAG, auf die sich `AVRAG.Betriebsuebergang` stützt (etwa zum Begriff des Betriebsübergangs), ist hier nicht übernommen.

## Vergleich mit dem AVRAG (§§ 3 bis 6)

Gleich: § 82 Abs 1 und 2 (`AVRAG.Betriebsuebergang.eintritt`), § 83 (`gesperrtNachAbs1Satz2`, `kvEntgeltNachUebergang`, `bestandschutzWirdVertragsinhalt`), § 84 Abs 1 (`pensionszusage`), § 85 Abs 2 Satz 1 (`veraeussererHaftungAbfertigung`). Abweichend: § 82 Abs 4 und 5 geben ein allgemeines Ablehnungsrecht, das § 3 AVRAG nicht kennt (`lag_ablehnung_grenzen`); Widerspruch und Lösung sind nach § 82 Abs 7 und 8 sechs Wochen statt eines Monats befristet (`lag_widerspruch_laenger`).

## Annahmen und Lesarten

1. Fristen rücken nach § 903 ABGB an freien Tagen.
2. Eine Erklärung am Tag des Übergangs oder danach fällt unter § 82 Abs 5, eine davor unter Abs 4. Liegt der Übergang mindestens einen Monat nach der Verständigung, passt Abs 5 seinem Wortlaut nach nicht; läuft die Monatsfrist wegen eines Wochenendes oder Feiertags dann noch, ist die Antwort `offen`.
3. § 85 Abs 2: Die Fünf-Jahres- und die Ein-Jahres-Grenze sind als Zeitraum gelesen, in dem der Anspruch entstehen muss.

## Nicht modelliert

* `@nicht-modelliert p82/abs3/satz1: Informationspflicht ohne Arbeitnehmervertretung`
* `@nicht-modelliert p82/abs3/z1: Inhalt: Zeitpunkt`
* `@nicht-modelliert p82/abs3/z2: Inhalt: Grund`
* `@nicht-modelliert p82/abs3/z3: Inhalt: Folgen`
* `@nicht-modelliert p82/abs3/z4: Inhalt: Maßnahmen`
* `@nicht-modelliert p82/abs3/s1/satz1: Schriftform`
* `@nicht-modelliert p82/abs3/s1/satz2: Information durch Aushang`
* `@nicht-modelliert p82/abs6/satz1: Arbeitsbedingungen bleiben aufrecht, mit den Ausnahmen der §§ 83, 84, 131, 132`
* `@nicht-modelliert p82/abs6/satz2: Mitteilung jeder Änderung durch die Erwerberin`
* `@nicht-modelliert p83/abs1/satz1: Aufrechterhaltung der Bedingungen bis Kündigung, Ablauf oder neuem Kollektivvertrag`
* `@nicht-modelliert p84/abs3: Berechnung und Auszahlung nach § 5 Abs 2 bis 4 AVRAG`
* `@nicht-modelliert p85/abs1/satz1: Gesamtschuld für vor dem Übergang begründete Verpflichtungen, wenn nicht Günstigeres gilt`
* `@nicht-modelliert p85/abs1/satz2: Beispiel laufende Betriebspensionen, von Satz 1 erfasst`
* `@nicht-modelliert p85/abs2/satz4: Information über übertragene Sicherungsmittel`
* `@nicht-modelliert p85/abs2/satz5: Halten der Wertpapierdeckung`
* `@nicht-modelliert p85/abs2/satz6: Verwendung nur für Abfertigung und Pension`
* `@nicht-modelliert p85/abs2/satz7: keine Anrechnung nach § 14 EStG`
* `@nicht-modelliert p85/abs4: Spaltung`
* Die Haftung der Erwerberin nach § 1409 ABGB (Beschränkung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82 bis 85 LAG (Betriebsübergang: Eintritt, Ablehnung, Widerspruch, Kollektivvertrag, Pensionszusage, Haftung) | `lag_ablehnung_grenzen`, `lag_widerspruch_laenger`, `lag_haftung_grenzen`

namespace AustrianLawLean.LAG.Betriebsuebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.AVRAG

/-! ### § 82 Abs 1 und 2 -/

/-- § 82 Abs 1 und 2: Eintritt wie nach § 3 AVRAG, außer im Sanierungsverfahren ohne Eigenverwaltung und im Konkurs.

    @key p82/abs1, p82/abs2 -/
def lag_eintritt (uebergang : Bool) (v : Betriebsuebergang.Verfahren) : Betriebsuebergang.Eintritt :=
  Betriebsuebergang.eintritt uebergang v

/-- Beispiele. -/
theorem lag_eintritt_beispiele :
    lag_eintritt true .keines = .erwerberTrittEin ∧ lag_eintritt true .konkurs = .abs1GiltNicht ∧
    lag_eintritt true .sanierungOhneEigenverwaltung = .abs1GiltNicht ∧ lag_eintritt false .keines = .keinBetriebsuebergang := by
  decide

/-! ### § 82 Abs 4 und 5: Ablehnung -/

/-- § 82 Abs 4 Satz 1 und Abs 5 Satz 1: Ob die Erklärung, nicht mit der Erwerberin fortzusetzen, rechtzeitig ist: innerhalb eines Monats nach der
    Verständigung; ab dem Übergangstag sicher nur, wenn zwischen Verständigung und Übergang weniger als ein Monat lag (sonst höchstens `offen`, Annahme 2).

    @key p82/abs4/satz1, p82/abs5/satz1 -/
def lag_ablehnungWirksam (verstaendigung uebergang erklaerung : Datum) : Wertung :=
  (if Datum.lt erklaerung uebergang || Datum.lt uebergang (verstaendigung.plusMonate 1) then Wertung.ja else .offen).und
    (Elternkarenz.bisZum (verstaendigung.plusMonate 1) erklaerung)

/-- § 82 Abs 4 Satz 2 und Abs 5 Satz 2: Bei Erklärung vor dem Übergang endet das Arbeitsverhältnis mit dem Übergangstag, sonst mit der Erklärung.

    @key p82/abs4/satz2, p82/abs5/satz2 -/
def lag_endeNachAblehnung (uebergang erklaerung : Datum) : Datum :=
  if Datum.lt erklaerung uebergang then uebergang else erklaerung

/-- Anspruchsfolge nach der Ablehnung. -/
structure Folge where
  /-- Ansprüche wie bei Arbeitgeberkündigung. -/
  wieArbeitgeberkuendigung : Bool
  /-- Kündigungsentschädigung. -/
  kuendigungsentschaedigung : Bool
  deriving DecidableEq, Repr

/-- § 82 Abs 4 Satz 3 und 4, Abs 5 Satz 3 und 4: Ansprüche wie bei einer Arbeitgeberkündigung, aber keine Kündigungsentschädigung. `none`, solange die Ablehnung nicht feststeht.

    @key p82/abs4/satz3, p82/abs4/satz4, p82/abs5/satz3, p82/abs5/satz4 -/
def lag_folgeDerAblehnung (wirksam : Wertung) : Option Folge :=
  match wirksam with
  | .ja => some { wieArbeitgeberkuendigung := true, kuendigungsentschaedigung := false }
  | _ => none

/-- Grenztage: Verständigung am 10. März 2027, Übergang am 1. Juni: rechtzeitig bis 12. April (der 10. ist ein Samstag). Übergang am 1. April: auch nach dem
    Übergang bis 12. April. Nach dem 12. April ist es in beiden Fällen zu spät. -/
theorem lag_ablehnung_grenzen :
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 12⟩ = .ja ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 13⟩ = .nein ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 12⟩ = .ja ∧
    lag_endeNachAblehnung ⟨2027, 4, 1⟩ ⟨2027, 4, 12⟩ = ⟨2027, 4, 12⟩ ∧
    lag_endeNachAblehnung ⟨2027, 6, 1⟩ ⟨2027, 4, 12⟩ = ⟨2027, 6, 1⟩ ∧
    lag_folgeDerAblehnung .nein = none ∧
    lag_folgeDerAblehnung .ja = some { wieArbeitgeberkuendigung := true, kuendigungsentschaedigung := false } := by
  decide +kernel

/-! ### § 82 Abs 7 bis 9: Widerspruch und Lösung -/

/-- Ist `am` zwischen dem Fristbeginn `ab` und dem `letzter`en Tag? Vor dem Ereignis, ab dem die Frist läuft, ist das Ergebnis `offen`: Zu früheren Erklärungen sagt das Gesetz nichts. -/
def abBis (ab letzter am : Datum) : Wertung :=
  if Datum.lt am ab then .offen else Elternkarenz.bisZum letzter am

/-- § 82 Abs 7: Widerspruch, wenn Bestandschutz oder Pensionszusagen nicht übernommen werden, innerhalb von sechs Wochen ab Ablehnung bzw. nach Ablauf
    der gesetzten Äußerungsfrist (`fristbeginn`). Das Arbeitsverhältnis bleibt dann bei der Veräußerin.

    @key p82/abs7/satz1, p82/abs7/satz2, p82/abs7/z1, p82/abs7/z2, p82/abs7/s1/satz1, p82/abs7/s1/satz2 -/
def lag_widerspruchMoeglich (uebernimmtBestandschutz uebernimmtPension : Bool) (fristbeginn widerspruch : Datum) : Wertung :=
  (Wertung.ofBool (!uebernimmtBestandschutz || !uebernimmtPension)).und (abBis fristbeginn (fristbeginn.plusTage 42) widerspruch)

/-- § 82 Abs 8: Lösung unter Einhaltung der Kündigungsfristen bei wesentlicher Verschlechterung, innerhalb von sechs Wochen ab dem Erkennen. Die
    Ansprüche sind die bei Arbeitgeberkündigung.

    @key p82/abs8/satz1, p82/abs8/satz2 -/
def lag_loesungsrecht (wesentlichVerschlechtert : Wertung) (erkannt erklaerung : Datum) : Wertung :=
  wesentlichVerschlechtert.und (abBis erkannt (erkannt.plusTage 42) erklaerung)

/-- § 82 Abs 9 Satz 1 und 2: Feststellungsklage oder Verfahren nach § 54 ASGG innerhalb eines Monats ab Kenntnis der Änderungen.

    @key p82/abs9/satz1, p82/abs9/satz2 -/
def lag_feststellungRechtzeitig (kenntnis eingebracht : Datum) : Wertung :=
  abBis kenntnis (kenntnis.plusMonate 1) eingebracht

/-- § 82 Abs 9 Satz 3: Nach dem Urteil, das die wesentliche Verschlechterung feststellt, Lösung innerhalb von sechs Wochen ab Rechtskraft.

    @key p82/abs9/satz3 -/
def lag_loesungNachUrteil (festgestellt : Bool) (rechtskraft erklaerung : Datum) : Wertung :=
  (Wertung.ofBool festgestellt).und (abBis rechtskraft (rechtskraft.plusTage 42) erklaerung)

/-- Abweichung: Widerspruch nach Ablehnung am 10. März 2027 ist nach LAG bis 21. April rechtzeitig, nach AVRAG nur bis 12. April. -/
theorem lag_widerspruch_laenger :
    lag_widerspruchMoeglich false true ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = .ja ∧
    lag_widerspruchMoeglich false true ⟨2027, 3, 10⟩ ⟨2027, 4, 22⟩ = .nein ∧
    lag_widerspruchMoeglich true true ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
    Betriebsuebergang.widerspruchMoeglich argKalender false true ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = .nein := by
  decide +kernel

/-- Lösung und Feststellung: Grenztage. -/
theorem lag_loesung_grenzen :
    lag_loesungsrecht .ja ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = .ja ∧ lag_loesungsrecht .ja ⟨2027, 3, 10⟩ ⟨2027, 4, 22⟩ = .nein ∧
    lag_loesungsrecht .offen ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = .offen ∧ lag_loesungsrecht .nein ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
    lag_feststellungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧ lag_feststellungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein ∧
    lag_loesungNachUrteil true ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = .ja ∧ lag_loesungNachUrteil true ⟨2027, 3, 10⟩ ⟨2027, 4, 22⟩ = .nein ∧
    lag_loesungNachUrteil false ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein := by
  decide +kernel

/-- Erklärung oder Klage am Tag vor dem Fristbeginn: `offen`; am Tag selbst rechtzeitig. -/
theorem lag_vor_fristbeginn :
    lag_widerspruchMoeglich false true ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_widerspruchMoeglich false true ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    lag_widerspruchMoeglich true true ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .nein ∧
    lag_loesungsrecht .ja ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_loesungsrecht .ja ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    lag_feststellungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_feststellungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    lag_loesungNachUrteil true ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_loesungNachUrteil true ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja := by
  decide +kernel

/-! ### § 83: Kollektivvertrag -/

/-- § 83 Abs 1 Satz 2: Verschlechterung durch Einzelvertrag ist innerhalb eines Jahres nach dem Übergang gesperrt (`AVRAG.Betriebsuebergang`).

    @key p83/abs1/satz2 -/
def lag_gesperrtEinzelvertrag (zumNachteil : Bool) (uebergang vereinbart : Datum) : Bool :=
  Betriebsuebergang.gesperrtNachAbs1Satz2 zumNachteil uebergang vereinbart

/-- § 83 Abs 2 Satz 1: Das kollektivvertragliche Entgelt für die Normalarbeitszeit wird nicht geschmälert (Cent).

    @key p83/abs2/satz1 -/
def lag_kvEntgelt (vorher neuerKv : Nat) : Nat :=
  Betriebsuebergang.kvEntgeltNachUebergang vorher neuerKv

/-- § 83 Abs 2 Satz 2: Bestandschutzregeln werden Vertragsinhalt, wenn die Veräußerin nicht weiterbesteht.

    @key p83/abs2/satz2 -/
def lag_bestandschutzWirdVertragsinhalt (veraeussererBesteht : Bool) : Bool :=
  Betriebsuebergang.bestandschutzWirdVertragsinhalt veraeussererBesteht

/-- Beispiele: gesperrt am Jahrestag, danach nicht mehr; das höhere Entgelt bleibt (2 000,00 Euro). -/
theorem lag_kv_beispiele :
    lag_gesperrtEinzelvertrag true ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧ lag_gesperrtEinzelvertrag true ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = false ∧
    lag_gesperrtEinzelvertrag false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = false ∧ lag_kvEntgelt 200000 180000 = 200000 ∧
    lag_kvEntgelt 180000 200000 = 200000 ∧ lag_bestandschutzWirdVertragsinhalt false = true ∧
    lag_bestandschutzWirdVertragsinhalt true = false := by decide

/-! ### § 84: Pensionszusagen -/

/-- § 84 Abs 1: wie § 5 Abs 1 AVRAG.

    @key p84/abs1/satz1, p84/abs1/satz2 -/
def lag_pensionszusage (gesamtrechtsnachfolge vorbehalt : Bool) : Betriebsuebergang.Pensionszusage :=
  Betriebsuebergang.pensionszusage gesamtrechtsnachfolge vorbehalt

/-- § 84 Abs 2: Abfindung gegen die Veräußerin, wenn die Zusage durch den Übergang wegfällt (abgelehnter Vorbehalt) und nicht widersprochen wurde.

    @key p84/abs2 -/
def lag_abfindungsAnspruch (zusage : Betriebsuebergang.Pensionszusage) (widersprochen : Bool) : Bool :=
  zusage == .abgelehnt && !widersprochen

/-- Nur bei Wegfall und ohne Widerspruch. -/
theorem lag_pension_faelle :
    lag_abfindungsAnspruch (lag_pensionszusage false true) false = true ∧
    lag_abfindungsAnspruch (lag_pensionszusage false true) true = false ∧
    lag_abfindungsAnspruch (lag_pensionszusage true true) false = false ∧
    lag_abfindungsAnspruch (lag_pensionszusage false false) false = false := by decide

/-! ### § 85: Haftung -/

/-- § 85 Abs 2 Satz 1 und 2: Die Veräußerin haftet für Ansprüche, die nach dem Übergang entstehen (Abfertigung) oder aus einem Leistungsfall danach
    stammen (Betriebspension), bis zum fünften Jahrestag und nur mit dem fiktiven Anspruch bzw. den Anwartschaften zum Übergang (Cent).

    @key p85/abs2/satz1, p85/abs2/satz2 -/
def lag_haftungVeraeusserin (uebergang entstehung : Datum) (fiktiv tatsaechlich : Nat) : Nat :=
  Betriebsuebergang.veraeussererHaftungAbfertigung uebergang entstehung fiktiv tatsaechlich

/-- § 85 Abs 2 Satz 3: Sind Sicherungsmittel übertragen, haftet sie nur für die Differenz zum fiktiven Anspruch und nur ein Jahr, nie für mehr als den Anspruch selbst (`tatsaechlich`).

    @key p85/abs2/satz3 -/
def lag_haftungMitSicherung (uebergang entstehung : Datum) (fiktiv sicherungsmittel tatsaechlich : Nat) : Nat :=
  if Datum.le entstehung (Datum.plusJahre uebergang 1) then min tatsaechlich (fiktiv - sicherungsmittel) else 0

/-- § 85 Abs 3: Nach Ablehnung gemäß § 82 Abs 5 haftet die Erwerberin für die Abfertigung nur mit dem, was bei ihr entstanden oder gewachsen ist (Cent).

    @key p85/abs3 -/
def lag_haftungErwerberinNachAblehnung (anspruchGesamt anspruchBeimUebergang : Nat) : Nat :=
  anspruchGesamt - anspruchBeimUebergang

/-- Grenzen: am fünften Jahrestag haftet sie noch, am Tag danach nicht; mit Sicherungsmitteln nur ein Jahr und nur für die Differenz
    (10 000,00 Euro fiktiv, 6 000,00 Euro übertragen). -/
theorem lag_haftung_grenzen :
    lag_haftungVeraeusserin ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ 1000000 1500000 = 1000000 ∧
    lag_haftungVeraeusserin ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ 1000000 1500000 = 0 ∧
    lag_haftungMitSicherung ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ 1000000 600000 1500000 = 400000 ∧
    lag_haftungMitSicherung ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ 1000000 600000 300000 = 300000 ∧
    lag_haftungMitSicherung ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ 1000000 600000 1500000 = 0 ∧
    lag_haftungMitSicherung ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 600000 1000000 1500000 = 0 ∧
    lag_haftungErwerberinNachAblehnung 1200000 1000000 = 200000 := by decide

/-- Ränder der Ablehnung: Erklärung am Übergangstag, Übergang genau einen Monat nach der Verständigung. -/
theorem lag_ablehnung_uebergangstag :
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ ⟨2027, 4, 12⟩ = .offen ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ ⟨2027, 4, 12⟩ = .ja ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 11⟩ ⟨2027, 4, 11⟩ = .offen ∧
    lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 4, 11⟩ ⟨2027, 4, 13⟩ = .nein ∧
    lag_endeNachAblehnung ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ ∧
    lag_kvEntgelt 200000 180000 = 200000 ∧ lag_kvEntgelt 180000 200000 = 200000 ∧
    lag_haftungVeraeusserin ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 1000000 400000 = 400000 ∧
    lag_haftungVeraeusserin ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 400000 1000000 = 400000 := by
  decide +kernel

end AustrianLawLean.LAG.Betriebsuebergang
