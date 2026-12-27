import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Jagdgesetz 1993: sachliche Jagdverbote, Treibjagd und Fangvorrichtungen (§§ 70, 71 und 72a)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 27. Dezember 2026. Jagdgesetz 1993, Gesetzesnummer 10000930.
Dokumentnummern: § 70 (`LSB40030154`), § 71 (`LSB12008396`), § 72a (`LSB40023023`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 70 Abs 3 (Auszug):** „halbautomatische Waffen, deren Magazin mehr als zwei Patronen aufnehmen kann, und Waffen mit künstlichen
  Nachtzielhilfen. Die Verwendung von Faustfeuerwaffen ist nur zur Abgabe eines Fangschusses gestattet.“
* **§ 70 Abs 3 (Auszug):** „Das Beschießen von Schalenwild mit Schrot oder mit solchen Kugeln oder Patronen, die keine der Stärke des
  Wildes entsprechende ausreichende schnelltötende Wirkung erwarten lassen.“
* **§ 70 Abs 3 (Auszug):** „Nachtzeit ist die Zeit von einer Stunde nach Sonnenuntergang bis eine Stunde vor Sonnenaufgang.“
* **§ 70 Abs 3 (Auszug):** „Das Erlegen von Rotwild während des Fütterungszeitraums im Radius von 200 m von Fütterungen.“
* **§ 71 Abs 2:** „Minderjährige dürfen als Treiber nur eingesetzt werden, wenn sie über 14 Jahre alt und fähig sind, die damit
  verbundenen Gefahren zu erkennen und sich danach zu verhalten, und diese Tätigkeit unter Aufsicht eines Erwachsenen ausüben.“
* **§ 72a (Auszug):** „Die Fangvorrichtungen sind wiederkehrend in Zeitabständen von längstens 24 Stunden zu überprüfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Jede Funktion mit einem Tag antwortet nur ab dem Beginn der gelesenen Fassung: § 70 ab 1. Jänner 2026, § 71 ab 1. Jänner 1994, § 72a
ab 16. Oktober 2019. Davor `none`. Die frühere Fassung des § 70 (3. Mai 2024 und 15. Oktober 2019 gelesen) hatte eine andere
Nachtzeit-Ausnahme (Beutegreifer und Schwarzwild, früher auch Arten wie Fuchs und Marder) und andere Waffen; sie ist nicht
modelliert.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Slbg 1993 §70“: 2 Treffer, beide zum Disziplinarrecht der
Salzburger Jägerschaft; sie entscheiden nichts an den Lesarten dieses Moduls).

## Befunde

* **Nachtjagd (`nacht_grenze_sbg`):** Verboten ist die Jagd von einer Stunde nach Sonnenuntergang bis eine Stunde vor Sonnenaufgang,
  ausgenommen rechtmäßig bejagte Biber, Beutegreifer, Schwarzwild und invasive Arten. Genau an der Stundengrenze ist es offen.
* **Faustfeuerwaffe nur zum Fangschuss (`faustfeuer_nur_fangschuss`).**
* **Treiber (`treiber_grenze`):** Unter 14 Jahren nein; im Jahr nach dem 14. Geburtstag lässt das Modell offen, ob „über 14 Jahre
  alt“ schon erfüllt ist.

## Maßnahmengebiete

Eine Verordnung nach § 58a kann von den §§ 70 und 72a abweichen (§ 71 nennt § 58a Abs 2 nicht). Die Funktionen setzen voraus, dass keine
solche Abweichung gilt; sonst ist `SbgJagdG.Abschuss.imMassnahmengebiet` anzuwenden.

## Nicht modelliert

* § 72 (Fangbewilligung), die Munitionsverordnung; die übrigen Stellen sind unten mit Grund genannt.
* Die Strafen (§ 158) stehen in `SbgJagdG.Abschuss` (`Verstoss`).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000930/p70/abs3/satz1: Einleitungssatz der Verbotsliste.
* @nicht-modelliert 10000930/p70/abs1: Grundsätze der Weidgerechtigkeit (unbestimmte Begriffe ohne berechenbare Schwelle).
* @nicht-modelliert 10000930/p70/abs2: Verordnungsermächtigung für Höchstzahlen.
* @nicht-modelliert 10000930/p70/abs5: Verordnungsermächtigung für weitere verbotene Methoden.
* @nicht-modelliert 10000930/p72a/abs3: Aufstellung ohne Gefährdung und Warnzeichen, soweit notwendig (reine Wertung).
* @nicht-modelliert 10000930/p72a/abs5: Verordnungsermächtigung.
-/

-- Modultabelle: §§ 70, 71 und 72a Salzburger Jagdgesetz 1993: verbotene Waffen und Methoden, Nachtjagd, Fütterungsradius, Treiber, Fallenkontrolle | `nacht_grenze_sbg`, `treiber_grenze`

namespace AustrianLawLean.SbgJagdG.Verbote

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gilt § 70 in der gelesenen Fassung am Tag `d`? -/
def giltAb70 (d : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ d

/-- Wild, soweit § 70 es unterscheidet. -/
structure Ziel where
  schalenwild : Bool
  rotwild : Bool
  /-- Biber, Beutegreifer, Schwarzwild oder invasive gebietsfremde Art. -/
  nachtAusnahmeArt : Bool
  /-- diese Art darf rechtmäßig bejagt werden. -/
  rechtmaessig : Bool

/-- Waffen und Zielhilfen. -/
inductive Waffe where
  /-- halbautomatisch, mit Magazinkapazität; die Wertung sagt, ob sie für die Jagd gewöhnlich bestimmt ist. -/
  | halbautomat (magazin : Nat) (gewoehnlichBestimmt : Wertung)
  | automatisch
  | luftdruck
  | bogen
  | zimmerstutzen
  | narkosegewehr
  | armbrust
  | nachtzielhilfe
  /-- Waffe oder Gerät, das nach § 17 WaffG verboten ist, außer dem Schalldämpfer (siehe `schalldaempfer`). -/
  | waffg17Verboten
  | faustfeuer (fangschuss : Bool)
  /-- Schalldämpfer; `bewilligt`: Ausnahmebewilligung nach § 17 Abs 3a oder Voraussetzungen des Abs 3b WaffG. -/
  | schalldaempfer (bewilligt : Bool)
  /-- andere Waffe; die Wertung sagt, ob sie für die Jagd gewöhnlich bestimmt ist. -/
  | sonstige (gewoehnlichBestimmt : Wertung)

/-- § 70 Abs 3 lit a, Abs 3a und 3b: Ist die Waffe oder Zielhilfe verboten? Nachtzielhilfen sind bei der Bejagung rechtmäßig bejagbarer
    Biber, Beutegreifer, Schwarzwild und invasiver Arten erlaubt (Abs 3b). Die Liste des Satzes 2 ist mit „insbesondere“ beispielhaft;
    bei sonstigen Waffen und bei halbautomatischen Waffen mit höchstens zwei Patronen im Magazin entscheidet die Wertung. Nach § 17
    WaffG verbotene Waffen und Geräte sind erfasst. Ein `nein` sagt nur, dass § 70 das Stück nicht verbietet; das Waffengesetz ist damit
    nicht geprüft. `none` vor dem 1. Jänner 2026.
    @key 10000930/p70/abs3/lita
    @key 10000930/p70/abs3a
    @key 10000930/p70/abs3b -/
def waffeVerboten (d : Datum) (z : Ziel) : Waffe → Option Wertung
  | w =>
    if ¬ giltAb70 d then none
    else some <|
      match w with
      | .halbautomat n bestimmt => if 2 < n then ja else bestimmt.nicht
      | .automatisch | .luftdruck | .bogen | .zimmerstutzen | .narkosegewehr | .armbrust | .waffg17Verboten => ja
      | .nachtzielhilfe => Wertung.ofBool (!(z.nachtAusnahmeArt && z.rechtmaessig))
      | .faustfeuer fangschuss => Wertung.ofBool (!fangschuss)
      | .schalldaempfer bewilligt => Wertung.ofBool (!bewilligt)
      | .sonstige bestimmt => bestimmt.nicht

/-- Ob eine Stunden-Grenze (`minuten` nach Sonnenuntergang oder vor Sonnenaufgang) erreicht ist: über 60 Minuten ja, darunter nein,
    genau 60 offen. -/
def ueberStunde (minuten : Nat) : Wertung :=
  if 60 < minuten then ja else if minuten < 60 then nein else offen

/-- § 70 Abs 3 lit e: Liegt der Zeitpunkt in der Nachtzeit? `untergang`: Minuten seit Sonnenuntergang, `aufgang`: Minuten bis
    Sonnenaufgang (beide 0, wenn die Sonne am Himmel steht). -/
def nachtzeit (untergang aufgang : Nat) : Wertung := (ueberStunde untergang).und (ueberStunde aufgang)

/-- § 70 Abs 3 lit e: Ist die Jagdausübung zu diesem Zeitpunkt verboten? Ausgenommen sind rechtmäßig bejagbare Biber, Beutegreifer,
    Schwarzwild und invasive Arten. `none` vor dem 1. Jänner 2026.
    @key 10000930/p70/abs3/lite -/
def nachtjagdVerboten (d : Datum) (z : Ziel) (untergang aufgang : Nat) : Option Wertung :=
  if ¬ giltAb70 d then none
  else some <|
    if z.nachtAusnahmeArt && z.rechtmaessig then nein else nachtzeit untergang aufgang

/-- § 70 Abs 3 lit b: Schuss auf Schalenwild: mit Schrot oder ohne ausreichend schnelltötende Wirkung verboten. `none` vor 2026.
    @key 10000930/p70/abs3/litb -/
def schussVerboten (d : Datum) (z : Ziel) (schrot : Bool) (wirkungAusreichend : Wertung) : Option Wertung :=
  if ¬ giltAb70 d then none
  else some <|
    if !z.schalenwild then nein
    else if schrot then ja else wirkungAusreichend.nicht

/-- § 70 Abs 3 lit f: Rotwild im Fütterungszeitraum im Radius von 200 m (einschließlich) von Fütterungen. `none` vor 2026.
    @key 10000930/p70/abs3/litf -/
def fuetterungsVerbot (d : Datum) (z : Ziel) (imFuetterungszeitraum : Bool) (meter : Nat) : Option Bool :=
  if ¬ giltAb70 d then none else some (z.rotwild && imFuetterungszeitraum && decide (meter ≤ 200))

/-- Methoden nach § 70 Abs 3 lit c, d, g und h. -/
inductive Methode where
  /-- künstliche Lichtquelle, Spiegel oder Blendvorrichtung (lit c). -/
  | blendung
  /-- Tonbandgerät oder elektronisches Lockgerät; `lockjagdAusnahme`: Lockjagd auf rechtmäßig bejagbare Rabenvögel, Füchse oder
      invasive Arten. -/
  | lockgeraet (lockjagdAusnahme : Bool)
  /-- nicht selektive Netze und Fallen (lit c). -/
  | netzNichtSelektiv
  /-- aus Kraft- oder Luftfahrzeugen, Bahnen, Seilbahnen, Aufstiegshilfen oder Motorbooten (lit d). -/
  | fahrzeug
  /-- Gift, betäubende Köder, verstümmelte Lockvögel, Strom, Sprengstoff, Begasen (lit g). -/
  | giftSprengGas
  /-- Schlingen, Leimruten, Haken oder wahllose Methoden (lit h). -/
  | schlingeOderWahllos

/-- § 70 Abs 3 lit c, d, g und h: Ist die Methode verboten? `bewilligtJso`: Ausnahme für ein Jagdschutzorgan nach Abs 4 (nur
    von lit a, c, e und f). `none` vor 2026.
    @key 10000930/p70/abs3/litc
    @key 10000930/p70/abs3/litd
    @key 10000930/p70/abs3/litg
    @key 10000930/p70/abs3/lith
    @key 10000930/p70/abs4 -/
def methodeVerboten (d : Datum) (bewilligtJso : Bool) : Methode → Option Bool
  | m =>
    if ¬ giltAb70 d then none
    else some <|
      match m with
      | .blendung => !bewilligtJso
      | .lockgeraet ausnahme => !ausnahme && !bewilligtJso
      | .netzNichtSelektiv => !bewilligtJso
      | .fahrzeug | .giftSprengGas | .schlingeOderWahllos => true

/-- § 71 Abs 1: Treibjagd an Sonn- und Feiertagen während des Gottesdienstes, außer eine Störung ist ausgeschlossen. `none` vor 1994.
    @key 10000930/p71/abs1 -/
def treibjagdVerboten (d : Datum) (sonnOderFeiertag waehrendGottesdienst : Bool) (stoerungAusgeschlossen : Wertung) :
    Option Wertung :=
  if ¬ Datum.le ⟨1994, 1, 1⟩ d then none
  else some <|
    (Wertung.ofBool (sonnOderFeiertag && waehrendGottesdienst)).und stoerungAusgeschlossen.nicht

/-- § 71 Abs 2: Darf eine minderjährige Person als Treiber eingesetzt werden? Für Volljährige regelt der Satz nichts (`none`). Vor dem 14. Geburtstag nein; vom 14. bis zum
    15. Geburtstag offen, ob „über 14 Jahre alt“ erfüllt ist; danach kommt es darauf an, ob die Person „die damit verbundenen Gefahren […] erkennen
    und sich danach […] verhalten“ kann (`erkenntUndVerhaeltSich`), und nach der Aufsicht. `ja` heißt nur: Nach diesem Satz
    besteht kein Hindernis. `none` vor 1994.
    @key 10000930/p71/abs2 -/
def treiberZulaessig (d geburt : Datum) (erkenntUndVerhaeltSich : Wertung) (aufsichtErwachsener : Bool) : Option Wertung :=
  if ¬ Datum.le ⟨1994, 1, 1⟩ d ∨ Datum.vollendetAmAnfang geburt d 18 then none
  else some <|
    if ¬ Datum.vollendetAmAnfang geburt d 14 then nein
    else
      let alter := if Datum.vollendetAmAnfang geburt d 15 then ja else offen
      (alter.und erkenntUndVerhaeltSich).und (Wertung.ofBool aufsichtErwachsener)

/-- Litera des § 70 Abs 3. -/
inductive Litera70 where
  | a
  | b
  | c
  | d
  | e
  | f
  | g
  | h
  deriving DecidableEq

/-- § 70 Abs 4: Von welchen Literae des Abs 3 kann für ein Jagdschutzorgan eine Ausnahme bewilligt werden? -/
def Litera70.ausnehmbar : Litera70 → Bool
  | .a | .c | .e | .f => true
  | .b | .d | .g | .h => false

/-- § 70 Abs 4: Eine Ausnahmebewilligung für ein Jagdschutzorgan hebt ein Verbot nach Abs 3 lit a, c, e oder f auf, andere nicht.
    Auf die Ergebnisse von `waffeVerboten` (lit a), `nachtjagdVerboten` (lit e) und `fuetterungsVerbot` (lit f) anzuwenden (bei lit c
    steht sie in `methodeVerboten`).
    @key 10000930/p70/abs4 -/
def mitBewilligung {α : Type} (litera : Litera70) (bewilligtJso : Bool) (erlaubt : α) (verbot : Option α) : Option α :=
  verbot.map (fun v => if bewilligtJso && litera.ausnehmbar then erlaubt else v)

/-- § 72a Abs 1: Darf die Vorrichtung zum Fangen verwendet werden? Sie muss einwandfrei sein und, außer im Fall des Abs 2
    (`toetungBewilligt`), durch ihre Konstruktion den unverletzten Fang gewährleisten. `ja` heißt nur: Nach diesem Absatz besteht kein Hindernis.
    `none` vor dem 16. Oktober 2019.
    @key 10000930/p72a/abs1 -/
def falleZulaessig (d : Datum) (einwandfrei unverletztGewaehrleistet : Wertung) (toetungBewilligt : Bool) : Option Wertung :=
  if ¬ Datum.le ⟨2019, 10, 16⟩ d then none
  else some (einwandfrei.und (if toetungBewilligt then ja else unverletztGewaehrleistet))

/-- § 72a Abs 2: Fangvorrichtungen, die Wildtiere töten sollen, sind verboten, außer mit Anordnung oder Bewilligung durch Bescheid.
    `none` vor dem 16. Oktober 2019.
    @key 10000930/p72a/abs2 -/
def toetendeFalleVerboten (d : Datum) (bescheid : Bool) : Option Bool :=
  if ¬ Datum.le ⟨2019, 10, 16⟩ d then none else some (!bescheid)

/-- § 72a Abs 4 Satz 5: Aus Fallen mit elektronischem Fangmeldesystem sind Tiere unverzüglich zu entnehmen. `stunden` seit der
    Fangmeldung; ohne Verzug ja, sonst offen, nach mehr als 24 Stunden jedenfalls nein. `none` vor dem 16. Oktober 2019.
    @key 10000930/p72a/abs4 -/
def entnahmeRechtzeitig (d : Datum) (stunden : Nat) : Option Wertung :=
  if ¬ Datum.le ⟨2019, 10, 16⟩ d then none else some (if stunden = 0 then ja else if stunden ≤ 24 then offen else nein)

/-- § 72a Abs 4: Ist die Falle rechtzeitig überprüft (längstens 24 Stunden seit der letzten Überprüfung)? `none` vor dem 16. Oktober 2019.
    @key 10000930/p72a/abs4 -/
def falleRechtzeitigGeprueft (d : Datum) (stundenSeitPruefung : Nat) : Option Bool :=
  if ¬ Datum.le ⟨2019, 10, 16⟩ d then none else some (decide (stundenSeitPruefung ≤ 24))

/-! ## Sätze -/

/-- Am 1. Juli 2026: Nachtzeit beginnt nach 60 Minuten. -/
theorem nacht_grenze_sbg :
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 59 300 = some nein ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 60 300 = some offen ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 61 300 = some ja ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 300 59 = some nein ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, false, true, true⟩ 300 300 = some nein ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, false, true, false⟩ 300 300 = some ja ∧
    nachtjagdVerboten ⟨2025, 12, 31⟩ ⟨true, true, false, true⟩ 300 300 = none := by decide

theorem magazin_grenze :
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.halbautomat 2 ja) = some nein ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.halbautomat 2 offen) = some offen ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.halbautomat 2 nein) = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.halbautomat 3 ja) = some ja := by decide

theorem faustfeuer_nur_fangschuss (z : Ziel) :
    waffeVerboten ⟨2026, 7, 1⟩ z (.faustfeuer true) = some nein ∧ waffeVerboten ⟨2026, 7, 1⟩ z (.faustfeuer false) = some ja := by
  constructor <;> rfl

theorem waffen_beispiele :
    waffeVerboten ⟨2026, 7, 1⟩ ⟨false, false, true, true⟩ .nachtzielhilfe = some nein ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ .nachtzielhilfe = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨false, false, true, false⟩ .nachtzielhilfe = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.schalldaempfer true) = some nein ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.schalldaempfer false) = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ .armbrust = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ .waffg17Verboten = some ja ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.sonstige offen) = some offen ∧
    waffeVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ (.sonstige ja) = some nein := by decide

theorem schrot_und_radius :
    schussVerboten ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ true ja = some ja ∧
    schussVerboten ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ false ja = some nein ∧
    schussVerboten ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ false offen = some offen ∧
    schussVerboten ⟨2026, 7, 1⟩ ⟨false, false, false, true⟩ true nein = some nein ∧
    fuetterungsVerbot ⟨2026, 1, 15⟩ ⟨true, true, false, true⟩ true 200 = some true ∧
    fuetterungsVerbot ⟨2026, 1, 15⟩ ⟨true, true, false, true⟩ true 201 = some false ∧
    fuetterungsVerbot ⟨2026, 1, 15⟩ ⟨true, false, false, true⟩ true 50 = some false ∧
    fuetterungsVerbot ⟨2026, 1, 15⟩ ⟨true, true, false, true⟩ false 50 = some false := by decide

theorem methoden_beispiele :
    methodeVerboten ⟨2026, 7, 1⟩ false (.lockgeraet true) = some false ∧ methodeVerboten ⟨2026, 7, 1⟩ false (.lockgeraet false) = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ true .blendung = some false ∧ methodeVerboten ⟨2026, 7, 1⟩ true .fahrzeug = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ false .netzNichtSelektiv = some true := by decide

theorem treibjagd_beispiele :
    treibjagdVerboten ⟨2026, 11, 1⟩ true true nein = some ja ∧ treibjagdVerboten ⟨2026, 11, 1⟩ true true ja = some nein ∧
    treibjagdVerboten ⟨2026, 11, 1⟩ true false nein = some nein ∧ treibjagdVerboten ⟨2026, 11, 1⟩ false true nein = some nein := by decide

/-- Geboren am 1. November 2012: vor dem 14. Geburtstag nein, ab dem 14. offen, ab dem 15. nach Einsicht und Aufsicht. -/
theorem treiber_grenze :
    treiberZulaessig ⟨2026, 10, 31⟩ ⟨2012, 11, 1⟩ ja true = some nein ∧
    treiberZulaessig ⟨2026, 11, 1⟩ ⟨2012, 11, 1⟩ ja true = some offen ∧
    treiberZulaessig ⟨2027, 11, 1⟩ ⟨2012, 11, 1⟩ ja true = some ja ∧
    treiberZulaessig ⟨2027, 11, 1⟩ ⟨2012, 11, 1⟩ ja false = some nein ∧
    treiberZulaessig ⟨2027, 11, 1⟩ ⟨2012, 11, 1⟩ nein true = some nein ∧
    treiberZulaessig ⟨2030, 11, 1⟩ ⟨2012, 11, 1⟩ nein false = none := by decide +kernel

theorem bewilligung_hebt_auf :
    mitBewilligung .e true nein (nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 300 300) = some nein ∧
    mitBewilligung .e false nein (nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, true, false, true⟩ 300 300) = some ja ∧
    mitBewilligung .b true nein (schussVerboten ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ true ja) = some ja := by decide

theorem falle_zustand :
    falleZulaessig ⟨2026, 7, 1⟩ ja nein false = some nein ∧ falleZulaessig ⟨2026, 7, 1⟩ ja nein true = some ja ∧
    falleZulaessig ⟨2026, 7, 1⟩ nein ja true = some nein ∧ falleZulaessig ⟨2026, 7, 1⟩ ja offen false = some offen := by decide

theorem entnahme_grenze_sbg :
    entnahmeRechtzeitig ⟨2026, 7, 1⟩ 0 = some ja ∧ entnahmeRechtzeitig ⟨2026, 7, 1⟩ 24 = some offen ∧
    entnahmeRechtzeitig ⟨2026, 7, 1⟩ 25 = some nein := by decide

theorem fallen_beispiele :
    falleRechtzeitigGeprueft ⟨2026, 7, 1⟩ 24 = some true ∧ falleRechtzeitigGeprueft ⟨2026, 7, 1⟩ 25 = some false ∧
    toetendeFalleVerboten ⟨2026, 7, 1⟩ false = some true ∧ toetendeFalleVerboten ⟨2026, 7, 1⟩ true = some false := by decide

end AustrianLawLean.SbgJagdG.Verbote
