import AustrianLawLean.WrBuG.Ausschank
import AustrianLawLean.Buschenschank.Fristen

/-!
# Wiener Buschenschankgesetz: Herkunft, Zukauf und Erlöschen, Preisregel, Speisen und Strafen (§§ 2, 3, 5, 8, 10, 12 WrBuG)

Quelle: RIS, Landesrecht konsolidiert Wien, Fassung vom 25. Dezember 2026, Gesetzesnummer 20000297:
§ 2 (`LWI40005436`), § 3 (`LWI40005437`), § 5 (`LWI40005439`), § 8 (`LWI40005442`), § 12 (`LWI40005446`), alle seit
25. 10. 2013; § 10 (`LWI40013322`, seit 19. 2. 2019).

§ 2 Abs 3: „… wenn der betreffende Wein- oder Obstgarten in der Luftlinie nicht mehr als zehn Kilometer von der Wiener
Landesgrenze entfernt ist.“
§ 3 Abs 2: „… nicht innerhalb der letzten zwei Jahre für den Ausschank in seinem Buschenschankbetrieb Trauben,
Traubensaft, Maische, Most, Sturm, Wein, Pressobst, Obstsaft, Obstmost oder Obstwein zugekauft haben.“
§ 5 Abs 2: „Das Recht zur Ausübung des Buschenschankes erlischt, wenn der Buschenschenker seine Betriebsstätte in Wien
aufgibt.“, „… erlischt das Recht ebenfalls, und zwar auf die Dauer von zwei Jahren.“
§ 8 Abs 1: „Buschenschenker dürfen an Personen, die durch Trunkenheit, durch ihr sonstiges Verhalten oder ihren Zustand
die Ruhe und Ordnung im Betrieb stören, keine alkoholischen Getränke ausschenken.“
§ 10 Abs 1: „… mindestens eine Sorte eines kalten nichtalkoholischen Getränkes zu einem nicht höheren Preis
auszuschenken als das am billigsten angebotene kalte alkoholische Getränk (ausgenommen Obstwein) …“,
„Der Preisvergleich hat jeweils auf der Grundlage des hochgerechneten Preises für einen Liter der betroffenen Getränke
zu erfolgen.“
§ 12 Abs 1: „… mit einer Geldstrafe bis zu 1 400 Euro zu bestrafen.“
§ 12 Abs 2: „… bei erstmaliger Übertretung die Untersagung der Ausübung des Buschenschankes anzudrohen und bei
mehrmaliger einschlägiger Übertretung die Ausübung des Buschenschankes zu untersagen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH nach der Norm „BuschenschankG Wr“: 17 Treffer, alle angesehen. Zu den hier
gerechneten Bestimmungen erging keiner; VwGH 11. 12. 1984, 84/05/0154 (ECLI:AT:VWGH:1984:1984050154.X03) nennt eine
frühere Fassung des § 5 Abs 2 mit 300 Ausschanktagen, die es nicht mehr gibt.

## Lesarten

* **Ende der zwei Jahre (§ 5 Abs 2).** Das Modell rechnet ab dem Tag des Zukaufs (den Beginn nennt das Gesetz nicht);
  am zweiten Jahrestag ist die Antwort `offen`, davor gesperrt, danach nicht mehr.
* **Traubenzukauf (§ 3 Abs 3).** Nur Trauben, nur im Umfang des Ernteausfalls und nur aus der Weinbauregion Wien.
* **Preisvergleich ohne alkoholisches Vergleichsgetränk.** Wird kein kaltes alkoholisches Getränk außer Obstwein
  angeboten, verlangt die Regel nur, dass überhaupt ein kaltes alkoholfreies Getränk angeboten wird.

## Geltungsbeginn

Jede Funktion, deren Antwort von der Fassung abhängt, nimmt einen Stichtag oder Ereignistag und gibt vor dem
Inkrafttreten der angewendeten Fassung `none` (reine Vergleiche ohne Rechtsbezug wie `jeLiterNichtTeurer` tun das nicht).
`strafbar` beginnt am 1. 4. 2023, weil erst seit dann die aufgezählten Absätze des § 4 in dieser Fassung stehen.

## Befunde

* **Ein Liter gegen den anderen.** Ein kleines Glas kann billiger und trotzdem zu teuer sein: Entscheidend ist der Preis
  je Liter (`preisregel_je_liter`).
* **Zukauf sperrt zwei Jahre; bei Aufgabe der Betriebsstätte nennt das Gesetz keine Frist**
  (`zukauf_sperrt_zwei_jahre`, `erloschen_grenzen`).

## Nicht modelliert

* § 3 Abs 1 (nur die Berechtigten des § 1), § 6 (Zeichen und Tafel), § 9 (Zustand der Räume, Aufträge), § 14.
* § 2 Abs 1 (Zusammensetzung von Obstwein, Destillate aus eigener Erzeugung).
* § 8 Abs 2 (Anschlag mit dem Jugendschutzhinweis).
* § 10 Abs 1: die besondere Kennzeichnung des günstigen alkoholfreien Getränkes; `preisregelErfuellt` prüft nur den Preis.
* Die Aufzählung der kalten Speisen in § 10 Abs 2 im Einzelnen und das Verbot von Spielen und Tanzveranstaltungen
  (§ 10 Abs 3).
* Das Verhältnis der Buschenschank zur Gewerbeordnung 1994 (§ 111 Abs 2 Z 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 8, 10, 12 WrBuG | `preisregel_je_liter`, `zukauf_sperrt_zwei_jahre`

namespace AustrianLawLean.WrBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-! ## Herkunft und Zukauf (§§ 2, 3) -/

/-- § 2 Abs 2 und 3: Rohprodukt aus Wien oder, bei Betriebsstätte in Wien, aus höchstens 10 000 m Luftlinie Entfernung
    von der Landesgrenze (bei Teilflächen der nächste Teil). -/
def herkunftZulaessig (stichtag : Datum) (inWien betriebsstaetteInWien : Bool) (entfernungMeter : Nat) : Option Bool :=
  abFassung ⟨2013, 10, 25⟩ stichtag (inWien || (betriebsstaetteInWien && decide (entfernungMeter ≤ 10000)))

/-- Die in § 3 Abs 2 genannten Waren. -/
inductive Ware where
  | trauben
  | traubensaft
  | maische
  | most
  | sturm
  | wein
  | pressobst
  | obstsaft
  | obstmost
  | obstwein
  deriving Repr, DecidableEq

/-- § 3 Abs 2 und 3: Ist dieser Zukauf von der Ausnahme gedeckt? Nur Trauben, nur bis zur Menge des Ausfalls und nur aus
    der Weinbauregion Wien. -/
def zukaufErlaubt (stichtag : Datum) (ware : Ware) (zugekauftKg ausfallKg : Nat) (regionWien : Bool) : Option Bool :=
  abFassung ⟨2013, 10, 25⟩ stichtag
    (decide (ware = .trauben) && decide (zugekauftKg ≤ ausfallKg) && regionWien)

/-! ## Erlöschen (§ 5 Abs 2 und 3) -/

/-- § 5 Abs 2 zweiter Satz mit § 3 Abs 2: Ist das Recht am Tag `tag` wegen eines verbotenen Zukaufs am `zukauf`
    erloschen? Zwei Jahre lang; der Jahrestag selbst ist `offen`. -/
def gesperrtWegenZukauf (zukauf tag : Datum) : Option Wertung :=
  abFassung ⟨2013, 10, 25⟩ zukauf
    (if Datum.lt tag zukauf then .nein
     else if Datum.lt tag (zukauf.plusJahre 2) then .ja
     else if tag = zukauf.plusJahre 2 then .offen else .nein)

/-- § 5 Abs 2 und 3: Erloschen bei Aufgabe der Betriebsstätte in Wien oder während der Sperre nach Zukauf. Nach Abs 3
    erlischt dann auch ein Recht zur vorübergehenden Ausübung nach § 4 Abs 3a; das Ergebnis gilt für beide. -/
def erloschen (stichtag : Datum) (betriebsstaetteAufgegeben : Bool) (sperre : Wertung) : Option Wertung :=
  abFassung ⟨2013, 10, 25⟩ stichtag (Wertung.oder (Wertung.ofBool betriebsstaetteAufgegeben) sperre)

/-! ## Speisen (§ 10 Abs 2) -/

/-- § 10 Abs 2: Warme Speisen sind ausgeschlossen; eine kalte ist gestattet, wenn sie unter die Aufzählung fällt
    (`genannt`, Zuordnung als Wertung). -/
def speiseZulaessig (stichtag : Datum) (warm : Bool) (genannt : Wertung := .offen) : Option Wertung :=
  abFassung ⟨2019, 2, 19⟩ stichtag (if warm then .nein else genannt)

/-! ## Ausschank an Störende und Preisregel (§§ 8, 10) -/

/-- § 8 Abs 1: Alkohol an eine Person, die (festgestellt) durch Trunkenheit, Verhalten oder Zustand die Ruhe und
    Ordnung stört, ist verboten. Für andere Personen sagt der Absatz nichts (`none`); das Jugendschutzrecht bleibt. -/
def alkoholAusschankVerboten (stichtag : Datum) (stoertRuheUndOrdnung : Bool) : Option Bool :=
  if stoertRuheUndOrdnung then abFassung ⟨2013, 10, 25⟩ stichtag true else none

/-- Ein kaltes Getränk der Karte. -/
structure Getraenk where
  preisCent : Nat
  milliliter : Nat
  deriving Repr, DecidableEq

/-- Ist `a` je Liter nicht teurer als `b`? Kreuzweise gerechnet, ohne zu runden. -/
def jeLiterNichtTeurer (a b : Getraenk) : Bool := decide (a.preisCent * b.milliliter ≤ b.preisCent * a.milliliter)

/-- § 10 Abs 1 (nur der Preis): Mindestens ein kaltes alkoholfreies Getränk ist je Liter nicht teurer als jedes kalte
    alkoholische Getränk ohne Obstwein. Die Kennzeichnungspflicht ist nicht geprüft. Ein Getränk mit 0 ml ist keine
    gültige Eingabe (`none`). -/
def preisregelErfuellt (stichtag : Datum) (alkoholfrei alkoholisch : List Getraenk) : Option Bool :=
  if (alkoholfrei ++ alkoholisch).any (fun g => g.milliliter == 0) then none
  else abFassung ⟨2019, 2, 19⟩ stichtag (alkoholfrei.any fun n => alkoholisch.all fun a => jeLiterNichtTeurer n a)

/-! ## Strafen (§ 12) -/

/-- Höchststrafe in Cent. -/
def hoechststrafeCent : Nat := 140000

/-- § 12 Abs 1: Die aufgezählten Bestimmungen; `absatz` als Zeichenkette, weil § 4 Buchstabenabsätze hat. Strafbar ist
    auch, wer den auf Grund des Gesetzes ergangenen Verordnungen und Bescheiden zuwiderhandelt. Wo ein Absatz
    selbst nicht aufgezählt ist, aber eine Verordnung oder einen Bescheid trägt, entscheidet er allein daher nicht (`none`):
    § 4 Abs 3b und 3d, § 11 Abs 3 und 5 und § 12 Abs 2 (Untersagung), § 7 Abs 2 und 4 (Ausschankzeit), § 9 Abs 2 und 3. -/
def strafbar (stichtag : Datum) (paragraph : Nat) (absatz : String) : Option Bool :=
  if decide (paragraph = 4 ∧ absatz ∈ ["3b", "3d"]) || decide (paragraph = 7 ∧ absatz ∈ ["2", "4"]) ||
      decide (paragraph = 9 ∧ absatz ∈ ["2", "3"]) || decide (paragraph = 11 ∧ absatz ∈ ["3", "5"]) ||
      decide (paragraph = 12 ∧ absatz = "2") then none else
  abFassung ⟨2023, 4, 1⟩ stichtag
    (decide (paragraph = 2 ∧ absatz ∈ ["1", "2"]) || decide (paragraph = 3) || decide (paragraph = 8) ||
      decide (paragraph = 10) || decide (paragraph = 4 ∧ absatz ∈ ["1", "3", "3c", "3e", "3f", "3g"]) ||
      decide (paragraph = 5 ∧ absatz ∈ ["1", "2"]) || decide (paragraph = 6 ∧ absatz ∈ ["1", "3"]) ||
      decide (paragraph = 7 ∧ absatz ∈ ["1", "3"]) || decide (paragraph = 9 ∧ absatz = "1") ||
      decide (paragraph = 11 ∧ absatz = "4"))

/-- Zulässige Höhe der Geldstrafe. -/
def geldstrafeZulaessig (tattag : Datum) (cent : Nat) : Option Bool :=
  abFassung ⟨2013, 10, 25⟩ tattag (decide (cent ≤ hoechststrafeCent))

/-- Folge des § 12 Abs 2 nach der `nr`-ten rechtskräftig bestraften einschlägigen Übertretung. -/
inductive Folge where
  | androhung
  | untersagung
  deriving Repr, DecidableEq

/-- § 12 Abs 2: Beim ersten Mal Androhung, bei mehrmaliger einschlägiger Übertretung Untersagung. -/
def folgeNachStrafe (stichtag : Datum) (nr : Nat) : Option Folge :=
  if nr == 0 then none
  else abFassung ⟨2013, 10, 25⟩ stichtag (if nr = 1 then .androhung else .untersagung)

/-- § 12 Abs 2 letzter Halbsatz: höchstens zwei Jahre (24 Monate). -/
def untersagungsdauerZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  abFassung ⟨2023, 4, 1⟩ stichtag (decide (monate ≤ 24))

/-! ## Sätze und Beispiele -/

/-- § 2 Abs 3: 10 000 m ja, 10 001 m nein; ohne Betriebsstätte in Wien nein. -/
theorem herkunft_grenze_wien : herkunftZulaessig ⟨2026, 9, 1⟩ false true 10000 = some true ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ false true 10001 = some false ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ false false 0 = some false ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ true false 99999 = some true ∧
    herkunftZulaessig ⟨2013, 10, 24⟩ true true 0 = none := by decide

/-- § 3 Abs 3: Nur Trauben, nur bis zum Ausfall, nur aus der Region Wien. -/
theorem traubenzukauf : zukaufErlaubt ⟨2026, 9, 1⟩ .trauben 100 100 true = some true ∧
    zukaufErlaubt ⟨2026, 9, 1⟩ .trauben 101 100 true = some false ∧
    zukaufErlaubt ⟨2026, 9, 1⟩ .trauben 1 100 false = some false ∧
    zukaufErlaubt ⟨2026, 9, 1⟩ .wein 1 100 true = some false ∧
    zukaufErlaubt ⟨2026, 9, 1⟩ .sturm 1 100 true = some false := by decide

/-- § 5 Abs 2: Zukauf am 1. Oktober 2026: bis 30. September 2028 gesperrt, am Jahrestag offen, ab 2. Oktober frei. -/
theorem zukauf_sperrt_zwei_jahre :
    gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ = some .nein ∧
    gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = some .ja ∧
    gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2028, 9, 30⟩ = some .ja ∧
    gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2028, 10, 1⟩ = some .offen ∧
    gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2028, 10, 2⟩ = some .nein ∧
    gesperrtWegenZukauf ⟨2013, 1, 1⟩ ⟨2014, 1, 1⟩ = none := by decide

/-- § 5 Abs 2: Aufgabe der Betriebsstätte sperrt auch ohne Zukauf. -/
theorem erloschen_grenzen : erloschen ⟨2026, 1, 1⟩ true .nein = some .ja ∧
    erloschen ⟨2026, 1, 1⟩ false .ja = some .ja ∧ erloschen ⟨2026, 1, 1⟩ false .nein = some .nein ∧
    erloschen ⟨2026, 1, 1⟩ false .offen = some .offen := by decide

/-- § 10 Abs 2: warm nie, kalt nach der Aufzählung. -/
theorem speise_grenzen_wien : speiseZulaessig ⟨2026, 1, 1⟩ true .ja = some .nein ∧
    speiseZulaessig ⟨2026, 1, 1⟩ false .ja = some .ja ∧ speiseZulaessig ⟨2026, 1, 1⟩ false = some .offen ∧
    speiseZulaessig ⟨2019, 2, 18⟩ false .ja = none := by decide

/-- § 10 Abs 1: Ein Achtel Wein um 3,00 Euro (24 Euro je Liter) und ein Viertel Traubensaft um 6,00 Euro (24 Euro je
    Liter) erfüllen die Regel; um 6,01 Euro nicht. Ein billigeres kleines Glas mit höherem Literpreis hilft nicht. -/
theorem preisregel_je_liter :
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨600, 250⟩] [⟨300, 125⟩] = some true ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨601, 250⟩] [⟨300, 125⟩] = some false ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨250, 100⟩] [⟨300, 125⟩] = some false ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨900, 1000⟩, ⟨250, 100⟩] [⟨300, 125⟩, ⟨1400, 1000⟩] = some true ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [] [] = some false ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨100, 250⟩] [] = some true ∧
    preisregelErfuellt ⟨2026, 1, 1⟩ [⟨100, 0⟩] [] = none ∧
    preisregelErfuellt ⟨2019, 2, 18⟩ [⟨100, 250⟩] [] = none := by decide

/-- Beispiel zu § 8: nur wer stört, bekommt keinen Alkohol mehr. -/
example : alkoholAusschankVerboten ⟨2026, 1, 1⟩ true = some true ∧
    alkoholAusschankVerboten ⟨2026, 1, 1⟩ false = none := by decide

/-- § 12: § 4 Abs 3a selbst steht nicht in der Strafbestimmung, Abs 3c schon; § 11 Abs 4 ja, Abs 1 nein. -/
theorem strafe_grenze_wien : strafbar ⟨2026, 1, 1⟩ 4 "3c" = some true ∧ strafbar ⟨2026, 1, 1⟩ 4 "3a" = some false ∧
    strafbar ⟨2026, 1, 1⟩ 11 "4" = some true ∧ strafbar ⟨2026, 1, 1⟩ 11 "1" = some false ∧
    strafbar ⟨2026, 1, 1⟩ 2 "3" = some false ∧ strafbar ⟨2026, 1, 1⟩ 7 "4" = none ∧
    strafbar ⟨2026, 1, 1⟩ 9 "2" = none ∧ strafbar ⟨2026, 1, 1⟩ 9 "3" = none ∧
    strafbar ⟨2026, 1, 1⟩ 4 "3b" = none ∧ strafbar ⟨2026, 1, 1⟩ 4 "3d" = none ∧
    strafbar ⟨2026, 1, 1⟩ 7 "2" = none ∧ strafbar ⟨2026, 1, 1⟩ 11 "3" = none ∧
    strafbar ⟨2026, 1, 1⟩ 11 "5" = none ∧ strafbar ⟨2026, 1, 1⟩ 12 "2" = none ∧
    strafbar ⟨2023, 3, 31⟩ 3 "2" = none ∧
    geldstrafeZulaessig ⟨2026, 1, 1⟩ 140000 = some true ∧ geldstrafeZulaessig ⟨2026, 1, 1⟩ 140001 = some false ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ 1 = some .androhung ∧ folgeNachStrafe ⟨2026, 1, 1⟩ 2 = some .untersagung ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ 0 = none ∧ untersagungsdauerZulaessig ⟨2026, 1, 1⟩ 24 = some true ∧
    untersagungsdauerZulaessig ⟨2026, 1, 1⟩ 25 = some false ∧
    untersagungsdauerZulaessig ⟨2023, 3, 31⟩ 1 = none := by decide

/-! Grenztage der Fassungen. -/

example : untersagungsdauerZulaessig ⟨2023, 3, 31⟩ 24 = none ∧
    untersagungsdauerZulaessig ⟨2023, 4, 1⟩ 24 = some true := by decide

end AustrianLawLean.WrBuG
