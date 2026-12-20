import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KGEG.Hoehe

/-!
# Kriegsgefangenenentschädigung: Personenkreis und Ausschluss (§§ 1, 2 KGEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Kriegsgefangenenentschädigungsgesetz (KGEG), Gesetzesnummer 20001054:
§ 1 (`NOR40028679`, seit 1. 1. 2002 in dieser Fassung, BGBl. I Nr. 40/2002), § 2 (`NOR40013643`, seit 1. 1. 2001). Zitate:

* **§ 1:** „Österreichische Staatsbürger, die 1. im Verlauf des Ersten oder Zweiten Weltkrieges in Kriegsgefangenschaft gerieten, oder
  2. im Verlauf des Zweiten Weltkrieges oder während der Zeit der Besetzung Österreichs durch die Alliierten Mächte von einer
  ausländischen Macht aus politischen oder militärischen Gründen festgenommen und angehalten wurden, oder 3. sich auf Grund politischer
  Verfolgung oder drohender politischer Verfolgung im Sinne des Opferfürsorgegesetzes, BGBl. Nr. 183/1947, außerhalb des Gebietes der
  Republik Österreich befanden und aus den in Z 2 angeführten Gründen von einer ausländischen Macht festgenommen und nach Beginn des
  Zweiten Weltkrieges angehalten wurden, haben Anspruch auf eine Leistung nach Maßgabe der Bestimmungen dieses Bundesgesetzes.“
* **§ 2:** „Von der in diesem Bundesgesetz vorgesehenen Geldleistung sind Personen ausgeschlossen, deren Verhalten in Wort oder Tat
  mit den Gedanken und Zielen eines freien, demokratischen Österreich unvereinbar war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Tatsachen sind Eingaben.** Die Zeitpunkte und Gründe der Gefangenschaft (Z 1 bis 3) sind Pflichtfelder ohne Voreinstellung.
* **§ 2 ist eine Wertung.** Ob das Verhalten „mit den Gedanken und Zielen eines freien, demokratischen Österreich unvereinbar“ war,
  entscheidet das Modell nicht. Es nimmt den Ausgang als Eingabe (`ja`, `nein`, `offen`). Ein Ausschluss, der feststeht, wirkt also
  wie ein Ausschluss; ist er offen, bleibt das Ergebnis offen.
* **Die Verbindung der Gründe in Z 3** („aus den in Z 2 angeführten Gründen“) ist als Eingabe `verfolgtFestgenommen` gefasst: Der Aufrufer
  bejaht sie, wenn beides zutrifft.

## Befunde

* **Ohne Staatsbürgerschaft gibt es keinen Anspruch, auch wenn § 2 offen ist (`ausland_feststehend`):** Die Staatsbürgerschaft
  steht fest; dann entscheidet der Personenkreis, bevor die offene Wertung des § 2 zählt. Feststehend schlägt offen.
* **Ein Ausschluss nach § 2 macht den Anspruch nicht gleich „offen“ (`ausschluss_ja_nein`):** Wer die Wertung „ja“ hat, bekommt „ausgeschlossen“;
  wer „offen“ hat, bekommt „offen“ (`ausschluss_offen_offen`), und nicht „betrag“.
* **Z 2 allein genügt für den Personenkreis (`ein_grund_genuegt`):** Ist die Staatsbürgerschaft gegeben und eine Festnahme nach Z 2
  belegt, ist der Personenkreis erfüllt; das gilt unabhängig von Z 1 und Z 3 (die drei Wege sind alternativ).

## Nicht modelliert

* Der Antrag (§ 15 Abs 1 Satz 1: Leistungen sind durch Antrag geltend zu machen) und der Nachweis der Voraussetzungen durch Unterlagen
  (§ 15 Abs 1 Satz 2), die Mitwirkungspflicht (§ 15 Abs 3, 4).
* Die Beurteilung nach dem Opferfürsorgegesetz (Z 3): Ob die politische Verfolgung im Sinne des OFG vorlag, ist eine Eingabe.
* § 21 und § 21a (Antragsfristen): Übergangsrecht, abgelaufen; siehe `Hoehe`.
* Die Zuständigkeit des Entscheidungsträgers (§ 11) und die Konkurrenz mehrerer Ansprüche (§ 12).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 KGEG | `ausland_feststehend`, `ausschluss_ja_nein`, `ausschluss_offen_offen`, `ein_grund_genuegt`

namespace AustrianLawLean.KGEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tatsachen zum Personenkreis des § 1 KGEG. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Lebenslauf where
  /-- Österreichische Staatsbürgerschaft (§ 1 Eingangssatz). -/
  oesterreicherin : Bool
  /-- § 1 Z 1: Kriegsgefangenschaft im Verlauf des Ersten oder Zweiten Weltkrieges. -/
  kriegsgefangenschaft : Bool
  /-- § 1 Z 2: von einer ausländischen Macht aus politischen oder militärischen Gründen festgenommen und angehalten
  (im Zweiten Weltkrieg oder während der Besetzung Österreichs). -/
  festgenommen : Bool
  /-- § 1 Z 3: außerhalb der Republik aus politischer Verfolgung (OFG) und aus den Gründen der Z 2 festgenommen und nach Beginn
  des Zweiten Weltkrieges angehalten. -/
  verfolgtFestgenommen : Bool

/-- § 1 KGEG: Personenkreis. Staatsbürgerschaft und mindestens einer der drei Wege (Z 1, Z 2, Z 3). -/
def personenkreis (l : Lebenslauf) : Bool :=
  l.oesterreicherin && (l.kriegsgefangenschaft || l.festgenommen || l.verfolgtFestgenommen)

/-- §§ 1, 2 KGEG: Ist der Anspruch gegeben? „nein“ steht fest, wenn der Personenkreis fehlt; sonst entscheidet der Ausschluss
nach § 2 (`ausschluss`), der als Wertung eingegeben wird. -/
def anspruchW (l : Lebenslauf) (ausschluss : Wertung) : Wertung :=
  und (ofBool (personenkreis l)) (nicht ausschluss)

/-- Ausgang der Leistungsprüfung für eine Person mit `monate` vollen Monaten Gefangenschaft. -/
inductive Ergebnis where
  /-- Monatsbetrag in Cent (§ 4 Abs 1, siehe `Hoehe`). -/
  | betrag (cent : Nat)
  /-- Der Anspruch fehlt: Personenkreis oder § 2 steht fest. -/
  | ausgeschlossen
  /-- Der Ausschluss nach § 2 ist offen. -/
  | offen
  /-- Die Gefangenschaft dauerte weniger als drei Monate; der Text nennt dafür keinen Betrag. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Leistungsprüfung: Erst ob der Anspruch fehlt, dann ob er offen ist, dann die Höhe. -/
def leistungsErgebnis (l : Lebenslauf) (ausschluss : Wertung) (monate : Nat) : Ergebnis :=
  match anspruchW l ausschluss with
  | nein => .ausgeschlossen
  | offen => .offen
  | ja => match Hoehe.monatsbetragCent monate with
    | some c => .betrag c
    | none => .nichtGeregelt

/-- Beispiel: Ein Kriegsgefangener mit österreichischer Staatsbürgerschaft, ohne Ausschluss. -/
def beispielKriegsgefangener : Lebenslauf :=
  { oesterreicherin := true, kriegsgefangenschaft := true, festgenommen := false, verfolgtFestgenommen := false }

/-- **Satz (Staatsbürgerschaft feststehend, Ausschluss offen):** Ohne österreichische Staatsbürgerschaft ist der Anspruch
ausgeschlossen, auch wenn der Ausschluss nach § 2 offen ist. -/
theorem ausland_feststehend (l : Lebenslauf) (h : l.oesterreicherin = false) (m : Nat) :
    leistungsErgebnis l offen m = .ausgeschlossen := by
  unfold leistungsErgebnis anspruchW personenkreis
  simp [h]
  rfl

/-- **Satz (Ausschluss „ja“):** Steht der Ausschluss nach § 2 fest, ist der Anspruch ausgeschlossen, gleich ob der Personenkreis erfüllt ist. -/
theorem ausschluss_ja_nein (l : Lebenslauf) (m : Nat) :
    leistungsErgebnis l ja m = .ausgeschlossen := by
  unfold leistungsErgebnis anspruchW
  cases personenkreis l <;> rfl

/-- **Satz (Ausschluss „offen“ bleibt offen):** Ist der Personenkreis erfüllt und der Ausschluss offen, bleibt das Ergebnis offen,
nie „Betrag“. -/
theorem ausschluss_offen_offen (l : Lebenslauf) (h : personenkreis l = true) (m : Nat) :
    leistungsErgebnis l offen m = .offen := by
  unfold leistungsErgebnis anspruchW
  simp [h]
  rfl

/-- **Satz (ein Weg genügt):** Staatsbürgerschaft und Z 2 allein genügen für den Personenkreis, unabhängig von Z 1 und Z 3. -/
theorem ein_grund_genuegt (l : Lebenslauf) (h1 : l.oesterreicherin = true) (h2 : l.festgenommen = true) :
    personenkreis l = true := by
  unfold personenkreis
  simp [h1, h2]

/-- **Beispiel (Ergebnis mit Betrag):** Kriegsgefangener, 24 Monate, Ausschluss „nein“: 26,00 Euro im Monat. -/
example : leistungsErgebnis beispielKriegsgefangener nein 24 = .betrag 2600 := by
  decide

/-- **Beispiel (offen):** Derselbe Kriegsgefangene, Ausschluss offen: keine Höhe. -/
example : leistungsErgebnis beispielKriegsgefangener offen 24 = .offen := by
  decide

/-- **Beispiel (kurze Gefangenschaft):** Zwei Monate: der Text nennt keinen Betrag. -/
example : leistungsErgebnis beispielKriegsgefangener nein 2 = .nichtGeregelt := by
  decide

/-- **Beispiel (ausgeschlossen durch § 2):** Ausschluss „ja“. -/
example : leistungsErgebnis beispielKriegsgefangener ja 24 = .ausgeschlossen := by
  decide

end AustrianLawLean.KGEG.Anspruch
