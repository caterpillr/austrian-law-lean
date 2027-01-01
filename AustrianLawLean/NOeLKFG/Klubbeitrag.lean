import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landtagsklubs.Bausteine

/-!
# NÖ Gesetz über die Förderung der Tätigkeit der Landtagsklubs (NÖ LKFG): Klubbildung, Beitrag, Beginn, Raten

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LNO40000112`), § 2 (`LNO40000113`), § 3 (`LNO40000114`), § 4 (`LNO40000115`), § 5 (`LNO40000116`);
Gesetzesnummer `20000017`; geltende Fassung am 1. Jänner 2027 (RIS-Abruf 31. Dezember 2026). Das Gesetz gilt seit
1. Jänner 2015 in dieser Fassung; § 5 Satz 2 hebt das Gesetz vom 18. Juli 1972 auf.

## Geltungsbeginn

Das Gesetz gilt in der Fassung seit 1. Jänner 2015 (RIS). Sein § 5 Satz 1 setzt den Beginn auf den 1. Jänner 1975,
das ist der Zeitpunkt des Inkrafttretens der ersten Fassung; `klubBildetAm` gibt vor 2015 `none`; die übrigen Funktionen prüfen keinen Stichtag.

## Beitrag und Erhöhung

Der Beitrag beträgt in § 2 Abs 2 „€ 2,82 zum 1. Juli 2003 je Wahlberechtigten“. § 4 sagt, dass sich die Förderungen
„im gleichen Verhältnis und für den gleichen Zeitraum wie der Gehalt eines Beamten des Landes Niederösterreich der
Dienstklasse VII Gehaltsstufe 1“ erhöhen. Diese Erhöhung ist im Modell **nicht** gerechnet: Die Gehaltsentwicklung
steht nicht im Gesetz. `grundbetragCent` ist deshalb der Betrag ohne die Erhöhung nach § 4, und der geltende Betrag
ist `offen`.

## Rechtsprechung

Suche nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh): keine Entscheidung. Nach einzelnen Paragraphen ist nicht gesucht.
Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Ein Landtagsklub entsteht, wenn mehr als drei Abgeordnete derselben Partei angehören (§ 1 Abs 1): drei genügen nicht,
  vier tun es (`klubBildet`).
* Der Klubanteil am Beitrag ist der Beitrag mal gültige Stimmen des Klubs, geteilt durch alle gültigen Stimmen
  (§ 2 Abs 2 Satz 2). Geht der Bruch nicht in Cent auf, regelt das Gesetz die Rundung nicht: das Modell gibt dann
  `none` aus.
* Die Förderung beginnt erst mit dem Quartal nach der ersten Sitzung des neugewählten Landtages (§ 2 Abs 3). Eine
  Änderung der Bemessungsgrundlage gilt dagegen schon vom Beginn des laufenden Quartals an, wenn sie an dessen
  Anfang fällt (§ 2 Abs 4). Das sind zwei verschiedene Regeln und sind als zwei Funktionen geführt.
* Die Raten nach § 3 Abs 2: die erste Zahlung gleicht den Rest aus, die übrigen drei sind gleich.

## Annahmen

* Alle Beträge in Cent (`Nat`); Gesamtbeitrag = 282 Cent je Wahlberechtigtem bei der letzten Landtagswahl.
* Die Stimmen und Wahlberechtigten sind Eingaben (Ergebnis der letzten Landtagswahl).
* Ob Regierungsmitglieder bei „mehr als drei Abgeordnete“ (§ 1 Abs 1) mitzählen, ist offen (`klubBildetMitRegierung`).
* § 2 Abs 3 letzter Satz („mit Ablauf jenes Quartals nicht mehr zu gewähren“): nach dem Wortlaut ist das Quartal, in
  dem die Voraussetzung des § 1 wegfällt, noch voll gefördert (`letzterFoerdertag`). Eine andere Lesart sehen wir nicht.

## Nicht modelliert

* **§ 1 Abs 2** (Regierungsmitglieder gehören dem Klub an): für die Klubbildung in `klubBildetMitRegierung` (offen), sonst als Eingabe der Klubstärke.
* **§ 2 Abs 1 Satz 1 und Abs 3** (Anspruch und Fortbestand der Voraussetzung des § 1): Der Anspruch selbst wird nicht geprüft.
* **§ 3 Abs 3** (Neuberechnung der Teilbeträge bei geänderter Bemessungsgrundlage): Die Teilbeträge werden hier nur für
  einen Jahresbetrag gerechnet, eine Neuberechnung ist nicht geführt.
* **§ 2 Abs 1 Satz 2** (Klubs dürfen Parteien heranziehen): kein Tatbestand mit Rechtsfolge.
* **§ 4** (Erhöhung nach Gehalt der Dienstklasse VII): siehe oben; Gehaltsdaten stehen nicht im Gesetz. Der Klubanteil
  `klubAnteilCent?` ist deshalb nur eine Untergrenze.
* **§ 5 Satz 2** (Außerkrafttreten des Gesetzes von 1972): Übergangsrecht für vor 1975.

## Stellen

@key 20000017/p1/abs1
@key 20000017/p1/abs2
@nicht-modelliert 20000017/p2/abs1/satz1: Anspruch auf den Beitrag zur Erfüllung der Aufgaben: wird nicht geprüft.
@nicht-modelliert 20000017/p2/abs1/satz2: Befugnis, Parteien heranzuziehen: keine Rechtsfolge in der Berechnung.
@key 20000017/p2/abs2/satz1-2
@key 20000017/p2/abs3
@key 20000017/p2/abs4/satz1-2
@key 20000017/p3/abs1-2
@nicht-modelliert 20000017/p3/abs3: Neuberechnung der Teilbeträge: keine Funktion rechnet sie.
@nicht-modelliert 20000017/p4: Erhöhung nach dem Gehalt der Dienstklasse VII: die Gehälter stehen nicht im Gesetz; die Beträge sind nur Untergrenzen.
@nicht-modelliert 20000017/p5: Inkrafttreten 1975 und Außerkrafttreten von 1972: `klubBildetAm` rechnet erst ab der Fassung 2015.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 3, 4 NÖ LKFG | `klubBildet`, `klubBildetAm`, `klubAnteilCent?`, `foerderBeginn`, `letzterFoerdertag`, `klubraten_summe`

namespace AustrianLawLean.NOeLKFG

open AustrianLawLean.Grundlagen AustrianLawLean.Landtagsklubs

/-- Der Landtagsklub: mehr als drei Abgeordnete derselben wahlwerbenden Partei (§ 1 Abs 1). Ob die Regierungsmitglieder
mitzählen (§ 1 Abs 2), ist offen: `klubBildet` rechnet nur die übergebene Zahl, `klubBildetMitRegierung` unterscheidet beide. -/
def klubBildet (abgeordnete : Nat) : Bool := 3 < abgeordnete

/-- § 1 Abs 1 und 2: mit Abgeordneten und Regierungsmitgliedern derselben Partei. Reichen die Abgeordneten allein, ist die
Antwort `ja`; reichen sie auch mit den Regierungsmitgliedern nicht, `nein`; dazwischen `offen` (der Text sagt nur, welchem Klub
die Regierungsmitglieder angehören). -/
def klubBildetMitRegierung (abgeordnete regierung : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if klubBildet abgeordnete then .ja else if klubBildet (abgeordnete + regierung) then .offen else .nein

/-- Beispiel: Drei Abgeordnete und ein Regierungsmitglied sind die offene Lage. -/
example : klubBildetMitRegierung 3 1 = .offen ∧ klubBildetMitRegierung 4 0 = .ja ∧ klubBildetMitRegierung 2 1 = .nein := by
  decide

/-- Beispiel: Bei drei Abgeordneten entsteht kein Klub, bei vier schon. -/
example : klubBildet 3 = false ∧ klubBildet 4 = true := by decide

/-- Der Beitrag je Wahlberechtigtem in Cent, Stand 1. Juli 2003 (§ 2 Abs 2 Satz 1), ohne die Erhöhung nach § 4. -/
def grundbetragCent : Nat := 282

/-- Der Gesamtbeitrag in Cent: Grundbetrag mal Wahlberechtigte bei der letzten Landtagswahl (§ 2 Abs 2 Satz 1). -/
def gesamtbeitragCent (wahlberechtigte : Nat) : Nat := grundbetragCent * wahlberechtigte

/-- Der Klubanteil in Cent (§ 2 Abs 2 Satz 2) mit dem Grundbetrag von 2003: Gesamtbeitrag mal gültige Stimmen des Klubs,
geteilt durch alle gültigen Stimmen. `none`, wenn der Bruch nicht aufgeht (Rundung nicht geregelt) oder die Klubstimmen
mehr sind als alle gültigen Stimmen. Weil § 4 den Betrag nur erhöht, ist das Ergebnis eine **Untergrenze** des geltenden
Anteils, nicht der geltende Anteil selbst. -/
def klubAnteilCent? (wahlberechtigte gueltigeGesamt gueltigeKlub : Nat) : Option Nat :=
  anteilCent? (gesamtbeitragCent wahlberechtigte) gueltigeKlub gueltigeGesamt

/-- Beispiel: 1.000.000 Wahlberechtigte, 700.000 gültige Stimmen insgesamt, 70.000 für den Klub: der Anteil mit dem
Grundbetrag von 2003 ist 28.200.000 Cent, also 282.000 Euro (Gesamtbeitrag 2.820.000 Euro). -/
example : klubAnteilCent? 1000000 700000 70000 = some 28200000 := by decide

/-- Beispiel: Dieselbe Rechnung, aber 70.001 Stimmen: der Bruch geht nicht auf, die Rundung ist nicht geregelt. -/
example : klubAnteilCent? 1000000 700000 70001 = none := by decide

/-- Beispiel: Mehr Klubstimmen als gültige Stimmen insgesamt ist unmöglich: `none`. -/
example : klubAnteilCent? 1000000 700000 700001 = none := by decide

/-- Die Klubbildung am Stichtag: die Fassung gilt seit 1. Jänner 2015 (RIS); vor dem Stichtag `none`. -/
def klubBildetAm (stichtag : Datum) (abgeordnete : Nat) : Option Bool :=
  if stichtag.jahr < 2015 then none else some (klubBildet abgeordnete)

/-- Beispiel: Am 31. Dezember 2014 gilt die Fassung noch nicht. -/
example : klubBildetAm ⟨2014, 12, 31⟩ 4 = none := by decide

/-- Beispiel: Am 1. Jänner 2015 gilt sie: vier Abgeordnete bilden einen Klub. -/
example : klubBildetAm ⟨2015, 1, 1⟩ 4 = some true := by decide

/-- Der nächste Quartalsbeginn nach dem Tag `d`: der erste Tag des Quartals, das auf das Quartal von `d` folgt. -/
def naechsterQuartalsbeginn (d : Datum) : Datum :=
  if (d.monat - 1) / 3 = 3 then ⟨d.jahr + 1, 1, 1⟩
  else ⟨d.jahr, 3 * ((d.monat - 1) / 3 + 1) + 1, 1⟩

/-- Beispiel: Ein Tag im Oktober liegt im letzten Quartal: der nächste Quartalsbeginn ist der 1. Jänner des Folgejahres. -/
example : naechsterQuartalsbeginn ⟨2027, 10, 5⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Der Beginn der Förderung (§ 2 Abs 3 Satz 1): das Quartal, das auf die erste Sitzung des neugewählten Landtages
folgt, also sein nächster Quartalsbeginn. -/
def foerderBeginn (ersteSitzung : Datum) : Datum := naechsterQuartalsbeginn ersteSitzung

/-- Beispiel: Erste Sitzung am 15. Jänner 2027: die Förderung beginnt am 1. April 2027. -/
example : foerderBeginn ⟨2027, 1, 15⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Beispiel: Erste Sitzung am 31. März 2027: das Quartal ist noch das erste, die Förderung beginnt am 1. April. -/
example : foerderBeginn ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Beispiel: Erste Sitzung am 31. Dezember 2027: die Förderung beginnt am 1. Jänner 2028. -/
example : foerderBeginn ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Eine Änderung der Bemessungsgrundlage (§ 2 Abs 4): mit dem nächsten Quartalsbeginn, fällt sie aber auf den
ersten Tag eines Quartals, gilt dieser Tag. -/
def aenderungWirksamAb (d : Datum) : Datum :=
  if d.tag = 1 ∧ (d.monat - 1) % 3 = 0 then d else naechsterQuartalsbeginn d

/-- Beispiel: Eine Änderung am 1. April 2027 gilt schon am 1. April (§ 2 Abs 4 Satz 2). -/
example : aenderungWirksamAb ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Beispiel: Eine Änderung am 1. Oktober 2027 gilt schon am 1. Oktober, nicht erst am 1. Jänner 2028. -/
example : aenderungWirksamAb ⟨2027, 10, 1⟩ = ⟨2027, 10, 1⟩ := by decide

/-- Beispiel: Eine Änderung am 2. April 2027 gilt erst ab dem 1. Juli 2027 (§ 2 Abs 4 Satz 1). -/
example : aenderungWirksamAb ⟨2027, 4, 2⟩ = ⟨2027, 7, 1⟩ := by decide

/-- Der letzte Tag, für den die Förderung gebührt (§ 2 Abs 3 letzter Satz): das Ende des Quartals, in dem die
Voraussetzung des § 1 wegfällt, also der Tag vor dem nächsten Quartalsbeginn. Nach dem Wortlaut („mit Ablauf jenes
Quartals nicht mehr zu gewähren“) ist dieses Quartal noch voll gefördert. -/
def letzterFoerdertag (wegfall : Datum) : Datum :=
  Datum.vortag (naechsterQuartalsbeginn wegfall)

/-- Beispiel: Fällt die Voraussetzung am 15. Mai 2027 weg, gebührt die Förderung noch bis zum 30. Juni 2027. -/
example : letzterFoerdertag ⟨2027, 5, 15⟩ = ⟨2027, 6, 30⟩ := by decide

/-- Beispiel: Fällt die Voraussetzung am 31. Dezember 2027 weg, gebührt die Förderung noch bis zum 31. Dezember 2027. -/
example : letzterFoerdertag ⟨2027, 12, 31⟩ = ⟨2027, 12, 31⟩ := by decide

/-- Die erste Rate nach § 3 Abs 2: der Jahresbetrag ohne die drei gleichen Raten; sie gleicht den Rest aus. -/
def ersteRate (jahresbetragCent : Nat) : Nat := jahresbetragCent - 3 * (jahresbetragCent / 4)

/-- Jede weitere Rate (§ 3 Abs 1): ein Viertel des Jahresbetrags, in ganzen Cent abgerundet (Lesart). -/
def weitereRate (jahresbetragCent : Nat) : Nat := jahresbetragCent / 4

/-- Die vier Raten ergeben zusammen genau den Jahresbetrag. -/
theorem klubraten_summe (b : Nat) : ersteRate b + 3 * weitereRate b = b := by
  unfold ersteRate weitereRate
  omega

/-- Geht der Jahresbetrag durch vier, sind alle vier Raten gleich (kein Ausgleich nötig). -/
theorem raten_gleich_bei_teilbarkeit (b : Nat) (h : b % 4 = 0) : ersteRate b = weitereRate b := by
  unfold ersteRate weitereRate
  omega

/-- Beispiel: Bei 10 Cent sind die weiteren Raten je 2 Cent, die erste 4 Cent (§ 3 Abs 2 Satz 1). -/
example : ersteRate 10 = 4 ∧ weitereRate 10 = 2 := by decide

end AustrianLawLean.NOeLKFG
