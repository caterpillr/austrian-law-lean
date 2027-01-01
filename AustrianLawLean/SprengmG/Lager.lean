import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sprengmittelgesetz 2010 (Gesetzesnummer 20006570): Verzeichnisse, Lagerung und Lager

Fassung: RIS, Bundesrecht, Sprengmittelgesetz 2010 (Gesetzesnummer `20006570`), geltende Fassung am 30. Dezember 2026.
Dokumentnummern der geltenden Fassungen:
§ 33 (`NOR40175953`) (seit 1. 4. 2016), § 34 (`NOR40112218`) und § 35 (`NOR40112219`), diese seit 1. 1. 2010.

Frühere Fassung, gelesen: § 33 `NOR40112217` (bis 31. 3. 2016); Abs 1 nannte die Bereitstellung nicht, Abs 2, 4 und 5 sind
gleich.

Modelliert sind die Verzeichnisse (Pflicht, zehn Jahre, Gewerbeende, Auftrag bei Mängeln), die Lagerung außerhalb
bewilligter Lager (zehn Kilogramm), die Höchstbelagsmenge unter zehn Tonnen, die Bewilligung eines Lagers und die
Überprüfung alle drei Jahre oder jedes Jahr.

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2010 (§ 47 Abs 1). `ueberpruefungVersaeumt` und `verzeichnisAufbewahrung` geben für ein
Ausgangsdatum vor diesem Tag `none`. Zur Änderung früher bewilligter Lager (§ 48 Abs 5) und zur Bewilligung von Lagern bis zur neuen Verordnung (§ 48 Abs 6)
siehe dort; nicht modelliert.

## Annahmen und Lesarten

* Alle Funktionen setzen voraus, dass das Gesetz nach § 2 Abs 1 bis 3 gilt; die Ausnahmen (etwa für Gebietskörperschaften
  oder Lager nach dem MinroG) sind keine Eingaben.
* Mengen sind Gramm; bei § 34 Abs 2 ist die ganze außerhalb bewilligter Lager an einem Ort gelagerte Menge an Schieß- und
  Sprengmitteln anzugeben (**Lesart**).
* Die zehn Jahre laufen bis zum Ende des zehnten Jahrestags des letzten Eintrags (§ 32 Abs 2 AVG, **Lesart**).
* Die Überprüfungsfrist der Behörde (§ 35 Abs 5) an einem freien Tag und im Frühjahr 2020 ist `offen`
  (`GrundverkehrFrist.behoerdenfrist`, **Lesart**: wie eine Frist, die der Behörde läuft).

## Rechtsprechung

Normsuchen im RIS am 1. 1. 2027 zu „SprengmG 2010“ §§ 33, 34 und 35 (Justiz, VwGH, LVwG): kein Rechtssatz.

## Befunde

* **Lagern ohne Lager (`lagerung`):** Bis zehn Kilogramm braucht es kein bewilligtes Lager, ein Gramm darüber schon. Auch die
  Kleinmenge ist nicht frei aufzubewahren: Besitz braucht eine Bewilligung (§ 22), und § 23 der Sprengmittellagerverordnung verlangt
  einen geeigneten Raum und ein versperrtes Behältnis (`SprengmG.Kleinmenge`).
* **Lager (`hoechstbelagErlaubt`, `pruefAbstandJahre`):** Die Höchstbelagsmenge muss unter zehn Tonnen bleiben. Bis 500
  Kilogramm wird spätestens alle drei Jahre geprüft, darüber jedes Jahr.
* **Verzeichnisse (`verzeichnisAufbewahrung`):** Bei Ende der Gewerbeberechtigung sind sie der Behörde zu übergeben, auch
  vor Ablauf der zehn Jahre.

## Nicht modelliert

* Sprengmittellagerverordnung (Gesetzesnummer `20007123`): § 23 steht in `SprengmG.Kleinmenge`; die Bauvorschriften für Lager (§§ 3 bis 22) und § 25 (Übergang) sind nicht modelliert.
  `stehtNichtEntgegen` sagt nichts darüber.
* Bergbau-Sprengmittellagerungsverordnung (Gesetzesnummer `20007637`): Lagern durch Bergbauberechtigte und Fremdunternehmer
  für Zwecke des MinroG.
* Die Verordnung nach § 35 Abs 2 und 3 (Bauweise, Behältnisse, Betriebsvorschriften), die Muster der Anlage H,
  § 2 Abs 3 (ausgenommene Lager), § 48 Abs 3 bis 6 (Übergang).
* Aufzeichnungen der Händler ohne Verzeichnispflicht (§ 12h Abs 3).
* § 33 Abs 3 (gesondertes Verzeichnis bei Mischladegeräten) und § 41 (Verfall).
* Die örtliche Zuständigkeit (§ 35 Abs 1 Satz 2) und Überprüfungen bei Anhaltspunkten außerhalb der Frist sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34, 35 Sprengmittelgesetz 2010 (Verzeichnisse, Kleinmengen, Lager) | `lagerung`, `pruefAbstandJahre`, `verzeichnisAufbewahrung`

namespace AustrianLawLean.SprengmG.Lager

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)

/-- Inkrafttreten (§ 47 Abs 1). -/
def inkrafttreten : Datum := ⟨2010, 1, 1⟩

/-- § 34 Abs 2: Kleinmengen bis zehn Kilogramm, in Gramm. -/
def kleinmengeGramm : Nat := 10000

/-- Steht § 34 der Lagerung entgegen? -/
inductive Lagerung where
  /-- § 34 steht nicht entgegen. Auflagen, Verordnung und Höchstmenge des Scheines bleiben zu prüfen. -/
  | stehtNichtEntgegen
  /-- Außerhalb eines bewilligten Lagers mehr als zehn Kilogramm. -/
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- § 34: in bewilligten Lagern oder als Kleinmenge bis zehn Kilogramm.
    @key 20006570/p34/abs1
    @key 20006570/p34/abs2 -/
def lagerung (imBewilligtenLager : Wertung) (gramm : Nat) : Lagerung :=
  if gramm ≤ kleinmengeGramm then .stehtNichtEntgegen
  else match imBewilligtenLager with
    | .ja => .stehtNichtEntgegen
    | .nein => .verboten
    | .offen => .offen

/-- § 35 Abs 4: Die Höchstbelagsmenge eines Lagers darf zehn Tonnen nicht erreichen.
    @key 20006570/p35/abs4 -/
def hoechstbelagErlaubt (gramm : Nat) : Bool := gramm < 10000000

/-- § 35 Abs 1 und 2: Errichtung oder wesentliche Änderung braucht eine Bewilligung; sie ist zu erteilen, wenn der Schutz von
    außen auf das Lager und nach außen auf Menschen, Umwelt und fremdes Eigentum gewährleistet ist. Das Ergebnis `nein`
    für eine Höchstbelagsmenge ab zehn Tonnen folgt aus Abs 4.
    @key 20006570/p35/abs1/satz1
    @key 20006570/p35/abs2/satz1
    @nicht-modelliert 20006570/p35/abs1/satz2: örtliche Zuständigkeit nach dem Ort des Lagers
    @nicht-modelliert 20006570/p35/abs2/satz2: Verordnung des Bundesministers für Inneres
    @nicht-modelliert 20006570/p35/abs3: Verordnung über die Lagerung von Kleinmengen -/
def lagerBewilligungZuErteilen (schutzVonAussen schutzNachAussen : Wertung) (hoechstbelagGramm : Nat) : Wertung :=
  Wertung.und (Wertung.und schutzVonAussen schutzNachAussen) (Wertung.ofBool (hoechstbelagErlaubt hoechstbelagGramm))

/-- § 35 Abs 5: Jahre zwischen zwei Überprüfungen. Bis 500 Kilogramm drei, sonst eines. -/
def pruefAbstandJahre (hoechstbelagGramm : Nat) : Nat :=
  if hoechstbelagGramm ≤ 500000 then 3 else 1

/-- § 35 Abs 5: Hat die Behörde die Überprüfung am Tag `tag` versäumt? `none`: letzte Überprüfung vor dem 1. 1. 2010.
    @key 20006570/p35/abs5/satz1 -/
def ueberpruefungVersaeumt (letzte : Datum) (hoechstbelagGramm : Nat) (tag : Datum) : Option Wertung :=
  if letzte.lt inkrafttreten then none
  else some (Wertung.nicht
    (behoerdenfrist letzte (letzte.plusJahre (pruefAbstandJahre hoechstbelagGramm)) tag))

/-- § 35 Abs 5: Muss die Behörde am Tag `tag` prüfen, weil die Frist versäumt ist oder Anhaltspunkte für Verstöße vorliegen?
    @key 20006570/p35/abs5/satz2 -/
def ueberpruefungGeboten (letzte : Datum) (hoechstbelagGramm : Nat) (tag : Datum) (anhaltspunkte : Wertung) :
    Option Wertung :=
  if anhaltspunkte = .ja then some .ja
  else (ueberpruefungVersaeumt letzte hoechstbelagGramm tag).map (Wertung.oder anhaltspunkte)

/-- Was die Behörde nach einer Überprüfung oder bei Mängeln der Verzeichnisse tut. -/
inductive Schritt where
  /-- Kein Mangel. -/
  | keiner
  /-- Herstellung des rechtmäßigen Zustands binnen angemessener Frist auftragen. -/
  | auftrag
  /-- Verfahren zur Entziehung einleiten. -/
  | entziehungsverfahren
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 6 Satz 1 und 2, § 33 Abs 5: Auftrag bei Mängeln; wird er nicht (fristgerecht) erfüllt, Entziehungsverfahren.
    `mangel` meint den bei der Prüfung festgestellten Mangel, `auftragAbgelaufen` sagt, ob ein Auftrag erteilt wurde und seine
    Frist abgelaufen ist, `erfuellt`, ob der Zustand inzwischen hergestellt ist, `fristgerecht`, ob das binnen der Frist geschah.
    Wer erst nach Fristablauf erfüllt, dem Auftrag also nicht fristgerecht entsprochen hat, kommt ins Entziehungsverfahren.
    § 33 Abs 5 sagt nur ‚nicht entsprochen‘, ohne ‚fristgerecht‘; weil der Auftrag eine Frist setzt, gilt dort dasselbe (**Lesart**).
    Nicht erfüllt und zugleich fristgerecht erfüllt ist eine unmögliche Eingabe (`offen`).
    § 12h Abs 3 (Aufzeichnungen der Händler, § 33 Abs 4 und 5 sinngemäß) ist nicht modelliert.
    @key 20006570/p35/abs6/satz1
    @key 20006570/p35/abs6/satz2
    @key 20006570/p33/abs5 -/
def schritt (mangel auftragAbgelaufen erfuellt fristgerecht : Wertung) : Schritt :=
  match mangel with
  | .nein => .keiner
  | .offen => .offen
  | .ja => match auftragAbgelaufen, erfuellt, fristgerecht with
    | _, .nein, .ja => .offen
    | _, _, .ja => .keiner
    | .nein, .ja, _ => .keiner
    | .nein, _, _ => .auftrag
    | .ja, _, .nein => .entziehungsverfahren
    | _, _, _ => .offen

/-- § 35 Abs 6 Satz 3: Bei einem festgestellten Mangel darf die Sicherstellung angeordnet werden, wenn Gefahr im Verzug ist und die weitere Lagerung eine
    unverhältnismäßige Gefährdung der öffentlichen Sicherheit darstellt (beides notwendig; eine Pflicht ist es nicht).
    @key 20006570/p35/abs6/satz3 -/
def sicherstellungDarfAngeordnet (mangel gefahrImVerzug unverhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und mangel (Wertung.und gefahrImVerzug unverhaeltnismaessig)

/-- § 33 Abs 1 und 2: Besitzer führen Verzeichnisse; Besitzer nur von Schießmitteln nicht, wenn und soweit deren Lagerung
    keine Bewilligung braucht. `ja` heißt, dass ein Verzeichnis zu führen ist, nicht für welche Mengen (‚wenn und
    soweit‘).
    @key 20006570/p33/abs1/satz1
    @key 20006570/p33/abs2
    @nicht-modelliert 20006570/p33/abs1/satz2: Muster der Anlage H
    @nicht-modelliert 20006570/p33/abs3: gesondertes Verzeichnis bei Mischladegeräten -/
def verzeichnisZuFuehren (besitzer nurSchiessmittel lagerungOhneBewilligung : Wertung) : Wertung :=
  Wertung.und besitzer (Wertung.nicht (Wertung.und nurSchiessmittel lagerungOhneBewilligung))

/-- Was am Tag `tag` mit einem Verzeichnis zu tun ist. -/
inductive Aufbewahrung where
  | aufbewahren
  /-- Schließen und unverzüglich der Behörde übergeben. -/
  | uebergeben
  /-- Die zehn Jahre sind vorbei. Andere Vorschriften können länger verlangen. -/
  | fristVorbei
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 4: mindestens zehn Jahre ab dem letzten Eintrag; bei Gewerbebetrieben sind die Verzeichnisse mit dem Ende der
    Gewerbeberechtigung zu schließen und der Behörde zu übergeben. `gewerbeEndet` sagt, ob ein Gewerbebetrieb vorliegt,
    dessen Berechtigung geendet hat. `none`: letzter Eintrag vor dem 1. 1. 2010 (§ 48 Abs 3 nicht modelliert).
    @key 20006570/p33/abs4 -/
def verzeichnisAufbewahrung (letzterEintrag tag : Datum) (gewerbeEndet : Wertung) : Option Aufbewahrung :=
  if letzterEintrag.lt inkrafttreten then none
  else some (match gewerbeEndet with
    | .ja => .uebergeben
    | .offen => .offen
    | .nein =>
      if (letzterEintrag.plusJahre 10).lt tag then .fristVorbei else .aufbewahren)

/-! ## Beispiele -/

example : lagerung .nein 10000 = .stehtNichtEntgegen := by decide
example : lagerung .nein 10001 = .verboten := by decide
example : lagerung .ja 10001 = .stehtNichtEntgegen := by decide
example : lagerung .offen 10001 = .offen := by decide

example : hoechstbelagErlaubt 9999999 = true := by decide
example : hoechstbelagErlaubt 10000000 = false := by decide
example : lagerBewilligungZuErteilen .ja .ja 9999999 = .ja := by decide
example : lagerBewilligungZuErteilen .ja .ja 10000000 = .nein := by decide
example : lagerBewilligungZuErteilen .ja .offen 100 = .offen := by decide
example : lagerBewilligungZuErteilen .nein .offen 100 = .nein := by decide

example : pruefAbstandJahre 500000 = 3 := by decide
example : pruefAbstandJahre 500001 = 1 := by decide
/- Letzte Überprüfung Montag, 2. 3. 2026; bei 500 kg bis Freitag, 2. 3. 2029, darüber bis Dienstag, 2. 3. 2027. -/
example : ueberpruefungVersaeumt ⟨2026, 3, 2⟩ 500000 ⟨2029, 3, 2⟩ = some .nein := by decide +kernel
example : ueberpruefungVersaeumt ⟨2026, 3, 2⟩ 500000 ⟨2029, 3, 3⟩ = some .ja := by decide +kernel
example : ueberpruefungVersaeumt ⟨2026, 3, 2⟩ 500001 ⟨2027, 3, 3⟩ = some .ja := by decide +kernel
/- Ende am Sonntag, 14. 3. 2027 (letzte 14. 3. 2026): am Montag offen. -/
example : ueberpruefungVersaeumt ⟨2026, 3, 14⟩ 600000 ⟨2027, 3, 15⟩ = some .offen := by decide +kernel
example : ueberpruefungVersaeumt ⟨2009, 3, 14⟩ 600000 ⟨2027, 3, 15⟩ = none := by decide +kernel
example : ueberpruefungGeboten ⟨2026, 3, 2⟩ 500000 ⟨2026, 4, 1⟩ .ja = some .ja := by decide +kernel
example : ueberpruefungGeboten ⟨2026, 3, 2⟩ 500000 ⟨2026, 4, 1⟩ .nein = some .nein := by decide +kernel
example : ueberpruefungGeboten ⟨2009, 3, 2⟩ 500000 ⟨2026, 4, 1⟩ .ja = some .ja := by decide +kernel

example : schritt .nein .nein .nein .nein = .keiner := by decide
example : schritt .ja .nein .nein .nein = .auftrag := by decide
example : schritt .ja .ja .nein .nein = .entziehungsverfahren := by decide
example : schritt .ja .ja .ja .ja = .keiner := by decide
/- Erfüllt, aber erst nach Ablauf der Frist: Entziehungsverfahren. -/
example : schritt .ja .ja .ja .nein = .entziehungsverfahren := by decide
example : schritt .ja .nein .ja .offen = .keiner := by decide
example : schritt .ja .ja .ja .offen = .offen := by decide
example : schritt .offen .nein .nein .nein = .offen := by decide
/- Unmöglich: nicht erfüllt, aber fristgerecht erfüllt. -/
example : schritt .ja .ja .nein .ja = .offen := by decide
example : schritt .ja .nein .nein .ja = .offen := by decide

example : sicherstellungDarfAngeordnet .ja .ja .ja = .ja := by decide
example : sicherstellungDarfAngeordnet .ja .nein .ja = .nein := by decide
example : verzeichnisZuFuehren .ja .ja .ja = .nein := by decide
example : verzeichnisZuFuehren .ja .ja .nein = .ja := by decide
example : verzeichnisZuFuehren .ja .nein .ja = .ja := by decide
example : verzeichnisZuFuehren .nein .nein .nein = .nein := by decide

/- Letzter Eintrag 2. 3. 2016: bis einschließlich 2. 3. 2026 aufbewahren, ab 3. 3. 2026 vorbei. -/
example : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2026, 3, 1⟩ .nein = some .aufbewahren := by decide
example : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2026, 3, 2⟩ .nein = some .aufbewahren := by decide
example : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2026, 3, 3⟩ .nein = some .fristVorbei := by decide
example : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2017, 1, 1⟩ .ja = some .uebergeben := by decide
example : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2017, 1, 1⟩ .offen = some .offen := by decide
example : verzeichnisAufbewahrung ⟨2009, 3, 2⟩ ⟨2017, 1, 1⟩ .nein = none := by decide

/-! ## Sätze -/

/-- § 35 Abs 4: Ein Lager darf zehn Tonnen nicht erreichen; genau zehn Tonnen sind zu viel. -/
theorem sprengm_hoechstbelag_zehn_tonnen : hoechstbelagErlaubt 10000000 = false ∧ hoechstbelagErlaubt 9999999 = true := by
  decide

/-- § 35 Abs 5: Bis 500 Kilogramm wird spätestens alle drei Jahre geprüft, darüber jedes Jahr, bei Anhaltspunkten auch früher. -/
theorem sprengm_pruefung_nach_groesse : pruefAbstandJahre 500000 = 3 ∧ pruefAbstandJahre 500001 = 1 ∧
    ueberpruefungGeboten ⟨2026, 3, 2⟩ 500000 ⟨2026, 4, 1⟩ .ja = some .ja := by decide +kernel

/-- § 34: Wenn die Menge wächst, wird aus einem Verbot nie wieder eine zulässige Lagerung: Ist eine Menge außerhalb
    bewilligter Lager verboten, ist es jede größere auch. -/
theorem mehr_bleibt_verboten (w : Wertung) (a b : Nat) (hab : a ≤ b) (h : lagerung w a = .verboten) :
    lagerung w b = .verboten := by
  unfold lagerung at h ⊢
  split at h
  · cases h
  · rw [ite_eq_right (by omega)]; exact h

example : lagerung .nein 50000 = .verboten := mehr_bleibt_verboten .nein 10001 50000 (by decide) (by decide)

/-- § 35 Abs 5: Größere Lager werden nie seltener geprüft. -/
theorem groesser_haeufiger (a b : Nat) (h : a ≤ b) : pruefAbstandJahre b ≤ pruefAbstandJahre a := by
  unfold pruefAbstandJahre
  split <;> split <;> omega

example : pruefAbstandJahre 600000 ≤ pruefAbstandJahre 400000 := groesser_haeufiger _ _ (by decide)

end AustrianLawLean.SprengmG.Lager
