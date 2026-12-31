import AustrianLawLean.GSpG.Gluecksspielabgabe

/-!
# Schuldner, Haftung und Fälligkeit der Glücksspielabgabe (§ 59 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. GSpG § 59 (`NOR40282766`, idF BGBl. I Nr. 128/2026, in Kraft seit 29. Dezember 2026;
Fassung davor: `NOR40217922`), § 17 Abs 6 (`NOR40282730`), GebG § 28 Abs 3 (siehe `GebG.Wettgebuehr`).

Zitate:
* **§ 59 Abs 2 GSpG:** „Schuldner der Abgaben nach §§ 57 und 58 sind 1. bei einer Abgabenpflicht gemäß § 57: – der Konzessionär (§ 17 Abs. 6) oder der Bewilligungsinhaber (§ 5);
  – bei Fehlen eines Berechtigungsverhältnisses (§ 5, § 14 Abs. 1 und § 21 Abs. 1) der Vertragspartner des Spielteilnehmers, der Veranstalter der Ausspielung sowie der Vermittler (Abs. 5 lit. a) sowie im Falle von
  Ausspielungen mit Glücksspielautomaten der wirtschaftliche Eigentümer der Glücksspielautomaten zur ungeteilten Hand. 2. bei einer Abgabenpflicht gemäß § 58 der Vertragspartner des
  Spielteilnehmers sowie die Veranstalter, die die in § 58 genannten Ausspielungen anbieten oder organisieren.“
* **§ 59 Abs 3 GSpG:** „Die Schuldner der Abgaben nach §§ 57 und 58 haben diese jeweils für ein Kalendermonat selbst zu berechnen und bis zum 20. des dem Entstehen der
  Abgabenschuld folgenden Kalendermonats (Fälligkeitstag) an das Finanzamt Österreich zu entrichten. Die Schuldner der Abgaben nach § 58 Abs. 3 haben diese jeweils für ein
  Kalenderjahr selbst zu berechnen und bis zum 20. des dem Entstehen der Abgabenschuld folgenden Kalendermonats (Fälligkeitstag) an das Finanzamt Österreich zu entrichten.
  […] Trifft die Verpflichtung zur Entrichtung zwei oder mehr Personen, so sind sie zur ungeteilten Hand verpflichtet.“
* **§ 59 Abs 4 GSpG:** „Es haften für die korrekte Entrichtung der Abgaben zur ungeteilten Hand a) derjenige, der die Durchführung der Ausspielung in seinem Verfügungsbereich
  erlaubt; b) bei Ausspielungen mit Glücksspielautomaten derjenige, der die Aufstellung in seinem Verfügungsbereich erlaubt sowie andere daran umsatz- oder erfolgsbeteiligte Unternehmer.
  Die Haftung nach lit. a und lit. b erster Fall ist beschränkt mit der Summe des dreifachen aller für die Nutzung des Verfügungsbereichs geschuldeten Brutto-Nutzungsentgelte einschließlich
  Nebenkosten für den jeweiligen Abgabenzeitraum. Erfolgt die Nutzung unentgeltlich oder zu einem ortsunüblich niedrigen Entgelt, ist stattdessen ein ortsübliches Entgelt der Berechnung zu
  Grunde zu legen. Die Haftungsbeschränkung entfällt für den Fall, dass der Haftpflichtige im Zusammenhang mit dem konkret überlassenen Verfügungsbereich rechtskräftig nach einem der
  Straftatbestände des § 52 Abs. 1 oder nach § 168 StGB bestraft wurde.“ Bis 28. Dezember 2026 haftete bei Automaten außerdem ein gesonderter Veranstalter und der Vermittler, ohne Höchstbetrag.
* **§ 59 Abs 5 GSpG:** „Für die Zwecke des § 59 gelten als a) „Vermittlung“ jedenfalls die Annahme und die Weiterleitung von Spieleinsätzen oder -gewinnen unabhängig davon, ob vor oder
  nach Vertragsabschluss, sofern dies durch den Veranstalter beauftragt und/oder bevollmächtigt ist, sowie die Mitwirkung am Zustandekommen des Glücksspielvertrages auf andere Art und Weise;
  b) „erlauben“ eine ausdrückliche oder stillschweigende Zustimmung. Die stillschweigende Zustimmung wird bei nach dem 1. Jänner 2011 begründeten Überlassungen widerlegbar vermutet,
  – wenn Überlasser und Übernehmer demselben wirtschaftlichen Eigentümer zuzurechnen sind, oder – wenn der Überlasser im Zusammenhang mit dem konkret überlassenen Verfügungsbereich
  rechtskräftig nach einem der Straftatbestände des § 52 Abs. 1 oder nach § 168 StGB bestraft wurde;“ (bis 28. Dezember 2026: „Als Vermittlung gelten jedenfalls die Annahme und die
  Weiterleitung von Spieleinsätzen oder –gewinnen sowie die Mitwirkung am Zustandekommen des Glücksspielvertrages auf andere Art und Weise.“)
* **§ 59 Abs 5a GSpG:** „Der Überlasser des Verfügungsbereichs im Sinne des § 59 Abs. 4 hat für den Fall, dass der Übernehmer dort ohne seine Erlaubnis Ausspielungen anbietet oder das
  Anbieten von Ausspielungen durch Dritte nicht wirksam unterbindet, jederzeit das unverzichtbare und unbeschränkbare Recht, das Überlassungsverhältnis fristlos zu kündigen. Der
  Überlasser hat dem Übernehmer zuvor eine Frist von mindestens 14 Tagen für ein Abstellen der unerlaubten Ausspielungen zu setzen.“
* **§ 59 Abs 1 GSpG:** „Die Abgabenschuld entsteht in den Fällen der §§ 57 und 58: 1. in Fällen des § 58 im Zeitpunkt des Zustandekommens des Spielvertrages in Fällen des § 58
  Abs. 3 mit Ende des Kalenderjahres der Veröffentlichung des Gewinnspiels; 2. bei allen anderen Ausspielungen mit der Vornahme der Handlung, die den Abgabentatbestand
  verwirklicht.“
* **§ 17 Abs 6 GSpG:** „Der Konzessionär trägt die Glücksspielabgabe nach § 57 für die durchgeführten Glücksspiele.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §59" --gericht Vwgh --text` (7. Dezember 2026, zehn Treffer gelesen).
* **VwGH Ro 2022/16/0002 (17. 6. 2024), `ECLI:AT:VWGH:2024:RO2022160002.J01` bis `.J03`** (auch zu § 28 Abs 3 GebG): Die Aufzählung in Abs 5 ist »rein demonstrativer Natur« (`.J01`). „Vermitteln“ bedeutet, (`ECLI:AT:VWGH:2024:RO2022160002.J00`) »zwei potentielle Vertragspartner zusammenzubringen und zum Geschäftsabschluss zu bewegen« (`.J02`). Die Tätigkeit von Personen, die nicht im Vorfeld des Vertragsabschlusses befasst waren und nicht auf den Abschluss hingewirkt haben, (`ECLI:AT:VWGH:2024:RO2022160002.J00`) »kann daher nicht mehr als „Vermittlung“ im Sinne der genannten Bestimmungen des GebG und des GSpG angesehen werden, mag auch die „Weiterleitung“ der Wett- bzw. Spieleinsätze an den Wettunternehmer nach Vertragsabschluss […] vom reinen Gesetzeswortlaut erfasst sein«; sonst wäre „ein Kreditinstitut“, bei dem der Wettunternehmer Geschäftskonten unterhält, Vermittler und Schuldner (`.J03`). Das Modell bildet das als Spannung ab. Der Rechtssatz verneint die Vermittlung nur bei Personen, die weder „im Vorfeld des Vertragsabschlusses“ befasst waren noch „auf den Vertragsabschluss“ hingewirkt haben; das Modell kennt nur das Hinwirken (`Handlung.hinwirkenAufAbschluss`, als „im Vorfeld befasst oder hinwirkend“ zu lesen; eine bloße Befassung im Vorfeld
  ohne Hinwirken ist nicht eigens abgebildet).
* **VwGH Ro 2018/17/0003 (24. 6. 2020), `ECLI:AT:VWGH:2020:RO2018170003.J05`:** Die Glücksspielabgaben nach § 57 sind »jeweils für einen Kalendermonat selbst zu berechnen«; »trotz der Bezeichnung "Jahresbruttospieleinnahmen" und dem Umstand, dass diese nach dem Wortlaut des § 57 Abs. 5 GSpG ausdrücklich auf das Kalenderjahr bezogen werden, [ist] das Kalenderjahr nicht als Saldierungszeitraum heranzuziehen«; die Saldierung erfolgt »monatlich (und nicht jährlich und auch nicht bezogen auf die einzelne
  Ausspielung)«. Der Rechtssatz betrifft elektronische Lotterien nach § 57 Abs 2; das Modell überträgt ihn auf Abs 3 und 4 (Anwendung). Dazu Annahme 4.
* **VwGH Ra 2020/17/0009 (1. 6. 2023), `ECLI:AT:VWGH:2023:RA2020170009.L05`** (gleich VwGH Ra 2021/17/0082, 19. 4. 2023): Die Abgabenschuld des Veranstalters entsteht unabhängig davon,
  ob er die Beträge eingenommen hat. Im Modell ist die Entstehung deshalb nicht an einen Zufluss gebunden (`entstehung`).

## Spannungen

### Weiterleitung von Einsätzen war nach dem Wortlaut „jedenfalls“ Vermittlung, nach dem VwGH nur mit Hinwirken auf den Abschluss (bis 28. Dezember 2026)
**Art:** Höchstgericht

**Wortlaut:** § 59 Abs 5 GSpG: „Als Vermittlung gelten jedenfalls die Annahme und die Weiterleitung von Spieleinsätzen oder –gewinnen sowie die Mitwirkung am Zustandekommen des
Glücksspielvertrages auf andere Art und Weise.“ (`NOR40217922`)

**Rechtsprechung:** VwGH Ro 2022/16/0002 (17. 6. 2024), `ECLI:AT:VWGH:2024:RO2022160002.J03`: Wer nach dem Vertragsabschluss bloß Beträge weiterleitet, ohne auf den Abschluss
hinzuwirken (Kreditinstitut), vermittelt nicht, auch wenn die Weiterleitung „vom reinen Gesetzeswortlaut erfasst“ ist. Der Wortlaut sagt „jedenfalls“.

Seit 29. Dezember 2026 sagt § 59 Abs 5 lit a, dass Annahme und Weiterleitung auch nach dem Vertragsabschluss Vermittlung sind, wenn der Veranstalter dazu
beauftragt oder bevollmächtigt hat (`istVermittlerGSpG`); ob ein Kreditinstitut, das bloß das Konto führt, „beauftragt“ ist, sagt das Modell nicht und nimmt es als Eingabe.
Für die Wettgebühr (§ 28 Abs 3 GebG) bleibt es bei `istVermittler`.

**Modell:** beide Lesarten (`vermittlungWortlaut`, `vermittlungVwGH`); die Rechtsprechung ist die engere (`vwgh_enger_als_wortlaut`, Definitionssatz), das Kreditinstitut zeigt den Unterschied
(`kreditinstitut_beispiel`). Schuldner und Haftender richten sich nach der Rechtsprechung, wenn man sie über die Handlung fragt (`istVermittler`, `schuldnerVermittler`, `haftetVermittler`, `kreditinstitut_weder_schuldner_noch_haftender`);
`schuldner` und `haftet` selbst nehmen die Rolle `Rolle.vermittler` als gegeben.

## Befunde

* **Ohne Berechtigung zahlen alle zur ungeteilten Hand, mit Berechtigung nur einer (`mit_berechtigung_nur_berechtigter`, `ohne_berechtigung_mehrere`):** Wo es einen Konzessionär oder
  Bewilligungsinhaber gibt, schuldet nur er die Abgabe nach § 57; der Vertragspartner, der Veranstalter und der Vermittler schulden sie erst „bei Fehlen eines Berechtigungsverhältnisses“, und der
  wirtschaftliche Eigentümer nur bei Automaten (`eigentuemer_nur_bei_automaten`). Der Konzessionär trägt die Abgabe nach § 17 Abs 6.
* **Die Haftung des Abs 4 trifft den Aufsteller nur beim Automaten (`haftung_aufsteller_nur_automat`):** Wer die Durchführung einer Ausspielung in seinem Verfügungsbereich erlaubt, haftet bei jeder Ausspielung
  (lit a); wer die Aufstellung eines Automaten erlaubt, ebenso die umsatzbeteiligten Unternehmer, nur bei Ausspielungen mit Glücksspielautomaten (lit b). Gesonderter Veranstalter und Vermittler haften nur
  bei Handlungen bis 28. Dezember 2026 (`haftung_nach_novelle`).
* **Seit 29. Dezember 2026 ist die Haftung des Überlassers gedeckelt (`haftungsgrenze_beispiele`):** höchstens das Dreifache des Entgelts je Abgabenzeitraum; unbeschränkt nach einer rechtskräftigen
  Bestrafung nach § 52 Abs 1 GSpG oder § 168 StGB für diesen Bereich.
* **Überlasser dürfen fristlos kündigen, aber erst nach einer Frist von 14 Tagen (`kuendigung_beispiele`).**
* **§ 58 hat andere Schuldner als § 57 (`paragraph58_schuldner`):** Schuldner sind der Vertragspartner des Spielteilnehmers und die Veranstalter, nicht der Vermittler und nicht der Automateneigentümer.
* **Fälligkeit: der 20. des Folgemonats, bei Gewinnspielen der 20. Jänner (`faelligkeit_beispiele`):** Die Abgabe nach §§ 57 und 58 Abs 1, 2 wird für den Kalendermonat selbst berechnet und am 20. des folgenden Monats fällig;
  die Abgabe nach § 58 Abs 3 entsteht mit dem Ende des Kalenderjahres der Veröffentlichung und wird am 20. Jänner des Folgejahres fällig (`faelligkeit_gewinnspiel_jaenner`).
* **Die Fälligkeit liegt immer nach der Entstehung (`faelligkeit_nach_entstehung`).** Auch im Dezember: Entstehung im Dezember 2025 gibt Fälligkeit 20. Jänner 2026 (`dezember_springt`).
* **Die Entstehung hängt nicht am Zufluss (`entstehung_ohne_zufluss`):** Die Fassung der Sätze richtet sich nach dem Monat der Entstehung (§ 60 Abs 47, `GSpG.Gluecksspielabgabe.fassung`); ob der Veranstalter etwas eingenommen hat, ist nach der Rechtsprechung ohne Belang.

**Annahmen:** (1) Die Rolle einer Person ist Eingabe (`Rolle`); ob jemand wirtschaftlicher Eigentümer oder am Automaten umsatz- oder erfolgsbeteiligt ist, prüft das Modell nicht. (2) Mehrere Schuldner haften zur ungeteilten
Hand (§ 59 Abs 3 letzter Satz); die Aufteilung im Innenverhältnis ist nicht modelliert.
Die Regeln seit 29. Dezember 2026 (Haftung, Höchstbetrag, Vermittlung, Abs 5a) richten sich nach dem Tag der Handlung oder Überlassungshandlung, den der Aufrufer angibt; eine Übergangsregel enthält § 60 dafür nicht. (3) Die Fälligkeit ist ein Monat und der Tag 20; Verschiebungen auf einen Werktag (§ 108 BAO) sind nicht modelliert. (4) Das Verhältnis der
Jahresbruttospieleinnahmen (jährlich, § 57 Abs 5) zur monatlichen Selbstberechnung (Abs 3) hat der VwGH für elektronische Lotterien entschieden (Ro 2018/17/0003, `.J05`: monatliche Saldierung, nicht das Kalenderjahr); für Abs 3 und 4 überträgt es das Modell
(Anwendung, keine eigene Entscheidung gelesen); das Modell rechnet je Abrechnungszeitraum, den der Aufrufer wählt (Monat).

## Nicht modelliert

* Online-Glücksspiel: Die Abgabenschuld entsteht mit Leistung der Einsätze (Abs 1 Z 2 Satz 3; in `entstehung` der Monat der Handlung). Unterlagen binnen vier Wochen ab Verlangen (Abs 3 Satz 5) und die Aufzeichnungen der Online-Konzessionäre (Abs 8).
* Die Abrechnung und die Unterlagen (Abs 3 Satz 3 ff), die Überwachung nach § 29 Abs 3, die elektronische Übermittlung per Verordnung, die Bewertung von Waren und geldwerten Leistungen (Abs 6, Bewertungsgesetz), Veröffentlichungen
  durch Medieninhaber (Abs 7).
* Die Entstehung bei Sofortlotterien und elektronischen Lotterien (Abs 1 Satz 2 und 3) über die einfache Regel „Handlung im Monat“ hinaus; die Aufteilung der Haftung im Innenverhältnis; Haftungsbescheide nach § 224 BAO.
* Die Konzessionsabgabe (§ 17, Modul `GSpG.Konzessionsabgabe`) und die Spielbankabgabe (§ 28, Modul `GSpG.Spielbankabgabe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 59 GSpG (Schuldner, Haftung, Vermittler, Fälligkeit), VwGH Ro 2022/16/0002 | `vwgh_enger_als_wortlaut`, `mit_berechtigung_nur_berechtigter`, `ohne_berechtigung_mehrere`, `haftung_aufsteller_nur_automat`, `paragraph58_schuldner`, `faelligkeit_nach_entstehung`, `dezember_springt`, `faelligkeit_gewinnspiel_jaenner`, `kreditinstitut_weder_schuldner_noch_haftender`, `haftungsgrenze_beispiele`, `kuendigung_beispiele`

namespace AustrianLawLean.GSpG.Abgabenschuld

open AustrianLawLean.GSpG.Gluecksspielabgabe AustrianLawLean.Grundlagen

/-- § 59 idF BGBl. I Nr. 128/2026: in Kraft seit 29. Dezember 2026. -/
def novelle2026 (tag : Datum) : Bool := Datum.le ⟨2026, 12, 29⟩ tag

/-! ## Rollen -/

/-- Die Rollen, die § 59 Abs 2 und 4 nennen. -/
inductive Rolle where
  /-- Der Konzessionär (§ 17 Abs 6, Abs 2 Z 1 erster Strich). -/
  | konzessionaer
  /-- Der Bewilligungsinhaber (§ 5, Abs 2 Z 1 erster Strich). -/
  | bewilligungsinhaber
  /-- Der Vertragspartner des Spielteilnehmers. -/
  | vertragspartner
  /-- Der Veranstalter der Ausspielung. -/
  | veranstalter
  /-- Der Vermittler (Abs 5). -/
  | vermittler
  /-- Der wirtschaftliche Eigentümer des Glücksspielautomaten. -/
  | wirtschaftlicherEigentuemer
  /-- Wer die Durchführung einer Ausspielung in seinem Verfügungsbereich erlaubt (Abs 4 lit a). -/
  | erlaubtDurchfuehrung
  /-- Wer die Aufstellung eines Glücksspielautomaten in seinem Verfügungsbereich erlaubt (Abs 4 lit b). -/
  | erlaubtAufstellung
  /-- Ein anderer am Automaten umsatz- oder erfolgsbeteiligter Unternehmer (Abs 4 lit b). -/
  | umsatzbeteiligt
  /-- Ein etwaiger gesonderter Veranstalter der Ausspielung (Abs 4 lit b). -/
  | gesondertVeranstalter
  deriving DecidableEq, Repr

/-- Die Abgabe, um die es geht: nach § 57 oder nach § 58. -/
inductive Abgabe where
  /-- Glücksspielabgabe nach § 57. -/
  | para57
  /-- Glücksspielabgabe nach § 58. -/
  | para58
  deriving DecidableEq, Repr

/-! ## Vermittlung (Abs 5) -/

/-- Eine Handlung eines Mittlers. -/
structure Handlung where
  /-- Annahme oder Weiterleitung von Spieleinsätzen oder -gewinnen. -/
  annahmeOderWeiterleitung : Bool
  /-- Mitwirkung am Zustandekommen des Glücksspielvertrages auf andere Art und Weise (Wortlaut Abs 5). -/
  mitwirkungAbschluss : Bool
  /-- Wirkt darauf hin, dass der Vertrag zustande kommt (bringt Vertragspartner zusammen, bewegt zum Abschluss) oder ist im Vorfeld des Abschlusses befasst: Kriterium der Rechtsprechung (`.J02`, `.J03`; beide Merkmale in einem
      Feld zusammengefasst). -/
  hinwirkenAufAbschluss : Bool
  /-- Der Veranstalter hat zur Annahme oder Weiterleitung beauftragt oder bevollmächtigt (§ 59 Abs 5 lit a seit 29. Dezember 2026). -/
  beauftragt : Bool
  deriving DecidableEq, Repr

/-- § 59 Abs 5 nach dem Wortlaut: Annahme und Weiterleitung von Einsätzen oder Gewinnen und jede Mitwirkung am Zustandekommen gelten „jedenfalls“ als Vermittlung (Lesart 1). -/
def vermittlungWortlaut (h : Handlung) : Bool := h.annahmeOderWeiterleitung || h.mitwirkungAbschluss || h.hinwirkenAufAbschluss

/-- § 59 Abs 5 nach VwGH Ro 2022/16/0002 (Lesart 2): Vermittler ist, wer auf den Abschluss hinwirkt (im Modell: wer im Vorfeld befasst ist oder hinwirkt, Rechtssatz `.J03`); die Weiterleitung nach dem Vertragsabschluss
    ohne Hinwirken ist keine Vermittlung. -/
def vermittlungVwGH (h : Handlung) : Bool := h.hinwirkenAufAbschluss

/-- Das Modell folgt der Rechtsprechung (Lesart 2). -/
def istVermittler (h : Handlung) : Bool := vermittlungVwGH h

/-- § 59 Abs 5 lit a (seit 29. Dezember 2026, nur für § 59): Annahme und Weiterleitung sind Vermittlung, wenn der Veranstalter beauftragt oder bevollmächtigt hat, vor oder nach Vertragsabschluss;
    jede andere Mitwirkung am Zustandekommen ebenso. Davor die Lesart der Rechtsprechung. -/
def istVermittlerGSpG (tag : Datum) (h : Handlung) : Bool :=
  if novelle2026 tag then
    (h.annahmeOderWeiterleitung && h.beauftragt) || h.mitwirkungAbschluss || h.hinwirkenAufAbschluss
  else istVermittler h

/-- Ein Kreditinstitut, das nach dem Vertragsabschluss nur Beträge weiterleitet, ohne Auftrag des Veranstalters. -/
def kreditinstitut : Handlung := { annahmeOderWeiterleitung := true, mitwirkungAbschluss := false, hinwirkenAufAbschluss := false, beauftragt := false }

/-- Ein Mittler, der die Spieler zum Abschluss führt und Einsätze annimmt. -/
def vermittlerImSinn : Handlung := { annahmeOderWeiterleitung := true, mitwirkungAbschluss := true, hinwirkenAufAbschluss := true, beauftragt := true }

/-- Beispiel: Seit 29. Dezember 2026 ist die beauftragte Weiterleitung nach dem Abschluss Vermittlung, vorher nach der Rechtsprechung nicht. -/
theorem weiterleitung_beispiele :
    istVermittlerGSpG ⟨2026, 12, 28⟩ { kreditinstitut with beauftragt := true } = false ∧
    istVermittlerGSpG ⟨2026, 12, 29⟩ { kreditinstitut with beauftragt := true } = true ∧
    istVermittlerGSpG ⟨2026, 12, 29⟩ kreditinstitut = false := by
  decide

/-- Befund: Die Lesart der Rechtsprechung ist enger als der Wortlaut: Wer nach der Rechtsprechung vermittelt, vermittelt auch nach dem Wortlaut. (Definitionssatz, ausgewiesen: `vermittlungWortlaut` enthält das Hinwirken
    als eigenen Zweig, weil Hinwirken auf den Abschluss „Mitwirkung am Zustandekommen“ im Sinn des Abs 5 ist; der Satz wertet das aus. Der Gehalt des Befunds ist das Beispiel `kreditinstitut_beispiel`.) -/
theorem vwgh_enger_als_wortlaut (h : Handlung) (hv : vermittlungVwGH h = true) : vermittlungWortlaut h = true := by
  simp_all [vermittlungVwGH, vermittlungWortlaut]

/-- Beispiel (Nicht-Leerheit, der Unterschied ist echt): Das Kreditinstitut vermittelt nach dem Wortlaut, nicht nach dem VwGH; der echte Vermittler nach beiden. -/
theorem kreditinstitut_beispiel :
    vermittlungWortlaut kreditinstitut = true ∧ vermittlungVwGH kreditinstitut = false ∧ istVermittler kreditinstitut = false ∧
    vermittlungWortlaut vermittlerImSinn = true ∧ vermittlungVwGH vermittlerImSinn = true := by
  decide

/-! ## Schuldner (Abs 2) und Haftung (Abs 4) -/



/-- § 59 Abs 2: Schuldner der Abgabe. Bei § 57: der Konzessionär oder Bewilligungsinhaber; nur wenn ein Berechtigungsverhältnis fehlt (`berechtigt = false`) der Vertragspartner, der
    Veranstalter, der Vermittler und, bei Ausspielungen mit Glücksspielautomaten (`automat = true`), der wirtschaftliche Eigentümer. Bei § 58: der Vertragspartner und der Veranstalter. Die
    Rollen der Haftung (Abs 4) sind nicht Schuldner. -/
def schuldner (a : Abgabe) (berechtigt automat : Bool) (r : Rolle) : Bool :=
  match a with
  | .para57 =>
      match r with
      | .konzessionaer => berechtigt
      | .bewilligungsinhaber => berechtigt
      | .vertragspartner => !berechtigt
      | .veranstalter => !berechtigt
      | .vermittler => !berechtigt
      | .wirtschaftlicherEigentuemer => !berechtigt && automat
      | _ => false
  | .para58 =>
      match r with
      | .vertragspartner => true
      | .veranstalter => true
      | _ => false

/-- § 59 Abs 4: Wer neben dem Schuldner für die korrekte Entrichtung haftet. lit a: wer die Durchführung in seinem Verfügungsbereich erlaubt, bei jeder Ausspielung. lit b: nur bei Ausspielungen
    mit Glücksspielautomaten: der Aufsteller und die umsatz- oder erfolgsbeteiligten Unternehmer. Bei Handlungen bis 28. Dezember 2026 dort auch ein gesonderter Veranstalter und der Vermittler. -/
def haftet (tag : Datum) (automat : Bool) (r : Rolle) : Bool :=
  match r with
  | .erlaubtDurchfuehrung => true
  | .erlaubtAufstellung => automat
  | .umsatzbeteiligt => automat
  | .gesondertVeranstalter => automat && !novelle2026 tag
  | .vermittler => automat && !novelle2026 tag
  | _ => false

/-- § 59 Abs 4 Satz 2 ff (seit 29. Dezember 2026): Höchstbetrag der Haftung in Cent für den Abgabenzeitraum, für lit a und den Aufsteller (lit b erster Fall): das Dreifache der Bruttoentgelte
    für die Nutzung des Bereichs samt Nebenkosten; bei unentgeltlicher oder ortsunüblich billiger Überlassung das Dreifache des ortsüblichen Entgelts. `none`: keine Beschränkung (andere Rollen,
    Zeit davor, oder rechtskräftige Bestrafung nach § 52 Abs 1 GSpG oder § 168 StGB für diesen Bereich). -/
def haftungsgrenzeCent (tag : Datum) (r : Rolle) (entgeltCent ortsueblichCent : Nat)
    (unentgeltlichOderBillig rechtskraeftigBestraft : Bool) : Option Nat :=
  if !novelle2026 tag || rechtskraeftigBestraft then none
  else if r = .erlaubtDurchfuehrung ∨ r = .erlaubtAufstellung then
    some (3 * if unentgeltlichOderBillig then ortsueblichCent else entgeltCent)
  else none

/-- § 59 Abs 5 lit b: Die stillschweigende Zustimmung wird widerlegbar vermutet: Überlassung nach dem 1. Jänner 2011 begründet und Überlasser und Übernehmer derselbe wirtschaftliche Eigentümer
    oder der Überlasser rechtskräftig bestraft. `false` heißt nur: keine Vermutung. -/
def stillschweigendVermutet (tag begruendet : Datum) (selberWirtschaftlicherEigentuemer ueberlasserBestraft : Bool) : Bool :=
  novelle2026 tag && Datum.lt ⟨2011, 1, 1⟩ begruendet && (selberWirtschaftlicherEigentuemer || ueberlasserBestraft)

/-- § 59 Abs 5a: Fristlose Kündigung der Überlassung möglich, wenn der Übernehmer ohne Erlaubnis Ausspielungen anbietet oder Dritte nicht wirksam hindert, der Überlasser eine Frist von
    mindestens 14 Tagen gesetzt hat und die Ausspielungen bis zu deren Ablauf nicht abgestellt wurden. -/
def fristlosKuendbar (tag : Datum) (unerlaubteAusspielungen : Bool) (fristTage : Nat) (fristAbgelaufenOhneAbstellen : Bool) : Bool :=
  novelle2026 tag && unerlaubteAusspielungen && decide (14 ≤ fristTage) && fristAbgelaufenOhneAbstellen

theorem haftungsgrenze_beispiele :
    haftungsgrenzeCent ⟨2027, 1, 1⟩ .erlaubtDurchfuehrung 50000 80000 false false = some 150000 ∧
    haftungsgrenzeCent ⟨2027, 1, 1⟩ .erlaubtAufstellung 0 80000 true false = some 240000 ∧
    haftungsgrenzeCent ⟨2027, 1, 1⟩ .erlaubtDurchfuehrung 50000 80000 false true = none ∧
    haftungsgrenzeCent ⟨2026, 12, 28⟩ .erlaubtDurchfuehrung 50000 80000 false false = none ∧
    haftungsgrenzeCent ⟨2027, 1, 1⟩ .umsatzbeteiligt 50000 80000 false false = none := by
  decide

theorem vermutung_beispiele :
    stillschweigendVermutet ⟨2027, 1, 1⟩ ⟨2011, 1, 2⟩ true false = true ∧
    stillschweigendVermutet ⟨2027, 1, 1⟩ ⟨2011, 1, 1⟩ true false = false ∧
    stillschweigendVermutet ⟨2027, 1, 1⟩ ⟨2012, 1, 1⟩ false true = true ∧
    stillschweigendVermutet ⟨2027, 1, 1⟩ ⟨2012, 1, 1⟩ false false = false ∧
    stillschweigendVermutet ⟨2026, 12, 28⟩ ⟨2012, 1, 1⟩ true true = false := by
  decide

theorem kuendigung_beispiele :
    fristlosKuendbar ⟨2026, 12, 29⟩ true 14 true = true ∧
    fristlosKuendbar ⟨2026, 12, 29⟩ true 13 true = false ∧
    fristlosKuendbar ⟨2026, 12, 29⟩ true 14 false = false ∧
    fristlosKuendbar ⟨2026, 12, 29⟩ false 30 true = false ∧
    fristlosKuendbar ⟨2026, 12, 28⟩ true 14 true = false := by
  decide

/-- Schuldner nach § 57 Abs 2 oder § 58 Abs 2 Z 2, wenn die Person nur durch ihre Handlung beschrieben ist: Vermittler ist sie nach `istVermittlerGSpG`, dann gilt die Rolle `Rolle.vermittler`. -/
def schuldnerVermittler (tag : Datum) (a : Abgabe) (berechtigt automat : Bool) (h : Handlung) : Bool :=
  istVermittlerGSpG tag h && schuldner a berechtigt automat .vermittler

/-- Haftung nach § 59 Abs 4 lit b, wenn die Person nur durch ihre Handlung beschrieben ist. -/
def haftetVermittler (tag : Datum) (automat : Bool) (h : Handlung) : Bool :=
  istVermittlerGSpG tag h && haftet tag automat .vermittler

/-- Befund (VwGH Ro 2022/16/0002; seit 29. Dezember 2026 ohne Auftrag des Veranstalters): Ein Kreditinstitut, das nach dem Vertragsabschluss nur Beträge weiterleitet, ist weder Schuldner
    noch Haftender; der Vermittler, der auf den Abschluss hinwirkt, schuldet ohne Berechtigung und haftet beim Automaten bis 28. Dezember 2026. -/
theorem kreditinstitut_weder_schuldner_noch_haftender :
    (∀ (t : Datum) (a : Abgabe) (b au : Bool), schuldnerVermittler t a b au kreditinstitut = false) ∧
    (∀ (t : Datum) (au : Bool), haftetVermittler t au kreditinstitut = false) ∧
    schuldnerVermittler ⟨2026, 6, 1⟩ .para57 false true vermittlerImSinn = true ∧
    schuldnerVermittler ⟨2026, 6, 1⟩ .para57 true true vermittlerImSinn = false ∧
    haftetVermittler ⟨2026, 6, 1⟩ true vermittlerImSinn = true ∧ haftetVermittler ⟨2026, 6, 1⟩ false vermittlerImSinn = false := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro t a b au; simp [schuldnerVermittler, istVermittlerGSpG, istVermittler, vermittlungVwGH, kreditinstitut]
  · intro t au; simp [haftetVermittler, istVermittlerGSpG, istVermittler, vermittlungVwGH, kreditinstitut]
  all_goals decide

/-- Befund: Wo es einen Konzessionär oder Bewilligungsinhaber gibt, schuldet nur er die Abgabe nach § 57; Vertragspartner, Veranstalter, Vermittler und Eigentümer nicht. -/
theorem mit_berechtigung_nur_berechtigter (automat : Bool) (r : Rolle) :
    schuldner .para57 true automat r = true ↔ (r = .konzessionaer ∨ r = .bewilligungsinhaber) := by
  cases r <;> simp [schuldner]

/-- Befund: Ohne Berechtigungsverhältnis schulden der Vertragspartner, der Veranstalter und der Vermittler zugleich (zur ungeteilten Hand), der Konzessionär und der Bewilligungsinhaber nicht. -/
theorem ohne_berechtigung_mehrere (automat : Bool) :
    schuldner .para57 false automat .vertragspartner = true ∧ schuldner .para57 false automat .veranstalter = true ∧
    schuldner .para57 false automat .vermittler = true ∧ schuldner .para57 false automat .konzessionaer = false ∧
    schuldner .para57 false automat .bewilligungsinhaber = false := by
  simp [schuldner]

/-- Befund: Der wirtschaftliche Eigentümer schuldet nur bei Automaten und nur ohne Berechtigung. -/
theorem eigentuemer_nur_bei_automaten (b a : Bool) :
    schuldner .para57 b a .wirtschaftlicherEigentuemer = true ↔ (b = false ∧ a = true) := by
  cases b <;> cases a <;> simp [schuldner]

/-- Beispiel (Nicht-Leerheit): Beim Wirtshausautomaten ohne Bewilligung schulden der Vertragspartner und der wirtschaftliche Eigentümer; beim bewilligten Automaten nur der Bewilligungsinhaber. -/
theorem automat_schuldner_beispiel :
    schuldner .para57 false true .wirtschaftlicherEigentuemer = true ∧ schuldner .para57 false true .vertragspartner = true ∧
    schuldner .para57 true true .bewilligungsinhaber = true ∧ schuldner .para57 true true .wirtschaftlicherEigentuemer = false ∧
    schuldner .para57 true true .vertragspartner = false := by
  decide

/-- Befund: Die Haftung des Aufstellers und der umsatzbeteiligten Unternehmer (lit b) besteht nur bei Ausspielungen mit Glücksspielautomaten; die des Erlaubenden der Durchführung (lit a) bei
    jeder Ausspielung. -/
theorem haftung_aufsteller_nur_automat (t : Datum) (r : Rolle) (h : r = .erlaubtAufstellung ∨ r = .umsatzbeteiligt) :
    haftet t false r = false ∧ haftet t true r = true := by
  rcases h with h | h <;> simp [haftet, h]

/-- Befund: Gesonderter Veranstalter und Vermittler haften nur noch für Handlungen bis 28. Dezember 2026. -/
theorem haftung_nach_novelle (t : Datum) (au : Bool) (h : novelle2026 t = true) :
    haftet t au .gesondertVeranstalter = false ∧ haftet t au .vermittler = false := by
  simp [haftet, h]

/-- Befund: Wer die Durchführung in seinem Verfügungsbereich erlaubt, haftet immer. -/
theorem haftung_durchfuehrung (t : Datum) (a : Bool) : haftet t a .erlaubtDurchfuehrung = true := by
  simp [haftet]

/-- Befund: Bei § 58 sind der Vertragspartner und der Veranstalter Schuldner, der Vermittler und der Eigentümer nicht. -/
theorem paragraph58_schuldner (b a : Bool) :
    schuldner .para58 b a .vertragspartner = true ∧ schuldner .para58 b a .veranstalter = true ∧
    schuldner .para58 b a .vermittler = false ∧ schuldner .para58 b a .wirtschaftlicherEigentuemer = false := by
  simp [schuldner]

/-- Befund: Ein Schuldner nach § 57 haftet nicht zusätzlich über Abs 4 durch dieselbe Rolle, außer dem Vermittler beim Automaten: Rolle, die Schuldner ist (Abs 2), und Haftung (Abs 4) überschneiden sich nur beim
    Vermittler eines Automaten ohne Berechtigung. -/
theorem schuldner_haftet_nur_vermittler (t : Datum) (a b : Bool) (r : Rolle) (hs : schuldner .para57 b a r = true) (hh : haftet t a r = true) :
    r = .vermittler ∧ b = false ∧ a = true ∧ novelle2026 t = false := by
  cases r <;> cases a <;> cases b <;> simp_all [schuldner, haftet]

/-! ## Entstehung und Fälligkeit -/

/-- Der Monat nach `m` (im Dezember der Jänner des nächsten Jahres). -/
def folgemonat (m : Monat) : Monat := if m % 100 = 12 then m + 89 else m + 1

/-- § 59 Abs 1: Der Monat, in dem die Abgabenschuld entsteht: der Monat der Handlung (Z 2 allgemein). Bei Gewinnspielen nach § 58 Abs 3 entsteht sie mit dem Ende des Kalenderjahres der Veröffentlichung, also im Dezember. -/
def entstehung (jahr monatDerHandlung : Nat) (gewinnspielNachAbs3 : Bool) : Monat :=
  if gewinnspielNachAbs3 then monat jahr 12 else monat jahr monatDerHandlung

/-- § 59 Abs 3: Fällig am 20. des der Entstehung folgenden Kalendermonats; der Wert ist der Monat, der Tag ist immer der 20. -/
def faelligMonat (entstehungsMonat : Monat) : Monat := folgemonat entstehungsMonat

/-- Der Fälligkeitstag, in jedem Fall der 20. -/
def faelligTag : Nat := 20

/-- Befund: Die Fälligkeit liegt immer nach der Entstehung (der Monat ist größer). -/
theorem faelligkeit_nach_entstehung (m : Nat) : m < faelligMonat m := by
  unfold faelligMonat folgemonat
  split <;> omega

/-- Beispiel: Entstehung im Juli 2026 gibt Fälligkeit 20. August 2026; Entstehung im Dezember 2025 gibt 20. Jänner 2026. -/
theorem dezember_springt :
    faelligMonat (monat 2026 7) = monat 2026 8 ∧ faelligMonat (monat 2025 12) = monat 2026 1 := by
  decide

/-- Beispiel: Die Fälligkeit bei Gewinnspielen (§ 58 Abs 3): Veröffentlichung im Mai 2026, Entstehung Ende 2026, Fälligkeit 20. Jänner 2027; bei einer Ausspielung im Mai 2026 ist es der 20. Juni 2026. -/
theorem faelligkeit_gewinnspiel_jaenner :
    faelligMonat (entstehung 2026 5 true) = monat 2027 1 ∧ faelligMonat (entstehung 2026 5 false) = monat 2026 6 := by
  decide

/-- Zusammenfassung der Beispiele zur Fälligkeit. -/
theorem faelligkeit_beispiele :
    faelligTag = 20 ∧ faelligMonat (monat 2026 1) = monat 2026 2 ∧ faelligMonat (monat 2026 11) = monat 2026 12 := by
  decide

/-- Befund (VwGH Ra 2020/17/0009): Die Entstehung hängt nur vom Monat der Handlung ab, nicht davon, ob der Veranstalter etwas eingenommen hat; die Funktion `entstehung` hat keinen Parameter für den Zufluss.
    Beispiel: Dieselbe Handlung im selben Monat entsteht unabhängig davon im selben Monat. (Definitionssatz, ausgewiesen.) -/
theorem entstehung_ohne_zufluss (jahr mon : Nat) : entstehung jahr mon false = monat jahr mon := by
  simp [entstehung]

/-- Grenzfälle: Jede andere Mitwirkung am Zustandekommen genügt allein (§ 59 Abs 5); bis 28. Dezember 2026 haftet, wer gesondert veranstaltet, nur beim Automaten. -/
theorem vermittlung_haftung_grenzfaelle :
    istVermittlerGSpG ⟨2026, 12, 29⟩ { kreditinstitut with mitwirkungAbschluss := true } = true ∧
    haftet ⟨2026, 12, 28⟩ true .gesondertVeranstalter = true ∧ haftet ⟨2026, 12, 28⟩ false .gesondertVeranstalter = false := by
  decide

end AustrianLawLean.GSpG.Abgabenschuld
