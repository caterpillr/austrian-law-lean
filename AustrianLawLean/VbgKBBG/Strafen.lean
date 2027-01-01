import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbgKBBG.Besuchsausnahmen

/-!
# Vorarlberg KBBG § 46 und Kinder- und Jugendhilfegesetz § 47: Verwaltungsübertretungen und Strafrahmen

**Stand 1. Jänner 2027:** § 47 KJH-G gilt in der Fassung des LGBl. Nr. 52/2026 (LVB40045896). Die Übertretung der
Tagesbetreuung ohne Bewilligung (bisher § 47 Abs 1 lit d mit § 30) steht dort nicht mehr, und § 30 KJH-G führt das RIS ab
2027 nicht mehr; sie steht jetzt in § 46 Abs 1 lit e KBBG. `tageselternUebertretung` rechnet beides nach dem Tag.

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0. § 46 Dokumentnummer LVB40043048 (bis 31. Dezember 2026), ab
1. Jänner 2027 LVB40045914 (LGBl. Nr. 52/2026); § 29 LVB40043648, § 24 LVB40043026.

§ 46 Abs 1: „Eine Verwaltungsübertretung begeht, wer a) eine Kinderbildungs- und -betreuungseinrichtung ohne die erforderliche
Betriebsbewilligung nach § 9 oder § 32 Abs. 2 betreibt, b) gegen eine Verpflichtung nach § 14 Abs. 4, § 34 Abs. 3 oder §§ 37
iVm 34 Abs. 3 verstößt, c) als Erziehungsberechtigter gegen eine der Pflichten nach § 24 Abs. 2 zweiter Satz, § 29 Abs. 3,
Abs. 4 erster und dritter Satz oder Abs. 5 erster Satz verstößt, d) einen Modellversuch ohne die erforderliche Bewilligung nach
§ 30 durchführt,“ (bis 2026: „e) einer Verpflichtung zur Ermöglichung der Aufsicht nach § 38 Abs. 3 nicht nachkommt, f)
Anordnungen im Rahmen von Mängelbehebungsbescheiden nach § 40 nicht erfüllt, g) sonstigen in Bescheiden nach diesem Gesetz
enthaltenen Geboten oder Verboten zuwiderhandelt.“; ab 2027 steht davor „e) die Tätigkeit als Tageseltern ohne die
erforderliche Bewilligung nach § 37c ausübt“).

§ 46 Abs 2: „Verwaltungsübertretungen nach Abs. 1, ausgenommen solche nach lit. c, sind von der Bezirkshauptmannschaft mit einer
Geldstrafe bis zu 2.000 Euro zu bestrafen. Verwaltungsübertretungen nach Abs. 1 lit. c sind von der Bezirkshauptmannschaft mit
einer Geldstrafe bis zu 440 Euro zu bestrafen.“

Bis 31. Dezember 2026 braucht die Tagesbetreuung eine Bewilligung nach dem Vorarlberger Kinder- und Jugendhilfegesetz (KJH-G,
Gesetzesnummer 20000417), § 30 (LVB40042985) und § 47 (LVB40042989).

§ 30 Abs 1 KJH-G: „Natürliche Personen, ausgenommen nahe Angehörige und Pflegeeltern, die Kinder unter 14 Jahren für einen Teil
des Tages regelmäßig und gegen Entgelt betreuen, bedürfen einer Bewilligung der Landesregierung.“

§ 47 Abs 1 lit d KJH-G: „ein Kind ohne die erforderliche Bewilligung gemäß § 30 betreut“ oder die Betreuung nach Widerruf
fortsetzt. Abs 2: „von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 2.000 Euro zu bestrafen“, sofern die Tat nicht
gerichtlich strafbar oder nach anderen Verwaltungsstrafbestimmungen strenger bedroht ist. Abs 4: „Der Versuch ist strafbar.“

Ab 1. Jänner 2027 (LGBl. Nr. 52/2026) steht die Bewilligung in § 37c KBBG (LVB40045901); § 1 Abs 2 lit e (LVB40045904) nimmt
die Betreuung durch Verwandte oder Verschwägerte bis zum dritten Grad, Wahleltern und sonst mit Pflege oder Erziehung betraute
Personen aus.

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2023 in Kraft; die Funktion `uebertretung` gibt davor `none`. Die Tageseltern-Ziffer des § 46
gilt erst ab 1. Jänner 2027. `tageselternUebertretung` rechnet vor 2027 nach dem KJH-G in der seit 1. Jänner 2023 geltenden
Fassung, davor `none`.

## Lesarten

* **Nur die genannten Sätze.** § 46 Abs 1 lit c zählt § 29 Abs 4 nur mit dem ersten und dritten Satz, Abs 5 nur mit dem
  ersten: Die Meldung einer Verhinderung (Abs 4 Satz 2), die Vereinbarung über elterliche Mitarbeit (Abs 5 Satz 2) und die
  Meldung ansteckender Krankheiten (Abs 7) sind dort nicht genannt. Ob ein Bescheid (lit g) sie auferlegt, ist Eingabe.
* **Vor dem Betreuungsjahr 2023/24** gelten §§ 14 und 24 noch nicht (§ 47 Abs 3), die darauf gestützten Verstöße sind
  dann keine Übertretung nach diesem Gesetz.
* **Versuch** ist im KBBG nicht genannt (im KJH-G schon).
* **`some false` bei `uebertretung`** heißt nur: nicht nach § 46 KBBG. Andere Gesetze sind damit nicht geprüft; für die
  Tagesbetreuung rechnet `tageselternUebertretung` das KJH-G mit.
* **Verfahren alten Rechts** (§ 47 Abs 3 letzter Satz): Für Betriebsaufnahmeverfahren, die vor dem 11. September 2023
  eingeleitet wurden, gilt statt § 9 das frühere Recht; `uebertretung .ohneBewilligung` prüft das nicht.
* **Tageseltern ab 2027:** Weder § 37c noch ein anderer Satz sagt, ab welchem Alter des Kindes oder ob ohne Entgelt eine
  ‚Tätigkeit als Tageseltern‘ vorliegt. Fehlt eines der Merkmale des § 30 KJH-G, ist die Antwort `offen`.

## Rechtsprechung

Abgefragt am 26.12.2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG: zwei Treffer, beide zu Oberösterreich), Norm
‚Vbg KBBG‘ und Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘ (LVwG, VwGH, Justiz) sowie ‚Kinderbildungs- UND Vorarlberg‘:
keine Entscheidung zu diesem Gesetz.

## Nicht modelliert

* Verjährung (§ 31 VStG), Strafbemessung (§ 19 VStG) und die Voraussetzungen der Verpflichtungen im Einzelnen; `Tat` nennt, was
  geschehen ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 Vbg KBBG und §§ 30, 47 KJH-G: welche Pflichtverstöße strafbar sind, 2.000 Euro und 440 Euro, Tageseltern schon vor 2027 nach dem KJH-G | `uebertretung`, `strafrahmenCent`, `tageselternUebertretung`

namespace AustrianLawLean.VbgKBBG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten (§ 47 Abs 1). -/
def inKraft : Datum := ⟨2023, 1, 1⟩

/-- Fassung LGBl. Nr. 52/2026. -/
def tageselternAb : Datum := ⟨2027, 1, 1⟩

/-- Was jemand getan oder unterlassen hat. -/
inductive Tat where
  /-- Lit a: Betrieb ohne Bewilligung. -/
  | ohneBewilligung
  /-- Lit b: Leitungspflicht in Spielgruppen nach § 34 Abs 3 (auch iVm § 37); § 47 Abs 3 schiebt § 34 nicht auf. -/
  | spielgruppenLeitung
  /-- Lit b: Leitungspflicht nach § 14 Abs 4. -/
  | leitung
  /-- Lit c: Mehrfachanmeldung nicht mitgeteilt (§ 24 Abs 2 Satz 2). -/
  | mehrfachanmeldung
  /-- Lit c: Elterngespräch oder Sprachprüfung versäumt (§ 29 Abs 3). -/
  | elterngespraech
  /-- Lit c: besuchspflichtiges Kind nicht angemeldet oder nicht geschickt (§ 29 Abs 4 Satz 1). -/
  | besuchspflicht
  /-- § 29 Abs 4 Satz 2: Verhinderung nicht unverzüglich gemeldet (nicht in lit c). -/
  | verhinderungNichtGemeldet
  /-- Lit c: Betreuung nicht entsprechend dem geltend gemachten Ausnahmegrund (§ 29 Abs 4 Satz 3). -/
  | ausnahmeBetreuung
  /-- Lit c: Teilnahme an Entwicklungsfeststellung und Förderung nicht gesichert (§ 29 Abs 5 Satz 1). -/
  | entwicklungsfeststellung
  /-- § 29 Abs 5 Satz 2: keine Vereinbarung über elterliche Mitarbeit (nicht in lit c). -/
  | keineMitarbeitsvereinbarung
  /-- § 29 Abs 7: ansteckende Krankheit nicht gemeldet (nicht in lit c). -/
  | krankheitNichtGemeldet
  /-- Lit d: Modellversuch ohne Bewilligung. -/
  | modellversuch
  /-- Lit e (ab 2027): Tageseltern ohne Bewilligung. -/
  | tageseltern
  /-- Aufsicht nicht ermöglicht (§ 38 Abs 3). -/
  | aufsicht
  /-- Mängelbehebungsbescheid nicht erfüllt. -/
  | maengelbescheid
  /-- Sonstiges Gebot oder Verbot eines Bescheids. -/
  | sonstigerBescheid
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Ist die Tat am Tag `stichtag` eine Verwaltungsübertretung nach diesem Gesetz (`some false`: nicht nach § 46,
andere Gesetze nicht geprüft)? Vor 2023 `none`. Die Pflichten aus §§ 14 und 24
gelten erst ab dem Betreuungsjahr 2023/24 (§ 47 Abs 3), jene aus § 34 Abs 3 schon ab 2023. -/
def uebertretung (stichtag : Datum) : Tat → Option Bool :=
  fun t =>
    if Datum.lt stichtag inKraft then none else
    some (match t with
      | .verhinderungNichtGemeldet | .keineMitarbeitsvereinbarung | .krankheitNichtGemeldet => false
      | .tageseltern => Datum.le tageselternAb stichtag
      | .leitung | .mehrfachanmeldung => Datum.le ⟨2023, 9, 11⟩ stichtag
      | _ => true)

/-- Fällt die Tat unter lit c (Erziehungsberechtigte)? -/
def litC : Tat → Bool
  | .mehrfachanmeldung | .elterngespraech | .besuchspflicht | .ausnahmeBetreuung | .entwicklungsfeststellung => true
  | _ => false

/-- § 46 Abs 2: Höchststrafe in Cent, wenn die Tat eine Übertretung ist. Für die drei Verstöße gegen § 29 Abs 4 deckt sich
das mit `VbgKBBG.Besuchsausnahmen.hoechststrafe` (Satz `wie_besuchsausnahmen`). -/
def strafrahmenCent (stichtag : Datum) (t : Tat) : Option Nat :=
  match uebertretung stichtag t with
  | some true => some (if litC t then 44000 else 200000)
  | _ => none

/-! ## Tagesbetreuung ohne Bewilligung: KJH-G bis 2026, KBBG ab 2027 -/

/-- Merkmale der Betreuung eines Kindes ohne Bewilligung. -/
structure Tagesbetreuung where
  /-- Das Kind ist unter 14 Jahren. -/
  unter14 : Bool
  /-- Die Betreuung dauert einen Teil des Tages. -/
  teilDesTages : Bool
  regelmaessig : Bool
  gegenEntgelt : Bool
  /-- Ausgenommener Kreis: bis 2026 nahe Angehörige und Pflegeeltern (§ 30 Abs 1 KJH-G), ab 2027 Verwandte oder
  Verschwägerte bis zum dritten Grad, Wahleltern und sonst mit Pflege oder Erziehung betraute Personen (§ 1 Abs 2 lit e). -/
  ausgenommen : Bool
  deriving DecidableEq, Repr

/-- Alle Merkmale des § 30 Abs 1 KJH-G. -/
def Tagesbetreuung.merkmale (b : Tagesbetreuung) : Bool :=
  b.unter14 && b.teilDesTages && b.regelmaessig && b.gegenEntgelt

/-- § 30 Abs 1 mit § 47 Abs 1 lit d KJH-G bis 2026, § 37c mit § 46 Abs 1 lit e KBBG ab 2027: Ist die Betreuung ohne die
erforderliche Bewilligung eine Verwaltungsübertretung? Ausgenommener Kreis: `nein`. Ab 2027 ohne die Merkmale des § 30 KJH-G:
`offen` (siehe Lesarten). Vor 2023 `none`. -/
def tageselternUebertretung (stichtag : Datum) (b : Tagesbetreuung) : Option Wertung :=
  if Datum.lt stichtag inKraft then none else
  if b.ausgenommen then some .nein else
  if Datum.lt stichtag tageselternAb then some (.ofBool b.merkmale)
  else some (if b.merkmale then .ja else .offen)

/-- Höchststrafe in Cent, wenn die Betreuung sicher eine Übertretung ist (§ 47 Abs 2 KJH-G, § 46 Abs 2 KBBG). -/
def tageselternHoechststrafeCent (stichtag : Datum) (b : Tagesbetreuung) : Option Nat :=
  if tageselternUebertretung stichtag b = some .ja then some 200000 else none

/-- Muster: regelmäßig gegen Entgelt, Kind unter 14, nicht ausgenommen. -/
def musterTagesbetreuung : Tagesbetreuung :=
  { unter14 := true, teilDesTages := true, regelmaessig := true, gegenEntgelt := true, ausgenommen := false }

/-! ## Beispiele und Sätze -/

/-- KJH-G bis 2026, KBBG ab 2027: beide Seiten des Wechsels, ausgenommener Kreis, fehlende Merkmale, vor 2023. -/
theorem vbg_kbbg_tagesbetreuung_beide_gesetze :
    tageselternUebertretung ⟨2026, 12, 31⟩ musterTagesbetreuung = some .ja ∧
    tageselternUebertretung ⟨2027, 1, 1⟩ musterTagesbetreuung = some .ja ∧
    tageselternHoechststrafeCent ⟨2026, 12, 31⟩ musterTagesbetreuung = some 200000 ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with ausgenommen := true } = some .nein ∧
    tageselternUebertretung ⟨2027, 1, 1⟩ { musterTagesbetreuung with ausgenommen := true } = some .nein ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with gegenEntgelt := false } = some .nein ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with unter14 := false } = some .nein ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with regelmaessig := false } = some .nein ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with teilDesTages := false } = some .nein ∧
    tageselternUebertretung ⟨2027, 1, 1⟩ { musterTagesbetreuung with gegenEntgelt := false } = some .offen ∧
    tageselternHoechststrafeCent ⟨2027, 1, 1⟩ { musterTagesbetreuung with gegenEntgelt := false } = none ∧
    tageselternUebertretung ⟨2023, 1, 1⟩ musterTagesbetreuung = some .ja ∧
    tageselternUebertretung ⟨2022, 12, 31⟩ musterTagesbetreuung = none := by decide

/-- Vergleich mit `VbgKBBG.Besuchsausnahmen.hoechststrafe` für die Sätze des § 29 Abs 4, an beiden Seiten von 2023. -/
theorem wie_besuchsausnahmen :
    ∀ s ∈ [(⟨2022, 12, 31⟩ : Datum), ⟨2023, 1, 1⟩, ⟨2026, 9, 1⟩, ⟨2027, 1, 1⟩],
      (strafrahmenCent s .besuchspflicht = (VbgKBBG.Besuchsausnahmen.hoechststrafe s .anmeldungOderBesuch).getD none) ∧
      (strafrahmenCent s .verhinderungNichtGemeldet =
        (VbgKBBG.Besuchsausnahmen.hoechststrafe s .verhinderungNichtBekanntGegeben).getD none) ∧
      (strafrahmenCent s .ausnahmeBetreuung =
        (VbgKBBG.Besuchsausnahmen.hoechststrafe s .betreuungNichtWieAusnahme).getD none) := by decide

/-- § 46 Abs 1 lit c: Von den Pflichten des § 29 ist der Verstoß gegen Abs 4 Satz 1 strafbar, das Versäumnis, eine
Verhinderung zu melden, aber nicht. -/
theorem pflichten_ausserhalb_lit_c :
    uebertretung ⟨2026, 9, 1⟩ .besuchspflicht = some true ∧
    uebertretung ⟨2026, 9, 1⟩ .verhinderungNichtGemeldet = some false ∧
    uebertretung ⟨2026, 9, 1⟩ .keineMitarbeitsvereinbarung = some false ∧
    uebertretung ⟨2026, 9, 1⟩ .krankheitNichtGemeldet = some false := by decide

/-- § 46 Abs 2: 440 Euro für Erziehungsberechtigte, sonst 2.000 Euro; Leitung und Mehrfachanmeldung erst ab 2023/24. -/
theorem strafrahmen_kinderbildung :
    strafrahmenCent ⟨2026, 9, 1⟩ .besuchspflicht = some 44000 ∧
    strafrahmenCent ⟨2026, 9, 1⟩ .ohneBewilligung = some 200000 ∧
    strafrahmenCent ⟨2026, 9, 1⟩ .leitung = some 200000 ∧
    strafrahmenCent ⟨2023, 9, 10⟩ .leitung = none ∧ strafrahmenCent ⟨2023, 3, 1⟩ .spielgruppenLeitung = some 200000 ∧ strafrahmenCent ⟨2023, 9, 11⟩ .leitung = some 200000 ∧
    strafrahmenCent ⟨2023, 9, 10⟩ .mehrfachanmeldung = none ∧
    strafrahmenCent ⟨2026, 9, 1⟩ .verhinderungNichtGemeldet = none ∧
    strafrahmenCent ⟨2022, 12, 31⟩ .ohneBewilligung = none := by decide

/-- Lit e: Tageseltern ohne Bewilligung erst ab 1. Jänner 2027. -/
theorem tageseltern_ab_2027 :
    uebertretung ⟨2026, 12, 31⟩ .tageseltern = some false ∧ uebertretung ⟨2027, 1, 1⟩ .tageseltern = some true ∧
    strafrahmenCent ⟨2027, 1, 1⟩ .tageseltern = some 200000 := by decide

/-- § 46 Abs 2: Der Rahmen ist nie höher als 2.000 Euro. -/
theorem hoechstens_2000 (s : Datum) (t : Tat) (e : Nat) (h : strafrahmenCent s t = some e) : e ≤ 200000 := by
  unfold strafrahmenCent at h
  split at h
  · injection h with h
    subst h
    split <;> omega
  · simp at h

example : (44000 : Nat) ≤ 200000 := hoechstens_2000 ⟨2026, 9, 1⟩ .besuchspflicht 44000 (by decide)

end AustrianLawLean.VbgKBBG.Strafen
