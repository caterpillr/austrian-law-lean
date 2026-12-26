import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# NÖ Gemeindeordnung 1973: Gemeindevorstand, Misstrauensantrag und Abberufung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 26. Dezember 2026:
§ 19 (`LNO40001688`, seit 1. Jänner 2015), § 24 (`LNO40085195`), § 111 (`LNO40085293`), § 112 (`LNO40085294`), §§ 24, 111, 112 seit 27. Jänner 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 19 Abs 1:** „Der Gemeinderat besteht in Gemeinden mit einer Einwohnerzahl bis 500 aus 13 Mitgliedern, von 501 bis 1.000 aus 15
  Mitgliedern“ (und so fort bis „von mehr als 30.000 aus 45 Mitgliedern.“).

Zitate:
* **§ 24 Abs 1:** „Der Gemeindevorstand besteht aus dem(n) Vizebürgermeister(n) und den geschäftsführenden Gemeinderäten.“ „In
  Gemeinden mit über 2.000 Einwohnern kann der Gemeinderat beschließen, daß ein zweiter Vizebürgermeister zu wählen ist.“ „In
  Gemeinden mit über 10.000 Einwohnern kann der Gemeinderat beschließen, daß auch ein dritter Vizebürgermeister zu wählen ist.“
  „Die Anzahl der Mitglieder des Gemeindevorstandes darf den dritten Teil der Zahl der Gemeinderäte nicht übersteigen; sie hat
  aber jedenfalls zu betragen:“ (bis 1.000 Einwohner 4, bis 5.000 5, bis 7.000 6, bis 10.000 7, bis 20.000 8, darüber 9).
* **§ 111 Abs 3 lit c:** „im Falle einer schriftlichen Abberufung durch jene Wahlpartei, auf deren Wahlvorschlag das Mitglied in
  den Gemeindevorstand (Stadtrat) gewählt wurde, mit der Wahl eines neuen Mitgliedes zum Gemeindevorstand (Stadtrat).“ „Das
  Abberufungsschreiben, das von mehr als der Hälfte der bestehenden Gemeinderatsmitglieder der betreffenden Wahlpartei unterfertigt
  sein muß, muß an den Bürgermeister gerichtet werden“
* **§ 112 Abs 1 und 2:** „Der Gemeinderat kann dem Bürgermeister das Mißtrauen aussprechen.“ „Einen Antrag auf Ausspruch des
  Mißtrauens kann jedes Mitglied des Gemeinderates unterschriftlich stellen.“ „Ein Dringlichkeitsantrag ist unzulässig.“
* **§ 112 Abs 3:** „Binnen vier Wochen nach Einlangen des Mißtrauensantrages am Gemeindeamt (Stadtamt) muß der Vizebürgermeister
  eine Sitzung des Gemeinderates zur Abstimmung über den Mißtrauensantrag einberufen“ „Die Abstimmung muß mit Stimmzettel und
  geheim erfolgen.“ „Erhält der Antrag die Zustimmung von mindestens zwei Drittel aller Mitglieder des Gemeinderates, so erlischt
  das Amt als Bürgermeister.“

## Geltungsbeginn

Die drei Paragraphen gelten seit 27. Jänner 2026 in dieser Fassung; die Funktionen geben davor `none`. Die Fassungen davor
(`LNO40001693`, `LNO40024318`, `LNO40056419`, gelesen am 26. Dezember 2026) hatten dieselbe Staffel des Vorstandes, verlangten für
den Antrag die Schriftform und für das Abberufungsschreiben mehr als die Hälfte der „Gemeinderatsmitglieder der betreffenden
Wahlpartei“ (nun „bestehenden“); der Wortlaut zur Zwei-Drittel-Mehrheit ist gleich. § 126 enthält eine ältere Übergangsregel zu § 111 Abs 2 und 3
(LGBl. Nr. 55/2017, ab der folgenden Funktionsperiode), die für die Stichtage des Modells ohne Wirkung ist; zur geltenden Fassung
der §§ 24, 111 und 112 wurde dort keine gefunden. Die Staffeln `mindestzahl` und `gemeinderatsgroesse` haben keinen Stichtag; die
Prüfungen mit Stichtag geben davor `none`.

## Lesarten

* **„aber jedenfalls“.** Die Mindestzahl gilt auch dort, wo sie über dem dritten Teil der Gemeinderäte liegt. Bei den
  Ratsgrößen des § 19 kommt das nicht vor (`noe_mindestzahl_nie_ueber_drittel`), nur bei einem kleineren Rat.
* **Verfahren beim Misstrauen.** Unterschriftlicher Antrag, kein Dringlichkeitsantrag und die ordnungsgemäße Sitzung sind
  Annahmen; die geheime Abstimmung mit Stimmzettel ist Eingabe.
* **„aller Mitglieder des Gemeinderates“.** Die Zahl ist die Gesamtzahl der Mitglieder; der Bürgermeister gehört dazu, darf aber
  nicht mitstimmen (Abs 3).
* **‚Binnen vier Wochen einberufen‘.** 28 Tage ab dem Einlangen; fällt der letzte Tag auf einen freien Tag, ordnet der Text keine
  Verschiebung an und die Antwort ist bis zum folgenden Werktag `offen`.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH): zu §§ 111 und 112 kein Treffer. Zu § 24 VfGH-Rechtssätze zur
Wahl des Gemeindevorstandes (WI-6/85, WI6/2020, WI9/2020, WI5/2021: Aufteilung der Sitze und Anfechtung, nicht die Zahl der
Mitglieder) und VwGH 2002/08/0020 (Sozialversicherung).

## Befunde

* **Bei den gesetzlichen Ratsgrößen liegt die Mindestzahl nie über dem Drittel (`noe_mindestzahl_nie_ueber_drittel`).**
* **Misstrauen braucht mehr als zwei Drittel der Stimmenden (`noe_misstrauen_mehr_als_zwei_drittel_der_abstimmenden`).**
  Bezugsgröße sind alle Mitglieder, der Bürgermeister stimmt aber nicht mit.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Sitzaufteilung auf die Wahlparteien und die Wahl (§§ 98 bis 107), die Neuwahl binnen zwei Wochen (§ 115), der Beginn und das Ende der Funktionsperiode (§ 24 Abs 2
  und 3), der Amtsverzicht (§ 111 Abs 1) und die Kundmachung (§ 111 Abs 4, § 112 Abs 4).
* Der Verlust des Amtes durch Verlust der Wählbarkeit oder nach § 13 Bundes-Gemeindeaufsichtsgesetz (§ 111 Abs 2 und 3 lit a, b, d).

-/

-- Modultabelle: §§ 24 Abs 1, 111 Abs 3, 112 NÖ GO | `noe_mindestzahl_nie_ueber_drittel`, `noe_mindestzahl_grenzen`, `noe_misstrauen_mehr_als_zwei_drittel_der_abstimmenden`

namespace AustrianLawLean.NOeGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung der §§ 24, 111 und 112. -/
def beginn : Datum := ⟨2026, 1, 27⟩

/-- § 24 Abs 1: Mindestzahl der Mitglieder des Gemeindevorstandes nach der Einwohnerzahl. -/
def mindestzahl (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 4 else if einwohner ≤ 5000 then 5 else if einwohner ≤ 7000 then 6
  else if einwohner ≤ 10000 then 7 else if einwohner ≤ 20000 then 8 else 9

/-- § 19 Abs 1: Zahl der Gemeinderatsmitglieder nach der Einwohnerzahl. -/
def gemeinderatsgroesse (e : Nat) : Nat :=
  if e ≤ 500 then 13 else if e ≤ 1000 then 15 else if e ≤ 2000 then 19 else if e ≤ 3000 then 21 else if e ≤ 4000 then 23
  else if e ≤ 5000 then 25 else if e ≤ 7000 then 29 else if e ≤ 10000 then 33 else if e ≤ 20000 then 37
  else if e ≤ 30000 then 41 else 45

/-- § 24 Abs 1: Höchstens der dritte Teil der Gemeinderäte, aber jedenfalls die Mindestzahl (*Lesart*, siehe Kopf). -/
def vorstandZulaessig (stichtag : Datum) (mitglieder einwohner gemeinderaete : Nat) : Option Bool :=
  seit beginn stichtag
    (decide (mindestzahl einwohner ≤ mitglieder) && decide (3 * mitglieder ≤ gemeinderaete ∨ mitglieder = mindestzahl einwohner))

/-- § 24 Abs 1: Zahl der Vizebürgermeister, die der Gemeinderat höchstens wählen darf. -/
def hoechstzahlVizebuergermeister (stichtag : Datum) (einwohner : Nat) : Option Nat :=
  seit beginn stichtag (if 10000 < einwohner then 3 else if 2000 < einwohner then 2 else 1)

/-- § 112 Abs 3: Der Antrag braucht mindestens zwei Drittel aller Mitglieder des Gemeinderates; `ja` sind die Zustimmungen.
Zustimmen kann höchstens ein Mitglied weniger als die Gesamtzahl, weil der Bürgermeister nicht mitstimmt: mehr Zustimmungen sind
eine unmögliche Eingabe und bleiben `offen`. -/
def misstrauen (stichtag : Datum) (ja mitglieder : Nat) (geheim : Bool) : Option Wertung :=
  seit beginn stichtag
    (if mitglieder ≤ ja then .offen else pruefeZahl ja mitglieder (geheim && mindestensZweiDrittel ja mitglieder))

/-- § 112 Abs 3: Der Vizebürgermeister beruft die Sitzung binnen vier Wochen nach Einlangen ein. -/
def einberufungRechtzeitig (einlangen einberufen : Datum) : Option Wertung :=
  seit beginn einlangen (binnenTagen einlangen einberufen 28)

/-- § 111 Abs 3 lit c: Das Abberufungsschreiben braucht mehr als die Hälfte der bestehenden Gemeinderatsmitglieder der
Wahlpartei, auf deren Wahlvorschlag das Mitglied gewählt wurde. Das Schreiben geht an den Bürgermeister; das Amt endet erst
„mit der Wahl eines neuen Mitgliedes“. -/
def abberufungsschreiben (stichtag : Datum) (unterschriften fraktion : Nat) : Option Wertung :=
  seit beginn stichtag (pruefeZahl unterschriften fraktion (mehrAlsHaelfte unterschriften fraktion))

/-! ## Größe des Vorstandes -/

/-- Grenzen der Einwohnerstaffel, beide Seiten. -/
theorem noe_mindestzahl_grenzen :
    mindestzahl 1000 = 4 ∧ mindestzahl 1001 = 5 ∧ mindestzahl 5000 = 5 ∧ mindestzahl 5001 = 6 ∧ mindestzahl 7000 = 6 ∧
    mindestzahl 7001 = 7 ∧ mindestzahl 10000 = 7 ∧ mindestzahl 10001 = 8 ∧ mindestzahl 20000 = 8 ∧ mindestzahl 20001 = 9 := by
  decide

/-- Für jede Einwohnerzahl liegt die Mindestzahl zwischen 4 und 9. -/
theorem noe_mindestzahl_schranken (e : Nat) : 4 ≤ mindestzahl e ∧ mindestzahl e ≤ 9 := by
  unfold mindestzahl
  repeat' split
  all_goals omega

/-- Für jede Einwohnerzahl bleibt die Mindestzahl des § 24 im dritten Teil der Ratsgröße des § 19. -/
theorem noe_mindestzahl_nie_ueber_drittel (e : Nat) : 3 * mindestzahl e ≤ gemeinderatsgroesse e := by
  unfold mindestzahl gemeinderatsgroesse
  repeat' split
  all_goals omega

/-- Nur bei einem kleineren Rat als nach § 19 schlägt die Mindestzahl das Drittel (*Lesart*). -/
example : vorstandZulaessig ⟨2026, 3, 1⟩ 5 1001 9 = some true ∧ vorstandZulaessig ⟨2026, 3, 1⟩ 4 1001 9 = some false ∧
    vorstandZulaessig ⟨2026, 3, 1⟩ 6 1001 9 = some false := by decide +kernel

/-- Über der Mindestzahl zählt das Drittel: bei 21 Gemeinderäten sind 7 Mitglieder zulässig, 8 nicht. -/
example : vorstandZulaessig ⟨2026, 3, 1⟩ 7 3000 21 = some true ∧ vorstandZulaessig ⟨2026, 3, 1⟩ 8 3000 21 = some false := by
  decide +kernel

/-- Bis 500 Einwohner: 13 Gemeinderäte, 4 Vorstandsmitglieder. -/
example : gemeinderatsgroesse 500 = 13 ∧ gemeinderatsgroesse 501 = 15 ∧ gemeinderatsgroesse 30001 = 45 ∧
    vorstandZulaessig ⟨2026, 3, 1⟩ 4 500 13 = some true := by decide +kernel

/-- Zweiter Vizebürgermeister erst über 2.000, dritter erst über 10.000 Einwohnern. -/
example : hoechstzahlVizebuergermeister ⟨2026, 3, 1⟩ 2000 = some 1 ∧ hoechstzahlVizebuergermeister ⟨2026, 3, 1⟩ 2001 = some 2 ∧
    hoechstzahlVizebuergermeister ⟨2026, 3, 1⟩ 10000 = some 2 ∧ hoechstzahlVizebuergermeister ⟨2026, 3, 1⟩ 10001 = some 3 := by
  decide +kernel

/-! ## Misstrauen und Abberufung -/

/-- Beispiel: 19 Mitglieder, 13 Zustimmungen reichen, 12 nicht; 19 Zustimmungen sind unmöglich. -/
example : misstrauen ⟨2026, 3, 1⟩ 13 19 true = some .ja ∧ misstrauen ⟨2026, 3, 1⟩ 12 19 true = some .nein ∧
    misstrauen ⟨2026, 3, 1⟩ 13 19 false = some .nein ∧ misstrauen ⟨2026, 3, 1⟩ 19 19 true = some .offen := by decide +kernel

/-- Ein angenommener Antrag hat für jede Größe die Zustimmung von mehr als zwei Dritteln der Abstimmenden (ohne den
Bürgermeister). -/
theorem noe_misstrauen_mehr_als_zwei_drittel_der_abstimmenden (ja m : Nat) (g : Bool) (h : misstrauen ⟨2026, 3, 1⟩ ja m g = some .ja) :
    2 * (m - 1) < 3 * ja := by
  have hb : beginn.le ⟨2026, 3, 1⟩ = true := by decide +kernel
  simp only [misstrauen, seit, hb, ite_true, Option.some.injEq] at h
  split at h
  · cases h
  · rw [pruefeZahl_ja] at h
    obtain ⟨hm, _, hz⟩ := h
    rw [Bool.and_eq_true] at hz
    replace hz := hz.2
    simp only [mindestensZweiDrittel, decide_eq_true_eq] at hz
    omega

/-- Frist: Antrag am Montag, 2. März 2026; die Sitzung ist bis Montag, 30. März, einzuberufen. -/
example : einberufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by decide +kernel

/-- Abberufung: bei sechs Gemeinderäten der Wahlpartei braucht es vier Unterschriften. -/
example : abberufungsschreiben ⟨2026, 3, 1⟩ 4 6 = some .ja ∧ abberufungsschreiben ⟨2026, 3, 1⟩ 3 6 = some .nein := by
  decide +kernel

/-- Vor dem 27. Jänner 2026 sagt das Modell nichts. -/
example : misstrauen ⟨2026, 1, 26⟩ 19 19 true = none ∧ vorstandZulaessig ⟨2026, 1, 26⟩ 4 800 13 = none ∧
    abberufungsschreiben ⟨2026, 1, 26⟩ 4 6 = none ∧ hoechstzahlVizebuergermeister ⟨2026, 1, 26⟩ 3000 = none := by
  decide +kernel

end AustrianLawLean.NOeGO.Vorstand
