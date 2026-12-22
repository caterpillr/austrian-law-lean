import AustrianLawLean.OoeKBBG.Gruppen

/-!
# Betrieb einer Kinderbildungs- und -betreuungseinrichtung in Oberösterreich: Öffnungszeiten, Ferien, Personal, Beitragsfreiheit (§§ 3, 8, 9, 11, 27 Oö. KBBG)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 13. Dezember 2026, am 22. Dezember 2026 erneut mit
der Gesamtfassung verglichen (CC BY 4.0). Oö. Kinderbildungs- und
-betreuungsgesetz (Oö. KBBG, Gesetzesnummer 20000460): § 3 (`LOO40024979`, seit 1. September 2024), § 8 (`LOO40024240`, seit
1. September 2023), § 9 (`LOO40024241`, seit 1. September 2023), § 11 (`LOO40027115`, seit 1. September 2026), § 27
(`LOO40024985`, seit 1. September 2024). Spätere Fassungen dieser Paragraphen sind im RIS nicht kundgemacht.

Zitate:
* **§ 3 Abs 3a:** „Die Bildung, Erziehung, Betreuung und Pflege von Kindern in einer Krabbelstube und einem Kindergarten ist bis
  zum Schuleintritt für die Eltern bis 13:00 Uhr beitragsfrei. Ab 13:00 Uhr ist ein Nachmittagstarif zu leisten.“
* **§ 3 Abs 3b:** „Im Übrigen erfolgt die Inanspruchnahme der Kinderbildungs- und -betreuungseinrichtungen oder von Tagesmüttern
  oder Tagesvätern gegen einen angemessenen Kostenbeitrag der Eltern.“
* **§ 8 Abs 2 Satz 1:** „Der Rechtsträger darf entsprechend den jeweiligen örtlichen Bedürfnissen Ferien festlegen, wobei die
  Anzahl der mindestens geöffneten Wochen pro Arbeitsjahr 47 Wochen nicht unterschreiten darf.“
* **§ 8 Abs 2 Satz 2:** „Zur Erreichung dieser Wochenanzahl ist es während der Schulferien gemäß Oö. Schulzeitgesetz 1976 zulässig,
  einrichtungs- bzw. gemeindeübergreifende Angebote zur Verfügung zu stellen.“
* **§ 9 Abs 1:** „Die Wochenöffnungszeit muss für Krabbelstuben- und Kindergartengruppen mindestens 30 Stunden, für Hortgruppen
  mindestens 25 Stunden betragen. Die Tagesöffnungszeit von Krabbelstuben- und Kindergartengruppen muss mindestens von 7.30 Uhr
  bis 13.30 Uhr und von Hortgruppen mindestens von 11.30 Uhr bis 16.30 Uhr festgesetzt sein. Eine andere, mindestens gleich
  lange Öffnungszeit ist zulässig.“
* **§ 9 Abs 2 Satz 1:** „Sofern ein geringerer Bedarf nachgewiesen wird, ist die Festlegung einer kürzeren Wochen- oder
  Tagesöffnungszeit, mindestens aber 20 Stunden pro Woche, zulässig.“
* **§ 9 Abs 4:** „Für jede Kinderbildungs- und -betreuungseinrichtung, in denen Gruppen länger als die Mindestzeit geöffnet haben,
  darf der Rechtsträger die Öffnungszeit in eine Kernzeit und Randzeiten für Frühdienst und/oder Spätdienst unterteilen, wobei
  Folgendes zu beachten ist: 1. Die tägliche Mindestöffnungszeit darf nur als Kernzeit geführt werden. 2. Wenn regelmäßig mehr als
  drei Kinder anwesend sind, dürfen Randzeiten in Krabbelstuben und Horten nicht festgesetzt werden. 3. Wenn regelmäßig mehr als
  fünf Kinder anwesend sind, dürfen Randzeiten in Kindergärten nicht festgesetzt werden. 4. Randzeiten dürfen nicht länger als
  eine Stunde vor Beginn und/oder nach Ende der Kernzeit festgesetzt werden.“
* **§ 11 Abs 3 Z 1 (Tabelle):** „Krabbelstubengruppe eine pädagogische Fachkraft und eine pädagogische Assistenzkraft ab dem
  sechsten gleichzeitig anwesenden Kind“
* **§ 11 Abs 3 Z 3 (Tabelle):** „Alterserweiterte Kindergartengruppe eine pädagogische Fachkraft und bei mehr als einem Kind außerhalb
  des Kindergartenalters eine zusätzliche pädagogische Fachkraft und erforderliche pädagogische Assistenzkräfte“
* **§ 11 Abs 4:** „Der Mindestpersonaleinsatz gemäß Abs. 3 für Kinderbildungs- und -betreuungseinrichtungen gilt jedenfalls für die
  Kernzeit. In Randzeiten (§ 9 Abs. 4) darf vom Mindestpersonaleinsatz insofern abgewichen werden, als in diesen Zeiten keine
  pädagogische Fachkraft anwesend sein muss; die Abweichung ist in der pädagogischen Konzeption zu begründen.“
* **§ 3 Abs 7:** „Abs. 3a - ausgenommen für den Besuch im Rahmen der Erfüllung der Kindergartenpflicht -, 3b, 4 und 6, sowie § 12
  Abs. 1a, 3 bis 5, § 12a Abs. 2 und 3, § 19 Abs. 3 und 4 sowie der 6. Abschnitt gelten nicht für freie Kinderbildungs- und
  -betreuungseinrichtungen.“
* **§ 3 Abs 8:** „Abs. 3b und 4, sowie § 12 Abs. 1a, 3 bis 5, § 12a Abs. 2 und 3, § 19 Abs. 3 und 4 sowie §§ 27 und 28 gelten nicht für
  betriebliche Kinderbildungs- und -betreuungseinrichtungen.“
* **§ 27 Abs 1a Satz 2:** „Für den verpflichtenden Kindergartenbesuch darf jedenfalls kein Elternbeitrag eingehoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Übergangsbestimmungen, in der Gesamtfassung vom 13. Dezember 2026 gelesen: Artikel III zur Novelle LGBl Nr 59/2010,
Artikel XII zur Novelle LGBl Nr 47/2019 (`LOO40019914`), Artikel III zur Novelle LGBl Nr 56/2023 (`LOO40024232`) und Artikel II zur
Novelle LGBl Nr 45/2024 (`LOO40024978`). Außer den Höchstzahlen 23 und 22 (`OoeKBBG/Gruppen.lean`) ändern sie an den Regeln dieses
Pakets nichts.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Kinderbildungs- und -betreuungsgesetz"` bei Lvwg, VwGH und VfGH. Zwei Rechtssätze des
Landesverwaltungsgerichts Oberösterreich vom 21. und 27. Mai 2019 (siehe `OoeKBBG/Kindergartenpflicht.lean`) betreffen den Gastbeitrag
(§§ 12, 15 und 28, Elternbeitragsverordnung); die Rechtssätze wurden am 22. Dezember 2026 gelesen, die Volltexte nicht; das Modell zu § 27 stützt sich nicht auf sie (offener Punkt). Zu den hier modellierten Bestimmungen keine Rechtsprechung
gefunden; alles hier ist Wortlaut oder Lesart.

## Befunde

* **Bei voller Anwesenheit einer Krabbelstubengruppe in Mindestgröße ist Assistenz nötig (ausgewiesen: `assistenz_bei_mindestgroesse`):** Die Mindestzahl
  der Krabbelstubengruppe (6, § 7) und die Schwelle der Assistenzkraft (sechstes gleichzeitig anwesendes Kind, § 11 Abs 3 Z 1) fallen
  zusammen. Der Mindestpersonaleinsatz gilt „jedenfalls für die Kernzeit“ (§ 11 Abs 4).
* **Höchstens fünf Wochen ohne Angebot (ausgewiesen: `ferien_hoechstens_fuenf`), Lesart:** Von einem Arbeitsjahr mit 52 Wochen dürfen höchstens fünf
  Wochen ohne eigenen Betrieb und ohne übergreifendes Ferienangebot bleiben (§ 8 Abs 2; Annahme 2). Die Einrichtung selbst kann länger
  schließen, wenn ein einrichtungs- oder gemeindeübergreifendes Angebot in den Schulferien die Wochen abdeckt.
* **Randzeiten schließen sich ab einer Kinderzahl aus (ausgewiesen: `randzeit_notwendig`):** Randzeiten kommen nur in Betracht, wenn regelmäßig
  höchstens fünf Kinder anwesend sind (in Krabbelstuben und Horten höchstens drei) und jede Randzeit höchstens eine Stunde lang ist.
* **Beitragsfreiheit endet um 13:00 Uhr (ausgewiesen: `beitragsart_beispiele`, `vor_dreizehn_beitragsfrei`):** In nicht freien Einrichtungen ist der
  Besuch von Krabbelstube und Kindergarten vor dem Schuleintritt bis 13:00 Uhr beitragsfrei (vorbehaltlich des § 27 Abs 1a Satz 1); für
  freie Einrichtungen gilt das nur für den Besuch zur Erfüllung der Kindergartenpflicht (§ 3 Abs 7). Weil § 27 für freie und
  betriebliche Einrichtungen nicht gilt, stützt sich die Freiheit des Pflichtbesuchs dort auf § 3 Abs 3a; Pflichtzeit ab 13:00 Uhr ergibt
  dort nach diesem Wortlaut den Nachmittagstarif (§ 3a Abs 3: die Pflicht ist ‚grundsätzlich an Vormittagen‘ zu erfüllen).

**Ältere Fassungen.** Bis 31. August 2024 war nach § 3 Abs 3a (`LOO40024234`) der Besuch beitragsfrei nur für Kinder mit
Hauptwohnsitz in Oberösterreich „ab dem vollendeten 30. Lebensmonat bis zum Schuleintritt für die Eltern bis 13.00 Uhr“. Bis
31. August 2023 gab es nach § 8 Abs 2 (`LOO40019761`) keine Mindestzahl an Wochen: „Die Hauptferien dauern ununterbrochen vier
Wochen. Der Rechtsträger darf aber entsprechend dem Bedarf der Eltern längere oder kürzere Hauptferien festsetzen oder von der
Festsetzung von Hauptferien absehen.“ Beides ist nicht modelliert (`aeltereFassung` bzw. `offen`).

**Annahmen:** (1) Zeiten sind Minuten ab Mitternacht; „bis 13:00 Uhr“ schließt 13:00 Uhr nicht ein (ab 13:00 Uhr gilt der Nachmittagstarif,
Satz 2). (2) Ein Arbeitsjahr hat 52 Wochen (Hilfsannahme für den Rechenbefund zu § 8 Abs 2; das Gesetz sagt nur „47 Wochen“). (3) Die
Tagesöffnungszeit des Abs 1 wird nach ihrer Länge beurteilt (Mindestlänge 6 Stunden, bei Horten 5 Stunden): Ein Fenster, das die
Mindestzeit enthält, ist nach dem Wortlaut zulässig, ebenso „eine andere, mindestens gleich lange“.

## Nicht modelliert

* Die Fassungen vor dem 1. September 2024 (Beitrag) und vor dem 1. September 2023 (Ferien).
* Aufnahme der Kinder, Bewilligung, Aufsicht (§ 25) und die übrige Finanzierung (6. Abschnitt) der Einrichtungen sowie Strafen.
* Der Nachweis des geringeren Bedarfs und die Einbindung der Eltern (§ 9 Abs 2 Satz 2); nur die Untergrenze von 20 Stunden steht als Zahl.
* Die Einleitung und die Z 1 des § 9 Abs 4 (nur bei längerer Öffnung als der Mindestzeit; Mindestöffnungszeit als Kernzeit).
* Die Höhe von Nachmittagstarif, Elternbeitrag und Höchstbeitrag (Elternbeitragsverordnung, § 27 Abs 2), Materialbeiträge (Abs 1b) und
  der Kostenbeitrag bei unbegründet unregelmäßigem Besuch (Abs 1a Satz 1).
* Die Abweichung vom Personal in Randzeiten (§ 11 Abs 4 Satz 2), das Personal im Übrigen (§ 11 Abs 3 Z 2 und 4 bis 6, „erforderliche“
  Assistenz- und Integrationskräfte, Qualifikation, § 10) und die Zählung „gleichzeitig anwesender“ Kinder im Tagesverlauf.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 8, 9, 11, 27 Oö. KBBG | `wochen_grenze`, `regeloeffnung_grenzen`, `randzeit_grenzen`, `personal_grenzen`, `beitragsart_beispiele`

namespace AustrianLawLean.OoeKBBG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OoeKBBG.Gruppen

/-! ## Arbeitsjahr und Wochenöffnungszeit (§§ 8, 9) -/

/-- § 8 Abs 2 (seit 1. September 2023): Sind die mindestens 47 Wochen pro Arbeitsjahr erreicht? `eigene`: Wochen, in denen die Einrichtung selbst geöffnet hat;
    `uebergreifend`: weitere Wochen während der Schulferien, die durch einrichtungs- oder gemeindeübergreifende Angebote abgedeckt sind
    (Satz 2: zulässig zur Erreichung dieser Wochenzahl). `stichtag` ist ein Tag des Arbeitsjahres; vor dem 1. September 2023 galt eine
    andere Fassung ohne Mindestwochenzahl, dann `offen`. Ob die Summe in ein Arbeitsjahr passt, prüft die Funktion nicht. -/
def wochenGeoeffnetGenuegt (stichtag : Datum) (eigene uebergreifend : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2023, 9, 1⟩ then .offen else if 47 ≤ eigene + uebergreifend then .ja else .nein

/-- § 8 Abs 2 beidseitig: 47 Wochen genügen, 46 nicht; 46 eigene Wochen und eine Woche übergreifendes Angebot genügen. Am 31. August
    2023 ist es offen, ab 1. September 2023 gilt die Zahl. -/
theorem wochen_grenze : wochenGeoeffnetGenuegt ⟨2026, 12, 13⟩ 47 0 = .ja ∧ wochenGeoeffnetGenuegt ⟨2026, 12, 13⟩ 46 0 = .nein ∧
    wochenGeoeffnetGenuegt ⟨2026, 12, 13⟩ 46 1 = .ja ∧ wochenGeoeffnetGenuegt ⟨2023, 8, 31⟩ 46 0 = .offen ∧
    wochenGeoeffnetGenuegt ⟨2023, 9, 1⟩ 46 0 = .nein := by decide

/-- Ausgewiesen (Rechnung aus 47 und 52; Lesart, Annahme 2): Bei 52 Wochen im Arbeitsjahr dürfen höchstens fünf Wochen ohne eigenen Betrieb und ohne übergreifendes
    Angebot bleiben. -/
theorem ferien_hoechstens_fuenf (stichtag : Datum) (hs : Datum.lt stichtag ⟨2023, 9, 1⟩ = false) (ohne : Nat) (h : 5 < ohne)
    (eigene uebergreifend : Nat) (hg : eigene + uebergreifend + ohne = 52) :
    wochenGeoeffnetGenuegt stichtag eigene uebergreifend = .nein := by
  have : ¬ 47 ≤ eigene + uebergreifend := by omega
  simp [wochenGeoeffnetGenuegt, hs, this]

/-- Die Art der Gruppe für die Öffnungszeiten (§ 9 Abs 1): Krabbelstuben- und Kindergartengruppen einerseits, Hortgruppen andererseits. -/
inductive Art where
  | krabbelstubeOderKindergarten
  | hort
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 1: Die Mindest-Wochenöffnungszeit in Stunden: 30 für Krabbelstuben- und Kindergartengruppen, 25 für Hortgruppen. -/
def Art.mindestWochenstunden : Art → Nat
  | .krabbelstubeOderKindergarten => 30
  | .hort => 25

/-- § 9 Abs 1 Satz 2 und 3: Die Mindestlänge der Tagesöffnungszeit in Minuten: 7.30 bis 13.30 Uhr (360 Minuten) bzw. 11.30 bis
    16.30 Uhr (300 Minuten; „mindestens gleich lange“ ist zulässig, Annahme 3). -/
def Art.mindestTagesminuten : Art → Nat
  | .krabbelstubeOderKindergarten => 360
  | .hort => 300

/-- § 9 Abs 1: Genügt die Regel-Öffnungszeit: Wochenstunden und Tagesöffnungszeit von `von` bis `bis` (Minuten ab Mitternacht; Werte über 1440 werden nicht abgefangen)? -/
def regeloeffnungGenuegt (a : Art) (wochenstunden von bis : Nat) : Bool :=
  decide (a.mindestWochenstunden ≤ wochenstunden) && decide (von + a.mindestTagesminuten ≤ bis)

/-- § 9 Abs 2: Bei nachgewiesenem geringerem Bedarf eine kürzere Öffnung, „mindestens aber 20 Stunden pro Woche“. Gilt die Untergrenze? Der Nachweis des
    geringeren Bedarfs wird nicht geprüft. -/
def kuerzereOeffnungUeberUntergrenze (wochenstunden : Nat) : Bool := decide (20 ≤ wochenstunden)

/-- § 9 Abs 1 beidseitig: 30 Stunden bei 7.30 bis 13.30 Uhr genügen für Kindergarten, 29 Stunden oder 7.30 bis 13.29 Uhr nicht; Hort mit
    25 Stunden und 11.30 bis 16.30 Uhr genügt, 24 Stunden nicht. -/
theorem regeloeffnung_grenzen :
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 30 450 810 = true ∧
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 29 450 810 = false ∧
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 30 450 809 = false ∧
    regeloeffnungGenuegt .hort 25 690 990 = true ∧ regeloeffnungGenuegt .hort 24 690 990 = false := by decide

/-- § 9 Abs 2 beidseitig: 20 Stunden genügen, 19 nicht. -/
theorem kuerzere_oeffnung_grenze : kuerzereOeffnungUeberUntergrenze 20 = true ∧ kuerzereOeffnungUeberUntergrenze 19 = false := by decide

/-- Ausgewiesen (entfaltet die Definition): Ein Fenster, das die gesetzliche Mindestzeit (7.30 bis 13.30 Uhr bzw. 11.30 bis 16.30 Uhr) enthält, ist lang genug
    (Annahme 3). -/
theorem mindestfenster_genuegt (a : Art) (wochenstunden von bis : Nat) (hw : a.mindestWochenstunden ≤ wochenstunden)
    (hv : von ≤ (match a with | .krabbelstubeOderKindergarten => 450 | .hort => 690))
    (hb : (match a with | .krabbelstubeOderKindergarten => 810 | .hort => 990) ≤ bis) :
    regeloeffnungGenuegt a wochenstunden von bis = true := by
  unfold regeloeffnungGenuegt
  simp only [Bool.and_eq_true]
  refine ⟨decide_eq_true hw, decide_eq_true ?_⟩
  cases a <;> simp only [Art.mindestTagesminuten] at hv hb ⊢ <;> omega

/-! ## Randzeiten (§ 9 Abs 4) -/

/-- Welcher Art ist die Einrichtung? -/
inductive Einrichtung where
  | krabbelstube
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Z 2 und 3: Die höchste Zahl regelmäßig anwesender Kinder, bei der Randzeiten noch festgesetzt werden dürfen: drei in
    Krabbelstuben und Horten, fünf in Kindergärten. -/
def Einrichtung.randzeitKinderHoechst : Einrichtung → Nat
  | .kindergarten => 5
  | .krabbelstube | .hort => 3

/-- § 9 Abs 4 Z 2 bis 4: Greift keines der drei Verbote (Kinderzahl, Länge von Früh- und Spätdienst in Minuten)? `true` heißt nicht schon,
    dass Randzeiten zulässig sind: Abs 4 setzt voraus, dass Gruppen länger als die Mindestzeit geöffnet haben, und nach Z 1 darf die
    tägliche Mindestöffnungszeit nur Kernzeit sein; beides prüft die Funktion nicht. Die eine Stunde der Z 4 wird je Randzeit gelesen
    (Früh- und Spätdienst einzeln, **Lesart**). -/
def randzeitNichtAusgeschlossen (e : Einrichtung) (regelmaessigAnwesend frueh spaet : Nat) : Bool :=
  decide (regelmaessigAnwesend ≤ e.randzeitKinderHoechst) && decide (frueh ≤ 60) && decide (spaet ≤ 60)

/-- Ausgewiesen (entfaltet die Definition): Kein Verbot greift nur bei höchstens fünf regelmäßig anwesenden Kindern und höchstens 60 Minuten je Randzeit, in jeder Art von
    Einrichtung; außerhalb des Kindergartens bei höchstens drei Kindern. -/
theorem randzeit_notwendig (e : Einrichtung) (n f s : Nat) (h : randzeitNichtAusgeschlossen e n f s = true) :
    n ≤ 5 ∧ (e ≠ .kindergarten → n ≤ 3) ∧ f ≤ 60 ∧ s ≤ 60 := by
  unfold randzeitNichtAusgeschlossen at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  cases e <;> simp only [Einrichtung.randzeitKinderHoechst] at h1
  · exact ⟨by omega, fun _ => h1, h2, h3⟩
  · exact ⟨h1, fun hc => absurd rfl hc, h2, h3⟩
  · exact ⟨by omega, fun _ => h1, h2, h3⟩

/-- § 9 Abs 4 beidseitig: Im Kindergarten bei fünf Kindern nicht ausgeschlossen, bei sechs ausgeschlossen; in Krabbelstube oder Hort die
    Grenze bei drei und vier; eine Stunde Randzeit noch, 61 Minuten nicht. -/
theorem randzeit_grenzen :
    randzeitNichtAusgeschlossen .kindergarten 5 60 60 = true ∧ randzeitNichtAusgeschlossen .kindergarten 6 60 60 = false ∧
    randzeitNichtAusgeschlossen .krabbelstube 3 60 60 = true ∧ randzeitNichtAusgeschlossen .krabbelstube 4 60 60 = false ∧
    randzeitNichtAusgeschlossen .hort 3 60 60 = true ∧ randzeitNichtAusgeschlossen .hort 4 60 60 = false ∧
    randzeitNichtAusgeschlossen .kindergarten 5 61 0 = false ∧ randzeitNichtAusgeschlossen .kindergarten 5 0 61 = false := by decide

/-! ## Personal (§ 11 Abs 3 und 4) -/

/-- § 11 Abs 3 Z 1: In einer Krabbelstubengruppe ist in der Kernzeit (§ 11 Abs 4) ab dem sechsten gleichzeitig anwesenden Kind eine
    pädagogische Assistenzkraft nötig. -/
def krabbelstubeBrauchtAssistenz (gleichzeitigAnwesend : Nat) : Bool := decide (6 ≤ gleichzeitigAnwesend)

/-- § 11 Abs 3 Z 3: In einer alterserweiterten Kindergartengruppe ist in der Kernzeit bei mehr als einem Kind außerhalb des
    Kindergartenalters eine zusätzliche pädagogische Fachkraft nötig; in Randzeiten muss keine Fachkraft anwesend sein (§ 11 Abs 4). -/
def alterserweitertBrauchtZweiteFachkraft (kinderAusserhalbKindergartenalter : Nat) : Bool :=
  decide (1 < kinderAusserhalbKindergartenalter)

/-- Beidseitig: Krabbelstube mit fünf Kindern ohne, mit sechs Kindern mit Assistenz; alterserweiterte Gruppe mit einem Kind außerhalb
    des Kindergartenalters ohne, mit zwei Kindern mit zweiter Fachkraft. -/
theorem personal_grenzen :
    krabbelstubeBrauchtAssistenz 5 = false ∧ krabbelstubeBrauchtAssistenz 6 = true ∧
    alterserweitertBrauchtZweiteFachkraft 1 = false ∧ alterserweitertBrauchtZweiteFachkraft 2 = true := by decide

/-- Ausgewiesen (folgt aus den beiden Schwellen 6): Sind in einer Krabbelstubengruppe alle Kinder der Mindestgröße (`Form.mindest .krabbelstube`, § 7 Abs 1 Z 1, 6 Kinder)
    anwesend, braucht sie eine pädagogische Assistenzkraft. Für jede Anwesenheit ab der Mindestzahl. -/
theorem assistenz_bei_mindestgroesse (n : Nat) (h : Form.mindest .krabbelstube ≤ n) :
    krabbelstubeBrauchtAssistenz n = true := by
  simp only [krabbelstubeBrauchtAssistenz, decide_eq_true_eq]
  unfold Form.mindest at h
  omega

/-! ## Beitragsfreiheit (§ 3 Abs 3a, 3b und 7, § 27 Abs 1a) -/

/-- Was die Eltern für einen Zeitraum des Besuchs zahlen. -/
inductive Beitragsart where
  /-- § 3 Abs 3a Satz 1: beitragsfrei (bis 13:00 Uhr, vor dem Schuleintritt, Krabbelstube oder Kindergarten). -/
  | beitragsfrei
  /-- § 3 Abs 3a Satz 2: Nachmittagstarif (ab 13:00 Uhr). -/
  | nachmittagstarif
  /-- § 3 Abs 3b: Inanspruchnahme gegen einen „angemessenen Kostenbeitrag“ der Eltern. -/
  | kostenbeitrag
  /-- § 27 Abs 1a Satz 2: Für den verpflichtenden Kindergartenbesuch darf jedenfalls kein Elternbeitrag eingehoben werden. -/
  | keinElternbeitragWegenPflicht
  /-- § 3 Abs 7: Für freie Einrichtungen gelten Abs 3a (ausgenommen der Besuch zur Erfüllung der Kindergartenpflicht), Abs 3b und der
      6. Abschnitt (§§ 27 und 28) nicht. -/
  | freieEinrichtungNichtGeregelt
  /-- § 3 Abs 8: Für betriebliche Einrichtungen gelten Abs 3b und § 27 nicht; bei Hort oder nach dem Schuleintritt regelt das Gesetz den
      Beitrag deshalb nicht. -/
  | betrieblicheEinrichtungNichtGeregelt
  /-- Die Angaben widersprechen sich: Ein Besuch zur Erfüllung der Kindergartenpflicht (§ 3a Abs 1) setzt ein Kind vor dem
      Schuleintritt in einem Kindergarten voraus (vorzeitiger Schulbesuch nimmt aus). -/
  | widerspruechlicheEingaben
  /-- Stichtag vor dem 1. September 2024: Damals galt eine andere Beitragsfreiheit (ab dem 30. Lebensmonat, nur mit Hauptwohnsitz in
      Oberösterreich), die nicht modelliert ist. -/
  | aeltereFassung
  deriving DecidableEq, Repr

/-- Der Rechtsträger im Sinn des § 3 Abs 7 und 8. -/
inductive Traeger where
  /-- Weder freie noch betriebliche Einrichtung. -/
  | sonstig
  | frei
  | betrieblich
  deriving DecidableEq, Repr

/-- § 3 Abs 3a, 3b, 7 und 8, § 27 Abs 1a Satz 2: Was für einen Zeitpunkt des Besuchs verlangt werden darf. `stichtag`: der Tag des
    Besuchs (vor dem 1. September 2024 `aeltereFassung`); `vorSchuleintritt`: das Kind besucht noch keine Schule; `minute`: Minute ab
    Mitternacht (13:00 Uhr = 780; ein Besuch über 13:00 Uhr hinaus ist davor und danach verschieden zu beurteilen); `verpflichtend`: der
    Besuch dient der Kindergartenpflicht (§ 3a). § 27 Abs 1a gilt nur für Einrichtungen, die weder frei noch betrieblich sind (§ 3 Abs 7
    und 8); bei den anderen folgt das Ergebnis auch für den Pflichtbesuch aus Abs 3a. Widersprechen sich die Angaben (verpflichtend,
    aber kein Kindergarten oder schon in der Schule), ist das Ergebnis `widerspruechlicheEingaben`; Sonderformen nach § 23 sind als
    Einrichtung nicht abgebildet. Der Kostenbeitrag bei unregelmäßigem Besuch ohne Rechtfertigung (§ 27 Abs 1a Satz 1) ist nicht
    abgebildet. -/
def beitragsart (stichtag : Datum) (t : Traeger) (e : Einrichtung) (vorSchuleintritt : Bool) (minute : Nat) (verpflichtend : Bool) :
    Beitragsart :=
  if verpflichtend = true ∧ (e ≠ .kindergarten ∨ vorSchuleintritt = false) then .widerspruechlicheEingaben
  else if Datum.lt stichtag ⟨2024, 9, 1⟩ then .aeltereFassung
  else if t = .sonstig ∧ verpflichtend = true then .keinElternbeitragWegenPflicht
  else if t = .frei ∧ verpflichtend = false then .freieEinrichtungNichtGeregelt
  else if (e = .krabbelstube ∨ e = .kindergarten) ∧ vorSchuleintritt = true then
    (if minute < 780 then .beitragsfrei else .nachmittagstarif)
  else match t with
    | .sonstig => .kostenbeitrag
    | .frei => .freieEinrichtungNichtGeregelt
    | .betrieblich => .betrieblicheEinrichtungNichtGeregelt

/-- Beispiele (alle Ausgänge, die 13-Uhr-Grenze und der 1. September 2024 beidseitig). -/
theorem beitragsart_beispiele :
    beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten true 779 false = .beitragsfrei ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten true 780 false = .nachmittagstarif ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten true 780 true = .keinElternbeitragWegenPflicht ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .hort true 600 false = .kostenbeitrag ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten false 600 false = .kostenbeitrag ∧
    beitragsart ⟨2026, 12, 13⟩ .frei .kindergarten true 600 false = .freieEinrichtungNichtGeregelt ∧
    beitragsart ⟨2026, 12, 13⟩ .frei .kindergarten true 600 true = .beitragsfrei ∧
    beitragsart ⟨2026, 12, 13⟩ .betrieblich .krabbelstube true 600 false = .beitragsfrei ∧
    beitragsart ⟨2026, 12, 13⟩ .betrieblich .kindergarten true 600 true = .beitragsfrei ∧
    beitragsart ⟨2026, 12, 13⟩ .betrieblich .hort true 600 false = .betrieblicheEinrichtungNichtGeregelt ∧
    beitragsart ⟨2024, 8, 31⟩ .sonstig .krabbelstube true 600 false = .aeltereFassung ∧
    beitragsart ⟨2024, 9, 1⟩ .sonstig .krabbelstube true 600 false = .beitragsfrei := by decide

/-- § 3a Abs 1 mit § 27 Abs 1a: Ein ‚verpflichtender‘ Besuch eines Schulkinds, im Hort oder in der Krabbelstube widerspricht sich; das
    Modell nennt dann keinen Beitrag. -/
theorem beitragsart_widerspruch :
    beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten false 840 true = .widerspruechlicheEingaben ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .hort false 840 true = .widerspruechlicheEingaben ∧
    beitragsart ⟨2026, 12, 13⟩ .sonstig .hort true 600 true = .widerspruechlicheEingaben ∧
    beitragsart ⟨2026, 12, 13⟩ .frei .krabbelstube true 600 true = .widerspruechlicheEingaben := by decide

/-- Ausgewiesen (entfaltet die Definition): In einer weder freien noch betrieblichen Einrichtung wird ab dem 1. September 2024 für den
    verpflichtenden Kindergartenbesuch kein Elternbeitrag verlangt (§ 27 Abs 1a Satz 2). -/
theorem pflicht_sonstig_ohne_elternbeitrag (d : Datum) (hd : Datum.lt d ⟨2024, 9, 1⟩ = false) (m : Nat) :
    beitragsart d .sonstig .kindergarten true m true = .keinElternbeitragWegenPflicht := by
  simp [beitragsart, hd]

/-- Gegenfall: Bei freien und betrieblichen Einrichtungen ergibt auch Pflichtzeit ab 13:00 Uhr den Nachmittagstarif. -/
example : beitragsart ⟨2026, 12, 13⟩ .frei .kindergarten true 840 true = .nachmittagstarif ∧
    beitragsart ⟨2026, 12, 13⟩ .betrieblich .kindergarten true 840 true = .nachmittagstarif := by decide

/-- Ausgewiesen (entfaltet die Definition): Ab dem 1. September 2024 ist der Besuch von Krabbelstube oder Kindergarten einer nicht freien
    Einrichtung vor dem Schuleintritt außerhalb der Pflicht bis 12:59 Uhr beitragsfrei. -/
theorem vor_dreizehn_beitragsfrei (d : Datum) (hd : Datum.lt d ⟨2024, 9, 1⟩ = false) (t : Traeger) (ht : t ≠ .frei) (e : Einrichtung)
    (h : e ≠ .hort) (m : Nat) (hm : m < 780) :
    beitragsart d t e true m false = .beitragsfrei := by
  cases e <;> simp [beitragsart, hd, hm, ht] at h ⊢

/-- Beispiel: `ferien_hoechstens_fuenf` mit sechs Wochen ohne Betrieb und Angebot. -/
example : wochenGeoeffnetGenuegt ⟨2026, 12, 13⟩ 46 0 = .nein :=
  ferien_hoechstens_fuenf ⟨2026, 12, 13⟩ (by decide) 6 (by decide) 46 0 rfl

end AustrianLawLean.OoeKBBG.Betrieb
