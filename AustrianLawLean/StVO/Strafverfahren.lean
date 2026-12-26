import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StVO.Geschwindigkeit
import AustrianLawLean.StVO.HaltenParken
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Vorstrafen, Parkkralle, Organstrafen und Verkehrsunterricht (§§ 100, 101 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 100 (`NOR40261458`) in Kraft ab 1. Juli 2024, ab 1. Jänner 2027 ohne Abs 5c (`NOR40280100`); § 101 (`NOR40147702`) in Kraft ab 31. März 2013.

* **Haft** droht erst, wenn man wegen derselben Tat schon bestraft ist, und nur, wenn sie nötig ist, um weitere solche Taten zu verhindern.
* **Parkkralle:** nur bei bestimmten Parkverstößen und nur, wenn der Lenker sonst kaum zu verfolgen wäre.
* **Strafzettel an Ort und Stelle** gibt es bei Alkohol und bei sehr hoher Geschwindigkeit nicht.
* **Verkehrsunterricht:** Die Behörde kann Lenker zu höchstens sechs Stunden verpflichten.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 100, 101 StVO; zu § 101 gibt es keine Rechtssätze.

* **VwGH 88/18/0076** (Dokumentnummer `JWR_1988180076_19881125X01`): Eine Vorstrafe zählt nur »wegen der gleichen Verwaltungsübertretung«. Wer wegen Lenkens unter Alkohol bestraft ist und später den Alkotest verweigert, ist kein Wiederholungstäter nach Abs 1.
* **VwGH 87/02/0051** (Dokumentnummer `JWR_1987020051_19870514X01`): Eine Haftstrafe »ohne Anführung des § 100 Abs 1 StVO im Spruch« ist rechtswidrig.
* **VwGH 91/18/0022** (Dokumentnummer `JWR_1991180022_19910426X01`): Treffen mehrere Alkoholtaten zusammen, ist »nur wegen einer davon zu bestrafen«; das übrige Verfahren ist einzustellen.
* **VfGH G 211/98** (`ECLI:AT:VFGH:2000:G211.1998`): Abs 5 schloss früher auch die Ermahnung (§ 21 VStG) aus. Das war verfassungswidrig und gilt seit 2001 nicht mehr.

## Befunde

* **Haft beim zweiten Mal** (`stvo_vorstrafen_haft`): Die Behörde kann sie an Stelle der Geldstrafe verhängen, nicht zusätzlich. Ab der dritten Tat ist beides zugleich möglich.
* **Mehrere Taten** (`stvo_zahl_der_strafen`): Fehlen am Fahrrad Licht, Bremse und Glocke, gibt es eine Strafe, nicht drei.
* **Parkkralle** (`stvo_parkkralle`): Im Halteverbot ist sie möglich, aber nur, wenn die Verfolgung des Lenkers aus Gründen in seiner Person offenbar unmöglich oder wesentlich erschwert wäre. Vor einer Hauseinfahrt ist sie nach dieser Bestimmung nicht möglich. Deren Verbot (§ 24 Abs 3 lit b) steht nicht in der Liste.
* **70 Euro statt mindestens 200 Euro** (`stvo_organstrafe_geschwindigkeit`): Bei 31 km/h zu viel darf die Polizei 70 Euro sofort einheben. Kommt es zu einem Strafverfahren, drohen für dieselbe Fahrt mindestens 200 Euro (§ 99 Abs 2d).
* **Anonymverfügung auf der Autobahn** (`stvo_anonymverfuegung_autobahn`): Die festen Beträge von 30, 45 und 60 Euro stehen nur noch bis 31. Dezember 2026 im Gesetz.
* **Verweis ins Leere** (`stvo_fahrt_unterbrechen`): Abs 3b erlaubt, die Weiterfahrt zu verhindern, solange „die gemäß Abs. 3 festgesetzte vorläufige Sicherheit“ fehlt. Der alte Abs 3 mit dieser Sicherheit ist durch BGBl I 123/2015 aufgehoben. Seit 2022 regelt Abs 3 Mängel am Fahrrad. Ob eine Sicherheit nach § 37a VStG genügt, ist offen. Dafür spricht die Regierungsvorlage (775 der Beilagen, XXV. GP, zu Z 18): Abs 3 entfiel, weil § 37a VStG selbst keine niedrige Obergrenze mehr hat; an Abs 3b denkt sie dabei nicht.
* **Verkehrsunterricht** (`stvo_verkehrsunterricht`): Er trifft auch den, der ermahnt und nicht bestraft wurde.

## Auslegung

* **Haft nur bei Notwendigkeit:** § 100 Abs 1 verlangt das nur bei Taten nach § 99 Abs 3 und 4. § 11 VStG verlangt es bei jeder Haftstrafe; das Modell prüft es daher immer.
* **Mehr als 30 km/h:** Abs 5a gilt für eine „ziffernmäßig festgesetzte“ Höchstgeschwindigkeit. Das Modell zählt die Grenzen des § 20 Abs 2 (50, 100, 130 km/h) dazu.
* **Schwerer als Abs 2e:** Abs 5 nennt den Abs 2f nicht. Wer mehr als 60 oder 70 km/h zu schnell ist, erfüllt auch Abs 2e; auch dafür gibt es keine Organstrafe.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Nur bei der Anonymverfügung rechnet es mit dem Tag. Ob dieser der Tag der Tat oder der Verfügung ist, sagt § 103 Abs 30 nicht.

## Nicht modelliert

* @nicht-modelliert p100/abs3a/satz2, p100/abs3a/satz3: Verständigung am Fahrzeug, auf Deutsch und in der Sprache des Lenkers.
* @nicht-modelliert p100/abs3b/satz2, p100/abs3b/satz5: Schonung und Verhältnismäßigkeit; sinngemäße Anwendung des § 37 VStG, siehe `VStG.Sicherheit37`.
* @nicht-modelliert p100/abs4: Neben der Strafe kann die Behörde die Beseitigung auftragen; siehe `StVO.WerbungUndVerkauf`.
* @nicht-modelliert p100/abs5d/satz1, p100/abs5d/satz3: Tatort und zuständige Behörde bei der Section Control.
* @nicht-modelliert p100/abs6: Schadenersatz des Straßenerhalters im Straferkenntnis; siehe `VStG.TilgungAnsprueche55`.
* @nicht-modelliert p100/abs3a/satz5, p100/abs7, p100/abs8, p100/abs9, p100/abs10/satz3, p100/abs11: Aufteilung und Verwendung der Strafgelder.
* @nicht-modelliert p101/abs3/satz2: Verweis auf § 20 AVG.
* Jugendliche: Unter 16 gibt es keine Haft; siehe `VStG.Jugendliche58`. Getilgte Strafen: siehe `VStG.TilgungAnsprueche55`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 100, 101 StVO, § 11 VStG, VwGH 88/18/0076, 87/02/0051, 91/18/0022, VfGH G 211/98 | `stvo_vorstrafen_haft`, `stvo_zahl_der_strafen`, `stvo_parkkralle`, `stvo_sperre_aufheben`, `stvo_fahrt_unterbrechen`, `stvo_organstrafe_geschwindigkeit`, `stvo_organstrafe_andere`, `stvo_anonymverfuegung_autobahn`, `stvo_strafgeld_anteil`, `stvo_verkehrsunterricht`, `stvo_unterrichtsdauer`

namespace AustrianLawLean.StVO.Strafverfahren

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Geschwindigkeit (Strassenart schwelle2e)

/-! ## Vorstrafen und mehrere Taten (§ 100 Abs 1 bis 3) -/

/-- Welche Haft möglich ist. -/
inductive Haft where
  | keine
  /-- An Stelle der Geldstrafe. -/
  | stattGeldstrafe
  /-- An Stelle der Geldstrafe oder zugleich mit ihr. -/
  | auchNebenGeldstrafe
  | offen
  deriving DecidableEq, Repr

/-- § 100 Abs 1: Haft nach nicht getilgten Vorstrafen wegen derselben Tat. Sie dauert höchstens so lange wie die angedrohte Ersatzfreiheitsstrafe. `notwendig`: Haft ist nötig, um von weiteren gleichartigen Taten abzuhalten (Satz 2 und § 11 VStG).
    * @key p100/abs1/satz1
    * @key p100/abs1/satz2 -/
def haft (vorstrafenGleicheTat : Nat) (notwendig : Wertung) : Haft :=
  if vorstrafenGleicheTat = 0 then .keine else
    match notwendig with
    | .nein => .keine
    | .offen => .offen
    | .ja => if vorstrafenGleicheTat = 1 then .stattGeldstrafe else .auchNebenGeldstrafe

/-- Befund: Die erste Tat bringt nie Haft. Beim zweiten Mal kann sie an die Stelle der Geldstrafe treten, ab dem dritten Mal ist beides zugleich möglich. -/
theorem stvo_vorstrafen_haft :
    haft 0 ja = .keine ∧ haft 1 ja = .stattGeldstrafe ∧ haft 2 ja = .auchNebenGeldstrafe ∧ haft 3 ja = .auchNebenGeldstrafe ∧ haft 1 nein = .keine ∧ haft 2 nein = .keine ∧ haft 1 offen = .offen ∧ haft 0 offen = .keine := by
  decide

/-- § 100 Abs 2, 3 und 5d Satz 2: Zahl der Strafen aus einem Vorfall. Alkohol, Suchtgift und verweigerter Test (§ 99 Abs 1 lit a bis c, 1a, 1b) zählen zusammen einmal, ebenso alle Ausrüstungsmängel nach § 1 Abs 1 Fahrradverordnung und alle Überschreitungen auf einer Messstrecke. Andere Taten zählen je für sich.
    * @key p100/abs2
    * @key p100/abs3
    * @key p100/abs5d/satz2 -/
def zahlDerStrafen (alkoholtaten fahrradmaengel ueberschreitungenMessstrecke andere : Nat) : Nat :=
  min 1 alkoholtaten + min 1 fahrradmaengel + min 1 ueberschreitungenMessstrecke + andere

/-- Befund: Drei Mängel am Fahrrad geben eine Strafe, Alkohol und verweigerter Test ebenso. Zwei andere Taten geben zwei. -/
theorem stvo_zahl_der_strafen :
    zahlDerStrafen 0 3 0 0 = 1 ∧ zahlDerStrafen 2 0 0 0 = 1 ∧ zahlDerStrafen 0 0 4 0 = 1 ∧ zahlDerStrafen 0 0 0 2 = 2 ∧ zahlDerStrafen 2 3 4 2 = 5 ∧ zahlDerStrafen 0 0 0 0 = 0 := by
  decide

/-! ## Parkkralle und Unterbrechung der Fahrt (§ 100 Abs 3a, 3b) -/

/-- Wie das Fahrzeug falsch steht. -/
inductive Abstellverstoss where
  /-- Auf Gehsteig, Gehweg, Radfahranlage und Ähnlichem (§ 8 Abs 4). -/
  | gehsteig
  /-- Behindernd, falsch aufgestellt oder in einer Zone außerhalb der Stellen (§ 23 Abs 1, 2, 2a). -/
  | aufstellung
  /-- Verbot nach § 24 Abs 1 oder 3. -/
  | verbot (v : HaltenParken.Verbot)
  /-- Etwas anderes, etwa eine Kurzparkzone (§ 25). -/
  | anderer
  deriving DecidableEq, Repr

/-- Steht der Verstoß in der Liste des § 100 Abs 3a? -/
def Abstellverstoss.inListe : Abstellverstoss → Bool
  | .gehsteig | .aufstellung => true
  | .verbot v => [HaltenParken.Verbot.abs1a, .abs1d, .abs1e, .abs1f, .abs1i, .abs1k, .abs1m, .abs1n, .abs3a, .abs3f, .abs3i].contains v
  | .anderer => false

/-- § 100 Abs 3a Satz 1: Darf ein Organ der Straßenaufsicht eine Parkkralle anlegen? `verfolgungErschwert`: Tatsachen sprechen dafür, dass der Lenker aus Gründen in seiner Person nicht oder nur sehr schwer zu verfolgen ist.
    * @key p100/abs3a/satz1 -/
def parkkralle (durchOrgan : Bool) (v : Abstellverstoss) (verfolgungErschwert : Wertung) : Wertung := und (ofBool (durchOrgan && v.inListe)) verfolgungErschwert

/-- Befund: Im Halteverbot ist sie möglich, vor einer Hauseinfahrt oder in der Kurzparkzone nach dieser Bestimmung nicht. Ein Privater darf sie nach dieser Bestimmung nie anlegen. -/
theorem stvo_parkkralle :
    parkkralle true (.verbot .abs1a) ja = ja ∧ parkkralle true .gehsteig ja = ja ∧ parkkralle true .aufstellung ja = ja ∧ parkkralle true (.verbot .abs3b) ja = nein ∧ parkkralle true (.verbot .abs1c) ja = nein ∧ parkkralle true .anderer ja = nein ∧ parkkralle true (.verbot .abs1a) nein = nein ∧
    parkkralle true (.verbot .abs1a) offen = offen ∧ parkkralle false (.verbot .abs1a) ja = nein ∧ (HaltenParken.verbote1 ++ HaltenParken.verbote3).filter (fun v => (Abstellverstoss.verbot v).inListe) = [.abs1a, .abs1d, .abs1e, .abs1f, .abs1i, .abs1k, .abs1m, .abs1n, .abs3a, .abs3f, .abs3i] := by
  decide

/-- Wie weit das Strafverfahren gegen den Lenker ist. -/
inductive Verfahrensstand where
  | nichtAbgeschlossen
  /-- Abgeschlossen, die Strafe ist noch nicht vollzogen. -/
  | strafeOffen
  | strafeVollzogen
  /-- Ohne Strafe beendet, etwa eingestellt. -/
  | ohneStrafe
  deriving DecidableEq, Repr

/-- § 100 Abs 3a Satz 4, Abs 3b Satz 3: Muss die Sperre sofort weg? Endet das Verfahren ohne Strafe, sagt der Text nichts, weil es keine Strafe zu vollziehen gibt: `offen`. Dass die Sperre dann bleiben dürfte, folgt daraus nicht.
    * @key p100/abs3a/satz4
    * @key p100/abs3b/satz3 -/
def sperreAufheben (v : Verfahrensstand) (sicherheitGeleistet : Bool) : Wertung :=
  if sicherheitGeleistet then ja else
    match v with
    | .strafeVollzogen => ja
    | .ohneStrafe => offen
    | .nichtAbgeschlossen | .strafeOffen => nein

/-- Befund: Es genügt, die Sicherheit zu zahlen. Ist das Verfahren zu Ende, aber die Strafe offen, darf die Sperre bleiben. Nach einer Einstellung ist es nach dem Wortlaut offen. -/
theorem stvo_sperre_aufheben : sperreAufheben .nichtAbgeschlossen true = ja ∧ sperreAufheben .strafeVollzogen false = ja ∧ sperreAufheben .strafeOffen false = nein ∧ sperreAufheben .nichtAbgeschlossen false = nein ∧ sperreAufheben .ohneStrafe false = offen ∧ sperreAufheben .ohneStrafe true = ja := by
  decide

/-- Was nach § 100 Abs 3b mit der Fahrt geschieht. -/
inductive Unterbrechung where
  /-- Abs 3b gibt keine Handhabe, die Weiterfahrt zu verhindern. Andere Bestimmungen können es erlauben, etwa § 5b bei Alkohol. -/
  | nichtNachAbs3b
  /-- Ob die Weiterfahrt verhindert werden darf, ist wegen des Verweises auf den aufgehobenen Abs 3 offen. -/
  | grundlageOffen
  /-- Wie `grundlageOffen`; nach 72 Stunden kommt die Beschlagnahme des Kraftfahrzeugs dazu. -/
  | grundlageOffenAuchBeschlagnahme
  deriving DecidableEq, Repr

/-- § 100 Abs 3b Satz 1 und 4: Eine vorläufige Sicherheit ist festgesetzt, aber nicht gezahlt. Zeit in Minuten seit der Unterbrechung.
    * @key p100/abs3b/satz1
    * @key p100/abs3b/satz4 -/
def unterbrechung (sicherheitFestgesetzt gezahlt kraftfahrzeug : Bool) (minuten : Nat) : Unterbrechung :=
  if !sicherheitFestgesetzt || gezahlt then .nichtNachAbs3b
  else if kraftfahrzeug && 72 * 60 < minuten then .grundlageOffenAuchBeschlagnahme else .grundlageOffen

/-- Befund: Wer die Sicherheit zahlt, darf nach Abs 3b nicht mehr festgehalten werden. Sonst ist offen, ob Abs 3b noch eine Grundlage gibt. -/
theorem stvo_fahrt_unterbrechen :
    unterbrechung true true true 0 = .nichtNachAbs3b ∧ unterbrechung false false true 5000 = .nichtNachAbs3b ∧ unterbrechung true false true 4320 = .grundlageOffen ∧ unterbrechung true false true 4321 = .grundlageOffenAuchBeschlagnahme ∧ unterbrechung true false false 4321 = .grundlageOffen := by
  decide

/-! ## Strafzettel und Anonymverfügung (§ 100 Abs 5 bis 5c) -/

/-- Ob und wie viel an Ort und Stelle eingehoben werden kann. -/
inductive Organstrafe where
  /-- § 50 VStG gilt nicht: immer Anzeige. -/
  | ausgeschlossen
  /-- Fester Betrag in Euro. Die Polizei kann auch anzeigen. -/
  | fest (euro : Nat)
  /-- Es gilt § 50 VStG ohne besonderen Betrag. -/
  | allgemein
  /-- Es liegt keine Überschreitung vor. -/
  | keineTat
  | offen
  deriving DecidableEq, Repr

/-- § 100 Abs 5, 5a, 5b: Organstrafe bei zu hoher Geschwindigkeit. `grenze130`: Die Überschreitung betrifft die auf Autobahnen erlaubten 130 km/h. `besondersGefaehrlich`: Verhältnisse nach § 99 Abs 2 lit c.
    * @key p100/abs5a
    * @key p100/abs5b/satz1
    * @key p100/abs5b/z1
    * @key p100/abs5b/z2
    * @key p100/abs5b/z3
    * @key p100/abs5b/s1 -/
def organstrafe (s : Strassenart) (grenze130 gemessen : Bool) (zuSchnell : Nat) (besondersGefaehrlich : Wertung) : Organstrafe :=
  if zuSchnell = 0 then .keineTat
  else if schwelle2e s < zuSchnell then .ausgeschlossen
  else match besondersGefaehrlich with
    | .ja => .ausgeschlossen
    | .offen => .offen
    | .nein =>
      if !gemessen then .allgemein
      else if 30 < zuSchnell then .fest 70
      else if s == .autobahn && grenze130 then (if zuSchnell ≤ 10 then .fest 20 else if zuSchnell ≤ 20 then .fest 35 else .fest 50)
      else .allgemein

/-- Befund: Auf der Autobahn sind es 20, 35 oder 50 Euro, bei mehr als 30 km/h überall 70 Euro. Ab 41 km/h im Ortsgebiet und 51 km/h außerhalb kommt immer eine Anzeige. -/
theorem stvo_organstrafe_geschwindigkeit :
    organstrafe .autobahn true true 10 nein = .fest 20 ∧ organstrafe .autobahn true true 11 nein = .fest 35 ∧ organstrafe .autobahn true true 20 nein = .fest 35 ∧ organstrafe .autobahn true true 21 nein = .fest 50 ∧ organstrafe .autobahn true true 30 nein = .fest 50 ∧ organstrafe .autobahn true true 31 nein = .fest 70 ∧
    organstrafe .autobahn false true 10 nein = .allgemein ∧ organstrafe .ortsgebiet false true 30 nein = .allgemein ∧ organstrafe .ortsgebiet true true 30 nein = .allgemein ∧ organstrafe .ortsgebiet false true 31 nein = .fest 70 ∧ organstrafe .ortsgebiet false true 40 nein = .fest 70 ∧ organstrafe .ortsgebiet false true 41 nein = .ausgeschlossen ∧
    organstrafe .freilandstrasse false true 50 nein = .fest 70 ∧ organstrafe .freilandstrasse false true 51 nein = .ausgeschlossen ∧ organstrafe .autobahn true false 31 nein = .allgemein ∧ organstrafe .autobahn true true 5 ja = .ausgeschlossen ∧ organstrafe .autobahn true true 5 offen = .offen ∧ organstrafe .autobahn true true 0 ja = .keineTat ∧
    (Geschwindigkeit.strafrahmen (Geschwindigkeit.strafstufe .freilandstrasse 31)).1 = 200 := by
  decide

/-- Der Absatz des § 99, nach dem die Tat strafbar ist (ohne Geschwindigkeit). -/
inductive Strafnorm where
  | abs1 | abs1a | abs1b | abs2 | abs2a | abs2b | abs2c | abs2g | abs3 | abs4
  deriving DecidableEq, Repr

/-- § 100 Abs 5: Ist die Organstrafe für andere Taten ausgeschlossen?
    * @key p100/abs5 -/
def organstrafeAusgeschlossen : Strafnorm → Bool
  | .abs1 | .abs1a | .abs1b | .abs2 | .abs2a | .abs2c => true
  | .abs2b | .abs2g | .abs3 | .abs4 => false

/-- Befund: Bei Alkohol, Unfallflucht oder Gefährdung am Schutzweg gibt es keinen Strafzettel an Ort und Stelle, bei gewöhnlichen Verstößen schon. -/
theorem stvo_organstrafe_andere :
    organstrafeAusgeschlossen .abs1 = true ∧ organstrafeAusgeschlossen .abs1a = true ∧ organstrafeAusgeschlossen .abs1b = true ∧ organstrafeAusgeschlossen .abs2 = true ∧ organstrafeAusgeschlossen .abs2a = true ∧ organstrafeAusgeschlossen .abs2c = true ∧ organstrafeAusgeschlossen .abs2b = false ∧ organstrafeAusgeschlossen .abs2g = false ∧
    organstrafeAusgeschlossen .abs3 = false ∧ organstrafeAusgeschlossen .abs4 = false := by
  decide

/-- § 100 Abs 5c, § 103 Abs 30 Satz 2: Fester Betrag der Anonymverfügung in Euro bei gemessener Überschreitung der 130 km/h auf der Autobahn ohne besonders gefährliche Verhältnisse. `none`: Abs 5c legt keinen Betrag fest; es bleibt bei § 49a VStG.
    * @key p100/abs5c/satz1
    * @key p100/abs5c/z1
    * @key p100/abs5c/z2
    * @key p100/abs5c/z3
    * @key p100/abs5c/s1
    * @key p103/abs30/satz2 -/
def anonymBetrag (tag : Datum) (zuSchnell : Nat) : Option Nat :=
  if !tag.le ⟨2026, 12, 31⟩ || zuSchnell = 0 || 30 < zuSchnell then none
  else if zuSchnell ≤ 10 then some 30 else if zuSchnell ≤ 20 then some 45 else some 60

/-- Befund: Die festen Beträge enden mit dem 31. Dezember 2026. Danach steht keiner mehr in der StVO. -/
theorem stvo_anonymverfuegung_autobahn :
    anonymBetrag ⟨2026, 12, 31⟩ 10 = some 30 ∧ anonymBetrag ⟨2026, 12, 31⟩ 11 = some 45 ∧ anonymBetrag ⟨2026, 12, 31⟩ 20 = some 45 ∧ anonymBetrag ⟨2026, 12, 31⟩ 21 = some 60 ∧ anonymBetrag ⟨2026, 12, 31⟩ 30 = some 60 ∧ anonymBetrag ⟨2026, 12, 31⟩ 31 = none ∧ anonymBetrag ⟨2026, 12, 31⟩ 0 = none ∧ anonymBetrag ⟨2027, 1, 1⟩ 10 = none := by
  decide

/-! ## Wer das Strafgeld bekommt (§ 100 Abs 10, 10a) -/

/-- Wer die Übertretung festgestellt hat. -/
inductive Feststeller where
  | bundespolizei
  /-- Die Gemeinde mit eigenem Radar (§ 94c Abs 3 Satz 3). -/
  | gemeinderadar
  deriving DecidableEq, Repr

/-- § 100 Abs 10 Satz 1 und 2, Abs 10a: Anteil in Cent für die Gebietskörperschaft, die die Polizei oder die Strafbehörde bezahlt. Der Rest geht nach Abs 7 grundsätzlich an den Straßenerhalter.
    * @key p100/abs10/satz1
    * @key p100/abs10/satz2
    * @key p100/abs10a -/
def anteilBehoerde (f : Feststeller) (gemeindestrasse : Bool) (einwohner cent : Nat) : Nat :=
  if f == .bundespolizei && gemeindestrasse && einwohner < 10000 then 0 else cent * 20 / 100

/-- Befund: 20 Prozent gehen an die Gebietskörperschaft, die den Aufwand trägt. Nur auf Gemeindestraßen kleiner Gemeinden gilt das für die Bundespolizei nicht. -/
theorem stvo_strafgeld_anteil :
    anteilBehoerde .bundespolizei false 5000 10000 = 2000 ∧ anteilBehoerde .bundespolizei true 9999 10000 = 0 ∧ anteilBehoerde .bundespolizei true 10000 10000 = 2000 ∧ anteilBehoerde .gemeinderadar true 5000 10000 = 2000 := by
  decide

/-! ## Verkehrsunterricht (§ 101) -/

/-- Was der Lenker wegen einer Übertretung der StVO bekommen hat. -/
inductive Ausgang where
  | bestraft
  | ermahnt
  /-- Nicht bestraft, aber nur wegen § 99 Abs 6 lit c. -/
  | nurWegenAbs6c
  /-- Nicht bestraft, aus einem anderen Grund. -/
  | nichtBestraft
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und 2: Kann die Behörde Verkehrsunterricht vorschreiben? `kenntRegelnNicht`: Sein Verhalten, vor allem wiederholte Beanstandungen, lässt vermuten, dass er die Regeln nicht beherrscht.
    * @key p101/abs1
    * @key p101/abs2 -/
def unterrichtMoeglich (lenker : Bool) (a : Ausgang) (kenntRegelnNicht : Wertung) : Wertung := und (ofBool (lenker && a != .nichtBestraft)) kenntRegelnNicht

/-- Befund: Auch nach einer bloßen Ermahnung ist Unterricht möglich. Fußgänger trifft er nicht. -/
theorem stvo_verkehrsunterricht :
    unterrichtMoeglich true .bestraft ja = ja ∧ unterrichtMoeglich true .ermahnt ja = ja ∧ unterrichtMoeglich true .nurWegenAbs6c ja = ja ∧ unterrichtMoeglich true .nichtBestraft ja = nein ∧ unterrichtMoeglich false .bestraft ja = nein ∧ unterrichtMoeglich true .bestraft nein = nein ∧ unterrichtMoeglich true .bestraft offen = offen := by
  decide

/-- Ein Unterrichtstag. -/
structure Unterrichtstag where
  sonnOderFeiertag : Bool
  minuten : Nat
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und Abs 3 Satz 1: Hält der Unterricht die Höchstdauer ein? Insgesamt sechs Stunden, an einem Sonn- oder Feiertag zwei.
    * @key p101/abs3/satz1 -/
def dauerZulaessig (tage : List Unterrichtstag) : Bool := (tage.map (·.minuten)).sum ≤ 360 && tage.all fun t => !t.sonnOderFeiertag || t.minuten ≤ 120

/-- Befund: Sechs Stunden an einem Werktag sind zulässig, am Sonntag höchstens zwei. -/
theorem stvo_unterrichtsdauer :
    dauerZulaessig [⟨false, 360⟩] = true ∧ dauerZulaessig [⟨false, 361⟩] = false ∧ dauerZulaessig [⟨true, 120⟩, ⟨false, 240⟩] = true ∧ dauerZulaessig [⟨true, 121⟩] = false ∧ dauerZulaessig [⟨false, 240⟩, ⟨false, 121⟩] = false := by
  decide

end AustrianLawLean.StVO.Strafverfahren
