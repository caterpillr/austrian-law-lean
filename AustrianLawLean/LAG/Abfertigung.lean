import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AngG.AbfertigungAlt

/-!
# Landarbeitsgesetz 2021: Abfertigung alt (§ 111) und Verfügung über die Abfertigung neu (§ 95 in zwei Fassungen)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0.
* § 111 (`NOR40232730`): in der Fassung vom 1. Jänner 2027 gleich.
* § 96 (`NOR40232715`, Übertritt): in der Fassung vom 1. Jänner 2027 gleich.
* **§ 95 (zwei Fassungen):** bis 31. Dezember 2027 `NOR40232714`, ab 1. Jänner 2028 `NOR40280860` (BGBl. I Nr. 88/2026, Inkrafttreten nach § 430 Abs 23 LAG, ohne eigene Übergangsbestimmung). Die Fassung ab 2028 ergänzt Abs 1 Z 4 lit a um die
  Einmalprämie in eine Lebensversicherung, **verlangt für die Pensionszusatzversicherung zusätzlich, dass sie „im Verfügungszeitpunkt bereits“ abgeschlossen ist** (Voraussetzung, nicht modelliert), und fügt Abs 5 an
  (kostenfreie Übertragung in ein Standardprodukt einer Pensionskasse). Das Modell führt beide Fassungen (`Fassung`); welcher Zeitpunkt (Beendigung oder Verfügung) für die Fassung maßgeblich ist, sagt § 430 Abs 23 nicht, `fassungAm` nimmt den `stichtag` als gegeben. **Issue #179, teilweise:** Auch die gleichzeitige Novelle des BMSVG (§ 73 Abs 43 BMSVG, BGBl. I Nr. 88/2026) enthält für § 17 BMSVG keine Übergangsbestimmung, und die Materialien (ErläutRV 592 BlgNR XXVIII. GP) sagen zur Frage nichts; entschieden ist sie nicht (siehe „Befunde“, Fassungen von § 95).
* § 111a (Abfertigung bei Teilpension, seit 1. Jänner 2026) ist nicht modelliert (siehe „Nicht modelliert“).

Das LAG ist kein Grundsatzgesetz (Begründung im Dateikopf von `LAG.Arbeitszeit`). § 111 Abs 1 verweist allerdings für den Anwendungsbereich auf die „Ausführungsbestimmung zu § 31 des Landarbeitsgesetzes 1984“, also auf das
frühere Landesrecht (Annahme 1); dieses selbst ist nicht modelliert.

Zitate:
* **§ 111 Abs 1 LAG:** „Die Abs. 2 bis 9 sind auf Arbeitsverhältnisse anzuwenden, auf die bis zum Ablauf des 31. Dezember 2019 die jeweilige Ausführungsbestimmung zu § 31 des
  Landarbeitsgesetzes 1984 anwendbar war, solange kein Übertritt nach § 96 erfolgt ist.“
* **§ 111 Abs 3 LAG:** „War die Arbeitnehmerin bzw. der Arbeitnehmer durch eine bestimmte Zeit ununterbrochen bei derselben Arbeitgeberin bzw. demselben Arbeitgeber oder in demselben Betrieb
  beschäftigt, so gebührt ihr bzw. ihm bei Auflösung des Arbeitsverhältnisses eine Abfertigung. Das Mindestausmaß der Abfertigung beträgt nach drei vollen Arbeitsjahren 12% des Jahresentgelts
  und erhöht sich für jedes weitere volle Arbeitsjahr um 4% bis zum vollen 25. Arbeitsjahr. Vom vollen 40. Arbeitsjahr an erhöht sich die Abfertigung für jedes weitere volle Arbeitsjahr um 3%.“
* **§ 111 Abs 5 LAG:** „Der Anspruch auf Abfertigung besteht nicht, wenn Arbeitnehmerinnen und Arbeitnehmer ohne wichtigen Grund vorzeitig austreten, wenn sie ein Verschulden an der
  vorzeitigen Entlassung trifft oder wenn sie selbst kündigen.“
* **§ 111 Abs 6 LAG:** „Die Abfertigung wird, soweit sie den Betrag von 30% des Jahresentgelts nicht übersteigt, mit der Auflösung des Arbeitsverhältnisses fällig. Der darüber hinausgehende
  Restbetrag kann, beginnend mit dem drittfolgenden Monat, in fünf gleichen Teilbeträgen am Ersten jedes Monats gezahlt werden.“
* **§ 111 Abs 7 LAG (Eingang):** „Der Anspruch auf Abfertigung bleibt erhalten, wenn“
* **§ 111 Abs 10 LAG:** „Wird das Arbeitsverhältnis durch den Tod der Arbeitnehmerin bzw. des Arbeitnehmers aufgelöst, so gebührt dessen gesetzlichen Erben, zu deren Erhaltung die
  Arbeitnehmerin bzw. der Arbeitnehmer im Zeitpunkt des Todes gesetzlich verpflichtet war, eine Abfertigung nach Maßgabe der Abs. 3 und 4.“
* **§ 95 Abs 2 Satz 1 LAG (beide Fassungen):** „Gibt die bzw. der Anwartschaftsberechtigte die Erklärung über die Verwendung des Abfertigungsbetrages nicht binnen sechs Monaten nach Beendigung
  des Arbeitsverhältnisses oder nach den sich aus § 93 Abs. 4 Z 1 oder 3 ergebenden Zeitpunkten ab, ist der Abfertigungsbetrag weiter zu veranlagen.“
* **§ 95 Abs 2 Satz 2 LAG (beide Fassungen):** „Im Falle eines innerhalb der Verfügungsfrist eingeleiteten arbeitsgerichtlichen Verfahrens über abfertigungsrelevante Umstände (etwa
  Entgeltansprüche oder die Art der Beendigung des Arbeitsverhältnisses) kann die Arbeitnehmerin bzw. der Arbeitnehmer entweder innerhalb der Frist nach dem ersten Satz oder innerhalb
  von sechs Monaten nach dem Eintritt der Rechtskraft des Gerichtsurteils verfügen.“
* **§ 95 Abs 1 Z 4 lit a LAG (bis 31. 12. 2027):** „Einmalprämie für eine von der bzw. vom Anwartschaftsberechtigten nachweislich abgeschlossene Pensionszusatzversicherung“
* **§ 95 Abs 1 Z 4 lit a LAG (ab 1. 1. 2028):** „Einmalprämie für eine von der bzw. vom Anwartschaftsberechtigten im Verfügungszeitpunkt bereits nachweislich abgeschlossene Pensionszusatzversicherung (§ 108b EStG 1988) oder als Einmalprämie in eine nachweislich abgeschlossene Lebensversicherung“
* **§ 95 Abs 5 LAG (nur ab 1. 1. 2028, Satz 1):** „Die bzw. der Anwartschaftsberechtigte hat bei Beendigung des Arbeitsverhältnisses, ausgenommen in den in § 93 Abs. 2 genannten Fällen, einen
  Rechtsanspruch auf die kostenfreie Übertragung ihrer bzw. seiner gesamten Abfertigungsanwartschaft oder von Teilen der Abfertigungsanwartschaft in ein Standardprodukt zur Übertragung von
  Vorsorgeansprüchen (§ 12b PKG) einer Pensionskasse; vor der Übertragung sind alle Pflichten gemäß § 19c PKG zu erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG 2021 §111"` (Justiz): 0 Treffer. Zum Vorgänger (LAG 1984) gibt es einen Rechtssatz:
* **OGH RS0028953** (`ECLI:AT:OGH0002:1989:RS0028953`, 9 ObA 309/89, Norm „LAG §31 Abs1“): „Bei Bemessung der Abfertigung eines in der Landwirtschaft oder Forstwirtschaft beschäftigten
  Arbeitnehmers ist auch die Lehrzeit zu berücksichtigen.“ Das betrifft die Vorgängerbestimmung; ob und wie die Lehrzeit bei § 111 Abs 3 LAG 2021 zählt, ist hier nicht modelliert
  (Analogie; die vollen Arbeitsjahre sind Eingabe).

## Befunde

* **Zwei Systeme (`system_grenzen`):** Abs 3 bis 10 gelten nur für Arbeitsverhältnisse, die bis zum Ablauf des 31. 12. 2019 unter das alte Recht fielen, solange kein Übertritt nach § 96 erfolgt ist
  (Lesart: Beginn bis 31. 12. 2019; Annahme 1). Wer erst 2020 beginnt (ohne Wiedereinstellungsfälle des Abs 2), fällt in die betriebliche Mitarbeitervorsorge (§§ 93 ff).
* **Staffel in Prozent des Jahresentgelts (`prozent_staffel`):** nach 3 vollen Arbeitsjahren 12 %, 100 % nach 25 (12 + 22 mal 4), dann gleich bis zum 40.; die Stufe ab dem 40. Arbeitsjahr ist als
  Lesart gelesen (Annahme 2).
* **Wer selbst kündigt, verliert den Anspruch, außer ein Fall des Abs 7 liegt vor (`anspruch_ausgaenge`):** Abs 5 schließt drei Beendigungen aus; Abs 7 lässt den Anspruch in fünf Fällen
  „erhalten“ bleiben, aber nur dort, wo die Arbeitnehmerin bzw. der Arbeitnehmer das Arbeitsverhältnis auflösen (Schlusssatz des Abs 7: Selbstkündigung, vorzeitiger Austritt). Bei verschuldeter Entlassung hilft Abs 7 nicht (Lesart).
  Eine weitere Ausnahme steht in § 111a Abs 2 (Auflösung durch die Arbeitnehmerseite, ausgenommen vorzeitiger Austritt ohne wichtigen Grund, um bei einer anderen Arbeitgeberin bzw. einem anderen Arbeitgeber eine
  Teilpension nach § 4a APG zu beziehen); sie ist nicht modelliert und müsste in `abs7Fall` eingehen.
  Z 5 entfällt nach Abs 8, wenn der gemeinsame Haushalt mit dem Kind aufgehoben wurde.
* **Tod (`anspruch_ausgaenge`):** Nach Abs 10 gebührt die Abfertigung nur den gesetzlichen Erben, zu deren Erhaltung die Arbeitnehmerin bzw. der Arbeitnehmer verpflichtet war, und zwar „nach Maßgabe der
  Abs. 3 und 4“ (ohne Halbierung, anders als bei § 23 Abs 6 AngG).
* **30 Prozent sofort, der Rest in fünf Raten (`faellig_plus_raten`):** Die Raten ergeben zusammen den Rest; der Cent-Rest fällt in die letzte Rate.
* **Verfügungsfrist (§ 95 Abs 2, `verfuegungsfrist_grenzen`):** Sechs Monate nach Beendigung; wird in der Frist ein arbeitsgerichtliches Verfahren eingeleitet, verlängert sie sich auf sechs Monate nach
  Rechtskraft, wenn das später endet.
* **Fassungen von § 95 (`fassung_2028_mehr`):** Die Fassung ab 1. 1. 2028 kennt zwei Verfügungen mehr (Lebensversicherung, Standardprodukt); jede der hier modellierten Arten der Verfügung, die bis 2027 möglich ist, bleibt der Art nach möglich. Die Voraussetzung „im Verfügungszeitpunkt bereits nachweislich abgeschlossen“ für die Pensionszusatzversicherung ab 2028 ist **nicht** modelliert: wer die Versicherung erst nach der Verfügung abschließt, kann nach 2028 nicht mehr so verfügen, bis 2027 schon. Das Modell sagt nur „der Art nach möglich“.
* **Welche Fassung gilt bei Beendigung 2027 und Verfügung 2028 (Issue #179, teilweise, `beendigung_vor_verfuegung_nach`):** Das Modell entscheidet die Anknüpfung nicht: `fassungAm` nimmt den Stichtag als Eingabe, der Satz rechnet beide Lesarten. Gelesen und geprüft:
  * § 430 Abs 23 LAG (`NOR40280861`): „§ 95 Abs. 1 Z 4 lit. a und Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 tritt mit 1. Jänner 2028 in Kraft.“ Eine Übergangsbestimmung (etwa „gilt für Beendigungen ab“) fehlt. Anders als bei anderen Absätzen desselben § 430 (etwa Abs 11: „für ab diesem Zeitpunkt abgeschlossene Arbeitsverträge“; Abs 14: „auf ab diesem Zeitpunkt neu geschlossene Telearbeitsvereinbarungen“) knüpft die Bestimmung nicht an einen Sachverhalt an.
  * § 73 Abs 43 BMSVG (BGBl. I Nr. 88/2026, Art 8 Z 48): § 17 Abs 1 Z 4 lit. a und Abs 4 BMSVG „treten mit 1. Jänner 2028 in Kraft“; ein Übergangsrecht gibt es dort nur für § 27b BMSVG (Zusammenführung beitragsfreier Konten, gestaffelt bis 2030). Die ErläutRV (592 BlgNR XXVIII. GP, Zu Z 48) nennen sie ausdrücklich und sagen für § 17 nichts. Die früheren Änderungen von § 17 Abs 1 Z 4 lit. a BMSVG (§ 73 Abs 3 und Abs 25) hatten ebenfalls nur eine Inkrafttretensbestimmung.
  * Die Materialien zu Art 11 (LAG): „Im Landarbeitsgesetz werden die Änderungen im 4. Abschnitt des 1. Teils des BMSVG nachvollzogen.“ Zu § 17 Abs 1 Z 4 lit. a BMSVG sprechen sie von einer „vom Arbeitnehmer im Verfügungszeitpunkt bereits nachweislich abgeschlossene (oder zum Anlass der Übertragung abgeschlossene) Lebensversicherung“ und der Übertragung „im Fall einer verfügungsbegründenden Beendigung des Arbeitsverhältnisses“; zum Zeitpunkt für die Fassung äußern sie sich nicht.
  * OGH 7 Ob 540/84, `RS0008715` (ECLI:AT:OGH0002:1984:RS0008715): „Nach § 5 ABGB sind nur die nach dem Inkrafttreten eines Gesetzes verwirklichten Sachverhalte nach dem neuen Gesetz zu beurteilen, vorher geschehene Handlungen und analog sonstige Sachverhalte aber wie vorher entstandene Rechte weiterhin dem alten Gesetz zu unterwerfen“. Das stützt die allgemeine Regel, entscheidet aber nicht, ob der „Sachverhalt“ die Beendigung (Entstehen des Verfügungsrechts) oder die Verfügungserklärung ist. Rechtsprechung zu § 95 LAG oder § 17 BMSVG dazu fehlt (RIS-Abfrage „BMSVG §17“, „LAG 2021 §95“: keine einschlägige Entscheidung).
  Beide Anknüpfungen sind Lesarten (für den Verfügungszeitpunkt spricht, dass § 95 Abs 1 Z 4 lit a ab 2028 selbst auf den „Verfügungszeitpunkt“ abstellt; für die Beendigung, dass das Verfügungsrecht mit ihr entsteht; beides eigene Überlegung). Wer der einen oder anderen folgt, ruft `verfuegungMoeglich` mit `fassungAm` am Tag der Verfügung oder am Tag der Beendigung auf.

## Annahmen und Lesarten

1. **Altes System („anwendbar war“):** gelesen als Beginn des Arbeitsverhältnisses bis zum 31. 12. 2019. Die Fälle des Abs 2 (Wiedereinstellung, Konzernwechsel) sind Parameter `abs2Fall`.
2. **40. Arbeitsjahr:** „Vom vollen 40. Arbeitsjahr an erhöht sich die Abfertigung für jedes weitere volle Arbeitsjahr um 3%“ wird so gelesen, dass das 40. Arbeitsjahr die Ausgangsstufe ist
   (100 %) und das 41. um 3 Punkte höher liegt. Nach der anderen Lesart (3 % schon für das 40.) wäre es 103 % im 40. Jahr (**Lesart**, nicht durch Rechtsprechung belegt, Issue-Kandidat).
3. Das Mindestausmaß wird in Cent aufgerundet („Mindestausmaß“); das Jahresentgelt (Barlohn plus Naturalbezüge nach Abs 4) ist Parameter.
4. Der erste Tag der Raten ist der Erste des drittfolgenden Monats nach dem Monat der Auflösung (Lesart: „drittfolgend“ = Monat der Auflösung plus drei).
5. Das Ende der Verfügungsfrist folgt der Lesart des § 902 Abs 2 ABGB (Tag gleicher Benennung, `Datum.plusMonate`).

## Nicht modelliert

* § 111a (Abfertigung bei Teilpension), Teilzeit und geringfügige Beschäftigung (Abs 9), das Jahresentgelt im Einzelnen (Abs 4), die einzelnen Fälle des Abs 7 und ihre Voraussetzungen, die Anrechnung von Lehrzeiten und Vordienstzeiten,
  Kollektivvertragsregeln, der Übertritt in die betriebliche Mitarbeitervorsorge (§ 96) und die Beitragszahlung (§§ 93, 94), die Voraussetzungen des § 93 Abs 2 und 4 (hier Parameter), die
  Zeitpunkte nach § 93 Abs 4 Z 1 oder 3 und die Einzelheiten der Verfügungen (Pensionszusatzversicherung, Pensionskasse, Pflichten nach § 19c PKG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LAG.Abfertigung

open AustrianLawLean.Grundlagen

/-! ### § 111: Abfertigung alt -/

/-- Welches Abfertigungssystem für ein Arbeitsverhältnis gilt (§ 111 Abs 1 und 2, § 96). -/
inductive System where
  /-- § 111 Abs 3 bis 10 LAG (Abfertigung alt). -/
  | abfertigungAlt
  /-- Betriebliche Mitarbeitervorsorge nach §§ 93 ff LAG (Abfertigung neu), nicht modelliert. -/
  | mitarbeitervorsorge
  deriving DecidableEq, Repr

/-- § 111 Abs 1, 2 und § 96: Abfertigung alt gilt für Arbeitsverhältnisse mit Beginn bis 31. 12. 2019 ohne Übertritt nach § 96, außerdem in den Fällen des Abs 2 (Annahme 1). -/
def system (beginn : Datum) (uebertritt abs2Fall : Bool) : System :=
  if (Datum.le beginn ⟨2019, 12, 31⟩ && !uebertritt) || abs2Fall then .abfertigungAlt else .mitarbeitervorsorge

/-- Befund (§ 111 Abs 1, beidseitig): Beginn am 31. 12. 2019 alt, am 1. 1. 2020 neu; Übertritt nach § 96 führt in die Mitarbeitervorsorge; Abs 2 holt ein Verhältnis ab 2020 zurück ins alte System. -/
theorem system_grenzen :
    system ⟨2019, 12, 31⟩ false false = .abfertigungAlt ∧ system ⟨2020, 1, 1⟩ false false = .mitarbeitervorsorge ∧
    system ⟨2010, 5, 1⟩ true false = .mitarbeitervorsorge ∧ system ⟨2020, 1, 1⟩ false true = .abfertigungAlt := by decide

/-- § 111 Abs 3 LAG: Mindestausmaß der Abfertigung in Prozent des Jahresentgelts nach `j` vollen Arbeitsjahren: 0 unter drei Jahren, 12 % nach drei, plus 4 Punkte je weiterem Jahr
    bis zum 25. (100 %), dann 100 bis zum 40., danach 3 Punkte je weiterem Jahr (Annahme 2). -/
def prozent (j : Nat) : Nat :=
  if j < 3 then 0
  else if j ≤ 25 then 12 + 4 * (j - 3)
  else if j ≤ 40 then 100
  else 100 + 3 * (j - 40)

/-- Befund (§ 111 Abs 3, beidseitig an jeder Stufe): 2 Jahre 0 %, 3 Jahre 12 %, 4 Jahre 16 %, 24 Jahre 96 %, 25 Jahre 100 %, 26 und 40 Jahre 100 %, 41 Jahre 103 %. -/
theorem prozent_staffel :
    prozent 2 = 0 ∧ prozent 3 = 12 ∧ prozent 4 = 16 ∧ prozent 24 = 96 ∧ prozent 25 = 100 ∧ prozent 26 = 100 ∧ prozent 40 = 100 ∧ prozent 41 = 103 := by decide

/-- Befund (§ 111 Abs 3): Mehr volle Arbeitsjahre geben nie weniger Prozent. -/
theorem prozent_monoton (a b : Nat) (h : a ≤ b) : prozent a ≤ prozent b := by
  unfold prozent
  by_cases h1 : a < 3 <;> by_cases h2 : a ≤ 25 <;> by_cases h3 : a ≤ 40 <;> by_cases g1 : b < 3 <;> by_cases g2 : b ≤ 25 <;> by_cases g3 : b ≤ 40 <;>
    simp [h1, h2, h3, g1, g2, g3] <;> omega

/-- § 111 Abs 3 LAG: Mindestabfertigung in Cent: Prozentsatz des Jahresentgelts, aufgerundet (Annahme 3). -/
def abfertigungCent (jahresentgeltCent j : Nat) : Nat := (jahresentgeltCent * prozent j + 99) / 100

/-- Befund (§ 111 Abs 3, Rechenbeispiel): Jahresentgelt 30 000 Euro (3 000 000 Cent), 10 volle Arbeitsjahre: 12 + 28 = 40 %, also 12 000 Euro (1 200 000 Cent); 25 Jahre: das volle Jahresentgelt. -/
theorem abfertigung_beispiele :
    abfertigungCent 3000000 10 = 1200000 ∧ abfertigungCent 3000000 25 = 3000000 ∧ abfertigungCent 3000000 2 = 0 := by decide

/-- Befund (§ 111 Abs 3): Aufrundung heißt nie weniger als der Prozentsatz: 100 mal der Abfertigung ist mindestens Jahresentgelt mal Prozent. -/
theorem abfertigung_mindestens (je j : Nat) : je * prozent j ≤ 100 * abfertigungCent je j := by
  unfold abfertigungCent
  omega

/-- Beendigungsarten, an die § 111 anknüpft. -/
inductive Beendigung where
  | kuendigungArbeitgeber | einvernehmlich | zeitablauf | entlassungOhneVerschulden | begruendeterAustritt
  /-- Selbstkündigung durch die Arbeitnehmerin bzw. den Arbeitnehmer (Abs 5). -/
  | selbstkuendigung
  /-- Vorzeitiger Austritt ohne wichtigen Grund (Abs 5). -/
  | unberechtigterAustritt
  /-- Entlassung mit Verschulden (Abs 5). -/
  | verschuldeteEntlassung
  /-- Tod der Arbeitnehmerin bzw. des Arbeitnehmers (Abs 10). -/
  | tod
  deriving DecidableEq, Repr

/-- Ergebnis der Frage, ob eine Abfertigung gebührt. -/
inductive Anspruch where
  /-- Die Abfertigung gebührt. -/
  | gebuehrt
  /-- Sie gebührt nicht (Abs 5 ohne Fall des Abs 7). -/
  | gebuehrtNicht
  /-- Sie gebührt nur gesetzlichen Erben, zu deren Erhaltung die Arbeitnehmerin bzw. der Arbeitnehmer verpflichtet war (Abs 10). -/
  | nurUnterhaltsberechtigteErben
  deriving DecidableEq, Repr

/-- § 111 Abs 5, 7, 8 und 10 LAG: Gebührt die Abfertigung? Abs 7 sagt, der Anspruch „bleibt erhalten, wenn“ die Arbeitnehmerin bzw. der Arbeitnehmer „das Arbeitsverhältnis auflösen“ (Abs 7, Schlusssatz); damit kann er nur
    bei **Selbstkündigung** und **vorzeitigem Austritt ohne wichtigen Grund** erhalten bleiben (Lesart: eine Entlassung ist keine Auflösung durch die Arbeitnehmerseite). Bei verschuldeter Entlassung
    gebührt nichts, auch wenn die Voraussetzungen eines Abs-7-Falls (z. B. Pension) vorliegen. Eingabe: `abs7Fall` (Voraussetzungen Eingabe), `abs7Z5` und `haushaltAufgehoben` (Abs 8: gemeinsamer Haushalt mit dem Kind
    aufgehoben, schließt Z 5 aus). Dass die Mindestdauer von drei vollen Arbeitsjahren vorliegt, ist hier vorausgesetzt (`prozent`). -/
def anspruch (b : Beendigung) (abs7Fall abs7Z5 haushaltAufgehoben : Bool) : Anspruch :=
  match b with
  | .tod => .nurUnterhaltsberechtigteErben
  | .selbstkuendigung | .unberechtigterAustritt =>
    if abs7Fall && !(abs7Z5 && haushaltAufgehoben) then .gebuehrt else .gebuehrtNicht
  | .verschuldeteEntlassung => .gebuehrtNicht
  | _ => .gebuehrt

/-- Befund (§ 111 Abs 5, 7, 8, 10, alle Ausgänge): Selbstkündigung ohne Abs-7-Fall: nein; mit einem Fall (Z 1 bis 4): ja; Z 5 mit aufgehobenem Haushalt: nein, ohne: ja; verschuldete Entlassung: nie, auch mit Abs-7-Fall (Abs 7 betrifft nur Auflösung durch die Arbeitnehmerseite); Arbeitgeberkündigung: ja; Tod: nur Erben mit Unterhaltspflicht. -/
theorem anspruch_ausgaenge :
    anspruch .selbstkuendigung false false false = .gebuehrtNicht ∧ anspruch .selbstkuendigung true false false = .gebuehrt ∧
    anspruch .selbstkuendigung true true true = .gebuehrtNicht ∧ anspruch .selbstkuendigung true true false = .gebuehrt ∧
    anspruch .verschuldeteEntlassung false false false = .gebuehrtNicht ∧ anspruch .verschuldeteEntlassung true false false = .gebuehrtNicht ∧
    anspruch .unberechtigterAustritt true false false = .gebuehrt ∧ anspruch .kuendigungArbeitgeber false false false = .gebuehrt ∧
    anspruch .tod false false false = .nurUnterhaltsberechtigteErben := by decide

/-- Befund (§ 111 Abs 5): Ohne Abs-7-Fall gebührt nur bei den drei Ausschluss-Beendigungen nichts; bei allen anderen außer Tod immer. -/
theorem anspruch_ohne_abs7 (b : Beendigung) (h : b ≠ .tod) :
    anspruch b false false false = .gebuehrtNicht ↔ (b = .selbstkuendigung ∨ b = .unberechtigterAustritt ∨ b = .verschuldeteEntlassung) := by
  cases b <;> simp_all [anspruch]

/-- § 111 Abs 6 LAG: Der sofort fällige Teil in Cent: soweit die Abfertigung 30 % des Jahresentgelts nicht übersteigt, mit der Auflösung (hier: höchstens diese 30 %, abgerundet). -/
def sofortFaellig (gesamtCent jahresentgeltCent : Nat) : Nat := min gesamtCent (jahresentgeltCent * 30 / 100)

/-- Der Rest, der in fünf gleichen Teilbeträgen gezahlt werden kann. -/
def restCent (gesamtCent jahresentgeltCent : Nat) : Nat := gesamtCent - sofortFaellig gesamtCent jahresentgeltCent

/-- Die fünf Teilbeträge des Rests in Cent: je ein Fünftel (abgerundet), der Cent-Rest in der letzten Rate. -/
def raten (rest : Nat) : List Nat := [rest / 5, rest / 5, rest / 5, rest / 5, rest - 4 * (rest / 5)]

/-- Befund (§ 111 Abs 6): Sofort plus Rest ergeben die ganze Abfertigung, und die fünf Raten ergeben den Rest. -/
theorem faellig_plus_raten (gesamt je : Nat) :
    sofortFaellig gesamt je + restCent gesamt je = gesamt ∧ (raten (restCent gesamt je)).foldl (· + ·) 0 = restCent gesamt je := by
  unfold restCent sofortFaellig raten
  simp only [List.foldl]
  omega

/-- Befund (§ 111 Abs 6, beidseitig an der Grenze von 30 Prozent): Jahresentgelt 30 000 Euro, 30 % sind 9 000 Euro (900 000 Cent). Abfertigung genau 900 000: alles sofort, kein Rest;
    900 001: 900 000 sofort und ein Cent Rest, der als einzige Rate in der letzten steht; 1 200 000: 900 000 sofort, 300 000 in fünf Raten zu 60 000. -/
theorem faellig_grenzen :
    sofortFaellig 900000 3000000 = 900000 ∧ restCent 900000 3000000 = 0 ∧
    sofortFaellig 900001 3000000 = 900000 ∧ raten (restCent 900001 3000000) = [0, 0, 0, 0, 1] ∧
    raten (restCent 1200000 3000000) = [60000, 60000, 60000, 60000, 60000] := by decide

/-- § 111 Abs 6 LAG: Erste mögliche Rate: der Erste des drittfolgenden Monats nach dem Monat der Auflösung (Annahme 4). -/
def ersteRate (aufloesung : Datum) : Datum := (⟨aufloesung.jahr, aufloesung.monat, 1⟩ : Datum).plusMonate 3

/-- Befund (§ 111 Abs 6): Auflösung am 15. 11. 2026: erste Rate am 1. 2. 2027; Auflösung am 31. 12. 2026: 1. 3. 2027. -/
theorem erste_rate_beispiele : ersteRate ⟨2026, 11, 15⟩ = ⟨2027, 2, 1⟩ ∧ ersteRate ⟨2026, 12, 31⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

/-! ### § 95: Verfügung über die Abfertigung neu in zwei Fassungen -/

/-- Fassung des § 95 LAG: bis 31. 12. 2027 (`NOR40232714`) oder ab 1. 1. 2028 (`NOR40280860`, BGBl. I Nr. 88/2026). -/
inductive Fassung where
  | bis2027 | ab2028
  deriving DecidableEq, Repr

/-- Die Fassung, die am `stichtag` gilt (Lesart: ab 1. 1. 2028 die neue). -/
def fassungAm (stichtag : Datum) : Fassung := if Datum.le ⟨2028, 1, 1⟩ stichtag then .ab2028 else .bis2027

/-- Befund (Fassungsgrenze): 31. 12. 2027 gilt die alte, 1. 1. 2028 die neue Fassung. -/
theorem fassung_grenze : fassungAm ⟨2027, 12, 31⟩ = .bis2027 ∧ fassungAm ⟨2028, 1, 1⟩ = .ab2028 := by decide

/-- Verfügungen nach § 95 Abs 1 und (ab 2028) Abs 5. -/
inductive Verfuegung where
  /-- Abs 1 Z 1: Auszahlung als Kapitalbetrag. -/
  | auszahlung
  /-- Abs 1 Z 2: weiter in der BV-Kasse veranlagen. -/
  | weiterveranlagen
  /-- Abs 1 Z 3: Übertragung in die BV-Kasse der neuen Arbeitgeberin bzw. des neuen Arbeitgebers oder in die Selbständigenvorsorge. -/
  | uebertragungBvKasse
  /-- Abs 1 Z 4 lit a: Versicherungsunternehmen (betriebliche Kollektivversicherung oder Pensionszusatzversicherung nach § 108b EStG 1988). -/
  | versicherungPensionszusatz
  /-- Abs 1 Z 4 lit a, nur ab 2028: Einmalprämie in eine nachweislich abgeschlossene Lebensversicherung. -/
  | lebensversicherung
  /-- Abs 1 Z 4 lit b: Pensionskasse oder Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG. -/
  | pensionskasse
  /-- Abs 5, nur ab 2028: kostenfreie Übertragung in ein Standardprodukt einer Pensionskasse. -/
  | standardprodukt
  deriving DecidableEq, Repr

/-- § 95 LAG: Ist die Verfügung in der Fassung zulässig? `ausnahme93Abs2` sind die Fälle des § 93 Abs 2, in denen es keine Verfügung nach Abs 1 und 5 gibt (Voraussetzungen Eingabe). -/
def verfuegungMoeglich (f : Fassung) (ausnahme93Abs2 : Bool) (v : Verfuegung) : Bool :=
  !ausnahme93Abs2 &&
    match v with
    | .auszahlung | .weiterveranlagen | .uebertragungBvKasse | .versicherungPensionszusatz | .pensionskasse => true
    | .lebensversicherung | .standardprodukt => decide (f = .ab2028)

/-- Befund (§ 95, beidseitig): Lebensversicherung und Standardprodukt gehen erst ab 2028; Auszahlung geht in beiden Fassungen; in den Fällen des § 93 Abs 2 gibt es keine Verfügung. -/
theorem verfuegung_grenzen :
    verfuegungMoeglich .bis2027 false .lebensversicherung = false ∧ verfuegungMoeglich .ab2028 false .lebensversicherung = true ∧
    verfuegungMoeglich .bis2027 false .standardprodukt = false ∧ verfuegungMoeglich .ab2028 false .standardprodukt = true ∧
    verfuegungMoeglich .bis2027 false .auszahlung = true ∧ verfuegungMoeglich .ab2028 true .auszahlung = false := by decide

/-- Befund (§ 95, Vergleich der Fassungen): Jede Art der Verfügung, die bis 2027 möglich ist, ist der Art nach auch ab 2028 möglich (die zusätzliche Voraussetzung „im Verfügungszeitpunkt bereits“ ist nicht modelliert), und es
    kommen Verfügungen dazu (`lebensversicherung`, `standardprodukt`). -/
theorem fassung_2028_mehr (a : Bool) (v : Verfuegung) :
    (verfuegungMoeglich .bis2027 a v = true → verfuegungMoeglich .ab2028 a v = true) ∧
    verfuegungMoeglich .ab2028 false .lebensversicherung = true ∧ verfuegungMoeglich .bis2027 false .lebensversicherung = false := by
  refine ⟨?_, by decide, by decide⟩
  cases a <;> cases v <;> simp [verfuegungMoeglich]

/-- Spätestes Ende der Verfügungsfrist nach § 95 Abs 2: sechs Monate nach Beendigung; mit arbeitsgerichtlichem Verfahren (`rechtskraft`) auch sechs Monate nach Rechtskraft, wenn das später ist
    (Annahme 5). -/
def verfuegungsfristEnde (beendigung : Datum) (rechtskraft : Option Datum) : Datum :=
  match rechtskraft with
  | none => beendigung.plusMonate 6
  | some rk => if Datum.le (beendigung.plusMonate 6) (rk.plusMonate 6) then rk.plusMonate 6 else beendigung.plusMonate 6

/-- Ist die Verfügungsfrist am `stichtag` abgelaufen, sodass weiter zu veranlagen ist (wenn keine Erklärung abgegeben wurde)? -/
def weiterZuVeranlagen (beendigung : Datum) (rechtskraft : Option Datum) (stichtag : Datum) : Bool :=
  Datum.lt (verfuegungsfristEnde beendigung rechtskraft) stichtag

/-- Befund (§ 95 Abs 2, beidseitig): Beendigung 31. 1. 2027: am 31. 7. 2027 noch offen, am 1. 8. 2027 weiter zu veranlagen; mit Verfahren und Rechtskraft am 31. 3. 2028 bleibt es bis 30. 9. 2028 offen,
    am 1. 10. 2028 nicht mehr; ein früher Rechtskrafttermin (15. 1. 2027, sechs Monate danach vor dem 31. 7. 2027) verlängert nichts. -/
theorem verfuegungsfrist_grenzen :
    weiterZuVeranlagen ⟨2027, 1, 31⟩ none ⟨2027, 7, 31⟩ = false ∧ weiterZuVeranlagen ⟨2027, 1, 31⟩ none ⟨2027, 8, 1⟩ = true ∧
    weiterZuVeranlagen ⟨2027, 1, 31⟩ (some ⟨2028, 3, 31⟩) ⟨2028, 9, 30⟩ = false ∧ weiterZuVeranlagen ⟨2027, 1, 31⟩ (some ⟨2028, 3, 31⟩) ⟨2028, 10, 1⟩ = true ∧
    weiterZuVeranlagen ⟨2027, 1, 31⟩ (some ⟨2027, 1, 15⟩) ⟨2027, 8, 1⟩ = true := by decide +kernel

/-- Befund (Issue #179, teilweise; Lesart, beidseitig): Beendigung 15. 12. 2027, Verfügung 10. 2. 2028, also innerhalb der Frist von sechs Monaten (bis 15. 6. 2028). Knüpft man die Fassung an den
    Verfügungszeitpunkt, ist die Lebensversicherung möglich; knüpft man sie an die Beendigung, nicht. Die Verfügung am 15. 6. 2028 liegt noch in der Frist, die am 16. 6. 2028 nicht mehr. Das Gesetz entscheidet
    die Anknüpfung nicht (kein Übergangsrecht in § 430 Abs 23 LAG). -/
theorem beendigung_vor_verfuegung_nach :
    verfuegungMoeglich (fassungAm ⟨2028, 2, 10⟩) false .lebensversicherung = true ∧
    verfuegungMoeglich (fassungAm ⟨2027, 12, 15⟩) false .lebensversicherung = false ∧
    weiterZuVeranlagen ⟨2027, 12, 15⟩ none ⟨2028, 2, 10⟩ = false ∧
    weiterZuVeranlagen ⟨2027, 12, 15⟩ none ⟨2028, 6, 15⟩ = false ∧ weiterZuVeranlagen ⟨2027, 12, 15⟩ none ⟨2028, 6, 16⟩ = true := by decide +kernel

end AustrianLawLean.LAG.Abfertigung
