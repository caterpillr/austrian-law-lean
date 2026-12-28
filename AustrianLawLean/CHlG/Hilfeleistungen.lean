import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Conterganhilfe: Anspruch, Beginn und Ende der Rentenleistung (CHlG §§ 1 bis 3)

Fassung: RIS, Conterganhilfeleistungsgesetz (Gesetzesnummer 20009160), geltende Fassung vom 28. Dezember 2026.
Eingeführt durch BGBl. I Nr. 57/2015, in Kraft seit 1. Juli 2015 (§ 8). Dokumentnummern: § 1 (`NOR40170470`), § 2 (`NOR40170471`),
§ 3 (`NOR40170472`), § 8 (`NOR40170477`), alle in der Fassung ab 1. Juli 2015. Die Gesamtfassung im RIS nennt keine spätere Änderung (nur die Stammfassung).

Zitate (wörtlich aus dem RIS):
* **§ 1 CHlG:** „Personen, die durch das österreichische Bundesministerium für Gesundheit aufgrund einer Contergan–Schädigung
  eine einmalige finanzielle Zuwendung erhalten haben und die keinen Anspruch auf Leistungen nach dem deutschen
  Conterganstiftungsgesetz haben, haben Anspruch auf eine Leistung nach Maßgabe der Bestimmungen dieses Bundesgesetzes.“
* **§ 2 CHlG:** „Die Anspruchsberechtigten nach diesem Bundesgesetz erhalten eine monatliche Rentenleistung in Höhe der
  Grundrente bei einer Minderung der Erwerbsfähigkeit von 80 vH gemäß §§ 11 Abs. 1 Z 7, 63 Abs. 2 und 3 des
  Kriegsopferversorgungsgesetzes 1957 […]“
* **§ 3 Abs 1 CHlG:** „Die Rentenleistung ist beim Bundesamt für Soziales und Behindertenwesen zu beantragen. Wird sie
  innerhalb eines Jahres ab dem Inkrafttreten dieses Bundesgesetzes beantragt, gebührt sie bei Zutreffen der
  Voraussetzungen ab dem Inkrafttreten dieses Bundesgesetzes. Bei späterer Antragstellung ist die Rentenleistung mit dem auf
  die Antragstellung folgenden Monat zu erbringen. […] Die Leistung erlischt mit dem Ende des Monates, in dem der
  Anspruchsberechtigte verstirbt.“
* **§ 3 Abs 2 CHlG:** „Die Leistung nach diesem Bundesgesetz kann auch im Einvernehmen mit dem Antragsteller oder der
  Antragstellerin gewährt werden, wenn nach einer ablehnenden Entscheidung nach dem deutschen Conterganstiftungsgesetz noch
  ein Rechtsmittelverfahren oder eine Klage anhängig ist.“ (Rückzahlungspflicht bei Anerkennung in Deutschland: nicht modelliert.)

Rechtsprechung: keine Höchstgerichtsentscheidung zum Gesetz im RIS gefunden (Suche Titel ‚Conterganhilfeleistungsgesetz‘
beim OGH und beim VfGH ohne Treffer, beim VwGH nur Aufzählungen ohne Bezug zum Gesetz, beim BVwG ein Treffer). Das Bundesverwaltungsgericht
(W132 2113086-1) hat das Gesetz angewandt (§ 1 ‚gültig ab 01.07.2015‘); das ist eine Entscheidung ohne Rechtssatz und wird nur als
Quelle genannt.

Lesarten (Annahmen des Modells):
* **Jahresfrist des § 3 Abs 1:** „innerhalb eines Jahres ab dem Inkrafttreten“ ist eine Frist nach Jahren. Nach § 32 Abs 1 und 2
  AVG (wenn das AVG hier gilt) wird der Tag des Inkrafttretens nicht mitgezählt, und die Frist endet am 1. Juli 2016. Ob das AVG gilt,
  sagt der Text nicht; deshalb ist ein Antrag am 1. Juli 2016 `offen`. Ein Antrag bis 30. Juni 2016 ist sicher rechtzeitig, ab 2. Juli
  2016 sicher verspätet. ABGB § 902 ist nicht gelesen.
* **Beginn bei späterem Antrag:** „mit dem auf die Antragstellung folgenden Monat zu erbringen“ wird als Leistung ab dem ersten Tag
  des Folgemonats gelesen (Zahlung ab 1. des Monats nach dem Antrag).
* **Erlöschen:** „mit dem Ende des Monates, in dem … verstirbt“ heißt: die Leistung wird für den ganzen Sterbemonat noch gezahlt.

## Geltungsbeginn

Das Modell gilt für das Gesetz seit dem Inkrafttreten am 1. Juli 2015 (§ 8 gelesen). Für einen Antrag vor diesem Tag gibt
`rentenBeginn` `nichtGeregelt`: der Text sagt dazu nichts. Übergangsregeln gibt es außer der Jahresfrist des § 3 Abs 1 nicht (§§ 1 bis 8
gelesen).

## Befunde

* **Ausschluss gilt nur mit feststehenden Tatsachen.** `anspruchslage`: Fehlt die einmalige Zuwendung, ist das Ergebnis
  ausgeschlossen, auch wenn die Rechtsfrage zum deutschen Anspruch offen ist (`ausgeschlossen_wenn_nicht_zugewendet`).
  Ein deutscher Anspruch schließt aus (`ausschluss_deutsch_ja`). ‚kein Hindernis‘ ist nur ein notwendiger Befund: die
  Schädigung und die Minderung um 80 vH werden nicht geprüft (`keinHindernis_nur_mit_zuwendung`).
* **Der Antragszeitpunkt entscheidet den Beginn.** Bis 30. Juni 2016 gilt der Inkrafttreten-Tag, ab 2. Juli 2016 der Folgemonat,
  am 1. Juli 2016 ist es offen (`beginn_inkraft_bis_30_06_2016`, `beginn_offen_1_7_2016`, `beginn_folgemonat_ab_2_7_2016`).
* **Der Sterbemonat zählt noch.** Bei Tod am 14. Februar 2030 endet die Leistung am 28. Februar 2030, bei Tod im Schaltjahr 2028
  am 29. Februar (`erlischt_sterbemonat_2030`, `erlischt_schaltjahr_2028`).

## Nicht modelliert

* **Gewährung im Einvernehmen** (§ 3 Abs 2): die Leistung kann bei anhängigem Rechtsmittel oder Klage in Deutschland nach einer
  ablehnenden Entscheidung gewährt werden; das ist eine Befugnis, die das Modell nicht als Ergebnis rechnet. Die Pflicht zur Information
  und zur Rückzahlung ist nicht modelliert.
* **Kein Einkommen** (§ 2 Satz 2: die Rentenleistungen gelten nicht als Einkommen im Sinne der Sozialversicherungs- und
  Sozialentschädigungsgesetze): nicht modelliert.
* **Höhe der Rente:** die Grundrente bei 80 vH nach KOVG 1957 (§ 2, §§ 11 Abs 1 Z 7, 63 Abs 2 und 3 KOVG), ihre Anpassung und die
  Höhe bei geringerer Minderung. Der Betrag steht nicht im CHlG; er wird nicht selbst gerechnet.
* **Sinngemäße Anwendung des KOVG** (§ 5: §§ 48a, 53, 54, 55, 55b, 60, 61, 64, 86 Abs 1, 87, 91b, 93, 94, 109 KOVG): nicht gelesen.
* **Beschwerdefrist** (§ 4): sechs Wochen nach Zustellung des Bescheides. Das Fristende richtet sich nach dem Verfahrensrecht,
  das der Text nicht nennt; nicht gerechnet.
* **Rückzahlung** (§ 3 Abs 2 Satz 2): bei Anerkennung nach dem deutschen Conterganstiftungsgesetz in voller Höhe; abhängig vom
  Verfahrensausgang in Deutschland, keine Berechnung.
* **Zuständigkeit und Vollziehung** (§§ 4, 7): Bundesamt für Soziales und Behindertenwesen, Bundesminister für Arbeit, Soziales
  und Konsumentenschutz (§ 7; Stand des Textes, nicht geprüft).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 3, 8 CHlG | `anspruchslage`, `rentenBeginn`, `letzterLeistungstag`

namespace AustrianLawLean.ConHG.Hilfeleistungen

open AustrianLawLean.Grundlagen

/-- Der Sachverhalt, den das Modell braucht. `zuwendungBmg` ist eine Tatsache (§ 1: einmalige Zuwendung durch das
Bundesministerium für Gesundheit erhalten), Pflichtfeld. `deutscherAnspruch` ist die Rechtsfrage nach § 1 („keinen Anspruch auf
Leistungen nach dem deutschen Conterganstiftungsgesetz“), ohne Voreinstellung. -/
structure Sachverhalt where
  /-- § 1: einmalige finanzielle Zuwendung durch das Bundesministerium für Gesundheit erhalten (Tatsache). -/
  zuwendungBmg : Bool
  /-- § 1: Anspruch nach dem deutschen Conterganstiftungsgesetz (Rechtsfrage). -/
  deutscherAnspruch : Wertung.Wertung

/-- Das Ergebnis der Prüfung des § 1, nur die negativen Voraussetzungen. `keinHindernis` heißt nicht ‚anspruchsberechtigt‘:
die Schädigung und die Minderung um 80 vH (§ 2) werden nicht geprüft. -/
inductive Anspruchslage where
  /-- Ein feststehender Ausschlussgrund greift: keine Zuwendung, oder ein Anspruch nach dem deutschen Gesetz. -/
  | ausgeschlossen
  /-- Kein Ausschlussgrund aus § 1; die übrigen Voraussetzungen sind nicht geprüft. -/
  | keinHindernis
  /-- Der deutsche Anspruch ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 CHlG: Ein feststehender Ausschlussgrund schlägt eine offene Rechtsfrage. Keine Zuwendung schließt aus, gleich was
bei der Rechtsfrage herauskommt; ein deutscher Anspruch schließt aus; bei ‚nein‘ bleibt es bei ‚kein Hindernis‘. -/
def anspruchslage : Sachverhalt → Anspruchslage
  | ⟨false, _⟩ => .ausgeschlossen
  | ⟨true, .ja⟩ => .ausgeschlossen
  | ⟨true, .nein⟩ => .keinHindernis
  | ⟨true, .offen⟩ => .offen

/-- Das Datum des Inkrafttretens (§ 8 CHlG: 1. Juli 2015). -/
def inkrafttreten : Datum := ⟨2015, 7, 1⟩

/-- Das Ende der Jahresfrist, soweit der Text sie trägt: der 30. Juni 2016 (der Tag vor dem Jahrestag). -/
def jahresendeSicher : Datum := ⟨2016, 6, 30⟩

/-- Das Ende der Jahresfrist nach § 32 Abs 2 AVG (der Tag des Inkrafttretens nicht mitgezählt): der 1. Juli 2016. -/
def jahresendeAvg : Datum := ⟨2016, 7, 1⟩

/-- Ob ein Antrag in der Jahresfrist liegt: `ja` bis 30. Juni 2016, `offen` am 1. Juli 2016 (je nach AVG), sonst `nein`. -/
def jahresfristWertung (antrag : Datum) : Wertung.Wertung :=
  if Datum.le antrag jahresendeSicher then .ja
  else if Datum.le antrag jahresendeAvg then .offen
  else .nein

/-- Der Beginn der Rentenleistung (§ 3 Abs 1). `ab t`: die Leistung gebührt ab dem Tag `t`. `offen`: der Antrag liegt am Ende der
Jahresfrist. `nichtGeregelt`: der Antrag liegt vor dem Inkrafttreten, der Text sagt dazu nichts. -/
inductive Leistungsbeginn where
  | ab (tag : Datum)
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der erste Tag des Monats, der auf den Monat von `d` folgt. -/
def ersterDesFolgemonats (d : Datum) : Datum :=
  let n := Datum.plusMonate d 1
  ⟨n.jahr, n.monat, 1⟩

/-- Ab wann die Rentenleistung gebührt (§ 3 Abs 1): innerhalb der Jahresfrist ab dem Inkrafttreten, sonst ab dem Folgemonat der
Antragstellung. Vor dem Inkrafttreten: `nichtGeregelt`. -/
def rentenBeginn (antrag : Datum) : Leistungsbeginn :=
  if !Datum.le inkrafttreten antrag then .nichtGeregelt
  else match jahresfristWertung antrag with
    | .ja => .ab inkrafttreten
    | .offen => .offen
    | .nein => .ab (ersterDesFolgemonats antrag)

/-- Das Ende der Leistung beim Tod des Anspruchsberechtigten (§ 3 Abs 1 Satz 4): der letzte Tag des Sterbemonats. -/
def letzterLeistungstag (tod : Datum) : Datum :=
  Datum.vortag (ersterDesFolgemonats tod)

/-! ## Sätze -/

/-- § 1 Satz 1: ohne Zuwendung ist der Anspruch ausgeschlossen, egal wie die Rechtsfrage zum deutschen Gesetz ausgeht. -/
theorem ausgeschlossen_wenn_nicht_zugewendet :
    ∀ s : Sachverhalt, s.zuwendungBmg = false → anspruchslage s = .ausgeschlossen := by
  intro s h
  rcases s with ⟨z, d⟩
  cases z <;> cases d <;> simp_all [anspruchslage]

/-- § 1: ‚kein Hindernis‘ gibt es nur, wenn die einmalige Zuwendung feststeht. -/
theorem keinHindernis_nur_mit_zuwendung :
    ∀ s : Sachverhalt, anspruchslage s = .keinHindernis → s.zuwendungBmg = true := by
  intro s h
  rcases s with ⟨z, d⟩
  cases z <;> cases d <;> simp_all [anspruchslage]

/-- § 1: Ein Anspruch nach dem deutschen Gesetz schließt aus, auch bei einer Zuwendung. -/
theorem ausschluss_deutsch_ja : anspruchslage ⟨true, .ja⟩ = .ausgeschlossen := rfl

/-- § 1: Feststehende Zuwendung und keine Rechtsfrage beim deutschen Anspruch geben ‚kein Hindernis‘ (Beispiel). -/
theorem keinHindernis_beispiel : anspruchslage ⟨true, .nein⟩ = .keinHindernis := rfl

/-- Die Rechtsfrage zum deutschen Anspruch offen: die Antwort ist offen (Beispiel). -/
theorem offen_beispiel : anspruchslage ⟨true, .offen⟩ = .offen := rfl

/-- Ein feststehender Ausschluss schlägt die offene Rechtsfrage (Beispiel): ‚feststehend schlägt offen‘. -/
theorem ausgeschlossen_schlaegt_offen : anspruchslage ⟨false, .offen⟩ = .ausgeschlossen := rfl

/-- § 3 Abs 1: Antrag am 30. Juni 2016 (letzter sicherer Tag der Jahresfrist): Leistung ab dem Inkrafttreten. -/
theorem beginn_inkraft_bis_30_06_2016 : rentenBeginn ⟨2016, 6, 30⟩ = .ab ⟨2015, 7, 1⟩ := by decide

/-- § 3 Abs 1: Antrag am 1. Juli 2016: das Ende der Jahresfrist ist offen (§ 32 AVG: rechtzeitig; sonst Folgemonat). -/
theorem beginn_offen_1_7_2016 : rentenBeginn ⟨2016, 7, 1⟩ = .offen := by decide

/-- § 3 Abs 1: Antrag ab 2. Juli 2016: Leistung ab dem Folgemonat, 1. August 2016 (Grenze auf der anderen Seite). -/
theorem beginn_folgemonat_ab_2_7_2016 : rentenBeginn ⟨2016, 7, 2⟩ = .ab ⟨2016, 8, 1⟩ := by decide

/-- § 3 Abs 1: Antrag im Dezember: der Folgemonat liegt im nächsten Jahr. -/
theorem beginn_jahreswechsel : rentenBeginn ⟨2026, 12, 15⟩ = .ab ⟨2027, 1, 1⟩ := by decide

/-- § 3 Abs 1: Antrag vor dem Inkrafttreten: der Text sagt nichts, das Modell rechnet nicht. -/
theorem beginn_vor_inkraft_nicht_geregelt : rentenBeginn ⟨2015, 6, 30⟩ = .nichtGeregelt := by decide

/-- § 3 Abs 1: Tod am 14. Februar 2030: die Leistung endet mit dem Monatsletzten, dem 28. Februar 2030. -/
theorem erlischt_sterbemonat_2030 : letzterLeistungstag ⟨2030, 2, 14⟩ = ⟨2030, 2, 28⟩ := by decide

/-- § 3 Abs 1: Tod im Schaltjahr 2028 am 10. Februar: letzter Tag ist der 29. Februar. -/
theorem erlischt_schaltjahr_2028 : letzterLeistungstag ⟨2028, 2, 10⟩ = ⟨2028, 2, 29⟩ := by decide

end AustrianLawLean.ConHG.Hilfeleistungen
