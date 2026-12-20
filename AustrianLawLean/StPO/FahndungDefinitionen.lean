import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Fahndung: Definitionen (§ 167 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 167 (`NOR40050626`).

Das Modul rechnet, **was Personenfahndung und was Sachenfahndung im Sinn der StPO ist** (§ 167 Z 1 und 2). Die Regeln über die Anordnung und Durchführung der Fahndung, die Festnahme und die Untersuchungshaft (§ 168 ff) stehen nicht in diesem Modul.

Zitate:
* **§ 167 StPO:**
  * § 167 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 167 Z 1: „Personenfahndung … jede Maßnahme zur Ermittlung des Aufenthaltes einer Person und zur Festnahme des Beschuldigten auf Grund einer Anordnung der Staatsanwaltschaft,“
  * § 167 Z 2: „Sachenfahndung … jede Maßnahme zur Feststellung des Verbleibes einer Sache und zu ihrer Sicherstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 167: 6 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen (die Rechtssätze sind unter ‚§ 167‘ verzeichnet, betreffen aber die frühere Gliederung der StPO, in der § 167 die Vernehmung von Zeugen regelte; § 167 heißt heute Fahndung):
* RS0097632 (die Aufgabe des Zeugen besteht darin, über Beobachtungen zu berichten, nicht über Schlüsse daraus; zu § 167 in der früheren Fassung): gerechnet bei § 154 in `StPO.ZeugenAussagepflichtBefreiung.gegenstandDerAussage`, mit § 167 (Fahndung) nicht verbunden.
* RS0097629 (Suggestivfragen weder verboten noch bei Missachtung der Formvorschriften nichtig): zu §§ 167, 200 alt; heute bindet § 164 Abs 4 Satz 4 und § 161 Abs 3 Satz 1 den Vorhalt an die Erforderlichkeit (`StPO.VernehmungBeschuldigter.vorhaltFrageNachAbs4`); eine Nichtigkeitsfolge sagt der Text nicht.
* RS0097621 (Suggestivfragen nach dem Wortlaut der §§ 167 und 200 Abs 2 nicht verboten, anders als Kaptativ- und Fangfragen): zu §§ 167, 200 alt; derselbe Zusammenhang wie bei RS0097629.
* RS0097607 (Die Verletzung der Vorschriften des § 167 bzw § 252 steht nicht unter Nichtigkeitssanktion): zu § 167 alt; die Nichtigkeit einzelner Aussagen regelt heute § 166 Abs 2 (`StPO.VernehmungBeschuldigter.nichtigkeitDerAussage`).
* RS0096202 (‚förmliche Vernehmung zur Sache‘ bei Falschaussage, § 288 StGB): Strafbarkeit der Falschaussage, nicht Gegenstand dieses Moduls.
* RS0086240 (Verdachtsgründe, die eine vorläufige Verwahrung rechtfertigen, schließen eine ‚Selbstanzeige‘ aus): zu §§ 175, 177 alt, Strafrecht (tätige Reue), nicht Gegenstand dieses Moduls.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Maßnahme zur Ermittlung des Aufenthaltes einer Person und zur Festnahme des Beschuldigten‘ (§ 167 Z 1):** Das Gesetz verbindet beide Zwecke mit ‚und‘; das Modell rechnet die Definition nur, wenn beide Zwecke und die Anordnung der Staatsanwaltschaft vorliegen (kumulativ). Ob eine bloße Aufenthaltsermittlung ohne Festnahmeabsicht Personenfahndung ist, sagt der Text nicht (`nichtGeregelt`).
* **‚Feststellung des Verbleibes einer Sache und zu ihrer Sicherstellung‘ (§ 167 Z 2):** Ebenso kumulativ (Verbleib und Sicherstellung); die Anordnung der Staatsanwaltschaft nennt Z 2 nicht.

## Befunde

* **Personenfahndung und Sachenfahndung (`fahndung_beispiele`):** Personenfahndung braucht Aufenthaltsermittlung, Festnahmezweck und Anordnung der Staatsanwaltschaft; Sachenfahndung braucht Feststellung des Verbleibs und Sicherstellungszweck.

**Annahmen:** Alle Tatsachen sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 10 Mutanten, 10 gültig, 10 getötet, 0 überlebt, 0 ungültig. Kein Überlebender.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind die Maßnahmen der Fahndung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 167 StPO | `fahndung_beispiele`

namespace AustrianLawLean.StPO.FahndungDefinitionen

open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 167 Z 1: ‚Personenfahndung‘ ist jede Maßnahme zur Ermittlung des Aufenthaltes einer Person und zur Festnahme des Beschuldigten auf Grund einer Anordnung der Staatsanwaltschaft (`besteht`, wenn Aufenthaltsermittlung, Festnahmezweck und Anordnung zusammenkommen); sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p167/t1/satz1
    * @key p167/z1 -/
def istPersonenfahndung (massnahmeZurErmittlungDesAufenthalts massnahmeZurFestnahmeDesBeschuldigten aufGrundAnordnungDerStaatsanwaltschaft : Bool) : Ausgang :=
  if massnahmeZurErmittlungDesAufenthalts && massnahmeZurFestnahmeDesBeschuldigten && aufGrundAnordnungDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 167 Z 2: ‚Sachenfahndung‘ ist jede Maßnahme zur Feststellung des Verbleibes einer Sache und zu ihrer Sicherstellung (`besteht`, wenn Feststellung des Verbleibs und Sicherstellung zusammenkommen); sonst `nichtGeregelt`.
    * @key p167/z2 -/
def istSachenfahndung (massnahmeZurFeststellungDesVerbleibs massnahmeZurSicherstellung : Bool) : Ausgang :=
  if massnahmeZurFeststellungDesVerbleibs && massnahmeZurSicherstellung then .besteht else .nichtGeregelt

/-- Beispiele zu § 167: Beide Zwecke müssen zusammenkommen; bei der Personenfahndung zusätzlich die Anordnung der Staatsanwaltschaft. -/
theorem fahndung_beispiele :
    istPersonenfahndung true true true = .besteht ∧ istPersonenfahndung false true true = .nichtGeregelt ∧ istPersonenfahndung true false true = .nichtGeregelt ∧
    istPersonenfahndung true true false = .nichtGeregelt ∧
    istSachenfahndung true true = .besteht ∧ istSachenfahndung false true = .nichtGeregelt ∧ istSachenfahndung true false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.FahndungDefinitionen
