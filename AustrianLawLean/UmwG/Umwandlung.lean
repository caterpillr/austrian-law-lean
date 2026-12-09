import AustrianLawLean.UmgrStG.Gesellschaftsrecht

/-!
# Umwandlungsgesetz: Umwandlung einer Kapitalgesellschaft (§§ 1, 2, 5 UmwG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umwandlungsgesetz (UmwG, BGBl. Nr. 304/1996): § 1 (`NOR40070271`), § 2 (`NOR40254320`), § 5 (`NOR40070274`). Alle drei gelten in der Fassung vom
1. Jänner 2030 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das UmgrStG (Art II, §§ 7 bis 11) knüpft an diese Umwandlung an: `AustrianLawLean.UmgrStG.Umwandlung`.

Zitate:
* **§ 1 UmwG:** „Kapitalgesellschaften können nach Maßgabe der folgenden Bestimmungen unter Ausschluß der Abwicklung durch Übertragung des Unternehmens im Weg der Gesamtrechtsnachfolge auf einen Gesellschafter
  oder in eine offene Gesellschaft oder Kommanditgesellschaft (Nachfolgerechtsträger) umgewandelt werden.“
* **§ 2 Abs 1 Satz 1 UmwG:** „Die Hauptversammlung (Generalversammlung) der Kapitalgesellschaft kann die Umwandlung durch Übertragung des Unternehmens auf den Hauptgesellschafter beschließen, wenn ihm Anteilsrechte
  an mindestens neun Zehnteln des Grundkapitals (Stammkapitals) gehören und er für die Umwandlung stimmt, es sei denn, dass der Hauptgesellschafter eine Aktiengesellschaft, eine Gesellschaft mit beschränkter Haftung
  oder sonst eine Kapitalgesellschaft im Sinn des § 2 Z 1 EU-Umgründungsgesetz (EU-UmgrG) oder des § 27 Z 2 EU-UmgrG mit Sitz in einem Mitgliedstaat im Sinn des § 2 Z 2 EU-UmgrG ist.“
* **§ 2 Abs 2 Z 3 Satz 1, 4 und 5 UmwG:** „Der Hauptgesellschafter hat den anderen Gesellschaftern und den Berechtigten aus von der Gesellschaft eingeräumten Rechten zum Bezug von Anteilen (Umtausch-, Bezugs-,
  Optionsrechte oder ähnliche Rechte) eine angemessene Barabfindung zu gewähren. […] Die Barabfindung ist zwei Monate nach dem Tag fällig, an dem die Eintragung der Umwandlung gemäß § 10 UGB als bekannt gemacht gilt;
  der Anspruch verjährt innerhalb von drei Jahren. Die Barabfindung ist ab dem der Beschlussfassung durch die Gesellschafterversammlung folgenden Tag bis zur Fälligkeit mit jährlich zwei Prozentpunkten über dem jeweils
  geltenden Basiszinssatz zu verzinsen.“
* **§ 5 Abs 1 Satz 2 und 3 UmwG:** „An dieser Personengesellschaft müssen Personen, deren Anteilsrechte zumindest neun Zehntel des Grundkapitals (Stammkapitals) der Kapitalgesellschaft umfassen, beteiligt sein; die übrigen
  Gesellschafter haben einen Anspruch auf Abfindung. Neue Gesellschafter dürfen höchstens im Umfang von einem Zehntel der Anteilsrechte am Grundkapital (Stammkapital) hinzutreten.“
* **§ 5 Abs 2 Satz 1 und 2 UmwG:** „Der Umwandlungsbeschluss bedarf der Zustimmung von neun Zehnteln des gesamten Grundkapitals (Stammkapitals), wenn ein Gesellschafter diese Anteile hält; § 1 Abs. 3 GesAusG gilt
  sinngemäß. Ansonsten bedarf der Umwandlungsbeschluss der Zustimmung aller Gesellschafter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmwG §2"` (Justiz, Volltext): 14 Treffer. Kein Rechtssatz betrifft die Neun-Zehntel-Schwelle oder die Verzinsung der Barabfindung; die Rechtssätze betreffen Anmeldung und Eintragung (RS0117284, RS0131366), den Bestandschutz nach der Eintragung
(RS0133048), die Gläubigerrechte (RS0123026) und die Zuständigkeit. Das Modell stützt sich auf keinen von ihnen.

## Befunde

* **Neun Zehntel, nicht „mehr als“ (`hauptgesellschafter_neun_zehntel`):** Der Hauptgesellschafter braucht mindestens neun Zehntel; genau neun Zehntel genügen (z. B. 90 000 von 100 000 Anteilen), 89 999 nicht.
  Er muss für die Umwandlung stimmen, und ein Hauptgesellschafter, der selbst eine EU-Kapitalgesellschaft ist, fällt nicht unter § 2 (das EU-UmgrG gilt).
* **Zinsen der Barabfindung (`abfindung_zinsen`):** Die Verzinsung läuft vom Tag nach der Beschlussfassung bis zur Fälligkeit mit dem Basiszinssatz plus zwei Prozentpunkte; die Fälligkeit liegt zwei Monate nach der
  Bekanntmachung der Eintragung. Bei 1 000 000 Euro, 3 % Basiszinssatz (also 5 % Zinssatz) und 100 Tagen sind das (abgerundet) 13 698,63 Euro.
* **Zustimmung bei der Personengesellschaft (`zustimmung_neun_zehntel_oder_alle`):** Hält ein Gesellschafter neun Zehntel, genügt dessen Zustimmung; sonst müssen alle Gesellschafter zustimmen.
  Neue Gesellschafter dürfen höchstens ein Zehntel der Anteilsrechte erhalten (`personengesellschaft_hoechstens_ein_zehntel_neu`).

**Annahmen:** Anteile sind Stück oder Cent des Nennkapitals; maßgebend ist ihr Verhältnis zum gesamten Nennkapital. Der Zinssatz wird in Basispunkten (1/100 Prozentpunkt) geführt, der Basiszinssatz ist Eingabe. „Jährlich“ wird mit
365 Tagen gerechnet (Lesart; Schaltjahre und der wechselnde „jeweils geltende“ Basiszinssatz sind nicht abgebildet: ein einziger Satz für den ganzen Zeitraum); der Fälligkeitstag wird mitgezählt (Tage = Fälligkeit minus Beschlusstag; Lesart von „bis zur Fälligkeit“), und die Zinsen auf ganze Cent abgerundet. Der Beginn der Verjährungsfrist von drei Jahren ist im Gesetz nicht bestimmt, die Verjährung ist daher nicht modelliert.

## Nicht modelliert

* Die Angemessenheit der Barabfindung (Bewertung), der Treuhänder (§ 2 Abs 3 Z 7, § 3 Abs 1 Z 8), Anmeldung und Firmenbucheintragung (§ 3: dort Fristen und Beilagen), die Rechtswirkungen (§ 2 Abs 2 Z 1, 2, 4), die
  Firmenfortführung (§ 4), der Anspruch der übrigen Gesellschafter auf Abfindung bei der Umwandlung in eine Personengesellschaft, das Gesellschafterausschlussgesetz (GesAusG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmwG.Umwandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Umwandlung auf den Hauptgesellschafter (§ 2 Abs 1) -/

/-- Warum eine Umwandlung auf den Hauptgesellschafter nach § 2 UmwG nicht möglich ist. -/
inductive Grund where
  /-- Die Anteilsrechte des Hauptgesellschafters erreichen nicht neun Zehntel (§ 2 Abs 1). -/
  | wenigerAlsNeunZehntel
  /-- Der Hauptgesellschafter stimmt nicht für die Umwandlung (§ 2 Abs 1). -/
  | stimmtNichtDafuer
  /-- Der Hauptgesellschafter ist eine EU-Kapitalgesellschaft: das EU-UmgrG gilt (§ 2 Abs 1 Ausnahme). -/
  | euKapitalgesellschaft
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Die Hauptversammlung (Generalversammlung) kann die Umwandlung beschließen. -/
  | moeglich
  /-- Nach § 2 UmwG nicht möglich. -/
  | nichtMoeglich (grund : Grund)
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Die Voraussetzungen der Umwandlung auf den Hauptgesellschafter. `anteile`: Anteilsrechte des Hauptgesellschafters; `kapital`: gesamtes Grund- oder Stammkapital. -/
def pruefe (anteile kapital : Nat) (stimmtDafuer euKapitalgesellschaft : Bool) : Ergebnis :=
  if euKapitalgesellschaft = true then .nichtMoeglich .euKapitalgesellschaft
  else if anteile * 10 < kapital * 9 then .nichtMoeglich .wenigerAlsNeunZehntel
  else if stimmtDafuer = false then .nichtMoeglich .stimmtNichtDafuer
  else .moeglich

/-- Befund (§ 2 Abs 1): Mindestens neun Zehntel genügen; genau neun Zehntel sind genug, ein Anteil weniger nicht. Alle Ausgänge. -/
theorem hauptgesellschafter_neun_zehntel :
    pruefe 90000 100000 true false = .moeglich ∧
    pruefe 89999 100000 true false = .nichtMoeglich .wenigerAlsNeunZehntel ∧
    pruefe 100000 100000 false false = .nichtMoeglich .stimmtNichtDafuer ∧
    pruefe 100000 100000 true true = .nichtMoeglich .euKapitalgesellschaft := by
  decide

/-- Hauptsatz: Ist die Umwandlung möglich, hält der Hauptgesellschafter mindestens neun Zehntel, stimmt dafür und ist keine EU-Kapitalgesellschaft. -/
theorem moeglich_verlangt_alles (a k : Nat) (s e : Bool) (h : pruefe a k s e = .moeglich) :
    9 * k ≤ 10 * a ∧ s = true ∧ e = false := by
  unfold pruefe at h
  by_cases h1 : e = true <;> by_cases h2 : a * 10 < k * 9 <;> by_cases h3 : s = false <;> simp_all <;> omega

/-! ## Barabfindung (§ 2 Abs 2 Z 3) -/

/-- § 2 Abs 2 Z 3 Satz 4: Der Tag der Fälligkeit der Barabfindung: zwei Monate nach dem Tag, an dem die Eintragung als bekannt gemacht gilt. -/
def faelligkeit (bekanntmachung : Datum) : Datum := plusMonate bekanntmachung 2

/-- § 2 Abs 2 Z 3 Satz 5 (Lesart): Die Zinsen in Cent ab dem Tag nach der Beschlussfassung bis zur Fälligkeit: Zinssatz in Basispunkten (Basiszinssatz plus 200), Tage mit 365 Tagen je Jahr, abgerundet. -/
def zinsen (abfindung : Nat) (basiszinssatzBp : Nat) (beschluss bekanntmachung : Datum) : Nat :=
  abfindung * (basiszinssatzBp + 200) * ((faelligkeit bekanntmachung).toTag - (beschluss.toTag)) / (365 * 10000)

/-- Befund (§ 2 Abs 2 Z 3): 1 000 000 Euro, Basiszinssatz 3 % (300 Basispunkte, Zinssatz 5 %). Beschluss am 1. Jänner 2026, Bekanntmachung am 11. Februar 2026, Fälligkeit am 11. April 2026 (100 Tage): abgerundet
    13 698,63 Euro; bei Bekanntmachung am 11. März 2026 (Fälligkeit am 11. Mai, 130 Tage) 17 808,21 Euro. -/
theorem abfindung_zinsen :
    faelligkeit ⟨2026, 2, 11⟩ = ⟨2026, 4, 11⟩ ∧
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ = 1369863 ∧
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 3, 11⟩ = 1780821 := by
  decide

/-- Befund: Bei gleichem Betrag und gleichen Tagen sind die Zinsen bei einem höheren Basiszinssatz nie niedriger. -/
theorem zinsen_monoton_im_basiszins (a b b' : Nat) (s v : Datum) (h : b ≤ b') :
    zinsen a b s v ≤ zinsen a b' s v := by
  unfold zinsen
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  apply Nat.mul_le_mul_left
  omega

/-! ## Umwandlung in eine Personengesellschaft (§ 5) -/

/-- § 5 Abs 1: Die Gesellschafterstruktur der neuen Personengesellschaft: Die an ihr beteiligten bisherigen Gesellschafter halten mindestens neun Zehntel des Kapitals; neue Gesellschafter erhalten höchstens ein Zehntel. -/
def personengesellschaftZulaessig (kapital bisherigeBeteiligte neueGesellschafter : Nat) : Bool :=
  decide (9 * kapital ≤ 10 * bisherigeBeteiligte) && decide (10 * neueGesellschafter ≤ kapital)

/-- Befund (§ 5 Abs 1): Genau neun Zehntel bisherige und genau ein Zehntel neue Gesellschafter sind zulässig; ein Anteil weniger bisherige oder einer mehr neue nicht. -/
theorem personengesellschaft_hoechstens_ein_zehntel_neu :
    personengesellschaftZulaessig 100000 90000 10000 = true ∧
    personengesellschaftZulaessig 100000 89999 10000 = false ∧
    personengesellschaftZulaessig 100000 90000 10001 = false := by
  decide

/-- Welche Zustimmung der Umwandlungsbeschluss braucht. -/
inductive Zustimmung where
  /-- Zustimmung des Gesellschafters, der neun Zehntel hält (§ 5 Abs 2 Satz 1). -/
  | neunZehntel
  /-- Zustimmung aller Gesellschafter (§ 5 Abs 2 Satz 2). -/
  | alle
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Hält ein Gesellschafter mindestens neun Zehntel des Kapitals, genügt (und braucht es) dessen Zustimmung; sonst die Zustimmung aller. -/
def zustimmung (groessterAnteil kapital : Nat) : Zustimmung :=
  if 9 * kapital ≤ 10 * groessterAnteil then .neunZehntel else .alle

/-- Befund (§ 5 Abs 2): Bei 90 000 von 100 000 genügt die Zustimmung des Mehrheitsgesellschafters, bei 89 999 braucht es alle. -/
theorem zustimmung_neun_zehntel_oder_alle :
    zustimmung 90000 100000 = .neunZehntel ∧ zustimmung 89999 100000 = .alle := by
  decide

/-- Befund: Je größer der größte Anteil, desto weniger Zustimmung wird gebraucht: braucht schon der kleinere Anteil nur neun Zehntel, gilt das auch für den größeren. -/
theorem zustimmung_monoton (a a' k : Nat) (h : zustimmung a k = .neunZehntel) (ha : a ≤ a') :
    zustimmung a' k = .neunZehntel := by
  unfold zustimmung at *
  split <;> simp_all <;> omega

end AustrianLawLean.UmwG.Umwandlung
