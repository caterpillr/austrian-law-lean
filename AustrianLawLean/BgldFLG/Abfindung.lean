import AustrianLawLean.Flurverfassung.Abfindung
import AustrianLawLean.Flurverfassung.Fristen
import AustrianLawLean.BgldFLG.Verfahren

/-!
# Burgenländisches Flurverfassungs-Landesgesetz: Abfindung, vorläufige Übernahme, Anträge, Schadenersatz und Pacht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz (Burgenland; Gesetzesnummer 10000082), Gesamtfassung abgerufen am 24. Dezember 2026,
Stammfassung LGBl. Nr. 40/1970. Dokumentnummern: § 15 `LBG12001421`, § 20 `LBG40015840`, § 21 `LBG40009647`,
§ 22 `LBG40009648`, § 26 `LBG40015841`, § 27b `LBG40015842`, § 29 `LBG40009653`.

Wortlaut (Auszug):

* § 15 Abs 2: „Die Parteien können innerhalb von zwei Monaten nach Übernahme der Grundabfindungen Anträge auf Neubewertung
  wegen Wertverminderungen durch Elementarereignisse, die vor der Übernahme entstanden sind, stellen.“
* § 20 Abs 2: „Mit Zustimmung der Partei kann der Abfindungsanspruch ganz oder hinsichtlich bestimmter Grundstücke durch eine
  Geldabfindung abgegolten werden, sofern die Personen, denen an diesen Grundstücken Rechte aus persönlichen Dienstbarkeiten,
  Ausgedings-, verbücherte Vorkaufs- oder Wiederkaufsrechte zustehen, gleichfalls damit einverstanden sind.“
* § 20 Abs 5 Satz 1: „Die Abfindungsansprüche von Miteigentümerinnen und Miteigentümern sind im Verhältnis der Eigentumsanteile
  ganz oder teilweise aufzuteilen, wenn dies dem Zweck des Verfahrens dient und von mindestens einer Miteigentümerin oder einem
  Miteigentümer beantragt wird.“
* § 20 Abs 7 Satz 1: „Grundstücke, die keine land- oder forstwirtschaftlichen Grundstücke sind, und Hofstellen können nur mit
  Zustimmung ihrer Eigentümer der Zusammenlegung unterzogen werden.“
* § 21 Abs 2 Satz 1: „Der Unterschied zwischen dem Abfindungsanspruch nach Abs. 1 und dem Wert der Grundabfindung darf nicht
  mehr als fünf v.H. des Wertes des Abfindungsanspruches betragen und ist in Geld auszugleichen.“
* § 21 Abs 3 letzter Satz: „Unvermeidliche Abweichungen sind bis einschließlich 20 v. H. dieses Verhältnisses zulässig.“
* § 22 Abs 4: „Die Parteianträge nach Abs. 1 sind binnen zwei Monaten nach dem angeordneten Zeitpunkt der Übernahme der
  Grundabfindungen bei der Agrarbehörde zu stellen.“
* § 26 Abs 1 lit e: „mindestens zwei Drittel der nach Köpfen gerechneten Parteien, die Grundabfindungen übernehmen sollen, der
  vorläufigen Übernahme zugestimmt haben; wer keine Erklärung abgibt, hat als zustimmend zu gelten.“
* § 26 Abs 6 Satz 1: „Die Alteigentümer bzw. deren Erben haben den Antrag auf Wertausgleich gemäß Abs. 5 bei der Agrarbehörde
  innerhalb von drei Jahren nach Inkrafttreten der Umwidmung zu stellen.“
* § 27b Abs 1: „War die einer Partei übergebene Abfindung gesetzwidrig, so kann die Partei den Ersatz des dadurch entstandenen
  Schadens innerhalb von vier Wochen ab Eintritt der Rechtskraft des Zusammenlegungsplanes mit Beschwerde an das
  Landesverwaltungsgericht begehren.“
* § 29 Abs 2 Satz 1 und 2: „Der Pächter kann jedoch innerhalb einer Frist von drei Monaten nach Rechtskraft des Bescheides das
  Pachtverhältnis kündigen. Das Pachtverhältnis endet in diesem Fall, wenn nichts anderes vereinbart wird, mit dem laufenden
  Pachtjahre, jedoch frühestens drei Monate nach Kündigung.“

## Geltungsbeginn

Nach RIS „ab“: § 15 seit 22. Oktober 1970; § 29 seit 8. September 1979; § 21 und § 22 seit 9. Juli 1996; § 20, § 26 und § 27b
seit 1. Jänner 2014 (§ 109 Abs 1 Bgld. FLG nennt § 20 Abs 5, § 26 Abs 1 und § 27b Abs 1). Für einen Stichtag davor geben die
Funktionen `offen` oder `none`; frühere Fassungen sind nicht gelesen. Bei § 26 Abs 5 und 6 ist die Grenze 2014 eine
vorsichtige **Lesart**: Die Änderung von 2014 betraf nach § 109 Abs 1 von § 26 nur Abs 1.

## Rechtsprechung

Am 25. Dezember 2026 gesucht: `FlVfLG Bgld 1970 §21` beim Verwaltungsgerichtshof, 37 Treffer in den Rechtssätzen, die zehn
neuesten gelesen. Keiner widerspricht den Rechnungen. Der Rechtssatz zu VwGH 94/07/0145 (14. Mai 1997) betrifft die
Wiederzuweisung von Grundstücken nach § 21 Abs 4 bei Abzug des Grundanteils (nicht modelliert). Die Volltextsuche beim
Verwaltungsgerichtshof nach dem Flächen-Wert-Verhältnis (66 Treffer) behandelt die Grenze von 20 v. H. als höchstzulässige
Abweichung. Zu §§ 15, 20, 22, 26 Abs 5 und 6, 27b und 29 ist keine eigene Abfrage gemacht.

## Lesarten

* **Bergbauberechtigte (Lesart):** Ihre Zustimmung verlangt das Modell auch dort, wo es ohne Zustimmung der Eigentümer geht; der
  Wortlaut hebt nur die der Eigentümer ausdrücklich auf.

* **Geldabfindung ist Ermessen:** „kann … abgegolten werden“; die Zustimmungen sind notwendig, nicht hinreichend.
* **Aufteilung und Vereinigung:** „sind … aufzuteilen“ ist eine Pflicht, wenn beide Voraussetzungen vorliegen; ob die Aufteilung
  dem Zweck des Verfahrens dient, ist eine Wertung.
* **Beschwerde vor Rechtskraft:** Der Wortlaut zählt „ab Eintritt der Rechtskraft“; ein früheres Begehren gibt `offen`.
* **Wertausgleich:** Ersetzt wird der Wertunterschied einer Widmungsänderung für die Fläche, auf der die Alteigentümerin oder der
  Alteigentümer nicht abgefunden wurde. Das Modell rechnet nur mit einer Werterhöhung als Eingabe (`Nat`); ob eine
  Wertminderung auszugleichen ist, lässt „Wertunterschied“ offen und wird nicht gerechnet.
* **Zehn Jahre:** Die Umwidmung liegt „innerhalb von zehn Jahren“, wenn sie spätestens am zehnten Jahrestag der Anordnung
  in Kraft ist.

* **COVID-19 2020 (Lesart):** Berührt eine Frist die Zeit vom 22. März bis 30. April 2020, rechnet das Modell zwei Enden
  (ungehemmt und neu ab 1. Mai 2020) und antwortet dazwischen `offen` (Grundlagen im Kopf von `Flurverfassung.Fristen`).

## Befunde

* **Nur Kopfzahl, Schweigen ist Zustimmung (`uebernahme_nur_schweigende`):** Die vorläufige Übernahme braucht zwei Drittel der
  Köpfe; wer nichts sagt, zählt als Ja, sodass sie auch ohne eine einzige ausdrückliche Zustimmung zulässig sein kann.
* **Kurze Frist für Schadenersatz (`schadenersatz_nach_frist`):** Vier Wochen ab Rechtskraft des Zusammenlegungsplanes, danach nicht
  mehr.
* **Ein Miteigentümer genügt (`aufteilung_ein_antrag_bgld`):** Für die Aufteilung des Abfindungsanspruches reicht der Antrag einer
  einzigen Miteigentümerin oder eines einzigen Miteigentümers.

## Nicht modelliert

* Fristen für Anträge, Begehren und Kündigungen, die vor dem Jahr 2000 beginnen (`Flurverfassung.Fristen.zaehlbar`): Die
  Funktionen antworten dann `none` oder `offen`.
* § 17 (gemeinsame Anlagen, Grundaufbringung, Befreiung bei geringem Vorteil; zur Umlage `AustrianLawLean/Flurverfassung/Umlage.lean`).
* § 20 Abs 1, 3, 4, 6 und 8 (Anspruch auf gleiche Beschaffenheit, Verwendung des Grundes, Niederschrift, Gebäude und Bäume,
  Notariatsakt); § 21 Abs 4 und 5 (Wiederzuweisung, Grundstücke mit besonderem Wert); § 22 Abs 1 bis 3 (Gegenstände und Geldausgleich).
* § 23 bis § 25 (Nachbewertung, Anpassung der Geldausgleichungen, Zusammenlegungsplan), § 27, § 27a und § 28 (Rechtsbeziehungen zu
  Dritten, Ausgleichungen, Belastungen), § 27b Abs 2 und 3 (Schadensberechnung).
* § 29 Abs 1 und 3 (Feststellung der Ersatzgrundstücke, Verträge nach § 1103 ABGB).
* § 31 bis § 45 (Waldzusammenlegung und Flurbereinigung), darunter § 42 Abs 2: Das Flächenausmaß des Wirtschaftswaldes darf
  nur mit Zustimmung der Partei um mehr als 50 vH geändert werden.
* Übergangsbestimmungen: nur § 109 gelesen; anhängige Verfahren sind nicht modelliert.
-/

-- Modultabelle: §§ 15, 20 bis 22, 26, 27b und 29 Bgld. FLG (Abfindung, vorläufige Übernahme, Anträge, Schadenersatz, Pacht) | `uebernahme_nur_schweigende`, `schadenersatz_nach_frist`, `aufteilung_ein_antrag_bgld`

namespace AustrianLawLean.BgldFLG.Abfindung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Abfindung AustrianLawLean.Flurverfassung.Fristen

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-! ## § 20: Geldabfindung, Aufteilung, Vereinigung, Grundstücke außerhalb der Land- und Forstwirtschaft -/

/-- § 20 Abs 2: Geldabfindung statt Grund (Ermessen, `kann`). **Annahme:** Die Zustimmung deckt nach § 20 Abs 4 auch die Höhe und
ist in einer Niederschrift festgehalten. `none` vor dem 1. Jänner 2014. -/
def geldabfindungBgld (stichtag : Datum) (partei rechtsinhaber : Bool) : Option Geldabfindung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then some (geldabfindung false partei rechtsinhaber) else none

/-- § 20 Abs 5 Satz 1: Aufzuteilen, wenn es dem Zweck dient und mindestens eine Miteigentümerin oder ein Miteigentümer es
beantragt. -/
def aufzuteilen (stichtag : Datum) (dientZweck : Wertung) (antraege : Nat) : Wertung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then dientZweck.und (.ofBool (decide (0 < antraege))) else .offen

/-- § 20 Abs 5 Satz 2: Abfindungsansprüche mehrerer Parteien sind zu vereinen, wenn es dem Zweck dient und alle betroffenen
Parteien es begehren. -/
def zuVereinigen (stichtag : Datum) (dientZweck : Wertung) (alleBegehren : Bool) : Wertung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then dientZweck.und (.ofBool alleBegehren) else .offen

/-- § 20 Abs 7: Ob ein Grundstück, das kein land- oder forstwirtschaftliches ist, oder eine Hofstelle in Anspruch genommen werden
darf. `verwendung`: nur für Grenzänderungen und gemeinsame Anlagen kommt die Inanspruchnahme ohne Zustimmung in Betracht
(`fuerGrenzeOderAnlage`), und auch dann nur, wenn keine öffentlichen Interessen entgegenstehen. `bergbauBetroffen` verlangt
daneben die Zustimmung der Bergbauberechtigten. **Annahme:** Ohne Zustimmung geht es nur um das notwendige Ausmaß; das
prüft die Funktion nicht. -/
def nichtLandwirtschaftlichZulaessig (stichtag : Datum) (eigentuemerZustimmt fuerGrenzeOderAnlage : Bool)
    (keinEntgegenstehendesInteresse : Wertung) (bergbauBetroffen bergbauZustimmt : Bool) : Wertung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then
    let grund := if eigentuemerZustimmt then .ja
      else (Wertung.ofBool fuerGrenzeOderAnlage).und keinEntgegenstehendesInteresse
    grund.und (.ofBool (!bergbauBetroffen || bergbauZustimmt))
  else .offen

/-! ## § 21: Geldausgleich und Verhältnis -/

/-- § 21 Abs 2: Der Unterschied ist höchstens fünf Prozent des Anspruches (`anspruch` nach Abs 1, siehe
`AustrianLawLean.Flurverfassung.Abfindung.bemessungsAnspruch`). `offen` vor dem 9. Juli 1996. -/
def unterschiedOk (stichtag : Datum) (anspruch wert : Nat) : Wertung :=
  if gilt ⟨1996, 7, 9⟩ stichtag then .ofBool (unterschiedZulaessig anspruch wert) else .offen

/-- § 21 Abs 3: Verhältnis von Fläche zu Wert mit dem Fünftel für unvermeidliche Abweichungen. -/
def verhaeltnisOk (stichtag : Datum) (flaecheAlt wertAlt flaecheNeu wertNeu : Nat) (unvermeidlich : Wertung) : Option Wertung :=
  if gilt ⟨1996, 7, 9⟩ stichtag then verhaeltnis flaecheAlt wertAlt flaecheNeu wertNeu unvermeidlich else none

/-! ## § 15 und § 22: Anträge binnen zwei Monaten -/

/-- § 15 Abs 2: Antrag auf Neubewertung wegen Elementarereignissen binnen zwei Monaten nach der Übernahme. -/
def neubewertungRechtzeitig (uebernahme antrag : Datum) : Option Wertung :=
  if gilt ⟨1970, 10, 22⟩ uebernahme then antragRechtzeitig uebernahme antrag else none

/-- § 22 Abs 4: Parteianträge auf Geldausgleich (Gegenstände) binnen zwei Monaten nach dem angeordneten Zeitpunkt der
Übernahme. -/
def parteiantragRechtzeitig (uebernahme antrag : Datum) : Option Wertung :=
  if gilt ⟨1996, 7, 9⟩ uebernahme then antragRechtzeitig uebernahme antrag else none

/-! ## § 26: vorläufige Übernahme und Wertausgleich -/

/-- Voraussetzungen der vorläufigen Übernahme nach § 26 Abs 1 lit a bis d. -/
structure Uebernahme where
  /-- Einleitungssatz: Der Plan der gemeinsamen Anlagen ist erlassen. -/
  planErlassen : Bool
  /-- Einleitungssatz: Der Zusammenlegungsplan ist noch nicht in Rechtskraft. -/
  vorRechtskraftDesPlanes : Bool
  /-- lit a: zur zweckmäßigen Bewirtschaftung erforderlich. -/
  erforderlich : Wertung := .offen
  /-- lit b: Besitzstandsausweis und Bewertungsplan sind in Rechtskraft. -/
  ausweisUndPlanRechtskraeftig : Bool
  /-- lit c: Bewirtschaftung der Grundabfindungen ist möglich. -/
  bewirtschaftbar : Wertung := .offen
  /-- lit d: abgesteckt, erläutert, auf Verlangen vorgezeigt, Gelegenheit zur Stellungnahme. -/
  abgestecktUndGehoert : Bool
  /-- lit e: Zustimmende. -/
  zustimmend : Nat
  /-- lit e: Ablehnende. -/
  ablehnend : Nat
  /-- lit e: ohne Erklärung (gelten als zustimmend). -/
  schweigend : Nat

/-- § 26 Abs 1: Die Agrarbehörde kann die vorläufige Übernahme anordnen, wenn alle Voraussetzungen vorliegen (`ja` heißt:
anordnen darf sie). `offen` vor dem 1. Jänner 2014. -/
def uebernahmeZulaessig (stichtag : Datum) (u : Uebernahme) : Wertung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then
    (Wertung.ofBool (u.planErlassen && u.vorRechtskraftDesPlanes)).und (u.erforderlich.und ((Wertung.ofBool u.ausweisUndPlanRechtskraeftig).und (u.bewirtschaftbar.und
      ((Wertung.ofBool u.abgestecktUndGehoert).und
        (.ofBool (AustrianLawLean.Flurverfassung.Zustimmung.zweiDrittelZustimmung u.zustimmend u.ablehnend u.schweigend))))))
  else .offen

/-- Muster: alle Voraussetzungen erfüllt, drei Parteien ohne ausdrückliche Zustimmung. -/
def musterUebernahme : Uebernahme :=
  { planErlassen := true, vorRechtskraftDesPlanes := true, erforderlich := .ja, ausweisUndPlanRechtskraeftig := true, bewirtschaftbar := .ja, abgestecktUndGehoert := true,
    zustimmend := 0, ablehnend := 0, schweigend := 3 }

/-- Schweigen allein genügt (§ 26 Abs 1 lit e). -/
theorem uebernahme_nur_schweigende : uebernahmeZulaessig ⟨2026, 12, 25⟩ musterUebernahme = .ja := by decide

/-- Fehlt die Rechtskraft des Bewertungsplans oder die Absteckung, ist die Übernahme nicht zulässig; gezeigt an
zwei Fällen mit drei Schweigenden. -/
theorem uebernahme_ohne_rechtskraft :
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with erforderlich := .offen, ausweisUndPlanRechtskraeftig := false } = .nein ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with abgestecktUndGehoert := false } = .nein := by decide

/-- § 26 Abs 5: Ob eine Umwidmung in den Zeitraum fällt (zehn Jahre nach Anordnung der vorläufigen Übernahme, sonst nach
Erlassung des Zusammenlegungsplanes `beginn`). -/
def umwidmungImZeitraum (beginn umwidmung : Datum) : Bool :=
  Datum.le beginn umwidmung && Datum.le umwidmung (beginn.plusJahre 10)

/-- § 26 Abs 5 und 6: Wertausgleich in Cent: Werterhöhung je Quadratmeter mal der umgewidmeten Fläche, auf der die
Alteigentümerin oder der Alteigentümer nicht abgefunden wurde; bei verspätetem Antrag oder Umwidmung außerhalb der zehn Jahre
null. `none` für eine Umwidmung vor dem 1. Jänner 2014, für einen Antrag vor der Umwidmung und dann, wenn wegen der Regeln des
Jahres 2020 offen ist, ob der Antrag rechtzeitig war. -/
def wertausgleich (beginn umwidmung antrag : Datum) (erhoehungJeM2 flaeche dortAbgefunden : Nat) : Option Nat :=
  if !gilt ⟨2014, 1, 1⟩ umwidmung || Datum.lt antrag umwidmung then none
  else if !umwidmungImZeitraum beginn umwidmung then some 0
  else match (mitCovid2020 umwidmung fun u => .am (fristendeAvg33 (u.plusJahre 3)).toTag).rechtzeitig antrag.toTag with
    | .ja => some (erhoehungJeM2 * (flaeche - dortAbgefunden))
    | .nein => some 0
    | .offen => none

/-- Wurde die Alteigentümerin oder der Alteigentümer auf der ganzen umgewidmeten Fläche abgefunden, gibt es keinen
Wertausgleich: nie ein positiver Betrag, für alle Tage und Beträge. -/
theorem abgefunden_kein_ausgleich (b u a : Datum) (j f d x : Nat) (h : f ≤ d) (hx : wertausgleich b u a j f d = some x) :
    x = 0 := by
  unfold wertausgleich at hx
  split at hx
  · simp at hx
  · split at hx
    · simpa using hx.symm
    · split at hx
      · simp [Nat.sub_eq_zero_of_le h] at hx; exact hx.symm
      · simpa using hx.symm
      · simp at hx

example : wertausgleich ⟨2016, 3, 1⟩ ⟨2024, 1, 15⟩ ⟨2025, 1, 15⟩ 500 1000 1000 = some 0 := by decide +kernel

example :
    wertausgleich ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ 500 1000 400 = some 300000 ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 1, 7⟩ 500 1000 400 = some 0 ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2024, 1, 15⟩ ⟨2027, 1, 15⟩ 500 1000 400 = some 300000 ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2024, 1, 15⟩ ⟨2027, 1, 16⟩ 500 1000 400 = some 0 ∧
    wertausgleich ⟨2010, 1, 4⟩ ⟨2013, 12, 31⟩ ⟨2016, 1, 4⟩ 500 1000 400 = none ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2017, 4, 18⟩ ⟨2020, 4, 20⟩ 500 1000 400 = some 300000 ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2017, 4, 18⟩ ⟨2020, 6, 1⟩ 500 1000 400 = none ∧
    wertausgleich ⟨2016, 3, 1⟩ ⟨2017, 4, 18⟩ ⟨2023, 5, 3⟩ 500 1000 400 = some 0 := by decide +kernel

/-! ## § 27b: Schadenersatz -/

/-- § 27b Abs 1: Schadenersatz bei gesetzwidriger Abfindung, Beschwerde innerhalb von vier Wochen ab Rechtskraft des
Zusammenlegungsplanes. `none` bei Rechtskraft vor dem 1. Jänner 2014. -/
def schadenersatz (gesetzwidrig : Wertung) (rechtskraft beschwerde : Datum) : Option Wertung :=
  if !gilt ⟨2014, 1, 1⟩ rechtskraft then none
  else if gesetzwidrig == .nein then some .nein
  else some (gesetzwidrig.und (if Datum.lt beschwerde rechtskraft then .offen else vierWochenRechtzeitig rechtskraft beschwerde))

/-- Nach der Frist kein Ersatz, auch wenn die Abfindung sicher gesetzwidrig war: Rechtskraft 1. Juni 2026 (Montag), Ende am
29. Juni 2026. -/
theorem schadenersatz_nach_frist :
    schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧ schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
      schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 5, 29⟩ = some .offen ∧ schadenersatz .ja ⟨2013, 6, 3⟩ ⟨2013, 6, 4⟩ = none := by
  decide +kernel

/-! ## § 29: Pacht und Miete -/

/-- § 29 Abs 2 und 4: Frist zur Kündigung ab Rechtskraft des Bescheides (Pacht drei Monate, Miete ein Monat). `none` vor dem
8. September 1979. -/
def kuendigungsfrist (miete : Bool) (rechtskraft kuendigung : Datum) : Option Wertung :=
  if gilt ⟨1979, 9, 8⟩ rechtskraft then
    some (if Datum.lt kuendigung rechtskraft then .offen
      else kuendigungRechtzeitig (if miete then 1 else 3) rechtskraft kuendigung) else none

/-- § 29 Abs 2 und 4: Ende des Vertrages nach der Kündigung (setzt eine fristgerechte Kündigung voraus, siehe
`kuendigungsfrist`; die Funktion prüft das nicht) (Pacht: laufendes Pachtjahr, frühestens drei Monate; Miete:
maßgebender Zeitraum nach § 1115 ABGB, mindestens ein Monat Restdauer). -/
def vertragsende (miete : Bool) (kuendigung laufendEnde : Datum) (vereinbart : Option Datum) : Option Ende :=
  if gilt ⟨1979, 9, 8⟩ kuendigung then vertragsEnde (if miete then 1 else 3) kuendigung laufendEnde vereinbart else none

/-- Pacht: Kündigung bis drei Monate nach Rechtskraft (2. März 2026, Ende am 2. Juni), Miete nur ein Monat. -/
theorem kuendigung_frist_unterschied :
    kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
      kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧ kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by
  decide +kernel

/-! ## Vergleich und Beispiele -/

/-- § 26 Abs 1: ohne Plan der gemeinsamen Anlagen und nach Rechtskraft des Zusammenlegungsplanes keine Übernahme. -/
example : uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with planErlassen := false } = .nein ∧
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with vorRechtskraftDesPlanes := false } = .nein := by decide

/-- Rechtskraft 21. 12. 2019: das Ende rückt in die Aussetzung 2020; ob der 24. März noch reicht, ist offen. -/
example : kuendigungsfrist false ⟨2019, 12, 21⟩ ⟨2020, 3, 23⟩ = some .ja ∧
    kuendigungsfrist false ⟨2019, 12, 21⟩ ⟨2020, 3, 24⟩ = some .offen ∧
    kuendigungsfrist false ⟨2019, 12, 21⟩ ⟨2020, 8, 4⟩ = some .nein := by decide +kernel

/-- Eine einzige Miteigentümerin genügt für die Aufteilung (§ 20 Abs 5). -/
theorem aufteilung_ein_antrag_bgld : aufzuteilen ⟨2026, 12, 25⟩ .ja 1 = .ja ∧ aufzuteilen ⟨2026, 12, 25⟩ .ja 0 = .nein ∧
    aufzuteilen ⟨2013, 12, 31⟩ .ja 1 = .offen := by decide

example : geldabfindungBgld ⟨2026, 12, 25⟩ true true = some .ermessen ∧ geldabfindungBgld ⟨2026, 12, 25⟩ true false = some .unzulaessig ∧
    geldabfindungBgld ⟨2013, 12, 31⟩ true true = none := by decide

example : zuVereinigen ⟨2026, 12, 25⟩ .ja true = .ja ∧ zuVereinigen ⟨2026, 12, 25⟩ .ja false = .nein ∧
    zuVereinigen ⟨2026, 12, 25⟩ .offen true = .offen := by decide

example : nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ false false .ja false false = .nein ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ false true .ja false false = .ja ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ false true .offen false false = .offen ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ true false .nein true false = .nein ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ true false .nein true true = .ja := by decide

example : unterschiedOk ⟨2026, 12, 25⟩ 1000000 1050000 = .ja ∧ unterschiedOk ⟨2026, 12, 25⟩ 1000000 1050001 = .nein ∧
    unterschiedOk ⟨1996, 7, 8⟩ 1000000 1000000 = .offen ∧
    verhaeltnisOk ⟨2026, 12, 25⟩ 1000 100 1200 100 .ja = some .ja ∧ verhaeltnisOk ⟨1996, 7, 8⟩ 1000 100 1200 100 .ja = none := by
  decide

example : neubewertungRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 9, 7⟩ = some .ja ∧ parteiantragRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 9, 8⟩ = some .nein := by
  decide +kernel

/-! Grenztage und Zweige. -/

example : aufzuteilen ⟨2014, 1, 1⟩ .ja 1 = .ja ∧ aufzuteilen ⟨2013, 12, 31⟩ .ja 1 = .offen := by decide
example : uebernahmeZulaessig ⟨2014, 1, 1⟩ musterUebernahme = .ja ∧ uebernahmeZulaessig ⟨2013, 12, 31⟩ musterUebernahme = .offen := by
  decide
example : neubewertungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ = some .nein := by decide +kernel
example :
    wertausgleich ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ 500 1000 400 = some 300000 ∧
      wertausgleich ⟨2013, 1, 1⟩ ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ 500 1000 400 = none := by decide +kernel

example :
    schadenersatz .ja ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧ schadenersatz .ja ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none ∧
      schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 5, 29⟩ = some .offen ∧ schadenersatz .nein ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .nein ∧
      schadenersatz .offen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .offen := by decide +kernel

example :
    kuendigungsfrist false ⟨1979, 9, 8⟩ ⟨1979, 9, 8⟩ = some .offen ∧ kuendigungsfrist false ⟨1979, 9, 7⟩ ⟨1979, 9, 8⟩ = none ∧
      kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧ kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 2, 27⟩ = some .offen ∧
      kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.BgldFLG.Abfindung
