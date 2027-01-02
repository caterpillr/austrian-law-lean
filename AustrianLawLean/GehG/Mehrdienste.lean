import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.BDG.Dienstzeit

/-!
# GehG 1956 §§ 16 bis 17b: Überstunden, Sonn- und Feiertage, Journaldienst, Bereitschaft

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 16 (`NOR40249980`), § 16a (`NOR40274319`), § 17 (`NOR40265634`), § 17a (`NOR40274320`), § 17b (`NOR40274321`).

Zitate:
* **§ 16 GehG** (`p16/abs3/satz1`): „Die Grundvergütung für die Überstunde ist durch die Teilung des die Bemessungsgrundlage bildenden Betrages durch die 4,33fache Anzahl der für den Beamten gemäß § 48 Abs. 2 BDG 1979 geltenden Wochenstundenzahl zu ermitteln.“
* **§ 16 GehG** (`p16/abs4/z2`): „während der Nachtzeit (22.00 bis 6.00 Uhr) 100%“
* **§ 17 GehG** (`p17/abs2/satz2`): „Der Zuschlag beträgt für Dienstleistungen bis einschließlich der achten Stunde 100 vH und ab der neunten Stunde 200 vH der Grundvergütung.“
* **§ 17 GehG** (`p17/abs4`): „Dem unter Abs. 3 fallenden Beamten, der an einem Sonntag oder gesetzlichen Feiertag Dienst leistet, gebührt für jede Stunde einer solchen Dienstleistung eine Sonn- oder Feiertagszulage im Ausmaß von 1,5 vT des Referenzbetrages gemäß § 3 Abs. 4.“
* **§ 17b GehG** (`p17b/abs3`): „Dem Beamten, der sich außerhalb der im Dienstplan vorgeschriebenen Dienststunden erreichbar zu halten hat (Rufbereitschaft), gebührt hiefür an Stelle der in den §§ 16 bis 17a bestimmten Nebengebühren eine Bereitschaftsentschädigung, deren Höhe nach der Dauer der Bereitschaft zu bemessen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §17b" --gericht Vwgh --text` (32 Treffer, die ersten sieben gelesen). §§ 16, 16a, 17, 17a nicht abgefragt.
* **VwGH Ra 2016/12/0024 (ECLI:AT:VWGH:2016:RA2016120024.L02):** Ob Journaldienstzulage oder Bereitschaftsentschädigung (§ 17b Abs 1) gebührt, hängt davon ab, was bei der Anordnung zur Pflicht gemacht wurde; im Modell ist die angeordnete Dienstart Eingabe.

## Annahmen

Personenkreis: Beamtinnen und Beamte des Bundes. Beträge in Cent, Zeiten in Minuten. Die Rundung regelt das Gesetz nicht; gerechnet wird
kaufmännisch auf Cent, erst am Ende. Die 4,33fache Wochenstundenzahl ist 433/100 (40 Stunden: 173,2). Die Dienstfreistellung oder der
Freizeitausgleich ist Eingabe.

## Nicht modelliert

@nicht-modelliert 10008163/p17/abs2/satz3: Anmerkung zur Aufhebung des Abs 2a, kein Normtext
@nicht-modelliert 10008163/p16/abs7/satz2: Anmerkung zur Aufhebung der Abs 8 und 9, kein Normtext
@nicht-modelliert 10008163/p16a/abs2/satz1: Bemessung nach Ausmaß und Intensität der Inanspruchnahme ist Ermessen der Festsetzung
@nicht-modelliert 10008163/p16a/abs3: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers ohne Rechtsfolge im Einzelfall
@nicht-modelliert 10008163/p17a/abs2: Die Höhe wird unter Bedachtnahme auf Dauer und Inanspruchnahme festgesetzt; kein Satz im Gesetz
@nicht-modelliert 10008163/p17b/abs4: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers zur Bemessung

Mutation (`tools/mutiere.py`): Nach den Beispielen zu den Nachbarfällen bleibt ein gleichwertiger Mutant (`einheit`: das Ergebnis hängt nicht von der
Gruppenpauschale ab).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 17b GehG 1956, VwGH Ra 2016/12/0024 | `gehg_sonntag_neunte_stunde`, `gehg_bereitschaft_verdraengt_ueberstunden`

namespace AustrianLawLean.GehG.Mehrdienste

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Überstundenvergütung (§ 16) -/

/-- Wie eine Überstunde ausgeglichen wird (§ 49 Abs 4 BDG). -/
inductive Ausgleich where
  /-- Gar nicht in Freizeit: Vergütung nach § 49 Abs 4 Z 2 BDG. -/
  | verguetung
  /-- § 49 Abs 4 Z 3 BDG: 1 : 1 in Freizeit und Zuschlag. -/
  | freizeitEinsZuEins
  /-- Anderer Freizeitausgleich (§ 49 Abs 4 Z 1 BDG, 1 : 1,5). -/
  | freizeitAnders
  deriving DecidableEq, Repr

/-- Welche Teile die Vergütung umfasst. -/
structure Teile where
  grundverguetung : Bool
  zuschlag : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2: Bei Überstunden, die nicht in Freizeit ausgeglichen werden, Grundvergütung und Zuschlag; bei Ausgleich 1 : 1 nach § 49
    Abs 4 Z 3 BDG nur der Zuschlag; bei anderem Freizeitausgleich nichts.
    @key 10008163/p16/abs1/satz1 @key 10008163/p16/abs1/z1 @key 10008163/p16/abs1/z2 @key 10008163/p16/abs1/s1 @key 10008163/p16/abs2/satz1
    @key 10008163/p16/abs2/z1 @key 10008163/p16/abs2/z2 -/
def teile : Ausgleich → Teile
  | .verguetung => ⟨true, true⟩
  | .freizeitEinsZuEins => ⟨false, true⟩
  | .freizeitAnders => ⟨false, false⟩

example : teile .verguetung = ⟨true, true⟩ ∧ teile .freizeitEinsZuEins = ⟨false, true⟩ ∧ teile .freizeitAnders = ⟨false, false⟩ := by decide

/-- § 16 Abs 3 Satz 2: Bemessungsgrundlage: Gehalt samt allfälliger Zulage nach § 15 Abs 3. @key 10008163/p16/abs3/satz2 -/
def bemessungsgrundlage (gehalt zulagen : Nat) : Nat := gehalt + zulagen

/-- § 16 Abs 3 Satz 1: Grundvergütung für `minuten` Überstunden als Bruch in Cent: Zähler und Nenner, ungerundet. `wochenstunden` 0 gibt es nicht
    (`none`). @key 10008163/p16/abs3/satz1 -/
def grundverguetungBruch (grundlage minuten wochenstunden : Nat) : Option (Nat × Nat) :=
  if wochenstunden = 0 then none else some (grundlage * minuten * 100, 60 * 433 * wochenstunden)

/-- § 16 Abs 4: Zuschlag in Prozent der Grundvergütung: 100 in der Nachtzeit (22 bis 6 Uhr), sonst 50. `stunde`: Uhrzeit (volle Stunde, 0 bis
    23) der geleisteten Überstunde. @key 10008163/p16/abs4/satz1 @key 10008163/p16/abs4/z1 @key 10008163/p16/abs4/z2 @key 10008163/p16/abs4/s1 -/
def zuschlagProzent (stunde : Nat) : Nat := if 22 ≤ stunde ∨ stunde < 6 then 100 else 50

example : zuschlagProzent 21 = 50 ∧ zuschlagProzent 22 = 100 ∧ zuschlagProzent 0 = 100 ∧ zuschlagProzent 5 = 100 ∧ zuschlagProzent 6 = 50 ∧
    zuschlagProzent 12 = 50 := by decide

/-- § 16 Abs 1 bis 4: Überstundenvergütung in Cent für `minuten` Überstunden mit einheitlichem Zuschlagssatz. Personenkreis: Beamtinnen und
    Beamte des Bundes. -/
def ueberstundenverguetung (a : Ausgleich) (grundlage minuten wochenstunden zuschlag : Nat) : Option Nat :=
  (grundverguetungBruch grundlage minuten wochenstunden).map fun (z, n) =>
    rundeKaufm (z * ((if (teile a).grundverguetung then 100 else 0) + (if (teile a).zuschlag then zuschlag else 0))) (n * 100)

example : ueberstundenverguetung .verguetung 346400 60 40 50 = some 3000 ∧ ueberstundenverguetung .verguetung 346400 60 40 100 = some 4000 ∧
    ueberstundenverguetung .freizeitEinsZuEins 346400 60 40 50 = some 1000 ∧ ueberstundenverguetung .freizeitAnders 346400 60 40 50 = some 0 ∧
    ueberstundenverguetung .verguetung 346400 30 40 50 = some 1500 ∧ ueberstundenverguetung .verguetung 346400 60 0 50 = none := by decide

/-- § 16 Abs 5: Die Vergütung gebührt nach Ablauf der Frist des § 49 Abs 8 BDG, schon vorher, wenn feststeht, dass ein Freizeitausgleich bis dahin
    nicht möglich sein wird. @key 10008163/p16/abs5 -/
def verguetungFaellig (fristAbgelaufen ausgleichStehtNichtMoeglichFest : Bool) : Bool := fristAbgelaufen || ausgleichStehtNichtMoeglichFest

example : verguetungFaellig false false = false ∧ verguetungFaellig true false = true ∧ verguetungFaellig false true = true := by decide

/-- § 16 Abs 6: Abrechnungszeitraum ist das Kalendervierteljahr (1 bis 4), die Überstunden werden zusammengezählt; Bruchteile werden anteilig
    vergütet (daher Minuten). @key 10008163/p16/abs6/satz1 @key 10008163/p16/abs6/satz2 @key 10008163/p16/abs6/satz3 -/
def quartal (monat : Nat) : Nat := (monat + 2) / 3

example : quartal 1 = 1 ∧ quartal 3 = 1 ∧ quartal 4 = 2 ∧ quartal 9 = 3 ∧ quartal 10 = 4 ∧ quartal 12 = 4 := by decide

/-- § 16 Abs 7 Satz 1 (nach § 17 Abs 6 auch für Sonn- und Feiertage): Die Teilnahme an Empfängen und gesellschaftlichen Veranstaltungen
    begründet, auch wenn dienstlich notwendig, weder Freizeitausgleich noch Vergütung. Für andere Zeiten sagt der Satz nichts (`offen`).
    @key 10008163/p16/abs7/satz1 @key 10008163/p17/abs6 -/
def empfangVerguetet (empfangOderGesellschaftlich : Bool) : Wertung := if empfangOderGesellschaftlich then .nein else .offen

example : empfangVerguetet true = .nein ∧ empfangVerguetet false = .offen := by decide

/-! ## Pauschalvergütung für verlängerten Dienstplan (§ 16a) -/

/-- § 16a Abs 1: Wer einen Dienstplan nach § 48 Abs 6 BDG hat, erhält für die in den Dienstplan fallende Zeit über die Wochendienstzeit eine
    monatliche Pauschalvergütung; nicht, wenn die Mehrleistungen durch Fixgehalt oder Zulage als abgegolten gelten.
    @key 10008163/p16a/abs1/satz1 @key 10008163/p16a/abs1/satz2 -/
def pauschalverguetungGebuehrt (dienstplan48Abs6 ueberWochendienstzeit mitFixgehaltOderZulageAbgegolten : Bool) : Bool :=
  dienstplan48Abs6 && ueberWochendienstzeit && !mitFixgehaltOderZulageAbgegolten

example : pauschalverguetungGebuehrt true true false = true ∧ pauschalverguetungGebuehrt true true true = false ∧
    pauschalverguetungGebuehrt false true false = false ∧ pauschalverguetungGebuehrt true false false = false := by decide

/-- § 16a Abs 2 Satz 2: Eine einheitliche Höhe für Beamtinnen und Beamte gleicher Verwendungsgruppen ist zulässig; für verschiedene Gruppen sagt der
    Satz nichts. @key 10008163/p16a/abs2/satz2 -/
def einheitlicheHoeheZulaessig (gleicheVerwendungsgruppen : Bool) : Wertung := if gleicheVerwendungsgruppen then .ja else .offen

/-- § 16a Abs 4: Sinngemäß anzuwenden sind § 15 Abs 2 letzter Satz und Abs 3 bis 6 (Einheit, Auszahlung im Voraus, Ruhen, Neubemessung):
    `GehG.Nebengebuehren.pauschaleEinheit`, `GehG.Nebengebuehren.ruhenszeitraum`. @key 10008163/p16a/abs4 -/
def einheit (gruppenpauschale : Bool) : Option Nebengebuehren.Einheit := Nebengebuehren.pauschaleEinheit .verlaengerterDienstplan gruppenpauschale

example : einheit false = some .prozentReferenzbetrag ∧ einheit true = some .prozentReferenzbetrag ∧
    einheitlicheHoeheZulaessig true = .ja ∧ einheitlicheHoeheZulaessig false = .offen := by decide

/-- § 16a Abs 5: Im Bereich des Bundesministeriums für Landesverteidigung entfällt, wenn die Voraussetzung für eine bestimmte Höhe nicht den
    ganzen Kalendermonat erfüllt ist, je Kalendertag der verhältnismäßige Teil; § 15 Abs 6 Satz 2 gilt dann nicht. Den Teiler (Kalendertage des
    Monats) gibt der Aufrufer an (der Text nennt keinen). `bmlv` falsch: Abs 5 gilt nicht (`none`). @key 10008163/p16a/abs5/satz1
    @key 10008163/p16a/abs5/satz2 -/
def bmlvAnteil (bmlv : Bool) (pauschale tageOhneVoraussetzung teiler : Nat) : Option Nat :=
  if !bmlv || teiler = 0 || teiler < tageOhneVoraussetzung then none
  else some (pauschale - rundeKaufm (pauschale * tageOhneVoraussetzung) teiler)

example : bmlvAnteil true 31000 10 31 = some 21000 ∧ bmlvAnteil false 31000 10 31 = none ∧ bmlvAnteil true 31000 0 30 = some 31000 ∧
    bmlvAnteil true 31000 31 30 = none ∧ bmlvAnteil true 31000 5 0 = none := by decide

/-! ## Sonn- und Feiertage (§ 17) -/

/-- § 17 Abs 3: Rang eines Sonn- oder Feiertagsdienstes bei turnusweiser Einteilung mit Ersatzruhezeit: der Sonn- oder Feiertagsdienst gilt als
    Werktagsdienst, die Heranziehung in der Ersatzruhezeit als Sonntagsdienst. -/
inductive Tagesrang where
  | werktag | sonntag
  deriving DecidableEq, Repr

/-- § 17 Abs 3: `turnus`: regelmäßiger Sonn- oder Feiertagsdienst im Dienstplan mit Ersatzruhezeit. @key 10008163/p17/abs3 -/
def rang (turnus sonnOderFeiertag inErsatzruhezeit : Bool) : Tagesrang :=
  if turnus && inErsatzruhezeit then .sonntag
  else if turnus then .werktag
  else if sonnOderFeiertag then .sonntag else .werktag

example : rang true true false = .werktag ∧ rang true false true = .sonntag ∧ rang false true false = .sonntag ∧ rang false false false = .werktag ∧
    rang false true true = .sonntag := by decide

/-- § 17 Abs 1 und 4: Welche Leistung für eine Stunde Dienst. -/
inductive SonntagsLeistung where
  | verguetung | zulage | keine
  deriving DecidableEq, Repr

/-- § 17 Abs 1, 3 und 4: Für Dienst an Sonntag oder Feiertag oder nach § 68 Abs 4 BDG an Stelle der Überstundenvergütung die Vergütung; im Turnus
    (Abs 3) an Sonn- oder Feiertagen die Zulage nach Abs 4, bei Heranziehung in der Ersatzruhezeit (Sonntagsdienst) die Vergütung.
    @key 10008163/p17/abs1/satz1 @key 10008163/p17/abs1/satz2 -/
def sonntagsLeistung (sonnOderFeiertag heranziehung68Abs4 turnus inErsatzruhezeit : Bool) : SonntagsLeistung :=
  if turnus && inErsatzruhezeit then .verguetung
  else if turnus && sonnOderFeiertag then .zulage
  else if sonnOderFeiertag || heranziehung68Abs4 then .verguetung else .keine

example : sonntagsLeistung true false false false = .verguetung ∧ sonntagsLeistung false true false false = .verguetung ∧
    sonntagsLeistung true false true false = .zulage ∧ sonntagsLeistung false false true true = .verguetung ∧
    sonntagsLeistung true false true true = .verguetung ∧ sonntagsLeistung false false true false = .keine ∧
    sonntagsLeistung false false false true = .keine := by decide

/-- § 17 Abs 2: Zuschlag in Prozent der Grundvergütung je Stunde eines Sonn- oder Feiertags: 100 bis einschließlich der achten, 200 ab der neunten.
    @key 10008163/p17/abs2/satz1 @key 10008163/p17/abs2/satz2 -/
def sonntagsZuschlagProzent (stunde : Nat) : Nat := if stunde ≤ 8 then 100 else 200

/-- § 17 Abs 2: Sonn- und Feiertagsvergütung in Cent für die `stunde`-te Stunde: Grundvergütung nach § 16 Abs 3 und Zuschlag, `minuten` für
    Bruchteile. @key 10008163/p17/abs5/satz3 -/
def sonntagsverguetung (grundlage minuten wochenstunden stunde : Nat) : Option Nat :=
  (grundverguetungBruch grundlage minuten wochenstunden).map fun (z, n) => rundeKaufm (z * (100 + sonntagsZuschlagProzent stunde)) (n * 100)

/-- Befund: Die neunte Stunde am Sonntag wird mit dem Dreifachen der Grundvergütung vergütet, die achte mit dem Doppelten. -/
theorem gehg_sonntag_neunte_stunde :
    sonntagsverguetung 346400 60 40 8 = some 4000 ∧ sonntagsverguetung 346400 60 40 9 = some 6000 ∧
    sonntagsverguetung 346400 30 40 9 = some 3000 ∧ sonntagsverguetung 346400 60 0 9 = none := by decide

/-- § 17 Abs 4: Sonn- oder Feiertagszulage je Stunde: 1,5 vT des Referenzbetrags nach § 3 Abs 4 (aus dem Gehalt A 2 Stufe 8). `minuten` für
    Bruchteile. @key 10008163/p17/abs4 -/
def turnusZulage (a2Stufe8 minuten : Nat) : Nat := rundeKaufm (GehG.Gehaltsschema.referenzbetrag a2Stufe8 * 15 * minuten) (10000 * 60)

example : turnusZulage 335270 60 = 528 ∧ turnusZulage 335270 30 = 264 := by decide

/-- § 17 Abs 5: Abrechnung je Kalendermonat, Überstunden an Sonn- oder Feiertagen und Stunden nach § 68 Abs 4 BDG werden zusammengezählt.
    @key 10008163/p17/abs5/satz1 @key 10008163/p17/abs5/satz2 -/
def monatsMinuten (sonnFeiertagsMinuten heranziehungsMinuten : Nat) : Nat := sonnFeiertagsMinuten + heranziehungsMinuten

example : monatsMinuten 90 45 = 135 := by decide

/-! ## Journaldienst und Bereitschaft (§§ 17a, 17b) -/

/-- Die angeordnete Dienstart außerhalb der Dienststunden. -/
inductive Anordnung where
  /-- Journaldienst (Bereitschaft und Dienstleistung). -/
  | journaldienst
  /-- § 17b Abs 1: auf Anordnung in der Dienststelle oder an einem Ort. -/
  | bereitschaftOrt
  /-- § 17b Abs 2: in der Wohnung erreichbar und bei beobachteten Umständen von sich aus tätig. -/
  | bereitschaftWohnung
  /-- § 17b Abs 3: Rufbereitschaft. -/
  | rufbereitschaft
  /-- Überstunden ohne Journaldienst oder Bereitschaft. -/
  | mehrdienst
  deriving DecidableEq, Repr

/-- Welche Nebengebühr gebührt. -/
inductive Abgeltung where
  | journaldienstzulage | bereitschaftsentschaedigung | verguetungNach16oder17
  deriving DecidableEq, Repr

/-- § 17a Abs 1, § 17b Abs 1 bis 3: Außerhalb der im Dienstplan vorgeschriebenen Dienststunden ersetzt die Journaldienstzulage die Vergütungen
    nach §§ 16 und 17, die Bereitschaftsentschädigung die Nebengebühren nach §§ 16 bis 17a. Innerhalb der Dienststunden `none`. Bemessen wird die
    Bereitschaftsentschädigung nach der Dauer (bei Abs 2 auch nach der Häufigkeit vorgeschriebener Beobachtungen).
    @key 10008163/p17a/abs1 @key 10008163/p17b/abs1 @key 10008163/p17b/abs2 @key 10008163/p17b/abs3 -/
def abgeltung (ausserhalbDienststunden : Bool) (a : Anordnung) : Option Abgeltung :=
  if !ausserhalbDienststunden then none
  else some (match a with
    | .journaldienst => .journaldienstzulage
    | .bereitschaftOrt | .bereitschaftWohnung | .rufbereitschaft => .bereitschaftsentschaedigung
    | .mehrdienst => .verguetungNach16oder17)

/-- Befund: Für angeordnete Bereitschaft außerhalb der Dienststunden gebührt die Bereitschaftsentschädigung an Stelle der Überstundenvergütung und
    der Journaldienstzulage. -/
theorem gehg_bereitschaft_verdraengt_ueberstunden :
    abgeltung true .rufbereitschaft = some .bereitschaftsentschaedigung ∧ abgeltung true .bereitschaftOrt = some .bereitschaftsentschaedigung ∧
    abgeltung true .bereitschaftWohnung = some .bereitschaftsentschaedigung ∧ abgeltung true .journaldienst = some .journaldienstzulage ∧
    abgeltung true .mehrdienst = some .verguetungNach16oder17 ∧ abgeltung false .rufbereitschaft = none := by decide

/-! ## Nachbarfälle -/

example : bemessungsgrundlage 300000 20000 = 320000 ∧ bmlvAnteil true 31000 0 1 = some 31000 ∧ bmlvAnteil true 31000 31 31 = some 0 ∧
    turnusZulage 335270 60000 = 528353 := by decide

end AustrianLawLean.GehG.Mehrdienste
