import AustrianLawLean.WKlG.Verfahren

/-!
# Wiener Kleingartengesetz 1996: nachträgliche Bewilligung, Zustellung, Stellplatzbewilligung, vorübergehende Nutzung (§§ 4, 7, 8)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 4 (`LWI40013150`, Fassung ab 22. 12. 2018), § 7 (`LWI40001404`, ab 1. 1. 2014),
§ 8 (`LWI40016493`, ab 14. 12. 2023).

## Geltungsbeginn

Die Fristen des § 8 gelten hier für Einreichungen ab dem 14. 12. 2023 (`Verfahren.geltungsbeginn`), § 4
ab 22. 12. 2018, § 7 ab 1. 1. 2014; davor `none`. Die COVID-Unterbrechung (22. 3. bis 30. 4. 2020) betrifft keinen
dieser Zeiträume der modellierten Fassung des § 8.
Die Schlussbestimmung § 25 ist gelesen (Abs 3 betrifft Verfahren, die am 1. Jänner 1997 anhängig waren); Übergangsbestimmungen
in den Änderungsgesetzen (LGBl.) selbst sind nicht gelesen.

Zitate:
* **§ 4 Abs 1:** „Die vorübergehende kleingärtnerische Nutzung ist nur im Bauland oder Verkehrsband und nur über Antrag des
  Magistrats auf Beschluß des Bauausschusses der örtlich zuständigen Bezirksvertretung zulässig.“
* **§ 4 Abs 2 (Satz 1):** „Ein Antrag auf Beschlußfassung über die Zulässigkeit einer vorübergehenden kleingärtnerischen
  Nutzung darf nur gestellt werden, wenn öffentliche Rücksichten einer derartigen Nutzung nicht entgegenstehen.“
* **§ 4 Abs 3:** „Der Beschluß über die Zulässigkeit einer vorübergehenden kleingärtnerischen Nutzung tritt nach zehn Jahren
  außer Kraft. Eine Verlängerung ist zulässig; Abs. 1 und 2 gelten sinngemäß.“
* **§ 7 Abs 3 (Satz 3 bis 5):** „Die Bewilligung erlischt 10 Jahre nach ihrer Erteilung. Fallen die für die Erteilung der
  Bewilligung maßgeblichen persönlichen Verhältnisse vor Ablauf der 10 Jahre weg, ist die Bewilligung zu widerrufen. Der
  Wegfall dieser persönlichen Verhältnisse ist der Behörde schriftlich zur Kenntnis zu bringen.“
* **§ 8 Abs 7:** „Untersagungsbescheide gemäß Abs. 6 gelten auch dann als rechtzeitig zugestellt, wenn sie der Behörde wegen
  Unzustellbarkeit zurückgestellt werden.“
* **§ 8 Abs 8 (Satz 4 und 5):** „Bei nachträglichen Baubewilligungen hat der Bauwerber die Nachbarn von der Einreichung des
  Bauvorhabens bei der Behörde nachweislich in Kenntnis zu setzen; dieser Nachweis ist den Einreichunterlagen anzuschließen.
  Der Lauf der Frist für die Einwendungen beginnt in diesem Fall mit dem Tag, an dem die Nachbarn von der Einreichung des
  Bauvorhabens nachweislich Kenntnis erhalten haben.“

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "KlGG Wr 1996 §8" --gericht Vwgh --text --anzahl 50`, 25. 12. 2026): 48 Rechtssätze,
keiner zu Abs 7 oder zum Beginn der Frist bei nachträglicher Bewilligung. Zu §§ 4 und 7 Abs 3 Satz 3 bis 5: „§4“ ohne
Treffer, „§7“ 7 Treffer, keiner zur Dauer oder zum Widerruf.

## Befunde

* **Unzustellbar heißt nicht verspätet (`unzustellbar_rechtzeitig`):** Scheitert die Zustellung des
  Untersagungsbescheids in der Frist und kommt er als unzustellbar zurück, gilt er als rechtzeitig zugestellt (Lesart: es
  zählt der Tag des Zustellversuchs). Für einen Versuch nach Fristende: `offen`.
* **Wegfall der Verhältnisse beendet die Bewilligung nicht von selbst (`widerruf_noetig`):** Fallen die persönlichen
  Verhältnisse weg, „ist die Bewilligung zu widerrufen“; bis zum Widerruf bleibt sie bestehen.

## Nicht modelliert

* Was ein nachweisliches In-Kenntnis-Setzen ist (§ 8 Abs 8 Satz 4), und ob ohne Nachweis die Frist läuft.
* § 4 Abs 2 Satz 2 (Beispiel für nicht entgegenstehende Rücksichten beim Verkehrsband; nur als Wertung `ruecksichten`),
  die Kundmachung im Amtsblatt (§ 4 Abs 1 Satz 2).
* § 8 Abs 10 Satz 2 (Rechtslage bei Vorlage) steht als Bedingung in den Funktionen mit `stichtag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7 Abs 3, 8 Abs 7 und 8 Wiener Kleingartengesetz 1996 | `unzustellbar_rechtzeitig`, `widerruf_noetig`, `nachbareinwendung_grenzen`

namespace AustrianLawLean.WKlG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (le)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WKlG.Verfahren (einwendungsfristEnde untersagungsfristEnde modelliert zehnJahreInKraft)

/-! ## Nachbarn bei nachträglicher Bewilligung (§ 8 Abs 8 Satz 5) -/

/-- § 8 Abs 8 Satz 1 und 5: Bei einer nachträglichen Bewilligung läuft die Dreimonatsfrist der Nachbarn ab ihrer
    nachweislichen Kenntnis von der Einreichung; erheben können sie Einwendungen „ab Einreichung“ und „bis längstens“ zum
    Fristende, also auch vor der Kenntnis. `ja`/`nein` nach § 33 Abs 2 AVG und Art 5 EuFrÜb übereinstimmend, sonst `offen`.
    `none`: nicht modelliert. `einwendung` ist der Tag des Einlangens, bei Postaufgabe der Tag der Aufgabe (§ 33 Abs 3 AVG). -/
def einwendungNachtraeglich (einreichung kenntnis einwendung : Datum) : Option Wertung :=
  if le einreichung kenntnis then Verfahren.einwendungRechtzeitigW einreichung kenntnis einwendung else none

/-- Grenzen: Kenntnis am 10. 3. 2027, Einwendung bis 10. 6. 2027 (Donnerstag) rechtzeitig, am 11. 6. nicht mehr; eine
    Kenntnis vor der Einreichung ist nicht modelliert. -/
theorem nachbareinwendung_grenzen :
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ = some .ja ∧
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ = some .nein ∧
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = some .ja ∧
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 2, 28⟩ = some .nein ∧
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 9⟩ = none ∧
    einwendungNachtraeglich ⟨2023, 12, 13⟩ ⟨2024, 1, 2⟩ ⟨2024, 2, 1⟩ = none := by decide +kernel

/-- Fällt das Ende auf einen Samstag, rückt es: Kenntnis am 3. 4. 2027, drei Monate enden am Samstag, 3. 7. 2027, also
    Montag, 5. 7. -/
theorem nachtraeglich_wochenende :
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 4, 3⟩ ⟨2027, 7, 5⟩ = some .ja ∧
    einwendungNachtraeglich ⟨2027, 3, 1⟩ ⟨2027, 4, 3⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

/-! ## Unzustellbarer Untersagungsbescheid (§ 8 Abs 7) -/

/-- Wie die Zustellung des Untersagungsbescheids ausging. -/
inductive Zustellung
  /-- Zugestellt am Tag `tag`. -/
  | zugestellt (tag : Datum)
  /-- Zustellversuch am Tag `versuch`, wegen Unzustellbarkeit an die Behörde zurückgestellt. -/
  | unzustellbar (versuch : Datum)

/-- § 8 Abs 6 und 7: Gilt der Bescheid als rechtzeitig zugestellt? Zugestellt: wie `Verfahren.untersagungRechtzeitigW`.
    Unzustellbar zurückgestellt: `ja`, wenn der Zustellversuch innerhalb der Frist lag (**Lesart**: Abs 7 sagt „auch dann
    als rechtzeitig zugestellt“ und nennt keinen Tag; maßgeblich ist hier der Tag des Zustellversuchs, nicht der der
    Absendung oder der Rückkunft); lag er danach, `offen`. -/
def bescheidRechtzeitig (vorlage : Datum) : Zustellung → Option Wertung
  | .zugestellt tag => Verfahren.untersagungRechtzeitigW vorlage tag
  | .unzustellbar versuch =>
    (Verfahren.untersagungRechtzeitigW vorlage versuch).map fun w => if w = .ja then .ja else .offen

/-- **Zustellversuch in der Frist, zurückgestellt: rechtzeitig** (in der Lesart zum maßgeblichen Tag), für jede Vorlage und jeden Tag. -/
theorem unzustellbar_rechtzeitig (vorlage versuch : Datum)
    (h : Verfahren.untersagungRechtzeitigW vorlage versuch = some .ja) :
    bescheidRechtzeitig vorlage (.unzustellbar versuch) = some .ja := by
  simp [bescheidRechtzeitig, h]

/-- Grenzen: Vorlage 15. 3. 2027, Frist bis 15. 6. 2027: Versuch an diesem Tag zurückgestellt `ja`, am 16. 6. `offen`
    (zugestellt am 16. 6. dagegen `nein`). -/
theorem untersagungsbescheid_grenzen :
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 15⟩) = some .ja ∧
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 16⟩) = some .offen ∧
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.zugestellt ⟨2027, 6, 16⟩) = some .nein ∧
    bescheidRechtzeitig ⟨2023, 12, 13⟩ (.unzustellbar ⟨2024, 1, 2⟩) = none := by decide +kernel

/-! ## Stellplatzbewilligung: Dauer und Widerruf (§ 7 Abs 3 Satz 3 und 4) -/

/-- Stand einer Stellplatzbewilligung. -/
inductive Stellplatzstand
  /-- In Kraft. -/
  | inKraft
  /-- In Kraft, aber zu widerrufen. -/
  | zuWiderrufen
  /-- Erloschen (10 Jahre) oder widerrufen. -/
  | beendet
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Satz 3 und 4: `erteilt`: Tag der Erteilung, `weggefallen`: die persönlichen Verhältnisse sind weggefallen,
    `widerrufen`: der Widerruf ist ausgesprochen. Vor der Erteilung und für Erteilungen vor 2014 `none`. **Lesart:** Die
    zehn Jahre enden am gleichnamigen Tag (`Verfahren.zehnJahreInKraft`), ohne Verschiebung: An ihrem Ablauf hängt keine
    Handlung. -/
def stellplatzstand (erteilt stichtag : Datum) (weggefallen widerrufen : Bool) : Option Stellplatzstand :=
  if le ⟨2014, 1, 1⟩ erteilt && le erteilt stichtag then
    some (if widerrufen || !zehnJahreInKraft erteilt stichtag then .beendet
          else if weggefallen then .zuWiderrufen else .inKraft)
  else none

/-- **Ohne Widerruf bleibt die Bewilligung bis zum Ablauf der zehn Jahre,** auch bei weggefallenen Verhältnissen. -/
theorem widerruf_noetig (erteilt s : Datum) (h14 : le ⟨2014, 1, 1⟩ erteilt = true) (h : le erteilt s = true)
    (hz : zehnJahreInKraft erteilt s = true) :
    stellplatzstand erteilt s true false = some .zuWiderrufen := by
  simp [stellplatzstand, h14, h, hz]

example : stellplatzstand ⟨2027, 3, 15⟩ ⟨2030, 1, 1⟩ true false = some .zuWiderrufen :=
  widerruf_noetig _ _ (by decide) (by decide) (by decide +kernel)

theorem stellplatz_grenzen :
    stellplatzstand ⟨2027, 3, 15⟩ ⟨2037, 3, 15⟩ false false = some .inKraft ∧
    stellplatzstand ⟨2027, 3, 15⟩ ⟨2037, 3, 16⟩ false false = some .beendet ∧
    stellplatzstand ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ false true = some .beendet ∧
    stellplatzstand ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ false false = none ∧
    stellplatzstand ⟨2013, 12, 31⟩ ⟨2015, 1, 1⟩ false false = none := by decide +kernel

/-! ## Vorübergehende Nutzung: Beschluss und Verlängerung (§ 4) -/

/-- Antrag auf einen Beschluss oder eine Verlängerung. `baulandOderVerkehrsband`: die Fläche ist so gewidmet;
    `antragDesMagistrats`; `ruecksichten`: steht fest, dass öffentliche Rücksichten nicht entgegenstehen (Wertung). -/
structure Nutzungsantrag where
  baulandOderVerkehrsband : Bool
  antragDesMagistrats : Bool
  ruecksichtenStehenNichtEntgegen : Wertung
  deriving Repr

/-- § 4 Abs 1 bis 3: Sind die Voraussetzungen des Beschlusses (oder der Verlängerung, Abs 1 und 2 sinngemäß) erfüllt? `ja`
    heißt nur, dass der Bauausschuss beschließen darf. -/
def beschlussMoeglich (stichtag : Datum) (a : Nutzungsantrag) : Option Wertung :=
  if le ⟨2018, 12, 22⟩ stichtag then
    some ((Wertung.ofBool (a.baulandOderVerkehrsband && a.antragDesMagistrats)).und a.ruecksichtenStehenNichtEntgegen)
  else none

theorem nutzungsbeschluss_beispiele :
    beschlussMoeglich ⟨2027, 3, 1⟩ ⟨true, true, .ja⟩ = some .ja ∧
    beschlussMoeglich ⟨2027, 3, 1⟩ ⟨true, true, .offen⟩ = some .offen ∧
    beschlussMoeglich ⟨2027, 3, 1⟩ ⟨false, true, .ja⟩ = some .nein ∧
    beschlussMoeglich ⟨2027, 3, 1⟩ ⟨true, false, .offen⟩ = some .nein ∧
    beschlussMoeglich ⟨2018, 12, 21⟩ ⟨true, true, .ja⟩ = none := by decide

end AustrianLawLean.WKlG.Fristen
