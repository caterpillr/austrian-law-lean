import AustrianLawLean.Grundlagen.Wertung

/-!
# Autoteile, Helme und Pannendreiecke mit Prüfzeichen (§§ 5 und 35 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 5 (`NOR40277001`), § 35 (`NOR40277019`).

* **Prüfzeichen:** Wichtige Autoteile, Motorradhelme und Pannendreiecke dürfen nur mit Genehmigungszeichen verkauft und verwendet werden. Es muss vollständig, lesbar und unverwischbar sein.
* **Auch im Internet:** Wer ein solches Teil einem größeren Kreis anbietet, verkauft es im Sinn des Gesetzes schon.
* **Ausland:** Zeichen, die Österreich nach internationalen Verträgen anerkennt, gelten wie österreichische.
* **Ausnahmen** gibt es für Teile, die nur für einzeln genehmigte oder sehr alte Fahrzeuge bestimmt sind, und für Versuche mit Bewilligung.
* **Seit wann:** Diese Fassung gilt seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze, VwGH / OGH / VfGH): `KFG 1967 §5` 8 / 0 / 1, `§35` 7 / 0 / 0, alle gelesen.

* **VwGH 2539/76, 18. 4. 1976** (`ECLI:AT:VWGH:1976:1976002539.X01`): Ein Inserat in der Zeitung ist für sich noch kein Feilbieten. Heute stellt § 5 Abs 1 das Anbieten an einen größeren Kreis ausdrücklich gleich.
* **VwGH Ra 2023/11/0041, 14. 3. 2024** (`ECLI:AT:VWGH:2024:RA2023110041.L07`): Bei Waren aus anderen EU-Staaten müssen die Behörden auch den freien Warenverkehr (Art. 36 AEUV) beachten.
* **VwGH Ra 2025/11/0156, 30. 6. 2026** (`ECLI:AT:VWGH:2026:RA2025110156.L06`): Textile Anfahrhilfen für Reifen von Pkw, Lieferwagen und Anhängern bis 3.500 kg (Klassen M1, N1, O1, O2) dürfen verkauft und verwendet werden. Dass sie nicht als Ersatz für Schneeketten anerkannt sind, verstößt nicht gegen EU-Recht.

## Zweifel

* **Welche Teile?** Das legt die Verordnung zum KFG fest (§ 26a Abs 1 lit c). Im Modell ist es eine Eingabe.
* **EU-Ware ohne Anerkennung:** Erfüllt ein Teil aus der EU die österreichischen Vorschriften nicht, kann der freie Warenverkehr trotzdem zur Anerkennung führen. Das Modell gibt `offen` an.
* **Größerer Kreis:** Ab wie vielen Personen das gilt, sagt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p5/abs2: Der Minister kann bei Verdacht prüfen lassen.
* @nicht-modelliert 10011384/p35/abs1: Verfahren der Genehmigung.
* @nicht-modelliert 10011384/p35/abs2/satz1: Die Behörde setzt das Zeichen fest.
* @nicht-modelliert 10011384/p35/abs2/satz2: Der Hersteller bringt das Zeichen an.
* @nicht-modelliert 10011384/p35/abs3: Zusätzliche Aufbauten und Sitze.
* @nicht-modelliert 10011384/p35/abs4/satz2: Verfahren der Anerkennung.
* @nicht-modelliert 10011384/p35/abs5/satz2: Meldung an die ausländische Behörde.
* @nicht-modelliert 10011384/p35/abs6: Teile, die nur für den Export bestimmt sind.
* @nicht-modelliert 10011384/p35/abs7: Muster für die Prüfung.
* @nicht-modelliert 10011384/p35/abs7a: Aufbewahren gekennzeichneter Muster.
* @nicht-modelliert 10011384/p35/abs8: Prüfung verdächtiger Teile.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 35 KFG: Autoteile, Helme und Pannendreiecke nur mit Prüfzeichen verkaufen und verwenden, Anerkennung ausländischer Genehmigungen | `teile_pruefzeichen`, `teile_ausnahmen`, `teile_anbieten`, `teile_anerkennung`

namespace AustrianLawLean.KFG.Fahrzeugteile

open Grundlagen.Wertung (Wertung)

/-! ### Genehmigung einer Type -/

/-- Woher die Genehmigung der Type stammt. -/
inductive Genehmigung where
  /-- In Österreich genehmigt. -/
  | oesterreich
  /-- Im Ausland genehmigt und auf Antrag vom Minister anerkannt. -/
  | anerkannt
  /-- Im Ausland genehmigt und nach internationalen Vereinbarungen anzuerkennen (zum Beispiel ein ECE-Zeichen). -/
  | vereinbarung
  /-- Keine oder eine nicht anerkannte. -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 5 Abs 1 lit a, 35 Abs 5 Satz 1: Zählt die Genehmigung in Österreich?
    * @key 10011384/p5/abs1/lita
    * @key 10011384/p35/abs5/satz1 -/
def genehmigungZaehlt (g : Genehmigung) : Bool := g != .keine

/-- § 35 Abs 4 Satz 1: Ist die ausländische Genehmigung anzuerkennen? Wenn die Type den österreichischen Vorschriften entspricht und das Verfahren gleichwertig war. Fehlt eines bei einer Ware aus der EU, bleibt es offen (siehe Zweifel).
    * @key 10011384/p35/abs4/satz1 -/
def anzuerkennen (entsprichtVorschriften verfahrenGleichwertig : Wertung) (ausEU : Bool) : Wertung :=
  match Wertung.und entsprichtVorschriften verfahrenGleichwertig with
  | .nein => if ausEU then .offen else .nein
  | w => w

/-- § 35 Abs 2 Satz 3: Darf man dieses Zeichen verwenden, wenn es mit einem Genehmigungszeichen verwechselt werden kann?
    * @key 10011384/p35/abs2/satz3 -/
def zeichenErlaubt (verwechselbar : Bool) : Bool := !verwechselbar

/-! ### Verkaufen und verwenden -/

/-- Gegenstand. -/
inductive Ding where
  /-- Teil oder Ausrüstung. `pruefpflichtig`: Die Verordnung verlangt eine eigene Prüfung. -/
  | teil (pruefpflichtig : Bool)
  | sturzhelm
  /-- Pannendreieck oder andere Warneinrichtung. -/
  | warneinrichtung
  deriving DecidableEq, Repr

/-- Bestimmung oder Bewilligung, die ein Teil ohne Zeichen erlaubt. -/
inductive Ausnahme where
  | keine
  /-- Abs 3 lit a: nur für einzeln genehmigte Fahrzeuge bestimmt. -/
  | nurEinzelnGenehmigte
  /-- Abs 3 lit b: nur für Fahrzeuge, deren Type vor der Genehmigungspflicht genehmigt wurde. -/
  | nurAlteTypen
  /-- Abs 5: Der Landeshauptmann hat die Verwendung zur Erprobung bewilligt. -/
  | erprobung
  deriving DecidableEq, Repr

/-- Was man damit tut. -/
inductive Nutzung where
  | verkaufen
  | verwenden
  deriving DecidableEq, Repr

/-- § 5 Abs 3 und 5: Greift eine Ausnahme? Nur für Teile und Ausrüstung, nicht für Helme und Pannendreiecke. Die Bewilligung zur Erprobung erlaubt nur das Verwenden.
    * @key 10011384/p5/abs3
    * @key 10011384/p5/abs5 -/
def ausnahmeGreift (d : Ding) (a : Ausnahme) (n : Nutzung) : Bool :=
  match d, a with
  | .teil _, .nurEinzelnGenehmigte | .teil _, .nurAlteTypen => true
  | .teil _, .erprobung => n == .verwenden
  | _, _ => false

/-- § 5 Abs 1: Darf man das verkaufen oder verwenden? `entspricht`: Es erfüllt die Vorschriften. `zeichenLesbar`: Das Genehmigungszeichen ist vollständig, lesbar und unverwischbar. Beim Pannendreieck zählt das Mitführen als Verwenden.
    * @key 10011384/p5/abs1/satz1
    * @key 10011384/p5/abs1/litb
    * @key 10011384/p5/abs1/litc
    * @key 10011384/p5/abs1/s1/satz1 -/
def erlaubt (d : Ding) (n : Nutzung) (g : Genehmigung) (entspricht zeichenLesbar : Bool) (a : Ausnahme) : Bool := d == .teil false || (genehmigungZaehlt g && entspricht && zeichenLesbar) || ausnahmeGreift d a n

/-- Form des Angebots. -/
inductive Angebot where
  /-- Zum Verkauf bereitgehalten, zum Beispiel im Geschäft. -/
  | imGeschaeft
  /-- An einen größeren Kreis, zum Beispiel ein Inserat im Internet. -/
  | groessererKreis
  /-- An eine einzelne Person. -/
  | einzelnePerson
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Schlussteil Satz 2: Zählt das Angebot als Verkaufen (Feilbieten)? Beim Angebot an eine einzelne Person sagt der Satz nichts.
    * @key 10011384/p5/abs1/s1/satz2 -/
def giltAlsFeilbieten : Angebot → Wertung
  | .imGeschaeft | .groessererKreis => .ja
  | .einzelnePerson => .offen

/-! ### Sätze -/

/-- **Prüfzeichen:** Ein Motorradhelm ohne lesbares Zeichen darf weder verkauft noch verwendet werden. Mit einem international anerkannten Zeichen ist er erlaubt. -/
theorem teile_pruefzeichen :
    erlaubt .sturzhelm .verwenden .vereinbarung true true .keine = true ∧ erlaubt .sturzhelm .verkaufen .vereinbarung true false .keine = false ∧ erlaubt .sturzhelm .verwenden .vereinbarung true false .keine = false ∧ erlaubt .warneinrichtung .verwenden .keine true true .keine = false ∧ erlaubt .warneinrichtung .verwenden .oesterreich false true .keine = false ∧ erlaubt (.teil true) .verkaufen .anerkannt true true .keine = true ∧
    erlaubt (.teil true) .verkaufen .keine true true .keine = false ∧ erlaubt (.teil false) .verkaufen .keine false false .keine = true := by decide

/-- **Ausnahmen:** für Teile alter oder einzeln genehmigter Fahrzeuge. Zur Erprobung darf man verwenden, aber nicht verkaufen. Für Helme gilt keine davon. -/
theorem teile_ausnahmen :
    erlaubt (.teil true) .verkaufen .keine true false .nurAlteTypen = true ∧ erlaubt (.teil true) .verkaufen .keine true false .nurEinzelnGenehmigte = true ∧ erlaubt (.teil true) .verwenden .keine true false .erprobung = true ∧ erlaubt (.teil true) .verkaufen .keine true false .erprobung = false ∧ erlaubt .sturzhelm .verwenden .keine true false .nurAlteTypen = false ∧ erlaubt .sturzhelm .verwenden .keine true false .erprobung = false := by decide

/-- **Inserat im Internet:** Es zählt wie ein Verkauf im Geschäft. -/
theorem teile_anbieten : giltAlsFeilbieten .groessererKreis = .ja ∧ giltAlsFeilbieten .imGeschaeft = .ja ∧ giltAlsFeilbieten .einzelnePerson = .offen := by decide

/-- **Ausländische Genehmigung:** Sie wird anerkannt, wenn Vorschriften und Verfahren passen. Sonst nicht, bei Waren aus der EU bleibt es offen. -/
theorem teile_anerkennung :
    anzuerkennen .ja .ja false = .ja ∧ anzuerkennen .nein .ja false = .nein ∧ anzuerkennen .ja .nein false = .nein ∧ anzuerkennen .nein .ja true = .offen ∧ anzuerkennen .offen .ja false = .offen ∧ zeichenErlaubt true = false ∧ zeichenErlaubt false = true := by decide

end AustrianLawLean.KFG.Fahrzeugteile
