import AustrianLawLean.Grundlagen.Wertung

/-!
# Unzuständigkeitsausspruch, Überweisung und Bindung (§§ 44 bis 46 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 44 (`NOR40119947`), § 45 (`NOR12020823`), § 46 (`NOR12020824`).

§ 44 gilt seit 1. August 2010, §§ 45 und 46 seit 1. Mai 1983. Zu § 44 vor dem 1. August 2010 (`NOR12039779`) unterscheidet sich nur das Wort ‚Konkurs‘.

Zitate:
* **§ 44 JN:**
  * § 44 Abs 1: „Ist für eine zur nichtstreitigen Gerichtsbarkeit gehörige Rechtssache, ferner im Exekutionsverfahren, im Verfahren bei Erlassung einstweiliger Verfügungen sowie im Insolvenzverfahren ein anderes als das angerufene Gericht sachlich oder örtlich zuständig, so hat letzteres seine Unzuständigkeit in jeder Lage des Verfahrens von Amts wegen oder auf Antrag durch Beschluß auszusprechen und, sofern ihm die Bestimmung des zuständigen Gerichts nach den Verhältnissen des einzelnen Falles möglich ist, die Rechtssache an das örtlich oder sachlich zuständige Gericht zu überweisen.“
  * § 44 Abs 2: „Von diesem ohne vorhergehende mündliche Verhandlung zu fassenden Überweisungsbeschluß sind die Parteien durch das Gericht zu verständigen, an das die Sache überwiesen worden ist.“
  * § 44 Abs 3: „Das Gericht, welches seine Unzuständigkeit ausgesprochen hat, ohne einen Überweisungsbeschluß zu fassen, kann bis zum Eintritt der Rechtskraft jenes Ausspruches alle zur Wahrung öffentlicher Interessen oder zur Sicherung der Parteien oder des Zweckes des Verfahrens nöthigen Verfügungen treffen.“
* **§ 45 JN:**
  * § 45: „Nach Eintritt der Streitanhängigkeit getroffenen Entscheidungen, mit denen ein Gericht seine sachliche Zuständigkeit bejaht, sind nicht anfechtbar, solche, mit denen es seine sachliche Unzuständigkeit ausspricht, nur dann, wenn das Gericht, das nach dieser Entscheidung sachlich zuständig wäre, seinen Sitz nicht in derselben Gemeinde hat.“
* **§ 46 JN:**
  * § 46 Abs 1: „Ist die Unzuständigkeit eines Gerichtes auf Grund der Bestimmungen über die sachliche Zuständigkeit der Gerichte rechtskräftig ausgesprochen, so ist diese Entscheidung für jedes Gericht bindend, bei welchem die Rechtssache in der Folge anhängig wird.“
  * § 46 Abs 2: „Auf Grund der Entscheidung eines Bezirksgerichtes, welches sich mit Rücksicht auf den Wert des Streitgegenstandes für unzuständig erklärte, kann die Rechtssache schon vor Eintritt der Rechtskraft dieser Entscheidung bei einem Gerichtshofe erster Instanz mit der Wirkung angebracht werden, dass die über die Zuständigkeit erflossene Entscheidung des Bezirksgerichtes für den Gerichtshof erster Instanz insolange maßgebend bleibt, als sie nicht in höherer Instanz rechtskräftig abgeändert wird.“
  * § 46 Abs 3: „Der nämliche Grundsatz hat zur Anwendung zu kommen, wenn die Rechtssache von einem Handelsgerichte oder von einem zur Ausübung der Handelsgerichtsbarkeit berufenen Senat als nicht dorthin gehörig an ein Gericht oder einen Senat verwiesen wurde, welche die allgemeine Gerichtsbarkeit auszuüben haben, oder wenn letztere sich mit Rücksicht auf § 51 für unzuständig erklärten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. § 45: Die Bejahung der sachlichen Zuständigkeit nach Streitanhängigkeit ist nie anfechtbar. Die Verneinung ist nur dann anfechtbar, wenn
   das zuständige Gericht seinen Sitz nicht in derselben Gemeinde hat; im Text steht das als Ausnahme von ‚nicht anfechtbar‘.
2. § 46 Abs 3: ‚Der nämliche Grundsatz‘ wird als der Grundsatz des Abs 2 gelesen (Anbringen vor Rechtskraft, Bindung bis zur Änderung).

## Rechtsprechung

Abfragen ‚JN §44‘ (67), ‚JN §45‘ (59), ‚JN §46‘ (16 Treffer), Justiz mit Text, 23. Dezember 2026; die ersten dreißig gelesen. VwGH
und VfGH: nicht abgefragt.
* § 44, OGH **RS0005029**: eine einstweilige Verfügung ist »vom unzuständigen Gericht nicht zurückzuweisen, vielmehr nach § 44 Abs 1 JN
  an das zuständige Gericht zu überweisen«. **RS0123195**: nicht, »wenn das angerufene Gericht zum Zeitpunkt der Antragstellung
  zuständig war.« **RS0110128**: angerufenes Gericht ist auch das Rechtsmittelgericht.
* § 45, OGH **RS0046314**: »Der Rechtsmittelausschluss des § 45 JN gilt nun auch für das Verhältnis ordentliches Gericht -
  Arbeitsgericht.« **RS0046318**: die Bejahung könne »nie angefochten werden«. **RS0132538**: Ausnahme nur, wenn das Gericht »außerhalb
  der angewandten Norm« handelt. **RS0046413**: § 45 gilt nicht für die örtliche Zuständigkeit nach § 77 Abs 2.
* § 46, OGH **RS0040183**: »Aus § 46 Abs 1 JN kann nicht der Umkehrschluss gezogen werden, dass bei Annahme der örtlichen
  Unzuständigkeit keine Bindung bestehe.«

## Annahmen

Ob ein anderes Gericht zuständig ist, ob es bestimmbar ist und ob der Sitz in derselben Gemeinde liegt, wird eingegeben. Die Bindung nach
RS0040183 bei Überweisung folgt aus dem Überweisungsbeschluss, nicht aus § 46; sie ist hier nicht berechnet.

## Nicht modelliert

§ 261 Abs 6 ZPO im Streitverfahren (Modul zu den §§ 260 und 261 ZPO); die Ausnahmen der Rechtsprechung bei Überschreitung der Norm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 bis 46 JN, OGH RS0005029, RS0123195, RS0110128, RS0046314, RS0046318, RS0132538, RS0046413, RS0040183 | `jn44_ueberweisung`, `jn45_anfechtbarkeit`, `jn46_bindung`

namespace AustrianLawLean.JN.Unzustaendigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verfahrensart, um die es bei § 44 geht. -/
inductive Bereich where
  | nichtstreitig
  | exekution
  | einstweiligeVerfuegung
  | insolvenz
  | streitig
  deriving DecidableEq, Repr

inductive Folge44 where
  | unzustaendigUndUeberweisen
  | unzustaendigOhneUeberweisung
  | nichtNach44
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1: Im Außerstreit-, Exekutions-, Provisorial- und Insolvenzverfahren spricht das angerufene Gericht seine Unzuständigkeit
    aus und überweist, wenn es das zuständige bestimmen kann. War es bei der Antragstellung zuständig, bleibt es dabei (RS0123195).
    Im Streitverfahren gilt § 261 Abs 6 ZPO.
    @key p44/abs1
    @nicht-modelliert p44/abs2: Wer die Parteien verständigt, hat keine weitere Folge im Modell. -/
def folge44 (bereich : Bereich) (beiAntragstellungZustaendig : Bool) (anderesGerichtZustaendig : Wertung)
    (bestimmbar : Bool) : Folge44 :=
  if bereich == .streitig then .nichtNach44
  else if beiAntragstellungZustaendig then .keine
  else match anderesGerichtZustaendig with
    | .nein => .keine
    | .offen => .offen
    | .ja => if bestimmbar then .unzustaendigUndUeberweisen else .unzustaendigOhneUeberweisung

/-- § 44 Abs 3: Verfügungen bis zur Rechtskraft, wenn ohne Überweisung ausgesprochen wurde und sie zur Wahrung öffentlicher Interessen oder
    zur Sicherung der Parteien oder des Zweckes des Verfahrens nötig sind (`noetig`).
    @key p44/abs3 -/
def vorlaeufigeVerfuegungenZulaessig (folge : Folge44) (rechtskraeftig noetig : Bool) : Bool :=
  folge == .unzustaendigOhneUeberweisung && !rechtskraeftig && noetig

/-! ## § 45: Anfechtbarkeit -/

inductive Zustaendigkeitsart where
  | sachlich
  | oertlich
  deriving DecidableEq, Repr

inductive Anfechtung where
  | ausgeschlossen
  | nichtAusgeschlossen
  | nichtNach45
  deriving DecidableEq, Repr

/-- § 45: Nur Entscheidungen nach Streitanhängigkeit über die sachliche Zuständigkeit; die Bejahung ist immer unanfechtbar, die
    Verneinung dann, wenn das zuständige Gericht seinen Sitz in derselben Gemeinde hat.
    @key p45/t1 -/
def anfechtung45 (art : Zustaendigkeitsart) (nachStreitanhaengigkeit bejaht sitzInDerselbenGemeinde : Bool) : Anfechtung :=
  if art != .sachlich || !nachStreitanhaengigkeit then .nichtNach45
  else if bejaht || sitzInDerselbenGemeinde then .ausgeschlossen else .nichtAusgeschlossen

/-! ## § 46: Bindung -/

/-- Weshalb das erste Gericht sich für unzuständig erklärt hat. -/
inductive Grund46 where
  | wertDesStreitgegenstands
  /-- Abs 3: Verweisung vom Handels- an die allgemeine Gerichtsbarkeit oder Unzuständigkeit dieser wegen § 51. `zurAnderenGerichtsbarkeit`
      sagt, ob das später angerufene Gericht zur anderen Gerichtsbarkeit gehört. -/
  | handelssache (zurAnderenGerichtsbarkeit : Bool)
  | sonstSachlich
  | oertlich
  deriving DecidableEq, Repr

structure Entscheidung where
  grund : Grund46
  vonBezirksgericht : Bool
  rechtskraeftig : Bool
  inHoehererInstanzRechtskraeftigAbgeaendert : Bool

/-- Das später angerufene Gericht. -/
inductive Spaeter where
  | gerichtshofErsterInstanz
  | anderesGericht
  deriving DecidableEq, Repr

/-- § 46: Ist das später angerufene Gericht gebunden? Nach Rechtskraft jedes Gericht (Abs 1); vor der Rechtskraft der Gerichtshof bei
    der Wertentscheidung des Bezirksgerichts (Abs 2) und entsprechend beim Wechsel zwischen Handels- und allgemeiner Gerichtsbarkeit
    (Abs 3). `none`: § 46 regelt es nicht.
    @key p46/abs1
    @key p46/abs2
    @key p46/abs3 -/
def bindet (e : Entscheidung) (spaeter : Spaeter) : Option Bool :=
  if e.grund == .oertlich then none
  else if e.inHoehererInstanzRechtskraeftigAbgeaendert then some false
  else if e.rechtskraeftig then some true
  else if e.grund == .wertDesStreitgegenstands && e.vonBezirksgericht && spaeter == .gerichtshofErsterInstanz then some true
  else if e.grund == .handelssache true then some true
  else none

/-! ## Sätze -/

/-- Überwiesen wird nur im Außerstreit, in Exekution, Provisorium und Insolvenz, und nur bei bestimmbarem Gericht. -/
theorem jn44_ueberweisung :
    folge44 .nichtstreitig false .ja true = .unzustaendigUndUeberweisen ∧ folge44 .exekution false .ja false = .unzustaendigOhneUeberweisung ∧
      folge44 .einstweiligeVerfuegung false .ja true = .unzustaendigUndUeberweisen ∧ folge44 .insolvenz true .ja true = .keine ∧
      folge44 .streitig false .ja true = .nichtNach44 ∧ folge44 .nichtstreitig false .nein true = .keine ∧
      folge44 .nichtstreitig false .offen true = .offen := by decide

/-- Vorläufige Verfügungen nur ohne Überweisung, vor der Rechtskraft und wenn nötig. -/
theorem jn44_vorlaeufig :
    vorlaeufigeVerfuegungenZulaessig .unzustaendigOhneUeberweisung false true = true ∧
      vorlaeufigeVerfuegungenZulaessig .unzustaendigOhneUeberweisung false false = false ∧
      vorlaeufigeVerfuegungenZulaessig .unzustaendigOhneUeberweisung true true = false ∧
      vorlaeufigeVerfuegungenZulaessig .unzustaendigUndUeberweisen false true = false := by decide

/-- Die Bejahung ist nach Streitanhängigkeit unanfechtbar, die Verneinung nur innerhalb derselben Gemeinde. -/
theorem jn45_anfechtbarkeit :
    anfechtung45 .sachlich true true false = .ausgeschlossen ∧ anfechtung45 .sachlich true false true = .ausgeschlossen ∧
      anfechtung45 .sachlich true false false = .nichtAusgeschlossen ∧ anfechtung45 .sachlich false true true = .nichtNach45 ∧
      anfechtung45 .oertlich true true true = .nichtNach45 := by decide

/-- Rechtskräftig bindet jeden; vor der Rechtskraft den Gerichtshof bei der Wertentscheidung des Bezirksgerichts und das Gericht der
    anderen Gerichtsbarkeit bei Handelssachen; sonst regelt § 46 nichts. -/
theorem jn46_bindung :
    bindet ⟨.sonstSachlich, false, true, false⟩ .anderesGericht = some true ∧
      bindet ⟨.wertDesStreitgegenstands, true, false, false⟩ .gerichtshofErsterInstanz = some true ∧
      bindet ⟨.wertDesStreitgegenstands, true, false, false⟩ .anderesGericht = none ∧
      bindet ⟨.wertDesStreitgegenstands, false, false, false⟩ .gerichtshofErsterInstanz = none ∧
      bindet ⟨.handelssache true, false, false, false⟩ .anderesGericht = some true ∧
      bindet ⟨.handelssache false, false, false, false⟩ .anderesGericht = none ∧
      bindet ⟨.sonstSachlich, true, false, false⟩ .gerichtshofErsterInstanz = none ∧
      bindet ⟨.wertDesStreitgegenstands, true, false, true⟩ .gerichtshofErsterInstanz = some false ∧
      bindet ⟨.oertlich, false, true, false⟩ .anderesGericht = none := by decide

end AustrianLawLean.JN.Unzustaendigkeit
