import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Burgenländisches Gemeindebezügegesetz: Bezüge der Organe der Gemeinden (§§ 4, 6, 7, 8, 10, 11, 17, 22)

Quelle: RIS, Gesetzesnummer 10000510, Stand 30. Dezember 2026 (Gesamttext der geltenden Fassung, CC BY 4.0).
Die Prozentsätze der §§ 6, 10, 11 und 17 stehen in der Fassung LGBl. Nr. 17/2023 (§ 33 Abs 9, in Kraft am 1. Jänner 2023).
Frühere Fassungen sind **nicht modelliert**. Eine Stichtagsfunktion hat nur § 6 (`buergermeisterBgoSeit`, vor dem 1. Jänner 2023
`none`); alle anderen Werte gelten ab 1. Jänner 2023 und prüfen kein Datum.

Fassung (Gesetzesnummer 10000510): § 4 (`LBG12006981`), § 6 (`LBG40025455`), § 7 (`LBG12006984`), § 8 (`LBG12006985`), § 10 (`LBG40025456`),
§ 11 (`LBG40025457`), § 17 (`LBG40025458`), § 22 (`LBG40018504`), § 25 (`LBG40018505`), § 33 (`LBG40025459`).

Wörtlich (§ 6): „Der Bürgermeisterin oder dem Bürgermeister gebührt ein Bezug in der Höhe des nachstehenden
Prozentsatzes des Ausgangsbetrages gemäß § 2:“ Die Stufen nach der Einwohnerzahl sind in Tabellen mit Prozentsätzen
auf zwei Nachkommastellen angegeben; hier in Hundertstelprozent (2776 = 27,76 %).

Wörtlich (§ 7): „Dem ersten Vizebürgermeister gebührt ein Bezug in der Höhe von 40 % des Bezuges des Bürgermeisters,
dem zweiten Vizebürgermeister ein Bezug in der Höhe von 20% des Bezuges des Bürgermeisters.“

## Annahmen

* **Ausgangsbetrag (§ 2 Abs 1):** Er ist der Ausgangsbetrag des Nationalrats-Bezugs, wie ihn der Rechnungshof mit Wirksamkeit zum
  1. Jänner 2023 kundgemacht hat, angepasst nach Abs 2; eine beliebige andere Kundmachung ist nicht gemeint.
  Die Kundmachung kennt das Modell nicht; er ist eine **Eingabe** in Cent (`ausgangCent`). Die Anpassung nach § 2 Abs 2
  (Bundesverfassungsrecht) ist ebenfalls außerhalb.
* **Anspruch bei § 7 und § 8:** Er ist vorausgesetzt (Vizebürgermeister, übriges Vorstandsmitglied oder Kassenführer, „der
  Mitglied des Gemeinderates ist“); die Funktionen prüfen das nicht.
* **Bezugsgrundlage von § 7 und § 8:** Gerechnet wird vom Bezug des Bürgermeisters nach § 6 **ohne** den Zuschlag des
  § 25b (nicht modelliert). Der Text sagt „des Bezuges des Bürgermeisters“ und nennt den Zuschlag dort nicht; diese Lesart ist eine Annahme.
* **Einwohnerzahl (§ 25):** Sie ist eine Eingabe. Die Zählung zum Stichtag 31. Oktober gilt erst ab dem übernächsten
  Kalenderjahr; das Modell prüft das nicht.
* **Rundung:** Der Bruttobezug wird nicht gerundet (die Rundung des § 5 Abs 3 betrifft nur den Nettobetrag der
  Auszahlung, nicht modelliert). Beträge sind `Rat` in Cent.
* **Prozentsatz als Bruch:** Ein Prozentsatz in Hundertstelprozent `p` bedeutet `p / 10000` des Ausgangsbetrags.

## Rechtsprechung

Abfrage im RIS (`ris.py judikatur`, Gesetzestitel und je Norm § 6, § 22, § 25b, § 26, in Justiz, Vwgh, Lvwg, Vfgh): keine
Treffer (30. 12. 2026). Die Lesarten unten sind daher ohne Rechtssatz.

## Spannungen

Keine.

## Befunde

* Der Prozentsatz des Bürgermeister-Bezugs sinkt mit der Einwohnerzahl nie (`buergermeisterProzentBgo_monoton`), und die
  Stufen schließen lückenlos an (500 → 501 Einwohner: 27,76 % → 31,72 %).

## Nicht modelliert

@nicht-modelliert 10000510/p25: Einwohnerzahl ist eine Eingabe; Stichtag, Veröffentlichung und Wirkung nach zwei Jahren sind Verfahren der Statistik und nicht geprüft.
@nicht-modelliert 10000510/p33: Inkrafttreten und Übergangsbestimmungen; vom Stichtag 1. Jänner 2023 (§§ 6, 10, 11, 17) ist nur der des § 6 als Stichtagsfunktion umgesetzt (Geltungsbeginn unten).
* § 25b: Zuschlag von 25 % bei hauptberuflicher Ausübung, Erklärung (vier Wochen), Mandatsbezug und die Einkünfte-Schranke des Abs 2 Satz 2 bleiben für ein späteres Paket; der Zuschlag gilt nach dem Wortlaut nur für § 6, nicht für §§ 11 und 17.
* § 26: Pensionsversicherungsbeitrag nach Geburtsjahr (12,55 %, Tabelle Abs 1a) mit Beitragsgrundlage nach §§ 45, 54 ASVG (Höchstbeitragsgrundlage), Ausnahme für pensionsversicherungsfreie Organe (Abs 2) und Stichtag 2013; für ein späteres Paket.
* § 27: Anrechnungsbetrag (22,8 % bzw. 23,6 %, Sonderregel für Monate mit 11,75 %-Beitrag), Zuständigkeit und Zahlungstermine; für ein späteres Paket.
* § 9: Obergrenzen „bis zur Höhe“ und das Ermessen des Gemeinderats (Wertung), für ein späteres Paket.
* § 5: Auszahlung, Rundung des Nettobetrags auf 10 Cent und Fälligkeit am Arbeitstag.
* § 3: Anfall, Teilmonat (ein Dreißigstel je Tag), Tod und Doppelbezug.
* § 23: Reisekosten und Kilometergeld (Verweis auf das Reisegebührenrecht der Gemeindebeamten).
* § 24: Ruhen der Bezüge nach mehr als zweimonatiger Verhinderung.
* § 25a: Bezugskürzung bei Ruhebezügen des Bundes, der Länder und der Kommission.
* § 25c: Bezugsfortzahlung (75 %, Dauer, Abzug von Einkünften).
* § 29: Freiwillige Pensionsvorsorge (Bürgermeister, zehn Elftel).
* § 35: Übergangsbestimmungen zur Novelle 2013 (Anrechnung vor 2013).
* § 12: Vizebürgermeister in Eisenstadt; für ein späteres Paket.
* § 13: übrige Stadtsenatsmitglieder in Eisenstadt; für ein späteres Paket.
* § 14: besondere Aufgaben in Eisenstadt (Obergrenze, Ermessen); für ein späteres Paket.
* § 15: sonstige Gemeinderatsmitglieder in Eisenstadt (Obergrenze, Ermessen); für ein späteres Paket.
* § 16: Stadtbezirksvorsteher in Eisenstadt (Obergrenze, Ermessen); für ein späteres Paket.
* § 18: Vizebürgermeister in Rust; für ein späteres Paket.
* § 19: übrige Stadtsenatsmitglieder in Rust; für ein späteres Paket.
* § 20: besondere Aufgaben in Rust (Obergrenze, Ermessen); für ein späteres Paket.
* § 21: sonstige Gemeinderatsmitglieder in Rust (Obergrenze, Ermessen); für ein späteres Paket.
* § 28: Anrechnung als Beitragsmonate (Zählung, keine Rechnung).
* § 30: Verfahren (Bescheid des Gemeinderats); keine Rechnung.
* § 30a: Verzicht auf Bezüge und Sitzungsgelder; er ändert den ausgezahlten Betrag. Ob jemand nach einem Verzicht Sitzungsgeld nach § 22 erhält, lässt der Text offen (`erhaeltBezug` ist Eingabe).
* § 31: Verweisungen (B-VG, ASVG, GSVG).
* § 32: eigener Wirkungsbereich der Gemeinden.
* § 34: Aufhebung älterer Rechtsvorschriften.
* § 1: Anwendungsbereich (nennt die Organe, rechnet nichts).
* § 2: Ausgangsbetrag als Eingabe (Abs 2: Anpassung nach dem Bundesverfassungsrecht, außerhalb).

## Geltungsbeginn

Die Prozentsätze der §§ 6, 10, 11 und 17 gelten seit 1. Jänner 2023 (LGBl. Nr. 17/2023). Nur § 6 hat eine Stichtagsfunktion
(`none` vor diesem Tag); alle anderen Werte prüfen kein Datum. Die früheren Fassungen sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6–8, 10, 11, 17, 22 Bgld. GBezG | `buergermeisterProzentBgo_monoton`

namespace AustrianLawLean.BgldGBezG

open AustrianLawLean.Grundlagen

/-! ## Ausgangsbetrag und Prozentsätze -/

/-- Die Bezugsstufen für Bürgermeister (§ 6, Gemeinden nach der Burgenländischen Gemeindeordnung), in
Hundertstelprozent. Die Stufen sind lückenlos: bis 500, 501 bis 1 000, 1 001 bis 1 500, 1 501 bis 2 000,
2 001 bis 2 500, 2 501 bis 3 000, 3 001 bis 4 000, 4 001 bis 5 000, 5 001 bis 7 000, über 7 000 Einwohner.
@key 10000510/p6 -/
def buergermeisterProzentBgo (einwohner : Nat) : Nat :=
  if einwohner ≤ 500 then 2776
  else if einwohner ≤ 1000 then 3172
  else if einwohner ≤ 1500 then 3469
  else if einwohner ≤ 2000 then 3666
  else if einwohner ≤ 2500 then 3864
  else if einwohner ≤ 3000 then 4161
  else if einwohner ≤ 4000 then 4458
  else if einwohner ≤ 5000 then 4754
  else if einwohner ≤ 7000 then 5051
  else 5413

/-- Der Bezug als Cent: Ausgangsbetrag mal Prozentsatz in Hundertstelprozent, geteilt durch 10 000. -/
def bezugCent (ausgangCent prozent : Nat) : Rat :=
  (ausgangCent : Rat) * (prozent : Rat) / 10000

/-- Der Bezug der Bürgermeisterin oder des Bürgermeisters (§ 6) mit dem Stichtag der Fassung 2023. Vor dem
1. Jänner 2023 `none`: die früheren Stufen sind nicht modelliert. -/
def buergermeisterBgoSeit (tag : Datum) (ausgangCent einwohner : Nat) : Option Rat :=
  Fassungsstichtag.abStichtag ⟨2023, 1, 1⟩ tag (bezugCent ausgangCent (buergermeisterProzentBgo einwohner))

set_option maxHeartbeats 2000000 in
/-- Der Prozentsatz nach § 6 sinkt mit der Einwohnerzahl nie: ein größerer Ort bekommt nie einen kleineren Prozentsatz. -/
theorem buergermeisterProzentBgo_monoton {a b : Nat} (h : a ≤ b) :
    buergermeisterProzentBgo a ≤ buergermeisterProzentBgo b := by
  unfold buergermeisterProzentBgo
  repeat' split
  all_goals omega

/-- Grenzfall § 6: bei 500 Einwohnern 27,76 %, bei 501 Einwohnern 31,72 %. -/
example : buergermeisterProzentBgo 500 = 2776 ∧ buergermeisterProzentBgo 501 = 3172 := by decide

/-- Grenzfall § 6 oben: bei 7 000 Einwohnern 50,51 %, bei 7 001 Einwohnern 54,13 %. -/
example : buergermeisterProzentBgo 7000 = 5051 ∧ buergermeisterProzentBgo 7001 = 5413 := by decide

/-- Die übrigen Stufengrenzen des § 6, je letzter und erster Wert. -/
example : buergermeisterProzentBgo 1000 = 3172 ∧ buergermeisterProzentBgo 1001 = 3469 ∧
    buergermeisterProzentBgo 1500 = 3469 ∧ buergermeisterProzentBgo 1501 = 3666 ∧
    buergermeisterProzentBgo 2000 = 3666 ∧ buergermeisterProzentBgo 2001 = 3864 ∧
    buergermeisterProzentBgo 2500 = 3864 ∧ buergermeisterProzentBgo 2501 = 4161 ∧
    buergermeisterProzentBgo 3000 = 4161 ∧ buergermeisterProzentBgo 3001 = 4458 ∧
    buergermeisterProzentBgo 4000 = 4458 ∧ buergermeisterProzentBgo 4001 = 4754 ∧
    buergermeisterProzentBgo 5000 = 4754 ∧ buergermeisterProzentBgo 5001 = 5051 := by decide

/-- Beispiel: eine Gemeinde mit 1 200 Einwohnern, Ausgangsbetrag 1 000 000 Cent (Rechenbeispiel):
der Bürgermeister bekommt 34,69 % davon, 346 900 Cent. -/
example : bezugCent 1000000 (buergermeisterProzentBgo 1200) = 346900 := by decide +kernel

/-- Vor dem Stichtag 1. Jänner 2023 `none`, am Stichtag die Stufe der Einwohnerzahl. -/
example : buergermeisterBgoSeit ⟨2022, 12, 31⟩ 1000000 1200 = none ∧
    buergermeisterBgoSeit ⟨2023, 1, 1⟩ 1000000 1200 = some 346900 := by decide +kernel

/-! ## Eisenstadt (§ 11) und Rust (§ 17) -/

/-- § 11: Bürgermeister in Eisenstadt, 80,15 % des Ausgangsbetrags (ohne Einwohnerstufen).
@key 10000510/p11 -/
def bgmEisenstadtProzent : Nat := 8015

/-- § 17: Bürgermeister in Rust, 39,63 % des Ausgangsbetrags (ohne Einwohnerstufen).
@key 10000510/p17 -/
def bgmRustProzent : Nat := 3963

/-- Beispiel: Ausgangsbetrag 1 000 000 Cent, Eisenstadt: 801 500 Cent. -/
example : bezugCent 1000000 bgmEisenstadtProzent = 801500 := by decide +kernel

/-- Beispiel: Ausgangsbetrag 1 000 000 Cent, Rust: 396 300 Cent. -/
example : bezugCent 1000000 bgmRustProzent = 396300 := by decide +kernel

/-! ## Vizebürgermeister, Vorstand, Ortsvorsteher -/

/-- Rang der Vizebürgermeister nach § 7 (Gemeinden nach der Gemeindeordnung). -/
inductive Vizerang
  | erster
  | zweiter

/-- § 7: der erste Vizebürgermeister 40 %, der zweite 20 % des Bezuges des Bürgermeisters (in Hundertstelprozent
des Bürgermeister-Bezugs nach § 6, ohne Zuschlag; siehe Annahmen).
@key 10000510/p7 -/
def vizeProzent : Vizerang → Nat
  | .erster => 4000
  | .zweiter => 2000

/-- Der Vizebürgermeister-Bezug in Cent: Bürgermeister-Bezug nach § 6 mal § 7-Prozentsatz. -/
def vizeBezugCent (ausgangCent einwohner : Nat) (rang : Vizerang) : Rat :=
  bezugCent ausgangCent (buergermeisterProzentBgo einwohner) * (vizeProzent rang : Rat) / 10000

/-- § 8: übrige Mitglieder des Gemeindevorstands und der Kassenführer mit Mandat im Gemeinderat: 15 % des
Bürgermeister-Bezugs nach § 6 (in Hundertstelprozent; siehe Annahmen). Der Anspruch ist vorausgesetzt: Vorstandsmitglied, oder
Kassenführer, „der Mitglied des Gemeinderates ist“.
@key 10000510/p8 -/
def vorstandProzent : Nat := 1500

/-- Vorstandsmitglied-Bezug in Cent (§ 8, Bürgermeister nach § 6). -/
def vorstandBezugCent (ausgangCent einwohner : Nat) : Rat :=
  bezugCent ausgangCent (buergermeisterProzentBgo einwohner) * (vorstandProzent : Rat) / 10000

/-- Beispiel: Vizebürgermeister (erster) einer Gemeinde mit 500 Einwohnern, Ausgangsbetrag 100 000 Cent:
Bürgermeister 27 760 Cent, erster Vizebürgermeister 40 % davon, 11 104 Cent; zweiter 5 552 Cent. -/
example : vizeBezugCent 100000 500 .erster = 11104 ∧ vizeBezugCent 100000 500 .zweiter = 5552 := by decide +kernel

/-- Unterschied der Lesarten zur Bezugsgrundlage: Rechnete man vom Bürgermeister-Bezug mit dem Zuschlag von 25 % (§ 25b), bekäme
der erste Vizebürgermeister im Beispiel 13 880 statt 11 104 Cent. -/
example : bezugCent 100000 (buergermeisterProzentBgo 500) * 5 / 4 * (vizeProzent .erster : Rat) / 10000 = 13880 ∧
    vizeBezugCent 100000 500 .erster ≠ 13880 := by decide +kernel

/-- § 10: Ortsvorsteherinnen und Ortsvorsteher nach der Einwohnerzahl des Ortsverwaltungsteils, in Hundertstelprozent.
@key 10000510/p10 -/
def ortsvorsteherProzent (einwohner : Nat) : Nat :=
  if einwohner ≤ 350 then 357
  else if einwohner ≤ 700 then 459
  else if einwohner ≤ 1000 then 612
  else 765

/-- Grenzfall § 10: 350 Einwohner 3,57 %, 351 Einwohner 4,59 %. -/
example : ortsvorsteherProzent 350 = 357 ∧ ortsvorsteherProzent 351 = 459 := by decide

/-- Die übrigen Stufengrenzen des § 10. -/
example : ortsvorsteherProzent 700 = 459 ∧ ortsvorsteherProzent 701 = 612 ∧
    ortsvorsteherProzent 1000 = 612 ∧ ortsvorsteherProzent 1001 = 765 := by decide

/-! ## Sitzungsgeld, Sonderzahlung -/

/-- § 22: Sitzungsgeld für Mitglieder des Gemeinderats und der Gemeinderatsausschüsse, die **keinen** Bezug nach §§ 6 bis 21
erhalten: 1 % des Ausgangsbetrags je Sitzung.
@key 10000510/p22 -/
def sitzungsgeldCent (ausgangCent : Nat) : Rat :=
  (ausgangCent : Rat) * 100 / 10000

/-- § 22: Anspruch auf Sitzungsgeld, wenn das Organ Mitglied des Gemeinderats oder eines Ausschusses ist, an der Sitzung
teilgenommen hat und kein Bezug nach §§ 6 bis 21 besteht. Die drei Tatsachen sind Eingaben. -/
def sitzungsgeldAnspruch (mitglied teilgenommen erhaeltBezug : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und mitglied (Wertung.Wertung.und teilgenommen (Wertung.Wertung.nicht erhaeltBezug))

/-- Beispiel: Ausgangsbetrag 100 000 Cent, eine Sitzung: 1 000 Cent. Ein Mitglied ohne Bezug bekommt es (`ja`), ein
Mitglied mit Bezug nicht (`nein`), ein Nichtmitglied nicht (`nein`). -/
example : sitzungsgeldCent 100000 = 1000 ∧
    sitzungsgeldAnspruch .ja .ja .nein = .ja ∧ sitzungsgeldAnspruch .ja .ja .ja = .nein ∧
    sitzungsgeldAnspruch .nein .ja .nein = .nein := by decide +kernel

/-- § 4: Sonderzahlung für jedes Kalendervierteljahr: ein Sechstel der Summe der Bezüge dieses Quartals.
@key 10000510/p4 -/
def sonderzahlungCent (quartalSummeCent : Rat) : Rat :=
  quartalSummeCent / 6

/-- Beispiel: Bezüge von 60 000 Cent im Quartal, Sonderzahlung 10 000 Cent. -/
example : sonderzahlungCent 60000 = 10000 := by decide +kernel

end AustrianLawLean.BgldGBezG
