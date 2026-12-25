import AustrianLawLean.BgldBuG.Ausschank
import AustrianLawLean.Buschenschank.Fristen

/-!
# Burgenländisches Buschenschankgesetz: Herkunft, Zukauf, Ort, Speisen, Änderungsanzeige und Strafen (§§ 2, 3, 4, 7, 8, 10 BgldBuG)

Quelle: RIS, Landesrecht konsolidiert Burgenland, Fassung vom 25. Dezember 2026, Gesetzesnummer 10000132:
§ 2 (`LBG40018228`, seit 6. 10. 2016), § 3 (`LBG40020592`, seit 1. 2. 2019), § 4 (`LBG12002298`, seit 27. 9. 1979),
§ 7 (`LBG40020594`, seit 1. 2. 2019), § 8 (`LBG40020595`, seit 1. 2. 2019), § 10 (`LBG40002039`, seit 1. 1. 2002),
§ 11 (`LBG40020596`).

§ 2 Abs 2: „Die im Abs. 1 bezeichneten Getränke dürfen nur ausgeschenkt werden, wenn deren Rohprodukt im Burgenland
erzeugt worden ist.“
§ 2 Abs 3: „… von der Grenze der Gemeinde der landwirtschaftlichen Hauptbetriebsstätte nicht mehr als 10 km
(Luftlinie) entfernt ist.“
§ 3 Abs 2: „… dürfen im Ausmaß des Ernteausfalls Trauben, maximal jedoch 2 000 kg pro Hektar bewirtschafteter
Weinbaufläche, zugekauft und aus diesen zugekauften Trauben hergestellter Wein ausgeschenkt werden.“
§ 4 Abs 2: „… und vom Standort jedes einzelnen Gastgewerbebetriebes des Ausschankortes mindestens 150 m entfernt
liegen.“
§ 7 Abs 3: „Die Verabreichung von warmen Speisen ist nicht gestattet.“
§ 7 Abs 4: „Es ist dem Buschenschenker verboten, bei Ausübung des Buschenschankes Tanzunterhaltungen sowie Spiele,
mit Ausnahme von erlaubten Kartenspielen, zu veranstalten.“
§ 8 Abs 3: „Nachträgliche Änderungen der gemeldeten Ausschankzeiten sind der Gemeinde spätestens fünf Werktage vor
Beginn des Ausschankes am geänderten Termin anzuzeigen.“
§ 10 Abs 1: „Wer den Bestimmungen der §§ 2, 3, 4, 5, 6, 7 und 8 zuwiderhandelt, begeht eine Verwaltungsübertretung
und ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 360 Euro zu bestrafen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH nach der Norm „BuschenschankG Bgld“ und „BuschenschankG Bgld 1979“, LVwG nach
der Norm „BuschenschankG Bgld 1979“: je 0 Treffer.

## Lesarten

* **„Werktage“ (§ 8 Abs 3, offene Lesart).** Ob der Samstag ein Werktag ist, sagt das Gesetz nicht; er ist Eingabe mit
  der Voreinstellung `.offen`. Sonntage und Feiertage nach dem ARG sind keine Werktage; der Beginntag zählt nicht mit,
  und die Anzeige am fünften Werktag davor ist noch rechtzeitig.
* **Speisen (§ 7 Abs 2).** Das Herkommen verlangt nur der zweite Satz; das Verbot gewerblicher Angebote (dritter Satz)
  gilt für das ganze Angebot (`speise_saetze`).
* **Entfernung bei Teilflächen (§ 2 Abs 3).** Die Eingabe ist der Abstand des nächsten Teils des Grundstücks zur
  Gemeindegrenze; liegt er innerhalb, gilt nach dem zweiten Satz das ganze Grundstück als innerhalb.

## Geltungsbeginn

Jede Funktion mit Stichtag (Tag des Ausschanks, des Zukaufs, der Tat) gibt vor dem Inkrafttreten der oben
genannten Fassung `none`. Frühere Fassungen (vor LGBl. Nr. 68/2016 und 6/2019) sind nicht modelliert. § 11 Abs 3 lässt die
Fassung LGBl. Nr. 6/2019 „mit dem der Kundmachung folgenden Tag“ in Kraft treten.

## Befunde

* **Zukauf nur als Ersatz für den Ausfall.** Zugekauft werden darf höchstens so viel, wie ausgefallen ist, und höchstens
  2 000 kg je Hektar (`zukaufHoechstmengeKg_le`).

## Nicht modelliert

* § 3 Abs 1 (nur die Personen des § 1), Abs 5 bis 7 (Begriffe) und § 4 Abs 1 (bau-, gesundheits- und
  feuerpolizeiliche Anforderungen, Wertung).
* § 2 Abs 1 Z 2 und 3 (Zusammensetzung von Obstwein und Saft, Gemüse aus heimischem Anbau, Destillate aus eigener
  Erzeugung).
* § 5 (Zeichen und Führungsrecht), § 7 Abs 1 und die einzelnen Waren der Aufzählung in Abs 2 Satz 1 (die Einordnung ist
  Eingabe).
* § 6 Abs 2 (Ausnahmen der Gemeinde) und § 9 (Untersagung, siehe `BgldBuG.Ausschank`).
* § 11 (Schlussbestimmungen) außer dem Inkrafttreten.
* Das Verhältnis der Buschenschank zur Gewerbeordnung 1994 (§ 111 Abs 2 Z 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 7, 8, 10 Bgld BuG | `zukaufHoechstmengeKg_le`, `aenderungsanzeige_grenzen`

namespace AustrianLawLean.BgldBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Buschenschank

/-! ## Herkunft des Rohprodukts (§ 2 Abs 2 und 3) -/

/-- Wo das Rohprodukt gewachsen ist. -/
structure Herkunft where
  /-- Im Burgenland erzeugt. -/
  imBurgenland : Bool
  /-- Innerhalb des Bundesgebietes erzeugt. -/
  inOesterreich : Bool
  /-- Von einer im Burgenland gelegenen landwirtschaftlichen Hauptbetriebsstätte aus bewirtschaftet. -/
  vonBgldHauptbetrieb : Bool
  /-- Luftlinie in Metern von der Grenze der Gemeinde der Hauptbetriebsstätte (nächster Teil des Grundstücks). -/
  entfernungMeter : Nat
  deriving Repr, DecidableEq

/-- § 2 Abs 2 und 3: Darf das Getränk aus diesem Rohprodukt am `stichtag` ausgeschenkt werden? -/
def herkunftZulaessig (stichtag : Datum) (h : Herkunft) : Option Bool :=
  abFassung ⟨2016, 10, 6⟩ stichtag
    (h.imBurgenland || (h.inOesterreich && h.vonBgldHauptbetrieb && decide (h.entfernungMeter ≤ 10000)))

/-! ## Zukauf nach Ernteausfall (§ 3 Abs 2) -/

/-- § 3 Abs 2: Höchstmenge zugekaufter Trauben in Kilogramm: im Ausmaß des Ausfalls, höchstens 2 000 kg je Hektar, also
    20 kg je Ar. Ohne Elementarereignis 0. Die Fläche steht in Ar, der Ausfall in Kilogramm. -/
def zukaufHoechstmengeKg (stichtag : Datum) (elementarereignis : Bool) (ausfallKg weinbauflaecheAr : Nat) : Option Nat :=
  abFassung ⟨2019, 2, 1⟩ stichtag (if elementarereignis then min ausfallKg (20 * weinbauflaecheAr) else 0)

/-! ## Ort und gemietete Räume (§ 3 Abs 3, § 4 Abs 2) -/

/-- § 3 Abs 3: Der Buschenschank darf in der Gemeinde der Erzeugungsstätte, der Haupt- oder der Nebenbetriebsstätte
    ausgeübt werden. Zu anderen Gemeinden sagt der Satz nichts (‚darf … sowohl … als auch‘), und auch § 1 nennt keinen
    Ort: dort `offen`. -/
def gemeindeZulaessig (stichtag : Datum) (erzeugung haupt neben : Bool) : Option Wertung :=
  abFassung ⟨2019, 2, 1⟩ stichtag (if erzeugung || haupt || neben then .ja else .offen)

/-- Gründe des § 4 Abs 2 für gemietete Räume. -/
structure MietraumLage where
  /-- Die Hauptbetriebsstätte ist eine realgeteilte Liegenschaft, liegt außerhalb des Ortsriedes oder ist im Umbau. -/
  betriebsstaetteUngeeignet : Bool
  /-- Schwere Erkrankung eines Familienmitglieds in häuslicher Pflege. -/
  schwereErkrankung : Bool
  /-- Die Räume sind nur für diesen Zweck gemietet. -/
  nurDafuerGemietet : Bool
  /-- Die Räume entsprechen den bau-, gesundheits- und feuerpolizeilichen Anforderungen. -/
  raeumeEntsprechen : Bool
  /-- Kleinster Abstand zu einem Gastgewerbebetrieb des Ausschankortes in Metern. -/
  abstandGastgewerbeMeter : Nat
  deriving Repr, DecidableEq

/-- § 4 Abs 2: Voraussetzungen, unter denen die Gemeinde die Bewilligung erteilen kann („kann“: kein Anspruch).
    Der Fall der Erkrankung („Dies gilt auch“) verweist auf die Bewilligung mit denselben Bedingungen an die Räume. -/
def mietraumBewilligungMoeglich (stichtag : Datum) (l : MietraumLage) : Option Bool :=
  abFassung ⟨1979, 9, 27⟩ stichtag
    ((l.betriebsstaetteUngeeignet || l.schwereErkrankung) && l.nurDafuerGemietet && l.raeumeEntsprechen &&
      decide (150 ≤ l.abstandGastgewerbeMeter))

/-! ## Speisen und Unterhaltung (§ 7) -/

/-- Wohin eine Speise nach § 7 Abs 2 gehört. Die Einordnung trifft die Aufruferin. -/
inductive Speiseart where
  /-- Im ersten Satz genannt (Schinken, Speck, heimische Wurst- und Käsesorten, Brot, Grammeln, rohes heimisches Obst
      usw.). -/
  | genannt
  /-- Zweiter Satz: selbst zubereitete kalte Speise aus landwirtschaftlichen Produkten oder selbst hergestellte Süßspeise
      nach bäuerlichem Rezept. -/
  | selbstZubereitet
  /-- In keinem der beiden Sätze genannt (etwa Zugekauftes, das der erste Satz nicht aufzählt). -/
  | sonstige
  deriving Repr, DecidableEq

/-- Eine Speise nach § 7 Abs 2 und 3. -/
structure Speise where
  warm : Bool
  art : Speiseart
  /-- Entspricht dem Herkommen in Buschenschenken im Burgenland (nur für den zweiten Satz verlangt). -/
  herkoemmlich : Wertung := .offen
  /-- Das Angebot entspräche dem eines gewerblichen, insbesondere gastgewerblichen Betriebs oder ließe ihn annehmen. -/
  wieGewerbe : Wertung := .offen
  deriving Repr, DecidableEq

/-- § 7 Abs 2 und 3: Warme Speisen sind verboten. Die im ersten Satz genannten sind gestattet, selbst zubereitete nur,
    soweit sie dem Herkommen entsprechen; anderes nicht. Das Angebot darf in keinem Fall einem Gewerbebetrieb gleichen
    (dritter Satz). -/
def speiseZulaessig (stichtag : Datum) (s : Speise) : Option Wertung :=
  abFassung ⟨2019, 2, 1⟩ stichtag
    (if s.warm then .nein else
      match s.art with
      | .genannt => Wertung.nicht s.wieGewerbe
      | .selbstZubereitet => Wertung.und s.herkoemmlich (Wertung.nicht s.wieGewerbe)
      | .sonstige => .nein)

/-- Unterhaltung im Buschenschank. -/
inductive Unterhaltung where
  | tanz
  | erlaubtesKartenspiel
  | anderesSpiel
  deriving Repr, DecidableEq

/-- § 7 Abs 4: Tanzunterhaltungen und Spiele sind verboten, ausgenommen erlaubte Kartenspiele. -/
def unterhaltungErlaubt (stichtag : Datum) (u : Unterhaltung) : Option Bool :=
  abFassung ⟨2019, 2, 1⟩ stichtag (u == .erlaubtesKartenspiel)

/-! ## Änderung der Ausschankzeiten (§ 8 Abs 3) -/

/-- Ist der Tag `t` (seit 1. 1. 2000) ein Werktag? Sonntag und ARG-Feiertag nicht; der Samstag (`wochentag` 5) nach
    `samstagIstWerktag`. -/
def werktag (samstagIstWerktag : Bool) (t : Nat) : Bool :=
  let w := (Datum.ofTag t).wochentag
  decide (w ≠ 6) && (decide (w ≠ 5) || samstagIstWerktag) && !(ARG.Feiertage.istFeiertag (Datum.ofTag t))

/-- Der `n`-te Werktag vor dem Tag `t`; `brennstoff` begrenzt die Suche. -/
def werktageZurueck (samstag : Bool) : Nat → Nat → Nat → Nat
  | 0, _, t => t
  | _ + 1, 0, t => t
  | brennstoff + 1, n + 1, t =>
    if werktag samstag (t - 1) then werktageZurueck samstag brennstoff n (t - 1)
    else werktageZurueck samstag brennstoff (n + 1) (t - 1)

/-- § 8 Abs 3: letzter Tag für die Anzeige einer Änderung: der fünfte Werktag vor dem Beginn am geänderten Termin.
    Vor dem Jahr 2000 rechnet der Kalender nicht. -/
def aenderungsanzeigeLetzterTag (samstag : Bool) (beginn : Datum) : Option Datum :=
  if beginn.jahr < 2000 then none
  else some (Datum.ofTag (werktageZurueck samstag 40 5 beginn.toTag))

/-- § 8 Abs 3: Ist die Anzeige am Tag `anzeige` rechtzeitig? `samstagWerktag` entscheidet die offene Lesart; ist sie offen
    und kommen beide Annahmen zu verschiedenen Ergebnissen, ist die Antwort `offen`. -/
def aenderungsanzeigeRechtzeitig (beginn anzeige : Datum) (samstagWerktag : Wertung := .offen) : Option Wertung :=
  match aenderungsanzeigeLetzterTag true beginn, aenderungsanzeigeLetzterTag false beginn with
  | some mit, some ohne =>
    abFassung ⟨2019, 2, 1⟩ beginn
      (let a := Wertung.ofBool (Datum.le anzeige mit)
       let b := Wertung.ofBool (Datum.le anzeige ohne)
       match samstagWerktag with
       | .ja => a
       | .nein => b
       | .offen => if a = b then a else .offen)
  | _, _ => none

/-! ## Strafen (§ 10) -/

/-- Höchststrafe des § 10 Abs 1 in Cent. -/
def hoechststrafeCent : Nat := 36000

/-- § 10 Abs 1: Ist am `tattag` eine Geldstrafe von `cent` für eine Übertretung zulässig, die eine Bestimmung der
    §§ 2 bis 8 verletzt? Für andere Paragraphen sagt § 10 nichts (`none`). -/
def geldstrafeZulaessig (tattag : Datum) (paragraph cent : Nat) : Option Bool :=
  if 2 ≤ paragraph ∧ paragraph ≤ 8 then abFassung ⟨2002, 1, 1⟩ tattag (decide (cent ≤ hoechststrafeCent))
  else none

/-- § 10 Abs 2: Die Bezirksverwaltungsbehörde hat zu untersagen, wenn eine Bestrafung nach Abs 1 oder wegen unbefugten
    Gastgewerbes vorliegt und Wiederholungsgefahr zu erkennen ist. Ohne Bestrafung ist die Antwort `nein` (nach diesem
    Absatz; § 9 Abs 2 bleibt unberührt). -/
def untersagungNachStrafeGeboten (stichtag : Datum) (bestraft : Bool) (wiederholungsgefahr : Wertung := .offen) :
    Option Wertung :=
  abFassung ⟨2002, 1, 1⟩ stichtag (Wertung.und (Wertung.ofBool bestraft) wiederholungsgefahr)

/-- § 10 Abs 2 dritter Satz: Ein kalendermäßig bemessener Untersagungszeitraum darf zwei Jahre (24 Monate) nicht
    übersteigen. -/
def untersagungsdauerZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  abFassung ⟨2002, 1, 1⟩ stichtag (decide (monate ≤ 24))

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 2: Die Höchstmenge übersteigt weder den Ausfall noch 20 kg je Ar. -/
theorem zukaufHoechstmengeKg_le (s : Datum) (e : Bool) (a f m : Nat) (h : zukaufHoechstmengeKg s e a f = some m) :
    m ≤ a ∧ m ≤ 20 * f := by
  unfold zukaufHoechstmengeKg abFassung at h
  split at h
  · cases h
    split <;> omega
  · cases h

/-- Beispiel zum Satz: 3 000 kg Ausfall auf einem Hektar (100 Ar) erlauben höchstens 2 000 kg. -/
example : zukaufHoechstmengeKg ⟨2026, 9, 1⟩ true 3000 100 = some 2000 ∧
    zukaufHoechstmengeKg ⟨2026, 9, 1⟩ true 1500 100 = some 1500 ∧
    zukaufHoechstmengeKg ⟨2026, 9, 1⟩ false 1500 100 = some 0 ∧
    zukaufHoechstmengeKg ⟨2019, 1, 31⟩ true 1500 100 = none := by decide

/-- § 2 Abs 3: 10 000 m reichen, 10 001 m nicht; Grundstücke außerhalb Österreichs zählen nicht. -/
theorem herkunft_grenze_bgld : herkunftZulaessig ⟨2026, 6, 1⟩ ⟨false, true, true, 10000⟩ = some true ∧
    herkunftZulaessig ⟨2026, 6, 1⟩ ⟨false, true, true, 10001⟩ = some false ∧
    herkunftZulaessig ⟨2026, 6, 1⟩ ⟨false, false, true, 500⟩ = some false ∧
    herkunftZulaessig ⟨2026, 6, 1⟩ ⟨false, true, false, 500⟩ = some false ∧
    herkunftZulaessig ⟨2026, 6, 1⟩ ⟨true, true, false, 90000⟩ = some true ∧
    herkunftZulaessig ⟨2016, 10, 5⟩ ⟨true, true, false, 0⟩ = none := by decide

/-- § 4 Abs 2: 150 m Abstand reichen, 149 m nicht; ohne Grund und ohne geeignete Räume keine Bewilligung. -/
theorem mietraum_grenze : mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨true, false, true, true, 150⟩ = some true ∧
    mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨true, false, true, true, 149⟩ = some false ∧
    mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨false, true, true, true, 200⟩ = some true ∧
    mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨false, false, true, true, 200⟩ = some false ∧
    mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨true, false, true, false, 200⟩ = some false ∧
    mietraumBewilligungMoeglich ⟨2026, 6, 1⟩ ⟨true, false, false, true, 200⟩ = some false ∧
    gemeindeZulaessig ⟨2026, 6, 1⟩ false false true = some .ja ∧
    gemeindeZulaessig ⟨2026, 6, 1⟩ false false false = some .offen ∧
    gemeindeZulaessig ⟨2019, 1, 31⟩ true true true = none := by decide

/-- § 7 Abs 3: Eine warme Speise ist immer verboten, auch wenn sie herkömmlich wäre. -/
theorem warm_verboten (a : Speiseart) (h w : Wertung) :
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨true, a, h, w⟩ = some .nein := by
  cases a <;> cases h <;> cases w <;> rfl

/-- § 7 Abs 2: Das Herkommen zählt nur für selbst Zubereitetes: Ein Käsebrot ist auch ohne Herkommen gestattet, eine
    selbst gemachte Speise ohne Herkommen nicht, eine nicht genannte nie. -/
theorem speise_saetze :
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .genannt, .nein, .nein⟩ = some .ja ∧
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .selbstZubereitet, .nein, .nein⟩ = some .nein ∧
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .selbstZubereitet, .ja, .nein⟩ = some .ja ∧
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .selbstZubereitet, .offen, .nein⟩ = some .offen ∧
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .sonstige, .ja, .nein⟩ = some .nein ∧
    speiseZulaessig ⟨2026, 6, 1⟩ ⟨false, .genannt, .ja, .ja⟩ = some .nein := by decide

/-- Beispiele zu § 7 Abs 4: Kartenspiel ja, Tanz und andere Spiele nein. -/
example : unterhaltungErlaubt ⟨2026, 6, 1⟩ .erlaubtesKartenspiel = some true ∧
    unterhaltungErlaubt ⟨2026, 6, 1⟩ .tanz = some false ∧
    unterhaltungErlaubt ⟨2026, 6, 1⟩ .anderesSpiel = some false ∧
    unterhaltungErlaubt ⟨2019, 1, 31⟩ .tanz = none := by decide

/-- § 8 Abs 3: Beginn Montag, 15. Juni 2026. Ohne Samstag ist der fünfte Werktag davor Montag, der 8. Juni, mit Samstag
    Dienstag, der 9. Juni. Am 8. ist die Anzeige rechtzeitig, am 9. offen, am 10. verspätet. -/
theorem aenderungsanzeige_grenzen :
    aenderungsanzeigeLetzterTag false ⟨2026, 6, 15⟩ = some ⟨2026, 6, 8⟩ ∧
    aenderungsanzeigeLetzterTag true ⟨2026, 6, 15⟩ = some ⟨2026, 6, 9⟩ ∧
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 8⟩ = some .ja ∧
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ = some .offen ∧
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 10⟩ = some .nein ∧
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ .ja = some .ja ∧
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ .nein = some .nein ∧
    aenderungsanzeigeRechtzeitig ⟨2019, 1, 31⟩ ⟨2019, 1, 1⟩ = none := by decide +kernel

/-- Beispiel: Feiertage zählen nicht: vor dem 9. Juni 2026 liegt Fronleichnam (4. Juni). -/
theorem aenderungsanzeige_feiertag :
    aenderungsanzeigeLetzterTag false ⟨2026, 6, 9⟩ = some ⟨2026, 6, 1⟩ := by decide +kernel

/-- § 10: 360 Euro sind zulässig, 360,01 nicht; § 9 und § 11 sind keine Tatbestände des Abs 1; vor 2002 `none`. -/
theorem strafe_grenze_bgld : geldstrafeZulaessig ⟨2026, 6, 1⟩ 7 36000 = some true ∧
    geldstrafeZulaessig ⟨2026, 6, 1⟩ 7 36001 = some false ∧
    geldstrafeZulaessig ⟨2026, 6, 1⟩ 2 1 = some true ∧ geldstrafeZulaessig ⟨2026, 6, 1⟩ 8 1 = some true ∧
    geldstrafeZulaessig ⟨2026, 6, 1⟩ 9 1 = none ∧ geldstrafeZulaessig ⟨2026, 6, 1⟩ 1 1 = none ∧
    geldstrafeZulaessig ⟨2001, 12, 31⟩ 7 100 = none := by decide

/-- § 10 Abs 2: Ohne Bestrafung keine Untersagungspflicht, 24 Monate zulässig, 25 nicht. -/
theorem untersagung_grenzen_bgld : untersagungNachStrafeGeboten ⟨2026, 6, 1⟩ false .ja = some .nein ∧
    untersagungNachStrafeGeboten ⟨2026, 6, 1⟩ true .ja = some .ja ∧
    untersagungNachStrafeGeboten ⟨2026, 6, 1⟩ true .offen = some .offen ∧
    untersagungNachStrafeGeboten ⟨2026, 6, 1⟩ true .nein = some .nein ∧
    untersagungNachStrafeGeboten ⟨2001, 12, 31⟩ true .ja = none ∧
    untersagungsdauerZulaessig ⟨2026, 6, 1⟩ 24 = some true ∧ untersagungsdauerZulaessig ⟨2026, 6, 1⟩ 25 = some false ∧
    untersagungsdauerZulaessig ⟨2001, 12, 31⟩ 1 = none := by decide

/-! Grenztage der Fassungen. -/

example : gemeindeZulaessig ⟨2019, 1, 31⟩ true false false = none ∧
    gemeindeZulaessig ⟨2019, 2, 1⟩ false true false = some .ja ∧
    untersagungNachStrafeGeboten ⟨2001, 12, 31⟩ true .ja = none ∧
    untersagungNachStrafeGeboten ⟨2002, 1, 1⟩ true .ja = some .ja ∧
    untersagungsdauerZulaessig ⟨2001, 12, 31⟩ 24 = none ∧
    untersagungsdauerZulaessig ⟨2002, 1, 1⟩ 24 = some true := by decide

end AustrianLawLean.BgldBuG
