import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Bestattungsgesetz 2007: Totenbeschau-Frist, Bestattungsfrist und Aufschub

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007 (LGBl. 9480-0), Gesetzesnummer 20000968, Fassung vom 14. Dezember 2026
(Abruf der Gesamtfassung und der Paragraphenseiten am 14. Dezember 2026), CC BY 4.0. Dokumentnummern der geltenden
Fassungen: § 6 Abs 1 `LNO40014719` (gültig ab 7. Juli 2015), § 11 Abs 1 und 2 `LNO40014724` (gültig ab 7. Juli 2015).
Keine Bestimmung ist künftig geändert oder außer Kraft gesetzt (Stand 14. Dezember 2026).

**§ 6 Abs 1 NÖ BestG 2007:** „Der Totenbeschauer oder die Totenbeschauerin hat die Totenbeschau unverzüglich,
spätestens aber binnen 24 Stunden nach Erhalt der Todesfallanzeige durchzuführen.“

**§ 11 Abs 1 NÖ BestG 2007:** „Jede Leiche ist vor Ablauf von vier Tagen nach Ausstellen der Todesbescheinigung zu
bestatten. Sind geeignete Kühl- oder Konservierungsmöglichkeiten vorhanden, ist die Leiche vor Ablauf von zehn Tagen
nach Ausstellung der Todesbescheinigung zu bestatten.“

**§ 11 Abs 2 NÖ BestG 2007:** „Ein Aufschub der Bestattung über zehn Tage ist zulässig, wenn durch geeignete Maßnahmen
eine ausreichende Verzögerung der Verwesung der Leiche gewährleistet ist. Dieser Aufschub ist vom Bestattungsunternehmen
der Gemeinde des Aufbahrungs- oder Aufbewahrungsortes unverzüglich, spätestens jedoch am zehnten Tag nach Ausstellung
der Todesbescheinigung anzuzeigen.“

## Lesarten

* **Tage ab der Todesbescheinigung (Lesart):** § 11 Abs 1 zählt ab dem Ausstellen der Todesbescheinigung, nicht ab dem
  Tod. Das Modell zählt ganze Tage `n` nach der Ausstellung; der Ausstellungstag zählt nicht mit (wie im
  Fristenmodell des Hauses, `Grundlagen.Datum`).
* **„Vor Ablauf von vier Tagen“ (Lesart):** Die Bestattung am vierten Tag ist noch rechtzeitig, am fünften nicht mehr.
  Das ist dieselbe Lesart wie bei den übrigen Landesbestattungsgesetzen im Repository (`StmkLBG.Fristen`).
* **„Binnen 24 Stunden“ (Lesart):** Die Totenbeschau am 24. Stunde nach Erhalt der Anzeige ist rechtzeitig, am 25. nicht mehr.
* **Aufschub (Wertung):** Ob „geeignete Maßnahmen“ eine ausreichende Verzögerung gewährleisten, ist eine Wertung und
  kommt als Parameter `aufschubGeeignet` hinein. Ohne Entscheidung bleibt das Ergebnis `offen`.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 (Lvwg, Vwgh und Justiz, Suchworte „Bestattungsgesetz“ und „Bestattung“). Keine
Entscheidung legt die Fristen des § 6 Abs 1 oder des § 11 Abs 1 und 2 aus. Das Lvwg NÖ (etwa LVwG-AV-819/001-2018,
Naturbestattungsanlage) und der VwGH Ro 2023/11/0017 (23. September 2026, Anlagenbegriff, §§ 20 und 21) betreffen
andere Bestimmungen. Die Fristen sind deshalb im Modell nach dem Wortlaut gelesen, nicht nach einer Auslegung.

## Befunde

* **Vier Tage ohne, zehn Tage mit Kühlung (`kuehlung_verlaengert`):** Was ohne geeignete Kühlung rechtzeitig ist, ist
  mit Kühlung erst recht rechtzeitig; die Frist wird also durch die Kühlung verlängert, nicht verkürzt.
* **Die Grenze liegt beidseitig fest (`bestattungRechtzeitig` am vierten und fünften Tag, am zehnten und elften Tag mit
  Kühlung).**
* **Zwischen fünftem und zehntem Tag ohne Kühlung ist das Ergebnis `nein`, für jede Wertung (`nein_zwischen_fuenf_und_zehn`):**
  Der Aufschub nach § 11 Abs 2 gilt erst „über zehn Tage“.
* **Die Lage ist nicht monoton in den Tagen:** Ohne Kühlung ist der zehnte Tag `nein`, der elfte kann `ja` sein, wenn
  geeignete Maßnahmen vorliegen (`ab_elftem_tag_wertung`). Das folgt aus der Struktur des § 11: Der Aufschub ist ein
  eigener Tatbestand ab dem elften Tag. Ein bloßes Zuwarten vom zehnten auf den elften Tag ist daher nicht „zulässig“;
  die Wertung verlangt die Maßnahmen.
* **Eine Wertung bleibt offen, wo sie offen ist (`offen_nur_nach_zehn`):** Bis zum zehnten Tag entscheidet das Gesetz
  selbst; ab dem elften Tag ist das Ergebnis genau die Wertung des Aufschubs.

## Nicht modelliert

* Die Anzeige des Aufschubs an die Gemeinde (§ 11 Abs 2 letzter Satz) und deren Frist: Das Modell hält nur die
  Wertung zum Aufschub fest, nicht die Pflicht zur Anzeige.
* Der Zeitpunkt des Todes und der „unverzügliche“ Beginn der Totenbeschau (§ 6 Abs 1 erster Halbsatz).
* Obduktion, Todesbescheinigung als Gegenstand (§§ 7 ff), Bestattungsart und Bestimmungsberechtigte (§ 12 ff),
  Gebühren (§ 33 ff).
-/

namespace AustrianLawLean.NOeBestG.Fristen

open AustrianLawLean.Grundlagen.Wertung

/-- § 6 Abs 1 NÖ BestG 2007: Die Totenbeschau ist spätestens 24 Stunden nach Erhalt der Todesfallanzeige durchzuführen. -/
def totenbeschauFristStunden : Nat := 24

/-- § 6 Abs 1 (Lesart: „binnen 24 Stunden“ heißt bis zur 24. Stunde): Die Totenbeschau ist rechtzeitig, wenn sie
`stunden` Stunden nach Erhalt der Todesfallanzeige stattfindet. -/
def totenbeschauRechtzeitig (stunden : Nat) : Bool :=
  decide (stunden ≤ totenbeschauFristStunden)

/-- § 11 Abs 1 NÖ BestG 2007: vier Tage nach Ausstellung der Todesbescheinigung; mit geeigneter Kühl- oder
Konservierungsmöglichkeit zehn Tage. `kuehl` ist die Tatsache „geeignete Kühl- oder Konservierungsmöglichkeiten
vorhanden“. -/
def bestattungsfristTage (kuehl : Bool) : Nat :=
  if kuehl then 10 else 4

/-- § 11 Abs 1 (Lesart, Tage ab der Ausstellung der Todesbescheinigung): Die Bestattung am `n`-ten Tag ist
rechtzeitig, wenn `n` die Frist des § 11 Abs 1 nicht überschreitet. -/
def bestattungRechtzeitig (kuehl : Bool) (n : Nat) : Bool :=
  decide (n ≤ bestattungsfristTage kuehl)

/-- § 11 Abs 1 und 2 NÖ BestG 2007 als Ergebnis. Bis zum zehnten Tag entscheidet § 11 Abs 1 selbst (`ja` innerhalb
der Frist, sonst `nein`, weil der Aufschub erst „über zehn Tage“ gilt). Ab dem elften Tag entscheidet die Wertung
`aufschubGeeignet` (§ 11 Abs 2 „durch geeignete Maßnahmen“). Die Anzeige nach § 11 Abs 2 letzter Satz ist nicht
modelliert. -/
def bestattungsfristW (kuehl : Bool) (n : Nat) (aufschubGeeignet : Wertung) : Wertung :=
  if n ≤ bestattungsfristTage kuehl then .ja
  else if n ≤ 10 then .nein
  else aufschubGeeignet

/-- Eine Kühlung verlängert die Frist: Was ohne Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig. -/
theorem kuehlung_verlaengert (n : Nat) (h : bestattungRechtzeitig false n = true) :
    bestattungRechtzeitig true n = true := by
  simp [bestattungRechtzeitig, bestattungsfristTage] at h ⊢
  omega

/-- Die Grenzen der Totenbeschau-Frist: 24 Stunden noch rechtzeitig, 25 nicht mehr. -/
theorem totenbeschau_grenze :
    totenbeschauRechtzeitig 24 = true ∧ totenbeschauRechtzeitig 25 = false := by
  decide

/-- Die Grenzen der Bestattungsfrist ohne Kühlung: vierter Tag rechtzeitig, fünfter nicht mehr. -/
theorem bestattung_grenze_ohne_kuehlung :
    bestattungRechtzeitig false 4 = true ∧ bestattungRechtzeitig false 5 = false := by
  decide

/-- Die Grenzen der Bestattungsfrist mit Kühlung: zehnter Tag rechtzeitig, elfter nicht mehr. -/
theorem bestattung_grenze_mit_kuehlung :
    bestattungRechtzeitig true 10 = true ∧ bestattungRechtzeitig true 11 = false := by
  decide

/-- Zwischen dem fünften und dem zehnten Tag ohne Kühlung ist das Ergebnis `nein`, für jede Wertung des Aufschubs:
der Aufschub gilt erst über zehn Tage. -/
theorem nein_zwischen_fuenf_und_zehn (w : Wertung) (n : Nat) (h5 : 5 ≤ n) (h10 : n ≤ 10) :
    bestattungsfristW false n w = .nein := by
  unfold bestattungsfristW bestattungsfristTage
  have h1 : ¬ n ≤ 4 := by omega
  simp [h1, h10]

/-- Ab dem elften Tag entscheidet allein die Wertung des Aufschubs, unabhängig von der Kühlung. -/
theorem ab_elftem_tag_wertung (kuehl : Bool) (n : Nat) (w : Wertung) (h : 11 ≤ n) :
    bestattungsfristW kuehl n w = w := by
  have hf : bestattungsfristTage kuehl ≤ 10 := by
    cases kuehl <;> simp [bestattungsfristTage]
  have h1 : ¬ n ≤ bestattungsfristTage kuehl := by omega
  have h2 : ¬ n ≤ 10 := by omega
  unfold bestattungsfristW
  simp [h1, h2]

/-- Bis zum zehnten Tag ist das Ergebnis nie offen: § 11 Abs 1 entscheidet dort selbst. -/
theorem offen_nur_nach_zehn :
    ∀ kuehl : Bool, ∀ n : Nat, n < 11 → bestattungsfristW kuehl n .offen ≠ .offen := by
  decide

/-- Beispiele, die jedes Ergebnis erreichen: `ja` innerhalb der Frist, `nein` zwischen fünftem und zehntem Tag ohne
Kühlung, `ja` über zehn Tage mit geeignetem Aufschub, `offen` über zehn Tage ohne Entscheidung. -/
example : bestattungsfristW false 4 .offen = .ja := by decide
example : bestattungsfristW false 5 .offen = .nein := by decide
example : bestattungsfristW false 12 .ja = .ja := by decide
example : bestattungsfristW true 11 .offen = .offen := by decide

end AustrianLawLean.NOeBestG.Fristen
