import AustrianLawLean.AVG.Fristen

/-!
# Waffenverbot (§ 12 WaffG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WaffG 1996 § 12 (`NOR40271900`),
Gesetzesnummer 10006016. Das vorläufige Waffenverbot (§ 13) steht im Modul `WaffG.Vorlaeufig`.

Zitate:
* **§ 12 Abs 1 WaffG:** „Die Behörde hat einem Menschen den Besitz von Waffen und Munition zu verbieten
  (Waffenverbot), wenn bestimmte Tatsachen die Annahme rechtfertigen, daß dieser Mensch durch
  mißbräuchliches Verwenden von Waffen Leben, Gesundheit oder Freiheit von Menschen oder fremdes
  Eigentum gefährden könnte.“
* **§ 12 Abs 1a WaffG:** „Bestimmte Tatsachen im Sinne des Abs. 1 liegen jedenfalls bei einer
  Verurteilung 1. wegen einer unter Anwendung oder Androhung von Gewalt begangenen oder mit
  Gemeingefahr verbundenen vorsätzlichen gerichtlich strafbaren Handlung, die mit mehr als drei Jahren
  Freiheitsstrafe bedroht ist, 2. wegen einer gerichtlich strafbaren Handlung gemäß §§ 99, 105 bis
  107c und 109 des Strafgesetzbuches (StGB), BGBl. Nr. 60/1974, sofern diese im sozialen Nahraum
  begangen wurde, 3. wegen Menschenhandels gemäß § 104a StGB, 4. wegen einer gerichtlich strafbaren
  Handlung gegen die sexuelle Integrität und Selbstbestimmung (Zehnter Abschnitt des StGB), 5. wegen
  Hochverrats und anderer gerichtlich strafbarer Angriffe gegen den Staat (Vierzehnter Abschnitt des
  StGB), 6. wegen einer gerichtlich strafbaren Handlung gegen den öffentlichen Frieden (Zwanzigster
  Abschnitt des StGB), 7. wegen eines Angriffes auf oberste Staatsorgane (Fünfzehnter Abschnitt des
  StGB) oder 8. nach dem Verbotsgesetz 1947, StGBl. Nr. 13/1945, vor. Dies gilt auch, wenn diese
  bereits getilgt ist, sofern auf eine Freiheitsstrafe von mindestens 18 Monaten erkannt wurde.“
* **§ 12 Abs 3 WaffG:** „Eine Beschwerde gegen ein Waffenverbot hat keine aufschiebende Wirkung. Mit
  dem Eintritt der Rechtskraft des Waffenverbotes gelten 1. die sichergestellten Waffen und Munition
  als verfallen; 2. die im Abs. 2 Z 2 angeführten Urkunden als entzogen.“
* **§ 12 Abs 4 WaffG:** „Die Behörde hat dem Betroffenen auf Antrag für die verfallenen Waffen und
  verfallene Munition, soweit er deren rechtmäßigen Erwerb glaubhaft macht, mittels Bescheides eine
  angemessene Entschädigung zuzuerkennen. Ein solcher Antrag ist binnen einem Jahr ab Eintritt der
  Rechtskraft des Verbotes nach Abs. 1 zu stellen.“
* **§ 12 Abs 5 WaffG:** „Die gemäß Abs. 2 sichergestellten Waffen und Munition gelten trotz eines
  rechtmäßig verhängten Waffenverbotes nicht als verfallen, 1. wenn das ordentliche Gericht, dem sie
  anläßlich eines Strafverfahrens vorgelegt worden sind, ihre Ausfolgung an deren Eigentümer verfügt
  oder 2. wenn jemand anderer als der Betroffene binnen sechs Monaten, vom Zeitpunkt der
  Sicherstellung an gerechnet, der Behörde das Eigentum an diesen Gegenständen glaubhaft macht und
  dieser Eigentümer die Gegenstände besitzen darf.“
* **§ 12 Abs 7 WaffG:** „Ein Waffenverbot ist von der Behörde, die dieses Verbot erlassen hat, auf
  Antrag oder von Amts wegen aufzuheben, wenn die Gründe für seine Erlassung weggefallen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "WaffG §12" --gericht Vwgh` (die ersten zehn Treffer gesichtet).
* **VwGH Ra 2025/03/0101** (ECLI:AT:VWGH:2026:RA2025030101.L01): Der Gesetzgeber hat mit der Änderung
  des § 12 Abs 1a WaffG durch BGBl. I Nr. 56/2025 „die unwiderlegbare Rechtsvermutung aufgestellt“,
  dass bei einer „ungetilgten (oder ab einer bestimmten Strafhöhe auch getilgten) Verurteilung“
  wegen einer gerichtlich strafbaren Handlung nach dem Zehnten Abschnitt des StGB die Annahme
  gerechtfertigt ist, der Betroffene könnte durch missbräuchliches Verwenden von Waffen Leben,
  Gesundheit oder Freiheit von Menschen oder fremdes Eigentum gefährden. Das Modell gibt den Katalog
  deshalb als „jedenfalls bestimmte Tatsache“ aus (nicht als bloßes Indiz).
* **VwGH Ra 2023/03/0094** (ECLI:AT:VWGH:2023:RA2023030094.L03): Ob der Betroffene aktuell eine Waffe
  besitzt, ist für die Verhängung des Waffenverbots „nicht entscheidend“; vorausgesetzt wird eine
  Prognose. Das Modell fragt nicht nach dem Waffenbesitz.
* **VwGH Ro 2026/03/0016** (ECLI:AT:VWGH:2026:RO2026030016.J01): Ein Waffenverbot nach § 12 Abs 1 ist
  „aufgrund des gesetzlichen Ausschlusses der aufschiebenden Wirkung einer Beschwerde nach § 12 Abs. 3
  WaffG ungeachtet einer noch fehlenden Rechtskraft sofort zu vollziehen“.
* **VwGH Ra 2026/03/0044** (27. Oktober 2026, ECLI:AT:VWGH:2026:RA2026030044.L02 und .L03, § 12 Abs 3 und 4),
  L02: „Ebenfalls mit diesem Zeitpunkt [der Rechtskraft des Waffenverbots] gelten die in § 12 Abs 2 Z 2 WaffG
  1996 angeführten Urkunden, also iW Waffenpass und Waffenbesitzkarte, entzogen.“ Und: „in diesem Zeitpunkt
  (Rechtskraft des Waffenverbots) [läuft] die in § 12 Abs 4 letzter Satz WaffG 1996 normierte Frist für die
  Antragstellung auf Entschädigung“; L03: Es könne nicht gesagt werden, „dass die in § 12 Abs 4 WaffG 1996
  normierte Jahresfrist für die Einbringung eines Entschädigungsantrages angesichts der verfassungsrechtlichen
  Eigentumsgarantie in Art 5 StGG und Art 1 des ersten Zusatzprotokolls zur MRK zu kurz bemessen wäre“. Das
  bestätigt das Modell: Der Entschädigungsantrag ist ab Rechtskraft binnen einem Jahr zu stellen
  (`entschaedigung_ein_jahr`), der Verfall tritt mit der Rechtskraft ein.

## Befunde

* **Der Katalog des Abs 1a ist nur ein „jedenfalls“ (`sonstiges_nicht_jedenfalls`):** Für andere
  Verurteilungen sagt das Modell nicht „kein Waffenverbot“, sondern „nicht jedenfalls“; die Prognose
  nach Abs 1 bleibt (Parameter `Lage.prognose`).
* **Getilgt nur ab 18 Monaten (`getilgt_nur_ab_18_monaten`):** Eine getilgte Verurteilung begründet die
  bestimmte Tatsache nur, wenn auf mindestens 18 Monate Freiheitsstrafe erkannt wurde.
* **Z 2 nur im sozialen Nahraum (`z2_nur_im_naheraum`).**
* **Einjahresfrist für die Entschädigung (`entschaedigung_ein_jahr`):** Der Antrag ist binnen einem Jahr
  ab Rechtskraft zu stellen. Das WaffG enthält keine Sonderregel zur Fristberechnung; das Modell wendet
  § 32 und § 33 Abs 2 AVG an (Fristende am Samstag verschiebt sich auf Montag; Kalender als
  Parameter). § 33 Abs 2 AVG gilt nur für verfahrensrechtliche Fristen. Für **materiellrechtliche**
  Fristen wendet der VwGH stattdessen Art 5 des Europäischen Übereinkommens über die Berechnung von
  Fristen (BGBl. Nr. 254/1983, `NOR12010626`) an: „Fällt jedoch der dies ad quem einer Frist, vor
  deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder
  einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß
  sie den nächstfolgenden Werktag einschließt“ (VwGH 18. 5. 1995, 95/18/0850 und 14. 12. 1995,
  95/18/0786, jeweils zu einer Antragsfrist des Aufenthaltsgesetzes; VwGH 4. 7. 1989, 88/08/0089:
  Übereinkommen „unmittelbar anwendbar“). Beide Wege führen zur Verschiebung auf den nächsten Werktag.
  Ob die Fristen des Abs 4 und des Abs 5 Z 2 verfahrensrechtlich oder materiellrechtlich sind, wurde
  nicht entschieden und ist für das Ergebnis egal. (Analogie: Die Entscheidungen betreffen andere
  Gesetze; ob die Fristen des § 12 Abs 4 und 5 verfahrens- oder materiellrechtlich sind, hat der VwGH zu § 12 WaffG
  nicht entschieden; Ra 2026/03/0044 setzt die Jahresfrist ab Rechtskraft nur voraus.)
* **Verfall nur ohne Ausnahme (`verfall_nur_ohne_ausnahme`):** Waffen verfallen mit der Rechtskraft,
  außer das Gericht verfügt die Ausfolgung an den Eigentümer oder ein Dritter macht binnen sechs Monaten
  sein Eigentum glaubhaft und darf die Gegenstände besitzen.

## Nicht modelliert

* Die Prognose nach Abs 1 (Parameter), die Zuordnung einer Tat zu den Gruppen des Katalogs und was
  „sozialer Nahraum“ ist (Parameter), „vorsätzlich“ und die Strafdrohung von mehr als drei Jahren
  (Z 1: Parameter der Kategorie).
* Die Sicherstellung (Abs 2), die Höhe der Entschädigung (Abs 4 Satz 1), die Übermittlung an Jagdbehörde
  und Dienstbehörde (Abs 6), die örtliche Zuständigkeit (Abs 8), die Aufhebung nach Abs 7 (Parameter).
* Die Fassung vor BGBl. I Nr. 56/2025 (Vergleich nicht angestellt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WaffG.Waffenverbot

open AVG.Fristen

/-- Gruppe des Katalogs in § 12 Abs 1a WaffG, in die die Verurteilung fällt. -/
inductive Kategorie where
  /-- Z 1: unter Anwendung oder Androhung von Gewalt oder mit Gemeingefahr begangene vorsätzliche
      Straftat, die mit mehr als drei Jahren Freiheitsstrafe bedroht ist. -/
  | z1GewaltOderGemeingefahr
  /-- Z 2: §§ 99, 105 bis 107c und 109 StGB, sofern im sozialen Nahraum begangen. -/
  | z2Nahraum
  /-- Z 3: Menschenhandel (§ 104a StGB). -/
  | z3Menschenhandel
  /-- Z 4: gegen die sexuelle Integrität und Selbstbestimmung (Zehnter Abschnitt). -/
  | z4Sexuell
  /-- Z 5: Hochverrat und andere Angriffe gegen den Staat (Vierzehnter Abschnitt). -/
  | z5Staat
  /-- Z 6: gegen den öffentlichen Frieden (Zwanzigster Abschnitt). -/
  | z6OeffentlicherFrieden
  /-- Z 7: Angriff auf oberste Staatsorgane (Fünfzehnter Abschnitt). -/
  | z7StaatsOrgane
  /-- Z 8: nach dem Verbotsgesetz 1947. -/
  | z8Verbotsgesetz
  /-- Keine Gruppe des Katalogs. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Eine Verurteilung. -/
structure Verurteilung where
  /-- Gruppe des Katalogs (Parameter des Aufrufers). -/
  kategorie : Kategorie
  /-- Bei Z 2: im sozialen Nahraum begangen? -/
  nahraum : Bool := false
  /-- Ist die Verurteilung bereits getilgt? -/
  getilgt : Bool := false
  /-- Verhängte Freiheitsstrafe in Monaten (0, wenn keine). -/
  freiheitsstrafeMonate : Nat := 0
  deriving DecidableEq, Repr

/-- § 12 Abs 1a WaffG: Liegt „jedenfalls“ eine bestimmte Tatsache vor? Gilt auch für eine getilgte
    Verurteilung, sofern auf mindestens 18 Monate Freiheitsstrafe erkannt wurde. `false` heißt nicht
    „kein Waffenverbot“, sondern nur „nicht jedenfalls“ (die Prognose nach Abs 1 bleibt). -/
def jedenfallsBestimmteTatsache (v : Verurteilung) : Bool :=
  (match v.kategorie with
    | .z2Nahraum => v.nahraum
    | .sonstiges => false
    | _ => true)
  && (!v.getilgt || decide (18 ≤ v.freiheitsstrafeMonate))

/-- § 12 Abs 1 WaffG: Die Behörde hat das Waffenverbot zu verhängen, wenn bestimmte Tatsachen die
    Annahme rechtfertigen. `prognose` ist der Parameter für die Annahme im Einzelfall (unbestimmter
    Begriff); eine Verurteilung nach Abs 1a genügt jedenfalls. -/
def mussVerbieten (prognose : Bool) (vs : List Verurteilung) : Bool :=
  prognose || vs.any jedenfallsBestimmteTatsache

/-- § 12 Abs 4 Satz 2 WaffG: Der Entschädigungsantrag ist binnen einem Jahr ab Rechtskraft zu
    stellen (Frist nach AVG, Kalender als Parameter; ob § 33 Abs 2 AVG oder Art 5 des Europäischen
    Übereinkommens über die Berechnung von Fristen gilt, das Ergebnis ist dasselbe, siehe Befunde). -/
def entschaedigungRechtzeitig (k : Kalender) (rechtskraft : Datum) (antrag : Tag) : Bool :=
  decide (antrag ≤ fristEndeMonate k rechtskraft 12)

/-- § 12 Abs 5 Z 2 WaffG: Frist für einen Dritten, sein Eigentum glaubhaft zu machen: sechs Monate
    ab der Sicherstellung (Frist nach AVG; ob § 33 Abs 2 AVG oder Art 5 des Europäischen Übereinkommens
    über die Berechnung von Fristen gilt, das Ergebnis ist dasselbe, siehe Befunde). -/
def eigentumsfristEnde (k : Kalender) (sicherstellung : Datum) : Tag :=
  fristEndeMonate k sicherstellung 6

/-- § 12 Abs 3 und 5 WaffG: Die sichergestellten Waffen verfallen, wenn das Verbot rechtskräftig ist
    und weder das Gericht die Ausfolgung an den Eigentümer verfügt hat (Z 1) noch ein anderer
    Eigentümer rechtzeitig sein Eigentum glaubhaft gemacht hat und die Gegenstände besitzen darf
    (Z 2). -/
def verfallen (rechtskraft gerichtAusfolgung dritterEigentuemer : Bool) : Bool :=
  rechtskraft && !gerichtAusfolgung && !dritterEigentuemer

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    jedenfallsBestimmteTatsache { kategorie := .z4Sexuell } = true ∧
    jedenfallsBestimmteTatsache { kategorie := .z2Nahraum, nahraum := true } = true ∧
    jedenfallsBestimmteTatsache { kategorie := .z2Nahraum } = false ∧
    jedenfallsBestimmteTatsache { kategorie := .sonstiges } = false ∧
    jedenfallsBestimmteTatsache ⟨.z1GewaltOderGemeingefahr, false, true, 17⟩ = false ∧
    jedenfallsBestimmteTatsache ⟨.z1GewaltOderGemeingefahr, false, true, 18⟩ = true ∧
    mussVerbieten false [{ kategorie := .z3Menschenhandel }] = true ∧
    mussVerbieten true [] = true ∧ mussVerbieten false [{ kategorie := .sonstiges }] = false ∧
    verfallen true false false = true ∧ verfallen false false false = false ∧
    verfallen true true false = false ∧ verfallen true false true = false := by
  decide

/-- Beispiel (§ 33 Abs 2 AVG oder Art 5 des Übereinkommens: gleiches Ergebnis): Rechtskraft am 10. März 2026; der Antrag am
    10. März 2027 (ein Jahr später, Mittwoch) ist rechtzeitig, der am 11. März 2027 nicht.
    Sicherstellung am 4. Dezember 2026: Eigentumsfrist bis 4. Juni 2027 (ein Freitag). Bei Rechtskraft
    am Freitag, dem 6. März 2026, fiele das rechnerische Fristende auf Samstag, den 6. März 2027; nach
    § 33 Abs 2 AVG (verfahrensrechtliche Frist) und ebenso nach Art 5 des Übereinkommens
    (materiellrechtliche Frist) ist der Antrag am Montag, dem 8. März 2027, noch rechtzeitig. -/
theorem entschaedigung_ein_jahr :
    entschaedigungRechtzeitig kalender2026 ⟨2026, 3, 10⟩ (tagNr 2027 3 10) = true ∧
    entschaedigungRechtzeitig kalender2026 ⟨2026, 3, 10⟩ (tagNr 2027 3 11) = false ∧
    eigentumsfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 6 4 ∧
    (plusMonate ⟨2026, 3, 6⟩ 12).toTag = tagNr 2027 3 6 ∧
    wtNr (tagNr 2027 3 6) = 5 ∧
    entschaedigungRechtzeitig kalender2026 ⟨2026, 3, 6⟩ (tagNr 2027 3 8) = true := by
  decide

/-- Befund: Eine getilgte Verurteilung begründet die bestimmte Tatsache nur ab 18 Monaten
    Freiheitsstrafe. -/
theorem getilgt_nur_ab_18_monaten (k : Kategorie) (n : Bool) (m : Nat)
    (h : jedenfallsBestimmteTatsache ⟨k, n, true, m⟩ = true) : 18 ≤ m := by
  simp [jedenfallsBestimmteTatsache] at h
  exact h.2

/-- Befund: Z 2 gilt nur im sozialen Nahraum. -/
theorem z2_nur_im_naheraum (g : Bool) (m : Nat)
    (h : jedenfallsBestimmteTatsache ⟨.z2Nahraum, false, g, m⟩ = true) : False := by
  simp [jedenfallsBestimmteTatsache] at h

/-- Befund: Für Verurteilungen außerhalb des Katalogs gibt es keine „jedenfalls“-Tatsache; ein
    Waffenverbot ist damit nicht ausgeschlossen (dann entscheidet die Prognose). -/
theorem sonstiges_nicht_jedenfalls (n g : Bool) (m : Nat) :
    jedenfallsBestimmteTatsache ⟨.sonstiges, n, g, m⟩ = false := by
  simp [jedenfallsBestimmteTatsache]

/-- Befund: Mit der Prognose ist das Verbot immer zu verhängen, unabhängig von den Verurteilungen;
    ohne Prognose braucht es mindestens eine Katalog-Verurteilung. -/
theorem verbot_ohne_prognose_braucht_katalog (vs : List Verurteilung)
    (h : mussVerbieten false vs = true) : ∃ v ∈ vs, jedenfallsBestimmteTatsache v = true := by
  simp [mussVerbieten] at h
  exact h

/-- Befund: Die Waffen verfallen nur nach Rechtskraft und ohne Ausnahme nach Abs 5. -/
theorem verfall_nur_ohne_ausnahme (r g d : Bool) (h : verfallen r g d = true) :
    r = true ∧ g = false ∧ d = false := by
  cases r <;> cases g <;> cases d <;> simp_all [verfallen]

end AustrianLawLean.WaffG.Waffenverbot
