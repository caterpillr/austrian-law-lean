import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# Weingesetz 2009: Ernte-, Erzeugungs- und Bestandsmeldung (§ 29 Abs 1 bis 3)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), geltende Fassung am 30. Dezember 2026.
Fassung: § 29 (`NOR40181275`), § 61 (`NOR40181281`), Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung ab 14. Juni 2016. Frühere Fassungen hat der Reader gelesen: bis 6. August 2013 mit Meldung an die Gemeinde und ohne 3 000-Liter-Schwelle; bis 13. Juni 2016 mit der Schwelle wie heute. Das Modell rechnet nur die Fassung ab 14. Juni 2016; jeder Stichtag davor gibt `offen`.

Feiertage: `ARG/Feiertage.lean` (Mariä Himmelfahrt, 15. August, ist ein Feiertag).

## Geltungsbeginn

Die Fristen nach § 29 gelten in dieser Fassung ab 14. Juni 2016. Ein Stichtag vor diesem Tag ergibt in `ausgang` nie
`rechtzeitig` oder `verspaetet`, sondern `offen`. Die Sperre hängt am Eingabetag `stichtag`, nicht am Jahr der Frist.
Die Fristen 15. August und 15. Dezember berühren die Zeit vom 22. März bis 30. April 2020 nicht.

## Was der Text sagt

§ 29 Abs 1 Satz 1: Jeder Erzeuger von Trauben hat eine Erntemeldung abzugeben. Satz 2: Wer mehr als 3 000 Liter Wein
gewonnen hat, hat mit Stichtag 30. November jährlich bis zum 15. Dezember eine Ernte- und Erzeugungsmeldung sowie ein
aktualisiertes Stammdatenerhebungsblatt abzugeben. Die Abgabe bei der Gemeinde ist möglich, wenn die elektronische
Übermittlung unzumutbar ist oder eine geringere Menge an Trauben erzeugt wird.

§ 29 Abs 2 Satz 1: Jeder Erzeuger von Trauben hat eine Bestandsmeldung abzugeben. Satz 2: Wer mehr als 3 000 Liter
Wein gewonnen hat, hat mit Stichtag 31. Juli jährlich bis zum 15. August eine Bestandsmeldung abzugeben.

§ 61 Abs 1 Z 4 (Verwaltungsübertretung): „Wer … die Erntemeldung gemäß § 29 Abs. 1, die Bestandsmeldungen gemäß § 29 Abs. 2 oder das
Stammdatenblatt nicht bis zu einem vorgeschriebenen Stichtag oder nicht ordnungsgemäß abgibt“, Geldstrafe bis zu 1 820 €.

§ 29 Abs 3: Erzeuger mit mehr als 3 000 Liter gewonnenem Wein sowie Personen, die mehr als 3 000 Liter Wein und sonstige Erzeugnisse lagern oder seit der letzten Bestandsmeldung als
Zugang verbucht haben, haben mit Stichtag 31. Juli jährlich bis zum 15. August eine Meldung über Bestände, Zu- und Abgänge
zu erstatten.

## Annahmen (Lesarten)

* **Schwelle:** „mehr als 3 000 Liter“ ist eine echte Grenze: genau 3 000 Liter lösen die Pflicht nicht aus, 3 001 Liter
  schon (Satz `schwelle_genau_nicht_mehr`).
* **Fristende:** Der Text nennt „bis zum 15. Dezember“ und „bis zum 15. August“, aber keine Verschiebung auf einen
  Werktag. Fällt die Frist auf einen Samstag, Sonntag oder Feiertag, gibt das Modell für den Tag bis zum nächsten Werktag
  `offen` aus: ob dann die Verschiebung gilt, sagt der Text nicht (Lesart: beide Enden, dazwischen offen).
* **Übermittlungsweg:** Die Abgabe bei der Gemeinde wird hier nicht unterschieden; Eingaben gelten für beide Wege
  gleich, der Eingang bei der Gemeinde zählt wie der bei der Weindatenbank (Lesart).
* **Schwelle bei Lager und Zugang (Abs 3):** Die Schwelle von 3 000 Liter gilt für Bestand und Zugang je für sich (Lesart).
* **Gewonnener Wein:** Eingabe in Litern; das Modell rechnet nicht um.
* **Wiederholte Zuwiderhandlung (Abs 1 Satz 4):** „diese Verpflichtung“ steht im Absatz zur Ernte- und Erzeugungsmeldung;
  Bestandsmeldungen (Abs 2 und 3) sind nicht erfasst. „Wiederholt“ heißt: es gab schon mindestens einen früheren Verstoß
  (Lesart). Ob er bestraft sein muss, sagt der Text nicht; gezählt wird, was der Aufrufer angibt (`fruehere`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026 über den Reader. Die Norm-Suche § 29 liefert bei Justiz, Vwgh und Vfgh keine Treffer; beim Lvwg drei Entscheidungen (Entscheidungstexte; Rechtssätze dazu sind nicht gelesen):

* LVwG Niederösterreich, LVwG-S-1995/001-2024, 19. 12. 2024: Strafhöhe herabgesetzt; die Bestandsmeldung zum 31. 7. 2023 sei bis spätestens 15. 8. 2023 nicht ordnungsgemäß erstattet worden. Die Anwendung des 15. August ohne Verschiebung ist angenommen, nicht erörtert.
* LVwG Niederösterreich, LVwG-S-487/001-2026, 17. 3. 2026: Straferkenntnis wegen örtlicher Unzuständigkeit der Behörde aufgehoben, ohne Sachprüfung (Tatzeit 16. 8. 2025).
* LVwG Wien, VGW-022/056/4185/2022, 3. 10. 2022: Straferkenntnis aufgehoben und das Verfahren nach § 45 Abs 1 Z 1 VStG eingestellt, weil § 61 Abs 1 Z 4 die Bestandsmeldung nach Abs 3 nicht erfasst.

Keine Entscheidung erörtert eine Verschiebung des 15. August; das stützt die Lesart nicht, die Frage bleibt offen.

## Befunde

* Die Schwelle von 3 000 Liter ist für die Frist der Ernte- und Erzeugungsmeldung und für die Bestandsmeldung dieselbe
  (Satz `schwelle_genau_nicht_mehr`); ohne die Schwelle hat die Erntemeldung nach Satz 1 keine Frist im Text, und die Bestandsmeldung unter 3 000 Liter ohne Frist ist `offen` (Satz `frist_ohne_schwelle_offen`).
* Fällt das Fristende auf einen Samstag, Sonntag oder den 15. August, ist die Eingabe am ersten Werktag danach nicht
  `verspaetet`, sondern `offen` (Satz `frist_15_august_2027_sonntag`).

## Nicht modelliert

* § 29 Abs 1 Satz 1 (Erntemeldung für jeden Erzeuger): ohne Frist im Text; die Pflicht selbst ist nicht als Ergebnis
  gerechnet.
* § 61 Abs 5 (Verfolgung unzulässig, wenn binnen Jahresfrist keine Verfolgungshandlung gesetzt wurde): Frist der Behörde,
  nicht gerechnet. Ob die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, prüft `strafeZ4` nicht.
* Die Pflicht der Weinhandelsbetriebe und Winzergenossenschaften (§ 29 Abs 2 Satz 4, Abs 3 Satz 3): nicht modelliert.
* § 74 Abs 7: die Fassung von § 29 nach BGBl. I Nr. 91/2023 tritt erst mit einer Verordnung in Kraft; diese Fassung ist nicht modelliert. Die Erntemeldung nach Abs 1 Satz 1 hat keinen Stichtag im Text. Verfolgungsfristen
  (VStG § 31) nicht geprüft.
* Das Stammdatenerhebungsblatt: nicht modelliert.
* § 29 Abs 1 Satz 3 und Abs 2 Satz 3 (Abgabe bei der Gemeinde): kein eigener Weg, siehe Lesart oben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29 Abs 1 bis 3, § 61 Abs 1 Z 4 WeinG 2009 | `schwelle_genau_nicht_mehr`, `frist_15_dezember_2026_rechtzeitig`, `frist_15_august_2027_sonntag`, `frist_15_august_2026_samstag`

namespace AustrianLawLean.WeinG.Meldungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung von § 29 (`NOR40181275`). -/
def fassungBeginn : Datum := ⟨2016, 6, 14⟩

/-- Die Schwelle „mehr als 3 000 Liter“ (§ 29 Abs 1 Satz 2, Abs 2 Satz 2 und Abs 3). -/
def schwelleLiter : Nat := 3000

/-- Ob die Menge an Wein über der Schwelle „mehr als 3 000 Liter“ liegt. -/
def mehrAlsSchwelle (liter : Nat) : Bool := decide (schwelleLiter < liter)

/-- Ernte- und Erzeugungsmeldung mit Frist 15. Dezember ist nach § 29 Abs 1 Satz 2 nur für Erzeuger mit mehr als
    3 000 Liter gewonnenem Wein vorgeschrieben. -/
def erzeugungsmeldungMitFrist (gewonnenLiter : Nat) : Bool := mehrAlsSchwelle gewonnenLiter

/-- Frist der Ernte- und Erzeugungsmeldung im Jahr `jahr` (§ 29 Abs 1 Satz 2: „bis zum 15. Dezember“). -/
def ernteFrist (jahr : Nat) : Datum := ⟨jahr, 12, 15⟩

/-- Frist der Bestandsmeldung im Jahr `jahr` (§ 29 Abs 2 Satz 2 und Abs 3: „bis zum 15. August“). -/
def bestandFrist (jahr : Nat) : Datum := ⟨jahr, 8, 15⟩

/-- Kein Werktag: Samstag (Wochentag 5), Sonntag (6) oder Feiertag (`ARG/Feiertage.lean`). -/
def nichtWerktag (d : Datum) : Bool := decide (5 ≤ d.wochentag) || ARG.Feiertage.istFeiertag d

/-- Der nächste Werktag ab `d`, nach höchstens `n` Schritten. -/
def naechsterWerktag : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if nichtWerktag d then naechsterWerktag n (Datum.folgetag d) else d

/-- Ausgang einer Meldung nach dem Tag des Eingangs. -/
inductive Ausgang where
  /-- Der Eingang liegt bis zum Fristende. -/
  | rechtzeitig
  /-- Der Eingang liegt nach dem Fristende, auch nach einer möglichen Verschiebung auf den nächsten Werktag. -/
  | verspaetet
  /-- Der Eingang liegt nach einem Fristende, das auf einen Nicht-Werktag fällt, und vor dem nächsten Werktag: ob die
      Verschiebung gilt, sagt der Text nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausgang einer Meldung mit Fristende `ende` und Eingang am Tag `eingang`. `stichtag` ist der Tag, an dem die Meldung
    nach dieser Fassung zu beurteilen ist; liegt er vor dem Beginn der Fassung, ist der Ausgang `offen`. -/
def ausgang (stichtag ende eingang : Datum) : Ausgang :=
  if Datum.lt stichtag fassungBeginn then .offen
  else if Datum.le eingang ende then .rechtzeitig
  else if Datum.le eingang (naechsterWerktag 6 ende) then .offen
  else .verspaetet

/-- Ausgang mit Schwelle: ohne mehr als 3 000 Liter nennt der Text keine Frist, also `offen`.

@key 20006524/p29/abs1/satz2
@key 20006524/p29/abs2/satz2
@nicht-modelliert 20006524/p29/abs1/satz1: Die Pflicht zur Erntemeldung nennt in diesem Satz keine Frist; kein Ausgang.
@nicht-modelliert 20006524/p29/abs1/satz3: Elektronische Übermittlung und Abgabe bei der Gemeinde sind nicht als eigener Weg modelliert.
@nicht-modelliert 20006524/p29/abs1/satz5: Verhältnis zur Verwaltungsstrafe; nicht modelliert.
@nicht-modelliert 20006524/p29/abs2/satz1: Die Pflicht zur Bestandsmeldung nennt in diesem Satz keine Frist; kein Ausgang.
@nicht-modelliert 20006524/p29/abs2/satz3: Elektronische Übermittlung und Abgabe bei der Gemeinde sind nicht als eigener Weg modelliert.
@nicht-modelliert 20006524/p29/abs2/satz4: Weinhandelsbetriebe und Winzergenossenschaften sind nicht modelliert. -/
def ausgangMitFrist (gewonnenLiter : Nat) (stichtag ende eingang : Datum) : Ausgang :=
  if mehrAlsSchwelle gewonnenLiter then ausgang stichtag ende eingang else .offen

/-- § 29 Abs 3: Meldung über Bestände, Zu- und Abgänge bis 15. August. Verpflichtet ist, wer mehr als 3 000 Liter gewonnen
    hat, mehr als 3 000 Liter Wein und sonstige Erzeugnisse lagert oder seit der letzten Bestandsmeldung mehr als 3 000 Liter
    als Zugang verbucht hat. Sonst nennt Abs 3 keine Frist: `offen`.

@key 20006524/p29/abs3/satz1
@nicht-modelliert 20006524/p29/abs3/satz2: Elektronische Übermittlung und Abgabe bei der Gemeinde sind nicht als eigener Weg modelliert.
@nicht-modelliert 20006524/p29/abs3/satz3: Weinhandelsbetriebe und Winzergenossenschaften sind nicht modelliert. -/
def ausgangAbs3 (gewonnenLiter lagerLiter zugangLiter : Nat) (stichtag ende eingang : Datum) : Ausgang :=
  if mehrAlsSchwelle gewonnenLiter || mehrAlsSchwelle lagerLiter || mehrAlsSchwelle zugangLiter then
    ausgang stichtag ende eingang
  else .offen

/-- Folge wiederholter Zuwiderhandlung gegen die Ernte- und Erzeugungsmeldung. -/
inductive FolgeWiederholt where
  /-- Für die gesamte Ernte des zuletzt betroffenen Jahrgangs darf kein Antrag auf staatliche Prüfnummer für Qualitätswein
      gestellt werden; sie darf nur als Wein ohne nähere Herkunftsangabe als Österreich und ohne Rebsorten- oder
      Jahrgangsbezeichnung in Verkehr gebracht werden. -/
  | gesperrt
  /-- Diese Folge tritt nicht ein. -/
  | keine
  /-- Nicht entschieden (Verstoß oder Zahl der früheren Verstöße offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 4: `jetzt` ist der Ausgang der jetzigen Ernte- und Erzeugungsmeldung, `fruehere` die Zahl früherer
    Verstöße gegen diese Pflicht (`none`: nicht bekannt). Ein erster Verstoß hat diese Folge nicht.

@key 20006524/p29/abs1/satz4 -/
def folgeWiederholung (jetzt : Ausgang) (fruehere : Option Nat) : FolgeWiederholt :=
  match jetzt, fruehere with
  | .rechtzeitig, _ => .keine
  | _, some 0 => .keine
  | .verspaetet, some (_ + 1) => .gesperrt
  | _, _ => .offen

/-- Art der Meldung nach § 29. -/
inductive Meldung where
  /-- Erntemeldung und Ernte- und Erzeugungsmeldung (Abs 1). -/
  | ernte
  /-- Bestandsmeldung (Abs 2). -/
  | bestand
  /-- Meldung über Bestände, Zu- und Abgänge (Abs 3). -/
  | abs3
  deriving DecidableEq, Repr

/-- Ergebnis zur Strafe nach § 61 Abs 1 Z 4. -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | bisZu (cent : Nat)
  /-- Nach Z 4 nicht strafbar. -/
  | nichtNachZ4
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Z 4: Wer die Erntemeldung nach § 29 Abs 1, die Bestandsmeldungen nach § 29 Abs 2 (oder das
    Stammdatenblatt) nicht bis zum vorgeschriebenen Stichtag oder nicht ordnungsgemäß abgibt, wird mit Geldstrafe bis zu
    1 820 € bestraft, wenn nicht eine andere Bestimmung strenger ist (nicht geprüft). Abs 3 nennt Z 4 nicht.
    `ordnungsgemaess`: Wurde ordnungsgemäß abgegeben?

@key 20006524/p61/abs1/z4 -/
def strafeZ4 (meldung : Meldung) (jetzt : Ausgang) (ordnungsgemaess : Wertung) : Strafe :=
  match meldung with
  | .abs3 => .nichtNachZ4
  | _ =>
    match jetzt, ordnungsgemaess with
    | .verspaetet, _ => .bisZu 182000
    | _, .nein => .bisZu 182000
    | .rechtzeitig, .ja => .nichtNachZ4
    | _, _ => .offen

/-- Jeder Ausgang beider Folgen: erst beim zweiten Verstoß die Sperre; bei Abs 3 keine Strafe nach Z 4. -/
theorem folgen_versaeumter_meldung :
    folgeWiederholung .verspaetet (some 1) = .gesperrt ∧ folgeWiederholung .verspaetet (some 0) = .keine ∧
    folgeWiederholung .rechtzeitig (some 3) = .keine ∧ folgeWiederholung .verspaetet none = .offen ∧
    folgeWiederholung .offen (some 1) = .offen ∧
    strafeZ4 .ernte .verspaetet .ja = .bisZu 182000 ∧ strafeZ4 .bestand .rechtzeitig .nein = .bisZu 182000 ∧
    strafeZ4 .ernte .rechtzeitig .ja = .nichtNachZ4 ∧ strafeZ4 .abs3 .verspaetet .nein = .nichtNachZ4 ∧
    strafeZ4 .bestand .rechtzeitig .offen = .offen ∧ strafeZ4 .bestand .offen .ja = .offen := by
  decide

/-- § 29 Abs 3: Auch wer nichts gewonnen hat, aber 3 001 Liter lagert oder als Zugang verbucht hat, ist nach dem 15. August
    zu spät; bei je 3 000 Litern nennt der Absatz keine Frist. -/
theorem abs3_lager_und_zugang :
    ausgangAbs3 0 3001 0 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 18⟩ = .verspaetet ∧
    ausgangAbs3 0 0 3001 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 14⟩ = .rechtzeitig ∧
    ausgangAbs3 3000 3000 3000 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 18⟩ = .offen := by
  decide

/-- Die Schwelle ist eine echte Grenze: 3 000 Liter lösen die Pflicht nicht aus, 3 001 Liter schon. Der Schritt zur
    nächsten Menge ist der kleinste mögliche. -/
theorem schwelle_genau_nicht_mehr :
    mehrAlsSchwelle 3000 = false ∧ mehrAlsSchwelle 3001 = true := by
  decide

/-- Wer am 15. Dezember 2026 meldet, ist rechtzeitig; am 16. Dezember 2026 (ein Mittwoch, Werktag) ist es zu spät. Mit 3 000 Liter (nicht mehr) ist es `offen`. -/
theorem frist_15_dezember_2026_rechtzeitig :
        ausgangMitFrist 3001 ⟨2026, 12, 1⟩ (ernteFrist 2026) ⟨2026, 12, 15⟩ = .rechtzeitig ∧
    ausgangMitFrist 3001 ⟨2026, 12, 1⟩ (ernteFrist 2026) ⟨2026, 12, 16⟩ = .verspaetet ∧
    ausgangMitFrist 3000 ⟨2026, 12, 1⟩ (ernteFrist 2026) ⟨2026, 12, 16⟩ = .offen := by
  decide

/-- Der 15. August 2027 ist ein Sonntag und ein Feiertag. Am 13. August (Freitag) ist die Meldung rechtzeitig, am
    16. August (erster Werktag danach) ist es `offen`, am 17. August `verspaetet`. -/
theorem frist_15_august_2027_sonntag :
    ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (bestandFrist 2027) ⟨2027, 8, 13⟩ = .rechtzeitig ∧
    ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (bestandFrist 2027) ⟨2027, 8, 16⟩ = .offen ∧
    ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (bestandFrist 2027) ⟨2027, 8, 17⟩ = .verspaetet := by
  decide

/-- Der 15. August 2026 ist ein Samstag und ein Feiertag: am 17. August (Montag) `offen`, am 18. August `verspaetet`. -/
theorem frist_15_august_2026_samstag :
    ausgangMitFrist 3001 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 14⟩ = .rechtzeitig ∧
    ausgangMitFrist 3001 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 17⟩ = .offen ∧
    ausgangMitFrist 3001 ⟨2026, 1, 1⟩ (bestandFrist 2026) ⟨2026, 8, 18⟩ = .verspaetet := by
  decide

/-- Ein Stichtag vor dem Beginn der Fassung ist offen, auch bei rechtzeitigem Eingang (Beispiel: Frist 15. Dezember 2015,
    Eingang 10. Dezember 2015). -/
theorem vor_fassungsbeginn_offen :
    ausgang ⟨2015, 12, 1⟩ ⟨2015, 12, 15⟩ ⟨2015, 12, 10⟩ = .offen := by
  decide

/-- Ohne mehr als 3 000 Liter nennt der Text keine Frist: die Bestandsmeldung ist ohne Frist `offen`, nicht verspätet. -/
theorem frist_ohne_schwelle_offen :
    ausgangMitFrist 3000 ⟨2027, 1, 1⟩ (bestandFrist 2027) ⟨2027, 9, 1⟩ = .offen := by
  decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20006524/p61/abs1/satz1: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z1: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z2: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z3: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z5: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z6: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/z7: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs1/s1: Andere Verwaltungsübertretungen nach Abs 1 (nicht Meldepflichten).
@nicht-modelliert 20006524/p61/abs2/satz1: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z1: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z2: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z3: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z4: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z5: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z6: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z7: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z8: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z9: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z10: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z11: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z12: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z13: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z14: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z15: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z16: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z17: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/z18: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs2/s1: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/satz1: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z1: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z2: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z3: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z4: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z5: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z6: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z7: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z8: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z9: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs3/z10: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs4: Andere Verwaltungsübertretungen nach § 61, nicht Gegenstand der Meldungen.
@nicht-modelliert 20006524/p61/abs5: Verfolgungsfrist der Behörde, nicht gerechnet (siehe Kopf).
-/

end AustrianLawLean.WeinG.Meldungen
