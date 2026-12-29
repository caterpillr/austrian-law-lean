import AustrianLawLean.StmkVolksrechteG.GemeindeAbstimmung

/-!
# Steiermärkisches Volksrechtegesetz: die Volksbefragung in der Gemeinde (§§ 155 bis 176)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung am 29. Dezember 2026, CC BY 4.0. Fassung je
Bestimmung: § 155 `LST40009117`, § 156 `LST40009118`, § 157 `LST40021360`, § 158 `LST40009120`, § 160 `LST40009122`, § 161 `LST40009123`,
§ 163 `LST40009125`, § 167 `LST40009129`, § 174 `LST40009136`, § 175 `LST40009137`.

Wortlaut (Auszug):

* § 155 Abs 1: „Volksbefragungen dienen der Erforschung des Willens der Gemeindebürger hinsichtlich künftiger, die Gemeinde betreffende
  politische Entscheidungen und Planungen sowie Fragen der Vollziehung aus dem eigenen Wirkungsbereich der Gemeinde.“
* § 155 Abs 4: „Eine Volksbefragung ist durchzuführen, wenn sie a) von mindestens 10 v.H. oder 10.000 der für die Wahl zum Gemeinderat
  Stimmberechtigten, b) für einen Teil der Gemeinde von mindestens 10 v.H., jedoch nicht weniger als 30 der für die Wahl zum Gemeinderat
  Stimmberechtigten, die im betroffenen Teil der Gemeinde ihren Hauptwohnsitz haben, c) vom Gemeinderat“ verlangt wird.
* § 156 Abs 2: „Der Gegenstand der Volksbefragung ist als Frage möglichst kurz und eindeutig zu formulieren. Eine Gliederung der Frage in mehrere
  Unterfragen ist zulässig. Die Fragen müssen mit ja oder nein oder durch Zustimmung zu einer von mehreren Entscheidungsmöglichkeiten beantwortet
  werden können.“
* § 158 Abs 1: „Der Gemeinderat hat mit Bescheid innerhalb von vier Wochen zu entscheiden, ob der Antrag den Voraussetzungen der §§ 155 Abs.1 und
  3, 156 und 157 entspricht.“
* § 174 Abs 2: „Der Einspruch kann a) von mindestens 20 der zur angefochtenen Volksbefragung Stimmberechtigten, b) bei einer Volksbefragung auf
  Antrag von Gemeindebürgern auch vom Zustellungsbevollmächtigten“ erhoben werden.

## Geltungsbeginn

Nach dem RIS gelten die Dokumente § 155 seit 19. Oktober 1995, § 156 seit 20. Oktober 2010, § 157 seit 1. September 2017, § 158 seit
1. Jänner 1987, § 163 seit 14. Oktober 2005. Die früheren Fassungen von §§ 155 und 156 wurden verglichen (`LST40021609`, `LST40021648`,
`LST40021653`, `LST40021679`): § 156 Abs 2 lautet seit 1. Jänner 1987 gleich. § 155 Abs 4 lit b und § 156 Abs 5 sagten bis 18. Oktober 1995
‚ordentlicher Wohnsitz‘ statt Hauptwohnsitz; § 156 verlangte von 2005 bis 2010 zusätzlich Stimmrechtsbestätigungen (Abs 5a). Die mit `…Ab`
bezeichneten Funktionen geben vor dem jeweils modellierten Tag `none`.

## Lesarten

* **Schwellen:** wie bei der Initiative (`schwelleGemeinde`, `schwelleTeil`).
* **Künftige Fragen der Vollziehung:** § 155 Abs 1 nennt ‚künftige‘ Entscheidungen und Planungen „sowie Fragen der Vollziehung“. Gelesen
  wie im Rechtssatz LVwG 41.18-3300/2016: »sowie künftiger Fragen der Vollziehung«. Die Eingabe `kuenftig` gilt daher auch für
  Vollziehungsfragen. Gegenlesart nach dem bloßen Gesetzeswortlaut: ‚künftig‘ nur für Entscheidungen und Planungen.
* **Mehrere Fragen:** Fragen, die zueinander nicht im Verhältnis von Frage und Unterfrage stehen, sind unzulässig (Anwendung des Rechtssatzes
  VwGH Ra 2017/01/0118).
* **Bauprojekt:** Bei einem Bauprojekt (Eingabe `bauprojekt`) gilt: Sind alle Beschlüsse gefasst und die Bescheide rechtskräftig, ist die Befragung nicht mehr zulässig (LVwG-Rechtssatz, unten).
  Fehlt eines davon, folgt daraus nicht, dass sie zulässig ist.
* **Unterschriften und Zeit:** wie in `StmkVolksrechteG.Volksrechte`. Die Vorlaufzeit der Auflage (§ 160) wird rückwärts gerechnet und
  nicht verschoben.

## Rechtsprechung

VwGH 20. 6. 2017, Ra 2017/01/0118, ECLI:AT:VWGH:2017:RA2017010118.L01: »die Auffassung, ein Antrag auf Durchführung einer Volksbefragung mit zwei Fragen widerspreche § 156 Abs. 2 Steiermärkisches Volksrechtegesetz, weil es sich bei der zweiten Frage nicht um eine Unterfrage handle« besteht zu Recht (Wiedergabe durch den VwGH), ebenso VwGH 27. 9. 2023, Ra 2023/01/0248,
ECLI:AT:VWGH:2023:RA2023010248.L01.

LVwG Steiermark 1. 2. 2017, LVwG 41.18-3300/2016, ECLI:AT:LVWGST:2017:LVwG.41.18.3300.2016: »Daraus folgt, dass eine Volksbefragung über ein Bauprojekt dann nicht mehr zulässig ist, wenn dafür bereits sämtliche, für die Baudurchführung relevanten Beschlüsse durch den Gemeinderat gefasst wurden sowie die erforderlichen, rechtskräftigen Genehmigungsbescheide für das Bauprojekt vorliegen.«

LVwG Steiermark 3. 7. 2023, LVwG 41.16-113/2023, ECLI:AT:LVWGST:2023:LVwG.41.16.113.2023: »Die Frage einer Volksbefragung darf iSd § 156 Abs 2 Steiermärkisches Volksrechtegesetz nicht zum Irrtum führen, dass für Teile der Fragestellung dasselbe Organ zuständig wäre.«

VwGH 22. 10. 2002, 2000/01/0537, ECLI:AT:VWGH:2002:2000010537.X01: »Gemäß § 156 Abs. 4 Stmk VolksrechteG 1986 sind nur die für die Wahl
zum Gemeinderat stimmberechtigten Gemeindebürger antragslegitimiert.« Ebenso VwGH 29. 11. 1989, 88/01/0085,
ECLI:AT:VWGH:1989:1988010085.X01: Auch Zustellungsbevollmächtigter kann nur ein Stimmberechtigter sein. Die Eintragungen und der
Bevollmächtigte in diesem Modul meinen daher stimmberechtigte Personen. VwGH 88/01/0085, ECLI:AT:VWGH:1989:1988010085.X02: Fragen der
Müllbeseitigung gehören zum eigenen Wirkungsbereich (Beispiel zur Wertung `eigenerWirkungsbereich`).

VwGH 24. 10. 2013, 2013/01/0126: Der Stellvertreter kann nicht für den Zustellungsbevollmächtigten Beschwerde an den VwGH erheben (nicht
modelliert). Von diesen Entscheidungen sind die Rechtssätze gelesen, nicht die Entscheidungstexte.

## Befunde

* **Zwei Fragen:** Zwei selbständige Fragen machen den Antrag unzulässig, eine Frage mit Unterfragen nicht (`zwei_fragen_unzulaessig`).
* **Bauprojekt:** Ist bei einem Bauprojekt alles beschlossen und bewilligt, ist der Gegenstand unzulässig, unabhängig von den
  Unterschriften; diese prüft `befragungVerlangt` getrennt (`fertig_genehmigtes_projekt`).
* **Zahl der Unterschriften:** Auf Verlangen des Gemeinderates ist keine einzige Unterschrift nötig (`gemeinderat_braucht_keine_unterschriften`).

## Nicht modelliert

* § 155 Abs 2 (Teile der Gemeinde, nur über die Schwelle), § 156 Abs 3, § 157 Abs 1, 3 Satz 2 und 3 und Abs 4, § 158 Abs 2, § 159 (Verordnung samt Mindestinhalt nach Abs 2),
  § 162, §§ 165 und 166 (Befragungsblatt), § 167 Abs 1 und 3, § 168, §§ 169 bis 173 (Verfahren, Ermittlung, Niederschrift, Verlautbarung),
  § 176 (Beratung und Entscheidung des zuständigen Organs; das Gesetz sagt nicht, dass das Ergebnis es bindet, und das Modell rechnet keine
  Bindung).
* § 156 Abs 2: Das Befragungsblatt wird je Blatt mit einer Antwort gerechnet; mehrere Antworten zu mehreren Unterfragen auf einem Blatt
  bildet `befragungsKuvert` nicht ab.
* § 168: Recht des Zustellungsbevollmächtigten auf Vertrauenspersonen, ohne Rechnung.
* @nicht-modelliert 20000542/p156/abs3: Adressat des Antrags (Gemeinderat).
* @nicht-modelliert 20000542/p156/abs5a: aufgehoben.
* @nicht-modelliert 20000542/p157/abs1: Form der einzelnen Eintragung.
* @nicht-modelliert 20000542/p157/abs4: kostenlose Formulare.
* @nicht-modelliert 20000542/p158/abs2: Zustellung und Anschlag der Entscheidung.
* @nicht-modelliert 20000542/p167/abs1: dieselbe Regel wie § 145 Abs 1 (eindeutiges amtliches Blatt); die Gültigkeit je Blatt ist Eingabe von `befragungsKuvert`.
* @nicht-modelliert 20000542/p167/abs3: Beilagen und Zusätze bleiben ohne Wirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 155 bis 158, 163, 167, 174 und 175 Stmk VolksrechteG (Volksbefragung in der Gemeinde), zwei VwGH- und zwei LVwG-Entscheidungen | `zwei_fragen_unzulaessig`, `fertig_genehmigtes_projekt`, `befragung_schwellen_grenze`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gegenstand und Frage (§§ 155, 156) -/

/-- § 155 Abs 1 und 3 mit LVwG 41.18-3300/2016: künftige Entscheidung, Planung oder Frage der Vollziehung (`kuenftig` gilt für alle drei;
    für die Vollziehung ist das die Lesart des Rechtssatzes, nicht der Gesetzeswortlaut) im eigenen Wirkungsbereich,
    keine Personalfrage oder Wahl; nicht mehr über ein fertig beschlossenes und rechtskräftig bewilligtes Bauprojekt.
    @key 20000542/p155/abs1
    @key 20000542/p155/abs3 -/
def befragungGegenstandZulaessig (kuenftig eigenerWirkungsbereich personenOderWahl bauprojekt alleBeschluesseGefasst
    bescheideRechtskraeftig : Wertung) :
    Wertung :=
  Wertung.und (Wertung.und kuenftig (initiativeGegenstandZulaessig eigenerWirkungsbereich personenOderWahl))
    (Wertung.nicht (Wertung.und bauprojekt (Wertung.und alleBeschluesseGefasst bescheideRechtskraeftig)))

/-- Ist bei einem Bauprojekt alles beschlossen und rechtskräftig bewilligt, ist der Gegenstand unzulässig. -/
theorem fertig_genehmigtes_projekt (k e p : Wertung) : befragungGegenstandZulaessig k e p .ja .ja .ja = .nein := by
  cases k <;> cases e <;> cases p <;> rfl

/-- § 156 Abs 2: die Frage ist kurz und eindeutig, beantwortbar mit ja oder nein oder durch Zustimmung zu einer von mehreren
    Möglichkeiten; mehrere Fragen nur als Unterfragen.
    @key 20000542/p156/abs2 -/
def frageZulaessig (kurzUndEindeutig beantwortbar : Wertung) (selbstaendigeFragen : Nat) : Wertung :=
  Wertung.und (Wertung.und kurzUndEindeutig beantwortbar) (Wertung.ofBool (decide (selbstaendigeFragen = 1)))

/-- Zwei selbständige Fragen sind unzulässig, gleich wie klar sie sind (entfaltet die Definition). -/
theorem zwei_fragen_unzulaessig (k b : Wertung) : frageZulaessig k b 2 = .nein := by
  cases k <;> cases b <;> rfl

/-- Eine Frage (mit beliebigen Unterfragen), kurz, eindeutig und beantwortbar, ist zulässig. -/
example : frageZulaessig .ja .ja 1 = .ja ∧ frageZulaessig .offen .ja 1 = .offen ∧ frageZulaessig .ja .ja 0 = .nein := by decide

/-! ## Unterschriften und Durchführung (§§ 155 Abs 4, 156 Abs 4 bis 6, 157) -/

/-- § 156 Abs 1 und 6 und § 157 Abs 3: der Antrag nennt den Gegenstand und eine Begründung und macht Bevollmächtigten und Stellvertreter
    namhaft; die Listen enthalten Frage, Erklärung und Begründung; für einen Teil der Gemeinde ist der Teil zu bezeichnen (§ 156
    Abs 5 Satz 1).
    @key 20000542/p156/abs1
    @key 20000542/p156/abs6
    @key 20000542/p157/abs3/satz1 -/
def befragungsantragVollstaendig (gegenstand begruendung bevollmaechtigte frageInListe erklaerung begruendungInListe teilbefragung
    teilBezeichnet : Bool) : Bool :=
  gegenstand && begruendung && bevollmaechtigte && frageInListe && erklaerung && begruendungInListe && (!teilbefragung || teilBezeichnet)

/-- § 155 Abs 4 lit a und c, § 156 Abs 4, § 157 Abs 2: hinreichend verlangt, vom Gemeinderat oder mit genug verschiedenen Unterschriften.
    Ob der Gegenstand zulässig ist (§ 155 Abs 1 und 3, `befragungGegenstandZulaessig`) und der Antrag §§ 156, 157 entspricht, ist damit
    nicht gesagt.
    @key 20000542/p155/abs4
    @key 20000542/p156/abs4
    @key 20000542/p157/abs2 -/
def befragungVerlangt (gemeinderat : Bool) (stimmberechtigte : Nat) (eintragungen : List Nat) : Option Bool :=
  if gemeinderat then some true else genugGemeinde stimmberechtigte (unterstuetzungen eintragungen)

/-- § 155 Abs 4 lit b und c, § 156 Abs 5, § 157 Abs 2: dasselbe für einen Teil der Gemeinde.
    @key 20000542/p156/abs5
    @key 20000542/p155/abs2 -/
def befragungTeilVerlangt (gemeinderat : Bool) (stimmberechtigteImTeil : Nat) (eintragungen : List Nat) : Option Bool :=
  if gemeinderat then some true else genugTeil stimmberechtigteImTeil (unterstuetzungen eintragungen)

/-- Auf Verlangen des Gemeinderates braucht es keine Unterschrift (entfaltet die Definition). -/
theorem gemeinderat_braucht_keine_unterschriften (n : Nat) :
    befragungVerlangt true n [] = some true ∧ befragungTeilVerlangt true n [] = some true := by
  simp [befragungVerlangt, befragungTeilVerlangt]

/-- 30 Stimmberechtigte: vier Eintragungen von drei Personen reichen (3 = 10 v.H.), zwei nicht; ein Teil mit 500 braucht 50 verschiedene
    Personen; ohne Bezeichnung des Teils ist ein Teilantrag unvollständig. -/
theorem befragung_schwellen_grenze :
    befragungVerlangt false 30 [1, 2, 3, 1] = some true ∧ befragungVerlangt false 30 [1, 2, 2] = some false ∧
    befragungTeilVerlangt false 500 (List.range 50) = some true ∧ befragungTeilVerlangt false 500 (List.range 49) = some false ∧
    befragungTeilVerlangt false 500 (List.range 49 ++ [0]) = some false ∧
    befragungsantragVollstaendig true true false true true true false false = false ∧
    befragungsantragVollstaendig true true true true true true false false = true ∧
    befragungsantragVollstaendig true true true true true false false false = false ∧
    befragungsantragVollstaendig true true true true true true true false = false ∧
    befragungsantragVollstaendig true true true true true true true true = true := by decide +kernel

/-- § 158 Abs 1: Bescheid des Gemeinderates innerhalb von vier Wochen.
    @key 20000542/p158/abs1/satz1 -/
def befragungEntscheidungRechtzeitig (einbringung bescheid : Datum) : Wertung := binnenBehoerde einbringung 28 bescheid

/-- § 161: zulässiger Tag, wie bei der Volksabstimmung. Die Auflage nach § 160 ist eine eigene Frage (`auflageVorTagRechtzeitig`); eine
    verspätete Auflage macht den Tag nicht unzulässig, sondern ist ein Fehler im Verfahren (§ 175 Abs 3).
    @key 20000542/p161 -/
def befragungstagZulaessig (kundmachung tag : Datum) (feiertag wahltag : Wertung) : Wertung :=
  abstimmungstagStmk kundmachung tag feiertag wahltag

/-- Der 1. Februar 2027 ist der 28. Tag nach dem 4. Jänner; der Sonntag 4. April ist als Befragungstag zulässig, der 11. April nicht. -/
theorem befragung_fristen_grenze :
    befragungEntscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ befragungEntscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    befragungstagZulaessig ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja ∧
    befragungstagZulaessig ⟨2027, 1, 4⟩ ⟨2027, 4, 11⟩ .offen .nein = .nein := by decide +kernel

/-! ## Teilnahme und Antworten (§§ 163, 167) -/

/-- § 163 Abs 1 und 2: stimmberechtigt am Tag der Befragung (Verzeichnis nach § 164 wie bei `teilnahmeGemeinde`), bei einem Teil der
    Gemeinde mit Hauptwohnsitz dort, und noch nicht teilgenommen.
    @key 20000542/p163 -/
def befragungTeilnahme (stimmberechtigtAmTag imVerzeichnis : Wertung) (teilbefragung hauptwohnsitzImTeil bereitsTeilgenommen : Bool) :
    Wertung :=
  Wertung.und (teilnahmeGemeinde stimmberechtigtAmTag imVerzeichnis)
    (Wertung.ofBool ((!teilbefragung || hauptwohnsitzImTeil) && !bereitsTeilgenommen))

/-- § 167 Abs 2: mehrere Befragungsblätter in einem Kuvert; die Antwort ist die Nummer der angekreuzten Möglichkeit (ja/nein: 0 und 1).
    @key 20000542/p167/abs2 -/
def befragungsKuvert (blaetter : List (Option Nat)) : Kuvert Nat := kuvert blaetter

theorem befragung_teilnahme_grenze :
    befragungTeilnahme .ja .ja true false false = .nein ∧ befragungTeilnahme .ja .ja false false false = .ja ∧
    befragungTeilnahme .ja .nein false false false = .offen ∧ befragungTeilnahme .ja .ja true true true = .nein ∧
    befragungTeilnahme .nein .ja false true false = .nein ∧
    befragungsKuvert [some 2, some 2] = .gueltig 2 ∧ befragungsKuvert [some 1, some 2] = .ungueltig := by decide

/-! ## Einspruch (§§ 174, 175) -/

/-- § 174: Einspruch binnen vier Wochen nach der Verlautbarung, von mindestens 20 Stimmberechtigten, bei einer Befragung auf Antrag auch vom
    Zustellungsbevollmächtigten.
    @key 20000542/p174 -/
def befragungEinspruchZulaessig (aufAntrag bevollmaechtigter : Bool) (stimmberechtigte : Nat) (verlautbarung einspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (20 ≤ stimmberechtigte) || (aufAntrag && bevollmaechtigter)))
    (binnen verlautbarung 28 einspruch)

/-- Der Bevollmächtigte kann nur bei einer Befragung auf Antrag allein Einspruch erheben. -/
theorem befragung_einspruch_bevollmaechtigter :
    befragungEinspruchZulaessig true true 0 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    befragungEinspruchZulaessig false true 0 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    befragungEinspruchZulaessig false false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    befragungEinspruchZulaessig false false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-! ## Fassungsgrenzen -/

/-- § 156 Abs 2, gleichlautend seit 1. Jänner 1987. -/
def frageZulaessigAb (stichtag : Datum) (kurzUndEindeutig beantwortbar : Wertung) (selbstaendigeFragen : Nat) : Option Wertung :=
  mitFassung ⟨1987, 1, 1⟩ stichtag (frageZulaessig kurzUndEindeutig beantwortbar selbstaendigeFragen)

/-- § 155 Abs 4 in der Fassung seit 19. Oktober 1995. -/
def befragungVerlangtAb (stichtag : Datum) (gemeinderat : Bool) (stimmberechtigte : Nat) (eintragungen : List Nat) : Option Bool :=
  (mitFassung ⟨1995, 10, 19⟩ stichtag (befragungVerlangt gemeinderat stimmberechtigte eintragungen)).join

theorem befragung_fassung_grenze :
    frageZulaessigAb ⟨1986, 12, 31⟩ .ja .ja 1 = none ∧ frageZulaessigAb ⟨1987, 1, 1⟩ .ja .ja 1 = some .ja ∧
    befragungVerlangtAb ⟨1995, 10, 18⟩ true 100 [] = none ∧ befragungVerlangtAb ⟨1995, 10, 19⟩ true 100 [] = some true := by
  decide +kernel

end AustrianLawLean.StmkVolksrechteG
