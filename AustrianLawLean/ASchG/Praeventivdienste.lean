import AustrianLawLean.Grundlagen.Wertung

/-!
# Präventivdienste: Sicherheitsfachkräfte, Arbeitsmediziner, Präventionszeit und Begehungen (§§ 73, 77a, 78a, 82a ASchG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 73 (`NOR40079667`), § 77a (`NOR40245746`), § 78a (`NOR40245747`), § 82a (`NOR40144433`). Künftige
Fassungen: keine angekündigt (abgefragt mit `--datum 2027-07-01`). § 73 gilt in dieser Fassung seit
12. August 2006, §§ 77a und 78a seit 1. Juli 2022, § 82a seit 1. Jänner 2013. Frühere Zeiten sind nicht geprüft.

Zitate:
* **§ 73 Abs 1 ASchG:** „Arbeitgeber haben Sicherheitsfachkräfte (Fachkräfte für Arbeitssicherheit) zu
  bestellen. Diese Verpflichtung ist gemäß folgender Z 1 oder, wenn ein Arbeitgeber nicht über
  entsprechend fachkundiges Personal verfügt, gemäß folgender Z 2 oder 3 zu erfüllen: 1. durch
  Beschäftigung von Sicherheitsfachkräften im Rahmen eines Arbeitsverhältnisses (betriebseigene
  Sicherheitsfachkräfte), 2. durch Inanspruchnahme externer Sicherheitsfachkräfte oder 3. durch
  Inanspruchnahme eines sicherheitstechnischen Zentrums.“
* **§ 77a Abs 1 ASchG:** „In Arbeitsstätten mit bis zu 50 Arbeitnehmern hat die sicherheitstechnische
  und arbeitsmedizinische Betreuung in Form von Begehungen durch eine Sicherheitsfachkraft und durch
  einen Arbeitsmediziner zu erfolgen.“
* **§ 77a Abs 2 ASchG:** „Regelmäßige Begehungen haben mindestens in den in Z 1, 1a und 2 genannten
  Zeitabständen sowohl durch eine Sicherheitsfachkraft als auch durch einen Arbeitsmediziner, nach
  Möglichkeit gemeinsam, zu erfolgen. […] 1. in Arbeitsstätten mit 1 bis 10 Arbeitnehmern: mindestens
  einmal in zwei Kalenderjahren, 1a. in Arbeitsstätten mit 1 bis 10 Arbeitnehmern, in denen nur
  Büroarbeitsplätze sowie Arbeitsplätze mit Büroarbeitsplätzen vergleichbaren Gefährdungen und
  Belastungen eingerichtet sind: mindestens einmal in drei Kalenderjahren, 2. in Arbeitsstätten mit 11
  bis 50 Arbeitnehmern: mindestens einmal im Kalenderjahr.“
* **§ 77a Abs 3a Satz 1 ASchG:** „Die erstmalige Begehung einer Arbeitsstätte gemäß Abs. 1, in der nur
  Büroarbeitsplätze sowie Arbeitsplätze mit Büroarbeitsplätzen vergleichbaren Gefährdungen und
  Belastungen eingerichtet sind, hat durch eine Arbeitsmedizinerin/einen Arbeitsmediziner zu
  erfolgen.“
* **§ 77a Abs 3a Satz 2 ASchG:** „Weitere regelmäßige Begehungen sowie Anlassbegehungen gemäß Abs. 3 und
  Abs. 8 können je nach Erfordernis durch den arbeitsmedizinischen Fachdienst gemäß § 82c erfolgen.“
* **§ 77a Abs 5 ASchG:** „Für die Ermittlung der Arbeitnehmerzahl ist maßgeblich, wie viele
  Arbeitnehmer regelmäßig in der Arbeitsstätte beschäftigt werden. Für Arbeitsstätten mit wechselnder
  Arbeitnehmerzahl gelten die Bestimmungen für Arbeitsstätten mit bis zu 50 Arbeitnehmern auch dann,
  wenn die vorhersehbare durchschnittliche Arbeitnehmerzahl pro Jahr nicht mehr als 50 Arbeitnehmer
  beträgt und an nicht mehr als 30 Tagen im Jahr mehr als 75 Arbeitnehmer in der Arbeitsstätte
  beschäftigt werden. Die Bestimmungen für Arbeitsstätten mit bis zu 50 Arbeitnehmern gelten auch
  dann, wenn in einer Arbeitsstätte bis zu 53 Arbeitnehmer beschäftigt werden, sofern die Zahlengrenze
  von 50 Arbeitnehmern nur deshalb überschritten wird, weil in dieser Arbeitsstätte Lehrlinge oder
  begünstigte Behinderte im Sinne des Behinderteneinstellungsgesetzes, BGBl. Nr. 22/1970, beschäftigt
  werden.“
* **§ 77a Abs 7 ASchG:** „Abs. 5 letzter Satz gilt nicht für Arbeitsstätten, die vorwiegend der
  Ausbildung Jugendlicher oder der Beschäftigung Behinderter dienen, wie Lehrwerkstätten oder
  integrative Betriebe.“
* **§ 78a Abs 1 Satz 1 ASchG:** „Für die sicherheitstechnische und arbeitsmedizinische Betreuung der
  Arbeitnehmer in Arbeitsstätten mit bis zu 50 Arbeitnehmern haben die Allgemeine
  Unfallversicherungsanstalt und die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und
  Bergbau Präventionszentren einzurichten.“
* **§ 82a Abs 1 ASchG:** „Sofern § 77a nicht anderes bestimmt, sind Sicherheitsfachkräfte und
  Arbeitsmediziner mindestens im Ausmaß der im Folgenden für sie festgelegten Präventionszeit zu
  beschäftigen.“
* **§ 82a Abs 2 ASchG:** „Die Präventionszeit pro Kalenderjahr beträgt 1. für Arbeitnehmer an
  Büroarbeitsplätzen sowie an Arbeitsplätzen mit Büroarbeitsplätzen vergleichbaren Gefährdungen und
  Belastungen (geringe körperliche Belastung): 1,2 Stunden pro Arbeitnehmer, 2. für Arbeitnehmer an
  sonstigen Arbeitsplätzen: 1,5 Stunden pro Arbeitnehmer. Bei der Berechnung der jährlichen
  Präventionszeit für die jeweilige Arbeitsstätte sind Teile von Stunden unterhalb von 0,5 auf ganze
  Stunden abzurunden und ab 0,5 auf ganze Stunden aufzurunden. Eine Neuberechnung der jährlichen
  Präventionszeit im laufenden Kalenderjahr hat erst bei Änderungen der der Berechnung zugrunde
  gelegten Arbeitnehmerzahl um mehr als 5 vH zu erfolgen.“
* **§ 82a Abs 3 ASchG:** „Für jeden Arbeitnehmer, der mindestens 50-mal im Kalenderjahr Nachtarbeit im
  Sinne des Art. VII Abs. 1 des Nachtschwerarbeitsgesetzes, BGBl. I Nr. 354/1981, leistet, erhöht sich
  die jährliche Präventionszeit um je 0,5 Stunden pro Kalenderjahr.“
* **§ 82a Abs 4 Satz 4 ASchG:** „Teilzeitbeschäftigte Arbeitnehmer sind entsprechend dem Umfang ihrer
  Beschäftigung anteilsmäßig einzurechnen.“
* **§ 82a Abs 5 Satz 1 ASchG:** „Der Arbeitgeber hat pro Kalenderjahr die Sicherheitsfachkräfte im
  Ausmaß von mindestens 40 vH und die Arbeitsmediziner im Ausmaß von mindestens 35 vH der gemäß Abs. 2
  und 3 ermittelten Präventionszeit zu beschäftigen.“
* **§ 82a Abs 5 Satz 2 ASchG** (gekürzt): „Zumindest im Ausmaß der restlichen 25 vH der jährlichen
  Präventionszeit hat der Arbeitgeber je nach der in der Arbeitsstätte gegebenen Gefährdungs- und
  Belastungssituation […] beizuziehende sonstige geeignete Fachleute, wie Chemiker, Toxikologen,
  Ergonomen, insbesondere jedoch Arbeitspsychologen, oder die Sicherheitsfachkräfte und/oder die
  Arbeitsmediziner zu beschäftigen.“
* **§ 82a Abs 6 ASchG:** „Die Präventionszeit der Sicherheitsfachkräfte sowie die Präventionszeit der
  Arbeitsmediziner ist unter Berücksichtigung der betrieblichen Verhältnisse auf das Kalenderjahr
  aufzuteilen. Jeder Teil muss jeweils mindestens zwei Stunden betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §82a"` und `"ASchG §77a"` beim `Vwgh`: keine Treffer. Zu § 73
wurde nicht abgefragt (der Paragraph ist hier nur Hilfsbestimmung). Keine eigene Rechtsprechung.

## Befunde

* **Mehr Arbeitnehmer, nie weniger Präventionszeit (`praeventionszeit_monoton`):** Mehr
  Arbeitnehmer an Büro- oder an sonstigen Arbeitsplätzen oder mehr Nachtarbeiter lassen die
  Präventionszeit nie sinken (trotz Rundung).
* **Sonstige Arbeitsplätze sind nie billiger (`sonstige_nie_weniger_als_buero`):** Wird ein Büro-
  Arbeitnehmer durch einen an einem sonstigen Arbeitsplatz ersetzt, sinkt die Präventionszeit nicht.
* **Die Drei-Viertel-Regel (`anteile_mindestens_75`):** Sicherheitsfachkräfte und Arbeitsmediziner
  zusammen müssen mindestens 75 vH der Präventionszeit bekommen; die letzten 25 vH dürfen auch
  sonstige Fachleute abdecken.
* **Begehungen statt Präventionszeit (`betreuung_nur_eine_form`):** In Arbeitsstätten mit bis zu 50
  Arbeitnehmern ist die Betreuung eine Begehung (§ 77a), darüber die Präventionszeit (§ 82a), und
  nie beides.
* **Je größer, desto öfter (`groessere_staette_nie_seltener`, `buero_nie_oefter_als_sonstige`):** Bei
  bis zu 50 Arbeitnehmern verlängert sich der Abstand der Begehungen nie, wenn die Arbeitsstätte
  wächst (zwei Kalenderjahre bis 10, jedes Jahr ab 11); in kleinen Büros ist er nie kürzer als in
  anderen Betrieben derselben Größe.
* **Drei Lehrlinge mehr (`lehrlinge_bis_53`):** Mit bis zu 53 Arbeitnehmern gilt die Regel für bis zu
  50, wenn nur wegen der Lehrlinge oder begünstigten Behinderten die Grenze überschritten wird; bei
  Ausbildungsstätten für Jugendliche und Behinderte nicht (`ausbildungsstaette_keine_toleranz`).

**Annahmen:** Zeiten in Zehntelstunden, Arbeitnehmer in Hundertsteln einer Vollzeitkraft (Teilzeit
anteilig, § 82a Abs 4). Die Rundung auf ganze Stunden (Abs 2 Satz 2) wirkt nach dem Wortlaut auf die
Zeit nach Abs 2; die 0,5 Stunden je Nachtarbeiter (Abs 3) kommen danach dazu, das Ergebnis kann also
eine halbe Stunde enthalten (eine Lesart; ob die Rundung erst die Summe trifft, ist im RIS-Text nicht
ausdrücklich geregelt). Begehungsabstände: Mindestens einmal in n Kalenderjahren heißt, dass zwischen
zwei Begehungen höchstens n Kalenderjahre liegen (ein Kalenderjahr mit einer Begehung zählt für alle
Fenster, die es enthalten). Bei Arbeitsstätten mit 0 Arbeitnehmern gibt es kein Intervall.

## Zweifel

* **Erste Begehung im Büro:** § 77a Abs 3a nennt dafür nur den Arbeitsmediziner. Abs 1 und 2 verlangen aber bei
  jeder regelmäßigen Begehung auch eine Sicherheitsfachkraft. Das Modell liest Abs 3a so, dass er nur regelt, wer
  den medizinischen Teil macht: beim ersten Mal der Arzt, später je nach Erfordernis auch der Fachdienst.
* **Begehung aus einem Anlass:** Sie zählt als regelmäßige Begehung, wenn sie alle Aspekte von Sicherheit und
  Gesundheitsschutz umfasst (§ 77a Abs 3 Satz 2). Das Gesetz sagt es nur für die Anlässe nach § 76 Abs 3 und § 81 Abs 3,
  etwa neue Maschinen. Bei anderen Anlässen ist es `offen`.

## Nicht modelliert

* Fachkenntnisse, Aufgaben und Zeiten der Fachkräfte stehen in `Praeventivfachkraefte`, die Wahl zwischen
  Präventionszentrum und Unternehmermodell in `Betreuungswahl`, die Zentren in `Praeventivzentren`, Strafen in
  `Strafbestimmungen`.
* @nicht-modelliert 10008910/p77a/abs2/satz2: Inhalt der Begehungen.
* @nicht-modelliert 10008910/p77a/abs3/satz1: weitere Begehungen je nach Erfordernis.
* @nicht-modelliert 10008910/p77a/abs3a/satz3: Verweis auf Regeln über den Fachdienst.
* @nicht-modelliert 10008910/p77a/abs8: zusätzliche Begehungen wegen Lehrlingen und begünstigten Behinderten.
* @nicht-modelliert 10008910/p78a/abs2a/satz3: Verweis auf Regeln über den Fachdienst.
* @nicht-modelliert 10008910/p82a/abs4/satz5: Durchschnitt bei saisonal wechselnder Zahl, als Eingabe.
* @nicht-modelliert 10008910/p82a/abs7: Aufteilung auf mehrere Fachkräfte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 77a, 78a, 82a ASchG | `praeventionszeit_monoton`, `anteile_mindestens_75`, `groessere_staette_nie_seltener`, `lehrlinge_bis_53`, `buero_erstbegehung_durch_arzt`

namespace AustrianLawLean.ASchG.Praeventivdienste

open Grundlagen.Wertung (Wertung)

/-! ## Präventionszeit (§ 82a) -/

/-- Die Arbeitnehmer einer Arbeitsstätte für § 82a: Hundertstel einer Vollzeitkraft, damit Teilzeit
    anteilig zählt (§ 82a Abs 4 Satz 4). -/
structure Belegschaft where
  /-- Arbeitnehmer an Büroarbeitsplätzen und vergleichbaren Arbeitsplätzen (Abs 2 Z 1), in Hundertsteln. -/
  bueroH : Nat
  /-- Arbeitnehmer an sonstigen Arbeitsplätzen (Abs 2 Z 2), in Hundertsteln. -/
  sonstigeH : Nat
  /-- Arbeitnehmer, die mindestens 50-mal im Kalenderjahr Nachtarbeit leisten (Abs 3), in Köpfen. -/
  nachtarbeiter : Nat := 0
  deriving DecidableEq, Repr

/-- § 82a Abs 2: Präventionszeit in ganzen Stunden: 1,2 Stunden je Büro-Arbeitnehmer und 1,5 Stunden je
    Arbeitnehmer an sonstigen Arbeitsplätzen, ab 0,5 aufgerundet, darunter abgerundet. Die Summe in
    Tausendstelstunden ist `12 * bueroH + 15 * sonstigeH`; plus 500 und durch 1000 ist das
    kaufmännische Runden auf ganze Stunden.
    * @key 10008910/p82a/abs2/satz1
    * @key 10008910/p82a/abs2/z1
    * @key 10008910/p82a/abs2/z2
    * @key 10008910/p82a/abs2/s1/satz1
    * @key 10008910/p82a/abs4/satz1
    * @key 10008910/p82a/abs4/satz4 -/
def stundenNachAbs2 (b : Belegschaft) : Nat := (12 * b.bueroH + 15 * b.sonstigeH + 500) / 1000

/-- § 82a Abs 2 und 3: Jährliche Präventionszeit in Zehntelstunden: gerundete Zeit nach Abs 2 plus 0,5
    Stunden je Nachtarbeiter.
    * @key 10008910/p82a/abs3 -/
def praeventionszeit (b : Belegschaft) : Nat := 10 * stundenNachAbs2 b + 5 * b.nachtarbeiter

/-- § 82a Abs 5: Die Sicherheitsfachkräfte (`sfk`) mit mindestens 40 vH, die Arbeitsmediziner (`am`)
    mit mindestens 35 vH, zusammen mit den sonstigen Fachleuten (`sonst`) mindestens die ganze
    Präventionszeit `t` (die restlichen 25 vH), alles in Zehntelstunden.
    * @key 10008910/p82a/abs5 -/
def anteileErfuellt (t sfk am sonst : Nat) : Bool :=
  decide (40 * t ≤ 100 * sfk) && decide (35 * t ≤ 100 * am) && decide (t ≤ sfk + am + sonst)

/-- § 82a Abs 2 Satz 3: Eine Neuberechnung im laufenden Kalenderjahr ist erst nötig, wenn sich die
    der Berechnung zugrunde gelegte Arbeitnehmerzahl um mehr als 5 vH ändert (`alt` und `neu` in
    derselben Einheit).
    * @key 10008910/p82a/abs2/s1/satz2 -/
def neuberechnungNoetig (alt neu : Nat) : Bool :=
  decide (5 * alt < 100 * (if alt ≤ neu then neu - alt else alt - neu))

/-- § 82a Abs 6 Satz 2: Jeder Teil der auf das Kalenderjahr aufgeteilten Präventionszeit hat mindestens
    zwei Stunden (20 Zehntelstunden).
    * @key 10008910/p82a/abs6 -/
def aufteilungOk (teile : List Nat) : Bool := teile.all (fun x => decide (20 ≤ x))

/-- Mehr Arbeitnehmer, nie weniger Präventionszeit (Abs 2 und 3, trotz Rundung). -/
theorem praeventionszeit_monoton (b c : Belegschaft) (h1 : b.bueroH ≤ c.bueroH)
    (h2 : b.sonstigeH ≤ c.sonstigeH) (h3 : b.nachtarbeiter ≤ c.nachtarbeiter) :
    praeventionszeit b ≤ praeventionszeit c := by
  simp only [praeventionszeit, stundenNachAbs2]
  have : (12 * b.bueroH + 15 * b.sonstigeH + 500) / 1000
      ≤ (12 * c.bueroH + 15 * c.sonstigeH + 500) / 1000 := by
    apply Nat.div_le_div_right; omega
  omega

/-- Ein Arbeitnehmer an einem sonstigen Arbeitsplatz verlangt nie weniger Präventionszeit als einer an
    einem Büroarbeitsplatz (je `h` Hundertstel gleich viel Arbeitnehmer). -/
theorem sonstige_nie_weniger_als_buero (b n h : Nat) :
    praeventionszeit { bueroH := b + h, sonstigeH := n, nachtarbeiter := 0 }
      ≤ praeventionszeit { bueroH := b, sonstigeH := n + h, nachtarbeiter := 0 } := by
  simp only [praeventionszeit, stundenNachAbs2]
  have : (12 * (b + h) + 15 * n + 500) / 1000 ≤ (12 * b + 15 * (n + h) + 500) / 1000 := by
    apply Nat.div_le_div_right; omega
  omega

/-- Erfüllen die Anteile Abs 5, so bekommen Sicherheitsfachkräfte und Arbeitsmediziner zusammen
    mindestens 75 vH der Präventionszeit. -/
theorem anteile_mindestens_75 (t sfk am sonst : Nat) (h : anteileErfuellt t sfk am sonst = true) :
    75 * t ≤ 100 * (sfk + am) := by
  simp [anteileErfuellt] at h
  omega

/-! ## Betreuungsform und Begehungen (§§ 77a, 78a) -/

/-- Eine Arbeitsstätte für § 77a. -/
structure Staette where
  /-- Regelmäßig beschäftigte Arbeitnehmer (§ 77a Abs 5 Satz 1). -/
  regelmaessig : Nat
  /-- Davon Lehrlinge und begünstigte Behinderte (§ 77a Abs 5 Satz 3). -/
  lehrlingeUndBegBehinderte : Nat := 0
  /-- Die Arbeitsstätte dient vorwiegend der Ausbildung Jugendlicher oder der Beschäftigung
      Behinderter (§ 77a Abs 7). -/
  ausbildungsstaette : Bool := false
  /-- Wechselnde Arbeitnehmerzahl: vorhersehbarer Jahresdurchschnitt und Zahl der Tage im Jahr mit mehr
      als 75 Arbeitnehmern (§ 77a Abs 5 Satz 2). -/
  wechselnd : Option (Nat × Nat) := none
  /-- Nur Büroarbeitsplätze und vergleichbare Arbeitsplätze (§ 77a Abs 2 Z 1a, Abs 3a). -/
  nurBuero : Bool := false
  deriving DecidableEq, Repr

/-- § 77a Abs 5: Gelten die Bestimmungen für Arbeitsstätten mit bis zu 50 Arbeitnehmern? Ja, bei
    regelmäßig höchstens 50; bei wechselnder Zahl mit höchstens 50 im Durchschnitt und an höchstens 30
    Tagen mehr als 75; bei bis zu 53, wenn die Grenze nur wegen der Lehrlinge oder begünstigten
    Behinderten überschritten wird (nicht in Ausbildungsstätten, Abs 7).
    * @key 10008910/p77a/abs5
    * @key 10008910/p77a/abs7 -/
def bisZu50 (s : Staette) : Bool :=
  decide (s.regelmaessig ≤ 50) ||
  (match s.wechselnd with
    | some (d, tage) => decide (d ≤ 50 ∧ tage ≤ 30)
    | none => false) ||
  (!s.ausbildungsstaette && decide (s.regelmaessig ≤ 53) &&
    decide (s.regelmaessig ≤ 50 + s.lehrlingeUndBegBehinderte))

/-- Form der sicherheitstechnischen und arbeitsmedizinischen Betreuung. -/
inductive Betreuung where
  /-- § 77a: Begehungen durch Sicherheitsfachkraft und Arbeitsmediziner. -/
  | begehungen
  /-- § 82a: Beschäftigung im Ausmaß der Präventionszeit. -/
  | praeventionszeit
  deriving DecidableEq, Repr

/-- § 77a Abs 1 und § 82a Abs 1 („Sofern § 77a nicht anderes bestimmt“): Begehungen in Arbeitsstätten
    mit bis zu 50 Arbeitnehmern, sonst Präventionszeit.
    * @key 10008910/p77a/abs1
    * @key 10008910/p82a/abs1 -/
def betreuung (s : Staette) : Betreuung :=
  if bisZu50 s then .begehungen else .praeventionszeit

/-- § 78a Abs 1: Die Präventionszentren der Unfallversicherungsträger sind für Arbeitsstätten mit bis
    zu 50 Arbeitnehmern eingerichtet. Ob der Arbeitgeber sie in Anspruch nehmen darf, steht in `Betreuungswahl`.
    * @key 10008910/p78a/abs1/satz1 -/
def praeventionszentrumZustaendig (s : Staette) : Bool := bisZu50 s

/-- § 77a Abs 2 Z 1, 1a, 2 und Abs 5: Höchstabstand der regelmäßigen Begehungen in Kalenderjahren.
    `none`: keine Arbeitnehmer oder mehr als 50 (dann gilt § 82a).
    * @key 10008910/p77a/abs2/z1
    * @key 10008910/p77a/abs2/z1a
    * @key 10008910/p77a/abs2/z2 -/
def begehungsintervall (s : Staette) : Option Nat :=
  if s.regelmaessig = 0 then none
  else if s.regelmaessig ≤ 10 then (if s.nurBuero then some 3 else some 2)
  else if bisZu50 s then some 1 else none

/-- Ist die nächste Begehung im Kalenderjahr `jetzt` noch rechtzeitig, wenn die letzte im Kalenderjahr
    `letzte` war, bei Höchstabstand `k` Kalenderjahren? -/
def begehungRechtzeitig (k letzte jetzt : Nat) : Bool := decide (jetzt ≤ letzte + k)

/-- § 77a Abs 3 Satz 2: Zählt eine Begehung aus einem bestimmten Anlass als regelmäßige Begehung? Nur, wenn sie alle
    Aspekte von Sicherheit und Gesundheitsschutz umfasst. `anlassImGesetz`: Anlass nach § 76 Abs 3 oder § 81 Abs 3, siehe
    `Praeventivfachkraefte.Anlass`. Zu anderen Anlässen sagt der Satz nichts.
    * @key 10008910/p77a/abs3/satz2 -/
def anlassbegehungZaehlt (anlassImGesetz alleAspekte : Bool) : Wertung :=
  if !alleAspekte then .nein else if anlassImGesetz then .ja else .offen

/-- Wer an der Begehung teilgenommen hat. -/
structure Teilnahme where
  sicherheitsfachkraft : Bool
  arbeitsmediziner : Bool
  /-- Arbeitsmedizinischer Fachdienst (§ 82c). -/
  fachdienst : Bool := false
  deriving DecidableEq, Repr

/-- § 77a Abs 2 und 3a, § 78a Abs 2a: War die regelmäßige Begehung richtig besetzt? Nötig sind Sicherheitsfachkraft und
    Arbeitsmediziner. Nur in Arbeitsstätten mit ausschließlich Büroarbeitsplätzen und nicht beim ersten Mal kann statt des
    Arztes der Fachdienst kommen, wenn das genügt (`fachdienstGenuegt`, „je nach Erfordernis“). Gemeinsam müssen sie nur
    nach Möglichkeit kommen.
    * @key 10008910/p77a/abs2/satz1
    * @key 10008910/p77a/abs3a/satz1
    * @key 10008910/p77a/abs3a/satz2
    * @key 10008910/p78a/abs2a/satz1
    * @key 10008910/p78a/abs2a/satz2 -/
def begehungRichtigBesetzt (s : Staette) (erstmals : Bool) (fachdienstGenuegt : Wertung) (t : Teilnahme) : Wertung :=
  Wertung.und (Wertung.ofBool t.sicherheitsfachkraft)
    (Wertung.oder (Wertung.ofBool t.arbeitsmediziner)
      (Wertung.und (Wertung.ofBool (t.fachdienst && s.nurBuero && bisZu50 s && !erstmals)) fachdienstGenuegt))

/-- § 77a Abs 6 und § 82a Abs 4 Satz 2 und 3: Wie viele Arbeitnehmer zählen für die Arbeitsstätte? Leute auf Baustellen und
    auswärtigen Arbeitsstellen zählen mit, außer auf Baustellen mit eigener Betreuung (`gesondertBetreut`).
    * @key 10008910/p77a/abs6
    * @key 10008910/p82a/abs4/satz2
    * @key 10008910/p82a/abs4/satz3 -/
def zaehlendeArbeitnehmer (inDerStaette auswaerts gesondertBetreut : Nat) : Nat := inDerStaette + (auswaerts - gesondertBetreut)

/-- Warum jemand bei der Begehung fehlt. -/
inductive Fehlgrund where
  | urlaub
  | krankenstand
  /-- Sonstiger wichtiger persönlicher Grund. -/
  | wichtigerPersoenlicherGrund
  | zwingenderBetrieblicherGrund
  /-- Zum Beispiel: Der Termin wurde nicht angekündigt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 77a Abs 4: Muss der Betrieb nach Möglichkeit dafür sorgen, dass diese Person bei der Begehung da ist?
    * @key 10008910/p77a/abs4 -/
def anwesenheitErmoeglichen : Fehlgrund → Bool
  | .anderer => true
  | _ => false

/-- Betreuung nie in beiden Formen: Begehungen nur bis 50, Präventionszeit nur darüber. -/
theorem betreuung_nur_eine_form (s : Staette) :
    (betreuung s = .begehungen ↔ bisZu50 s = true) := by
  simp [betreuung]

/-- Bei regelmäßig höchstens 50 Arbeitnehmern ohne Besonderheiten sind es Begehungen. -/
theorem bis_50_begehungen (n : Nat) (h : n ≤ 50) :
    betreuung { regelmaessig := n } = .begehungen := by
  simp [betreuung, bisZu50, h]

/-- Bis zu 53 Arbeitnehmer genügen, wenn drei Lehrlinge die Grenze überschreiten. -/
theorem lehrlinge_bis_53 (n l : Nat) (h1 : n ≤ 53) (h2 : n ≤ 50 + l) :
    bisZu50 { regelmaessig := n, lehrlingeUndBegBehinderte := l } = true := by
  simp [bisZu50]
  omega

/-- In einer Ausbildungsstätte gilt die Toleranz bis 53 nicht (Abs 7): 51 Arbeitnehmer, davon 5
    Lehrlinge, sind mehr als 50. -/
theorem ausbildungsstaette_keine_toleranz :
    betreuung { regelmaessig := 51, lehrlingeUndBegBehinderte := 5, ausbildungsstaette := true }
      = .praeventionszeit := by
  decide

/-- Je größer die Arbeitsstätte (bis 50), desto kürzer der Höchstabstand der Begehungen, nie länger. -/
theorem groessere_staette_nie_seltener (n m : Nat) (h0 : 1 ≤ n) (h1 : n ≤ m) (h2 : m ≤ 50) :
    ∃ a b, begehungsintervall { regelmaessig := n } = some a ∧
           begehungsintervall { regelmaessig := m } = some b ∧ b ≤ a := by
  simp only [begehungsintervall, bisZu50]
  by_cases hn : n ≤ 10 <;> by_cases hm : m ≤ 10
  · exact ⟨2, 2, by simp [hn]; omega, by simp [hm]; omega, by omega⟩
  · exact ⟨2, 1, by simp [hn]; omega, by simp [hm, h2]; omega, by omega⟩
  · omega
  · exact ⟨1, 1, by simp [hn]; omega, by simp [hm, h2]; omega, by omega⟩

/-- Ein Büro-Kleinbetrieb wird nie öfter begangen als ein anderer Betrieb derselben Größe. -/
theorem buero_nie_oefter_als_sonstige (n : Nat) (h : n ≤ 50) :
    ∀ a b, begehungsintervall { regelmaessig := n, nurBuero := true } = some a →
           begehungsintervall { regelmaessig := n } = some b → b ≤ a := by
  intro a b ha hb
  simp only [begehungsintervall, bisZu50] at ha hb
  by_cases h0 : n = 0
  · simp [h0] at ha
  · by_cases h10 : n ≤ 10
    · simp [h0, h10] at ha hb; omega
    · simp [h0, h10, h] at ha hb; omega

/-! ## Bestellung der Sicherheitsfachkräfte (§ 73) -/

/-- Wege zur Erfüllung der Bestellpflicht nach § 73 Abs 1 Z 1 bis 3. -/
inductive Weg where
  | betriebseigen
  | extern
  | zentrum
  deriving DecidableEq, Repr

/-- § 73 Abs 1: Betriebseigene Sicherheitsfachkräfte (Z 1) immer; externe (Z 2) oder ein
    sicherheitstechnisches Zentrum (Z 3) nur, wenn der Arbeitgeber nicht über entsprechend
    fachkundiges Personal verfügt.
    * @key 10008910/p73/abs1 -/
def wegZulaessig (fachkundigesPersonal : Bool) : Weg → Bool
  | .betriebseigen => true
  | .extern => !fachkundigesPersonal
  | .zentrum => !fachkundigesPersonal

/-- **Begehung im Büro:** Beim ersten Mal kommen Sicherheitsfachkraft und Arbeitsmediziner. Später kann statt des Arztes der
    arbeitsmedizinische Fachdienst kommen, wenn das genügt. In einer Werkstatt geht das nicht. -/
theorem buero_erstbegehung_durch_arzt :
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } true .ja ⟨true, false, true⟩ = .nein ∧
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } true .ja ⟨true, true, false⟩ = .ja ∧
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } true .ja ⟨false, true, false⟩ = .nein ∧
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } false .ja ⟨true, false, true⟩ = .ja ∧
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } false .offen ⟨true, false, true⟩ = .offen ∧
    begehungRichtigBesetzt { regelmaessig := 5, nurBuero := true } false .ja ⟨true, false, false⟩ = .nein ∧
    begehungRichtigBesetzt { regelmaessig := 5 } false .ja ⟨true, false, true⟩ = .nein ∧
    begehungRichtigBesetzt { regelmaessig := 60, nurBuero := true } false .ja ⟨true, false, true⟩ = .nein := by
  decide

/-- **Dabei sein:** Der Betrieb muss nach Möglichkeit dafür sorgen, dass alle da sind, außer bei Urlaub, Krankenstand und
    anderen wichtigen Gründen. -/
theorem bei_der_begehung_dabei :
    anwesenheitErmoeglichen .anderer = true ∧
    [Fehlgrund.urlaub, .krankenstand, .wichtigerPersoenlicherGrund, .zwingenderBetrieblicherGrund].any anwesenheitErmoeglichen = false := by
  decide

/-- **Baustellen zählen mit:** 40 Leute im Betrieb und 15 auf Baustellen sind 55, es gelten also nicht mehr die Regeln bis 50.
    Werden 10 davon auf einer Baustelle gesondert betreut, sind es 45. -/
theorem baustelle_zaehlt_mit :
    zaehlendeArbeitnehmer 40 15 0 = 55 ∧ betreuung { regelmaessig := zaehlendeArbeitnehmer 40 15 0 } = .praeventionszeit ∧
    zaehlendeArbeitnehmer 40 15 10 = 45 ∧ betreuung { regelmaessig := zaehlendeArbeitnehmer 40 15 10 } = .begehungen := by
  decide

/-- Beispiele: jeder Ausgang jeder Entscheidung. -/
example :
    praeventionszeit { bueroH := 5000, sonstigeH := 1000, nachtarbeiter := 2 } = 760 ∧
    praeventionszeit { bueroH := 100, sonstigeH := 0 } = 10 ∧
    praeventionszeit { bueroH := 150, sonstigeH := 0 } = 20 ∧
    praeventionszeit { bueroH := 0, sonstigeH := 100 } = 20 ∧
    praeventionszeit { bueroH := 2, sonstigeH := 165 } = 20 ∧
    anteileErfuellt 760 304 266 190 = true ∧ anteileErfuellt 760 303 266 191 = false ∧
    anteileErfuellt 760 304 265 191 = false ∧ anteileErfuellt 760 304 266 189 = false ∧
    neuberechnungNoetig 100 105 = false ∧ neuberechnungNoetig 100 106 = true ∧
    neuberechnungNoetig 100 94 = true ∧ neuberechnungNoetig 100 95 = false ∧ neuberechnungNoetig 1990 2090 = true ∧
    aufteilungOk [20, 30] = true ∧ aufteilungOk [20, 19] = false ∧
    betreuung { regelmaessig := 50 } = .begehungen ∧
    betreuung { regelmaessig := 51 } = .praeventionszeit ∧
    betreuung { regelmaessig := 60, wechselnd := some (45, 30) } = .begehungen ∧
    betreuung { regelmaessig := 60, wechselnd := some (45, 31) } = .praeventionszeit ∧
    betreuung { regelmaessig := 60, wechselnd := some (50, 30) } = .begehungen ∧
    betreuung { regelmaessig := 60, wechselnd := some (51, 30) } = .praeventionszeit ∧
    betreuung { regelmaessig := 54, lehrlingeUndBegBehinderte := 4 } = .praeventionszeit ∧
    betreuung { regelmaessig := 53, lehrlingeUndBegBehinderte := 3 } = .begehungen ∧
    betreuung { regelmaessig := 53, lehrlingeUndBegBehinderte := 2 } = .praeventionszeit ∧
    begehungsintervall { regelmaessig := 0 } = none ∧
    begehungsintervall { regelmaessig := 8 } = some 2 ∧
    begehungsintervall { regelmaessig := 8, nurBuero := true } = some 3 ∧
    begehungsintervall { regelmaessig := 11 } = some 1 ∧
    begehungsintervall { regelmaessig := 51 } = none ∧
    begehungRechtzeitig 1 2025 2026 = true ∧ begehungRechtzeitig 1 2024 2026 = false ∧
    anlassbegehungZaehlt true true = .ja ∧ anlassbegehungZaehlt true false = .nein ∧
    anlassbegehungZaehlt false true = .offen ∧ anlassbegehungZaehlt false false = .nein ∧
    praeventionszentrumZustaendig { regelmaessig := 20 } = true ∧
    praeventionszentrumZustaendig { regelmaessig := 80 } = false ∧
    wegZulaessig true .extern = false ∧ wegZulaessig false .zentrum = true ∧
    wegZulaessig true .betriebseigen = true := by
  decide

end AustrianLawLean.ASchG.Praeventivdienste
