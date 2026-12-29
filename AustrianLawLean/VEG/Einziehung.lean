import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Verwahrungs- und Einziehungsgesetz: Einziehungsfrist, Vorschuss, Edikt und Verjährung

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Verwahrungs- und
Einziehungsgesetzes (VEG, Gesetzesnummer 20007056) in der Fassung, die am 29. Dezember 2026 gilt. Jede Bestimmung hat eine eigene
Dokumentnummer. Die zitierten Bestimmungen: § 3 `NOR40124397`, § 7 `NOR40124401`, § 8 `NOR40124402`, § 9 `NOR40124403`,
§ 11 `NOR40124405`, § 13 `NOR40124407`, § 15 `NOR40124409`, § 18 `NOR40124412`. Die Fassung gilt seit 1. Mai 2011 (§ 18 Abs 1).
Zitate aus dem Wortlaut der geltenden Fassung:

* **§ 7 Abs 1:** „Ein Verwahrnis, dessen Wert 10 000 Euro nicht übersteigt, ist nach einem Jahr, ein anderes Verwahrnis nach fünf
  Jahren für den Bund einzuziehen. Besteht das Verwahrnis aus mehreren gesonderten Teilen, so ist deren Wert zusammenzurechnen.“
* **§ 7 Abs 2:** „Das Verwahrnis kann schon vor Ablauf der in Abs. 1 genannten Fristen eingezogen werden, wenn es verderblich ist, mit
  der weiteren Verwahrung die Gefahr einer erheblichen Wertminderung verbunden ist oder die Kosten für die Verwahrung und
  Werterhaltung den Wert des Verwahrnisses vor Ablauf dieser Fristen übersteigen werden.“
* **§ 8:** „Die Einziehungsfrist (§ 7 Abs. 1) beginnt mit dem Erlagstag. Der Lauf der Frist wird so lange gehemmt, als dies aus einem
  bestimmten Rechtsgrund […] erforderlich ist. Bei Beweisgegenständen beginnt die Frist nicht vor der rechtskräftigen Beendigung des
  Verfahrens zu laufen.“
* **§ 9:** „Für die Dauer der Einziehungsfrist ist der Wert des Verwahrnisses im Zeitpunkt der Einleitung des Verfahrens maßgeblich.
  Wenn der Wert des Verwahrnisses nach Ablauf der Frist von einem Jahr unter die Grenze des § 7 Abs. 1 fällt, kann es sofort
  eingezogen werden.“
* **§ 11 Abs 4:** „Die Einziehung darf erst nach Ablauf von drei Monaten ab der Kundmachung in der Ediktsdatei ausgesprochen werden;
  hierauf ist im Edikt hinzuweisen.“
* **§ 13 Abs 1:** „Der Anspruch verjährt in 30 Jahren ab Rechtskraft des Einziehungsbeschlusses.“
* **§ 3 Abs 2:** „[…] ist die Annahme von einem angemessenen, binnen vierzehn Tagen zu erlegenden Vorschuss des Erlegers abhängig zu
  machen.“
* **§ 15 Abs 1:** „Bei Sachverwahrnissen hat er ihn aufzufordern, binnen vier Wochen das Verwahrnis entweder persönlich zu beheben
  oder die Übersendung zu verlangen.“
* **§ 18 Abs 1 (Inkrafttreten):** „Dieses Bundesgesetz tritt mit 1. Mai 2011 in Kraft.“

## Geltungsbeginn

* Das Gesetz gilt seit 1. Mai 2011 (§ 18 Abs 1). Nach § 18 Abs 2 gilt es auch für früher erlegte Verwahrnisse, über deren
  Ausfolgung oder Einziehung nicht bis 30. April 2011 in erster Instanz entschieden wurde. Ob entschieden wurde, sieht
  `einziehungFristErfuellt` nicht: Ein Erlag vor dem 1. Mai 2011 ist dort `offen`.
* Nach § 18 Abs 4 ist auf Verfahren mit erstinstanzlicher Entscheidung bis 30. April 2011 das Bundesgesetz BGBl. Nr. 281/1963
  weiter anzuwenden; `anspruchVerjaehrt` ist dort `offen`.
* Die Frist des § 7 Abs 1 und der Beginn nach § 8 hängen am Erlagstag; das Modell nennt den Erlagstag als Eingabe.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: nach dem Titel bei VwGH, LVwG und VfGH (kein Rechtssatz zu diesem Gesetz) und bei der Justiz nach
den Wörtern ‚Verwahrungs- und Einziehungsgesetz‘ (sieben Entscheidungen) sowie nach den Normen ‚VEG § 7‘ (kein Treffer) und
‚VerwEinzG § 11‘ (ein Rechtssatz aus 9 Ob 36/13d). Die anderen Paragraphen sind nicht nach der Norm abgefragt. In den gelesenen
Stellen entscheidet keine die Fristen, die Wertgrenze oder das Edikt. OGH 24. Juli 2013, 9 Ob 36/13d, OGH 12. Jänner 2012,
6 Ob 1/12h, und OGH 19. Oktober 2011, 4 Ob 119/11w, wenden die Übergangsregel des § 18 Abs 2 an, wie sie oben steht. Das Modell
bildet keinen Rechtssatz ab.

## Lesarten

* **Jahresfrist am Jahrestag.** Die Frist „nach einem Jahr“ ist mit dem Jahrestag des Erlagstages abgelaufen. Ob die Einziehung
  am Jahrestag selbst zulässig ist, sagt der Text nicht. Die Frist ist vor dem Jahrestag nicht erfüllt (`nein`), am Jahrestag
  `offen`, danach erfüllt (`ja`); die Einziehung braucht zusätzlich § 11 Abs 4.
  Für die Dreimonatsfrist des § 11 Abs 4 gilt: bis zum Ende des dritten Monats `nein` (der Ablauf ist am Ende des Tages).
  Für die Verjährung des § 13 Abs 1 gilt die Jahrestag-Lesart.
* **Kein Verschieben der Einziehungsfrist.** Sie ist eine Wartezeit, in der niemand etwas tun muss. Fällt der Jahrestag auf einen
  freien Tag, bleibt er im Modell stehen (`einziehungFristErfuellt`). Gegenlesart: Das Ende rückt auf den nächsten Werktag; dann
  wäre die Frist in den Tagen dazwischen noch nicht abgelaufen.
* **Der Erlagstag** zählt nicht mit (Lesart nach § 32 Abs 2 AVG; der Text sagt nur „beginnt mit dem Erlagstag“).
* **Vierzehn Tage** (§ 3 Abs 2) und **vier Wochen** (§ 15 Abs 1) sind Fristen im Verfahren außer Streitsachen (§ 1 Abs 1): § 23
  Abs 1 AußStrG verweist auf die §§ 125 und 126 ZPO, ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den
  nächsten Werktag, der 24. Dezember nicht (`AussStrG.Fristen.verschoben`). Bei § 15 Abs 1 fordert der Vorsteher auf, nicht das
  Gericht; ob das Ende dort ebenfalls rückt, bleibt offen: zwischen dem rechnerischen und dem verschobenen Tag `offen`
  (`sachverwahrnisRechtzeitig`).
* **Frühjahr 2020 bei Einziehungsfrist und Verjährung:** Ob § 2 1. COVID-19-JuBG (Hemmung) auch hier gilt, ist eine Lesart. Zwischen
  dem Ende ohne und mit Hemmung ist das Ergebnis `offen` (`Grundlagen.HemmungFruehjahr2020`).
* **Frühjahr 2020:** § 1 Abs 1 1. COVID-19-JuBG unterbrach verfahrensrechtliche Fristen (nicht Leistungsfristen). Ob die beiden
  Fristen verfahrensrechtliche sind, ist eine Lesart: Zwischen dem alten und dem ab 1. Mai 2020 neu gerechneten Ende ist das Ergebnis
  `offen`.
* **Wert bei Einleitung** (§ 9): Die Grenze gilt für den Wert im Zeitpunkt der Einleitung, bei mehreren Teilen für deren Summe (§ 7
  Abs 1 Satz 2). „Unter die Grenze fällt“ (§ 9) verstehen wir als unterhalb der Grenze, nicht als gleich: Ein Wert genau bei 10 000
  Euro ist `offen`.
* **§ 9 Satz 2 neben § 7:** Liegt kein Grund nach § 7 Abs 2 vor, ist die Einziehung vor Ablauf der Fristen des § 7 Abs 1 nicht nach
  Abs 2 möglich. Deshalb `nein` nur, wenn kein Grund vorliegt und weder § 9 Satz 2 noch die Frist des § 7 Abs 1 greift.

## Befunde

* **Die Grenze gilt für die Summe.** Zwei Teile zu je 5 000 Euro ergeben 10 000 Euro und damit die Einjahresfrist; ein Teil mit einem
  Cent mehr die Fünfjahresfrist (`teile_zusammen`).
* **Vorzeitige Einziehung.** § 7 Abs 2 sagt „kann“: Ein Grund erlaubt die Einziehung vor Ablauf der Fristen des § 7 Abs 1
  (`vorzeitigerEinziehungsgrund`). Die übrigen Voraussetzungen bleiben, etwa die drei Monate ab dem Edikt (§ 11 Abs 4). Die Hemmung
  nach § 8 ist dort nicht berücksichtigt.
* **Ein Wert unter der Grenze nach einem Jahr** erlaubt, nicht auf den Ablauf der fünf Jahre zu warten (§ 9: ‚sofort‘), wenn der
  Wert bei Einleitung darüber lag; genau an der Grenze (10 000 Euro) ist es `offen` (`wertNachFristSofort`). Ein `ja` verlangt, dass
  das Jahr seit dem Erlag abgelaufen ist. Die übrigen
  Voraussetzungen bleiben, etwa die drei Monate ab dem Edikt (§ 11 Abs 4).
* **Alte Fälle** sind `offen` (§ 18 Abs 2 und 4, siehe „Geltungsbeginn“).

## Nicht modelliert

* § 3 Abs 1 und 3 bis 5 (Antrag und Annahme), § 15 Abs 2 (Gefahr und Kosten der Übersendung), § 1 (Anwendungsbereich, Verfahren außer Streitsachen), § 2 (Verwahrnisse der Strafgerichte nach § 1425 ABGB), § 4 bis § 6 (Kurator
  und Verwahrungskosten, mit Verweis auf die Insolvenzordnung), § 10 (Zuständigkeit), § 11 Abs 1 bis 3 und 5 (Edikt, Zustellung,
  Wertermittlung), § 12 (Eigentum des Bundes und Verwertung), § 13 Abs 2 und 3 (Antrag an den Vorsteher und Klage nach drei Monaten),
  § 14 bis § 17 (Ausfolgung, Verwahrungskosten, Säumnis), § 18 Abs 3 (Rückstellungskommissionen; Abs 2 und 4 führen nur zu `offen`) und § 19 (Vollziehung).
* Die Hemmung nach § 8 als Tatbestand: das Modell nimmt sie als Eingabe (`verlaengert`), nicht als Liste von Rechtsgründen.
* Die Fristen des § 13 Abs 1 als Verjährung im Sinn der ABGB (§ 1494 ff); hier nur die Zählung ab Rechtskraft.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert 20007056/p3/abs1: der Inhalt des Erlagsantrags ist nicht modelliert.
@nicht-modelliert 20007056/p3/abs3: der Inhalt des Annahmebeschlusses ist nicht modelliert.
@nicht-modelliert 20007056/p3/abs4: die Zustellung ist nicht modelliert.
@nicht-modelliert 20007056/p3/abs5: die Erhebung des Erlagsgegners ist nicht modelliert.
@nicht-modelliert 20007056/p11/abs1: die Einleitung des Verfahrens ist nicht modelliert.
@nicht-modelliert 20007056/p11/abs2: die Wertermittlung ist nicht modelliert.
@nicht-modelliert 20007056/p11/abs3: das Edikt ist nicht modelliert.
@nicht-modelliert 20007056/p11/abs5: die Zustellung des Beschlusses ist nicht modelliert.
@nicht-modelliert 20007056/p13/abs2: der Antrag an den Vorsteher ist nicht modelliert.
@nicht-modelliert 20007056/p15/abs2: Gefahr und Kosten der Übersendung sind nicht modelliert.
@nicht-modelliert 20007056/p8/t1/satz2: die Hemmungsgründe sind eine Eingabe, kein Tatbestand.
@nicht-modelliert 20007056/p8/t1/satz3: Beweisgegenstände sind Teil der Eingabe zur Hemmung.
@nicht-modelliert 20007056/p13/abs3: die Klage nach drei Monaten ist nicht modelliert.
-/

-- Modultabelle: §§ 3, 7, 8, 9, 11, 13, 15, 18 VEG 2011 | `einziehungsfrist_grenze`, `teile_zusammen`, `sofort_stufen`, `edikt_drei_monate`

namespace AustrianLawLean.VEG.Einziehung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-- Der Tag, ab dem das Gesetz gilt (§ 18 Abs 1). -/
def inKraft : Datum := ⟨2011, 5, 1⟩

/-- § 7 Abs 1 Satz 1: Die Einziehungsfrist in Jahren nach dem Wert (Cent) bei Einleitung des Verfahrens. Bis einschließlich
    10 000 Euro (1 000 000 Cent) ein Jahr, darüber fünf Jahre.
    * @key 20007056/p7/abs1/satz1 -/
def einziehungsfristJahre (wertCent : Nat) : Nat :=
  if wertCent ≤ 1000000 then 1 else 5

/-- § 7 Abs 1 Satz 2: Mehrere gesonderte Teile werden zusammengerechnet.
    * @key 20007056/p7/abs1/satz2 -/
def wertGesamt (teile : List Nat) : Nat :=
  teile.foldl (· + ·) 0

/-- § 8 Satz 1 und § 7 Abs 1: der Tag, an dem die Frist abläuft, ist der Jahrestag des Erlagstages (Lesart, siehe Kopf).
    Die Frist beginnt mit dem Erlagstag.
    * @key 20007056/p8/t1/satz1 -/
def einziehungsfristEnde (erlag : Datum) (wertCent : Nat) : Datum :=
  erlag.plusJahre (einziehungsfristJahre wertCent)

/-- Die Dreistufenregel für einen Zeitpunkt `tag` gegenüber einem Jahrestag `frist`: vor der Frist `nein`, am Jahrestag selbst
    `offen` (Lesart), danach `ja`, sofern nicht eine Hemmung oder ein Beweisgegenstand (§ 8) die Frist verlängert. -/
def fristStufe (frist tag : Datum) (verlaengert : Bool) : Wertung :=
  if Datum.lt tag frist then .nein
  else if tag = frist then .offen
  else if verlaengert then .offen
  else .ja

/-- § 2 1. COVID-19-JuBG (Lesart, ob es für die Einziehungsfrist gilt): das späteste Ende der Frist mit Hemmung im Frühjahr 2020, ohne
    Verschiebung an freien Tagen (Wartezeit). Ohne Hemmung gleich dem Ende nach § 7 Abs 1. -/
def einziehungsfristEndeSpaet (erlag : Datum) (wertCent : Nat) : Datum :=
  (HemmungFruehjahr2020.endenMonate Fristende.argKalender erlag fun d => d.plusJahre (einziehungsfristJahre wertCent)).2

/-- § 7 Abs 1 und § 8, nur die Frist: Die Einziehungsfrist ist erfüllt (`ja`), die Einziehung selbst braucht zusätzlich § 11 Abs 4 (drei Monate nach dem Edikt). Mit `verlaengert = true` (Hemmung oder Beweisgegenstand)
    bleibt das Ergebnis nach der Frist `offen`, ebenso bis zum Ende der möglichen Hemmung im Frühjahr 2020. Vor 2011 `offen` (§ 18). -/
def einziehungFristErfuellt (erlag tag : Datum) (wertCent : Nat) (verlaengert : Bool) : Wertung :=
  if Datum.lt erlag inKraft then .offen
  else fristStufe (einziehungsfristEnde erlag wertCent) tag
    (verlaengert || Datum.le tag (einziehungsfristEndeSpaet erlag wertCent))

/-- § 7 Abs 2: Liegt ein Grund für die Einziehung vor Ablauf der Fristen vor (verderblich, erhebliche Wertminderung, Kosten
    übersteigen den Wert)? Das ist noch nicht die Zulässigkeit der Einziehung: § 11 Abs 4 bleibt. `ja` bei einem Grund, `nein`, wenn
    alle drei verneint sind, sonst `offen`. Die Hemmung nach § 8 ist hier nicht berücksichtigt (Lesart).
    * @key 20007056/p7/abs2 -/
def vorzeitigerEinziehungsgrund (verderblich wertminderung kostenUebersteigen : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder verderblich wertminderung) kostenUebersteigen

/-- § 9 Satz 2: Fällt der Wert nach Ablauf der Frist von einem Jahr unter die Grenze des § 7 Abs 1, kann das Verwahrnis sofort
    eingezogen werden. Gilt nur für ein Verwahrnis, dessen Wert bei Einleitung über der Grenze lag (`einleitungsWertCent`; sonst gilt
    § 7 Abs 1 unmittelbar, `offen`). `wertNachJahr` in Cent, `vorzeitig` das Ergebnis zu § 7 Abs 2 (`vorzeitigerEinziehungsgrund`).
    * `ja`: am Tag `tag` ist das Jahr seit dem Erlag abgelaufen und der Wert liegt unter der Grenze (§ 11 Abs 4 bleibt).
    * `nein`: kein Grund nach § 7 Abs 2, die Fünfjahresfrist läuft noch und § 9 Satz 2 greift sicher nicht (Jahr nicht abgelaufen oder
      Wert über der Grenze).
    * sonst `offen`: genau an der Grenze (‚unter die Grenze fällt‘), am Jahrestag, bei möglicher Hemmung, vor dem 1. Mai 2011 oder
      bei unmöglicher Reihenfolge der Tage.
    * @key 20007056/p9/t1/satz2 -/
def wertNachFristSofort (erlag tag : Datum) (verlaengert : Bool) (einleitungsWertCent wertNachJahr : Nat)
    (vorzeitig : Wertung) : Wertung :=
  if Datum.lt erlag inKraft || Datum.lt tag erlag || einleitungsWertCent ≤ 1000000 then .offen
  else
    let jahr := einziehungFristErfuellt erlag tag 1000000 verlaengert
    if jahr = .ja && wertNachJahr < 1000000 then .ja
    else if vorzeitig = .nein && einziehungFristErfuellt erlag tag einleitungsWertCent verlaengert = .nein &&
        (jahr = .nein || 1000000 < wertNachJahr) then .nein
    else .offen

/-- § 11 Abs 4: Die Einziehung darf erst nach Ablauf von drei Monaten ab der Kundmachung in der Ediktsdatei ausgesprochen werden.
    Notwendige Bedingung: bis zum Tag des Ablaufs des dritten Monats (Lesart: der Ablauf ist am Ende des Tages) `nein`; danach
    `offen`, weil weitere Voraussetzungen fehlen können. Für ein Edikt vor dem 1. Mai 2011 `offen` (Fassung nicht geprüft).
    * @key 20007056/p11/abs4 -/
def einziehungAusgesprochenZulaessig (edikt tag : Datum) : Wertung :=
  let frist := edikt.plusMonate 3
  if Datum.lt edikt inKraft then .offen else if Datum.le tag frist then .nein else .offen

/-- § 23 Abs 1 AußStrG mit §§ 125, 126 ZPO: der letzte Tag einer Frist von `tage` Tagen ab `beginn`, mit der Unterbrechung durch § 1
    Abs 1 1. COVID-19-JuBG (dann zwischen dem alten und dem neu gerechneten Ende). -/
def tagesfristEnde (tage : Nat) (beginn : Datum) : Fristende.Ende :=
  let ende := fun a : Tag => AustrianLawLean.AussStrG.Fristen.verschoben Fristende.argKalender (a + tage)
  Fristende.Ende.aus (ende beginn.toTag) (Grundlagen.GerichtsfristFruehjahr2020.letzterTag ende beginn.toTag)

/-- § 3 Abs 2: Der Vorschuss ist binnen vierzehn Tagen zu erlegen. Das Modell rechnet ab einem gegebenen Tag `beginn` (der Text
    sagt nicht, ab wann). Vor dem 1. Mai 2011 `offen`.
    * @key 20007056/p3/abs2/satz2 -/
def vorschussRechtzeitig (beginn tag : Datum) : Wertung :=
  if Datum.lt beginn inKraft then .offen else (tagesfristEnde 14 beginn).rechtzeitig tag.toTag

/-- § 15 Abs 1: Der Empfangsberechtigte hat binnen vier Wochen ab der Aufforderung das Sachverwahrnis zu beheben oder die Übersendung
    zu verlangen. Dass für diese Frist § 23 AußStrG gilt, obwohl der Vorsteher auffordert, ist eine Lesart: Zwischen dem rechnerischen
    und dem verschobenen Ende ist das Ergebnis `offen`. Das Übergangsrecht (§ 18 Abs 4) sieht die Funktion nur am Tag der
    Aufforderung: vor dem 1. Mai 2011 `offen`; ob vorher in erster Instanz über die Ausfolgung entschieden wurde, ist keine Eingabe.
    * @key 20007056/p15/abs1/satz2 -/
def sachverwahrnisRechtzeitig (aufforderung tag : Datum) : Wertung :=
  if Datum.lt aufforderung inKraft then .offen
  else (Fristende.Ende.aus (aufforderung.toTag + 28) (tagesfristEnde 28 aufforderung).spaet).rechtzeitig tag.toTag

/-- § 13 Abs 1: Der Anspruch auf Ausfolgung verjährt in 30 Jahren ab Rechtskraft des Einziehungsbeschlusses. `ja`: verjährt, `nein`
    vor dem Jahrestag, sonst `offen`: am Jahrestag (Lesart) und bis zum späteren Ende, wenn der Jahrestag frei ist (ob das Ende rückt,
    sagt das Gesetz nicht) oder die Hemmung vom Frühjahr 2020 gilt. `entscheidung` ist der Tag der erstinstanzlichen Entscheidung über
    die Einziehung: Lag er vor dem 1. Mai 2011, gilt das Gesetz von 1963 weiter (§ 18 Abs 4), also `offen`. Eine Rechtskraft vor der
    Entscheidung ist unmöglich: `offen`. Annahme: Die Verjährung wurde sonst weder gehemmt noch unterbrochen.
    * @key 20007056/p13/abs1/satz3 -/
def anspruchVerjaehrt (entscheidung rechtskraft tag : Datum) : Wertung :=
  if Datum.lt entscheidung inKraft || Datum.lt rechtskraft entscheidung then .offen
  else
    let rechnerisch := rechtskraft.plusJahre 30
    let spaet := max
      (HemmungFruehjahr2020.endeMonate .zivilrecht Fristende.argKalender rechtskraft (fun d => d.plusJahre 30)).spaet
      (AustrianLawLean.AussStrG.Fristen.verschoben Fristende.argKalender rechnerisch.toTag)
    if Datum.lt tag rechnerisch then .nein else if tag.toTag ≤ spaet then .offen else .ja

/-! ## Beispiele und Sätze -/

/-- § 7 Abs 1 an der Grenze: 10 000 Euro (1 000 000 Cent) ein Jahr, 10 000,01 Euro fünf Jahre. -/
theorem einziehungsfrist_grenze : einziehungsfristJahre 1000000 = 1 ∧ einziehungsfristJahre 1000001 = 5 := by decide

/-- Die Grenze gilt für die Summe: zwei Teile zu je 5 000 Euro ergeben ein Jahr, ein Teil mit einem Cent mehr fünf Jahre. -/
theorem teile_zusammen :
    einziehungsfristJahre (wertGesamt [500000, 500000]) = 1 ∧ einziehungsfristJahre (wertGesamt [500001, 500000]) = 5 := by decide

/-- § 9 Satz 2, Erlag am 1. März 2025, Wert bei Einleitung 15 000 Euro: nach dem Jahr unter der Grenze sofort einziehbar, an der
    Grenze `offen`; darüber nur `nein`, wenn auch kein Grund nach § 7 Abs 2 vorliegt. -/
theorem sofort_stufen :
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1500000 999999 .offen = .ja ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1500000 1000000 .nein = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1500000 1000001 .nein = .nein ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1500000 1000001 .offen = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 500000 500000 .nein = .offen := by decide +kernel

/-- § 9 Satz 2 setzt den Ablauf des Jahres voraus: vorher ohne anderen Grund `nein`; am Jahrestag, bei Hemmung, nach fünf Jahren, vor
    2011 und vor dem Erlag kein `ja` und kein `nein`. -/
theorem sofort_zeit :
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ false 1500000 999999 .nein = .nein ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ false 1500000 999999 .offen = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ false 1500000 999999 .nein = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ true 1500000 999999 .nein = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2030, 3, 5⟩ false 1500000 1000001 .nein = .offen ∧
    wertNachFristSofort ⟨2010, 3, 1⟩ ⟨2012, 3, 5⟩ false 1500000 999999 .nein = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2025, 2, 1⟩ false 1500000 999999 .nein = .offen := by decide +kernel

/-- Grenzen: Wert bei Einleitung genau 10 000 Euro gehört zu § 7 Abs 1 (`offen`), ein Cent mehr zu § 9 Satz 2; der 1. Mai 2011 zählt
    schon zum Gesetz; am Erlagstag selbst ist das Jahr noch nicht abgelaufen. -/
theorem sofort_grenzen :
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1000000 999999 .nein = .offen ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2026, 3, 5⟩ false 1000001 999999 .nein = .ja ∧
    wertNachFristSofort ⟨2011, 5, 1⟩ ⟨2012, 5, 5⟩ false 1500000 999999 .nein = .ja ∧
    wertNachFristSofort ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ false 1500000 999999 .nein = .nein ∧
    einziehungFristErfuellt ⟨2011, 5, 1⟩ ⟨2012, 5, 2⟩ 500000 false = .ja := by decide +kernel

/-- Frühjahr 2020: Erlag am 1. Juni 2019, ein Jahr mit 40 Tagen Hemmung: am 11. Juli 2020 `offen`, am 12. Juli `ja`. -/
theorem einziehung_2020 :
    einziehungFristErfuellt ⟨2019, 6, 1⟩ ⟨2020, 6, 2⟩ 500000 false = .offen ∧
    einziehungFristErfuellt ⟨2019, 6, 1⟩ ⟨2020, 7, 11⟩ 500000 false = .offen ∧
    einziehungFristErfuellt ⟨2019, 6, 1⟩ ⟨2020, 7, 12⟩ 500000 false = .ja := by decide +kernel

/-- Erlag am 1. März 2025, Wert 5 000 Euro: am 28. Februar 2026 `nein`, am Jahrestag (1. März 2026) `offen`, am 2. März 2026 `ja`. -/
theorem einziehung_zeitpunkte :
    einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩ 500000 false = .nein ∧
    einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ 500000 false = .offen ∧
    einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ 500000 false = .ja := by decide

/-- Eine Hemmung nach § 8 hält das Ergebnis nach dem Jahrestag `offen`; sie verkürzt die Frist nicht (vor dem Jahrestag bleibt `nein`). -/
theorem hemmung_haelt_offen :
    einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ 500000 true = .offen ∧
    einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩ 500000 true = .nein := by decide

/-- Ein Verwahrnis mit mehr als 10 000 Euro braucht fünf Jahre: nach einem Jahr noch `nein`. -/
theorem fuenf_jahre_nein : einziehungFristErfuellt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ 1000001 false = .nein := by decide

/-- § 7 Abs 2: Ein zutreffender Grund genügt, auch wenn die beiden anderen offen sind. -/
theorem vorzeitig_grund :
    vorzeitigerEinziehungsgrund .offen .ja .offen = .ja ∧ vorzeitigerEinziehungsgrund .nein .nein .offen = .offen ∧
    vorzeitigerEinziehungsgrund .nein .nein .nein = .nein := by decide

/-- § 11 Abs 4: Edikt am 15. Jänner 2026 kundgemacht. Am 15. April 2026 (Ende des dritten Monats) und davor `nein`, am 16. April
    `offen` (die Einziehung ist dann nicht mehr durch diese Regel ausgeschlossen). -/
theorem edikt_drei_monate :
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .nein ∧
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = .nein ∧
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .offen := by decide

/-- § 3 Abs 2: Beginn am 24. Juni 2026 (Mittwoch); der 14. Tag ist der 8. Juli (Mittwoch), kein freier Tag, also keine Verschiebung:
    `ja` bis zum 8. Juli, danach `nein`. -/
theorem vorschuss_frist :
    vorschussRechtzeitig ⟨2026, 6, 24⟩ ⟨2026, 7, 8⟩ = .ja ∧ vorschussRechtzeitig ⟨2026, 6, 24⟩ ⟨2026, 7, 9⟩ = .nein := by decide +kernel

/-- § 126 Abs 2 ZPO: Ab dem 20. Juni 2026 ist der 14. Tag ein Samstag (4. Juli), die Frist endet am Montag, dem 6. Juli. Ab dem
    10. Dezember 2026 endet sie am 24. Dezember (kein freier Tag der ZPO). -/
theorem vorschuss_freie_tage :
    vorschussRechtzeitig ⟨2026, 6, 20⟩ ⟨2026, 7, 6⟩ = .ja ∧ vorschussRechtzeitig ⟨2026, 6, 20⟩ ⟨2026, 7, 7⟩ = .nein ∧
    vorschussRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = .ja ∧ vorschussRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = .nein := by
  decide +kernel

/-- Frühjahr 2020: Beginn am 16. März, der alte 14. Tag ist der 30. März, neu gerechnet ab 1. Mai der 15. Mai. Dazwischen `offen`. -/
theorem vorschuss_2020 :
    vorschussRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 3, 30⟩ = .ja ∧ vorschussRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 15⟩ = .offen ∧
    vorschussRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 18⟩ = .nein := by decide +kernel

/-- Vor dem 1. Mai 2011: kein Ergebnis aus dieser Frist. -/
theorem fristen_vor_2011 :
    vorschussRechtzeitig ⟨2010, 6, 1⟩ ⟨2010, 7, 1⟩ = .offen ∧ vorschussRechtzeitig ⟨2011, 5, 1⟩ ⟨2011, 5, 1⟩ = .ja ∧
    sachverwahrnisRechtzeitig ⟨2011, 4, 30⟩ ⟨2011, 5, 2⟩ = .offen ∧ sachverwahrnisRechtzeitig ⟨2011, 5, 1⟩ ⟨2011, 5, 1⟩ = .ja ∧
    einziehungAusgesprochenZulaessig ⟨2011, 4, 30⟩ ⟨2011, 5, 15⟩ = .offen := by
  decide +kernel

/-- § 15 Abs 1: Aufforderung am 1. Juni 2026, der 28. Tag ist der 29. Juni. -/
theorem sachverwahrnis_frist :
    sachverwahrnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = .ja ∧ sachverwahrnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein := by
  decide +kernel

/-- § 15 Abs 1: Aufforderung am 6. Juni 2026, der 28. Tag ist Samstag, der 4. Juli. Am Montag, dem 6. Juli, ist offen, ob das Ende
    dorthin rückt. -/
theorem sachverwahrnis_freier_tag :
    sachverwahrnisRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 7, 4⟩ = .ja ∧ sachverwahrnisRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 7, 6⟩ = .offen ∧
    sachverwahrnisRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 7, 7⟩ = .nein := by decide +kernel

/-- § 13 Abs 1: Rechtskraft am 1. Mai 2012. Vor dem Jahrestag 2042 `nein`, am Jahrestag `offen`, kurz danach `offen` (die Hemmung von
    2020 kann das Ende verschieben), später `ja`. -/
theorem verjaehrung_stufen :
    anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 4, 30⟩ = .nein ∧ anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 5, 1⟩ = .offen ∧
    anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 5, 2⟩ = .offen ∧
    anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 6, 10⟩ = .offen ∧ anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 6, 11⟩ = .ja ∧
    anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨2012, 5, 1⟩ ⟨2042, 7, 1⟩ = .ja := by decide +kernel

/-- § 18 Abs 4: Wurde in erster Instanz vor dem 1. Mai 2011 entschieden, gilt das alte Gesetz weiter: `offen`, auch wenn die
    Rechtskraft später eintrat. -/
theorem verjaehrung_altes_recht :
    anspruchVerjaehrt ⟨2011, 4, 30⟩ ⟨2011, 6, 1⟩ ⟨2050, 1, 1⟩ = .offen ∧
    anspruchVerjaehrt ⟨2011, 5, 1⟩ ⟨2011, 6, 1⟩ ⟨2050, 1, 1⟩ = .ja ∧
    anspruchVerjaehrt ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ ⟨2051, 7, 3⟩ = .offen ∧
    anspruchVerjaehrt ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ ⟨2051, 7, 4⟩ = .ja ∧
    anspruchVerjaehrt ⟨2012, 3, 1⟩ ⟨1950, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- Vor dem Inkrafttreten (§ 18 Abs 1) ist das Ergebnis nicht geprüft: `offen`. -/
theorem vor_inkrafttreten_offen : einziehungFristErfuellt ⟨2010, 6, 1⟩ ⟨2030, 1, 1⟩ 500000 false = .offen := by decide

end AustrianLawLean.VEG.Einziehung
