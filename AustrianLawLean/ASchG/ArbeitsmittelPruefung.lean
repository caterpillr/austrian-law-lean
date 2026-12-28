import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Kran, Hebebühne, Stapler und Tor prüfen lassen (§ 37 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 37 (`NOR40026128`).

Dazu aus der Arbeitsmittelverordnung (BGBl. II Nr. 164/2000): § 7 (`NOR40116545`), § 8 (`NOR40116546`), § 9 (`NOR40008125`), § 10 (`NOR40035120`), § 11 (`NOR40116547`).

Dazu aus der Elektroschutzverordnung 2012 (BGBl. II Nr. 33/2012): § 9 (`NOR40136098`).

* **Vor dem ersten Einsatz:** Manche Arbeitsmittel brauchen eine Abnahmeprüfung, etwa Fahrzeughebebühnen und kraftbetriebene Tore.
* **An jedem neuen Einsatzort:** Ein Kran ist nach jedem Aufstellen zu prüfen, bevor damit gearbeitet wird.
* **Danach jedes Jahr:** mindestens einmal im Kalenderjahr, längstens im Abstand von 15 Monaten. Das gilt auch für Hubstapler, für die es keine Prüfpflicht nach dem Kraftfahrgesetz gibt.
* **Nach einem Vorfall:** Ist etwa die Last abgestürzt oder das Gerät umgefallen, muss es vor der nächsten Benutzung geprüft werden. Das gilt auch nach einer größeren Reparatur oder einem wesentlichen Umbau.
* **Mängel:** Erst reparieren, dann benutzen. Bei der jährlichen Prüfung kann der Prüfer die Benutzung vorher schriftlich erlauben. Dann müssen die Beschäftigten von den Mängeln wissen.
* **Prüfbefund:** aufheben, bis das Gerät ausgeschieden wird.
* **Elektrische Geräte:** Bohrmaschine und Ähnliches stehen nicht auf der Liste. Manche brauchen aber eine eigene elektrische Prüfung (§ 9 der Elektroschutzverordnung).
* **Seit wann:** § 37 gilt in dieser Fassung seit 1. Jänner 2002. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §37`. Der eine Treffer beim VwGH betrifft das Verfahren, nicht die Prüfpflicht.

## Zweifel

* **Welche Geräte:** Das Modell nennt nur häufige Beispiele aus den Listen der Verordnung. Fehlt ein Gerät hier, kann es trotzdem prüfpflichtig sein. Aufzüge und Druckgeräte haben eigene Vorschriften.
* **Stapler mit Prüfpflicht nach dem Kraftfahrgesetz:** Die Verordnung nimmt solche Fahrzeuge bei den selbstfahrenden Arbeitsmitteln aus (§ 8 Abs 1 Z 14). Ein Stapler hebt aber auch Lasten (Z 2). Ob die jährliche Prüfung trotzdem nötig ist, ist `offen`. Sicher nötig ist sie, wenn sich der Fahrerplatz mithebt (Z 17).
* **Letzter Tag an einem Wochenende oder Feiertag:** Ob dann der nächste Werktag genügt, sagt die Verordnung nicht (`offen`). Im nächsten Kalenderjahr ist es jedenfalls zu spät.
* **Neuer Einsatzort:** Bei anderen Geräten zum Heben kommt es darauf an, ob sie wechselnd aufgestellt werden (§ 10 der Verordnung). Das ist hier `offen`.
* **Mehr als 15 Monate nicht benutzt:** Dann genügt die Prüfung vor der nächsten Verwendung (§ 8 Abs 7 der Verordnung).
* **Wer prüfen darf:** Das hängt vom Gerät ab. Manches dürfen eigene fachkundige Leute prüfen, bei einigen Geräten muss dann mindestens jedes vierte Jahr jemand von außen kommen (§ 8 Abs 3 und 4 der Verordnung).

## Nicht modelliert

* @nicht-modelliert 10008910/p37/abs5: Prüfplan. Nach § 11 Abs 4 der Verordnung ist er nur für bestimmte Hebegeräte zu erstellen.
* @nicht-modelliert 10008910/p37/abs6/satz1: Der Prüfer hält das Ergebnis schriftlich fest.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 37 ASchG, §§ 7 bis 11 Arbeitsmittelverordnung, § 9 Elektroschutzverordnung: jährliche Prüfung von Kran, Hebebühne, Stapler und Tor, Benutzung trotz Mängeln | `pruefung_bis_jahresende`, `ohne_pruefung_nicht_benutzen`, `mangel_mit_erlaubnis_des_pruefers`

namespace AustrianLawLean.ASchG.ArbeitsmittelPruefung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Häufige Geräte aus den Listen der §§ 7 und 8 der Verordnung. -/
inductive Geraet where
  /-- Kran oder Ladekran auf einem Fahrzeug, aber kein Mobilkran und kein Turmdrehkran. -/
  | kran
  /-- Fahrzeugkran (Mobilkran), auch auf Schienen. -/
  | mobilkran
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

/-- § 37 Abs 1 mit § 7 Abs 1 der Verordnung: Braucht das Gerät vor der ersten Inbetriebnahme eine Abnahmeprüfung?
    * @key 10008910/p37/abs1 -/
def abnahmepruefung : Geraet → Bool
  | .kran | .fahrzeughebebuehne | .ladebordwand | .kraftbetriebenesTor => true
  | .torNachOben flaeche => 10 < flaeche
  | _ => false

/-- § 37 Abs 1 mit § 10 Abs 1 der Verordnung: Muss das Gerät nach jedem Aufstellen an einem neuen Einsatzort geprüft werden, bevor es verwendet wird?
    * @key 10008910/p37/abs1 -/
def pruefungNachAufstellung : Geraet → Wertung
  | .kran | .mobilkran => .ja
  | .fahrzeughebebuehne | .ladebordwand | .hubstapler _ _ => .offen
  | _ => .nein

/-- § 37 Abs 2 mit § 8 Abs 1 der Verordnung: Muss das Gerät jedes Jahr geprüft werden?
    * @key 10008910/p37/abs2 -/
def jaehrlichePruefung : Geraet → Wertung
  | .torNachOben flaeche => Wertung.ofBool (10 < flaeche)
  | .hubstapler kfgPruefpflicht fahrerplatzHebtMit => if kfgPruefpflicht && !fahrerplatzHebtMit then .offen else .ja
  | .selbstfahrend kfgPruefpflicht => Wertung.ofBool (!kfgPruefpflicht)
  | .handwerkzeug => .nein
  | _ => .ja

/-- § 37 Abs 3 mit § 9 Abs 1 der Verordnung: Muss das Gerät nach einem Vorfall geprüft werden? `vorfallKannSchaden`: Der Vorfall kann der Sicherheit des Geräts geschadet haben, etwa Absturz der Last, Umstürzen, Zusammenstoß, Überlastung, Brand, wesentlicher Umbau oder größere Reparatur.
    * @key 10008910/p37/abs3 -/
def pruefungNachVorfall (g : Geraet) (vorfallKannSchaden : Wertung) : Wertung := Wertung.und (jaehrlichePruefung g) vorfallKannSchaden

/-- § 8 Abs 1 der Verordnung: letzter Tag für die nächste jährliche Prüfung. Sie muss im nächsten Kalenderjahr sein und spätestens 15 Monate nach der letzten. -/
def naechstePruefungBis (letzte : Datum) : Datum :=
  let nachMonaten := letzte.plusMonate 15
  let jahresende : Datum := ⟨letzte.jahr + 1, 12, 31⟩
  if nachMonaten.le jahresende then nachMonaten else jahresende

/-- § 8 Abs 1 der Verordnung: Ist die nächste jährliche Prüfung an diesem Tag noch rechtzeitig? Endet die Frist an einem freien Tag, sind die Tage danach bis zum nächsten Werktag `offen`, aber nur im selben Kalenderjahr. -/
def rechtzeitigGeprueft (letzte geprueft : Datum) : Wertung :=
  if letzte.jahr + 1 < geprueft.jahr then .nein
  else Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (naechstePruefungBis letzte) geprueft

/-- § 9 Abs 1 Z 2 der Elektroschutzverordnung: Braucht ein tragbares elektrisches Gerät in einer Arbeitsstätte eine wiederkehrende elektrische Prüfung? `schutzklasseI`: Es hat einen Schutzleiter. `nurGeschuetzteSteckdosen`: Nach der Gefahrenermittlung wird es nur an Steckdosen betrieben, die § 5 Z 1 der Verordnung entsprechen. -/
def elektrischePruefung (schutzklasseI nurGeschuetzteSteckdosen : Bool) : Bool := schutzklasseI && !nurGeschuetzteSteckdosen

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

/-- § 37 Abs 4 mit §§ 7 bis 9 der Verordnung: Darf diese Person prüfen? Geeignet und fachkundig muss sie immer sein. `verordnungErlaubt`: Die Verordnung lässt für diese Prüfung und dieses Gerät jemanden mit dieser Stellung zu.
    * @key 10008910/p37/abs4 -/
def darfPruefen (geeignetFachkundig verordnungErlaubt : Bool) : Bool := geeignetFachkundig && verordnungErlaubt

/-- § 37 Abs 6 Satz 2 und 3 mit § 11 Abs 3 und 3a der Verordnung: Sind die Prüfbefunde richtig verwahrt? `alleAufgehoben`: Alle Befunde sind noch da. `amEinsatzort`: Befunde oder Kopien liegen dort. `nurJaehrlicheMitPlakette`: Für das Gerät sind nur jährliche Prüfungen nötig, und es trägt eine Prüfplakette mit den vorgeschriebenen Angaben.
    * @key 10008910/p37/abs6/satz2
    * @key 10008910/p37/abs6/satz3 -/
def befundeOk (ausgeschieden alleAufgehoben amEinsatzort nurJaehrlicheMitPlakette : Bool) : Bool :=
  ausgeschieden || (alleAufgehoben && (amEinsatzort || nurJaehrlicheMitPlakette))

/-- **Vor dem ersten Einsatz:** Hebebühne, Ladebordwand und elektrisches Tor brauchen eine Abnahmeprüfung, ein Stapler nicht. -/
theorem abnahme_vor_erstem_einsatz :
    abnahmepruefung .kran = true ∧ abnahmepruefung .fahrzeughebebuehne = true ∧ abnahmepruefung .ladebordwand = true ∧ abnahmepruefung .kraftbetriebenesTor = true ∧
    abnahmepruefung (.torNachOben 10) = false ∧ abnahmepruefung (.torNachOben 11) = true ∧ abnahmepruefung .mobilkran = false ∧ abnahmepruefung (.hubstapler false false) = false ∧ abnahmepruefung (.selbstfahrend false) = false ∧
    abnahmepruefung .anschlagmittel = false ∧ abnahmepruefung .bolzensetzgeraet = false ∧ abnahmepruefung .handwerkzeug = false := by decide

/-- **Neuer Einsatzort:** Ein Kran ist nach jedem Aufstellen zu prüfen. Bei Hebebühne, Ladebordwand und Stapler ist das offen, ein Tor oder eine Bohrmaschine betrifft es nicht. -/
theorem kran_nach_jedem_aufstellen :
    pruefungNachAufstellung .kran = .ja ∧ pruefungNachAufstellung .mobilkran = .ja ∧ pruefungNachAufstellung .fahrzeughebebuehne = .offen ∧ pruefungNachAufstellung .ladebordwand = .offen ∧
    pruefungNachAufstellung (.hubstapler false false) = .offen ∧ pruefungNachAufstellung .kraftbetriebenesTor = .nein ∧ pruefungNachAufstellung .handwerkzeug = .nein := by decide

/-- **Jedes Jahr:** Kran, Hebebühne, Tor, Stapler und Hebeketten sind jährlich zu prüfen, eine Bohrmaschine nach dieser Liste nicht. Offen ist es bei einem Stapler, den schon das Kraftfahrgesetz prüfen lässt. -/
theorem stapler_und_tor_jaehrlich :
    jaehrlichePruefung .kran = .ja ∧ jaehrlichePruefung .mobilkran = .ja ∧ jaehrlichePruefung .fahrzeughebebuehne = .ja ∧ jaehrlichePruefung .ladebordwand = .ja ∧
    jaehrlichePruefung .kraftbetriebenesTor = .ja ∧ jaehrlichePruefung (.torNachOben 10) = .nein ∧ jaehrlichePruefung (.torNachOben 11) = .ja ∧ jaehrlichePruefung (.hubstapler false false) = .ja ∧
    jaehrlichePruefung (.hubstapler true false) = .offen ∧ jaehrlichePruefung (.hubstapler true true) = .ja ∧ jaehrlichePruefung (.selbstfahrend false) = .ja ∧
    jaehrlichePruefung (.selbstfahrend true) = .nein ∧ jaehrlichePruefung .anschlagmittel = .ja ∧ jaehrlichePruefung .bolzensetzgeraet = .ja ∧ jaehrlichePruefung .handwerkzeug = .nein := by decide

/-- **Nach einem Vorfall:** Ist ein Kran umgestürzt, muss er geprüft werden, auch wenn die jährliche Prüfung noch nicht fällig ist. -/
theorem nach_umsturz_pruefen :
    pruefungNachVorfall .kran .ja = .ja ∧ pruefungNachVorfall .kran .nein = .nein ∧ pruefungNachVorfall .kran .offen = .offen ∧ pruefungNachVorfall .handwerkzeug .ja = .nein ∧ pruefungNachVorfall .mobilkran .ja = .ja ∧ pruefungNachVorfall .ladebordwand .ja = .ja := by decide

/-- **15 Monate, aber nicht über das Jahr hinaus:** Nach einer Prüfung am 10. März 2026 ist die nächste bis 10. Juni 2027 nötig. Nach einer Prüfung am 5. November 2026 nicht erst im Februar 2028, sondern bis 31. Dezember 2027. -/
theorem pruefung_bis_jahresende :
    naechstePruefungBis ⟨2026, 3, 10⟩ = ⟨2027, 6, 10⟩ ∧ naechstePruefungBis ⟨2026, 11, 5⟩ = ⟨2027, 12, 31⟩ ∧ naechstePruefungBis ⟨2026, 9, 30⟩ = ⟨2027, 12, 30⟩ ∧ naechstePruefungBis ⟨2026, 10, 1⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

/-- **Ende am Wochenende:** Nach einer Prüfung am 13. März 2026 ist der letzte Tag Sonntag, der 13. Juni 2027. Am Montag ist es offen, am Dienstag zu spät. Endet die Frist am Sonntag, dem 31. Dezember 2028, genügt der 2. Jänner 2029 nicht. -/
theorem pruefung_am_wochenende_faellig :
    rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 13⟩ = .ja ∧ rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 14⟩ = .offen ∧ rechtzeitigGeprueft ⟨2026, 3, 13⟩ ⟨2027, 6, 15⟩ = .nein ∧
    rechtzeitigGeprueft ⟨2027, 11, 5⟩ ⟨2028, 12, 31⟩ = .ja ∧ rechtzeitigGeprueft ⟨2027, 11, 5⟩ ⟨2029, 1, 2⟩ = .nein := by decide +kernel

/-- **Elektrische Prüfung:** Ein Gerät mit Schutzleiter braucht sie, außer es hängt nur an besonders geschützten Steckdosen. -/
theorem elektrische_pruefung_mit_schutzleiter :
    elektrischePruefung true false = true ∧ elektrischePruefung true true = false ∧ elektrischePruefung false false = false := by decide

/-- **Ohne Prüfung nicht benutzen:** Erst prüfen, dann arbeiten. Mängel sind vorher zu beheben. -/
theorem ohne_pruefung_nicht_benutzen :
    benutzbar .nichtGeprueft = false ∧ benutzbar .inOrdnung = true ∧ benutzbar (.maengel false true true) = false ∧ benutzbar .maengelBehoben = true := by decide

/-- **Ausnahme bei der jährlichen Prüfung:** Der Prüfer kann die Benutzung vor der Reparatur schriftlich erlauben. Ohne Information der Beschäftigten gilt das nicht. -/
theorem mangel_mit_erlaubnis_des_pruefers :
    benutzbar (.maengel true true true) = true ∧ benutzbar (.maengel true false true) = false ∧ benutzbar (.maengel true true false) = false := by decide

/-- **Wer prüft:** Fachkundig muss jeder Prüfer sein, und die Verordnung muss ihn für dieses Gerät zulassen. -/
theorem pruefer_muss_fachkundig_sein : darfPruefen true true = true ∧ darfPruefen true false = false ∧ darfPruefen false true = false := by decide

/-- **Prüfbefunde:** Sie sind aufzuheben, bis das Gerät ausscheidet. Am Einsatzort genügt manchmal eine Prüfplakette. -/
theorem pruefbefund_bis_zum_ausscheiden :
    befundeOk false true true false = true ∧ befundeOk false true false true = true ∧ befundeOk false true false false = false ∧ befundeOk false false true true = false ∧ befundeOk true false false false = true := by decide

end AustrianLawLean.ASchG.ArbeitsmittelPruefung
