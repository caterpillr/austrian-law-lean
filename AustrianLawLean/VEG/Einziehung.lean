import AustrianLawLean.Grundlagen.Fristende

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

* Das Gesetz gilt seit 1. Mai 2011 (§ 18 Abs 1). Für Verwahrnisse, die vor diesem Tag erlegt wurden, sieht § 18 Abs 2 eine
  Übergangsregel vor, deren Ergebnis das Modell nicht prüft: Solche Fälle sind `offen`.
* Die Frist des § 7 Abs 1 und der Beginn nach § 8 hängen am Erlagstag; das Modell nennt den Erlagstag als Eingabe.

## Rechtsprechung

Der Nachtabruf suchte nach dem Gesetzestitel bei Vwgh, Lvwg und Vfgh und fand keinen Rechtssatz zu diesem Gesetz. Justiz ist
nicht abgefragt, obwohl das Verfahren nach § 1 Abs 1 außer Streitsachen läuft. Das Modell bildet keinen Rechtssatz ab.

## Lesarten

* **Jahresfrist am Jahrestag.** Die Frist „nach einem Jahr“ ist mit dem Jahrestag des Erlagstages abgelaufen. Ob die Einziehung
  am Jahrestag selbst zulässig ist, sagt der Text nicht. Vor dem Jahrestag ist sie `nein`, am Jahrestag `offen`, danach zulässig.
  Für die Dreimonatsfrist des § 11 Abs 4 gilt: bis zum Ende des dritten Monats `nein` (der Ablauf ist am Ende des Tages).
  Für die Verjährung des § 13 Abs 1 gilt die Jahrestag-Lesart.
* **Der Erlagstag** zählt nicht mit (Lesart nach § 32 Abs 2 AVG; der Text sagt nur „beginnt mit dem Erlagstag“).
* **Vierzehn Tage** (§ 3 Abs 2) und **vier Wochen** (§ 15 Abs 1) als Kalendertage ab dem Beginn, mit der Verschiebung nach
  § 33 Abs 2 AVG über `Fristende` (das Gesetz verweist nicht ausdrücklich auf das AVG; das ist eine Lesart). Die Alternative ist
  der Rahmen der Außerstreitverfahren (§ 126 Abs 2 ZPO), der das Ende am 24. Dezember nicht verschiebt; dort bleibt das Ergebnis
  `offen`.
* **Wert bei Einleitung** (§ 9): Die Grenze gilt für den Wert im Zeitpunkt der Einleitung, bei mehreren Teilen für deren Summe (§ 7
  Abs 1 Satz 2). „Unter die Grenze fällt“ (§ 9) verstehen wir als unterhalb der Grenze, nicht als gleich: Ein Wert genau bei 10 000
  Euro ist `offen`.

## Befunde

* **Die Grenze gilt für die Summe.** Zwei Teile zu je 5 000 Euro ergeben 10 000 Euro und damit die Einjahresfrist; ein Teil mit einem
  Cent mehr die Fünfjahresfrist (`teile_zusammen`).
* **Vorzeitige Einziehung ist eine Befugnis.** § 7 Abs 2 sagt „kann“; das Modell nennt sie zulässig (`ja`), wenn einer der Gründe
  vorliegt. Die Hemmung nach § 8 ist dort nicht berücksichtigt.
* **Ein Wert unter der Grenze nach einem Jahr** macht die sofortige Einziehung zulässig (§ 9), wenn der Wert bei Einleitung darüber
  lag; genau an der Grenze (10 000 Euro) ist es `offen` (`wertNachFristSofort`).
* **Vor 2011** ist das Ergebnis `offen` (Übergangsregel des § 18 Abs 2 nicht gelesen).

## Nicht modelliert

* § 1 (Anwendungsbereich, Verfahren außer Streitsachen), § 2 (Verwahrnisse der Strafgerichte nach § 1425 ABGB), § 4 bis § 6 (Kurator
  und Verwahrungskosten, mit Verweis auf die Insolvenzordnung), § 10 (Zuständigkeit), § 11 Abs 1 bis 3 und 5 (Edikt, Zustellung,
  Wertermittlung), § 12 (Eigentum des Bundes und Verwertung), § 13 Abs 2 und 3 (Antrag an den Vorsteher und Klage nach drei Monaten),
  § 14 bis § 17 (Ausfolgung, Verwahrungskosten, Säumnis), § 18 Abs 2 bis 4 (Übergangsrecht) und § 19 (Vollziehung).
* Die Hemmung nach § 8 als Tatbestand: das Modell nimmt sie als Eingabe (`verlaengert`), nicht als Liste von Rechtsgründen.
* Die Fristen des § 13 Abs 1 als Verjährung im Sinn der ABGB (§ 1494 ff); hier nur die Zählung ab Rechtskraft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7, 8, 9, 11, 13, 15, 18 VEG 2011 | `einziehungsfrist_grenze`, `teile_zusammen`, `sofort_stufen`, `edikt_drei_monate`

namespace AustrianLawLean.VEG.Einziehung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Tag, ab dem das Gesetz gilt (§ 18 Abs 1). -/
def inKraft : Datum := ⟨2011, 5, 1⟩

/-- § 7 Abs 1 Satz 1: Die Einziehungsfrist in Jahren nach dem Wert (Cent) bei Einleitung des Verfahrens. Bis einschließlich
    10 000 Euro (1 000 000 Cent) ein Jahr, darüber fünf Jahre. -/
def einziehungsfristJahre (wertCent : Nat) : Nat :=
  if wertCent ≤ 1000000 then 1 else 5

/-- § 7 Abs 1 Satz 2: Mehrere gesonderte Teile werden zusammengerechnet. -/
def wertGesamt (teile : List Nat) : Nat :=
  teile.foldl (· + ·) 0

/-- § 8 Satz 1 und § 7 Abs 1: der Tag, an dem die Frist abläuft, ist der Jahrestag des Erlagstages (Lesart, siehe Kopf).
    Die Frist beginnt mit dem Erlagstag. -/
def einziehungsfristEnde (erlag : Datum) (wertCent : Nat) : Datum :=
  erlag.plusJahre (einziehungsfristJahre wertCent)

/-- Die Dreistufenregel für einen Zeitpunkt `tag` gegenüber einem Jahrestag `frist`: vor der Frist `nein`, am Jahrestag selbst
    `offen` (Lesart), danach `ja`, sofern nicht eine Hemmung oder ein Beweisgegenstand (§ 8) die Frist verlängert. -/
def fristStufe (frist tag : Datum) (verlaengert : Bool) : Wertung :=
  if Datum.lt tag frist then .nein
  else if tag = frist then .offen
  else if verlaengert then .offen
  else .ja

/-- COVID-19: Die Fristen waren vom 22. März bis 30. April 2020 gehemmt (COVID-19-Justiz-Begleitgesetz für die Gerichte;
    Lesart, hier nicht gegen die Fassung geprüft). Berührt eine Frist diesen Zeitraum, verschiebt sich ihr Ende um höchstens
    die Dauer der Hemmung (Lesart: 40 Tage); ein Ergebnis `ja` nach dem Ende wird dann `offen`, ein `nein` vor dem Ende bleibt. -/
def covidHemmungBeruehrt (beginn tag ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le tag (ende.plusTage 40)

/-- § 7 Abs 1 und § 8, nur die Frist: Die Einziehungsfrist ist erfüllt (`ja`), die Einziehung selbst braucht zusätzlich § 11 Abs 4 (drei Monate nach dem Edikt). Mit `verlaengert = true` (Hemmung oder Beweisgegenstand)
    bleibt das Ergebnis nach der Frist `offen`. Vor 2011 `offen` (§ 18). -/
def einziehungFristErfuellt (erlag tag : Datum) (wertCent : Nat) (verlaengert : Bool) : Wertung :=
  if Datum.lt erlag inKraft then .offen
  else fristStufe (einziehungsfristEnde erlag wertCent) tag
    (verlaengert || covidHemmungBeruehrt erlag tag (einziehungsfristEnde erlag wertCent))

/-- § 7 Abs 2: Die vorzeitige Einziehung ist zulässig, wenn ein Grund vorliegt (verderblich, erhebliche Wertminderung, Kosten
    übersteigen den Wert). „Kann“: eine Befugnis, keine Pflicht. Ergebnis `ja` bei einem der drei Gründe, sonst `offen`. Die Hemmung
    nach § 8 ist hier nicht berücksichtigt (Lesart: die Befugnis besteht unabhängig von der Frist). -/
def vorzeitigEinziehbar (verderblich wertminderung kostenUebersteigen : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder verderblich wertminderung) kostenUebersteigen

/-- § 9 Satz 2: Fällt der Wert nach Ablauf der Frist von einem Jahr unter die Grenze des § 7 Abs 1, kann das Verwahrnis sofort
    eingezogen werden. Gilt nur für ein Verwahrnis, dessen Wert bei Einleitung über der Grenze lag (`einleitungsWertCent`; sonst
    gilt § 7 Abs 1 unmittelbar, `offen`). `wertNachJahr` in Cent, der Wert nach Ablauf eines Jahres. Genau an der Grenze (10 000 Euro)
    `offen`: „unter die Grenze fällt“ ist als „unterhalb“ gelesen. Darüber `nein`. -/
def wertNachFristSofort (einleitungsWertCent wertNachJahr : Nat) : Wertung :=
  if einleitungsWertCent ≤ 1000000 then .offen
  else if wertNachJahr < 1000000 then .ja
  else if wertNachJahr = 1000000 then .offen
  else .nein

/-- § 11 Abs 4: Die Einziehung darf erst nach Ablauf von drei Monaten ab der Kundmachung in der Ediktsdatei ausgesprochen werden.
    Notwendige Bedingung: bis zum Tag des Ablaufs des dritten Monats (Lesart: der Ablauf ist am Ende des Tages) `nein`; danach
    `offen`, weil weitere Voraussetzungen fehlen können. -/
def einziehungAusgesprochenZulaessig (edikt tag : Datum) : Wertung :=
  let frist := edikt.plusMonate 3
  if Datum.le tag frist then .nein else .offen

/-- § 3 Abs 2: Der Vorschuss ist binnen vierzehn Tagen zu erlegen. Das Modell rechnet ab einem gegebenen Tag `beginn` (der Text
    sagt nicht, ab wann); Fristende nach § 33 Abs 2 AVG (Lesart). Die Verschiebung auf den nächsten Werktag ist offen gegen den
    Rahmen der Außerstreitverfahren (§ 126 Abs 2 ZPO, Lesart), weil das Gesetz keinen Rahmen nennt. -/
def vorschussRechtzeitig (beginn tag : Datum) : Wertung :=
  let w := Fristende.rechtzeitigMitOderOhneVerschiebung (beginn.plusTage 14) tag
  if covidHemmungBeruehrt beginn tag (beginn.plusTage 14) && w = .nein then .offen else w

/-- § 15 Abs 1: Der Empfangsberechtigte hat binnen vier Wochen ab der Aufforderung das Sachverwahrnis zu beheben oder die Übersendung
    zu verlangen. Lesart wie bei § 3 Abs 2. -/
def sachverwahrnisRechtzeitig (aufforderung tag : Datum) : Wertung :=
  let w := Fristende.rechtzeitigMitOderOhneVerschiebung (aufforderung.plusTage 28) tag
  if covidHemmungBeruehrt aufforderung tag (aufforderung.plusTage 28) && w = .nein then .offen else w

/-- § 13 Abs 1: Der Anspruch auf Ausfolgung verjährt in 30 Jahren ab Rechtskraft des Einziehungsbeschlusses. `ja`: verjährt
    (nach dem Jahrestag, Lesart wie oben), `offen` am Jahrestag, `nein` davor. -/
def anspruchVerjaehrt (rechtskraft tag : Datum) : Wertung :=
  let w := fristStufe (rechtskraft.plusJahre 30) tag false
  if covidHemmungBeruehrt rechtskraft tag (rechtskraft.plusJahre 30) && w = .ja then .offen else w

/-! ## Beispiele und Sätze -/

/-- § 7 Abs 1 an der Grenze: 10 000 Euro (1 000 000 Cent) ein Jahr, 10 000,01 Euro fünf Jahre. -/
theorem einziehungsfrist_grenze : einziehungsfristJahre 1000000 = 1 ∧ einziehungsfristJahre 1000001 = 5 := by decide

/-- Die Grenze gilt für die Summe: zwei Teile zu je 5 000 Euro ergeben ein Jahr, ein Teil mit einem Cent mehr fünf Jahre. -/
theorem teile_zusammen :
    einziehungsfristJahre (wertGesamt [500000, 500000]) = 1 ∧ einziehungsfristJahre (wertGesamt [500001, 500000]) = 5 := by decide

/-- § 9 Satz 2: Unter der Grenze sofort einziehbar, an der Grenze `offen`, darüber nicht. -/
theorem sofort_stufen :
    wertNachFristSofort 1500000 999999 = .ja ∧ wertNachFristSofort 1500000 1000000 = .offen ∧
    wertNachFristSofort 1500000 1000001 = .nein ∧ wertNachFristSofort 500000 500000 = .offen := by decide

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

/-- § 7 Abs 2: „kann“ ist eine Befugnis; ein zutreffender Grund macht die vorzeitige Einziehung zulässig, auch wenn die beiden anderen offen sind. -/
theorem vorzeitig_befugnis : vorzeitigEinziehbar .offen .ja .offen = .ja ∧ vorzeitigEinziehbar .nein .nein .offen = .offen := by decide

/-- § 11 Abs 4: Edikt am 15. Jänner 2026 kundgemacht. Am 15. April 2026 (Ende des dritten Monats) und davor `nein`, am 16. April
    `offen` (die Einziehung ist dann nicht mehr durch diese Regel ausgeschlossen). -/
theorem edikt_drei_monate :
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .nein ∧
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = .nein ∧
    einziehungAusgesprochenZulaessig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .offen := by decide

/-- § 3 Abs 2: Beginn am 24. Juni 2026 (Mittwoch); der 14. Tag ist der 8. Juli (Mittwoch), kein freier Tag, also keine Verschiebung:
    `ja` bis zum 8. Juli, danach `nein`. -/
theorem vorschuss_frist :
    vorschussRechtzeitig ⟨2026, 6, 24⟩ ⟨2026, 7, 8⟩ = .ja ∧ vorschussRechtzeitig ⟨2026, 6, 24⟩ ⟨2026, 7, 9⟩ = .nein := by decide

/-- § 13 Abs 1: Vor dem Jahrestag der Rechtskraft (30 Jahre) `nein`, am Jahrestag `offen`. Danach `offen` statt `ja`: Die COVID-19-Hemmung
    von 2020 liegt in der Frist und verschiebt ihr Ende (Lesart). -/
theorem verjaehrung_stufen :
    anspruchVerjaehrt ⟨1996, 5, 1⟩ ⟨2026, 4, 30⟩ = .nein ∧ anspruchVerjaehrt ⟨1996, 5, 1⟩ ⟨2026, 5, 1⟩ = .offen ∧
    anspruchVerjaehrt ⟨1996, 5, 1⟩ ⟨2026, 5, 2⟩ = .offen := by decide

/-- Ohne Berührung der COVID-Zeit bleibt `ja` nach dem Jahrestag: Rechtskraft am 1. Juni 1980, Frist bis 1. Juni 2010; am 2. Juni 2010 `ja`. -/
theorem verjaehrung_ohne_covid : anspruchVerjaehrt ⟨1980, 6, 1⟩ ⟨2010, 6, 2⟩ = .ja := by decide

/-- Vor dem Inkrafttreten (§ 18 Abs 1) ist das Ergebnis nicht geprüft: `offen`. -/
theorem vor_inkrafttreten_offen : einziehungFristErfuellt ⟨2010, 6, 1⟩ ⟨2030, 1, 1⟩ 500000 false = .offen := by decide

end AustrianLawLean.VEG.Einziehung
