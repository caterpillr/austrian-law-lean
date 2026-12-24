import AustrianLawLean.Grundlagen.Wertung

/-!
# Kosten, Bekanntgabe, Unberührtes und Vollziehung (§§ 40h, 41, 46, 47 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 40h (`NOR40245881`), § 41 (`NOR40116657`), § 46 (`NOR12035224`), § 47 (`NOR40245884`).

Zitate:
* **§ 40h UbG:** „Die Kosten des gerichtlichen Verfahrens trägt der Bund.“
* **§ 41 UbG:** „Der ärztliche Leiter einer Krankenanstalt, für die die Bestimmungen dieses Bundesgesetzes gelten (§ 2), hat dies dem Vorsteher des Bezirksgerichts, in dessen Sprengel die psychiatrische Abteilung liegt, unverzüglich bekanntzugeben.“
* **§ 46 UbG:** „Unberührt bleiben insbesondere“ Z 1: „die Vorschriften über die Zulässigkeit von Zwangsmaßnahmen aus Gründen der öffentlichen Sicherheit oder der Strafverfolgung,“ Z 2: „die strafrechtlichen Vorschriften über die mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen bei geistig abnormen und entwöhnungsbedürftigen Rechtsbrechern und“ Z 3: „die Vorschriften über den Vollzug der Freiheitsstrafe und der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm „UbG §46“:

* **OGH RS0110008** (`ECLI:AT:OGH0002:1998:RS0110008`, zur alten Bezeichnung): »Wird ein nach § 21 Abs 2 StGB verurteilter abnormer Rechtsbrecher in eine öffentliche Krankenanstalt für Psychiatrie oder eine psychiatrische Abteilung eines öffentlichen allgemeinen Krankenhauses überstellt, ist das Unterbringungsgericht zur Führung des Unterbringungsverfahrens mit den in § 71 StVG genannten Einschränkungen zuständig.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 46 nennt Maßnahmen „bei geistig abnormen und entwöhnungsbedürftigen Rechtsbrechern“.** Das StGB verwendet heute andere Bezeichnungen (§ 21 StGB: ‚forensisch-therapeutisches Zentrum‘).
* **§ 47 Abs 1 Z 4** nennt §§ 40h und 43 nur beim Einvernehmen mit dem Bundesminister für Finanzen, nicht in der Aufzählung der Ressorts.

## Befunde

* **§ 46 ist nicht abschließend** (`ubgSchluss_nicht_abschliessend`): „insbesondere“; was nicht genannt ist, ist offen, nicht berührt.

## Nicht modelliert

* § 40h, § 41 (einmalige Organisationspflicht) und § 47 (Vollziehung, Verweise auf die jeweils letzte Fassung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 UbG (unberührte Vorschriften) | `ubgSchluss_drei_gruppen`, `ubgSchluss_nicht_abschliessend`

namespace AustrianLawLean.UbG.Schlussbestimmungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Art einer anderen Vorschrift. -/
inductive Vorschrift where
  /-- § 46 Z 1: Zwangsmaßnahmen aus Gründen der öffentlichen Sicherheit oder der Strafverfolgung. -/
  | zwangsmassnahmeSicherheitOderStrafverfolgung
  /-- Z 2: vorbeugende Maßnahmen mit Freiheitsentziehung nach Strafrecht. -/
  | strafrechtlicheVorbeugendeMassnahme
  /-- Z 3: Vollzug der Freiheitsstrafe und der vorbeugenden Maßnahmen. -/
  | vollzug
  /-- Eine andere Vorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- § 46: Bleibt die Vorschrift unberührt? `.offen` für nicht genannte: „insbesondere“.

    @key 10002936/p46/t1/satz1
    @key 10002936/p46/z1
    @key 10002936/p46/z2
    @key 10002936/p46/z3 -/
def unberuehrt : Vorschrift → Wertung
  | .andere => .offen
  | _ => .ja

/-- § 46 Z 1 bis 3. -/
theorem ubgSchluss_drei_gruppen :
    unberuehrt .zwangsmassnahmeSicherheitOderStrafverfolgung = .ja ∧ unberuehrt .strafrechtlicheVorbeugendeMassnahme = .ja ∧ unberuehrt .vollzug = .ja := by
  decide

/-- § 46: Für nicht genannte Vorschriften ist nichts entschieden. -/
theorem ubgSchluss_nicht_abschliessend : unberuehrt .andere = .offen := by
  decide

/- @nicht-modelliert 10002936/p40h/t1: Kostentragung ohne weiteres Merkmal
   @nicht-modelliert 10002936/p41/t1: einmalige Organisationspflicht des ärztlichen Leiters
   @nicht-modelliert 10002936/p47/abs1/satz1: Vollziehung
   @nicht-modelliert 10002936/p47/abs1/z1: Vollziehung
   @nicht-modelliert 10002936/p47/abs1/z2: Vollziehung
   @nicht-modelliert 10002936/p47/abs1/z3: Vollziehung
   @nicht-modelliert 10002936/p47/abs1/z4: Vollziehung
   @nicht-modelliert 10002936/p47/abs2: Verweisregel auf die jeweils letzte Fassung -/

end AustrianLawLean.UbG.Schlussbestimmungen
