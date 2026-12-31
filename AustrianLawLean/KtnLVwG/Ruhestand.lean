import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Kärntner Landesverwaltungsgerichtsgesetz: Ruhestand und Ende des Amtes der Landesverwaltungsrichter (§ 21 Abs 5, § 5 Abs 2 lit b)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000253, geltende Fassung am 30. Dezember 2026. § 21 steht in LKT40008769 (seit
6. August 2013, im RIS keine andere Fassung). § 5 steht in LKT40015250 (seit 19. Dezember 2020). Die frühere
Fassung (6. August 2013 bis 18. Dezember 2020) ist nicht gelesen; das Modell nutzt aus § 5 nur den
Ende-Tatbestand des Abs 2 lit b in der heutigen Fassung.

Artikel II LGBl. Nr. 51/2025 steht im Anhang des Textes und betrifft nach dem Abdruck § 24 (Bezüge: neu und
bereits ernannte Richter, Optionsrecht); eine Altersregel enthält er nicht. § 21 Abs 5 gilt nach seinem Wortlaut für
alle Richter.

## Quellen

Art 134 Abs 7 B-VG (Wortlaut nach VfGH G 396/2018, ECLI:AT:VFGH:2019:G396.2018, und G 29/2018 ua, ECLI:AT:VFGH:2018:G29.2018): »… dass die Altersgrenze, mit deren Erreichung die Mitglieder der Verwaltungsgerichte der Länder in den dauernden Ruhestand treten oder ihr Dienstverhältnis endet, durch Landesgesetz bestimmt wird.« Die Altersgrenze steht also im Landesgesetz; die Verfassung nennt sie nicht.

§ 21 Abs 5 erster Satz: „Landesverwaltungsrichter treten mit Ablauf des 65. Jahres nach dem Jahr ihrer Geburt in den Ruhestand.“
§ 21 Abs 5 letzter Satz: „Eine amtswegige Versetzung in den Ruhestand ist ausgeschlossen.“
§ 5 Abs 2 lit b: „Das Amt als Landesverwaltungsrichter endet … mit der Versetzung oder dem Übertritt in den Ruhestand“.

## Lesarten

* **Jahre nach dem Geburtsjahr (Wortlaut).** Der Text zählt ‚Jahre nach dem Jahr ihrer Geburt‘,
  nicht vollendete Lebensjahre. Das Modell rechnet deshalb mit Kalenderjahren: Das Jahr des Ruhestands ist das
  Geburtsjahr plus 65, unabhängig vom Geburtstag. Das ist ein anderer Zähler als das 65. Lebensjahr (in Niederösterreich,
  Steiermark und Tirol), der für Geburten am ersten Tag eines Jahres anders ausgeht. Der Unterschied steht im Befund
  unten. Der Wortlaut nennt keine Vollendung eines Lebensjahres, deshalb kommt die Vortag-Rechnung hier nicht in Betracht.
* **Ende des Tages.** Der Ruhestand beginnt mit Ablauf des 31. Dezember des Jahres; das ist der letzte Tag im Amt.

## Befunde

* **Geburt am 1. Jänner.** Wer am 1. Jänner 1960 geboren ist, wird am 1. Jänner 2025 65 Jahre alt. Nach dem Kalenderzähler
  endet das Amt mit dem 31. Dezember 2025; zählte das Gesetz die vollendeten Lebensjahre bis zum Vortag des Geburtstags
  (VwGH 95/08/0240, siehe `Grundlagen/Vollendung`), wäre das Jahr 2024. Der Wortlaut zählt Jahre nach dem Geburtsjahr und entscheidet deshalb 2025.
* **Die Zahl ändert sich nicht mit dem Geburtstag.** Anders als die Lebensjahres-Zählung hängt das Ende nur am Geburtsjahr.

## Modell

`ruhestandJahr` ist das Jahr des Ruhestands, `ruhestandEnde` der letzte Tag des Amtes nach § 21 Abs 5. Die Amtszeit
endet mit diesem Tag (§ 5 Abs 2 lit b). Beispiele und Sätze unten.

## Nicht modelliert

* § 21 Abs 5 zweiter Satz (Dienstunfähigkeit nur nach Enthebung nach § 5 Abs 3 lit d): ein Verfahren, keine Zahl.
* Übergangsbestimmungen: Artikel II LGBl. Nr. 51/2025 betrifft § 24; die früheren Übergangsregeln für ehemalige UVS-Mitglieder (§ 31 Abs 11) ändern das Alter nach dem Wortlaut nicht.
* § 5 Abs 2 lit a und c bis e, § 5 Abs 3 (Auflösung, Zuweisung, Disziplinarerkenntnis, Enthebung): keine Altersregel.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Vwgh Ro 2016/12/0019 (21. 2. 2017) betrifft die Vorrückung eines Kärntner Richters, nicht den Ruhestand; Ro 2016/12/0029 und Ra 2015/12/0003 sind nicht gelesen. Keine Entscheidung zu § 21 Abs 5 gefunden.

## Stand der Suche

Keine Entscheidung zu § 21 Abs 5 gelesen; die Lesart des Kalenderzählers ist nicht durch eine Entscheidung belegt.

## Stellen

@nicht-modelliert 20000253/p21/abs1-4: Dienstverhältnis und anwendbare dienstrechtliche Vorschriften; keine Altersregel.
@key 20000253/p21/abs5/satz1
@nicht-modelliert 20000253/p21/abs5/satz2-3: Versetzung wegen Dienstunfähigkeit und Ausschluss der amtswegigen Versetzung; Verfahren ohne Zahl.
@nicht-modelliert 20000253/p21/abs6-7: Dienstreisen und Verweis auf das K-DRG; keine Altersregel.
@nicht-modelliert 20000253/p5@LKT40015250/abs1: Beginn des Amtes.
@key 20000253/p5@LKT40015250/abs2/litb
@nicht-modelliert 20000253/p5@LKT40015250/abs2/satz1: Einleitungssatz.
@nicht-modelliert 20000253/p5@LKT40015250/abs2/lita: Ende durch Auflösung des Dienstverhältnisses; keine Altersregel.
@nicht-modelliert 20000253/p5@LKT40015250/abs2/litc: Zuweisung, Disziplinarerkenntnis, Enthebung; keine Altersregel.
@nicht-modelliert 20000253/p5@LKT40015250/abs2/litd: Zuweisung, Disziplinarerkenntnis, Enthebung; keine Altersregel.
@nicht-modelliert 20000253/p5@LKT40015250/abs2/lite: Zuweisung, Disziplinarerkenntnis, Enthebung; keine Altersregel.
@nicht-modelliert 20000253/p5@LKT40015250/abs3: Enthebungsgründe; keine Altersregel.

-/
-- Modultabelle: § 21 Abs 5, § 5 Abs 2 lit b Kärntner LVwGG | `ruhestandEnde`, `ruhestandJahr`

namespace AustrianLawLean.KtnLVwG.Ruhestand

/-- § 21 Abs 5 erster Satz: das Jahr, mit dessen Ablauf der Ruhestand beginnt, ist das 65. Jahr nach dem Jahr der
Geburt, also `geburtsjahr + 65`. Lesart: Kalenderjahre (siehe Kopf). -/
def ruhestandJahr (geburtsjahr : Nat) : Nat := geburtsjahr + 65

/-- Der letzte Tag im Amt nach § 21 Abs 5 erster Satz: der 31. Dezember des Jahres `ruhestandJahr`. Mit dem Ablauf
dieses Tages endet das Amt nach § 5 Abs 2 lit b. -/
def ruhestandEnde (geb : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  ⟨ruhestandJahr geb.jahr, 12, 31⟩

/-- Das Ende für einen Stichtag `stichtag`: vor dem ersten Tag der Fassung (6. August 2013) ist es `none`, sonst
`ruhestandEnde`. -/
def ruhestandEndeAm (stichtag geb : AustrianLawLean.Grundlagen.Datum) : Option AustrianLawLean.Grundlagen.Datum :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2013, 8, 6⟩ then none else some (ruhestandEnde geb)

/-! ## Sätze -/

/-- Vor dem 6. August 2013 gibt es für diese Frage keine Antwort aus der Fassung: `none`. -/
example : ruhestandEndeAm ⟨2013, 8, 5⟩ ⟨1960, 1, 1⟩ = none := by decide

/-- Am 6. August 2013 gilt die Fassung; das Ende für 1. Jänner 1960 ist der 31. Dezember 2025. -/
example : ruhestandEndeAm ⟨2013, 8, 6⟩ ⟨1960, 1, 1⟩ = some ⟨2025, 12, 31⟩ := by decide

/-- Wer am 1. Jänner 1960 geboren ist, geht mit Ablauf des 31. Dezember 2025 in den Ruhestand. -/
example : ruhestandEnde ⟨1960, 1, 1⟩ = ⟨2025, 12, 31⟩ := rfl

/-- Wer am 31. Dezember 1960 geboren ist, geht ebenfalls mit Ablauf des 31. Dezember 2025 in den Ruhestand: die
Zählung der Jahre ändert das Ende nicht mit dem Tag der Geburt. -/
example : ruhestandEnde ⟨1960, 12, 31⟩ = ⟨2025, 12, 31⟩ := rfl

/-- Der Ruhestand kommt in einem Schaltjahr nicht anders zustande: wer am 29. Februar 1960 geboren ist, endet mit
dem 31. Dezember 2025. -/
example : ruhestandEnde ⟨1960, 2, 29⟩ = ⟨2025, 12, 31⟩ := rfl

/-- Ausgewiesen (entfaltet `ruhestandEnde`): das Ende liegt immer am 31. Dezember. -/
theorem ruhestand_am_jahresende (geb : AustrianLawLean.Grundlagen.Datum) :
    (ruhestandEnde geb).monat = 12 ∧ (ruhestandEnde geb).tag = 31 :=
  ⟨rfl, rfl⟩

/-- Der Zähler nach Kalenderjahren weicht vom 65. Lebensjahr ab, wenn es um den 1. Jänner geht: für einen Geburtstag am
1. Jänner 1960 liegt die Vollendung nach der Vortag-Lesart im Jahr 2024, der Kalenderzähler nennt 2025. -/
theorem neujahr_zaehler_verschieden :
    (AustrianLawLean.Grundlagen.Vollendung.tag AustrianLawLean.Grundlagen.Vollendung.Lesart.ablaufVortag ⟨1960, 1, 1⟩ 65).jahr
      ≠ (ruhestandEnde ⟨1960, 1, 1⟩).jahr := by
  decide

/-- Ausgewiesen (entfaltet `ruhestandJahr`): das Ende des Amtes liegt genau 65 Kalenderjahre nach dem Geburtsjahr, unabhängig vom Monat und Tag der Geburt. -/
theorem ruhestand_jahr_eq (geb : AustrianLawLean.Grundlagen.Datum) :
    (ruhestandEnde geb).jahr = geb.jahr + 65 :=
  rfl

end AustrianLawLean.KtnLVwG.Ruhestand
