import AustrianLawLean.KtnBuG.Ausschank
import AustrianLawLean.Buschenschank.Fristen

/-!
# Kärntner Buschenschankgesetz: Zukauf, Anmeldung, Änderung der Ausschankzeit, Speisen, Arbeitskräfte und Strafen (§§ 1 bis 6 K-BuG)

Quelle: RIS, Landesrecht konsolidiert Kärnten, Fassung vom 25. Dezember 2026, Gesetzesnummer 10000101:
§ 1 (`LKT12000971`), § 2 (`LKT12000972`), § 3 (`LKT40015743`, seit 10. 8. 2021), § 4 (`LKT40014881`, seit 1. 8. 2020),
§ 5 (`LKT40015744`, seit 10. 8. 2021), § 6 (`LKT40014882`, seit 1. 8. 2020), Anl. 1 (`LKT40015740`, Übergangsrecht).

§ 1 Abs 2: „Unter Wein, Most und Saft aus eigener Fechsung ist auch jener aus im ernteausfallsbedingten Umfang
zugekauften Trauben, Äpfeln oder Birnen zu verstehen.“
§ 2 Abs 5: „… ist das Ausmaß des Ernteausfalls und die Menge der zugekauften Trauben, Äpfel oder Birnen der
Bezirksverwaltungsbehörde unverzüglich zu melden.“
§ 3 Abs 5: „Die Änderung gilt als zur Kenntnis genommen, wenn die Bezirksverwaltungsbehörde nicht innerhalb von zwei
Wochen die Änderung mit Bescheid wegen Überschreitung der zulässigen Ausübungsdauer nach Abs. 4 untersagt.“
§ 4 Abs 1: „… und die Verabreichung von selbsterzeugten oder unmittelbar beim regionalen landwirtschaftlichen
Produzenten zugekauften heimischen kalten Speisen …“, „… unter Ausschluss aller warmen Speisen, gestattet.“
§ 5 Abs 3: „Das Halten von Spielen, der Betrieb von Musik- und Spielautomaten und das Abhalten von Tanzveranstaltungen
in den Ausschankräumen oder allfälligen sonstigen Betriebsflächen sind nicht gestattet.“
§ 6 Abs 1: „… begeht eine Verwaltungsübertretung und ist hiefür mit einer Geldstrafe bis zu 2180 Euro zu bestrafen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH und LVwG nach den Normen „BuschenschankG Krnt 1984“ und „K-BuG“, VwGH auch nach
„BuschenschankG Krnt“: je 0 Treffer.

## Lesarten

* **Obst und Gemüse (§ 4 Abs 1).** Das Modell zählt sie zu den selbsterzeugten oder regional zugekauften heimischen
  Speisen („einschließlich … sowie Obst und Gemüse“); Butter, hartgekochte Eier, Essiggemüse, Brot und Gebäck stehen im
  Satz danach ohne diese Bedingung.
* **Zukauf nur von Trauben, Äpfeln und Birnen.** § 1 Abs 2 nennt kein Beerenobst; zugekauftes Beerenobst fällt danach
  nicht unter die eigene Fechsung.
* **„Zur Kenntnis genommen“ (§ 3 Abs 5).** Die Zwei-Wochen-Frist läuft ab dem Einlangen der Meldung; fällt ihr Ende auf
  einen freien Tag, bleibt das Ergebnis bis zum nächsten Werktag offen (`Buschenschank.fristVorBeginnAbgelaufen`).

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Inkrafttreten der angewendeten Fassung `none`. Für §§ 1 und 2 führt
das RIS den 1. 8. 1984 an, ihr Wortlaut wurde aber später geändert (Anl. 1, Übergangsbestimmungen von 1999, 2003 und
2010); das Modell beginnt für sie vorsichtig am 10. 8. 2021, dem Tag der jüngsten Fassung der §§ 3 und 5. Die
Übergangsbestimmungen betreffen damals anhängige Strafverfahren und Meldungen alter Ausschankzeiten.

## Befunde

* **Schweigen der Behörde wirkt.** Eine gemeldete Änderung der Ausschankzeit gilt ohne Bescheid nach zwei Wochen als zur
  Kenntnis genommen (`aenderung_nach_zwei_wochen`); untersagen darf die Behörde nur wegen mehr als 200 Ausschanktagen.
* **Schüler im Pflichtpraktikum dürfen in Kärnten mithelfen** (`arbeitskraefte`), in der Steiermark nennt der Wortlaut
  nur familieneigene und üblicherweise beschäftigte Arbeitskräfte (`StmkBuG.Betrieb`).

## Nicht modelliert

* § 1 Abs 4 und 5 (Erzeugungsort, Hauptbetriebsstätte), § 2 Abs 3 (Betriebsflächen), Abs 4 (Bestätigung der Gemeinde).
* § 3 Abs 1 (Ausschließungsgründe nach § 13 GewO 1994, Wertung), Abs 3 (Verständigungen).
* § 5 Abs 4 (Namenstafel und Bezeichnung), § 6a (Verweisungen), § 7 (Inkrafttreten).
* Die Strafen unbefugter Ausübung des Gastgewerbes nach der Gewerbeordnung und das Verhältnis der Buschenschank zur Gewerbeordnung 1994
  (§ 111 Abs 2 Z 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6 K-BuG | `aenderung_nach_zwei_wochen`, `zukauf_grenze`

namespace AustrianLawLean.KtnBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-! ## Zukauf (§ 1 Abs 2, § 2 Abs 5) -/

/-- Zugekaufte Früchte. -/
inductive Frucht where
  | trauben
  | aepfel
  | birnen
  | beerenobst
  deriving Repr, DecidableEq

/-- § 1 Abs 2: Zählt Wein, Most oder Saft aus dieser zugekauften Frucht noch als eigene Fechsung? Nur Trauben, Äpfel und
    Birnen und nur, soweit die Menge den Ernteausfall nicht übersteigt. -/
def zukaufEigeneFechsung (stichtag : Datum) (frucht : Frucht) (zugekauftKg ausfallKg : Nat) : Option Bool :=
  abFassung ⟨2021, 8, 10⟩ stichtag (decide (frucht ≠ .beerenobst) && decide (zugekauftKg ≤ ausfallKg))

/-- § 2 Abs 5: Wird ein ernteausfallsbedingter Zukauf erst nach der Anmeldung nötig, ist er unverzüglich zu melden.
    Ergibt die Antwort `true`, besteht diese Nachmeldepflicht. -/
def nachmeldungNoetig (stichtag : Datum) (angemeldet zukaufSpaeterNoetig : Bool) : Option Bool :=
  abFassung ⟨2021, 8, 10⟩ stichtag (angemeldet && zukaufSpaeterNoetig)

/-! ## Anmeldung (§ 2 Abs 2) -/

/-- Die Angaben der Anmeldung nach § 2 Abs 2 lit a bis g; `pacht` bedeutet, dass der Erzeugungsort nicht die eigene
    Liegenschaft ist. -/
structure Anmeldung where
  nameUndWohnort : Bool
  erzeugungsort : Bool
  pacht : Bool
  nutzungsnachweis : Bool
  fechsungUndZukauf : Bool
  ausschankmenge : Bool
  raeume : Bool
  ausschankzeit : Bool
  baeumeUndReben : Bool
  deriving Repr, DecidableEq

/-- § 2 Abs 2: Ist die Anmeldung vollständig? Der Nutzungsnachweis ist nur bei fremder Liegenschaft nötig. -/
def anmeldungVollstaendig (stichtag : Datum) (a : Anmeldung) : Option Bool :=
  abFassung ⟨2021, 8, 10⟩ stichtag
    (a.nameUndWohnort && a.erzeugungsort && (!a.pacht || a.nutzungsnachweis) && a.fechsungUndZukauf &&
      a.ausschankmenge && a.raeume && a.ausschankzeit && a.baeumeUndReben)

/-! ## Änderung der Ausschankzeit (§ 3 Abs 4 und 5) -/

/-- § 3 Abs 5: Darf die Behörde die gemeldete Änderung mit Bescheid untersagen? Nur wegen Überschreitung der 200 Tage
    des Abs 4. -/
def aenderungUntersagbar (stichtag : Datum) (tageImJahr : Nat) : Option Bool :=
  abFassung ⟨2021, 8, 10⟩ stichtag (!tageOk tageImJahr)

/-- § 3 Abs 5: Gilt die Änderung am Tag `heute` als zur Kenntnis genommen? `untersagt` sagt, dass innerhalb der Frist
    ein Bescheid wegen Überschreitung erging; dann `nein`. Sonst gilt sie nach Ablauf der zwei Wochen ab `eingang`. -/
def aenderungZurKenntnis (eingang heute : Datum) (untersagt : Bool) : Option Wertung :=
  abFassung ⟨2021, 8, 10⟩ eingang (if untersagt then .nein else fristVorBeginnAbgelaufen eingang 14 heute)

/-! ## Speisen und Getränke (§ 4) -/

/-- Woher eine Speise stammt. -/
inductive Bezug where
  | selbstErzeugt
  | regionalerProduzent
  | handel
  deriving Repr, DecidableEq

/-- Art der Speise nach § 4 Abs 1. -/
inductive SpeiseArt where
  /-- Kalte Speise, Obst oder Gemüse. -/
  | kalteSpeise (bezug : Bezug) (heimisch : Bool)
  /-- Süßspeise; `baeuerlich` sagt, ob sie regionsspezifisch bäuerlich ist. -/
  | suessspeise (bezug : Bezug) (heimisch baeuerlich : Bool)
  /-- Butter, hartgekochte Eier, Essiggemüse, Brot oder Gebäck. -/
  | beilage
  | warm
  deriving Repr, DecidableEq

/-- § 4 Abs 1: Ist die Speise gestattet? Zu Süßspeisen, die nicht regionsspezifisch bäuerlich sind, sagt der Satz nichts
    Ausdrückliches (`none`). -/
def speiseZulaessig (stichtag : Datum) (s : SpeiseArt) : Option Bool :=
  match s with
  | .suessspeise b h true => abFassung ⟨2020, 8, 1⟩ stichtag (h && decide (b ≠ .handel))
  | .suessspeise _ _ false => none
  | .kalteSpeise b h => abFassung ⟨2020, 8, 1⟩ stichtag (h && decide (b ≠ .handel))
  | .beilage => abFassung ⟨2020, 8, 1⟩ stichtag true
  | .warm => abFassung ⟨2020, 8, 1⟩ stichtag false

/-- § 4 Abs 2: Muss der landwirtschaftliche Produzent gut sichtbar ausgewiesen werden? Bei zugekauften heimischen kalten
    Speisen ja. Zu einer Süßspeise, die nicht regionsspezifisch bäuerlich ist, sagt § 4 nichts (`none`, wie
    `speiseZulaessig`). -/
def produzentAuszuweisen (stichtag : Datum) (s : SpeiseArt) : Option Bool :=
  match s with
  | .suessspeise _ _ false => none
  | .kalteSpeise .regionalerProduzent true => abFassung ⟨2020, 8, 1⟩ stichtag true
  | .suessspeise .regionalerProduzent true true => abFassung ⟨2020, 8, 1⟩ stichtag true
  | _ => abFassung ⟨2020, 8, 1⟩ stichtag false

/-! ## Arbeitskräfte und Unterhaltung (§ 5 Abs 2 und 3) -/

/-- Wer im Buschenschank arbeiten soll. -/
inductive Arbeitskraft where
  /-- Arbeitskräfte im Sinne des § 2 Abs 3 LAG (familieneigene). -/
  | familie
  /-- Üblicherweise im landwirtschaftlichen Betrieb beschäftigt. -/
  | betrieb
  /-- Schülerin oder Schüler einer landwirtschaftlichen Fachschule oder berufsbildenden höheren Schule, die oder der
      das im Lehrplan vorgesehene Pflichtpraktikum im landwirtschaftlichen Betrieb der oder des Buschenschankberechtigten
      absolviert. -/
  | pflichtpraktikum
  | fremd
  deriving Repr, DecidableEq

/-- § 5 Abs 2: Darf diese Arbeitskraft verwendet werden? -/
def arbeitskraftZulaessig (stichtag : Datum) (a : Arbeitskraft) : Option Bool :=
  abFassung ⟨2021, 8, 10⟩ stichtag (decide (a ≠ .fremd))

/-- Einrichtungen und Veranstaltungen des § 5 Abs 3; `anderes` steht für alles, was der Satz nicht nennt. -/
inductive Angebot where
  | spiel
  | musikautomat
  | spielautomat
  | tanz
  | anderes
  deriving Repr, DecidableEq

/-- § 5 Abs 3: Was der Satz nennt, ist in den Ausschankräumen oder allfälligen sonstigen Betriebsflächen verboten (der
    Ort ist vorausgesetzt); zu anderem sagt er nichts (`none`). -/
def angebotVerboten (stichtag : Datum) (a : Angebot) : Option Bool :=
  match a with
  | .anderes => none
  | _ => abFassung ⟨2021, 8, 10⟩ stichtag true

/-! ## Strafen (§ 6) -/

/-- Höchststrafe des § 6 Abs 1 in Cent. -/
def hoechststrafeCent : Nat := 218000

/-- Die Tatbestände des § 6 Abs 1 lit a bis g; `anderes` steht für alles, was keine litera nennt. -/
inductive Tatbestand where
  | befugnisUeberschritten
  | ohneAnmeldung
  | ueberAngabenHinaus
  | trotzUntersagung
  | paragraphFuenf
  | zukaufNichtGemeldet
  | aenderungMeldung
  | anderes
  deriving Repr, DecidableEq

/-- § 6 Abs 1: Ist für diesen Tatbestand am `tattag` eine Geldstrafe von `cent` zulässig? Zu anderem sagt er nichts
    (`none`). -/
def geldstrafeZulaessig (tattag : Datum) (t : Tatbestand) (cent : Nat) : Option Bool :=
  if t = .anderes then none else abFassung ⟨2020, 8, 1⟩ tattag (decide (cent ≤ hoechststrafeCent))

/-- § 6 Abs 2: Die Untersagung ist geboten, wenn eine rechtskräftige Verwaltungsstrafe (nach Abs 1 oder wegen
    unbefugten Gastgewerbes) vorliegt und Umstände eine Wiederholungsgefahr erkennen lassen. Eine Höchstdauer nennt das
    Gesetz nicht. -/
def untersagungNachStrafeGeboten (stichtag : Datum) (rechtskraeftig : Bool) (wiederholungsgefahr : Wertung := .offen) :
    Option Wertung :=
  abFassung ⟨2020, 8, 1⟩ stichtag (Wertung.und (Wertung.ofBool rechtskraeftig) wiederholungsgefahr)

/-! ## Sätze und Beispiele -/

/-- § 1 Abs 2: Zukauf bis zum Ausfall zählt als eigene Fechsung, darüber nicht; Beerenobst nie. -/
theorem zukauf_grenze : zukaufEigeneFechsung ⟨2026, 9, 1⟩ .trauben 500 500 = some true ∧
    zukaufEigeneFechsung ⟨2026, 9, 1⟩ .trauben 501 500 = some false ∧
    zukaufEigeneFechsung ⟨2026, 9, 1⟩ .aepfel 1 1 = some true ∧
    zukaufEigeneFechsung ⟨2026, 9, 1⟩ .beerenobst 1 500 = some false ∧
    zukaufEigeneFechsung ⟨2021, 8, 9⟩ .trauben 1 1 = none ∧
    nachmeldungNoetig ⟨2026, 9, 1⟩ true true = some true ∧
    nachmeldungNoetig ⟨2026, 9, 1⟩ false true = some false ∧
    nachmeldungNoetig ⟨2026, 9, 1⟩ true false = some false := by decide

/-- § 2 Abs 2: Vollständig ist die Anmeldung genau dann, wenn alle Angaben da sind und bei fremder Liegenschaft der
    Nachweis der Nutzungsberechtigung. Ausgewiesen: entfaltet die Definition. -/
theorem anmeldung_vollstaendig_gdw_ktn (a : Anmeldung) :
    anmeldungVollstaendig ⟨2026, 1, 1⟩ a = some true ↔
      a.nameUndWohnort = true ∧ a.erzeugungsort = true ∧ (a.pacht = true → a.nutzungsnachweis = true) ∧
      a.fechsungUndZukauf = true ∧ a.ausschankmenge = true ∧ a.raeume = true ∧ a.ausschankzeit = true ∧
      a.baeumeUndReben = true := by
  cases a with
  | mk b1 b2 b3 b4 b5 b6 b7 b8 b9 =>
    cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> cases b6 <;> cases b7 <;> cases b8 <;>
      cases b9 <;> decide

/-- Beispiel: Ohne Pacht braucht es keinen Nachweis, mit Pacht schon. -/
example : anmeldungVollstaendig ⟨2026, 1, 1⟩ ⟨true, true, false, false, true, true, true, true, true⟩ = some true ∧
    anmeldungVollstaendig ⟨2026, 1, 1⟩ ⟨true, true, true, false, true, true, true, true, true⟩ = some false ∧
    anmeldungVollstaendig ⟨2020, 1, 1⟩ ⟨true, true, false, false, true, true, true, true, true⟩ = none := by decide

/-- § 3 Abs 4 und 5: 200 Tage sind nicht untersagbar, 201 schon. -/
theorem aenderung_grenze_ktn : aenderungUntersagbar ⟨2026, 5, 1⟩ 200 = some false ∧
    aenderungUntersagbar ⟨2026, 5, 1⟩ 201 = some true := by decide

/-- § 3 Abs 5: Meldung am Montag, 1. Juni 2026, zwei Wochen: Ende Montag, 15. Juni. Am 15. noch nicht abgelaufen, am 16.
    gilt die Änderung; mit Untersagung nie. -/
theorem aenderung_nach_zwei_wochen :
    aenderungZurKenntnis ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ false = some .nein ∧
    aenderungZurKenntnis ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ false = some .ja ∧
    aenderungZurKenntnis ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ true = some .nein ∧
    aenderungZurKenntnis ⟨2021, 8, 1⟩ ⟨2021, 8, 30⟩ false = none := by decide +kernel

/-- § 4: Warme Speisen nie; Ware aus dem Handel nur als Beilage. -/
theorem speise_grenzen_ktn : speiseZulaessig ⟨2026, 1, 1⟩ .warm = some false ∧
    speiseZulaessig ⟨2026, 1, 1⟩ .beilage = some true ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.kalteSpeise .selbstErzeugt true) = some true ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.kalteSpeise .regionalerProduzent true) = some true ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.kalteSpeise .handel true) = some false ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.kalteSpeise .selbstErzeugt false) = some false ∧
    speiseZulaessig ⟨2020, 7, 31⟩ .beilage = none ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.suessspeise .selbstErzeugt true true) = some true ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.suessspeise .handel true true) = some false ∧
    speiseZulaessig ⟨2026, 1, 1⟩ (.suessspeise .selbstErzeugt true false) = none ∧
    produzentAuszuweisen ⟨2026, 1, 1⟩ (.suessspeise .regionalerProduzent true true) = some true ∧
    produzentAuszuweisen ⟨2026, 1, 1⟩ (.kalteSpeise .regionalerProduzent true) = some true ∧
    produzentAuszuweisen ⟨2026, 1, 1⟩ (.kalteSpeise .selbstErzeugt true) = some false ∧
    produzentAuszuweisen ⟨2026, 1, 1⟩ (.suessspeise .regionalerProduzent true false) = none ∧
    produzentAuszuweisen ⟨2020, 7, 31⟩ (.kalteSpeise .regionalerProduzent true) = none := by decide

/-- § 5 Abs 2 und 3: Pflichtpraktikum ja, fremde Arbeitskraft nein; Spiele, Automaten und Tanz verboten. -/
theorem arbeitskraefte : arbeitskraftZulaessig ⟨2026, 1, 1⟩ .pflichtpraktikum = some true ∧
    arbeitskraftZulaessig ⟨2026, 1, 1⟩ .familie = some true ∧ arbeitskraftZulaessig ⟨2026, 1, 1⟩ .betrieb = some true ∧
    arbeitskraftZulaessig ⟨2026, 1, 1⟩ .fremd = some false ∧
    angebotVerboten ⟨2026, 1, 1⟩ .spiel = some true ∧ angebotVerboten ⟨2026, 1, 1⟩ .musikautomat = some true ∧
    angebotVerboten ⟨2026, 1, 1⟩ .spielautomat = some true ∧ angebotVerboten ⟨2026, 1, 1⟩ .tanz = some true ∧
    angebotVerboten ⟨2026, 1, 1⟩ .anderes = none ∧ angebotVerboten ⟨2021, 8, 9⟩ .tanz = none := by decide

/-- § 6: 2 180 Euro zulässig, 2 180,01 nicht; Untersagung nur bei Rechtskraft und Wiederholungsgefahr. -/
theorem strafe_grenze_ktn : geldstrafeZulaessig ⟨2026, 1, 1⟩ .ohneAnmeldung 218000 = some true ∧
    geldstrafeZulaessig ⟨2026, 1, 1⟩ .paragraphFuenf 218001 = some false ∧ geldstrafeZulaessig ⟨2020, 7, 31⟩ .trotzUntersagung 100 = none ∧
    geldstrafeZulaessig ⟨2026, 1, 1⟩ .anderes 1 = none ∧
    untersagungNachStrafeGeboten ⟨2026, 1, 1⟩ false .ja = some .nein ∧
    untersagungNachStrafeGeboten ⟨2026, 1, 1⟩ true .ja = some .ja ∧
    untersagungNachStrafeGeboten ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    untersagungNachStrafeGeboten ⟨2020, 7, 31⟩ true .ja = none := by decide

/-! Grenztage der Fassungen. -/

example : produzentAuszuweisen ⟨2020, 7, 31⟩ (.kalteSpeise .regionalerProduzent true) = none ∧
    produzentAuszuweisen ⟨2020, 8, 1⟩ (.kalteSpeise .regionalerProduzent true) = some true ∧
    produzentAuszuweisen ⟨2020, 7, 31⟩ (.suessspeise .regionalerProduzent true true) = none ∧
    produzentAuszuweisen ⟨2020, 8, 1⟩ (.suessspeise .regionalerProduzent true true) = some true ∧
    produzentAuszuweisen ⟨2020, 7, 31⟩ .warm = none ∧
    produzentAuszuweisen ⟨2020, 8, 1⟩ .warm = some false ∧
    untersagungNachStrafeGeboten ⟨2020, 7, 31⟩ true .ja = none ∧
    untersagungNachStrafeGeboten ⟨2020, 8, 1⟩ true .ja = some .ja := by decide

end AustrianLawLean.KtnBuG
