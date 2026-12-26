import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsausschuss, Betriebsräteversammlung und Zentralbetriebsrat (§§ 76 bis 82 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 76 (`NOR12097047`), § 77 (`NOR12097048`), § 78 (`NOR12097049`), § 79 (`NOR12097050`), § 80 (`NOR12097157`),
§ 81 (`NOR12097051`), § 82 (`NOR40188839`), § 169 (`NOR12112274`).

Die Fassung des § 82 bis 31. Dezember 2016 (RIS, Stichtag 1. Juni 2016) sah eine Dauer von vier Jahren vor. Übergang: § 272 Abs 30 ArbVG: § 82
Abs 1 Satz 1 in der Fassung BGBl. I Nr. 12/2017 für nach dem 31. Dezember 2016 konstituierte Organe.

Zitate:
* **§ 76 Abs 2 ArbVG:** „Für die Wahl ist die Anwesenheit von mindestens der Hälfte der Mitglieder jedes Betriebsrates erforderlich.“
* **§ 77 Abs 2 ArbVG:** „wenn mehr als ein Drittel der Betriebsratsmitglieder des Betriebes oder ein Betriebsrat dies verlangt“
* **§ 78 Abs 4 ArbVG:** „die Anwesenheit von drei Viertel aller Betriebsratsmitglieder des Unternehmens und eine Mehrheit von zwei
  Drittel der abgegebenen Stimmen erforderlich“
* **§ 80 Abs 1 ArbVG:** „Der Zentralbetriebsrat besteht in Unternehmen bis zu tausend Arbeitnehmern aus vier Mitgliedern.“
* **§ 81 Abs 4 ArbVG:** „innerhalb von vier Wochen durchzuführen“
* **§ 82 Abs 1 ArbVG:** „Die Tätigkeitsdauer des Zentralbetriebsrates beträgt fünf Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 76 bis 82 ArbVG (Justiz). Unter ‚ArbVG §76‘ bis ‚§79‘ und ‚§82‘ ist nichts verzeichnet
(je 0 Treffer). VwGH und VfGH nicht abgefragt.

* **OGH RS0051129** (ECLI:AT:OGH0002:1990:RS0051129): »Ein Zentralbetriebsrat ist nur dann zu errichten, wenn in wenigstens zwei Betrieben des Unternehmens Betriebsräte konstituiert sind.«
* **OGH RS0051122** (ECLI:AT:OGH0002:1990:RS0051122): »Dürfte nur ein Betriebsrat den Zentralbetriebsrat für das gesamte Unternehmen wählen, würde dies zu der der demokratischen Legitimation des Zentralbetriebsrates für das gesamte Unternehmen abträglichen Konsequenz führen, daß ein Betrieb - ohne daß dies durch eine innere Notwendigkeit geboten wäre - den anderen Betrieben durch Konstituierung eines Betriebsrates und die Wahl eines Zentralbetriebsrates aus Mitgliedern dieses Betriebsrates zuvorkommen und auf diese Weise die zentrale Belegschaftsvertretung auch für die anderen Betriebe für die Dauer von vier Jahren bestimmen könnte.«
* **OGH RS0113480** (ECLI:AT:OGH0002:2000:RS0113480): »Keine verfassungsrechtlichen Bedenken gegen die Wahl von Personalvertretungsorganen in drei Ebenen mit einem einheitlichen Stimmzettel.«
* **OGH RS0083073** (ECLI:AT:OGH0002:1995:RS0083073): »Die Sektionierung der Belegschaft in Arbeiter und Angestellte (§ 40 Abs 2 ArbVG) findet nur auf der Ebene des Betriebes statt, hingegen nicht (mehr) auf den Ebenen des Unternehmens - § 81 Abs 3 ArbVG ist eine sanktionslose Sollbestimmung - und des Konzerns. (§ 48 ASGG)«
* **OGH RS0083072** (ECLI:AT:OGH0002:1995:RS0083072): »Die durch das oben genannte Landesgesetz mit Wirkung vom 1.7.1994 begründete Eigenschaft der bis dahin als Arbeiter bezeichneten Arbeitnehmer als "Landesangestellte in handwerklicher Verwendung" berührt den Bestand des zuvor gewählten Arbeiterbetriebsrates eines Landeskrankenhauses nicht.«

## Befunde

* **Zahl der Mitglieder (`arbvg_zbr_groesse`):** Die Stufen rechnet das Modell aufeinander aufbauend; würde ab 5001 Arbeitnehmern alles
  über 1000 in Tausenderschritten gezählt, sänke die Zahl beim Überschreiten.
* **Zwei Drittel im Betriebsausschuss (`arbvg_ausschuss_ueberstimmte_gruppe`).**

## Annahmen

* Gewichtete Stimmen (wahlberechtigte Arbeitnehmer geteilt durch Gewählte) werden als Brüche gerechnet, nicht gerundet.
* Fristen nach § 169 ArbVG mit §§ 32, 33 AVG.

## Nicht modelliert

* § 79 zählt die Aufgaben der Betriebsräteversammlung auf. § 81 Abs 5 und § 82 Abs 6 verweisen auf andere Bestimmungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76 bis 82 ArbVG, OGH RS0051129, RS0051122, RS0113480 | `arbvg_zbr_groesse`, `arbvg_enthebung_gewichtet`, `arbvg_ausschuss_ueberstimmte_gruppe`, `arbvg_zbr_dauer`

namespace AustrianLawLean.ArbVG.Zentralorgane76

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Betriebsausschuss (§§ 76, 77) -/

/-- **Betriebsausschuss (§ 76 Abs 1):** nur bei getrennten Betriebsräten für Arbeiter und Angestellte.
@key p76/abs1 -/
def arbvgAusschussBesteht (getrennteBetriebsraete : Bool) : Bool := getrennteBetriebsraete

/-- Wer zur konstituierenden Sitzung einberuft. -/
inductive Einberufung where
  | gemeinsam
  | einzeln
  deriving DecidableEq, Repr

/-- **Einberufung (§ 76 Abs 2):** gemeinsam durch beide Vorsitzende; kommt es binnen zwei Wochen zu keiner Einigung, einer allein.
@key p76/abs2/satz1
@key p76/abs2/satz2 -/
def arbvgAusschussEinberufungZulaessig (e : Einberufung) (zweiWochenOhneEinigung : Bool) : Bool :=
  match e with
  | .gemeinsam => true
  | .einzeln => zweiWochenOhneEinigung

/-- **Anwesenheit zur Wahl (§ 76 Abs 2 Satz 3):** mindestens die Hälfte jedes der beiden Betriebsräte.
@key p76/abs2/satz3 -/
def arbvgAusschussAnwesenheit (anwesendA mitgliederA anwesendB mitgliederB : Nat) : Bool :=
  decide (mitgliederA ≤ 2 * anwesendA) && decide (mitgliederB ≤ 2 * anwesendB)

/-- **Vorläufiger Vorsitz (§ 76 Abs 3 Satz 1):** der Vorsitzende der größeren Gruppe. `none` bei gleicher Stärke.
@key p76/abs3/satz1 -/
def arbvgVorlaeufigerVorsitz (arbeiter angestellte : Nat) : Option String :=
  if angestellte < arbeiter then some "Arbeiter" else if arbeiter < angestellte then some "Angestellte" else none

/-- **Stellvertretung (§ 76 Abs 3 Satz 3):** aus dem anderen Betriebsrat.
@key p76/abs3/satz3 -/
def arbvgStellvertretungZulaessig (vorsitzGruppe stellvertreterGruppe : String) : Bool :=
  decide (vorsitzGruppe ≠ stellvertreterGruppe)

/-- **Je ein Mitglied (§ 76 Abs 4):** mangels Einigung der Vertreter der größeren Gruppe, bei gleicher Stärke das Los.
@key p76/abs4/satz1
@key p76/abs4/satz2 -/
def arbvgJeEinMitglied (arbeiter angestellte : Nat) : String :=
  (arbvgVorlaeufigerVorsitz arbeiter angestellte).getD "Los"

/-- **Neuwahl (§ 76 Abs 5):** sobald sich einer der beiden Betriebsräte nach Neuwahl konstituiert hat.
@key p76/abs5 -/
def arbvgAusschussNeuwahl (arbeiterNeu angestellteNeu : Bool) : Bool := arbeiterNeu || angestellteNeu

/-- **Verlangen (§ 77 Abs 2):** mehr als ein Drittel der Mitglieder des Betriebs oder ein Betriebsrat; Sitzung binnen zwei Wochen.
@key p77/abs2 -/
def arbvgAusschussVerlangt (verlangende mitglieder : Nat) (einBetriebsrat : Bool) : Bool :=
  decide (mitglieder < 3 * verlangende) || einBetriebsrat

/-- Stand einer Abstimmung. -/
inductive Abstimmung where
  | angenommen
  | abgelehnt
  | zweiteAbstimmung
  deriving DecidableEq, Repr

/-- **Überstimmte Gruppe (§ 77 Abs 3 Satz 1):** Werden alle anwesenden Mitglieder einer Gruppe überstimmt, braucht es in einer zweiten
Abstimmung zwei Drittel der abgegebenen Stimmen. `erste`: Ja und Nein, `gruppeUeberstimmt` in der ersten Abstimmung.
@key p77/abs3/satz1 -/
def arbvgAusschussAbstimmung (ja nein : Nat) (gruppeUeberstimmt zweite : Bool) : Abstimmung :=
  if zweite then (if 0 < ja ∧ 2 * (ja + nein) ≤ 3 * ja then .angenommen else .abgelehnt)
  else if nein < ja then (if gruppeUeberstimmt then .zweiteAbstimmung else .angenommen)
  else .abgelehnt

/-- **Je ein Mitglied (§ 77 Abs 3 Satz 2):** Übereinstimmung beider.
@key p77/abs3/satz2 -/
def arbvgBeideStimmen (jaA jaB : Bool) : Bool := jaA && jaB

/-! ## Betriebsräteversammlung (§ 78) -/

/-- **Teilnehmer (§ 78 Abs 1):** alle Mitglieder der Betriebsräte des Unternehmens; mindestens einmal je Kalenderjahr, Einberufung durch den
Zentralbetriebsrat, für Fortsetzung und Enthebung auch durch jeden Betriebsrat.
@key p78/abs1/satz1
@key p78/abs1/satz2
@key p78/abs1/satz3
@key p78/abs2/satz1
@key p78/abs2/satz2 -/
def arbvgDarfEinberufenBrv (zentralbetriebsrat fortsetzungOderEnthebung : Bool) : Bool :=
  zentralbetriebsrat || fortsetzungOderEnthebung

/-- **Beschlussfähig (§ 78 Abs 3 Satz 1 und Abs 5):** mindestens die Hälfte aller Mitglieder; sind es bei Beginn weniger, nach einer halben
Stunde ohne Rücksicht auf die Zahl, nicht aber bei der Enthebung.
@key p78/abs3/satz1
@key p78/abs5/satz1
@key p78/abs5/satz2 -/
def arbvgBrvBeschlussfaehig (anwesend mitglieder : Nat) (halbeStundeGewartet enthebung : Bool) : Bool :=
  if enthebung then decide (3 * mitglieder ≤ 4 * anwesend)
  else decide (mitglieder ≤ 2 * anwesend) || halbeStundeGewartet

/-- **Einfache Mehrheit (§ 78 Abs 3 Satz 2).**
@key p78/abs3/satz2 -/
def arbvgEinfacheMehrheit (ja nein : Nat) : Bool := decide (nein < ja)

/-- Stimmen eines Betriebsrats mit seinem Gewicht. -/
structure Stimmen where
  wahlberechtigte : Nat
  gewaehlte : Nat
  ja : Nat
  nein : Nat
  deriving DecidableEq, Repr

/-- Summe von Brüchen als Paar (Zähler, Nenner). -/
def summe (l : List (Nat × Nat)) : Nat × Nat :=
  l.foldl (fun acc p => (acc.1 * p.2 + p.1 * acc.2, acc.2 * p.2)) (0, 1)

/-- **Gewichtete Stimmen (§ 78 Abs 4 Satz 2, § 81 Abs 1 Satz 2):** jedes Mitglied zählt mit der Zahl der Wahlberechtigten geteilt durch die
Zahl der Gewählten. Ergebnis: Ja- und Nein-Summe als Brüche.
@key p78/abs4/satz2
@key p81/abs1/satz2 -/
def arbvgGewichtet (l : List Stimmen) : (Nat × Nat) × (Nat × Nat) :=
  (summe (l.map fun s => (s.wahlberechtigte * s.ja, s.gewaehlte)),
   summe (l.map fun s => (s.wahlberechtigte * s.nein, s.gewaehlte)))

/-- **Enthebung des Zentralbetriebsrats (§ 78 Abs 4):** drei Viertel aller Mitglieder anwesend, zwei Drittel der gewichteten Stimmen, mit
Stimmzettel und geheim.
@key p78/abs4/satz1
@key p78/abs4/satz3 -/
def arbvgEnthebung (anwesend mitglieder : Nat) (l : List Stimmen) (geheimMitStimmzettel : Bool) : Bool :=
  let ((jz, jn), (nz, nn)) := arbvgGewichtet l
  arbvgBrvBeschlussfaehig anwesend mitglieder false true && geheimMitStimmzettel &&
    decide (0 < jz * nn) && decide (2 * (jz * nn + nz * jn) ≤ 3 * (jz * nn))

/-! ## Zentralbetriebsrat (§§ 80 bis 82) -/

/-- Aufrunden. -/
def aufgerundet (a b : Nat) : Nat := (a + b - 1) / b

/-- **Zahl der Mitglieder (§ 80 Abs 1):** bis 1.000 Arbeitnehmer vier; dann je 500 eines, ab 5.000 je weitere 1.000 eines; Bruchteile zählen
voll.
@key p80/abs1/satz1
@key p80/abs1/satz2
@key p80/abs1/satz3 -/
def arbvgZbrGroesse (arbeitnehmer : Nat) : Nat :=
  if arbeitnehmer ≤ 1000 then 4
  else if arbeitnehmer ≤ 5000 then 4 + aufgerundet (arbeitnehmer - 1000) 500
  else 12 + aufgerundet (arbeitnehmer - 5000) 1000

/-- **Zentralbetriebsrat nur ab zwei Betrieben mit Betriebsrat** (RS0051129). -/
def arbvgZbrZuErrichten (betriebeMitBetriebsrat : Nat) : Bool := decide (2 ≤ betriebeMitBetriebsrat)

/-- **Stimmabgabe (§ 81 Abs 2):** persönlich oder brieflich im Postweg, mit Stimmzettel.
@key p81/abs2 -/
def arbvgStimmabgabeZbr (mitStimmzettel persoenlich postweg : Bool) : Bool := mitStimmzettel && (persoenlich || postweg)

/-- **Größe des Wahlvorstands (§ 81 Abs 4):** jeder Betriebsrat entsendet ein Mitglied, mindestens drei; mit Zustimmung aller
Betriebsräte auf drei herabsetzbar.
@key p81/abs4/satz1
@key p81/abs4/satz2
@key p81/abs4/satz3 -/
def arbvgWahlvorstandGroesse (betriebsraete : Nat) (alleStimmenHerabsetzung : Bool) : Nat :=
  if alleStimmenHerabsetzung then 3 else max 3 betriebsraete

/-- **Sitze des größeren Betriebs (§ 81 Abs 4 Satz 4):** bei nur zwei Betriebsräten entsendet der des größeren Betriebs zwei, sonst jeder
Betriebsrat eines.
@key p81/abs4/satz4 -/
def arbvgWahlvorstandAusGroesserem (betriebsraete : Nat) : Nat := if betriebsraete = 2 then 2 else 1

/-- **Wahl innerhalb von vier Wochen (§ 81 Abs 4 Satz 5).**
@key p81/abs4/satz5 -/
def arbvgZbrWahlFristEnde (k : Kalender) (bestellt : Datum) : Datum := Datum.ofTag (fristEndeWochen k bestellt.toTag 4)

/-- **Dauer (§ 82 Abs 1):** fünf Jahre, vier für vor 2017 konstituierte.
@key p82/abs1/satz1 -/
def arbvgZbrDauer (konstituiert : Datum) : Datum :=
  konstituiert.plusJahre (if konstituiert.lt ⟨2017, 1, 1⟩ then 4 else 5)

/-- Gründe des vorzeitigen Endes (§ 82 Abs 2). -/
inductive Ende where
  | unternehmenAufgeloest
  | nurMehrEinBetrieb
  | wenigerAlsDrei (mitglieder : Nat)
  | enthoben
  | zurueckgetreten
  | wahlUngueltig
  deriving DecidableEq, Repr

/-- **Vorzeitiges Ende (§ 82 Abs 2).**
@key p82/abs2/satz1
@key p82/abs2/z1
@key p82/abs2/z2
@key p82/abs2/z3
@key p82/abs2/z4
@key p82/abs2/z5
@key p82/abs2/z6 -/
def arbvgZbrEndet : Ende → Bool
  | .wenigerAlsDrei n => decide (n < 3)
  | .unternehmenAufgeloest | .nurMehrEinBetrieb | .enthoben | .zurueckgetreten | .wahlUngueltig => true

/-- **Mitgliedschaft erlischt (§ 82 Abs 3):** mit dem Ende der Tätigkeit, dem Rücktritt oder dem Erlöschen der Mitgliedschaft zum Betriebsrat.
@key p82/abs3/satz1
@key p82/abs3/z1
@key p82/abs3/z2
@key p82/abs3/z3 -/
def arbvgZbrMitgliedschaftEndet (dauerEndet ruecktritt betriebsratsMitgliedschaftEndet : Bool) : Bool :=
  dauerEndet || ruecktritt || betriebsratsMitgliedschaftEndet

/-- **Fortsetzung (§ 82 Abs 4):** nach Ende wegen vorübergehender Stilllegung und Wiederaufnahme, mit Fortsetzungsbeschluss im wieder
aufgenommenen Betrieb (§ 63) und mindestens der Hälfte der ursprünglichen Mandate.
@key p82/abs4/satz1
@key p82/abs4/z1
@key p82/abs4/z2 -/
def arbvgZbrFortsetzung (endeWegenStilllegung wiederaufgenommen beschluss63 : Bool) (mitglieder mandate : Nat) : Bool :=
  endeWegenStilllegung && wiederaufgenommen && beschluss63 && decide (mandate ≤ 2 * mitglieder)

/-- **Ersatz (§ 82 Abs 5):** nach § 65 sinngemäß; hat der Vorschlag keinen Ersatz, entsendet die Gruppe ein anderes Betriebsratsmitglied.
@key p82/abs5/satz1
@key p82/abs5/satz2 -/
def arbvgZbrErsatz (ersatzAufVorschlag : Option Nat) (entsandt : Nat) : Nat := ersatzAufVorschlag.getD entsandt

/-! ## Nicht gerechnet

@nicht-modelliert p76/abs3/satz2: Mehrheit der abgegebenen Stimmen, Zählung wie beim Betriebsrat
@nicht-modelliert p76/abs3/satz4: Verweis auf § 58 Z 4
@nicht-modelliert p77/abs1: Verweis auf die Geschäftsführung des Betriebsrats
@nicht-modelliert p78/abs5/satz3: Verweis auf §§ 47 Abs 2 und 48
@nicht-modelliert p79/t1/satz1: Aufgabenkatalog
@nicht-modelliert p79/z1: Aufgabe
@nicht-modelliert p79/z2: Aufgabe
@nicht-modelliert p79/z3: Aufgabe
@nicht-modelliert p79/z4: Aufgabe
@nicht-modelliert p79/z5: Aufgabe
@nicht-modelliert p80/abs1/satz4: Verweis auf § 50 Abs 2 (Stichtag)
@nicht-modelliert p80/abs2: Sollvorschrift
@nicht-modelliert p81/abs1/satz1: Verhältniswahl geheim, Verfahren wie § 51 Abs 2
@nicht-modelliert p81/abs3: Sollvorschrift
@nicht-modelliert p81/abs5: Verweise
@nicht-modelliert p82/abs1/satz2: Verweis auf § 61
@nicht-modelliert p82/abs6: Verweis auf §§ 62a bis 62c
-/

/-! ## Grenzfälle -/

theorem arbvg_ausschuss_konstituierung :
    arbvgAusschussBesteht true = true ∧ arbvgAusschussBesteht false = false ∧
    arbvgAusschussEinberufungZulaessig .gemeinsam false = true ∧ arbvgAusschussEinberufungZulaessig .einzeln false = false ∧
    arbvgAusschussEinberufungZulaessig .einzeln true = true ∧
    arbvgAusschussAnwesenheit 2 4 3 5 = true ∧ arbvgAusschussAnwesenheit 1 4 3 5 = false ∧
    arbvgAusschussAnwesenheit 4 4 2 5 = false := by decide

theorem arbvg_ausschuss_vorsitz :
    arbvgVorlaeufigerVorsitz 30 20 = some "Arbeiter" ∧ arbvgVorlaeufigerVorsitz 20 30 = some "Angestellte" ∧
    arbvgVorlaeufigerVorsitz 20 20 = none ∧ arbvgJeEinMitglied 20 20 = "Los" ∧ arbvgJeEinMitglied 9 7 = "Arbeiter" ∧
    arbvgStellvertretungZulaessig "Arbeiter" "Angestellte" = true ∧ arbvgStellvertretungZulaessig "Arbeiter" "Arbeiter" = false ∧
    arbvgAusschussNeuwahl true false = true ∧ arbvgAusschussNeuwahl false true = true ∧
    arbvgAusschussNeuwahl false false = false := by decide

theorem arbvg_ausschuss_ueberstimmte_gruppe :
    arbvgAusschussVerlangt 3 9 false = false ∧ arbvgAusschussVerlangt 4 9 false = true ∧ arbvgAusschussVerlangt 0 9 true = true ∧
    arbvgAusschussAbstimmung 6 3 false false = .angenommen ∧ arbvgAusschussAbstimmung 6 3 true false = .zweiteAbstimmung ∧
    arbvgAusschussAbstimmung 6 3 true true = .angenommen ∧ arbvgAusschussAbstimmung 5 3 true true = .abgelehnt ∧
    arbvgAusschussAbstimmung 3 3 false false = .abgelehnt ∧ arbvgBeideStimmen true true = true ∧
    arbvgBeideStimmen true false = false := by decide

theorem arbvg_brv_grenzen :
    arbvgDarfEinberufenBrv true false = true ∧ arbvgDarfEinberufenBrv false true = true ∧
    arbvgDarfEinberufenBrv false false = false ∧ arbvgBrvBeschlussfaehig 5 10 false false = true ∧
    arbvgBrvBeschlussfaehig 4 10 false false = false ∧ arbvgBrvBeschlussfaehig 4 10 true false = true ∧
    arbvgBrvBeschlussfaehig 7 10 true true = false ∧ arbvgBrvBeschlussfaehig 8 10 false true = true ∧
    arbvgEinfacheMehrheit 3 2 = true ∧ arbvgEinfacheMehrheit 2 2 = false := by decide

/-- Zwei Betriebsräte mit ungleichem Gewicht: 100 Wahlberechtigte durch 3 Gewählte und 10 durch 1. -/
theorem arbvg_enthebung_gewichtet :
    arbvgEnthebung 4 4 [⟨100, 3, 3, 0⟩, ⟨10, 1, 0, 1⟩] true = true ∧
    arbvgEnthebung 4 4 [⟨100, 3, 1, 2⟩, ⟨10, 1, 1, 0⟩] true = false ∧
    arbvgEnthebung 4 4 [⟨100, 3, 2, 1⟩, ⟨10, 1, 0, 1⟩] true = false ∧
    arbvgEnthebung 4 4 [⟨100, 3, 3, 0⟩, ⟨10, 1, 0, 1⟩] false = false ∧
    arbvgEnthebung 2 4 [⟨100, 3, 3, 0⟩] true = false ∧
    arbvgEnthebung 4 4 [⟨100, 3, 0, 0⟩] true = false := by decide

theorem arbvg_zbr_groesse :
    arbvgZbrGroesse 1000 = 4 ∧ arbvgZbrGroesse 1001 = 5 ∧ arbvgZbrGroesse 1500 = 5 ∧ arbvgZbrGroesse 1501 = 6 ∧
    arbvgZbrGroesse 5000 = 12 ∧ arbvgZbrGroesse 5001 = 13 ∧ arbvgZbrGroesse 6000 = 13 ∧ arbvgZbrGroesse 6001 = 14 ∧
    arbvgZbrZuErrichten 1 = false ∧ arbvgZbrZuErrichten 2 = true := by decide

theorem arbvg_zbr_wahl :
    arbvgStimmabgabeZbr true true false = true ∧ arbvgStimmabgabeZbr true false true = true ∧
    arbvgStimmabgabeZbr true false false = false ∧ arbvgStimmabgabeZbr false true false = false ∧
    arbvgWahlvorstandGroesse 2 false = 3 ∧ arbvgWahlvorstandGroesse 7 false = 7 ∧ arbvgWahlvorstandGroesse 7 true = 3 ∧
    arbvgWahlvorstandGroesse 1 false = 3 := by decide

theorem arbvg_zbr_dauer :
    arbvgZbrDauer ⟨2016, 12, 31⟩ = ⟨2020, 12, 31⟩ ∧ arbvgZbrDauer ⟨2017, 1, 1⟩ = ⟨2022, 1, 1⟩ ∧
    arbvgZbrWahlFristEnde kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ := by decide +kernel

theorem arbvg_zbr_ende :
    arbvgZbrEndet .unternehmenAufgeloest = true ∧ arbvgZbrEndet .nurMehrEinBetrieb = true ∧
    arbvgZbrEndet (.wenigerAlsDrei 2) = true ∧ arbvgZbrEndet (.wenigerAlsDrei 3) = false ∧ arbvgZbrEndet .enthoben = true ∧
    arbvgZbrEndet .zurueckgetreten = true ∧ arbvgZbrEndet .wahlUngueltig = true ∧
    arbvgZbrMitgliedschaftEndet true false false = true ∧ arbvgZbrMitgliedschaftEndet false true false = true ∧
    arbvgZbrMitgliedschaftEndet false false true = true ∧ arbvgZbrMitgliedschaftEndet false false false = false := by decide

theorem arbvg_zbr_fortsetzung :
    arbvgZbrFortsetzung true true true 2 4 = true ∧ arbvgZbrFortsetzung true true true 1 4 = false ∧
    arbvgZbrFortsetzung false true true 4 4 = false ∧ arbvgZbrFortsetzung true false true 4 4 = false ∧
    arbvgZbrFortsetzung true true false 4 4 = false ∧ arbvgZbrErsatz none 7 = 7 ∧ arbvgZbrErsatz (some 3) 7 = 3 := by decide

theorem arbvg_ausschuss_rand :
    arbvgAusschussAnwesenheit 2 5 3 5 = false ∧ arbvgAusschussAnwesenheit 3 5 2 4 = true ∧
    arbvgAusschussAbstimmung 1 0 false true = .angenommen ∧ arbvgAusschussAbstimmung 0 0 false true = .abgelehnt ∧
    arbvgAusschussAbstimmung 2 0 false true = .angenommen ∧ arbvgBrvBeschlussfaehig 3 4 false true = true := by decide

/-- Gewichtete Summen als Brüche, ein Gewicht unter eins und genau zwei Drittel. -/
theorem arbvg_gewichtet_rand :
    arbvgGewichtet [⟨100, 3, 2, 1⟩, ⟨10, 1, 0, 1⟩] = ((200, 3), (130, 3)) ∧
    arbvgGewichtet [⟨100, 3, 2, 0⟩, ⟨100, 3, 1, 0⟩] = ((900, 9), (0, 9)) ∧
    arbvgEnthebung 1 1 [⟨1, 3, 1, 0⟩] true = true ∧ arbvgEnthebung 1 1 [⟨1, 1, 1, 0⟩] true = true ∧
    arbvgEnthebung 3 3 [⟨3, 3, 2, 1⟩] true = true := by decide

theorem arbvg_wahlvorstand_zwei :
    arbvgWahlvorstandAusGroesserem 1 = 1 ∧ arbvgWahlvorstandAusGroesserem 2 = 2 ∧ arbvgWahlvorstandAusGroesserem 3 = 1 ∧
    arbvgZbrFortsetzung true true true 1 3 = false := by decide

end AustrianLawLean.ArbVG.Zentralorgane76
