import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Schwangerschaft, Entbindung und Kinder bei der Mutter (§ 74 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 74 (`NOR40281208`).
§ 74 Abs 2 Satz 2 gilt ab 1. November 2026 (§ 181 Abs 34); gelesener Stand davor `NOR12037112` ohne diesen Satz.
**Ab wann:** `jugendhilfeGelegenheit` antwortet ab 1. Jänner 1994 (gelesene Fassung des § 74, § 181 Abs 4 für Abs 1 und 3); die Regeln ohne Stichtag folgen dem heutigen Wortlaut (Abs 1 und 3 seit 1. Jänner 1994, Abs 2 Satz 1 und 3 im Wortlaut auch davor).

Zitate:
* **§ 74 StVG:**
  * § 74 Abs 1 Satz 1: „Die Bestimmungen dieses Bundesgesetzes über die Betreuung kranker oder verletzter Strafgefangener gelten für die Betreuung schwangerer oder solcher Strafgefangener, die kürzlich entbunden haben, dem Sinne nach.“
  * § 74 Abs 1 Satz 2: „Zur Entbindung sind Schwangere in eine öffentliche Krankenanstalt zu bringen.“
  * § 74 Abs 1 Satz 3: „Für die Zulässigkeit der Heranziehung zur Arbeit gelten die §§ 3 bis 7 und 9 des Mutterschutzgesetzes 1979, BGBl. Nr. 221, in der jeweils geltenden Fassung, dem Sinne nach.“
  * § 74 Abs 2 Satz 1: „Weibliche Strafgefangene, denen das Recht auf Pflege und Erziehung ihrer Kinder zusteht, dürfen diese bis zur Vollendung des zweiten Lebensjahres bei sich behalten, es sei denn, daß davon ein Nachteil für das Kind zu besorgen wäre.“
  * § 74 Abs 2 Satz 2: „Dem Kinder- und Jugendhilfeträger ist Gelegenheit zur Mitwirkung im Rahmen seiner gesetzlichen Aufgaben zu geben.“
  * § 74 Abs 2 Satz 3: „Mit den gleichen Einschränkungen kann der Anstaltsleiter, soweit die erforderlichen Einrichtungen zur Verfügung stehen, auch gestatten, daß die Strafgefangenen diese Kinder, wenn im Zeitpunkt der Vollendung des zweiten Lebensjahres nur noch ein weiterer Strafrest von nicht mehr als einem Jahr zu vollziehen ist, längstens bis zur Vollendung des dritten Lebensjahres bei sich behalten dürfen.“
  * § 74 Abs 3 Satz 1: „Solange eine Strafgefangene ihr Kind bei sich behält, hat die Anstalt auch für den Unterhalt des Kindes zu sorgen.“
  * § 74 Abs 3 Satz 2: „Die Kosten dafür sind vom Bund zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 Treffer: 0), VwGH (nur Rechtssätze: 0) und VfGH (0). Die Volltextsuche nach ‚§ 74 StVG‘ zu Kindern ergab eine OGH-Entscheidung (6Ob516/92), deren Text nicht gelesen wurde.

## Spannungen

**Wortlautfragen:**
* § 74 Abs 2 Satz 3: ‚Mit den gleichen Einschränkungen‘ wird hier als Recht auf Pflege und Erziehung und kein befürchteter Nachteil für das Kind gelesen; die Gestattung bleibt Ermessen.
* § 74 Abs 2 Satz 1: ‚bis zur Vollendung des zweiten Lebensjahres‘ endet nach der Konvention des Projekts mit dem Beginn des zweiten Geburtstags (VwGH 95/08/0240); nach VwGH 84/03/0354 erst mit dessen Ende. Das Modell antwortet am Geburtstag mit der ersten Lesart.

## Befunde

* **Recht bis zwei, nur Ermessen bis drei (`stvgKindBeiDerMutterGrenzen`):** Das dritte Jahr setzt Einrichtungen, eine Gestattung des Anstaltsleiters und höchstens ein Jahr Strafrest am zweiten Geburtstag voraus.

**Annahmen:** ‚Nachteil für das Kind‘, ‚erforderliche Einrichtungen‘ und die Gestattung sind Eingaben. Der Strafrest am zweiten Geburtstag wird aus `StVG.Strafzeit.Vollzug.endeTag` gerechnet, also ohne künftige bedingte Entlassung.

## Nicht modelliert

* Die Mitwirkung des Kinder- und Jugendhilfeträgers wird nur für ein Kind bei der Mutter beantwortet; ob Satz 2 schon bei der Prüfung davor greift, sagt der Wortlaut nicht (Antwort dort ‚nicht geregelt‘, Lesart).
* Die §§ 4, 6, 7 und 9 MSchG dem Sinne nach: nur die Fristen vor und nach der Entbindung sind verknüpft.
* Die Mitwirkung des Kinder- und Jugendhilfeträgers selbst (Abs 2 Satz 2) und die Aufgaben nach den Jugendwohlfahrtsgesetzen der Länder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 74 StVG (Schwangerschaft, Entbindung, Kind bei der Mutter) | `stvgKindBeiDerMutterGrenzen`, `stvgSchwangerschaftUndUnterhaltGrenzen`

namespace AustrianLawLean.StVG.SchwangerschaftUndKind

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Strafzeit (Vollzug)

/-! ## Abs 1: Betreuung, Entbindung, Arbeit -/

/-- § 74 Abs 1 Satz 1: Die Vorschriften für Kranke und Verletzte gelten dem Sinne nach für Schwangere und kürzlich Entbundene.
@key p74/abs1/satz1 -/
def betreuungWieKranke (schwanger kuerzlichEntbunden : Wertung) : Folge := Folge.wenn (Wertung.oder schwanger kuerzlichEntbunden)

/-- § 74 Abs 1 Satz 2: Zur Entbindung in eine öffentliche Krankenanstalt.
@key p74/abs1/satz2 -/
def entbindungInOeffentlicherKrankenanstalt (schwanger zurEntbindung : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool (schwanger && zurEntbindung))

/-- § 74 Abs 1 Satz 3 mit § 3 MSchG: In den letzten acht Wochen oder bei Freistellungszeugnis keine Arbeit; die anderen Verbote der §§ 4, 6, 7 und 9 MSchG sind hier nicht gerechnet.
@key p74/abs1/satz3 -/
def arbeitsverbotVorEntbindung (wochenBisEntbindung : Nat) (freistellungszeugnis : Bool) : Folge :=
  if AustrianLawLean.MSchG.Mutterschutz.beschaeftigungsverbotVorGeburt wochenBisEntbindung freistellungszeugnis then .besteht else .nichtGeregelt

/-- § 74 Abs 1 Satz 3 mit § 5 MSchG: Die Schutzfrist nach der Entbindung in Wochen. -/
def schutzfristNachEntbindungWochen (fruehOderMehrlingsOderKaiserschnitt : Bool) (verkuerzungWochen : Nat) : Nat :=
  AustrianLawLean.MSchG.Mutterschutz.schutzfristNachWochen fruehOderMehrlingsOderKaiserschnitt verkuerzungWochen

/-! ## Abs 2: Kind bei der Mutter -/

/-- § 74 Abs 2 Satz 1: Weibliche Gefangene mit Pflege- und Erziehungsrecht dürfen das Kind bis zur Vollendung des zweiten Lebensjahres bei sich behalten, außer ein Nachteil für das Kind wäre zu besorgen.
@key p74/abs2/satz1 -/
def kindBeiSichBehalten (weiblich pflegeUndErziehungsrecht : Bool) (nachteilFuerKindZuBesorgen : Wertung) (geburt tag : Datum) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool (weiblich && pflegeUndErziehungsrecht && !(Datum.vollendetAmAnfang geburt tag 2)))
    (Wertung.nicht nachteilFuerKindZuBesorgen))

/-- § 74 Abs 2 Satz 3: Höchstens ein weiteres Jahr Strafrest im Zeitpunkt der Vollendung des zweiten Lebensjahres (Ende der Strafzeit spätestens am dritten Geburtstag).
Keine Antwort, wenn Antritt oder zweiter Geburtstag vor dem 1. Jänner 2000 liegen: Die Tagesrechnung des Projekts beginnt dort. -/
def strafrestHoechstensEinJahr (v : Vollzug) (geburt : Datum) : Option Bool :=
  if Datum.lt v.antritt ⟨2000, 1, 1⟩ || Datum.lt (Datum.geburtstag geburt 2) ⟨2000, 1, 1⟩ then none
  else some (decide (v.endeTag ≤ Datum.toTag (Datum.plusMonate (Datum.geburtstag geburt 2) 12)))

/-- § 74 Abs 2 Satz 3: Der Anstaltsleiter kann gestatten, das Kind bis zur Vollendung des dritten Lebensjahres zu behalten: mit den Einschränkungen des Satzes 1, mit Einrichtungen und höchstens einem Jahr Strafrest. Das Ermessen bleibt: erfüllte Voraussetzungen geben keinen Anspruch.
@key p74/abs2/satz3 -/
def gestattungBisDrei (weiblich pflegeUndErziehungsrecht : Bool) (nachteilFuerKindZuBesorgen einrichtungenVerfuegbar : Wertung) (v : Vollzug) (geburt tag : Datum) : Folge :=
  Folge.nurWenn (Wertung.und (Wertung.und (Wertung.ofBool (weiblich && pflegeUndErziehungsrecht && !(Datum.vollendetAmAnfang geburt tag 3)))
      (match strafrestHoechstensEinJahr v geburt with | some b => Wertung.ofBool b | none => .offen))
    (Wertung.und (Wertung.nicht nachteilFuerKindZuBesorgen) einrichtungenVerfuegbar))

/-- Ältester gelesener Stand für § 74 Abs 2 Satz 2 (gelesene Fassung ohne den Satz). -/
def standP74 : Datum := ⟨1994, 1, 1⟩

/-- § 74 Abs 2 Satz 2: Dem Kinder- und Jugendhilfeträger ist Gelegenheit zur Mitwirkung zu geben, wenn ein Kind bei der Mutter ist. Ab 1. November 2026; davor enthielt § 74 diesen Satz nicht; vor 1994 keine Antwort.
@key p74/abs2/satz2 -/
def jugendhilfeGelegenheit (tag : Datum) (kindBeiDerMutter : Bool) : Option Folge :=
  (AustrianLawLean.StVG.Geltung.fassung standP74 tag).map (fun
    | .neu => if kindBeiDerMutter then .besteht else .nichtGeregelt
    | .alt => .nichtGeregelt)

/-! ## Abs 3: Unterhalt -/

/-- § 74 Abs 3: Solange das Kind bei der Mutter ist, sorgt die Anstalt auch für seinen Unterhalt; die Kosten trägt der Bund.
@key p74/abs3/satz1
@key p74/abs3/satz2 -/
def unterhaltDurchAnstaltAufKostenDesBundes (kindBeiDerMutter : Bool) : Folge := Folge.wenn (Wertung.ofBool kindBeiDerMutter)

/-! ## Grenzfälle -/

/-- § 74 Abs 2: zweiter und dritter Geburtstag, Strafrest auf den Tag, Nachteil, Einrichtungen. -/
theorem stvgKindBeiDerMutterGrenzen :
    let geburt : Datum := ⟨2027, 3, 10⟩
    let genauEinJahr : Vollzug := { antritt := ⟨2027, 3, 10⟩, strafzeit := ⟨36, 0⟩ }
    let einTagMehr : Vollzug := { antritt := ⟨2027, 3, 10⟩, strafzeit := ⟨36, 1⟩ }
    kindBeiSichBehalten true true .nein geburt ⟨2029, 3, 9⟩ = .besteht ∧ kindBeiSichBehalten true true .nein geburt ⟨2029, 3, 10⟩ = .ausgeschlossen
      ∧ kindBeiSichBehalten true true .ja geburt ⟨2028, 1, 1⟩ = .ausgeschlossen ∧ kindBeiSichBehalten false true .nein geburt ⟨2028, 1, 1⟩ = .ausgeschlossen
      ∧ kindBeiSichBehalten true false .nein geburt ⟨2028, 1, 1⟩ = .ausgeschlossen
      ∧ strafrestHoechstensEinJahr genauEinJahr geburt = some true ∧ strafrestHoechstensEinJahr einTagMehr geburt = some false
      ∧ strafrestHoechstensEinJahr genauEinJahr ⟨1997, 12, 31⟩ = none ∧ strafrestHoechstensEinJahr genauEinJahr ⟨1998, 1, 1⟩ = some false
      ∧ strafrestHoechstensEinJahr { genauEinJahr with antritt := ⟨1999, 12, 31⟩ } geburt = none
      ∧ strafrestHoechstensEinJahr { genauEinJahr with antritt := ⟨2000, 1, 1⟩ } geburt = some true
      ∧ gestattungBisDrei true true .nein .ja { genauEinJahr with antritt := ⟨1999, 12, 31⟩ } geburt ⟨2029, 6, 1⟩ = .offen
      ∧ gestattungBisDrei true true .nein .ja genauEinJahr geburt ⟨2030, 3, 9⟩ = .nichtAusgeschlossen
      ∧ gestattungBisDrei true true .nein .ja genauEinJahr geburt ⟨2030, 3, 10⟩ = .ausgeschlossen
      ∧ gestattungBisDrei true true .nein .nein genauEinJahr geburt ⟨2029, 6, 1⟩ = .ausgeschlossen
      ∧ gestattungBisDrei true true .ja .ja genauEinJahr geburt ⟨2029, 6, 1⟩ = .ausgeschlossen
      ∧ gestattungBisDrei true false .nein .ja genauEinJahr geburt ⟨2029, 6, 1⟩ = .ausgeschlossen
      ∧ gestattungBisDrei false true .nein .ja genauEinJahr geburt ⟨2029, 6, 1⟩ = .ausgeschlossen
      ∧ gestattungBisDrei true true .nein .ja einTagMehr geburt ⟨2029, 6, 1⟩ = .ausgeschlossen
      ∧ jugendhilfeGelegenheit ⟨2026, 10, 31⟩ true = some .nichtGeregelt ∧ jugendhilfeGelegenheit ⟨2026, 11, 1⟩ true = some .besteht
      ∧ jugendhilfeGelegenheit ⟨2026, 11, 1⟩ false = some .nichtGeregelt
      ∧ jugendhilfeGelegenheit ⟨1993, 12, 31⟩ true = none ∧ jugendhilfeGelegenheit ⟨1994, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- § 74 Abs 1 und 3: Schwangere, Entbindung, Arbeit, Unterhalt. -/
theorem stvgSchwangerschaftUndUnterhaltGrenzen :
    betreuungWieKranke .ja .nein = .besteht ∧ betreuungWieKranke .nein .ja = .besteht ∧ betreuungWieKranke .nein .nein = .ausgeschlossen
      ∧ entbindungInOeffentlicherKrankenanstalt true true = .besteht ∧ entbindungInOeffentlicherKrankenanstalt true false = .ausgeschlossen
      ∧ entbindungInOeffentlicherKrankenanstalt false true = .ausgeschlossen
      ∧ arbeitsverbotVorEntbindung 8 false = .besteht ∧ arbeitsverbotVorEntbindung 9 false = .nichtGeregelt ∧ arbeitsverbotVorEntbindung 20 true = .besteht
      ∧ schutzfristNachEntbindungWochen false 0 = 8 ∧ schutzfristNachEntbindungWochen true 0 = 12 ∧ schutzfristNachEntbindungWochen false 2 = 10
      ∧ unterhaltDurchAnstaltAufKostenDesBundes true = .besteht ∧ unterhaltDurchAnstaltAufKostenDesBundes false = .ausgeschlossen := by decide

end AustrianLawLean.StVG.SchwangerschaftUndKind
