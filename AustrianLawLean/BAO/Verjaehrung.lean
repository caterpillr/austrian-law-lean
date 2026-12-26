import AustrianLawLean.AVG.Fristen
import AustrianLawLean.EStG.Veranlagung

/-!
# Verjährung (§§ 207, 208, 209, 209a, 238 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 207 (`NOR40161286`), § 208
(`NOR40143753`), § 209 (`NOR40178362`), § 209a (`NOR40205349`), § 238 (`NOR40246314`).

Zitate:
* **§ 207 Abs 2 BAO:** „Die Verjährungsfrist beträgt bei den Verbrauchsteuern, bei den festen
  Stempelgebühren nach dem II. Abschnitt des Gebührengesetzes 1957, weiters bei den Gebühren gemäß § 17a
  des Verfassungsgerichtshofgesetzes 1953 und § 24a des Verwaltungsgerichtshofgesetzes 1985 drei Jahre,
  bei allen übrigen Abgaben fünf Jahre. Soweit eine Abgabe hinterzogen ist, beträgt die Verjährungsfrist
  zehn Jahre. Das Recht, einen Verspätungszuschlag, Anspruchszinsen, Säumniszuschläge oder
  Abgabenerhöhungen festzusetzen, verjährt gleichzeitig mit dem Recht auf Festsetzung der Abgabe.“
* **§ 207 Abs 5 BAO:** „Abs. 2 zweiter Satz gilt sinngemäß für Abgaben, deren vorsätzliche Verkürzung
  nicht in den Anwendungsbereich des Finanzstrafgesetzes fällt.“
* **§ 208 Abs 1 lit a BAO:** „Die Verjährung beginnt a) in den Fällen des § 207 Abs. 2 mit dem Ablauf des
  Jahres, in dem der Abgabenanspruch entstanden ist, soweit nicht im Abs. 2 ein anderer Zeitpunkt
  bestimmt wird“.
* **§ 208 Abs 2 BAO:** „Bei der Erbschafts- und Schenkungssteuer unterliegenden Erwerben von Todes wegen
  oder Zweckzuwendungen von Todes wegen beginnt die Verjährung frühestens mit Ablauf des Jahres, in dem
  die Abgabenbehörde vom Erwerb oder von der Zweckzuwendung Kenntnis erlangt.“
* **§ 209 Abs 1 BAO:** „Werden innerhalb der Verjährungsfrist (§ 207) nach außen erkennbare Amtshandlungen
  zur Geltendmachung des Abgabenanspruches oder zur Feststellung des Abgabepflichtigen (§ 77) von der
  Abgabenbehörde unternommen, so verlängert sich die Verjährungsfrist um ein Jahr. Die Verjährungsfrist
  verlängert sich jeweils um ein weiteres Jahr, wenn solche Amtshandlungen in einem Jahr unternommen
  werden, bis zu dessen Ablauf die Verjährungsfrist verlängert ist.“
* **§ 209 Abs 3 Satz 1 BAO:** „Das Recht auf Festsetzung einer Abgabe verjährt spätestens zehn Jahre nach
  Entstehung des Abgabenanspruches (§ 4).“
* **§ 209a Abs 1 BAO:** „Einer Abgabenfestsetzung, die in einer Beschwerdevorentscheidung oder in einem
  Erkenntnis zu erfolgen hat, steht der Eintritt der Verjährung nicht entgegen.“
* **§ 209a Abs 2 Satz 1 BAO:** „Hängt eine Abgabenfestsetzung unmittelbar oder mittelbar von der
  Erledigung einer Beschwerde oder eines in Abgabenvorschriften vorgesehenen Antrages (§ 85) ab, so steht
  der Abgabenfestsetzung der Eintritt der Verjährung nicht entgegen, wenn die Beschwerde oder der Antrag
  vor diesem Zeitpunkt eingebracht wird.“
* **§ 209a Abs 4 BAO:** „Abgabenerklärungen gelten als Anträge im Sinn des Abs. 2, wenn die nach Eintritt
  der Verjährung vorzunehmende Abgabenfestsetzung zu einer Gutschrift führen würde.“
* **§ 238 Abs 1 BAO:** „Das Recht eine fällige Abgabe einzuheben und zwangsweise einzubringen, verjährt
  binnen fünf Jahren nach Ablauf des Kalenderjahres, in welchem die Abgabe fällig geworden ist,
  keinesfalls jedoch früher als das Recht zur Festsetzung der Abgabe.“
* **§ 238 Abs 2 BAO:** „Die Verjährung fälliger Abgaben wird durch jede zur Durchsetzung des Anspruches
  unternommene, nach außen erkennbare Amtshandlung, wie durch Mahnung, durch Vollstreckungsmaßnahmen,
  durch Bewilligung einer Zahlungserleichterung oder durch Erlassung eines Haftungsbescheides
  unterbrochen. Mit Ablauf des Jahres, in welchem die Unterbrechung eingetreten ist, beginnt die
  Verjährungsfrist neu zu laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** RAE Rz 1839 und 1841 (BMF-Findok, Fassung 3 ab 26. 3. 2024, GZ 2024-0.234.994; Abschnitt 21.4, Kapitelfassung ab 7. 11. 2014; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **RAE Rz 1839** (Register-Id `bmf-findok/rae/rz-1839`): „Mit der Bestimmung im § 238 Abs. 1 BAO, wonach das Recht, eine fällige Abgabe einzuheben und zwangsweise einzubringen, keinesfalls früher verjährt als das Recht zur Festsetzung der Abgabe, wird verhindert, dass zB bei hinterzogenen Selbstbemessungsabgaben zwar noch die Festsetzung, nicht aber die Einhebung möglich ist“. Und: „Eine nach Fälligkeit der Abgabe erfolgende Verlängerung der Festsetzungsverjährung kann somit ein Hinausschieben des Eintritts der Einhebungsverjährung bewirken.“ Verhältnis zum modellierten Gesetz (§ 238 Abs 1 BAO, `NOR40246314`): **deckt** den Halbsatz, dass die Einhebungsverjährung keinesfalls früher eintritt als die Festsetzungsverjährung (`einhebungEnde`, `einhebung_nie_vor_festsetzung`); dass eine spätere Verlängerung der Festsetzungsfrist die Einhebungsfrist hinausschiebt, folgt im Modell aus dem Parameter `festsetzungEnde`.
* **RAE Rz 1841** (Register-Id `bmf-findok/rae/rz-1841`): „Die Einhebungsverjährungsfrist des § 238 Abs. 1 BAO gilt ausnahmslos für alle Abgaben.“ Und: „Hinsichtlich der Einhebungsverjährung ist im Gegensatz zur Festsetzungsverjährung eine absolute Verjährung (siehe § 209 Abs. 3 BAO) nicht vorgesehen“. Verhältnis zum modellierten Gesetz (§ 238 BAO, `NOR40246314`): **deckt**: § 238 Abs 1 bis 6 enthält keine absolute Grenze, das Modell kennt für die Einhebung keine (`einhebung_mind_fuenf_jahre`, keine Obergrenze); die absolute Grenze des § 209 Abs 3 gilt im Modell nur für die Festsetzung (`festsetzung_nie_nach_absoluter_grenze`). Ob die Aussage „ausnahmslos“ zu Hemmung (Abs 3) und Unterbrechung (Abs 2) passt, sagt die Randzahl nicht (**offen**).

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §207" --gericht Vwgh` (347 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BAO §209 Abs3" --gericht Vwgh` (37 Treffer).
* **VwGH Ro 2022/16/0020** (ECLI:AT:VWGH:2024:RO2022160020.J02): »Die Zehnjahresfrist des § 209 Abs. 3
  BAO beginnt schon mit ‚Entstehung des Abgabenanspruches (§ 4)‘ und nicht nach Maßgabe der in § 208 BAO
  für die Verjährungsfristen nach § 207 BAO getroffenen Regelungen, also nicht etwa erst mit Ablauf des
  Jahres, in dem der Anspruch entstanden« ist (`absoluteGrenze` rechnet ab dem Tag der Entstehung).
* **VwGH Ra 2024/13/0121** (ECLI:AT:VWGH:2025:RA2024130121.L04): »Gemäß § 209a Abs. 1 BAO steht der
  Eintritt der Verjährung einer Abgabenfestsetzung, die in einer Beschwerdevorentscheidung oder in einem
  Erkenntnis zu erfolgen hat, nicht entgegen. Dies gilt auch für die absolute Verjährung iSd § 209 Abs. 3
  BAO« (`festsetzungZulaessig`, Schalter `inBveOderErkenntnis`).
* **VwGH Ro 2022/16/0020** (ECLI:AT:VWGH:2024:RO2022160020.J05): »Das Recht, einen Verspätungszuschlag,
  Anspruchszinsen, Säumniszuschläge oder Abgabenerhöhungen festzusetzen, verjährt gemäß § 207 Abs. 2
  letzter Satz BAO gleichzeitig mit dem Recht auf Festsetzung der Abgabe.« (Das Modell gibt dem
  Säumniszuschlag keine eigene Verjährung.)

## Befunde

* **Antragsfrist der Veranlagung und Verjährung fallen zusammen
  (`antragsfrist_gleich_verjaehrung`):** Das Recht, die Einkommensteuer festzusetzen, verjährt (ohne
  Amtshandlung, ohne Hinterziehung) mit Ablauf des fünften Jahres nach dem Entstehungsjahr; genau bis
  dahin ist der Antrag nach § 41 Abs 2 EStG rechtzeitig (`EStG.Veranlagung.antragRechtzeitig`). Danach
  rettet § 209a Abs 2 und 4 BAO nur noch einen Antrag, der schon vor Eintritt der Verjährung eingebracht
  wurde (`gutschrift_rettet_vor_verjaehrung`).
* **Amtshandlungen verlängern, aber nie über zehn Jahre (`absolute_grenze_beispiel`):** Wer hinterzogen
  hat, wird mit zehn Jahren erfasst; weitere Amtshandlungen schieben das relative Ende hinaus, die
  absolute Grenze des § 209 Abs 3 bleibt (`festsetzung_nie_nach_absoluter_grenze`).
* **Verlängerung nie verkürzend (`verlaengerung_nie_kuerzer`), ohne Amtshandlung keine Verlängerung
  (`ohne_amtshandlung_grundende`).** Eine Amtshandlung im Jahr des Fristendes verlängert um ein weiteres
  Jahr, eine früher im Lauf der Frist nur einmal (`verlaengerung_beispiele`).
* **Hinterziehung nie kürzer (`hinterzogen_nie_kuerzer`).**
* **Einhebungsverjährung (`einhebung_beispiele`):** Fünf Jahre nach Ablauf des Fälligkeitsjahres, bei
  Unterbrechung ab Ablauf des Unterbrechungsjahres neu; nie früher als die Festsetzungsverjährung
  (`einhebung_nie_vor_festsetzung`).

**Annahmen:** Jahre sind Kalenderjahre; „Ablauf des Jahres“ heißt der 31. Dezember. Eine Amtshandlung
verlängert nur, wenn sie nach dem Beginnjahr und höchstens im Jahr des (bisherigen) Fristendes unternommen
wird; die Rechnung folgt dem Wortlaut („in einem Jahr, bis zu dessen Ablauf die Verjährungsfrist
verlängert ist“) und ist ohne Rechtsprechungsbeleg (Lesart). Der Tag der Entstehung des Abgabenanspruchs
(§ 4 BAO, nicht zitiert) ist ein Parameter; für die Einkommensteuer ist es der Ablauf des Jahres, für das
veranlagt wird (Anwendung, nicht zitiert). Die absolute Grenze gilt bis zum Ablauf des Tags, der dem
Entstehungstag zehn Jahre später entspricht (ohne Verschieben auf einen Werktag).

## Nicht modelliert

* § 207 Abs 3 und 4 (Zwangsstrafen, Rückforderung von Beihilfen; nur der Beginn nach § 208 Abs 1 ist gerechnet), § 209 Abs 2 (Hemmung bei höherer Gewalt), Abs 3 Satz 2
  (Erbschaftsteuer), § 209a Abs 3, 5, 6, § 238 Abs 3 bis 6
  (Hemmung, Handpfand, Löschung und Nachsicht).
* **§ 209 Abs 3 Satz 2:** Beim Erwerb von Todes wegen (und der Zweckzuwendung von Todes wegen) endet die
  absolute Frist erst zehn Jahre nach dem Zeitpunkt der Anzeige. Mit gesetztem `kenntnisJahr` rechnet
  `festsetzungsrecht` die absolute Grenze trotzdem ab der Entstehung: Erwerb am 1. 3. 2010, Anzeige
  2022, Beurteilung am 5. 12. 2026 ergibt `verjaehrtAbsolut`, nach Satz 2 besteht das Recht bis 2032
  (relativ bis Ende 2027).
* Welche Handlungen „nach außen erkennbare Amtshandlungen“ sind (Aufrufer), die Verfolgungshandlungen
  nach § 209 Abs 1 Satz 3, und ob eine Abgabe „hinterzogen“ ist (Parameter; die Entscheidung trifft das
  Finanzstrafverfahren, siehe AP 56).
* Eigenständige Verjährung von Nebenansprüchen: § 207 Abs 2 Satz 3 bindet sie an die Abgabe.

@nicht-modelliert 10003940/p207/abs2/satz4: Verjährung der Nebenansprüche folgt der Abgabe, nicht eigens gerechnet.
@nicht-modelliert 10003940/p208/abs1/lite/satz2: Aufhebungsvermerk zu lit f.
@nicht-modelliert 10003940/p207/abs3: Verjährung von Zwangs- und Ordnungsstrafen und Kostenersätzen.
@nicht-modelliert 10003940/p207/abs4: Verjährung der Rückforderung von Beihilfen und Erstattungen.
@nicht-modelliert 10003940/p209/abs2: Hemmung bei höherer Gewalt.
@nicht-modelliert 10003940/p209a/abs3: Bindung an den früheren Bescheid bei Teilverjährung.
@nicht-modelliert 10003940/p209a/abs5: Ersatzbescheid nach Aufhebung durch Beschluss.
@nicht-modelliert 10003940/p209a/abs6: Zurücknahme der Beschwerde nach absoluter Verjährung.
@nicht-modelliert 10003940/p238/abs3: Hemmung der Einhebungsverjährung.
@nicht-modelliert 10003940/p238/abs4: Handpfand.
@nicht-modelliert 10003940/p238/abs5: Löschung und Nachsicht.
@nicht-modelliert 10003940/p238/abs6: Folgen der Verjährung nach Abs 3 bis 5 nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 207, 208, 209, 209a, 238 BAO, VwGH Ro 2022/16/0020, Ra 2024/13/0121 | `antragsfrist_gleich_verjaehrung`, `verlaengerung_nie_kuerzer`, `festsetzung_nie_nach_absoluter_grenze`, `gutschrift_rettet_vor_verjaehrung`, `einhebung_nie_vor_festsetzung`

namespace AustrianLawLean.BAO.Verjaehrung

open AustrianLawLean.AVG.Fristen (Tag Datum plusJahre tagNr)

/-! ## Dauer und Beginn (§§ 207, 208) -/

/-- Die Abgabenarten des § 207 Abs 2 Satz 1 BAO mit abweichender Frist. -/
inductive Abgabenart where
  /-- Verbrauchsteuern (drei Jahre). -/
  | verbrauchsteuer
  /-- Feste Stempelgebühren nach dem II. Abschnitt des GebG 1957 (drei Jahre). -/
  | festeStempelgebuehr
  /-- Gebühren nach § 17a VfGG und § 24a VwGG (drei Jahre). -/
  | gerichtsgebuehr
  /-- Alle übrigen Abgaben, etwa Einkommen-, Umsatz-, Körperschaftsteuer (fünf Jahre). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 207 Abs 2 Satz 1 und 2 BAO (und Abs 5): Länge der Verjährungsfrist in Jahren. Soweit hinterzogen
    (oder nach Abs 5 vorsätzlich verkürzt), zehn Jahre.
    @key 10003940/p207/abs5
    @key 10003940/p207/abs2/satz1, 10003940/p207/abs2/satz2, 10003940/p207/abs2/satz3 -/
def verjaehrungsfrist (a : Abgabenart) (hinterzogen : Bool) : Nat :=
  if hinterzogen then 10 else
  match a with
  | .sonstige => 5
  | _ => 3

/-- Befund: Eine Hinterziehung macht die Frist nie kürzer. -/
theorem hinterzogen_nie_kuerzer (a : Abgabenart) :
    verjaehrungsfrist a false ≤ verjaehrungsfrist a true := by
  cases a <;> decide

/-- Beispiele für die Fristen: drei Jahre bei Verbrauchsteuern, fünf sonst, zehn bei Hinterziehung. -/
example :
    verjaehrungsfrist .verbrauchsteuer false = 3 ∧ verjaehrungsfrist .sonstige false = 5 ∧
    verjaehrungsfrist .sonstige true = 10 ∧ verjaehrungsfrist .gerichtsgebuehr true = 10 := by
  decide

/-- § 208 Abs 1 lit a und Abs 2 BAO: das Jahr, mit dessen Ablauf die Verjährung beginnt. Grundsätzlich das
    Entstehungsjahr; bei Erbschafts- und Schenkungssteuer frühestens das Jahr der Kenntnis der Behörde
    (`kenntnisJahr`, nur dort `some`).
    @key 10003940/p208/abs2 -/
def beginnJahr (entstehungsjahr : Nat) (kenntnisJahr : Option Nat) : Nat :=
  match kenntnisJahr with
  | none => entstehungsjahr
  | some kj => max entstehungsjahr kj

/-- Das Jahr, mit dessen Ablauf die Verjährungsfrist von `frist` Jahren ohne Verlängerung endet. -/
def grundEndeJahr (beginn frist : Nat) : Nat := beginn + frist

/-! ## Verlängerung durch Amtshandlungen (§ 209 Abs 1) -/

/-- § 209 Abs 1 BAO: Verlängerung um jeweils ein Jahr. `lower` ist die obere Grenze des vorigen Fensters
    (zuerst das Beginnjahr), `cur` das aktuelle Endjahr; liegt eine Amtshandlung nach `lower` und
    höchstens im Jahr `cur`, endet die Frist ein Jahr später. Der Brennstoff `f` begrenzt die Schritte.
    @key 10003940/p209/abs1/satz3 -/
def verlaengere (h : List Nat) : Nat → Nat → Nat → Nat
  | 0, _, cur => cur
  | f + 1, lower, cur =>
    if h.any (fun y => decide (lower < y ∧ y ≤ cur)) then verlaengere h f cur (cur + 1) else cur

/-- Das Jahr, mit dessen Ablauf die Verjährung des Rechts auf Festsetzung eintritt (relative Frist mit
    Verlängerungen); `amtshandlungen` sind die Jahre der nach außen erkennbaren Amtshandlungen.
    @key 10003940/p209/abs1/satz1, 10003940/p209/abs1/satz2 -/
def endeJahr (beginn frist : Nat) (amtshandlungen : List Nat) : Nat :=
  verlaengere amtshandlungen (amtshandlungen.length + 1) beginn (grundEndeJahr beginn frist)

/-- Hilfssatz: Die Verlängerung verkürzt nie. -/
theorem verlaengere_ge (h : List Nat) : ∀ (f lower cur : Nat), cur ≤ verlaengere h f lower cur := by
  intro f
  induction f with
  | zero => intro lower cur; simp [verlaengere]
  | succ f ih =>
    intro lower cur
    unfold verlaengere
    split
    · have := ih cur (cur + 1)
      omega
    · exact Nat.le_refl _

/-- Befund: Amtshandlungen machen die Verjährungsfrist nie kürzer. -/
theorem verlaengerung_nie_kuerzer (beginn frist : Nat) (h : List Nat) :
    grundEndeJahr beginn frist ≤ endeJahr beginn frist h :=
  verlaengere_ge h _ _ _

/-- Befund: Ohne Amtshandlung keine Verlängerung. -/
theorem ohne_amtshandlung_grundende (beginn frist : Nat) :
    endeJahr beginn frist [] = grundEndeJahr beginn frist := by
  simp [endeJahr, verlaengere, grundEndeJahr]

/-- Beispiele (Entstehung der Einkommensteuer 2020 zum 31. Dezember 2020, Beginnjahr 2020, fünf Jahre,
    also ohne Verlängerung Ende 2025): Eine Amtshandlung 2023 verlängert auf 2026; Amtshandlungen 2023
    und 2026 auf 2027 (die zweite liegt im Verlängerungsjahr); zwei Amtshandlungen 2022 und 2023
    verlängern nur einmal (2026); eine Amtshandlung im Entstehungsjahr 2020 oder nach dem Fristende
    (2027) verlängert nichts. -/
theorem verlaengerung_beispiele :
    endeJahr 2020 5 [] = 2025 ∧ endeJahr 2020 5 [2023] = 2026 ∧ endeJahr 2020 5 [2023, 2026] = 2027 ∧
    endeJahr 2020 5 [2022, 2023] = 2026 ∧ endeJahr 2020 5 [2020] = 2025 ∧
    endeJahr 2020 5 [2027] = 2025 := by
  decide

/-! ## Das Recht auf Festsetzung (§ 207 bis 209) -/

/-- Ein Abgabenanspruch, dessen Festsetzung geprüft wird. -/
structure Anspruch where
  /-- Abgabenart (Dauer der Frist). -/
  art : Abgabenart := .sonstige
  /-- Soweit hinterzogen (oder § 207 Abs 5): zehn Jahre. -/
  hinterzogen : Bool := false
  /-- Tag der Entstehung des Abgabenanspruchs (§ 4 BAO). -/
  entstehung : Datum
  /-- Nur bei Erbschafts- und Schenkungssteuer: Jahr der Kenntnis der Behörde (§ 208 Abs 2).
      **Achtung:** Wird es gesetzt, kann `absoluteGrenze` zu früh enden: Bei einem Erwerb von Todes
      wegen verjährt das Recht auf Festsetzung nach § 209 Abs 3 Satz 2 BAO spätestens zehn Jahre nach dem
      Zeitpunkt der Anzeige, das Modell rechnet immer ab der Entstehung (Satz 1). -/
  kenntnisJahr : Option Nat := none
  /-- Jahre der nach außen erkennbaren Amtshandlungen (§ 209 Abs 1). -/
  amtshandlungen : List Nat := []
  deriving Repr

/-- Das Jahr, mit dessen Ablauf die relative Verjährung eintritt. -/
def Anspruch.relativesEndeJahr (a : Anspruch) : Nat :=
  endeJahr (beginnJahr a.entstehung.jahr a.kenntnisJahr) (verjaehrungsfrist a.art a.hinterzogen)
    a.amtshandlungen

/-- § 209 Abs 3 Satz 1 BAO: der letzte Tag, an dem das Recht auf Festsetzung besteht (zehn Jahre nach der
    Entstehung, gerechnet vom Entstehungstag, nicht erst vom Ablauf des Jahres: VwGH Ro 2022/16/0020).
    Nicht modelliert ist Satz 2 (Erwerb von Todes wegen oder Zweckzuwendung von Todes wegen: spätestens
    zehn Jahre nach dem Zeitpunkt der Anzeige): Für solche Fälle ist das Ergebnis `verjaehrtAbsolut` nicht
    verlässlich, wenn die Anzeige später als die Entstehung erfolgte.
    @key 10003940/p209/abs3 -/
def Anspruch.absoluteGrenze (a : Anspruch) : Tag := (plusJahre a.entstehung 10).toTag

/-- Ergebnis: Besteht das Recht auf Festsetzung noch? -/
inductive Festsetzung where
  /-- Das Recht besteht (keine Verjährung eingetreten). -/
  | moeglich
  /-- Relative Verjährung eingetreten (§ 207, 208, 209 Abs 1). -/
  | verjaehrtRelativ
  /-- Absolute Verjährung eingetreten (§ 209 Abs 3). -/
  | verjaehrtAbsolut
  deriving DecidableEq, Repr

/-- Besteht das Recht, die Abgabe festzusetzen, am Tag `heute`? Die absolute Grenze geht vor.
    @key 10003940/p207/abs1 -/
def festsetzungsrecht (a : Anspruch) (heute : Tag) : Festsetzung :=
  if a.absoluteGrenze < heute then .verjaehrtAbsolut
  else if tagNr a.relativesEndeJahr 12 31 < heute then .verjaehrtRelativ
  else .moeglich

/-- Befund: Das Recht auf Festsetzung besteht nie nach der absoluten Grenze des § 209 Abs 3. -/
theorem festsetzung_nie_nach_absoluter_grenze (a : Anspruch) (heute : Tag)
    (h : festsetzungsrecht a heute = .moeglich) : heute ≤ a.absoluteGrenze := by
  unfold festsetzungsrecht at h
  by_cases hc : a.absoluteGrenze < heute
  · simp [hc] at h
  · exact Nat.not_lt.mp hc

/-- Befund: Antragsfrist des § 41 Abs 2 EStG und Verjährung der Einkommensteuer decken sich: Ein Antrag im
    Jahr `j` für das Veranlagungsjahr `v` ist genau dann rechtzeitig, wenn `j` nicht nach dem Jahr
    liegt, mit dessen Ablauf das Recht auf Festsetzung (fünf Jahre, ohne Amtshandlung, ohne
    Hinterziehung) verjährt. -/
theorem antragsfrist_gleich_verjaehrung (v j : Nat) :
    EStG.Veranlagung.antragRechtzeitig v j = true ↔
      j ≤ endeJahr (beginnJahr v none) (verjaehrungsfrist .sonstige false) [] := by
  simp [EStG.Veranlagung.antragRechtzeitig, ohne_amtshandlung_grundende, grundEndeJahr, beginnJahr,
    verjaehrungsfrist]

/-- Beispiele (Stand 5. Dezember 2026; Entstehung der Einkommensteuer 2020 am 31. Dezember 2020 und
    2021 am 31. Dezember 2021): 2020 ohne Amtshandlung verjährt (Ende 2025); mit einer Amtshandlung 2023
    besteht das Recht bis Ende 2026; 2021 besteht ohne Amtshandlung bis Ende 2026. Bei Hinterziehung
    besteht es zehn Jahre, danach: mit Amtshandlungen würde das relative Ende (Ende 2032) hinausgehen,
    aber die absolute Grenze (31. Dezember 2030) setzt sich durch. -/
theorem absolute_grenze_beispiel :
    let heute := tagNr 2026 12 5
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩ } heute = .verjaehrtRelativ ∧
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩, amtshandlungen := [2023] } heute = .moeglich ∧
    festsetzungsrecht { entstehung := ⟨2021, 12, 31⟩ } heute = .moeglich ∧
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩, hinterzogen := true } (tagNr 2030 12 31) = .moeglich ∧
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩, hinterzogen := true,
                        amtshandlungen := [2022, 2030, 2031] } (tagNr 2031 1 1) = .verjaehrtAbsolut ∧
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩, art := .verbrauchsteuer } heute
      = .verjaehrtRelativ := by
  decide

/-! ## Festsetzung trotz Verjährung (§ 209a) -/

/-- Die Gründe des § 209a, aus denen die Verjährung der Festsetzung nicht entgegensteht. -/
structure Ausnahmen where
  /-- Abs 1: Die Festsetzung ist in einer Beschwerdevorentscheidung oder in einem Erkenntnis zu treffen. -/
  inBveOderErkenntnis : Bool := false
  /-- Abs 2 Satz 1: Eine Beschwerde oder ein Antrag, von deren Erledigung die Festsetzung abhängt, wurde
      vor Eintritt der Verjährung eingebracht. -/
  beschwerdeOderAntragVorVerjaehrung : Bool := false
  /-- Abs 4 (mit Abs 2): Die Abgabenerklärung wurde vor Eintritt der Verjährung eingebracht und die
      Festsetzung führt zu einer Gutschrift. -/
  erklaerungVorVerjaehrungMitGutschrift : Bool := false
  deriving Repr

/-- § 209a Abs 1, 2 und 4 BAO: Ist die Festsetzung zulässig? Wenn das Recht noch besteht oder einer der
    Gründe vorliegt. Die weiteren Fälle (Abs 3, 5, 6) sind nicht modelliert.
    @key 10003940/p209a/abs1, 10003940/p209a/abs4
    @key 10003940/p209a/abs2/satz1 -/
def festsetzungZulaessig (a : Anspruch) (heute : Tag) (e : Ausnahmen) : Bool :=
  decide (festsetzungsrecht a heute = .moeglich) || e.inBveOderErkenntnis ||
    e.beschwerdeOderAntragVorVerjaehrung || e.erklaerungVorVerjaehrungMitGutschrift

/-- Befund: In einer Beschwerdevorentscheidung oder einem Erkenntnis steht die Verjährung nie entgegen. -/
theorem bve_ignoriert_verjaehrung (a : Anspruch) (heute : Tag) (e : Ausnahmen)
    (h : e.inBveOderErkenntnis = true) : festsetzungZulaessig a heute e = true := by
  simp [festsetzungZulaessig, h]

/-- Befund: Eine vor Eintritt der Verjährung eingebrachte Erklärung, die zu einer Gutschrift führt,
    rettet die Festsetzung. -/
theorem gutschrift_rettet_vor_verjaehrung (a : Anspruch) (heute : Tag) (e : Ausnahmen)
    (h : e.erklaerungVorVerjaehrungMitGutschrift = true) : festsetzungZulaessig a heute e = true := by
  simp [festsetzungZulaessig, h]

/-- Beispiele für beide Ausgänge: Einkommensteuer 2020, Stand 5. Dezember 2026, verjährt: ohne Gründe
    unzulässig; mit einem Antrag, der 2025 eingebracht wurde (Gutschrift), zulässig. -/
theorem zulaessig_beispiele :
    let heute := tagNr 2026 12 5
    let a : Anspruch := { entstehung := ⟨2020, 12, 31⟩ }
    festsetzungZulaessig a heute {} = false ∧
    festsetzungZulaessig a heute { erklaerungVorVerjaehrungMitGutschrift := true } = true ∧
    festsetzungZulaessig { a with entstehung := ⟨2021, 12, 31⟩ } heute {} = true := by
  decide

/-! ## Beginn in den weiteren Fällen (§ 208 Abs 1), besondere Höchstfristen (§ 209 Abs 3 bis 5), § 209a Abs 2 Satz 2 -/

/-- Der Fall des § 208 Abs 1. -/
inductive Beginnfall where
  /-- lit a: Fälle des § 207 Abs 2. -/
  | entstehung
  /-- lit b: Strafen und Kostenersätze (§ 207 Abs 3). -/
  | strafe
  /-- lit c: Rückforderung von Beihilfen, Erstattungen, Vergütungen, Abgeltungen (§ 207 Abs 4). -/
  | rueckforderung
  /-- lit d: Fälle des § 200. -/
  | ungewissheit
  /-- lit e: rückwirkendes Ereignis (§ 295a). -/
  | rueckwirkendesEreignis
  deriving DecidableEq, Repr

/-- Die Jahre der Ereignisse, die den Beginn bestimmen. -/
structure Beginnjahre where
  entstehung : Nat
  strafvoraussetzung : Nat
  leistung : Nat
  ungewissheitBeseitigt : Nat
  ereignis : Nat
  deriving Repr

/-- § 208 Abs 1 lit a bis e: das Jahr, mit dessen Ablauf die Verjährung beginnt.
    @key 10003940/p208/abs1/satz1, 10003940/p208/abs1/lita, 10003940/p208/abs1/litb, 10003940/p208/abs1/litc, 10003940/p208/abs1/litd,
      @key 10003940/p208/abs1/lite/satz1 -/
def beginnJahr208 (j : Beginnjahre) : Beginnfall → Nat
  | .entstehung => j.entstehung
  | .strafe => j.strafvoraussetzung
  | .rueckforderung => j.leistung
  | .ungewissheit => j.ungewissheitBeseitigt
  | .rueckwirkendesEreignis => j.ereignis

/-- § 209 Abs 4: Ersetzen einer vorläufigen durch eine endgültige Festsetzung wegen beseitigter Ungewissheit: spätestens fünfzehn Jahre
    nach Entstehung.
    @key 10003940/p209/abs4 -/
def grenzeVorlaeufig (entstehung : Datum) : Tag := (plusJahre entstehung 15).toTag

/-- § 209 Abs 5: Ist nach dem EStG oder UmgrStG abgesprochen, aber nicht festgesetzt worden, verjährt das Recht spätestens zehn Jahre nach
    Ablauf des Jahres des rückwirkenden Ereignisses.
    @key 10003940/p209/abs5 -/
def grenzeAbs5 (ereignisJahr : Nat) : Tag := tagNr (ereignisJahr + 10) 12 31

/-- § 209a Abs 2 Satz 2: Die Verjährung steht auch nicht entgegen, wenn die Aufhebung nach § 299 Abs 1 vor Ablauf der Jahresfrist des § 302
    Abs 1 oder die Wiederaufnahme nach § 303 Abs 1 vor Ablauf der Frist des § 304 lit b beantragt oder durchgeführt wird.
    @key 10003940/p209a/abs2/satz2 -/
def festsetzungNachAufhebung (a : Anspruch) (heute : Tag) (e : Ausnahmen) (aufhebungRechtzeitig wiederaufnahmeRechtzeitig : Bool) :
    Bool :=
  festsetzungZulaessig a heute e || aufhebungRechtzeitig || wiederaufnahmeRechtzeitig

/-- Beginn je Fall, Höchstfristen und Aufhebung. -/
example :
    let j : Beginnjahre := ⟨2020, 2021, 2022, 2023, 2024⟩
    beginnJahr208 j .entstehung = 2020 ∧ beginnJahr208 j .strafe = 2021 ∧ beginnJahr208 j .rueckforderung = 2022 ∧
    beginnJahr208 j .ungewissheit = 2023 ∧ beginnJahr208 j .rueckwirkendesEreignis = 2024 ∧
    grenzeVorlaeufig ⟨2020, 12, 31⟩ = tagNr 2035 12 31 ∧ grenzeAbs5 2024 = tagNr 2034 12 31 ∧
    festsetzungNachAufhebung { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) {} false false = false ∧
    festsetzungNachAufhebung { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) {} true false = true ∧
    festsetzungNachAufhebung { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) {} false true = true := by
  decide

/-! ## Einhebungsverjährung (§ 238) -/

/-- § 238 Abs 1 und 2 BAO: Jahr, mit dessen Ablauf das Recht auf Einhebung und zwangsweise Einbringung
    verjährt. `cur` ist das aktuelle Endjahr (zuerst Fälligkeitsjahr plus fünf), `u` die Jahre der
    Unterbrechungen durch Amtshandlungen (Mahnung, Vollstreckung, Zahlungserleichterung, Haftungsbescheid).
    Eine Unterbrechung in einem Jahr `y` bis zum Fristende beginnt die Frist mit Ablauf von `y` neu (der Schritt
    wiederholt sich, bis keine Unterbrechung mehr in das laufende Fristende fällt). -/
def einhebungSchritt (u : List Nat) : Nat → Nat → Nat
  | 0, cur => cur
  | f + 1, cur =>
    match u.find? (fun y => decide (y ≤ cur ∧ cur < y + 5)) with
    | some y => einhebungSchritt u f (y + 5)
    | none => cur

/-- Jahr der Einhebungsverjährung: nie früher als das Recht zur Festsetzung (`festsetzungEnde`,
    § 238 Abs 1 letzter Halbsatz). 
    @key 10003940/p238/abs1, 10003940/p238/abs2 -/
def einhebungEnde (faelligJahr : Nat) (unterbrechungen : List Nat) (festsetzungEnde : Nat) : Nat :=
  max (einhebungSchritt unterbrechungen (unterbrechungen.length + 1) (faelligJahr + 5)) festsetzungEnde

/-- Hilfssatz: Der Schritt verkürzt nie. -/
theorem einhebungSchritt_ge (u : List Nat) : ∀ (f cur : Nat), cur ≤ einhebungSchritt u f cur := by
  intro f
  induction f with
  | zero => intro cur; simp [einhebungSchritt]
  | succ f ih =>
    intro cur
    unfold einhebungSchritt
    split
    · rename_i y hy
      have h0 := List.find?_some hy
      simp at h0
      have h1 := ih (y + 5)
      omega
    · exact Nat.le_refl _

/-- Befund: Die Einhebungsverjährung tritt nie vor Ablauf von fünf Jahren nach dem Fälligkeitsjahr ein. -/
theorem einhebung_mind_fuenf_jahre (j : Nat) (u : List Nat) (e : Nat) :
    j + 5 ≤ einhebungEnde j u e := by
  have := einhebungSchritt_ge u (u.length + 1) (j + 5)
  unfold einhebungEnde
  omega

/-- Befund: Die Einhebungsverjährung tritt nie vor der Festsetzungsverjährung ein. -/
theorem einhebung_nie_vor_festsetzung (j : Nat) (u : List Nat) (e : Nat) :
    e ≤ einhebungEnde j u e := by
  unfold einhebungEnde
  omega

/-- Beispiele: Fällig 2027 ergibt Ende 2032; eine Mahnung 2030 (innerhalb der Frist) bringt Ende 2035; eine
    Mahnung 2033 (nach dem Fristende) ändert nichts; zwei Unterbrechungen 2030 und 2035 ergeben Ende
    2040. Bei langer Festsetzungsfrist (Ende 2036) gilt diese. -/
theorem einhebung_beispiele :
    einhebungEnde 2027 [] 2030 = 2032 ∧ einhebungEnde 2027 [2030] 2030 = 2035 ∧
    einhebungEnde 2027 [2033] 2030 = 2032 ∧ einhebungEnde 2027 [2030, 2035] 2030 = 2040 ∧
    einhebungEnde 2027 [] 2036 = 2036 := by
  decide

end AustrianLawLean.BAO.Verjaehrung
