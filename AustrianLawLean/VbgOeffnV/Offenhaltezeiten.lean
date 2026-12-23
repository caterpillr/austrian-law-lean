import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Werktag-Öffnungszeitenverordnung (§§ 2 bis 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Werktag-Öffnungszeitenverordnung
(Vorarlberg), LGBl. Nr. 34/2003, geändert durch LGBl. Nr. 50/2005, Gesetzesnummer 20000647. Dokumentnummern:
§ 0 (`LVB40008991`), § 1 (`LVB40008986`), § 2 (`LVB40008987`), § 3 (`LVB40008988`), § 4 (`LVB40008989`), § 5 (`LVB40008992`).
Die Verordnung stützt sich auf §§ 4 Abs 2 und 4, 5 Abs 2 des Öffnungszeitengesetzes 2003 (ÖZG).

## Geltungsbeginn

Modelliert ist die Fassung ab der Stammfassung (RIS-Kopf: 2. August 2003). Für Tage davor sagt das Modell
nichts (`offen`). Nach dem RIS-Vermerk betrifft die Änderung LGBl. Nr. 50/2005 nur § 5; §§ 2 bis 4 gelten
nach dem RIS-Vermerk in der Stammfassung. Die Kopfdaten des RIS (15. 12. 2015, 4. 12. 2025) sind nicht als
Fassungsdaten gelesen und werden nicht verwendet. Eine ältere Fassung von § 3 Abs 4 oder § 4 Abs 1 ist nicht
geprüft.

## Zitate

* **§ 2 Abs 1 Vbg:** „Die Verkaufsstellen dürfen, soweit sich nicht nach den folgenden Bestimmungen anderes ergibt,
  an Werktagen, ausgenommen Samstag, von 6.00 Uhr bis 19.30 Uhr offen gehalten werden.“
* **§ 2 Abs 2 Vbg:** „Bäckereibetriebe dürfen ab 5.30 Uhr offen gehalten werden.“
* **§ 2 Abs 3 Vbg:** „Verkaufsstellen für Süßwaren dürfen am Abend höchstens eine Stunde über die im Abs. 1
  festgelegte Öffnungszeit hinaus offen gehalten werden.“
* **§ 2 Abs 4 Vbg:** „Zusätzlich zu den im Abs. 1 festgesetzten Öffnungszeiten dürfen Verkaufsstellen einmal in der
  Kalenderwoche an Werktagen, ausgenommen Samstag, bis 21.00 Uhr offen gehalten werden. Dies gilt auch für die im
  § 4 Abs. 1 und 2 genannten Verkaufsstellen. Diese Regelung gilt nicht für den 24. und 31. Dezember.“
* **§ 3 Abs 1 Vbg:** „Verkaufsstellen dürfen, sofern durch diese Verordnung nichts anderes bestimmt ist, an Samstagen
  von 6.00 Uhr bis 17.00 Uhr offen gehalten werden.“
* **§ 3 Abs 3 Vbg:** „Die Bestimmungen des Abs. 1 gelten nicht für die Verkaufsstellen für Naturblumen und für
  Süßwaren, ferner nicht für Verkaufsstellen für Obst, die im Gelände oder beim Eingang von Krankenanstalten gelegen
  sind.“
* **§ 3 Abs 4 Vbg** (Auszug): „Alle Verkaufsstellen in den Gemeinden Au, Bartholomäberg, Bezau, […] Warth dürfen an
  allen Samstagen in der Zeit vom 15. Mai bis 30. September oder vom 27. Dezember bis zum ersten Samstag nach Ostern bis
  18.00 Uhr offen gehalten werden.“
* **§ 3 Abs 5 Vbg:** „An den letzten vier Samstagen vor dem 24. Dezember dürfen die Verkaufsstellen bis 18.00 Uhr offen
  gehalten werden.“
* **§ 4 Abs 1 Vbg:** „In den im § 3 Abs. 4 genannten Gemeinden dürfen die Verkaufsstellen während der Sommerzeit gemäß
  dem Zeitzählungsgesetz, BGBl. Nr. 78/1976, an Werktagen, ausgenommen an Samstagen, bis 20.00 Uhr offen gehalten
  werden.“
* **§ 4 Abs 2 Vbg** (Auszug): Verkaufsstellen für Lebensmittel, Camping- und Badeartikel u. dgl. auf den in Betrieb
  befindlichen Camping- und Badeplätzen dürfen an Werktagen bis spätestens 20.00 Uhr offen gehalten werden.
* **§ 5 Vbg:** „Für den 24. und 31. Dezember gilt § 6 des Öffnungszeitengesetzes.“

## Lesarten

* **Ersetzen oder ergänzen (Lesart, nicht entschieden):** § 2 Abs 1 setzt die allgemeinen Zeiten für Vorarlberg
  (6.00 bis 19.30 Uhr). Das Bundesrecht (ÖZG § 4 Abs 1) erlaubt Mo bis Fr bis 21.00 Uhr. Ob die Verordnung diese Zeit
  einschränkt (ersetzt) oder nur ergänzt, ist nach dem Wortlaut offen. Das Modell gibt deshalb nur das aus, was
  beide Lesarten gleich beantworten: innerhalb der Verordnungszeiten `ja`, sonst `offen`. Ein `nein` aus dieser
  Verordnung wird nie ausgegeben (Schweigen ist nicht nein).
* **Feiertag als Werktag (Lesart):** Die Verordnung nennt Werktage ohne Feiertage nicht ausdrücklich. Das Modell
  setzt Feiertage und Sonntage aus den Werktagen heraus (Tatsache in der Eingabe `feiertag`).
* **Samstag am 24. und 31. Dezember:** Nach § 5 gilt für diese Tage das ÖZG (§ 6). Das Modell gibt dafür `offen`.
* **Camping am Samstag (§ 4 Abs 2):** Die Vorschrift nennt „Werktage“ ohne Ausnahme für Samstag; das Modell liest sie
  so (Lesart).
* **Letzte vier Samstage vor dem 24. Dezember (§ 3 Abs 5):** aus dem Datum gerechnet; es sind die Samstage vom
  26. November bis 23. Dezember.
* **Camping- und Badeplätze (§ 4 Abs 2):** Die Verlängerung gilt nur, solange der Platz in Betrieb ist (`inBetrieb`);
  sonst gelten die allgemeinen Zeiten.

## Nicht modelliert

* Das Bundesrecht dazu (§§ 3 bis 6 ÖZG, auch der 24. und 31. Dezember) rechnet `OeZG.Offenhaltezeiten`; dieses Modul sagt nur, was die Landesverordnung erlaubt.
* **Sonn- und Feiertage:** Die Verordnung regelt sie nicht; ÖZG § 3 schließt (Bundesrecht). Das Modell gibt `offen`.
* **Ostern:** Vom Zeitraum „27. Dezember bis zum ersten Samstag nach Ostern“ (§ 3 Abs 4) ist der Teil bis 27. März
  gerechnet. Ab 28. März ist Ostern nötig, das keine Eingabe ist; dort gibt das Modell für Samstage nach 17.00 Uhr
  `offen` aus.
* **§ 4 Abs 3 (Gesamtoffenhaltezeit 72 Stunden im Kerngebiet):** nicht modelliert.
* **Abs 4 der Verkaufsstellen nach § 4 Abs 2 (Camping):** Die einmal-wöchentliche Ausnahme bis 21.00 Uhr wird für
  diese Stellen nicht getrennt gerechnet. Bei genutzter Woche gilt das Modell so: bis 20.00 Uhr `ja` (§ 4 Abs 2), von
  20.00 bis 21.00 Uhr `offen`.
* **Sommerzeit:** Die Eingabe `sommerzeit` wird nicht aus dem Datum berechnet, sondern als Tatsache übergeben.

## Befunde

* Die Verordnung gibt nie `nein` aus (Satz `nie_nein`); ob ein Zeitpunkt verboten ist, entscheidet das Bundesrecht
  (ÖZG § 3), nicht diese Verordnung.
-/

-- Modultabelle: §§ 2 bis 5 Vorarlberger Werktag-Öffnungszeitenverordnung (Zeiten an Werktagen) | `nie_nein`

namespace AustrianLawLean.VbgOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Arten von Verkaufsstellen, die die Verordnung unterscheidet. -/
inductive Art where
  /-- Sonstige Verkaufsstelle (§ 2 Abs 1, § 3 Abs 1). -/
  | allgemein
  /-- Bäckereibetrieb (§ 2 Abs 2, § 3 Abs 2). -/
  | baeckerei
  /-- Verkaufsstelle für Süßwaren (§ 2 Abs 3; am Samstag gilt § 3 Abs 3). -/
  | suesswaren
  /-- Naturblumen oder Obst im Gelände oder am Eingang von Krankenanstalten (§ 3 Abs 3). -/
  | naturblumenObst
  /-- Verkaufsstelle auf Camping- oder Badeplätzen (§ 4 Abs 2). -/
  | campingBadeplatz
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle. -/
  art : Art
  /-- Gesetzlicher Feiertag (Werktag im Sinn der Verordnung: nicht Feiertag). -/
  feiertag : Bool
  /-- Gemeinde in der Liste des § 3 Abs 4. -/
  gemeindeListe : Bool
  /-- Sommerzeit nach dem Zeitzählungsgesetz (§ 4 Abs 1). -/
  sommerzeit : Bool
  /-- Der Camping- oder Badeplatz ist in Betrieb (§ 4 Abs 2). -/
  inBetrieb : Bool
  /-- In dieser Kalenderwoche schon einmal die Ausnahme des § 2 Abs 4 genutzt. -/
  wocheSchonGenutzt : Bool

/-- Tage, für die § 5 das Bundesrecht (§ 6 ÖZG) gelten lässt: 24. und 31. Dezember. -/
def bundesTag (d : Datum) : Bool :=
  d.monat == 12 && (d.tag == 24 || d.tag == 31)

/-- Die Sommersaison des § 3 Abs 4 (15. Mai bis 30. September), ohne den Zeitraum ab 27. Dezember. -/
def saisonSommer (d : Datum) : Bool :=
  decide ((d.monat = 5 ∧ 15 ≤ d.tag) ∨ (6 ≤ d.monat ∧ d.monat ≤ 8) ∨ (d.monat = 9 ∧ d.tag ≤ 30))

/-- Die Verordnung gilt seit dem Kopfdatum der Stammfassung (2. August 2003); davor sagt das Modell nichts. -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2003, 8, 2⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn das Fenster den Zeitpunkt umfasst, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- Werktag Montag bis Freitag: § 2 Abs 1 bis 4. Beginn 6.00 Uhr, Bäckerei 5.30 Uhr (Abs 2); Ende 19.30 Uhr,
    Süßwaren 20.30 Uhr (Abs 3), Camping in Betrieb 20.00 Uhr (§ 4 Abs 2), in den Gemeinden des § 3 Abs 4 in der Sommerzeit
    20.00 Uhr (§ 4 Abs 1). Einmal in der Kalenderwoche bis 21.00 Uhr (Abs 4), nicht am 24. und 31. Dezember. -/
def moFr (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if !(gilt stichtag) || bundesTag stichtag then Wertung.offen
  else
    let beginn := if l.art == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
    let ende :=
      if l.art == .suesswaren then Uhrzeit.um 20 30
      else if (l.art == .campingBadeplatz && l.inBetrieb) || (l.gemeindeListe && l.sommerzeit) then Uhrzeit.um 20 0
      else Uhrzeit.um 19 30
    ausgabe (Uhrzeit.zwischen beginn ende t || (!l.wocheSchonGenutzt && Uhrzeit.zwischen (Uhrzeit.um 19 30) (Uhrzeit.um 21 0) t))

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (MMTT, beide eingeschlossen; 1. Mai ist 501)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ d.monat * 100 + d.tag ∧ d.monat * 100 + d.tag ≤ bis)

/-- Samstag: § 3 Abs 1 bis 5 und § 4 Abs 2. Beginn 6.00 Uhr, Bäckerei 5.30 Uhr (Abs 2). Ende 17.00 Uhr; 18.00 Uhr in den
    Gemeinden des Abs 4 (Sommersaison 15. Mai bis 30. September, 27. Dezember bis März) und in den letzten vier Samstagen
    vor dem 24. Dezember (Abs 5, aus dem Datum: 26. November bis 23. Dezember). Naturblumen, Süßwaren, Obst am Krankenhaus: Abs 1 gilt nicht (Abs 3), es gelten nur die
    Abs 4 und 5 bis 18.00 Uhr. Camping in Betrieb: § 4 Abs 2 erlaubt bis
    20.00 Uhr an Werktagen (Lesart: auch am Samstag). -/
def samstag (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if !(gilt stichtag) || bundesTag stichtag then Wertung.offen
  else
    let inListe := l.gemeindeListe
      && (saisonSommer stichtag || imZeitraum stichtag 1227 1231 || imZeitraum stichtag 101 327)
    let achtzehn := inListe || imZeitraum stichtag 1126 1223
    if l.art == .campingBadeplatz && l.inBetrieb then ausgabe (Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t)
    else match l.art with
    | .naturblumenObst | .suesswaren =>
        if achtzehn then ausgabe (Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t) else Wertung.offen
    | _ =>
      let beginn := if l.art == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
      let ende := if achtzehn then Uhrzeit.um 18 0 else Uhrzeit.um 17 0
      ausgabe (Uhrzeit.zwischen beginn ende t)

/-- Offenhalten nach dieser Verordnung. Sonn- und Feiertage regelt sie nicht (Ergebnis `offen`); die Eingabe
    `Lage` trägt die Tatsachen, das Datum ist der Stichtag, die Uhrzeit ist der Zeitpunkt. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if l.feiertag || stichtag.wochentag == 6 then Wertung.offen
  else if stichtag.wochentag == 5 then samstag l stichtag t
  else moFr l stichtag t

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden, am Montag, dem 21. Dezember 2026, nicht Feiertag, nicht in der Liste. -/
def beispielLaden : Lage :=
  { art := .allgemein, feiertag := false, gemeindeListe := false, sommerzeit := false,
    inBetrieb := false, wocheSchonGenutzt := true }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 20. Juni 2026. -/
def samstagJuni : Datum := ⟨2026, 6, 20⟩

/-- Donnerstag, 24. Dezember 2026. -/
def heiligabend : Datum := ⟨2026, 12, 24⟩

/-- **Beispiel (Obergrenze unter der Woche):** Montag 19.30 Uhr ist erlaubt; bei genutzter Woche ist 19.31 Uhr `offen`. -/
theorem werktag_1930 : offenhalten beispielLaden montag (Uhrzeit.um 19 30) = Wertung.ja := by decide

theorem werktag_1931_offen : offenhalten beispielLaden montag (Uhrzeit.um 19 31) = Wertung.offen := by decide

/-- **Satz (Schweigen ist nicht nein):** Die Verordnung gibt nie `nein` aus; was sie nicht erlaubt, bleibt `offen`. -/
theorem nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten samstag moFr
  dsimp only
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split)
    <;> first | decide | (unfold ausgabe; split <;> decide)

/-- **Beispiel (Bäckerei am frühen Morgen):** Mo bis Fr ab 5.30 Uhr; 5.29 Uhr ist `offen`. -/
example : offenhalten { beispielLaden with art := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with art := .baeckerei } montag (Uhrzeit.um 5 29) = Wertung.offen := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 5 59) = Wertung.offen := by decide

/-- **Beispiel (Campingplatz):** 20.00 Uhr nur, wenn der Platz in Betrieb ist. -/
example : offenhalten { beispielLaden with art := .campingBadeplatz, inBetrieb := true } montag (Uhrzeit.um 20 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with art := .campingBadeplatz } montag (Uhrzeit.um 20 0) = Wertung.offen := by
  decide

/-- **Beispiel (letzte vier Samstage):** Samstag, 28. November 2026, bis 18.00 Uhr; am 21. November nicht. -/
example : offenhalten beispielLaden ⟨2026, 11, 28⟩ (Uhrzeit.um 18 0) = Wertung.ja := by decide

example : offenhalten beispielLaden ⟨2026, 11, 21⟩ (Uhrzeit.um 18 0) = Wertung.offen := by decide

/-- **Beispiel (Wochenausnahme):** Ist die Woche noch frei, ist 20.00 Uhr am Montag erlaubt, sonst `offen`. -/
example : offenhalten { beispielLaden with wocheSchonGenutzt := false } montag (Uhrzeit.um 20 0) = Wertung.ja := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 20 0) = Wertung.offen := by decide

/-- **Beispiel (Samstag):** 17.30 Uhr ist in der Sommersaison in einer Gemeinde der Liste erlaubt, 17.30 Uhr sonst `offen`. -/
example : offenhalten { beispielLaden with gemeindeListe := true } samstagJuni (Uhrzeit.um 17 30) = Wertung.ja := by decide

example : offenhalten beispielLaden samstagJuni (Uhrzeit.um 17 30) = Wertung.offen := by decide

/-- **Beispiel (Sonntag):** Die Verordnung regelt den Sonntag nicht. -/
example : offenhalten beispielLaden ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (24. Dezember):** Ein Werktag, aber § 5 überlässt den Tag dem Bundesrecht. -/
example : offenhalten beispielLaden heiligabend (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (vor der Stammfassung):** Am 1. Juli 2003 sagt das Modell nichts. -/
example : offenhalten beispielLaden ⟨2003, 7, 1⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

end AustrianLawLean.VbgOeffnV
