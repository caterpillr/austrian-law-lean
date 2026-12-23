import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.EO.Existenzminimum

/-!
# Strafvollzug: Verwahrnisse, Eigengeld, Pfändungsschutz und Personaldokumente (§ 41 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 41 (`NOR40145179`).
Als frühere Fassungen gelesen (historisch): § 41 `NOR40114281`, `NOR40106130`, `NOR12037094`.
**Ab wann:** Die Funktionen rechnen ab dem Tag, seit dem der Wortlaut in den gelesenen Fassungen unverändert ist, davor geben sie keine Antwort. Aufforderung, Veräußerung, Umwechslung, Verfügung, Ausfolgung und Personaldokumente: seit 1. Jänner 1994 (`NOR12037094`). Zurückweisung: seit 1. Jänner 2010 (davor nannte der dritte Satz auch § 91 Abs 2, und bis 2009 hieß es ‚sicheren Verwahrung‘). Pfändungsschutz und Hinterlegung: seit 1. Jänner 2013 (Verweis auf BGBl. I Nr. 111/2010; der Pfändungssatz steht schon in der Fassung 2009, gerechnet wird trotzdem erst ab 2013). `geschuetztesEigengeldCent` ist eine reine Rechnung ohne Stichtag.

Zitate:
* **§ 41 StVG:**
  * § 41 Abs 1 Satz 1: „Gegenstände, die dem Strafgefangenen bei der Aufnahme abgenommen werden oder die später für ihn einlangen, ihm aber nicht überlassen werden, sind zu verzeichnen und aufzubewahren.“
  * § 41 Abs 1 Satz 2: „Gegenstände, zu deren Verwahrung es besonderer Vorkehrungen oder Räumlichkeiten bedürfte, sind zurückzuweisen.“
  * § 41 Abs 1 Satz 3: „Das gleiche gilt unbeschadet des § 38 Abs. 2 auch für Gegenstände, die dem Verderb unterliegen.“
  * § 41 Abs 1 Satz 4: „Benötigt der Strafgefangene die ihm bei der Aufnahme abgenommenen oder die später für ihn eingelangten und von der Anstalt aufbewahrten Gegenstände auch bei der Entlassung nicht und beträgt die Strafzeit mehr als drei Monate, so ist der Strafgefangene aufzufordern, eine Person zu bezeichnen, damit die Gegenstände dieser Person so rasch wie möglich ausgefolgt werden können.“
  * § 41 Abs 1 Satz 5: „Stellt sich erst nach der Annahme eines Gegenstandes heraus, daß er zurückzuweisen gewesen wäre, so ist der Strafgefangene ohne Rücksicht auf die Strafzeit sofort aufzufordern, einen Empfänger namhaft zu machen.“
  * § 41 Abs 1 Satz 6: „In beiden Fällen ist der Strafgefangene darauf hinzuweisen, daß die Gegenstände andernfalls zu seinen Gunsten veräußert oder, wenn sie unverwertbar sind, vernichtet werden.“
  * § 41 Abs 2 Satz 1: „Geld, das der Strafgefangene bei der Aufnahme bei sich hat oder das später für ihn einlangt, ist ihm als Eigengeld gutzuschreiben.“
  * § 41 Abs 2 Satz 2: „Beträgt die Strafzeit mehr als drei Monate, so ist ausländisches Geld vor der Gutschrift in einem Geldinstitut in inländisches Geld umzuwechseln.“
  * § 41 Abs 3 Satz 1: „Die Strafgefangenen können über die verwahrten Gegenstände und das Eigengeldguthaben jederzeit verfügen, soweit dem nicht etwa bestehende Rechte anderer einschließlich des Zurückbehaltungsrechtes nach § 32a und nach § 5 des Gerichtlichen Einbringungsgesetzes 1962 entgegenstehen.“
  * § 41 Abs 3 Satz 2: „Verwahrte Eigengeldbeträge bis zur Höhe desjenigen Teiles eines Arbeitseinkommens, der nach § 291a Abs. 1 in Verbindung mit § 291 der Exekutionsordnung, RGBl. Nr. 79/1896 in der jeweils geltenden Fassung, nicht der Pfändung unterliegt, dürfen nur zugunsten von Ansprüchen auf Ersatz für vorsätzlich herbeigeführte Schäden am Anstaltsgut (§ 32a Abs. 2) gepfändet werden.“
  * § 41 Abs 3 Satz 3: „Bei der Entlassung sind dem Strafgefangenen die Gegenstände und das Geld auszufolgen, soweit sich aus dem Vorstehenden nichts anderes ergibt.“
  * § 41 Abs 4 Satz 1: „Für Verwahrnisse, die nicht nach den vorstehenden Bestimmungen veräußert, vernichtet oder ausgefolgt werden können, gelten dem Sinne nach die hinsichtlich strafgerichtlicher Verwahrnisse im Bundesgesetz über die Hinterlegung und Einziehung von Verwahrnissen, BGBl. I Nr. 111/2010, enthaltenen Bestimmungen mit folgender Maßgabe:“
  * § 41 Abs 4 Z 1: „Die Hinterlegung ist vom Anstaltsleiter zu veranlassen.“
  * § 41 Abs 4 Z 2 Satz 1: „Personaldokumente sind nicht zu hinterlegen, sondern zu den Personalakten zu nehmen.“
  * § 41 Abs 4 Z 2 Satz 2: „Sie sind nicht auszufolgen, wenn und solange Tatsachen die Annahme rechtfertigen, daß der Verurteilte die Dokumente benützen will, um sich einer wegen einer gerichtlich strafbaren Handlung, die mit mehr als sechs Monaten Freiheitsstrafe bedroht ist, eingeleiteten Strafverfolgung oder Strafvollstreckung, die im Inland gegen ihn schwebt, zu entziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: Justiz 2, VwGH 4, VfGH 5.

* **§ 41 Abs 3, OGH RS0088377:** »Eigengeld (§ 41 Abs 2 StVG) des Beschuldigten scheidet daher schon begrifflich aus; mit Eigengeld ist gemäß § 41 Abs 3 StVG vorzugehen.« (Bedenklichkeitsverfahren.)
* **§ 41 Abs 3 Satz 2, OGH RS0059342:** »Verwahrte Eigengeldbeträge eines Strafgefangenen genießen nunmehr gemäß § 41 Abs 3 StVG idF StRÄG 1987 Pfändungsschutz«, damals nach dem Lohnpfändungsgesetz.
* **§ 41 Abs 3, VwGH 89/01/0048:** »Das im § 41 Abs 3 StVG eingeräumte Verfügungsrecht über Eigengeld der Strafgefangenen ist auf die in diesem Gesetz vorgesehenen Fälle« beschränkt (§§ 70, 73, 75, 92, 98); ebenso 97/20/0720. Beide zum damaligen Stand.
* **§ 41 Abs 1, VwGH 1661/72:** Kein Anspruch auf Ausfolgung zugesandter, aufbewahrter Zeitungen.
* **VfGH B104/76** (`ECLI:AT:VFGH:1976:B104.1976`): Es ist eine »denkmöglich« (`ECLI:AT:VFGH:1976:B104.1976`) Rechtsauffassung, dass für Postgebühren (§ 92) neben dem Hausgeld auch anderes Geld, darunter Eigengeld, verwendet werden darf, die Rücklage wegen ihrer Zweckbindung aber nicht; entschieden hat der VfGH das nicht.

## Spannungen

**Wortlautfragen:**
* Der Verweis des § 41 Abs 3 Satz 2 nennt § 291a Abs 1 in Verbindung mit § 291 EO, nicht die Abs 2 und 3 (Unterhalt, Steigerungsbetrag). Gerechnet wird der allgemeine Grundbetrag ohne Sechstel-Zuschlag.
* § 41 Abs 3 Satz 1 sagt ‚jederzeit verfügen‘; nach VwGH 89/01/0048 gilt das für Eigengeld nur in den gesetzlichen Fällen. Das Modell folgt dem Rechtssatz und macht den Fall zur Eingabe.

## Befunde

* **Genau drei Monate reichen nicht (`stvgEmpfaengerStrafzeitGrenzen`):** ‚mehr als drei Monate‘.
* **Vorsätzliche Schäden am Anstaltsgut haben keinen Pfändungsschutz (`stvgEigengeldPfaendungsgrenze`):** Alle anderen Ansprüche treffen nur den Teil über dem Grundbetrag; dasselbe gilt für Aufwandsersatz nach § 32a Abs 1, der kein Schaden am Anstaltsgut ist.
* **Personaldokumente werden nur bei einer Tat mit mehr als sechs Monaten Strafdrohung zurückbehalten (`stvgPersonaldokumentGrenzen`).**

**Annahmen:** Der Richtsatz ist Eingabe (er wechselt jährlich); ‚Arbeitseinkommen‘ ist das monatliche. Die Strafzeit ist die der StVG.Strafzeit.Strafzeit (Monate und Tage, Tage höchstens 30).

## Nicht modelliert

* Die Vorschriften des Verwahrnisgesetzes selbst, § 291 EO (Berechnung der Bemessungsgrundlage) und § 5 GEG (nur als Recht anderer).
* Die Ausfolgung an die benannte Person und die Veräußerung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 StVG (Zurückweisung, Empfänger, Eigengeld, Verfügung, Pfändungsschutz, Personaldokumente), OGH RS0088377, RS0059342 | `stvgEmpfaengerStrafzeitGrenzen`, `stvgZurueckweisungUndVerwertung`, `stvgEigengeldPfaendungsgrenze`, `stvgPersonaldokumentGrenzen`

namespace AustrianLawLean.StVG.Verwahrnisse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-- Stand für Pfändungsschutz und Hinterlegung (§ 41 in der heutigen Fassung: 1. Jänner 2013). -/
def standP41 : Datum := ⟨2013, 1, 1⟩
/-- Stand der Sätze über Aufforderung, Veräußerung, Umwechslung, Verfügung, Ausfolgung und Personaldokumente (1. Jänner 1994). -/
def standP41Alt : Datum := ⟨1994, 1, 1⟩
/-- Stand der Zurückweisung (1. Jänner 2010). -/
def standP41Zurueck : Datum := ⟨2010, 1, 1⟩

/-! ## Abs 1: Gegenstände -/

/-- § 41 Abs 1 Sätze 2 und 3: Ist der Gegenstand zurückzuweisen? Wenn die Verwahrung besondere Vorkehrungen oder Räume brauchte, oder er dem Verderb unterliegt, außer die Verpflegung nach § 38 Abs 2 ist betroffen.
@key p41/abs1/satz2
@key p41/abs1/satz3
@nicht-modelliert p41/abs1/satz1: Verzeichnungs- und Verwahrungspflicht ohne Voraussetzung -/
def zurueckzuweisen (tag : Datum) (besondereVorkehrungenNoetig verderblich : Wertung) (verpflegungNachP38Abs2 : Bool) : Option Folge :=
  if !seit standP41Zurueck tag then none
  else some (Folge.wenn (Wertung.oder besondereVorkehrungenNoetig (Wertung.und verderblich (Wertung.ofBool (!verpflegungNachP38Abs2)))))

/-- Anlass, einen Empfänger zu benennen. -/
inductive Empfaengeranlass where
  /-- Aufbewahrte Gegenstände werden auch bei der Entlassung nicht benötigt. -/
  | beiEntlassungNichtBenoetigt (nichtBenoetigt : Wertung) (strafzeit : Strafzeit)
  /-- Erst nach der Annahme stellt sich heraus, dass zurückzuweisen gewesen wäre. -/
  | nachtraeglichZurueckzuweisen (erkannt : Wertung)
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Sätze 4 und 5: Ist zur Bezeichnung eines Empfängers aufzufordern? Im ersten Fall nur bei einer Strafzeit von mehr als drei Monaten, im zweiten sofort ohne Rücksicht auf die Strafzeit.
@key p41/abs1/satz4
@key p41/abs1/satz5 -/
def empfaengerAuffordern (tag : Datum) (a : Empfaengeranlass) : Option Folge :=
  if !seit standP41Alt tag then none
  else some <| match a with
    | .beiEntlassungNichtBenoetigt n s => Folge.wenn (Wertung.und n (Wertung.ofBool (s.uebersteigt 3)))
    | .nachtraeglichZurueckzuweisen e => Folge.wenn e

/-- Was mit den Gegenständen andernfalls geschieht (Hinweis nach Satz 6). -/
inductive Verwertung where
  | ausfolgungAnEmpfaenger
  | veraeusserungZugunsten
  | vernichtung
  | offen
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 6: Ohne Empfänger werden die Gegenstände zugunsten des Gefangenen veräußert oder, wenn unverwertbar, vernichtet.
@key p41/abs1/satz6 -/
def verwertung (tag : Datum) (empfaengerBezeichnet : Bool) (unverwertbar : Wertung) : Option Verwertung :=
  if !seit standP41Alt tag then none
  else some <| if empfaengerBezeichnet then .ausfolgungAnEmpfaenger
    else match unverwertbar with
      | .ja => .vernichtung
      | .nein => .veraeusserungZugunsten
      | .offen => .offen

/-! ## Abs 2 und 3: Geld und Verfügung -/

/-- § 41 Abs 2 Satz 2: Ausländisches Geld ist vor der Gutschrift als Eigengeld umzuwechseln, wenn die Strafzeit mehr als drei Monate beträgt.
@key p41/abs2/satz2
@nicht-modelliert p41/abs2/satz1: Gutschrift als Eigengeld ohne Voraussetzung -/
def auslaendischesGeldUmzuwechseln (tag : Datum) (auslaendisch : Bool) (s : Strafzeit) : Option Folge :=
  if !seit standP41Alt tag then none
  else some <| if auslaendisch then Folge.wenn (Wertung.ofBool (s.uebersteigt 3)) else .ausgeschlossen

/-- § 41 Abs 3 Satz 1: Verfügung über verwahrte Gegenstände und Eigengeld, soweit keine Rechte anderer, einschließlich der Zurückbehaltungsrechte nach § 32a und § 5 GEG, entgegenstehen. Beim Eigengeld nach VwGH 89/01/0048 und
97/20/0720 nur in den gesetzlich vorgesehenen Fällen.
@key p41/abs3/satz1 -/
def verfuegbar (tag : Datum) (istEigengeld gesetzlichVorgesehenerFall : Bool) (rechteAnderer zurueckbehaltungP32a zurueckbehaltungGEG : Wertung) : Option Folge :=
  if !seit standP41Alt tag then none
  else some <| if istEigengeld && !gesetzlichVorgesehenerFall then .ausgeschlossen
    else Folge.wenn (Wertung.nicht (Wertung.oder rechteAnderer (Wertung.oder zurueckbehaltungP32a zurueckbehaltungGEG)))

/-- § 41 Abs 3 Satz 2: Unpfändbarer Teil des verwahrten Eigengeldes in Cent: der allgemeine Grundbetrag nach § 291a Abs 1 EO (mit dem Richtsatz in Cent; `EO.Existenzminimum.allgemeinerGrundbetrag`, ohne den Sechstel-Zuschlag
und ohne Unterhaltsbeträge nach Abs 2, die der Verweis nicht nennt; Lesart). -/
def geschuetztesEigengeldCent (richtsatzCent verwahrtCent : Nat) : Nat :=
  min verwahrtCent (EO.Existenzminimum.allgemeinerGrundbetrag richtsatzCent true)

/-- Anspruch, zu dessen Gunsten gepfändet wird. -/
inductive Pfandanspruch where
  /-- Ersatz für vorsätzlich herbeigeführte Schäden am Anstaltsgut (§ 32a Abs 2). -/
  | vorsaetzlicherSchadenAnstaltsgut
  | anderer
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Satz 2: Pfändbarer Betrag des verwahrten Eigengeldes (seit 1. Jänner 2013): für vorsätzliche Schäden am Anstaltsgut alles, sonst nur, was den geschützten Teil übersteigt.
@key p41/abs3/satz2 -/
def pfaendbarEigengeldCent (tag : Datum) (richtsatzCent verwahrtCent : Nat) (a : Pfandanspruch) : Option Nat :=
  if !seit standP41 tag then none
  else some (match a with
    | .vorsaetzlicherSchadenAnstaltsgut => verwahrtCent
    | .anderer => verwahrtCent - geschuetztesEigengeldCent richtsatzCent verwahrtCent)

/-- § 41 Abs 3 Satz 3: Bei der Entlassung ausfolgen, soweit sich nichts anderes ergibt: veräußert, vernichtet, zurückbehalten oder gepfändet.
@key p41/abs3/satz3 -/
def beiEntlassungAuszufolgen (tag : Datum) (veraeussertOderVernichtet zurueckbehalten gepfaendet : Bool) : Option Folge :=
  if !seit standP41Alt tag then none
  else some <| if veraeussertOderVernichtet || zurueckbehalten || gepfaendet then .ausgeschlossen else .besteht

/-! ## Abs 4: Hinterlegung und Personaldokumente -/

/-- § 41 Abs 4: Gelten die Hinterlegungsregeln des Verwahrnisgesetzes (BGBl. I Nr. 111/2010)? Für Verwahrnisse, die nicht veräußert, vernichtet oder ausgefolgt werden können; Personaldokumente sind nicht zu hinterlegen.
@key p41/abs4/satz1
@key p41/abs4/z2/satz1
@nicht-modelliert p41/abs4/z1: Zuständigkeit des Anstaltsleiters für die Hinterlegung ohne Voraussetzung -/
def hinterlegungNachVerwahrnisgesetz (tag : Datum) (veraeusserbar vernichtbar ausfolgbar personaldokument : Bool) : Option Folge :=
  if !seit standP41 tag then none
  else some <| if personaldokument then .ausgeschlossen
    else if veraeusserbar || vernichtbar || ausfolgbar then .ausgeschlossen else .besteht

/-- Gegenwärtiger Zustand des Verfahrens, dem sich der Verurteilte entziehen wollen könnte. -/
structure Inlandsverfahren where
  /-- Strafverfolgung oder Strafvollstreckung schwebt im Inland. -/
  imInlandAnhaengig : Bool
  /-- Angedrohte Freiheitsstrafe der Tat. -/
  strafdrohung : Strafzeit
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Z 2 Satz 2: Personaldokumente sind nicht auszufolgen, wenn und solange Tatsachen die Annahme rechtfertigen, dass der Verurteilte damit einem im Inland schwebenden Verfahren wegen einer mit mehr als sechs Monaten
Freiheitsstrafe bedrohten Tat entgehen will.
@key p41/abs4/z2/satz2 -/
def personaldokumentNichtAuszufolgen (tag : Datum) (tatsachenRechtfertigenEntziehungsabsicht : Wertung) (v : Inlandsverfahren) : Option Folge :=
  if !seit standP41Alt tag then none
  else some (Folge.wenn (Wertung.und tatsachenRechtfertigenEntziehungsabsicht (Wertung.ofBool (v.imInlandAnhaengig && v.strafdrohung.uebersteigt 6))))

/-! ## Sätze -/

/-- Grenztage der Strafzeit: genau drei Monate reichen nicht, drei Monate und ein Tag schon; beim nachträglichen Erkennen zählt die Strafzeit nicht. -/
theorem stvgEmpfaengerStrafzeitGrenzen :
    empfaengerAuffordern ⟨2026, 11, 1⟩ (.beiEntlassungNichtBenoetigt .ja { monate := 3 }) = some .ausgeschlossen
      ∧ empfaengerAuffordern ⟨2026, 11, 1⟩ (.beiEntlassungNichtBenoetigt .ja { monate := 3, tage := 1 }) = some .besteht
      ∧ empfaengerAuffordern ⟨2026, 11, 1⟩ (.beiEntlassungNichtBenoetigt .nein { monate := 12 }) = some .ausgeschlossen
      ∧ empfaengerAuffordern ⟨2026, 11, 1⟩ (.nachtraeglichZurueckzuweisen .ja) = some .besteht
      ∧ empfaengerAuffordern ⟨2026, 11, 1⟩ (.nachtraeglichZurueckzuweisen .nein) = some .ausgeschlossen
      ∧ auslaendischesGeldUmzuwechseln ⟨2026, 11, 1⟩ true { monate := 3 } = some .ausgeschlossen
      ∧ auslaendischesGeldUmzuwechseln ⟨2026, 11, 1⟩ true { monate := 4 } = some .besteht
      ∧ auslaendischesGeldUmzuwechseln ⟨2026, 11, 1⟩ false { monate := 40 } = some .ausgeschlossen := by decide

/-- Zurückweisung und Verwertung. -/
theorem stvgZurueckweisungUndVerwertung :
    zurueckzuweisen ⟨2026, 11, 1⟩ .ja .nein false = some .besteht ∧ zurueckzuweisen ⟨2026, 11, 1⟩ .nein .ja false = some .besteht
      ∧ zurueckzuweisen ⟨2026, 11, 1⟩ .nein .ja true = some .ausgeschlossen
      ∧ zurueckzuweisen ⟨2026, 11, 1⟩ .nein .nein false = some .ausgeschlossen ∧ verwertung ⟨2026, 11, 1⟩ true .ja = some .ausfolgungAnEmpfaenger
      ∧ verwertung ⟨2026, 11, 1⟩ false .ja = some .vernichtung ∧ verwertung ⟨2026, 11, 1⟩ false .nein = some .veraeusserungZugunsten
      ∧ verwertung ⟨2026, 11, 1⟩ false .offen = some .offen := by decide

/-- Verfügung: Jedes der drei Rechte anderer hindert; beim Eigengeld zählt der gesetzliche Fall. -/
theorem stvgVerfuegungsGrenzen :
    verfuegbar ⟨2026, 11, 1⟩ false false .nein .nein .nein = some .besteht ∧ verfuegbar ⟨2026, 11, 1⟩ true false .nein .nein .nein = some .ausgeschlossen
      ∧ verfuegbar ⟨2026, 11, 1⟩ true true .nein .nein .nein = some .besteht ∧ verfuegbar ⟨2026, 11, 1⟩ false false .ja .nein .nein = some .ausgeschlossen
      ∧ verfuegbar ⟨2026, 11, 1⟩ false false .nein .ja .nein = some .ausgeschlossen ∧ verfuegbar ⟨2026, 11, 1⟩ false false .nein .nein .ja = some .ausgeschlossen
      ∧ beiEntlassungAuszufolgen ⟨2026, 11, 1⟩ false false false = some .besteht ∧ beiEntlassungAuszufolgen ⟨2026, 11, 1⟩ true false false = some .ausgeschlossen
      ∧ beiEntlassungAuszufolgen ⟨2026, 11, 1⟩ false true false = some .ausgeschlossen ∧ beiEntlassungAuszufolgen ⟨2026, 11, 1⟩ false false true = some .ausgeschlossen := by decide

/-- § 41 Abs 3 Satz 2: Bei einem Richtsatz von 1 308,39 Euro bleiben 1 308 Euro unpfändbar; nur der Überschuss haftet anderen Ansprüchen, vorsätzlichen Schäden alles. -/
theorem stvgEigengeldPfaendungsgrenze :
    pfaendbarEigengeldCent ⟨2026, 11, 1⟩ 130839 130800 .anderer = some 0 ∧ pfaendbarEigengeldCent ⟨2026, 11, 1⟩ 130839 130801 .anderer = some 1
      ∧ pfaendbarEigengeldCent ⟨2026, 11, 1⟩ 130839 50000 .anderer = some 0
      ∧ pfaendbarEigengeldCent ⟨2026, 11, 1⟩ 130839 50000 .vorsaetzlicherSchadenAnstaltsgut = some 50000
      ∧ pfaendbarEigengeldCent ⟨2012, 12, 31⟩ 130839 200000 .anderer = none := by decide

/-- Personaldokumente und Hinterlegung. -/
theorem stvgPersonaldokumentGrenzen :
    personaldokumentNichtAuszufolgen ⟨2026, 11, 1⟩ .ja { imInlandAnhaengig := true, strafdrohung := { monate := 6 } } = some .ausgeschlossen
      ∧ personaldokumentNichtAuszufolgen ⟨2026, 11, 1⟩ .ja { imInlandAnhaengig := true, strafdrohung := { monate := 6, tage := 1 } } = some .besteht
      ∧ personaldokumentNichtAuszufolgen ⟨2026, 11, 1⟩ .ja { imInlandAnhaengig := false, strafdrohung := { monate := 60 } } = some .ausgeschlossen
      ∧ personaldokumentNichtAuszufolgen ⟨2026, 11, 1⟩ .nein { imInlandAnhaengig := true, strafdrohung := { monate := 60 } } = some .ausgeschlossen
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2026, 11, 1⟩ false false false false = some .besteht
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2026, 11, 1⟩ true false false false = some .ausgeschlossen
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2026, 11, 1⟩ false true false false = some .ausgeschlossen
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2026, 11, 1⟩ false false true false = some .ausgeschlossen
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2026, 11, 1⟩ false false false true = some .ausgeschlossen := by decide

/-- Grenztag 1. Jänner 2013 des Pfändungsschutzes; der Richtsatz wird abgerundet, das Guthaben nicht. -/
theorem stvgPfaendungStichtag :
    pfaendbarEigengeldCent ⟨2013, 1, 1⟩ 130050 200000 .anderer = some 70000
      ∧ pfaendbarEigengeldCent ⟨2012, 12, 31⟩ 130050 200000 .anderer = none := by
  decide

/-- Die Stände 1994, 2010 und 2013: am Tag davor keine Antwort. -/
theorem stvgVerwahrnisseStichtage :
    empfaengerAuffordern ⟨1994, 1, 1⟩ (.nachtraeglichZurueckzuweisen .ja) = some .besteht
      ∧ empfaengerAuffordern ⟨1993, 12, 31⟩ (.nachtraeglichZurueckzuweisen .ja) = none
      ∧ verwertung ⟨1994, 1, 1⟩ true .ja = some .ausfolgungAnEmpfaenger ∧ verwertung ⟨1993, 12, 31⟩ true .ja = none
      ∧ auslaendischesGeldUmzuwechseln ⟨1994, 1, 1⟩ true { monate := 4 } = some .besteht
      ∧ auslaendischesGeldUmzuwechseln ⟨1993, 12, 31⟩ true { monate := 4 } = none
      ∧ verfuegbar ⟨1994, 1, 1⟩ false false .nein .nein .nein = some .besteht ∧ verfuegbar ⟨1993, 12, 31⟩ false false .nein .nein .nein = none
      ∧ beiEntlassungAuszufolgen ⟨1994, 1, 1⟩ false false false = some .besteht ∧ beiEntlassungAuszufolgen ⟨1993, 12, 31⟩ false false false = none
      ∧ personaldokumentNichtAuszufolgen ⟨1994, 1, 1⟩ .ja { imInlandAnhaengig := true, strafdrohung := { monate := 60 } } = some .besteht
      ∧ personaldokumentNichtAuszufolgen ⟨1993, 12, 31⟩ .ja { imInlandAnhaengig := true, strafdrohung := { monate := 60 } } = none
      ∧ zurueckzuweisen ⟨2010, 1, 1⟩ .ja .nein false = some .besteht ∧ zurueckzuweisen ⟨2009, 12, 31⟩ .ja .nein false = none
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2013, 1, 1⟩ false false false false = some .besteht
      ∧ hinterlegungNachVerwahrnisgesetz ⟨2012, 12, 31⟩ false false false false = none := by
  decide

end AustrianLawLean.StVG.Verwahrnisse
