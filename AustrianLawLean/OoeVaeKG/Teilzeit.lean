import AustrianLawLean.NOeVKG.Teilzeit
import AustrianLawLean.OoeVaeKG.Karenz

/-!
# Oö. Väter-Karenzgesetz: Teilzeitbeschäftigung des Beamten (§§ 9, 10 und 16)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Väter-Karenzgesetz, Gesetzesnummer 20000108, Fassung am 29. Dezember 2026. § 9
(`LOO40011761`) und § 10 (`LOO40011762`) gelten seit 1. Jänner 2011, § 16 (`LOO40004951`) seit 1. Jänner 2003. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 9 Abs 1**: „Der Beamte kann die Herabsetzung der Wochendienstzeit bis zur Hälfte (Teilzeitbeschäftigung) bis zum Ablauf des vierten
  Lebensjahres des Kindes in Anspruch nehmen, wenn keine Karenz in Anspruch genommen wird. Nimmt gleichzeitig auch die Mutter eine
  Teilzeitbeschäftigung in Anspruch, besteht der Anspruch auf Teilzeitbeschäftigung nur bis zum Ablauf des zweiten Lebensjahres des Kindes.“
* **§ 9 Abs 1a**: „Bis längstens zur Vollendung des 36. Lebensmonats des Kindes ist abweichend von Abs. 1 auch eine Teilzeitbeschäftigung im
  Ausmaß unter der Hälfte der für die Vollbeschäftigung erforderlichen regelmäßigen Wochendienstzeit zulässig.“
* **§ 9 Abs 2**: „Bei gleichzeitiger Inanspruchnahme der Teilzeitbeschäftigung mit der Mutter kann die Teilzeitbeschäftigung des Beamten über
  den Ablauf des zweiten Lebensjahres des Kindes hinaus um die Anzahl der Monate verlängert werden, um die die Mutter ihre
  Teilzeitbeschäftigung vor Ablauf des zweiten Lebensjahres verkürzt.“
* **§ 9 Abs 5**: „Die Teilzeitbeschäftigung kann zwischen den Eltern nur einmal geteilt werden. Die Teilzeitbeschäftigung des Beamten muss
  mindestens zwei Monate dauern und beginnt“
* **§ 9 Abs 6**: „Lehnt die Dienstbehörde die begehrte Teilzeitbeschäftigung innerhalb von zwei Wochen nach der Meldung ab, so hat der Beamte
  binnen weiteren zwei Wochen bekanntzugeben, ob er anstelle der Teilzeitbeschäftigung eine Karenz in Anspruch nehmen will.“
* **§ 9 Abs 7**: „Wenn auch die Mutter im Landesdienst steht, darf der Mutter und dem Beamten zusammen Teilzeitbeschäftigung nur soweit
  gewährt werden, als die verbleibende Wochendienstzeit zusammen die volle regelmäßige Wochendienstzeit nicht unterschreitet.“
* **§ 9 Abs 8**: „Eine Teilzeitbeschäftigung darf nur dann abgelehnt werden, wenn der Beamte infolge der Teilzeitbeschäftigung aus wichtigen
  dienstlichen Gründen weder im Rahmen seines bisherigen Arbeitsplatzes noch auf einem anderen seiner dienstlichen Stellung zumindest
  entsprechenden Arbeitsplatz verwendet werden könnte.“
* **§ 10 Abs 1**: „Wird anstelle von Karenz Teilzeitbeschäftigung in Anspruch genommen, beträgt die zulässige Dauer der
  Teilzeitbeschäftigung die doppelte Anzahl der nicht in Anspruch genommenen Monate einer Karenz gemäß § 5.“
* **§ 16**: „§ 9 Abs. 1a gilt für Teilzeitbeschäftigungen, die zur Betreuung von Kindern, die ab dem 1. Jänner 2002 geboren wurden, in
  Anspruch genommen werden.“

Zählweise (Annahmen, nicht im Wortlaut): Monate und Lebensmonate wie in `NOeVKG.Karenzurlaub.fristEnde`. Die Wochendienstzeit wird in
Minuten gezählt (kleinste Einheit; Wochenstunden mal 60). ‚Herabsetzung bis zur Hälfte‘ heißt: es bleibt mindestens die Hälfte.
Der Rahmen der Verschiebung von Meldefristen (§ 9 Abs 6, § 10 Abs 3) ist eine Eingabe (`Fristende.Regel`).

## Geltungsbeginn

§§ 9 und 10 stehen in der gerechneten Fassung seit 1. Jänner 2011. Funktionen mit einer Geburt, Übernahme, einem Beginn, Ende oder einer
Meldung davor geben `none` oder `offen`. Die Vorfassung verlangte mindestens drei statt zwei Monate Teilzeit und im Anschluss immer drei
Monate Vorlauf, die Fassung von 2002 kannte § 9 Abs 1a noch nicht;
die Vorfassungen (§ 9: `LOO40004949`, `LOO40002690`, `LOO40000871`; § 10: `LOO40004950`, `LOO40002691`, `LOO40000872`) sind nicht
gerechnet.

## Befunde

* **Teilzeit ohne Karenz bis zum vierten Geburtstag, gleichzeitig mit der Mutter nur bis zum zweiten** (`ooevaekg_teilzeit_monate_beispiele`).
* **Unter der Hälfte nur bis zum 36. Lebensmonat** (`unter_haelfte_grenze`): bei einem Kind vom 1. März 2027 zum letzten Mal am
  28. Februar 2030.
* **Zwei Lesarten für die Frist nach einer Ablehnung** (§ 9 Abs 6 letzter Satz): ‚binnen weiteren zwei Wochen‘ kann ab der Ablehnung oder
  ab dem Ablauf der ersten zwei Wochen laufen; dazwischen ist das Ergebnis `offen` (`nachAblehnung`). Die Frist läuft gegenüber der
  Dienstbehörde in einem Dienstverhältnis; die COVID-19-Gesetze des Frühjahrs 2020 (Fristen in Verfahren vor Behörden und Gerichten)
  sind nicht angewendet (Lesart).
* **Veralteter Verweis.** § 9 Abs 5 Z 2 nennt die ‚Fälle des § 2 Abs. 1 Z 2‘; § 2 Abs 1 der geltenden Fassung hat keine Ziffern. In der
  Fassung von 2002 (`LOO40002683`) war Z 2 der Fall, dass die Mutter keinen Anspruch auf Karenz hat. Das Modell rechnet Z 2 nach dem
  Wortlaut des § 9 (Mutter nicht Arbeitnehmerin).

## Zweiter Weg für Beamtinnen und Beamte des Landes

Neben diesem Gesetz gibt § 67 Oö. LBG 1993 eine Teilzeit zur Betreuung eines Kindes mit eigener Altersgrenze und eigenen
Voraussetzungen (Modul `OoeBeamteG.Teilzeit`). Die Ergebnisse hier gelten nur für den Weg nach dem Oö. Väter-Karenzgesetz.

## Nicht modelliert

* § 9 Abs 4 ist über die Monate unter und über einem Jahr Karenz gerechnet (`anspruchBisMonat`); welche Zeiten als Karenz zählen, ist
  Eingabe.
* § 9 Abs 9 (Bestätigung) und Abs 10 (einmalige Bezüge ‚in dem […] entsprechenden Ausmaß‘: Rechenweg im Gesetz nicht genannt).
* § 9 Abs 5 Z 2 zweiter Teil (Verweis auf § 2 Abs 3 zweiter Satz, verkürzte Frist bei Betriebshilfe).
* § 10 Abs 3 erster Fall (‚unverzüglich‘ bei Beginn mit der Annahme: eine Wertung) und Abs 4 (Verweis auf § 9).
-/

-- Modultabelle: §§ 9, 10, 16 Oö. VKG (Teilzeit des Beamten), keine Entscheidung | `ooevaekg_teilzeit_monate_beispiele`, `unter_haelfte_grenze`, `nachAblehnung`

namespace AustrianLawLean.OoeVaeKG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub
open AustrianLawLean.NOeVKG.Teilzeit (Teilzeitform)

/-- Beginn der gerechneten Fassung der §§ 9 und 10 (in Kraft seit 1. Jänner 2011). -/
def geltungsbeginn : Datum := ⟨2011, 1, 1⟩

/-! ## Dauer (§ 9 Abs 1 bis 4) -/

/-- § 9 Abs 1 bis 4: Bis zum Ablauf welchen Lebensmonats besteht der Anspruch? Die Staffel hat dieselben Monatszahlen wie im NÖ VKUG, daher
dieselbe Rechnung: ohne Karenz 48 Monate, gleichzeitig mit der Mutter 24 (Abs 1); Karenz nur im ersten Lebensjahr 36 bzw. 24 (Abs 3);
verschoben um die nicht genommenen (`unterMonate`) bzw. über das erste Jahr hinaus genommenen Monate (`ueberMonate`, Abs 4);
gleichzeitig kommen die Monate dazu, um die die Mutter verkürzt (Abs 2, Abs 3 Z 1). `none` für unmögliche Eingaben und wenn `unterMonate` und
`ueberMonate` beide größer als null sind: Die Eingabe ist der Saldo, unsaldiert rechnet die Funktion nicht.

‚Karenz‘ meint die Karenz beider Elternteile: Abs 3 nennt ausdrücklich auch die Karenz nach dem Oö. MSchG und gleichartigen Vorschriften,
also auch die der Mutter. `karenzGenommen`, `unterMonate` und `ueberMonate` zählen daher die Karenz beider (Lesart für Abs 1 und 4).

Lesart zu Abs 1 mit Karenz: Abs 1 setzt ‚keine Karenz‘ voraus; die Fälle mit Karenz im ersten Lebensjahr regelt Abs 3.

@key 20000108/p9/abs1
@key 20000108/p9/abs2
@key 20000108/p9/abs3
@key 20000108/p9/abs4 -/
def anspruchBisMonat (karenzGenommen : Bool) (form : Teilzeitform) (unterMonate ueberMonate mutterVerkuerztMonate : Nat) :
    Option Nat :=
  NOeVKG.Teilzeit.anspruchBisMonat karenzGenommen form unterMonate ueberMonate mutterVerkuerztMonate

theorem ooevaekg_teilzeit_monate_beispiele :
    anspruchBisMonat false .alleinOderAbwechselnd 0 0 0 = some 48 ∧
    anspruchBisMonat false .gleichzeitig 0 0 0 = some 24 ∧
    anspruchBisMonat false .gleichzeitig 0 0 2 = some 26 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 0 0 0 = some 36 ∧
    anspruchBisMonat true .gleichzeitig 0 0 0 = some 24 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 3 0 0 = some 39 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 0 5 0 = some 31 ∧
    anspruchBisMonat false .alleinOderAbwechselnd 1 0 0 = none := by decide +kernel

/-- Der letzte Tag des Anspruchs: Ablauf des Lebensmonats. `none` für Geburten vor dem 1. Jänner 2011.

@key 20000108/p9/abs1 -/
def anspruchEnde (geburt : Datum) (bisMonat : Nat) : Option Datum :=
  if Datum.lt geburt geltungsbeginn then none else some (fristEnde geburt bisMonat)

example : anspruchEnde ⟨2027, 3, 1⟩ 48 = some ⟨2031, 2, 28⟩ ∧ anspruchEnde ⟨2027, 3, 1⟩ 24 = some ⟨2029, 2, 28⟩ ∧
    anspruchEnde ⟨2011, 1, 1⟩ 48 = some ⟨2014, 12, 31⟩ ∧ anspruchEnde ⟨2010, 12, 31⟩ 48 = none := by decide +kernel

/-! ## Ausmaß (§ 9 Abs 1 und 1a, § 16) -/

/-- § 9 Abs 1 und 1a: Ist eine verbleibende Wochendienstzeit von `rest` Minuten bei voller Dienstzeit `voll` am Tag `tag` zulässig?
`ja` heißt nur, dass das Ausmaß nicht entgegensteht (Anspruchsdauer: `anspruchEnde`). Mindestens die Hälfte: immer; darunter nur bis zur
Vollendung des 36. Lebensmonats. `none` für eine Geburt vor dem 1. Jänner 2011 (§ 16 erfasst Geburten ab 2002, die Fassung davor ist nicht
gerechnet) und für keine Herabsetzung (`rest` nicht kleiner als `voll`) oder keine Dienstzeit (`rest = 0`: das wäre Karenz).

@key 20000108/p9/abs1
@key 20000108/p9/abs1a
@key 20000108/p16 -/
def ausmassZulaessig (geburt tag : Datum) (voll rest : Nat) : Option Bool :=
  if Datum.lt geburt geltungsbeginn || rest == 0 || voll ≤ rest then none
  else if voll ≤ 2 * rest then some true
  else some (Datum.le tag (fristEnde geburt 36))

theorem unter_haelfte_grenze :
    ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 2, 28⟩ 2400 1199 = some true ∧
    ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ 2400 1199 = some false ∧
    ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ 2400 1200 = some true ∧
    ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ 2400 2400 = none ∧
    ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ 2400 0 = none ∧
    ausmassZulaessig ⟨2010, 12, 31⟩ ⟨2012, 1, 1⟩ 2400 1200 = none ∧
    ausmassZulaessig ⟨2011, 1, 1⟩ ⟨2012, 1, 1⟩ 2400 1200 = some true := by decide +kernel

/-- Bei mindestens der Hälfte steht das Ausmaß an keinem Tag entgegen: Die Grenze von 36 Monaten gilt nur darunter. Wie lange der Anspruch
dauert, sagt `anspruchEnde`. -/
theorem haelfte_immer (geburt tag : Datum) (voll rest : Nat) (hg : Datum.lt geburt geltungsbeginn = false)
    (hr : rest < voll) (h0 : 0 < rest) (h : voll ≤ 2 * rest) : ausmassZulaessig geburt tag voll rest = some true := by
  unfold ausmassZulaessig
  have h1 : (rest == 0) = false := by
    cases hh : rest == 0
    · rfl
    · rw [beq_iff_eq] at hh
      omega
  have h2 : ¬ voll ≤ rest := by omega
  simp [hg, h1, h2, h]

example : ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2035, 1, 1⟩ 2400 1800 = some true :=
  haelfte_immer _ _ _ _ (by decide +kernel) (by decide) (by decide) (by decide)

/-! ## Beginn, Mindestdauer und Teilung (§ 9 Abs 5) -/

/-- Womit die Teilzeit beginnen kann (§ 9 Abs 5 Z 1 bis 4). -/
inductive Beginnart where
  /-- Z 1: nach dem Ablauf des Beschäftigungsverbots der Mutter. -/
  | nachVerbot (verbotEnde : Datum)
  /-- Z 2: acht bzw. zwölf Wochen nach der Geburt, wenn die Mutter nicht Arbeitnehmerin ist. -/
  | ohneArbeitnehmerin (zwoelfWochen : Bool)
  /-- Z 3 und 4: im Anschluss an eine Karenz oder an eine Teilzeit der Mutter. -/
  | imAnschluss (endeDavor : Datum)
  deriving DecidableEq, Repr

/-- § 9 Abs 5 Z 1 bis 4: Frühester erster Tag der Teilzeit (Lesart: der Tag nach dem Ablauf). `none` für Geburten vor dem 1. Jänner 2011.

@key 20000108/p9/abs5 -/
def fruehesterBeginn (geburt : Datum) : Beginnart → Option Datum
  | art => if Datum.lt geburt geltungsbeginn then none else some <| match art with
    | .nachVerbot e => e.plusTage 1
    | .ohneArbeitnehmerin zwoelf => geburt.plusTage (if zwoelf then 85 else 57)
    | .imAnschluss e => e.plusTage 1

example : fruehesterBeginn ⟨2027, 3, 1⟩ (.nachVerbot ⟨2027, 4, 26⟩) = some ⟨2027, 4, 27⟩ ∧
    fruehesterBeginn ⟨2027, 3, 1⟩ (.ohneArbeitnehmerin false) = some ⟨2027, 4, 27⟩ ∧
    fruehesterBeginn ⟨2027, 3, 1⟩ (.ohneArbeitnehmerin true) = some ⟨2027, 5, 25⟩ ∧
    fruehesterBeginn ⟨2027, 3, 1⟩ (.imAnschluss ⟨2028, 2, 29⟩) = some ⟨2028, 3, 1⟩ ∧
    fruehesterBeginn ⟨2010, 12, 31⟩ (.imAnschluss ⟨2012, 2, 29⟩) = none := by decide +kernel

/-- § 9 Abs 5 Satz 1 und 2: höchstens eine Teilung zwischen den Eltern, und der Abschnitt des Beamten dauert mindestens zwei Monate (Lesart
der Zählung wie beim NÖ Vater-Karenzurlaub). `false` heißt, dass eine der beiden Grenzen verletzt ist; `true` nur, dass beide nicht entgegenstehen. `none` für einen Beginn vor dem
1. Jänner 2011 (bis dahin mindestens drei Monate).

@key 20000108/p9/abs5 -/
def teilungUndDauerZulaessig (teilungen : Nat) (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn geltungsbeginn then none else some (decide (teilungen ≤ 1) && dauerZweiMonateReicht beginn ende)

example : teilungUndDauerZulaessig 1 ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ = some true ∧ teilungUndDauerZulaessig 1 ⟨2027, 5, 1⟩ ⟨2027, 6, 29⟩ = some false ∧
    teilungUndDauerZulaessig 2 ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ = some false ∧ teilungUndDauerZulaessig 1 ⟨2011, 1, 1⟩ ⟨2011, 2, 28⟩ = some true ∧
    teilungUndDauerZulaessig 1 ⟨2010, 12, 31⟩ ⟨2011, 6, 30⟩ = none := by decide +kernel

/-! ## Meldung (§ 9 Abs 6) -/

/-- § 9 Abs 6 Satz 1: spätestens acht Wochen nach der Geburt, mit dem Nachweis, dass die Mutter keine Karenz nimmt. Ohne Nachweis `nein`.
Der Rahmen der Verschiebung ist die Eingabe `r`; für eine Geburt vor dem 1. Jänner 2011 `offen` (Vorfassung nicht gerechnet).

@key 20000108/p9/abs6/satz1 -/
def meldungNachGeburt (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt tag : Datum) (nachweisKeineKarenz : Bool) :
    Wertung.Wertung :=
  if Datum.lt geburt geltungsbeginn then .offen else NOeVKG.Teilzeit.meldungTeilzeitFruehestens r k geburt tag nachweisKeineKarenz

/- Geburt am 6. März 2027: Der 56. Tag ist Samstag, der 1. Mai; nach Art 5 EuFrÜb ist Montag, der 3. Mai, noch rechtzeitig. -/
example : meldungNachGeburt .art5 Fristende.kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 5, 3⟩ true = .ja ∧
    meldungNachGeburt .art5 Fristende.kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 5, 4⟩ true = .nein ∧
    meldungNachGeburt .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .nein := by decide +kernel

/-- § 9 Abs 6 Satz 2: Im Anschluss an eine Karenz oder Teilzeit der Mutter spätestens drei Monate vor deren Ende; dauert diese weniger als drei
Monate (Lesart: `ende` liegt vor dem letzten Tag der Dreimonatsfrist ab `beginn`), spätestens zwei Monate vor dem Ende. `offen` für ein Ende
vor dem 1. Jänner 2011 (bis dahin immer drei Monate).

@key 20000108/p9/abs6/satz2 -/
def meldungImAnschluss (mutterBeginn mutterEnde tag : Datum) : Wertung.Wertung :=
  if Datum.lt mutterEnde geltungsbeginn then .offen
  else spaetestensMonateVor (if Datum.lt mutterEnde (fristEnde mutterBeginn 3) then 2 else 3) mutterEnde tag

example : meldungImAnschluss ⟨2027, 5, 1⟩ ⟨2028, 2, 29⟩ ⟨2027, 11, 29⟩ = .ja ∧
    meldungImAnschluss ⟨2027, 5, 1⟩ ⟨2028, 2, 29⟩ ⟨2027, 12, 1⟩ = .nein ∧
    meldungImAnschluss ⟨2027, 5, 1⟩ ⟨2027, 7, 31⟩ ⟨2027, 4, 30⟩ = .ja ∧
    meldungImAnschluss ⟨2027, 5, 1⟩ ⟨2027, 7, 31⟩ ⟨2027, 5, 3⟩ = .nein ∧
    meldungImAnschluss ⟨2027, 5, 1⟩ ⟨2027, 7, 30⟩ ⟨2027, 5, 28⟩ = .ja ∧
    meldungImAnschluss ⟨2010, 5, 1⟩ ⟨2010, 12, 31⟩ ⟨2010, 1, 1⟩ = .offen := by decide +kernel

/-- § 9 Abs 6 Satz 3: Ist am Tag `tag` noch rechtzeitig gesagt, ob nach einer Ablehnung statt der Teilzeit Karenz genommen wird? ‚binnen weiteren
zwei Wochen‘: Lesart A ab der Ablehnung, Lesart B ab dem Ende der ersten zwei Wochen. Bis zum früheren Ende `ja`, nach dem späteren `nein`,
dazwischen `offen`; ein freier letzter Tag rückt nach der Regel `r` (Eingabe). Ohne Ablehnung in den zwei Wochen ist nichts bekanntzugeben
(`none`), ebenso bei einer Ablehnung vor der Meldung; fällt das Ende der ersten zwei Wochen auf einen freien Tag und die Ablehnung in die
Verschiebung, `offen`. Für eine Meldung vor dem 1. Jänner 2011 (oder einen Tag vor 2000) `offen`.

@key 20000108/p9/abs6/satz3 -/
def nachAblehnung (r : Fristende.Regel) (k : Fristende.Fristkalender) (meldung ablehnung tag : Datum) : Option Wertung.Wertung :=
  if Datum.lt meldung geltungsbeginn || tag.jahr < 2000 then some .offen
  else
    let erste := r.ende k (meldung.plusTage 14).toTag
    if Datum.lt ablehnung meldung || erste.spaet < ablehnung.toTag then none
    else if erste.frueh < ablehnung.toTag then some .offen
    else
      let frueh := (r.ende k (ablehnung.plusTage 14).toTag).frueh
      let spaet := (r.ende k (erste.spaet + 14)).spaet
      some ((Fristende.Ende.aus frueh spaet).rechtzeitig tag.toTag)

/- Meldung am 1. April 2027, Ablehnung am 8. April: bis 22. April sicher rechtzeitig, nach dem 29. April (Donnerstag) sicher nicht. -/
theorem nachAblehnung_grenzen :
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 22⟩ = some .ja ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 23⟩ = some .offen ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 29⟩ = some .offen ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 30⟩ = some .nein ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 15⟩ ⟨2027, 4, 29⟩ = some .ja ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 16⟩ ⟨2027, 4, 29⟩ = none ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ = none ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨1999, 4, 29⟩ = some .offen ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 5, 13⟩ ⟨2027, 5, 14⟩ ⟨2027, 6, 11⟩ = some .offen ∧
    nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 5, 13⟩ ⟨2027, 5, 14⟩ ⟨2027, 6, 12⟩ = some .nein := by decide +kernel

/-! ## Beide im Landesdienst und Ablehnung (§ 9 Abs 7 und 8) -/

/-- § 9 Abs 7: Stehen beide im Landesdienst, darf die verbleibende Dienstzeit beider zusammen die volle Wochendienstzeit nicht unterschreiten.
`false` heißt nicht zulässig; `true` nur, dass Abs 7 nicht entgegensteht. Steht die Mutter nicht im Landesdienst, gilt Abs 7 nicht.

@key 20000108/p9/abs7 -/
def zusammenDeckt (mutterImLandesdienst : Bool) (voll restVater restMutter : Nat) : Bool :=
  !mutterImLandesdienst || decide (voll ≤ restVater + restMutter)

example : zusammenDeckt true 2400 1200 1200 = true ∧ zusammenDeckt true 2400 1200 1199 = false ∧
    zusammenDeckt false 2400 600 600 = true := by decide +kernel

/-- § 9 Abs 8: Die Ablehnung ist nur zulässig, wenn die Verwendung aus wichtigen dienstlichen Gründen weder auf dem bisherigen noch auf einem
anderen zumindest entsprechenden Arbeitsplatz möglich wäre. `nicht…` heißt ‚die Verwendung dort ist nicht möglich‘. Ist sie auf einem der
beiden möglich, steht `nein` fest; `ja` heißt nur, dass Abs 8 nicht entgegensteht.

@key 20000108/p9/abs8 -/
def ablehnungNichtAusgeschlossen (nichtAufBisherigem nichtAufAnderem : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und nichtAufBisherigem nichtAufAnderem

theorem ablehnung_braucht_beide : ablehnungNichtAusgeschlossen .nein .offen = .nein ∧ ablehnungNichtAusgeschlossen .offen .nein = .nein ∧
    ablehnungNichtAusgeschlossen .ja .ja = .ja ∧ ablehnungNichtAusgeschlossen .ja .offen = .offen := by decide +kernel

/-! @nicht-modelliert 20000108/p9/abs9: Bestätigung auf Verlangen, keine Rechenregel.
@nicht-modelliert 20000108/p9/abs10: Die Bezüge ‚in dem […] entsprechenden Ausmaß‘; den Rechenweg (nach Tagen, Monaten, Stunden) nennt der Text nicht.
@nicht-modelliert 20000108/p10/abs2: Die Zeitpunkte des Beginns sind nicht gerechnet, nur die Meldefrist im Anschluss (Abs 3).
@nicht-modelliert 20000108/p10/abs4: Verweis auf § 9; dessen Regeln stehen oben. -/

/-! ## Adoptiv- und Pflegevater (§ 10) -/

/-- § 10 Abs 1: zulässige Dauer in Monaten, das Doppelte der nicht genommenen Karenzmonate nach § 5. `none` für eine Übernahme vor dem
1. Jänner 2011 oder mehr als 24 nicht genommene Monate (mehr Karenz gibt § 5 nicht). Die kürzere Stufe des § 5 (etwa sechs Monate bei
älteren Kindern) prüft die Funktion nicht; die Eingabe darf sie nicht überschreiten.

@key 20000108/p10/abs1 -/
def adoptivTeilzeitMonate (uebernahme : Datum) (nichtGenommeneMonate : Nat) : Option Nat :=
  if Datum.lt uebernahme geltungsbeginn || 24 < nichtGenommeneMonate then none else some (2 * nichtGenommeneMonate)

example : adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 4 = some 8 ∧ adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 24 = some 48 ∧
    adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 25 = none ∧ adoptivTeilzeitMonate ⟨2011, 1, 1⟩ 1 = some 2 ∧
    adoptivTeilzeitMonate ⟨2010, 12, 31⟩ 4 = none := by decide +kernel

/-- § 10 Abs 3 Fälle des Abs 2 Z 2 und 3: im Anschluss an eine Karenz oder Teilzeit der Mutter spätestens drei Monate vor deren Ende, bei einer
kürzeren Zeit der Mutter spätestens zwei Monate davor. Dieselbe Rechnung wie § 9 Abs 6 Satz 2.

@key 20000108/p10/abs3 -/
def adoptivMeldungImAnschluss (mutterBeginn mutterEnde tag : Datum) : Wertung.Wertung :=
  meldungImAnschluss mutterBeginn mutterEnde tag

example : adoptivMeldungImAnschluss ⟨2027, 5, 1⟩ ⟨2028, 2, 29⟩ ⟨2027, 11, 29⟩ = .ja ∧
    adoptivMeldungImAnschluss ⟨2027, 5, 1⟩ ⟨2028, 2, 29⟩ ⟨2027, 12, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeVaeKG.Teilzeit
