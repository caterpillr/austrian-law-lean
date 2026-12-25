import AustrianLawLean.GenG.Rechnungswesen
import AustrianLawLean.GmbHG.Schlussbestimmungen121

/-!
# Zwangsstrafen und Ordnungsstrafen (§§ 87 und 94o GenG)

Fassung: RIS, Genossenschaftsgesetz (Gesetzesnummer `10001680`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 87 (`NOR40275604`), § 94g (`NOR40173823`), § 94j (`NOR40233216`), § 94o (`NOR40275605`).

* **Pflichten,** die das Firmenbuchgericht erzwingen kann: das Register der Mitglieder führen und herzeigen, Kündigungen eintragen, den Jahresabschluss vorlegen, das Protokollbuch führen und herzeigen, Abschriften geben, in der Liquidation eine Bilanz aufstellen.
* **Zwangsstrafe:** bis zu 3 600 Euro gegen den Vorstand oder die Liquidatoren, auch mehrmals. Ab der dritten kann es bei größeren Genossenschaften mehr sein.
* **Ordnungsstrafe:** bis zu 3 600 Euro, wenn eine Mitteilung oder ein Nachweis falsch war.
* **Für Verstöße bis 31. März 2026** gilt noch der alte § 87: bis zu 3 500 Euro, auch gegen den Aufsichtsrat.

Zum Vergleich mit früher dienen § 87 (`NOR40014547`), in Geltung bis 31. März 2026, und § 22 (`NOR12039221`, `NOR40070230`), in Geltung bis Ende 2006 und bis September 2008.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 87 bis 89 (Justiz, VwGH, VfGH), gelesen als Rechtssätze: kein Rechtssatz zur Höhe oder zu den Voraussetzungen der Strafen nach § 87.

**Materialien** (300 BlgNR XXVIII. GP, Regierungsvorlage zu BGBl. I Nr. 6/2026): Der alte Verweis auf § 22 Abs 3 »lief schon seit dem GenRevRÄG 1997 leer«. Eine Strafe für falsche Angaben erzwingt kein Verhalten und steht deshalb jetzt als Ordnungsstrafe in einem eigenen Absatz.

## Befunde

* **Den Aufsichtsrat trifft § 87 nicht mehr** (`geng_strafe_wer`): Das alte Recht nannte ihn, das neue nennt nur die gesetzlichen Vertreter.
* **Von 2007 bis März 2026 konnte das Gericht den Jahresabschluss nicht nach § 87 erzwingen** (`geng_strafe_alt`): Der alte Text verwies auf § 22 Abs 3, der den Abschluss in dieser Zeit nicht regelte. Für die Jahre davor ist es `offen`.

## Spannungen

### Der Verweis auf die Rechnungslegung vor 2007
**Art:** Materialien

**Wortlaut:** § 22 Abs 3 GenG sagte von 1998 bis 2006 für bestimmte Genossenschaften mit kaufmännischem Betrieb: Es „gelten die Vorschriften des Ersten Abschnitts des Dritten Buches des HGB“ (`NOR12039221`), also Regeln über den Jahresabschluss. Auf diesen Absatz verwies der alte § 87.

**Materialien:** 300 BlgNR XXVIII. GP, zu § 87: Der Verweis »lief schon seit dem GenRevRÄG 1997 leer«.

**Modell:** `strafbar` antwortet beim Jahresabschluss für Verstöße bis Ende 2006 mit `offen` (`geng_strafe_alt`).

## Auslegung

* **§ 87 Abs 1 Satz 2:** Den höheren Rahmen gibt es erst, wenn auch eine weitere Strafe nicht geholfen hat, also ab der dritten. So rechnet auch `GmbHG.Schlussbestimmungen121`.
* **§ 87 alt:** Der Verweis auf § 22 Abs 3 führt seit Oktober 2008 zu den Berichten an den Aufsichtsrat. Ob der alte § 87 sie erfasste, ist `offen`. Davor gab es diese Berichtspflicht nicht.
* **Gesetzliche Vertreter** sind der Vorstand und in der Liquidation die Liquidatoren.

## Zeitlicher Bereich

`strafbar`, `zwangsstrafeErlaubt` und `ordnungsstrafeErlaubt` rechnen ab 1. Jänner 2002 nach dem Tag des Verstoßes. Die Regeln über weitere Strafen und die Veröffentlichung (`weitereStrafe`, `veroeffentlicht`, `ohneAndrohung`) gelten für Verstöße ab 1. April 2026; davor geben sie kein Ergebnis.

## Nicht modelliert

* @nicht-modelliert p94g/t1: Der § 89, eine gerichtliche Strafe für falsche Angaben, galt bis Ende 2015. Seither gilt das Strafgesetzbuch.
* @nicht-modelliert p94j/t1: Aufhebung des § 59 im Jahr 2021.
* Strafen nach dem Unternehmensgesetzbuch für größere Genossenschaften (§ 22 Abs 6a, `GenG.Rechnungswesen`), das Verfahren vor dem Firmenbuchgericht, wohin die alten Strafen flossen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 94g, 94j und 94o GenG (Pflichten, die das Firmenbuchgericht seit April 2026 mit Zwangsstrafen erzwingt; Höhe der ersten und weiteren Strafen nach Größe; Ordnungsstrafe für falsche Mitteilungen; altes Recht für Verstöße bis 31. März 2026) | `geng_strafe_wer`, `geng_strafe_alt`, `geng_strafe_hoehe`, `geng_strafe_wiederholt`, `geng_ordnungsstrafe`

namespace AustrianLawLean.GenG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.GenG.Rechnungswesen (seit)

/-- **§ 94o Abs 2:** Beginn des neuen § 87.
    * @key p94o/abs2 -/
def neuAb : Datum := ⟨2026, 4, 1⟩

/-- Eine Pflicht aus dem Genossenschaftsgesetz. -/
inductive Pflicht where
  /-- § 14 Abs 1: das Register der Mitglieder führen. -/
  | mitgliederregister
  /-- § 14 Abs 2: jedem Einsicht geben. -/
  | einsichtInsRegister
  /-- § 22 Abs 2: den Abschluss rechtzeitig aufstellen und vorlegen. -/
  | jahresabschluss
  /-- § 22 Abs 3: dem Aufsichtsrat berichten. -/
  | berichtAnAufsichtsrat
  /-- § 34 Abs 2: das Protokollbuch führen und herzeigen. -/
  | protokollbuch
  /-- § 35 Abs 1: Abschriften von Vertrag und Abschlüssen geben. -/
  | abschriften
  /-- § 49: die Bilanz der Liquidation aufstellen. -/
  | liquidationsbilanz
  /-- § 77 Abs 3: Kündigungen eintragen. -/
  | kuendigungEintragen
  deriving DecidableEq, Repr

/-- Wer bestraft werden soll. -/
inductive Person where
  /-- Vorstand, in der Liquidation die Liquidatoren. -/
  | gesetzlicherVertreter
  | aufsichtsratsmitglied
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Satz 1 mit § 94o Abs 2:** Kann das Firmenbuchgericht diese Person bestrafen, weil diese Pflicht am Tag `verstoss` verletzt wurde? Vor 2002 kein Ergebnis.
    Der alte § 87 verwies auf § 22 Abs 3. Dort standen bis 2006 Regeln über den Abschluss, dann nichts und ab Oktober 2008 die Berichte an den Aufsichtsrat.
    * @key p87/abs1/satz1
    * @key p94o/abs2 -/
def strafbar (verstoss : KalenderTag) (p : Pflicht) (wer : Person) : Option Ausgang :=
  seit ⟨2002, 1, 1⟩ verstoss (
    if Datum.le neuAb verstoss.1 then (if wer = .aufsichtsratsmitglied ∨ p = .berichtAnAufsichtsrat then .nichtGeregelt else .besteht)
    else match p with
      | .jahresabschluss => if Datum.lt verstoss.1 ⟨2007, 1, 1⟩ then .offen else .nichtGeregelt
      | .berichtAnAufsichtsrat => if Datum.lt verstoss.1 ⟨2008, 10, 1⟩ then .nichtGeregelt else .offen
      | _ => .besteht)

/-- **§ 87 Abs 1:** Wie hoch kann die `nr`-te Strafe höchstens sein (Cent)? Bis März 2026 3 500 Euro. Seither 3 600 Euro, ab der dritten Strafe 20 000 Euro bei einer mittelgroßen und 50 000 Euro bei einer großen Genossenschaft.
    * @key p87/abs1/satz1
    * @key p87/abs1/satz2 -/
def hoechststrafe (verstoss : KalenderTag) (klasse : Klasse) (nr : Nat) : Nat :=
  if Datum.lt verstoss.1 neuAb then 350000
  else if nr ≤ 2 then 360000
  else match klasse with
    | .mittel => 2000000
    | .gross => 5000000
    | .klein | .kleinst => 360000

/-- **§ 87 Abs 1:** Darf die `nr`-te Strafe (ab 1) `betrag` Cent hoch sein? Nummer oder Betrag 0 oder ein Verstoß vor 2002: kein Ergebnis.
    * @key p87/abs1/satz1
    * @key p87/abs1/satz2 -/
def zwangsstrafeErlaubt (verstoss : KalenderTag) (klasse : Klasse) (nr betrag : Nat) : Option Ausgang :=
  if nr = 0 ∨ betrag = 0 then none else seit ⟨2002, 1, 1⟩ verstoss (if betrag ≤ hoechststrafe verstoss klasse nr then .besteht else .ausgeschlossen)

/-- **§ 87 Abs 1 Satz 2 (Verweis auf § 24 Abs 2 des Firmenbuchgesetzes):** Muss das Gericht am Tag `tag` eine weitere Strafe verhängen? Ja, wenn die Pflicht zwei Monate nach der rechtskräftigen letzten Strafe noch nicht erfüllt ist. `erfuellt`: Tag der Erfüllung.
    * @key p87/abs1/satz2 -/
def weitereStrafe (verstoss rechtskraft tag : KalenderTag) (erfuellt : Option KalenderTag) : Option Ausgang :=
  if Datum.lt verstoss.1 neuAb then none else GmbHG.Schlussbestimmungen121.weitereZwangsstrafe125 (argKalender .offen) rechtskraft tag erfuellt

/-- **§ 87 Abs 1 Satz 2 (Verweis auf § 24 Abs 2 des Firmenbuchgesetzes):** Wird der Beschluss über die `nr`-te Strafe veröffentlicht?
    * @key p87/abs1/satz2 -/
def veroeffentlicht (verstoss : KalenderTag) (nr : Nat) : Option Ausgang :=
  if Datum.lt verstoss.1 neuAb then none else GmbHG.Schlussbestimmungen121.veroeffentlichung125 nr

/-- **§ 87 Abs 1 Satz 2 (Verweis auf § 24 Abs 3 und 4 des Firmenbuchgesetzes):** Darf das Gericht die erste Strafe verhängen, ohne sie vorher anzudrohen? Mit einer Zwangsstrafverfügung, wenn der Verstoß naheliegt.
    * @key p87/abs1/satz2 -/
def ohneAndrohung (verstoss : KalenderTag) (zwangsstrafverfuegung : Bool) (naheliegend : Wertung) : Option Ausgang :=
  if Datum.lt verstoss.1 neuAb then none else some (GmbHG.Schlussbestimmungen121.ersteZwangsstrafe125 false zwangsstrafverfuegung naheliegend)

/-- **§ 87 Abs 2 (früher Abs 2 Satz 1):** Darf das Gericht für eine falsche Mitteilung oder einen falschen Nachweis `betrag` Cent Strafe verhängen? Den Aufsichtsrat trifft das nur bei Verstößen bis März 2026. Betrag 0 oder ein Verstoß vor 2002: kein Ergebnis.
    * @key p87/abs2 -/
def ordnungsstrafeErlaubt (verstoss : KalenderTag) (wer : Person) (unrichtig : Bool) (betrag : Nat) : Option Ausgang :=
  if betrag = 0 then none
  else seit ⟨2002, 1, 1⟩ verstoss (
    if !unrichtig || (Datum.le neuAb verstoss.1 && wer == .aufsichtsratsmitglied) then .nichtGeregelt
    else if betrag ≤ hoechststrafe verstoss .klein 1 then .besteht else .ausgeschlossen)

/-! ## Beispiele -/

/-- **§ 87 Abs 1 mit § 94o Abs 2:** Wer das Register der Mitglieder nicht führt, konnte schon bisher bestraft werden. Beim Jahresabschluss ging es zuletzt nicht, erst wieder bei Verstößen ab 1. April 2026. Den Aufsichtsrat trifft es seither nicht mehr. -/
theorem geng_strafe_wer :
    (∀ p : Pflicht, p ≠ .berichtAnAufsichtsrat → strafbar (kt 2026 4 1) p .gesetzlicherVertreter = some .besteht) ∧ (∀ p : Pflicht, strafbar (kt 2026 4 1) p .aufsichtsratsmitglied = some .nichtGeregelt) ∧
    (∀ w : Person, strafbar (kt 2026 3 31) .jahresabschluss w = some .nichtGeregelt ∧ strafbar (kt 2026 3 31) .berichtAnAufsichtsrat w = some .offen ∧ strafbar (kt 2026 3 31) .mitgliederregister w = some .besteht) ∧
    strafbar (kt 2026 4 1) .berichtAnAufsichtsrat .gesetzlicherVertreter = some .nichtGeregelt ∧ strafbar (kt 2002 1 1) .protokollbuch .gesetzlicherVertreter = some .besteht ∧ strafbar (kt 2001 12 31) .protokollbuch .gesetzlicherVertreter = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro p hp; cases p <;> first | rfl | exact absurd rfl hp
  · intro p; cases p <;> rfl
  · intro w; cases w <;> decide
  all_goals decide

/-- **§ 87 alt, § 22 Abs 3 in den früheren Fassungen:** Ob das Gericht wegen des Jahresabschlusses strafen konnte, ist bis Ende 2006 `offen`; danach konnte es das bis März 2026 nicht. Berichte an den Aufsichtsrat gibt es dort erst seit Oktober 2008. -/
theorem geng_strafe_alt :
    strafbar (kt 2002 1 1) .jahresabschluss .gesetzlicherVertreter = some .offen ∧ strafbar (kt 2006 12 31) .jahresabschluss .gesetzlicherVertreter = some .offen ∧ strafbar (kt 2007 1 1) .jahresabschluss .gesetzlicherVertreter = some .nichtGeregelt ∧
    strafbar (kt 2002 1 1) .berichtAnAufsichtsrat .gesetzlicherVertreter = some .nichtGeregelt ∧ strafbar (kt 2008 9 30) .berichtAnAufsichtsrat .gesetzlicherVertreter = some .nichtGeregelt ∧ strafbar (kt 2008 10 1) .berichtAnAufsichtsrat .gesetzlicherVertreter = some .offen := by
  decide

/-- **§ 87 Abs 1:** Die ersten zwei Strafen betragen höchstens 3 600 Euro. Die dritte kann bei einer mittelgroßen Genossenschaft 20 000 und bei einer großen 50 000 Euro erreichen. Für Verstöße bis März 2026 sind es immer höchstens 3 500 Euro. -/
theorem geng_strafe_hoehe :
    zwangsstrafeErlaubt (kt 2026 4 1) .gross 1 360000 = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 4 1) .gross 1 360001 = some .ausgeschlossen ∧ zwangsstrafeErlaubt (kt 2026 4 1) .gross 2 360001 = some .ausgeschlossen ∧
    zwangsstrafeErlaubt (kt 2026 4 1) .gross 3 5000000 = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 4 1) .gross 3 5000001 = some .ausgeschlossen ∧ zwangsstrafeErlaubt (kt 2026 4 1) .mittel 3 2000000 = some .besteht ∧
    zwangsstrafeErlaubt (kt 2026 4 1) .mittel 3 2000001 = some .ausgeschlossen ∧ zwangsstrafeErlaubt (kt 2026 4 1) .klein 3 360000 = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 4 1) .klein 3 360001 = some .ausgeschlossen ∧
    zwangsstrafeErlaubt (kt 2026 3 31) .gross 3 350000 = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 3 31) .gross 3 350001 = some .ausgeschlossen ∧
    zwangsstrafeErlaubt (kt 2002 1 1) .klein 1 1 = some .besteht ∧ zwangsstrafeErlaubt (kt 2001 12 31) .klein 1 1 = none ∧ zwangsstrafeErlaubt (kt 2026 4 1) .klein 0 1 = none ∧ zwangsstrafeErlaubt (kt 2026 4 1) .klein 1 0 = none := by
  decide

/-- **§ 87 Abs 1 Satz 2:** Eine Strafe ist seit 4. Mai 2026 rechtskräftig. Die zwei Monate enden am Samstag, 4. Juli. Ob sie sich auf Montag verschieben, ist `offen`. Am Dienstag folgt jedenfalls die nächste Strafe. Ab der dritten Strafe wird veröffentlicht. -/
theorem geng_strafe_wiederholt :
    weitereStrafe (kt 2026 4 1) (kt 2026 5 4) (kt 2026 7 7) none = some .besteht ∧ weitereStrafe (kt 2026 4 1) (kt 2026 5 4) (kt 2026 7 4) none = some .nichtGeregelt ∧ weitereStrafe (kt 2026 4 1) (kt 2026 5 4) (kt 2026 7 6) none = some .offen ∧ weitereStrafe (kt 2026 4 1) (kt 2026 5 4) (kt 2026 7 7) (some (kt 2026 7 3)) = some .nichtGeregelt ∧
    weitereStrafe (kt 2026 3 31) (kt 2026 5 4) (kt 2026 7 7) none = none ∧
    veroeffentlicht (kt 2026 4 1) 2 = some .nichtGeregelt ∧ veroeffentlicht (kt 2026 4 1) 3 = some .besteht ∧ veroeffentlicht (kt 2026 3 31) 3 = none ∧
    ohneAndrohung (kt 2026 4 1) true .ja = some .besteht ∧ ohneAndrohung (kt 2026 4 1) false .ja = some .nichtGeregelt ∧ ohneAndrohung (kt 2026 4 1) true .offen = some .offen ∧ ohneAndrohung (kt 2026 3 31) true .ja = none := by
  decide +kernel

/-- **§ 87 Abs 2:** Eine falsche Mitteilung kann den Vorstand bis zu 3 600 Euro kosten, bei Verstößen bis März 2026 bis zu 3 500 Euro und auch den Aufsichtsrat. -/
theorem geng_ordnungsstrafe :
    ordnungsstrafeErlaubt (kt 2026 4 1) .gesetzlicherVertreter true 360000 = some .besteht ∧ ordnungsstrafeErlaubt (kt 2026 4 1) .gesetzlicherVertreter true 360001 = some .ausgeschlossen ∧
    ordnungsstrafeErlaubt (kt 2026 4 1) .aufsichtsratsmitglied true 1 = some .nichtGeregelt ∧ ordnungsstrafeErlaubt (kt 2026 3 31) .aufsichtsratsmitglied true 350000 = some .besteht ∧ ordnungsstrafeErlaubt (kt 2026 3 31) .gesetzlicherVertreter true 350001 = some .ausgeschlossen ∧
    ordnungsstrafeErlaubt (kt 2026 4 1) .gesetzlicherVertreter false 1 = some .nichtGeregelt ∧ ordnungsstrafeErlaubt (kt 2026 4 1) .gesetzlicherVertreter true 0 = none ∧ ordnungsstrafeErlaubt (kt 2002 1 1) .gesetzlicherVertreter true 1 = some .besteht ∧
    ordnungsstrafeErlaubt (kt 2001 12 31) .gesetzlicherVertreter true 1 = none := by
  decide

end AustrianLawLean.GenG.Strafen
