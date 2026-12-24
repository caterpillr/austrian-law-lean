import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Welches Gericht für das Insolvenzverfahren zuständig ist (§§ 63 bis 65 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 63 (`NOR40236927`), § 63a (`NOR40193980`), § 64 (`NOR40118446`), § 65 (`NOR40236928`).

* **§ 63 Abs 1:** Zuständig ist der Gerichtshof erster Instanz, „in dessen Sprengel der Schuldner im Zeitpunkt der Antragstellung sein Unternehmen betreibt oder mangels eines solchen seinen gewöhnlichen Aufenthalt hat“.
* **§ 63 Abs 2:** Gibt es beides im Inland nicht, zählt der Sprengel, in dem „sich eine Niederlassung, mangels einer solchen Vermögen des Schuldners befindet“.
* **§ 63 Abs 3:** „Sind mehrere Gerichte zuständig, so entscheidet das Zuvorkommen mit der Eröffnung des Insolvenzverfahrens.“
* **§ 63a:** Das Insolvenzgericht ist für Klagen, „die unmittelbar aus dem Insolvenzverfahren hervorgehen und in engem Zusammenhang damit stehen, sowie für andere zivil- oder unternehmensrechtliche Klagen, die mit jenen im Zusammenhang stehen, ausschließlich zuständig“. „Dies gilt nicht, wenn der Insolvenzverwalter in einen anhängigen Rechtsstreit eintritt.“
* **§ 64:** „Das Handelsgericht Wien ist Insolvenzgericht für den Bereich des Landesgerichts für Zivilrechtssachen Wien.“
* **§ 65:** Für das Verfahren über das Privatvermögen eines unbeschränkt haftenden Gesellschafters ist das Gericht zuständig, „bei dem das Verfahren im Gesellschaftsinsolvenzverfahren anhängig ist“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 63 9/14, § 63a 0/0, § 64 0/1, § 65 1/2; VwGH: § 63 0/0; VfGH: § 63 0/0; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0112594** (zur KO, 1999): Der Ort der Leitung des Unternehmens braucht eine »von der Betriebsgröße abhängigen Mindestausstattung«.
* **OGH RS0102776** (zuletzt 2014): Der gewöhnliche Aufenthalt setzt »dauerhafte, nicht nur vorübergehende Beziehungen zwischen einer Person und ihrem Aufenthalt voraus«.
* **OGH RS0051651** (zur KO, zuletzt 2022): Maßgeblich ist der Zeitpunkt »der Beschlußfassung über den Eröffnungsantrag«.
* **OGH RS0130839** (2016): Maßgeblich ist »der Zeitpunkt der Antragstellung«.
* **OGH RS0114074** (zuletzt 2016): Ein rechtskräftiger Beschluss über die örtliche Unzuständigkeit hindert deren Überprüfung bei einem negativen Kompetenzkonflikt nicht.
* **OGH RS0143788** (2026): Für Ansprüche eines Gläubigers gegen das Organ der Schuldnerin wegen Insolvenzverschleppung ist die Zuständigkeit nach Art 6 Abs 1 EuInsVO 2015 »zu verneinen«.
* **OLG Linz RL0000137** (2013): Wer nur unbeschränkt haftender Gesellschafter ist, betreibt deshalb kein Unternehmen; zuständig ist das Bezirksgericht, »sofern kein Fall des § 65 IO vorliegt«.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP: Die Antragstellung ist der Zeitpunkt, ‚zu dem der Antrag auf Eröffnung des Insolvenzverfahrens bei Gericht einlangt‘. Eine Klage ist nach § 63a insolvenznah, wenn der Anspruch seinen Ursprung im Insolvenzrecht hat; ein Zusammenhang besteht, wenn ‚eine gemeinsame Verhandlung und Entscheidung zweckmäßig ist‘.

## Befunde

* **Privatpersonen ohne Unternehmen gehen zum Bezirksgericht,** nicht zum Landesgericht (`io_gericht_art`).
* **Ein Umzug nach dem Antrag ändert nichts** (`io_zustaendigkeit_stichtag`).
* **Haftet der Gesellschafter einer insolventen OG,** folgt sein Verfahren dem der Gesellschaft, auch wenn sonst das Bezirksgericht zuständig wäre (`io_gericht_art`).

## Auslegung

* **§ 65 geht § 182 vor:** Der Wortlaut nennt „das Gericht“ des Gesellschaftsverfahrens; ebenso der Vorbehalt in RL0000137.
* **RS0143788** betrifft die internationale Zuständigkeit. § 63a hat denselben Wortlaut wie Art 6 Abs 1 EuInsVO; der Rechtssatz gilt für § 63a daher nur als Hinweis. Ob eine Klage insolvenznah ist, bleibt Eingabe.

## Zeitlicher Bereich

* § 63 Abs 1 mit dem Zeitpunkt der Antragstellung gilt für Anträge, die nach dem 15. Juli 2017 bei Gericht einlangen (§ 278 Abs 2, `NOR40194075`). Die Fassung davor (`NOR40117927`) nannte keinen Zeitpunkt, und die Rechtsprechung war uneinheitlich (RS0051651, RS0130839): `massgeblicherTag` gibt dann `none`.
* § 63a gilt für Klagen, die nach dem 25. Juni 2017 eingebracht werden (§ 278 Abs 3). Davor gab es keine solche Regel.

## Nicht modelliert

* Internationale Zuständigkeit (EuInsVO, §§ 217 ff), Überweisung bei Unzuständigkeit (§ 182 Abs 2), Anfechtungsklagen (`IO.Anfechtungsanspruch`), Konzern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63, 63a, 64, 65 IO (Zuständigkeit des Insolvenzgerichts, Klagen aus dem Insolvenzverfahren, Gesellschafter), OGH RS0051651, RS0130839 | `io_zustaendigkeit_reihenfolge`, `io_zustaendigkeit_stichtag`, `io_gericht_art`, `io_zuvorkommen`, `io_insolvenznahe_klage`

namespace AustrianLawLean.IO.Insolvenzgericht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (oder)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Ort (§ 63) -/

/-- Woran die örtliche Zuständigkeit anknüpft. -/
inductive Anknuepfung where
  /-- Ort, an dem der Schuldner sein Unternehmen betreibt. -/
  | unternehmen
  /-- Gewöhnlicher Aufenthalt. -/
  | aufenthalt
  /-- Eine Niederlassung im Inland. -/
  | niederlassung
  /-- Vermögen im Inland. -/
  | vermoegen
  deriving DecidableEq, Repr

/-- Die Sprengel, in denen der Schuldner am maßgeblichen Tag etwas hat; `σ` steht für die Sprengel, eine leere Liste heißt: nicht im Inland. -/
structure Orte (σ : Type) where
  /-- Sprengel mit einem Unternehmen. -/
  unternehmen : List σ
  /-- Sprengel mit gewöhnlichem Aufenthalt. -/
  aufenthalt : List σ
  /-- Sprengel mit einer Niederlassung. -/
  niederlassung : List σ
  /-- Sprengel mit Vermögen. -/
  vermoegen : List σ

/-- § 63 Abs 1 und 2: Anknüpfung und zuständige Sprengel; `none`, wenn es im Inland nichts gibt.
    * @key p63/abs1
    * @key p63/abs2 -/
def zustaendig {σ : Type} (o : Orte σ) : Option (Anknuepfung × List σ) :=
  if !o.unternehmen.isEmpty then some (.unternehmen, o.unternehmen)
  else if !o.aufenthalt.isEmpty then some (.aufenthalt, o.aufenthalt)
  else if !o.niederlassung.isEmpty then some (.niederlassung, o.niederlassung)
  else if !o.vermoegen.isEmpty then some (.vermoegen, o.vermoegen)
  else none

/-- Wohnung in Linz, Betrieb in Wels: Wels zählt. Ohne Betrieb zählt Linz. Wer im Ausland lebt, hat das Gericht am Ort der Niederlassung, sonst am Ort des Vermögens. -/
theorem io_zustaendigkeit_reihenfolge :
    zustaendig ⟨["Wels"], ["Linz"], [], ["Graz"]⟩ = some (.unternehmen, ["Wels"]) ∧ zustaendig ⟨[], ["Linz"], [], ["Graz"]⟩ = some (.aufenthalt, ["Linz"]) ∧
    zustaendig ⟨[], [], ["Salzburg"], ["Graz"]⟩ = some (.niederlassung, ["Salzburg"]) ∧ zustaendig ⟨[], [], [], ["Graz"]⟩ = some (.vermoegen, ["Graz"]) ∧ zustaendig (σ := String) ⟨[], [], [], []⟩ = none := by
  decide

/-- § 63 Abs 1 und § 278 Abs 2: Tag, dessen Verhältnisse zählen, nämlich der Tag, an dem der Antrag bei Gericht einlangt; `none` für Anträge bis 15. Juli 2017.
    * @key p63/abs1 -/
def massgeblicherTag (antragLangtEin : Datum) : Option Datum := if Datum.le antragLangtEin ⟨2017, 7, 15⟩ then none else some antragLangtEin

/-- Ab 16. Juli 2017 zählt der Antrag. -/
theorem io_zustaendigkeit_stichtag : massgeblicherTag ⟨2026, 11, 2⟩ = some ⟨2026, 11, 2⟩ ∧ massgeblicherTag ⟨2017, 7, 16⟩ = some ⟨2017, 7, 16⟩ ∧ massgeblicherTag ⟨2017, 7, 15⟩ = none := by
  decide

/-- § 63 Abs 3: Von mehreren zuständigen Gerichten entscheidet jenes, das zuerst eröffnet hat. Eingabe: Gerichte mit dem Zeitpunkt der Eröffnung als Zahl (kleiner heißt früher). Stehen mehrere im Ergebnis, haben sie gleichzeitig eröffnet; dafür hat § 63 Abs 3 keine Regel.
    * @key p63/abs3 -/
def zuvorgekommen {σ : Type} (l : List (σ × Nat)) : List σ := (l.filter fun g => l.all fun h => decide (g.2 ≤ h.2)).map (·.1)

/-- Linz war früher; die Reihenfolge der Liste ist gleichgültig. Bei gleichem Zeitpunkt bleiben beide. -/
theorem io_zuvorkommen : zuvorgekommen [("Wels", 5), ("Linz", 3)] = ["Linz"] ∧ zuvorgekommen [("Linz", 3), ("Wels", 5)] = ["Linz"] ∧ zuvorgekommen [("Linz", 3), ("Wels", 3)] = ["Linz", "Wels"] := by
  decide

/-! ## Art des Gerichts (§§ 63, 64, 65) -/

/-- Das Insolvenzgericht nach seiner Art. -/
inductive Gericht where
  /-- Landesgericht. -/
  | landesgericht
  /-- Handelsgericht Wien (§ 64). -/
  | handelsgerichtWien
  /-- Bezirksgericht (§ 182), im Schuldenregulierungsverfahren. -/
  | bezirksgericht
  /-- Das Gericht, bei dem das Verfahren der Gesellschaft läuft (§ 65). -/
  | gerichtDerGesellschaft
  deriving DecidableEq, Repr

/-- §§ 63, 64, 65: Welche Art Gericht ist zuständig? `gesellschaftInsolvent`: Der Schuldner haftet unbeschränkt für eine eingetragene Personengesellschaft, deren Verfahren zugleich eröffnet wird oder schon läuft. `unternehmen`: Er betreibt bei der Antragstellung ein Unternehmen. `wien`: Der Ort liegt im Sprengel des Landesgerichts für Zivilrechtssachen Wien.
    * @key p63/abs1
    * @key p64/t1
    * @key p65/t1 -/
def gericht (gesellschaftInsolvent unternehmen wien : Bool) : Gericht :=
  if gesellschaftInsolvent then .gerichtDerGesellschaft else if !unternehmen then .bezirksgericht else if wien then .handelsgerichtWien else .landesgericht

/-- Betrieb in Linz, Betrieb in Wien, Privatperson, Gesellschafterin einer insolventen OG. -/
theorem io_gericht_art : gericht false true false = .landesgericht ∧ gericht false true true = .handelsgerichtWien ∧ gericht false false true = .bezirksgericht ∧ gericht true false false = .gerichtDerGesellschaft ∧ gericht true true true = .gerichtDerGesellschaft := by
  decide

/-! ## Klagen aus dem Insolvenzverfahren (§ 63a) -/

/-- § 63a: Ist für die Klage nur das Insolvenzgericht zuständig? `insolvenznah`: Sie geht unmittelbar aus dem Verfahren hervor und hängt eng damit zusammen. `imZusammenhang`: Sie ist eine zivil- oder unternehmensrechtliche Klage, die mit einer solchen zusammenhängt. `eintritt`: Der Verwalter tritt in einen anhängigen Rechtsstreit ein.
    * @key p63a/t1/satz1
    * @key p63a/t1/satz2 -/
def klage (eingebracht : Datum) (insolvenznah imZusammenhang : Wertung) (eintritt : Bool) : Ausgang :=
  if Datum.le eingebracht ⟨2017, 6, 25⟩ || eintritt then .nichtGeregelt else folgeWenn (insolvenznah.oder imZusammenhang)

/-- Neue Klage, Eintritt, keine Nähe zur Insolvenz, und die Grenztage 2017. -/
theorem io_insolvenznahe_klage :
    klage ⟨2026, 12, 1⟩ .ja .nein false = .besteht ∧ klage ⟨2026, 12, 1⟩ .nein .ja false = .besteht ∧ klage ⟨2026, 12, 1⟩ .ja .nein true = .nichtGeregelt ∧ klage ⟨2026, 12, 1⟩ .nein .nein false = .nichtGeregelt ∧ klage ⟨2026, 12, 1⟩ .offen .nein false = .offen ∧
    klage ⟨2017, 6, 26⟩ .ja .nein false = .besteht ∧ klage ⟨2017, 6, 25⟩ .ja .nein false = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Insolvenzgericht
