import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Heizungs- und Klimaanlagendatenbank (§ 49a) und Rauchfangkehrer (§ 35 Abs 6)

§ 49a Abs 2, 8, 9, 10 und 11, § 35 Abs 6, § 47 Abs 2 Z 28 und 32, Abs 3 Z 4. Fassung: RIS, Gesamtfassung am 29. Dezember 2026
(Gesetzesnummer 20000208): § 49a `LOO40026788` (seit 1. Mai 2026), § 35 `LOO40004208` (seit 1. Jänner 2003), § 47
`LOO40026803` (seit 1. Mai 2026).

Zitate (wörtlich, gekürzt mit […]):
* **§ 49a Abs 2** (`LOO40026788`): „Die Verpflichtung zur Erfassung von Heizungs- und Klimaanlagen in der Oö. Heizungs- und Klimaanlagendatenbank bezieht sich nicht auf“ „bestehende elektrische Widerstandsheizungen mit einer Nennwärmeleistung bis zu 70 kW,“, „neu errichtete oder wesentlich geänderte elektrische Widerstandsheizungen mit einer Nennwärmeleistung bis zu 70 kW, die keine Hauptheizungsanlage darstellen,“, „bestehende Wärmepumpen mit einer Nennwärmeleistung bis zu 70 kW,“, „bestehende sonstige Heizungsanlagen ohne Verbrennungseinrichtung (zB Brennstoffzellen) mit einer Nennwärmeleistung bis zu 70 kW und“, „Klimaanlagen mit einer Nennkälteleistung bis zu 70 kW.“
* **§ 49a Abs 8** (`LOO40026788`): „hat bei der Ersterfassung binnen vier Wochen ab der anlassgebenden Abnahme, wiederkehrenden Überprüfung oder Inspektion zu erfolgen.“
* **§ 49a Abs 11** (`LOO40026788`): „Der bzw. die Beauftragte hat binnen vier Wochen ab der Beauftragung die Eintragung in der Oö. Heizungs- und Klimaanlagendatenbank vorzunehmen.“
* **§ 35 Abs 6** (`LOO40004208`): „Der Rauchfangkehrer oder die Rauchfangkehrerin hat die Aufzeichnungen gemäß Abs. 5 durch fünf Jahre hindurch aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 49a gilt laut RIS seit 1. Mai 2026 (LGBl. Nr. 30/2026, Art II Abs 1: zweitfolgender Monatserster nach der
Kundmachung). `erfassungspflichtig`, `eintragungRechtzeitig` und `hoechststrafeCent` geben für frühere Tage `none`
(`ausgenommen` prüft keinen Stichtag). Nach Art II Abs 3 sind bestehende
Anlagendatenblätter der alten Anlage 4 aufzubewahren, bis das neue Datenblatt erfasst ist
(`altesDatenblattAufzubewahren`).

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Kleine Klimaanlagen und bestehende Wärmepumpen bis 70 kW müssen nicht erfasst werden.** Bei neu errichteten oder
  wesentlich geänderten Wärmepumpen bis 70 kW besteht die Ausnahme dagegen nicht (`waermepumpe_neu_erfasst`).

## Nicht modelliert

* Vorausgesetzt ist, dass die Anlage nicht der Richtlinie 2010/75/EU über Industrieemissionen unterliegt; für solche
  Anlagen gilt das Landesgesetz nicht (§ 2 Abs 5).
* § 49a Abs 1, 3 bis 7 und 12 bis 17 (Einrichtung, Verordnungen, Inhalt, Zugriffe, Datenschutz).
* Ob eine Anlage „bestehend“ ist (Eingabe), Frist für Anlagen, bei denen die Anlage erstmals durch den Rauchfangkehrer
  angelegt wird (Abs 6 Z 2 Satz 2, Verweis auf Abs 8).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 49a, 35 Abs 6 Oö. LuftEG 2002 (Anlagendatenbank, Fristen, Aufbewahrung) | `waermepumpe_neu_erfasst`, `datenbank_siebzig_kw_grenze`, `vier_wochen_grenze`

namespace AustrianLawLean.OoeLuftEG.Datenbank

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Erster Tag des § 49a.
@key 20000208/p49a@LOO40026788/abs1
@key 20000208/p49a@LOO40026788/abs8/satz2
@key 20000208/p49a@LOO40026788/abs9/satz2
@key 20000208/p49a@LOO40026788/abs10/satz2
@key 20000208/p49a@LOO40026788/abs10/satz3
@key 20000208/p49a@LOO40026788/abs11/satz4
@key 20000208/p49a@LOO40026788/abs11/satz5
@nicht-modelliert 20000208/p49a@LOO40026788/abs3: Verordnungsermächtigungen und Inhalt der zu erfassenden Daten.
@nicht-modelliert 20000208/p49a@LOO40026788/abs4: Verordnungsermächtigungen und Inhalt der zu erfassenden Daten.
@nicht-modelliert 20000208/p49a@LOO40026788/abs5: Verordnungsermächtigungen und Inhalt der zu erfassenden Daten.
@nicht-modelliert 20000208/p49a@LOO40026788/abs6: Wer das Anlagendatenblatt anlegt und die Anlage kennzeichnet; Zuständigkeit ohne eigene Frist (die Frist steht in Abs 8).
@nicht-modelliert 20000208/p49a@LOO40026788/abs7: Wer das Anlagendatenblatt anlegt und die Anlage kennzeichnet; Zuständigkeit ohne eigene Frist (die Frist steht in Abs 8).
@nicht-modelliert 20000208/p49a@LOO40026788/abs8/satz3: Auszug bzw. Bericht für die verfügungsberechtigte Person auf Verlangen.
@nicht-modelliert 20000208/p49a@LOO40026788/abs8/satz4: Auszug bzw. Bericht für die verfügungsberechtigte Person auf Verlangen.
@nicht-modelliert 20000208/p49a@LOO40026788/abs9/satz3: Auszug bzw. Bericht für die verfügungsberechtigte Person auf Verlangen.
@nicht-modelliert 20000208/p49a@LOO40026788/abs9/satz4: Auszug bzw. Bericht für die verfügungsberechtigte Person auf Verlangen.
@nicht-modelliert 20000208/p49a@LOO40026788/abs10/satz1: Einleitung der Ergänzungspflicht (Fortsetzung in Satz 2).
@nicht-modelliert 20000208/p49a@LOO40026788/abs11/satz1: Beauftragung bei Auflassung einer Anlage; der Tag der Beauftragung ist der Anlass der Frist.
@nicht-modelliert 20000208/p49a@LOO40026788/abs11/satz3: Beauftragung bei Auflassung einer Anlage; der Tag der Beauftragung ist der Anlass der Frist.
@nicht-modelliert 20000208/p49a@LOO40026788/abs12: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p49a@LOO40026788/abs13: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p49a@LOO40026788/abs14: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p49a@LOO40026788/abs15: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p49a@LOO40026788/abs16: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p49a@LOO40026788/abs17: Abruf, Verarbeitung und Übermittlung der Daten (Datenschutz und Zuständigkeiten).
@nicht-modelliert 20000208/p35@LOO40004208/abs1: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs2: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs3: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs4: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs5: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs7: Übrige Pflichten der Rauchfangkehrer (Aufgaben, Termine, Mängelmeldung, Hilfskräfte, Aufzeichnungen, Verordnungsermächtigung); nicht Gegenstand, modelliert ist die Aufbewahrung.
@nicht-modelliert 20000208/p35@LOO40004208/abs6/satz2: Durchschrift der Aufzeichnungen auf Verlangen. -/
def inkraft : Datum := ⟨2026, 5, 1⟩

/-- Arten von Anlagen, an die § 49a Abs 2 die Ausnahmen knüpft. -/
inductive Art where
  | widerstandsheizung
  | waermepumpe
  | ohneVerbrennung
  | klimaanlage
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Anlage mit Art, Alter, Funktion als Hauptheizung und Leistung in kW (bei der Klimaanlage die Nennkälteleistung). `neuOderGeaendert`: neu errichtet oder wesentlich geändert, sonst bestehend. -/
structure Anlage where
  art : Art
  neuOderGeaendert : Bool
  hauptheizung : Bool
  leistungKW : Nat
  deriving DecidableEq, Repr

/-- § 49a Abs 2 Z 1 bis 5: die Ausnahmen von der Erfassungspflicht („bis zu 70 kW“). -/
def ausgenommen (a : Anlage) : Bool :=
  decide (a.leistungKW ≤ 70) &&
  match a.art with
  | .widerstandsheizung => !a.neuOderGeaendert || !a.hauptheizung
  | .waermepumpe => !a.neuOderGeaendert
  | .ohneVerbrennung => !a.neuOderGeaendert
  | .klimaanlage => true
  | .sonstige => false

/-- § 49a Abs 1 und 2: Besteht eine Erfassungspflicht? `none` vor dem 1. Mai 2026.
@key 20000208/p49a@LOO40026788/abs2 -/
def erfassungspflichtig (tag : Datum) (a : Anlage) : Option Bool :=
  if Datum.lt tag inkraft then none else some (!ausgenommen a)

/-- § 49a Abs 8 Satz 1, Abs 9 und 10, Abs 11 Satz 2: „binnen vier Wochen“ ab dem Anlass (Abnahme, Überprüfung, Inspektion, Beauftragung). Zwischen dem 28. Tag und dem nächsten Werktag `offen`; eine Eintragung vor dem Anlass gibt `offen`.
@key 20000208/p49a@LOO40026788/abs8/satz1
@key 20000208/p49a@LOO40026788/abs9/satz1
@key 20000208/p49a@LOO40026788/abs11/satz2 -/
def eintragungRechtzeitig (anlass eintragung : Datum) : Option Wertung :=
  if Datum.lt anlass inkraft then none
  else some (if Datum.lt eintragung anlass then .offen
    else (endeMitOderOhne (Datum.plusTage anlass 28)).rechtzeitig eintragung.toTag)

/-- Art II Abs 3 LGBl. Nr. 30/2026: Das alte Anlagendatenblatt ist aufzubewahren, bis das neue in der Datenbank erfasst ist. -/
def altesDatenblattAufzubewahren (neuesErfasstAm : Option Datum) (heute : Datum) : Bool :=
  match neuesErfasstAm with
  | none => true
  | some d => Datum.lt heute d

/-- § 35 Abs 6 Satz 1: Aufzeichnungen der Rauchfangkehrerin oder des Rauchfangkehrers „durch fünf Jahre hindurch“; der Beginn ist nicht genannt, Lesart: ab der Vornahme. Bis zum fünften Jahrestag jedenfalls, danach `offen`.
@key 20000208/p35@LOO40004208/abs6/satz1 -/
def aufzeichnungAufzubewahren (vorgenommen heute : Datum) : Wertung :=
  if Datum.le heute (Datum.plusJahre vorgenommen 5) then .ja else .offen

/-- § 47 Abs 2 Z 28 und 32: Die nicht rechtzeitige Eintragung ist mit Geldstrafe bis 3.000 Euro bedroht; hängt sie mit
einer Feuerungsanlage oder sonstigen Gasanlage ab 1 MW zusammen, bis 10.000 Euro (Abs 3 Z 4). In Cent; ab 1. Mai 2026.
@key 20000208/p47@LOO40026803/abs2/z28
@key 20000208/p47@LOO40026803/abs2/z32 -/
def hoechststrafeCent (tattag : Datum) (anlageAb1MW : Bool) : Option Nat :=
  if Datum.lt tattag inkraft then none else some (if anlageAb1MW then 1000000 else 300000)

/-- Eine neue Wärmepumpe mit 40 kW ist zu erfassen, eine bestehende nicht. -/
theorem waermepumpe_neu_erfasst :
    erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.waermepumpe, true, true, 40⟩ = some true ∧
    erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.waermepumpe, false, true, 40⟩ = some false := by decide

/-- „Bis zu 70 kW“: 70 kW Klimaanlage ist ausgenommen, 71 kW nicht. -/
theorem datenbank_siebzig_kw_grenze :
    erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.klimaanlage, true, false, 70⟩ = some false ∧
    erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.klimaanlage, true, false, 71⟩ = some true := by decide

/-- § 49a Abs 8: Bei einer Abnahme am Montag, 4. Jänner 2027, ist am 1. Februar (28. Tag) rechtzeitig, am 2. Februar nicht. -/
theorem vier_wochen_grenze :
    eintragungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    eintragungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = some .nein := by decide +kernel

/-- Eine Widerstandsheizung, die neu die Hauptheizung ist, ist auch unter 70 kW zu erfassen. -/
theorem widerstandsheizung_haupt (kw : Nat) :
    ausgenommen ⟨.widerstandsheizung, true, true, kw⟩ = false := by
  simp [ausgenommen]

example : ausgenommen ⟨.widerstandsheizung, true, true, 20⟩ = false := widerstandsheizung_haupt 20
example : erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.widerstandsheizung, true, false, 70⟩ = some false := by decide
example : erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.ohneVerbrennung, false, true, 70⟩ = some false := by decide
example : erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.sonstige, false, true, 10⟩ = some true := by decide
example : erfassungspflichtig ⟨2026, 4, 30⟩ ⟨.sonstige, false, true, 10⟩ = none := by decide
example : eintragungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 2⟩ = none := by decide
example : eintragungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = some .offen := by decide +kernel
example : altesDatenblattAufzubewahren none ⟨2028, 1, 1⟩ = true := by decide
example : altesDatenblattAufzubewahren (some ⟨2027, 1, 4⟩) ⟨2027, 1, 4⟩ = false := by decide
example : aufzeichnungAufzubewahren ⟨2027, 1, 4⟩ ⟨2032, 1, 4⟩ = .ja := by decide
example : aufzeichnungAufzubewahren ⟨2027, 1, 4⟩ ⟨2032, 1, 5⟩ = .offen := by decide
example : hoechststrafeCent ⟨2027, 1, 4⟩ false = some 300000 := by decide
example : hoechststrafeCent ⟨2027, 1, 4⟩ true = some 1000000 := by decide
example : hoechststrafeCent ⟨2026, 4, 30⟩ false = none := by decide

end AustrianLawLean.OoeLuftEG.Datenbank
