import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Arbeitsmedizin und Notarzt (§§ 38 bis 40b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 38 (`NOR40250633`), § 39 (`NOR40114441`), § 40 (`NOR40211900`), § 40a (`NOR40211901`), § 40b (`NOR40211902`); ergänzend § 241 Abs 1 und 2
(ältere Lehrgänge und Berechtigungen).

Zitate:
* **§ 40 Abs 2** (Auszug): „haben im Rahmen einer zumindest 33monatigen ärztlichen Berufsausübung als notärztliche
  Qualifikation“ die klinischen Kompetenzen, den Lehrgang „von zumindest 80 Lehreinheiten zu je mindestens 45 Minuten“,
  „zumindest an 20 dokumentierten notärztlichen Einsätzen“ und die Abschlussprüfung zu erwerben.
* **§ 40 Abs 7 Satz 2:** „Diese Fortbildungsveranstaltung ist spätestens bis zum 36. auf die Abschlussprüfung gemäß
  Abs. 2 Z 4 oder den Abschluss der letzten Fortbildung folgenden Monat zu absolvieren.“
* **§ 40 Abs 8:** „Wird innerhalb von 36 Monaten ab Abschluss der notärztlichen Qualifikation oder Besuch der letzten
  notärztlichen Fortbildungsveranstaltung keine anerkannte praktische und theoretische Fortbildungsveranstaltung im
  Ausmaß von zumindest 16 Einheiten besucht, ist die Abschlussprüfung gemäß Abs. 2 Z 4 zu wiederholen.“
* **§ 40a Abs 1** (Auszug): „einen von der Österreichischen Ärztekammer anerkannten Weiterbildungslehrgang […] im
  Gesamtausmaß von zumindest 60 Unterrichtseinheiten“; Voraussetzung ist „eine zumindest dreijährige Tätigkeit als
  Notärztin/Notarzt“.

## Rechtsprechung

OGH (Rechtssätze): zu §§ 38 bis 40b unter „ÄrzteG §N“ nichts Einschlägiges. VwGH: „ÄrzteG 1998 §40“ 0 Treffer.

## Spannungen

### Zwei Fristenden für die notärztliche Fortbildung

**Art:** Wortlaut. **Wortlaut:** § 40 Abs 7 verlangt die Fortbildung „bis zum 36. […] folgenden Monat“, Abs 8 knüpft
die Wiederholung der Prüfung an „innerhalb von 36 Monaten ab“ dem Abschluss. Der 36. folgende Monat reicht bis zu seinem
Ende, 36 Monate ab einem Tag enden früher. **Modell:** Bis zum Tag 36 Monate nach dem Abschluss ist die Fortbildung
rechtzeitig, nach dem Ende des 36. folgenden Monats nicht, dazwischen offen (`fortbildungRechtzeitig`). Dieselbe
Lesart gilt für die 48 Monate des § 40a Abs 4, dessen Text nur den Monat nennt (`leitendeFortbildungBis`).

## Annahmen

* Die Lehreinheiten sind je mindestens 45 Minuten lang; kürzere zählen nicht (Eingabe: Anzahl der vollen Einheiten).
* „Zumindest dreijährige Tätigkeit“ wird in Monaten eingegeben.
* Ist die Fortbildung versäumt, ist die Abschlussprüfung zu wiederholen (§ 40 Abs 8). Ob die Berechtigung bis dahin ruht,
  sagt das Gesetz nicht; `notarzttaetigkeitErlaubt` ist dann offen.

## Nicht modelliert

Die Verordnungen der Ärztekammer, der Inhalt der Lehrgänge und die Anrechnung ausländischer Qualifikationen.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p38/abs2/satz2: Blockform der Lehrgänge`
* `@nicht-modelliert 10011138/p38/abs3: Verordnungsermächtigung zu Lehrgängen, Bestätigungen und Zertifikaten`
* `@nicht-modelliert 10011138/p39/abs2: Anerkennung einer ausländischen Ausbildung als gleichwertig, reine Gleichwertigkeitswertung mit möglichen Auflagen`
* `@nicht-modelliert 10011138/p40/abs1: Umschreibung der Notärztin; die Voraussetzungen rechnen die Abs 2 bis 6`
* `@nicht-modelliert 10011138/p40/abs4: Orte des Kompetenzerwerbs unter Verantwortung der Leitung; die Kompetenzen werden als Eingabe geprüft`
* `@nicht-modelliert 10011138/p40/abs9: Anrechnung gleichwertiger ausländischer Qualifikationen, reine Gleichwertigkeitswertung`
* `@nicht-modelliert 10011138/p40a/abs5: Anrechnung gleichwertiger ausländischer Qualifikationen und Fortbildungen`
* `@nicht-modelliert 10011138/p40b: Verordnungsermächtigung der Ärztekammer zu Notarzt und Leitendem Notarzt`
-/

-- Modultabelle: §§ 38 bis 40b ÄrzteG (Arbeitsmedizin, Notarzt: Qualifikation, Fortbildung, Leitender Notarzt) | `aerzteg_notarzt_braucht_alle_voraussetzungen`, `aerzteg_fortbildung_zwischen_36_monaten_offen`, `aerzteg_turnusarzt_allein_mit_bestaetigung`

namespace AustrianLawLean.AerzteG.Notarzt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Arbeitsmedizin (§§ 38, 39) -/

/-- Wer nach § 38 Abs 1 als Arbeitsmediziner tätig werden will. -/
inductive Arztgruppe where
  /-- Approbiert, Allgemeinmedizin oder Facharzt. -/
  | selbststaendigBerechtigt
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p38/abs1, 10011138/p38/abs2/satz1
    § 38 Abs 1 und 2: Arbeitsmediziner besuchen einen anerkannten Lehrgang von mindestens zwölf Wochen. `gleichgestellt`:
    Es genügt auch ein alter Lehrgang nach § 39 Abs 1 (`altlehrgangGilt`) oder eine von der Ärztekammer nach § 39 Abs 2 als
    gleichwertig anerkannte ausländische Ausbildung. -/
def arbeitsmedizinQualifiziert (g : Arztgruppe) (lehrgangAnerkannt : Bool) (wochen : Nat) (gleichgestellt : Bool) : Bool :=
  g == .selbststaendigBerechtigt && (gleichgestellt || (lehrgangAnerkannt && 12 ≤ wochen))

/-- @key 10011138/p38/abs2/satz3
    § 38 Abs 2: Nach dem Lehrgang ist der regelmäßige Besuch zu bestätigen. -/
def besuchsbestaetigungAuszustellen (lehrgangBeendet regelmaessigBesucht : Bool) : Bool :=
  lehrgangBeendet && regelmaessigBesucht

/-- @key 10011138/p38/abs4/satz1, 10011138/p38/abs4/satz2
    § 38 Abs 4: Anerkennung bei Übereinstimmung mit der Verordnung; Rücknahme, wenn sich Umstände geändert haben oder
    eine Voraussetzung ursprünglich fehlte. -/
def lehrgangAnerkennungBesteht (entsprichtVerordnung umstaendeGeaendert urspruenglichGefehlt : Bool) : Bool :=
  entsprichtVerordnung && !umstaendeGeaendert && !urspruenglichGefehlt

/-- @key 10011138/p39/abs1
    § 39 Abs 1: Ein vor dem 1. Jänner 1984 am Bundesinstitut für Gesundheitswesen erfolgreich zurückgelegter
    vierwöchiger Lehrgang gilt als Lehrgang nach § 38. -/
def altlehrgangGilt (abgeschlossen : Datum) (amBundesinstitut erfolgreich : Bool) (wochen : Nat) : Bool :=
  amBundesinstitut && erfolgreich && wochen == 4 && Datum.lt abgeschlossen ⟨1984, 1, 1⟩

/-! ## Notärztliche Qualifikation (§ 40) -/

/-- Wer die Qualifikation erwerben darf (§ 40 Abs 3). -/
inductive Erwerber where
  /-- Turnusarzt in Ausbildung für Allgemeinmedizin. -/
  | turnusAllgemeinmedizin
  /-- Turnusarzt in Ausbildung zum Facharzt eines klinischen Sonderfachs; `ausgenommen`: Sonderfach nach § 15 Abs 1
      Z 14 bis 16 ÄAO 2015. -/
  | turnusKlinisch (ausgenommen : Bool)
  /-- Ärztin für Allgemeinmedizin. -/
  | allgemeinmedizin
  /-- Facharzt eines klinischen Sonderfachs; `ausgenommen` wie oben. -/
  | facharztKlinisch (ausgenommen : Bool)
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p40/abs3/satz1, 10011138/p40/abs3/z1-2
    § 40 Abs 3: Wer zum Erwerb berechtigt ist. -/
def zumErwerbBerechtigt : Erwerber → Bool
  | .turnusAllgemeinmedizin | .allgemeinmedizin => true
  | .turnusKlinisch a | .facharztKlinisch a => !a
  | .andere => false

/-- Ist es ein Turnusarzt nach § 40 Abs 3 Z 1? -/
def istTurnusarzt : Erwerber → Bool
  | .turnusAllgemeinmedizin | .turnusKlinisch _ => true
  | .allgemeinmedizin | .facharztKlinisch _ | .andere => false

/-- Der Stand der Voraussetzungen des § 40 Abs 2. -/
structure Qualifikation where
  /-- Monate ärztlicher Berufsausübung. -/
  berufsMonate : Nat
  /-- Z 1: alle klinischen Kompetenzen der lit a bis f erworben. -/
  kompetenzen : Bool
  /-- Z 2: Lehreinheiten (je mindestens 45 Minuten) des anerkannten Lehrgangs. -/
  lehreinheiten : Nat
  /-- Z 3: dokumentierte Einsätze. -/
  einsaetze : Nat
  /-- Z 3: Turnusärzte: unter Supervision im Rahmen krankenanstaltenangebundener Dienste. -/
  supervisionEingehalten : Bool
  /-- Z 4: Abschlussprüfung nach den Voraussetzungen der Z 1 bis 3 bestanden. -/
  pruefung : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p40/abs2/satz1, 10011138/p40/abs2/z1-4
    § 40 Abs 2 und 3: Wer zum Erwerb berechtigt ist, braucht 33 Monate Berufsausübung, Kompetenzen, Lehrgang mit 80
    Einheiten, 20 Einsätze (Turnusärzte supervidiert) und danach die Abschlussprüfung. Die Anrechnung ausländischer
    Qualifikationen (Abs 9) steckt in den Eingaben. -/
def qualifikationErfuellt (wer : Erwerber) (q : Qualifikation) : Bool :=
  zumErwerbBerechtigt wer && 33 ≤ q.berufsMonate && q.kompetenzen && 80 ≤ q.lehreinheiten && 20 ≤ q.einsaetze &&
    (!istTurnusarzt wer || q.supervisionEingehalten) && q.pruefung

/-- @key 10011138/p40/abs5/satz1, 10011138/p40/abs5/z1-2
    § 40 Abs 5: Ein Turnusarzt darf ohne Anleitung und Aufsicht einer Notärztin an Einsätzen krankenanstaltenangebundener
    Dienste teilnehmen, wenn er alle Voraussetzungen des Abs 2 erfüllt und die Leitung das schriftlich bestätigt. -/
def turnusOhneAufsicht (alleVoraussetzungen schriftlicheBestaetigung angebunden : Bool) : Bool :=
  alleVoraussetzungen && schriftlicheBestaetigung && angebunden

/-- Worauf sich jemand für die notärztliche Tätigkeit stützt. -/
inductive Grundlage where
  /-- § 40 Abs 6: selbständig berechtigt, qualifiziert, mit notärztlichem Diplom. -/
  | diplom (selbststaendigBerechtigt qualifiziert diplomAusgestellt : Bool)
  /-- § 40 Abs 5: Turnusarzt; Eingabe ist das Ergebnis von `turnusOhneAufsicht`. -/
  | turnusarzt (ohneAufsicht : Bool)
  /-- § 241 Abs 1 und 2: alter Lehrgang, bis 30. Juni 2022 begonnen, oder Berechtigung, die bei Inkrafttreten des BGBl. I
      Nr. 20/2019 schon bestand. -/
  | altberechtigt
  deriving DecidableEq, Repr

/-- @key 10011138/p40/abs6/satz1
    § 40 Abs 6: Darf diese Person in organisierten Notarztdiensten tätig sein? Selbständig Berechtigte mit Qualifikation und
    Diplom, Turnusärzte nach Abs 5 und Altberechtigte nach § 241. `fortbildung`: Ist die letzte Fortbildung rechtzeitig
    (`fortbildungRechtzeitig`) oder ihre Frist noch offen (`.ja`)? Ist sie versäumt oder unklar, bleibt es offen: Dann ist
    die Prüfung zu wiederholen (Abs 8). -/
def notarzttaetigkeitErlaubt (g : Grundlage) (fortbildung : Wertung) : Wertung :=
  let grund := match g with
    | .diplom s q d => s && q && d
    | .turnusarzt o => o
    | .altberechtigt => true
  if !grund then .nein else if fortbildung == .ja then .ja else .offen

/-- @key 10011138/p40/abs6/satz2, 10011138/p40/abs6/satz3
    § 40 Abs 6: Notärzte, auch Turnusärzte nach Abs 3 Z 1, tragen im Einsatz Schutzkleidung mit der Aufschrift
    „Notärztin“ oder „Notarzt“. -/
def schutzkleidungPflicht (imEinsatz alsNotarztOderTurnus : Bool) : Bool :=
  imEinsatz && alsNotarztOderTurnus

/-- @key 10011138/p40/abs7/satz1
    § 40 Abs 7: Die Fortbildung hat mindestens 16 Lehreinheiten (je mindestens 45 Minuten). -/
def fortbildungUmfangAusreichend (lehreinheiten : Nat) : Bool := 16 ≤ lehreinheiten

/-- Der letzte Tag des n-ten auf `ab` folgenden Monats. -/
def monatsEndeNach (ab : Datum) (n : Nat) : Datum :=
  let d := Datum.plusMonate ⟨ab.jahr, ab.monat, 1⟩ n
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- @key 10011138/p40/abs7/satz2, 10011138/p40/abs8
    § 40 Abs 7 und 8: Fortbildung spätestens im 36. Monat nach Prüfung oder letzter Fortbildung: sicher rechtzeitig bis
    36 Monate nach diesem Tag, sicher zu spät nach Ende des 36. folgenden Monats. Zu spät heißt: Prüfung wiederholen. -/
def fortbildungRechtzeitig (abschluss besuch : Datum) : Wertung :=
  if Datum.lt besuch abschluss then .offen
  else if Datum.le besuch (Datum.plusMonate abschluss 36) then .ja
  else if Datum.lt (monatsEndeNach abschluss 36) besuch then .nein
  else .offen

/-! ## Leitende Notärztin (§ 40a) -/

/-- @key 10011138/p40a/abs1/satz2, 10011138/p40a/abs1/satz3
    § 40a Abs 1: Teilnahme am Weiterbildungslehrgang: mindestens drei Jahre Notarzttätigkeit (organisierter Dienst oder
    Krankenanstalt) und gültige Berechtigung. -/
def weiterbildungZugang (monateNotarzt : Nat) (gueltigeBerechtigung : Bool) : Bool :=
  36 ≤ monateNotarzt && gueltigeBerechtigung

/-- @key 10011138/p40a/abs1/satz1, 10011138/p40a/abs2/satz1
    § 40a Abs 1 und 2: Lehrgang mit mindestens 60 Einheiten und Prüfung, dann Diplom; erst damit darf die leitende
    Tätigkeit ausgeübt werden. -/
def leitungErlaubt (zugang : Bool) (einheiten : Nat) (pruefung diplom : Bool) : Bool :=
  zugang && 60 ≤ einheiten && pruefung && diplom

/-- @key 10011138/p40a/abs2/satz2, 10011138/p40a/abs3
    § 40a Abs 2 und 3: Leitende Notärzte führen die Bezeichnung, sind gegenüber Ärzten und Sanitätern am Einsatz
    weisungsbefugt und tragen gekennzeichnete Schutzkleidung. -/
def weisungsbefugt (leitendeNotaerztin beteiligtAmEinsatz : Bool) : Bool :=
  leitendeNotaerztin && beteiligtAmEinsatz

/-- @key 10011138/p40a/abs4/satz1, 10011138/p40a/abs4/satz2, 10011138/p40a/abs4/satz3
    § 40a Abs 4: Fortbildung mit 16 Einheiten spätestens im 48. Monat nach Lehrgang oder letzter Fortbildung; sie kann
    auch als Fortbildung nach § 40 Abs 7 anerkannt werden. Letzter Tag des 48. folgenden Monats. -/
def leitendeFortbildungBis (abschluss : Datum) : Datum := monatsEndeNach abschluss 48

/-! ## Befunde -/

/-- Vollständig nur mit allen Voraussetzungen; ein Turnusarzt braucht auch die Supervision. -/
theorem aerzteg_notarzt_braucht_alle_voraussetzungen :
    qualifikationErfuellt .allgemeinmedizin ⟨33, true, 80, 20, false, true⟩ = true ∧
    qualifikationErfuellt .turnusAllgemeinmedizin ⟨33, true, 80, 20, false, true⟩ = false ∧
    qualifikationErfuellt .turnusAllgemeinmedizin ⟨33, true, 80, 20, true, true⟩ = true ∧
    qualifikationErfuellt .allgemeinmedizin ⟨32, true, 80, 20, true, true⟩ = false ∧
    qualifikationErfuellt .allgemeinmedizin ⟨33, false, 80, 20, true, true⟩ = false ∧
    qualifikationErfuellt .allgemeinmedizin ⟨33, true, 79, 20, true, true⟩ = false ∧
    qualifikationErfuellt .allgemeinmedizin ⟨33, true, 80, 19, true, true⟩ = false ∧
    qualifikationErfuellt .allgemeinmedizin ⟨33, true, 80, 20, true, false⟩ = false ∧
    qualifikationErfuellt .andere ⟨33, true, 80, 20, true, true⟩ = false ∧
    qualifikationErfuellt (.turnusKlinisch false) ⟨33, true, 80, 20, false, true⟩ = false ∧
    qualifikationErfuellt (.facharztKlinisch false) ⟨33, true, 80, 20, false, true⟩ = true ∧
    qualifikationErfuellt (.facharztKlinisch true) ⟨33, true, 80, 20, true, true⟩ = false := by
  decide

/-- Abschlussprüfung am 10. März 2027: Fortbildung bis 10. März 2030 rechtzeitig, ab 1. April 2030 zu spät,
    dazwischen offen. -/
theorem aerzteg_fortbildung_zwischen_36_monaten_offen :
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2030, 3, 10⟩ = .ja ∧
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2030, 3, 11⟩ = .offen ∧
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2030, 3, 31⟩ = .offen ∧
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2030, 4, 1⟩ = .nein ∧
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    fortbildungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧
    leitendeFortbildungBis ⟨2027, 3, 10⟩ = ⟨2031, 3, 31⟩ ∧ monatsEndeNach ⟨2028, 2, 5⟩ 12 = ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- Allein an Einsätze darf ein Turnusarzt nur mit allen Voraussetzungen und schriftlicher Bestätigung. -/
theorem aerzteg_turnusarzt_allein_mit_bestaetigung :
    turnusOhneAufsicht true true true = true ∧ turnusOhneAufsicht false true true = false ∧
    turnusOhneAufsicht true false true = false ∧ turnusOhneAufsicht true true false = false := by
  decide

example :
    arbeitsmedizinQualifiziert .selbststaendigBerechtigt true 12 false = true ∧
    arbeitsmedizinQualifiziert .selbststaendigBerechtigt true 11 false = false ∧
    arbeitsmedizinQualifiziert .andere true 12 true = false ∧
    arbeitsmedizinQualifiziert .selbststaendigBerechtigt false 12 false = false ∧
    arbeitsmedizinQualifiziert .selbststaendigBerechtigt false 4 true = true ∧
    besuchsbestaetigungAuszustellen true true = true ∧ besuchsbestaetigungAuszustellen true false = false ∧
    besuchsbestaetigungAuszustellen false true = false ∧
    lehrgangAnerkennungBesteht true false false = true ∧ lehrgangAnerkennungBesteht true true false = false ∧
    lehrgangAnerkennungBesteht true false true = false ∧ lehrgangAnerkennungBesteht false false false = false ∧
    altlehrgangGilt ⟨1983, 12, 31⟩ true true 4 = true ∧ altlehrgangGilt ⟨1984, 1, 1⟩ true true 4 = false ∧
    altlehrgangGilt ⟨1983, 1, 1⟩ false true 4 = false ∧ altlehrgangGilt ⟨1983, 1, 1⟩ true false 4 = false ∧
    altlehrgangGilt ⟨1983, 1, 1⟩ true true 3 = false ∧
    zumErwerbBerechtigt .turnusAllgemeinmedizin = true ∧ zumErwerbBerechtigt (.turnusKlinisch false) = true ∧
    zumErwerbBerechtigt (.turnusKlinisch true) = false ∧ zumErwerbBerechtigt .allgemeinmedizin = true ∧
    zumErwerbBerechtigt (.facharztKlinisch true) = false ∧ zumErwerbBerechtigt .andere = false ∧
    notarzttaetigkeitErlaubt (.diplom true true true) .ja = .ja ∧
    notarzttaetigkeitErlaubt (.diplom false true true) .ja = .nein ∧
    notarzttaetigkeitErlaubt (.diplom true false true) .ja = .nein ∧
    notarzttaetigkeitErlaubt (.diplom true true false) .ja = .nein ∧
    notarzttaetigkeitErlaubt (.diplom true true true) .nein = .offen ∧
    notarzttaetigkeitErlaubt (.diplom true true true) .offen = .offen ∧
    notarzttaetigkeitErlaubt (.turnusarzt true) .ja = .ja ∧ notarzttaetigkeitErlaubt (.turnusarzt false) .ja = .nein ∧
    notarzttaetigkeitErlaubt .altberechtigt .ja = .ja ∧ notarzttaetigkeitErlaubt .altberechtigt .nein = .offen ∧
    schutzkleidungPflicht true true = true ∧ schutzkleidungPflicht false true = false ∧
    fortbildungUmfangAusreichend 16 = true ∧ fortbildungUmfangAusreichend 15 = false ∧
    weiterbildungZugang 36 true = true ∧ weiterbildungZugang 35 true = false ∧ weiterbildungZugang 36 false = false ∧
    leitungErlaubt true 60 true true = true ∧ leitungErlaubt true 59 true true = false ∧
    leitungErlaubt false 60 true true = false ∧ leitungErlaubt true 60 false true = false ∧
    leitungErlaubt true 60 true false = false ∧ weisungsbefugt true true = true ∧ weisungsbefugt true false = false ∧
    weisungsbefugt false true = false := by
  decide

end AustrianLawLean.AerzteG.Notarzt
