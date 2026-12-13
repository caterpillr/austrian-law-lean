import AustrianLawLean.OoeKBBG.Gruppen

/-!
# Betrieb einer Kinderbildungs- und -betreuungseinrichtung in Oberösterreich: Öffnungszeiten, Ferien, Personal, Beitragsfreiheit (§§ 3, 8, 9, 11, 27 Oö. KBBG)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Oö. Kinderbildungs- und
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
* **§ 27 Abs 1a Satz 2:** „Für den verpflichtenden Kindergartenbesuch darf jedenfalls kein Elternbeitrag eingehoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Kinderbildungs- und -betreuungsgesetz"` bei Lvwg, VwGH und VfGH. Zwei Rechtssätze des
Landesverwaltungsgerichts Oberösterreich vom 21. und 27. Mai 2019 (siehe `OoeKBBG/Kindergartenpflicht.lean`) betreffen den Elternbeitrag
(§ 28 Gastbeitrag, § 12, Elternbeitragsverordnung) und sind nicht gelesen; das Modell zu § 27 stützt sich nicht auf sie (offener Punkt). Zu den hier modellierten Bestimmungen keine Rechtsprechung
gefunden; alles hier ist Wortlaut oder Lesart.

## Befunde

* **Bei voller Anwesenheit einer Krabbelstubengruppe in Mindestgröße ist Assistenz nötig (`assistenz_bei_mindestgroesse`):** Die Mindestzahl der Krabbelstubengruppe (6, § 7)
  und die Schwelle der Assistenzkraft (sechstes gleichzeitig anwesendes Kind, § 11 Abs 3 Z 1) fallen zusammen: Sind alle Kinder einer
  Gruppe in Mindestgröße anwesend, ist eine pädagogische Assistenzkraft erforderlich.
* **Ferien höchstens fünf Wochen (`ferien_hoechstens_fuenf`), Lesart:** Mit 47 mindestens geöffneten Wochen bleiben von einem Arbeitsjahr mit
  52 Wochen höchstens fünf Wochen für Ferien (Annahme 2).
* **Randzeiten schließen sich ab einer Kinderzahl aus (`randzeit_grenzen`):** In Krabbelstuben und Horten gibt es Randzeiten nur, wenn regelmäßig
  höchstens drei Kinder anwesend sind, in Kindergärten höchstens fünf, und jede Randzeit ist höchstens eine Stunde lang.
* **Beitragsfreiheit endet um 13:00 Uhr (`beitragsart_beispiele`):** Für Kinder in Krabbelstube und Kindergarten vor dem Schuleintritt ist der
  Besuch bis 13:00 Uhr beitragsfrei, danach gilt der Nachmittagstarif; für den verpflichtenden Kindergartenbesuch darf kein Elternbeitrag
  eingehoben werden. Dort, wo das Gesetz es erlaubt, bei Hort oder nach dem Schuleintritt, steht der angemessene Kostenbeitrag.

**Annahmen:** (1) Zeiten sind Minuten ab Mitternacht; „bis 13:00 Uhr“ schließt 13:00 Uhr nicht ein (ab 13:00 Uhr gilt der Nachmittagstarif,
Satz 2). (2) Ein Arbeitsjahr hat 52 Wochen (Hilfsannahme für den Rechenbefund zu § 8 Abs 2; das Gesetz sagt nur „47 Wochen“). (3) Die
Tagesöffnungszeit des Abs 1 wird nach ihrer Länge beurteilt (Mindestlänge 6 Stunden, bei Horten 5 Stunden): Ein Fenster, das die
Mindestzeit enthält, ist nach dem Wortlaut zulässig, ebenso „eine andere, mindestens gleich lange“.

## Nicht modelliert

* Der Nachweis des geringeren Bedarfs und die Einbindung der Eltern (§ 9 Abs 2 Satz 2); nur die Untergrenze von 20 Stunden steht als Zahl.
* Die Höhe von Nachmittagstarif, Elternbeitrag und Höchstbeitrag (Elternbeitragsverordnung, § 27 Abs 2), Materialbeiträge (Abs 1b),
  Kostenbeitrag bei unbegründet unregelmäßigem Besuch (Abs 1a Satz 1, „ohne Rechtfertigung“) und die Ausnahmen für freie und betriebliche Einrichtungen
  (§ 3 Abs 7 und 8).
* Das Personal im Übrigen (§ 11 Abs 3 Z 2 und 4 bis 6, „erforderliche“ Assistenz- und Integrationskräfte, Qualifikation, § 10) und die Zählung
  „gleichzeitig anwesender“ Kinder im Tagesverlauf.
* Die Regelung der Betreuung ab einer Gruppengröße von Hort und Kindergarten (§ 11 Abs 3 Z 2: keine Zahl im Gesetz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeKBBG.Betrieb

open AustrianLawLean.OoeKBBG.Gruppen

/-! ## Arbeitsjahr und Wochenöffnungszeit (§§ 8, 9) -/

/-- § 8 Abs 2 Satz 1: Genügt die Zahl der geöffneten Wochen pro Arbeitsjahr (mindestens 47)? -/
def wochenGeoeffnetGenuegt (wochen : Nat) : Bool := decide (47 ≤ wochen)

/-- § 8 Abs 2 beidseitig: 47 Wochen genügen, 46 nicht. -/
theorem wochen_grenze : wochenGeoeffnetGenuegt 47 = true ∧ wochenGeoeffnetGenuegt 46 = false := by decide

/-- Befund (Lesart, Annahme 2): Bei 52 Wochen im Arbeitsjahr sind höchstens fünf Wochen Ferien möglich: Wer mehr als fünf Wochen
    schließt, hat keine 47 Wochen geöffnet. -/
theorem ferien_hoechstens_fuenf (geschlossen : Nat) (h : 5 < geschlossen) (hg : geschlossen ≤ 52) :
    wochenGeoeffnetGenuegt (52 - geschlossen) = false := by
  unfold wochenGeoeffnetGenuegt
  simp only [decide_eq_false_iff_not]
  omega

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

/-- § 9 Abs 1: Genügt die Regel-Öffnungszeit: Wochenstunden und Tagesöffnungszeit von `von` bis `bis` (Minuten ab Mitternacht)? -/
def regeloeffnungGenuegt (a : Art) (wochenstunden von bis : Nat) : Bool :=
  decide (a.mindestWochenstunden ≤ wochenstunden) && decide (von + a.mindestTagesminuten ≤ bis)

/-- § 9 Abs 2: Bei nachgewiesenem geringerem Bedarf eine kürzere Öffnung, „mindestens aber 20 Stunden pro Woche“. Gilt die Untergrenze? -/
def kuerzereOeffnungGenuegt (wochenstunden : Nat) : Bool := decide (20 ≤ wochenstunden)

/-- § 9 Abs 1 beidseitig: 30 Stunden bei 7.30 bis 13.30 Uhr genügen für Kindergarten, 29 Stunden oder 7.30 bis 13.29 Uhr nicht; Hort mit
    25 Stunden und 11.30 bis 16.30 Uhr genügt, 24 Stunden nicht. -/
theorem regeloeffnung_grenzen :
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 30 450 810 = true ∧
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 29 450 810 = false ∧
    regeloeffnungGenuegt .krabbelstubeOderKindergarten 30 450 809 = false ∧
    regeloeffnungGenuegt .hort 25 690 990 = true ∧ regeloeffnungGenuegt .hort 24 690 990 = false := by decide

/-- § 9 Abs 2 beidseitig: 20 Stunden genügen, 19 nicht. -/
theorem kuerzere_oeffnung_grenze : kuerzereOeffnungGenuegt 20 = true ∧ kuerzereOeffnungGenuegt 19 = false := by decide

/-- Befund: Ein Fenster, das die gesetzliche Mindestzeit (7.30 bis 13.30 Uhr bzw. 11.30 bis 16.30 Uhr) enthält, ist lang genug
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

/-- § 9 Abs 4 Z 2 und 3: Die höchste Zahl regelmäßig anwesender Kinder, bei der Randzeiten noch festgesetzt werden dürfen: drei in
    Krabbelstuben und Horten, fünf in Kindergärten. -/
def Einrichtung.randzeitKinderHoechst : (kindergarten : Bool) → Nat
  | true => 5
  | false => 3

/-- § 9 Abs 4 Z 2 bis 4: Dürfen Randzeiten festgesetzt werden? In einem Kindergarten (`kindergarten = true`) bei regelmäßig höchstens fünf
    anwesenden Kindern, sonst (Krabbelstube, Hort) bei höchstens drei; jede Randzeit (Frühdienst `frueh` und Spätdienst `spaet`, in
    Minuten) höchstens eine Stunde lang (Z 4). Z 1 (die Mindestöffnungszeit ist Kernzeit) ist nicht modelliert. -/
def randzeitZulaessig (kindergarten : Bool) (regelmaessigAnwesend frueh spaet : Nat) : Bool :=
  decide (regelmaessigAnwesend ≤ Einrichtung.randzeitKinderHoechst kindergarten) && decide (frueh ≤ 60) && decide (spaet ≤ 60)

/-- § 9 Abs 4 beidseitig: Im Kindergarten bei fünf Kindern zulässig, bei sechs nicht; in Krabbelstube oder Hort bei drei zulässig, bei vier
    nicht; eine Stunde Randzeit zulässig, 61 Minuten nicht. -/
theorem randzeit_grenzen :
    randzeitZulaessig true 5 60 60 = true ∧ randzeitZulaessig true 6 60 60 = false ∧
    randzeitZulaessig false 3 60 60 = true ∧ randzeitZulaessig false 4 60 60 = false ∧
    randzeitZulaessig true 5 61 0 = false ∧ randzeitZulaessig true 5 0 61 = false := by decide

/-- Befund: Wo in einer Krabbelstube oder einem Hort Randzeiten zulässig sind, sind sie es auch im Kindergarten bei gleicher Kinderzahl
    und Länge (die Kinderzahlgrenze der Kindergärten ist die größere). -/
theorem randzeit_kindergarten_weiter (n f s : Nat) (h : randzeitZulaessig false n f s = true) :
    randzeitZulaessig true n f s = true := by
  unfold randzeitZulaessig at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨?_, h2⟩, h3⟩
  have := of_decide_eq_true h1
  apply decide_eq_true
  have e1 : Einrichtung.randzeitKinderHoechst false = 3 := rfl
  have e2 : Einrichtung.randzeitKinderHoechst true = 5 := rfl
  rw [e1] at this
  rw [e2]
  omega

/-! ## Personal (§ 11 Abs 3 und 4) -/

/-- § 11 Abs 3 Z 1: In einer Krabbelstubengruppe ist ab dem sechsten gleichzeitig anwesenden Kind eine pädagogische Assistenzkraft nötig. -/
def krabbelstubeBrauchtAssistenz (gleichzeitigAnwesend : Nat) : Bool := decide (6 ≤ gleichzeitigAnwesend)

/-- § 11 Abs 3 Z 3: In einer alterserweiterten Kindergartengruppe ist bei mehr als einem Kind außerhalb des Kindergartenalters eine
    zusätzliche pädagogische Fachkraft nötig. -/
def alterserweitertBrauchtZweiteFachkraft (kinderAusserhalbKindergartenalter : Nat) : Bool :=
  decide (1 < kinderAusserhalbKindergartenalter)

/-- Beidseitig: Krabbelstube mit fünf Kindern ohne, mit sechs Kindern mit Assistenz; alterserweiterte Gruppe mit einem Kind außerhalb
    des Kindergartenalters ohne, mit zwei Kindern mit zweiter Fachkraft. -/
theorem personal_grenzen :
    krabbelstubeBrauchtAssistenz 5 = false ∧ krabbelstubeBrauchtAssistenz 6 = true ∧
    alterserweitertBrauchtZweiteFachkraft 1 = false ∧ alterserweitertBrauchtZweiteFachkraft 2 = true := by decide

/-- Befund: Sind in einer Krabbelstubengruppe alle Kinder der Mindestgröße (`Form.mindest .krabbelstube`, § 7 Abs 1 Z 1, 6 Kinder)
    anwesend, braucht sie eine pädagogische Assistenzkraft. Für jede Anwesenheit ab der Mindestzahl. -/
theorem assistenz_bei_mindestgroesse (n : Nat) (h : Form.mindest .krabbelstube ≤ n) :
    krabbelstubeBrauchtAssistenz n = true := by
  simp only [krabbelstubeBrauchtAssistenz, decide_eq_true_eq]
  unfold Form.mindest at h
  omega

/-! ## Beitragsfreiheit (§ 3 Abs 3a und 3b, § 27 Abs 1a) -/

/-- Welcher Art ist die Einrichtung? -/
inductive Einrichtung where
  | krabbelstube
  | kindergarten
  | hort
  deriving DecidableEq, Repr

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
  deriving DecidableEq, Repr

/-- § 3 Abs 3a und 3b, § 27 Abs 1a Satz 2: Was für einen Zeitraum des Besuchs verlangt werden darf. `vorSchuleintritt`: das Kind ist noch nicht
    schulpflichtig; `abMinute`: der Zeitraum beginnt zu dieser Minute ab Mitternacht (13:00 Uhr = 780); `verpflichtend`: der Zeitraum
    gehört zum verpflichtenden Kindergartenbesuch (§ 3a). -/
def beitragsart (e : Einrichtung) (vorSchuleintritt : Bool) (abMinute : Nat) (verpflichtend : Bool) : Beitragsart :=
  if verpflichtend then .keinElternbeitragWegenPflicht
  else if (e = .krabbelstube ∨ e = .kindergarten) ∧ vorSchuleintritt = true then
    (if abMinute < 780 then .beitragsfrei else .nachmittagstarif)
  else .kostenbeitrag

/-- Beispiele (alle vier Ausgänge, die 13-Uhr-Grenze beidseitig): Kindergartenkind vor dem Schuleintritt um 12:59 Uhr beitragsfrei, um
    13:00 Uhr Nachmittagstarif; im verpflichtenden Besuch kein Elternbeitrag; Hort bzw. Kind nach dem Schuleintritt Kostenbeitrag. -/
theorem beitragsart_beispiele :
    beitragsart .kindergarten true 779 false = .beitragsfrei ∧
    beitragsart .kindergarten true 780 false = .nachmittagstarif ∧
    beitragsart .kindergarten true 780 true = .keinElternbeitragWegenPflicht ∧
    beitragsart .hort true 600 false = .kostenbeitrag ∧
    beitragsart .kindergarten false 600 false = .kostenbeitrag := by decide

/-- Befund (Ausweis, entfaltet die Definition): Im verpflichtenden Kindergartenbesuch wird nie ein Elternbeitrag verlangt, in keiner
    Einrichtung, zu keiner Uhrzeit. -/
theorem pflicht_nie_beitrag (e : Einrichtung) (v : Bool) (m : Nat) :
    beitragsart e v m true = .keinElternbeitragWegenPflicht := by
  simp [beitragsart]

/-- Befund: Vor dem Schuleintritt in Krabbelstube oder Kindergarten wird außerhalb des verpflichtenden Besuchs nie ein „Kostenbeitrag“
    im Sinn des Abs 3b verlangt, sondern nur der Nachmittagstarif ab 13:00 Uhr: bis 12:59 Uhr (Minute 779) beitragsfrei. -/
theorem vor_dreizehn_beitragsfrei (e : Einrichtung) (h : e ≠ .hort) (m : Nat) (hm : m < 780) :
    beitragsart e true m false = .beitragsfrei := by
  cases e <;> simp [beitragsart, hm] at h ⊢

end AustrianLawLean.OoeKBBG.Betrieb
