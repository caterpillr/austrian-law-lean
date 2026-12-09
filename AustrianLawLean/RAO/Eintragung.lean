import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsanwälte: Erfordernisse, Ausbildungszeit, Eintragung in die Liste, Erlöschen und Ruhen (§§ 1, 2, 3, 5, 34 RAO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Rechtsanwaltsordnung (RAO) § 1 (`NOR40229635`), § 2 (`NOR40271320`), § 3 (`NOR40263823`), § 5 (`NOR40094709`), § 34 (`NOR40244481`).
Alle fünf Paragraphen haben keine kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 1 Abs 1 RAO:** „Zur Ausübung der Rechtsanwaltschaft in (Anm.: jetzt: Republik Österreich) bedarf es keiner behördlichen Ernennung, sondern lediglich der Nachweisung der Erfüllung der nachfolgenden Erfordernisse und der Eintragung in die Liste der Rechtsanwälte.“
* **§ 1 Abs 2 RAO:** „Diese Erfordernisse sind: a) (Anm.: jetzt: die österreichische Staatsbürgerschaft) ; b) die Geschäftsfähigkeit in allen Belangen und das Nichtbestehen einer aufrechten gesetzlichen Vertretung im Sinn des § 1034 ABGB; c) der Abschluss eines Studiums des österreichischen Rechts (§ 3); d) die praktische Verwendung in der gesetzlichen Art und Dauer; e) die mit Erfolg zurückgelegte Rechtsanwaltsprüfung; f) die Teilnahme an den nach den Richtlinien für die Ausbildung von Rechtsanwaltsanwärtern erforderlichen Ausbildungsveranstaltungen im Ausmaß von mindestens 42 Halbtagen; g) der Abschluß einer Haftpflichtversicherung nach § 21a.“
* **§ 2 Abs 2 RAO (Satz 1 und 2, Anfang):** „Die praktische Verwendung im Sinn des Abs. 1 hat fünf Jahre zu dauern. Hievon sind im Inland mindestens fünf Monate bei Gericht oder einer Staatsanwaltschaft und mindestens drei Jahre bei einem Rechtsanwalt zu verbringen;“
* **§ 3 Abs 1 RAO (Satz 2):** „Die Studiendauer hat mindestens vier Jahre mit einem Arbeitsaufwand von zumindest 240 ECTS-Anrechnungspunkten (§ 54 Abs. 2 Universitätsgesetz 2002) zu betragen.“
* **§ 3 Abs 2 RAO (Satz 3 und 4):** „Diese Wissensgebiete sind in einem zur Sicherstellung der für die Ausübung des Berufs des Rechtsanwalts erforderlichen rechtswissenschaftlichen Ausbildung angemessenen Umfang vorzusehen. Der Arbeitsaufwand für diese Wissensgebiete hat insgesamt zumindest 200 ECTS-Anrechnungspunkte zu betragen, wobei auf rechtswissenschaftliche Wissensgebiete zumindest 150 ECTS-Anrechnungspunkte zu entfallen haben.“
* **§ 3 Abs 3 RAO:** „Im Rahmen des Studiums ist auch eine schriftliche, positiv beurteilte Arbeit zu erstellen, […]“
* **§ 5 Abs 1 RAO:** „Wer die Rechtsanwaltschaft erlangen will, hat unter Nachweis aller gesetzlichen Erfordernisse bei dem Ausschuß der Rechtsanwaltskammer, in deren Sprengel er seinen Kanzleisitz nimmt, unter Angabe des letzteren seine Eintragung in die Liste der Rechtsanwälte zu erwirken.“
* **§ 5 Abs 2 RAO:** „Die Eintragung in die Liste ist zu verweigern, wenn der Bewerber eine Handlung begangen hat, die ihn des Vertrauens unwürdig macht. […]“
* **§ 5 Abs 3 RAO:** „Sonst ist, wenn dem Bewerber nicht ein Grund nach strafgesetzlichen Vorschriften oder nach den Bestimmungen dieses Gesetzes entgegensteht, die Eintragung zu bewilligen.“
* **§ 5 Abs 6 RAO:** „Wird die Eintragung wegen Vertrauensunwürdigkeit abgewiesen, so kann ein neuerliches Eintragungsansuchen bei keiner Rechtsanwaltskammer vor Ablauf von drei Jahren seit der rechtskräftigen Abweisung gestellt werden.“
* **§ 34 Abs 1 RAO (Satz 1):** „Die Berechtigung zur Ausübung der Rechtsanwaltschaft erlischt 1. bei Verlust der österreichischen Staatsbürgerschaft, 2. mit dem Beginn einer gesetzlichen Vertretung im Sinn des § 1034 ABGB, 3. bei Verzicht, 4. bei rechtskräftiger Eröffnung eines Insolvenzverfahrens oder dessen rechtskräftiger Nichteröffnung mangels kostendeckenden Vermögens, 5. bei rechtskräftigem Widerruf des für die Ausübung der Rechtsanwaltschaft erforderlichen rechtswissenschaftlichen akademischen Grades, 6. aufgrund eines rechtskräftigen Disziplinarerkenntnisses auf Streichung von der Liste oder 7. durch Tod, ohne dass es dazu einer gesonderten Entscheidung bedarf.“
* **§ 34 Abs 2 RAO (Satz 1, gekürzt):** „Die Berechtigung zur Ausübung der Rechtsanwaltschaft ruht aufgrund 1. eines Beschlusses des Ausschusses a) in den Fällen des § 20 lit. a und b, b) bei mangelnder Aufrechterhaltung der Haftpflichtversicherung nach § 21a Abs. 2, c) […] oder d) auf Ruhendstellung der Berechtigung über Antrag der Rechtsanwältin oder des Rechtsanwalts anlässlich der Geburt eines eigenen Kindes, […]; bei Geburt eines eigenen Kindes kann die Mutter einen solchen Antrag für den Zeitraum ab dem Beginn eines Beschäftigungsverbots nach § 3 Abs. 1 bis 3 Mutterschutzgesetz 1979 oder dem dem Beginn eines solchen Beschäftigungsverbots entsprechenden Zeitpunkt, der Vater für den Zeitraum ab der Geburt für jeweils längstens zwei Jahre nach der Geburt stellen; […] 2. eines im Disziplinarverfahren ergehenden Beschlusses auf Untersagung der Ausübung der Rechtsanwaltschaft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RAO §5"`, `"RAO §2"` und `"RAO §34"` beim OGH (Justiz, mit Text; je die ersten zehn Rechtssätze gelesen).
* **OGH RS0117212:** „Bei der in § 2 Abs 2 RAO vorgeschriebenen Gesamtzeit der praktischen Verwendung eines Rechtsanwaltsanwärters von fünf Jahren, handelt es sich um eine Mindestdauer.“ Das Modell prüft deshalb „mindestens 60 Monate“.
* **OGH RS0133317:** Die praktische Verwendung bei einem Rechtsanwalt ist nach § 2 Abs 1 nur anrechenbar, „soweit diese Tätigkeit hauptberuflich und ohne Beeinträchtigung durch eine andere berufliche Tätigkeit ausgeübt wird“; sie „kann nicht dadurch erreicht werden, dass diese Verwendung - überwiegend - außerhalb üblicher Kanzleizeiten, ansonsten zu Tagesrandzeiten und an Samstagen neben einer anderen, 20 bzw 25 Wochenstunden umfassenden beruflichen Tätigkeit absolviert wird.“ Die Anrechenbarkeit der einzelnen Zeit ist im Modell Eingabe (`Praxis`).
* **OGH RS0132900 (19 Ob 3/19h):** „Auch nach Ablauf der dreijährigen Sperrfrist des § 18 DSt kann die Eintragung wegen Vertrauensunwürdigkeit verweigert werden.“ „Die Vertrauenswürdigkeit wird nicht ‚automatisch‘ durch Zeitablauf wiedererlangt.“ Der Satz betrifft die Sperrfrist des Disziplinarstatuts; für die Dreijahresfrist des § 5 Abs 6 RAO wurde keine Entscheidung gefunden, die Übertragung ist **Analogie**.
* **OGH RS0071662:** Der Ausschuss hat selbstverantwortlich darüber abzusprechen, „ob die geforderte Vertrauenswürdigkeit (trotz einer disziplinären Verfehlung) gegeben ist“. Das Modell nimmt die Vertrauensunwürdigkeit deshalb als Parameter.

## Befunde

* Die Ausbildung hat **drei** Zahlen, die alle erreicht sein müssen: 60 Monate Gesamtdauer, mindestens fünf Monate Gericht oder Staatsanwaltschaft und mindestens 36 Monate beim Rechtsanwalt (`praxis_drei_bedingungen`). Mehr Zeit bei einem Rechtsanwalt kann die Zeit bei Gericht nicht ersetzen (`anwaltszeit_ersetzt_gericht_nicht`).
* Die **Dreijahressperre** des § 5 Abs 6 gilt nur bei Abweisung wegen Vertrauensunwürdigkeit (`sperre_nur_bei_vertrauensunwuerdigkeit`); bei fehlenden Erfordernissen kann sofort ein neues Ansuchen gestellt werden. Nach den drei Jahren besteht aber kein Anspruch auf Eintragung (RS0132900, Analogie).
* **Erlöschen geht vor Ruhen:** Liegt ein Erlöschensgrund vor, ruht die Berechtigung nicht mehr, sie ist erloschen (`erloschen_geht_vor`, Lesart: das Gesetz regelt das Zusammentreffen nicht ausdrücklich).
* Sätze, die nur Definitionen entfalten (ausgewiesen): `bewilligt_iff`, `keine_fehlenden_iff`, `ohne_grund_ausuebbar`.

## Annahmen und Lesarten

* Zeiten in vollen Monaten; die Anrechnung einzelner Zeiten nach § 2 Abs 1 und 3 (auch Teilzeit, Karenz, Studienzeiten bis sechs Monate, Auslandszeiten) ist Eingabe: `uebrigeMonate` sind alle weiteren Zeiten, die nicht bei Gericht, Staatsanwaltschaft oder Rechtsanwalt verbracht wurden und angerechnet werden.
* Die Studiendauer „mindestens vier Jahre“ wird mit 48 Monaten verglichen.
* **Dreijahresfrist (§ 5 Abs 6):** Das Gesetz sagt „vor Ablauf von drei Jahren seit der rechtskräftigen Abweisung“. Als **Lesart** (Issue-Kandidat) gilt der Tag, der dem Tag der Rechtskraft drei Jahre später entspricht, noch als „vor Ablauf“; das früheste neue Ansuchen ist am Folgetag zulässig (bei einer Rechtskraft am 29. Februar wird der Tag nach der Klemmregel gebildet, `Datum.plusJahre`). Eine Regel über das Fristende nennt das Gesetz nicht.
* **Ruhen auf Antrag wegen eines Kindes** (§ 34 Abs 2 Z 1 lit d): Das Ruhen dauert höchstens bis zwei Jahre nach der Geburt (oder der Annahme, Übernahme); wie „längstens zwei Jahre nach der Geburt“ bei Tagen endet, ist Lesart: Ende am Tag, der der Geburt zwei Jahre später entspricht.
* **Zusammentreffen von Erlöschen und Ruhen:** Erlöschen geht vor; das Gesetz nennt keine Rangfolge.

## Nicht modelliert

* Die Gleichstellung der Staatsangehörigkeiten (§ 1 Abs 3) und ihre Wirkung beim Verlust der Staatsbürgerschaft (§ 34 Abs 5: kein Erlöschen, wenn die Staatsangehörigkeit eines gleichgestellten Staates bleibt; `Erloeschensgrund.verlustStaatsbuergerschaft` ist deshalb nur der Verlust ohne diese Ausnahme), die Eintragung im Firmenbuch (§ 1 Abs 4 und 5), die Anrechnung und Gleichhaltung von Zeiten im Einzelnen (§ 2 Abs 1, 3, 4), das Studium im Ausland (§ 3 Abs 4), das Gutachten nach § 5 Abs 1a, die Veröffentlichung der Eintragung (Abs 5), die Rechtsanwaltsprüfung (§ 4 und Rechtsanwaltsprüfungsgesetz), das Verfahren der Berufung (§ 34 Abs 3), die Rechtsfolgen des Ruhens im Übrigen, Streichung von Rechtsanwaltsanwärtern (§ 34 Abs 4) und die Eintragung nach einem Disziplinarerkenntnis (§ 5 Abs 4, Disziplinarstatut).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RAO.Eintragung

open AustrianLawLean.Grundlagen

/-! ## Erfordernisse und Ausbildung (§§ 1 bis 3 RAO) -/

/-- Die Erfordernisse des § 1 Abs 2 RAO (lit a bis g). -/
inductive Erfordernis where
  /-- lit a: Staatsbürgerschaft (Abs 3: Gleichstellung bestimmter Staatsangehörigkeiten). -/
  | staatsangehoerigkeit
  /-- lit b: Geschäftsfähigkeit in allen Belangen und keine aufrechte gesetzliche Vertretung. -/
  | geschaeftsfaehigkeit
  /-- lit c: Abschluss eines Studiums des österreichischen Rechts (§ 3). -/
  | studium
  /-- lit d: praktische Verwendung in der gesetzlichen Art und Dauer (§ 2). -/
  | praktischeVerwendung
  /-- lit e: erfolgreich zurückgelegte Rechtsanwaltsprüfung. -/
  | rechtsanwaltspruefung
  /-- lit f: Ausbildungsveranstaltungen im Ausmaß von mindestens 42 Halbtagen. -/
  | ausbildungsveranstaltungen
  /-- lit g: Haftpflichtversicherung nach § 21a. -/
  | haftpflichtversicherung
  deriving DecidableEq, Repr

/-- Alle sieben Erfordernisse in der Reihenfolge des Gesetzes. -/
def alleErfordernisse : List Erfordernis :=
  [.staatsangehoerigkeit, .geschaeftsfaehigkeit, .studium, .praktischeVerwendung, .rechtsanwaltspruefung,
   .ausbildungsveranstaltungen, .haftpflichtversicherung]

/-- Das Studium des österreichischen Rechts nach § 3 Abs 1 bis 3 RAO. -/
structure Studium where
  /-- Studiendauer in Monaten. -/
  dauerMonate : Nat
  /-- Arbeitsaufwand insgesamt in ECTS-Anrechnungspunkten. -/
  ects : Nat
  /-- ECTS-Punkte der Wissensgebiete nach Abs 2 insgesamt. -/
  wissensgebieteEcts : Nat
  /-- Davon rechtswissenschaftliche Wissensgebiete. -/
  rechtswissenschaftlichEcts : Nat
  /-- Positiv beurteilte schriftliche Arbeit (Abs 3). -/
  schriftlicheArbeit : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1 bis 3 RAO: mindestens vier Jahre und 240 ECTS, davon in den Wissensgebieten mindestens 200 und darin rechtswissenschaftlich mindestens 150, und eine positiv beurteilte schriftliche Arbeit. -/
def studiumErfuellt (s : Studium) : Bool :=
  48 ≤ s.dauerMonate && 240 ≤ s.ects && 200 ≤ s.wissensgebieteEcts && 150 ≤ s.rechtswissenschaftlichEcts && s.schriftlicheArbeit

/-- Die praktische Verwendung in vollen Monaten, aufgeteilt nach § 2 Abs 2 RAO. -/
structure Praxis where
  /-- Im Inland bei Gericht oder einer Staatsanwaltschaft. -/
  gerichtMonate : Nat
  /-- Bei einem Rechtsanwalt (im Inland oder gleichgehalten nach Abs 2). -/
  anwaltMonate : Nat
  /-- Weitere anrechenbare Zeiten (Notar, Verwaltungsbehörde, Hochschule, Ausland, Anrechnung nach Abs 3). -/
  uebrigeMonate : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 2 RAO: fünf Jahre (60 Monate), davon im Inland mindestens fünf Monate bei Gericht oder Staatsanwaltschaft und mindestens drei Jahre (36 Monate) bei einem Rechtsanwalt. -/
def praxisErfuellt (p : Praxis) : Bool :=
  60 ≤ p.gerichtMonate + p.anwaltMonate + p.uebrigeMonate && 5 ≤ p.gerichtMonate && 36 ≤ p.anwaltMonate

/-- Befund: Die praktische Verwendung ist genau dann erfüllt, wenn alle drei Zahlen erreicht sind. -/
theorem praxis_drei_bedingungen (p : Praxis) :
    praxisErfuellt p = true ↔
      (60 ≤ p.gerichtMonate + p.anwaltMonate + p.uebrigeMonate ∧ 5 ≤ p.gerichtMonate ∧ 36 ≤ p.anwaltMonate) := by
  simp [praxisErfuellt, and_assoc]

/-- Befund: Mehr Zeit bei einem Rechtsanwalt ersetzt die fehlende Zeit bei Gericht nicht: bei weniger als fünf Monaten bei Gericht ist die Verwendung nie erfüllt, wie lang die Anwaltszeit auch ist. -/
theorem anwaltszeit_ersetzt_gericht_nicht (g a u : Nat) (h : g < 5) : praxisErfuellt ⟨g, a, u⟩ = false := by
  simp only [praxisErfuellt]
  have : ¬ (5 ≤ g) := by omega
  simp [this]

/-- Befund: Mehr Monate in einer Spalte machen eine erfüllte Praxis nie unerfüllt. -/
theorem praxis_monoton (p q : Praxis) (h1 : p.gerichtMonate ≤ q.gerichtMonate) (h2 : p.anwaltMonate ≤ q.anwaltMonate)
    (h3 : p.uebrigeMonate ≤ q.uebrigeMonate) (h : praxisErfuellt p = true) : praxisErfuellt q = true := by
  rw [praxis_drei_bedingungen] at h ⊢
  omega

/-! ## Eintragung (§§ 1, 5 RAO) -/

/-- Ein Bewerber um die Eintragung in die Liste der Rechtsanwälte. -/
structure Bewerber where
  /-- Staatsbürgerschaft oder gleichgestellte Staatsangehörigkeit. -/
  staatsangehoerigkeitOk : Bool
  /-- Geschäftsfähig in allen Belangen und ohne gesetzliche Vertretung. -/
  geschaeftsfaehig : Bool
  /-- Studium nach § 3. -/
  studium : Studium
  /-- Praktische Verwendung nach § 2. -/
  praxis : Praxis
  /-- Rechtsanwaltsprüfung bestanden. -/
  pruefungBestanden : Bool
  /-- Besuchte Ausbildungsveranstaltungen in Halbtagen. -/
  ausbildungHalbtage : Nat
  /-- Nachweis der Haftpflichtversicherung nach § 21a. -/
  haftpflichtNachgewiesen : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 2 lit a bis g RAO: Ob der Bewerber ein Erfordernis erfüllt. -/
def erfuellt (b : Bewerber) : Erfordernis → Bool
  | .staatsangehoerigkeit => b.staatsangehoerigkeitOk
  | .geschaeftsfaehigkeit => b.geschaeftsfaehig
  | .studium => studiumErfuellt b.studium
  | .praktischeVerwendung => praxisErfuellt b.praxis
  | .rechtsanwaltspruefung => b.pruefungBestanden
  | .ausbildungsveranstaltungen => 42 ≤ b.ausbildungHalbtage
  | .haftpflichtversicherung => b.haftpflichtNachgewiesen

/-- Die nicht erfüllten Erfordernisse des § 1 Abs 2 RAO. -/
def fehlende (b : Bewerber) : List Erfordernis := alleErfordernisse.filter (fun e => !erfuellt b e)

/-- (ausgewiesen: entfaltet `fehlende`) Es fehlt nichts genau dann, wenn alle sieben Erfordernisse erfüllt sind. -/
theorem keine_fehlenden_iff (b : Bewerber) : fehlende b = [] ↔ ∀ e ∈ alleErfordernisse, erfuellt b e = true := by
  simp [fehlende, List.filter_eq_nil_iff]

/-- Entscheidung des Ausschusses über das Eintragungsansuchen (§ 5 Abs 1 bis 3 RAO). Die Ablehnung nennt alle Gründe; eine Abweisung wegen Vertrauensunwürdigkeit löst die Sperre des Abs 6 aus. -/
inductive Entscheidung where
  /-- „Sonst ist […] die Eintragung zu bewilligen“ (Abs 3). -/
  | bewilligen
  /-- Nicht zu bewilligen: wegen Vertrauensunwürdigkeit (Abs 2), wegen fehlender Erfordernisse (Abs 1) oder wegen eines entgegenstehenden Grundes nach strafgesetzlichen Vorschriften oder diesem Gesetz (Abs 3). -/
  | nichtBewilligen (vertrauensunwuerdig : Bool) (fehlende : List Erfordernis) (entgegenstehenderGrund : Bool)
  deriving DecidableEq, Repr

/-- § 5 Abs 1 bis 3 RAO: Der Ausschuss bewilligt die Eintragung, wenn alle Erfordernisse nachgewiesen sind, der Bewerber nicht vertrauensunwürdig ist und kein anderer Grund entgegensteht.
    Vertrauensunwürdigkeit und entgegenstehender Grund sind Parameter (unbestimmter Rechtsbegriff, OGH RS0071662). -/
def entscheide (b : Bewerber) (vertrauensunwuerdig entgegenstehenderGrund : Bool) : Entscheidung :=
  if vertrauensunwuerdig = false ∧ fehlende b = [] ∧ entgegenstehenderGrund = false then .bewilligen
  else .nichtBewilligen vertrauensunwuerdig (fehlende b) entgegenstehenderGrund

/-- (ausgewiesen: entfaltet `entscheide`) Bewilligt wird genau dann, wenn nichts fehlt, der Bewerber nicht vertrauensunwürdig ist und nichts entgegensteht. -/
theorem bewilligt_iff (b : Bewerber) (v g : Bool) :
    entscheide b v g = .bewilligen ↔ (v = false ∧ fehlende b = [] ∧ g = false) := by
  unfold entscheide
  split <;> simp_all

/-- § 5 Abs 6 RAO (**Lesart**, siehe Dateikopf): Frühester Tag, an dem nach einer Abweisung wegen Vertrauensunwürdigkeit ein neues Ansuchen gestellt werden kann: der Tag nach dem Tag, der der Rechtskraft drei Jahre später entspricht. -/
def fruehestesNeuansuchen (rechtskraft : Datum) : Datum := (rechtskraft.plusJahre 3).folgetag

/-- § 5 Abs 6 RAO (Lesart): Ob ein neues Ansuchen am Tag `heute` zulässig ist. Die Sperre besteht nur, wenn die Abweisung wegen Vertrauensunwürdigkeit erfolgt ist. -/
def neuansuchenZulaessig (abgewiesenWegenVertrauensunwuerdigkeit : Bool) (rechtskraft heute : Datum) : Bool :=
  !abgewiesenWegenVertrauensunwuerdigkeit || (fruehestesNeuansuchen rechtskraft).le heute

/-- Befund: Bei einer Abweisung aus anderem Grund gibt es keine Sperre. -/
theorem sperre_nur_bei_vertrauensunwuerdigkeit (rk heute : Datum) : neuansuchenZulaessig false rk heute = true := by
  simp [neuansuchenZulaessig]

/-! ## Erlöschen und Ruhen (§ 34 RAO) -/

/-- Die Erlöschensgründe des § 34 Abs 1 Satz 1 RAO. -/
inductive Erloeschensgrund where
  /-- Z 1: Verlust der österreichischen Staatsbürgerschaft. -/
  | verlustStaatsbuergerschaft
  /-- Z 2: Beginn einer gesetzlichen Vertretung im Sinn des § 1034 ABGB. -/
  | gesetzlicheVertretung
  /-- Z 3: Verzicht. -/
  | verzicht
  /-- Z 4: rechtskräftige Eröffnung eines Insolvenzverfahrens oder rechtskräftige Nichteröffnung mangels kostendeckenden Vermögens. -/
  | insolvenz
  /-- Z 5: rechtskräftiger Widerruf des akademischen Grades. -/
  | widerrufAkademischerGrad
  /-- Z 6: rechtskräftiges Disziplinarerkenntnis auf Streichung von der Liste. -/
  | streichungDisziplinar
  /-- Z 7: Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- Die Ruhensgründe des § 34 Abs 2 Satz 1 RAO. -/
inductive Ruhensgrund where
  /-- Z 1 lit a: Beschluss in den Fällen des § 20 lit a und b. -/
  | beschlussParagraph20
  /-- Z 1 lit b: Beschluss bei mangelnder Aufrechterhaltung der Haftpflichtversicherung (§ 21a Abs 2). -/
  | haftpflichtNichtAufrechterhalten
  /-- Z 1 lit c: Beschluss wegen eines Verfahrens zur Bestellung eines gerichtlichen Erwachsenenvertreters. -/
  | erwachsenenvertreterVerfahren
  /-- Z 1 lit d: Ruhendstellung auf Antrag anlässlich eines Kindes. -/
  | antragKind
  /-- Z 2: Beschluss auf Untersagung der Ausübung im Disziplinarverfahren. -/
  | untersagungDisziplinar
  deriving DecidableEq, Repr

/-- Zustand der Berechtigung zur Ausübung der Rechtsanwaltschaft. -/
inductive Berechtigung where
  /-- Es liegt weder ein Erlöschens- noch ein Ruhensgrund vor. -/
  | ausuebbar
  /-- Die Berechtigung ruht (Eintragung und Mitgliedschaft bleiben aufrecht). -/
  | ruht
  /-- Die Berechtigung ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 34 Abs 1 und 2 RAO: Zustand der Berechtigung bei den vorliegenden Gründen. Erlöschen geht vor Ruhen (Lesart). -/
def berechtigung (erloeschensgruende : List Erloeschensgrund) (ruhensgruende : List Ruhensgrund) : Berechtigung :=
  if erloeschensgruende ≠ [] then .erloschen else if ruhensgruende ≠ [] then .ruht else .ausuebbar

/-- (ausgewiesen: entfaltet `berechtigung`) Ohne Erlöschens- und Ruhensgrund ist die Berechtigung ausübbar. -/
theorem ohne_grund_ausuebbar : berechtigung [] [] = .ausuebbar := by decide

/-- Befund (Lesart): Ist ein Erlöschensgrund gegeben, ist die Berechtigung erloschen, auch wenn zugleich ein Ruhensgrund besteht. -/
theorem erloschen_geht_vor (e : Erloeschensgrund) (es : List Erloeschensgrund) (rs : List Ruhensgrund) :
    berechtigung (e :: es) rs = .erloschen := by
  simp [berechtigung]

/-- § 34 Abs 2 Z 1 lit d RAO (Lesart zum Tagesende, siehe Dateikopf): Das Ruhen aus Anlass eines Kindes darf höchstens bis zwei Jahre nach der Geburt (bzw. Annahme oder Übernahme) dauern. -/
def ruhenKindZulaessig (geburtOderUebernahme letzterTag : Datum) : Bool :=
  letzterTag.le (geburtOderUebernahme.plusJahre 2)

example :
    studiumErfuellt ⟨48, 240, 200, 150, true⟩ = true ∧ studiumErfuellt ⟨47, 240, 200, 150, true⟩ = false ∧
    studiumErfuellt ⟨48, 240, 200, 149, true⟩ = false ∧ studiumErfuellt ⟨48, 240, 200, 150, false⟩ = false := by
  decide

example :
    praxisErfuellt ⟨5, 36, 19⟩ = true ∧ praxisErfuellt ⟨5, 36, 18⟩ = false ∧ praxisErfuellt ⟨4, 50, 10⟩ = false ∧
    praxisErfuellt ⟨5, 35, 25⟩ = false := by
  decide

/-- Ein vollständiger Bewerber wird bewilligt; fehlt die Rechtsanwaltsprüfung und liegt Vertrauensunwürdigkeit vor, wird nicht bewilligt, und beide Gründe sind genannt. -/
example :
    entscheide ⟨true, true, ⟨48, 240, 200, 150, true⟩, ⟨5, 40, 15⟩, true, 42, true⟩ false false = .bewilligen ∧
    entscheide ⟨true, true, ⟨48, 240, 200, 150, true⟩, ⟨5, 40, 15⟩, false, 42, true⟩ true false =
      .nichtBewilligen true [.rechtsanwaltspruefung] false ∧
    entscheide ⟨true, true, ⟨48, 240, 200, 150, true⟩, ⟨5, 40, 15⟩, true, 41, true⟩ false false =
      .nichtBewilligen false [.ausbildungsveranstaltungen] false := by
  decide

/-- Abweisung am 10. März 2027 wegen Vertrauensunwürdigkeit: neues Ansuchen am 10. März 2030 noch nicht (Lesart), am 11. März 2030 ja; bei anderer Abweisung sofort. -/
example :
    neuansuchenZulaessig true ⟨2027, 3, 10⟩ ⟨2030, 3, 10⟩ = false ∧ neuansuchenZulaessig true ⟨2027, 3, 10⟩ ⟨2030, 3, 11⟩ = true ∧
    neuansuchenZulaessig false ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = true := by
  decide

example :
    berechtigung [] [.antragKind] = .ruht ∧ berechtigung [.verzicht] [] = .erloschen ∧
    ruhenKindZulaessig ⟨2027, 5, 1⟩ ⟨2029, 5, 1⟩ = true ∧ ruhenKindZulaessig ⟨2027, 5, 1⟩ ⟨2029, 5, 2⟩ = false := by
  decide

end AustrianLawLean.RAO.Eintragung
