import AustrianLawLean.WaffG.Registrierung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Waffenregister: Auszug, Auskunft, Löschung, Meldungen an die Waffenbehörde (§§ 54–56b WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 54 (`NOR40271951`), § 55 (`NOR40271957`), § 55a (`NOR40271958`), § 56 (`NOR40271959`), § 56a (`NOR40271960`), § 56b (`NOR40271961`) in Kraft ab 28. April 2026.

* **Auszug:** Die Waffenbehörde bescheinigt auf Antrag, welche Schusswaffen auf einen registriert sind und seit wann. Mit ID Austria geht das auch online und kostenlos, soweit es technisch möglich ist.
* **Wer Daten bekommt:** Sicherheitsbehörden, Staatsanwaltschaft, Gerichte und einige andere Stellen für ihre Aufgaben, dazu ermächtigte Waffenhändler. Nachbarn, Vermieter oder Arbeitgeber nennt das Gesetz nicht.
* **Wie lange:** Zehn Jahre nach der Vernichtung der Schusswaffe werden die Daten gesperrt, nach 30 Jahren gelöscht.
* **Jagdkarte:** Wird sie entzogen, erfährt es die Waffenbehörde sofort. Läuft sie ab, erfährt sie es nach 14 Monaten.
* **Gesundheitsdaten:** Ämter und die Sozialversicherung müssen der Waffenbehörde auf Anfrage Daten geben, die sie für die Prüfung der Verlässlichkeit braucht, auch über die Gesundheit.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 54 bis 56b WaffG.

* **VwGH 2005/03/0059** (Dokumentnummer `JWR_2005030059_20050906X01`): § 56 richtet sich »ausschließlich an zum Handel« berechtigte Gewerbetreibende, nicht an ihre Verkäufer.

## Befunde

* **Kein Widerspruch gegen den Eintrag** (`waffg_register_rechte`): Auskunft und Berichtigung kann man verlangen, der Verarbeitung aber nicht widersprechen.
* **Der Eintrag bleibt lange** (`waffg_register_loeschung`): Solange die Schusswaffe besteht, läuft keine Frist.
* **Händler ohne Zugang zum Register** (`waffg_haendler_anfrage`) müssen vor dem Verkauf bei der Behörde anfragen und die Antwort abwarten, auch wenn sie länger als drei Werktage braucht.
* **Jagdkarte abgelaufen** (`waffg_jagdkarte_meldung`): Die Behörde erfährt es vier Monate vor dem Ende der 18 Monate, in denen der Jäger handeln muss.
* **Falscher Verweis:** § 13 Abs 5 verweist für die Verständigung der Waffenbehörde auf „§ 56a Abs. 2 zweiter Satz“. Dieser Satz regelt etwas anderes. Gemeint ist wohl § 56b Abs 1 Z 1 und 2, der seinerseits auf § 13 Abs 5 verweist.

## Auslegung

* **Private:** § 55 Abs 4 erlaubt Übermittlungen „nur“, wenn ein Gesetz sie ausdrücklich erlaubt. Für private Anfragen sagt das Modell deshalb `nein`.
* **Zollbehörden** bekommen die Daten nur bis zehn Jahre nach der Vernichtung. Das Modell unterscheidet das nicht.
* **Ärzte und Krankenhäuser** sind in § 56a Abs 5 nicht genannt, wenn sie nicht zu einer Behörde oder zur Sozialversicherung gehören. Ob sie etwas melden dürfen, regeln andere Gesetze.
* **Jahre und Monate:** Das Modell zählt Kalenderjahre und Kalendermonate und verschiebt das Ende nicht auf einen Werktag.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder.

## Nicht modelliert

* Welche Daten genau im Register stehen (§ 55 Abs 1): unter anderem Name, Adresse, Telefonnummer, Waffendaten, frühere Besitzer und das Ergebnis von Gutachten.
* Wer im Register wofür verantwortlich ist, technische Vorgaben und Protokolle. Protokolle über Abfragen werden drei Jahre aufgehoben.
* Die Höhe der Gebühr, wenn man den Auszug auf Papier beantragt.

@nicht-modelliert p54/abs1: Grundsatz der Erforderlichkeit und Verhältnismäßigkeit
@nicht-modelliert p54/abs2/satz1: Befugnis zur automatischen Verarbeitung
@nicht-modelliert p54/abs2/satz2: Befugnis zur automatischen Verarbeitung
@nicht-modelliert p54/abs2/satz3: Daten dritter Personen
@nicht-modelliert p54/abs2a: Gesundheitsdaten in Verfahren
@nicht-modelliert p54/abs2b/satz2: Information der Betroffenen
@nicht-modelliert p54/abs3: Aufgaben des Bundesrechenzentrums
@nicht-modelliert p55/abs1: Datenarten im Register, im Kopf genannt
@nicht-modelliert p55/abs1a: Zuständigkeit für Auskünfte
@nicht-modelliert p55/abs2: Rolle des Innenministers
@nicht-modelliert p55/abs3/satz1: Rolle der Händler
@nicht-modelliert p55/abs5/satz3: Aufhebung der Sperre für Polizei und Strafverfolgung
@nicht-modelliert p55/abs6: Inhalt der Auskunft
@nicht-modelliert p55/abs7: regelmäßige Überprüfung durch die Behörde
@nicht-modelliert p55/abs8: Abgleich mit dem Melderegister
@nicht-modelliert p55/abs9/satz2: technische Vorkehrungen
@nicht-modelliert p55/abs10: Protokolldaten, im Kopf genannt
@nicht-modelliert p56/abs2: andere Stelle für die Anfrage
@nicht-modelliert p56/abs3: Verwechslungsgefahr bei Namen
@nicht-modelliert p56/abs4: Verwechslungsgefahr bei Namen
@nicht-modelliert p56/abs5: Aufbewahrung der Anfragen
@nicht-modelliert p56a/abs1: Meldungen an andere EU-Staaten
@nicht-modelliert p56a/abs2: Daten aus Strafverfahren
@nicht-modelliert p56a/abs3: Daten aus Strafverfahren
@nicht-modelliert p56a/abs4: Daten aus Strafverfahren
@nicht-modelliert p56a/abs5/satz2: Ergebnisse der Stellung, siehe `WaffG.AlteWaffenBehalten`
@nicht-modelliert p56a/abs5/satz3: Weitergabe an den Gutachter
@nicht-modelliert p56a/abs6: Daten für den Gutachter
@nicht-modelliert p56b/abs2/satz2: Angabe der Gründe

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54–56b WaffG, VwGH 2005/03/0059 | `waffg_registerauszug`, `waffg_register_wer`, `waffg_register_rechte`, `waffg_register_loeschung`, `waffg_verfahrensdaten`, `waffg_haendler_anfrage`, `waffg_gesundheitsdaten`, `waffg_strafverfahren_meldung`, `waffg_jagdkarte_meldung`

namespace AustrianLawLean.WaffG.Waffenregister

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Auszug (§ 55a) -/

/-- Eine Schusswaffe, die auf jemanden registriert ist oder war. -/
structure Eintrag where
  aufAntragsteller : Bool
  /-- Die Registrierung besteht noch. -/
  aktuell : Bool
  deriving DecidableEq, Repr

/-- § 55a Abs 1: Steht diese Schusswaffe in der Bescheinigung?
    * @key p55a/abs1 -/
def Eintrag.imAuszug (e : Eintrag) : Bool := e.aufAntragsteller && e.aktuell

/-- § 55a Abs 2: Ist der Auszug kostenlos? Das Gesetz sagt es nur für den Antrag mit ID Austria; sonst ist es `offen`.
    * @key p55a/abs2 -/
def auszugKostenlos (onlineMitIdAustria : Bool) : Wertung := if onlineMitIdAustria then ja else offen

/-! ### Wer bekommt Daten? (§ 55 Abs 3, 4 und 9) -/

/-- Wer etwas aus dem Register wissen will. -/
inductive Empfaenger where
  /-- Polizei und andere Sicherheitsbehörden, Staatsanwaltschaft, Asyl-, Jagd- und Zollbehörden, Botschaften, Militär. -/
  | behoerde
  /-- Gericht oder Gerichtskommissär im Verlassenschaftsverfahren. -/
  | verlassenschaft
  /-- Gericht im Exekutionsverfahren. -/
  | exekution
  | justizanstalt
  /-- Waffenhändler, der selbst registrieren darf (§ 32). `ausweisEingegeben`: Er hat die Daten des Lichtbildausweises eingegeben. -/
  | haendler (ausweisEingegeben : Bool)
  /-- Etwa Nachbar, Vermieter, Arbeitgeber, früherer Partner. -/
  | privat
  deriving DecidableEq, Repr

/-- § 55 Abs 3, 4 und 9: Darf er Daten über eine andere Person bekommen? `fuerSeineAufgabe`: Er braucht sie für den Zweck, den das Gesetz nennt.
    * @key p55/abs3/satz2
    * @key p55/abs4/satz1
    * @key p55/abs4/satz2
    * @key p55/abs4/satz3
    * @key p55/abs9/satz1 -/
def Empfaenger.bekommtDaten (e : Empfaenger) (fuerSeineAufgabe : Bool) : Bool := match e with
  | .behoerde | .verlassenschaft | .exekution | .justizanstalt => fuerSeineAufgabe
  | .haendler ausweisEingegeben => fuerSeineAufgabe && ausweisEingegeben
  | .privat => false

/-- Rechte nach der Datenschutz-Grundverordnung. -/
inductive Datenrecht where
  | auskunft
  | berichtigung
  | widerspruch
  /-- Einschränkung der Verarbeitung. -/
  | einschraenkung
  deriving DecidableEq, Repr

/-- § 54 Abs 2b: Hat man dieses Recht auch bei Waffendaten?
    * @key p54/abs2b/satz1 -/
def Datenrecht.gilt : Datenrecht → Bool
  | .auskunft | .berichtigung => true
  | .widerspruch | .einschraenkung => false

/-! ### Sperren und löschen (§ 54 Abs 2, § 55 Abs 5) -/

/-- Wie es um die Daten zu einer Schusswaffe steht. -/
inductive Zugriff where
  | offenFuerBehoerden
  /-- Nur noch für Polizei, Strafverfolgung und Kontrollen. -/
  | gesperrt
  | geloescht
  deriving DecidableEq, Repr

/-- § 55 Abs 5: Können die Waffenbehörden die Daten noch sehen? `vernichtet`: Tag, an dem die Schusswaffe vernichtet wurde.
    * @key p55/abs5/satz1
    * @key p55/abs5/satz2 -/
def zugriff (vernichtet : Option Datum) (heute : Datum) : Zugriff := match vernichtet with
  | none => .offenFuerBehoerden
  | some tag => if Datum.le heute (tag.plusJahre 10) then .offenFuerBehoerden else if Datum.le heute (tag.plusJahre 30) then .gesperrt else .geloescht

/-- § 54 Abs 2 letzter Satz: Muss die Behörde die Daten eines Verfahrens löschen, etwa über einen Antrag? Spätestens nach fünf Jahren ab Rechtskraft.
    * @key p54/abs2/satz4 -/
def verfahrensdatenLoeschen (rechtskraft heute : Datum) (nochBenoetigt : Bool) : Bool := !nochBenoetigt || Datum.lt (rechtskraft.plusJahre 5) heute

/-! ### Händler ohne Zugang zum Register (§ 56) -/

/-- § 56 Abs 1 mit § 41f: Ist für einen Händler ohne Ermächtigung nach § 32 die Anfrage bei der Behörde erledigt, und steht auch die Wartefrist dem Hergeben nicht entgegen? `mitteilung`: Antwort der Behörde, `some true`: kein Waffenverbot. Ob der Käufer die Schusswaffe haben darf, prüft die Funktion nicht; siehe `UeberlassenKategorieB.Empfaenger.darfPistole` und `GewehreKategorieC.Person.darfErwerben`.
    * @key p56/abs1/satz1
    * @key p56/abs1/satz2 -/
def anfrageUndWartefristErledigt (vorDemVertragAngefragt : Bool) (mitteilung : Option Bool) (hatSchonEine waffenpass insAusland wartefristVorbei : Bool) : Bool :=
  vorDemVertragAngefragt && mitteilung == some true && (!Registrierung.wartefristGilt (!hatSchonEine) waffenpass insAusland || wartefristVorbei)

/-! ### Meldungen an die Waffenbehörde (§§ 56a, 56b) -/

/-- Wer Daten über jemanden hat. -/
inductive Stelle where
  /-- Behörde des Bundes, eines Landes oder einer Gemeinde. -/
  | behoerde
  /-- Etwa Gesundheitskasse oder Pensionsversicherung. -/
  | sozialversicherung
  /-- Etwa Hausärztin oder privates Krankenhaus. -/
  | andere
  deriving DecidableEq, Repr

/-- § 56a Abs 5: Muss diese Stelle der Waffenbehörde Daten geben, auch über die Gesundheit? `none`: Diese Bestimmung verpflichtet und ermächtigt sie nicht; sonst `some`, ob sie auch muss. `erforderlich`: für die Prüfung der Verlässlichkeit.
    * @key p56a/abs5/satz1 -/
def Stelle.gibtDaten (s : Stelle) (erforderlich angefragt : Bool) : Option Bool := match s with
  | .behoerde | .sozialversicherung => if erforderlich then some angefragt else none
  | .andere => none

/-- Stand eines Strafverfahrens. -/
inductive Strafverfahren where
  | ermittlungBegonnen
  | ermittlungBeendet
  | anklage
  | rechtskraeftigVerurteilt
  deriving DecidableEq, Repr

/-- § 56b Abs 1: Wird die Waffenbehörde davon verständigt? `vorsatztat`: Verfahren wegen einer vorsätzlichen Straftat. `fall13`: Fall des § 13 Abs 5. `fall12`: Straftat nach § 12 Abs 1a Satz 1.
    * @key p56b/abs1/satz1
    * @key p56b/abs1/z1
    * @key p56b/abs1/z2
    * @key p56b/abs1/z3
    * @key p56b/abs1/z4
    * @key p56b/abs1/s1 -/
def Strafverfahren.meldung (s : Strafverfahren) (vorsatztat fall13 fall12 : Bool) : Bool := vorsatztat && match s with
  | .ermittlungBegonnen | .ermittlungBeendet => fall13
  | .anklage | .rechtskraeftigVerurteilt => fall12

/-- § 56b Abs 2: Muss die Jagdbehörde die Waffenbehörde schon verständigen? Bei Entziehung sofort, sonst 14 Monate nach dem Ablauf.
    * @key p56b/abs2/satz1 -/
def jagdkarteGemeldet (entzogen : Bool) (seit heute : Datum) : Bool := if entzogen then Datum.le seit heute else Datum.le (seit.plusMonate 14) heute

/-! ### Sätze -/

/-- Befund: Der Auszug zeigt die eigenen aktuellen Schusswaffen, nicht frühere und nicht fremde. Mit ID Austria ist er kostenlos. -/
theorem waffg_registerauszug :
    Eintrag.imAuszug ⟨true, true⟩ = true ∧ Eintrag.imAuszug ⟨true, false⟩ = false ∧ Eintrag.imAuszug ⟨false, true⟩ = false ∧ auszugKostenlos true = ja ∧ auszugKostenlos false = offen := by
  decide

/-- Befund: Behörden bekommen Daten nur für ihre Aufgaben, ermächtigte Händler nur mit Ausweis des Kunden, Private gar nicht. -/
theorem waffg_register_wer :
    Empfaenger.behoerde.bekommtDaten true = true ∧ Empfaenger.behoerde.bekommtDaten false = false ∧ Empfaenger.verlassenschaft.bekommtDaten true = true ∧ Empfaenger.exekution.bekommtDaten true = true ∧ Empfaenger.justizanstalt.bekommtDaten true = true ∧
    (Empfaenger.haendler true).bekommtDaten true = true ∧ (Empfaenger.haendler false).bekommtDaten true = false ∧ (Empfaenger.haendler true).bekommtDaten false = false ∧ Empfaenger.privat.bekommtDaten true = false := by
  decide

/-- Befund: Auskunft und Berichtigung ja, Widerspruch und Einschränkung nein. -/
theorem waffg_register_rechte :
    Datenrecht.auskunft.gilt = true ∧ Datenrecht.berichtigung.gilt = true ∧ Datenrecht.widerspruch.gilt = false ∧ Datenrecht.einschraenkung.gilt = false := by
  decide

/-- Befund: Zehn Jahre nach der Vernichtung der Schusswaffe werden die Daten gesperrt, nach 30 Jahren gelöscht. Vorher läuft keine Frist. -/
theorem waffg_register_loeschung :
    zugriff none ⟨2090, 1, 1⟩ = .offenFuerBehoerden ∧ zugriff (some ⟨2027, 3, 1⟩) ⟨2037, 3, 1⟩ = .offenFuerBehoerden ∧ zugriff (some ⟨2027, 3, 1⟩) ⟨2037, 3, 2⟩ = .gesperrt ∧
    zugriff (some ⟨2027, 3, 1⟩) ⟨2057, 3, 1⟩ = .gesperrt ∧ zugriff (some ⟨2027, 3, 1⟩) ⟨2057, 3, 2⟩ = .geloescht := by
  decide

/-- Daten aus einem Verfahren sind zu löschen, sobald sie niemand mehr braucht, spätestens fünf Jahre nach der Rechtskraft. -/
theorem waffg_verfahrensdaten :
    verfahrensdatenLoeschen ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ true = false ∧ verfahrensdatenLoeschen ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ true = true ∧ verfahrensdatenLoeschen ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ false = true := by
  decide

/-- Befund: Ohne Antwort der Behörde darf der Händler nicht ausfolgen. Bei der ersten Schusswaffe dieser Kategorie muss auch die Wartefrist vorbei sein, außer der Käufer hat einen Waffenpass oder bringt die Waffe unverzüglich ins Ausland. -/
theorem waffg_haendler_anfrage :
    let f := anfrageUndWartefristErledigt
    f true (some true) true false false false = true ∧ f true none true false false true = false ∧ f true (some false) true false false true = false ∧ f false (some true) true false false true = false ∧
    f true (some true) false false false false = false ∧ f true (some true) false false false true = true ∧ f true (some true) false true false false = true ∧ f true (some true) false false true false = true := by
  decide

/-- Befund: Ämter und Sozialversicherung müssen auf Anfrage auch Gesundheitsdaten geben und dürfen es von sich aus, wenn sie für die Prüfung nötig sind. Für andere gilt diese Bestimmung nicht. -/
theorem waffg_gesundheitsdaten :
    Stelle.sozialversicherung.gibtDaten true true = some true ∧ Stelle.sozialversicherung.gibtDaten true false = some false ∧ Stelle.behoerde.gibtDaten true true = some true ∧ Stelle.behoerde.gibtDaten false true = none ∧ Stelle.andere.gibtDaten true true = none := by
  decide

/-- Befund: Von manchen Strafverfahren wegen vorsätzlicher Taten erfährt die Waffenbehörde schon beim Beginn der Ermittlungen, bei anderen erst mit der Anklage, bei den übrigen auf diesem Weg gar nicht. -/
theorem waffg_strafverfahren_meldung :
    Strafverfahren.ermittlungBegonnen.meldung true true false = true ∧ Strafverfahren.ermittlungBeendet.meldung true true false = true ∧ Strafverfahren.ermittlungBegonnen.meldung true false true = false ∧ Strafverfahren.anklage.meldung true false true = true ∧
    Strafverfahren.rechtskraeftigVerurteilt.meldung true false true = true ∧ Strafverfahren.anklage.meldung true true false = false ∧ Strafverfahren.rechtskraeftigVerurteilt.meldung false true true = false := by
  decide

/-- Befund: Eine entzogene Jagdkarte wird sofort gemeldet, eine abgelaufene erst 14 Monate nach dem Ablauf. -/
theorem waffg_jagdkarte_meldung :
    jagdkarteGemeldet true ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = true ∧ jagdkarteGemeldet true ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = false ∧ jagdkarteGemeldet false ⟨2027, 1, 31⟩ ⟨2028, 3, 30⟩ = false ∧ jagdkarteGemeldet false ⟨2027, 1, 31⟩ ⟨2028, 3, 31⟩ = true := by
  decide

end AustrianLawLean.WaffG.Waffenregister
