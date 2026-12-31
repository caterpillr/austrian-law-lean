import AustrianLawLean.Grundlagen.Datum

/-!
# Kraftfahrlinien: Konzession, Antragsfrist, Anhörung, Dauer, Erteilung, Widerruf (§§ 2, 5, 7, 15, 18, 25 KflG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 2 (`NOR40170307`, ab 28. Mai 2015), § 5 (`NOR40259181`, ab 1. Jänner 2024), § 7 (`NOR40170308`,
ab 28. Mai 2015), § 15 (`NOR40170311`, ab 28. Mai 2015), § 18 (`NOR40147469`, ab 14. Februar 2013), § 25 (`NOR40147473`, ab 14. Februar 2013). Eine Abfrage mit Datum 1. Jänner 2027 und 1. Jänner 2030 liefert
dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Bezug zum GelverkG: siehe `GelverkG.Konzession` (Konzession für den Gelegenheitsverkehr); der Betrieb im Einzelnen: siehe `KflG.Betrieb`.

Zitate:
* **§ 2 Abs 5 und 6 KflG:** „Sofern es sich nicht um einen Konzessionsantrag für eine Verkehrsleistung gemäß § 1 Abs. 3 in Verbindung mit § 23 Abs. 3 oder für einen grenzüberschreitenden Kraftfahrlinienverkehr handelt, ist der
  Konzessionsantrag frühestens 12 Monate und spätestens 6 Monate vor dem Beginn des beantragten Gültigkeitszeitraumes zu stellen. Nach Ablauf der Antragsfrist sind wesentliche Änderungen des Konzessionsantrages unzulässig.“
  „Außerhalb der Antragsfrist eingebrachte Anträge sind zurückzuweisen. Die Aufsichtsbehörde kann jedoch unter Berücksichtigung der Fristen des § 5 Abs. 5 verspätete Anträge zulassen, sofern dies auf Umstände zurückzuführen
  ist, die der Konzessionswerber nicht abwenden konnte, und denen er auch nicht abzuhelfen vermochte.“
* **§ 5 Abs 1 Eingang und Abs 5 KflG:** „Vor der Entscheidung über die Erteilung einer Berechtigung (Konzession oder Genehmigung) sind bei sonstiger Nichtigkeit (§ 68 Abs. 4 Z 4 Allgemeines Verwaltungsverfahrensgesetz 1991 -
  AVG, BGBl. Nr. 51) zu hören:“ „Den in Abs. 1 genannten Stellen ist im Konzessionsverfahren eine Frist von mindestens 30 und höchstens 60 Tagen, im Genehmigungsverfahren eine nicht erstreckbare Frist von 30 Tagen zur
  Abgabe ihrer Äußerung einzuräumen.“
* **§ 7 Abs 1 Z 1 bis 3 KflG:** „Die Konzession ist zu erteilen, wenn: 1. der Konzessionswerber oder der nach § 10a vorgesehene Verkehrsleiter zuverlässig und fachlich geeignet ist und der Konzessionswerber überdies die
  entsprechende finanzielle Leistungsfähigkeit besitzt; 2. der Konzessionswerber als natürliche Person die österreichische Staatsbürgerschaft besitzt und das Unternehmen (§ 1 Abs. 2 Z 2) seinen Sitz im Inland hat.
  Staatsangehörige und Unternehmen anderer Mitgliedstaaten der Europäischen Union oder einer sonstigen Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum sind österreichischen Konzessionswerbern gleichgestellt;
  3. die Art der Linienführung eine zweckmäßige und wirtschaftliche Befriedigung des in Betracht kommenden Verkehrsbedürfnisses gewährleistet und“
* **§ 7 Abs 1 Z 4 KflG** (Eingang, lit a und lit d): „4. die Erteilung einer Konzession auch sonst öffentlichen Interessen nicht zuwiderläuft. Dieser Ausschließungsgrund liegt insbesondere dann vor, wenn a) die Kraftfahrlinie
  auf Straßen geführt werden soll, die sich aus Gründen der Verkehrssicherheit oder wegen ihres Bauzustandes für diesen Verkehr nicht eignen, oder“ „d) bereits ein Vergabeverfahren nach den anwendbaren Bestimmungen des
  Vergaberechts oder der Verordnung (EG) Nr. 1370/2007 zur Vergabe eines nicht-kommerziellen Kraftfahrlinienverkehrs (§ 23 Abs. 3) eingeleitet wurde, der sich ganz oder zum Teil auf die im Wesentlichen gleichen
  Verkehrsleistungen wie der beantragte Kraftfahrlinienverkehr bezieht, oder“
* **§ 7 Abs 3 KflG:** „Für den Fall der Erteilung einer Genehmigung nach § 1 Abs. 3 haben die Voraussetzungen des Abs. 1 Z 1 und 2 vorzuliegen, und darf der Ausschließungsgrund des Abs. 1 Z 4 lit. a nicht gegeben sein.“
* **§ 15 Abs 1 bis 3 KflG:** „Die Konzession zum Betrieb einer Kraftfahrlinie wird auf höchstens zehn Jahre erteilt. Die Konzession kann auf einen kürzeren Zeitraum erteilt werden, wenn a) ein zeitlich begrenztes oder nur
  vorübergehendes Verkehrsbedürfnis vorliegt, oder b) die Harmonisierung des Ablaufes der Dauer einer oder mehrerer Konzessionen für die Realisierung der konkreten Ziele der Bundes- und Landesverkehrsplanung zweckdienlich ist
  (§ 37 Abs. 3).“ „Die Konzession zum Betrieb einer Kraftfahrlinie, die Gegenstand eines öffentlichen Dienstleistungsauftrages im Sinne der Verordnung (EG) Nr. 1370/2007 ist, wird auf höchstens zehn Jahre, unter der
  Voraussetzung des Art. 4 Abs. 3 Satz 2 der Verordnung (EG) Nr. 1370/2007 jedoch auch auf höchstens fünfzehn Jahre erteilt.“ „Eine ohne nähere Bestimmung erteilte Konzession gilt für den Betrieb während des ganzen Jahres.“
* **§ 18 Abs 1 KflG:** „Im Konzessionsbescheid hat die Aufsichtsbehörde eine angemessene Frist für die Aufnahme des Betriebes festzusetzen; wird der Betrieb bis zum Ablauf dieser Frist nicht im vollen Umfang der Konzession
  aufgenommen und vermag der Konzessionsinhaber nicht nachzuweisen, daß ihn an dieser Verzögerung kein Verschulden trifft, so kann die Aufsichtsbehörde die Konzession widerrufen. Andernfalls ist die Frist angemessen zu erstrecken.“
* **§ 25 KflG (Satz 1):** „Außer bei Entzug der Zulassung zum Beruf des Personenkraftverkehrsunternehmers (§ 8 Abs. 3) kann die Aufsichtsbehörde die Berechtigung zum Betrieb einer Kraftfahrlinie auch dann widerrufen, wenn der
  Inhaber der Berechtigung den Bestimmungen des § 20 Abs. 1 wiederholt trotz mindestens zweimaliger schriftlicher Verwarnung zuwiderhandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KflG 1999 §7"` (80 Treffer, die ersten zehn gesehen), `… §15` (22 Treffer), `… §20`, `… §25`, `… §47`, `… §2` (je höchstens fünf Treffer), `… §18` (0 Treffer), jeweils `--gericht Vwgh`.
* **VwGH 2012/03/0076** (ECLI:AT:VWGH:2015:2012030076.X01, Stammrechtssatz wie 2008/03/0083 RS 1) zu § 15 Abs 1 (damals idF BGBl. I Nr. 12/2006 mit höchstens acht Jahren; die heutige Höchstdauer ist zehn Jahre, § 15 Abs 1 Satz 1 idF 2015): »Wird die Konzession daher nicht für die beantragte Höchstdauer erteilt, so hat die Behörde nicht nur die zu beachtenden Ziele der Landesplanung festzustellen, sondern auch darzulegen, wie die konkret
  festgelegte Konzessionsdauer zur Erreichung dieser Ziele beitragen kann.« Das Modell übernimmt die Begründungspflicht bei Verkürzung (`Kuerzung.begruendet`); die damalige Höchstdauer gilt nicht.
* **VwGH 2004/03/0217** (ECLI:AT:VWGH:2007:2004030217.X01) zu § 25: »§ 25 KflG legt die Schriftform hinsichtlich einer Verwarnung, die Basis für einen Widerruf der Berechtigung zum Betrieb einer Kraftfahrlinie sein soll, fest,
  verlangt aber nicht, dass die "schriftliche Verwarnung" durch Bescheid erfolgen müsse.«
* **VwGH Ro 2024/03/0012** (ECLI:AT:VWGH:2025:RO2024030012.J04) zu § 5 Abs 1 Z 8: »Gemäß § 5 Abs. 1 Z 8 KflG besteht (vor der Entscheidung über die Erteilung der Konzession bei sonstiger Nichtigkeit) ein Anhörungsrecht für
  die Verkehrsverbundorganisationsgesellschaften, in deren Verbundraum die beantragte Kraftfahrlinie ganz oder teilweise fällt«.

## Annahmen (Lesart)

* **Monate der Antragsfrist (§ 2 Abs 5):** Das Gesetz sagt nicht, wie die Monate gezählt werden. Das Modell zählt wie § 32 Abs 2 AVG (`Datum.plusMonate` mit Klemmregel am Monatsende) vorwärts vom Antragstag: Der Antrag ist
  rechtzeitig, wenn Antragstag plus sechs Monate nicht nach dem Beginn und Antragstag plus zwölf Monate nicht vor dem Beginn liegt; § 32 AVG gilt für diese Frist nicht unmittelbar: **Lesart**, nicht entschieden. Am Monatsende kann die Klemmregel die Grenzen verschieben (Beispiel: Antrag am 30. 8. 2027, Beginn 29. 2. 2028: „30. 8. plus sechs Monate“ wäre der 30. 2., die Klemmregel macht daraus den 29. 2. 2028; der Antrag gilt als rechtzeitig. Zählt man dagegen zurück vom Beginn,
  kann dieselbe Konstellation anders ausgehen): Lesart.
* **Letzter Tag der Konzession (§ 15):** Eine Konzession für `n` Jahre ab dem Beginn gilt bis zum Tag vor dem `n`-ten Jahrestag des Beginns: **Lesart**.
* **Verkürzung (§ 15 Abs 1 Satz 2):** Eine Verkürzung gegenüber der beantragten Dauer ist nur zulässig, wenn ein Grund nach lit a oder b vorliegt und (nach dem Rechtssatz) begründet ist. Ob eine Verkürzung auch bei Anträgen auf
  weniger als die Höchstdauer an diese Gründe gebunden ist, sagt das Gesetz nicht; das Modell prüft nur, wenn die erteilte Dauer unter der beantragten liegt.
* **Fünfzehn Jahre (§ 15 Abs 2):** Die Voraussetzung des Art 4 Abs 3 Satz 2 der Verordnung (EG) Nr. 1370/2007 ist ein Parameter.
* **Ausschließungsgründe (§ 7 Abs 1 Z 4):** Die Gründe lit a bis e sind Beispiele („insbesondere“); das Modell kennt nur diese fünf. Ob ein anderer öffentlicher Grund gegen die Erteilung spricht, übergibt der Aufrufer als
  `sonstigerGrund`. Lit b (Gefährdung eines Verkehrsunternehmens) ist eine Wertung der Behörde: Parameter. Die Ausnahme in lit b für touristische Verkehre ist als Parameter nachgebildet.
* **„Wiederholt“ (§ 25):** Wiederholt heißt hier: mindestens eine weitere Zuwiderhandlung nach der zweiten schriftlichen Verwarnung: **Lesart**, nicht entschieden. Der Widerruf ist Ermessen („kann“).

## Befunde

* **Antragsfenster (`antragsfrist_beispiele`):** Der Antrag auf eine Konzession ab 1. Jänner 2028 ist zwischen 1. Jänner 2027 und 1. Juli 2027 zu stellen; ein Antrag am 2. Juli 2027 ist zu spät und zurückzuweisen, außer die
  Verspätung ist unverschuldet.
* **Höchstdauer (`dauer_beispiele`):** Zehn Jahre, bei einem öffentlichen Dienstleistungsauftrag mit der Voraussetzung des Art 4 Abs 3 Satz 2 der Verordnung (EG) Nr. 1370/2007 fünfzehn; kürzer nur mit Grund und Begründung.
* **Kein Bescheid für die Verwarnung (`bescheid_nicht_noetig`):** Für den Widerruf nach § 25 zählt jede schriftliche Verwarnung; sie muss nicht als Bescheid ergehen.
* **Nichtigkeit (`ohne_anhoerung_nichtig`):** Fehlt die Anhörung einer Stelle nach § 5 Abs 1, einschließlich der Verkehrsverbundorganisationsgesellschaft, ist die Erteilung nichtig.

## Nicht modelliert

* Der Inhalt des Konzessionsantrags (§ 2 Abs 2: Strecke, Fahrplanentwurf, Beförderungspreise und so weiter), die Zuständigkeit der Aufsichtsbehörde (§ 3), die Erteilung der Genehmigung nach § 1 Abs 3 im Einzelnen, Konzessionsbescheid
  und Zustellung (§ 19). Erlöschen und Übergang der Konzession stehen in `AustrianLawLean.KflG.Erloeschen`, Berufszugang und Verkehrsleiter in `AustrianLawLean.KflG.Berufszugang` (fachliche Eignung und finanzielle Leistungsfähigkeit dort nur als Eingabe).
* Die Verkehrsbereiche (§ 14), die Ziele der Verkehrsplanung (§ 37 Abs 3), die Genehmigungsverfahren und das Verhältnis zur ÖPNRV-G 1999 und Verordnung (EG) Nr. 1370/2007.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 7, 15, 18, 25 KflG (Antragsfrist, Anhörung, Erteilung, Dauer, Betriebsaufnahme, Widerruf) | `antragsfrist_beispiele`, `ohne_anhoerung_nichtig`, `erteilung_beispiele`, `dauer_beispiele`, `bescheid_nicht_noetig`

namespace AustrianLawLean.KflG.Konzession

open AustrianLawLean.Grundlagen

/-- Das Verfahren zur Erteilung einer Berechtigung (§ 5 Abs 1, § 7). -/
inductive Verfahrensart where
  /-- Konzession (§ 1 Abs 2). -/
  | konzession
  /-- Genehmigung (§ 1 Abs 3). -/
  | genehmigung
  deriving DecidableEq, Repr

/-! ## Antragsfrist (§ 2 Abs 5 und 6) -/

/-- Ergebnis der Prüfung des Zeitpunkts eines Konzessionsantrags. -/
inductive Antragsfrist where
  /-- Für diesen Antrag gilt keine Frist (Verkehrsleistung nach § 1 Abs 3 mit § 23 Abs 3 oder grenzüberschreitender Verkehr). -/
  | keineFrist
  /-- Der Antrag liegt im Fenster. -/
  | rechtzeitig
  /-- Der Antrag kommt früher als 12 Monate vor dem Beginn und ist zurückzuweisen (Abs 6 Satz 1). -/
  | zuFruehZurueckzuweisen
  /-- Der Antrag kommt später als 6 Monate vor dem Beginn und ist zurückzuweisen. -/
  | zuSpaetZurueckzuweisen
  /-- Der Antrag kommt später als 6 Monate vor dem Beginn, die Aufsichtsbehörde kann ihn aber zulassen, weil die Verspätung auf unabwendbare Umstände zurückgeht (Abs 6 Satz 2). -/
  | zuSpaetZulassbar
  deriving DecidableEq, Repr

/-- § 2 Abs 5 und 6 KflG: Der Antrag wird am Tag `antrag` für einen Gültigkeitszeitraum ab `beginn` gestellt (Lesart zur Monatszählung siehe Dateikopf). `fristGilt` ist falsch bei der Ausnahme des Abs 5;
`unabwendbareVerspaetung`: Umstände, die der Konzessionswerber nicht abwenden konnte. -/
def pruefeAntragsfrist (fristGilt : Bool) (antrag beginn : Datum) (unabwendbareVerspaetung : Bool) : Antragsfrist :=
  if !fristGilt then .keineFrist
  else if Datum.lt beginn (antrag.plusMonate 6) then (if unabwendbareVerspaetung then .zuSpaetZulassbar else .zuSpaetZurueckzuweisen)
  else if Datum.lt (antrag.plusMonate 12) beginn then .zuFruehZurueckzuweisen
  else .rechtzeitig

/-- Befund: Beispiele zum Fenster für eine Konzession ab 1. Jänner 2028: Antrag am 1. Jänner 2027 (12 Monate vorher) und am 1. Juli 2027 (6 Monate vorher) ist rechtzeitig, am 31. Dezember 2026 zu früh, am 2. Juli 2027 zu spät;
ein verspäteter Antrag mit unabwendbaren Umständen ist zulassbar; bei grenzüberschreitendem Verkehr gilt keine Frist. -/
theorem antragsfrist_beispiele :
    pruefeAntragsfrist true ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ false = .rechtzeitig ∧
    pruefeAntragsfrist true ⟨2027, 7, 1⟩ ⟨2028, 1, 1⟩ false = .rechtzeitig ∧
    pruefeAntragsfrist true ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ false = .zuFruehZurueckzuweisen ∧
    pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ false = .zuSpaetZurueckzuweisen ∧
    pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ true = .zuSpaetZulassbar ∧
    pruefeAntragsfrist false ⟨2027, 12, 1⟩ ⟨2028, 1, 1⟩ false = .keineFrist := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `pruefeAntragsfrist`.) Befund: Ohne die Ausnahme des Abs 5 gibt es nie den Ausgang „keine Frist“. -/
theorem fristpflichtig_nie_keineFrist (a b : Datum) (u : Bool) : pruefeAntragsfrist true a b u ≠ .keineFrist := by
  unfold pruefeAntragsfrist
  by_cases h1 : Datum.lt b (a.plusMonate 6) = true <;> by_cases h2 : Datum.lt (a.plusMonate 12) b = true <;> by_cases h3 : u = true <;> simp [h1, h2, h3]

/-! ## Anhörung (§ 5) -/

/-- Die Stellen, die vor der Entscheidung zu hören sind (§ 5 Abs 1 Z 1 bis 8). -/
inductive Stelle where
  /-- Z 1: Eisenbahn- und Kraftfahrlinienunternehmen im Verkehrsbereich. -/
  | verkehrsunternehmen
  /-- Z 2 und 3: Landeshauptleute. -/
  | landeshauptmann
  /-- Z 4 und 5: Gemeinden (Endpunkte, Linienführung). -/
  | gemeinde
  /-- Z 6: Wirtschaftskammern. -/
  | wirtschaftskammer
  /-- Z 7: Kammern für Arbeiter und Angestellte. -/
  | arbeiterkammer
  /-- Z 8: Verkehrsverbundorganisationsgesellschaften, in deren Verbundraum die Linie fällt. -/
  | verkehrsverbund
  deriving DecidableEq, Repr

/-- Die Folge der Anhörung für die Erteilung. -/
inductive Anhoerungsfolge where
  /-- Alle erforderlichen Stellen sind gehört: Die Entscheidung kann ergehen. -/
  | entscheidungMoeglich
  /-- Eine erforderliche Stelle fehlt: Die Erteilung wäre nichtig (§ 68 Abs 4 Z 4 AVG). -/
  | nichtig
  deriving DecidableEq, Repr

/-- § 5 Abs 1 KflG: Alle erforderlichen Stellen müssen gehört sein, sonst Nichtigkeit. Welche erforderlich sind (Abs 2 und 3), übergibt der Aufrufer. -/
def anhoerungsfolge (erforderlich gehoert : List Stelle) : Anhoerungsfolge :=
  if erforderlich.all (fun s => decide (s ∈ gehoert)) then .entscheidungMoeglich else .nichtig

/-- Befund: Fehlt die Anhörung des Verkehrsverbundes, in dessen Verbundraum die Linie fällt, ist die Erteilung nichtig; Beispiele. -/
theorem ohne_anhoerung_nichtig :
    anhoerungsfolge [.verkehrsunternehmen, .verkehrsverbund] [.verkehrsunternehmen] = .nichtig ∧
    anhoerungsfolge [.verkehrsunternehmen, .verkehrsverbund] [.verkehrsverbund, .verkehrsunternehmen, .gemeinde] = .entscheidungMoeglich ∧
    anhoerungsfolge [] [] = .entscheidungMoeglich := by
  decide

/-- § 5 Abs 5 KflG: Die Äußerungsfrist (in Tagen) der angehörten Stellen: im Konzessionsverfahren mindestens 30 und höchstens 60 Tage; im Genehmigungsverfahren genau 30 Tage, nicht erstreckbar. -/
def aeusserungsfristZulaessig (v : Verfahrensart) (tage : Nat) : Bool :=
  match v with
  | .konzession => decide (30 ≤ tage) && decide (tage ≤ 60)
  | .genehmigung => decide (tage = 30)

/-- Beispiele: 30 und 60 Tage sind im Konzessionsverfahren zulässig, 29 und 61 nicht; im Genehmigungsverfahren nur 30. -/
theorem aeusserungsfrist_beispiele :
    aeusserungsfristZulaessig .konzession 30 = true ∧ aeusserungsfristZulaessig .konzession 60 = true ∧
    aeusserungsfristZulaessig .konzession 29 = false ∧ aeusserungsfristZulaessig .konzession 61 = false ∧
    aeusserungsfristZulaessig .genehmigung 30 = true ∧ aeusserungsfristZulaessig .genehmigung 45 = false := by
  decide

/-! ## Erteilung (§ 7) -/

/-- Die Merkmale eines Konzessionsantrags für § 7 Abs 1. -/
structure Antrag where
  /-- Z 1: Der Konzessionswerber oder der Verkehrsleiter ist zuverlässig und fachlich geeignet. -/
  zuverlaessigUndGeeignet : Bool
  /-- Z 1: Der Konzessionswerber hat die finanzielle Leistungsfähigkeit. -/
  finanziellLeistungsfaehig : Bool
  /-- Z 2: Österreichische Staatsbürgerschaft (bei natürlichen Personen) oder Staatsangehörigkeit eines EU- oder EWR-Staates; bei Unternehmen: Sitz im Inland. -/
  staatsangehoerigkeitUndSitz : Bool
  /-- Z 3: Die Linienführung gewährleistet eine zweckmäßige und wirtschaftliche Befriedigung des Verkehrsbedürfnisses. -/
  linienfuehrungZweckmaessig : Bool
  /-- Z 4 lit a: Die Linie soll auf ungeeigneten Straßen geführt werden. -/
  ungeeigneteStrassen : Bool
  /-- Z 4 lit b: Der Verkehr ist geeignet, die Verkehrsaufgaben bestehender Unternehmen ernsthaft zu gefährden (Wertung der Behörde). -/
  gefaehrdungBestehenderUnternehmen : Bool
  /-- Z 4 lit b zweiter Halbsatz: touristischer Verkehr, dessen Gefährdung nur aus den Angaben des Konkurrenten wegen geminderter Rentabilität folgt. -/
  touristischNurRentabilitaet : Bool
  /-- Z 4 lit c: Der Verkehr würde nicht-kommerzielle Verkehrsdienste ernsthaft beeinträchtigen. -/
  beeintraechtigungNichtKommerzieller : Bool
  /-- Z 4 lit d: Ein Vergabeverfahren für im Wesentlichen gleiche nicht-kommerzielle Verkehrsleistungen ist eingeleitet. -/
  vergabeverfahrenEingeleitet : Bool
  /-- Z 4 lit e: Der Antrag griffe einer dem Bedürfnis mehr entsprechenden Ausgestaltung durch bestehende Unternehmen vor. -/
  vorgriff : Bool
  /-- Z 4 lit e: Ein bestehendes Unternehmen nimmt die Verbesserung innerhalb der festgesetzten Frist vor. -/
  verbesserungDurchBestehendes : Bool
  /-- Z 4 lit e: Die von der Aufsichtsbehörde festgesetzte Frist in Monaten (höchstens sechs). -/
  verbesserungsfristMonate : Nat
  /-- Z 4: sonstiger öffentlicher Grund, der der Erteilung zuwiderläuft. -/
  sonstigerGrund : Bool
  deriving DecidableEq, Repr

/-- Ein Versagungsgrund nach § 7 Abs 1 KflG. -/
inductive Versagungsgrund where
  /-- Z 1: Zuverlässigkeit, fachliche Eignung oder finanzielle Leistungsfähigkeit fehlt. -/
  | eignung
  /-- Z 2: Staatsbürgerschaft oder Sitz fehlt. -/
  | staatsangehoerigkeit
  /-- Z 3: Die Linienführung entspricht nicht dem Verkehrsbedürfnis. -/
  | linienfuehrung
  /-- Z 4 lit a. -/
  | ungeeigneteStrassen
  /-- Z 4 lit b. -/
  | gefaehrdungBestehender
  /-- Z 4 lit c. -/
  | nichtKommerzielleVerkehre
  /-- Z 4 lit d. -/
  | vergabeverfahren
  /-- Z 4 lit e. -/
  | vorgriffAufVerbesserung
  /-- Z 4: sonstiger öffentlicher Grund. -/
  | sonstigesOeffentlichesInteresse
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 3 KflG: Die Versagungsgründe eines Antrags. Bei der Genehmigung (Abs 3) gelten nur Z 1, 2 und Z 4 lit a. -/
def versagungsgruende (v : Verfahrensart) (a : Antrag) : List Versagungsgrund :=
  (if a.zuverlaessigUndGeeignet && a.finanziellLeistungsfaehig then [] else [Versagungsgrund.eignung]) ++
  (if a.staatsangehoerigkeitUndSitz then [] else [Versagungsgrund.staatsangehoerigkeit]) ++
  (if a.ungeeigneteStrassen then [Versagungsgrund.ungeeigneteStrassen] else []) ++
  (match v with
   | .genehmigung => []
   | .konzession =>
     (if a.linienfuehrungZweckmaessig then [] else [Versagungsgrund.linienfuehrung]) ++
     (if a.gefaehrdungBestehenderUnternehmen && !a.touristischNurRentabilitaet then [Versagungsgrund.gefaehrdungBestehender] else []) ++
     (if a.beeintraechtigungNichtKommerzieller then [Versagungsgrund.nichtKommerzielleVerkehre] else []) ++
     (if a.vergabeverfahrenEingeleitet then [Versagungsgrund.vergabeverfahren] else []) ++
     (if a.vorgriff && a.verbesserungDurchBestehendes && a.verbesserungsfristMonate ≤ 6 then [Versagungsgrund.vorgriffAufVerbesserung] else []) ++
     (if a.sonstigerGrund then [Versagungsgrund.sonstigesOeffentlichesInteresse] else []))

/-- Das Ergebnis der Prüfung nach § 7: Die Berechtigung ist zu erteilen oder aus den genannten Gründen zu versagen. -/
inductive Erteilung where
  /-- „Die Konzession ist zu erteilen“: gebundene Entscheidung, wenn kein Versagungsgrund vorliegt. -/
  | zuErteilen
  /-- Mindestens ein Versagungsgrund liegt vor. -/
  | zuVersagen (gruende : List Versagungsgrund)
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 3 KflG. -/
def erteilung (v : Verfahrensart) (a : Antrag) : Erteilung :=
  match versagungsgruende v a with
  | [] => .zuErteilen
  | g => .zuVersagen g

/-- Ein Antrag, bei dem alle Voraussetzungen erfüllt sind. -/
def Antrag.vollstaendig : Antrag where
  zuverlaessigUndGeeignet := true
  finanziellLeistungsfaehig := true
  staatsangehoerigkeitUndSitz := true
  linienfuehrungZweckmaessig := true
  ungeeigneteStrassen := false
  gefaehrdungBestehenderUnternehmen := false
  touristischNurRentabilitaet := false
  beeintraechtigungNichtKommerzieller := false
  vergabeverfahrenEingeleitet := false
  vorgriff := false
  verbesserungDurchBestehendes := false
  verbesserungsfristMonate := 6
  sonstigerGrund := false

/-- (Definitionssatz, ausgewiesen: entfaltet die Erteilungsprüfung.) Befund: Ein vollständiger Antrag ist zu erteilen, in beiden Verfahrensarten. -/
theorem vollstaendiger_antrag_zu_erteilen :
    erteilung .konzession Antrag.vollstaendig = .zuErteilen ∧ erteilung .genehmigung Antrag.vollstaendig = .zuErteilen := by
  decide

/-- Beispiele: Eine Bedrohung bestehender Unternehmen verhindert die Konzession, nicht aber die Genehmigung (Abs 3); der touristische Verkehr mit rein wirtschaftlicher Gefährdung wird erteilt; ein Vorgriff nur, wenn das bestehende
Unternehmen die Verbesserung binnen höchstens sechs Monaten vornimmt; ungeeignete Straßen verhindern beides. -/
theorem erteilung_beispiele :
    erteilung .konzession { Antrag.vollstaendig with gefaehrdungBestehenderUnternehmen := true } = .zuVersagen [.gefaehrdungBestehender] ∧
    erteilung .genehmigung { Antrag.vollstaendig with gefaehrdungBestehenderUnternehmen := true } = .zuErteilen ∧
    erteilung .konzession { Antrag.vollstaendig with gefaehrdungBestehenderUnternehmen := true, touristischNurRentabilitaet := true } = .zuErteilen ∧
    erteilung .konzession { Antrag.vollstaendig with vorgriff := true, verbesserungDurchBestehendes := true, verbesserungsfristMonate := 6 } = .zuVersagen [.vorgriffAufVerbesserung] ∧
    erteilung .konzession { Antrag.vollstaendig with vorgriff := true, verbesserungDurchBestehendes := true, verbesserungsfristMonate := 7 } = .zuErteilen ∧
    erteilung .konzession { Antrag.vollstaendig with vorgriff := true, verbesserungDurchBestehendes := false } = .zuErteilen ∧
    erteilung .genehmigung { Antrag.vollstaendig with ungeeigneteStrassen := true } = .zuVersagen [.ungeeigneteStrassen] ∧
    erteilung .konzession { Antrag.vollstaendig with zuverlaessigUndGeeignet := false, staatsangehoerigkeitUndSitz := false } = .zuVersagen [.eignung, .staatsangehoerigkeit] := by
  decide

/-! ## Dauer der Konzession (§ 15) -/

/-- Der Grund für eine Verkürzung der Konzession (§ 15 Abs 1 Satz 2). -/
inductive Kuerzungsgrund where
  /-- lit a: zeitlich begrenztes oder nur vorübergehendes Verkehrsbedürfnis. -/
  | voruebergehendesBeduerfnis
  /-- lit b: Harmonisierung des Ablaufs mehrerer Konzessionen für Ziele der Verkehrsplanung. -/
  | harmonisierung
  deriving DecidableEq, Repr

/-- Eine Verkürzung gegenüber dem Antrag: der Grund und ob die Behörde ihn nach VwGH 2012/03/0076 festgestellt und begründet hat. -/
structure Kuerzung where
  /-- Der Grund nach lit a oder b. -/
  grund : Kuerzungsgrund
  /-- Die Behörde hat die Ziele festgestellt und dargelegt, wie die festgelegte Dauer zu ihrer Erreichung beiträgt. -/
  begruendet : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2 KflG: Höchstdauer in Jahren: 10; bei einem öffentlichen Dienstleistungsauftrag unter der Voraussetzung des Art 4 Abs 3 Satz 2 der Verordnung (EG) Nr. 1370/2007: 15. -/
def hoechstdauerJahre (oeffentlicherDienstleistungsauftrag voraussetzungArt4Abs3 : Bool) : Nat :=
  if oeffentlicherDienstleistungsauftrag && voraussetzungArt4Abs3 then 15 else 10

/-- Ergebnis der Prüfung der Konzessionsdauer. -/
inductive Dauerpruefung where
  /-- Die Dauer ist zulässig. -/
  | zulaessig
  /-- Die Dauer überschreitet die Höchstdauer. -/
  | ueberHoechstdauer
  /-- Die Dauer ist kürzer als beantragt, aber ohne Grund nach lit a oder b. -/
  | gekuerztOhneGrund
  /-- Die Dauer ist kürzer als beantragt und der Grund ist nicht begründet (VwGH 2012/03/0076). -/
  | gekuerztOhneBegruendung
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2 KflG: Prüft die erteilte Dauer (Jahre) gegen die beantragte und die Höchstdauer. -/
def pruefeDauer (hoechst beantragt erteilt : Nat) (kuerzung : Option Kuerzung) : Dauerpruefung :=
  if hoechst < erteilt then .ueberHoechstdauer
  else if erteilt < min beantragt hoechst then
    (match kuerzung with
     | none => .gekuerztOhneGrund
     | some k => if k.begruendet then .zulaessig else .gekuerztOhneBegruendung)
  else .zulaessig

/-- § 15 Abs 1, Lesart: Letzter Tag einer Konzession für `jahre` Jahre ab `beginn` (der Tag vor dem Jahrestag des Beginns). -/
def letzterTag (beginn : Datum) (jahre : Nat) : Datum := (beginn.plusJahre jahre).vortag

/-- § 15 Abs 3 KflG: Eine ohne nähere Bestimmung erteilte Konzession gilt für den Betrieb während des ganzen Jahres; sonst gilt, was bestimmt ist (Monate je Jahr, höchstens 12). -/
def betriebsmonate (bestimmt : Option Nat) : Nat :=
  match bestimmt with
  | none => 12
  | some m => min m 12

/-- Befund: Beispiele zur Dauer. Ohne Verkürzung bis 10 Jahre zulässig, 11 nicht; bei Dienstleistungsauftrag und Art 4 Abs 3 Satz 2 15 Jahre; Verkürzung von 10 auf 5 Jahre ohne Grund unzulässig, mit Grund und
Begründung zulässig; Konzession ab 1. 3. 2028 für 10 Jahre gilt bis 28. 2. 2038. -/
theorem dauer_beispiele :
    pruefeDauer (hoechstdauerJahre false false) 10 10 none = .zulaessig ∧
    pruefeDauer (hoechstdauerJahre false false) 10 11 none = .ueberHoechstdauer ∧
    pruefeDauer (hoechstdauerJahre true true) 15 15 none = .zulaessig ∧
    pruefeDauer (hoechstdauerJahre true false) 15 15 none = .ueberHoechstdauer ∧
    pruefeDauer 10 10 5 none = .gekuerztOhneGrund ∧
    pruefeDauer 10 10 5 (some ⟨.harmonisierung, true⟩) = .zulaessig ∧
    pruefeDauer 10 10 5 (some ⟨.voruebergehendesBeduerfnis, false⟩) = .gekuerztOhneBegruendung ∧
    pruefeDauer 10 12 10 none = .zulaessig ∧
    letzterTag ⟨2028, 3, 1⟩ 10 = ⟨2038, 2, 28⟩ ∧ betriebsmonate none = 12 ∧ betriebsmonate (some 7) = 7 := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `pruefeDauer`.) Befund: Mit einer Dauer über der Höchstdauer ist die Erteilung nie zulässig. -/
theorem ueber_hoechstdauer_nie_zulaessig (h b e : Nat) (k : Option Kuerzung) (hh : h < e) : pruefeDauer h b e k = .ueberHoechstdauer := by
  simp [pruefeDauer, hh]

/-! ## Betriebsaufnahme und Widerruf (§ 18, § 25) -/

/-- Die Lage nach Ablauf der Betriebsaufnahmefrist des § 18 Abs 1. -/
inductive Betriebsaufnahme where
  /-- Der Betrieb ist im vollen Umfang der Konzession aufgenommen. -/
  | aufgenommen
  /-- Nicht aufgenommen und das fehlende Verschulden nicht nachgewiesen: Die Aufsichtsbehörde kann die Konzession widerrufen (Ermessen, § 18 Abs 1; auch § 25 Satz 2). -/
  | widerrufbar
  /-- Nicht aufgenommen, aber ohne Verschulden nachgewiesen: Die Frist ist angemessen zu erstrecken. -/
  | fristErstrecken
  deriving DecidableEq, Repr

/-- § 18 Abs 1 KflG. -/
def pruefeBetriebsaufnahme (imVollenUmfangAufgenommen keinVerschuldenNachgewiesen : Bool) : Betriebsaufnahme :=
  if imVollenUmfangAufgenommen then .aufgenommen
  else if keinVerschuldenNachgewiesen then .fristErstrecken else .widerrufbar

/-- Eine Verwarnung nach § 25. -/
structure Verwarnung where
  /-- Die Verwarnung ist schriftlich ergangen. -/
  schriftlich : Bool
  /-- Sie ist als Bescheid ergangen (nicht erforderlich, VwGH 2004/03/0217). -/
  alsBescheid : Bool
  deriving DecidableEq, Repr

/-- § 25 Satz 1 KflG: Zählt die Verwarnung? Nur die Schriftform zählt, nicht die Bescheidform (VwGH 2004/03/0217 RS 1). -/
def Verwarnung.zaehlt (v : Verwarnung) : Bool := v.schriftlich

/-- § 25 Satz 1 KflG: Der Widerruf ist möglich (Ermessen), wenn der Inhaber den Pflichten des § 20 Abs 1 wiederholt trotz mindestens zweimaliger schriftlicher Verwarnung zuwiderhandelt (Lesart: mindestens eine
Zuwiderhandlung nach der zweiten Verwarnung). -/
def widerrufMoeglich (verwarnungen : List Verwarnung) (zuwiderhandlungenNachZweiterVerwarnung : Nat) : Bool :=
  decide (2 ≤ (verwarnungen.filter Verwarnung.zaehlt).length) && decide (1 ≤ zuwiderhandlungenNachZweiterVerwarnung)

/-- (Definitionssatz, ausgewiesen: entfaltet `verwarnungZaehlt`.) Befund: Die Verwarnung muss nicht als Bescheid ergehen: Zwei schriftliche Verwarnungen ohne Bescheid genügen; eine mündliche zählt nicht. -/
theorem bescheid_nicht_noetig :
    widerrufMoeglich [⟨true, false⟩, ⟨true, false⟩] 1 = true ∧
    widerrufMoeglich [⟨true, false⟩, ⟨false, false⟩] 1 = false ∧
    widerrufMoeglich [⟨true, true⟩, ⟨true, false⟩] 0 = false ∧
    widerrufMoeglich [⟨true, true⟩] 3 = false := by
  decide

/-- Beispiele zu § 18: Frist abgelaufen, Betrieb nicht aufgenommen: ohne Nachweis widerrufbar, mit Nachweis des fehlenden Verschuldens ist die Frist zu erstrecken. -/
theorem betriebsaufnahme_beispiele :
    pruefeBetriebsaufnahme true false = .aufgenommen ∧ pruefeBetriebsaufnahme false false = .widerrufbar ∧
    pruefeBetriebsaufnahme false true = .fristErstrecken := by
  decide

end AustrianLawLean.KflG.Konzession
