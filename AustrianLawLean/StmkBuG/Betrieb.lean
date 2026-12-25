import AustrianLawLean.StmkBuG.Ausschank
import AustrianLawLean.Buschenschank.Fristen

/-!
# Steiermärkisches Buschenschankgesetz 1979: Erzeugnisse, Räume, Verlängerung, Speisen, Person und Strafen (§§ 1, 3 bis 7)

Quelle: RIS, Landesrecht konsolidiert Steiermark, Fassung vom 25. Dezember 2026, Gesetzesnummer 20000396:
§ 1 (`LST40020218`, seit 1. 1. 2017), § 3 (`LST40006518`, seit 25. 7. 2001), § 4 (`LST40006519`, seit 19. 3. 2013),
§ 5 (`LST40006520`, seit 25. 7. 2001), § 6 (`LST40013487`, seit 1. 1. 2014), § 7 (`LST40013488`, seit 1. 1. 2014),
§ 9 (`LST40020217`, Inkrafttreten der Novellen).

§ 1 Abs 6: „Unter selbst erzeugtem Wein im Sinne des Abs. 1 ist auch jener aus im ernteausfallsbedingtem Umfang
zugekauften Trauben zu verstehen. Dabei müssen diese aus der Weinbauregion Steiermark stammen.“
§ 3 Abs 3: „Für die Anmeldung der Verlängerung der Dauer der Ausübung des Buschenschankrechtes gelten die Abs.1 und 2
sinngemäß, jedoch beträgt die Untersagungsfrist der Bezirksverwaltungsbehörde eine Woche.“
§ 4 Abs 3: „In einer Buschenschank sind organisierte Tanz- und Musikveranstaltungen verboten, ausgenommen
Veranstaltungen zur Brauchtumspflege und kulturübergreifende musikalische Veranstaltungen. Der Betrieb von
Glücksspielen und der entgeltliche Betrieb von Automaten sind verboten.“
§ 5 Abs 2: „Die Verabreichung von warmen Speisen ist verboten.“, § 5 Abs 1 lit c: „Edelkastanien (gekocht oder
gebraten) und Obst.“
§ 6 Abs 2 lit a: „einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung“
§ 7 Abs 1: „… ist mit Geldstrafe bis EUR 2.000,- zu bestrafen.“
§ 7 Abs 2: „… hat bei schweren Verstößen die Bezirksverwaltungsbehörde bei erstmaliger Übertretung die Untersagung
der Ausübung des Buschenschankrechtes anzudrohen, bei einer zweiten Übertretung die Ausübung des Buschenschankrechtes
für die Dauer von sechs Monaten und bei weiteren Übertretungen für die Dauer eines Jahres zu untersagen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH und LVwG nach den Normen „BuschenschankG Stmk 1979“ und „BuschenschankG Stmk §3“,
VwGH auch nach „BuschenschankG Stmk“: je 0 Treffer.

## Lesarten

* **Edelkastanien.** Gekochte oder gebratene Edelkastanien nennt § 5 Abs 1 lit c ausdrücklich; sie fallen deshalb
  nicht unter das Verbot warmer Speisen des Abs 2.
* **Zählung der Übertretungen (§ 7 Abs 2).** Welche Nummer eine Übertretung hat, stellt die Aufruferin fest (rechtskräftig bestraft); ob die erste schon
  ein schwerer Verstoß sein musste, sagt das Gesetz nicht und entscheidet das Modell nicht (Eingabe: die Nummer).
  Zu nicht schweren Verstößen ordnet Abs 2 nichts an (`none`).
* **Frist der Verlängerung (§ 3 Abs 3).** Eine Woche ab dem Einlangen; an freien Tagen offene Lesart.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Inkrafttreten der angewendeten Fassung `none`. § 9 nennt die
Termine der Novellen. Nach § 8 Abs 3 gelten Anmeldungen nach dem Gesetz von 1928 weiter, die Befugnisse richten sich
nach diesem Gesetz.

## Befunde

* **Kastanien ja, andere warme Speisen nein** (`kastanien_und_warm`).
* **Stufen der Untersagung.** Beim ersten schweren Verstoß wird die Untersagung nur angedroht, beim zweiten sind es
  sechs Monate, danach ein Jahr (`untersagung_stufen`).

## Nicht modelliert

* § 1 Abs 1 (Bezeichnungen „Buschenschank“, Weinbaugebiet), Abs 3 und 4 (Erzeugungsort, Hauptbetriebsstätte), § 2
  (Anmeldung, Inhalt), § 3 Abs 4 bis 6 (Untersagung und Verständigungen) bis auf die Verlängerung.
* § 6 Abs 1 (allgemeine Prognose) und Abs 3 und 4 (Räume, bäuerlicher Charakter): Wertungen ohne Eingabe.
* § 5 Abs 1 lit a (die weiteren Getränke: Glühwein, Glühobstwein, Mineral- und Sodawasser, Fruchtsäfte, Milch).
* § 7 Abs 1 lit a bis e (die einzelnen Tatbestände: nur die Höchststrafe ist gerechnet) und der Anlass „wegen unbefugter
  Ausübung des Gastgewerbes“ in Abs 2 (in `folgeNachStrafe` nicht gesondert gezählt).
* § 7a (personenbezogene Bezeichnungen), § 8 außer Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 bis 7 StBuG 1979 | `kastanien_und_warm`, `untersagung_stufen`

namespace AustrianLawLean.StmkBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-! ## Erzeugnisse und Räume (§ 1) -/

/-- Herkunft der Trauben oder Früchte für den Wein. -/
inductive Herkunft where
  /-- Eigene Ernte aus steirischen Wein- oder Obstgärten. -/
  | eigenSteiermark
  /-- Eigene Ernte aus dem slowenischen Grenzgebiet; `hauptbetriebStmk`: die Hauptbetriebsstätte liegt in der Steiermark. -/
  | eigenSlowenien (hauptbetriebStmk : Bool)
  /-- Zugekaufte Trauben; `imAusfall` und `regionSteiermark` nach Abs 6. -/
  | zukauf (imAusfall : Bool) (regionSteiermark : Bool)
  deriving Repr, DecidableEq

/-- § 1 Abs 1, 5 und 6: Darf der Wein als eigener ausgeschenkt werden? Er muss außer der Herkunft auch im eigenen
    Betrieb mit Kellerwirtschaft erzeugt sein. -/
def alsEigenerWein (stichtag : Datum) (h : Herkunft) (imEigenenBetriebErzeugt : Bool) : Option Bool :=
  abFassung ⟨2017, 1, 1⟩ stichtag
    (imEigenenBetriebErzeugt && match h with
     | .eigenSteiermark => true
     | .eigenSlowenien hb => hb
     | .zukauf a r => a && r)

/-- § 1 Abs 1a: Steht Abs 1a diesen Räumen nicht entgegen? Ausgeschlossen sind Räume, die (festgestellt) anderen als
    landwirtschaftlichen Erwerbszwecken dienen und im Erscheinungsbild einen gewerblichen Betrieb annehmen lassen,
    ausgenommen bei gleichzeitigem Gewerbe nach § 111 Abs 2 Z 5 GewO 1994 in denselben Räumen. -/
def raeumeZulaessig (stichtag : Datum) (andereErwerbszwecke gewerblichesBild gewerbe111Z5 : Bool) : Option Bool :=
  abFassung ⟨2017, 1, 1⟩ stichtag (!(andereErwerbszwecke && gewerblichesBild) || gewerbe111Z5)

/-! ## Verlängerung (§ 3 Abs 3) -/

/-- § 3 Abs 3 mit Abs 2: Darf am `beginn` die verlängerte Dauer genutzt werden, wenn die Anmeldung der Verlängerung am
    `eingang` einlangte und nicht fristgerecht untersagt wurde (`untersagt`)? Frist: eine Woche. Die Untersagung nach
    Abs 4 und der Rahmen der Angaben der Anmeldung sind nicht geprüft. -/
def verlaengerungNutzbar (eingang beginn : Datum) (untersagt : Bool) : Option Wertung :=
  abFassung ⟨2001, 7, 25⟩ eingang (if untersagt then .nein else fristVorBeginnAbgelaufen eingang 7 beginn)

/-! ## Speisen, Arbeitskräfte und Veranstaltungen (§§ 4, 5) -/

/-- Speisen nach § 5. -/
inductive Speise where
  /-- Kalte Speise aus bäuerlichen Produkten, die dem Herkommen entspricht. -/
  | herkoemmlichKalt
  | andereKalt
  | edelkastanien
  | obst
  | warm
  deriving Repr, DecidableEq

/-- § 5 Abs 1 lit b und c, Abs 2. -/
def speiseZulaessig (stichtag : Datum) (s : Speise) : Option Bool :=
  abFassung ⟨2001, 7, 25⟩ stichtag
    (match s with
     | .herkoemmlichKalt | .edelkastanien | .obst => true
     | .andereKalt | .warm => false)

/-- Arbeitskräfte nach § 4 Abs 2. -/
inductive Arbeitskraft where
  | familie
  | betrieb
  | fremd
  deriving Repr, DecidableEq

/-- § 4 Abs 2: Nur familieneigene und üblicherweise im landwirtschaftlichen Betrieb beschäftigte Arbeitskräfte. -/
def arbeitskraftZulaessig (stichtag : Datum) (a : Arbeitskraft) : Option Bool :=
  abFassung ⟨2013, 3, 19⟩ stichtag (decide (a ≠ .fremd))

/-- Veranstaltungen und Spiele nach § 4 Abs 3. -/
inductive Angebot where
  | organisierterTanzOderMusik
  | brauchtumspflege
  | kulturuebergreifendeMusik
  | gluecksspiel
  | automatEntgeltlich
  | automatUnentgeltlich
  deriving Repr, DecidableEq

/-- § 4 Abs 3: Verboten? Über unentgeltlich betriebene Automaten sagt der Absatz nichts (`none`). -/
def angebotVerboten (stichtag : Datum) (a : Angebot) : Option Bool :=
  match a with
  | .automatUnentgeltlich => none
  | _ => abFassung ⟨2013, 3, 19⟩ stichtag
      (match a with
       | .brauchtumspflege | .kulturuebergreifendeMusik => false
       | _ => true)

/-! ## Persönliche Voraussetzungen (§ 6 Abs 2) -/

/-- Verurteilungsarten des § 6 Abs 2. -/
inductive Tatart where
  /-- Vorsätzliche, mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung (lit a). -/
  | vorsatzUeberEinJahr
  /-- Aus Gewinnsucht begangene oder gegen die öffentliche Sittlichkeit verstoßende sonstige Handlung (lit b). -/
  | gewinnsuchtOderSittlichkeit
  | finanzvergehen
  | andere
  deriving Repr, DecidableEq

/-- Eine Verurteilung durch ein ordentliches Gericht. -/
structure Verurteilung where
  art : Tatart
  getilgt : Bool
  /-- Nach Eigenart der Tat und Persönlichkeit ist die Begehung einer gleichen oder ähnlichen Straftat beim Ausschank
      zu befürchten. -/
  befuerchtung : Wertung := .offen
  deriving Repr, DecidableEq

/-- § 6 Abs 2: Fehlen die persönlichen Voraussetzungen wegen dieser Verurteilung? Der „wenn“-Satz am Ende gilt für alle
    drei Buchstaben. Fälle außerhalb des Abs 2 (Abs 1) bleiben unberührt. -/
def voraussetzungenFehlenNachAbs2 (stichtag : Datum) (v : Verurteilung) : Option Wertung :=
  abFassung ⟨2014, 1, 1⟩ stichtag
    (if v.art = .andere ∨ v.getilgt then .nein else v.befuerchtung)

/-! ## Strafen (§ 7) -/

/-- Höchststrafe des § 7 Abs 1 in Cent. -/
def hoechststrafeCent : Nat := 200000

/-- § 7 Abs 1: Zulässige Höhe der Geldstrafe. -/
def geldstrafeZulaessig (tattag : Datum) (cent : Nat) : Option Bool :=
  abFassung ⟨2014, 1, 1⟩ tattag (decide (cent ≤ hoechststrafeCent))

/-- Folge des § 7 Abs 2. -/
inductive Folge where
  | androhung
  | untersagung (monate : Nat)
  deriving Repr, DecidableEq

/-- § 7 Abs 2: Folge der `nr`-ten rechtskräftig bestraften Übertretung, wenn ein schwerer Verstoß vorliegt. Ohne
    schweren Verstoß und für `nr = 0` sagt Abs 2 nichts (`none`). -/
def folgeNachStrafe (stichtag : Datum) (schwer : Bool) (nr : Nat) : Option Folge :=
  if !schwer || nr == 0 then none
  else if Datum.le ⟨2014, 1, 1⟩ stichtag then
    some (if nr = 1 then .androhung else if nr = 2 then .untersagung 6 else .untersagung 12)
  else none

/-! ## Sätze und Beispiele -/

/-- § 1 Abs 5 und 6: Slowenische Ernte nur mit steirischer Hauptbetriebsstätte; Zukauf nur bei Ernteausfall und aus der
    Weinbauregion Steiermark. -/
theorem eigener_wein_grenzen : alsEigenerWein ⟨2026, 9, 1⟩ .eigenSteiermark true = some true ∧
    alsEigenerWein ⟨2026, 9, 1⟩ (.eigenSlowenien true) true = some true ∧
    alsEigenerWein ⟨2026, 9, 1⟩ (.eigenSlowenien false) true = some false ∧
    alsEigenerWein ⟨2026, 9, 1⟩ (.zukauf true true) true = some true ∧
    alsEigenerWein ⟨2026, 9, 1⟩ (.zukauf true false) true = some false ∧
    alsEigenerWein ⟨2026, 9, 1⟩ (.zukauf false true) true = some false ∧
    alsEigenerWein ⟨2026, 9, 1⟩ .eigenSteiermark false = some false ∧
    alsEigenerWein ⟨2016, 12, 31⟩ .eigenSteiermark true = none ∧
    raeumeZulaessig ⟨2026, 9, 1⟩ false true false = some true ∧ raeumeZulaessig ⟨2026, 9, 1⟩ true false false = some true ∧
    raeumeZulaessig ⟨2026, 9, 1⟩ true true false = some false ∧ raeumeZulaessig ⟨2026, 9, 1⟩ true true true = some true := by decide

/-- § 3 Abs 3: Anmeldung der Verlängerung am Montag, 1. Juni 2026: die Woche endet Montag, 8. Juni. Am 8. noch nicht
    nutzbar, am 9. nutzbar, mit Untersagung nie. -/
theorem verlaengerung_grenze_stmk :
    verlaengerungNutzbar ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ false = some .nein ∧
    verlaengerungNutzbar ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ false = some .ja ∧
    verlaengerungNutzbar ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .nein ∧
    verlaengerungNutzbar ⟨2001, 7, 1⟩ ⟨2001, 8, 9⟩ false = none := by decide +kernel

/-- § 5: Edelkastanien sind erlaubt, andere warme Speisen nicht (ausgewiesen: folgt aus der Definition). -/
theorem kastanien_und_warm : speiseZulaessig ⟨2026, 10, 1⟩ .edelkastanien = some true ∧
    speiseZulaessig ⟨2026, 10, 1⟩ .warm = some false ∧ speiseZulaessig ⟨2026, 10, 1⟩ .herkoemmlichKalt = some true ∧
    speiseZulaessig ⟨2026, 10, 1⟩ .andereKalt = some false ∧ speiseZulaessig ⟨2026, 10, 1⟩ .obst = some true ∧
    speiseZulaessig ⟨2001, 7, 24⟩ .obst = none := by decide

/-- § 4 Abs 2 und 3: fremde Arbeitskraft nein; Brauchtum und kulturübergreifende Musik ausgenommen. -/
theorem angebote : arbeitskraftZulaessig ⟨2026, 1, 1⟩ .familie = some true ∧
    arbeitskraftZulaessig ⟨2026, 1, 1⟩ .fremd = some false ∧
    angebotVerboten ⟨2026, 1, 1⟩ .organisierterTanzOderMusik = some true ∧
    angebotVerboten ⟨2026, 1, 1⟩ .brauchtumspflege = some false ∧
    angebotVerboten ⟨2026, 1, 1⟩ .kulturuebergreifendeMusik = some false ∧
    angebotVerboten ⟨2026, 1, 1⟩ .gluecksspiel = some true ∧
    angebotVerboten ⟨2026, 1, 1⟩ .automatEntgeltlich = some true ∧
    angebotVerboten ⟨2026, 1, 1⟩ .automatUnentgeltlich = none ∧
    angebotVerboten ⟨2013, 3, 18⟩ .gluecksspiel = none := by decide

/-- § 6 Abs 2: Getilgt oder andere Tat: kein Hindernis aus Abs 2; sonst entscheidet die Befürchtung. -/
theorem verurteilung (s : Datum) (h : Datum.le ⟨2014, 1, 1⟩ s = true) (v : Verurteilung) (hg : v.getilgt = true) :
    voraussetzungenFehlenNachAbs2 s v = some .nein := by
  unfold voraussetzungenFehlenNachAbs2 abFassung
  simp [h, hg]

example : voraussetzungenFehlenNachAbs2 ⟨2026, 1, 1⟩ ⟨.finanzvergehen, true, .ja⟩ = some .nein ∧
    voraussetzungenFehlenNachAbs2 ⟨2026, 1, 1⟩ ⟨.finanzvergehen, false, .ja⟩ = some .ja ∧
    voraussetzungenFehlenNachAbs2 ⟨2026, 1, 1⟩ ⟨.vorsatzUeberEinJahr, false, .nein⟩ = some .nein ∧
    voraussetzungenFehlenNachAbs2 ⟨2026, 1, 1⟩ ⟨.gewinnsuchtOderSittlichkeit, false, .offen⟩ = some .offen ∧
    voraussetzungenFehlenNachAbs2 ⟨2026, 1, 1⟩ ⟨.andere, false, .ja⟩ = some .nein := by decide

/-- § 7: 2 000 Euro zulässig, 2 000,01 nicht; Androhung, sechs Monate, ein Jahr (ausgewiesen: folgt aus der
    Definition). -/
theorem untersagung_stufen : geldstrafeZulaessig ⟨2026, 1, 1⟩ 200000 = some true ∧
    geldstrafeZulaessig ⟨2026, 1, 1⟩ 200001 = some false ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ true 1 = some .androhung ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ true 2 = some (.untersagung 6) ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ true 3 = some (.untersagung 12) ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ true 7 = some (.untersagung 12) ∧
    folgeNachStrafe ⟨2026, 1, 1⟩ false 2 = none ∧ folgeNachStrafe ⟨2026, 1, 1⟩ true 0 = none ∧
    folgeNachStrafe ⟨2013, 12, 31⟩ true 2 = none := by decide

end AustrianLawLean.StmkBuG
