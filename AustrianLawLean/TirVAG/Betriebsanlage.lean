import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Veranstaltungsgesetz 2003: Betriebsanlagen, Überprüfung, Mängel, Untersagung des Betriebs (§§ 11 bis 15)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 11 LTI40035864, § 12 LTI40035865, § 13 LTI40035866, § 14
LTI40035867, § 15 LTI40035868 (alle in Kraft seit 31. Jänner 2014); abgerufen am 25. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 11 Abs 2: „Jede geplante wesentliche Änderung der einer Anmeldung zugrunde liegenden Betriebsanlage ist der Behörde schriftlich
anzuzeigen. Eine Änderung ist wesentlich, wenn sie geeignet ist, die Erfordernisse nach § 3 erheblich zu berühren,“ (insbesondere
Lage, Beschaffenheit, Verwendungszweck, Betrieb) und „Der Austausch von gleichartigen Maschinen und Geräten sowie Maßnahmen zur
Instandhaltung oder Instandsetzung von Anlagen gelten nicht als wesentliche Änderungen.“

§ 12 Abs 1: „Der Veranstalter hat eine Betriebsanlage, die die Interessen nach § 3 lit. b oder c beeinträchtigen kann, auf seine
Kosten längstens alle zwei Jahre daraufhin überprüfen zu lassen, ob sie den Erfordernissen nach § 3 und sonstigen Anordnungen
entspricht.“ Die Behörde kann den Zeitraum verkürzen.

§ 13 Abs 2: „Wurde ein Mangel bei einer periodischen Überprüfung festgestellt, so hat das Prüforgan spätestens nach vier Wochen zu
überprüfen, ob der Mangel behoben worden ist.“

§ 14 Abs 2: „Die Betriebsanlage darf erst nach der Behebung des Mangels, wenn der Mangel durch eine Überprüfung festgestellt worden
ist, erst nach einer neuerlichen Überprüfung durch ein nach § 12 Abs. 2 befugtes Organ, wieder in Betrieb genommen werden.“

§ 15 Abs 1: „Die Behörde hat dem Veranstalter den Betrieb einer Anlage mit Bescheid zu untersagen, wenn a) die Verpflichtung zur
periodischen Überprüfung nach § 12 Abs. 1 nicht erfüllt wird, b) einem Auftrag zur Behebung von Mängeln nach § 13 Abs. 3 oder zur
Einbringung eines Sanierungskonzeptes nicht, nicht vollständig oder nicht rechtzeitig entsprochen wird oder c) die Betriebsanlage
entgegen dem § 14 betrieben wird.“

§ 15 Abs 4: „Liegen Mängel vor, die eine erhebliche Beeinträchtigung der Erfordernisse nach § 3 darstellen und deren Behebung
technisch nicht möglich oder wirtschaftlich nicht vertretbar ist, so hat die Behörde“ (die Beseitigung aufzutragen).

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem 31. Jänner 2014 `none`. Die früheren Fassungen sind nicht gelesen. § 33
Abs 5 verlangt für ältere Betriebsanlagen den Stand der Technik ihrer Errichtung; das betrifft § 3 und ist hier eine Eingabe.

## Rechtsprechung

Gesucht am 25. Dezember 2026 im RIS (Rechtssätze VwGH, Suchworte ‚Tiroler Veranstaltungsgesetz‘: 14 Treffer; LVwG, Suchworte ‚Tiroler Veranstaltungsgesetz 2003‘: 50 Treffer, nach
Normen gefiltert): zu §§ 11 bis 15 des Gesetzes von 2003 kein Treffer.

## Annahmen und Lesarten

1. **Längstens alle zwei Jahre:** Die nächste Überprüfung ist bis zum zweiten Jahrestag der letzten rechtzeitig. Ob das Ende an einem
   freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: bis dahin `offen`
   (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Die erste Überprüfung ist nicht geregelt (`none`). Verkürzt die
   Behörde den Zeitraum, gilt der kürzere in Monaten.
2. **Vier Wochen** nach § 13 Abs 2 sind 28 Tage ab der Feststellung des Mangels, das Ende wie bei Annahme 1.

## Nicht modelliert

* § 12 Abs 2 bis 4 (wer prüfen darf, Befund, Sofortmaßnahmen), § 13 Abs 1 und 3 bis 7 (Behebung, Aufträge, zusätzliche Auflagen,
  Sanierungskonzept), § 15 Abs 2 und 3.
* § 11 Abs 1 und die sinngemäße Anwendung der §§ 6 bis 8 auf angezeigte Änderungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 15 Tiroler Veranstaltungsgesetz 2003 | `betrieb_beispiele`, `tirol_zwei_jahre_grenzen`, `nachkontrolle_grenzen`

namespace AustrianLawLean.TirVAG.Betriebsanlage

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Grundlagen.Fristende
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung der §§ 11 bis 15. -/
def fassung : Datum := { jahr := 2014, monat := 1, tag := 31 }

/-- § 11 Abs 2: Ist die geplante Änderung wesentlich und damit anzuzeigen? `gleichartigerAustauschOderInstandhaltung` schließt das
aus, auch wenn die Änderung sonst geeignet wäre. -/
def wesentlich (stichtag : Datum) (gleichartigerAustauschOderInstandhaltung : Bool) (beruehrtErheblich : Wertung) : Option Wertung :=
  if Datum.le fassung stichtag then some (if gleichartigerAustauschOderInstandhaltung then .nein else beruehrtErheblich) else none

/-- § 12 Abs 1: der längste Abstand in Monaten; `verkuerzt` ist der durch Bescheid verkürzte Zeitraum. -/
def abstandMonate (verkuerzt : Option Nat) : Nat :=
  match verkuerzt with | none => 24 | some m => min m 24

/-- § 12 Abs 1: Ist eine Überprüfung am Tag `tag` nach der Überprüfung am Tag `letzte` noch rechtzeitig? `none`: vor der Fassung oder
noch nie überprüft (nicht geregelt) oder `tag` vor der letzten Überprüfung (unmögliche Eingabe). Annahme: Die Anlage kann die Interessen nach § 3 lit b oder c beeinträchtigen; nur für solche
Anlagen gilt § 12 Abs 1. -/
def naechsteRechtzeitig (letzte : Option Datum) (verkuerzt : Option Nat) (tag : Datum) : Option Wertung :=
  if Datum.le fassung tag then
    match letzte with
    | none => none
    | some l =>
      if Datum.lt tag l then none else
      let ende := Datum.plusMonate l (abstandMonate verkuerzt)
      some (if Datum.lt ende fassung then .nein else rechtzeitigMitOderOhneVerschiebung ende tag)
  else none

/-- § 13 Abs 2: Kontrolliert das Prüforgan am Tag `tag` die Behebung eines am Tag `festgestellt` festgestellten Mangels rechtzeitig? -/
def nachkontrolleRechtzeitig (festgestellt tag : Datum) : Option Wertung :=
  if Datum.le fassung festgestellt && Datum.le festgestellt tag then
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage festgestellt 28) tag)
  else none

/-- § 14 Abs 1: Muss der Veranstalter die Anlage sofort außer Betrieb nehmen? -/
def ausserBetriebZuNehmen (stichtag : Datum) (erheblichBeeintraechtigt erkanntOderGeprueft : Wertung) : Option Wertung :=
  if Datum.le fassung stichtag then some (Wertung.und erheblichBeeintraechtigt erkanntOderGeprueft) else none

/-- § 14 Abs 2: Steht § 14 Abs 2 der Wiederinbetriebnahme nicht entgegen? Eine Untersagung nach § 15 Abs 1 bleibt außer Betracht. `durchPruefung`: Der Mangel wurde durch eine Überprüfung
festgestellt. -/
def wiederInbetriebnahme (stichtag : Datum) (behoben durchPruefung neuePruefungBefugt : Bool) : Option Bool :=
  if Datum.le fassung stichtag then some (behoben && (!durchPruefung || neuePruefungBefugt)) else none

/-- § 15 Abs 1: Muss die Behörde den Betrieb untersagen? -/
def betriebZuUntersagen (stichtag : Datum) (pruefpflichtVerletzt auftragNichtErfuellt entgegenParagraf14 : Wertung) : Option Wertung :=
  if Datum.le fassung stichtag then
    some (Wertung.oder pruefpflichtVerletzt (Wertung.oder auftragNichtErfuellt entgegenParagraf14))
  else none

/-- § 15 Abs 4: Ist die Beseitigung aufzutragen? -/
def beseitigungAufzutragen (stichtag : Datum) (erheblich technischUnmoeglich wirtschaftlichUnvertretbar : Wertung) : Option Wertung :=
  if Datum.le fassung stichtag then
    some (Wertung.und erheblich (Wertung.oder technischUnmoeglich wirtschaftlichUnvertretbar))
  else none

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- § 11 Abs 2 letzter Satz der Begriffsbestimmung: Gleichartiger Austausch und Instandhaltung sind nie wesentlich. -/
theorem gleichartiger_austausch_nie_wesentlich (d : Datum) (w : Wertung) (hd : Datum.le fassung d = true) :
    wesentlich d true w = some .nein := by
  simp [wesentlich, hd]

example : wesentlich beispielTag true .ja = some .nein := gleichartiger_austausch_nie_wesentlich _ _ (by decide +kernel)

/-- § 12 Abs 1: Überprüft am 15. Juni 2025 (Sonntag), ist die nächste bis zum 15. Juni 2027 rechtzeitig, am 16. nicht mehr; mit auf
ein Jahr verkürztem Zeitraum schon nach dem 15. Juni 2026 nicht mehr. Ein Bescheid kann den Zeitraum nicht verlängern. -/
theorem tirol_zwei_jahre_grenzen :
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 15 }) none beispielTag = some .ja ∧
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 15 }) none { jahr := 2027, monat := 6, tag := 16 } = some .nein ∧
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 15 }) (some 12) { jahr := 2026, monat := 6, tag := 15 } = some .ja ∧
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 15 }) (some 12) { jahr := 2026, monat := 6, tag := 16 } = some .nein ∧
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 15 }) (some 36) { jahr := 2027, monat := 6, tag := 16 } = some .nein ∧
    naechsteRechtzeitig (some { jahr := 2025, monat := 6, tag := 12 }) none { jahr := 2027, monat := 6, tag := 14 } = some .offen ∧
    naechsteRechtzeitig none none beispielTag = none ∧
    naechsteRechtzeitig (some { jahr := 2027, monat := 6, tag := 16 }) none beispielTag = none ∧
    naechsteRechtzeitig (some beispielTag) none beispielTag = some .ja ∧
    naechsteRechtzeitig (some { jahr := 1990, monat := 1, tag := 1 }) none beispielTag = some .nein ∧
    naechsteRechtzeitig (some { jahr := 2012, monat := 1, tag := 1 }) none { jahr := 2014, monat := 1, tag := 30 } = none := by
  decide +kernel

/-- § 13 Abs 2: Vier Wochen nach dem 18. Mai 2027 (Dienstag) ist der 15. Juni. -/
theorem nachkontrolle_grenzen :
    nachkontrolleRechtzeitig { jahr := 2027, monat := 5, tag := 18 } beispielTag = some .ja ∧
    nachkontrolleRechtzeitig { jahr := 2027, monat := 5, tag := 18 } { jahr := 2027, monat := 6, tag := 16 } = some .nein ∧
    nachkontrolleRechtzeitig { jahr := 2027, monat := 5, tag := 18 } { jahr := 1999, monat := 1, tag := 1 } = none ∧
    nachkontrolleRechtzeitig { jahr := 2014, monat := 1, tag := 30 } { jahr := 2014, monat := 2, tag := 1 } = none := by
  decide +kernel

/-- § 14 Abs 2: Wurde der Mangel durch eine Überprüfung festgestellt, genügt die bloße Behebung nie. -/
theorem ohne_nachpruefung_nie_wieder (d : Datum) (behoben : Bool) (hd : Datum.le fassung d = true) :
    wiederInbetriebnahme d behoben true false = some false := by
  simp [wiederInbetriebnahme, hd]

example : wiederInbetriebnahme beispielTag true true false = some false := ohne_nachpruefung_nie_wieder _ _ (by decide +kernel)

/-- §§ 14 und 15 an Beispielen. -/
theorem betrieb_beispiele :
    ausserBetriebZuNehmen beispielTag .ja .ja = some .ja ∧
    ausserBetriebZuNehmen beispielTag .ja .nein = some .nein ∧
    ausserBetriebZuNehmen beispielTag .nein .ja = some .nein ∧
    wiederInbetriebnahme beispielTag true false false = some true ∧
    wiederInbetriebnahme beispielTag true true true = some true ∧
    wiederInbetriebnahme beispielTag false false true = some false ∧
    betriebZuUntersagen beispielTag .nein .nein .nein = some .nein ∧
    betriebZuUntersagen beispielTag .ja .nein .nein = some .ja ∧
    betriebZuUntersagen beispielTag .nein .ja .nein = some .ja ∧
    betriebZuUntersagen beispielTag .nein .nein .ja = some .ja ∧
    beseitigungAufzutragen beispielTag .ja .ja .nein = some .ja ∧
    beseitigungAufzutragen beispielTag .ja .nein .ja = some .ja ∧
    beseitigungAufzutragen beispielTag .ja .nein .nein = some .nein ∧
    beseitigungAufzutragen beispielTag .nein .ja .ja = some .nein ∧
    wesentlich beispielTag false .ja = some .ja ∧
    wesentlich { jahr := 2014, monat := 1, tag := 30 } false .ja = none := by
  decide +kernel

end AustrianLawLean.TirVAG.Betriebsanlage
