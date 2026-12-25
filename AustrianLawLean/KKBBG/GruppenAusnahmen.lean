import AustrianLawLean.KKBBG.Gruppen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz: Ausnahmen und Zählregeln zur Gruppengröße (§ 10 Abs 2 bis 6)

Wortlaut aus dem RIS (Gesetzesnummer 20000229), CC BY 4.0. Fassungen von § 10: LKT40017872 (1. September
2023 bis 31. Dezember 2024), LKT40020077 (1. Jänner 2025 bis 31. Dezember 2026) und LKT40020078 (ab 1. Jänner 2027). Abs 3 bis 6
lauten in LKT40017872 wie in LKT40020077; LKT40020078 ändert Abs 4.

§ 10 Abs 2 lit d (beide Fassungen): „in einer alterserweiterten Kindergruppe mit Kindern ab dem vollendeten dritten Lebensjahr bis
zum Ende der Schulpflicht, wobei davon höchstens neun Kinder schulpflichtig sein dürfen“

§ 10 Abs 3: „In Gruppen nach Abs. 2 lit. a, c, d oder e dürfen gemäß § 3 höchstens fünf Kinder mit Behinderung pro Gruppe
aufgenommen werden, wobei ein Kind mit Behinderung doppelt zu zählen ist.“

§ 10 Abs 4, Fassung LKT40020077: „Die Landesregierung darf auf Antrag der Leiterin einer Kinderbildungs- und
-betreuungseinrichtung eine geringfügige, höchstens jedoch zwei Kinder umfassende Erhöhung der Kinderzahl gemäß Abs. 2
genehmigen, wenn von diesen höchstens ein Kind anwesend ist sowie die räumlichen und personellen Voraussetzungen hierfür
gegeben sind […]“. Die Fassung LKT40020078 fügt nach „wenn von diesen“ ein: „ausgenommen in Einrichtungen nach Abs. 2 lit. a
oder d,“.

§ 10 Abs 4 lit a und b: „a) bei einer Gruppe einer Kindertagesstätte die Aufnahme des weiteren Kindes zur Gewährleistung der
Vereinbarkeit von Beruf und Familie frühestens zwei Monate vor Arbeitsbeginn des bisher betreuenden Erziehungsberechtigten,
wenn eine Betreuung durch keinen anderen Erziehungsberechtigten möglich ist, oder aus vergleichbaren sozialen Gründen
notwendig ist oder b) bei anderen Gruppen nach Abs. 2 die Aufnahme des weiteren Kindes aufgrund der Situation der
Erziehungsberechtigten, der konkreten Bedarfslage, der zeitlichen Befristung der Überschreitung der Kinderzahl oder aus
ähnlichen Gründen gerechtfertigt ist. Bei Inklusionsgruppen nach § 1 Abs. 2 lit. j ist eine Überschreitung der Kinderzahl
unzulässig.“

§ 10 Abs 5: „Die Landesregierung darf auf Antrag einer Trägerin im Einzelfall eine Gruppengröße von 27 Kindern in einer
Kindergartengruppe genehmigen, wenn aufgrund der Bedarfsplanung keine Steigerung der Kinderzahl in den nächsten Jahren zu
erwarten ist und die Größe und Struktur der Kinderbildungs- und -betreuungseinrichtung keine weitere Kindergartengruppe
rechtfertigt. Die Genehmigung hat befristet für höchstens drei Jahre zu erfolgen. Abs. 3 ist in diesen Fällen anwendbar.“

§ 10 Abs 6: „Während der Hauptferien im Sinne des Kärntner Schulgesetzes oder eines Teiles davon gilt Abs. 2 oder 5 mit der
Maßgabe, dass weitere Kinder befristet für die Dauer der Hauptferien oder eines Teiles davon in eine Gruppe aufgenommen
werden dürfen, wenn die Zahl der gleichzeitig anwesenden Kinder die Höchstzahl gemäß Abs. 2 oder 5 nicht überschreitet.“

§ 6 Abs 5 (LKT40021368), erster Halbsatz: „Die Landesregierung darf unter Bedachtnahme auf § 5 sowie einer auf dieser
Grundlage erlassenen Verordnung in der Bewilligung die Höchstzahl der Kinder, die in die Kinderbildungs- und
-betreuungseinrichtung aufgenommen werden dürfen, abweichend von § 10 verringern, wenn die Größe des Gebäudes und der
Liegenschaften eine Einschränkung erforderlich macht“.

## Geltungsbeginn

Die Funktionen mit `stichtag` rechnen ab dem 1. September 2023 (Beginn der Fassung LKT40017872), ab dem 1. Jänner 2027 nach
der Fassung LKT40020078. Für frühere Tage geben sie `offen`: die früheren Fassungen sind nicht gelesen. Die Fassung LKT40017872
staffelte die Höchstzahl in Abs 2 lit a und d anders (2025/26 23, 2026/27 22, 2027/28 21, ab 2028/29 20); für die Jahre, in denen
sie galt (2023/24 und 2024/25, je 24), stimmt sie mit `KKBBG.Gruppen.hoechstzahl` überein.

## Lesart

* **Doppelzählung nur bei der Gesamtzahl.** „doppelt zu zählen“ wird auf die Höchstzahl der Gruppe bezogen. Ob ein Kind mit
  Behinderung auch bei den Teilgrenzen (sieben Kinder unter drei Jahren nach lit c, neun schulpflichtige Kinder nach lit d)
  doppelt zählt, sagt der Wortlaut nicht: Liegt die Teilgrenze nach Köpfen ein und nach Doppelzählung nicht, ist das Ergebnis
  `offen`.
* **Niedrigere Höchstzahl aus der Bewilligung** (§ 6 Abs 5): `belegungZulaessig` nimmt sie als Eingabe. Das Gesetz spricht von
  der Höchstzahl der Kinder der Einrichtung; das Modell nimmt die auf die Gruppe entfallende Zahl und zählt Kinder mit
  Behinderung auch gegen sie doppelt (Lesart).
* **Köpfe.** `zusaetzlich` und `davonAnwesend` (Abs 4) sowie `aufgenommen` und `gleichzeitigAnwesend` (Abs 6) sind Köpfe; ob
  Kinder mit Behinderung hier doppelt zählen, sagt der Wortlaut nicht. Widersprüchliche Zahlen (mehr Kinder einer Teilgruppe als
  insgesamt, mehr Anwesende als Zusätzliche) geben `offen`.
* **Kein Antrag, keine Genehmigung.** Abs 4 und 5 sagen „darf … genehmigen“. `ja` heißt nur: die Voraussetzungen des Textes
  liegen vor, die Landesregierung darf genehmigen; ein Anspruch folgt daraus nicht.
* **„von diesen“** (Abs 4) sind die höchstens zwei zusätzlichen Kinder.
* **Zwei Monate** (Abs 4 lit a): Die Aufnahme ist „frühestens zwei Monate vor Arbeitsbeginn“, wenn zwei Monate nach dem
  Aufnahmetag (Klemmregel am Monatsende) der Arbeitsbeginn nicht danach liegt. Ergibt das Rückwärtsrechnen vom Arbeitsbeginn
  einen anderen Tag (Monatsende), ist das Ergebnis `offen`. Ob „frühestens zwei Monate vor Arbeitsbeginn“ auch für die
  zweite Möglichkeit („aus vergleichbaren sozialen Gründen“) gilt, liest das Modell als nein: diese steht für sich.
* **Kindergartengruppe** (Abs 5): die Gruppe des allgemeinen Kindergartens (lit a). Nach § 1 Abs 2 lit b sind auch
  Förderkindergärten und alterserweiterte Kindergruppen „Kindergärten“; ob Abs 5 für sie gilt, ist `offen`. Für Horte und
  Kindertagesstätten ist die Zahl 27 nicht geregelt (`none`).
* **Befristung** (Abs 5): höchstens drei Jahre; das Modell vergleicht die beantragte Dauer in Monaten (36) und rechnet kein Ende.
* **Hauptferien** (Abs 6): Die Höchstzahl gilt für die gleichzeitig anwesenden Kinder; ob weitere Kinder aufgenommen werden,
  ist eine Befugnis („dürfen“).

## Rechtsprechung

Abgefragt am 24.12.2026: Landesverwaltungsgericht und VwGH nach der Norm ‚K-KBBG‘ ohne Treffer. Keine Rechtssätze zu § 10
gefunden.

## Nicht modelliert

* § 10 Abs 1 (Gruppenbildung) und die Frage, wer ein Kind mit Behinderung ist (§ 1 Abs 2, § 3).
* Fassungen von § 10 vor dem 1. September 2023.
* § 3 Abs 1 und 2: ob ein Kind mit Behinderung überhaupt aufgenommen werden darf; die Zählregeln setzen die Aufnahme voraus.
* Sonderformen mit Bewilligung (§ 17a), die von §§ 5, 10 und 11 Abs 2 abweichen dürfen.
* Die weiteren Bestimmungen zum Personaleinsatz (Gruppenpersonal) und zu Inklusionsgruppen (§ 1 Abs 2 lit j) außer dem
  Verbot der Überschreitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 2 bis 6 K-KBBG (Kärnten): Doppelzählung bei Behinderung, neun Schulpflichtige, Erhöhung um zwei Kinder (Fassungen 2025 und 2027), 27 Kinder, Hauptferien | `gesamtzahlMitBehinderung`, `erhoehungGenehmigungsfaehig`, `erhoehung_2027_lockerung`, `hauptferienZulaessig`

namespace AustrianLawLean.KKBBG.GruppenAusnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KKBBG.Gruppen

/-! ## Fassungen -/

/-- Erster Tag der Fassung LKT40017872 des § 10, ab der das Modell Abs 3 bis 6 rechnet. -/
def beginnFassung2023 : Datum := ⟨2023, 9, 1⟩

/-- Erster Tag der Fassung LKT40020078 des § 10. -/
def beginnFassung2027 : Datum := ⟨2027, 1, 1⟩

/-! ## Abs 3: Kinder mit Behinderung -/

/-- § 10 Abs 3: Gilt die Regel für die Gruppenart? Lit a, c, d und e. -/
def behinderungsregelGilt : Gruppenart → Bool
  | .allgemeinerKindergarten => true
  | .alterserweitertKleinkinder => true
  | .alterserweitertKinder => true
  | .allgemeinerHort => true
  | _ => false

/-- § 10 Abs 3: die für die Höchstzahl gezählte Zahl der Kinder. `kinder` sind alle Kinder (Köpfe), `mitBehinderung` davon die
mit Behinderung; in Gruppen nach lit a, c, d und e zählt jedes davon doppelt. -/
def gesamtzahlMitBehinderung (g : Gruppenart) (kinder mitBehinderung : Nat) : Nat :=
  if behinderungsregelGilt g then kinder + mitBehinderung else kinder

/-- Eine Gruppe mit ihren Zahlen. Alle Felder sind Pflicht. -/
structure Belegung where
  /-- Gruppenart nach Abs 2. -/
  art : Gruppenart
  /-- Zahl der Kinder (Köpfe). -/
  kinder : Nat
  /-- Davon Kinder mit Behinderung. -/
  mitBehinderung : Nat
  /-- Davon zu Beginn des Kindergartenjahres noch nicht drei Jahre alt (nur lit c). -/
  unterDrei : Nat
  /-- Davon Kinder mit Behinderung unter drei Jahren. -/
  unterDreiMitBehinderung : Nat
  /-- Davon schulpflichtig (nur lit d). -/
  schulpflichtig : Nat
  /-- Davon schulpflichtige Kinder mit Behinderung. -/
  schulpflichtigMitBehinderung : Nat

/-- Mehr Kinder einer Teilgruppe als insgesamt, auch mehr ohne Behinderung als Kinder ohne Behinderung: eine unmögliche Eingabe. -/
def Belegung.widerspruechlich (b : Belegung) : Bool :=
  decide (b.kinder < b.mitBehinderung ∨ b.kinder < b.unterDrei ∨ b.kinder < b.schulpflichtig ∨
    b.unterDrei < b.unterDreiMitBehinderung ∨ b.schulpflichtig < b.schulpflichtigMitBehinderung ∨
    b.mitBehinderung < b.unterDreiMitBehinderung ∨ b.mitBehinderung < b.schulpflichtigMitBehinderung ∨
    b.kinder - b.mitBehinderung < b.unterDrei - b.unterDreiMitBehinderung ∨
    b.kinder - b.mitBehinderung < b.schulpflichtig - b.schulpflichtigMitBehinderung)

/-- § 10 Abs 2 lit c und d: die Teilgrenze der Gruppenart als `(Grenze, Kinder nach Köpfen, davon mit Behinderung)`;
`none`, wenn die Art keine Teilgrenze hat. -/
def teilgrenze (b : Belegung) : Option (Nat × Nat × Nat) :=
  match b.art with
  | .alterserweitertKleinkinder => some (7, b.unterDrei, b.unterDreiMitBehinderung)
  | .alterserweitertKinder => some (9, b.schulpflichtig, b.schulpflichtigMitBehinderung)
  | _ => none

/-- Die Teilgrenze als Wertung: nach Köpfen überschritten `nein`, auch bei Doppelzählung eingehalten `ja`, dazwischen `offen`
(Lesart, siehe Kopf). -/
def teilgrenzeEingehalten (b : Belegung) : Wertung :=
  match teilgrenze b with
  | none => .ja
  | some (grenze, koepfe, behindert) =>
    if grenze < koepfe then .nein
    else if koepfe + behindert ≤ grenze then .ja
    else .offen

/-- § 10 Abs 2 und 3 (ohne Abs 4 bis 6): Ist die Belegung im Kindergartenjahr `jahr` zulässig? Höchstzahl mit Doppelzählung,
höchstens fünf Kinder mit Behinderung in lit a, c, d, e, Teilgrenze nach lit c oder d. `bewilligt` ist die in der Bewilligung
nach § 6 Abs 5 verringerte Höchstzahl (`none`: nicht verringert). `none` als Ergebnis für Jahre vor 2023/24. -/
def belegungZulaessig (jahr : Nat) (bewilligt : Option Nat) (b : Belegung) : Option Wertung :=
  (hoechstzahl jahr b.art).map fun h =>
    if b.widerspruechlich then .offen
    else if (match bewilligt with | some n => min h n | none => h) < gesamtzahlMitBehinderung b.art b.kinder b.mitBehinderung then .nein
    else if behinderungsregelGilt b.art && decide (5 < b.mitBehinderung) then .nein
    else teilgrenzeEingehalten b

/-! ## Abs 4: Erhöhung um höchstens zwei Kinder -/

/-- Tatsachen zum Antrag nach Abs 4. -/
structure Antrag4 where
  /-- Gruppenart nach Abs 2. -/
  art : Gruppenart
  /-- Zusätzliche Kinder über die Höchstzahl (Köpfe). -/
  zusaetzlich : Nat
  /-- Davon gleichzeitig anwesend (höchstens). -/
  davonAnwesend : Nat
  /-- Die Leiterin hat den Antrag gestellt. -/
  antragDerLeiterin : Bool
  /-- Die räumlichen und personellen Voraussetzungen sind gegeben. -/
  raeumlichUndPersonell : Bool
  /-- Die Gruppe ist eine Inklusionsgruppe nach § 1 Abs 2 lit j. -/
  inklusionsgruppe : Bool
  /-- Lit a, erste Möglichkeit: kein anderer Erziehungsberechtigter kann betreuen. -/
  keinAndererKannBetreuen : Bool
  /-- Lit a, erste Möglichkeit: zur Vereinbarkeit von Beruf und Familie. -/
  fuerBerufUndFamilie : Wertung := .offen
  /-- Lit a, zweite Möglichkeit: aus vergleichbaren sozialen Gründen notwendig. -/
  vergleichbareSozialeGruende : Wertung := .offen
  /-- Lit b: aus Situation der Erziehungsberechtigten, Bedarfslage, Befristung oder ähnlichen Gründen gerechtfertigt. -/
  gerechtfertigt : Wertung := .offen

/-- Abs 4 lit a: „frühestens zwei Monate vor Arbeitsbeginn“. `ja`, wenn zwei Monate nach der Aufnahme der Arbeitsbeginn nicht
später liegt; `nein`, wenn der Tag zwei Monate vor dem Arbeitsbeginn nach der Aufnahme liegt und auch vorwärts nicht passt;
widersprechen sich die beiden Zählungen am Monatsende, `offen`. -/
def zweiMonateVorArbeitsbeginn (aufnahme arbeitsbeginn : Datum) : Wertung :=
  let vorwaerts := Datum.le arbeitsbeginn (aufnahme.plusMonate 2)
  let rueck := Datum.le (DatumZurueck.monateZurueck arbeitsbeginn 2) aufnahme
  if vorwaerts && rueck then .ja else if vorwaerts || rueck then .offen else .nein

/-- Der Grund der lit a (Kindertagesstätte) bzw. lit b (alle anderen Gruppen). -/
def grundNachAbs4 (a : Antrag4) (aufnahme arbeitsbeginn : Datum) : Wertung :=
  match a.art with
  | .kindertagesstaette =>
    ((Wertung.ofBool a.keinAndererKannBetreuen).und
      (a.fuerBerufUndFamilie.und (zweiMonateVorArbeitsbeginn aufnahme arbeitsbeginn))).oder a.vergleichbareSozialeGruende
  | _ => a.gerechtfertigt

/-- § 10 Abs 4, Anwesenheit: höchstens eines der zusätzlichen Kinder anwesend; ab 1. Jänner 2027 gilt das nicht in
Einrichtungen nach Abs 2 lit a oder d. -/
def anwesenheitErfuellt (stichtag : Datum) (a : Antrag4) : Bool :=
  (Datum.le beginnFassung2027 stichtag &&
    (a.art == .allgemeinerKindergarten || a.art == .alterserweitertKinder)) ||
  decide (a.davonAnwesend ≤ 1)

/-- § 10 Abs 4: Darf die Landesregierung die Erhöhung genehmigen? `offen` auch für Tage vor dem 1. September 2023 (frühere
Fassungen nicht gelesen). Stichtag ist der Tag der Entscheidung. -/
def erhoehungGenehmigungsfaehig (stichtag aufnahme arbeitsbeginn : Datum) (a : Antrag4) : Wertung :=
  if Datum.lt stichtag beginnFassung2023 then .offen
  else if a.zusaetzlich < a.davonAnwesend then .offen
  else if a.inklusionsgruppe || !a.antragDerLeiterin || !a.raeumlichUndPersonell || decide (2 < a.zusaetzlich) ||
      !anwesenheitErfuellt stichtag a then .nein
  else grundNachAbs4 a aufnahme arbeitsbeginn

/-! ## Abs 5: 27 Kinder -/

/-- Tatsachen zum Antrag nach Abs 5. -/
structure Antrag5 where
  /-- Die Trägerin hat den Antrag gestellt. -/
  antragDerTraegerin : Bool
  /-- Nach der Bedarfsplanung ist keine Steigerung der Kinderzahl in den nächsten Jahren zu erwarten. -/
  keineSteigerung : Wertung := .offen
  /-- Größe und Struktur der Einrichtung rechtfertigen keine weitere Kindergartengruppe. -/
  keineWeitereGruppe : Wertung := .offen
  /-- Dauer der beantragten Genehmigung in Monaten. -/
  dauerMonate : Nat

/-- § 10 Abs 5: Darf die Landesregierung 27 Kinder genehmigen? Für die anderen Kindergärten nach
§ 1 Abs 2 lit b `offen`, für Horte und Kindertagesstätten `none`. Höchstens drei Jahre (36 Monate). -/
def gruppe27Genehmigungsfaehig (stichtag : Datum) (g : Gruppenart) (a : Antrag5) : Option Wertung :=
  if g = .foerderkindergarten ∨ g = .alterserweitertKleinkinder ∨ g = .alterserweitertKinder then some .offen
  else if g ≠ .allgemeinerKindergarten then none
  else if Datum.lt stichtag beginnFassung2023 then some .offen
  else if !a.antragDerTraegerin || decide (36 < a.dauerMonate) then some .nein
  else some (a.keineSteigerung.und a.keineWeitereGruppe)

/-- § 10 Abs 5 Satz 3 mit Abs 3: Unter einer Genehmigung nach Abs 5 gelten 27 Plätze, Kinder mit Behinderung doppelt, höchstens
fünf. `none` bei unmöglichen Zahlen. -/
def mit27Zulaessig (kinder mitBehinderung : Nat) : Option Bool :=
  if kinder < mitBehinderung then none else some <| decide (gesamtzahlMitBehinderung .allgemeinerKindergarten kinder mitBehinderung ≤ 27 ∧ mitBehinderung ≤ 5)

/-! ## Abs 6: Hauptferien -/

/-- § 10 Abs 6: In den Hauptferien dürfen weitere Kinder aufgenommen werden, wenn die gleichzeitig anwesenden die Höchstzahl
`hoechstzahlAbs2oder5` nicht übersteigen. `none`, wenn mehr Kinder anwesend als aufgenommen sind (unmöglich). Außerhalb der
Hauptferien heißt `some false` nur: über der Höchstzahl; eine Genehmigung nach Abs 4 kann die Kinder trotzdem decken. -/
def hauptferienZulaessig (inHauptferien : Bool) (hoechstzahlAbs2oder5 aufgenommen gleichzeitigAnwesend : Nat) :
    Option Bool :=
  if aufgenommen < gleichzeitigAnwesend then none
  else some (if inHauptferien then decide (gleichzeitigAnwesend ≤ hoechstzahlAbs2oder5)
    else decide (aufgenommen ≤ hoechstzahlAbs2oder5))

/-! ## Sätze -/

/-- § 10 Abs 3, für jede Gruppe nach lit a, c, d, e: Ein Kind mit Behinderung mehr (statt eines Kindes ohne) erhöht die gezählte
Zahl um genau eins; in den anderen Gruppenarten gar nicht. -/
theorem doppelzaehlung_je_kind (g : Gruppenart) (kinder b : Nat) :
    gesamtzahlMitBehinderung g kinder (b + 1) =
      gesamtzahlMitBehinderung g kinder b + (if behinderungsregelGilt g then 1 else 0) := by
  unfold gesamtzahlMitBehinderung
  split <;> omega

example : gesamtzahlMitBehinderung .allgemeinerKindergarten 20 3 = 23 ∧
    gesamtzahlMitBehinderung .foerderhort 10 3 = 10 := by decide

/-- § 10 Abs 3, höchstens fünf: In lit a, c, d, e ist jede Belegung mit mehr als fünf Kindern mit Behinderung nach der Grundregel
unzulässig, in jedem Kindergartenjahr ab 2023/24. -/
theorem mehr_als_fuenf_nein (jahr : Nat) (bew : Option Nat) (b : Belegung) (hg : behinderungsregelGilt b.art = true)
    (h : 5 < b.mitBehinderung) (hb : b.widerspruechlich = false) (w : Wertung) (hw : belegungZulaessig jahr bew b = some w) : w = .nein := by
  unfold belegungZulaessig at hw
  obtain ⟨x, _, hx⟩ := Option.map_eq_some_iff.mp hw
  subst hx
  simp [hg, h, hb]

/-- Kindergartengruppe 2026/27 mit Doppelzählung: 19 Kinder, davon fünf mit Behinderung, zählen 24 (zulässig); 20 Kinder, davon
fünf, zählen 25 (nicht). Sechs Kinder mit Behinderung sind auch bei kleiner Gruppe nicht zulässig. -/
theorem doppelzaehlung_grenzen :
    belegungZulaessig 2026 none ⟨.allgemeinerKindergarten, 19, 5, 0, 0, 0, 0⟩ = some .ja ∧
    belegungZulaessig 2026 none ⟨.allgemeinerKindergarten, 20, 5, 0, 0, 0, 0⟩ = some .nein ∧
    belegungZulaessig 2026 none ⟨.allgemeinerKindergarten, 6, 6, 0, 0, 0, 0⟩ = some .nein ∧
    belegungZulaessig 2022 none ⟨.allgemeinerKindergarten, 6, 0, 0, 0, 0, 0⟩ = none := by
  decide

/-- § 6 Abs 5: Mit einer auf 20 verringerten Höchstzahl sind 21 Kinder nicht zulässig, obwohl § 10 Abs 2 für 2026/27 24
erlaubt; 20 sind zulässig. Eine höhere Zahl in der Eingabe hebt die gesetzliche Grenze nicht. -/
theorem bewilligung_senkt :
    belegungZulaessig 2026 (some 20) ⟨.allgemeinerKindergarten, 20, 0, 0, 0, 0, 0⟩ = some .ja ∧
    belegungZulaessig 2026 (some 20) ⟨.allgemeinerKindergarten, 21, 0, 0, 0, 0, 0⟩ = some .nein ∧
    belegungZulaessig 2026 (some 30) ⟨.allgemeinerKindergarten, 25, 0, 0, 0, 0, 0⟩ = some .nein := by
  decide

/-- § 10 Abs 2 lit d: höchstens neun schulpflichtige Kinder; die zehnte Schülerin ist nicht zulässig; neun mit einem
schulpflichtigen Kind mit Behinderung ist offen (ob die Doppelzählung auch die Teilgrenze trifft). -/
theorem neun_schulpflichtige :
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 20, 0, 0, 0, 9, 0⟩ = some .ja ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 20, 0, 0, 0, 10, 0⟩ = some .nein ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 20, 1, 0, 0, 9, 1⟩ = some .offen := by
  decide

/-- § 10 Abs 2 lit c: die Grenze von sieben mit Doppelzählung. -/
theorem sieben_unter_drei :
    belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 18, 0, 7, 0, 0, 0⟩ = some .ja ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 18, 0, 8, 0, 0, 0⟩ = some .nein ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 18, 1, 7, 1, 0, 0⟩ = some .offen := by
  decide

/-- § 10 Abs 4 Satz 2: In Inklusionsgruppen ist eine Erhöhung nie genehmigungsfähig (ab 1. September 2023). -/
theorem inklusion_nie (s au ab : Datum) (a : Antrag4) (hs : Datum.lt s beginnFassung2023 = false)
    (hz : ¬a.zusaetzlich < a.davonAnwesend) (h : a.inklusionsgruppe = true) : erhoehungGenehmigungsfaehig s au ab a = .nein := by
  unfold erhoehungGenehmigungsfaehig
  simp [hs, hz, h]

/-- § 10 Abs 4: höchstens zwei zusätzliche Kinder; drei sind nie genehmigungsfähig. -/
theorem drei_nie (s au ab : Datum) (a : Antrag4) (hs : Datum.lt s beginnFassung2023 = false)
    (hz : ¬a.zusaetzlich < a.davonAnwesend) (h : 2 < a.zusaetzlich) : erhoehungGenehmigungsfaehig s au ab a = .nein := by
  unfold erhoehungGenehmigungsfaehig
  simp [hs, hz, h]

/-- Beispielantrag: Kindergarten, zwei zusätzliche Kinder, beide anwesend, Gründe gerechtfertigt. -/
def beispielAntrag : Antrag4 :=
  { art := .allgemeinerKindergarten, zusaetzlich := 2, davonAnwesend := 2, antragDerLeiterin := true,
    raeumlichUndPersonell := true, inklusionsgruppe := false, keinAndererKannBetreuen := false, gerechtfertigt := .ja }

/-- **Die Lockerung ab 2027** (Fassung LKT40020078): Zwei gleichzeitig anwesende zusätzliche Kinder sind im Kindergarten am
31. Dezember 2026 nicht, am 1. Jänner 2027 genehmigungsfähig; in der Kindertagesstätte auch 2027 nicht. -/
theorem erhoehung_2027_lockerung :
    erhoehungGenehmigungsfaehig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 2, 1⟩ beispielAntrag = .nein ∧
    erhoehungGenehmigungsfaehig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ beispielAntrag = .ja ∧
    erhoehungGenehmigungsfaehig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      { beispielAntrag with art := .kindertagesstaette, vergleichbareSozialeGruende := .ja } = .nein ∧
    erhoehungGenehmigungsfaehig ⟨2023, 8, 31⟩ ⟨2023, 8, 31⟩ ⟨2023, 10, 1⟩ beispielAntrag = .offen ∧
    erhoehungGenehmigungsfaehig ⟨2023, 9, 1⟩ ⟨2023, 9, 1⟩ ⟨2023, 10, 1⟩ { beispielAntrag with davonAnwesend := 1 } = .ja := by
  decide

/-- Ab 2027 ist in Kindergarten und Kindergruppe ab drei die Zahl der anwesenden zusätzlichen Kinder unerheblich. -/
theorem anwesenheit_2027_unerheblich (s au ab : Datum) (a : Antrag4) (n : Nat)
    (hs : Datum.le beginnFassung2027 s = true)
    (hg : a.art = .allgemeinerKindergarten ∨ a.art = .alterserweitertKinder)
    (hn : n ≤ a.zusaetzlich) (ha : a.davonAnwesend ≤ a.zusaetzlich) :
    erhoehungGenehmigungsfaehig s au ab { a with davonAnwesend := n } =
      erhoehungGenehmigungsfaehig s au ab a := by
  unfold erhoehungGenehmigungsfaehig anwesenheitErfuellt grundNachAbs4
  rcases hg with h | h <;> simp [hs, h, Nat.not_lt.mpr hn, Nat.not_lt.mpr ha]

example : anwesenheitErfuellt ⟨2027, 1, 1⟩ { beispielAntrag with davonAnwesend := 2 } = true := by decide

/-- § 10 Abs 4 lit a: die Zweimonatsfrist auf beiden Seiten. Arbeitsbeginn 1. April: Aufnahme am 1. Februar `ja`, am
31. Jänner `nein`. Am Monatsende (Arbeitsbeginn 30. April, Aufnahme 28. Februar) sind die Zählungen uneins: `offen`. -/
theorem zwei_monate_grenzen :
    zweiMonateVorArbeitsbeginn ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    zweiMonateVorArbeitsbeginn ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = .nein ∧
    zweiMonateVorArbeitsbeginn ⟨2027, 2, 28⟩ ⟨2027, 4, 30⟩ = .offen := by
  decide

/-- Unmögliche Eingaben geben `offen`: fünf Anwesende bei zwei Zusätzlichen, neun Schulpflichtige bei fünf Kindern. -/
theorem unmoegliche_eingaben :
    erhoehungGenehmigungsfaehig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ { beispielAntrag with davonAnwesend := 5 } = .offen ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 5, 0, 0, 0, 9, 0⟩ = some .offen ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 10, 5, 7, 0, 0, 0⟩ = some .offen ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 10, 5, 0, 0, 7, 0⟩ = some .offen ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 10, 5, 0, 0, 5, 0⟩ = some .ja := by
  decide

/-- § 10 Abs 5: 36 Monate sind genehmigungsfähig, 37 nicht; andere Gruppen als der allgemeine Kindergarten sind nicht geregelt. -/
theorem gruppe27_grenzen :
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .allgemeinerKindergarten ⟨true, .ja, .ja, 36⟩ = some .ja ∧
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .allgemeinerKindergarten ⟨true, .ja, .ja, 37⟩ = some .nein ∧
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .allgemeinerKindergarten ⟨true, .nein, .offen, 36⟩ = some .nein ∧
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .allgemeinerKindergarten ⟨false, .ja, .ja, 36⟩ = some .nein ∧
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .allgemeinerHort ⟨true, .ja, .ja, 36⟩ = none ∧
    gruppe27Genehmigungsfaehig ⟨2026, 12, 24⟩ .alterserweitertKinder ⟨true, .ja, .ja, 36⟩ = some .offen := by
  decide

/-- § 10 Abs 5 mit Abs 3: 27 Plätze, mit fünf Kindern mit Behinderung also 22 Köpfe; 23 Köpfe nicht. -/
theorem mit27_grenzen :
    mit27Zulaessig 27 0 = some true ∧ mit27Zulaessig 28 0 = some false ∧ mit27Zulaessig 22 5 = some true ∧
    mit27Zulaessig 23 5 = some false ∧ mit27Zulaessig 10 6 = some false ∧ mit27Zulaessig 3 5 = none := by
  decide

/-- § 10 Abs 6: In den Hauptferien dürfen 30 Kinder aufgenommen sein, wenn höchstens 24 gleichzeitig anwesend sind; außerhalb
nicht. -/
theorem hauptferien_grenzen :
    hauptferienZulaessig true 24 30 24 = some true ∧ hauptferienZulaessig true 24 30 25 = some false ∧
    hauptferienZulaessig false 24 30 20 = some false ∧ hauptferienZulaessig false 24 24 24 = some true ∧ hauptferienZulaessig true 24 10 11 = none := by
  decide

example : belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 10, 2, 10, 2, 0, 0⟩ ≠ some .offen ∧
    belegungZulaessig 2026 none ⟨.alterserweitertKinder, 10, 2, 0, 0, 10, 2⟩ ≠ some .offen := by decide

end AustrianLawLean.KKBBG.GruppenAusnahmen
