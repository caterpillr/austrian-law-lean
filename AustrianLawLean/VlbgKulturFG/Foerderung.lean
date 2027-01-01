import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Kulturförderungsgesetz (VlbgKulturFG): Immunitätszusage, Beschlüsse, Einberufung, Amtszeit

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Kulturförderungsgesetz, Gesetzesnummer `20000338`, Abruf vom 31. Dezember 2026
(Gesamtfassung, Stand 1. Januar 2027). Modelliert sind:
* § 12 Abs 1 bis 3 (`LVB40037727`, seit 2019-04-03): Immunitätszusage für Kulturgut-Leihgaben;
* § 10 Abs 4 und Abs 7 (`LVB40042275`, seit 2022-01-01): Einberufung, Beschlussfähigkeit und Beschluss der Kulturbeiräte und Kommissionen;
* § 8 Abs 5 (`LVB40004759`, seit 2009-08-01) und § 13 Abs 5 (`LVB40037726`, seit 2019-04-03): Höchstzahl der Funktionsperioden in Kunstkommissionen.

Vor dem Stichtag der jeweiligen Fassung sagt das Modul nichts (`none` bzw. `offen`). Die früheren Fassungen sind nicht gelesen und nicht
verglichen. „Mehrheit“ und „zwei Drittel“ sind als Lesarten im Kopf genannt.

Zitate (Wortlaut der Fassung oben):
* § 12 Abs 1: „Die Landesregierung kann auf Antrag der Leitung einer öffentlichen Ausstellung dem Leihgeber oder der Leihgeberin die
  vorübergehende sachliche Immunität eines Kulturgutes rechtsverbindlich zusagen, wenn“
* § 12 Abs 1 lit c: „die antragstellende Person eine mit Nachweisen versehene schriftliche Erklärung abgibt, dass ihr nach sorgfältiger und
  zumutbarer Prüfung keine Gründe bekannt sind, die Dritte gegen den Rückgabeanspruch des Leihgebers oder der Leihgeberin geltend machen könnten.“
* § 12 Abs 3: „Die Immunitätszusage ist vor der Einfuhr des Kulturgutes für die im Zusammenhang mit der Ausstellung erforderliche Zeit,
  längstens jedoch für ein Jahr, mit Bescheid und unter Gebrauch der Worte „rechtsverbindliche Immunitätszusage“ zu erteilen.“
* § 10 Abs 4: „Die Einberufung hat auch zu erfolgen, wenn dies zwei Drittel der Mitglieder des jeweiligen Gremiums unter Angabe des
  Grundes verlangen.“
* § 10 Abs 7: „Beschlussfähigkeit ist gegeben, wenn die Einladung ordnungsgemäß erfolgt ist und mindestens die Hälfte der Mitglieder
  anwesend ist. Zu einem Beschluss ist die einfache Mehrheit der Stimmen erforderlich.“
* § 8 Abs 5: „Niemand darf für mehr als zwei Funktionsperioden Mitglied nach Abs. 4 lit. b sein.“
* § 13 Abs 5: „Für Personen, die bereits nach dem bisherigen Kulturförderungsgesetz mindestens eine Funktionsperiode lang Mitglied einer
  Kunstkommission waren, gilt § 8 Abs. 5 mit der Maßgabe, dass sie höchstens noch eine weitere Funktionsperiode Mitglied sein dürfen.“

Lesarten (der Wortlaut entscheidet sie nicht; ein Beispiel zeigt sie):
* **Mehrheit und Enthaltungen:** § 10 Abs 7 sagt nur „einfache Mehrheit der Stimmen“ und regelt Enthaltungen nicht; Näheres kann eine
  Geschäftsordnung (Abs 8, nicht gelesen) bestimmen. Gerechnet werden beide Lesarten (Enthaltung zählt nicht; Enthaltung zählt wie eine
  Nein-Stimme, so § 12 Abs 4 des Tiroler Gesetzes). Wo sie verschieden ausgehen, ist das Ergebnis `offen`. Bei Gleichstand der
  Ja- und Nein-Stimmen ist der Antrag nicht beschlossen.
* **Mitglieder:** Die Hälfte in § 10 Abs 7 und die zwei Drittel in § 10 Abs 4 zählen alle Mitglieder des Gremiums, den Vorsitz eingeschlossen.
* **Zwei Drittel:** „zwei Drittel der Mitglieder“ wird als mindestens zwei Drittel gelesen (`3 * verlangt ≥ 2 * mitglieder`).
* **Jahresfrist:** § 12 Abs 3 sagt „längstens jedoch für ein Jahr“ und nennt den Beginn nicht (das Tiroler Gesetz: ab der Einfuhr). Bis vor
  dem Jahrestag der Zusage `ja`, bis zum Jahrestag der Einfuhr `offen`, danach `nein`.
* **Zusage zu spät:** „vor der Einfuhr“: nach dem Tag der Einfuhr `nein`, am Tag selbst `offen`.
* **Übergang:** § 13 Abs 5 zählt die Perioden nach altem Recht als eigene Eingabe; die Maßgabe „höchstens noch eine weitere“ wird so gelesen,
  dass danach keine weitere Bestellung mehr möglich ist.

## Geltungsbeginn

`gilt_ab_immunitaet` (§ 12, seit 2019-04-03), `gilt_ab_beirat` (§ 10, seit 2022-01-01) und `gilt_ab_amtszeit` (§ 8 Abs 5 mit § 13 Abs 5,
seit 2019-04-03 in dieser Fassung; § 8 Abs 5 selbst gilt seit 2009-08-01, erst § 13 Abs 5 in der gelesenen Fassung seit 2019). Vor dem jeweiligen Stichtag gibt die Funktion `none` bzw. `offen`.

## Mutationsprüfung

Gleichwertiger Mutant: `gilt_ab_amtszeit` und `gilt_ab_immunitaet` sind derselbe Tag (3. April 2019).

## Nicht modelliert

* § 1 bis § 7 (Kulturauftrag, Ziele, Gegenstand, Mittel, Verfahren, Förderrichtlinien): Zwecke und Verfahren ohne Rechnung; § 4 Abs 2
  (mehrjährige Förderung) ist keine Frist.
* § 7 Abs 2 und 3 (Zusammensetzung der Beiräte, Zahl der Mitglieder): Organisation; die Zahl der Beiratsmitglieder ist kein Ausschluss.
* § 8 Abs 1 bis 4 (Kunstkommissionen, Zahl von vier bis sieben Mitgliedern, drei Jahre): Organisation.
* § 9 (sonstige Kommissionen): Bestellung durch Verordnung; § 9 Abs 3 erklärt auch § 8 Abs 5 für sinngemäß anwendbar (`periodenStehenNichtEntgegen` gilt dafür entsprechend, nicht eigens modelliert).
* § 10 Abs 1, 2, 3, 5, 6 und 8 (Vorsitz, Abberufung, Sachverständige, Geschäftsordnung): Verfahren; § 10 Abs 7 Satz 3 und 4 (Stimmrecht
  des Vorsitzes und der berichtenden Person, Befangenheit nach § 7 AVG) sind eine Stimmfrage, die die Eingabe „Stimmen“ schon enthält.
* § 11 (Kulturbericht, Trennung nach Geschlecht): Berichtspflicht ohne Frist.
* § 12 Abs 4 (Geltung des Bundesgesetzes über die Immunität von Kulturgut-Leihgaben für die zivil- und prozessrechtlichen Wirkungen): hier
  nicht geprüft; Abs 5 (Auskunftsgesetz): Verfahren.
* § 13 Abs 1 bis 4 und 6 (Inkrafttreten 1. August 2009, Außerkrafttreten des Gesetzes LGBl. Nr. 4/1974, Übergang der Kulturbeiräte
  und Förderrichtlinien): abgelaufen oder ohne laufende Rechnung.
* § 14 (Inkrafttreten der Novelle 2022): Datum der Novelle; steht im Geltungsbeginn.

## Rechtsprechung

* Abfragen am 1. Januar 2027 (`judikatur`, Gerichte Vwgh, Vfgh, Lvwg, Justiz): Normen ‚KulturFG Vlbg‘ und der Titel ‚Kulturförderungsgesetz‘, ‚Landeskulturbeirat‘ und ‚Kulturbeirat‘ (Normfeld): kein Treffer. Begriffe ‚Immunitätszusage‘, ‚Kulturgut-Leihgaben‘ und ‚Kunst am Bau‘ im Entscheidungstext (`--entscheidungstexte`): kein Treffer bei Lvwg, Vwgh und Vfgh; bei Justiz warnt das Werkzeug wie oben. Daraus folgt: hier ist keine Entscheidung gefunden. Die Immunitätszusage (§ 12), die Einberufung und der Beschluss (§ 10) und die Amtszeit (§ 8 Abs 5) sind auf den Wortlaut gestützt; die Zahlen ‚zwei Drittel‘ und ‚Mehrheit‘ sind Lesarten.

## Befunde

* Die Immunitätszusage ist eine Befugnis („kann“); das Modell sagt `ja` nur, dass die Landesregierung zusagen darf (`beispielImmunitaet`).
* Anders als Tirol nennt Vorarlberg keinen Ausschluss für Bundesmuseen.
* Ob eine Enthaltung in Vorarlberg als Stimme zählt, sagt das Gesetz nicht: Bei drei Ja, zwei Nein und einer Enthaltung ist offen,
  ob der Antrag beschlossen ist (`beschluss 3 2 1`). In Tirol zählt die Enthaltung als Ablehnung.
* Bei der Amtszeit greift die Höchstzahl zwei nur für Personen ohne Perioden nach altem Recht; mit einer solchen Periode ist nach einer
  Bestellung Schluss (`periodenStehenNichtEntgegen`).

-/

namespace AustrianLawLean.VlbgKulturFG

open AustrianLawLean.Grundlagen

/-- Stichtag § 12 (Fassung LGBl. Nr. 26/2019, seit 2019-04-03). -/
def gilt_ab_immunitaet : Datum := ⟨2019, 4, 3⟩

/-- Stichtag § 10 Abs 4 und 7 (Fassung LGBl. Nr. 4/2022, seit 2022-01-01). -/
def gilt_ab_beirat : Datum := ⟨2022, 1, 1⟩

/-- Stichtag § 8 Abs 5 und § 13 Abs 5 (Fassung seit 2019-04-03). -/
def gilt_ab_amtszeit : Datum := ⟨2019, 4, 3⟩

/-- Angaben zu einer Immunitätszusage nach § 12 (Fassung seit 2019-04-03). Jede Tatsache ist eine Eingabe. -/
structure Immunitaet where
  /-- § 12 Abs 1 lit a: ausländisches Kulturgut wird vorübergehend zu einer öffentlichen Ausstellung in Vorarlberg ausgeliehen. -/
  auslaendischesKulturgut : Bool
  /-- § 12 Abs 1: Antrag der Leitung der öffentlichen Ausstellung. -/
  antragDerLeitung : Bool
  /-- § 12 Abs 1 lit b und Abs 2: öffentliches Interesse. -/
  oeffentlichesInteresse : Wertung.Wertung
  /-- § 12 Abs 1 lit c: mit Nachweisen versehene schriftliche Erklärung über die Gründe Dritter. -/
  erklaerungMitNachweisen : Bool
  /-- Tag, an dem die Zusage erteilt wird. -/
  zusageTag : Datum
  /-- Tag der Einfuhr des Kulturguts. -/
  einfuhr : Datum
  /-- Letzter Tag, bis zu dem die Zusage gilt. -/
  ende : Datum
  /-- § 12 Abs 3: Zusage mit Bescheid. -/
  bescheid : Bool
  /-- § 12 Abs 3: Gebrauch der Worte „rechtsverbindliche Immunitätszusage“. -/
  worte : Bool

/-- § 12 Abs 3 Satz 1: „vor der Einfuhr“. `ja`, wenn die Zusage vor dem Tag der Einfuhr erteilt wird, `nein` danach; am Einfuhrtag
    selbst `offen`.
    @key p12/abs3 -/
def zusageZeitig (i : Immunitaet) : Wertung.Wertung :=
  if Datum.lt i.zusageTag i.einfuhr then .ja
  else if Datum.lt i.einfuhr i.zusageTag then .nein
  else .offen

/-- § 12 Abs 1 und 2: Darf die Landesregierung zusagen? `ja`: Befugnis (das Wort „kann“), nicht Pflicht. `nein`: ein Merkmal fehlt.
    `offen`: das öffentliche Interesse ist offen. Anders als das Tiroler Gesetz nennt Vorarlberg keinen Ausschluss für Bundesmuseen.
    Nach dem Tag der Einfuhr `nein`, am Tag selbst `offen` (`zusageZeitig`). Vor dem Stichtag des Tages der Zusage `offen`.
    @key p12/abs1
    @key p12/abs2 -/
def zusageMoeglich (i : Immunitaet) : Wertung.Wertung :=
  if Datum.lt i.zusageTag gilt_ab_immunitaet then .offen
  else if i.auslaendischesKulturgut && i.antragDerLeitung && i.erklaerungMitNachweisen then
    Wertung.Wertung.und i.oeffentlichesInteresse (zusageZeitig i)
  else .nein

/-- § 12 Abs 3 Satz 1: „längstens jedoch für ein Jahr“, ohne genannten Beginn (Lesart im Kopf): `ja` bis zum Tag vor dem Jahrestag der
    Zusage, bis zum Jahrestag der Einfuhr `offen`, danach `nein`.
    @key p12/abs3 -/
def dauerInnerhalbEinesJahres (zusageTag einfuhr ende : Datum) : Wertung.Wertung :=
  if Datum.le ende (Datum.vortag (Datum.plusJahre zusageTag 1)) then .ja
  else if Datum.le ende (Datum.plusJahre einfuhr 1) then .offen
  else .nein

/-- § 12 Abs 3 Satz 1: „mit Bescheid und unter Gebrauch der Worte“. Nur `true`, wenn beides vorliegt; das Gesetz nennt für das Fehlen
    keine Folge, das Modell stellt nur fest, ob die Form erfüllt ist.
    @key p12/abs3
    @nicht-modelliert p12/abs4: Wirkungen nach dem Bundesgesetz über die Immunität von Kulturgut-Leihgaben: nicht hier geprüft
    @nicht-modelliert p12/abs5: Auskunftsbegehren nach dem Auskunftsgesetz: Verfahren -/
def formFestgestellt (bescheid worte : Bool) : Bool := bescheid && worte

/-- § 10 Abs 7 Satz 1: Beschlussfähigkeit. `mitglieder` zählt alle Mitglieder des Gremiums; „mindestens die Hälfte“ heißt
    `mitglieder ≤ 2 * anwesend`. `none` vor dem Stichtag 2022-01-01.
    @key p10@LVB40042275/abs7 -/
def beschlussfaehig (stichtag : Datum) (eingeladen : Bool) (mitglieder anwesend : Nat) : Option Bool :=
  if Datum.lt stichtag gilt_ab_beirat then none
  else if anwesend ≤ mitglieder then some (eingeladen && decide (mitglieder ≤ 2 * anwesend))
  else none

/-- § 10 Abs 7 Satz 2: Beschluss mit einfacher Mehrheit der Stimmen. `ja` nur, wenn die Ja-Stimmen in beiden Lesarten der Enthaltungen
    die Mehrheit haben (Lesarten im Kopf), `nein`, wenn in keiner, sonst `offen`. Vor dem Stichtag `offen`.
    @key p10@LVB40042275/abs7
    @nicht-modelliert p10@LVB40042275/abs1: Wahl des Vorsitzes und der Stellvertretung: Organisation
    @nicht-modelliert p10@LVB40042275/abs2: Vertretung der vorsitzenden Person: Organisation
    @nicht-modelliert p10@LVB40042275/abs3: Erlöschen der Funktion, Abberufung: Organisation
    @nicht-modelliert p10@LVB40042275/abs5: Teilnahme des zuständigen Regierungsmitglieds: Verfahren
    @nicht-modelliert p10@LVB40042275/abs6: Beiziehung von Sachverständigen: Verfahren
    @nicht-modelliert p10@LVB40042275/abs8: Geschäftsordnung durch Verordnung: Verfahren -/
def beschluss (ja nein enthaltungen : Nat) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_beirat then .offen
  else if nein + enthaltungen < ja then .ja
  else if nein < ja then .offen
  else .nein

/-- § 10 Abs 4: Einberufung auf Verlangen von zwei Dritteln der Mitglieder (Lesart: mindestens zwei Drittel) unter Angabe des Grundes (`grundAngegeben`). `none` vor dem Stichtag.
    @key p10@LVB40042275/abs4 -/
def einberufungVerlangt (stichtag : Datum) (grundAngegeben : Bool) (verlangt mitglieder : Nat) : Option Bool :=
  if Datum.lt stichtag gilt_ab_beirat then none
  else some (grundAngegeben && decide (2 * mitglieder ≤ 3 * verlangt))

/-- § 8 Abs 5 mit § 13 Abs 5: darf ein Mitglied einer Kunstkommission nach `neuePerioden` Funktionsperioden noch einmal bestellt werden?
    `altePerioden`: Funktionsperioden nach dem bisherigen Gesetz. Ohne solche Perioden höchstens zwei Perioden insgesamt; mit mindestens
    einer solchen Periode höchstens noch eine weitere (Lesart, im Kopf genannt). `none` vor dem Stichtag 2019-04-03.
    @key p8/abs5
    @key p13/abs5
    @nicht-modelliert p8/abs1: Kunstkommissionen und ihre Bereiche: Organisation
    @nicht-modelliert p8/abs2: Kunst im öffentlichen Raum: Organisation
    @nicht-modelliert p8/abs3: Beratung und jährliche Information: Verfahren
    @nicht-modelliert p8/abs4: Zusammensetzung und drei Jahre: Organisation, die Zahl ist keine Rechtsfolge
    @nicht-modelliert p13/abs1: Inkrafttreten: steht im Geltungsbeginn
    @nicht-modelliert p13/abs2: Außerkrafttreten des früheren Gesetzes: ohne laufende Rechnung
    @nicht-modelliert p13/abs3: Übergang: ohne laufende Rechnung
    @nicht-modelliert p13/abs4: Bestehen der Kulturbeiräte bis zur ersten Periode: Übergang
    @nicht-modelliert p13/abs6: Förderrichtlinien ab Kundmachung: Übergang -/
def periodenStehenNichtEntgegen (stichtag : Datum) (altePerioden neuePerioden : Nat) : Option Bool :=
  if Datum.lt stichtag gilt_ab_amtszeit then none
  else if 1 ≤ altePerioden then some (decide (neuePerioden < 1))
  else some (decide (neuePerioden < 2))

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein Gemälde aus Italien für eine Ausstellung in Bregenz; Interesse bejaht, Antrag der Leitung, Erklärung mit Nachweisen,
    Zusage am 1. Februar 2027 mit Bescheid und den Worten, Einfuhr am 1. März 2027, Ende 30. Juni 2027. -/
def beispielImmunitaet : Immunitaet :=
  { auslaendischesKulturgut := true, antragDerLeitung := true, oeffentlichesInteresse := .ja, erklaerungMitNachweisen := true,
    zusageTag := ⟨2027, 2, 1⟩, einfuhr := ⟨2027, 3, 1⟩, ende := ⟨2027, 6, 30⟩, bescheid := true, worte := true }

example : zusageMoeglich beispielImmunitaet = .ja := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with erklaerungMitNachweisen := false } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with antragDerLeitung := false } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with oeffentlichesInteresse := .offen } = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with zusageTag := ⟨2019, 4, 2⟩ } = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with zusageTag := ⟨2019, 4, 3⟩ } = .ja := by decide +kernel

example : zusageZeitig beispielImmunitaet = .ja := by decide +kernel
example : zusageZeitig { beispielImmunitaet with zusageTag := ⟨2027, 3, 1⟩ } = .offen := by decide +kernel
example : zusageZeitig { beispielImmunitaet with zusageTag := ⟨2027, 3, 2⟩ } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with zusageTag := ⟨2027, 3, 2⟩ } = .nein := by decide +kernel

example : dauerInnerhalbEinesJahres ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 31⟩ = .ja := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 2, 1⟩ = .offen := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

example : formFestgestellt true true = true := rfl
example : formFestgestellt true false = false := rfl

example : beschlussfaehig ⟨2026, 12, 30⟩ true 9 5 = some true := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 30⟩ true 9 4 = some false := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 30⟩ false 9 9 = some false := by decide +kernel
example : beschlussfaehig ⟨2021, 12, 31⟩ true 9 9 = none := by decide +kernel

example : beschluss 3 2 0 ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : beschluss 3 2 1 ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : beschluss 4 2 1 ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : beschluss 2 2 0 ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : beschluss 2 3 5 ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : beschluss 3 2 0 ⟨2021, 12, 31⟩ = .offen := by decide +kernel

example : einberufungVerlangt ⟨2026, 12, 30⟩ true 6 9 = some true := by decide +kernel
example : einberufungVerlangt ⟨2026, 12, 30⟩ true 5 9 = some false := by decide +kernel
example : einberufungVerlangt ⟨2026, 12, 30⟩ false 6 9 = some false := by decide +kernel
example : einberufungVerlangt ⟨2021, 12, 31⟩ true 9 9 = none := by decide +kernel

example : periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 0 0 = some true := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 0 1 = some true := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 0 2 = some false := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 1 0 = some true := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 1 1 = some false := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2019, 4, 3⟩ 0 0 = some true := by decide +kernel
example : periodenStehenNichtEntgegen ⟨2019, 4, 2⟩ 0 0 = none := by decide +kernel

/-- **Satz (Ein Beschluss braucht eine Mehrheit der Stimmen):** Nach dem Stichtag ist ein `ja` nur möglich, wenn die Ja-Stimmen die
    Nein-Stimmen und die Enthaltungen zusammen übersteigen. -/
theorem vlbg_beschluss_nur_mit_mehrheit (ja nein enthaltungen : Nat) (s : Datum) (h : beschluss ja nein enthaltungen s = .ja)
    (hs : Datum.lt s gilt_ab_beirat = false) : nein + enthaltungen < ja := by
  unfold beschluss at h
  rw [hs] at h
  by_cases h1 : nein + enthaltungen < ja
  · exact h1
  · by_cases h2 : nein < ja <;> simp [h1, h2] at h

/-- **Satz (Vor dem Stichtag der Zusage gilt nichts):** Liegt der Tag der Zusage vor dem 3. April 2019, ist die Befugnis `offen`. -/
theorem vlbg_zusage_vor_stichtag (i : Immunitaet) (h : Datum.lt i.zusageTag gilt_ab_immunitaet = true) :
    zusageMoeglich i = .offen := by
  unfold zusageMoeglich
  simp [h]

end AustrianLawLean.VlbgKulturFG
