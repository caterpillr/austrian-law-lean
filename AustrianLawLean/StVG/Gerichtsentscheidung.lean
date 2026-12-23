import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.Grundlagen.Fristende

/-!
# Beschlüsse des Vollzugsgerichts, Säumnisbeschwerde und Aufsichtsbeschwerde (§§ 121b, 121c, 122 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 121b (`NOR40281232`), seit 1. November 2026, davor `NOR40203108`, § 121c (`NOR40156040`), § 122 (`NOR12028284`).

Die §§ 121b und 121c gelten in der gelesenen Fassung seit 1. Jänner 2014 (§ 181 Abs 26); davor gibt das Modul keine Antwort. § 121b Abs 4 nannte in der Fassung vom 1. Jänner 2017 (`NOR40156039`) das Bundesministerium für Justiz, später bis 31. Oktober 2026 (`NOR40203108`) das Bundesministerium für Verfassung, Reformen, Deregulierung und Justiz; die Regel ist gleich. Für § 122 wurde kein älterer Wortlaut gelesen.

Zitate:
* **§ 121b StVG:**
  * § 121b Abs 1 Satz 1: „Entscheidungen des Gerichts nach den §§ 16 Abs. 3 und 16a ergehen mit Beschluss.“
  * § 121b Abs 1 Satz 2: „Ein Beschluss hat Spruch, Begründung und Rechtsmittelbelehrung zu enthalten.“
  * § 121b Abs 2 Satz 1: „Hat die Behörde notwendige Ermittlungen des Sachverhalts unterlassen, so kann das Gericht die angefochtene Entscheidung mit Beschluss aufheben und die Angelegenheit zur Erlassung einer neuen Entscheidung an die Behörde zurückverweisen.“
  * § 121b Abs 2 Satz 2: „Die Behörde ist hiebei an die rechtliche Beurteilung gebunden, von der das Gericht bei seinem Beschluss ausgegangen ist.“
  * § 121b Abs 3 Satz 1: „Außer dem in Abs. 2 erwähnten Fall hat das Gericht, sofern die Beschwerde nicht als unzulässig oder verspätet zurückzuweisen ist, immer in der Sache selbst zu entscheiden.“
  * § 121b Abs 3 Satz 2: „Mit Ausnahme von Beschwerden wegen eines Ordnungsstraferkenntnisses ist das Gericht berechtigt, die angefochtene Entscheidung nach jeder Richtung abzuändern.“
  * § 121b Abs 4 Satz 1: „Eine schriftliche Ausfertigung des Beschlusses ist der beschwerdeführenden Person und ihrer Vertretung sowie der betroffenen Justizanstalt zuzustellen.“
  * § 121b Abs 4 Satz 2: „Ein Beschluss nach § 16 Abs. 3 ist überdies auch dem Bundesministerium für Justiz zuzustellen.“
* **§ 121c StVG:**
  * § 121c Abs 1: „Wegen Verletzung der Entscheidungspflicht nach den §§ 16 Abs. 3 Z 3 und 16a Abs. 1 Z 3 kann Beschwerde an das Gericht erheben, wer im vollzugsbehördlichen Verfahren zur Geltendmachung der Entscheidungspflicht berechtigt zu sein behauptet.“
  * § 121c Abs 2 Satz 1: „Die Beschwerde kann erst erhoben werden, wenn die Vollzugsbehörde die Sache nicht innerhalb von sechs Monaten, wenn gesetzlich eine kürzere oder längere Entscheidungsfrist vorgesehen ist, innerhalb dieser entschieden hat.“
  * § 121c Abs 2 Satz 2: „Die Frist beginnt mit dem Zeitpunkt, in dem der Antrag auf Sachentscheidung bei der Stelle eingelangt ist, bei der er einzubringen war.“
  * § 121c Abs 2 Satz 3: „Die Beschwerde ist abzuweisen, wenn die Verzögerung nicht auf ein überwiegendes Verschulden der Vollzugsbehörde zurückzuführen ist.“
  * § 121c Abs 3 Satz 1: „Die Vollzugsbehörde kann innerhalb einer Frist von drei Monaten den Bescheid erlassen.“
  * § 121c Abs 3 Satz 2: „Wird der Bescheid erlassen oder wurde er vor Einleitung des Verfahrens erlassen, so ist das Verfahren einzustellen.“
  * § 121c Abs 4: „Holt die Vollzugsbehörde den Bescheid nicht nach, hat sie dem Gericht die Beschwerde unter Anschluss der Akten des vollzugsbehördlichen Verfahrens vorzulegen.“
* **§ 122 StVG:**
  * § 122 Satz 1: „Die Strafgefangenen haben das Recht, durch Ansuchen und Beschwerden das Aufsichtsrecht der Vollzugsbehörden anzurufen.“
  * § 122 Satz 2: „Auf solche Ansuchen oder Beschwerden braucht den Strafgefangenen jedoch kein Bescheid erteilt zu werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS), Rechtssätze: Justiz je Bestimmung 0 Treffer; VwGH zu § 121b und § 121c je 0; VfGH je 1 Treffer (derselbe). Am 24. Dezember 2026 Entscheidungstexte (Justiz): ‚§ 121b StVG‘ 10, ‚§ 121c StVG‘ 16 Treffer, überwiegend OLG Wien; VwGH und VfGH nicht durchsucht. Gelesen:
* **OLG Wien 32Bs243/26h (17. September 2026):** Aufhebung und Zurückverweisung eines Beschlusses nach § 121b Abs 2; nach der dort genannten ständigen Rechtsprechung des OLG Wien ist § 33 VwGG (Wegfall des Rechtsschutzbedürfnisses) nicht analog anzuwenden, und auch die Feststellung der Rechtswidrigkeit kann Entscheidungsinhalt sein (hier nicht gerechnet).
* **§§ 121b, 121c, VfGH G133/2024 (ECLI:AT:VFGH:2025:G133.2024):** Der VfGH hob mit Erkenntnis vom 25. Juni 2025 eine Regelung zu § 17 Abs 2 Z 1 StVG auf (siehe `StVG.Vollzugsgericht`). Die §§ 121b und 121c sind in den Normen des Rechtssatzes genannt; sein Text wurde hier nicht darauf ausgewertet.
* **Vergleich mit dem VwGVG (nicht Rechtsprechung):** § 121c Abs 2 und 3 entspricht in den Grundzügen §§ 8 und 16 VwGVG (sechs Monate oder besondere Frist, überwiegendes Verschulden, Nachholung binnen drei Monaten, Einstellung). Rechtsprechung dazu wurde nicht ausgewertet; sie gilt für das StVG nicht unmittelbar.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Fristberechnung (§ 121c):** § 17 Abs 2 Z 3 StVG ordnet im Beschwerdeverfahren wegen Säumnis die Bestimmungen an, die die säumige Behörde anzuwenden gehabt hätte; außerhalb der §§ 116 und 121 handelt die Vollzugsbehörde ohne förmliches Verfahren (§ 22 Abs 3 StVG). Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt (wie nach § 33 Abs 2 AVG), ist damit nicht sicher: Das Modell gibt zwischen rechnerischem und verschobenem Ende ‚offen‘ aus.
* **Beginn der Nachholfrist (§ 121c Abs 3):** Der Text nennt keinen Beginn. Lesart: Sie beginnt mit dem Einlangen der Säumnisbeschwerde bei der Vollzugsbehörde, die die Beschwerde bei Nichtnachholung dem Gericht vorzulegen hat (Abs 4). Der Beginn ist Eingabe.
* **Verschlechterung (§ 121b Abs 3 Satz 2):** Beim Ordnungsstraferkenntnis nimmt der Satz nur die Befugnis zur Abänderung nach jeder Richtung aus. Dass dann keine höhere Strafe verhängt werden darf, folgt aus § 42 VwGVG, den § 17 Abs 2 Z 2 StVG sinngemäß anordnet (siehe `StVG.Vollzugsgericht`).

## Befunde

* **Zurückverweisen oder selbst entscheiden (`stvgBeschlussSachentscheidung`):** Aufheben und zurückverweisen darf das Gericht nur, wenn die Behörde notwendige Ermittlungen unterlassen hat.
* **Säumnis (`stvgSaeumnisFristGrenzen`):** Die Beschwerde ist erst nach Ablauf der sechs Monate möglich; am rechnerischen Ende noch nicht.

**Annahmen:** Alle Tatfragen sind Eingaben. Die Fristen rechnen mit `Grundlagen.Datum.plusMonate`. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

Die Vorschriften, die die säumige Behörde anzuwenden gehabt hätte; das Verfahren vor dem Gericht nach den §§ 16 bis 18 (`StVG.Vollzugsgericht`, `StVG.VollzugsgerichtSenat`); die Beschwerden nach den §§ 120 bis 121a (`StVG.Beschwerde`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121b, 121c, 122 StVG (Beschluss, Zurückverweisung, Säumnisbeschwerde, Aufsichtsbeschwerde) | `stvgBeschlussSachentscheidung`, `stvgSaeumnisFristGrenzen`, `stvgAufsichtsbeschwerde`

namespace AustrianLawLean.StVG.Gerichtsentscheidung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung

/-- Die §§ 121b und 121c gelten in der gelesenen Fassung seit 1. Jänner 2014 (§ 181 Abs 26). -/
def standP121b : Datum := ⟨2014, 1, 1⟩

/-- Ein Ergebnis nur ab dem 1. Jänner 2014. -/
def ab2014 (tag : Datum) (f : Folge) : Option Folge := (fassungAb standP121b standP121b tag).map fun _ => f

/-! ## § 121b: Beschlüsse -/

/-- § 121b Abs 1 Satz 1: Entscheidungen nach den §§ 16 Abs 3 und 16a ergehen mit Beschluss.
@key p121b/abs1/satz1 -/
def ergehtMitBeschluss (tag : Datum) (entscheidungNachP16Abs3OderP16a : Bool) : Option Folge :=
  ab2014 tag (Folge.angeordnet (Wertung.ofBool entscheidungNachP16Abs3OderP16a))

/-- Die Bestandteile eines Beschlusses nach § 121b Abs 1 Satz 2. -/
inductive Bestandteil where
  | spruch
  | begruendung
  | rechtsmittelbelehrung
  deriving DecidableEq, Repr

/-- § 121b Abs 1 Satz 2: Welche vorgeschriebenen Bestandteile fehlen einem Beschluss?
@key p121b/abs1/satz2 -/
def fehlendeBestandteile (spruch begruendung rechtsmittelbelehrung : Bool) : List Bestandteil :=
  (if spruch then [] else [.spruch]) ++ (if begruendung then [] else [.begruendung])
    ++ (if rechtsmittelbelehrung then [] else [.rechtsmittelbelehrung])

/-- § 121b Abs 2 Satz 1: Das Gericht kann die Entscheidung aufheben und zurückverweisen, wenn die Behörde notwendige Ermittlungen unterlassen hat
    (‚besteht‘ heißt hier: diese Befugnis besteht).
@key p121b/abs2/satz1 -/
def zurueckverweisungErlaubt (tag : Datum) (notwendigeErmittlungenUnterlassen : Wertung) : Option Folge :=
  ab2014 tag (Folge.wenn notwendigeErmittlungenUnterlassen)

/-- § 121b Abs 2 Satz 2: Die Behörde ist an die rechtliche Beurteilung gebunden, von der das Gericht ausgegangen ist, wenn zurückverwiesen wurde.
@key p121b/abs2/satz2 -/
def behoerdeGebunden (tag : Datum) (zurueckverwiesen : Bool) : Option Folge :=
  ab2014 tag (if zurueckverwiesen then .besteht else .nichtGeregelt)

/-- § 121b Abs 3 Satz 1: Außer im Fall des Abs 2 hat das Gericht, sofern die Beschwerde nicht als unzulässig oder verspätet zurückzuweisen ist, immer in der Sache zu
    entscheiden. Liegt der Fall des Abs 2 vor, ordnet Satz 1 die Pflicht nicht an (‚nicht geregelt‘: das Gericht kann nach Abs 2 vorgehen).
@key p121b/abs3/satz1 -/
def inDerSacheEntscheiden (tag : Datum) (ermittlungenUnterlassen zurueckzuweisen : Wertung) : Option Folge :=
  ab2014 tag (match zurueckzuweisen, ermittlungenUnterlassen with
    | .ja, _ => .nichtGeregelt
    | .nein, .nein => .besteht
    | .nein, .ja => .nichtGeregelt
    | _, _ => .offen)

/-- § 121b Abs 3 Satz 2: Außer beim Ordnungsstraferkenntnis darf das Gericht die Entscheidung nach jeder Richtung abändern (‚besteht‘: Befugnis).
@key p121b/abs3/satz2 -/
def abaenderungNachJederRichtung (tag : Datum) (ordnungsstraferkenntnis : Bool) : Option Folge :=
  ab2014 tag (if ordnungsstraferkenntnis then .nichtGeregelt else .besteht)

/-- Empfänger der schriftlichen Ausfertigung nach § 121b Abs 4. -/
inductive Empfaenger where
  | beschwerdefuehrer
  | vertretung
  | justizanstalt
  | justizministerium
  deriving DecidableEq, Repr

/-- § 121b Abs 4: An wen ist die schriftliche Ausfertigung zuzustellen? Bei einem Beschluss nach § 16 Abs 3 zusätzlich an das Bundesministerium für Justiz.
@key p121b/abs4/satz1
@key p121b/abs4/satz2 -/
def zustellempfaenger (tag : Datum) (beschlussNachP16Abs3 : Bool) : Option (List Empfaenger) :=
  (fassungAb standP121b standP121b tag).map fun _ =>
    [Empfaenger.beschwerdefuehrer, .vertretung, .justizanstalt] ++ (if beschlussNachP16Abs3 then [.justizministerium] else [])

/-! ## § 121c: Säumnisbeschwerde -/

/-- § 121c Abs 1: Beschwerde wegen Verletzung der Entscheidungspflicht kann erheben, wer im vollzugsbehördlichen Verfahren zur Geltendmachung berechtigt zu sein behauptet.
@key p121c/abs1 -/
def saeumnisbeschwerdeBefugnis (tag : Datum) (behauptetBerechtigtZuSein : Bool) : Option Folge :=
  ab2014 tag (Folge.angeordnet (Wertung.ofBool behauptetBerechtigtZuSein))

/-- § 121c Abs 2 Satz 1: Das rechnerische Ende der Entscheidungsfrist: sechs Monate ab dem Einlangen, oder das Ende einer gesetzlich kürzeren oder längeren Frist. -/
def entscheidungsfristEnde (einlangen : Datum) (besonderesEnde : Option Datum) : Datum :=
  besonderesEnde.getD (einlangen.plusMonate 6)

/-- § 121c Abs 2: Darf die Beschwerde erhoben werden? Erst nach Ablauf der Frist, die mit dem Einlangen beginnt, ohne dass die Behörde entschieden hat. Bis zum rechnerischen
    Ende: ausgeschlossen; nach dem auf den nächsten Werktag verschobenen Ende: zulässig; dazwischen offen (ob verschoben wird, ist nicht sicher).
@key p121c/abs2/satz1
@key p121c/abs2/satz2 -/
def saeumnisbeschwerdeZeitlichMoeglich (tag : Datum) (k : Fristkalender) (einlangen : Datum) (besonderesEnde : Option Datum)
    (behoerdeHatEntschieden : Bool) (erhebung : Datum) : Option Folge :=
  if !tageRechenbar [einlangen, entscheidungsfristEnde einlangen besonderesEnde, erhebung] then none
  else
    let ende := Datum.toTag (entscheidungsfristEnde einlangen besonderesEnde)
    ab2014 tag (if behoerdeHatEntschieden then .ausgeschlossen
      else if Datum.toTag erhebung ≤ ende then .ausgeschlossen
      else if Datum.toTag erhebung ≤ Regel.avg33.verschiebe k true ende then .offen
      else .besteht)

/-- § 121c Abs 2 Satz 3: Die Beschwerde ist abzuweisen, wenn die Verzögerung nicht auf ein überwiegendes Verschulden der Vollzugsbehörde zurückgeht.
@key p121c/abs2/satz3 -/
def saeumnisbeschwerdeAbzuweisen (tag : Datum) (ueberwiegendesVerschuldenDerBehoerde : Wertung) : Option Folge :=
  ab2014 tag (Folge.angeordnet (Wertung.nicht ueberwiegendesVerschuldenDerBehoerde))

/-- § 121c Abs 3 Satz 1: Die Behörde kann den Bescheid innerhalb von drei Monaten erlassen. Der Beginn ist Eingabe (Lesart: Einlangen der Beschwerde). Rechtzeitig bis zum
    rechnerischen Ende, nach dem verschobenen Ende verspätet, dazwischen offen.
@key p121c/abs3/satz1 -/
def nachholungFristgerecht (tag : Datum) (k : Fristkalender) (beginn bescheid : Datum) : Option Wertung :=
  if !tageRechenbar [beginn, bescheid] then none
  else
    let ende := Datum.toTag (beginn.plusMonate 3)
    (fassungAb standP121b standP121b tag).map fun _ =>
      if Datum.toTag bescheid ≤ ende then .ja
      else if Datum.toTag bescheid ≤ Regel.avg33.verschiebe k true ende then .offen
      else .nein

/-- § 121c Abs 3 Satz 2: Wird der Bescheid erlassen oder wurde er vor Einleitung des Verfahrens erlassen, ist das Verfahren einzustellen.
@key p121c/abs3/satz2 -/
def verfahrenEinstellen (tag : Datum) (bescheidErlassen vorEinleitungErlassen : Bool) : Option Folge :=
  ab2014 tag (Folge.angeordnet (Wertung.ofBool (bescheidErlassen || vorEinleitungErlassen)))

/-- § 121c Abs 4: Holt die Vollzugsbehörde den Bescheid nicht nach, hat sie die Beschwerde samt Akten dem Gericht vorzulegen.
@key p121c/abs4 -/
def beschwerdeVorlegen (tag : Datum) (bescheidNachgeholt : Bool) : Option Folge :=
  ab2014 tag (Folge.angeordnet (Wertung.ofBool (!bescheidNachgeholt)))

/-! ## § 122: Aufsichtsrecht -/

/-- § 122 Satz 1: Strafgefangene dürfen durch Ansuchen und Beschwerden das Aufsichtsrecht der Vollzugsbehörden anrufen.
@key p122/t1/satz1 -/
def aufsichtsrechtAnrufen (strafgefangener : Bool) : Folge := Folge.angeordnet (Wertung.ofBool strafgefangener)

/-- § 122 Satz 2: Auf solche Eingaben braucht kein Bescheid erteilt zu werden (die Pflicht zum Bescheid ist ausgeschlossen); für andere Eingaben sagt der Satz nichts.
@key p122/t1/satz2 -/
def bescheidPflicht (aufsichtsbeschwerde : Bool) : Folge := if aufsichtsbeschwerde then .ausgeschlossen else .nichtGeregelt

/-! ## Grenzfälle -/

/-- Beschluss: Form, Zustellung, Stichtag 2014. -/
theorem stvgBeschlussFormUndZustellung :
    ergehtMitBeschluss ⟨2014, 1, 1⟩ true = some .besteht ∧ ergehtMitBeschluss ⟨2013, 12, 31⟩ true = none
      ∧ ergehtMitBeschluss ⟨2026, 12, 23⟩ false = some .nichtGeregelt
      ∧ fehlendeBestandteile true true true = [] ∧ fehlendeBestandteile false true true = [.spruch]
      ∧ fehlendeBestandteile true false true = [.begruendung] ∧ fehlendeBestandteile true true false = [.rechtsmittelbelehrung]
      ∧ zustellempfaenger ⟨2026, 12, 23⟩ false = some [.beschwerdefuehrer, .vertretung, .justizanstalt]
      ∧ zustellempfaenger ⟨2026, 12, 23⟩ true = some [.beschwerdefuehrer, .vertretung, .justizanstalt, .justizministerium]
      ∧ zustellempfaenger ⟨2013, 12, 31⟩ true = none := by decide

/-- Aufheben nur bei unterlassenen Ermittlungen; sonst Sachentscheidung; Abänderung beim Ordnungsstraferkenntnis nicht nach jeder Richtung. -/
theorem stvgBeschlussSachentscheidung :
    zurueckverweisungErlaubt ⟨2026, 12, 23⟩ .ja = some .besteht ∧ zurueckverweisungErlaubt ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ zurueckverweisungErlaubt ⟨2026, 12, 23⟩ .offen = some .offen
      ∧ behoerdeGebunden ⟨2026, 12, 23⟩ true = some .besteht ∧ behoerdeGebunden ⟨2026, 12, 23⟩ false = some .nichtGeregelt
      ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .nein .nein = some .besteht ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .nein .ja = some .nichtGeregelt
      ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .ja .nein = some .nichtGeregelt ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .offen .nein = some .offen
      ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .nein .offen = some .offen ∧ inDerSacheEntscheiden ⟨2026, 12, 23⟩ .ja .ja = some .nichtGeregelt
      ∧ abaenderungNachJederRichtung ⟨2026, 12, 23⟩ false = some .besteht ∧ abaenderungNachJederRichtung ⟨2026, 12, 23⟩ true = some .nichtGeregelt := by
  decide

/-- Säumnisbeschwerde: Befugnis; Einlangen 20. Mai 2026, sechs Monate enden am 20. November 2026 (Freitag). -/
theorem stvgSaeumnisFristGrenzen :
    saeumnisbeschwerdeBefugnis ⟨2026, 12, 23⟩ true = some .besteht ∧ saeumnisbeschwerdeBefugnis ⟨2026, 12, 23⟩ false = some .nichtGeregelt
      ∧ entscheidungsfristEnde ⟨2026, 5, 20⟩ none = ⟨2026, 11, 20⟩ ∧ entscheidungsfristEnde ⟨2026, 5, 20⟩ (some ⟨2026, 7, 1⟩) = ⟨2026, 7, 1⟩
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 20⟩ none false ⟨2026, 11, 20⟩ = some .ausgeschlossen
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 20⟩ none false ⟨2026, 11, 21⟩ = some .besteht
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 20⟩ none true ⟨2026, 11, 21⟩ = some .ausgeschlossen := by decide

/-- Endet die Frist am Samstag (21. November 2026), sind Samstag bis Montag offen. -/
theorem stvgSaeumnisFristWochenende :
    saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 21⟩ none false ⟨2026, 11, 21⟩ = some .ausgeschlossen
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 21⟩ none false ⟨2026, 11, 22⟩ = some .offen
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 21⟩ none false ⟨2026, 11, 23⟩ = some .offen
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 5, 21⟩ none false ⟨2026, 11, 24⟩ = some .besteht := by decide

/-- Verschulden, Nachholung (Beginn 20. August 2026: Ende 20. November; Beginn 21. August: Samstag 21. November), Einstellung und Vorlage. -/
theorem stvgSaeumnisNachholung :
    saeumnisbeschwerdeAbzuweisen ⟨2026, 12, 23⟩ .nein = some .besteht ∧ saeumnisbeschwerdeAbzuweisen ⟨2026, 12, 23⟩ .ja = some .nichtGeregelt
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 8, 20⟩ ⟨2026, 11, 20⟩ = some .ja
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 8, 20⟩ ⟨2026, 11, 21⟩ = some .nein
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 8, 21⟩ ⟨2026, 11, 23⟩ = some .offen
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 8, 21⟩ ⟨2026, 11, 24⟩ = some .nein
      ∧ verfahrenEinstellen ⟨2026, 12, 23⟩ true false = some .besteht ∧ verfahrenEinstellen ⟨2026, 12, 23⟩ false true = some .besteht
      ∧ verfahrenEinstellen ⟨2026, 12, 23⟩ false false = some .nichtGeregelt
      ∧ beschwerdeVorlegen ⟨2026, 12, 23⟩ false = some .besteht ∧ beschwerdeVorlegen ⟨2026, 12, 23⟩ true = some .nichtGeregelt := by decide

/-- § 122: Anrufung ja, Bescheidpflicht nein. -/
theorem stvgAufsichtsbeschwerde :
    aufsichtsrechtAnrufen true = .besteht ∧ aufsichtsrechtAnrufen false = .nichtGeregelt
      ∧ bescheidPflicht true = .ausgeschlossen ∧ bescheidPflicht false = .nichtGeregelt := by decide

/-- Fristende am Karfreitag (3. April 2026); vor 2014 keine Antwort. -/
theorem stvgSaeumnisKarfreitag :
    saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2025, 10, 3⟩ none false ⟨2026, 4, 7⟩ = some .offen
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 1, 3⟩ ⟨2026, 4, 7⟩ = some .offen
      ∧ nachholungFristgerecht ⟨2013, 12, 31⟩ kalender2026 ⟨2026, 1, 3⟩ ⟨2026, 4, 7⟩ = none := by decide

/-- Daten vor dem 1. Jänner 2000: keine Antwort. -/
theorem stvgSaeumnisVorZweitausend :
    saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨1999, 12, 31⟩ none false ⟨2026, 1, 5⟩ = none
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 1, 1⟩ (some ⟨1999, 12, 31⟩) false ⟨2026, 1, 5⟩ = none
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 1, 1⟩ none false ⟨1999, 12, 31⟩ = none
      ∧ saeumnisbeschwerdeZeitlichMoeglich ⟨2026, 12, 23⟩ kalender2026 ⟨2000, 1, 1⟩ none false ⟨2000, 1, 2⟩ = some .ausgeschlossen
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨1999, 12, 31⟩ ⟨2026, 1, 5⟩ = none
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2026, 1, 5⟩ ⟨1999, 12, 31⟩ = none
      ∧ nachholungFristgerecht ⟨2026, 12, 23⟩ kalender2026 ⟨2000, 1, 1⟩ ⟨2000, 1, 5⟩ = some .ja := by decide

end AustrianLawLean.StVG.Gerichtsentscheidung
