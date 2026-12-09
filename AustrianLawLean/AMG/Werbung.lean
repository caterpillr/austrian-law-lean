/-!
# Arzneimittelwerbung: wofür geworben werden darf, Laienwerbung (§§ 50a, 51 AMG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer 10010441): § 50a (`NOR40256824`), § 51 (`NOR40071254`). Eine Abfrage der
Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Strafe für unzulässige Werbung steht in § 84 Abs 1 Z 19
(`AMG.Strafen`).

Zitate:
* **§ 50a Abs 1 AMG:** „Werbung für Arzneimittel darf nur für 1. zugelassene Arzneispezialitäten, 2. registrierte traditionelle pflanzliche und registrierte apothekeneigene Arzneispezialitäten,
  3. registrierte homöopathische Arzneispezialitäten, 4. Arzneispezialitäten, für die eine Genehmigung zum Vertrieb im Parallelimport erteilt wurde, und 5. Arzneispezialitäten gemäß § 7 Abs. 2
  betrieben werden.“
* **§ 51 Abs 1 AMG:** „Laienwerbung darf nicht für 1. Arzneispezialitäten, die der Rezeptpflicht unterliegen, 2. Arzneispezialitäten, die nicht der Rezeptpflicht unterliegen, deren Name aber das
  gleiche Phantasiewort oder den gleichen wissenschaftlich üblichen Ausdruck wie der Name eines verschreibungspflichtigen Arzneimittels enthält, und 3. registrierte homöopathische
  Arzneispezialitäten, betrieben werden.“
* **§ 51 Abs 2 AMG:** „Das Verbot nach Abs. 1 Z 1 gilt nicht für von Gebietskörperschaften durchgeführte oder unterstützte Impfkampagnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AMG §51" --gericht Vwgh` (1 Treffer, 9. Dezember 2026). Der Treffer betrifft nicht die Frage, für welche Arzneispezialitäten Laienwerbung verboten ist; eine Rechtsprechung zu § 50a wurde nicht gefunden. Der
Begriff „Laienwerbung“ ist in § 50 Abs 1 geregelt (Werbung an Personen, die nicht zur Verschreibung oder Abgabe berechtigt sind) und im Modell ein Parameter der Zielgruppe.

## Annahmen (Lesart)

* **Rezeptpflichtig:** Ob die Arzneispezialität der Rezeptpflicht unterliegt, folgt aus dem Rezeptpflichtgesetz und den Verordnungen darauf (`AMG.Rezeptpflicht`); das Modell nimmt das Ergebnis als Parameter. Ebenso ob ein Name „das gleiche
  Phantasiewort oder den gleichen wissenschaftlich üblichen Ausdruck“ wie der eines verschreibungspflichtigen Arzneimittels enthält (Parameter `namensgleich`).
* **Impfkampagnen:** Die Ausnahme in Abs 2 nimmt nur das Verbot der Z 1 aus; sie hebt weder Z 2 noch Z 3 noch das Erfordernis des § 50a Abs 1 auf (Wortlaut „Das Verbot nach Abs. 1 Z 1“).
* **Fachkreise:** Für Werbung an Fachkreise gelten §§ 54 und 55 mit eigenen Regeln; das Modell prüft dort nur § 50a Abs 1 und entscheidet sonst nicht (Ergebnis `fachwerbungNichtGeprueft`).

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`rezeptpflichtig_nie_an_laien`, `ohne_status_keine_werbung`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Rezeptpflichtiges nie an Laien (`rezeptpflichtig_nie_an_laien`):** Für eine rezeptpflichtige Arzneispezialität ist Laienwerbung unzulässig, außer in einer Impfkampagne einer Gebietskörperschaft, die weiter den übrigen Regeln unterliegt.
* **Ohne Status keine Werbung (`ohne_status_keine_werbung`):** Für Arzneispezialitäten, die keinen der fünf Status des § 50a Abs 1 haben, ist jede Werbung unzulässig, auch Fachwerbung.
* **Die Impfkampagne ist eine enge Ausnahme (`impfkampagne_nur_fuer_rezeptpflicht`):** Sie ändert nur das Ergebnis der Z 1; ist die Spezialität auch homöopathisch registriert (Z 3), bleibt die Laienwerbung verboten.

## Nicht modelliert

* Der Begriff der Werbung (§ 50 Abs 1), Gestaltung und Inhalt der Werbung (§§ 50a Abs 2 bis 5, 52, 53), Fachwerbung im Einzelnen (§§ 54, 55), Verkaufsförderung und Zuwendungen an Verschreibende und Abgebende (§§ 55a, 55b),
  der Informationsbeauftragte (§ 56), die Kontrolle durch das Bundesamt (§ 56a), die Unterlassungsklage (§ 85a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AMG.Werbung

/-- Der Status der beworbenen Arzneispezialität nach § 50a Abs 1. -/
inductive Status where
  /-- Z 1: zugelassen. -/
  | zugelassen
  /-- Z 2: registrierte traditionelle pflanzliche oder registrierte apothekeneigene Arzneispezialität. -/
  | registriertPflanzlichOderApothekeneigen
  /-- Z 3: registrierte homöopathische Arzneispezialität. -/
  | registriertHomoeopathisch
  /-- Z 4: Genehmigung zum Vertrieb im Parallelimport erteilt. -/
  | parallelimportGenehmigt
  /-- Z 5: Arzneispezialität nach § 7 Abs 2 (Apothekenherstellung). -/
  | apothekenherstellung
  /-- Keiner der fünf Status. -/
  | keinStatus
  deriving DecidableEq, Repr

/-- An wen sich die Werbung richtet. -/
inductive Zielgruppe where
  /-- Laienwerbung (Personen, die nicht zur Verschreibung oder Abgabe berechtigt sind). -/
  | laien
  /-- Werbung an die zur Anwendung, Verschreibung oder Abgabe berechtigten Personen (Fachwerbung). -/
  | fachkreise
  deriving DecidableEq, Repr

/-- Die Arzneispezialität, soweit sie für §§ 50a und 51 zählt. -/
structure Spezialitaet where
  /-- Status nach § 50a Abs 1. -/
  status : Status
  /-- Unterliegt der Rezeptpflicht (Parameter, siehe Dateikopf). -/
  rezeptpflichtig : Bool
  /-- Der Name enthält das gleiche Phantasiewort oder den gleichen wissenschaftlich üblichen Ausdruck wie der Name eines verschreibungspflichtigen Arzneimittels (§ 51 Abs 1 Z 2). -/
  namensgleichMitRezeptpflichtigem : Bool

/-- Ergebnis der Prüfung einer Werbung nach §§ 50a und 51. -/
inductive Werbeergebnis where
  /-- Zulässig nach diesen beiden Paragraphen (Laienwerbung). -/
  | zulaessig
  /-- § 50a Abs 1: Kein Status; Werbung ist unzulässig. -/
  | unzulaessigOhneStatus
  /-- § 51 Abs 1 Z 1: rezeptpflichtig, Laienwerbung unzulässig. -/
  | unzulaessigRezeptpflichtigAnLaien
  /-- § 51 Abs 1 Z 2: Name gleich dem eines verschreibungspflichtigen Arzneimittels, Laienwerbung unzulässig. -/
  | unzulaessigNamensgleichAnLaien
  /-- § 51 Abs 1 Z 3: registrierte homöopathische Arzneispezialität, Laienwerbung unzulässig. -/
  | unzulaessigHomoeopathischAnLaien
  /-- Fachwerbung: § 50a Abs 1 ist erfüllt; die Regeln für Fachwerbung (§§ 54, 55) sind nicht modelliert. -/
  | fachwerbungNichtGeprueft
  deriving DecidableEq, Repr

/-- § 50a Abs 1 und § 51 Abs 1 und 2: Darf für die Arzneispezialität bei dieser Zielgruppe geworben werden? `impfkampagne`: Die Werbung gehört zu einer von einer Gebietskörperschaft durchgeführten
    oder unterstützten Impfkampagne (§ 51 Abs 2). -/
def pruefeWerbung (s : Spezialitaet) (z : Zielgruppe) (impfkampagne : Bool) : Werbeergebnis :=
  if s.status = .keinStatus then .unzulaessigOhneStatus
  else match z with
    | .fachkreise => .fachwerbungNichtGeprueft
    | .laien =>
        if s.rezeptpflichtig && !impfkampagne then .unzulaessigRezeptpflichtigAnLaien
        else if s.namensgleichMitRezeptpflichtigem && !s.rezeptpflichtig then .unzulaessigNamensgleichAnLaien
        else if s.status = .registriertHomoeopathisch then .unzulaessigHomoeopathischAnLaien
        else .zulaessig

/-- Befund: Für eine rezeptpflichtige Arzneispezialität mit Status ist Laienwerbung außerhalb einer Impfkampagne nie zulässig. (ausgewiesen: entfaltet die Definition) -/
theorem rezeptpflichtig_nie_an_laien (s : Spezialitaet) (h : s.rezeptpflichtig = true) (hs : s.status ≠ .keinStatus) :
    pruefeWerbung s .laien false = .unzulaessigRezeptpflichtigAnLaien := by
  simp [pruefeWerbung, h, hs]

/-- Befund: Ohne einen Status des § 50a Abs 1 ist jede Werbung unzulässig, an Laien wie an Fachkreise. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_status_keine_werbung (s : Spezialitaet) (h : s.status = .keinStatus) (z : Zielgruppe) (i : Bool) :
    pruefeWerbung s z i = .unzulaessigOhneStatus := by
  simp [pruefeWerbung, h]

/-- Befund: Die Impfkampagne hebt nur das Verbot der Z 1 auf: Eine registrierte homöopathische Spezialität bleibt für Laien gesperrt (Z 3). -/
theorem impfkampagne_nur_fuer_rezeptpflicht :
    pruefeWerbung ⟨.registriertHomoeopathisch, true, false⟩ .laien true = .unzulaessigHomoeopathischAnLaien := by
  decide

/-- Beispiele: Alle Ausgänge. Ein nicht rezeptpflichtiges, zugelassenes Mittel darf Laien beworben werden; ein rezeptpflichtiges nicht, außer in einer Impfkampagne; ein Mittel mit dem Namen eines rezeptpflichtigen
    (aber selbst nicht rezeptpflichtig) nicht; ein homöopathisches nicht; ohne Status nicht; Fachwerbung wird nur auf § 50a geprüft. -/
theorem werbung_beispiele :
    pruefeWerbung ⟨.zugelassen, false, false⟩ .laien false = .zulaessig ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien false = .unzulaessigRezeptpflichtigAnLaien ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien true = .zulaessig ∧
    pruefeWerbung ⟨.zugelassen, false, true⟩ .laien false = .unzulaessigNamensgleichAnLaien ∧
    pruefeWerbung ⟨.registriertHomoeopathisch, false, false⟩ .laien false = .unzulaessigHomoeopathischAnLaien ∧
    pruefeWerbung ⟨.keinStatus, false, false⟩ .laien false = .unzulaessigOhneStatus ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .fachkreise false = .fachwerbungNichtGeprueft ∧
    pruefeWerbung ⟨.keinStatus, true, false⟩ .fachkreise false = .unzulaessigOhneStatus := by
  decide

end AustrianLawLean.AMG.Werbung
