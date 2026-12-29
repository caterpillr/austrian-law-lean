import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländische Gesundheits-, Patientinnen-, Patienten- und Behindertenanwaltschaft: Patientenentschädigung (§§ 6g bis 6i, 10 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung (§ 10 hat zwei Absätze 3; gemeint ist der mit LGBl. Nr. 61/2025 angefügte): RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000054`, LGBl. Nr. 51/2000, zuletzt geändert durch LGBl. Nr. 61/2025):
§§ 6g bis 6i (`LBG40028445` bis `LBG40028447`, Inkrafttreten nach § 10 Abs 3 am 1. Jänner 2024), § 10 (`LBG40028501`, Fassung vom 1. September 2025).

**Kundmachung.** Nach § 10 Abs 3 gelten §§ 6g bis 6i vom 1. Jänner 2024 an. Die Novelle LGBl. Nr. 61/2025 ist am 30. Juli 2025 kundgemacht
(Landesgesetzblatt, RIS-Abruf vom 29. Dezember 2026, Titel Landesgesetz vom 26. Juni 2025). Die Funktionen nehmen das Datum als Eingabe
(`kundgemacht`, `none` = nicht gelesen): Vor ihm ist eine Entscheidung, bei der die alte und die neue Fassung verschieden antworten könnten,
`offen`. Der Wert 30. Juli 2025 ist der gelesene Stand, nicht eine Annahme.

**Was nicht modelliert ist.** Die Höhe „unter Berücksichtigung schadenersatzrechtlicher Grundsätze“ (§ 6g Abs 2 Satz 2) und die Frage eines
Härtefalls (Satz 3) sind Wertungen, die von außen kommen. Der Verzicht auf die Rückzahlung nach § 6i Abs 2 ist eine Befugnis nach Empfehlung
des Beirats. Ein Rechtsanspruch besteht nicht (§ 6g Abs 3). Die Organe (Beirat, § 6h) und die Mitwirkungspflichten (§ 6j) sind Organisation.
Entscheidungen nach § 22 Bgld. GwG 2017, die vor dem 1. Jänner 2024 erledigt wurden, bleiben wirksam (§ 10 Abs 3 Satz 2); das Modell
antwortet für sie `offen`.

**Zählweise.** Das Gesetz setzt in den §§ 6g bis 6j keine Frist für das Begehren. Schweigen ist deshalb kein `nein`; es wird keine Frist
gerechnet.

## Rechtsprechung

Suche nach dem Titel ‚Burgenländische Gesundheits-, Patientinnen-, Patienten- und Behindertenanwaltschaft‘ im RIS (Vwgh, Lvwg, Vfgh) ergab
keinen Rechtssatz (Stand 29. Dezember 2026).

## Geltungsbeginn

Die §§ 6g bis 6i gelten nach § 10 Abs 3 ab dem 1. Jänner 2024 (`fassungStichtag`). Die Funktionen mit Stichtag antworten davor `offen`.
Ist die Kundmachung nicht gelesen (`kundgemacht = none`), ist die Antwort ebenfalls `offen`. Die Kundmachung ist am 30. Juli 2025 erfolgt.

## Befunde

* **Die Obergrenze von 25 000 Euro ist eine Grenze, kein fester Betrag** (`hoechstbetragSteht`): `ja` heißt nur, dass die Grenze der
  Zuerkennung nicht entgegensteht; darüber nur im Härtefall.
* **Rückzahlung nur in der Höhe des Schadenersatzes** (`rueckzahlungCent`): das Minimum aus Entschädigung und Drittleistung, in Cent.
* **Die Voraussetzungen des § 6g Abs 1 sind Befugnisse** („kann … gewährt werden“): `ja` heißt, dass die Voraussetzungen erfüllt sind,
  nicht dass gezahlt wird.

## Nicht modelliert

* § 1 bis § 6, § 8: Aufgaben und Organisation der Anwaltschaft, Berichte.
* § 2 Abs 1 Z 9: Pauschalentschädigungen für erlittene Gewalt (eigene Entschädigung, nicht Gegenstand).
* § 6a bis § 6f: Anwaltschaft, Monitoringausschuss und Behindertenanwaltschaft (Organisation).
* § 6g Abs 2 Satz 2 und 3: Höhe nach schadenersatzrechtlichen Grundsätze und Härtefall (Wertung).
* § 6g Abs 3: kein Rechtsanspruch (Aussage ohne Tatbestand).
* § 6h: Beirat, Zusammensetzung, Beschlüsse, Geschäftsordnung durch Verordnung (Organisation).
* § 6i Abs 2: Verzicht auf die Rückzahlung nach Empfehlung (Befugnis, Wertung).
* § 6j: Mitwirkungspflichten der Fondskrankenanstalten (Organisation).
* § 7: keine Landesverwaltungsabgaben (ohne Rechenregel); § 9: Umsetzung der Richtlinie 2011/24/EU.
* § 10 Abs 1 und 2: Inkrafttreten älterer Fassungen (nicht Gegenstand).

-/

-- Modultabelle: §§ 6g bis 6i und 10 Abs 3 Burgenländische Gesundheits-, Patientinnen-, Patienten- und Behindertenanwaltschaft (Entschädigung, Grenze 25 000 Euro, Rückzahlung, Inkrafttreten 2024) | `beispiel_bgld_hoechstbetrag`, `beispiel_bgld_kundmachung_offen`

namespace AustrianLawLean.BgldPatAnwG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die §§ 6g bis 6i gelten ab dem 1. Jänner 2024 (§ 10 Abs 3 Satz 1). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2024, 1, 1⟩

/-- Gilt die Fassung LGBl. Nr. 61/2025 am Stichtag? Sie gilt ab dem 1. Jänner 2024, aber erst nach ihrer Kundmachung hält das
Modell die alte und die neue Antwort auseinander: Vor dem Stichtag oder ohne bekanntes Kundmachungsdatum (`kundgemacht = none`)
ist `offen`; danach `ja`. Stelle: § 10 Abs 3.
-/
def fassungGilt (stichtag : Datum) (kundgemacht : Option Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else match kundgemacht with
    | none => .offen
    | some k => if Datum.lt stichtag k then .offen else .ja

/-- § 6g Abs 1: Eine Patientenentschädigung „kann“ nach Schäden gewährt werden, die in einer gemeinnützig geführten Krankenanstalt
entstanden sind (`gemeinnuetzig`, Tatsache), und zwar (1) bei unklarer Haftung des Rechtsträgers oder (2) bei fehlender Haftung, wenn es
sich um eine seltene, schwerwiegende Komplikation mit erheblicher Schädigung handelt. `ja` heißt: die Voraussetzungen sind erfüllt,
nicht dass gezahlt wird (Befugnis).
Stelle: § 6g Abs 1.
-/
def voraussetzung (stichtag : Datum) (kundgemacht : Option Datum) (gemeinnuetzig : Bool)
    (haftungUnklar haftungNichtGegeben seltenSchwer : Wertung) : Wertung :=
  match fassungGilt stichtag kundgemacht with
  | .ja => Wertung.und (Wertung.ofBool gemeinnuetzig)
      (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwer))
  | _ => .offen

/-- § 6g Abs 2 Satz 1: „einmaligen Zuwendung eines Geldbetrages bis zu 25 000 Euro“, in Cent 2 500 000. -/
def hoechstbetragCent : Nat := 2500000

/-- § 6g Abs 2 Satz 1 und 3: Der Betrag bleibt bis zur Höchstgrenze; darüber nur „in besonders gelagerten Härtefällen“ (`haerte`).
`ja` heißt: die Grenze steht der Zuerkennung nicht entgegen. Stelle: § 6g Abs 2.
-/
def hoechstbetragSteht (stichtag : Datum) (kundgemacht : Option Datum) (betragCent : Nat) (haerte : Wertung) : Wertung :=
  match fassungGilt stichtag kundgemacht with
  | .ja => if betragCent ≤ hoechstbetragCent then .ja else haerte
  | _ => .offen

/-- § 6i Abs 1: Der Geldbetrag ist „nur in jener Höhe zurückzuzahlen, in der er vom Gericht zuerkannt oder von der Haftpflichtversicherung
oder vom Rechtsträger geleistet wurde“. Die Rückzahlung ist das Minimum aus Entschädigung und Drittleistung (in Cent).
**Annahmen des Aufrufs:** Die Entschädigung ist ausbezahlt, und der Schadenersatz betrifft denselben Schadensfall. Ein
Verzicht nach § 6i Abs 2 ist nicht gerechnet.
Stelle: § 6i Abs 1.
-/
def rueckzahlungCent (entschaedigungCent drittleistungCent : Nat) : Nat := min entschaedigungCent drittleistungCent

/-- **Beispiel:** Die Kundmachung am 30. Juli 2025 ist vor dem Stichtag. Ein Schaden in einer gemeinnützigen Anstalt mit unklarer
Haftung erfüllt § 6g Abs 1 (`ja`). -/
theorem beispiel_bgld_voraussetzung :
    voraussetzung ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) true .ja .nein .nein = .ja := by
  decide +kernel

/-- **Beispiel (Grenze):** 25 000 Euro ist in der Grenze; 25 000,01 Euro nur mit einem Härtefall (Kundmachung 30. Juli 2025). -/
theorem beispiel_bgld_hoechstbetrag :
    hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 2500000 .nein = .ja ∧
      hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 2500001 .nein = .nein ∧
      hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 2500001 .ja = .ja := by
  decide +kernel

/-- **Beispiel (Kundmachung):** Ohne bekanntes Kundmachungsdatum bleibt jede Antwort `offen`, auch nach dem 1. Jänner 2024; vor dem 30. Juli 2025 `offen`, danach `ja`. -/
theorem beispiel_bgld_kundmachung_offen :
    fassungGilt ⟨2025, 6, 1⟩ none = .offen ∧
      fassungGilt ⟨2025, 7, 29⟩ (some ⟨2025, 7, 30⟩) = .offen ∧
      fassungGilt ⟨2025, 7, 31⟩ (some ⟨2025, 7, 30⟩) = .ja := by
  decide +kernel

/-- **Beispiel (Vor dem Stichtag):** Eine Entscheidung vor dem 1. Jänner 2024 fällt unter § 22 Bgld. GwG 2017 und ist `offen`. -/
theorem beispiel_bgld_vor_stichtag : fassungGilt ⟨2023, 12, 31⟩ (some ⟨2025, 7, 30⟩) = .offen := by
  decide +kernel

/-- **Beispiel (vor der Fassung):** Vor dem 1. Jänner 2024 und vor der Kundmachung steht weder ein `nein` zu den
Voraussetzungen noch eines zum Höchstbetrag fest. -/
theorem beispiel_bgld_alt_offen :
    voraussetzung ⟨2023, 1, 1⟩ (some ⟨2025, 7, 30⟩) false .ja .nein .nein = .offen ∧
      hoechstbetragSteht ⟨2023, 1, 1⟩ (some ⟨2025, 7, 30⟩) 3000000 .nein = .offen ∧
      hoechstbetragSteht ⟨2026, 1, 1⟩ none 3000000 .nein = .offen := by
  decide +kernel

/-- **Beispiel (keine Voraussetzung):** Eine nicht gemeinnützig geführte Anstalt: `nein`. -/
theorem beispiel_bgld_nicht_gemeinnuetzig :
    voraussetzung ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) false .ja .nein .nein = .nein := by
  decide +kernel

/-- **Satz (Rückzahlung übersteigt die Drittleistung nie):** Die Rückzahlung ist höchstens der Schadenersatz. Ausgewiesen: folgt unmittelbar
    aus der Definition. -/
theorem rueckzahlung_hoechstens_drittleistung (e d : Nat) : rueckzahlungCent e d ≤ d :=
  Nat.min_le_right e d

/-- **Beispiel (Rückzahlung):** Entschädigung 20 000 Euro, vom Gericht 5 000 Euro zuerkannt: zurück sind 5 000 Euro. -/
theorem beispiel_bgld_rueckzahlung : rueckzahlungCent 2000000 500000 = 500000 := by decide +kernel

end AustrianLawLean.BgldPatAnwG.Entschaedigung
