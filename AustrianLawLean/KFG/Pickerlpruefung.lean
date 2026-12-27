import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Pickerl: Welche Fahrzeuge, was mitbringen, Weiterfahren mit Mängeln (§ 57a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 57a (`NOR40279590`).

* **Wann** ein Fahrzeug zum Pickerl muss, rechnet `KFG.Begutachtung`. Hier geht es darum, welche Fahrzeuge ein Pickerl brauchen und wie die Prüfung ausgeht. Diese Absätze ändern sich am 19. Mai 2027 nicht.
* **Schwerer Mangel:** Es gibt kein neues Pickerl. Das Fahrzeug darf noch höchstens zwei Monate fahren, aber nicht länger, als das alte Pickerl gilt.
* **Gefahr im Verzug:** Hier gibt es die zwei Monate nicht. Die Erlaubnis nennt nur schwere Mängel.
* **Pickerl unlesbar oder weg:** Ein Ersatz geht ohne neue Prüfung, solange die nächste noch nicht fällig ist.
* **Nur im Auto liegen haben** genügt nicht. Das Pickerl muss angebracht sein.
* **Seit wann:** § 57a gilt in dieser Fassung seit 30. Juli 2026. Die zwei Monate bei einem schweren Mangel (Abs 5a) gibt es seit 20. Mai 2018. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §57a` mit Abs 1, 4, 5 und 5a beim VwGH, § 57a beim OGH und VfGH, nur Rechtssätze): VwGH 8, 2, 6 und 0 Treffer, OGH 11, VfGH 0.

* **VwGH 2485/77, 26. 6. 1978** (`ECLI:AT:VWGH:1978:1977002485.X01`): Wer nicht zur Begutachtung geht, ist »nur dann strafbar, wenn eine Verwendung des Kraftfahrzeuges auf Straßen mit öffentlichem Verkehr gegeben ist«.
* **VwGH 92/03/0099, 27. 10. 1993** (`ECLI:AT:VWGH:1993:1992030099.X01`): »Es reicht nicht aus, wenn der Besch bloß "im Besitz" einer gültigen Begutachtungsplakette ist«.
* **VwGH 93/03/0219, 16. 2. 1994** (`ECLI:AT:VWGH:1994:1993030219.X01`): § 36 lit e »richtet sich gegen den jeweiligen "Verwender"«. Wem das Auto gehört, ist gleichgültig.
* **OGH 1 Ob 3/90, 4. 4. 1990** (RIS-Justiz `RS0065474`): Die Werkstatt ist zur Abnahme von Kennzeichen und Zulassungsschein nach § 57 Abs 8 »weder berechtigt noch verpflichtet«.

## Zweifel

* **Zwei Monate und Nachfrist:** Das Gesetz lässt das Fahren nicht über die „auf der bisherigen Plakette angegebenen Frist“ hinaus zu. Ob die vier Monate Nachfrist, die bis 18. Mai 2027 für viele Fahrzeuge gelten, dazugehören, ist nicht entschieden. Das Modell sagt für diese Zeit `offen`.
* **Gefahr im Verzug:** Das KFG sagt nicht ausdrücklich, dass ein solches Auto stehen bleiben muss. Nach § 10 Abs 2 Z 4 der Prüf- und Begutachtungsstellenverordnung ist der Mangel umgehend zu beheben. Das Modell verneint das Weiterfahren, weil § 57a Abs 5a nur schwere Mängel nennt und § 102 Abs 1 vom Lenker ein Fahrzeug verlangt, das den Vorschriften entspricht.
* **Frühjahr 2020:** Fristen, die damals liefen, können gehemmt gewesen sein (§ 132a, `KFG.Fristenhemmung`). Das Ergebnis ist dann `offen` statt `nein`.
* **Leichte Mängel** kommen nur in dieser Verordnung vor (§ 10 Abs 2 Z 2). Mit ihnen gibt es das Pickerl.

## Nicht modelliert

* @nicht-modelliert 10011384/p57a/abs1/s1/satz1: Technischer Umfang der Prüfung, Lärmmessung.
* @nicht-modelliert 10011384/p57a/abs1a/satz3: Zustimmung zum Auslesen von Fahrzeugdaten.
* @nicht-modelliert 10011384/p57a/abs3: Zeitpunkte und Fenster, gerechnet in `KFG.Begutachtung`.
* @nicht-modelliert 10011384/p57a/abs4: Gutachten auf dem Formblatt; der Vorführende bekommt eine Ausfertigung.
* @nicht-modelliert 10011384/p57a/abs5/satz2: Wo das Pickerl klebt.
* @nicht-modelliert 10011384/p57a/abs5/satz3: Vermerk im Gutachten.
* @nicht-modelliert 10011384/p57a/abs6/satz2: Wo das Pickerl klebt.
* @nicht-modelliert 10011384/p57a/abs8: Verordnung über Durchführung und Aussehen.
* @nicht-modelliert 10011384/p57a/abs9/satz4: Anmerkung des RIS, dass Abs 10 aufgehoben ist.
* Prüfstellen und Hersteller der Plaketten: `KFG.Pruefstellen`. Datenbank: `KFG.Plakettendatenbank`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 57a Abs 1 bis 1b, 5, 5a, 6 und 9 KFG: welche Fahrzeuge ein Pickerl brauchen, Unterlagen, Weiterfahren mit schwerem Mangel, Ersatzpickerl | `weiterfahren_zwei_monate`, `weiterfahren_nie_laenger_als_pickerl`, `pickerl_pflicht_grenzen`, `ersatzpickerl_ohne_pruefung`

namespace AustrianLawLean.KFG.Pickerlpruefung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Welche Fahrzeuge (§ 57a Abs 1 und 1b) -/

/-- Fahrzeugart, soweit § 57a Abs 1 sie unterscheidet. -/
inductive Art where
  /-- Anhänger; bei `kmh` zählt, wie schnell mit ihm gefahren werden darf. -/
  | anhaenger
  | zugmaschine
  /-- Selbstfahrende Arbeitsmaschine oder Transportkarren. -/
  | arbeitsmaschine
  | motorkarren
  /-- Pkw, Motorrad, Moped, Lkw, Bus und andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein zugelassenes Fahrzeug. -/
structure Fahrzeug where
  art : Art
  /-- Bauartgeschwindigkeit in km/h, beim Anhänger die erlaubte Geschwindigkeit. -/
  kmh : Nat
  /-- Höchstes zulässiges Gesamtgewicht in kg. -/
  gesamtgewichtKg : Nat
  historisch : Bool
  deriving DecidableEq, Repr

/-- § 57a Abs 1 Z 1 bis 4: Ist das Fahrzeug langsam genug, um ohne Pickerl auszukommen?
    * @key 10011384/p57a/abs1/z1
    * @key 10011384/p57a/abs1/z2
    * @key 10011384/p57a/abs1/z3
    * @key 10011384/p57a/abs1/z4 -/
def zuLangsam (f : Fahrzeug) : Bool :=
  match f.art with
  | .anhaenger | .zugmaschine | .motorkarren => f.kmh ≤ 25
  | .arbeitsmaschine => f.kmh ≤ 30
  | .sonstiges => false

/-- Wer die Begutachtung macht. -/
inductive Pruefer where
  /-- Eine ermächtigte Stelle: Werkstatt, Verein, Ziviltechniker oder Ingenieurbüro. -/
  | ermaechtigteStelle
  /-- Bund, Land, große Gemeinde oder ihr Unternehmen mit eigenem Personal und eigenen Einrichtungen. -/
  | selbst
  | niemand
  deriving DecidableEq, Repr

/-- § 57a Abs 1 und 1b: Wer muss begutachten? `darfSelbst`: Das Fahrzeug gehört einer Körperschaft oder einem Unternehmen nach Abs 1b mit eigenem geeignetem Personal und Einrichtungen. Ein Pickerl braucht es auch dann.
    * @key 10011384/p57a/abs1/satz1
    * @key 10011384/p57a/abs1b/satz1
    * @key 10011384/p57a/abs1b/satz2 -/
def pruefer (f : Fahrzeug) (darfSelbst : Bool) : Pruefer :=
  if zuLangsam f then .niemand else if darfSelbst then .selbst else .ermaechtigteStelle

/-- § 57a Abs 1 Satz 2: Wird auch geprüft, ob das Fahrzeug den Vorschriften und der Genehmigung entspricht? Nur über 3 500 kg und bei historischen Fahrzeugen.
    * @key 10011384/p57a/abs1/s1/satz2 -/
def auchVorschriften (f : Fahrzeug) : Bool := decide (3500 < f.gesamtgewichtKg) || f.historisch

/-- Was der Zulassungsbesitzer mitbringt. -/
inductive Mitzubringen where
  | zulassungsschein
  /-- Typenschein, Einzelgenehmigungsbescheid oder Datenauszug. -/
  | genehmigungsdokument
  /-- Aufzeichnungen über die Fahrten mit dem historischen Fahrzeug. -/
  | fahrtenaufzeichnungen
  deriving DecidableEq, Repr

/-- § 57a Abs 1 Satz 3, Abs 1a: Unterlagen für das Pickerl. `zweifel`: Die Prüfstelle zweifelt am genehmigten Zustand und verlangt das Dokument. Das Fahrzeug muss gereinigt sein.
    * @key 10011384/p57a/abs1/s1/satz3
    * @key 10011384/p57a/abs1a/satz1
    * @key 10011384/p57a/abs1a/satz2
    * @key 10011384/p57a/abs1a/satz4
    * @key 10011384/p57a/abs1a/satz5 -/
def unterlagen (f : Fahrzeug) (zweifel : Bool) : List Mitzubringen :=
  [.zulassungsschein] ++ (if auchVorschriften f || zweifel then [.genehmigungsdokument] else []) ++ (if f.historisch then [.fahrtenaufzeichnungen] else [])

/-! ### Ergebnis (§ 57a Abs 5 und 5a) -/

/-- Was die Prüfung ergibt. -/
inductive Ergebnis where
  /-- Verkehrs- und betriebssicher, höchstens leichte Mängel. -/
  | entspricht
  /-- Mindestens ein schwerer Mangel. -/
  | schwererMangel
  | gefahrImVerzug
  /-- Technisch in Ordnung, aber nicht wie genehmigt. Zählt nur, wo auch die Vorschriften geprüft werden. -/
  | nichtVorschriftsmaessig
  deriving DecidableEq, Repr

/-- § 57a Abs 5 Satz 1, Abs 5a Satz 1: Gibt es das Pickerl?
    * @key 10011384/p57a/abs5/satz1
    * @key 10011384/p57a/abs5a/satz1 -/
def pickerl (f : Fahrzeug) : Ergebnis → Bool
  | .entspricht => true
  | .schwererMangel | .gefahrImVerzug => false
  | .nichtVorschriftsmaessig => !auchVorschriften f

/-- § 57a Abs 5a Satz 2 und 3: Darf das Fahrzeug nach einer Prüfung ohne Pickerl am Tag `heute` noch fahren? `altBis`: letzter Tag des Monats, der auf dem alten Pickerl gelocht ist. `nachfristBis`: letzter Tag einer Nachfrist, sonst gleich `altBis`. Zu den anderen Ergebnissen sagt Abs 5a nichts (`offen`). `none`: vor der Prüfung oder bei einer Prüfung vor dem 20. Mai 2018, als es Abs 5a noch nicht gab.
    * @key 10011384/p57a/abs5a/satz2
    * @key 10011384/p57a/abs5a/satz3 -/
def weiterfahren (e : Ergebnis) (pruefung altBis nachfristBis heute : Datum) : Option Wertung :=
  if Datum.lt heute pruefung || Datum.lt pruefung ⟨2018, 5, 20⟩ then none else some <| match e with
    | .schwererMangel =>
      Fristenhemmung.mitHemmung pruefung (pruefung.plusMonate 2) heute (if !Datum.le heute (pruefung.plusMonate 2) then .nein
      else if Datum.le heute altBis then .ja
      else if Datum.le heute nachfristBis then .offen else .nein)
    | .gefahrImVerzug => .nein
    | .entspricht | .nichtVorschriftsmaessig => .offen

/-! ### Pickerl ohne Prüfung (§ 57a Abs 5 Satz 4, Abs 6, 7d und 9) -/

/-- § 57a Abs 5 Satz 4, Abs 6 Satz 1: Bekommt der Zulassungsbesitzer ein Pickerl ohne neue Prüfung? `brauchtEines`: keines da, unlesbar oder neu zugelassen. `nochNichtFaellig`: nachgewiesen. Zu zahlen sind nur die Selbstkosten der Plakette (Abs 7d).
    * @key 10011384/p57a/abs5/satz4
    * @key 10011384/p57a/abs6/satz1
    * @key 10011384/p57a/abs7d/satz3 -/
def ohnePruefung (brauchtEines nochNichtFaellig : Bool) : Bool := brauchtEines && nochNichtFaellig

/-- § 57a Abs 9: Begutachtung eines nicht zugelassenen Fahrzeugs. -/
inductive Abgemeldet where
  | keineBegutachtung
  /-- Es gibt ein Gutachten, das Pickerl erst nach der Zulassung. -/
  | gutachtenPickerlSpaeter
  | gutachtenUndPickerl
  deriving DecidableEq, Repr

/-- § 57a Abs 9: Pickerl für ein abgemeldetes Fahrzeug, das in Ordnung ist.
    * @key 10011384/p57a/abs9/satz1
    * @key 10011384/p57a/abs9/satz2
    * @key 10011384/p57a/abs9/satz3 -/
def abgemeldet (genehmigungsdokument inzwischenZugelassen : Bool) : Abgemeldet :=
  if !genehmigungsdokument then .keineBegutachtung else if inzwischenZugelassen then .gutachtenUndPickerl else .gutachtenPickerlSpaeter

/-- § 36 lit e mit § 57a Abs 1 (VwGH 2485/77, 92/03/0099): Ist das Fahren oder Parken ohne gültiges Pickerl strafbar? Ohne Verwendung auf öffentlichen Straßen nicht, und auch nicht bei Fahrzeugen, die kein Pickerl brauchen. -/
def strafbar (f : Fahrzeug) (gueltigesAngebracht aufOeffentlicherStrasse : Bool) : Bool := !zuLangsam f && aufOeffentlicherStrasse && !gueltigesAngebracht

/-! ### Sätze -/

/-- Ein gewöhnlicher Pkw. -/
def pkw : Fahrzeug := ⟨.sonstiges, 190, 1900, false⟩

/-- **Zwei Monate:** Ein Pkw fällt am 10. März 2027 mit einem schweren Mangel durch. Gilt das alte Pickerl bis Ende Juni, darf er bis 10. Mai fahren. -/
theorem weiterfahren_zwei_monate :
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 5, 10⟩ = some .ja ∧ weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 5, 11⟩ = some .nein ∧
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 9⟩ = none ∧
    weiterfahren .schwererMangel ⟨2018, 5, 19⟩ ⟨2018, 8, 31⟩ ⟨2018, 8, 31⟩ ⟨2018, 6, 1⟩ = none ∧ weiterfahren .schwererMangel ⟨2018, 5, 20⟩ ⟨2018, 8, 31⟩ ⟨2018, 8, 31⟩ ⟨2018, 6, 1⟩ = some .ja := by decide +kernel

/-- **Altes Pickerl läuft vorher ab:** Ist März gelocht, ist das Fahren nur bis 31. März sicher erlaubt. Für die Nachfrist ist es offen, ohne Nachfrist verboten. -/
theorem weiterfahren_altes_pickerl :
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 7, 31⟩ ⟨2027, 3, 31⟩ = some .ja ∧ weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 7, 31⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 7, 31⟩ ⟨2027, 5, 11⟩ = some .nein ∧ weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = some .nein := by decide +kernel

/-- **Nie länger als das Pickerl:** Mit einem schweren Mangel ist nach Ablauf von Lochung und Nachfrist kein Tag mehr sicher oder möglich, egal wann geprüft wurde (außer im Jahr 2020, siehe Zweifel). -/
theorem weiterfahren_nie_laenger_als_pickerl (p a n h : Datum) (hp : Datum.lt h p = false) (h2018 : Datum.lt p ⟨2018, 5, 20⟩ = false) (ha : Datum.le h a = false) (hn : Datum.le h n = false)
    (h2020 : Fristenhemmung.vielleichtGehemmt p (p.plusMonate 2) h = false) :
    weiterfahren .schwererMangel p a n h = some .nein := by
  simp [weiterfahren, hp, h2018, ha, hn, Fristenhemmung.mitHemmung, h2020]

/-- **Andere Ergebnisse und 2020:** Zu einem Fahrzeug in Ordnung oder ohne passende Genehmigung sagt Abs 5a nichts. Eine Frist, die im April 2020 endete, kann gehemmt gewesen sein. -/
theorem weiterfahren_offen :
    weiterfahren .entspricht ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 11⟩ = some .offen ∧ weiterfahren .nichtVorschriftsmaessig ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 11⟩ = some .offen ∧
    weiterfahren .schwererMangel ⟨2020, 2, 10⟩ ⟨2020, 6, 30⟩ ⟨2020, 6, 30⟩ ⟨2020, 4, 11⟩ = some .offen ∧ weiterfahren .schwererMangel ⟨2020, 1, 10⟩ ⟨2020, 6, 30⟩ ⟨2020, 6, 30⟩ ⟨2020, 4, 11⟩ = some .nein := by decide +kernel

/-- **Gefahr im Verzug:** keine zwei Monate, kein Pickerl. -/
theorem weiterfahren_gefahr_im_verzug (f : Fahrzeug) (p a n h : Datum) (hp : Datum.lt h p = false) (h2018 : Datum.lt p ⟨2018, 5, 20⟩ = false) :
    weiterfahren .gefahrImVerzug p a n h = some .nein ∧ pickerl f .gefahrImVerzug = false := by
  simp [weiterfahren, hp, h2018, pickerl]

/-- **Wer kein Pickerl braucht:** Traktoren, Motorkarren und Anhänger bis 25 km/h, Arbeitsmaschinen bis 30 km/h. Pkw, Motorräder und Mopeds brauchen immer eines. -/
theorem pickerl_pflicht_grenzen :
    pruefer ⟨.zugmaschine, 25, 5000, false⟩ false = .niemand ∧ pruefer ⟨.zugmaschine, 26, 5000, false⟩ false = .ermaechtigteStelle ∧ pruefer ⟨.anhaenger, 25, 600, false⟩ false = .niemand ∧
    pruefer ⟨.motorkarren, 25, 900, false⟩ false = .niemand ∧ pruefer ⟨.arbeitsmaschine, 30, 900, false⟩ false = .niemand ∧ pruefer ⟨.arbeitsmaschine, 31, 900, false⟩ false = .ermaechtigteStelle ∧
    pruefer ⟨.sonstiges, 25, 100, false⟩ false = .ermaechtigteStelle ∧ pruefer pkw true = .selbst := by decide

/-- **Unterlagen:** Beim Pkw reicht der Zulassungsschein. Über 3 500 kg kommt das Genehmigungsdokument dazu, beim Oldtimer auch die Fahrtenaufzeichnungen. -/
theorem pickerl_unterlagen :
    unterlagen pkw false = [.zulassungsschein] ∧ unterlagen pkw true = [.zulassungsschein, .genehmigungsdokument] ∧ unterlagen { pkw with gesamtgewichtKg := 3500 } false = [.zulassungsschein] ∧
    unterlagen { pkw with gesamtgewichtKg := 3501 } false = [.zulassungsschein, .genehmigungsdokument] ∧ unterlagen { pkw with historisch := true } false = [.zulassungsschein, .genehmigungsdokument, .fahrtenaufzeichnungen] := by decide

/-- **Umgebautes Auto:** Bis 3 500 kg wird beim Pickerl nur die Sicherheit geprüft. Beim schweren Lkw und beim Oldtimer verhindert auch ein nicht genehmigter Zustand das Pickerl. -/
theorem pickerl_vorschriften :
    pickerl pkw .nichtVorschriftsmaessig = true ∧ pickerl { pkw with gesamtgewichtKg := 7500 } .nichtVorschriftsmaessig = false ∧ pickerl { pkw with historisch := true } .nichtVorschriftsmaessig = false ∧
    (∀ f, pickerl f .entspricht = true) ∧ (∀ f, pickerl f .schwererMangel = false) := by simp [pickerl]; decide

/-- **Ersatz:** Ein unlesbares Pickerl wird ohne Prüfung ersetzt, solange die nächste Begutachtung nicht fällig ist. -/
theorem ersatzpickerl_ohne_pruefung : ohnePruefung true true = true ∧ ohnePruefung true false = false ∧ ohnePruefung false true = false := by decide

/-- **Abgemeldetes Auto:** Es kann mit dem Genehmigungsdokument geprüft werden. Das Pickerl gibt es erst nach der Zulassung. -/
theorem pickerl_abgemeldet : abgemeldet true false = .gutachtenPickerlSpaeter ∧ abgemeldet true true = .gutachtenUndPickerl ∧ abgemeldet false true = .keineBegutachtung := by decide

/-- **Strafbar ist das Fahren und Parken**, nicht das Auto ohne Pickerl in der Garage. Ein Traktor bis 25 km/h braucht keines. -/
theorem ohne_pickerl_strafbar :
    strafbar pkw false true = true ∧ strafbar pkw false false = false ∧ strafbar pkw true true = false ∧ strafbar ⟨.zugmaschine, 25, 5000, false⟩ false true = false ∧ strafbar ⟨.zugmaschine, 26, 5000, false⟩ false true = true := by decide

end AustrianLawLean.KFG.Pickerlpruefung
