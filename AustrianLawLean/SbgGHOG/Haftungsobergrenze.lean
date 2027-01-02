import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Haftungsobergrenzengesetz 2018 (Salzburg)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gemeinde-Haftungsobergrenzengesetz 2018 (Salzburg), Gesetzesnummer 20001147, Fassung, die am 2. Jänner 2027 gilt
(abgerufen am 1. Jänner 2027). Dokumentnummern (`LSB…`) der zitierten Paragraphen: § 2 `LSB40020602`, § 3 `LSB40020603`,
§ 4 `LSB40020604`, § 5 `LSB40020605`, § 8 `LSB40020608`; § 1, § 6 und § 7 sind nicht zitiert. Eine frühere oder künftige Fassung
gibt es im RIS nicht.

Das Gesetz hat dieselbe Obergrenze wie das burgenländische (75 % der Bemessung, § 2 Abs 2), aber andere Voraussetzungen für neue
Haftungen: Salzburg verlangt in § 4 Abs 1 keine Befristung und keinen bestimmten Betrag. Modelliert sind § 2, § 4 Abs 1, § 5 Abs 1 und 2
sowie die Übergangsregel des § 8 Abs 3 (bis zur Anwendung der VRV 2015). Summen, Bemessungen und alle Tatsachen sind Eingaben.

Fassung: Gesetzesnummer `20001147`: § 2 (`LSB40020602`), § 3 (`LSB40020603`), § 4 (`LSB40020604`), § 5 (`LSB40020605`), § 8 (`LSB40020608`).

## Geltungsbeginn

Das Gesetz tritt nach § 8 Abs 1 am 1. Jänner 2018 in Kraft und ist auf die Rechnungsjahre ab 2018 anzuwenden. Für Rechnungsjahre vor
2018 antwortet `einhaltung` mit `none`. Die Übergangsregel des § 8 Abs 3 gilt, bis die Gemeinde die VRV 2015 anwendet (§ 40 Abs 2 Z 1
oder 2 VRV 2015); das ist eine Tatsache (Eingabe `vrvAngewendet`).

## Lesarten

* **Obergrenze ohne Rundung (§ 2 Abs 2).** Wie im burgenländischen Gesetz: Die Summe S ist zulässig genau dann, wenn 4 · S ≤ 3 · B
  (B Bemessung in Cent). Der Text sagt nichts über Rundung.
* **Bemessungsgrundlage (§ 2 Abs 2).** Einnahmen an öffentlichen Abgaben nach den Abschnitten 92 und 93 der Anlage 2 VRV 2015, ohne
  Landesumlage, des Jahres t-2. Eingabe.
* **Umklassifizierung (§ 5 Abs 2 Satz 1).** Umklassifizierungen nach ESVG 2010, die veränderte Zurechnungen bewirken, und
  sonstige Passivüberschreitungen gelten nicht als Überschreitung. Ob eine Überschreitung allein darauf beruht, ist eine Eingabe.
* **Zurückführen mit 20 % (§ 5 Abs 1 Satz 2).** Lesart wie im burgenländischen Gesetz: Von den Verringerungen bis zum Erreichen der
  Obergrenze darf höchstens ein Fünftel neu vergeben werden. Nach § 5 Abs 2 Satz 3 gilt das nicht bei Umklassifizierung oder
  sonstiger Passivüberschreitung (Eingabe).
* **Übergangsregel (§ 8 Abs 3 Z 1).** Bis zur VRV 2015 zählt die Summe der Haftungen im Verantwortungsbereich der Gemeinden nach dem ESVG.
  Die Funktion ist dieselbe; die Summe ist die Eingabe.

## Rechtsprechung

Suche nach dem Titel laut Abfrage vom 1. Jänner 2027 (Vwgh, Lvwg, Vfgh): kein Treffer. Zu § 2 bis § 5 wurde kein Rechtssatz gefunden,
der über den Wortlaut hinausgeht.

## Befunde

* **Dieses Salzburger Gesetz verlangt für neue Haftungen keine Befristung (`SbgGHOG.voraussetzungenErfuellt`).** § 4 Abs 1 nennt die
  Maßgabe dieses Gesetzes, die sonst für Haftungen geltenden Bestimmungen und die nachhaltig geordneten Finanzen; was die sonstigen
  Bestimmungen verlangen, ist eine Eingabe.
* **Die Übergangsregel nimmt § 3 Abs 2 und 6 aus (`SbgGHOG.positionen_nur_mit_vrv`).** Bis zur Anwendung der VRV 2015 sind diese
  Absätze nicht anzuwenden.
* **Die Einhaltung ist exakt (`SbgGHOG.sbgghog_einhaltung_sieben_acht`).** Bei einer Bemessung von 10 Cent sind 7 Cent zulässig, 8 Cent nicht.

## Nicht modelliert

* § 1 (Ziele, Geltungsbereich: Stadt Salzburg, Gemeinden, außerbudgetäre Einheiten): Eingaben der Summe.
* § 2 Abs 1: die Summe ist eine Eingabe.
* § 3 Abs 1 bis 6 (Ausweis mit Rahmen, Stand und Zugängen, Positionen, Nominalbetrag, Solidarhaftung anteilig, wirtschaftliche Betrachtung):
  Ausweis und Anteile sind Tatsachen.
* § 4 Abs 1 Z 1 und 2: Wertungen; der Aufrufer gibt sie an.
* § 4 Abs 2 (Risikovorsorge durch Rückstellung, Inanspruchnahme „häufig und über einen längeren Zeitraum“, fünf Finanzjahre Erfahrung):
  Wertung und Beurteilung, nicht modelliert.
* § 5 Abs 2 Satz 2 („binnen angemessener Frist“): Wertung.
* § 6 (Sanktionen durch das Landes-Koordinationskomitee): Zuständigkeit, keine Rechenregel.
* § 7 (Verweisungen auf das BWG in fester Fassung und auf die VRV 2015 in der jeweils geltenden Fassung): nicht nachvollzogen.
* § 8 Abs 2 (Außerkrafttreten des § 5f LHG 2017) und § 8 Abs 3 Z 2 (Instrumente der Risikovorsorge nach § 5f LHG 2017): keine Rechenregel.

-/

namespace AustrianLawLean.SbgGHOG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 2 Abs 1 und 2, § 8 Abs 1 (ab Rechnungsjahr 2018): Die Summe darf 3/4 der Bemessung nicht übersteigen, ohne Rundung: zulässig
genau dann, wenn 4 · Summe ≤ 3 · Bemessung (in Cent). Vor 2018 `none`. Nach § 8 Abs 3 Z 1 ist dieselbe Funktion mit der Summe im
Verantwortungsbereich als Eingabe anzuwenden.
@key p2/abs1
@key p2/abs2
@key 20001147/p8@LSB40020608/abs1
@key 20001147/p8@LSB40020608/abs3/z1
-/
def einhaltung (rechnungsjahr summeCent bemessungCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Option Wertung :=
  if rechnungsjahr < 2018 then none
  else some (if 4 * summeCent ≤ 3 * bemessungCent || durchUmklassifizierungOderPassiv then ja else nein)

/-- § 5 Abs 1 Satz 1 und Abs 2 Satz 1 (ab Rechnungsjahr 2018, vorher `none`): Eine Überschreitung (4 · Summe > 3 · Bemessung) ist
zurückzuführen, außer sie beruht auf einer Umklassifizierung oder auf einer sonstigen Passivüberschreitung (Tatsache, Eingabe).
@key p5/abs1/satz1
@key p5/abs2/satz1
-/
def reduktionspflichtig (rechnungsjahr summeCent bemessungCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Option Bool :=
  if rechnungsjahr < 2018 then none
  else some (decide (3 * bemessungCent < 4 * summeCent) && !durchUmklassifizierungOderPassiv)

/-- § 5 Abs 1 Satz 2 und Abs 2 Satz 3 (Lesart, siehe Kopf): Neu vergeben werden höchstens 20 % der Verringerung, ganzzahlig
5 · neu ≤ Verringerung. Beruht die Überschreitung auf einer Umklassifizierung oder sonstigen Passivüberschreitung, ist diese
Grenze nicht anzuwenden (§ 5 Abs 2, letzter Satz). Das Anstreben der Reduktion binnen angemessener Frist (§ 5 Abs 2 Satz 2) ist eine
Wertung und nicht gerechnet. Die Verringerung zählt nur bis zum Erreichen der Obergrenze (Eingabe).
@key p5/abs1/satz2
@key p5/abs2/satz2
-/
def neuvergabeZulaessig (verringerungCent neuCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Bool :=
  durchUmklassifizierungOderPassiv || decide (5 * neuCent ≤ verringerungCent)

/-- Die Voraussetzungen des § 4 Abs 1: die Maßgabe dieses Gesetzes (Z 1), „sowie der sonst für Haftungen geltenden Bestimmungen“
(Z 1, etwa der Gemeindeordnung) und keine Beeinträchtigung nachhaltig geordneter Finanzen (Z 2). Alle drei sind Wertungen
(Eingaben).
@key 20001147/p4@LSB40020604/abs1
@nicht-modelliert 20001147/p4@LSB40020604/abs2: Risikovorsorge und Beurteilung der Inanspruchnahme, Wertung (Kopf)
-/
def voraussetzungenErfuellt (massgabe sonstigeBestimmungen nachhaltig : Wertung) : Wertung :=
  und massgabe (und sonstigeBestimmungen nachhaltig)

/-- § 8 Abs 3 Z 3: Bis zur Anwendung der VRV 2015 sind § 3 Abs 2 und 6 nicht anzuwenden. `vrvAngewendet` ist eine Tatsache: ohne VRV 2015
sind die Positionen nicht vorgeschrieben (`nein`), mit ihr gelten sie (`ja`).
@key 20001147/p8@LSB40020608/abs3/z3
@nicht-modelliert 20001147/p8@LSB40020608/abs2: Außerkrafttreten des § 5f LHG 2017, keine Rechenregel
@nicht-modelliert 20001147/p8@LSB40020608/abs3/z2: Instrumente der Risikovorsorge nach § 5f LHG 2017, nicht modelliert
@nicht-modelliert 20001147/p8@LSB40020608/abs3/satz1: Einleitung; die Übergangsregeln stehen in Z 1 bis 3
-/
def positionenPflicht (rechnungsjahr : Nat) (vrvAngewendet : Bool) : Option Wertung :=
  if rechnungsjahr < 2018 then none else some (if vrvAngewendet then ja else nein)

/-! ## Beispiele und Sätze -/

/-- Grenzfall: Bei Summe gleich Obergrenze ist die Einhaltung gegeben, einen Cent darüber nicht. -/
theorem sbgghog_einhaltung_grenze :
    einhaltung 2018 750000000 1000000000 false = some ja ∧ einhaltung 2018 750000001 1000000000 false = some nein := by decide

/-- Beispiel ohne ganzen Cent: Bei 10 Cent Bemessung sind 7 Cent zulässig (7,5 Cent Obergrenze), 8 Cent nicht. -/
theorem sbgghog_einhaltung_sieben_acht :
    einhaltung 2018 7 10 false = some ja ∧ einhaltung 2018 8 10 false = some nein := by decide

/-- Vor dem Geltungsbeginn 2018 nicht geregelt. -/
theorem einhaltung_vor_2018 : einhaltung 2017 0 1000000000 false = none := by decide

/-- Allgemein: Ab 2018 ist die Einhaltung genau dann `nein`, wenn 4 · Summe größer als 3 · Bemessung ist. -/
theorem sbgghog_einhaltung_nein_iff (t summe b : Nat) (hj : 2018 ≤ t) :
    einhaltung t summe b false = some nein ↔ 3 * b < 4 * summe := by
  have ht : ¬ t < 2018 := by omega
  unfold einhaltung
  simp only [ht, ↓reduceIte, Bool.or_false, decide_eq_true_eq]
  by_cases hs : 4 * summe ≤ 3 * b
  · have h' : ¬ 3 * b < 4 * summe := by omega
    simp [hs, h']
  · have h' : 3 * b < 4 * summe := by omega
    simp [hs, h']

/-- Beispiel Reduktion: Überschreitung durch Umklassifizierung oder Passivüberschreitung ist keine Pflicht, sonst schon. -/
theorem sbgghog_reduktion_umklassifizierung : reduktionspflichtig 2018 100 100 true = some false := by decide
theorem sbgghog_reduktion_pflicht : reduktionspflichtig 2018 100 100 false = some true := by decide

/-- Eine Überschreitung nur durch Umklassifizierung oder Passivüberschreitung verletzt die Obergrenze nicht (§ 5 Abs 2). -/
theorem sbgghog_passiv_kein_verstoss : einhaltung 2018 8 10 true = some ja := by decide

/-- Grenzfall 20 %: Bei 100 Cent Verringerung darf 20 neu vergeben werden, 21 nicht. -/
theorem sbgghog_neuvergabe_grenze : neuvergabeZulaessig 100 20 false = true ∧ neuvergabeZulaessig 100 21 false = false ∧
    neuvergabeZulaessig 100 21 true = true := by decide

/-- Allgemein: Die Neuvergabe ist zulässig genau dann, wenn sie höchstens ein Fünftel der Verringerung ist. -/
theorem sbgghog_neuvergabe_iff (v n : Nat) : neuvergabeZulaessig v n false = true ↔ 5 * n ≤ v := by
  unfold neuvergabeZulaessig
  simp

/-- Ohne Maßgabe ist die Voraussetzung nicht erfüllt, auch wenn alles andere feststeht. -/
theorem voraussetzungen_nein_bei_nein (x n : Wertung) : voraussetzungenErfuellt nein x n = nein := by
  simp [voraussetzungenErfuellt, und]

/-- Beispiel: alle drei bejaht ergeben `ja`; eine offene Nachhaltigkeit bleibt offen. -/
theorem voraussetzungen_beispiel : voraussetzungenErfuellt ja ja ja = ja ∧ voraussetzungenErfuellt ja ja offen = offen := by decide

/-- Übergangsregel: Ohne Anwendung der VRV 2015 sind § 3 Abs 2 und 6 nicht anzuwenden (`nein`). -/
theorem positionen_nur_mit_vrv : positionenPflicht 2018 false = some nein ∧ positionenPflicht 2017 false = none := by decide

end AustrianLawLean.SbgGHOG
