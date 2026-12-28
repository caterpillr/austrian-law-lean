import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Kran, Hebebühne, Stapler und Tor prüfen lassen (§ 37 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 37 (`NOR40026128`).

Dazu aus der Arbeitsmittelverordnung (BGBl. II Nr. 164/2000): § 7 (`NOR40116545`), § 8 (`NOR40116546`), § 9 (`NOR40008125`), § 10 (`NOR40035120`), § 11 (`NOR40116547`).

Dazu aus der Elektroschutzverordnung 2012 (BGBl. II Nr. 33/2012): § 9 (`NOR40136098`).

* **Vor dem ersten Einsatz:** Manche Arbeitsmittel brauchen eine Abnahmeprüfung, etwa Krane (außer Mobilkranen und Turmdrehkranen), Fahrzeughebebühnen und kraftbetriebene Tore.
* **An jedem neuen Einsatzort:** Ein Kran, der an wechselnden Orten steht, ist nach jedem Aufstellen zu prüfen, bevor damit gearbeitet wird. Für einen fest eingebauten Kran gilt das nicht.
* **Danach jedes Jahr:** mindestens einmal im Kalenderjahr, längstens im Abstand von 15 Monaten. Das gilt auch für Hubstapler, für die es keine Prüfpflicht nach dem Kraftfahrgesetz gibt.
* **Nach einem Vorfall:** Ist etwa die Last abgestürzt oder das Gerät umgefallen, muss es vor der nächsten Benutzung geprüft werden. Das gilt auch nach einer größeren Reparatur oder einem wesentlichen Umbau.
* **Mängel:** Erst reparieren, dann benutzen. Bei der jährlichen Prüfung kann der Prüfer die Benutzung vorher schriftlich erlauben. Dann müssen die Beschäftigten von den Mängeln wissen.
* **Prüfbefund:** aufheben, bis das Gerät ausgeschieden wird.
* **Wer prüft:** Die Abnahme und die Prüfung nach einem Vorfall dürfen nur Leute von außen machen, die die Verordnung nennt. Bei der jährlichen Prüfung genügen bei vielen Geräten eigene fachkundige Leute.
* **Elektrische Geräte:** Bohrmaschine und Ähnliches stehen nicht auf der Liste. Manche brauchen aber eine eigene elektrische Prüfung, meist längstens alle fünf Jahre (§ 9 der Elektroschutzverordnung).
* **Seit wann:** § 37 gilt in dieser Fassung seit 1. Jänner 2002. Das Modell beschreibt die Verordnungen, wie sie am 28. Dezember 2026 gelten. Frühere Zeiten sind nicht geprüft, auch nicht, ob Fristen im Jahr 2020 verlängert waren.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §37`. Der eine Treffer beim VwGH betrifft das Verfahren, nicht die Prüfpflicht.

## Zweifel

* **Welche Geräte:** Das Modell nennt nur häufige Beispiele aus den Listen der Verordnung. Fehlt ein Gerät hier, kann es trotzdem prüfpflichtig sein. Aufzüge und Druckgeräte haben eigene Vorschriften.
* **Geräte, die nicht auf der Liste stehen:** § 37 Abs 2 verlangt regelmäßige Prüfungen auch bei Arbeitsmitteln, die so geschädigt werden können, dass Gefahr entsteht. Ob die Liste der Verordnung abschließend sagt, welche das sind, ist `offen`.
* **Stapler mit Prüfpflicht nach dem Kraftfahrgesetz:** Die Verordnung nimmt solche Fahrzeuge bei den selbstfahrenden Arbeitsmitteln aus (§ 8 Abs 1 Z 14). Ein Stapler hebt aber auch Lasten (Z 2). Ob die jährliche Prüfung trotzdem nötig ist, ist `offen`. Sicher nötig ist sie, wenn sich der Fahrerplatz mithebt (Z 17).
* **Letzter Tag an einem Wochenende oder Feiertag:** Ob dann der nächste Werktag genügt, sagt die Verordnung nicht (`offen`). Im nächsten Kalenderjahr ist es jedenfalls zu spät.
* **Neuer Einsatzort:** § 10 der Verordnung nennt neben Kranen auch „sonstige“ kraftbetriebene Geräte zum Heben von Lasten. Ob Hebebühne, Ladebordwand und Stapler dazugehören, wenn sie den Ort wechseln, ist `offen`.
* **Mehr als 15 Monate nicht benutzt:** Dann genügt die Prüfung vor der nächsten Verwendung (§ 8 Abs 7 der Verordnung).
* **Wer Stapler prüfen darf:** Für Stapler mit mithebendem Fahrerplatz (Z 17) lässt § 8 Abs 3 der Verordnung andere fachkundige Leute nicht ausdrücklich zu, für Geräte zum Heben von Lasten (Z 2) schon. Das ist `offen`. Ob für den gewöhnlichen Stapler die Regel gilt, dass jedes vierte Jahr jemand von außen kommt, ebenfalls.
* **Arbeitskorb am Kran, Tür in einem Fahrzeug:** Dafür gibt es eigene Regeln, wer prüfen darf (§ 8 Abs 5, § 10 Abs 4 der Verordnung). Sie sind nicht modelliert.
* **Elektrische Prüfung in Büro und Handel:** Für wenig belastete Anlagen sind es zehn Jahre. Ob das auch für bewegliche Geräte gilt, sagt die Verordnung nicht klar. Das Modell nennt für Geräte fünf Jahre.
* **Elektrische Prüfung auf Baustellen:** § 9 Abs 1 nennt für Geräte mit Schutzleiter nur Arbeitsstätten, Abs 2 regelt aber einen Abstand für Baustellen. Ob Geräte dort zu prüfen sind, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p37/abs5: Prüfplan. Nach § 11 Abs 4 der Verordnung ist er nur für bestimmte Hebegeräte zu erstellen.
* @nicht-modelliert 10008910/p37/abs6/satz1: Der Prüfer hält das Ergebnis schriftlich fest.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 37 ASchG, §§ 7 bis 11 Arbeitsmittelverordnung, § 9 Elektroschutzverordnung: jährliche Prüfung von Kran, Hebebühne, Stapler und Tor, Benutzung trotz Mängeln | `pruefung_bis_jahresende`, `nach_vorfall_nicht_selbst_pruefen`, `mangel_mit_erlaubnis_des_pruefers`

namespace AustrianLawLean.ASchG.ArbeitsmittelPruefung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Häufige Geräte aus den Listen der §§ 7 und 8 der Verordnung. -/
inductive Geraet where
  /-- Kran oder Ladekran auf einem Fahrzeug, aber kein Mobilkran und kein Turmdrehkran. -/
  | kran
  /-- Fahrzeugkran (Mobilkran), auch auf Schienen. -/
  | mobilkran
  | turmdrehkran
  | fahrzeughebebuehne
  | ladebordwand
  /-- Tür oder Tor mit Antrieb. -/
  | kraftbetriebenesTor
  /-- Tor ohne Antrieb, das sich nach oben öffnet. `flaeche`: Torblatt in Quadratmetern. -/
  | torNachOben (flaeche : Nat)
  /-- Hubstapler. `kfgPruefpflicht`: Für ihn besteht eine Prüfpflicht nach dem Kraftfahrgesetz. `fahrerplatzHebtMit`: Der Fahrerplatz wird mit der Last angehoben. -/
  | hubstapler (kfgPruefpflicht fahrerplatzHebtMit : Bool)
  /-- Anderes selbstfahrendes Arbeitsmittel, das keine Lasten und keine Menschen hebt, etwa eine Kehrmaschine. -/
  | selbstfahrend (kfgPruefpflicht : Bool)
  /-- Haken, Ketten, Seile und Gurte zum Heben. -/
  | anschlagmittel
  | bolzensetzgeraet
  /-- Bohrmaschine, Handkreissäge, gewöhnliche Leiter und Ähnliches. -/
  | handwerkzeug
  deriving DecidableEq, Repr

/-- § 37 Abs 1 mit § 7 Abs 1 der Verordnung: Verlangt die Liste der Verordnung vor der ersten Inbetriebnahme eine Abnahmeprüfung?
    * @key 10008910/p37/abs1 -/
def abnahmepruefung : Geraet → Bool
  | .kran | .fahrzeughebebuehne | .ladebordwand | .kraftbetriebenesTor => true
  | .torNachOben flaeche => 10 < flaeche
  | _ => false

/-- § 37 Abs 1 mit § 10 Abs 1 der Verordnung: Muss das Gerät nach jedem Aufstellen an einem neuen Einsatzort geprüft werden, bevor es verwendet wird? `wechselnderOrt`: Es wird ortsveränderlich eingesetzt, also nicht fest an einem Platz.
    * @key 10008910/p37/abs1 -/
def pruefungNachAufstellung (g : Geraet) (wechselnderOrt : Wertung) : Wertung :=
  match g with
  | .kran | .mobilkran | .turmdrehkran => wechselnderOrt
  | .fahrzeughebebuehne | .ladebordwand | .hubstapler _ _ => Wertung.und wechselnderOrt .offen
  | _ => .nein

/-- § 37 Abs 2 mit § 8 Abs 1 der Verordnung: Steht das Gerät auf der Liste für die jährliche Prüfung? `nein` heißt nur, dass die Liste es nicht nennt.
    * @key 10008910/p37/abs2/satz1 -/
def jaehrlichePruefung : Geraet → Wertung
  | .torNachOben flaeche => Wertung.ofBool (10 < flaeche)
  | .hubstapler kfgPruefpflicht fahrerplatzHebtMit => if kfgPruefpflicht && !fahrerplatzHebtMit then .offen else .ja
  | .selbstfahrend kfgPruefpflicht => Wertung.ofBool (!kfgPruefpflicht)
  | .handwerkzeug => .nein
  | _ => .ja

/-- § 37 Abs 2: Sind überhaupt regelmäßige Prüfungen nötig? `kannGefaehrlichWerden`: Das Gerät ist Belastungen ausgesetzt, durch die Mängel entstehen können, die Beschäftigte gefährden (Satz 2). Steht es dann nicht auf der Liste, ist das `offen`.
    * @key 10008910/p37/abs2/satz2 -/
def regelmaessigePruefung (g : Geraet) (kannGefaehrlichWerden : Wertung) : Wertung :=
  Wertung.oder (jaehrlichePruefung g) (Wertung.und kannGefaehrlichWerden .offen)

/-- § 37 Abs 3 mit § 9 Abs 1 der Verordnung: Muss das Gerät nach einem Vorfall geprüft werden? `kannGefaehrlichWerden`: wie bei `regelmaessigePruefung`. `vorfallKannSchaden`: Der Vorfall kann der Sicherheit des Geräts geschadet haben, etwa Absturz der Last, Umstürzen, Zusammenstoß, Überlastung, Brand, wesentlicher Umbau oder größere Reparatur.
    * @key 10008910/p37/abs3 -/
def pruefungNachVorfall (g : Geraet) (kannGefaehrlichWerden vorfallKannSchaden : Wertung) : Wertung :=
  Wertung.und (regelmaessigePruefung g kannGefaehrlichWerden) vorfallKannSchaden

/-- § 8 Abs 1 der Verordnung: letzter Tag für die nächste jährliche Prüfung. Sie muss im nächsten Kalenderjahr sein und spätestens 15 Monate nach der letzten. -/
def naechstePruefungBis (letzte : Datum) : Datum :=
  let nachMonaten := letzte.plusMonate 15
  let jahresende : Datum := ⟨letzte.jahr + 1, 12, 31⟩
  if nachMonaten.le jahresende then nachMonaten else jahresende

/-- § 8 Abs 1 der Verordnung: Ist die nächste jährliche Prüfung an diesem Tag noch rechtzeitig? Endet die Frist an einem freien Tag, sind die Tage danach bis zum nächsten Werktag `offen`, aber nur im selben Kalenderjahr. -/
def rechtzeitigGeprueft (letzte geprueft : Datum) : Wertung :=
  if letzte.jahr + 1 < geprueft.jahr then .nein
  else Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (naechstePruefungBis letzte) geprueft

/-- Wo ein ortsveränderliches elektrisches Gerät verwendet wird. -/
inductive Ort where
  | arbeitsstaette
  | baustelle
  /-- Bergbau oder Untertagebau. -/
  | bergbau
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 2 und 3 der Elektroschutzverordnung: Braucht ein ortsveränderliches elektrisches Gerät eine wiederkehrende elektrische Prüfung? `schutzklasseI`: Es hat einen Schutzleiter. `nurGeschuetzteSteckdosen`: Nach der Gefahrenermittlung wird es nur an Steckdosen betrieben, die § 5 Z 1 der Verordnung entsprechen. Im Bergbau spielt beides keine Rolle. -/
def elektrischePruefung (ort : Ort) (schutzklasseI nurGeschuetzteSteckdosen : Bool) : Wertung :=
  match ort with
  | .bergbau => .ja
  | .arbeitsstaette => Wertung.ofBool (schutzklasseI && !nurGeschuetzteSteckdosen)
  | .baustelle => .offen

/-- Lage nach § 9 Abs 2 und 3 der Elektroschutzverordnung. -/
inductive Beanspruchung where
  | gewoehnlich
  /-- Fest installierte Anlage mit geringer Belastung, etwa in Büro oder Handel, ohne schädliche Einflüsse wie Nässe oder Staub. -/
  | anlageGeringBelastet
  /-- Explosionsgefährdeter Bereich oder explosionsgefährliche Stoffe. `aussergewoehnlich`: zusätzlich etwa Nässe, Hitze oder Staub. -/
  | explosionsgefahr (aussergewoehnlich : Bool)
  /-- Baustelle, Steinbruch oder Aufbereitung von Gestein über Tage. -/
  | baustelleOderSteinbruch
  /-- Untertagebau und Bergbau unter Tage. -/
  | unterTage
  /-- Die Behörde schreibt wegen Nässe, Hitze, Säure, Witterung oder Staub kürzere Abstände vor. `mehrere`: Mehrere dieser Einflüsse treffen zusammen. -/
  | behoerdeVerkuerzt (mehrere : Bool)
  deriving DecidableEq, Repr

/-- § 9 Abs 2 und 3 der Elektroschutzverordnung: Wie viele Monate dürfen zwischen zwei elektrischen Prüfungen höchstens liegen? Bei `behoerdeVerkuerzt` kann die Behörde auch weniger festlegen. -/
def elektrischMonate : Beanspruchung → Nat
  | .gewoehnlich => 60
  | .anlageGeringBelastet => 120
  | .explosionsgefahr aussergewoehnlich => if aussergewoehnlich then 12 else 36
  | .baustelleOderSteinbruch => 12
  | .unterTage => 6
  | .behoerdeVerkuerzt mehrere => if mehrere then 12 else 36

/-- Ergebnis der letzten nötigen Prüfung. -/
inductive Befund where
  | nichtGeprueft
  | inOrdnung
  /-- Mängel, noch nicht behoben. `jaehrliche`: Es war eine wiederkehrende Prüfung. `schriftlichErlaubt`: Der Prüfer hat im Befund festgehalten, dass das Gerät vor der Reparatur benutzt werden darf. `informiert`: Die betroffenen Beschäftigten kennen die Mängel. -/
  | maengel (jaehrliche schriftlichErlaubt informiert : Bool)
  | maengelBehoben
  deriving DecidableEq, Repr

/-- § 37 Abs 7 und 8: Darf das prüfpflichtige Gerät benutzt werden?
    * @key 10008910/p37/abs7
    * @key 10008910/p37/abs8 -/
def benutzbar : Befund → Bool
  | .nichtGeprueft => false
  | .maengel jaehrliche schriftlichErlaubt informiert => jaehrliche && schriftlichErlaubt && informiert
  | _ => true

/-- Welche Prüfung ansteht. -/
inductive Pruefung where
  /-- `kleinerKran`: Tragfähigkeit unter 50 kN und Lastmoment unter 100 kNm, sonst ohne Bedeutung. -/
  | abnahme (kleinerKran : Bool)
  /-- `vonAussenFaellig`: In den drei vorigen Jahren haben jedes Jahr nur Betriebsangehörige geprüft. Dann muss heuer eine Person nach § 7 Abs 3 oder 4 der Verordnung kommen (§ 8 Abs 4). Bei einem Gerät, das erst ein oder zwei Jahre im Betrieb ist, ist das noch nicht der Fall. -/
  | jaehrlich (vonAussenFaellig : Bool)
  | nachVorfall
  /-- Nach dem Aufstellen an einem neuen Ort, ohne Arbeitskorb. -/
  | nachAufstellung
  deriving DecidableEq, Repr

/-- Wer prüfen soll. -/
inductive Pruefer where
  /-- Ziviltechniker, zugelassene oder akkreditierte Prüfstelle oder Ingenieurbüro (§ 7 Abs 3 der Verordnung). -/
  | pruefstelle
  /-- Inspektionsstelle für überwachungsbedürftige Hebeanlagen (§ 7 Abs 4 der Verordnung). -/
  | hebeanlagenInspektion
  /-- Andere Fachkundige von außen, etwa eine Servicefirma. -/
  | fremdfirma
  | betriebsangehoerig
  deriving DecidableEq, Repr

/-- § 37 Abs 4 mit §§ 7 bis 10 der Verordnung: Darf diese Person prüfen? Geeignet und fachkundig muss sie immer sein. Verlangt die Verordnung diese Prüfung für das Gerät nicht, regelt sie auch nicht, wer prüft (`offen`).
    * @key 10008910/p37/abs4 -/
def darfPruefen (geeignetFachkundig : Bool) (g : Geraet) (art : Pruefung) (wer : Pruefer) : Wertung :=
  if !geeignetFachkundig then .nein else match art, wer with
  | .abnahme kleinerKran, wer =>
    if !abnahmepruefung g then .offen
    else Wertung.ofBool (wer = .pruefstelle ∨ (wer = .hebeanlagenInspektion ∧ (g ≠ .kran ∨ kleinerKran)))
  | .nachVorfall, wer =>
    if jaehrlichePruefung g = .nein then .offen
    else Wertung.ofBool (wer = .pruefstelle ∨ (wer = .hebeanlagenInspektion ∧ g ∉ [Geraet.kran, .mobilkran, .turmdrehkran, .fahrzeughebebuehne]))
  | .jaehrlich _, .pruefstelle | .jaehrlich _, .hebeanlagenInspektion => if jaehrlichePruefung g = .nein then .offen else .ja
  | .jaehrlich vonAussenFaellig, wer =>
    if jaehrlichePruefung g = .nein then .offen
    else match g with
      | .hubstapler _ true => .offen
      | .hubstapler _ false => if wer = .fremdfirma ∨ !vonAussenFaellig then .ja else .offen
      | .kran | .mobilkran | .turmdrehkran | .fahrzeughebebuehne | .kraftbetriebenesTor => Wertung.ofBool (wer = .fremdfirma ∨ !vonAussenFaellig)
      | _ => .ja
  | .nachAufstellung, _ => if pruefungNachAufstellung g .ja = .nein then .offen else .ja

/-- § 37 Abs 6 Satz 2 und 3 mit § 11 Abs 3 und 3a der Verordnung: Sind die Prüfbefunde richtig verwahrt? `alleAufgehoben`: Alle Befunde sind noch da. `amEinsatzort`: Befunde oder Kopien liegen dort. `nurJaehrlicheMitPlakette`: Für das Gerät sind nur jährliche Prüfungen nötig, und es trägt eine Prüfplakette mit den vorgeschriebenen Angaben.
    * @key 10008910/p37/abs6/satz2
    * @key 10008910/p37/abs6/satz3 -/
def befundeOk (ausgeschieden alleAufgehoben amEinsatzort nurJaehrlicheMitPlakette : Bool) : Bool :=
  ausgeschieden || (alleAufgehoben && (amEinsatzort || nurJaehrlicheMitPlakette))

/-- **Vor dem ersten Einsatz:** Hebebühne, Ladebordwand und elektrisches Tor brauchen eine Abnahmeprüfung, ein Stapler nicht. -/
theorem abnahme_vor_erstem_einsatz :
    abnahmepruefung .kran = true ∧ abnahmepruefung .fahrzeughebebuehne = true ∧ abnahmepruefung .ladebordwand = true ∧ abnahmepruefung .kraftbetriebenesTor = true ∧
    abnahmepruefung (.torNachOben 10) = false ∧ abnahmepruefung (.torNachOben 11) = true ∧ abnahmepruefung .mobilkran = false ∧ abnahmepruefung .turmdrehkran = false ∧ abnahmepruefung (.hubstapler false false) = false ∧ abnahmepruefung (.selbstfahrend false) = false ∧
    abnahmepruefung .anschlagmittel = false ∧ abnahmepruefung .bolzensetzgeraet = false ∧ abnahmepruefung .handwerkzeug = false := by decide

/-- **Neuer Einsatzort:** Ein Kran, der den Ort wechselt, ist nach jedem Aufstellen zu prüfen, ein fest eingebauter Hallenkran nicht. Bei Hebebühne, Ladebordwand und Stapler mit wechselndem Ort ist das offen. -/
theorem kran_nach_jedem_aufstellen :
    pruefungNachAufstellung .kran .ja = .ja ∧ pruefungNachAufstellung .kran .nein = .nein ∧ pruefungNachAufstellung .mobilkran .ja = .ja ∧ pruefungNachAufstellung .turmdrehkran .ja = .ja ∧ pruefungNachAufstellung .fahrzeughebebuehne .ja = .offen ∧
    pruefungNachAufstellung .fahrzeughebebuehne .nein = .nein ∧ pruefungNachAufstellung .ladebordwand .ja = .offen ∧ pruefungNachAufstellung (.hubstapler false false) .ja = .offen ∧ pruefungNachAufstellung .kraftbetriebenesTor .ja = .nein ∧ pruefungNachAufstellung .handwerkzeug .ja = .nein := by decide

/-- **Jedes Jahr:** Kran, Hebebühne, Tor, Stapler und Hebeketten sind jährlich zu prüfen, eine Bohrmaschine nach dieser Liste nicht. Offen ist es bei einem Stapler, den schon das Kraftfahrgesetz prüfen lässt. -/
theorem stapler_und_tor_jaehrlich :
    jaehrlichePruefung .kran = .ja ∧ jaehrlichePruefung .mobilkran = .ja ∧ jaehrlichePruefung .turmdrehkran = .ja ∧ jaehrlichePruefung .fahrzeughebebuehne = .ja ∧ jaehrlichePruefung .ladebordwand = .ja ∧
    jaehrlichePruefung .kraftbetriebenesTor = .ja ∧ jaehrlichePruefung (.torNachOben 10) = .nein ∧ jaehrlichePruefung (.torNachOben 11) = .ja ∧ jaehrlichePruefung (.hubstapler false false) = .ja ∧
    jaehrlichePruefung (.hubstapler true false) = .offen ∧ jaehrlichePruefung (.hubstapler true true) = .ja ∧ jaehrlichePruefung (.selbstfahrend false) = .ja ∧
    jaehrlichePruefung (.selbstfahrend true) = .nein ∧ jaehrlichePruefung .anschlagmittel = .ja ∧ jaehrlichePruefung .bolzensetzgeraet = .ja ∧ jaehrlichePruefung .handwerkzeug = .nein := by decide

/-- **Nicht auf der Liste:** Kann ein Handwerkzeug durch die Belastung gefährlich werden, ist offen, ob es regelmäßig zu prüfen ist. Dass es auf der Liste fehlt, genügt nicht als Entwarnung. -/
theorem nicht_auf_der_liste_offen :
    regelmaessigePruefung .handwerkzeug .ja = .offen ∧ regelmaessigePruefung .handwerkzeug .nein = .nein ∧ regelmaessigePruefung (.selbstfahrend true) .ja = .offen ∧ regelmaessigePruefung .kran .nein = .ja := by decide

/-- **Nach einem Vorfall:** Ist ein Kran umgestürzt, muss er geprüft werden, auch wenn die jährliche Prüfung noch nicht fällig ist. -/
theorem nach_umsturz_pruefen :
    pruefungNachVorfall .kran .ja .ja = .ja ∧ pruefungNachVorfall .kran .ja .nein = .nein ∧ pruefungNachVorfall .kran .nein .offen = .offen ∧ pruefungNachVorfall .handwerkzeug .nein .ja = .nein ∧
    pruefungNachVorfall .handwerkzeug .ja .ja = .offen ∧ pruefungNachVorfall .mobilkran .nein .ja = .ja ∧ pruefungNachVorfall .ladebordwand .nein .ja = .ja := by decide

/-- **15 Monate, aber nicht über das Jahr hinaus:** Nach einer Prüfung am 10. März 2026 ist die nächste bis 10. Juni 2027 nötig. Nach einer Prüfung am 5. November 2026 nicht erst im Februar 2028, sondern bis 31. Dezember 2027. -/
theorem pruefung_bis_jahresende :
    naechstePruefungBis ⟨2026, 3, 10⟩ = ⟨2027, 6, 10⟩ ∧ naechstePruefungBis ⟨2026, 11, 5⟩ = ⟨2027, 12, 31⟩ ∧ naechstePruefungBis ⟨2026, 9, 30⟩ = ⟨2027, 12, 30⟩ ∧ naechstePruefungBis ⟨2026, 10, 1⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

/-- **Ende am Wochenende:** Nach einer Prüfung am 13. März 2026 ist der letzte Tag Sonntag, der 13. Juni 2027. Am Montag ist es offen, am Dienstag zu spät. Endet die Frist am Sonntag, dem 31. Dezember 2028, genügt der 2. Jänner 2029 nicht. -/
theorem pruefung_am_wochenende_faellig :
    rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 13⟩ = .ja ∧ rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 14⟩ = .offen ∧ rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 15⟩ = .nein ∧
    rechtzeitigGeprueft ⟨2027, 11, 5⟩ ⟨2028, 12, 31⟩ = .ja ∧ rechtzeitigGeprueft ⟨2027, 11, 5⟩ ⟨2029, 1, 2⟩ = .nein := by decide +kernel

/-- **Elektrische Prüfung:** Ein Gerät mit Schutzleiter braucht sie, außer es hängt nur an besonders geschützten Steckdosen. Im Bergbau braucht sie jedes Gerät, auf Baustellen ist es offen. -/
theorem elektrische_pruefung_mit_schutzleiter :
    elektrischePruefung .arbeitsstaette true false = .ja ∧ elektrischePruefung .arbeitsstaette true true = .nein ∧ elektrischePruefung .arbeitsstaette false false = .nein ∧
    elektrischePruefung .bergbau false true = .ja ∧ elektrischePruefung .baustelle true false = .offen := by decide

/-- **Wie oft elektrisch prüfen:** höchstens alle fünf Jahre, bei wenig belasteten Anlagen zehn, bei Explosionsgefahr drei, auf Baustellen ein Jahr und unter Tage ein halbes. -/
theorem elektrische_pruefung_alle_fuenf_jahre :
    elektrischMonate .gewoehnlich = 5 * 12 ∧ elektrischMonate .anlageGeringBelastet = 10 * 12 ∧ elektrischMonate (.explosionsgefahr false) = 3 * 12 ∧ elektrischMonate (.explosionsgefahr true) = 12 ∧
    elektrischMonate .baustelleOderSteinbruch = 12 ∧ elektrischMonate .unterTage = 6 ∧ elektrischMonate (.behoerdeVerkuerzt false) = 3 * 12 ∧ elektrischMonate (.behoerdeVerkuerzt true) = 12 := by decide

/-- **Ohne Prüfung nicht benutzen:** Erst prüfen, dann arbeiten. Mängel sind vorher zu beheben. -/
theorem ohne_pruefung_nicht_benutzen :
    benutzbar .nichtGeprueft = false ∧ benutzbar .inOrdnung = true ∧ benutzbar (.maengel false true true) = false ∧ benutzbar .maengelBehoben = true := by decide

/-- **Ausnahme bei der jährlichen Prüfung:** Der Prüfer kann die Benutzung vor der Reparatur schriftlich erlauben. Ohne Information der Beschäftigten gilt das nicht. -/
theorem mangel_mit_erlaubnis_des_pruefers :
    benutzbar (.maengel true true true) = true ∧ benutzbar (.maengel true false true) = false ∧ benutzbar (.maengel true true false) = false := by decide

/-- **Abnahme nur von außen:** Eine neue Hebebühne darf eine Prüfstelle abnehmen, nicht der eigene Mechaniker und nicht die Servicefirma. -/
theorem abnahme_nur_durch_pruefstelle :
    darfPruefen true .fahrzeughebebuehne (.abnahme false) .pruefstelle = .ja ∧ darfPruefen true .fahrzeughebebuehne (.abnahme false) .hebeanlagenInspektion = .ja ∧
    darfPruefen true .fahrzeughebebuehne (.abnahme false) .betriebsangehoerig = .nein ∧ darfPruefen true .fahrzeughebebuehne (.abnahme false) .fremdfirma = .nein ∧ darfPruefen true .kran (.abnahme false) .hebeanlagenInspektion = .nein ∧
    darfPruefen true .kran (.abnahme true) .hebeanlagenInspektion = .ja ∧ darfPruefen true .kran (.abnahme true) .fremdfirma = .nein ∧ darfPruefen false .kran (.abnahme true) .pruefstelle = .nein ∧ darfPruefen true .mobilkran (.abnahme false) .pruefstelle = .offen := by decide

/-- **Nach einem Vorfall nie selbst prüfen:** Ist ein Kran umgestürzt, muss eine Prüfstelle kommen, auch wenn der Betrieb eigene Fachleute hat. -/
theorem nach_vorfall_nicht_selbst_pruefen :
    darfPruefen true .kran .nachVorfall .betriebsangehoerig = .nein ∧ darfPruefen true .kran .nachVorfall .fremdfirma = .nein ∧ darfPruefen true .kran .nachVorfall .pruefstelle = .ja ∧
    [Geraet.kran, .mobilkran, .turmdrehkran, .fahrzeughebebuehne].map (fun g => darfPruefen true g .nachVorfall .hebeanlagenInspektion) = [.nein, .nein, .nein, .nein] ∧
    [Geraet.ladebordwand, .kraftbetriebenesTor, .hubstapler false false, .anschlagmittel].map (fun g => darfPruefen true g .nachVorfall .hebeanlagenInspektion) = [.ja, .ja, .ja, .ja] ∧
    darfPruefen true .handwerkzeug .nachVorfall .pruefstelle = .offen := by decide

/-- **Jährliche Prüfung im eigenen Betrieb:** Eigene Fachleute dürfen einen Kran oder ein elektrisches Tor prüfen, aber höchstens drei Jahre hintereinander. Im vierten Jahr muss eine Prüfstelle kommen. Ein zwei Jahre alter Mobilkran, den bisher nur der Betrieb geprüft hat, darf also noch einmal intern geprüft werden. Bei Ladebordwand oder Hebekette gilt diese Einschränkung nicht. -/
theorem jaehrlich_auch_eigene_fachleute :
    [Geraet.kran, .mobilkran, .turmdrehkran, .fahrzeughebebuehne, .kraftbetriebenesTor].map (fun g => darfPruefen true g (.jaehrlich false) .betriebsangehoerig) = [.ja, .ja, .ja, .ja, .ja] ∧
    [Geraet.kran, .mobilkran, .turmdrehkran, .fahrzeughebebuehne, .kraftbetriebenesTor].map (fun g => darfPruefen true g (.jaehrlich true) .betriebsangehoerig) = [.nein, .nein, .nein, .nein, .nein] ∧
    darfPruefen true .kran (.jaehrlich true) .fremdfirma = .ja ∧ darfPruefen true .kran (.jaehrlich true) .pruefstelle = .ja ∧ darfPruefen true .kran (.jaehrlich true) .hebeanlagenInspektion = .ja ∧
    darfPruefen true .ladebordwand (.jaehrlich true) .betriebsangehoerig = .ja ∧ darfPruefen true .handwerkzeug (.jaehrlich false) .betriebsangehoerig = .offen ∧ darfPruefen true .handwerkzeug (.jaehrlich false) .pruefstelle = .offen := by decide

/-- **Stapler prüfen:** Eine Servicefirma darf den gewöhnlichen Stapler prüfen. Drei Jahre hintereinander dürfen das auch eigene Fachleute. Offen ist, ob sie es länger allein dürfen und wer den Stapler mit mithebendem Fahrerplatz prüfen darf. -/
theorem wer_den_stapler_prueft :
    darfPruefen true (.hubstapler false false) (.jaehrlich true) .fremdfirma = .ja ∧ darfPruefen true (.hubstapler false false) (.jaehrlich false) .betriebsangehoerig = .ja ∧ darfPruefen true (.hubstapler false false) (.jaehrlich true) .betriebsangehoerig = .offen ∧
    darfPruefen true (.hubstapler false true) (.jaehrlich false) .fremdfirma = .offen ∧ darfPruefen true (.hubstapler false true) (.jaehrlich true) .pruefstelle = .ja := by decide

/-- **Nach dem Aufstellen:** Hier genügt ein eigener fachkundiger Beschäftigter. -/
theorem nach_aufstellung_eigene_fachleute :
    darfPruefen true .kran .nachAufstellung .betriebsangehoerig = .ja ∧ darfPruefen false .kran .nachAufstellung .betriebsangehoerig = .nein ∧ darfPruefen true .kraftbetriebenesTor .nachAufstellung .betriebsangehoerig = .offen := by decide

/-- **Prüfbefunde:** Sie sind aufzuheben, bis das Gerät ausscheidet. Am Einsatzort genügt manchmal eine Prüfplakette. -/
theorem pruefbefund_bis_zum_ausscheiden :
    befundeOk false true true false = true ∧ befundeOk false true false true = true ∧ befundeOk false true false false = false ∧ befundeOk false false true true = false ∧ befundeOk true false false false = true := by decide

end AustrianLawLean.ASchG.ArbeitsmittelPruefung
