import AustrianLawLean.ArbVG.SeGeltung208
import AustrianLawLean.Grundlagen.Datum

/-!
# Europäische Gesellschaft: Aufforderung und Sitze im besonderen Verhandlungsgremium (§§ 215 und 216 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 215 (`NOR40053868`), § 216 (`NOR40053869`). Beide gelten seit 8. Oktober 2004 (§ 272 Abs 16 ArbVG).

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 215 ArbVG** (`NOR40053868`):
  * § 215 Abs 1: „Das besondere Verhandlungsgremium ist auf Grund einer schriftlichen Aufforderung der zuständigen Leitungs- oder Verwaltungsorgane der beteiligten Gesellschaften an die Vertreter der Arbeitnehmer oder an die Arbeitnehmer – nach Maßgabe des jeweils anzuwendenden Rechts – in diesen Gesellschaften sowie in den betroffenen Tochtergesellschaften und betroffenen Betrieben zu errichten.“
  * § 215 Abs 2: „Die Aufforderung gemäß Abs. 1 hat unmittelbar nach der Offenlegung des Verschmelzungsplanes oder des Gründungsplanes für eine Holdinggesellschaft oder nach der Vereinbarung eines Planes zur Gründung einer Tochtergesellschaft oder zur Umwandlung in eine Europäische Gesellschaft zu erfolgen.“
  * § 215 Abs 3: „Der Aufforderung gemäß Abs. 1 sind Informationen anzuschließen über“
  * § 215 Abs 3 Z 1: „die geplante Gründung der Europäischen Gesellschaft und den Verfahrensverlauf bis zu deren Eintragung,“
  * § 215 Abs 3 Z 2: „die Identität und Struktur der beteiligten Gesellschaften einschließlich deren Tochtergesellschaften und Betriebe, der betroffenen Tochtergesellschaften und der betroffenen Betriebe, jeweils einschließlich deren Verteilung auf die Mitgliedstaaten,“
  * § 215 Abs 3 Z 3: „die Zahl der in diesen Gesellschaften und Betrieben jeweils beschäftigten Arbeitnehmer und die Gesamtzahl der in den beteiligten Gesellschaften, betroffenen Tochtergesellschaften und betroffenen Betriebe beschäftigten Arbeitnehmer,“
  * § 215 Abs 3 Z 4: „die Identität der zur Vertretung der Arbeitnehmer in diesen Gesellschaften und Betrieben errichteten Organe sowie die Zahl der von diesen Organen jeweils vertretenen Arbeitnehmer,“
  * § 215 Abs 3 Z 5: „die Identität jener beteiligten Gesellschaften, in denen ein System der Mitbestimmung existiert, und jeweils die Zahl der von einem System der Mitbestimmung erfassten Arbeitnehmer; wenn nicht alle Arbeitnehmer einer beteiligten Gesellschaft von einem System der Mitbestimmung erfasst sind, auch das Verhältnis der von einem System der Mitbestimmung erfassten Arbeitnehmer zur jeweiligen Gesamtzahl der Arbeitnehmer,“
  * § 215 Abs 3 Z 6: „den Termin der konstituierenden Sitzung des besonderen Verhandlungsgremiums.“
  * § 215 Abs 4: „Für die Ermittlung der Zahl der beschäftigten Arbeitnehmer ist der Zeitpunkt der Aufforderung gemäß Abs. 1 maßgebend.“
  * § 215 Abs 5: „Die zuständige freiwillige Berufsvereinigung der Arbeitnehmer ist von der Aufforderung gemäß Abs. 1 durch das für die Entsendung zuständige Organ der Arbeitnehmerschaft zu verständigen.“
* **§ 216 ArbVG** (`NOR40053869`):
  * § 216 Abs 1: „Für jeden Anteil an in einem Mitgliedstaat beschäftigten Arbeitnehmern, der 10% der Gesamtzahl der in allen Mitgliedstaaten beschäftigten Arbeitnehmer der beteiligten Gesellschaften, betroffenen Tochtergesellschaften und betroffenen Betriebe oder einen Bruchteil davon beträgt, ist ein Mitglied aus diesem Mitgliedstaat in das besondere Verhandlungsgremium zu entsenden.“
  * § 216 Abs 2: „Im Fall einer im Wege der Verschmelzung gegründeten Europäischen Gesellschaft sind aus jedem Mitgliedstaat so viele weitere zusätzliche Mitglieder in das besondere Verhandlungsgremium zu entsenden, wie erforderlich sind, um zu gewährleisten, dass jede beteiligte Gesellschaft, die Arbeitnehmer in dem betreffenden Mitgliedstaat beschäftigt und die als Folge der Eintragung der Europäischen Gesellschaft als eigene Rechtsperson erlöschen wird, in dem besonderen Verhandlungsgremium durch mindestens ein Mitglied vertreten ist.“
  * § 216 Abs 3: „Soweit bereits durch die Anwendung des Abs. 1 in Verbindung mit dem jeweils anzuwendenden Recht die Vertretung dieser beteiligten Gesellschaften im besonderen Verhandlungsgremium durch Mitglieder gewährleistet ist, die Arbeitnehmer dieser beteiligten Gesellschaften sind oder ausschließlich von den Arbeitnehmern dieser beteiligten Gesellschaften gewählt oder sonst bestimmt worden sind, sind keine weiteren zusätzlichen Mitglieder gemäß Abs. 2 zu entsenden.“
  * § 216 Abs 4: „Die Zahl dieser zusätzlichen Mitglieder darf 20% der sich aus Abs. 1 ergebenden Mitgliederzahl nicht überschreiten. Übersteigt die Zahl dieser beteiligten Gesellschaften die Zahl der zu entsendenden zusätzlichen Mitglieder, so werden diese zusätzlichen Mitglieder den beteiligten Gesellschaften in verschiedenen Mitgliedstaaten nach der Zahl der bei ihnen beschäftigten Arbeitnehmer in absteigender Reihenfolge zugeteilt.“
  * § 216 Abs 5: „Treten während der Tätigkeitsdauer des besonderen Verhandlungsgremiums solche Änderungen in der Struktur oder Arbeitnehmerzahl der beteiligten Gesellschaften, der betroffenen Tochtergesellschaften und der betroffenen Betriebe ein, dass sich die Zusammensetzung des besonderen Verhandlungsgremiums gemäß Abs. 1 bis 4 ändern würde, so ist das besondere Verhandlungsgremium entsprechend neu zusammenzusetzen. Informationen über solche Änderungen haben die zuständigen Leitungs- und Verwaltungsorgane der beteiligten Gesellschaften unverzüglich an das besondere Verhandlungsgremium und an die Vertreter der Arbeitnehmer oder an die Arbeitnehmer – nach Maßgabe des jeweils anzuwendenden Rechts – in den beteiligten Gesellschaften sowie in den betroffenen Tochtergesellschaften und betroffenen Betrieben, die bisher nicht im besonderen Verhandlungsgremium vertreten waren, zu richten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen des RIS (Justiz), je Norm ‚ArbVG §215‘ und ‚ArbVG §216‘, am 26. Dezember 2026: 0 Treffer. VwGH und VfGH je Norm
nicht abgefragt (Suchworte siehe `ArbVG.SeGeltung208`).

**Richtlinie.** Art 3 der Richtlinie 2001/86/EG (über CELLAR gelesen am 26. Dezember 2026) verlangt Sitze ‚für jeden Anteil‘ von
10 % oder ‚einen Bruchteil dieser Tranche‘, zusätzliche Mitglieder bei Verschmelzung nur bis 20 % der so berechneten Zahl,
ohne Doppelvertretung, bei Überzahl ‚in absteigender Reihenfolge‘ an ‚Gesellschaften in verschiedenen Mitgliedstaaten‘.
§ 216 Abs 1 bis 4 entsprechen dem.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 216 Abs 4 Satz 2 sagt, dass zusätzliche Plätze ‚den beteiligten Gesellschaften in verschiedenen Mitgliedstaaten‘ in
  absteigender Reihenfolge der Arbeitnehmerzahl zufallen. Ob nach je einer Gesellschaft je Staat noch eine zweite aus
  einem schon bedachten Staat folgen darf, wenn Plätze übrig sind, und was bei gleicher Arbeitnehmerzahl gilt, sagt der
  Text nicht: Das Modell gibt dort `offen` mit den sicheren Gesellschaften (`arbvg_se_zusatz_offen`).

## Befunde

* **Ein kleiner Rest zählt wie ein ganzer Anteil (`arbvg_se_sitz_je_staat`).** Jeder Staat mit Arbeitnehmern bekommt
  mindestens einen Sitz; schon eine Person über 10 % bringt einen zweiten.
* **Höchstens ein Fünftel zusätzlich (`arbvg_se_zusatz_grenze`).** Bei zehn Sitzen nach Abs 1 sind höchstens zwei zusätzliche
  Mitglieder möglich.

**Annahmen:** ‚Nicht überschreiten‘ wird als abrunden gelesen (höchstens ein Fünftel). Die Anzahl der Arbeitnehmer einer
Gesellschaft ist die, die der Aufrufer angibt (Gesamtzahl oder im Staat: der Text sagt es nicht ausdrücklich).
Arbeitnehmerzahlen sind Kopfzahlen zum Stichtag der Aufforderung (§ 215 Abs 4). Eine Europäische Gesellschaft nach
Art 3 Abs 2 SE-Verordnung ohne Arbeitnehmer behandelt das Modell nicht.

## Nicht modelliert

* @nicht-modelliert p215/abs1: Die Errichtung auf Aufforderung der Leitungsorgane an die Vertreter oder die Arbeitnehmer
  ‚nach Maßgabe des jeweils anzuwendenden Rechts‘ hängt an ausländischem Recht; die Schriftform prüft
  `seAufforderungOrdnungsgemaess` nur für Abs 2.
* @nicht-modelliert p215/abs5: Verständigungspflicht des entsendenden Organs gegenüber der Berufsvereinigung ohne Frist und ohne
  eigene Rechtsfolge.
* @nicht-modelliert p216/abs5/satz2: Informationspflicht der Leitungsorgane ‚unverzüglich‘, ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 215, 216 ArbVG (SE: Aufforderung samt Informationen, Sitze je 10 %, zusätzliche Mitglieder bei Verschmelzung) | `arbvg_se_sitz_je_staat`, `arbvg_se_zusatz_grenze`, `arbvg_se_zusatz_offen`

namespace AustrianLawLean.ArbVG.SeSitze215

open AustrianLawLean.ArbVG.SeGeltung208 (Gruendungsform)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ereignis, an das die Aufforderung anknüpft. -/
inductive Ausloeser where
  /-- Offenlegung des Verschmelzungsplans. -/
  | offenlegungVerschmelzungsplan
  /-- Offenlegung des Gründungsplans der Holding. -/
  | offenlegungGruendungsplan
  /-- Vereinbarung des Plans zur Gründung einer Tochtergesellschaft oder zur Umwandlung. -/
  | vereinbarungPlan
  deriving DecidableEq

/-- **§ 215 Abs 2:** Nach welchem Ereignis ist unmittelbar aufzufordern?
    @key p215/abs2 -/
def seAusloeser : Gruendungsform → Ausloeser
  | .verschmelzung => .offenlegungVerschmelzungsplan
  | .holding => .offenlegungGruendungsplan
  | .tochter => .vereinbarungPlan
  | .umwandlung => .vereinbarungPlan

/-- **§ 215 Abs 2:** Ordnungsgemäß zeitgerecht: nach dem Auslöser und ‚unmittelbar‘ (Wertung), schriftlich (Abs 1). Vor dem
    Auslöser nicht. -/
def seAufforderungOrdnungsgemaess (nachAusloeser schriftlich : Bool) (unmittelbar : Wertung) : Wertung :=
  if !nachAusloeser || !schriftlich then nein else unmittelbar

/-- Die Informationen, die der Aufforderung beizuschließen sind (§ 215 Abs 3 Z 1 bis 6). -/
inductive Angabe where
  /-- Geplante Gründung und Verfahrensverlauf bis zur Eintragung. -/
  | gruendungUndVerlauf
  /-- Identität und Struktur der Gesellschaften, Töchter und Betriebe samt Verteilung auf die Mitgliedstaaten. -/
  | identitaetStruktur
  /-- Beschäftigtenzahlen je Gesellschaft und Betrieb und Gesamtzahl. -/
  | arbeitnehmerzahlen
  /-- Vertretungsorgane und Zahl der von ihnen vertretenen Arbeitnehmer. -/
  | vertretungsorgane
  /-- Gesellschaften mit System der Mitbestimmung, erfasste Arbeitnehmer. -/
  | mitbestimmung
  /-- Termin der konstituierenden Sitzung. -/
  | terminKonstituierung
  deriving DecidableEq

/-- Alle sechs Angaben. -/
def seAngaben : List Angabe :=
  [.gruendungUndVerlauf, .identitaetStruktur, .arbeitnehmerzahlen, .vertretungsorgane, .mitbestimmung, .terminKonstituierung]

/-- **§ 215 Abs 3:** Welche Angaben fehlen?
    @key p215/abs3 -/
def seFehlendeAngaben (vorhanden : List Angabe) : List Angabe := seAngaben.filter (fun a => !vorhanden.contains a)

/-- **§ 215 Abs 3 Z 5:** Die Angabe zur Mitbestimmung ist vollständig, wenn die Zahl der erfassten Arbeitnehmer genannt ist und,
    falls nicht alle erfasst sind, auch das Verhältnis zur Gesamtzahl. -/
def seMitbestimmungsangabeVollstaendig (zahlGenannt alleErfasst verhaeltnisGenannt : Bool) : Bool :=
  zahlGenannt && (alleErfasst || verhaeltnisGenannt)

/-- **§ 215 Abs 4:** Für die Zahl der Arbeitnehmer zählt der Zeitpunkt der Aufforderung; `zahlAm` ist die Zahl an jedem Tag.
    @key p215/abs4 -/
def seArbeitnehmerzahl (zahlAm : Datum → Nat) (aufforderung : Datum) : Nat := zahlAm aufforderung

/-- **§ 216 Abs 1:** Sitze eines Mitgliedstaats: je angefangene 10 % der Gesamtzahl ein Sitz (`imStaat` ≤ `gesamt`).
    @key p216/abs1 -/
def seSitze (imStaat gesamt : Nat) : Nat := if gesamt = 0 then 0 else (imStaat * 10 + gesamt - 1) / gesamt

/-- Sitze je Staat, die Gesamtzahl ist die Summe der Staatenzahlen. -/
def seSitzeJeStaat (jeStaat : List Nat) : List Nat := jeStaat.map (fun n => seSitze n jeStaat.sum)

/-- Zahl der Mitglieder nach Abs 1. -/
def seMitglieder (jeStaat : List Nat) : Nat := (seSitzeJeStaat jeStaat).sum

/-- **§ 216 Abs 4 Satz 1:** Höchstzahl der zusätzlichen Mitglieder: 20 % der Zahl nach Abs 1, abgerundet.
    @key p216/abs4/satz1 -/
def seZusatzDeckel (mitgliederAbs1 : Nat) : Nat := mitgliederAbs1 / 5

/-- Eine beteiligte Gesellschaft mit Arbeitnehmern in einem Staat. -/
structure Kandidat where
  /-- Name. -/
  name : String
  /-- Mitgliedstaat der Arbeitnehmer. -/
  staat : String
  /-- Zahl der bei ihr beschäftigten Arbeitnehmer. -/
  arbeitnehmer : Nat
  /-- Sie erlischt mit der Eintragung als eigene Rechtsperson. -/
  erlischt : Bool
  /-- Nach Abs 1 mit dem anzuwendenden Recht schon vertreten (Mitglieder sind ihre Arbeitnehmer oder von ihnen allein bestimmt). -/
  schonVertreten : Bool

/-- **§ 216 Abs 2 und 3:** Gesellschaften, für die ein zusätzliches Mitglied in Betracht kommt (nur bei Verschmelzung).
    @key p216/abs2
    @key p216/abs3 -/
def seZusatzKandidaten (form : Gruendungsform) (l : List Kandidat) : List Kandidat :=
  if form = .verschmelzung then l.filter (fun k => k.erlischt && !k.schonVertreten && decide (0 < k.arbeitnehmer))
  else []

/-- Ergebnis der Zuteilung zusätzlicher Mitglieder. -/
inductive Zuteilung where
  /-- Alle in Betracht kommenden Gesellschaften erhalten ein Mitglied. -/
  | alle (namen : List String)
  /-- Mehr Gesellschaften als Plätze: Zuteilung nach Arbeitnehmerzahl an Gesellschaften in verschiedenen Staaten. -/
  | zugeteilt (namen : List String)
  /-- Gleichstand oder mehr Plätze als verschiedene Staaten: nur diese sind sicher. -/
  | offen (sicher : List String)
  deriving DecidableEq

/-- Einsortieren nach absteigender Arbeitnehmerzahl. -/
def einsortieren (k : Kandidat) : List Kandidat → List Kandidat
  | [] => [k]
  | a :: r => if a.arbeitnehmer ≤ k.arbeitnehmer then k :: a :: r else a :: einsortieren k r

/-- Nach Arbeitnehmerzahl absteigend. -/
def absteigend (l : List Kandidat) : List Kandidat := l.foldr einsortieren []

/-- Die ersten `n` Gesellschaften in absteigender Reihenfolge, je Staat höchstens eine (`genommen` sind die schon gewählten). -/
def jeStaatEine (n : Nat) (genommen : List Kandidat) : List Kandidat → List Kandidat
  | [] => genommen
  | k :: r =>
    if genommen.length < n && !(genommen.map (·.staat)).contains k.staat then jeStaatEine n (genommen ++ [k]) r
    else jeStaatEine n genommen r

/-- Steht zu einer gewählten Gesellschaft eine nicht gewählte mit gleicher Arbeitnehmerzahl im Wettstreit: im selben Staat, oder
    in einem sonst nicht bedachten Staat bei der kleinsten gewählten Zahl? -/
def wettstreit (gewaehlt alle : List Kandidat) (g : Kandidat) : Bool :=
  alle.any (fun c => !(gewaehlt.map (·.name)).contains c.name && c.arbeitnehmer == g.arbeitnehmer &&
    (c.staat == g.staat ||
      (gewaehlt.all (fun h => decide (g.arbeitnehmer ≤ h.arbeitnehmer)) && !(gewaehlt.map (·.staat)).contains c.staat)))

/-- **§ 216 Abs 4 Satz 2:** Zuteilung der zusätzlichen Mitglieder. Sind es nicht mehr Gesellschaften als Plätze, erhalten alle eines
    (Abs 2). Sonst in absteigender Reihenfolge an Gesellschaften in verschiedenen Staaten.
    @key p216/abs4/satz2 -/
def seZusatzZuteilung (deckel : Nat) (kandidaten : List Kandidat) : Zuteilung :=
  if kandidaten.length ≤ deckel then .alle (kandidaten.map (·.name))
  else
    let sortiert := absteigend kandidaten
    let gewaehlt := jeStaatEine deckel [] sortiert
    let unsicher := gewaehlt.filter (wettstreit gewaehlt sortiert)
    if unsicher.isEmpty && gewaehlt.length = deckel then .zugeteilt (gewaehlt.map (·.name))
    else .offen ((gewaehlt.filter (fun g => !(unsicher.map (·.name)).contains g.name)).map (·.name))

/-- **§ 216 Abs 5 Satz 1:** Neu zusammenzusetzen, wenn sich die Zusammensetzung nach Abs 1 ändern würde (hier die Sitze je Staat).
    Zusätzliche Mitglieder nach Abs 2 bis 4 vergleicht der Aufrufer über `seZusatzZuteilung`.
    @key p216/abs5/satz1 -/
def seNeuZusammenzusetzen (bisher neu : List Nat) : Bool := seSitzeJeStaat bisher != seSitzeJeStaat neu

/-! ## Grenzfälle -/

/-- **Satz (§ 216 Abs 1):** Genau 10 % gibt einen Sitz, 10,1 % zwei, 0,1 % einen, alle Arbeitnehmer in einem Staat zehn. -/
theorem arbvg_se_sitz_je_staat :
    seSitze 100 1000 = 1 ∧ seSitze 101 1000 = 2 ∧ seSitze 1 1000 = 1 ∧ seSitze 0 1000 = 0 ∧
    seSitze 1000 1000 = 10 ∧ seSitze 0 0 = 0 := by decide

/-- **Satz (§ 216 Abs 1):** Die Sitze decken den Anteil (10 Sitze entsprechen der Gesamtzahl), mit weniger als einem Sitz Rest. -/
theorem arbvg_se_sitze_decken (n total : Nat) (h : 0 < total) :
    n * 10 ≤ seSitze n total * total ∧ seSitze n total * total < n * 10 + total := by
  have ht : total ≠ 0 := Nat.ne_of_gt h
  simp only [seSitze, ht, ite_false]
  have h1 := Nat.div_add_mod (n * 10 + total - 1) total
  have h2 := Nat.mod_lt (n * 10 + total - 1) h
  rw [Nat.mul_comm ((n * 10 + total - 1) / total) total]
  omega

/-- **Satz (Summe):** Glatte Anteile geben zehn Sitze, angefangene Anteile mehr; 1 und 999 geben elf. -/
theorem arbvg_se_mitglieder_beispiele :
    seSitzeJeStaat [500, 300, 200] = [5, 3, 2] ∧ seMitglieder [500, 300, 200] = 10 ∧ seMitglieder [501, 300, 199] = 11 ∧
    seMitglieder [1, 999] = 11 ∧ seMitglieder [] = 0 := by decide

/-- **Satz (§ 216 Abs 4 Satz 1):** Zehn Mitglieder erlauben zwei zusätzliche, vierzehn noch immer zwei, fünfzehn drei. -/
theorem arbvg_se_zusatz_grenze :
    seZusatzDeckel 10 = 2 ∧ seZusatzDeckel 14 = 2 ∧ seZusatzDeckel 15 = 3 ∧ seZusatzDeckel 11 = 2 := by decide

/-- **Satz (§ 216 Abs 2 und 3):** Nur bei Verschmelzung und nur erlöschende, noch nicht vertretene Gesellschaften mit
    Arbeitnehmern im Staat. -/
theorem arbvg_se_zusatz_kandidaten :
    (seZusatzKandidaten .verschmelzung
      [⟨"A", "AT", 1, true, false⟩, ⟨"B", "AT", 5, false, false⟩, ⟨"C", "DE", 5, true, true⟩, ⟨"D", "DE", 0, true, false⟩]
      ).map (·.name) = ["A"] ∧
    (seZusatzKandidaten .holding [⟨"A", "AT", 5, true, false⟩]).map (·.name) = [] := by decide

/-- **Satz (§ 216 Abs 4 Satz 2):** Bei zwei Plätzen gewinnen die größten Gesellschaften verschiedener Staaten; die zweitgrößte des
    ersten Staates geht leer aus. Reichen die Plätze, bekommen alle eines. -/
theorem arbvg_se_zusatz_zuteilung :
    seZusatzZuteilung 2 [⟨"klein", "FR", 10, true, false⟩, ⟨"gross", "AT", 100, true, false⟩,
      ⟨"zweite", "AT", 90, true, false⟩, ⟨"mittel", "DE", 50, true, false⟩] = .zugeteilt ["gross", "mittel"] ∧
    seZusatzZuteilung 2 [⟨"A", "AT", 10, true, false⟩, ⟨"B", "AT", 5, true, false⟩] = .alle ["A", "B"] ∧
    seZusatzZuteilung 1 [⟨"A", "AT", 10, true, false⟩, ⟨"B", "AT", 5, true, false⟩] = .zugeteilt ["A"] ∧
    seZusatzZuteilung 2 [⟨"A", "AT", 100, true, false⟩, ⟨"B", "DE", 100, true, false⟩,
      ⟨"C", "FR", 10, true, false⟩] = .zugeteilt ["A", "B"] ∧
    seZusatzZuteilung 2 [⟨"A", "AT", 100, true, false⟩, ⟨"B", "DE", 50, true, false⟩,
      ⟨"C", "AT", 50, true, false⟩] = .zugeteilt ["A", "B"] := by decide

/-- **Satz (§ 216 Abs 4 Satz 2, offene Fälle):** Gleichstand am letzten Platz, Gleichstand im selben Staat und mehr Plätze als
    Staaten sind offen; sicher ist nur, was unstreitig ist. -/
theorem arbvg_se_zusatz_offen :
    seZusatzZuteilung 2 [⟨"A", "AT", 100, true, false⟩, ⟨"B", "DE", 50, true, false⟩,
      ⟨"C", "FR", 50, true, false⟩] = .offen ["A"] ∧
    seZusatzZuteilung 1 [⟨"A", "AT", 100, true, false⟩, ⟨"B", "AT", 100, true, false⟩] = .offen [] ∧
    seZusatzZuteilung 2 [⟨"A", "AT", 100, true, false⟩, ⟨"B", "AT", 90, true, false⟩,
      ⟨"C", "AT", 80, true, false⟩] = .offen ["A"] := by decide

/-- **Satz (§ 215 Abs 3 und 4):** Ohne die Angabe zum Termin fehlt genau sie; nur Z 5 zur Mitbestimmung braucht das Verhältnis,
    wenn nicht alle erfasst sind; spätere Änderungen der Zahl ändern den Stichtagswert nicht. -/
theorem arbvg_se_aufforderung :
    seFehlendeAngaben [.gruendungUndVerlauf, .identitaetStruktur, .arbeitnehmerzahlen, .vertretungsorgane, .mitbestimmung]
      = [.terminKonstituierung] ∧
    seFehlendeAngaben seAngaben = [] ∧
    seFehlendeAngaben [] = [.gruendungUndVerlauf, .identitaetStruktur, .arbeitnehmerzahlen, .vertretungsorgane, .mitbestimmung,
      .terminKonstituierung] ∧
    seMitbestimmungsangabeVollstaendig true true false = true ∧ seMitbestimmungsangabeVollstaendig true false false = false ∧
    seMitbestimmungsangabeVollstaendig false true true = false ∧
    seArbeitnehmerzahl (fun d => if d.lt ⟨2026, 5, 1⟩ then 100 else 200) ⟨2026, 4, 30⟩ = 100 ∧
    seArbeitnehmerzahl (fun d => if d.lt ⟨2026, 5, 1⟩ then 100 else 200) ⟨2026, 5, 1⟩ = 200 := by decide

/-- **Satz (§ 215 Abs 2):** Verschmelzung und Holding knüpfen an die Offenlegung, Tochter und Umwandlung an den vereinbarten Plan. -/
theorem arbvg_se_ausloeser :
    seAusloeser .verschmelzung = .offenlegungVerschmelzungsplan ∧ seAusloeser .holding = .offenlegungGruendungsplan ∧
    seAusloeser .tochter = .vereinbarungPlan ∧ seAusloeser .umwandlung = .vereinbarungPlan ∧
    seAufforderungOrdnungsgemaess true true offen = offen ∧ seAufforderungOrdnungsgemaess false true ja = nein ∧
    seAufforderungOrdnungsgemaess true false ja = nein := by decide

/-- **Satz (§ 216 Abs 5):** Verschiebt sich ein Arbeitnehmeranteil über eine Zehntelgrenze, ist neu zusammenzusetzen, sonst nicht. -/
theorem arbvg_se_neu_zusammensetzen :
    seNeuZusammenzusetzen [500, 500] [510, 500] = true ∧ seNeuZusammenzusetzen [500, 500] [501, 501] = false := by decide

end AustrianLawLean.ArbVG.SeSitze215
