import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Veranstaltungsgesetz: Veranstalter, Anordnung und Untersagung, Widerruf, Überwachung, Strafen (§§ 2, 3, 7, 10, 14)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000253; § 2 LVB40040854 (in Kraft seit 18. April 2020), § 3 LVB40003474
(seit 17. Juli 2002), § 7 LVB40003477 (seit 1. Jänner 2014), § 10 LVB40003480 (seit
1. September 2007), § 14 LVB40032986 (seit 1. Jänner 2018); abgerufen am 25. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 2 Abs 2 Satz 1: „Der Veranstalter muss volljährig und entscheidungsfähig sein.“ Abs 4 Satz 1: „Der Veranstalter muss während der
Veranstaltung anwesend oder durch eine volljährige und entscheidungsfähige Person vertreten sein, die zu allen Maßnahmen befugt ist,
die zur Erfüllung der Verpflichtungen gemäß Abs. 3 notwendig sind.“

§ 3 Abs 1 Satz 1: „Wenn bei der Durchführung von Veranstaltungen, die nicht bewilligungspflichtig sind, erhebliche Gefährdungen im
Sinne des § 2 Abs. 3 lit. a bis d oder nachteilige Auswirkungen im Sinne des § 2 Abs. 3 lit. e oder f zu befürchten sind, hat die
Gemeinde dem Veranstalter mit Bescheid die zu deren Vermeidung notwendigen Maßnahmen aufzutragen.“ Abs 2: „Wenn mit Anordnungen
gemäß Abs. 1 nicht das Auslangen gefunden werden kann, ist die Durchführung der Veranstaltung zu untersagen. Eine Veranstaltung kann
auch untersagt werden, wenn a) der Veranstalter nicht feststellbar ist oder seiner Auskunfts- und Nachweispflicht (§ 4) nicht
nachkommt, b) der Veranstalter oder die ihn vertretende natürliche Person die im § 2 Abs. 2 oder im § 2 Abs. 4 genannten
Voraussetzungen nicht erfüllen.“

§ 7: „Die Bewilligung ist zu widerrufen, wenn die Voraussetzungen für ihre Erteilung weggefallen sind oder wenn sich nachträglich
herausstellt, dass sie schon im Zeitpunkt der Erteilung der Bewilligung nicht gegeben waren. Die Bewilligung ist auch zu widerrufen,
wenn die Bestimmungen dieses Gesetzes oder die in der Bewilligung vorgeschriebenen Auflagen wiederholt missachtet oder beharrlich
nicht erfüllt werden.“

§ 10 Abs 5 Satz 1: „Veranstaltungen, die entgegen einer Untersagung (§ 3 Abs. 2), ohne die erforderliche Bewilligung (§ 5 Abs. 1)
oder entgegen einem Verbot nach § 9 Abs. 1 oder 5 abgehalten werden, können von den Organen der zur Überwachung zuständigen Behörde
verhindert oder abgebrochen werden.“

§ 14 Abs 4 Satz 1 (Verfall): „Gegenstände, die zur Veranstaltung von Spielen gemäß § 9 Abs. 1 und Werbemittel, die zur Begehung einer
Übertretung dieses Gesetzes verwendet wurden, können für verfallen erklärt werden, wenn sie im Eigentum des Täters oder eines Mitschuldigen stehen oder ihnen vom Verfügungsberechtigten
überlassen worden sind, obwohl dieser hätte erkennen müssen, dass die Überlassung der Begehung einer Übertretung dieses Gesetzes
dienen werde.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Die früheren Fassungen sind
nicht gelesen. Die Übergangsbestimmungen (§ 15 Abs 1 und 5: frühere Berechtigungen bleiben) betreffen die Bewilligung und stehen in
`VbgVAG.Bewilligung`.

## Rechtsprechung

Gesucht am 25. Dezember 2026 im RIS (Rechtssätze VwGH, Suchworte ‚Vorarlberger Veranstaltungsgesetz‘: 0 Treffer; LVwG, Suchworte
‚Vorarlberg Veranstaltungsgesetz‘: 7 Treffer, keiner zu diesen Bestimmungen).

## Annahmen und Lesarten

1. **Anordnung und Untersagung (§ 3)** gelten nur für Veranstaltungen ohne Bewilligungspflicht. Die Untersagung nach lit a und b ist
   eine Befugnis („kann“), keine Pflicht.
2. **Juristische Personen (§ 2 Abs 2 Satz 2)** müssen die Erfordernisse durch eine vertretungsbefugte, mit der Durchführung betraute
   Person erfüllen; der Aufrufer gibt deren Eigenschaften ein.
3. **§ 14 Abs 1 lit i:** Die Kenntnis („wusste oder hätte wissen müssen“) ist eine Wertung.
4. **§ 14 Abs 4 Satz 1:** „verwendet wurden“ gehört zu beiden Gliedern: Der erste Relativsatz („die zur Veranstaltung von Spielen
   gemäß § 9 Abs. 1“) hat kein eigenes Verb. Ein nie verwendeter Gegenstand kann daher nicht für verfallen erklärt werden (*Lesart*
   aus dem Satzbau). „können“ ist Ermessen.

## Befunde

* Nach § 14 Abs 1 lit g ist strafbar, wer entgegen dem Verbot „gemäß § 9 Abs. 1 oder 4“ abhält; § 10 Abs 5 nennt „§ 9 Abs. 1 oder 5“.
  Abs 5 ist die Feststellung durch Verordnung, dass eine Veranstaltung nach Abs 4 verboten ist. Ohne Verordnung nennt § 10 Abs 5 den
  Fall des Abs 4 nicht; das Modell führt deshalb `verbotNachVerordnung`.

## Nicht modelliert

* § 2 Abs 1, Abs 3 (Pflichtenkatalog der Sicherheit), Abs 4 Satz 2 (Ordnerdienste) und Abs 5, § 10 Abs 3 und 6, §§ 12 und 13; § 3 Abs 3, §§ 4, 6, 10 Abs 1 und 2 und 11 stehen in `VbgVAG.Verfahren`.
* § 14 Abs 4: ob die Gegenstände tatsächlich für verfallen erklärt werden (Ermessen); § 14 Abs 1 lit a bis h.
* Das Maß der Geldstrafe (bis 2.000 Euro in `VbgVAG.Bewilligung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7, 10, 14 Vorarlberger Veranstaltungsgesetz | `vbg_massnahme_beispiele`, `widerruf_jeder_grund`, `untersagung_nur_befugnis`

namespace AustrianLawLean.VbgVAG.Pflichten

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 2. -/
def fassung2 : Datum := { jahr := 2020, monat := 4, tag := 18 }

/-- Inkrafttreten der modellierten Fassung des § 3. -/
def fassung3 : Datum := { jahr := 2002, monat := 7, tag := 17 }

/-- Inkrafttreten der modellierten Fassung des § 7. -/
def fassung7 : Datum := { jahr := 2014, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 10. -/
def fassung10 : Datum := { jahr := 2007, monat := 9, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 14. -/
def fassung14 : Datum := { jahr := 2018, monat := 1, tag := 1 }

/-- Eine Person, die veranstaltet oder vertritt. -/
structure Person where
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  deriving Repr

/-- § 2 Abs 2 Satz 1: volljährig und entscheidungsfähig. -/
def geeignet (p : Person) : Wertung := Wertung.und (Wertung.ofBool p.volljaehrig) p.entscheidungsfaehig

/-- § 2 Abs 4 Satz 1: Ist der Veranstalter während der Veranstaltung anwesend oder richtig vertreten? `befugt`: Die vertretende
Person ist zu allen Maßnahmen befugt, die die Pflichten nach Abs 3 verlangen. -/
def anwesenheitErfuellt (stichtag : Datum) (veranstalterAnwesend : Bool) (vertretung : Option Person) (befugt : Wertung) :
    Option Wertung :=
  if Datum.le fassung2 stichtag then
    some (if veranstalterAnwesend then .ja
      else match vertretung with
        | none => .nein
        | some v => Wertung.und (geeignet v) befugt)
  else none

/-- Die Antwort der Behörde nach § 3 auf eine Veranstaltung ohne Bewilligungspflicht. -/
inductive Massnahme where
  /-- § 3 Abs 2 Satz 1: Anordnungen genügen nicht: zu untersagen. -/
  | mussUntersagen
  /-- § 3 Abs 1: notwendige Maßnahmen aufzutragen. -/
  | mussAnordnen
  /-- § 3 Abs 2 Satz 2: Untersagung als Befugnis. -/
  | darfUntersagen
  /-- Die Voraussetzungen keiner Maßnahme sind erfüllt. -/
  | keine
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen, nach denen § 3 fragt. -/
structure Lage where
  bewilligungspflichtig : Bool
  /-- Erhebliche Gefährdungen oder nachteilige Auswirkungen sind zu befürchten. -/
  befuerchtet : Wertung
  /-- Anordnungen nach Abs 1 reichen aus. -/
  anordnungenGenuegen : Wertung
  /-- § 3 Abs 2 lit a: nicht feststellbar oder Auskunfts- und Nachweispflicht verletzt. -/
  auskunftVerletzt : Bool
  /-- § 3 Abs 2 lit b: Voraussetzungen des § 2 Abs 2 oder 4 nicht erfüllt. -/
  voraussetzungenFehlen : Bool
  deriving Repr

/-- Was bleibt, wenn keine Gefahr die Behörde verpflichtet: die Befugnis nach § 3 Abs 2 Satz 2 oder nichts. -/
def befugnis (l : Lage) : Massnahme :=
  if l.auskunftVerletzt || l.voraussetzungenFehlen then .darfUntersagen else .keine

/-- § 3 Abs 1 bis 2. Vorrang: Pflicht zur Untersagung, dann Pflicht zur Anordnung, dann die Befugnis. `none`: vor der Fassung oder
bewilligungspflichtig (dort gilt § 5). Das Ergebnis nennt nur die stärkste Maßnahme: Die Befugnis nach § 3 Abs 2 Satz 2 besteht
daneben weiter (`untersagungsBefugnis`). -/
def massnahme (stichtag : Datum) (l : Lage) : Option Massnahme :=
  if Datum.le fassung3 stichtag && !l.bewilligungspflichtig then
    some (match l.befuerchtet, l.anordnungenGenuegen with
      | .ja, .nein => .mussUntersagen
      | .ja, .ja => .mussAnordnen
      | .ja, .offen => .offen
      | .offen, _ => .offen
      | .nein, _ => befugnis l)
  else none

/-- § 3 Abs 2 Satz 2: Darf die Veranstaltung untersagt werden? Unabhängig davon, ob die Behörde wegen einer Gefahr auch etwas
anordnen muss. `none`: vor der Fassung oder bewilligungspflichtig. -/
def untersagungsBefugnis (stichtag : Datum) (l : Lage) : Option Bool :=
  if Datum.le fassung3 stichtag && !l.bewilligungspflichtig then some (l.auskunftVerletzt || l.voraussetzungenFehlen) else none

/-- § 7: Ist die Bewilligung zu widerrufen? -/
def widerrufPflicht (stichtag : Datum) (weggefallen anfangsFehlten wiederholtMissachtet beharrlichNichtErfuellt : Wertung) :
    Option Wertung :=
  if Datum.le fassung7 stichtag then
    some (Wertung.oder weggefallen (Wertung.oder anfangsFehlten (Wertung.oder wiederholtMissachtet beharrlichNichtErfuellt)))
  else none

/-- § 10 Abs 4 Satz 2 und Abs 5 Satz 1: Darf abgebrochen werden? `maengelErfordern` ist die Notwendigkeit des Abbruchs, bis Mängel
im Sinne des § 2 Abs 3 behoben sind (Abs 4 Satz 2: »bis dahin«, setzt also den Behebungsauftrag nach Satz 1 voraus; diese
Voraussetzung ist in der Eingabe mit enthalten); `verbotNachSpielen` ist § 9 Abs 1, `verbotNachVerordnung` § 9 Abs 5. -/
def abbruchZulaessig (stichtag : Datum) (entgegenUntersagung ohneBewilligung verbotNachSpielen verbotNachVerordnung : Bool)
    (maengelErfordern : Wertung) : Option Wertung :=
  if Datum.le fassung10 stichtag then
    some (Wertung.oder (Wertung.ofBool (entgegenUntersagung || ohneBewilligung || verbotNachSpielen || verbotNachVerordnung))
      maengelErfordern)
  else none

/-- § 14 Abs 1 lit i: Begeht die verfügungsberechtigte Person eine Übertretung, die eine Liegenschaft zur Verfügung stellt? -/
def liegenschaftUebertretung (stichtag : Datum) (ueberlassen : Bool) (wusteOderMusste : Wertung) : Option Wertung :=
  if Datum.le fassung14 stichtag then some (if ueberlassen then wusteOderMusste else .nein) else none

/-- § 14 Abs 4 Satz 1: Kann der Gegenstand für verfallen erklärt werden? `zurSpielveranstaltungVerwendet`: Er wurde zur Veranstaltung
von Spielen nach § 9 Abs 1 verwendet. `werbemittelVerwendet`: Er ist ein Werbemittel, das zur Begehung einer Übertretung dieses
Gesetzes verwendet wurde. `ja` heißt: möglich; ob es geschieht, ist Ermessen. -/
def verfallMoeglich (stichtag : Datum) (zurSpielveranstaltungVerwendet werbemittelVerwendet eigentumTaeter ueberlassen : Bool)
    (haetteErkennen : Wertung) : Option Wertung :=
  if Datum.le fassung14 stichtag then
    some (if zurSpielveranstaltungVerwendet || werbemittelVerwendet then Wertung.oder (Wertung.ofBool eigentumTaeter)
      (Wertung.und (Wertung.ofBool ueberlassen) haetteErkennen) else .nein)
  else none

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

/-- § 14 Abs 4 gilt in der modellierten Fassung ab dem 1. Jänner 2018. -/
example : verfallMoeglich fassung14 true false true false .nein = some .ja ∧
    verfallMoeglich { jahr := 2017, monat := 12, tag := 31 } true false true false .nein = none := by decide +kernel

/-- Eine bewilligungsfreie Veranstaltung ohne Gefahr und ohne Mangel. -/
def musterLage : Lage :=
  { bewilligungspflichtig := false, befuerchtet := .nein, anordnungenGenuegen := .ja, auskunftVerletzt := false,
    voraussetzungenFehlen := false }

/-- Neben der Pflicht zur Anordnung bleibt die Befugnis zur Untersagung. -/
example :
    massnahme beispielTag { musterLage with befuerchtet := .ja, voraussetzungenFehlen := true } = some .mussAnordnen ∧
    untersagungsBefugnis beispielTag { musterLage with befuerchtet := .ja, voraussetzungenFehlen := true } = some true := by
  decide +kernel

/-- Ohne befürchtete Gefahr und ohne Mangel bleibt der Behörde nichts, gleich ob Anordnungen genügen würden. -/
theorem ohne_gefahr_und_mangel_keine_massnahme (d : Datum) (w : Wertung) (hd : Datum.le fassung3 d = true) :
    massnahme d { musterLage with anordnungenGenuegen := w } = some .keine := by
  simp [massnahme, musterLage, hd, befugnis]

example : massnahme beispielTag { musterLage with anordnungenGenuegen := .nein } = some .keine :=
  ohne_gefahr_und_mangel_keine_massnahme _ _ (by decide +kernel)

/-- Bloße Auskunftsverweigerung gibt nur eine Befugnis, nie eine Pflicht zur Untersagung. -/
theorem untersagung_nur_befugnis (d : Datum) (l : Lage) (hn : l.befuerchtet = .nein) :
    massnahme d l ≠ some .mussUntersagen := by
  unfold massnahme
  split
  · simp only [hn, befugnis]
    cases l.anordnungenGenuegen <;> cases l.auskunftVerletzt <;> cases l.voraussetzungenFehlen <;> decide
  · simp

example : massnahme beispielTag { musterLage with auskunftVerletzt := true } ≠ some .mussUntersagen :=
  untersagung_nur_befugnis _ _ rfl

/-- § 3 an Beispielen: jeder Ausgang. -/
theorem vbg_massnahme_beispiele :
    massnahme beispielTag musterLage = some .keine ∧
    massnahme beispielTag { musterLage with befuerchtet := .ja } = some .mussAnordnen ∧
    massnahme beispielTag { musterLage with befuerchtet := .ja, anordnungenGenuegen := .nein } = some .mussUntersagen ∧
    massnahme beispielTag { musterLage with befuerchtet := .ja, anordnungenGenuegen := .offen } = some .offen ∧
    massnahme beispielTag { musterLage with befuerchtet := .offen } = some .offen ∧
    massnahme beispielTag { musterLage with auskunftVerletzt := true } = some .darfUntersagen ∧
    massnahme beispielTag { musterLage with voraussetzungenFehlen := true } = some .darfUntersagen ∧
    massnahme beispielTag { musterLage with bewilligungspflichtig := true } = none ∧
    massnahme { jahr := 2002, monat := 7, tag := 16 } musterLage = none := by
  decide +kernel

/-- § 2 Abs 4: Die Vertretung muss volljährig, entscheidungsfähig und befugt sein. -/
theorem vbg_anwesenheit_beispiele :
    anwesenheitErfuellt beispielTag true none .nein = some .ja ∧
    anwesenheitErfuellt beispielTag false none .ja = some .nein ∧
    anwesenheitErfuellt beispielTag false (some ⟨true, .ja⟩) .ja = some .ja ∧
    anwesenheitErfuellt beispielTag false (some ⟨false, .ja⟩) .ja = some .nein ∧
    anwesenheitErfuellt beispielTag false (some ⟨true, .nein⟩) .ja = some .nein ∧
    anwesenheitErfuellt beispielTag false (some ⟨true, .ja⟩) .offen = some .offen ∧
    anwesenheitErfuellt { jahr := 2020, monat := 4, tag := 17 } true none .ja = none := by
  decide +kernel

/-- § 7: Jeder der vier Gründe genügt für sich. -/
theorem widerruf_jeder_grund :
    widerrufPflicht beispielTag .ja .nein .nein .nein = some .ja ∧
    widerrufPflicht beispielTag .nein .ja .nein .nein = some .ja ∧
    widerrufPflicht beispielTag .nein .nein .ja .nein = some .ja ∧
    widerrufPflicht beispielTag .nein .nein .nein .ja = some .ja ∧
    widerrufPflicht beispielTag .nein .nein .nein .nein = some .nein ∧
    widerrufPflicht { jahr := 2013, monat := 12, tag := 31 } .ja .ja .ja .ja = none := by
  decide +kernel

/-- §§ 10 und 14 an Beispielen. -/
theorem abbruch_und_verfall :
    abbruchZulaessig beispielTag true false false false .nein = some .ja ∧
    abbruchZulaessig beispielTag false true false false .nein = some .ja ∧
    abbruchZulaessig beispielTag false false true false .nein = some .ja ∧
    abbruchZulaessig beispielTag false false false true .nein = some .ja ∧
    abbruchZulaessig beispielTag false false false false .nein = some .nein ∧
    abbruchZulaessig beispielTag false false false false .ja = some .ja ∧
    abbruchZulaessig beispielTag false false false false .offen = some .offen ∧
    liegenschaftUebertretung beispielTag true .ja = some .ja ∧
    liegenschaftUebertretung beispielTag false .ja = some .nein ∧
    verfallMoeglich beispielTag true false true false .nein = some .ja ∧
    verfallMoeglich beispielTag false true true false .nein = some .ja ∧
    verfallMoeglich beispielTag true false false true .ja = some .ja ∧
    verfallMoeglich beispielTag true false false true .nein = some .nein ∧
    verfallMoeglich beispielTag true false false false .ja = some .nein ∧
    -- nie verwendetes eigenes Werbemittel, und Gegenstand, der nicht zu solchen Spielen gedient hat
    verfallMoeglich beispielTag false false true true .ja = some .nein ∧
    liegenschaftUebertretung { jahr := 2017, monat := 12, tag := 31 } true .ja = none := by
  decide +kernel

end AustrianLawLean.VbgVAG.Pflichten
