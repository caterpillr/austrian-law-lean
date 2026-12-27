import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag

/-!
# Fahrprüfungsverwaltung: Daten der theoretischen Prüfung (§ 11a FSG)

Wer legt die Kandidaten an, wer wertet die Theorieprüfung aus, welche Daten fallen an und wann werden sie gelöscht?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 11a (`NOR40245589`) FSG (in Kraft seit 1. August 2022), Gesetzesnummer `10012723`. Gelesen ist diese Fassung; für frühere Zeiten sagt
das Modell nichts. `fahrschuleZuLoeschen` antwortet für Prüfungen davor `offen`, weil die Fahrschule die Daten damals nur zwei Wochen aufbewahren sollte.

§ 11a Abs 1 FSG: „Die Organisation und Abwicklung der theoretischen Fahrprüfung, das Erstellen von Prüflisten und die automatisierte Zuweisung von Prüfungsfragen an die Kandidaten ist mittels
automationsunterstützter Datenverarbeitung in Form einer zentralen Anwendung, für die der Verantwortliche gemäß § 16 Abs. 1 Z 1 zuständig ist, von einem von diesem bestellten Auftragsverarbeiter
durchzuführen.“

§ 11a Abs 4 FSG: „Die Zuweisung der Prüfungsfragen an den Kandidaten hat in der zentralen Anwendung mittels Zufallsprinzip aus der vorhandenen Datenbank der Prüfungsfragen zu erfolgen, die
Auswertung der theoretischen Fahrprüfung hat automatisiert in der zentralen Anwendung durch die in Abs. 1 genannte Behörde zu erfolgen.“

§ 11a Abs 6 FSG: „Zum Zweck der Übertragung der Prüfungsdaten ins Führerscheinregister und zur weiteren Administration des Führerscheinverfahrens sind die Daten gemäß Abs. 2 und 5 bei den
Fahrschulen in ihrer Funktion als Auftragsverarbeiter bis 18 Monate nach Ablegung der theoretischen Fahrprüfung aufzubewahren und sind sodann automationsunterstützt zu löschen. Die Daten gemäß
Abs. 2 und 5 sind drei Jahre nach Ablegung der theoretischen Fahrprüfung durch die in Abs. 1 genannte Behörde zu anonymisieren. Die anonymisierten Daten dürfen für statistische Auswertungen im
Zusammenhang mit der theoretischen Fahrprüfung herangezogen werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

**Befund:** Die Fahrschule muss ihre Kopie 18 Monate nach der Prüfung löschen, anonymisiert wird erst nach drei Jahren. Bis dahin liegen die Daten noch personenbezogen in der zentralen Anwendung.

## Rechtsprechung

Justiz, Rechtssätze zur Norm „FSG 1997 §11a“ (1 Treffer am 27. Dezember 2026); VwGH und VfGH nicht abgefragt.

* **OGH 13Os43/23g** (2023, `ECLI:AT:OGH0002:2023:RS0134466`): »Der bei der automationsunterstützten theoretischen Fahrprüfung (§ 11 Abs 1 und 2, § 11a Abs 1 und 4 FSG) von der Aufsichtsperson (§ 3 Abs 5 FSG)
  erstellte Ergebnisausdruck (§ 3 Abs 5 FSG-PV) stellt als sogenannte „schlichte amtliche Urkunde" (RIS-Justiz RS0095967) kein geeignetes Tatobjekt des § 228 Abs 1 StGB dar.«

## Annahmen

* Der Tag, an dem die 18 Monate oder die drei Jahre um sind, zählt noch zur Aufbewahrung; ob schon an diesem Tag zu anonymisieren ist, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11a FSG (Zuständigkeiten, Daten, Löschung und Anonymisierung) | `fsg_loeschfristen_grenzen`, `fsg_zustaendigkeit_11a`, `fsg_pruefdaten_vollstaendig`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Fahrpruefungsverwaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer handelt. -/
inductive Stelle where
  /-- Der vom Verantwortlichen (§ 16 Abs 1 Z 1) bestellte Auftragsverarbeiter. -/
  | auftragsverarbeiter
  | fahrschule
  | behoerde
  deriving DecidableEq, Repr

/-- Die Schritte der Verwaltung. -/
inductive Schritt where
  | organisieren
  | fragenZuweisen
  | datenFeststellen
  | datenErheben
  | anlegen
  | voraussetzungenPruefen
  | auswerten
  deriving DecidableEq, Repr

/-- § 11a Abs 1 bis 4: Wer macht was?

* @key 10012723/p11a/abs1
* @key 10012723/p11a/abs2/satz1
* @key 10012723/p11a/abs2/satz2
* @key 10012723/p11a/abs3
* @key 10012723/p11a/abs4 -/
def zustaendig : Schritt → Stelle
  | .organisieren | .fragenZuweisen => .auftragsverarbeiter
  | .datenFeststellen | .datenErheben | .anlegen => .fahrschule
  | .voraussetzungenPruefen | .auswerten => .behoerde

/-- Ein Verweis auf Registerdaten: Paragraph mit Buchstabe, Absatz, Ziffer und Litera. -/
structure Registerfeld where
  paragraf : String
  absatz : Nat
  ziffer : Nat
  litera : Option Char
  deriving DecidableEq, Repr

/-- § 11a Abs 2 Z 1 bis 4: Holt die Fahrschule dieses Feld aus dem Führerscheinregister?

* @key 10012723/p11a/abs2/z1
* @key 10012723/p11a/abs2/z2
* @key 10012723/p11a/abs2/z3
* @key 10012723/p11a/abs2/z4 -/
def ausRegisterErhoben (f : Registerfeld) : Bool :=
  match f.litera with
  | some l =>
    f.paragraf == "16a" && f.absatz == 1 &&
      ((f.ziffer == 1 && ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'l'].contains l) ||
       (f.ziffer == 2 && ['c', 'd', 'h', 'j', 'k'].contains l) ||
       (f.ziffer == 3 && ['b', 'e'].contains l))
  | none => f.paragraf == "16b" && f.absatz == 3 && (f.ziffer == 5 || f.ziffer == 6)

/-- Die bei der Prüfung erhobenen Daten. -/
inductive Pruefdatum where
  | aufsichtsperson
  | pruefungsdatum
  | sprache
  | kandidat
  | klasse
  | fragen
  | fragenVersion
  | antworten
  | punkte
  | dauer
  | verbindungsdaten
  deriving DecidableEq, Repr

/-- § 11a Abs 5: die elf Daten in der Reihenfolge der Ziffern.

* @key 10012723/p11a/abs5/satz1
* @key 10012723/p11a/abs5/z1
* @key 10012723/p11a/abs5/z2
* @key 10012723/p11a/abs5/z3
* @key 10012723/p11a/abs5/z4
* @key 10012723/p11a/abs5/z5
* @key 10012723/p11a/abs5/z6
* @key 10012723/p11a/abs5/z7
* @key 10012723/p11a/abs5/z8
* @key 10012723/p11a/abs5/z9
* @key 10012723/p11a/abs5/z10
* @key 10012723/p11a/abs5/z11 -/
def pruefdaten : List Pruefdatum :=
  [.aufsichtsperson, .pruefungsdatum, .sprache, .kandidat, .klasse, .fragen, .fragenVersion, .antworten, .punkte, .dauer, .verbindungsdaten]

/-- § 11a Abs 6 Satz 1: Muss die Fahrschule die Daten am `heute` gelöscht haben? Aufbewahrt wird bis 18 Monate nach der theoretischen Prüfung.

* @key 10012723/p11a/abs6/satz1 -/
def fahrschuleZuLoeschen (pruefung heute : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2022, 8, 1⟩ pruefung (Wertung.ofBool (Datum.lt (Datum.plusMonate pruefung 18) heute))

/-- § 11a Abs 6 Satz 2: Muss die Behörde am `heute` anonymisiert haben? Drei Jahre nach der Prüfung; am Stichtag selbst offen.

* @key 10012723/p11a/abs6/satz2 -/
def behoerdeZuAnonymisieren (pruefung heute : Datum) : Wertung :=
  let stichtag := Datum.plusJahre pruefung 3
  if Datum.lt heute stichtag then .nein else if heute == stichtag then .offen else .ja

/-- § 11a Abs 6 Satz 3: Dürfen die Daten für diese Statistik verwendet werden? Anonymisiert und im Zusammenhang mit der theoretischen Prüfung ja; sonst sagt der Satz nichts.

* @key 10012723/p11a/abs6/satz3 -/
def statistikErlaubt (anonymisiert zurTheoriepruefung : Bool) : Wertung := if anonymisiert && zurTheoriepruefung then .ja else .offen

/-- Zuständigkeiten: Die Fahrschule legt an, die Behörde prüft und wertet aus, der Auftragsverarbeiter weist die Fragen zu. -/
theorem fsg_zustaendigkeit_11a :
    zustaendig .anlegen = .fahrschule ∧ zustaendig .datenFeststellen = .fahrschule ∧ zustaendig .datenErheben = .fahrschule ∧
    zustaendig .voraussetzungenPruefen = .behoerde ∧ zustaendig .auswerten = .behoerde ∧ zustaendig .organisieren = .auftragsverarbeiter ∧
    zustaendig .fragenZuweisen = .auftragsverarbeiter := by
  decide

/-- Registerfelder an den Rändern: lit i und l ja, lit j und k in Z 1 nein, § 16b Abs 3 Z 5 und 6. -/
theorem fsg_registerfelder :
    ausRegisterErhoben ⟨"16a", 1, 1, some 'a'⟩ = true ∧ ausRegisterErhoben ⟨"16a", 1, 1, some 'i'⟩ = true ∧
    ausRegisterErhoben ⟨"16a", 1, 1, some 'j'⟩ = false ∧ ausRegisterErhoben ⟨"16a", 1, 1, some 'l'⟩ = true ∧
    ausRegisterErhoben ⟨"16a", 1, 2, some 'c'⟩ = true ∧ ausRegisterErhoben ⟨"16a", 1, 2, some 'e'⟩ = false ∧
    ausRegisterErhoben ⟨"16a", 1, 3, some 'e'⟩ = true ∧ ausRegisterErhoben ⟨"16a", 1, 3, some 'a'⟩ = false ∧
    ausRegisterErhoben ⟨"16b", 3, 5, none⟩ = true ∧ ausRegisterErhoben ⟨"16b", 3, 6, none⟩ = true ∧ ausRegisterErhoben ⟨"16b", 3, 7, none⟩ = false ∧
    ausRegisterErhoben ⟨"16a", 3, 5, none⟩ = false := by
  decide

/-- Elf verschiedene Daten. -/
theorem fsg_pruefdaten_vollstaendig : pruefdaten.length = 11 ∧ pruefdaten.Nodup := by
  decide

/-- Löschung bei der Fahrschule und Anonymisierung an den Grenzen, mit einer Prüfung am 31. 8. -/
theorem fsg_loeschfristen_grenzen :
    fahrschuleZuLoeschen ⟨2026, 8, 31⟩ ⟨2028, 2, 29⟩ = .nein ∧ fahrschuleZuLoeschen ⟨2026, 8, 31⟩ ⟨2028, 3, 1⟩ = .ja ∧
    fahrschuleZuLoeschen ⟨2022, 7, 31⟩ ⟨2024, 6, 1⟩ = .offen ∧ fahrschuleZuLoeschen ⟨2022, 8, 1⟩ ⟨2024, 2, 2⟩ = .ja ∧
    behoerdeZuAnonymisieren ⟨2026, 8, 31⟩ ⟨2029, 8, 30⟩ = .nein ∧ behoerdeZuAnonymisieren ⟨2026, 8, 31⟩ ⟨2029, 8, 31⟩ = .offen ∧
    behoerdeZuAnonymisieren ⟨2026, 8, 31⟩ ⟨2029, 9, 1⟩ = .ja ∧ statistikErlaubt true true = .ja ∧ statistikErlaubt false true = .offen ∧
    statistikErlaubt true false = .offen := by
  decide +kernel

/-- lit k in Z 2 und lit b in Z 3 werden erhoben. -/
theorem fsg_registerfelder_letzte :
    ausRegisterErhoben ⟨"16a", 1, 2, some 'k'⟩ = true ∧ ausRegisterErhoben ⟨"16a", 1, 3, some 'b'⟩ = true := by
  decide

end AustrianLawLean.FSG.Fahrpruefungsverwaltung
