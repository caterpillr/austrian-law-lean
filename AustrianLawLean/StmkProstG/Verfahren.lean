import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Steiermärkisches Prostitutionsgesetz (Verfahren: Verlässlichkeit, Entziehung, Schließung, Versuch, Fristen, Übergang)

Fassung: RIS, Landesrecht konsolidiert Steiermark, „Fassung vom 25.12.2026“; Gesetzesnummer 20000301. Dokumentnummern:
§ 6 LST40033177, § 8 LST40004764, § 10 LST40033178, § 11 LST40011227, § 15 LST40033179, § 16 LST40004775, § 16b LST40004777, § 17 LST40004778.
Abgefragt am 25. Dezember 2026.

§ 6 Z 3 Stmk. ProstG: „verläßlich sind; Verläßlichkeit ist jedenfalls dann nicht gegeben, wenn“

§ 6 Z 3 lit a Stmk. ProstG: „zu einer drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180
Tagessätzen verurteilt worden ist, wenn die Verurteilung weder getilgt ist noch der Beschränkung der Auskunft aus dem Strafregister“

§ 6 Z 3 lit b Stmk. ProstG: „der Bewilligungswerber innerhalb von fünf Jahren mehr als zweimal wegen einer Verwaltungsübertretung
nach § 15 Abs. 1 Z 1 bis 8 bestraft wurde“

§ 8 Abs 2 Stmk. ProstG: „Eine Bordellbewilligung ist zu entziehen, wenn eine der persönlichen Voraussetzungen (§ 6) für ihre
Erteilung weggefallen ist. Bei Wegfall von sachlichen Voraussetzungen ist § 11 sinngemäß anzuwenden.“

§ 10 Abs 6 Stmk. ProstG: „Der Bewilligungsinhaber oder der verantwortliche Vertreter ist verpflichtet, Personen, die das
18. Lebensjahr noch nicht vollendet haben, sowie Personen, die durch ihr Verhalten die Ruhe und Ordnung im Bordell stören, den
Zutritt bzw. ein weiteres Verweilen zu untersagen.“

§ 11 Abs 1 Stmk. ProstG: „Die Behörde (§ 12 Abs. 1) hat die Schließung eines Bordells zu verfügen, wenn ein Bordell ohne
Bewilligung, abweichend von der Bewilligung oder wiederholt unter Verletzung des § 10 Abs. 1 betrieben wird.“

§ 11 Abs 2 Stmk. ProstG: „Die Behörde (§ 12 Abs. 1) kann die Schließung des Bordells verfügen, wenn der Bewilligungsinhaber oder
der verantwortliche Vertreter seine Verpflichtungen nach § 10 Abs. 3 und 4 nicht erfüllt oder einer gemäß § 13 Abs. 1 erlassenen
Verordnung zuwiderhandelt.“

§ 15 Abs 3 Stmk. ProstG: „Der Versuch zu den Tatbeständen gemäß Abs. 1 Z 1 bis 8 ist strafbar.“

§ 16 Abs 3 Stmk. ProstG: „Der Fortbetrieb eines Bordells oder einer bordellähnlichen Einrichtung gemäß Abs. 2 ist bei sonstigem
Verlust der Genehmigung binnen sechs Monaten nach Inkrafttreten dieses Gesetzes der Behörde (§ 12 Abs. 1) schriftlich anzuzeigen“

§ 16 Abs 4 Stmk. ProstG: „wird rechtzeitig um eine Bewilligung angesucht, dürfen diese ohne Bewilligung bis zur Entscheidung der
Behörde in erster Instanz, längstens aber für die Dauer eines Jahres ab dem Inkrafttreten dieses Gesetzes weiterbetrieben werden,
wenn der Antragsteller und der verantwortliche Vertreter die persönlichen Voraussetzungen erfüllen und die Bestimmungen des § 7 Z 1
und § 10 dieses Gesetzes eingehalten werden.“

§ 17 Abs 1 Stmk. ProstG: „Dieses Gesetz tritt mit dem seiner Kundmachung folgenden Monatsersten in Kraft.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 6. 9. 2007, 2006/09/0050, ECLI:AT:VWGH:2007:2006090050.X01 (§ 8 Abs 2 Satz 2 und § 11): »Eine sachliche Voraussetzung,
  die nie bestanden hat, kann aber auch nicht im Sinne des § 8 Abs. 2 zweiter Satz Stmk ProstG wegfallen«. Modelliert in
  `sachlicherWegfall`.
* VwGH 9. 12. 2010, 2007/09/0334, ECLI:AT:VWGH:2010:2007090334.X01: Die Bordellbewilligung ist höchstpersönlich und wird an eine
  bestimmte natürliche Person erteilt.
* VwGH 9. 12. 2010, 2007/09/0119, ECLI:AT:VWGH:2010:2007090119.X01: Die Schließung einer Peep-Show als Bordell beendet nur den
  Betrieb als Bordell.

## Geltungsbeginn

* Das Gesetz gilt seit 1. März 1998 (§ 17 Abs 1; Datum laut § 0). § 6 und § 15 gelten in der Fassung LGBl. Nr. 97/2024 seit
  21. September 2024 (§ 18 Abs 8), § 11 seit dem in § 18 Abs 6 genannten 1. Jänner 2014 in der heutigen Fassung. Die früheren
  Fassungen sind nicht gelesen; die Funktionen mit Stichtag geben davor `none`.

## Befunde

* **Drei Strafen in fünf Jahren:** Der Wortlaut sagt nicht, ob die fünf Jahre vom Tag der Prüfung zurück gerechnet werden.
  Liegen drei Strafen innerhalb irgendeines Fünfjahreszeitraums, aber nicht in den letzten fünf Jahren, bleibt das Ergebnis
  `offen` (`drei_strafen_lesarten`).
* **Entziehung ist nur bei den persönlichen Voraussetzungen vorgesehen** (§ 8 Abs 2); bei den sachlichen verweist der Satz auf § 11.
* **Ohne Grund der lit a bis c steht die Verlässlichkeit nicht fest:** Die Aufzählung ist wegen „jedenfalls“ nicht abschließend.
* **Plakatwerbung von 2010:** Die Frist des § 16b lief über die Weihnachtsfeiertage aus (`plakat_grenze`).

## Nicht modelliert

* § 5 Abs 4 (Überprüfung in Abständen von längstens drei Jahren), § 6 Z 1 und 2 (Eigenberechtigung, Staatsangehörigkeit), § 9, § 10 Abs 2 bis 5 außer der Meldefrist des Abs 2 Z 3 lit a,
  § 11 Abs 3 und 4 (Verständigung, Zwang), § 15 Abs 1 und 2 (siehe `StmkProstG.Querschnitt`), § 16 Abs 1 und 2
  (anhängige Verfahren, alte Genehmigungen nach einer ortspolizeilichen Verordnung) und § 16a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 8, 10, 11, 15, 16, 16b Stmk. Prostitutionsgesetz | `drei_strafen_lesarten`, `plakat_grenze`

namespace AustrianLawLean.StmkProstG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge unter18)

/-- Die Fassung LGBl. Nr. 97/2024 (§§ 6, 10, 15) gilt am Stichtag: seit 21. September 2024. -/
def ab2024 (t : Datum) : Bool := zeitfolge ⟨2024, 9, 21⟩ t

/-- Eine Verurteilung im Sinn der lit a. -/
structure Verurteilung where
  /-- Verbrechen oder eine der genannten strafbaren Handlungen (Leib und Leben, Freiheit, fremdes Vermögen, Sittlichkeit,
  Zuhälterei, gemeingefährlich). -/
  einschlaegig : Bool
  /-- Dauer der Freiheitsstrafe: volle Monate und zusätzliche Tage. -/
  freiheitMonate : Nat
  freiheitTage : Nat
  /-- Anzahl der Tagessätze einer Geldstrafe. -/
  tagessaetze : Nat
  getilgt : Bool
  /-- Beschränkung der Auskunft aus dem Strafregister (§ 6 Tilgungsgesetz 1972). -/
  auskunftBeschraenkt : Bool

/-- § 6 Z 3 lit a: schließt diese Verurteilung die Verlässlichkeit aus? „Übersteigend“: mehr als drei Monate, mehr als 180
Tagessätze. -/
def Verurteilung.schliesstAus (v : Verurteilung) : Bool :=
  v.einschlaegig && !v.getilgt && !v.auskunftBeschraenkt &&
    (decide (3 < v.freiheitMonate) || (v.freiheitMonate == 3 && decide (0 < v.freiheitTage)) || decide (180 < v.tagessaetze))

/-- Muster: eine einschlägige, nicht getilgte Verurteilung ohne Strafmaß. -/
def beispielVerurteilung : Verurteilung :=
  { einschlaegig := true, freiheitMonate := 0, freiheitTage := 0, tagessaetze := 0, getilgt := false,
    auskunftBeschraenkt := false }

example : ({ beispielVerurteilung with freiheitMonate := 3 }).schliesstAus = false := by decide
example : ({ beispielVerurteilung with freiheitMonate := 3, freiheitTage := 1 }).schliesstAus = true := by decide
example : ({ beispielVerurteilung with freiheitMonate := 4 }).schliesstAus = true := by decide
example : ({ beispielVerurteilung with tagessaetze := 180 }).schliesstAus = false := by decide
example : ({ beispielVerurteilung with tagessaetze := 181 }).schliesstAus = true := by decide
example : ({ beispielVerurteilung with tagessaetze := 181, getilgt := true }).schliesstAus = false := by decide
example : ({ beispielVerurteilung with tagessaetze := 181, auskunftBeschraenkt := true }).schliesstAus = false := by decide
example : ({ beispielVerurteilung with tagessaetze := 181, einschlaegig := false }).schliesstAus = false := by decide

/-- Liegt die Strafe vom `t` innerhalb der letzten fünf Jahre vor dem Stichtag (bis einschließlich des Jahrestags)?
Zurückgerechnet wird über `DatumZurueck.monateZurueck` (60 Monate). -/
def inFuenfJahren (stichtag t : Datum) : Bool :=
  Datum.le t stichtag && Datum.le (DatumZurueck.monateZurueck stichtag 60) t

/-- § 6 Z 3 lit b: mehr als zweimal bestraft innerhalb von fünf Jahren. Eingaben: der Stichtag und die Tage der Bestrafungen
nach § 15 Abs 1 Z 1 bis 8. Lesart A zählt die letzten fünf Jahre vor dem Stichtag, Lesart B irgendeinen Fünfjahreszeitraum
davor; stimmen beide überein, steht das Ergebnis fest, sonst `offen`. -/
def dreiStrafen (stichtag : Datum) (strafen : List Datum) : Wertung :=
  let zuletzt := 2 < (strafen.filter (inFuenfJahren stichtag)).length
  let irgendwann := strafen.any fun a =>
    decide (2 < (strafen.filter fun b => Datum.le a b && Datum.le b (Datum.plusJahre a 5) && Datum.le b stichtag).length)
  if zuletzt then .ja else if irgendwann then .offen else .nein

theorem drei_strafen_lesarten :
    dreiStrafen ⟨2026, 1, 1⟩ [⟨2022, 1, 1⟩, ⟨2023, 1, 1⟩, ⟨2024, 1, 1⟩] = .ja ∧
    dreiStrafen ⟨2026, 1, 1⟩ [⟨2010, 1, 1⟩, ⟨2011, 1, 1⟩, ⟨2012, 1, 1⟩] = .offen ∧
    dreiStrafen ⟨2026, 1, 1⟩ [⟨2022, 1, 1⟩, ⟨2023, 1, 1⟩] = .nein := by decide +kernel

/-- Die Grenze der Lesart A: Strafen am Jahrestag zählen noch, am Tag davor nicht. -/
example : inFuenfJahren ⟨2026, 3, 2⟩ ⟨2021, 3, 2⟩ = true ∧ inFuenfJahren ⟨2026, 3, 3⟩ ⟨2021, 3, 2⟩ = false := by
  decide +kernel

/-- § 6 Z 3: Verlässlichkeit. `litC`: Sucht- oder psychische Erkrankung oder das Verhalten rechtfertigt die Annahme (Wertung).
Ein feststehender Fall der lit a oder b schlägt eine offene Wertung. Die lit a bis c sind wegen „jedenfalls“ nicht abschließend:
`sonstVerlaesslich` ist die Wertung, ob die Person auch im Übrigen verlässlich ist. `none` vor dem 21. September 2024. -/
def verlaesslich (stichtag : Datum) (verurteilungen : List Verurteilung) (strafen : List Datum) (litC sonstVerlaesslich : Wertung) :
    Option Wertung :=
  if ab2024 stichtag then
    some (Wertung.und (Wertung.nicht (Wertung.oder (Wertung.ofBool (verurteilungen.any Verurteilung.schliesstAus))
      (Wertung.oder (dreiStrafen stichtag strafen) litC))) sonstVerlaesslich)
  else none

example : verlaesslich ⟨2026, 1, 1⟩ [] [] .nein .ja = some .ja := by decide
/- Ohne feststehenden Grund bleibt es offen: die lit a bis c sind nicht abschließend. -/
example : verlaesslich ⟨2026, 1, 1⟩ [] [] .nein .offen = some .offen := by decide
example : verlaesslich ⟨2026, 1, 1⟩ [{ beispielVerurteilung with freiheitMonate := 6 }] [] .offen .offen = some .nein := by decide
example : verlaesslich ⟨2024, 9, 20⟩ [] [] .nein .ja = none := by decide

/-- § 8 Abs 2 Satz 1: Entziehung, wenn eine persönliche Voraussetzung weggefallen ist. `beiErteilung`: sie lag bei der Erteilung
vor; `persoenlich`: sie liegt noch vor. Lag sie nie vor, ist der Wortlaut („weggefallen“) nicht erfüllt; ob dennoch entzogen werden
kann, bleibt `offen` (Analogie zu VwGH 2006/09/0050, das zu den sachlichen Voraussetzungen erging). Der Wegfall sachlicher
Voraussetzungen führt nach § 11 zur Schließung, nicht zur Entziehung. `none` vor dem 21. September 2024 (ältere Fassungen des § 6
nicht gelesen). -/
def entziehung (stichtag : Datum) (beiErteilung : Bool) (persoenlich : Wertung) : Option Wertung :=
  if ab2024 stichtag then
    some (match persoenlich, beiErteilung with
      | .ja, _ => .nein
      | p, true => Wertung.nicht p
      | _, false => .offen)
  else none

/-- Ausgewiesen: die Fälle der Definition. -/
theorem entziehung_wegfall : entziehung ⟨2026, 1, 1⟩ true .nein = some .ja ∧ entziehung ⟨2026, 1, 1⟩ true .ja = some .nein ∧
    entziehung ⟨2026, 1, 1⟩ false .nein = some .offen ∧ entziehung ⟨2024, 9, 20⟩ true .nein = none := by decide

/-- § 8 Abs 2 Satz 2 („Wegfall“ sachlicher Voraussetzungen) in der Auslegung des VwGH (2006/09/0050): Weggefallen ist nur,
was bei der Erteilung vorlag und jetzt fehlt. Eingaben: Lag die Voraussetzung bei der Erteilung vor, liegt sie jetzt vor?
`true`: Es ist § 11 sinngemäß anzuwenden (siehe `schliessung`). Ein reiner Vergleich zweier Tatsachen ohne eigenen Stichtag;
den Stichtag prüft `schliessung`. -/
def sachlicherWegfall (beiErteilung jetzt : Bool) : Bool := beiErteilung && !jetzt

/-- Ausgewiesen (folgt aus der Definition): Eine Voraussetzung, die nie bestanden hat (etwa der Blickkontakt zur Schule schon bei der Bewilligung), trägt keine
Schließung wegen Wegfalls. -/
theorem nie_bestanden_kein_wegfall (jetzt : Bool) : sachlicherWegfall false jetzt = false := by
  cases jetzt <;> rfl

example : sachlicherWegfall true false = true := by decide
example : sachlicherWegfall true true = false := by decide

/-- Die Schließung nach § 11. -/
inductive Schliessung where
  | muss
  | kann
  | keinGrund
  /-- Nur ein Wegfall sachlicher Voraussetzungen (§ 8 Abs 2 Satz 2): ob „sinngemäß“ die Pflicht des Abs 1 oder das Ermessen
  des Abs 2 gilt, sagt der Text nicht. -/
  | offen
  deriving DecidableEq

/-- § 11 Abs 1 und 2. `ohneOderAbweichend`: Betrieb ohne Bewilligung oder abweichend von ihr; `wiederholtParagraph10`: wiederholt
unter Verletzung des § 10 Abs 1; `zutrittOderVerordnung`: Verpflichtungen nach § 10 Abs 3 und 4 nicht erfüllt oder gegen die
Verordnung nach § 13 Abs 1; `sachlicherWegfallVor`: `sachlicherWegfall` (§ 8 Abs 2 Satz 2, § 11 sinngemäß). Steht daneben ein
Fall des Abs 1 fest, ist zu schließen; sonst ist bei einem sachlichen Wegfall offen, ob zu schließen ist oder geschlossen werden
kann (Lesarten: Pflicht wie Abs 1 oder Ermessen wie Abs 2). `none` vor dem 1. Jänner 2014. -/
def schliessung (stichtag : Datum) (ohneOderAbweichend wiederholtParagraph10 zutrittOderVerordnung sachlicherWegfallVor : Bool) :
    Option Schliessung :=
  if zeitfolge ⟨2014, 1, 1⟩ stichtag then
    some (if ohneOderAbweichend || wiederholtParagraph10 then .muss else if sachlicherWegfallVor then .offen
      else if zutrittOderVerordnung then .kann else .keinGrund)
  else none

example : schliessung ⟨2026, 1, 1⟩ true false false false = some .muss := by decide
example : schliessung ⟨2026, 1, 1⟩ false true false false = some .muss := by decide
example : schliessung ⟨2026, 1, 1⟩ false false true false = some .kann := by decide
example : schliessung ⟨2026, 1, 1⟩ false false false false = some .keinGrund := by decide
example : schliessung ⟨2013, 12, 31⟩ true false false false = none := by decide

/-- Beginn: ab dem 1. Jänner 2014. -/
theorem schliessung_beginn : schliessung ⟨2014, 1, 1⟩ true false false false = some .muss := by decide

/-- Befund: Ein Wegfall sachlicher Voraussetzungen allein lässt Pflicht oder Ermessen offen; neben einem Fall des Abs 1 bleibt
es bei der Pflicht. -/
theorem schliessung_sachlicher_wegfall :
    schliessung ⟨2026, 1, 1⟩ false false false (sachlicherWegfall true false) = some .offen ∧
    schliessung ⟨2026, 1, 1⟩ false false true (sachlicherWegfall true false) = some .offen ∧
    schliessung ⟨2026, 1, 1⟩ true false false (sachlicherWegfall true false) = some .muss ∧
    schliessung ⟨2026, 1, 1⟩ false false false (sachlicherWegfall false false) = some .keinGrund := by decide

/-- § 15 Abs 3: Der Versuch ist nur bei den Ziffern 1 bis 8 strafbar. `none` vor dem 21. September 2024 oder bei einer Ziffer,
die es nicht gibt. -/
def versuchStrafbar (tat : Datum) (ziffer : Nat) : Option Bool :=
  if ab2024 tat && decide (1 ≤ ziffer) && decide (ziffer ≤ 12) then some (decide (ziffer ≤ 8)) else none

example : versuchStrafbar ⟨2026, 1, 1⟩ 8 = some true := by decide
example : versuchStrafbar ⟨2026, 1, 1⟩ 9 = some false := by decide
example : versuchStrafbar ⟨2026, 1, 1⟩ 13 = none := by decide

/-- § 10 Abs 2 Z 3 lit a: Bekanntgabe „längstens binnen drei Tagen nach Aufnahme“. Ob ein Ende auf einem freien Tag verschoben
wird, ist offen. `none`: Bekanntgabe vor der Aufnahme (Lesart: „längstens“ setzt nur den spätesten Zeitpunkt, zu einer
Bekanntgabe davor sagt der Text nichts) oder vor dem
21. September 2024. -/
def bekanntgabeRechtzeitig (aufnahme bekanntgabe : Datum) : Option Wertung :=
  if ab2024 aufnahme && zeitfolge aufnahme bekanntgabe then
    some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufnahme 3) bekanntgabe)
  else none

/-- Aufnahme am Montag, 2. März 2026: Donnerstag, 5. März, ist der letzte Tag. -/
example : bekanntgabeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = some .ja ∧
    bekanntgabeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = some .nein := by decide +kernel

/-- § 10 Abs 6: Ist der Zutritt oder das Verweilen zu untersagen? `none` bei unmöglicher Zeitfolge oder vor dem
21. September 2024. -/
def zutrittZuUntersagen (geburt stichtag : Datum) (stoert : Bool) : Option Bool :=
  if !ab2024 stichtag then none else if stoert then some true else unter18 geburt stichtag

example : zutrittZuUntersagen ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ false = some true := by decide
example : zutrittZuUntersagen ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ false = some false := by decide
example : zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true = some true := by decide

/-- § 16 Abs 3: Anzeige des Fortbetriebs einer alten Genehmigung binnen sechs Monaten nach dem Inkrafttreten (1. März 1998);
sonst geht die Genehmigung verloren. Die Frist endet am Dienstag, 1. September 1998; verglichen wird mit dem Kalenderdatum,
weil die Tageszählung der Fristbausteine erst ab 2000 trägt. `none`: Anzeige vor dem Inkrafttreten. -/
def fortbetriebRechtzeitig (anzeige : Datum) : Option Wertung :=
  if zeitfolge ⟨1998, 3, 1⟩ anzeige then
    some (if Datum.le anzeige ⟨1998, 9, 1⟩ then .ja else .nein)
  else none

example : fortbetriebRechtzeitig ⟨1998, 9, 1⟩ = some .ja ∧ fortbetriebRechtzeitig ⟨1998, 9, 2⟩ = some .nein := by
  decide

/-- § 16 Abs 4: Darf ein beim Inkrafttreten bestehendes Bordell (in einer Gemeinde ohne Genehmigungspflicht) am Stichtag ohne
Bewilligung betrieben werden? Während der Monatsfrist (bis 1. April 1998) ja, gleich ob und wann angesucht wird. Danach nur bei
rechtzeitigem Ansuchen, eingehaltenen `voraussetzungen` (persönliche Voraussetzungen, § 7 Z 1 und § 10) und längstens ein Jahr ab
dem 1. März 1998, je nach Zählweise bis 28. Februar oder 1. März 1999 (Lesart). `entschieden`: Die Behörde hat in erster Instanz
entschieden; dann endet der Betrieb ohne Bewilligung. `none`: Stichtag vor dem Inkrafttreten. -/
def altbetriebDarf (stichtag : Datum) (ansuchen : Option Datum) (entschieden voraussetzungen : Bool) : Option Wertung :=
  if !zeitfolge ⟨1998, 3, 1⟩ stichtag then none
  else if entschieden then some .nein
  else
    let angesucht : Bool :=
      match ansuchen with
      | none => false
      | some a => Datum.le a ⟨1998, 4, 1⟩
    let jahr : Wertung :=
      if Datum.le stichtag ⟨1999, 2, 28⟩ then .ja else if Datum.le stichtag ⟨1999, 3, 1⟩ then .offen else .nein
    some (Wertung.oder (Wertung.ofBool (Datum.le stichtag ⟨1998, 4, 1⟩))
      (Wertung.und (Wertung.ofBool (angesucht && voraussetzungen)) jahr))

example : altbetriebDarf ⟨1999, 2, 28⟩ (some ⟨1998, 3, 20⟩) false true = some .ja := by decide
example : altbetriebDarf ⟨1999, 3, 1⟩ (some ⟨1998, 3, 20⟩) false true = some .offen := by decide +kernel
example : altbetriebDarf ⟨1999, 3, 2⟩ (some ⟨1998, 3, 20⟩) false true = some .nein := by decide +kernel
example : altbetriebDarf ⟨1998, 6, 1⟩ (some ⟨1998, 3, 20⟩) true true = some .nein := by decide
example : altbetriebDarf ⟨1998, 6, 1⟩ none false true = some .nein := by decide
example : altbetriebDarf ⟨1998, 3, 15⟩ (some ⟨1998, 4, 15⟩) false true = some .ja := by decide

/-- § 16b: Plakatwerbung, die beim Inkrafttreten der Novelle LGBl. Nr. 81/2010 (25. September 2010) angebracht war, ist bis längstens
drei Monate danach zu entfernen. Gezählt vom Tag der Kundmachung endet die Frist am Freitag, 24. Dezember 2010, gezählt vom
ersten Tag der Geltung am Samstag, 25. Dezember, verschoben auf Montag, 27. Dezember; dazwischen `offen`. `none`: Entfernung vor
der Novelle. -/
def plakatRechtzeitig (entfernt : Datum) : Option Wertung :=
  if !zeitfolge ⟨2010, 9, 25⟩ entfernt then none
  else some (if Datum.le entfernt ⟨2010, 12, 24⟩ then .ja else if Datum.le entfernt ⟨2010, 12, 27⟩ then .offen else .nein)

theorem plakat_grenze :
    plakatRechtzeitig ⟨2010, 12, 24⟩ = some .ja ∧ plakatRechtzeitig ⟨2010, 12, 27⟩ = some .offen ∧
    plakatRechtzeitig ⟨2010, 12, 28⟩ = some .nein := by decide

end AustrianLawLean.StmkProstG.Verfahren
