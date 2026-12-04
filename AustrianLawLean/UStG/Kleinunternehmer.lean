/-!
# Kleinunternehmerbefreiung (§ 6 Abs 1 Z 27 und Abs 3 UStG 1994)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UStG 1994 § 6 (`NOR40273856`),
§ 12 (`NOR40263528`). Eine Abfrage mit `--datum 2027-06-01` zeigt in Z 27 dieselbe Umsatzgrenze von
55 000 Euro und dieselbe Toleranzregel.

Zitate:
* **§ 6 Abs 1 Z 27 UStG:** „die Umsätze der Kleinunternehmer. Kleinunternehmer ist ein Unternehmer,
  der sein Unternehmen im Inland oder in einem anderen Mitgliedstaat betreibt und dessen Umsätze nach
  § 1 Abs. 1 Z 1 und 2 die Umsatzgrenze von 55 000 Euro (Kleinunternehmergrenze) im vorangegangenen
  Kalenderjahr nicht, und im laufenden Jahr noch nicht übersteigen. Bei dieser Umsatzgrenze bleiben
  Umsätze aus Hilfsgeschäften einschließlich der Geschäftsveräußerungen sowie Umsätze, die nach § 6
  Abs. 1 Z 8 lit. d und j, Z 9 lit. b und d, Z 10 bis 15, Z 17 bis 26 und Z 28 steuerfrei sind,
  außer Ansatz. […] Wird die Kleinunternehmergrenze oder – im Falle eines Unternehmers, der sein
  Unternehmen in einem anderen Mitgliedstaat betreibt, – der Schwellenwert für den unionsweiten
  Jahresumsatz überschritten, ist die Steuerbefreiung ab diesem Zeitpunkt nicht mehr anwendbar. Bei
  Überschreiten der Kleinunternehmergrenze um nicht mehr als 10% kann die Steuerbefreiung jedoch noch
  bis zum Ende des Kalenderjahres in Anspruch genommen werden. Hinsichtlich der Berechnung der
  Kleinunternehmergrenze und des Schwellenwertes ist nicht auf die Bemessungsgrundlage bei
  unterstellter Steuerpflicht abzustellen.“
* **§ 6 Abs 3 UStG** (gekürzt): „Der Unternehmer, dessen Umsätze nach Abs. 1 Z 27 befreit sind, kann
  bis zur Rechtskraft des Bescheides gegenüber dem Finanzamt schriftlich […] erklären, dass er auf die
  Anwendung des Abs. 1 Z 27 verzichtet. Der Verzicht kann nur mit Wirkung vom Beginn eines
  Kalenderjahres ausgeübt werden und bindet den Unternehmer mindestens für fünf Kalenderjahre
  (Bindefrist zur Steuerpflicht).“
* **§ 12 Abs 3 Z 1 UStG:** „Vom Vorsteuerabzug sind ausgeschlossen: 1. Die Steuer für die Lieferungen
  und die Einfuhr von Gegenständen, soweit der Unternehmer diese Gegenstände zur Ausführung
  steuerfreier Umsätze verwendet,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UStG 1994 §6 Abs1 Z27" --gericht Vwgh` (18 Treffer).
* **VwGH Ro 2018/13/0007** (Rechtssatz, 12. Juni 2019): „die Inanspruchnahme der Steuerbefreiung für
  Kleinunternehmer [bedeutet] den Verlust des Rechts auf Vorsteuerabzug“ für die dort strittigen
  Umsätze (bei richtlinienkonformer Auslegung). Das Modell überträgt das auf alle befreiten Umsätze
  des Kleinunternehmers (**Anwendung**, gestützt auf § 12 Abs 3 Z 1 UStG).
* **VwGH Ra 2020/15/0115** (Rechtssätze, 7. Mai 2021): Die Befreiung ist nach Art 281 und 283
  MwStSystRL für ansässige Kleinunternehmen eröffnet; für das Unternehmen in einem anderen
  Mitgliedstaat gilt § 6 Abs 1 Z 27 idF AbgÄG 2016 (Ort, an dem das gesamte Unternehmen betrieben
  wird). Nicht modelliert; das Modell behandelt nur Unternehmen im Inland.

## Befunde

* **40 000 Euro Umsatz: keine Umsatzsteuer (`vierzigtausend`).** Bei höchstens 55 000 Euro im
  Vorjahr und bisher höchstens 55 000 Euro im laufenden Jahr sind die Umsätze befreit.
* **Die 10 %-Toleranz gilt nur im laufenden Jahr (`toleranz_nicht_im_folgejahr`):** Wer im Jahr 58 000
  Euro erreicht, bleibt dieses Jahr befreit (bis 60 500 Euro), ist es aber im Folgejahr nicht mehr,
  weil dann „im vorangegangenen Kalenderjahr“ mehr als 55 000 Euro stehen. Über 60 500 Euro endet die
  Befreiung „ab diesem Zeitpunkt“ (`ueber_toleranz`).
* **Mehr Umsatz nie besser (`befreit_monoton`):** Steigt der bisherige Umsatz im laufenden Jahr, wird
  die Befreiung nie wieder gewährt.
* **Der Preis der Befreiung (`befreit_kein_vorsteuerabzug`):** Befreite Umsätze lassen keinen
  Vorsteuerabzug zu; wer auf die Befreiung verzichtet, hat Vorsteuerabzug und ist fünf Kalenderjahre
  gebunden (`verzicht_bindet_fuenf_jahre`).

## Nicht modelliert

* Unternehmer, die ihr Unternehmen in einem anderen Mitgliedstaat betreiben (Schwelle 100 000 Euro
  unionsweit, Kleinunternehmer-Identifikationsnummer): Ergebnis `auslandNichtModelliert`.
* Die Abgrenzung der anrechenbaren Umsätze im Einzelnen (Hilfsgeschäfte und die genannten
  steuerfreien Umsätze sind Eingabe), der Zeitpunkt der Überschreitung innerhalb des Jahres (das Modell
  nimmt den Stand der bisherigen Umsätze), Umsätze mit Rechnung ohne Umsatzsteuer (Rechnungsangaben,
  § 11 UStG: AP 22) und die Erklärungspflichten.
* Frist und Form des Verzichts und seines Widerrufs (§ 6 Abs 3 Satz 3), Übergang in die
  Regelbesteuerung (Vorsteuerberichtigung § 12 Abs 10 ff).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UStG.Kleinunternehmer

/-- „55 000 Euro (Kleinunternehmergrenze)“ in Cent. -/
def grenzeCent : Nat := 5500000

/-- Die Umsätze eines Zeitraums in Cent, aus denen die anrechenbaren zu bilden sind. -/
structure Umsaetze where
  /-- Umsätze nach § 1 Abs 1 Z 1 und 2 insgesamt. -/
  gesamtCent : Nat
  /-- Davon Umsätze aus Hilfsgeschäften einschließlich Geschäftsveräußerungen. -/
  hilfsgeschaefteCent : Nat := 0
  /-- Davon die in Z 27 genannten, nach anderen Ziffern des § 6 Abs 1 steuerfreien Umsätze. -/
  andereSteuerfreieCent : Nat := 0
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 27 Satz 3: anrechenbare Umsätze (Hilfsgeschäfte und die genannten steuerfreien
    Umsätze bleiben „außer Ansatz“). -/
def Umsaetze.anrechenbar (u : Umsaetze) : Nat := u.gesamtCent - u.hilfsgeschaefteCent - u.andereSteuerfreieCent

/-- Beurteilung der Umsätze. -/
inductive Lage where
  /-- Die Umsätze sind steuerfrei (Z 27). -/
  | befreit
  /-- Die Kleinunternehmergrenze ist im laufenden Jahr um höchstens 10 % überschritten: Die Befreiung
      gilt noch bis zum Ende des Kalenderjahres. -/
  | befreitBisJahresende
  /-- Im Vorjahr lag der anrechenbare Umsatz über 55 000 Euro: nicht befreit. -/
  | steuerpflichtigWegenVorjahr
  /-- Im laufenden Jahr um mehr als 10 % überschritten: ab diesem Zeitpunkt nicht mehr befreit. -/
  | steuerpflichtigAbUeberschreiten
  /-- Verzicht nach § 6 Abs 3: Die Umsätze wären nach den Umsatzgrenzen befreit (Vorjahr höchstens
      55 000 Euro, laufendes Jahr höchstens 60 500 Euro), der Unternehmer behandelt sie aber als
      steuerpflichtig. Wer die Grenzen ohnehin überschreitet, ist `steuerpflichtigWegenVorjahr` bzw.
      `steuerpflichtigAbUeberschreiten`, auch mit Verzicht. -/
  | steuerpflichtigWegenVerzicht
  /-- Das Unternehmen wird in einem anderen Mitgliedstaat betrieben: nicht modelliert. -/
  | auslandNichtModelliert
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 27: Beurteilung bei Betrieb im Inland. Der Verzicht (Abs 3) ändert nur etwas, wenn die
    Umsatzgrenzen sonst die Befreiung ergäben (`steuerpflichtigWegenVerzicht`); wer die Grenzen
    überschreitet, ist aus diesem Grund steuerpflichtig, nicht „nur wegen des Verzichts“. `vorjahr` ist der anrechenbare Umsatz des
    vorangegangenen Kalenderjahres, `laufend` der bisher im laufenden Kalenderjahr erzielte
    anrechenbare Umsatz, jeweils in Cent. -/
def lage (inland verzicht : Bool) (vorjahr laufend : Nat) : Lage :=
  if !inland then .auslandNichtModelliert
  else if grenzeCent < vorjahr then .steuerpflichtigWegenVorjahr
  else if laufend ≤ grenzeCent then (if verzicht then .steuerpflichtigWegenVerzicht else .befreit)
  else if 10 * laufend ≤ 11 * grenzeCent then
    (if verzicht then .steuerpflichtigWegenVerzicht else .befreitBisJahresende)
  else .steuerpflichtigAbUeberschreiten

/-- Sind die Umsätze steuerfrei? -/
def befreit (l : Lage) : Bool := l == .befreit || l == .befreitBisJahresende

/-- § 12 Abs 3 Z 1: Vorsteuerabzug ist für Gegenstände, die zu steuerfreien Umsätzen verwendet
    werden, ausgeschlossen. Hier vereinfacht: Wer befreit ist, hat keinen Vorsteuerabzug. `none`: Das
    Unternehmen wird in einem anderen Mitgliedstaat betrieben (`auslandNichtModelliert`), das Modell
    weiß es nicht. -/
def vorsteuerabzug (l : Lage) : Option Bool :=
  if l == .auslandNichtModelliert then none else some (!befreit l)

/-- § 6 Abs 3: Der Verzicht „bindet den Unternehmer mindestens für fünf Kalenderjahre“. Der Verzicht
    gilt ab dem Jahr `v`; gebunden ist er in den Jahren `v` bis `v + 4`. -/
def gebunden (v j : Nat) : Bool := decide (v ≤ j) && decide (j < v + 5)

/-- Der Widerruf kann frühestens mit Wirkung vom Beginn des Jahres `v + 5` ausgeübt werden. -/
def widerrufMoeglich (v j : Nat) : Bool := decide (v + 5 ≤ j)

/-- Mehr bisheriger Umsatz im laufenden Jahr macht die Befreiung nie wahrscheinlicher: Ist man bei
    mehr Umsatz noch befreit, dann auch bei weniger. -/
theorem befreit_monoton {verzicht : Bool} {vor l1 l2 : Nat} (h : l1 ≤ l2)
    (hb : befreit (lage true verzicht vor l2) = true) : befreit (lage true verzicht vor l1) = true := by
  unfold lage befreit at *
  by_cases c2 : grenzeCent < vor
  · simp [c2] at hb
  by_cases c1 : verzicht = true
  · by_cases c3 : l2 ≤ grenzeCent <;> by_cases c4 : 10 * l2 ≤ 11 * grenzeCent <;>
      simp [c1, c2, c3, c4] at hb
  by_cases c3 : l2 ≤ grenzeCent
  · have c3' : l1 ≤ grenzeCent := by omega
    simp [c1, c2, c3']
  by_cases c4 : 10 * l2 ≤ 11 * grenzeCent
  · by_cases c5 : l1 ≤ grenzeCent <;> simp [c1, c2, c5] <;> omega
  · simp [c2, c3, c4] at hb

/-- Die Toleranz gilt nur im laufenden Jahr: Wer im Jahr mehr als 55 000 Euro erzielt hat (auch bis
    60 500 Euro), ist im Folgejahr, ohne Verzicht, nie befreit. -/
theorem toleranz_nicht_im_folgejahr (vor laufend : Nat) (h : grenzeCent < vor) :
    lage true false vor laufend = .steuerpflichtigWegenVorjahr := by
  simp [lage, h]

/-- Der Verzicht überschattet die Umsatzgrenzen nicht: Wer im Vorjahr über 55 000 Euro lag oder im
    laufenden Jahr über 60 500 Euro, ist aus diesem Grund steuerpflichtig, auch wenn er zugleich auf
    die Befreiung verzichtet hat. `steuerpflichtigWegenVerzicht` heißt: nur wegen des Verzichts. -/
theorem verzicht_ueberschattet_grenzen_nicht (vor laufend : Nat) :
    (grenzeCent < vor → lage true true vor laufend = .steuerpflichtigWegenVorjahr) ∧
    (vor ≤ grenzeCent → 10 * laufend > 11 * grenzeCent →
      lage true true vor laufend = .steuerpflichtigAbUeberschreiten) := by
  constructor
  · intro h; simp [lage, h]
  · intro h1 h2
    have h3 : ¬ laufend ≤ grenzeCent := by unfold grenzeCent at *; omega
    simp [lage, Nat.not_lt.mpr h1, h3, Nat.not_le.mpr h2]

/-- Wer befreit ist, hat keinen Vorsteuerabzug (und umgekehrt für alle anderen Lagen mit
    Verzicht oder Steuerpflicht). -/
theorem befreit_kein_vorsteuerabzug (l : Lage) (h : befreit l = true) :
    vorsteuerabzug l = some false := by
  have : l ≠ .auslandNichtModelliert := by
    intro e; subst e; simp [befreit] at h
  simp [vorsteuerabzug, h, this]

/-- Der Verzicht bindet fünf Kalenderjahre: Verzicht ab 2027 bindet 2027 bis 2031, der Widerruf wirkt
    frühestens ab 2032. -/
theorem verzicht_bindet_fuenf_jahre :
    gebunden 2027 2026 = false ∧ gebunden 2027 2027 = true ∧ gebunden 2027 2031 = true ∧
    gebunden 2027 2032 = false ∧ widerrufMoeglich 2027 2031 = false ∧
    widerrufMoeglich 2027 2032 = true := by decide

/-- 40 000 Euro Umsatz im Jahr bei 38 000 Euro im Vorjahr: befreit. -/
theorem vierzigtausend :
    lage true false 3800000 4000000 = .befreit ∧ befreit (lage true false 3800000 4000000) = true ∧
    vorsteuerabzug (lage true false 3800000 4000000) = some false := by decide

/-- 58 000 Euro im Jahr: Toleranz bis zum Jahresende; im Folgejahr nicht mehr befreit. -/
theorem toleranz_beispiel :
    lage true false 3800000 5800000 = .befreitBisJahresende ∧
    lage true false 5800000 100000 = .steuerpflichtigWegenVorjahr := by decide

/-- Die Grenzen genau: 55 000 Euro befreit, 55 000,01 Euro Toleranz, 60 500 Euro Toleranz,
    60 500,01 Euro nicht mehr. Im Vorjahr 55 000 Euro: befreit, 55 000,01 Euro: nicht. -/
theorem ueber_toleranz :
    lage true false 0 5500000 = .befreit ∧ lage true false 0 5500001 = .befreitBisJahresende ∧
    lage true false 0 6050000 = .befreitBisJahresende ∧
    lage true false 0 6050001 = .steuerpflichtigAbUeberschreiten ∧
    lage true false 5500000 0 = .befreit ∧ lage true false 5500001 0 = .steuerpflichtigWegenVorjahr := by
  decide

/-- Verzicht, Ausland und Steuerpflicht: die übrigen Ausgänge. -/
theorem uebrige_lagen :
    lage true true 0 0 = .steuerpflichtigWegenVerzicht ∧
    vorsteuerabzug (lage true true 0 0) = some true ∧
    lage false false 0 0 = .auslandNichtModelliert ∧
    vorsteuerabzug (lage false false 0 0) = none ∧
    lage true true 0 6050000 = .steuerpflichtigWegenVerzicht ∧
    lage true true 20000000 30000000 = .steuerpflichtigWegenVorjahr ∧
    lage true true 0 30000000 = .steuerpflichtigAbUeberschreiten := by decide

/-- Anrechenbar sind nur Umsätze ohne Hilfsgeschäfte und die genannten steuerfreien Umsätze: 70 000
    Euro Gesamtumsatz, davon 20 000 Euro aus dem Verkauf einer Maschine (Hilfsgeschäft), sind 50 000
    Euro. -/
theorem hilfsgeschaefte_ausser_ansatz :
    ({ gesamtCent := 7000000, hilfsgeschaefteCent := 2000000 } : Umsaetze).anrechenbar = 5000000 ∧
    lage true false 0 ({ gesamtCent := 7000000, hilfsgeschaefteCent := 2000000 } : Umsaetze).anrechenbar
      = .befreit := by decide

end AustrianLawLean.UStG.Kleinunternehmer
