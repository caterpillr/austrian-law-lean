import AustrianLawLean.Grundlagen.Datum

/-!
# Ärztinnen und Ärzte: Berufsberechtigung, Ärzteliste, Erlöschen (§§ 3, 4, 27, 59 ÄrzteG 1998)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998,
Gesetzesnummer 10011138): § 3 (`NOR40260657`), § 4 (`NOR40260674`), § 27 (`NOR40279703`), § 59
(`NOR40279712`). Eine kundgemachte künftige Fassung dieser Paragraphen gibt es nicht (Abfrage mit
Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern).

Zitate:
* **§ 3 Abs 1 ÄrzteG:** „Die selbstständige Ausübung des ärztlichen Berufes ist ausschließlich
  Ärztinnen/Ärzten für Allgemeinmedizin, approbierten Ärztinnen/Ärzten, Fachärztinnen/Fachärzten und
  Ärztinnen/Ärzten mit partiellem Berufszugang (§ 5a Abs. 1a)“ […] „vorbehalten.“ Abs 4: „Anderen als den
  in den § 1 Z 1 Genannten ist jede Ausübung des ärztlichen Berufes verboten.“
* **§ 4 Abs 1 ÄrzteG:** „Zur selbständigen Ausübung des ärztlichen Berufes als approbierte/r Ärztin/Arzt,
  Ärztin/Arzt für Allgemeinmedizin, Fachärztin/Facharzt oder Ärztin/Arzt mit partiellem Berufszugang (§ 5a
  Abs. 1a) bedarf es, unbeschadet der §§ 34 bis 37, des Nachweises der Erfüllung der nachfolgend angeführten
  allgemeinen und besonderen Erfordernisse sowie der Eintragung in die Ärzteliste.“
* **§ 4 Abs 2 ÄrzteG:** „Allgemeine Erfordernisse im Sinne des Abs. 1 sind 1. die Handlungsfähigkeit in allen
  Belangen im Hinblick auf die Berufsausübung, 2. die zur Erfüllung der Berufspflichten erforderliche
  Vertrauenswürdigkeit, 3. die zur Erfüllung der Berufspflichten erforderliche gesundheitliche Eignung, 4.
  ausreichende Kenntnisse der deutschen Sprache, sowie 5. ein rechtmäßiger Aufenthalt im gesamten
  Bundesgebiet, mit dem das Recht auf Ausübung einer selbstständigen oder unselbstständigen Erwerbstätigkeit
  verbunden ist.“
* **§ 4 Abs 3 ÄrzteG** (Auszug): „Besondere Erfordernisse im Sinne des Abs. 1 sind 1. hinsichtlich der
  Grundausbildung: a) ein an einer Universität in der Republik Österreich erworbenes Doktorat der gesamten
  Heilkunde oder ein gleichwertiger, im Ausland erworbener und in Österreich als Doktorat der gesamten
  Heilkunde nostrifizierter akademischer Grad“ […] „2. hinsichtlich der Ausbildung zum Arzt für
  Allgemeinmedizin oder zum Facharzt ein von der Österreichischen Ärztekammer gemäß § 15 Abs. 1 ausgestelltes
  Diplom über die besondere Ausbildung in der Allgemeinmedizin oder ein Facharztdiplom“ […] „3. anstelle der
  entsprechenden Nachweise gemäß Z 1 und 2 eine entsprechende Berufsqualifikation gemäß § 5 oder § 5a.“
* **§ 4 Abs 4 ÄrzteG:** „Zur unselbständigen Ausübung des ärztlichen Berufes als Turnusarzt in Ausbildung zum
  Arzt für Allgemeinmedizin oder zum Facharzt bedarf es des Nachweises der Erfüllung 1. der allgemeinen
  Erfordernisse gemäß Abs. 2 und 2. des besonderen Erfordernisses a) eines an einer Universität in der
  Republik Österreich erworbenen Doktorats der gesamten Heilkunde oder eines gleichwertigen, im Ausland
  erworbenen und in Österreich als Doktorat der gesamten Heilkunde nostrifizierten akademischen Grads oder b)
  einer Berufsqualifikation“ […] „3. der Eintragung in die Ärzteliste.“
* **§ 27 Abs 2 Satz 1 ÄrzteG:** „Personen, die den ärztlichen Beruf als Arzt für Allgemeinmedizin, Facharzt,
  Arzt mit partiellem Berufszugang (§ 5a Abs. 1a) oder Turnusarzt auszuüben beabsichtigen, haben sich vor
  Aufnahme ihrer ärztlichen Tätigkeit bei der Österreichischen Ärztekammer zur Eintragung in die Ärzteliste
  anzumelden“ […].
* **§ 27 Abs 4 Satz 2 ÄrzteG:** „Das ärztliche Zeugnis darf zum Zeitpunkt der Anmeldung zur Eintragung nicht
  älter als drei Monate sein.“ **Abs 5 Satz 3:** „Die Bescheinigung (Bescheinigungen) darf (dürfen) zum
  Zeitpunkt der Anmeldung zur Eintragung nicht älter als drei Monate sein.“
* **§ 59 Abs 1 ÄrzteG:** „Die Berechtigung zur Ausübung des ärztlichen Berufes erlischt: 1. durch den Wegfall
  einer für die ärztliche Berufsausübung erforderlichen Voraussetzung“ […] „3. auf Grund einer länger als sechs
  Monate dauernden Einstellung der Berufsausübung, wobei a) eine krankheitsbedingte Nichtausübung, b) ein
  Beschäftigungsverbot gemäß Mutterschutzgesetz 1979 (MSchG), BGBl. Nr. 221/1979, c) eine Karenz gemäß MSchG,
  Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, oder anderer gleichartiger landes- oder bundesgesetzlicher
  Vorschriften, d) Zeiten, in denen Leistungen gemäß Kinderbetreuungsgeldgesetz (KBGG), BGBl. I Nr. 103/2002,
  bezogen werden, e) auslandsbedingte Studienaufenthalte für die Dauer von maximal einem Jahr, in begründeten
  Ausnahmefällen von maximal zwei Jahren, sowie f) eine vorläufige Untersagung der Berufsausübung gemäß § 62
  keine Einstellung der Berufsausübung darstellen“ […].

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ÄrzteG 1998 §4" --gericht Justiz --text` (1 Treffer) und
`ris.py judikatur "ÄrzteG 1998 §59" --gericht Justiz --text` (0 Treffer).
* **OGH RS0111591** (10ObS340/98t, `ECLI:AT:OGH0002:1999:RS0111591`): »Durch die Eintragung als Facharzt für
  ein Sonderfach ist der Facharzt zur Ausübung dieses ärztlichen Berufes in Österreich befugt. Bei der
  Eintragung in die Ärzteliste handelt es sich um einen konstitutiven Rechtsakt.« Der Rechtssatz stützt, dass
  die Eintragung Voraussetzung ist (§ 4 Abs 1 ÄrzteG) und nicht bloß bestätigt; das Modell setzt sie als
  eigene Bedingung an (`ohne_eintragung_keine_ausuebung`).
* Zu § 59 Abs 1 Z 3 fand sich keine Rechtsprechung. Die Zählung der sechs Monate ist daher eine **Lesart**
  (siehe Annahmen).

## Befunde

* **Erst die Eintragung (`ohne_eintragung_keine_ausuebung`):** Wer alle Erfordernisse erfüllt, aber noch nicht
  in der Ärzteliste eingetragen ist, darf den Beruf nicht ausüben; das Modell sagt dann `eintragungFehlt`,
  nicht „berechtigt“ und nicht „nicht berechtigt“.
* **Allgemeine Erfordernisse gelten für alle (`selbststaendig_braucht_allgemeine_erfordernisse`,
  `ohne_deutsch_nicht_berechtigt`):** Handlungsfähigkeit, Vertrauenswürdigkeit, gesundheitliche Eignung,
  Deutschkenntnisse und Aufenthaltsrecht mit Erwerbsberechtigung sind bei jeder Art der Berufsausübung nötig;
  fehlt eines, besteht keine Berechtigung.
* **Turnusarzt ist nicht selbständig (`nur_doktorat_nur_turnus`):** Mit Doktorat, aber ohne Diplom oder
  Berufsqualifikation ist nur die unselbständige Ausübung als Turnusarzt möglich.
* **Sechs Monate Pause (`pause_sechs_monate_genau_noch_nicht`, `pause_sieben_monate_erloschen`):** Das
  Erlöschen verlangt eine Einstellung von mehr als sechs Monaten; die in § 59 Abs 1 Z 3 lit a bis f genannten
  Zeiten zählen nicht mit (`krankheit_loescht_nie`). Auslandsstudium zählt bis zu einem Jahr nie
  (`studium_bis_zwoelf_monate_nie_einstellung`), darüber nur im begründeten Ausnahmefall bis zu zwei Jahren
  (`studium_ueber_zwei_jahre_immer_einstellung`).

**Annahmen:** (1) Die Eintragung betrifft die jeweilige Ausübungsart (selbständig oder Turnus). (2) Die
Erfordernisse sind Wahrheitswerte; ob jemand „vertrauenswürdig“ oder „gesundheitlich geeignet“ ist, ist eine
Wertung. (3) Lesart zu § 59 Abs 1 Z 3: Die Einstellung beginnt am ersten Tag ohne Berufsausübung; sie dauert
„länger als sechs Monate“, wenn sie den Tag erreicht, der sechs Monate nach ihrem Beginn liegt (Monatsfrist mit
Klemmregel, `Grundlagen.Datum.plusMonate`). Beginnt sie am 1. Jänner, dauert sie bis einschließlich 30. Juni genau
sechs Monate und ab dem 1. Juli länger. Beginnt sie an einem 29., 30. oder 31., klemmt `plusMonate` auf den Monatsletzten (31. August:
28. Februar); ob die Pause dann am 27. oder am 28. Februar sechs Monate dauert, entscheiden weder Wortlaut noch Rechtsprechung, das Modell
nimmt den Klemmtag (Randfall der Lesart). (4) Die Fristen von drei Monaten in § 27 Abs 4 und 5 rechnen ebenso mit
`plusMonate`: der Tag drei Monate nach der Ausstellung ist noch zulässig.

## Nicht modelliert

* Das zusätzliche zahnärztliche Erfordernis bei Mund-, Kiefer- und Gesichtschirurgie (§ 4 Abs 3 Z 1 lit b) rechnet
  `AerzteG/Anerkennung` mit `mkgZahnnachweisErfuellt`; `ausuebung` fragt das Sonderfach nicht ab.
* Sonderberechtigungen (§§ 34 bis 37), die Berufsqualifikationen nach § 5 und § 5a im Einzelnen (hier nur als
  Wahrheitswert), die Deutschprüfung (§ 4 Abs 3a), Asylberechtigte ohne Nachweise (§ 4 Abs 5 und 6), die
  Anerkennung von EWR-Qualifikationen (§ 28), die Meldepflichten binnen einer Woche (§ 29).
* Das Verfahren des Erlöschens (§ 59 Abs 2 bis 4: Bescheid, Streichung, Auflagen), die Wiederaufnahme nach
  § 59 Abs 5, die Ausübung am eigenen Körper und an Angehörigen (§ 59 Abs 7), die übrigen Erlöschensgründe
  (Z 1, 2, 4 bis 6) außer der Einstellung der Berufsausübung.
* Der Inhalt von Zeugnis und Strafregisterbescheinigung (§ 27 Abs 4 und 5), die Eintragung selbst.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p27: Ärzteliste; die Stellenzuordnung folgt mit der Bearbeitung der §§ 23 bis 65, hier ist nur die Frist der Abs 4 und 5 gerechnet`
* `@nicht-modelliert 10011138/p59: Erlöschen der Berechtigung; die Stellenzuordnung folgt mit der Bearbeitung der §§ 23 bis 65, hier ist nur Abs 1 Z 3 gerechnet`
-/

-- Modultabelle: §§ 3, 4, 27, 59 ÄrzteG (Berufsberechtigung, Eintragung, Erlöschen), OGH RS0111591 | `ohne_eintragung_keine_ausuebung`, `selbststaendig_braucht_allgemeine_erfordernisse`, `ohne_deutsch_nicht_berechtigt`, `nur_doktorat_nur_turnus`, `krankheit_loescht_nie`, `studium_bis_zwoelf_monate_nie_einstellung`, `studium_ueber_zwei_jahre_immer_einstellung`, `pause_sechs_monate_genau_noch_nicht`, `pause_sieben_monate_erloschen`

namespace AustrianLawLean.AerzteG.Berufsberechtigung

open Grundlagen

/-- Die Antragstellerin oder der Antragsteller mit den Merkmalen, auf die es ankommt. Es gibt keine
    Voreinstellungen: Jede Angabe wird ausdrücklich gemacht. -/
structure Bewerber where
  /-- § 4 Abs 2 Z 1: Handlungsfähigkeit in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- § 4 Abs 2 Z 2: die erforderliche Vertrauenswürdigkeit (Wertung). -/
  vertrauenswuerdig : Bool
  /-- § 4 Abs 2 Z 3: die erforderliche gesundheitliche Eignung (Wertung). -/
  gesundheitlichGeeignet : Bool
  /-- § 4 Abs 2 Z 4: ausreichende Kenntnisse der deutschen Sprache. -/
  deutschKenntnisse : Bool
  /-- § 4 Abs 2 Z 5: rechtmäßiger Aufenthalt im Bundesgebiet mit Recht auf Erwerbstätigkeit. -/
  aufenthaltMitErwerb : Bool
  /-- § 4 Abs 3 Z 1 lit a und Abs 4 Z 2 lit a: Doktorat der gesamten Heilkunde (inländisch oder
      nostrifiziert). -/
  doktorat : Bool
  /-- § 4 Abs 3 Z 2: Diplom der Ärztekammer über die Ausbildung in der Allgemeinmedizin oder
      Facharztdiplom. -/
  diplom : Bool
  /-- § 4 Abs 3 Z 3: Berufsqualifikation nach § 5 oder § 5a anstelle von Doktorat und Diplom. -/
  berufsqualifikationSelbstaendig : Bool
  /-- § 4 Abs 4 Z 2 lit b: Berufsqualifikation nach § 5 Z 1 oder § 5a anstelle des Doktorats. -/
  berufsqualifikationTurnus : Bool
  /-- § 4 Abs 1, Abs 4 Z 3: Eintragung in die Ärzteliste (für die jeweilige Ausübung). -/
  eingetragen : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung: Was die Person ausüben darf. -/
inductive Ausuebung where
  /-- Selbständige Ausübung (§ 4 Abs 1, § 3 Abs 1). -/
  | selbstaendig
  /-- Nur unselbständige Ausübung als Turnusarzt in Ausbildung (§ 4 Abs 4, § 3 Abs 3). -/
  | unselbstaendigTurnus
  /-- Die Erfordernisse sind erfüllt, die Eintragung in die Ärzteliste fehlt noch; bis dahin ist die
      Ausübung nicht erlaubt (§ 4 Abs 1, § 27 Abs 2: Anmeldung vor Aufnahme der Tätigkeit). -/
  | eintragungFehlt
  /-- Keine Berechtigung; jede Ausübung des ärztlichen Berufes ist verboten (§ 3 Abs 4). -/
  | nichtBerechtigt
  deriving DecidableEq, Repr

/-- @key 10011138/p4/abs2
    § 4 Abs 2: Die allgemeinen Erfordernisse sind alle fünf erfüllt. -/
def allgemeineErfordernisse (b : Bewerber) : Bool :=
  b.handlungsfaehig && b.vertrauenswuerdig && b.gesundheitlichGeeignet && b.deutschKenntnisse &&
    b.aufenthaltMitErwerb

/-- @key 10011138/p4/abs1, 10011138/p4/abs3/z2, 10011138/p4/abs3/z3
    § 4 Abs 1 und 3: Erfordernisse für die selbständige Ausübung: die allgemeinen und die besonderen
    (Doktorat samt Diplom, oder anstelle beider eine Berufsqualifikation nach § 5 oder § 5a). -/
def selbstaendigErfuellt (b : Bewerber) : Bool :=
  allgemeineErfordernisse b && ((b.doktorat && b.diplom) || b.berufsqualifikationSelbstaendig)

/-- @key 10011138/p4/abs4
    § 4 Abs 4: Erfordernisse für die unselbständige Ausübung als Turnusarzt: die allgemeinen und das
    Doktorat oder eine Berufsqualifikation nach § 5 Z 1 oder § 5a. -/
def turnusErfuellt (b : Bewerber) : Bool :=
  allgemeineErfordernisse b && (b.doktorat || b.berufsqualifikationTurnus)

/-- §§ 3, 4: Was die Person ausüben darf. Zuerst die selbständige Ausübung, dann die als Turnusarzt;
    ohne Eintragung in die Ärzteliste ist beides nicht erlaubt. -/
def ausuebung (b : Bewerber) : Ausuebung :=
  if selbstaendigErfuellt b then (if b.eingetragen then .selbstaendig else .eintragungFehlt)
  else if turnusErfuellt b then (if b.eingetragen then .unselbstaendigTurnus else .eintragungFehlt)
  else .nichtBerechtigt

/-- Befund (§ 4 Abs 1, § 27 Abs 2; OGH RS0111591: die Eintragung ist ein konstitutiver Rechtsakt):
    Ohne Eintragung in die Ärzteliste ist weder selbständige noch unselbständige Ausübung erlaubt. -/
theorem ohne_eintragung_keine_ausuebung (b : Bewerber) (h : b.eingetragen = false) :
    ausuebung b = .eintragungFehlt ∨ ausuebung b = .nichtBerechtigt := by
  unfold ausuebung
  split <;> (try split) <;> simp_all

/-- Befund (§ 4 Abs 2): Wer selbständig ausüben darf, erfüllt alle allgemeinen Erfordernisse. -/
theorem selbststaendig_braucht_allgemeine_erfordernisse (b : Bewerber)
    (h : ausuebung b = .selbstaendig) : allgemeineErfordernisse b = true := by
  by_cases h1 : selbstaendigErfuellt b = true
  · simp only [selbstaendigErfuellt, Bool.and_eq_true] at h1
    exact h1.1
  · have h1' : selbstaendigErfuellt b = false := by simpa using h1
    revert h
    unfold ausuebung
    simp only [h1', Bool.false_eq_true, ↓reduceIte]
    split <;> (try split) <;> simp

/-- Befund (§ 4 Abs 2 Z 4): Ohne ausreichende Deutschkenntnisse besteht weder eine selbständige noch eine
    unselbständige Berechtigung. -/
theorem ohne_deutsch_nicht_berechtigt (b : Bewerber) (h : b.deutschKenntnisse = false) :
    ausuebung b = .nichtBerechtigt := by
  simp [ausuebung, selbstaendigErfuellt, turnusErfuellt, allgemeineErfordernisse, h]

/-- Eine Ärztin mit allen Erfordernissen, Doktorat und Facharztdiplom, eingetragen. -/
def facharztin : Bewerber :=
  { handlungsfaehig := true, vertrauenswuerdig := true, gesundheitlichGeeignet := true,
    deutschKenntnisse := true, aufenthaltMitErwerb := true, doktorat := true, diplom := true,
    berufsqualifikationSelbstaendig := false, berufsqualifikationTurnus := false, eingetragen := true }

/-- Befund (§ 4 Abs 4): Mit Doktorat, aber ohne Diplom und ohne Berufsqualifikation ist nur die
    unselbständige Ausübung als Turnusarzt möglich. -/
theorem nur_doktorat_nur_turnus :
    ausuebung { facharztin with diplom := false } = .unselbstaendigTurnus := by
  decide

/-- Beispiele für jeden Ausgang von `ausuebung`. -/
example :
    ausuebung facharztin = .selbstaendig ∧
    ausuebung { facharztin with diplom := false } = .unselbstaendigTurnus ∧
    ausuebung { facharztin with eingetragen := false } = .eintragungFehlt ∧
    ausuebung { facharztin with doktorat := false } = .nichtBerechtigt := by
  decide

/-! ## Nachweise nicht älter als drei Monate (§ 27 Abs 4 und 5) -/

/-- § 27 Abs 4 Satz 2, Abs 5 Satz 3: Zeugnis oder Bescheinigung sind zum Zeitpunkt der Anmeldung „nicht
    älter als drei Monate“: Die Anmeldung liegt höchstens am Tag drei Monate nach der Ausstellung. -/
def nachweisFrisch (ausgestellt anmeldung : Datum) : Bool :=
  Datum.le anmeldung (Datum.plusMonate ausgestellt 3)

/-- Beispiele (§ 27 Abs 4): Ein am 15. September 2026 ausgestelltes Zeugnis genügt noch bei einer
    Anmeldung am 15. Dezember 2026, am 16. Dezember 2026 nicht mehr. Ein am 30. November 2026 ausgestelltes
    genügt bis 28. Februar 2027 (Klemmregel). -/
example :
    nachweisFrisch ⟨2026, 9, 15⟩ ⟨2026, 12, 15⟩ = true ∧
    nachweisFrisch ⟨2026, 9, 15⟩ ⟨2026, 12, 16⟩ = false ∧
    nachweisFrisch ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧
    nachweisFrisch ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-! ## Erlöschen durch Einstellung der Berufsausübung (§ 59 Abs 1 Z 3) -/

/-- Der Grund einer Pause in der Berufsausübung (§ 59 Abs 1 Z 3 lit a bis f und sonstige Gründe). -/
inductive Grund where
  /-- Lit a: krankheitsbedingte Nichtausübung. -/
  | krankheit
  /-- Lit b: Beschäftigungsverbot nach dem Mutterschutzgesetz 1979. -/
  | beschaeftigungsverbotMSchG
  /-- Lit c: Karenz nach MSchG, Väter-Karenzgesetz oder gleichartigen Vorschriften. -/
  | karenz
  /-- Lit d: Zeiten, in denen Kinderbetreuungsgeld bezogen wird. -/
  | kinderbetreuungsgeld
  /-- Lit e: auslandsbedingter Studienaufenthalt von `monate` Monaten Dauer; begruendeterAusnahmefall
      gibt an, ob ein begründeter Ausnahmefall vorliegt (Wertung). -/
  | studienaufenthaltAusland (monate : Nat) (begruendeterAusnahmefall : Bool)
  /-- Lit f: vorläufige Untersagung der Berufsausübung nach § 62. -/
  | vorlaeufigeUntersagung
  /-- Jeder andere Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Z 3 lit a bis f: Die dort genannten Zeiten „keine Einstellung der Berufsausübung darstellen“; ein
    Studienaufenthalt im Ausland nur bis zu einem Jahr, im begründeten Ausnahmefall bis zu zwei Jahren
    (zwölf bzw. 24 Monate). Wahr heißt: Die Pause ist eine Einstellung im Sinn der Z 3. -/
def Grund.istEinstellung : Grund → Bool
  | .krankheit => false
  | .beschaeftigungsverbotMSchG => false
  | .karenz => false
  | .kinderbetreuungsgeld => false
  | .studienaufenthaltAusland m ausnahme => !(decide (m ≤ 12) || (ausnahme && decide (m ≤ 24)))
  | .vorlaeufigeUntersagung => false
  | .sonstiger => true

/-- Folge der Pause für die Berechtigung. -/
inductive Folge where
  /-- Die Berechtigung besteht weiter. -/
  | besteht
  /-- Die Berechtigung erlischt (§ 59 Abs 1 Z 3); die Streichung aus der Ärzteliste ist zu veranlassen
      (Abs 3 Z 3). -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Z 3: Die Berechtigung erlischt, wenn die Einstellung länger als sechs Monate dauert und
    kein ausgenommener Grund vorliegt. `beginn` ist der erste Tag ohne Berufsausübung, `ende` der letzte
    Tag der Pause bis zum Stichtag (einschließlich); „länger als sechs Monate“ heißt: `ende` erreicht den
    Tag sechs Monate nach `beginn` (Lesart, siehe Annahmen). -/
def einstellungsFolge (g : Grund) (beginn ende : Datum) : Folge :=
  if g.istEinstellung && Datum.le (Datum.plusMonate beginn 6) ende then .erloschen else .besteht

/-- Befund (§ 59 Abs 1 Z 3 lit a): Eine krankheitsbedingte Pause lässt die Berechtigung nie erlöschen,
    wie lang sie auch dauert. -/
theorem krankheit_loescht_nie (b e : Datum) : einstellungsFolge .krankheit b e = .besteht := by
  simp [einstellungsFolge, Grund.istEinstellung]

/-- Befund (§ 59 Abs 1 Z 3 lit e): Ein Auslandsstudium bis zu zwölf Monaten ist nie eine Einstellung,
    auch ohne Ausnahmefall. -/
theorem studium_bis_zwoelf_monate_nie_einstellung (m : Nat) (a : Bool) (h : m ≤ 12) :
    (Grund.studienaufenthaltAusland m a).istEinstellung = false := by
  simp [Grund.istEinstellung, h]

/-- Befund (§ 59 Abs 1 Z 3 lit e): Ein Auslandsstudium über 24 Monate ist immer eine Einstellung, auch
    im begründeten Ausnahmefall. -/
theorem studium_ueber_zwei_jahre_immer_einstellung (m : Nat) (a : Bool) (h : 24 < m) :
    (Grund.studienaufenthaltAusland m a).istEinstellung = true := by
  simp [Grund.istEinstellung]
  omega

/-- Beispiele (§ 59 Abs 1 Z 3): Beginnt die Pause am 1. Jänner 2027, ist sie bis einschließlich 30. Juni 2027
    genau sechs Monate lang (die Berechtigung besteht), ab dem 1. Juli 2027 länger (sie erlischt). -/
theorem pause_sechs_monate_genau_noch_nicht :
    einstellungsFolge .sonstiger ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = .besteht := by
  decide

/-- Siehe `pause_sechs_monate_genau_noch_nicht`: Ab dem 1. Juli 2027 erlischt die Berechtigung. -/
theorem pause_sieben_monate_erloschen :
    einstellungsFolge .sonstiger ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .erloschen := by
  decide

/-- Beispiele für beide Ausgänge und die Ausnahmen: Ein Auslandsstudium von 18 Monaten erlischt ohne
    Ausnahmefall, mit Ausnahmefall nicht; Karenz nie. -/
example :
    einstellungsFolge (.studienaufenthaltAusland 18 false) ⟨2027, 1, 1⟩ ⟨2028, 7, 1⟩ = .erloschen ∧
    einstellungsFolge (.studienaufenthaltAusland 18 true) ⟨2027, 1, 1⟩ ⟨2028, 7, 1⟩ = .besteht ∧
    einstellungsFolge .karenz ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = .besteht := by
  decide

end AustrianLawLean.AerzteG.Berufsberechtigung
