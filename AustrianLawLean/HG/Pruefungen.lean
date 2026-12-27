import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.HG.Fristen

/-!
# Hochschulgesetz 2005: Noten, Wiederholung von Prüfungen, Rechtsschutz, Zeugnisse (§§ 43 bis 46 HG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 43 (`NOR40261648`, in Kraft seit 1. 10. 2024), § 43a (`NOR40232425`), § 44
(`NOR40232442`), § 45 (`NOR40261649`), § 46 (`NOR40237290`), § 80 (`NOR40282034`).

Zitate:
* **§ 43 Abs 3 HG:** „Prüfungen, die aus mehreren Fächern oder Teilen bestehen, sind nur dann positiv zu
  beurteilen, wenn jedes Fach oder jeder Teil positiv beurteilt wurde.“
* **§ 43a Abs 1 HG:** „Die Studierenden sind berechtigt, positiv beurteilte Prüfungen bis zwölf Monate nach der
  Ablegung, jedoch längstens bis zum Abschluss des betreffenden Studiums einmal zu wiederholen. Die positiv
  beurteilte Prüfung wird mit dem Antreten zur Wiederholungsprüfung nichtig.“
* **§ 43a Abs 2 HG:** „Die Studierenden sind berechtigt, negativ beurteilte Prüfungen dreimal zu wiederholen. Auf
  die Zahl der zulässigen Prüfungsantritte sind alle Antritte für dieselbe Prüfung an derselben Pädagogischen
  Hochschule und bei gemeinsam eingerichteten Studien an allen beteiligten Bildungseinrichtungen anzurechnen. In der
  Satzung ist festzulegen, ob und wie viele weitere Prüfungswiederholungen zulässig sind. Bei negativer Beurteilung
  der letzten Wiederholung der letzten Prüfung des Studiums sind die Studierenden berechtigt, diese ein weiteres Mal
  zu wiederholen.“
* **§ 43a Abs 3 HG:** „Die dritte Wiederholung einer Prüfung ist kommissionell abzuhalten, wenn die Prüfung in Form
  eines einzigen Prüfungsvorganges durchgeführt wird. Auf Antrag der oder des Studierenden gilt dies auch für die
  zweite Wiederholung.“
* **§ 43a Abs 4 HG:** „Die Studierenden sind berechtigt, im Curriculum gekennzeichnete Praktika im Rahmen der
  pädagogisch-praktischen Studien bei negativer Beurteilung ein Mal zu wiederholen. Die oder der Studierende ist
  berechtigt, im Curriculum gekennzeichnete Praktika im Rahmen der pädagogisch-praktischen Studien ein weiteres Mal zu
  wiederholen, wenn die negative Beurteilung der Wiederholung darauf zurückzuführen ist, dass die oder der
  Studierende ohne eigenes Verschulden dieses oder Teile davon versäumt hat. Es ist dahingehend beim für die
  studienrechtlichen Angelegenheiten zuständigen Organ binnen zwei Wochen ab Beurteilung ein Antrag zu stellen und es
  sind die erforderlichen Nachweise beizubringen.“
* **§ 44 Abs 1 HG:** „Gegen die Beurteilung einer Prüfung ist kein Rechtsmittel zulässig. Wenn die Durchführung
  einer negativ beurteilten Prüfung einen schweren Mangel aufweist, hat das für die studienrechtlichen Angelegenheiten
  zuständige Organ diese Prüfung auf Antrag der oder des Studierenden bzw. einer Person, deren Zulassung gemäß § 59
  Abs. 1 Z 3 erloschen ist, mit Bescheid aufzuheben. Der Antrag ist innerhalb von vier Wochen ab der Bekanntgabe der
  Beurteilung einzubringen und der schwere Mangel ist glaubhaft zu machen. Der Antritt zu einer Prüfung, die
  aufgehoben wurde, ist nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“
* **§ 44 Abs 5 HG:** „Der oder dem Studierenden ist Einsicht in die Beurteilungsunterlagen und in die
  Prüfungsprotokolle zu gewähren, wenn sie oder er dies innerhalb von sechs Monaten ab Bekanntgabe der Beurteilung
  verlangt.“ und „Vom Recht auf Vervielfältigung und einer Einsichtnahme auf elektronischem Weg ausgenommen sind
  Multiple Choice-Fragen inklusive der jeweiligen Antwortmöglichkeiten.“
* **§ 45 Abs 1 und 2 HG (Auszug):** „bei einer Prüfung die Anmeldung zu dieser Prüfung erschlichen wurde“ und „Die
  Prüfung, deren Beurteilung für nichtig erklärt wurde, ist auf die Gesamtzahl der Wiederholungen anzurechnen.“
* **§ 45 Abs 3 HG:** „Prüfungen, die außerhalb des Wirkungsbereiches einer Fortsetzungsmeldung (§ 55) abgelegt
  wurden, und Beurteilungen wissenschaftlicher sowie künstlerischer Arbeiten, die außerhalb des Wirkungsbereiches
  einer Fortsetzungsmeldung erfolgten, sind absolut nichtig. Eine Anrechnung auf die Gesamtzahl der Wiederholungen
  erfolgt nicht.“
* **§ 46 Abs 5 HG:** „Die Zeugnisse sind unverzüglich, längstens jedoch innerhalb von vier Wochen nach Erbringung der
  zu beurteilenden Leistung auszustellen.“
* **§ 46 Abs 7 HG (Auszug):** „sofern sie oder er im vorausgegangenen Studienjahr positiv beurteilte Prüfungen im
  Umfang von mindestens 16 ECTS-Anrechnungspunkten oder 8 Semesterwochenstunden abgelegt hat“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 80 Abs 20 Z 2 und 4 HG (BGBl. I Nr. 93/2021): § 43a Abs 2 und 4 und § 44 Abs 1 traten mit 1. Oktober 2021 in
Kraft, die studienrechtlichen Bestimmungen sind aber erst ab dem Studienjahr 2022/23 anzuwenden (bis dahin die
vorherige Fassung). § 44 Abs 2, 4 und 5 sind von dieser Verschiebung ausgenommen. Das Studienjahr beginnt am
1. Oktober (§ 36 HG), daher der Stichtag `neuesRechtAb` = 1. Oktober 2022. Die frühere Fassung von § 43a (`NOR40196629`)
kennt weder die zusätzliche Wiederholung der letzten Prüfung noch einen Anspruch auf eine zweite Wiederholung des
Praktikums („kann … vorgesehen werden“); die frühere Fassung von § 44 Abs 1 (`NOR40232426` und davor) hat eine Frist
von zwei Wochen und nennt nur die oder den Studierenden.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, Rechtssätze): „HG §43a“, „HG §45“ bei VwGH, VfGH und BVwG
0 Treffer; „HG §44“ bei VwGH und VfGH 0, beim BVwG 2 Entscheidungen; „HG §43“ nicht abgefragt.

* BVwG 3. 10. 2016, W129 2118950-1 (ECLI:AT:BVWG:2016:W129.2118950.1.00): »Kein schwerer Mangel liegt vor diesem
  Hintergrund dann vor, wenn es auch bei Einhaltung der Verfahrensvorschriften nicht zu einer anderen Beurteilung der
  Prüfung hätte kommen können« (unter Berufung auf VwGH 4. 7. 2005, 2003/10/0079, der zum Universitätsrecht erging).
  Das Modell führt das als Eingabe `ergebnisAendertSich`: Steht fest, dass das Ergebnis nicht anders hätte ausfallen
  können, ist der Mangel nicht schwer (`mangel_ohne_einfluss_nein`).

## Lesarten

* **Zwölf Monate (§ 43a Abs 1):** Gezählt wird bis zum selben Tag des Folgejahres (`Datum.plusJahre`). Ob das Ende an
  einem freien Tag rückt, sagt das Gesetz nicht; dazwischen steht `offen`.
* **Kommissionelle Prüfung:** Der zweite Satz („gilt dies auch für die zweite Wiederholung“) wird mit der Bedingung
  des ersten gelesen (ein einziger Prüfungsvorgang). Zu einer vierten oder späteren Wiederholung sagt Abs 3 nichts.
* **Weitere Wiederholungen aus der Satzung:** Eingabe `satzung` (`none` = nicht bekannt).
* **Fristen des § 44 Abs 1 und des § 43a Abs 4:** Anträge im Verfahren nach dem AVG (§ 25 Abs 1 HG), Ende auf einem
  freien Tag rückt nach § 33 Abs 2 AVG; der Postlauf (§ 33 Abs 3 AVG) ist nicht gerechnet, der Antragstag ist
  Eingabe.

* **Übergang bei § 44 Abs 1:** Wurde die Beurteilung vor dem 1. Oktober 2022 bekannt gegeben und der Antrag danach
  gestellt, ist nicht gesagt, ob die alte Frist (zwei Wochen) oder die neue (vier Wochen) gilt; zwischen beiden Enden
  steht `offen` (`uebergang44`).

## Befunde

* **Letzte Prüfung (`letzte_pruefung_vierter_antritt`):** Bei der letzten Prüfung des Studiums gibt es nach vier
  negativen Antritten jedenfalls einen weiteren, auch wenn nicht bekannt ist, wie viele Wiederholungen die Satzung
  zusätzlich zulässt.
* **Die Nichtigerklärung verbraucht einen Antritt, die Aufhebung nicht (`aufgehoben_zaehlt_nicht`,
  `nichtig_zaehlt`).**

## Nicht modelliert

* § 43 Abs 1, 2 (Notenskala als Aufzählung, Zwischenbeurteilungen) und Abs 4 (Praktikumsbeurteilung).
* § 44 Abs 2, 3 und 4 (öffentliche Prüfungen, Aufbewahrung, Prüfungsprotokoll).
* § 45 Abs 1 Z 2 (ob erschlichen wurde): Eingabe in `nichtigZuErklaeren`.
* § 46 Abs 1 bis 4, 8 und 9 (Zeugnisinhalte, Zuständigkeit) und die Satzungsregeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 43a, 44, 45, 46 HG | `letzte_pruefung_vierter_antritt`, `aufgehoben_zaehlt_nicht`, `mangel_ohne_einfluss_nein`, `frist44_alt_neu`

namespace AustrianLawLean.HG.Pruefungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HG.Fristen (bisStichtag)

/-- § 80 Abs 20 Z 4 HG: Erster Tag des Studienjahres 2022/23; ab diesem Tag gelten die §§ 43a und 44 Abs 1 in der
    heutigen Fassung. -/
def neuesRechtAb : Datum := ⟨2022, 10, 1⟩

/-! ## § 43 Abs 3: Teilprüfungen -/

/-- § 43 Abs 3 HG: Eine Prüfung aus mehreren Fächern oder Teilen ist nur positiv, wenn jeder Teil positiv ist.
    `teile` sind die Ergebnisse je Teil (`true` = positiv). Ein negativer Teil ergibt `nein`; sind alle positiv, ist damit
    nur eine notwendige Bedingung erfüllt (`offen`). -/
def gesamtPositiv (teile : List Bool) : Wertung := if teile.all (fun p => p) then .offen else .nein

/-- **Satz (Allaussage):** Ein negativer Teil macht die Gesamtprüfung negativ. -/
theorem ein_negativer_teil (teile : List Bool) (h : false ∈ teile) : gesamtPositiv teile = .nein := by
  have : teile.all (fun p => p) = false := by
    induction teile with
    | nil => cases h
    | cons a l ih =>
      cases h with
      | head => simp
      | tail _ h => simp [ih h]
  simp [gesamtPositiv, this]

example : gesamtPositiv [true, true] = .offen ∧ gesamtPositiv [true, false, true] = .nein := by decide

/-! ## § 43a Abs 1: Wiederholung einer positiv beurteilten Prüfung -/

/-- Angaben zu einer positiv beurteilten Prüfung. -/
structure PositivePruefung where
  /-- Tag der Ablegung. -/
  abgelegt : Datum
  /-- Das Studium ist am Antrittstag schon abgeschlossen. -/
  studiumAbgeschlossen : Bool
  /-- Die Prüfung wurde nach dem positiven Ergebnis schon einmal wiederholt. -/
  schonWiederholt : Bool

/-- § 43a Abs 1 HG: Darf die positiv beurteilte Prüfung am Tag `antritt` noch einmal abgelegt werden? Nach
    Abschluss des Studiums oder nach der einen Wiederholung `nein`; sonst bis zum Jahrestag `ja`, an einem freien
    Jahrestag bis zum nächsten Werktag `offen` (Lesart), danach `nein`. -/
def positiveWiederholbar (p : PositivePruefung) (antritt : Datum) : Wertung :=
  if p.studiumAbgeschlossen || p.schonWiederholt then .nein
  else bisStichtag (Datum.plusJahre p.abgelegt 1) antritt

/-- **Satz (Allaussage):** Nach Studienabschluss oder nach der Wiederholung ist nichts mehr zu wiederholen, an
    jedem Tag. -/
theorem wiederholung_ausgeschlossen (p : PositivePruefung) (d : Datum)
    (h : p.studiumAbgeschlossen = true ∨ p.schonWiederholt = true) : positiveWiederholbar p d = .nein := by
  unfold positiveWiederholbar
  rcases h with h | h <;> simp [h]

/-- **Grenzfall:** abgelegt am 15. 1. 2026 (Jahrestag Freitag): am 15. 1. 2027 noch `ja`, am 16. 1. `nein`; abgelegt am
    29. 2. 2024, Jahrestag 28. 2. 2025 (Freitag). -/
theorem beispiel_zwoelf_monate :
    positiveWiederholbar ⟨⟨2026, 1, 15⟩, false, false⟩ ⟨2027, 1, 15⟩ = .ja ∧
    positiveWiederholbar ⟨⟨2026, 1, 15⟩, false, false⟩ ⟨2027, 1, 16⟩ = .nein ∧
    positiveWiederholbar ⟨⟨2024, 2, 29⟩, false, false⟩ ⟨2025, 2, 28⟩ = .ja ∧
    positiveWiederholbar ⟨⟨2024, 2, 29⟩, false, false⟩ ⟨2025, 3, 3⟩ = .nein ∧
    positiveWiederholbar ⟨⟨2025, 1, 18⟩, false, false⟩ ⟨2026, 1, 19⟩ = .offen := by decide +kernel

/-! ## § 43a Abs 2: Wiederholung einer negativ beurteilten Prüfung -/

/-- Lage nach den bisherigen negativen Antritten. -/
structure Negativ where
  /-- Zahl der negativen Antritte, die zählen (`zaehlendeAntritte`), den ersten Antritt mitgerechnet. -/
  antritte : Nat
  /-- Zusätzliche Wiederholungen nach der Satzung; `none`, wenn nicht bekannt. -/
  satzung : Option Nat
  /-- Es ist die letzte Prüfung des Studiums. -/
  letztePruefungDesStudiums : Bool

/-- Wiederholungen nach dem Gesetz: drei, also vier Antritte. -/
def gesetzlicheAntritte : Nat := 4

/-- § 43a Abs 2 HG (ab dem Studienjahr 2022/23): Gibt es einen weiteren Antritt? Nach ein bis drei negativen
    Antritten `ja`. Ab vier zählen die weiteren Wiederholungen der Satzung; bei der letzten Prüfung des Studiums
    kommt eine hinzu. Ohne Kenntnis der Satzung `offen`, außer dort, wo schon das Gesetz allein reicht. -/
def weitererAntritt (n : Negativ) : Wertung :=
  if n.antritte < gesetzlicheAntritte then .ja
  else if n.letztePruefungDesStudiums && n.antritte == gesetzlicheAntritte then .ja
  else match n.satzung with
    | none => .offen
    | some k =>
      .ofBool (decide (n.antritte < gesetzlicheAntritte + k) ||
        (n.letztePruefungDesStudiums && n.antritte == gesetzlicheAntritte + k))

/-- § 43a Abs 2 in der früheren Fassung (vor dem Studienjahr 2022/23): ohne die zusätzliche Wiederholung der
    letzten Prüfung. -/
def weitererAntrittAlt (n : Negativ) : Wertung :=
  weitererAntritt { n with letztePruefungDesStudiums := false }

/-- § 80 Abs 20 Z 4 HG: die am Tag `antritt` geltende Fassung. -/
def weitererAntrittAm (antritt : Datum) (n : Negativ) : Wertung :=
  if Datum.le neuesRechtAb antritt then weitererAntritt n else weitererAntrittAlt n

/-- **Satz (Allaussage):** Die ersten drei Wiederholungen stehen immer zu, was immer die Satzung sagt. -/
theorem drei_wiederholungen_ph (n : Negativ) (h : n.antritte ≤ 3) : weitererAntritt n = .ja := by
  unfold weitererAntritt gesetzlicheAntritte
  have h4 : n.antritte < 4 := by omega
  simp [h4]

/-- **Befund:** Bei der letzten Prüfung des Studiums gibt es nach vier negativen Antritten auch ohne Kenntnis der
    Satzung einen weiteren Antritt. -/
theorem letzte_pruefung_vierter_antritt (s : Option Nat) :
    weitererAntritt ⟨4, s, true⟩ = .ja := by
  unfold weitererAntritt gesetzlicheAntritte
  simp

/-- **Satz (Allaussage):** Ist die Satzung bekannt, gibt es genau dann einen weiteren Antritt, wenn die Zahl der
    Antritte unter vier plus den Satzungswiederholungen liegt, oder (letzte Prüfung) genau diese Zahl erreicht. -/
theorem weiterer_antritt_bekannt (a k : Nat) (l : Bool) (h : 4 ≤ a) :
    weitererAntritt ⟨a, some k, l⟩ = .ja ↔ (a < 4 + k ∨ (l = true ∧ (a = 4 + k ∨ a = 4))) := by
  unfold weitererAntritt gesetzlicheAntritte
  have h4 : ¬ a < 4 := by omega
  have hb : ∀ b : Bool, Wertung.ofBool b = .ja ↔ b = true := by
    intro b; cases b <;> simp [Wertung.ofBool]
  cases l
  · simp [h4, hb]
  · by_cases h5 : a = 4
    · subst h5; simp
    · simp [h4, h5, hb]

/-- Beispiele: erster Fehlschlag `ja`; vierter ohne Satzung `offen`; vierter mit null Satzungswiederholungen `nein`;
    fünfter bei der letzten Prüfung mit einer Satzungswiederholung `ja`, sonst `nein`; alte Fassung ohne Zusatz. -/
theorem beispiel_weiterer_antritt :
    weitererAntritt ⟨1, none, false⟩ = .ja ∧ weitererAntritt ⟨4, none, false⟩ = .offen ∧
    weitererAntritt ⟨4, some 0, false⟩ = .nein ∧ weitererAntritt ⟨5, some 1, true⟩ = .ja ∧
    weitererAntritt ⟨5, some 1, false⟩ = .nein ∧ weitererAntritt ⟨6, some 1, true⟩ = .nein ∧
    weitererAntrittAlt ⟨4, some 0, true⟩ = .nein ∧ weitererAntrittAm ⟨2022, 9, 30⟩ ⟨4, some 0, true⟩ = .nein ∧
    weitererAntrittAm ⟨2022, 10, 1⟩ ⟨4, some 0, true⟩ = .ja := by decide

/-! ## Welche Antritte zählen (§ 44 Abs 1, § 45 Abs 2 und 3) -/

/-- Ein Antritt mit den Umständen, die für das Zählen nach dem Gesetz maßgeblich sind. -/
structure Antritt where
  /-- Die Prüfung wurde nach § 44 Abs 1 aufgehoben. -/
  aufgehoben : Bool
  /-- Außerhalb des Wirkungsbereiches einer Fortsetzungsmeldung abgelegt (§ 45 Abs 3, absolut nichtig). -/
  ohneFortsetzung : Bool
  /-- Die Beurteilung wurde nach § 45 Abs 1 für nichtig erklärt. -/
  nichtigErklaert : Bool

/-- § 44 Abs 1 Satz 4, § 45 Abs 2 und 3 HG: Zählt der Antritt auf die zulässige Zahl? Aufgehobene und ohne
    Fortsetzungsmeldung abgelegte nicht; für nichtig erklärte zählen. -/
def Antritt.zaehlt (a : Antritt) : Bool := !a.aufgehoben && !a.ohneFortsetzung

/-- Zahl der zählenden Antritte, Eingabe für `Negativ.antritte`. -/
def zaehlendeAntritte (l : List Antritt) : Nat := (l.filter Antritt.zaehlt).length

/-- **Befund:** Die aufgehobene Prüfung zählt nicht. -/
theorem aufgehoben_zaehlt_nicht (l : List Antritt) (b c : Bool) :
    zaehlendeAntritte (⟨true, b, c⟩ :: l) = zaehlendeAntritte l := by
  simp [zaehlendeAntritte, Antritt.zaehlt]

/-- **Befund:** Die für nichtig erklärte Prüfung zählt (§ 45 Abs 2), wenn sie nicht aufgehoben wurde und eine
    Fortsetzungsmeldung vorlag. -/
theorem nichtig_zaehlt (l : List Antritt) :
    zaehlendeAntritte (⟨false, false, true⟩ :: l) = zaehlendeAntritte l + 1 := by
  simp [zaehlendeAntritte, Antritt.zaehlt]

/-- **Satz (Allaussage):** Der Antritt außerhalb einer Fortsetzungsmeldung zählt nicht. -/
theorem ohne_fortsetzung_zaehlt_nicht (l : List Antritt) (a c : Bool) :
    zaehlendeAntritte (⟨a, true, c⟩ :: l) = zaehlendeAntritte l := by
  cases a <;> simp [zaehlendeAntritte, Antritt.zaehlt]

example : zaehlendeAntritte [⟨false, false, false⟩, ⟨true, false, false⟩, ⟨false, true, false⟩,
    ⟨false, false, true⟩] = 2 := by decide

/-- § 45 Abs 1 HG: Die Beurteilung ist für nichtig zu erklären, wenn die Anmeldung zur Prüfung oder die
    Beurteilung erschlichen wurde (Z 2 gilt auch für wissenschaftliche und künstlerische Arbeiten). -/
def nichtigZuErklaeren (anmeldungErschlichen beurteilungErschlichen : Wertung) : Wertung :=
  anmeldungErschlichen.oder beurteilungErschlichen

example : nichtigZuErklaeren .ja .offen = .ja ∧ nichtigZuErklaeren .nein .offen = .offen ∧
    nichtigZuErklaeren .nein .nein = .nein := by decide

/-! ## § 43a Abs 3: kommissionelle Prüfung -/

/-- § 43a Abs 3 HG: Ist die Wiederholung Nr. `nr` (1 = erste Wiederholung) kommissionell abzuhalten? Die dritte
    bei einem einzigen Prüfungsvorgang; die zweite auch, wenn die oder der Studierende es beantragt. Zur ersten und
    zu einer vierten oder späteren sagt Abs 3 nichts (`offen`). -/
def kommissionell (nr : Nat) (einPruefungsvorgang antrag : Bool) : Wertung :=
  if nr ≤ 1 then .offen
  else if nr = 2 then .ofBool (einPruefungsvorgang && antrag)
  else if nr = 3 then .ofBool einPruefungsvorgang
  else .offen

example : kommissionell 1 true true = .offen ∧ kommissionell 2 true false = .nein ∧
    kommissionell 2 true true = .ja ∧ kommissionell 2 false true = .nein ∧
    kommissionell 3 true false = .ja ∧ kommissionell 3 false true = .nein ∧ kommissionell 4 true true = .offen := by
  decide

/-! ## § 43a Abs 4: Praktikum -/

/-- § 43a Abs 4 HG (ab dem Studienjahr 2022/23): Steht nach der `n`-ten negativen Beurteilung
    noch eine Wiederholung zu? Nach der ersten (`n = 1`) eine; nach der Wiederholung (`n = 2`) eine weitere nur, wenn die
    negative Beurteilung auf ein unverschuldetes Versäumen zurückzuführen ist und der Antrag samt Nachweisen
    rechtzeitig war. -/
def praktikumWiederholbar (n : Nat) (unverschuldetVersaeumt : Wertung) (antragRechtzeitig nachweise : Bool) : Wertung :=
  if n = 0 then .offen
  else if n = 1 then .ja
  else if n = 2 then
    if antragRechtzeitig && nachweise then unverschuldetVersaeumt else .nein
  else .nein

/-- § 80 Abs 20 Z 4 HG: § 43a Abs 4 in der am Tag `tag` anzuwendenden Fassung. Vor dem Studienjahr 2022/23 stand die
    erste Wiederholung ebenso zu; eine zweite „kann … vorgesehen werden“ (`NOR40196629`), daher `offen`. -/
def praktikumWiederholbarAm (tag : Datum) (n : Nat) (unverschuldetVersaeumt : Wertung)
    (antragRechtzeitig nachweise : Bool) : Wertung :=
  if Datum.le neuesRechtAb tag then praktikumWiederholbar n unverschuldetVersaeumt antragRechtzeitig nachweise
  else if n = 1 then .ja else .offen

/-- § 43a Abs 4 Satz 3 HG: Ende der zwei Wochen ab der Beurteilung, auf einem freien Tag verschoben
    (§ 33 Abs 2 AVG). -/
def praktikumAntragEnde (beurteilung : Datum) : Datum :=
  Fristende.fristendeAvg33 (Datum.plusTage beurteilung 14)

/-- § 43a Abs 4 Satz 3 HG: Ist der Antrag am Tag `antrag` rechtzeitig? -/
def praktikumAntragRechtzeitig (beurteilung antrag : Datum) : Bool := Datum.le antrag (praktikumAntragEnde beurteilung)

/-- **Satz (Allaussage):** Ohne rechtzeitigen Antrag oder ohne Nachweise gibt es keine zweite Wiederholung, auch
    wenn das Versäumnis unverschuldet war. -/
theorem praktikum_ohne_antrag_oder_nachweis (w : Wertung) (a n : Bool) (h : a = false ∨ n = false) :
    praktikumWiederholbar 2 w a n = .nein := by
  unfold praktikumWiederholbar
  rcases h with h | h <;> simp [h]

/-- Beispiele: Beurteilung am Mittwoch, 2. Dezember 2026: Ende Mittwoch, 16. Dezember; Beurteilung am Freitag,
    11. Dezember 2026: der 25. Dezember ist Feiertag, der 26. Feiertag und Samstag, das Ende ist Montag, 28. Bis zum
    30. September 2022 ist die zweite Wiederholung `offen`. -/
theorem beispiel_praktikum :
    praktikumAntragRechtzeitig ⟨2026, 12, 2⟩ ⟨2026, 12, 16⟩ = true ∧
    praktikumAntragRechtzeitig ⟨2026, 12, 2⟩ ⟨2026, 12, 17⟩ = false ∧
    praktikumAntragEnde ⟨2026, 12, 11⟩ = ⟨2026, 12, 28⟩ ∧
    praktikumWiederholbar 1 .nein false false = .ja ∧ praktikumWiederholbar 2 .ja true true = .ja ∧
    praktikumWiederholbar 2 .offen true true = .offen ∧ praktikumWiederholbar 3 .ja true true = .nein ∧
    praktikumWiederholbar 0 .ja true true = .offen ∧
    praktikumWiederholbarAm ⟨2022, 9, 30⟩ 1 .nein false false = .ja ∧
    praktikumWiederholbarAm ⟨2022, 9, 30⟩ 2 .nein false false = .offen ∧
    praktikumWiederholbarAm ⟨2022, 10, 1⟩ 2 .nein false false = .nein := by decide +kernel

/-! ## § 44 Abs 1: Aufhebung einer negativ beurteilten Prüfung -/

/-- § 44 Abs 1 Satz 3 HG: Letzter Tag für den Antrag: vier Wochen ab der Bekanntgabe (vor dem Studienjahr 2022/23
    zwei Wochen), auf einem freien Tag verschoben (§ 33 Abs 2 AVG). -/
def antragsfristEnde44 (bekanntgabe : Datum) : Datum :=
  Fristende.fristendeAvg33
    (Datum.plusTage bekanntgabe (if Datum.le neuesRechtAb bekanntgabe then 28 else 14))

/-- § 2 Abs 1 COVID-19-VwBG: Lief die Frist in die Zeit vom 22. März bis 30. April 2020, in der Tage nicht in
    verfahrensrechtliche Fristen eingerechnet wurden? Das Modell rechnet diese Verlängerung nicht. -/
def covidBeruehrt (bekanntgabe : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (antragsfristEnde44 bekanntgabe) && Datum.le bekanntgabe ⟨2020, 4, 30⟩

/-- Übergang zum Studienjahr 2022/23: Die Beurteilung wurde davor bekannt gegeben, der Antrag aber ab dem 1. Oktober 2022
    und innerhalb von vier Wochen gestellt. Ob dann schon die vier Wochen gelten, sagt § 80 Abs 20 Z 4 HG nicht. -/
def uebergang44 (bekanntgabe antrag : Datum) : Bool :=
  Datum.lt bekanntgabe neuesRechtAb && Datum.le neuesRechtAb antrag &&
    Datum.le antrag (Fristende.fristendeAvg33 (Datum.plusTage bekanntgabe 28))

/-- § 44 Abs 1 Satz 3 HG: Ist der Antrag am Tag `antrag` rechtzeitig? Nach dem gerechneten Ende `offen`, wenn die Frist
    die COVID-Zeit 2020 berührt oder der Fall in den Übergang zum Studienjahr 2022/23 fällt (`uebergang44`). -/
def antrag44Rechtzeitig (bekanntgabe antrag : Datum) : Wertung :=
  if Datum.le antrag (antragsfristEnde44 bekanntgabe) then .ja
  else if covidBeruehrt bekanntgabe || uebergang44 bekanntgabe antrag then .offen else .nein

/-- § 44 Abs 1 Satz 2 HG: schwerer Mangel. Die Wertung `schwer` gilt nur, soweit der Mangel das Ergebnis ändern
    konnte (BVwG W129 2118950-1, siehe Kopf). -/
def schwererMangel (schwer ergebnisAendertSich : Wertung) : Wertung := schwer.und ergebnisAendertSich

/-- **Rechtsprechungssatz:** Konnte der Mangel das Ergebnis nicht ändern, ist er nicht schwer. -/
theorem mangel_ohne_einfluss_nein (w : Wertung) : schwererMangel w .nein = .nein := by
  cases w <;> rfl

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Die oder der Studierende. -/
  | studierend
  /-- Eine Person, deren Zulassung nach § 59 Abs 1 Z 3 erloschen ist (erst seit dem Studienjahr 2022/23). -/
  | erloschenZ3
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq

/-- Angaben zum Aufhebungsantrag. -/
structure Aufhebungsantrag where
  /-- Die Prüfung wurde negativ beurteilt. -/
  negativ : Bool
  /-- Wer beantragt. -/
  antragsteller : Antragsteller
  /-- Schwerer Mangel in der Durchführung. -/
  schwer : Wertung
  /-- Ob der Mangel das Ergebnis ändern konnte. -/
  ergebnisAendertSich : Wertung
  /-- Der Mangel ist glaubhaft gemacht. -/
  glaubhaft : Wertung
  /-- Tag der Bekanntgabe der Beurteilung. -/
  bekanntgabe : Datum
  /-- Tag der Antragstellung. -/
  antrag : Datum

/-- § 44 Abs 1 HG: Ist die Prüfung mit Bescheid aufzuheben? Negative Beurteilung, antragsberechtigte Person, Antrag
    in der Frist, schwerer Mangel und Glaubhaftmachung. Feststehende Ausschlüsse gehen den offenen Wertungen vor. -/
def aufzuheben (a : Aufhebungsantrag) : Wertung :=
  let berechtigt : Wertung := match a.antragsteller with
    | .studierend => .ja
    | .erloschenZ3 => if Datum.le neuesRechtAb a.bekanntgabe then .ja else .offen
    | .andere => .nein
  (Wertung.ofBool a.negativ).und <| (antrag44Rechtzeitig a.bekanntgabe a.antrag).und <| berechtigt.und <|
    (schwererMangel a.schwer a.ergebnisAendertSich).und a.glaubhaft

/-- **Satz (Allaussage):** Eine positive Prüfung wird nicht aufgehoben. -/
theorem positive_nicht_aufzuheben (a : Aufhebungsantrag) (h : a.negativ = false) : aufzuheben a = .nein := by
  simp only [aufzuheben, h, Wertung.ofBool]
  rfl

/-- **Satz (Allaussage):** Ein verspäteter Antrag führt nicht zur Aufhebung. -/
theorem verspaetet_nicht_aufzuheben (a : Aufhebungsantrag) (h : antrag44Rechtzeitig a.bekanntgabe a.antrag = .nein) :
    aufzuheben a = .nein := by
  unfold aufzuheben
  rw [h]
  cases a.negativ <;> rfl

/-- **Grenzfall und Geltungsbeginn:** Bekanntgabe am 30. 9. 2022 (alt, zwei Wochen) gegen 1. 10. 2022 (neu, vier
    Wochen): Im ersten Fall ist ein Antrag am 20. 10.
    `offen` (Übergang) und am 31. 10. zu spät; im zweiten enden die vier Wochen am Samstag, 29. 10., also am
    Montag, 31. 10. -/
theorem frist44_alt_neu :
    antrag44Rechtzeitig ⟨2022, 9, 30⟩ ⟨2022, 10, 14⟩ = .ja ∧
    antrag44Rechtzeitig ⟨2022, 9, 30⟩ ⟨2022, 10, 20⟩ = .offen ∧
    antrag44Rechtzeitig ⟨2022, 9, 30⟩ ⟨2022, 10, 31⟩ = .nein ∧
    antrag44Rechtzeitig ⟨2022, 9, 1⟩ ⟨2022, 9, 20⟩ = .nein ∧
    antrag44Rechtzeitig ⟨2022, 10, 1⟩ ⟨2022, 10, 31⟩ = .ja ∧
    antrag44Rechtzeitig ⟨2022, 10, 1⟩ ⟨2022, 11, 1⟩ = .nein ∧
    antrag44Rechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 4, 20⟩ = .offen ∧
    antrag44Rechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 3, 20⟩ = .nein := by decide +kernel

/-- Die vier Wochen ab Freitag, 4. Dezember 2026, enden auf dem Feiertag 1. Jänner 2027 und damit am Montag, 4. -/
example : antragsfristEnde44 ⟨2026, 12, 4⟩ = ⟨2027, 1, 4⟩ := by decide +kernel

/-- Beispiel: ein vollständiger Antrag, ein Antrag einer Person nach Erlöschen (neu ja, alt offen) und ein offener
    Mangel. -/
theorem beispiel_aufheben :
    aufzuheben ⟨true, .studierend, .ja, .ja, .ja, ⟨2027, 1, 11⟩, ⟨2027, 2, 8⟩⟩ = .ja ∧
    aufzuheben ⟨true, .studierend, .ja, .ja, .ja, ⟨2027, 1, 11⟩, ⟨2027, 2, 9⟩⟩ = .nein ∧
    aufzuheben ⟨true, .erloschenZ3, .ja, .ja, .ja, ⟨2027, 1, 11⟩, ⟨2027, 1, 18⟩⟩ = .ja ∧
    aufzuheben ⟨true, .erloschenZ3, .ja, .ja, .ja, ⟨2022, 9, 1⟩, ⟨2022, 9, 5⟩⟩ = .offen ∧
    aufzuheben ⟨true, .andere, .ja, .ja, .ja, ⟨2027, 1, 11⟩, ⟨2027, 1, 18⟩⟩ = .nein ∧
    aufzuheben ⟨true, .studierend, .offen, .ja, .ja, ⟨2027, 1, 11⟩, ⟨2027, 1, 18⟩⟩ = .offen ∧
    aufzuheben ⟨true, .studierend, .offen, .nein, .ja, ⟨2027, 1, 11⟩, ⟨2027, 1, 18⟩⟩ = .nein ∧
    aufzuheben ⟨true, .studierend, .ja, .ja, .nein, ⟨2027, 1, 11⟩, ⟨2027, 1, 18⟩⟩ = .nein := by decide +kernel

/-! ## § 44 Abs 5: Einsicht -/

/-- § 44 Abs 5 Satz 1 HG: Ist das Verlangen nach Einsicht am Tag `verlangt` rechtzeitig? Bis sechs Monate ab der
    Bekanntgabe `ja`; an einem freien Endtag bis zum nächsten Werktag `offen` (Lesart), danach `nein`. -/
def einsichtRechtzeitig (bekanntgabe verlangt : Datum) : Wertung := bisStichtag (Datum.plusMonate bekanntgabe 6) verlangt

/-- § 44 Abs 5 letzter Satz HG: Darf eine Unterlage auf dem Weg `elektronisch` eingesehen oder kopiert (`kopie`)
    werden? Multiple-Choice-Fragen sind von der Vervielfältigung und von der elektronischen Einsicht ausgenommen. -/
def zugangZuUnterlage (multipleChoice elektronisch kopie : Bool) : Bool :=
  !(multipleChoice && (elektronisch || kopie))

/-- **Satz (Allaussage):** Die Einsicht vor Ort ohne Kopie steht auch bei Multiple-Choice-Fragen offen. -/
theorem einsicht_vor_ort (mc : Bool) : zugangZuUnterlage mc false false = true := by
  cases mc <;> rfl

theorem beispiel_einsicht :
    einsichtRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧ einsichtRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧
    einsichtRechtzeitig ⟨2027, 1, 17⟩ ⟨2027, 7, 19⟩ = .offen ∧
    zugangZuUnterlage true true false = false ∧ zugangZuUnterlage true false true = false ∧
    zugangZuUnterlage false true true = true := by decide +kernel

/-! ## § 46 Abs 5 und 7: Zeugnisfrist und Studienerfolgsnachweis -/

/-- § 46 Abs 5 Satz 1 HG: Spätester Tag für das Zeugnis (vier Wochen nach der Leistung). -/
def zeugnisSpaetestens (leistung : Datum) : Datum := Datum.plusTage leistung 28

/-- § 46 Abs 5 HG: Ist ein am Tag `ausgestellt` ausgestelltes Zeugnis fristgerecht? Bis zum 28. Tag `ja`; an einem
    freien Endtag bis zum nächsten Werktag `offen` (die Ausstellung ist keine Verfahrenshandlung einer Partei). -/
def zeugnisRechtzeitig (leistung ausgestellt : Datum) : Wertung := bisStichtag (zeugnisSpaetestens leistung) ausgestellt

theorem beispiel_zeugnis :
    zeugnisRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = .ja ∧ zeugnisRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = .nein ∧
    zeugnisRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 2, 8⟩ = .offen := by decide +kernel

/-- § 46 Abs 7 HG: Anspruch ausländischer Studierender auf einen Studienerfolgsnachweis, ab dem zweiten
    Studienjahr, auf Antrag, mit mindestens 16 ECTS-Punkten oder 8 Semesterwochenstunden positiv im
    vorausgegangenen Studienjahr. -/
def studienerfolgsnachweis (auslaendisch antrag : Bool) (studienjahr ects semesterwochenstunden : Nat) : Bool :=
  auslaendisch && antrag && decide (2 ≤ studienjahr) && (decide (16 ≤ ects) || decide (8 ≤ semesterwochenstunden))

/-- **Satz (Allaussage):** Mit weniger als 16 ECTS und weniger als 8 Stunden gibt es keinen Nachweis. -/
theorem zu_wenig_kein_nachweis (a b : Bool) (j e s : Nat) (he : e < 16) (hs : s < 8) :
    studienerfolgsnachweis a b j e s = false := by
  unfold studienerfolgsnachweis
  have h1 : decide (16 ≤ e) = false := by simp; omega
  have h2 : decide (8 ≤ s) = false := by simp; omega
  simp [h1, h2]

example : studienerfolgsnachweis true true 2 16 0 = true ∧ studienerfolgsnachweis true true 2 0 8 = true ∧
    studienerfolgsnachweis true true 2 15 7 = false ∧ studienerfolgsnachweis true true 1 30 0 = false ∧
    studienerfolgsnachweis false true 2 30 0 = false ∧ studienerfolgsnachweis true false 2 30 0 = false := by decide

end AustrianLawLean.HG.Pruefungen
