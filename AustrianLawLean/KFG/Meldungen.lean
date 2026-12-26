import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Kraftfahrgesetz 1967: was der Zulassungsbesitzer melden muss (§§ 42 Abs 1 und 1a, 43 Abs 4 lit b und Abs 6, 51 Abs 1)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. KFG § 42 (`NOR40217682`), § 43 (`NOR40277026`), § 51 (`NOR40089384`). Gesetzesnummer `10011384`.

Außerdem nur für zwei Sätze zitiert: §§ 40 (`NOR40279586`) und 40a (`NOR40277022`).

Zitate:
* **§ 42 Abs 1 Satz 1 KFG** (`NOR40217682`): „Der Zulassungsbesitzer hat der Behörde, in deren örtlichem Wirkungsbereich
  das Fahrzeug zugelassen ist, binnen einer Woche jede Änderung von Umständen anzuzeigen, durch die behördliche
  Eintragungen im Zulassungsschein berührt werden, wie insbesondere die Verlegung seines Hauptwohnsitzes, seiner
  Betriebsstätte oder seines Sitzes und des Ortes, von dem aus er über das Fahrzeug hauptsächlich verfügt, innerhalb des
  örtlichen Wirkungsbereiches derselben Behörde oder Änderungen der Genehmigungsdaten des Fahrzeuges, sofern nicht vom
  Landeshauptmann ein neuer Zulassungsschein ausgestellt worden ist.“
* **§ 42 Abs 1a Satz 1 KFG** (`NOR40217682`): „Die Verpflichtung des Abs. 1 erster Satz hinsichtlich der Anzeige einer
  Änderung des Namens oder des Hauptwohnsitzes besteht nicht, sofern die Änderung innerhalb des örtlichen
  Wirkungsbereiches derselben Behörde und im Gebiet einer Gemeinde mit derselben Behördenbezeichnung im Kennzeichen
  erfolgt; die Zulassungsbescheinigung behält in diesen Fällen ihre Gültigkeit.“
* **§ 43 Abs 4 lit b KFG** (`NOR40277026`): „er den dauernden Standort des Fahrzeuges in den örtlichen Wirkungsbereich
  einer anderen Behörde verlegt hat,“ (dann hat der Zulassungsbesitzer das Fahrzeug abzumelden).
* **§ 43 Abs 6 KFG** (`NOR40277026`): „Ist der Zulassungsbesitzer gestorben, so hat der zur Vertretung des Nachlasses
  Berufene die Behörde vom Tode des Zulassungsbesitzers zu verständigen.“
* **§ 51 Abs 1 KFG** (`NOR40089384`): „Der Lenker hat den Verlust von Kennzeichentafeln eines von ihm gelenkten
  Kraftfahrzeuges oder eines mit diesem gezogenen Anhängers unverzüglich der Behörde, in deren örtlichem Wirkungsbereich
  er sich zur Zeit der Wahrnehmung des Verlustes aufhält, oder der nächsten Dienststelle des öffentlichen
  Sicherheitsdienstes anzuzeigen.“
* **§ 40 Abs 1 Satz 2 KFG** (`NOR40279586`): „Als dauernder Standort eines Fahrzeuges gilt der Hauptwohnsitz des
  Antragstellers,“ (bei Fahrzeugen von Unternehmungen gilt anderes).
* **§ 40a Abs 5 KFG** (`NOR40277022`): „Mit der Ermächtigung werden folgende Aufgaben übertragen:“ (an die Zulassungsstellen
  der Versicherer, darunter Z 9 „Vornahme von Änderungen für die Zulassung maßgebender Umstände (§ 42 Abs. 1, § 43 Abs. 8)“
  und Z 11 „Abmeldung (§ 43 Abs. 1)“).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "KFG 1967 §42" --gericht Vwgh` (14 Treffer), `§43` (44) und `§51` (2).
Keine Entscheidung wurde für die hier gerechneten Regeln ausgewertet; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Bei privaten Fahrzeugen ist der Standort der Hauptwohnsitz (§ 40 Abs 1); Änderungen und Abmeldung nehmen
  die Zulassungsstellen der Versicherer entgegen (§ 40a Abs 5).
* Eine Namensänderung oder ein Umzug ohne Wechsel der Behörde und der Behördenbezeichnung im Kennzeichen löst keine
  Anzeige aus (`kfg_anzeige_beispiele`).
* Wechselt die Behörde, verlangt § 43 Abs 4 lit b die Abmeldung; eine Frist nennt der Absatz nicht.
* Der Tod wird von der Vertretung des Nachlasses gemeldet; eine Frist nennt Abs 6 nicht.

## Nicht modelliert

* Änderungen der Genehmigungsdaten, Motortausch (Abs 2), Ersatztafel und Überstellungsfahrten (§ 51 Abs 3).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p42/abs1/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p42/abs1a/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p42/abs1a/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p42/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p42/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs1b: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs2a: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs4/lita: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs4/litc: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs4/litd: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs4/satz1: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p51/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p51/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p51/abs4: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 Abs 1, 1a, 43 Abs 4 lit b, 6, 51 Abs 1 KFG | `kfg_anzeige_beispiele`, `abmelden_beispiele`, `kfg_verlust_frist`

namespace AustrianLawLean.KFG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- Was nach einer Änderung von Name oder Hauptwohnsitz zu tun ist. -/
inductive Folge where
  /-- Keine Anzeige nach § 42 (§ 42 Abs 1a). -/
  | keine
  /-- Änderung bei derselben Behörde anzeigen, in der Frist. -/
  | anzeigen (frist : Meldefrist)
  /-- Andere Behörde: Fahrzeug abmelden (§ 43 Abs 4 lit b nennt keine Frist). -/
  | abmelden
  deriving DecidableEq, Repr

/-- §§ 42 Abs 1 und 1a, 43 Abs 4 lit b: Änderung des Namens oder Hauptwohnsitzes. `andereBehoerde`: der dauernde Standort
    liegt nun im Bereich einer anderen Behörde; `gleicheBezeichnung`: die Gemeinde hat dieselbe Behördenbezeichnung im
    Kennzeichen (nur innerhalb derselben Behörde von Belang).
    @key p42/abs1/satz1, p42/abs1a/satz1, p43/abs4/litb -/
def aenderungsFolge (andereBehoerde gleicheBezeichnung : Bool) : Folge :=
  if andereBehoerde then .abmelden
  else if gleicheBezeichnung then .keine
  else .anzeigen (.wochen 1)

/-- § 51 Abs 1: Frist für die Anzeige des Verlusts von Kennzeichentafeln.
    @key p51/abs1 -/
def verlustFrist : Meldefrist := .unverzueglich

/-- § 43 Abs 6: Frist, in der der zur Vertretung des Nachlasses Berufene die Behörde vom Tod des Zulassungsbesitzers
    verständigt; `none`: der Absatz nennt keine.
    @key p43/abs6 -/
def todFrist : Option Meldefrist := none

theorem kfg_anzeige_beispiele :
    aenderungsFolge false false = .anzeigen (.wochen 1) ∧ aenderungsFolge false true = .keine := by decide

theorem abmelden_beispiele : aenderungsFolge true true = .abmelden ∧ aenderungsFolge true false = .abmelden := by
  decide

theorem kfg_verlust_frist : verlustFrist = .unverzueglich := by decide

/-- Befund: Für die Verständigung vom Tod des Zulassungsbesitzers nennt Abs 6 keine Frist. -/
theorem tod_ohne_frist : todFrist = none := by decide

end AustrianLawLean.KFG.Meldungen
