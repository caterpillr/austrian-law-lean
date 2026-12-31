import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Prüfberechtigte für Heizungen und Klimaanlagen (§§ 37 und 42 Bgld. Heizungs- und Klimaanlagengesetz)

§ 37 Abs 1, 3, 5 und 7, § 42 Abs 2, 3, 4 und 6. Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer
20001217): § 37 `LBG40029807` (seit 24. November 2026), davor `LBG40023962` (29. September 2021 bis 23. November 2026),
§ 42 `LBG40023967` (seit 29. September 2021), davor `LBG40020931` (1. Juli 2019 bis 28. September 2021).

Zitate (wörtlich, gekürzt mit […]):
* **§ 37 Abs 3** (`LBG40029807`): „Die Ausübung der Prüfberechtigung durch Personen nach Abs. 1 Z 2 bis 5 setzt die Zuweisung einer Prüfnummer voraus.“
* **§ 37 Abs 5** (`LBG40029807`): „Diese Personen haben binnen sechs Monaten ab Eintragung Grundkenntnisse der einschlägigen Rechtsvorschriften (§ 40 Abs. 1 Z 5, § 41 Abs. 1 Z 3) nachzuweisen.“
* **§ 37 Abs 7** (`LBG40029807`): „sind vor ihrem erstmaligen Einsatz und danach mindestens jährlich auf ihre Eignung und Messgenauigkeit nach den einschlägigen technischen Normen eichen oder kalibrieren zu lassen. Die Eich- oder Kalibrierbefunde sind mindestens drei Jahre lang aufzubewahren“
* **§ 42 Abs 2 Z 2** (`LBG40023967`): „eine mindestens einjährige berufliche Erfahrung in der Überprüfung von Heizungsanlagen und BHKW oder Klimaanlagen und Wärmepumpen in Vollzeit oder eine entsprechende Gesamtdauer in Teilzeit in den vergangenen zehn Jahren“
* **§ 42 Abs 3** (`LBG40023967`): „der antragstellenden Person das Einlangen des Antrages unverzüglich, längstens jedoch innerhalb eines Monats, zu bestätigen.“, „über Anträge auf Anerkennung ohne unnötigen Aufschub, längstens aber innerhalb von vier Monaten nach Vorliegen der vollständigen Unterlagen mittels Bescheid zu entscheiden.“
* **§ 42 Abs 4** (`LBG40023967`): „als Ausgleichsmaßnahme ein höchstens dreijähriger Anpassungslehrgang oder eine Eignungsprüfung zu absolvieren“
* **§ 42 Abs 6** (`LBG40023967`): „dass die oder der Betroffene diese innerhalb von sechs Monaten nach der Entscheidung, eine derartige Prüfung ablegen zu müssen, absolvieren kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 37 Abs 3, 5 und 7 lauten seit 29. September 2021 gleich; `grundkenntnisseRechtzeitig` gibt für frühere Eintragungen
`none`, die übrigen Funktionen zu § 37 prüfen keinen Stichtag. Die
Fristen des § 42 Abs 3 und 6 standen mit denselben Zahlen schon in der Fassung ab 1. Juli 2019.

Die Novelle LGBl. Nr. 79/2026 (in Kraft seit 24. November 2026) hat § 37 neu kundgemacht; der Text in `LBG40023962`
und `LBG40029807` lautet gleich.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **‚Jährlich‘ kalibrieren heißt nicht sicher ‚binnen zwölf Monaten‘.** Bis zum Jahrestag der letzten Kalibrierung ist
  der Einsatz jedenfalls in Ordnung; danach bis zum Ende des folgenden Kalenderjahres gibt das Modell `offen`
  (`kalibrierung_grenzen`).
* **Amtssachverständige brauchen keine Prüfnummer.** Die Sperre ohne Nummer trifft nur die Gruppen nach § 37 Abs 1
  Z 2 bis 5 (`ohne_pruefnummer`).

## Nicht modelliert

* § 37 Abs 2, 4, 6, 8 und 9 (Liste, Inspektionen, Bescheidform, Sorge für die Prüforgane, Kontrollstelle), §§ 38 bis 41.
* § 42 Abs 1, 5, 7, 8 und 9, § 42 Abs 2 Schlussteil (Original und Übersetzung).
* Ob Ausbildungen gleichwertig sind und ob Unterschiede wesentlich sind: Wertungen.
* Die Zählung der Teilzeit (Eingabe in Vollzeitmonaten) und der Stichtag der ‚vergangenen zehn Jahre‘.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 37, 42 Bgld. Heizungs- und Klimaanlagengesetz (Prüfberechtigte: Nummer, Kalibrierung, Anerkennung) | `ohne_pruefnummer`, `kalibrierung_grenzen`, `ausgleich_entfaellt`

namespace AustrianLawLean.BgldHKG.Pruefberechtigte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Erster Tag der gerechneten Gestalt des § 37.
@key 20001217/p37@LBG40029807/abs1
@nicht-modelliert 20001217/p37@LBG40029807/abs2: Führung und Veröffentlichung der Liste der Prüfberechtigten durch die Landesregierung.
@nicht-modelliert 20001217/p37@LBG40029807/abs3/satz1: Antrag auf Eintragung mit Nachweis der Kenntnisse nach § 40 und Form der Zuweisung; die zugewiesene Prüfnummer ist Eingabe.
@nicht-modelliert 20001217/p37@LBG40029807/abs3/satz3: Antrag auf Eintragung mit Nachweis der Kenntnisse nach § 40 und Form der Zuweisung; die zugewiesene Prüfnummer ist Eingabe.
@nicht-modelliert 20001217/p37@LBG40029807/abs4: Inspektion der Energieeffizienz nach § 36a (Klimaanlagen und Heizungen); nicht Gegenstand dieses Moduls.
@nicht-modelliert 20001217/p37@LBG40029807/abs5/satz1: Eintragung Prüfberechtigter anderer Bundesländer auf Antrag; der Tag der Eintragung ist Eingabe der Frist nach Satz 3.
@nicht-modelliert 20001217/p37@LBG40029807/abs5/satz2: Eintragung Prüfberechtigter anderer Bundesländer auf Antrag; der Tag der Eintragung ist Eingabe der Frist nach Satz 3.
@nicht-modelliert 20001217/p37@LBG40029807/abs6: Die Verweigerung der Eintragung ergeht mit Bescheid; Verfahrensform.
@nicht-modelliert 20001217/p37@LBG40029807/abs7/satz1: Ausstattung mit kalibrierten Geräten und Erfassung des Kalibrierdatums in der Datenbank; ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p37@LBG40029807/abs7/satz4: Ausstattung mit kalibrierten Geräten und Erfassung des Kalibrierdatums in der Datenbank; ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p37@LBG40029807/abs8: Sorgfalts- und Fortbildungspflichten für die Prüforgane (§ 40 Abs 5).
@nicht-modelliert 20001217/p37@LBG40029807/abs9: Aufsicht der Unabhängigen Kontrollstelle: Unterlagen, Anordnungen, Verständigung; Ermessen ohne Frist.
@nicht-modelliert 20001217/p42@LBG40023967/abs1: Kreis der Gleichgestellten; die Gleichstellung ist Eingabe (`gleichgestellt`).
@nicht-modelliert 20001217/p42@LBG40023967/abs2/satz1: Nachweis durch ausländische Ausbildung oder Bescheinigung und Form der Nachweise; ob die Gleichwertigkeit daraus hervorgeht, ist nicht Gegenstand. Modelliert ist nur die Berufserfahrung (Z 2).
@nicht-modelliert 20001217/p42@LBG40023967/abs2/z1: Nachweis durch ausländische Ausbildung oder Bescheinigung und Form der Nachweise; ob die Gleichwertigkeit daraus hervorgeht, ist nicht Gegenstand. Modelliert ist nur die Berufserfahrung (Z 2).
@nicht-modelliert 20001217/p42@LBG40023967/abs2/s1: Nachweis durch ausländische Ausbildung oder Bescheinigung und Form der Nachweise; ob die Gleichwertigkeit daraus hervorgeht, ist nicht Gegenstand. Modelliert ist nur die Berufserfahrung (Z 2).
@nicht-modelliert 20001217/p42@LBG40023967/abs3/satz1: Einleitung der Fristen der Z 1 und 2 und Verweis auf das AVG.
@nicht-modelliert 20001217/p42@LBG40023967/abs3/s1: Einleitung der Fristen der Z 1 und 2 und Verweis auf das AVG.
@nicht-modelliert 20001217/p42@LBG40023967/abs5: Begründung und Inhalt der Entscheidung über Ausgleichsmaßnahmen.
@nicht-modelliert 20001217/p42@LBG40023967/abs7: Anerkennung ausländischer Berufspraktika nach Art. 55a der Richtlinie 2005/36/EG; nicht modelliert.
@nicht-modelliert 20001217/p42@LBG40023967/abs8: Sprachkenntnisse und ihre Überprüfung; unbestimmte Anforderungen ohne Frist oder Schwelle.
@nicht-modelliert 20001217/p42@LBG40023967/abs9: Vorgehen bei Zweifeln an der Verlässlichkeit; nicht Gegenstand. -/
def inkraft37 : Datum := ⟨2021, 9, 29⟩

/-- Erster Tag der ersten Fassung des § 42. -/
def inkraft42 : Datum := ⟨2019, 7, 1⟩

/-- Die Gruppen nach § 37 Abs 1 Z 1 bis 5. -/
inductive Gruppe where
  | amtssachverstaendige
  | ziviltechniker
  | gewerbetreibende
  | andereBefugnis
  | benannteStelle
  deriving DecidableEq, Repr

/-- § 37 Abs 3: Ist die Ausübung gesperrt, weil keine Prüfnummer zugewiesen ist? `false` heißt nur, dass diese
Voraussetzung nicht fehlt.
@key 20001217/p37@LBG40029807/abs3/satz2 -/
def ohneNummerGesperrt (g : Gruppe) (pruefnummer : Bool) : Bool :=
  decide (g ≠ .amtssachverstaendige) && !pruefnummer

/-- § 37 Abs 5: Sind die Grundkenntnisse nach der Eintragung aus einem anderen Bundesland rechtzeitig nachgewiesen?
@key 20001217/p37@LBG40029807/abs5/satz3 -/
def grundkenntnisseRechtzeitig (eintragung nachweis : Datum) : Option Wertung :=
  if Datum.lt eintragung inkraft37 then none
  else some ((endeMitOderOhne (Datum.plusMonate eintragung 6)).rechtzeitig nachweis.toTag)

/-- § 37 Abs 7: Darf ein Messgerät am Tag `einsatz` verwendet werden, das zuletzt am Tag `kalibriert` geeicht oder
kalibriert wurde? Kalibrierung nach dem Einsatz: nein. Bis zum Jahrestag ja, danach bis zum Ende des folgenden
Kalenderjahres offen (Lesart ‚jährlich‘ als Kalenderjahr), später nein.
@key 20001217/p37@LBG40029807/abs7/satz2 -/
def kalibrierungAktuell (kalibriert einsatz : Datum) : Wertung :=
  if Datum.lt einsatz kalibriert then .nein
  else if Datum.le einsatz (Datum.plusJahre kalibriert 1) then .ja
  else if einsatz.jahr ≤ kalibriert.jahr + 1 then .offen
  else .nein

/-- § 37 Abs 7 Satz 3: Befunde mindestens drei Jahre aufbewahren. Bis zum dritten Jahrestag jedenfalls; danach gibt
das Modell `offen` (der Beginn der drei Jahre ist nicht genannt).
@key 20001217/p37@LBG40029807/abs7/satz3 -/
def befundAufbewahren (ausgestellt heute : Datum) : Wertung :=
  if Datum.le heute (Datum.plusJahre ausgestellt 3) then .ja else .offen

/-- § 42 Abs 2 Z 2: Gilt Berufserfahrung als Nachweis? Nur für Personen, die nach Abs 1 gleichgestellt sind
(`gleichgestellt`). `vollzeitmonate` zählt die letzten zehn Jahre in einem
berechtigten Staat; der Beruf darf dort nicht reglementiert sein, und die Befähigungsnachweise müssen von einer
zuständigen Behörde stammen und Vorbereitung und Gleichwertigkeit bescheinigen.
@key 20001217/p42@LBG40023967/abs2/z2 -/
def erfahrungGenuegt (gleichgestellt : Bool) (vollzeitmonate : Nat)
    (imHerkunftsstaatReglementiert vonBehoerde vorbereitet gleichwertig : Bool) : Bool :=
  gleichgestellt && decide (12 ≤ vollzeitmonate) && !imHerkunftsstaatReglementiert && vonBehoerde && vorbereitet && gleichwertig

/-- § 42 Abs 3 Z 1: Bestätigung des Einlangens unverzüglich, längstens binnen eines Monats. `unnoetig`: Wurde unnötig zugewartet?
@key 20001217/p42@LBG40023967/abs3/z1 -/
def bestaetigungRechtzeitig (einlangen bestaetigt : Datum) (unnoetig : Wertung) : Option Wertung :=
  if Datum.lt einlangen inkraft42 then none
  else some (Wertung.und ((endeMitOderOhne (Datum.plusMonate einlangen 1)).rechtzeitig bestaetigt.toTag) unnoetig.nicht)

/-- § 42 Abs 3 Z 2: Bescheid ohne unnötigen Aufschub, längstens binnen vier Monaten nach Vorliegen der vollständigen Unterlagen.
`unnoetig`: Wurde unnötig zugewartet?
@key 20001217/p42@LBG40023967/abs3/z2 -/
def bescheidRechtzeitig (vollstaendig bescheid : Datum) (unnoetig : Wertung) : Option Wertung :=
  if Datum.lt vollstaendig inkraft42 then none
  else some (Wertung.und ((endeMitOderOhne (Datum.plusMonate vollstaendig 4)).rechtzeitig bescheid.toTag) unnoetig.nicht)

/-- § 42 Abs 4: Ist eine Ausgleichsmaßnahme zu absolvieren? Bei wesentlichem Unterschied, außer er ist durch
anerkanntes lebenslanges Lernen ausgeglichen.
@key 20001217/p42@LBG40023967/abs4 -/
def ausgleichNoetig (wesentlicherUnterschied durchLernenAusgeglichen : Wertung) : Wertung :=
  Wertung.und wesentlicherUnterschied (Wertung.nicht durchLernenAusgeglichen)

/-- § 42 Abs 4: Ein Anpassungslehrgang dauert höchstens drei Jahre. -/
def lehrgangDauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 36)

/-- § 42 Abs 6: Kann die Eignungsprüfung innerhalb von sechs Monaten nach der Entscheidung abgelegt werden?
`termin` ist der früheste angebotene Termin.
@key 20001217/p42@LBG40023967/abs6 -/
def pruefungsterminRechtzeitig (entscheidung termin : Datum) : Option Wertung :=
  if Datum.lt entscheidung inkraft42 then none
  else some ((endeMitOderOhne (Datum.plusMonate entscheidung 6)).rechtzeitig termin.toTag)

/-- Ohne Prüfnummer ist jede Gruppe außer den Amtssachverständigen gesperrt. Ausgewiesen: entfaltet die Definition. -/
theorem ohne_pruefnummer (g : Gruppe) : ohneNummerGesperrt g false = true ↔ g ≠ .amtssachverstaendige := by
  cases g <;> decide

/-- Kalibriert am 15. März 2027: am 15. März 2028 in Ordnung, am 16. März 2028 und am 31. Dezember 2028 offen, ab 2029
nicht mehr. -/
theorem kalibrierung_grenzen :
    kalibrierungAktuell ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ = .ja ∧
    kalibrierungAktuell ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ = .offen ∧
    kalibrierungAktuell ⟨2027, 3, 15⟩ ⟨2028, 12, 31⟩ = .offen ∧
    kalibrierungAktuell ⟨2027, 3, 15⟩ ⟨2029, 1, 1⟩ = .nein ∧
    kalibrierungAktuell ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .nein := by decide +kernel

/-- Ist der Unterschied durch Lernen ausgeglichen, entfällt die Ausgleichsmaßnahme, wie groß er auch ist. Ausgewiesen: entfaltet die Definition. -/
theorem ausgleich_entfaellt (u : Wertung) : ausgleichNoetig u .ja = .nein := by cases u <;> decide

/- Nicht-Leerheit. -/
example : ohneNummerGesperrt .amtssachverstaendige false = false ∧ ohneNummerGesperrt .gewerbetreibende true = false := by
  decide
example : grundkenntnisseRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = some .offen := by decide +kernel
example : grundkenntnisseRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = some .ja := by decide +kernel
example : grundkenntnisseRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel
example : grundkenntnisseRechtzeitig ⟨2021, 9, 28⟩ ⟨2021, 10, 1⟩ = none := by decide +kernel
example : befundAufbewahren ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = .ja ∧ befundAufbewahren ⟨2027, 1, 4⟩ ⟨2030, 1, 5⟩ = .offen := by
  decide +kernel
example : erfahrungGenuegt true 12 false true true true = true ∧ erfahrungGenuegt true 11 false true true true = false ∧
    erfahrungGenuegt true 24 true true true true = false ∧ erfahrungGenuegt false 12 false true true true = false := by decide
example : bestaetigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ .nein = some .ja := by decide +kernel
example : bestaetigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ .offen = some .nein := by decide +kernel
example : bescheidRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 5, 4⟩ .nein = some .ja := by decide +kernel
example : bescheidRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 5, 4⟩ .offen = some .offen := by decide +kernel
example : bescheidRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 5, 5⟩ .offen = some .nein := by decide +kernel
example : bescheidRechtzeitig ⟨2019, 6, 30⟩ ⟨2019, 7, 1⟩ .nein = none := by decide +kernel
example : ausgleichNoetig .ja .nein = .ja ∧ ausgleichNoetig .nein .offen = .nein ∧ ausgleichNoetig .offen .nein = .offen := by
  decide
example : lehrgangDauerZulaessig 36 = true ∧ lehrgangDauerZulaessig 37 = false := by decide
example : pruefungsterminRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

end AustrianLawLean.BgldHKG.Pruefberechtigte
