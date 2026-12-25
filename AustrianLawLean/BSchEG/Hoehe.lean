import AustrianLawLean.BSchEG.Anspruch
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum

/-!
# Bauarbeiter-Schlechtwetterentschädigung: Stunden, Höhe, Rückerstattung und Beitrag (§§ 4, 6, 8, 10, 12 BSchEG 1957)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (abgefragt am 13. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 4 (`NOR40279685`, Fassung ab 1. 11. 2026), § 6 (`NOR40163643`, ab 1. 11. 2014), § 8 (`NOR40053760`, ab 1. 8. 2004), § 10
(`NOR40163644`, ab 1. 11. 2014), § 12 (`NOR40279686`, ab 1. 8. 2026).

Zitate:
* **§ 4 Abs 2 Satz 2 und Abs 3 und 4 BSchEG:** „Teile angefangener Stunden sind jeweils in vollen halben Stunden anzugeben und zu
  vergüten.“ „(3) Ein Anspruch auf Schlechtwetterentschädigung besteht in der Zeit vom 1. November bis 31. Oktober für höchstens 320
  ausfallende Arbeitsstunden. (4) Für Arbeiten auf Baustellen im Ausland sind Abs. 3, § 6 Abs. 3, § 8 sowie § 10 Abs. 1 und 2 nicht
  anzuwenden.“
* **§ 6 Abs 1 BSchEG:** „Die Schlechtwetterentschädigung beträgt für Baustellen im Inland und im Ausland (§ 4 Abs. 4) 60 vH des
  Lohnes, der unter Zugrundelegung der für die Arbeitsstelle geltenden betrieblichen Arbeitszeit ohne Arbeitsausfall gebührt hätte.
  Unter Lohn ist der vereinbarte (mindestens kollektivvertraglich festgesetzte) Stundenlohn (Bruttolohn) einschließlich
  Leistungszulagen, Prämien, allfälliger Werkzeugzulagen und Höhenzulagen zu verstehen. Alle übrigen Lohnbestandteile, wie
  Mehrarbeits-, Sonn- und Feiertagszuschläge sowie Schmutz-, Erschwernis- und Gefahrenzulagen, bleiben bei der Berechnung der
  Schlechtwetterentschädigung außer Betracht. Bei Arbeiten im Akkord ist der tatsächliche Akkordverdienst auf Stundenlöhne
  umzurechnen.“
* **§ 8 BSchEG:** „Dem Arbeitgeber sind auf Antrag nach den folgenden Bestimmungen die als Schlechtwetterentschädigung ausbezahlten
  Beträge rückzuerstatten zuzüglich eines Pauschbetrages im Ausmaß von 30 v. H. der ausbezahlten Schlechtwetterentschädigung als
  Abgeltung für die in der Zeit des Arbeitsausfalles geleisteten Sozialabgaben. Die Auf- und Abrundung der zur Rückerstattung
  beantragten Beträge ist nach gleichen Grundsätzen wie bei der Lohnverrechnung im Betrieb zulässig.“
* **§ 10 Abs 1 Satz 1 BSchEG:** „Der Antrag auf Rückerstattung der in einem Abrechnungszeitraum ausbezahlten Beträge gemäß § 8 Abs. 1
  (Erstattungsantrag) ist vom Arbeitgeber bei der Urlaubs- und Abfertigungskasse innerhalb von drei Monaten nach Ablauf des
  Abrechnungszeitraumes einzubringen.“
* **§ 12 Abs 2 BSchEG:** „Der Schlechtwetterentschädigungsbeitrag beträgt 1,4% des Arbeitsverdienstes (§ 44 Abs. 1 des Allgemeinen
  Sozialversicherungsgesetzes, BGBl. Nr. 189/1955), wobei dieser jedoch für den Kalendertag nur bis zu der im Allgemeinen
  Sozialversicherungsgesetz festgelegten Höchstbeitragsgrundlage (§ 45 Abs. 1 des Allgemeinen Sozialversicherungsgesetzes) zu
  berücksichtigen ist; bei Berechnung des Schlechtwetterentschädigungsbeitrages nach Kalendermonaten ist der Berechnung das 30fache
  des zu berücksichtigenden täglichen Arbeitsverdienstes zugrunde zu legen. [...] Der Schlechtwetterentschädigungsbeitrag ist vom
  Arbeitgeber und vom Arbeitnehmer zu gleichen Teilen zu tragen.“
* **§ 12 Abs 6 BSchEG:** „Ergibt sich aus der Gebarung des jeweils vorangegangenen Kalenderjahres und dem voraussichtlichen Aufwand
  für die folgenden zwei Jahre, daß die Eingänge an Beiträgen (Abs. 1) und allfällige Überschüsse aus vorangegangenen Jahren zur
  Deckung des Aufwandes an Rückerstattungen gemäß § 8 nicht ausreichen oder daß die Eingänge an Schlechtwetterentschädigungsbeiträgen
  (Abs. 1) und allfällige Überschüsse aus vorangegangenen Jahren den voraussichtlichen Aufwand für Rückerstattungen gemäß § 8
  übersteigen werden, so erhöht oder vermindert sich der Schlechtwetterentschädigungsbeitrag im notwendigen Ausmaß. Das Ausmaß des
  Schlechtwetterentschädigungsbeitrages, das sich auf Grund der vorstehenden Bestimmungen ergibt, und der Zeitpunkt, von dem an der
  geänderte Beitrag zu leisten ist, sind durch Verordnung des Bundesministers Arbeit festzulegen.“

## Rechtsprechung

Abfrage `ris.py judikatur "BSchEG"` (Justiz, Vwgh, Vfgh) und Suchwörter `Schlechtwetterentschädigung` und
`Schlechtwetterentschädigungsbeitrag` (Justiz, Vwgh), am 13. 12. 2026: Rechtssätze nur unter `BArbSchlwEntschG`, siehe
`Anspruch.lean`. Zur Höhe und zum Beitragssatz wurde dabei keine Entscheidung gefunden. Zur Antragsfrist des § 10 Abs 1 (früherer
Fassungen, Abfrage `BArbSchlwEntschG` am 25. 12. 2026):
* **VwGH 22. 11. 1990, 89/09/0018** (ECLI:AT:VWGH:1990:1989090018.X02): Die Frist ist eine »(materiell-rechtlichen) Präklusivfrist nach § 10 Abs 1 erster Satz«. Die damals mögliche Nachsicht in Härtefällen kennt die geltende Fassung nicht.
* **VwGH 9. 10. 1985, 84/09/0202** (ECLI:AT:VWGH:1985:1984090202.X03): »Bei der im § 10 Abs 1 BSchEG festgesetzten Frist, bei deren Überschreitung grundsätzlich Rechtsverlust eintritt, kommt eine Wiedereinsetzung in den vorigen Stand iS des AVG 1950 nicht in Betracht.«

Zu OGH 11 Os 160/70 (RS0052179) lautet der Rechtssatz nur: »Zum Anspruch der Bauarbeiter auf Schlechtwetterentschädigung und zum Anspruch des Dienstgebers auf Rückerstattung
der von ihm hiefür ausgelegten Beträge.« (Strafsache, ohne Aussage zur Höhe; nicht modelliert).

## Befunde

* **Die Stundengrenze ist ein Jahrestopf mit scharfer Kante** (`kappung_summe_le`, `kappung_scharf`, `jahr_grenze`): Pro
  Schlechtwetterjahr (1. November bis 31. Oktober) sind höchstens 320 Stunden (640 Halbstunden) entschädigungsfähig; wer 639
  Halbstunden verbraucht hat, bekommt für einen Ausfall von fünf Halbstunden nur noch eine. Am 31. Oktober und am 1. November
  gehören Tage zu verschiedenen Jahren. Auf Auslandsbaustellen gilt der Deckel nicht (`kappung_ausland`).
* **60 vH vom Lohn, ohne Zuschläge** (`entschaedigung_beispiel`, `zuschlaege_aussen_vor`): Bei einem Stundenlohn von 20,00 Euro
  und acht Ausfallstunden sind es 96,00 Euro; Mehrarbeits-, Sonn- und Feiertagszuschläge sowie Schmutz-, Erschwernis- und
  Gefahrenzulagen ändern daran nichts.
* **Der Arbeitgeber bekommt 130 vH zurück** (`erstattung_eq_entschaedigung_plus_pauschale`, `erstattung_beispiel`): Rückerstattung
  der ausbezahlten Entschädigung plus 30 vH Pauschbetrag; bei den 96,00 Euro sind das 124,80 Euro. Rechnung exakt in
  Hundertstelcent, denn § 8 Satz 2 erlaubt das Auf- und Abrunden der Beträge nach den Grundsätzen der Lohnverrechnung.
* **Der Beitrag hat einen Deckel** (`beitragsgrundlage_deckel`, `beitrag_beispiele`): Der Schlechtwetterentschädigungsbeitrag
  (nach dem Gesetzestext 1,4 %) wird nur vom Arbeitsverdienst bis zur täglichen Höchstbeitragsgrundlage gerechnet; jede Seite trägt
  die Hälfte.

## Nicht modelliert

* Umrechnung von Minuten in Halbstunden (§ 4 Abs 2 Satz 2): Die Halbstunden sind Eingabe. „Teile angefangener Stunden sind
  jeweils in vollen halben Stunden anzugeben“ lässt offen, ob auf- oder abgerundet wird; das Modell entscheidet das nicht.
* Akkord (§ 6 Abs 1 Satz 4), die Umlegung von Prämien auf Stunden, Lohnzahlungstag und Ausweis in den Lohnunterlagen (§ 6 Abs 1
  Satz 5, Abs 2), Auskunftspflichten (§ 6 Abs 3).
* Sozialversicherung während des Ausfalls (§ 7, siehe `BSchEG/Beitragspflicht.lean`), Verfahren der Rückerstattung (§ 10 Abs 2
  und 3, § 11, siehe `BSchEG/Rueckerstattung.lean`; § 9 und § 10 Abs 4 nicht modelliert)
  und die Folgen eines verspäteten Antrags: Nach der Rechtsprechung zur früheren Fassung geht der Anspruch verloren, das Modell stellt
  nur fest, ob der Antrag innerhalb der Frist liegt (`antragRechtzeitig`).
* Der Beitragssatz kann nach § 12 Abs 6 durch Verordnung des für Arbeit zuständigen Bundesministers geändert werden. Eine solche
  Verordnung wurde im RIS nicht gefunden (Abfragen nach `Schlechtwetterentschädigungsbeitrag` und `Schlechtwetterentschädigungsverordnung`
  ergaben nichts); der Satz ist deshalb ein Parameter in Promille, und `satzGesetz` hält nur den Wert des Gesetzestextes fest.
  Sonderzahlungen (§ 12 Abs 2 Satz 2) und die Beitragspflicht nach Abs 4 stehen in `BSchEG/Beitragspflicht.lean`; die
  Aufbringung aus der Gebarung Arbeitsmarktpolitik (Abs 3) ist nicht modelliert.
* Auslandsbaustellen bei Rückerstattung und Antragsfrist: Nach § 4 Abs 4 sind § 8 und § 10 Abs 1 und 2 dort nicht anzuwenden;
  `pauschbetrag`, `erstattung`, `antragFristEnde` und `antragRechtzeitig` gelten daher nur für Baustellen im Inland, ohne dass das
  Modell einen Inlandsparameter führt (nur `kappung` hat ihn).
* Der Entsendungsabschnitt (§§ 12a und 12b) steht in `BSchEG/Entsendung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 8, 10, 12 BSchEG 1957 | `kappung_summe_le`, `kappung_scharf`, `erstattung_eq_entschaedigung_plus_pauschale`, `beitragsgrundlage_deckel`

namespace AustrianLawLean.BSchEG.Hoehe

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Regel argKalender)

/-! ## Stunden und Schlechtwetterjahr (§ 4 Abs 3 und 4) -/

/-- § 4 Abs 3: Höchstens 320 ausfallende Arbeitsstunden, in Halbstunden gerechnet (§ 4 Abs 2 Satz 2: Teile angefangener
    Stunden werden in vollen halben Stunden angegeben): 640 Halbstunden. -/
def hoechstHalbstunden : Nat := 640

/-- § 4 Abs 3: Der Zeitraum 1. November bis 31. Oktober; das Schlechtwetterjahr wird nach dem Jahr benannt, in dem es am
    1. November beginnt. Ein Tag im November oder Dezember gehört zum Jahr seiner Jahreszahl, ein Tag von Jänner bis Oktober zum
    Vorjahr. -/
def schlechtwetterjahr (d : Datum) : Nat := if 11 ≤ d.monat then d.jahr else d.jahr - 1

/-- § 4 Abs 3 und 4: Die entschädigungsfähigen Halbstunden eines Ausfalls. Im Inland zählt nur, was im Schlechtwetterjahr noch
    unter 640 Halbstunden liegt (`bisher` sind die schon verbrauchten Halbstunden desselben Jahres); auf Auslandsbaustellen gilt
    der Deckel nicht (Abs 4). -/
def kappung (inland : Bool) (bisher ausfall : Nat) : Nat :=
  if inland then min ausfall (hoechstHalbstunden - bisher) else ausfall

/-- **Satz (Obergrenze, Abs 3):** Im Inland überschreiten bisher verbrauchte und entschädigte Halbstunden zusammen nie 640
    (solange `bisher` selbst höchstens 640 ist). -/
theorem kappung_summe_le (bisher ausfall : Nat) (h : bisher ≤ hoechstHalbstunden) :
    bisher + kappung true bisher ausfall ≤ hoechstHalbstunden := by
  unfold kappung; simp only [↓reduceIte]; unfold hoechstHalbstunden at *; omega

/-- **Satz (scharf, Abs 3):** Die Grenze wird ausgeschöpft: Entweder wird der ganze Ausfall entschädigt, oder die 640 Halbstunden
    sind genau erreicht. -/
theorem kappung_scharf (bisher ausfall : Nat) (h : bisher ≤ hoechstHalbstunden) :
    kappung true bisher ausfall = ausfall ∨ bisher + kappung true bisher ausfall = hoechstHalbstunden := by
  unfold kappung; simp only [↓reduceIte]; unfold hoechstHalbstunden at *; omega

/-- **Satz (Monotonie):** Ein größerer Ausfall bringt nie weniger entschädigte Halbstunden. -/
theorem kappung_mono (inland : Bool) (bisher a b : Nat) (h : a ≤ b) : kappung inland bisher a ≤ kappung inland bisher b := by
  unfold kappung; cases inland <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> omega

/-- **Satz (Ausland, Abs 4):** Auf Auslandsbaustellen entfällt der Deckel: Der ganze Ausfall zählt, auch über 640 Halbstunden. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem kappung_ausland (bisher ausfall : Nat) : kappung false bisher ausfall = ausfall := rfl

/-- Grenzbeispiele (Abs 3, beidseitig): Bei 639 verbrauchten Halbstunden zählt von fünf nur eine, bei 640 keine, bei 638 zwei von
    fünf; mit 0 verbrauchten zählen 640 Halbstunden voll, 641 nur 640. -/
theorem kappung_grenze :
    kappung true 639 5 = 1 ∧ kappung true 640 5 = 0 ∧ kappung true 638 5 = 2 ∧
    kappung true 0 640 = 640 ∧ kappung true 0 641 = 640 ∧ kappung false 640 5 = 5 := by decide

/-- Nicht-Leerheit und Grenze des Schlechtwetterjahres (§ 4 Abs 3: „vom 1. November bis 31. Oktober“): Der 31. Oktober 2026 liegt im
    Jahr 2025, der 1. November 2026 im Jahr 2026, der 1. Jänner 2027 und der 31. Oktober 2027 im Jahr 2026. -/
theorem jahr_grenze :
    schlechtwetterjahr ⟨2026, 10, 31⟩ = 2025 ∧ schlechtwetterjahr ⟨2026, 11, 1⟩ = 2026 ∧
    schlechtwetterjahr ⟨2027, 1, 1⟩ = 2026 ∧ schlechtwetterjahr ⟨2027, 10, 31⟩ = 2026 ∧
    schlechtwetterjahr ⟨2027, 11, 1⟩ = 2027 := by decide

/-- **Satz (Jahreszuordnung, alle Tage):** Jeder Tag von Jänner bis Oktober eines Kalenderjahres gehört zum selben Schlechtwetterjahr wie
    der 31. Oktober desselben Kalenderjahres, jeder Tag im November und Dezember zu dem des 1. November. -/
theorem jahr_gleich (j m t : Nat) :
    (m ≤ 10 → schlechtwetterjahr ⟨j, m, t⟩ = schlechtwetterjahr ⟨j, 10, 31⟩) ∧
    (11 ≤ m → schlechtwetterjahr ⟨j, m, t⟩ = schlechtwetterjahr ⟨j, 11, 1⟩) := by
  unfold schlechtwetterjahr; constructor <;> intro h <;> simp only <;> split <;> split <;> omega

/-- **Satz (Jahreswechsel am 1. November):** Der 1. November gehört zum nächsten Schlechtwetterjahr nach dem 31. Oktober
    desselben Kalenderjahres (für die Kalenderjahre ab 1). -/
theorem jahr_wechsel (j : Nat) (hj : 1 ≤ j) :
    schlechtwetterjahr ⟨j, 11, 1⟩ = schlechtwetterjahr ⟨j, 10, 31⟩ + 1 := by
  unfold schlechtwetterjahr; simp only [show ¬ (11 ≤ 10) by decide, show 11 ≤ 11 by decide, ↓reduceIte]; omega

/-! ## Höhe (§ 6 Abs 1) -/

/-- Lohnbestandteile je Arbeitsstunde in Cent, getrennt nach dem, was § 6 Abs 1 einrechnet und was außer Betracht bleibt. Alle Felder
    sind Pflichtfelder. -/
structure Lohn where
  /-- Vereinbarter (mindestens kollektivvertraglicher) Stundenlohn, brutto, in Cent. -/
  stundenlohn : Nat
  /-- Leistungszulagen je Stunde in Cent (eingerechnet). -/
  leistungszulage : Nat
  /-- Prämien je Stunde in Cent (eingerechnet; Umlegung auf Stunden nicht modelliert). -/
  praemie : Nat
  /-- Werkzeugzulage je Stunde in Cent (eingerechnet). -/
  werkzeugzulage : Nat
  /-- Höhenzulage je Stunde in Cent (eingerechnet). -/
  hoehenzulage : Nat
  /-- Mehrarbeitszuschlag je Stunde in Cent (außer Betracht). -/
  mehrarbeitszuschlag : Nat
  /-- Sonn- und Feiertagszuschlag je Stunde in Cent (außer Betracht). -/
  sonnFeiertagszuschlag : Nat
  /-- Schmutz-, Erschwernis- und Gefahrenzulagen je Stunde in Cent (außer Betracht). -/
  schmutzErschwernisGefahr : Nat

/-- § 6 Abs 1 Satz 2 und 3: Der maßgebliche Stundenlohn in Cent: Stundenlohn samt Leistungszulagen, Prämien, Werkzeug- und
    Höhenzulagen; Zuschläge und Schmutz-, Erschwernis- und Gefahrenzulagen bleiben außer Betracht. -/
def Lohn.massgeblich (l : Lohn) : Nat :=
  l.stundenlohn + l.leistungszulage + l.praemie + l.werkzeugzulage + l.hoehenzulage

/-- **Satz (Zuschläge außer Betracht, Abs 1 Satz 3):** Mehrarbeits-, Sonn- und Feiertagszuschläge sowie Schmutz-, Erschwernis- und
    Gefahrenzulagen ändern den maßgeblichen Stundenlohn nicht. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem zuschlaege_aussen_vor (l : Lohn) (m s e : Nat) :
    ({ l with mehrarbeitszuschlag := m, sonnFeiertagszuschlag := s, schmutzErschwernisGefahr := e } : Lohn).massgeblich =
      l.massgeblich := rfl

/-- § 6 Abs 1 Satz 1: Die Schlechtwetterentschädigung für `h` Halbstunden bei maßgeblichem Stundenlohn `lohn` Cent: 60 vH von
    `lohn` je Stunde, also 30 vH von `lohn` je Halbstunde, exakt in Hundertstelcent (`30 * lohn * h`). Gerundet wird nicht (§ 8
    Satz 2 erlaubt Auf- und Abrunden nach den Grundsätzen der Lohnverrechnung). -/
def entschaedigung (lohn h : Nat) : Nat := 30 * (lohn * h)

/-- Beispiel (§ 6 Abs 1): Stundenlohn 20,00 Euro (2000 Cent), acht Ausfallstunden (16 Halbstunden): 96,00 Euro, das sind 60 vH
    von 160,00 Euro (9 600 Cent sind 960 000 Hundertstelcent). -/
theorem entschaedigung_beispiel : entschaedigung 2000 16 = 960000 := by decide

/-- **Satz (Monotonie):** Mehr Halbstunden oder ein höherer Lohn bringen nie weniger Entschädigung. -/
theorem entschaedigung_mono (l l' h h' : Nat) (hl : l ≤ l') (hh : h ≤ h') : entschaedigung l h ≤ entschaedigung l' h' := by
  unfold entschaedigung
  exact Nat.mul_le_mul_left 30 (Nat.mul_le_mul hl hh)

/-- **Satz (60 vH, Abs 1 Satz 1):** Für `2 * s` Halbstunden, also `s` Stunden, ist die Entschädigung in Hundertstelcent `60 * (lohn * s)`:
    60 vH des Lohns für `s` Stunden (`lohn * s` Cent mal 60 Hundertstel je Cent). -/
theorem entschaedigung_sechzig_vh (lohn s : Nat) : entschaedigung lohn (2 * s) = 60 * (lohn * s) := by
  unfold entschaedigung; rw [Nat.mul_left_comm lohn 2 s]; omega

/-! ## Rückerstattung (§ 8) -/

/-- § 8 Satz 1: Der Pauschbetrag von 30 vH der ausbezahlten Schlechtwetterentschädigung, in Hundertstelcent (`9 * (lohn * h)`). -/
def pauschbetrag (lohn h : Nat) : Nat := 9 * (lohn * h)

/-- § 8 Satz 1: Die Rückerstattung in Hundertstelcent: die ausbezahlte Entschädigung zuzüglich des Pauschbetrags (130 vH, `39 * (lohn * h)`),
    ohne Rundung (§ 8 Satz 2). -/
def erstattung (lohn h : Nat) : Nat := entschaedigung lohn h + pauschbetrag lohn h

/-- **Satz (130 vH, § 8):** Die Rückerstattung ist die Entschädigung plus 30 vH davon (`10 * pauschbetrag = 3 * entschaedigung`:
    Kreuzmultiplikation für 30 vH), und sie beträgt 39 mal Lohn mal Halbstunden. -/
theorem erstattung_eq_entschaedigung_plus_pauschale (lohn h : Nat) :
    10 * pauschbetrag lohn h = 3 * entschaedigung lohn h ∧ erstattung lohn h = 39 * (lohn * h) := by
  unfold erstattung pauschbetrag entschaedigung; omega

/-- Beispiel (§ 8): 96,00 Euro Entschädigung bringen 124,80 Euro zurück (12 480 Cent sind 1 248 000 Hundertstelcent), davon 28,80 Euro
    Pauschbetrag. -/
theorem erstattung_beispiel :
    erstattung 2000 16 = 1248000 ∧ pauschbetrag 2000 16 = 288000 ∧ entschaedigung 2000 16 = 960000 := by decide

/-- **Satz (nie weniger als ausbezahlt):** Die Rückerstattung deckt die ausbezahlte Entschädigung ab (für Baustellen im Inland; auf
    Auslandsbaustellen ist § 8 nach § 4 Abs 4 nicht anzuwenden, das Modell rechnet dort nichts). -/
theorem erstattung_ge_entschaedigung (lohn h : Nat) : entschaedigung lohn h ≤ erstattung lohn h := Nat.le_add_right _ _

/-! ## Antragsfrist (§ 10 Abs 1) -/

/-- § 10 Abs 1 Satz 1: Rechnerisch letzter Tag der Frist von drei Monaten nach Ablauf des Abrechnungszeitraums. Lesart: Die Frist von drei Monaten
    endet mit dem Tag, der durch seine Zahl dem letzten Tag des Abrechnungszeitraums entspricht, sonst am Monatsletzten
    (`Datum.plusMonate`); das Gesetz sagt das nicht ausdrücklich. -/
def antragFristEnde (letzterTagAbrechnungszeitraum : Datum) : Datum := letzterTagAbrechnungszeitraum.plusMonate 3

/-- § 10 Abs 1 Satz 1: Ist der Eingang des Erstattungsantrags rechtzeitig? Die Frist ist materiellrechtlich (VwGH 89/09/0018, zur
    früheren Fassung) und der Anspruch ist beim Arbeits- und Sozialgericht geltend zu machen (§ 10 Abs 4); § 33 Abs 2 AVG gilt
    deshalb nicht, ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb auf den nächsten Werktag
    (`Grundlagen.Fristende.Regel.zivilrecht`); ob der Karfreitag so zählt, bleibt `offen`. `none` vor dem 1. 11. 2014 (diese
    Fassung). Eine Nachsicht wie in früheren Fassungen nennt der Text nicht. -/
def antragRechtzeitig (letzterTagAbrechnungszeitraum eingang : Datum) : Option Wertung :=
  if letzterTagAbrechnungszeitraum.lt ⟨2014, 11, 1⟩ then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (antragFristEnde letzterTagAbrechnungszeitraum).toTag).rechtzeitig eingang.toTag)

/-- Grenzen der Antragsfrist (beidseitig, Lesart siehe `antragFristEnde`): Abrechnungszeitraum Dezember 2026: der Antrag am 31. März
    2027 ist rechtzeitig, am 1. April 2027 nicht mehr; Abrechnungszeitraum November 2026: Fristende am 28. Februar 2027 (Monatsletzter,
    weil es den 30. Februar nicht gibt, ein Sonntag: auch der 1. März reicht). -/
theorem antragsfrist_grenze :
    antragFristEnde ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ ∧
    antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    antragFristEnde ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    antragRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    antragRechtzeitig ⟨2014, 10, 31⟩ ⟨2015, 1, 1⟩ = none ∧ antragRechtzeitig ⟨2014, 11, 1⟩ ⟨2014, 11, 1⟩ = some .ja := by decide +kernel

/-- Fristende an freien Tagen: Samstag (31. 10. 2026) rückt auf Montag, den 2. November; ein Feiertag (6. 1. 2027) auf den 7.; fällt
    das Ende auf den Karfreitag (26. 3. 2027), sind die Tage danach bis nach Ostern offen; der 24. Dezember zählt nicht als frei. -/
example : antragRechtzeitig ⟨2026, 7, 31⟩ ⟨2026, 11, 2⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 7, 31⟩ ⟨2026, 11, 3⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 10, 6⟩ ⟨2027, 1, 7⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 10, 6⟩ ⟨2027, 1, 8⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 12, 26⟩ ⟨2027, 3, 26⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    antragRechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 25⟩ = some .nein := by decide +kernel

/-! ## Beitrag (§ 12 Abs 2) -/

/-- § 12 Abs 2 Satz 1: der Satz des Schlechtwetterentschädigungsbeitrags nach dem Gesetzestext, 1,4 vH = 14 Promille. Nach § 12 Abs 6
    kann eine Verordnung ihn ändern (nicht gefunden, siehe `## Nicht modelliert`); darum ist der Satz bei den Rechnungen ein Parameter. -/
def satzGesetz : Nat := 14

/-- § 12 Abs 2: Die tägliche Beitragsgrundlage in Cent: der Arbeitsverdienst des Kalendertags, höchstens die tägliche
    Höchstbeitragsgrundlage. -/
def beitragsgrundlage (verdienstTag hoechstTag : Nat) : Nat := min verdienstTag hoechstTag

/-- § 12 Abs 2: Der Beitrag für einen Kalendertag in Tausendstelcent bei einem Satz von `satz` Promille (`satz * grundlage`: Promille
    mal Cent). Gerundet wird nicht. -/
def beitrag (satz verdienstTag hoechstTag : Nat) : Nat := satz * beitragsgrundlage verdienstTag hoechstTag

/-- **Satz (Deckel, Abs 2):** Verdient jemand mehr als die tägliche Höchstbeitragsgrundlage, ändert der Mehrverdienst den Beitrag nicht
    mehr; der Beitrag ist nie höher als `satz * hoechstTag`. -/
theorem beitragsgrundlage_deckel (satz v hoechst : Nat) (h : hoechst ≤ v) :
    beitrag satz v hoechst = satz * hoechst ∧ ∀ w, beitrag satz w hoechst ≤ satz * hoechst := by
  refine ⟨?_, fun w => Nat.mul_le_mul_left _ (Nat.min_le_right _ _)⟩
  unfold beitrag beitragsgrundlage; rw [Nat.min_eq_right h]

/-- **Satz (Monotonie):** Ein höherer Arbeitsverdienst führt nie zu einem niedrigeren Beitrag. -/
theorem beitrag_mono (satz v w hoechst : Nat) (h : v ≤ w) : beitrag satz v hoechst ≤ beitrag satz w hoechst := by
  unfold beitrag beitragsgrundlage
  exact Nat.mul_le_mul_left _ (by omega)

/-- Beispiele (§ 12 Abs 2, mit der täglichen Höchstbeitragsgrundlage 2026 von 231,00 Euro aus `ASVG.Beitragsgrundlage`, Satz des
    Gesetzestextes): Bei 200,00 Euro Tagesverdienst sind es 280 000 Tausendstelcent (2,80 Euro), bei genau 231,00 Euro 323 400 (3,234
    Euro), und bei 231,01 Euro (23101 Cent) kein Cent mehr (Grenze beidseitig). -/
theorem beitrag_beispiele :
    beitrag satzGesetz 20000 ASVG.Beitragsgrundlage.hbgTag2026 = 280000 ∧
    beitrag satzGesetz 23100 ASVG.Beitragsgrundlage.hbgTag2026 = 323400 ∧
    beitrag satzGesetz 23099 ASVG.Beitragsgrundlage.hbgTag2026 = 323386 ∧
    beitrag satzGesetz 23101 ASVG.Beitragsgrundlage.hbgTag2026 = 323400 := by decide

/-- **Satz (Hälften):** Mit dem Satz des Gesetzestextes (14 Promille) ist der Beitrag in Tausendstelcent gerade; jede Seite trägt genau die
    Hälfte (`7 * grundlage` Tausendstelcent). -/
theorem haelfte_satzGesetz (v hoechst : Nat) : 2 * (7 * beitragsgrundlage v hoechst) = beitrag satzGesetz v hoechst := by
  unfold beitrag satzGesetz; omega

end AustrianLawLean.BSchEG.Hoehe
