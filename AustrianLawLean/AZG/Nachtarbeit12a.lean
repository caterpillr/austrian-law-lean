import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachtarbeit (§§ 12a bis 12d AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 12a (`NOR40144626`), § 12b
(`NOR40034220`), § 12c (`NOR40034221`), § 12d (`NOR40034222`). Die §§ 12a bis 12d gelten seit 1. August 2002 (§ 34 Abs 14), § 12a Abs 3
in dieser Fassung seit 1. Jänner 2013 (§ 34 Abs 25). Ältere Fassungen sind nicht gelesen.

Zitate:
* **§ 12a AZG:**
  * § 12a Abs 1: „Als Nacht im Sinne dieses Bundesgesetzes gilt die Zeit zwischen 22.00 Uhr und 05.00 Uhr.“
  * § 12a Abs 2 Satz 1: „Nachtarbeitnehmer im Sinne dieses Bundesgesetzes sind Arbeitnehmer, die“
  * § 12a Abs 2 Z 1: „regelmäßig oder“
  * § 12a Abs 2 Z 2: „sofern der Kollektivvertrag nicht anderes vorsieht, in mindestens 48 Nächten im Kalenderjahr“
  * § 12a Abs 2 Schlussteil: „während der Nacht mindestens drei Stunden arbeiten.“
  * § 12a Abs 3: „Nachtschwerarbeiter im Sinne dieses Abschnittes sind Nachtarbeitnehmer, die Nachtarbeit im Sinne des Abs. 1 unter den in Art. VII Abs. 2 oder 4, einer Verordnung nach Art. VII Abs. 3 oder eines Kollektivvertrages gemäß Art. VII Abs. 6 NSchG genannten Bedingungen leisten.“
  * § 12a Abs 4 Satz 1: „Beträgt in den Fällen der Arbeitsbereitschaft gemäß § 5 die durchschnittliche tägliche Normalarbeitszeit der Nachtarbeitnehmer innerhalb eines Durchrechnungszeitraumes von 26 Wochen mehr als acht Stunden, so gebühren zusätzliche Ruhezeiten.“
  * § 12a Abs 4 Satz 2: „Von der Summe aller Überschreitungen abzüglich der Summe aller Unterschreitungen der täglichen Normalarbeitszeit von acht Stunden im Durchrechnungszeitraum sind insgesamt zwei Drittel als zusätzliche Ruhezeiten zu gewähren.“
  * § 12a Abs 5 Satz 1: „Soweit nach diesem Bundesgesetz eine Tagesarbeitszeit von mehr als acht Stunden zulässig ist, darf für Nachtschwerarbeiter die durchschnittliche Arbeitszeit an Nachtarbeitstagen innerhalb eines Durchrechnungszeitraumes von 26 Wochen einschließlich der Überstunden acht Stunden nur dann überschreiten, wenn dies durch Normen der kollektiven Rechtsgestaltung zugelassen wird.“
  * § 12a Abs 5 Satz 2: „In diesen Fällen gebühren zusätzliche Ruhezeiten im Gesamtausmaß der Summe aller Überschreitungen abzüglich der Summe aller Unterschreitungen der Tagesarbeitszeit von acht Stunden an Nachtarbeitstagen im Durchrechnungszeitraum.“
  * § 12a Abs 6 Satz 1: „Soweit die zusätzlichen Ruhezeiten nach Abs. 4 und 5 nicht bereits während des Durchrechnungszeitraumes gewährt werden, sind die zusätzlichen Ruhezeiten bis zum Ablauf von vier Kalenderwochen nach Ende des Durchrechnungszeitraumes, bei Schichtarbeit bis zum Ende des nächstfolgenden Schichtturnusses, zu gewähren.“
  * § 12a Abs 6 Satz 2: „Jede zusätzliche Ruhezeit hat mindestens zwölf Stunden zu betragen und kann in Zusammenhang mit einer täglichen Ruhezeit nach § 12 oder einer wöchentlichen Ruhezeit nach dem Arbeitsruhegesetz, BGBl. Nr. 144/1983, gewährt werden.“
  * § 12a Abs 7: „§ 5 Abs. 3 ist auf Nachtarbeitnehmer nicht anzuwenden.“
* **§ 12b AZG:**
  * § 12b Abs 1: „Der Nachtarbeitnehmer hat Anspruch auf unentgeltliche Untersuchungen des Gesundheitszustandes gemäß § 51 ArbeitnehmerInnenschutzgesetz (ASchG), BGBl. Nr. 450/1994, und zwar vor Aufnahme der Tätigkeit und danach in Abständen von zwei Jahren, nach Vollendung des 50. Lebensjahres oder nach zehn Jahren als Nachtarbeitnehmer in jährlichen Abständen.“
  * § 12b Abs 2 Satz 1: „Abweichend von § 12a Abs. 1 und 2 gelten für den Anspruch auf Untersuchungen die folgenden Definitionen:“
  * § 12b Abs 2 Z 1: „als Nacht gilt die Zeit zwischen 22.00 Uhr und 06.00 Uhr;“
  * § 12b Abs 2 Z 2: „Nachtarbeitnehmer sind Arbeitnehmer, die regelmäßig oder in mindestens 30 Nächten im Kalenderjahr während der Nacht mindestens drei Stunden arbeiten.“
* **§ 12c AZG:**
  * § 12c Satz 1: „Der Nachtarbeitnehmer hat auf Verlangen Anspruch gegenüber dem Arbeitgeber auf Versetzung auf einen geeigneten Tagesarbeitsplatz entsprechend den betrieblichen Möglichkeiten, wenn“
  * § 12c Z 1: „die weitere Verrichtung von Nachtarbeit die Gesundheit nachweislich gefährdet, oder“
  * § 12c Z 2: „die Bedachtnahme auf unbedingt notwendige Betreuungspflichten gegenüber Kindern bis zu zwölf Jahren dies erfordert, für die Dauer dieser Betreuungspflichten.“
* **§ 12d AZG:**
  * § 12d: „Der Arbeitgeber hat sicherzustellen, dass Nachtarbeitnehmer über wichtige Betriebsgeschehnisse, die die Interessen der Nachtarbeitnehmer berühren, informiert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §12a‘, ‚§12b‘, ‚§12c‘, ‚§12d‘ je 0 Treffer; VwGH ‚AZG §12a‘ 0 Treffer. Damit ist nicht
geprüft, ob Rechtsprechung die Bestimmungen anders zitiert. In den Entscheidungstexten:

* OGH 24. Februar 2009, 9ObA3/08v (`ECLI:AT:OGH0002:2009:009OBA00003.08V.0224.000`, zu § 12c): Ein Kollektivvertrag über Nachtarbeit,
  der Arbeitnehmern mehr gibt als § 12c (Austritt, wenn die Versetzung nicht möglich ist oder nicht binnen 14 Tagen erfolgt), gilt
  weiter. Das Gericht sah kein zwingendes Recht, das dieser günstigeren Bestimmung entgegensteht. Solche Regeln rechnet das Modell
  nicht.

Zum Begriff der Nacht und der Nachtarbeit nach dem Nachtschwerarbeitsgesetz
siehe `NSchG.Nachtschwerarbeit`; dort gilt eine andere Regel.

## Spannungen

**Wortlautfragen.**
* Zwei Begriffe von Nacht im selben Abschnitt: § 12a Abs 1 versteht darunter die Zeit von 22 bis 5 Uhr (Nachtarbeitnehmer: regelmäßig
  oder in 48 Nächten), § 12b Abs 2 für die Untersuchungen die Zeit von 22 bis 6 Uhr (regelmäßig oder in 30 Nächten). Wer nur zwischen
  5 und 6 Uhr zu den drei Stunden kommt, hat Anspruch auf Untersuchungen, ohne Nachtarbeitnehmer zu sein
  (`azg_untersuchung_ohne_nachtarbeit`).
* § 12a Abs 6 Satz 1 sagt ‚bis zum Ablauf von vier Kalenderwochen nach Ende des Durchrechnungszeitraumes‘. Ob 28 Tage oder vier ganze
  Kalenderwochen gemeint sind, ist nicht entschieden; dazwischen ist das Ergebnis `offen`.
* § 12c Z 2 nennt Kinder ‚bis zu zwölf Jahren‘; mit genau zwölf ist das Ergebnis `offen`.

## Befunde

* **Nachtarbeitnehmer braucht drei Stunden in der Nacht (`azg_nachtarbeitnehmer`):** Regelmäßig oder in 48 Nächten im Kalenderjahr; der
  Kollektivvertrag kann eine andere Zahl vorsehen.
* **Untersuchung ab 50 oder nach zehn Jahren jährlich (`azg_untersuchung_intervall`).**
* **Zusätzliche Ruhe: zwei Drittel oder alles (`azg_zusatzruhe`):** Bei Arbeitsbereitschaft zwei Drittel der Überschreitungen minus
  Unterschreitungen, bei Nachtschwerarbeit mit Kollektivnorm die ganze Differenz.
* **Versetzung nur nach den betrieblichen Möglichkeiten (`azg_versetzung`).**

**Annahmen:** Uhrzeiten in Minuten ab Mitternacht, eine Schicht höchstens 24 Stunden. Die zusätzliche Ruhezeit ist in Sekunden
ausgegeben, weil zwei Drittel von Minuten nicht immer ganze Minuten sind.

## Nicht modelliert

* Die Untersuchungen selbst (§ 51 ArbeitnehmerInnenschutzgesetz) und die Gefährdung der Gesundheit als medizinische Frage.
* Der Zusammenhang der zusätzlichen Ruhe mit der Ruhezeit des § 12 und der Wochenruhe (Abs 6 Satz 2, als ‚kann‘).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12a, 12b, 12c, 12d AZG | `azg_nachtarbeitnehmer`, `azg_untersuchung_ohne_nachtarbeit`, `azg_untersuchung_intervall`, `azg_zusatzruhe`, `azg_versetzung`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Nachtarbeit12a

open Grundlagen.Wertung (Wertung)

/-! ## § 12a Abs 1 bis 3 -/

/-- Minuten der Schicht (Beginn `von` in Minuten ab Mitternacht, Dauer in Minuten) in der Nacht von 22 Uhr bis `bisUhr` Uhr. Die
    Nachtfenster beginnen um 22 Uhr des Vortags, desselben Tags und des nächsten. -/
def nachtMinuten (bisUhr von dauer : Nat) : Nat :=
  let ende := von + dauer
  -- Fenster als [beginn, beginn + laenge), um einen Tag verschoben, damit keine Zahl negativ wird.
  let laenge := (24 - 22 + bisUhr) * 60
  let fenster (start : Nat) : Nat := min (ende + 1440) (start + laenge) - max (von + 1440) start
  fenster (22 * 60) + fenster (22 * 60 + 1440) + fenster (22 * 60 + 2880)

/-- § 12a Abs 1: Nacht von 22 bis 5 Uhr.
    @key p12a/abs1 -/
def minutenInDerNacht (von dauer : Nat) : Nat := nachtMinuten 5 von dauer

/-- § 12a Abs 2: Zählt die Schicht als Nacht mit mindestens drei Stunden? -/
def dreiStundenNacht (bisUhr von dauer : Nat) : Bool := decide (180 ≤ nachtMinuten bisUhr von dauer)

/-- § 12a Abs 2: Nachtarbeitnehmer: regelmäßig oder, sofern der Kollektivvertrag nichts anderes vorsieht (`kvZahl`), in mindestens 48
    Nächten im Kalenderjahr während der Nacht mindestens drei Stunden. `naechte` zählt die Nächte mit drei Stunden.
    @key p12a/abs2/satz1
    @key p12a/abs2/z1
    @key p12a/abs2/z2
    @key p12a/abs2/s1 -/
def nachtarbeitnehmer (regelmaessigDreiStunden : Wertung) (naechte : Nat) (kvZahl : Option Nat) : Wertung :=
  .oder regelmaessigDreiStunden (.ofBool (decide (kvZahl.getD 48 ≤ naechte)))

/-- § 12a Abs 3: Nachtschwerarbeiter: Nachtarbeitnehmer mit Nachtarbeit unter den Bedingungen des Art VII NSchG (oder Verordnung,
    Kollektivvertrag).
    @key p12a/abs3 -/
def nachtschwerarbeiter (nachtarbeitnehmerIst bedingungenArt7 : Wertung) : Wertung := .und nachtarbeitnehmerIst bedingungenArt7

/-! ## § 12a Abs 4 bis 7: zusätzliche Ruhezeiten -/

/-- Summe aller Überschreitungen der acht Stunden, in Minuten je Tag. -/
def ueber (tage : List Nat) : Nat := (tage.map (fun d => d - 480)).foldl (· + ·) 0

/-- Summe aller Unterschreitungen der acht Stunden. -/
def unter (tage : List Nat) : Nat := (tage.map (fun d => 480 - d)).foldl (· + ·) 0

/-- § 12a Abs 4: Für Nachtarbeitnehmer bei Arbeitsbereitschaft nach § 5 und durchschnittlich mehr als acht Stunden Normalarbeitszeit
    im Durchrechnungszeitraum von 26 Wochen zwei Drittel der Überschreitungen minus Unterschreitungen, in Sekunden. `tage`: tägliche
    Normalarbeitszeit in Minuten. `none` ohne Tage und, wenn nicht feststeht, dass es ein Nachtarbeitnehmer ist (der Absatz gibt dann
    nichts und sagt zu anderen nichts).
    @key p12a/abs4/satz1
    @key p12a/abs4/satz2 -/
def zusatzRuheSekunden4 (nachtarbeitnehmerIst : Wertung) (arbeitsbereitschaft : Bool) (tage : List Nat) : Option Nat :=
  if tage.isEmpty || nachtarbeitnehmerIst != .ja then none
  else if arbeitsbereitschaft && decide (480 * tage.length < tage.foldl (· + ·) 0) then some ((ueber tage - unter tage) * 40)
  else some 0

/-- § 12a Abs 5 Satz 1: Darf die durchschnittliche Arbeitszeit der Nachtschwerarbeiter an Nachtarbeitstagen acht Stunden überschreiten?
    Nur durch Normen der kollektiven Rechtsgestaltung. `tage`: Arbeitszeit samt Überstunden je Nachtarbeitstag in Minuten. Steht nicht
    fest, dass es ein Nachtschwerarbeiter ist, sagt der Absatz zu einem Schnitt über acht Stunden nichts (`offen`).
    @key p12a/abs5/satz1 -/
def schnittUeberAchtZulaessig (nachtschwerarbeiterIst : Wertung) (tage : List Nat) (kollektivnorm : Bool) : Wertung :=
  if tage.foldl (· + ·) 0 ≤ 480 * tage.length then .ja
  else match nachtschwerarbeiterIst with
    | .ja => .ofBool kollektivnorm
    | _ => .offen

/-- § 12a Abs 5 Satz 2: In diesen Fällen (zugelassene Überschreitung durch Nachtschwerarbeiter) die ganze Differenz als zusätzliche
    Ruhezeit, in Minuten. `none`, wenn nicht feststeht, dass es ein Nachtschwerarbeiter ist, oder wenn der Schnitt ohne kollektive
    Norm überschritten wird: Zum unzulässigen Überschreiten sagt der Satz nichts.
    @key p12a/abs5/satz2 -/
def zusatzRuheMinuten5 (nachtschwerarbeiterIst : Wertung) (tage : List Nat) (kollektivnorm : Bool) : Option Nat :=
  if nachtschwerarbeiterIst != .ja then none
  else if tage.foldl (· + ·) 0 ≤ 480 * tage.length then some 0
  else if kollektivnorm then some (ueber tage - unter tage) else none

/-- § 12a Abs 6 Satz 1: Gewährung bis zum Ablauf von vier Kalenderwochen nach Ende des Durchrechnungszeitraums (bei Schichtarbeit
    bis zum Ende des nächstfolgenden Schichtturnusses). `endeTag` und `tag` als Tageszahlen mit Wochentag 0 = Montag bei Vielfachen von 7;
    `naechsterTurnusEnde` bei Schichtarbeit. Zwischen 28 Tagen und dem Ende der vierten folgenden Kalenderwoche ist es `offen`.
    @key p12a/abs6/satz1 -/
def zusatzRuheRechtzeitig (endeTag tag : Nat) (naechsterTurnusEnde : Option Nat) : Wertung :=
  match naechsterTurnusEnde with
  | some e => .ofBool (decide (tag ≤ e))
  | none =>
    let sonntagNachVierWochen := endeTag - endeTag % 7 + 6 + 28
    if tag ≤ endeTag + 28 then .ja else if sonntagNachVierWochen < tag then .nein else .offen

/-- § 12a Abs 6 Satz 2: Jede zusätzliche Ruhezeit hat mindestens zwölf Stunden zu betragen.
    @key p12a/abs6/satz2 -/
def zusatzRuheTeilOk (minuten : Nat) : Bool := decide (720 ≤ minuten)

/-- § 12a Abs 7: § 5 Abs 3 ist auf Nachtarbeitnehmer nicht anzuwenden.
    @key p12a/abs7 -/
def paragraf5Abs3Anwendbar (nachtarbeitnehmerIst : Wertung) : Wertung := .nicht nachtarbeitnehmerIst

/-! ## § 12b: Untersuchungen -/

/-- § 12b Abs 2: Nacht von 22 bis 6 Uhr.
    @key p12b/abs2/satz1
    @key p12b/abs2/z1 -/
def minutenInDerUntersuchungsNacht (von dauer : Nat) : Nat := nachtMinuten 6 von dauer

/-- § 12b Abs 2 Z 2: Nachtarbeitnehmer für die Untersuchungen: regelmäßig oder in mindestens 30 Nächten im Kalenderjahr drei Stunden.
    @key p12b/abs2/z2 -/
def nachtarbeitnehmerFuerUntersuchung (regelmaessigDreiStunden : Wertung) (naechte : Nat) : Wertung :=
  .oder regelmaessigDreiStunden (.ofBool (decide (30 ≤ naechte)))

/-- § 12b Abs 1: Abstand der Untersuchungen in Jahren: zwei, nach Vollendung des 50. Lebensjahres oder nach zehn Jahren als
    Nachtarbeitnehmer eines. Vor Aufnahme der Tätigkeit ist immer eine Untersuchung zu gewähren.
    @key p12b/abs1 -/
def untersuchungsAbstandJahre (alter jahreAlsNachtarbeitnehmer : Nat) : Nat :=
  if 50 ≤ alter || 10 ≤ jahreAlsNachtarbeitnehmer then 1 else 2

/-! ## § 12c und § 12d -/

/-- § 12c Z 2: Kinder bis zu zwölf Jahren. -/
def kindBisZwoelf (alter : Nat) : Wertung := if alter < 12 then .ja else if alter = 12 then .offen else .nein

/-- § 12c: Anspruch auf Verlangen auf Versetzung auf einen geeigneten Tagesarbeitsplatz entsprechend den betrieblichen Möglichkeiten,
    wenn die Nachtarbeit die Gesundheit nachweislich gefährdet (Z 1) oder unbedingt notwendige Betreuungspflichten gegenüber Kindern bis
    zwölf dies erfordern (Z 2).
    @key p12c/t1/satz1
    @key p12c/z1
    @key p12c/z2 -/
def versetzung (verlangt nachtarbeitnehmerIst betrieblichMoeglich gesundheitGefaehrdet betreuungErfordert : Wertung)
    (juengstesKind : Option Nat) : Wertung :=
  .und (.und verlangt nachtarbeitnehmerIst) (.und betrieblichMoeglich
    (.oder gesundheitGefaehrdet (.und betreuungErfordert (match juengstesKind with | some a => kindBisZwoelf a | none => .nein))))

/-- § 12d: Information über wichtige Betriebsgeschehnisse, die die Interessen der Nachtarbeitnehmer berühren.
    @key p12d/t1 -/
def informationspflicht (nachtarbeitnehmerIst beruehrtInteressen : Wertung) : Wertung := .und nachtarbeitnehmerIst beruehrtInteressen

/-! ## Sätze -/

/-- Befund (§ 12a Abs 1, 2): Von 22 bis 5 Uhr zählen sieben Stunden; drei Stunden in 48 Nächten genügen, 47 nicht; regelmäßig genügt
    ohne Zählen, eine andere Zahl kann der Kollektivvertrag vorsehen. -/
theorem azg_nachtarbeitnehmer :
    minutenInDerNacht (22 * 60) 420 = 420 ∧ minutenInDerNacht (20 * 60) 480 = 360 ∧ minutenInDerNacht (2 * 60) 480 = 180 ∧
    minutenInDerNacht (5 * 60) 480 = 0 ∧ dreiStundenNacht 5 (19 * 60) 360 = true ∧ dreiStundenNacht 5 (19 * 60) 359 = false ∧
    nachtarbeitnehmer .nein 48 none = .ja ∧ nachtarbeitnehmer .nein 47 none = .nein ∧ nachtarbeitnehmer .ja 0 none = .ja ∧
    nachtarbeitnehmer .nein 47 (some 40) = .ja ∧ nachtarbeitnehmer .nein 48 (some 60) = .nein ∧
    nachtschwerarbeiter .ja .nein = .nein ∧ nachtschwerarbeiter .ja .ja = .ja := by
  decide

/-- Befund (§ 12a Abs 1 gegen § 12b Abs 2): Eine Schicht von 3 bis 7 Uhr hat zwei Stunden in der engen Nacht, aber drei in der weiten;
    wer das in 30 Nächten tut, hat Anspruch auf Untersuchung, ist aber nicht Nachtarbeitnehmer. -/
theorem azg_untersuchung_ohne_nachtarbeit :
    dreiStundenNacht 5 (3 * 60) 240 = false ∧ dreiStundenNacht 6 (3 * 60) 240 = true ∧
    nachtarbeitnehmer .nein 29 none = .nein ∧ nachtarbeitnehmerFuerUntersuchung .nein 30 = .ja ∧
    nachtarbeitnehmerFuerUntersuchung .nein 29 = .nein ∧ minutenInDerUntersuchungsNacht (22 * 60) 480 = 480 := by
  decide

/-- Befund (§ 12b Abs 1): Jährlich ab 50 oder nach zehn Jahren, sonst alle zwei Jahre. -/
theorem azg_untersuchung_intervall :
    untersuchungsAbstandJahre 49 9 = 2 ∧ untersuchungsAbstandJahre 50 0 = 1 ∧ untersuchungsAbstandJahre 25 10 = 1 := by
  decide

/-- Befund (§ 12a Abs 4, 5): Zehn Stunden an zwei Tagen und sechs an einem: Überschreitung 4 Stunden, Unterschreitung 2, Rest 2
    Stunden, davon zwei Drittel (80 Minuten); bei Nachtschwerarbeit mit Kollektivnorm die vollen 2 Stunden. Ohne Überschreitung im
    Schnitt nichts. -/
theorem azg_zusatzruhe :
    zusatzRuheSekunden4 .ja true [600, 600, 360] = some (80 * 60) ∧ zusatzRuheSekunden4 .ja false [600, 600, 360] = some 0 ∧
    zusatzRuheSekunden4 .ja true [600, 360] = some 0 ∧ zusatzRuheSekunden4 .ja true [] = none ∧
    zusatzRuheMinuten5 .ja [600, 600, 360] true = some 120 ∧ zusatzRuheMinuten5 .ja [600, 360] true = some 0 ∧
    schnittUeberAchtZulaessig .ja [600, 600, 360] false = .nein ∧ schnittUeberAchtZulaessig .ja [600, 360] false = .ja ∧
    schnittUeberAchtZulaessig .ja [600, 600] true = .ja := by
  decide

/-- § 12a Abs 4 und 5: Wer nicht (oder nicht sicher) Nachtarbeitnehmer oder Nachtschwerarbeiter ist, bekommt daraus keine Zahl; bei
    unzulässigem Überschreiten sagt der Satz nichts über die Ruhe. -/
theorem azg_zusatzruhe_nur_nachtarbeit :
    zusatzRuheSekunden4 .nein true [600, 600, 360] = none ∧ zusatzRuheSekunden4 .offen true [600, 600, 360] = none ∧
    zusatzRuheMinuten5 .nein [600, 600, 360] true = none ∧ zusatzRuheMinuten5 .offen [600, 600, 360] true = none ∧
    zusatzRuheMinuten5 .ja [600, 600, 360] false = none ∧
    schnittUeberAchtZulaessig .nein [600, 600] false = .offen ∧ schnittUeberAchtZulaessig .offen [600, 600] true = .offen ∧
    schnittUeberAchtZulaessig .nein [480] false = .ja := by
  decide

/-- Befund (§ 12a Abs 6, 7): Bis 28 Tage rechtzeitig, nach der vierten folgenden Kalenderwoche verspätet, dazwischen offen; bei
    Schichtarbeit der nächste Turnus; mindestens zwölf Stunden; § 5 Abs 3 gilt für Nachtarbeitnehmer nicht. -/
theorem azg_zusatzruhe_frist :
    zusatzRuheRechtzeitig 700 728 none = .ja ∧ zusatzRuheRechtzeitig 700 729 none = .offen ∧
    zusatzRuheRechtzeitig 700 734 none = .offen ∧ zusatzRuheRechtzeitig 700 735 none = .nein ∧
    zusatzRuheRechtzeitig 706 734 none = .ja ∧ zusatzRuheRechtzeitig 706 735 none = .nein ∧
    zusatzRuheRechtzeitig 700 900 (some 900) = .ja ∧ zusatzRuheRechtzeitig 700 901 (some 900) = .nein ∧
    zusatzRuheTeilOk 720 = true ∧ zusatzRuheTeilOk 719 = false ∧
    paragraf5Abs3Anwendbar .ja = .nein ∧ paragraf5Abs3Anwendbar .nein = .ja := by
  decide

/-- Befund (§ 12c, 12d): Ohne betriebliche Möglichkeit kein Anspruch; die Gesundheit oder notwendige Betreuung von Kindern bis zwölf
    tragen ihn. -/
theorem azg_versetzung :
    versetzung .ja .ja .ja .ja .nein none = .ja ∧ versetzung .ja .ja .nein .ja .nein none = .nein ∧
    versetzung .ja .ja .ja .nein .ja (some 11) = .ja ∧ versetzung .ja .ja .ja .nein .ja (some 12) = .offen ∧
    versetzung .ja .ja .ja .nein .ja (some 13) = .nein ∧ versetzung .ja .ja .ja .nein .nein (some 3) = .nein ∧
    versetzung .nein .ja .ja .ja .ja (some 3) = .nein ∧ versetzung .ja .nein .ja .ja .ja (some 3) = .nein ∧
    informationspflicht .ja .ja = .ja ∧ informationspflicht .ja .nein = .nein := by
  decide

/-- Grenzen: Eine Schicht von 24 Stunden ab 23:59 Uhr reicht in zwei Nächte; die Nacht für Untersuchungen endet um sechs; eine Minute
    über acht Stunden zählt; ohne Kind trägt die Betreuung nichts. -/
theorem azg_nacht_grenzen :
    minutenInDerNacht 1439 1440 = 420 ∧ minutenInDerUntersuchungsNacht (5 * 60) 120 = 60 ∧
    zusatzRuheSekunden4 .ja true [481] = some 40 ∧ zusatzRuheMinuten5 .ja [480] false = some 0 ∧
    zusatzRuheMinuten5 .ja [480, 480] false = some 0 ∧ zusatzRuheMinuten5 .ja [481] true = some 1 ∧
    schnittUeberAchtZulaessig .ja [481] false = .nein ∧
    versetzung .ja .ja .ja .nein .ja none = .nein := by
  decide

end AustrianLawLean.AZG.Nachtarbeit12a
