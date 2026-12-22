import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsrecht der Exekutionsordnung: Gesamtreform 2021 und § 74b (§§ 502 und 506 EO)

Für welche Verfahren die Exekutionsordnung in der Fassung der Gesamtreform des Exekutionsrechts (GREx, seit 1. Juli 2021) gilt und ab welchem Exekutionsantrag der Pauschalbetrag des § 74b zusteht. Die übrigen Module der EO rechnen das geltende Recht; dieses Modul sagt, wann es anzuwenden ist. Für ältere Fälle gilt die frühere Fassung. Sie ist nicht modelliert, das Ergebnis ist dort ‚nicht geregelt‘.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 502 (`NOR40237142`), § 506 (`NOR40279797`).

Zitate:
* **§ 502 EO:**
  * § 502 Abs 1 Satz 1: „Das Bundesgesetz Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 tritt mit 1. Juli 2021 in Kraft.“
  * § 502 Abs 1 Satz 2: „Es ist, soweit im Folgenden nicht anderes bestimmt ist, auf Exekutionsverfahren anzuwenden, in denen der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist.“
  * § 502 Abs 2: „§ 33 Abs. 1 in der Fassung der GREx ist auch auf Exekutionsverfahren, die beim selben Gericht anhängig sind, anzuwenden, in denen der Exekutionsantrag vor dem 1. Juli 2021 bei Gericht eingelangt ist.“
  * § 502 Abs 3: „§§ 292f und 292g in der Fassung der GREx sind auch auf Exekutionsverfahrens anzuwenden, die am 1. Juli 2021 bereits anhängig sind.“
  * § 502 Abs 4 Satz 1: „Ist in einem Exekutionsverfahren auf bewegliche Sachen der Exekutionsantrag vor dem 1. Juli 2021 bei Gericht eingelangt, so ist bei einem Antrag auf Fortsetzung oder neuerlichen Vollzug das Verfahren an das nach den §§ 4 ff in der Fassung der GREx zuständige Bezirksgericht zu überweisen, wenn bei diesem ein Exekutionsverfahren auf bewegliche Sachen anhängig ist.“
  * § 502 Abs 4 Satz 2: „§ 33 Abs. 1 in der Fassung der GREx ist anzuwenden.“
  * § 502 Abs 5: „Tritt der betreibende Gläubiger einem anhängigen Zwangsversteigerungsverfahren bei, so ist dieses Bundesgesetz nur anzuwenden, wenn der Exekutionsantrag des führenden betreibenden Gläubigers nach dem 30. Juni 2021 bei Gericht eingelangt ist.“
  * § 502 Abs 6 Satz 1: „§§ 435 bis 437 treten mit 1. Juli 2021 in Kraft.“
  * § 502 Abs 6 Satz 2: „Eintragungen in die Zwangsverwalterliste sind in die Verwalterliste in Exekutionssachen zu übernehmen.“
  * § 502 Abs 7: „Die Bestimmungen des Zweiten Abschnitts des Zweiten Teils (einstweilige Verfügungen) sind in der Fassung der GREx auf Verfahren anzuwenden, in denen der Antrag nach dem 30. Juni 2021 bei Gericht eingelangt ist; mit 1. Juli 2021 wird das Hofdekret JGS Nr. 1621/1819 aufgehoben.“
  * § 502 Abs 8: „Die Bestimmungen des Fünften Teils (Anfechtung) sind auf Rechtshandlungen nach dem 30. Juni 2021 anzuwenden.“
  * § 502 Abs 9: „Die Bestimmungen des Ersten Abschnitts des Sechsten Teils (Vollzugsgebühr und Vergütungen der Gerichtsvollzieher) sind anzuwenden, wenn der Exekutionsantrag oder der Antrag auf Neuvollzug nach dem 30. Juni 2021 bei Gericht einlangt; dessen Zweiter und Dritter Abschnitt sind anzuwenden, wenn die Amtshandlung nach dem 30. Juni 2021 vorgenommen wird.“
* **§ 506 EO:**
  * § 506 Satz 1: „In der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten in Kraft:“
  * § 506 Z 1: „§ 74b samt Überschrift mit 1. Oktober 2026; die Bestimmung ist auf Fälle anzuwenden, in denen der Exekutionsantrag nach dem 30. September 2026 gestellt wird;“
  * § 506 Z 2: „§ 474 Abs. 1 mit dem der Kundmachung folgenden Tag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 502 und 506 ist die Rechtsprechung nicht abgefragt.

## Spannungen und Lesarten

* **‚gestellt‘ und ‚eingelangt‘ (§ 506 Z 1 gegen § 502):** § 502 stellt auf den Tag ab, an dem der Antrag bei Gericht einlangt, § 506 Z 1 darauf, wann er ‚gestellt‘ wird. Ob ein Antrag, der bis 30. September 2026 abgesendet wird und erst danach einlangt, vor dem Stichtag ‚gestellt‘ ist, sagt der Text nicht: `offen` (`anwendbar506_beispiele`).

## Befunde

* **Vor dem Stichtag regelt das geltende Recht nichts (`nach502_altfall`):** Liegt der maßgebliche Tag nicht nach dem 30. Juni 2021, ist das Ergebnis immer ‚nicht geregelt‘, was die einzelne Bestimmung auch sagt.
* **Beim Beitritt zählt nur der führende Gläubiger (`anwendbar502`).** Ein heutiger Beitritt zu einem Versteigerungsverfahren aus der Zeit vor dem Stichtag folgt noch dem alten Recht.
* **Neues Recht für alte Verfahren:** § 33 Abs 1 beim selben Gericht (`verbindung502_beispiele`), §§ 292f und 292g für am 1. Juli 2021 anhängige Verfahren (`drittschuldner502_beispiele`), die Vollzugsgebühr bei späterem Antrag auf Neuvollzug (`stichtag502_je_absatz`).

## Modellumfang

**Annahmen:**

* Ein Verfahren ist anhängig, sobald der Antrag eingelangt ist.
* Endet das Verfahren am 1. Juli 2021, ist offen, ob es ‚am 1. Juli 2021‘ noch anhängig war (die Stunde ist keine Eingabe).
* Der Antrag auf Fortsetzung oder neuerlichen Vollzug (§ 502 Abs 4) ist nach dem Inkrafttreten gestellt.
* Wird eine einstweilige Verfügung von Amts wegen erlassen (§ 378a), gibt es keinen Antrag, an den § 502 Abs 7 anknüpfen könnte. Das Modell rechnet dann das geltende Recht.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026): 85 Mutanten, 67 gültig, 66 getötet, 1 überlebt, 18 ungültig. Der Überlebende tauscht in `alterAntrag502` den Anknüpfungspunkt gegen den der Rechtshandlung und ist gleichwertig: Beide haben denselben Stichtag.

## Nicht modelliert

* Die Fassungen vor den Stichtagen; die Aufhebung des Hofdekrets JGS Nr. 1621/1819 (§ 502 Abs 7, zweiter Halbsatz).
* Die übrigen Übergangsbestimmungen stehen in `Uebergang484` (§§ 484 bis 496), `Uebergang497` (§§ 497 bis 501, 503, 504) und `Zahlung462` (§ 505).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 502, 506 EO | `nach502_altfall`, `stichtag502_je_absatz`, `ueberweisung502_gdw`, `anwendbar506_beispiele`

namespace AustrianLawLean.EO.Uebergang502

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Stichtag der Gesamtreform (§ 502) -/

/-- Der letzte Tag, für den noch das alte Recht gilt: der 30. Juni 2021. -/
def stichtag502 : Datum := ⟨2021, 6, 30⟩

/-- Liegt der Tag nach dem 30. Juni 2021?
    * @key p502/abs1/satz2 -/
def nachStichtag502 (t : KalenderTag) : Bool := Datum.lt stichtag502 t.val

/-- Woran § 502 die Anwendung des neuen Rechts knüpft, je Absatz. -/
inductive Anknuepfung502 where
  /-- Inkrafttreten (Abs 1 Satz 1, Abs 6 Satz 1): der Tag, an dem die Bestimmung angewendet werden soll. -/
  | inkraft (tag : KalenderTag)
  /-- Exekutionsverfahren (Abs 1 Satz 2): der Tag, an dem der Exekutionsantrag eingelangt ist. -/
  | exekutionsantrag (eingelangt : KalenderTag)
  /-- Beitritt zu einer anhängigen Zwangsversteigerung (Abs 5): der Tag, an dem der Exekutionsantrag des führenden betreibenden Gläubigers eingelangt ist; der des beitretenden zählt nicht. -/
  | beitritt (fuehrender : KalenderTag)
  /-- Einstweilige Verfügung (Abs 7): der Tag, an dem der Antrag eingelangt ist. -/
  | verfuegungsantrag (eingelangt : KalenderTag)
  /-- Anfechtung (Abs 8): der Tag der Rechtshandlung. -/
  | rechtshandlung (tag : KalenderTag)
  /-- Vollzugsgebühr (Abs 9, Erster Abschnitt): der Tag, an dem der Exekutionsantrag, und der, an dem ein Antrag auf Neuvollzug eingelangt ist. -/
  | vollzugsgebuehr (exekutionsantrag : KalenderTag) (neuvollzug : Option KalenderTag)
  /-- Vergütungen (Abs 9, Zweiter und Dritter Abschnitt): der Tag der Amtshandlung. -/
  | amtshandlung (tag : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 502 Abs 1 und 5 bis 9:** Gilt das neue Recht? Es kommt auf den Tag an, den der jeweilige Absatz nennt; er muss nach dem 30. Juni 2021 liegen. Beim Beitritt zählt nur der führende Gläubiger, bei der Vollzugsgebühr genügt einer der beiden Anträge.
    * @key p502/abs1/satz1
    * @key p502/abs1/satz2
    * @key p502/abs5
    * @key p502/abs6/satz1
    * @key p502/abs7
    * @key p502/abs8
    * @key p502/abs9 -/
def anwendbar502 : Anknuepfung502 → Bool
  | .inkraft t => nachStichtag502 t
  | .exekutionsantrag t => nachStichtag502 t
  | .beitritt f => nachStichtag502 f
  | .verfuegungsantrag t => nachStichtag502 t
  | .rechtshandlung t => nachStichtag502 t
  | .vollzugsgebuehr e n => nachStichtag502 e || n.any nachStichtag502
  | .amtshandlung t => nachStichtag502 t

/-- Das Ergebnis einer Bestimmung unter Beachtung des § 502: vor dem Stichtag ‚nicht geregelt‘ (altes Recht, nicht gerechnet), sonst das Ergebnis der Bestimmung.
    * Keine eigene Stelle; Baustein für die Module, deren Funktion über den Antrag entscheidet. -/
def nach502 (a : Anknuepfung502) (ergebnis : Ausgang) : Ausgang :=
  if anwendbar502 a then ergebnis else .nichtGeregelt

/-- **§ 502 Abs 7:** Gibt es einen Antrag auf einstweilige Verfügung, der bis 30. Juni 2021 eingelangt ist? Ohne Antrag (`none`, Verfügung von Amts wegen, § 378a) fehlt der Anknüpfungspunkt: nein.
    * @key p502/abs7 -/
def alterAntrag502 (antrag : Option KalenderTag) : Bool :=
  antrag.any fun t => !anwendbar502 (.verfuegungsantrag t)

/-- **§ 502 Abs 7:** Das Ergebnis über eine einstweilige Verfügung: ist der Antrag alt (`alterAntrag502`), ‚nicht geregelt‘, sonst das Ergebnis der Bestimmung.
    * @key p502/abs7 -/
def verfuegung502 (antrag : Option KalenderTag) (ergebnis : Ausgang) : Ausgang :=
  if alterAntrag502 antrag then .nichtGeregelt else ergebnis

/-! ## Ausnahmen für ältere Verfahren (§ 502 Abs 2 bis 4 und 6) -/

/-- **§ 502 Abs 2 und 4 Satz 2:** Gilt § 33 Abs 1 (Verbindung) für das Verfahren? Für neue immer, für ältere, wenn die Verfahren beim selben Gericht anhängig sind, auch nach einer Überweisung nach Abs 4.
    * @key p502/abs2
    * @key p502/abs4/satz2 -/
def verbindung502 (eingelangt : KalenderTag) (beimSelbenGericht : Bool) : Bool :=
  nachStichtag502 eingelangt || beimSelbenGericht

/-- Gilt neues Recht, das auch auf die an einem bestimmten Tag anhängigen Verfahren anzuwenden ist? Für jedes Verfahren, das ab diesem Tag eingelangt oder an ihm noch anhängig ist. Endet ein älteres an diesem Tag, `offen` (die Stunde ist keine Eingabe). Ende vor dem Einlangen unmöglich (`none`).
    * Keine eigene Stelle; Baustein für § 502 Abs 3 und für `Uebergang484.anhaengig484`. -/
def anhaengig502 (am : Datum) (eingelangt : KalenderTag) (beendet : Option KalenderTag) : Option Wertung :=
  match beendet with
  | none => some .ja
  | some b =>
    if Datum.lt b.val eingelangt.val then none
    else if !Datum.lt eingelangt.val am then some .ja
    else if Datum.lt b.val am then some .nein
    else if b.val = am then some .offen
    else some .ja

/-- **§ 502 Abs 3:** Gelten §§ 292f und 292g für das Verfahren? Für neue immer, für ältere, wenn sie am 1. Juli 2021 noch anhängig waren. Am 1. Juli 2021 beendet: `offen`. Ein Ende vor dem Einlangen des Antrags ist unmöglich (`none`).
    * @key p502/abs3 -/
def drittschuldner502 (eingelangt : KalenderTag) (beendet : Option KalenderTag) : Option Wertung :=
  anhaengig502 ⟨2021, 7, 1⟩ eingelangt beendet

/-- **§ 502 Abs 4 Satz 1:** Ist ein älteres Exekutionsverfahren auf bewegliche Sachen an ein anderes Gericht zu überweisen? Nur bei einem Antrag auf Fortsetzung oder neuerlichen Vollzug (`weiterantrag`) und nur, wenn das andere Gericht nach den §§ 4 ff zuständig ist (`zustaendig`, Ausgang etwa nach `Zustaendigkeit3.oertlichZustaendig4`) und bei ihm schon ein solches Verfahren anhängig ist. Sonst sagt Abs 4 nichts.
    * @key p502/abs4/satz1 -/
def ueberweisung502 (eingelangt : KalenderTag) (weiterantrag dortAnhaengig : Bool) (zustaendig : Ausgang) : Ausgang :=
  if nachStichtag502 eingelangt || !weiterantrag || !dortAnhaengig then .nichtGeregelt
  else match zustaendig with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 502 Abs 6 Satz 2:** Ist die Eintragung in die Verwalterliste in Exekutionssachen zu übernehmen? Eine Eintragung in die Zwangsverwalterliste ja; zu anderen sagt der Satz nichts.
    * @key p502/abs6/satz2 -/
def uebernahme502 (inZwangsverwalterliste : Bool) : Ausgang :=
  if inZwangsverwalterliste then .besteht else .nichtGeregelt

/-! ## Stichtag des § 74b (§ 506) -/

/-- Der letzte Tag, für dessen Exekutionsanträge § 74b noch nicht gilt: der 30. September 2026. -/
def stichtag506 : Datum := ⟨2026, 9, 30⟩

/-- **§ 506 Z 1:** Gilt § 74b für den Fall? Der Exekutionsantrag muss nach dem 30. September 2026 ‚gestellt‘ sein. `abgesendet` und `eingelangt` sind die Tage der Absendung und des Einlangens bei Gericht. Liegen beide auf derselben Seite, steht das Ergebnis fest; sonst `offen` (Lesart). Einlangen vor der Absendung ist unmöglich (`none`).
    * @key p506/t1/satz1
    * @key p506/z1 -/
def anwendbar506 (abgesendet eingelangt : KalenderTag) : Option Wertung :=
  if Datum.lt eingelangt.val abgesendet.val then none
  else if Datum.lt stichtag506 abgesendet.val then some .ja
  else if Datum.lt stichtag506 eingelangt.val then some .offen
  else some .nein

/-- Das Ergebnis einer Bestimmung unter Beachtung des § 506 Z 1: vor dem Stichtag ‚nicht geregelt‘; ist die Anwendung offen, `offen`, außer die Bestimmung regelt den Fall ohnehin nicht.
    * @key p506/z1 -/
def nach506 (abgesendet eingelangt : KalenderTag) (ergebnis : Ausgang) : Option Ausgang :=
  (anwendbar506 abgesendet eingelangt).map fun w => match w with
    | .ja => ergebnis
    | .nein => .nichtGeregelt
    | .offen => if ergebnis = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 506 Z 2:** Ist die geltende Fassung des § 474 Abs 1 (Fahrtkosten, `Vollzugsgebiete474`) an dem Tag in Kraft? BGBl. I Nr. 62/2026 wurde am 29. Juli 2026 kundgemacht (Kundmachungsdatum im RIS); der folgende Tag ist der 30. Juli 2026.
    * @key p506/z2 -/
def inkraft506 (tag : KalenderTag) : Bool := Datum.lt ⟨2026, 7, 29⟩ tag.val

/-! ## Sätze -/

/-- **Grenze des § 502:** 30. Juni 2021 altes Recht, 1. Juli 2021 neues. -/
theorem nachStichtag502_grenze :
    nachStichtag502 (kt 2021 6 30) = false ∧ nachStichtag502 (kt 2021 7 1) = true := by decide

/-- **Grenztage je Absatz:** Abs 1 und 5 bis 9 mit dem 30. Juni und dem 1. Juli 2021. Für die Vollzugsgebühr genügt ein späterer Antrag auf Neuvollzug. -/
theorem stichtag502_je_absatz :
    anwendbar502 (.inkraft (kt 2021 6 30)) = false ∧ anwendbar502 (.inkraft (kt 2021 7 1)) = true ∧
    anwendbar502 (.exekutionsantrag (kt 2021 6 30)) = false ∧ anwendbar502 (.exekutionsantrag (kt 2021 7 1)) = true ∧
    anwendbar502 (.beitritt (kt 2021 6 30)) = false ∧ anwendbar502 (.beitritt (kt 2021 7 1)) = true ∧
    anwendbar502 (.verfuegungsantrag (kt 2021 6 30)) = false ∧ anwendbar502 (.verfuegungsantrag (kt 2021 7 1)) = true ∧
    anwendbar502 (.rechtshandlung (kt 2021 6 30)) = false ∧ anwendbar502 (.rechtshandlung (kt 2021 7 1)) = true ∧
    anwendbar502 (.vollzugsgebuehr (kt 2021 6 30) none) = false ∧ anwendbar502 (.vollzugsgebuehr (kt 2021 7 1) none) = true ∧
    anwendbar502 (.vollzugsgebuehr (kt 2020 3 2) (some (kt 2021 6 30))) = false ∧
    anwendbar502 (.vollzugsgebuehr (kt 2020 3 2) (some (kt 2021 7 1))) = true ∧
    anwendbar502 (.amtshandlung (kt 2021 6 30)) = false ∧ anwendbar502 (.amtshandlung (kt 2021 7 1)) = true := by decide

/-- **Befund (§ 502, für alle Absätze und Ergebnisse):** Gilt das neue Recht nicht, ist das Ergebnis ‚nicht geregelt‘; gilt es, bleibt das Ergebnis der Bestimmung. -/
theorem nach502_altfall (a : Anknuepfung502) (x : Ausgang) :
    (anwendbar502 a = false → nach502 a x = .nichtGeregelt) ∧ (anwendbar502 a = true → nach502 a x = x) := by
  constructor <;> intro h <;> simp [nach502, h]

/-- **§ 502 Abs 7:** Antrag vom 30. Juni 2021 ‚nicht geregelt‘, vom 1. Juli 2021 das Ergebnis der Bestimmung; ohne Antrag (von Amts wegen) ebenso. -/
theorem verfuegung502_grenze (x : Ausgang) :
    verfuegung502 (some (kt 2021 6 30)) x = .nichtGeregelt ∧ verfuegung502 (some (kt 2021 7 1)) x = x ∧ verfuegung502 none x = x := by
  cases x <;> decide

/-- **§ 502 Abs 2 und 4 Satz 2:** Ein älteres Verfahren wird nur beim selben Gericht nach § 33 Abs 1 verbunden, ein neues ohne diese Voraussetzung des Übergangsrechts. -/
theorem verbindung502_beispiele :
    verbindung502 (kt 2021 6 30) true = true ∧ verbindung502 (kt 2021 6 30) false = false ∧
    verbindung502 (kt 2021 7 1) false = true := by decide

/-- **§ 502 Abs 3:** Antrag vom 2. März 2020: noch anhängig oder erst am 2. Juli 2021 beendet `ja`, am 1. Juli 2021 beendet `offen`, am 30. Juni 2021 beendet `nein`. Neues Verfahren `ja`, auch wenn es noch am 1. Juli 2021 endet. Ende vor dem Einlangen unmöglich. -/
theorem drittschuldner502_beispiele :
    drittschuldner502 (kt 2020 3 2) none = some .ja ∧
    drittschuldner502 (kt 2020 3 2) (some (kt 2021 7 2)) = some .ja ∧
    drittschuldner502 (kt 2020 3 2) (some (kt 2021 7 1)) = some .offen ∧
    drittschuldner502 (kt 2020 3 2) (some (kt 2021 6 30)) = some .nein ∧
    drittschuldner502 (kt 2021 7 1) (some (kt 2021 7 1)) = some .ja ∧
    drittschuldner502 (kt 2020 3 2) (some (kt 2020 3 1)) = none ∧
    drittschuldner502 (kt 2020 3 2) (some (kt 2020 3 2)) = some .nein := by decide

/-- **§ 502 Abs 4 Satz 1 (alle Voraussetzungen):** Die Überweisung besteht genau dann, wenn der Antrag bis 30. Juni 2021 eingelangt ist, ein Antrag auf Fortsetzung oder neuerlichen Vollzug vorliegt, beim anderen Gericht ein Verfahren anhängig und es zuständig ist. -/
theorem ueberweisung502_gdw (t : KalenderTag) (w d : Bool) (z : Ausgang) :
    ueberweisung502 t w d z = .besteht ↔ nachStichtag502 t = false ∧ w = true ∧ d = true ∧ z = .besteht := by
  cases h : nachStichtag502 t <;> cases w <;> cases d <;> cases z <;> simp [ueberweisung502, h]

/-- **§ 502 Abs 4 Satz 1:** Ungeklärte Zuständigkeit bleibt `offen`; andere Eintragungen als solche der Zwangsverwalterliste nennt Abs 6 Satz 2 nicht. -/
theorem ueberweisung502_offen :
    ueberweisung502 (kt 2021 6 30) true true .offen = .offen ∧ ueberweisung502 (kt 2021 7 1) true true .offen = .nichtGeregelt ∧
    uebernahme502 true = .besteht ∧ uebernahme502 false = .nichtGeregelt := by decide

/-- **Grenze des § 506 Z 1:** Am 30. September 2026 abgesendet und eingelangt `nein`; am 1. Oktober 2026 `ja`; am 30. September abgesendet und am 1. Oktober eingelangt `offen`; Einlangen vor der Absendung unmöglich. -/
theorem anwendbar506_beispiele :
    anwendbar506 (kt 2026 9 30) (kt 2026 9 30) = some .nein ∧ anwendbar506 (kt 2026 10 1) (kt 2026 10 1) = some .ja ∧
    anwendbar506 (kt 2026 9 30) (kt 2026 10 1) = some .offen ∧ anwendbar506 (kt 2026 10 1) (kt 2026 9 30) = none := by decide

/-- **§ 506 Z 1 (für alle Ergebnisse):** Vor dem Stichtag ‚nicht geregelt‘, danach das Ergebnis der Bestimmung; dazwischen `offen`, wenn die Bestimmung den Fall regelt. -/
theorem nach506_grenze (x : Ausgang) :
    nach506 (kt 2026 9 30) (kt 2026 9 30) x = some .nichtGeregelt ∧ nach506 (kt 2026 10 1) (kt 2026 10 1) x = some x ∧
    (x ≠ .nichtGeregelt → nach506 (kt 2026 9 30) (kt 2026 10 1) x = some .offen) ∧
    nach506 (kt 2026 9 30) (kt 2026 10 1) .nichtGeregelt = some .nichtGeregelt := by
  cases x <;> decide

/-- **Grenze des § 506 Z 2:** Am 29. Juli 2026 (Kundmachung) noch nicht, am 30. Juli 2026 in Kraft. -/
theorem inkraft506_grenze : inkraft506 (kt 2026 7 29) = false ∧ inkraft506 (kt 2026 7 30) = true := by decide

end AustrianLawLean.EO.Uebergang502
