import AustrianLawLean.StbG.Lebensunterhalt

/-!
# Staatsbürgerschaft: Verleihung, Aufenthaltsdauer und Nachweise (§§ 10, 10a, 11a, 12, 15 StbG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. StbG 1985 § 10 (`NOR40278073`), § 10a
(`NOR40193317`), § 11 (`NOR40112630`), § 11a (`NOR40278074`), § 12 (`NOR40205575`), § 15
(`NOR40278075`).

Zitate:
* **§ 10 Abs 1 Z 1 StbG:** „Die Staatsbürgerschaft darf einem Fremden, soweit in diesem Bundesgesetz
  nicht anderes bestimmt ist, nur verliehen werden, wenn 1. er sich seit mindestens zehn Jahren
  rechtmäßig und ununterbrochen im Bundesgebiet aufgehalten hat und davon zumindest fünf Jahre
  niedergelassen war;“ Die Z 2 bis 8 (Strafen, Beziehungen zum Ausland, Gewähr, Lebensunterhalt,
  Beziehungen zu fremden Staaten) und Abs 2 und 3 (Verleihungshindernisse, fremde
  Staatsangehörigkeit) sind im Modul nur als Parameter vorhanden; Z 7 steht in
  `StbG/Lebensunterhalt.lean`.
* **§ 10a Abs 1 StbG:** „Voraussetzung jeglicher Verleihung der Staatsbürgerschaft ist weiters der
  Nachweis 1. über ausreichende Deutschkenntnisse gemäß § 7 Abs. 2 Z 2 Integrationsgesetz (IntG),
  BGBl. I Nr. 68/2017, und 2. von Grundkenntnissen der demokratischen Ordnung und die sich daraus
  ableitbaren Grundprinzipien sowie der Geschichte Österreichs und des jeweiligen Bundeslandes.“
* **§ 10a Abs 2 StbG** (Auszug): „Ausgenommen von den Nachweisen nach Abs. 1 sind: 1. Fälle der §§ 10
  Abs. 4 und 6, 11a Abs. 2, 13, 57, 58c sowie 59; 2. Fremde, die zum Zeitpunkt der Antragstellung
  unmündige Minderjährige sind; 3. Fremden, denen auf Grund ihres physisch oder psychisch dauerhaft
  schlechten Gesundheitszustandes, insbesondere auch auf Grund von Sprach- oder Hörbehinderungen,
  die Erbringung der Nachweise nicht möglich ist und dies durch ein amtsärztliches Gutachten
  nachgewiesen wird.“
* **§ 10a Abs 4 StbG:** „Der Nachweis nach Abs. 1 Z 1 gilt als erbracht, wenn 1. die deutsche
  Sprache die Muttersprache des Fremden ist oder 2. der Fremde das Modul 2 der Integrationsvereinbarung
  nach § 10 Abs. 2 IntG erfüllt hat, auch wenn er nach dem Integrationsgesetz dazu nicht verpflichtet
  ist, und einen entsprechenden Nachweis vorlegt.“
* **§ 10a Abs 4a StbG:** „Der Nachweis nach Abs. 1 Z 2 gilt als erbracht, wenn der Fremde einen
  Schulabschluss im Unterrichtsgegenstand „Geschichte und Sozialkunde“ zumindest auf dem Niveau des
  Lehrplans der Hauptschule für den Unterrichtsgegenstand „Geschichte und Sozialkunde“ in der 4.
  Klasse gemäß Anlage 1 zu BGBl. II Nr. 134/2000, zuletzt geändert durch BGBl. II Nr. 290/2008,
  nachweist.“
* **§ 10a Abs 5 Satz 1 StbG:** „Der Nachweis nach Abs. 1 Z 2 ist, soweit dieser nicht nach Abs. 3 oder
  4a als erbracht gilt, durch eine von der zuständigen Landesregierung durchzuführende Prüfung zu
  erbringen.“
* **§ 11 StbG:** „Bei Entscheidungen nach diesem Bundesgesetz ist das Gesamtverhalten des Fremden im
  Hinblick auf das allgemeine Wohl, die öffentlichen Interessen und das Ausmaß seiner Integration zu
  berücksichtigen.“
* **§ 11a Abs 1 StbG:** „Einem Fremden ist nach einem rechtmäßigen und ununterbrochenen Aufenthalt
  von mindestens sechs Jahren im Bundesgebiet und unter den Voraussetzungen des § 10 Abs. 1 Z 2 bis 8,
  Abs. 2 und 3 die Staatsbürgerschaft zu verleihen, wenn 1. sein Ehegatte Staatsbürger ist und bei
  fünfjähriger aufrechter Ehe im gemeinsamen Haushalt mit ihm lebt; 2. die eheliche Lebensgemeinschaft
  der Ehegatten nicht aufgehoben ist und 3. er nicht infolge der Entziehung der Staatsbürgerschaft
  nach §§ 32 oder 33 Fremder ist.“
* **§ 11a Abs 4 StbG** (Auszug): „Einem Fremden ist nach einem rechtmäßigen und ununterbrochenen
  Aufenthalt von mindestens sechs Jahren im Bundesgebiet und unter den Voraussetzungen des § 10
  Abs. 1 Z 2 bis 8, Abs. 2 und 3 die Staatsbürgerschaft zu verleihen, wenn […] 2. er im Besitz der
  Staatsangehörigkeit eines Vertragsstaates des Abkommens über den Europäischen Wirtschaftsraum
  (EWR-Abkommen), BGBl. Nr. 909/1993, ist; 3. er im Bundesgebiet geboren wurde oder 4. die Verleihung
  auf Grund der vom Fremden bereits erbrachten und zu erwartenden außerordentlichen Leistungen auf
  wissenschaftlichem, wirtschaftlichem, künstlerischem oder sportlichem Gebiet im Interesse der
  Republik liegt.“
* **§ 11a Abs 6 StbG** (Auszug): „Einem Fremden ist nach einem rechtmäßigen und ununterbrochenen
  Aufenthalt von mindestens sechs Jahren im Bundesgebiet unter den Voraussetzungen des § 10 Abs. 1
  Z 2 bis 8, Abs. 2 und 3 die Staatsbürgerschaft zu verleihen, wenn 1. er, abweichend von § 10a
  Abs. 1 Z 1, einen Nachweis über Deutschkenntnisse gemäß dem B2-Niveau des Gemeinsamen
  Europäischen Referenzrahmens für Sprachen (GERS) erbringt, oder 2. er einen Nachweis gemäß § 10a
  Abs. 1 Z 1 erbringt und seine nachhaltige persönliche Integration nachweist, insbesondere durch a)
  ein mindestens dreijähriges freiwilliges, ehrenamtliches Engagement in einer gemeinnützigen
  Organisation, […] oder b) eine mindestens dreijährige Ausübung eines Berufes im Bildungs-, Sozial-
  oder Gesundheitsbereich, […] oder c) die Bekleidung einer Funktion in einem Interessenverband oder
  einer Interessenvertretung für mindestens drei Jahre hindurch.“
* **§ 11a Abs 7 StbG:** „Einem Fremden ist nach einem rechtmäßigen und ununterbrochenen Aufenthalt
  von mindestens zehn Jahren im Bundesgebiet und unter den Voraussetzungen des § 10 Abs. 1 Z 2 bis 8,
  Abs. 2 und 3 die Staatsbürgerschaft zu verleihen, wenn ihm die Flüchtlingseigenschaft zuerkannt
  wurde, sofern das Bundesamt für Fremdenwesen und Asyl auf Anfrage mitteilt, dass weder ein Verfahren
  zu deren Entzug eingeleitet wurde noch die Voraussetzungen für die Einleitung eines solchen
  Verfahrens vorliegen.“
* **§ 12 Abs 1 Z 1 StbG:** „Einem Fremden ist unter den Voraussetzungen des § 10 Abs. 1 Z 2 bis 8,
  Abs. 2 und 3 die Staatsbürgerschaft zu verleihen, wenn er 1. nicht infolge der Entziehung der
  Staatsbürgerschaft (§§ 32 bis 34) oder des Verzichts auf die Staatsbürgerschaft (§ 37) Fremder ist
  und entweder a) seit mindestens 30 Jahren ununterbrochen seinen Hauptwohnsitz im Bundesgebiet hat
  oder b) seit mindestens 15 Jahren seinen rechtmäßigen und ununterbrochenen Aufenthalt im
  Bundesgebiet hat und seine nachhaltige persönliche und berufliche Integration nachweist;“
* **§ 15 Abs 1 StbG:** „Die Frist des rechtmäßigen und ununterbrochenen Aufenthalts nach diesem
  Bundesgesetz sowie der Lauf der Wohnsitzfristen nach den §§ 12 Z 1 lit. a und 14 Abs. 1 Z 2 werden
  unterbrochen 1. durch eine durchsetzbare Rückkehrentscheidung gemäß § 52 FPG oder durch ein
  rechtskräftiges Aufenthaltsverbot gemäß § 67 FPG; 2. durch einen mehr als sechsmonatigen Aufenthalt
  in einer Anstalt zum Vollzug von Freiheitsstrafen, […] infolge Verurteilung wegen einer nach
  österreichischem Recht gerichtlich strafbaren Handlung; […] oder 3. wenn sich der Fremde innerhalb
  dieser Frist insgesamt länger als 20 v.H. der Zeitspanne außerhalb des Bundesgebietes aufgehalten
  hat; in diesen Fällen beginnt die Frist ab der letzten rechtmäßigen Einreise neuerlich zu laufen.“
  (Anm. im RIS: Z 4 aufgehoben durch BGBl. I Nr. 39/2026.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StbG §10"` und `"StbG §15"`, Gericht `Vwgh`.
* **VwGH Ro 2025/01/0003** (ECLI:AT:VWGH:2026:RO2025010003.J01, Stammrechtssatz Ra 2017/01/0121, StbG
  § 10 Abs 1 Z 1, § 11a Abs 1, 4 Z 1 und 6), im Wortlaut: „nach dem Wortlaut dieser Bestimmungen
  („rechtmäßig und ununterbrochen“) Verleihungsvoraussetzung der durchgehende legale Aufenthalt des
  Verleihungswerbers im Bundesgebiet in der erforderlichen Mindestdauer, zurückgerechnet vom
  Zeitpunkt der Entscheidung der Staatsbürgerschaftsbehörde“. Das Modell rechnet deshalb die
  Aufenthaltsdauer vom Entscheidungszeitpunkt zurück (der Aufrufer liefert die Monate).
* **VwGH Ro 2025/01/0003** (ECLI:AT:VWGH:2026:RO2025010003.J02, Stammrechtssatz Ra 2023/01/0356 RS 2,
  StbG § 15 Abs 1 Z 3), im Wortlaut: „Aus § 15 Abs. 1 Z 3 StbG 1985 ergibt sich, dass eine
  tatsächliche Anwesenheit des Fremden im Bundesgebiet von mindestens vier Fünftel des jeweils
  gesetzlich geforderten Zeitraumes erforderlich ist“ und „Der Gesetzgeber hat eine Differenzierung
  nach Motiv oder Zweck des Auslandsaufenthaltes nicht vorgenommen“. Das Modell zählt jede
  Auslandszeit gleich (Theorem `anwesenheit_mindestens_vier_fuenftel`).
* **VwGH Ro 2025/01/0003** (ECLI:AT:VWGH:2026:RO2025010003.J08, StbG § 10 Abs 1 Z 1 und § 11a): Die
  Mindestdauer sei eine „zentrale Grundvoraussetzung“, die „Wartefrist“ verfolge „den Zweck [...],
  einem Fremden die Integration in Österreich zu ermöglichen und diese sicherzustellen“ (nur zur
  Einordnung, nicht modelliert).
* **VwGH Ra 2025/01/0294** (27. Oktober 2026, ECLI:AT:VWGH:2026:RA2025010294.L02, Stammrechtssatz Ra 2024/01/0257,
  § 10 Abs 1 Z 6), im Wortlaut: „Bei der Prüfung des Verleihungshindernisses nach § 10 Abs. 1 Z 6 StbG ist eine
  Prognose über das zukünftige Wohlverhalten des Verleihungswerbers zu treffen und auf dessen Gesamtverhalten
  Bedacht zu nehmen.“ Das passt zum Modell: Z 6 ist die Gesamtbewertung (`Allgemein.bejahendEingestellt`, § 11), die der
  Aufrufer liefert; die Prognose selbst ist nicht modelliert.
* **VwGH Ra 2025/01/0014** (5. November 2026, ECLI:AT:VWGH:2026:RA2025010014.L01 bis .L04, §§ 10, 16, 18),
  L04: „Die Erstreckung der Verleihung stellt einen vom Verleihungsantrag, dem Hauptantrag, abhängigen
  Erwerbstatbestand dar. Im Fall der Abweisung des Verleihungsantrags sind daher gleichzeitig auch die damit
  verbundenen Erstreckungsanträge abzuweisen, weil sie nicht eigenständig bewilligt werden dürfen.“ Die
  Erstreckung (§§ 16 bis 18) ist nicht modelliert; der Rechtssatz betrifft nur sie (und die getrennte Prüfung
  der Voraussetzungen je Person).

## Befunde

* **Zehn Jahre, davon fünf niedergelassen (`regulaerer_weg_zehn_jahre`):** Auf dem regulären Weg
  braucht man 120 Monate rechtmäßigen und ununterbrochenen Aufenthalt, davon 60 Monate niedergelassen;
  wer 119 Monate hat oder nur 59 niedergelassen, erfüllt die Aufenthaltsvoraussetzung nicht.
* **Höchstens ein Fünftel im Ausland (`anwesenheit_mindestens_vier_fuenftel`,
  `ausland_ueber_zwanzig_prozent`):** Wer die Aufenthaltsvoraussetzung erfüllt, war im geforderten
  Zeitraum mindestens vier Fünftel tatsächlich anwesend; bei zehn Jahren sind 24 Monate Ausland noch
  in Ordnung, 25 Monate unterbrechen den Fristenlauf (die Frist beginnt dann mit der letzten
  rechtmäßigen Einreise neu).
* **Kürzere Wege nur mit Zusatzvoraussetzung (`kuerzere_wege_sechs_jahre`,
  `kuerzesteFrist_le`, `ehegatte_sechs_jahre`):** Sechs Jahre statt zehn gelten bei Ehe mit einem
  Staatsbürger (fünf Jahre Ehe im gemeinsamen Haushalt), EWR-Staatsangehörigkeit, Geburt im Inland,
  außerordentlichen Leistungen, Deutsch auf B2 oder nachhaltiger Integration; die Anerkennung als
  Flüchtling führt nicht zu einer kürzeren, sondern zu zehn Jahren ohne Niedergelassenheit.
* **Anspruch oder nur Zulässigkeit (`regulaer_nie_anspruch`):** Auf dem Weg des § 10 Abs 1 Z 1 sind
  die Voraussetzungen nur notwendig („darf … nur verliehen werden, wenn“); die §§ 11a und 12 sagen
  „ist … zu verleihen“. Das Modell unterscheidet `verleihungZulaessig` und `anspruch`.
* **Ohne Deutsch und Grundkenntnisse keine Verleihung (`ohne_nachweise_keine_verleihung`):** Auch bei
  erfüllter Aufenthalts- und Einkommensvoraussetzung fehlt die Verleihung, wenn weder Nachweis noch
  Ausnahme nach § 10a Abs 2 vorliegen.
* **Alles vorausgesetzt (`verleihung_setzt_alles_voraus`):** Ein Ergebnis ohne Mangel setzt Weg,
  Aufenthalt, Lebensunterhalt, Nachweise und allgemeine Voraussetzungen voraus.

**Annahmen:** (1) Zeiträume in ganzen Monaten, vom Entscheidungszeitpunkt zurückgerechnet. „Zehn
Jahre“ sind 120, „sechs Jahre“ 72 Monate. Die Auslandsmonate sind die Monate außerhalb des
Bundesgebiets innerhalb der geforderten Frist; „länger als 20 v.H.“ heißt `5 · Ausland > Frist`.
(2) Die Aufenthaltsmonate sind schon ab der letzten Unterbrechung nach § 15 Abs 1 Z 1 oder 2
(Rückkehrentscheidung, Haft über sechs Monate) gezählt; die Unterbrechung selbst liefert der
Aufrufer. (3) „Niedergelassen“ (§ 2 Abs 2 NAG) und der Hauptwohnsitz nach § 12 Abs 1 Z 1 lit a sind
Parameter; die 30 Jahre Hauptwohnsitz sind im Modell als 360 Monate Aufenthalt geführt.
(4) Die allgemeinen Voraussetzungen (§ 10 Abs 1 Z 2 bis 6 und 8, Abs 2 und 3) stehen als
Parameter der Gesamtbewertung (bejahend eingestellt, keine Gefahr für die öffentliche Sicherheit);
sie entsprechen der Regel des § 11, nicht modelliert wird, wie die Behörde abwägt. (5) Der
Sprachnachweis nach § 7 Abs 2 Z 2 IntG (Niveau nach dem IntG, hier nicht zitiert) ist ein Parameter.

## Nicht modelliert

* Verleihung durch Erstreckung auf Kinder und Ehegatten (§§ 16 bis 18), Verleihung an
  Minderjährige (§ 12 Abs 2), Erklärung (§ 58c), Wiedererwerb (§ 10 Abs 4), Verleihung im
  Interesse der Republik (§ 10 Abs 6), Einbürgerung bei Aufenthalt im Ausland (§ 11a Abs 2), die
  zweite Ehe (§ 11a Abs 3), die Fälle des § 12 Abs 1 Z 2 und 3.
* Inhalt der Prüfung (§ 10a Abs 5 bis 7), Minderjährige und Schule (§ 10a Abs 3), Zusicherung
  (§ 20), Gebühren, Verfahren, Widerruf und Entziehung (§§ 32 bis 34).
* Die beiden Ausschlüsse sind getrennte Parameter, weil § 11a Abs 1 Z 3 nur die Entziehung nach
  §§ 32 oder 33 nennt, § 12 Abs 1 Z 1 aber §§ 32 bis 34 und den Verzicht nach § 37 (`Person`);
  dass der zweite Ausschluss den ersten umfasst, prüft das Modell nicht.
* VwGH zu § 11a Abs 6 Z 1: Eine Abfrage (`ris.py judikatur "StbG §11a" --gericht Vwgh`) ergab keinen
  Rechtssatz dazu, ob bei Muttersprache Deutsch der B2-Nachweis entbehrlich ist; das Modell folgt dem
  Wortlaut (`deutschErbracht`: beim Weg `deutschB2` zählt nur der B2-Nachweis).
* Der Wegfall der Unterbrechung nach § 15 Abs 2 und die frühere Z 4 (aufgehoben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StbG.Verleihung

/-! ## Wege zur Verleihung und ihre Aufenthaltsfristen -/

/-- Die Wege zur Verleihung nach den §§ 10, 11a und 12 StbG. -/
inductive Weg where
  /-- § 10 Abs 1 Z 1: zehn Jahre rechtmäßig und ununterbrochen, davon fünf Jahre niedergelassen. -/
  | regulaer
  /-- § 11a Abs 1: Ehegatte eines Staatsbürgers, sechs Jahre Aufenthalt. -/
  | ehegatte
  /-- § 11a Abs 4 Z 2: Staatsangehörigkeit eines EWR-Vertragsstaates, sechs Jahre. -/
  | ewrStaatsangehoerig
  /-- § 11a Abs 4 Z 3: im Bundesgebiet geboren, sechs Jahre. -/
  | imInlandGeboren
  /-- § 11a Abs 4 Z 4: außerordentliche Leistungen im Interesse der Republik, sechs Jahre. -/
  | aussergewoehnlicheLeistungen
  /-- § 11a Abs 6 Z 1: Deutsch auf dem Niveau B2, sechs Jahre. -/
  | deutschB2
  /-- § 11a Abs 6 Z 2: nachhaltige persönliche Integration, sechs Jahre. -/
  | nachhaltigeIntegration
  /-- § 11a Abs 7: anerkannter Flüchtling, zehn Jahre. -/
  | fluechtling
  /-- § 12 Abs 1 Z 1 lit a: seit mindestens 30 Jahren ununterbrochen Hauptwohnsitz. -/
  | hauptwohnsitz30Jahre
  /-- § 12 Abs 1 Z 1 lit b: 15 Jahre Aufenthalt und nachhaltige persönliche und berufliche
      Integration. -/
  | aufenthalt15Jahre
  deriving DecidableEq, Repr

/-- Geforderte Aufenthaltsdauer in Monaten (rechtmäßig und ununterbrochen, bei § 12 Abs 1 Z 1
    lit a Hauptwohnsitz). -/
def Weg.frist : Weg → Nat
  | .regulaer => 120
  | .ehegatte => 72
  | .ewrStaatsangehoerig => 72
  | .imInlandGeboren => 72
  | .aussergewoehnlicheLeistungen => 72
  | .deutschB2 => 72
  | .nachhaltigeIntegration => 72
  | .fluechtling => 120
  | .hauptwohnsitz30Jahre => 360
  | .aufenthalt15Jahre => 180

/-- Davon geforderte Niedergelassenheit in Monaten: nur im regulären Weg (§ 10 Abs 1 Z 1: fünf
    Jahre). -/
def Weg.niedergelassen : Weg → Nat
  | .regulaer => 60
  | _ => 0

/-- Besteht bei erfüllten Voraussetzungen ein Anspruch („ist zu verleihen“, §§ 11a und 12) oder
    sind die Voraussetzungen nur notwendig („darf … nur verliehen werden, wenn“, § 10 Abs 1)? -/
def Weg.anspruch : Weg → Bool
  | .regulaer => false
  | _ => true

/-- Auslandszeit und Dauer des Aufenthalts, vom Entscheidungszeitpunkt zurückgerechnet. -/
structure Aufenthalt where
  /-- Monate rechtmäßigen Aufenthalts seit der letzten Unterbrechung nach § 15 Abs 1 Z 1 oder 2. -/
  rechtmaessigMonate : Nat
  /-- Davon Monate, in denen der Fremde niedergelassen war (§ 2 Abs 2 NAG). -/
  niedergelassenMonate : Nat
  /-- Monate außerhalb des Bundesgebiets innerhalb der geforderten Frist (§ 15 Abs 1 Z 3). -/
  auslandMonate : Nat
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Z 3: Hat sich der Fremde innerhalb der Frist insgesamt länger als 20 v.H. der
    Zeitspanne außerhalb des Bundesgebiets aufgehalten (`5 · Ausland > Frist`)? Dann wird der
    Fristenlauf unterbrochen. -/
def auslandUnterbricht (w : Weg) (a : Aufenthalt) : Bool :=
  w.frist < 5 * a.auslandMonate

/-- § 10 Abs 1 Z 1, § 11a, § 12 Abs 1 Z 1 mit § 15 Abs 1 Z 3: Die Aufenthaltsvoraussetzung des
    Weges ist erfüllt, wenn die Mindestdauer (und die Niedergelassenheit) erreicht ist und der
    Fristenlauf nicht durch zu viel Auslandszeit unterbrochen wurde. -/
def aufenthaltErfuellt (w : Weg) (a : Aufenthalt) : Bool :=
  w.frist ≤ a.rechtmaessigMonate && w.niedergelassen ≤ a.niedergelassenMonate
    && !auslandUnterbricht w a

/-- Befund: Zehn Jahre rechtmäßig und ununterbrochen, davon fünf niedergelassen; 119 Monate oder nur
    59 Monate niedergelassen genügen nicht. -/
theorem regulaerer_weg_zehn_jahre :
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 120, niedergelassenMonate := 60, auslandMonate := 0 } = true ∧
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 119, niedergelassenMonate := 60, auslandMonate := 0 } = false ∧
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 120, niedergelassenMonate := 59, auslandMonate := 0 } = false := by
  decide

/-- Befund: Bei zehn Jahren sind 24 Monate im Ausland noch in Ordnung, 25 Monate (mehr als 20 v.H.)
    unterbrechen die Frist. -/
theorem ausland_ueber_zwanzig_prozent :
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 120, niedergelassenMonate := 60, auslandMonate := 24 } = true ∧
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 120, niedergelassenMonate := 60, auslandMonate := 25 } = false := by
  decide

/-- Befund (zu VwGH Ro 2025/01/0003): Wer die Aufenthaltsvoraussetzung erfüllt, war im geforderten
    Zeitraum mindestens vier Fünftel tatsächlich anwesend (Aufenthalt abzüglich Auslandszeit). -/
theorem anwesenheit_mindestens_vier_fuenftel (w : Weg) (a : Aufenthalt)
    (h : aufenthaltErfuellt w a = true) :
    4 * w.frist ≤ 5 * (a.rechtmaessigMonate - a.auslandMonate) := by
  simp only [aufenthaltErfuellt, auslandUnterbricht, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true', decide_eq_false_iff_not] at h
  omega

/-! ## Nachweise nach § 10a -/

/-- Nachweise nach § 10a Abs 1 StbG. Jedes Feld heißt: Der Nachweis ist erbracht. -/
structure Nachweise where
  /-- § 10a Abs 4 Z 1: Deutsch ist die Muttersprache. -/
  deutschMuttersprache : Bool
  /-- § 10a Abs 1 Z 1: Nachweis ausreichender Deutschkenntnisse (§ 7 Abs 2 Z 2 IntG), auch Modul 2
      der Integrationsvereinbarung (§ 10a Abs 4 Z 2). -/
  deutschNachweis : Bool
  /-- § 11a Abs 6 Z 1: Deutschkenntnisse auf dem Niveau B2. -/
  deutschB2 : Bool
  /-- § 10a Abs 5: Die Prüfung der Landesregierung über die Grundkenntnisse wurde bestanden. -/
  pruefungBestanden : Bool
  /-- § 10a Abs 4a: Schulabschluss in Geschichte und Sozialkunde (ersetzt die Prüfung). -/
  schulabschlussGeschichte : Bool
  /-- § 10a Abs 2: Ausnahme von den Nachweisen (unmündig, Gesundheit mit amtsärztlichem Gutachten,
      nicht handlungsfähig, die Fälle des Abs 2 Z 1). -/
  ausnahme : Bool
  deriving DecidableEq, Repr

/-- § 10a Abs 1 Z 1 mit Abs 4 beziehungsweise § 11a Abs 6 Z 1: Beim Weg `deutschB2` genügt statt
    des Nachweises nach § 10a Abs 1 Z 1 der Nachweis B2; sonst Muttersprache oder Nachweis. -/
def deutschErbracht (w : Weg) (n : Nachweise) : Bool :=
  match w with
  | .deutschB2 => n.deutschB2
  | _ => n.deutschMuttersprache || n.deutschNachweis

/-- § 10a Abs 1 Z 2 mit Abs 4a und 5: Grundkenntnisse nachgewiesen durch bestandene Prüfung oder
    Schulabschluss. -/
def grundkenntnisseErbracht (n : Nachweise) : Bool := n.pruefungBestanden || n.schulabschlussGeschichte

/-- § 10a Abs 1 und 2: Die Nachweise sind erfüllt, wenn eine Ausnahme besteht oder Deutsch und die
    Grundkenntnisse nachgewiesen sind. -/
def nachweiseErfuellt (w : Weg) (n : Nachweise) : Bool :=
  n.ausnahme || (deutschErbracht w n && grundkenntnisseErbracht n)

/-- Keine Nachweise erbracht, keine Ausnahme (für Beispiele). -/
def keineNachweise : Nachweise :=
  { deutschMuttersprache := false, deutschNachweis := false, deutschB2 := false,
    pruefungBestanden := false, schulabschlussGeschichte := false, ausnahme := false }

/-- Beispiele (jeder Ausgang): Deutsch und bestandene Prüfung genügen; ohne Prüfung nicht; die
    Muttersprache ersetzt den Deutschnachweis; B2 ersetzt ihn nur beim Weg `deutschB2`; die Ausnahme
    (Gesundheit) ersetzt alles. -/
example :
    nachweiseErfuellt .regulaer
      { keineNachweise with deutschNachweis := true, pruefungBestanden := true } = true ∧
    nachweiseErfuellt .regulaer { keineNachweise with deutschNachweis := true } = false ∧
    nachweiseErfuellt .regulaer
      { keineNachweise with deutschMuttersprache := true, schulabschlussGeschichte := true } = true ∧
    nachweiseErfuellt .deutschB2 { keineNachweise with deutschB2 := true, pruefungBestanden := true }
      = true ∧
    nachweiseErfuellt .regulaer { keineNachweise with deutschB2 := true, pruefungBestanden := true }
      = false ∧
    nachweiseErfuellt .regulaer { keineNachweise with ausnahme := true } = true := by
  decide

/-! ## Persönliche Voraussetzungen der kürzeren Wege -/

/-- Parameter zur Person für die Wege nach §§ 11a und 12. -/
structure Person where
  /-- § 11a Abs 1 Z 1: Der Ehegatte ist Staatsbürger. -/
  ehegatteStaatsbuerger : Bool
  /-- § 11a Abs 1 Z 1: Jahre aufrechter Ehe. -/
  eheJahre : Nat
  /-- § 11a Abs 1 Z 1: Die Ehegatten leben im gemeinsamen Haushalt. -/
  gemeinsamerHaushalt : Bool
  /-- § 11a Abs 1 Z 2: Die eheliche Lebensgemeinschaft ist aufgehoben. -/
  lebensgemeinschaftAufgehoben : Bool
  /-- § 11a Abs 1 Z 3: Er ist nicht infolge der Entziehung der Staatsbürgerschaft nach §§ 32 oder 33
      Fremder (ein Verzicht nach § 37 schadet hier nicht). -/
  nichtDurchEntziehung32Oder33Fremder : Bool
  /-- § 12 Abs 1 Z 1: Er ist nicht infolge der Entziehung der Staatsbürgerschaft (§§ 32 bis 34) oder
      des Verzichts auf die Staatsbürgerschaft (§ 37) Fremder. -/
  nichtDurchEntziehungOderVerzichtFremder : Bool
  /-- § 11a Abs 4 Z 2: Staatsangehörigkeit eines EWR-Vertragsstaates. -/
  ewrStaatsangehoerig : Bool
  /-- § 11a Abs 4 Z 3: im Bundesgebiet geboren. -/
  imInlandGeboren : Bool
  /-- § 11a Abs 4 Z 4: außerordentliche Leistungen im Interesse der Republik (Parameter). -/
  aussergewoehnlicheLeistungen : Bool
  /-- § 11a Abs 6 Z 2: nachhaltige persönliche Integration, insbesondere mindestens dreijähriges
      Engagement, Beruf oder Funktion nach lit a bis c, mit Begründung (Parameter). -/
  nachhaltigeIntegration : Bool
  /-- § 11a Abs 7: Flüchtlingseigenschaft zuerkannt, und das Bundesamt meldet, dass kein Verfahren
      zum Entzug eingeleitet wurde oder einzuleiten wäre. -/
  fluechtlingOhneEntzug : Bool
  /-- § 12 Abs 1 Z 1 lit b: nachhaltige persönliche und berufliche Integration (Parameter). -/
  berufsIntegration : Bool
  deriving DecidableEq, Repr

/-- Sind die persönlichen Voraussetzungen des Weges erfüllt? Beim Weg `deutschB2` ist das der
    Nachweis B2 (§ 11a Abs 6 Z 1). -/
def Weg.verfuegbar (w : Weg) (p : Person) (n : Nachweise) : Bool :=
  match w with
  | .regulaer => true
  | .ehegatte =>
      p.ehegatteStaatsbuerger && 5 ≤ p.eheJahre && p.gemeinsamerHaushalt
        && !p.lebensgemeinschaftAufgehoben && p.nichtDurchEntziehung32Oder33Fremder
  | .ewrStaatsangehoerig => p.ewrStaatsangehoerig
  | .imInlandGeboren => p.imInlandGeboren
  | .aussergewoehnlicheLeistungen => p.aussergewoehnlicheLeistungen
  | .deutschB2 => n.deutschB2
  | .nachhaltigeIntegration => p.nachhaltigeIntegration
  | .fluechtling => p.fluechtlingOhneEntzug
  | .hauptwohnsitz30Jahre => p.nichtDurchEntziehungOderVerzichtFremder
  | .aufenthalt15Jahre => p.nichtDurchEntziehungOderVerzichtFremder && p.berufsIntegration

/-- Die Wege, die nicht länger sind als der reguläre (ohne § 12 Abs 1 Z 1). -/
def kurzeWege : List Weg :=
  [.regulaer, .ehegatte, .ewrStaatsangehoerig, .imInlandGeboren, .aussergewoehnlicheLeistungen,
    .deutschB2, .nachhaltigeIntegration, .fluechtling]

/-- Kleinstes Element einer Liste von Monaten, höchstens 120 (Hilfsfunktion). -/
def minFrist : List Nat → Nat
  | [] => 120
  | x :: xs => min x (minFrist xs)

/-- Die kürzeste Aufenthaltsfrist (in Monaten) unter den Wegen, deren persönliche Voraussetzungen
    erfüllt sind (ohne die ohnehin längeren Wege des § 12). -/
def kuerzesteFrist (p : Person) (n : Nachweise) : Nat :=
  minFrist ((kurzeWege.filter (·.verfuegbar p n)).map Weg.frist)

private theorem minFrist_le_120 (l : List Nat) : minFrist l ≤ 120 := by
  induction l with
  | nil => simp [minFrist]
  | cons x xs ih => simp only [minFrist]; omega

private theorem minFrist_le (l : List Nat) (x : Nat) (h : x ∈ l) : minFrist l ≤ x := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [minFrist]
    rcases h with h | h
    · omega
    · have := ih h
      omega

/-- Befund: Die kürzeste Frist ist nie länger als die zehn Jahre des regulären Weges. -/
theorem kuerzesteFrist_le_120 (p : Person) (n : Nachweise) : kuerzesteFrist p n ≤ 120 :=
  minFrist_le_120 _

/-- Befund: Ist ein kurzer Weg verfügbar, ist die kürzeste Frist höchstens dessen Frist. -/
theorem kuerzesteFrist_le (p : Person) (n : Nachweise) (w : Weg) (hw : w ∈ kurzeWege)
    (hv : w.verfuegbar p n = true) : kuerzesteFrist p n ≤ w.frist :=
  minFrist_le _ _ (List.mem_map.2 ⟨w, List.mem_filter.2 ⟨hw, hv⟩, rfl⟩)

/-- Eine Person ohne besondere Merkmale (alle Parameter `false`, keine Ehe). -/
def grundPerson : Person :=
  { ehegatteStaatsbuerger := false, eheJahre := 0, gemeinsamerHaushalt := false,
    lebensgemeinschaftAufgehoben := false, nichtDurchEntziehung32Oder33Fremder := true,
    nichtDurchEntziehungOderVerzichtFremder := true,
    ewrStaatsangehoerig := false, imInlandGeboren := false, aussergewoehnlicheLeistungen := false,
    nachhaltigeIntegration := false, fluechtlingOhneEntzug := false, berufsIntegration := false }

/-- Befund: Mit Ehe zu einem Staatsbürger (fünf Jahre, gemeinsamer Haushalt) genügen sechs Jahre. -/
theorem ehegatte_sechs_jahre :
    kuerzesteFrist grundPerson keineNachweise = 120 ∧
    kuerzesteFrist { grundPerson with
      ehegatteStaatsbuerger := true, eheJahre := 5, gemeinsamerHaushalt := true }
      keineNachweise = 72 ∧
    kuerzesteFrist { grundPerson with
      ehegatteStaatsbuerger := true, eheJahre := 4, gemeinsamerHaushalt := true }
      keineNachweise = 120 ∧
    kuerzesteFrist grundPerson { keineNachweise with deutschB2 := true } = 72 := by
  decide

/-- Befund: Alle kürzeren Wege (außer § 12) verlangen sechs Jahre, nur der reguläre Weg und der der
    Flüchtlinge zehn. -/
theorem kuerzere_wege_sechs_jahre :
    (kurzeWege.filter (fun w => w.frist < 120)).length = 6 ∧
    (kurzeWege.filter (fun w => w.frist = 72)).length = 6 ∧
    Weg.regulaer.frist = 120 ∧ Weg.fluechtling.frist = 120 := by
  decide

/-! ## Gesamtbewertung -/

/-- Die übrigen Voraussetzungen des § 10 Abs 1 Z 2 bis 6 und 8, Abs 2 und 3 StbG (Parameter). -/
structure Allgemein where
  /-- Z 2 bis 4: keine einschlägigen Verurteilungen und keine anhängigen Strafverfahren. -/
  keineVerurteilungenOderVerfahren : Bool
  /-- Z 5: Die internationalen Beziehungen der Republik werden nicht wesentlich beeinträchtigt. -/
  internationaleBeziehungenUnberuehrt : Bool
  /-- Z 6: Gewähr, dass er zur Republik bejahend eingestellt ist und keine Gefahr darstellt. -/
  bejahendEingestellt : Bool
  /-- Z 8: Er steht nicht mit fremden Staaten in schädigenden Beziehungen. -/
  keineSchaedlichenBeziehungen : Bool
  /-- Abs 2: Es besteht ein Verleihungshindernis (etwa wiederholt schwerwiegende
      Verwaltungsübertretungen, Rückkehrentscheidung, anhängiges Aufenthaltsbeendigungsverfahren). -/
  verleihungshindernisAbs2 : Bool
  /-- Abs 3: Er hat die Handlungen für das Ausscheiden aus dem bisherigen Staatsverband unterlassen
      oder absichtlich die Beibehaltung seiner Staatsangehörigkeit erwirkt. -/
  ausscheidenUnterlassenAbs3 : Bool
  deriving DecidableEq, Repr

/-- Sind die allgemeinen Voraussetzungen erfüllt und kein Hindernis nach Abs 2 oder 3 vorhanden? -/
def allgemeinErfuellt (g : Allgemein) : Bool :=
  g.keineVerurteilungenOderVerfahren && g.internationaleBeziehungenUnberuehrt
    && g.bejahendEingestellt && g.keineSchaedlichenBeziehungen
    && !g.verleihungshindernisAbs2 && !g.ausscheidenUnterlassenAbs3

/-- Was fehlt zuerst? -/
inductive Mangel where
  /-- Die persönlichen Voraussetzungen des gewählten Weges liegen nicht vor. -/
  | weg
  /-- Die Aufenthaltsvoraussetzung (Dauer, Niedergelassenheit, höchstens 20 v.H. Ausland). -/
  | aufenthalt
  /-- Der Lebensunterhalt ist nicht hinreichend gesichert (§ 10 Abs 1 Z 7). -/
  | lebensunterhalt
  /-- Die Nachweise nach § 10a fehlen. -/
  | nachweise
  /-- Eine allgemeine Voraussetzung fehlt oder ein Verleihungshindernis besteht. -/
  | allgemeineVoraussetzungen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Eine Voraussetzung fehlt; die Staatsbürgerschaft darf nicht verliehen werden. -/
  | fehlt (m : Mangel)
  /-- Die notwendigen Voraussetzungen des § 10 Abs 1 sind erfüllt; die Verleihung ist zulässig
      (die Behörde berücksichtigt nach § 11 das Gesamtverhalten; ob ein Ermessen besteht, ist nicht
      modelliert). -/
  | verleihungZulaessig
  /-- Die Voraussetzungen der §§ 11a oder 12 sind erfüllt; die Staatsbürgerschaft „ist zu
      verleihen“ (Anspruch). -/
  | anspruch
  deriving DecidableEq, Repr

/-- Prüfung eines Antrags auf dem Weg `w`: erst der Weg, dann Aufenthalt, Lebensunterhalt
    (§ 10 Abs 1 Z 7, siehe `StbG/Lebensunterhalt.lean`), Nachweise und allgemeine Voraussetzungen. -/
def pruefe (w : Weg) (p : Person) (a : Aufenthalt) (lebensunterhalt : Bool) (n : Nachweise)
    (g : Allgemein) : Ergebnis :=
  if !w.verfuegbar p n then .fehlt .weg
  else if !aufenthaltErfuellt w a then .fehlt .aufenthalt
  else if !lebensunterhalt then .fehlt .lebensunterhalt
  else if !nachweiseErfuellt w n then .fehlt .nachweise
  else if !allgemeinErfuellt g then .fehlt .allgemeineVoraussetzungen
  else if w.anspruch then .anspruch else .verleihungZulaessig

/-- Befund: Auf dem regulären Weg gibt es nie einen Anspruch, nur Zulässigkeit. -/
theorem regulaer_nie_anspruch (p : Person) (a : Aufenthalt) (l : Bool) (n : Nachweise)
    (g : Allgemein) : pruefe .regulaer p a l n g ≠ .anspruch := by
  unfold pruefe
  split <;> try simp
  split <;> try simp
  split <;> try simp
  split <;> try simp
  split <;> simp [Weg.anspruch]

/-- Befund: Ein Ergebnis ohne Mangel setzt alles voraus: Weg, Aufenthalt, Lebensunterhalt, Nachweise
    und allgemeine Voraussetzungen. -/
theorem verleihung_setzt_alles_voraus (w : Weg) (p : Person) (a : Aufenthalt) (l : Bool)
    (n : Nachweise) (g : Allgemein) (h : ∀ m, pruefe w p a l n g ≠ .fehlt m) :
    w.verfuegbar p n = true ∧ aufenthaltErfuellt w a = true ∧ l = true ∧
      nachweiseErfuellt w n = true ∧ allgemeinErfuellt g = true := by
  unfold pruefe at h
  by_cases h1 : w.verfuegbar p n = true
  · by_cases h2 : aufenthaltErfuellt w a = true
    · by_cases h3 : l = true
      · by_cases h4 : nachweiseErfuellt w n = true
        · by_cases h5 : allgemeinErfuellt g = true
          · exact ⟨h1, h2, h3, h4, h5⟩
          · exact absurd (by simp [h1, h2, h3, h4, h5]) (h .allgemeineVoraussetzungen)
        · exact absurd (by simp [h1, h2, h3, h4]) (h .nachweise)
      · exact absurd (by simp [h1, h2, h3]) (h .lebensunterhalt)
    · exact absurd (by simp [h1, h2]) (h .aufenthalt)
  · exact absurd (by simp [h1]) (h .weg)

/-- Befund: Ohne Deutschnachweis oder Grundkenntnisse (und ohne Ausnahme) fehlen die Nachweise,
    selbst wenn alles andere erfüllt ist. -/
theorem ohne_nachweise_keine_verleihung (w : Weg) (p : Person) (a : Aufenthalt) (n : Nachweise)
    (g : Allgemein) (hv : w.verfuegbar p n = true) (ha : aufenthaltErfuellt w a = true)
    (hn : nachweiseErfuellt w n = false) : pruefe w p a true n g = .fehlt .nachweise := by
  simp [pruefe, hv, ha, hn]

/-- Die beiden Ausschlüsse sind verschieden: Ein Verzicht nach § 37 sperrt § 12 Abs 1 Z 1, nicht aber
    § 11a Abs 1 Z 3; eine Entziehung nach §§ 32 oder 33 sperrt beide Wege. -/
example :
    let ehe : Person :=
      { grundPerson with ehegatteStaatsbuerger := true, eheJahre := 5, gemeinsamerHaushalt := true }
    let verzicht : Person := { ehe with nichtDurchEntziehungOderVerzichtFremder := false }
    let entziehung : Person := { verzicht with nichtDurchEntziehung32Oder33Fremder := false }
    Weg.ehegatte.verfuegbar verzicht keineNachweise = true ∧
    Weg.hauptwohnsitz30Jahre.verfuegbar verzicht keineNachweise = false ∧
    Weg.ehegatte.verfuegbar entziehung keineNachweise = false := by
  decide

end AustrianLawLean.StbG.Verleihung
