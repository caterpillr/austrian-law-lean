import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Radar, Section Control, Rotlichtkamera, Zufahrtskontrolle: Einsatz und Daten (§§ 98a bis 98h StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 98a (`NOR40220070`) in Kraft ab 28. Dezember 2019, § 98b (`NOR40104587`) in Kraft ab 26. März 2009, § 98c (`NOR40147699`) in Kraft ab 31. März 2013, § 98d (`NOR40104589`), § 98e (`NOR40104590`) und § 98f (`NOR40104591`) in Kraft ab 26. März 2009, § 98g (`NOR40188589`) in Kraft ab 14. Jänner 2017, § 98h (`NOR40276998`) in Kraft ab 1. Mai 2026.

* **Jede Kamera hat ihren Zweck:** Bilder dürfen nur für die Übertretung verwendet werden, für die das Gerät da ist.
* **Ausnahme seit 14. Jänner 2017:** Zeigt das Beweisfoto von Radar, Section Control, Abstandsmessung oder Rotlichtkamera auch Handy am Ohr, fehlenden Gurt, fehlenden Helm oder ein nicht gesichertes Kind, darf die Behörde auch das bestrafen.
* **Zufahrtskontrolle seit 1. Mai 2026:** Kameras dürfen Kennzeichen erfassen, um Fahrverbote, Fußgängerzonen, Busspuren und Schulstraßen zu überwachen. Sie sind anzukündigen.
* **Wer nichts getan hat,** ist unkenntlich zu machen; seine Daten sind zu löschen.

## Rechtsprechung

Gesucht in der Judikatur des VfGH nach „StVO §98a“ (ein Treffer) und des OGH und des VwGH nach §§ 98a bis 98g (fünf Rechtssätze, gelesen; zwei betreffen die frühere Fassung des § 98a).

* **VfGH G72/2019 ua, 11. 12. 2019** (`ECLI:AT:VFGH:2019:G72.2019`): Der VfGH hat § 98a Abs 2 erster Satz aufgehoben. Danach musste die Behörde die Daten der Section Control auf Ersuchen an die Polizei übermitteln. Er sah eine »Verletzung im Recht auf Datenschutz und Achtung des Privatlebens«.
* **VwGH Ra 2023/07/0129** (`ECLI:AT:VWGH:2023:RA2023070129.L01`): Zur Abstandsmessung, die nur Schnellfahren feststellt. Der VwGH findet in den Erläuterungen nicht ausdrücklich, dass es dann »auf einen (zunächst) begründeten Verdacht einer Unterschreitung des erforderlichen Sicherheitsabstandes nicht ankäme«.
* **VwGH Ra 2023/07/0129** (Dokumentnummer `JWT_2023070129_20231012L00`), Rn 21: Ob die Anlage die Geschwindigkeit nur bei Verdacht einer Abstandsverletzung messen darf, »kann im vorliegenden Fall jedoch dahinstehen«. Der VwGH hat die Frage offengelassen; das Verwaltungsgericht hatte den Verdacht nicht verlangt.
* **VwGH Ra 2023/07/0129** (`ECLI:AT:VWGH:2023:RA2023070129.L02`): Stellt die Anlage nur Schnellfahren fest, gibt es »keine Beschränkung auf die Verwendung von Daten des auffahrenden Fahrzeuges«; verfolgt werden kann also auch der Vordermann.

## Befunde

* **Handy auf dem Radarfoto** (`stvo_verwendung`): Es darf bestraft werden, aber nur, wenn das Gerät auch eine Übertretung festgestellt hat, für die es da ist. Die Zufahrtskontrolle darf dafür nicht verwendet werden.
* **Abstandsmessung und Tempo** (`stvo_abstandsmessung`): Sie darf auch jemanden überführen, der nur zu schnell war. Ob das auch gilt, wenn vorher niemand im Verdacht stand, zu knapp aufzufahren, ist offen.
* **Section Control für die Fahndung** (`stvo_verwendung`): nein, seit der VfGH die Übermittlung an die Polizei aufgehoben hat. Bei der Zufahrtskontrolle schließt das Gesetz sie ausdrücklich aus.
* **Verweis ins Leere:** § 98a Abs 1 verlangt weiter eine Meldung an die Landespolizeidirektion sieben Tage vor dem Einsatz, „für Zwecke des Abs. 2 erster Satz“. Dieser Satz ist seit 28. Dezember 2019 aufgehoben. Im heutigen ersten Satz des Abs 2 kommt die Landespolizeidirektion nicht vor.
* **Busspur allein** (`stvo_zufahrt`): Eine Kamera, die nur eine Busspur oder eine Fußgängerzone überwacht, ist nicht erlaubt. Bei der Schulstraße geht es.
* **Motorräder und Fahrräder** (`stvo_zufahrt`) darf die Zufahrtskontrolle nicht erfassen, nur mehrspurige Fahrzeuge.

## Auslegung

* **Anderes Delikt nur auf dem Beweisfoto:** § 98g sagt nur „ermittelte Daten“. Die Erläuterungen (1356 BlgNR 25. GP) sprechen vom Beweisfoto. Daten ohne Verstoß sind zu löschen oder dürfen gar nicht entstehen. Das Modell verlangt deshalb einen festgestellten Verstoß.
* **Verkehrsbeobachtung** (§ 98f) ist keine Überwachung von Übertretungen; die Bilder dürfen nicht gespeichert werden, ausgenommen kurze Bildfolgen für Medien.
* **Ein Jahr Löschfrist** (§ 98h Abs 2): Am letzten Tag selbst ist noch nicht zu löschen; „nach Ablauf“ ist als „ab dem Folgetag“ gelesen.

## Zeitlicher Bereich

* Das Modell gibt den Stand seit 1. Mai 2026 wieder. Die Zufahrtskontrolle gibt es seit diesem Tag.

## Nicht modelliert

* @nicht-modelliert p98a/abs1/satz2, p98b/abs1/satz2, p98c/abs1/satz2, p98d/abs1/satz2, p98h/abs1/s1/satz5: Zur Einrichtung gehören alle Anlagenteile; Begriffsbestimmung ohne eigene Folge.
* @nicht-modelliert p98h/abs1/s1/satz3, p98h/abs1/s1/satz4: Schonender Einsatz und freie Zufahrt für Berechtigte; Vorgabe an die Technik.
* @nicht-modelliert p98h/abs2/satz5: Weitergabe an die zuständige Strafbehörde; Organisation der Behörden.
* @nicht-modelliert p98h/abs3/satz1, p98h/abs3/satz2: Zahl und Winkel der Kameras; Vorgabe an die Technik.
* Ob ein Beweis verwertet werden darf, der gegen diese Regeln gewonnen wurde. Die Verordnungen über einzelne Messstrecken: siehe `Gruppen.SectionControl`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98a bis 98h StVO, VfGH G72/2019, VwGH Ra 2023/07/0129 | `stvo_einsatz`, `stvo_weitere_kameras_einsatz`, `stvo_sectionControl`, `stvo_meldefrist`, `stvo_zufahrtskontrolle_einsatz`, `stvo_verwendung`, `stvo_abstandsmessung`, `stvo_unkenntlich`, `stvo_beobachtung`, `stvo_zufahrt`, `stvo_loeschung`

namespace AustrianLawLean.StVO.Kameraueberwachung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Kameras, die Übertretungen feststellen. -/
inductive Anlage where
  /-- Section Control: Durchschnitt auf einer Strecke (§ 98a). -/
  | sectionControl
  /-- Radar oder Laser an einem Punkt (§ 98b). -/
  | radar
  /-- Abstand zum Vordermann (§ 98c). -/
  | abstandsmessung
  /-- Rotlichtkamera (§ 98d). -/
  | rotlichtkamera
  /-- Kamera im Polizeiauto (§ 98e). -/
  | polizeiauto
  /-- Zufahrtskontrolle mit Kennzeichenerfassung (§ 98h). -/
  | zufahrtskontrolle
  deriving DecidableEq, Repr

/-- Was vor dem Einsatz feststehen muss. -/
structure Einsatz where
  /-- Eine ziffernmäßig festgesetzte Höchstgeschwindigkeit wird überwacht. -/
  zahlTempolimit : Bool
  /-- Messstrecke oder überwachter Bereich ist durch Verordnung festgelegt. -/
  verordnung : Bool
  /-- Beginn und Ende sind angekündigt; bei der Zufahrtskontrolle mit Zusatztafel und Punktlinie. -/
  angekuendigt : Bool
  /-- Erforderlichkeitsprüfung und Datenschutz-Folgenabschätzung liegen vor (nur Zufahrtskontrolle). -/
  vorpruefung : Bool
  /-- Räumlich und zeitlich begrenzt (nur Abstandsmessung). -/
  begrenzt : Bool
  /-- Ein Polizist hat den Verstoß selbst wahrgenommen (nur Kamera im Polizeiauto). -/
  eigeneWahrnehmung : Bool
  /-- Aus den Gründen, die das Gesetz nennt, etwa Verkehrssicherheit: erforderlich. -/
  erforderlich : Wertung
  /-- Aus diesen Gründen sogar dringend erforderlich. -/
  dringendErforderlich : Wertung
  deriving DecidableEq, Repr

/-- § 98a Abs 1 und 4, § 98b Abs 1, § 98c Abs 1 Satz 1, § 98d Abs 1 Satz 1, § 98e Abs 1, § 98h Abs 1 und 6: Darf die Behörde die Kamera einsetzen? Bei der Kamera im Polizeiauto: Darf sie die Bilder verwenden?
    * @key p98a/abs1/satz1
    * @key p98a/abs1/satz3
    * @key p98a/abs4
    * @key p98b/abs1/satz1
    * @key p98b/abs1/satz3
    * @key p98c/abs1/satz1
    * @key p98d/abs1/satz1
    * @key p98e/abs1
    * @key p98h/abs1/satz1
    * @key p98h/abs1/s1/satz1
    * @key p98h/abs1/s1/satz6
    * @key p98h/abs1/s1/satz7
    * @key p98h/abs6/satz1 -/
def einsatzErlaubt (a : Anlage) (e : Einsatz) : Wertung :=
  match a with
  | .sectionControl => und (ofBool (e.zahlTempolimit && e.verordnung && e.angekuendigt)) e.dringendErforderlich
  | .radar => und (ofBool e.zahlTempolimit) e.erforderlich
  | .abstandsmessung => ofBool e.begrenzt
  | .rotlichtkamera => ja
  | .polizeiauto => ofBool e.eigeneWahrnehmung
  | .zufahrtskontrolle => und (ofBool (e.verordnung && e.angekuendigt && e.vorpruefung)) e.dringendErforderlich

/-- § 98a Abs 1 Satz 4: Ab wann darf die Section Control laufen, wenn sie der Landespolizeidirektion an diesem Tag gemeldet wurde? Sieben Tage danach.
    * @key p98a/abs1/satz4 -/
def sectionControlAb (gemeldetAm : Datum) : Datum := gemeldetAm.plusTage 7

/-- Beispiel: Alles liegt vor, aber nur gewöhnlich erforderlich. -/
def allesDa : Einsatz := ⟨true, true, true, true, true, true, ja, nein⟩

/-- Befund: Für das Radar genügt, dass es erforderlich ist. Eine Ankündigung verlangt das Gesetz dort nicht. -/
theorem stvo_einsatz :
    einsatzErlaubt .radar allesDa = ja ∧ einsatzErlaubt .radar { allesDa with zahlTempolimit := false } = nein ∧ einsatzErlaubt .radar { allesDa with erforderlich := nein } = nein ∧
    einsatzErlaubt .radar { allesDa with verordnung := false, angekuendigt := false } = ja := by
  decide

/-- Befund: Abstandsmessung nur begrenzt, Kamera im Polizeiauto nur nach eigener Wahrnehmung; die Rotlichtkamera hat keine weitere Bedingung. -/
theorem stvo_weitere_kameras_einsatz :
    einsatzErlaubt .abstandsmessung allesDa = ja ∧ einsatzErlaubt .abstandsmessung { allesDa with begrenzt := false } = nein ∧
    einsatzErlaubt .polizeiauto allesDa = ja ∧ einsatzErlaubt .polizeiauto { allesDa with eigeneWahrnehmung := false } = nein ∧
    einsatzErlaubt .rotlichtkamera { allesDa with erforderlich := nein } = ja := by
  decide

/-- Beispiel: Alles liegt vor, auch dringend erforderlich. -/
def dringend : Einsatz := { allesDa with dringendErforderlich := ja }

/-- Befund: Section Control muss dringend erforderlich, verordnet und angekündigt sein. -/
theorem stvo_sectionControl :
    einsatzErlaubt .sectionControl allesDa = nein ∧ einsatzErlaubt .sectionControl dringend = ja ∧ einsatzErlaubt .sectionControl { dringend with verordnung := false } = nein ∧
    einsatzErlaubt .sectionControl { dringend with angekuendigt := false } = nein ∧ einsatzErlaubt .sectionControl { dringend with zahlTempolimit := false } = nein := by
  decide

/-- Beispiel: Gemeldet am 2. November 2026, darf die Section Control ab 9. November laufen. -/
theorem stvo_meldefrist : sectionControlAb ⟨2026, 11, 2⟩ = ⟨2026, 11, 9⟩ := by
  decide +kernel

/-- Befund: Die Zufahrtskontrolle braucht zusätzlich die Prüfung vorab. -/
theorem stvo_zufahrtskontrolle_einsatz :
    einsatzErlaubt .zufahrtskontrolle { dringend with zahlTempolimit := false } = ja ∧ einsatzErlaubt .zufahrtskontrolle { dringend with vorpruefung := false } = nein ∧
    einsatzErlaubt .zufahrtskontrolle { dringend with angekuendigt := false } = nein ∧ einsatzErlaubt .zufahrtskontrolle { dringend with verordnung := false } = nein ∧
    einsatzErlaubt .zufahrtskontrolle allesDa = nein := by
  decide

/-! ## Wofür die Bilder verwendet werden dürfen -/

/-- Wofür die Bilder verwendet werden sollen. -/
inductive Zweck where
  | zuSchnell
  | zuWenigAbstand
  | beiRotGefahren
  /-- Unberechtigte Zufahrt, etwa in eine Fußgängerzone (§ 98h Abs 1). -/
  | zufahrtVerboten
  /-- Handy ohne Freisprecheinrichtung, Gurt, Helm, Kindersitz oder zu viele Personen (§ 98g Abs 2 mit § 102 Abs 3 und § 106 KFG). -/
  | handyGurtHelm
  /-- Jede andere Verwaltungsübertretung nach StVO oder Kraftfahrrecht. -/
  | andereUebertretung
  /-- Fahndung und Abwehr von Gefahren durch die Polizei nach dem Sicherheitspolizeigesetz. -/
  | fahndung
  deriving DecidableEq, Repr

/-- Die Delikte, für die die Anlage da ist. Die Kamera im Polizeiauto darf jedes Delikt festhalten, das der Polizist selbst wahrgenommen hat; sie steht deshalb nicht hier. -/
def Anlage.eigeneDelikte : Anlage → List Zweck
  | .sectionControl | .radar => [.zuSchnell]
  | .abstandsmessung => [.zuWenigAbstand, .zuSchnell]
  | .rotlichtkamera => [.beiRotGefahren]
  | .zufahrtskontrolle => [.zufahrtVerboten]
  | .polizeiauto => []

/-- § 98a Abs 2, § 98b Abs 2 und 3, § 98c Abs 1 Satz 3 und Abs 2, § 98d Abs 2 und 3, § 98e Abs 2 und 3, § 98g Abs 1 Satz 1 und Abs 2, § 98h Abs 2: Darf die Behörde die Bilder dafür verwenden?
    `festgestellt`: Die Anlage hat ein Delikt festgestellt, für das sie da ist; im Polizeiauto: Der Polizist hat das Delikt selbst wahrgenommen, um das es geht. `abstandVerdacht`: Bevor die Abstandsmessung Daten erfasst hat, bestand der begründete Verdacht, dass jemand zu knapp auffährt (§ 98c Abs 1 Satz 3). Fehlt er, ist das Ergebnis `offen` (VwGH Ra 2023/07/0129, Rn 21). Für andere Anlagen ohne Bedeutung.
    * @key p98a/abs2/satz1
    * @key p98b/abs2/satz1
    * @key p98b/abs3
    * @key p98c/abs1/satz3
    * @key p98c/abs2/satz1
    * @key p98c/abs2/satz2
    * @key p98d/abs2/satz1
    * @key p98d/abs3
    * @key p98e/abs2
    * @key p98e/abs3
    * @key p98g/abs1/satz1
    * @key p98g/abs2
    * @key p98h/abs2/satz1
    * @key p98h/abs2/satz3
    * @key p98h/abs2/satz6 -/
def verwendbar (a : Anlage) (festgestellt abstandVerdacht : Bool) (z : Zweck) : Wertung :=
  if festgestellt && z != .fahndung && (a == .polizeiauto || a.eigeneDelikte.contains z || (z == .handyGurtHelm && a != .zufahrtskontrolle)) then
    (if a == .abstandsmessung && !abstandVerdacht then offen else ja)
  else nein

/-- Befund: Das Handy auf dem Radarfoto darf bestraft werden, wenn der Lenker auch zu schnell war. Die Zufahrtskontrolle darf nur unberechtigte Zufahrten erfassen. Für die Fahndung ist keine dieser Kameras da. -/
theorem stvo_verwendung :
    verwendbar .radar true false .zuSchnell = ja ∧ verwendbar .radar false false .zuSchnell = nein ∧ verwendbar .radar true false .handyGurtHelm = ja ∧ verwendbar .radar false false .handyGurtHelm = nein ∧ verwendbar .radar true false .beiRotGefahren = nein ∧
    verwendbar .sectionControl true false .zuSchnell = ja ∧ verwendbar .sectionControl true false .andereUebertretung = nein ∧ verwendbar .sectionControl true false .fahndung = nein ∧
    verwendbar .rotlichtkamera true false .beiRotGefahren = ja ∧ verwendbar .rotlichtkamera true false .zuSchnell = nein ∧
    verwendbar .zufahrtskontrolle true false .zufahrtVerboten = ja ∧ verwendbar .zufahrtskontrolle true false .handyGurtHelm = nein ∧ verwendbar .zufahrtskontrolle true false .fahndung = nein ∧
    verwendbar .polizeiauto true false .andereUebertretung = ja ∧ verwendbar .polizeiauto false false .andereUebertretung = nein ∧ verwendbar .polizeiauto true false .handyGurtHelm = ja ∧ verwendbar .polizeiauto true false .fahndung = nein := by
  decide

/-- Befund: Die Abstandsmessung darf auch reines Schnellfahren belegen. Bestand vorher kein Verdacht, dass jemand zu knapp auffährt, ist es offen. -/
theorem stvo_abstandsmessung :
    verwendbar .abstandsmessung true true .zuWenigAbstand = ja ∧ verwendbar .abstandsmessung true true .zuSchnell = ja ∧ verwendbar .abstandsmessung true false .zuSchnell = offen ∧ verwendbar .abstandsmessung true false .beiRotGefahren = nein ∧ verwendbar .abstandsmessung false true .zuWenigAbstand = nein ∧
    verwendbar .abstandsmessung true true .handyGurtHelm = ja ∧ verwendbar .abstandsmessung true true .beiRotGefahren = nein := by
  decide

/-! ## Unkenntlich machen und löschen -/

/-- Wen das Bild außer dem verdächtigen Lenker zeigt. -/
inductive Abgebildet where
  | mitfahrer
  | passant
  /-- Kennzeichen eines anderen Fahrzeugs. -/
  | anderesKennzeichen
  deriving DecidableEq, Repr

/-- § 98a Abs 3, § 98b Abs 2 Satz 2, § 98c Abs 3, § 98d Abs 2 Satz 2, § 98e Abs 4, § 98g Abs 1 Satz 2, § 98h Abs 5: Muss die Behörde Mitfahrer, Passanten oder fremde Kennzeichen unkenntlich machen?
    `verdaechtig`: Das Bild begründet den Verdacht, dass diese Person selbst eine Übertretung begangen hat. `zwingendNoetig`: Die Daten sind für das Verfahren zwingend erforderlich. `none`: Für fremde Kennzeichen regelt das Gesetz es bei dieser Anlage nicht.
    * @key p98a/abs3
    * @key p98b/abs2/satz2
    * @key p98c/abs3/satz1
    * @key p98c/abs3/satz2
    * @key p98d/abs2/satz2
    * @key p98e/abs4/satz1
    * @key p98e/abs4/satz2
    * @key p98g/abs1/satz2
    * @key p98h/abs5/satz1
    * @key p98h/abs5/satz2 -/
def unkenntlichMachen (a : Anlage) (wer : Abgebildet) (verdaechtig zwingendNoetig : Bool) : Option Bool :=
  match wer with
  | .mitfahrer | .passant =>
    match a with
    | .sectionControl | .radar | .abstandsmessung | .rotlichtkamera => some (!verdaechtig)
    | .polizeiauto => some (!verdaechtig && !zwingendNoetig)
    | .zufahrtskontrolle => some true
  | .anderesKennzeichen =>
    match a with
    | .abstandsmessung => some (!zwingendNoetig)
    | .zufahrtskontrolle => some true
    | .sectionControl | .radar | .rotlichtkamera | .polizeiauto => none

/-- Befund: Der Beifahrer auf dem Radarfoto ist unkenntlich zu machen, außer er ist selbst verdächtig, etwa weil er keinen Gurt trägt. Bei der Zufahrtskontrolle gibt es keine Ausnahme. -/
theorem stvo_unkenntlich :
    unkenntlichMachen .radar .mitfahrer false false = some true ∧ unkenntlichMachen .radar .mitfahrer true false = some false ∧ unkenntlichMachen .radar .passant false true = some true ∧ unkenntlichMachen .zufahrtskontrolle .mitfahrer true true = some true ∧
    unkenntlichMachen .polizeiauto .passant false true = some false ∧ unkenntlichMachen .polizeiauto .passant false false = some true ∧ unkenntlichMachen .polizeiauto .passant true false = some false ∧
    unkenntlichMachen .abstandsmessung .anderesKennzeichen false false = some true ∧ unkenntlichMachen .abstandsmessung .anderesKennzeichen false true = some false ∧ unkenntlichMachen .zufahrtskontrolle .anderesKennzeichen false true = some true ∧
    unkenntlichMachen .radar .anderesKennzeichen false false = none := by
  decide

/-- § 98a Abs 2 Satz 2, § 98h Abs 2 Satz 2 und 4: Muss die Behörde die Daten heute gelöscht haben? Ohne Verstoß sofort. Bei der Zufahrtskontrolle erlaubt das Gesetz dabei „die Berücksichtigung einer zulässigen Verweildauer“, etwa wenn man eine Zeit lang im Bereich bleiben darf; diese Spanne rechnet das Modell nicht. Bei Verdacht ist dort nach einem Jahr zu löschen, außer es läuft ein Straf- oder Vollstreckungsverfahren.
    `none`: Für diesen Fall nennt das Gesetz hier keine Löschfrist.
    * @key p98a/abs2/satz2
    * @key p98h/abs2/satz2
    * @key p98h/abs2/satz4 -/
def zuLoeschen (a : Anlage) (verstoss verfahrenLaeuft : Bool) (erfasst heute : Datum) : Option Bool :=
  match a with
  | .sectionControl => if verstoss then none else some true
  | .zufahrtskontrolle => some (!verstoss || (!verfahrenLaeuft && (erfasst.plusJahre 1).lt heute))
  | _ => none

/-- Befund: Wer berechtigt zugefahren ist, dessen Daten sind sofort zu löschen, wenn nicht erst eine erlaubte Verweildauer abzuwarten ist. Bei Verdacht ist nach einem Jahr Schluss, wenn kein Verfahren läuft. -/
theorem stvo_loeschung :
    zuLoeschen .zufahrtskontrolle false false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ zuLoeschen .zufahrtskontrolle true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ = some false ∧ zuLoeschen .zufahrtskontrolle true false ⟨2026, 6, 1⟩ ⟨2027, 6, 2⟩ = some true ∧
    zuLoeschen .zufahrtskontrolle true true ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = some false ∧ zuLoeschen .sectionControl false false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ zuLoeschen .sectionControl true false ⟨2026, 6, 1⟩ ⟨2028, 6, 1⟩ = none ∧
    zuLoeschen .radar true false ⟨2026, 6, 1⟩ ⟨2028, 6, 1⟩ = none := by
  decide

/-! ## Verkehrsbeobachtung (§ 98f) -/

/-- § 98f Abs 1 und 2: Darf eine Kamera den Verkehr nur beobachten? Wenn es für den Verkehr oder für gesetzliche Aufgaben erforderlich ist. Sind Personen oder Fahrzeuge erkennbar, muss das im Einzelfall zwingend erforderlich sein.
    * @key p98f/abs1
    * @key p98f/abs2 -/
def beobachtenErlaubt (erforderlich : Wertung) (erkennbar : Bool) (zwingendErforderlich : Wertung) : Wertung :=
  und erforderlich (oder (ofBool (!erkennbar)) zwingendErforderlich)

/-- § 98f Abs 3: Dürfen Bilder der Verkehrsbeobachtung gespeichert werden? Nur kurze Bildfolgen für Medien, auf deren Anfrage, von Hand ausgewählt und ohne erkennbare Personen oder Fahrzeuge.
    * @key p98f/abs3/satz1
    * @key p98f/abs3/satz2 -/
def speichernErlaubt (fuerMedienAufAnfrage vonHandAusgewaehlt erkennbar : Bool) : Bool := fuerMedienAufAnfrage && vonHandAusgewaehlt && !erkennbar

/-- Befund: Die Verkehrskamera darf zusehen, aber grundsätzlich nichts aufzeichnen. Erlaubt sind nur kurze Bildfolgen für Medien ohne erkennbare Personen oder Fahrzeuge. -/
theorem stvo_beobachtung :
    beobachtenErlaubt ja false nein = ja ∧ beobachtenErlaubt ja true nein = nein ∧ beobachtenErlaubt ja true ja = ja ∧ beobachtenErlaubt nein false nein = nein ∧
    speichernErlaubt false true false = false ∧ speichernErlaubt true true false = true ∧ speichernErlaubt true true true = false ∧ speichernErlaubt true false false = false := by
  decide

/-! ## Zufahrtskontrolle (§ 98h) -/

/-- Was die Zufahrtskontrolle überwachen soll. -/
inductive Ueberwacht where
  /-- Fahrverbot, Einfahrt verboten, Fahrverbot für Kraftfahrzeuge, Lkw oder Busse (§ 52 lit. a Z 1, 2, 6a, 7a, 7f). -/
  | fahrverbot
  | gehUndRadweg
  | fussgaengerzone
  | schulstrasse
  /-- Fahrstreifen für Busse. -/
  | busspur
  /-- Etwas anderes, etwa Parken, Abbiegen oder eine Wohnstraße. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 98h Abs 1 Satz 1 und 2, Abs 6 Satz 2: Darf die Zufahrtskontrolle das bei diesem Fahrzeug überwachen? `teilGroesserenBereichs`: Die Stelle ist Teil eines größeren überwachten Bereichs.
    * @key p98h/abs1/z1
    * @key p98h/abs1/z2
    * @key p98h/abs1/z3
    * @key p98h/abs1/s1/satz2
    * @key p98h/abs6/satz2 -/
def zufahrtUeberwachbar (u : Ueberwacht) (mehrspurig teilGroesserenBereichs : Bool) : Bool :=
  mehrspurig && match u with
    | .fahrverbot | .schulstrasse => true
    | .gehUndRadweg | .fussgaengerzone | .busspur => teilGroesserenBereichs
    | .anderes => false

/-- § 98h Abs 3 Satz 3, Abs 4: Was die Kamera tun soll. -/
inductive Betrieb where
  /-- Durchgehend filmen. -/
  | dauerfilm
  /-- Kennzeichen sofort mit der Datenbank der Behörde für ausgenommene Fahrzeuge vergleichen; ob das erforderlich ist, um diese auszuschließen. -/
  | abfrageAusnahmen (erforderlich : Wertung)
  /-- Kennzeichen sofort mit einer anderen Datenbank vergleichen. -/
  | abfrageAndere
  deriving DecidableEq, Repr

/-- § 98h Abs 3 Satz 3, Abs 4: Ist diese Betriebsart erlaubt?
    * @key p98h/abs3/satz3
    * @key p98h/abs4 -/
def betriebErlaubt : Betrieb → Wertung
  | .abfrageAusnahmen erforderlich => erforderlich
  | .dauerfilm | .abfrageAndere => nein

/-- Befund: Eine Kamera nur für die Busspur ist verboten, nur für die Schulstraße erlaubt. Fahrräder und Motorräder bleiben unerfasst. -/
theorem stvo_zufahrt :
    zufahrtUeberwachbar .fahrverbot true false = true ∧ zufahrtUeberwachbar .fahrverbot false true = false ∧ zufahrtUeberwachbar .busspur true false = false ∧ zufahrtUeberwachbar .busspur true true = true ∧
    zufahrtUeberwachbar .fussgaengerzone true false = false ∧ zufahrtUeberwachbar .gehUndRadweg true false = false ∧ zufahrtUeberwachbar .schulstrasse true false = true ∧ zufahrtUeberwachbar .anderes true true = false ∧
    betriebErlaubt .dauerfilm = nein ∧ betriebErlaubt (.abfrageAusnahmen ja) = ja ∧ betriebErlaubt (.abfrageAusnahmen nein) = nein ∧ betriebErlaubt .abfrageAndere = nein := by
  decide

end AustrianLawLean.StVO.Kameraueberwachung
