/-!
# Arzneimittelwerbung: wofür geworben werden darf, Laienwerbung (§§ 50a, 51 AMG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`): § 50a (`NOR40256824`), § 51 (`NOR40071254`). Eine Abfrage der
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
* **§ 50a Abs 5 AMG:** „Abs. 1 gilt nicht für Fachwerbung im Sinne des § 54 im Rahmen von wissenschaftlichen Veranstaltungen, deren Teilnehmer überwiegend aus dem Ausland kommen.“ (seit
  1. Jänner 2024, § 95 Abs 22).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu §§ 50a und 51:

* RS0124950 (OGH, ECLI:AT:OGH0002:2009:RS0124950): »§ 50a Abs 1 AMG erlaubt Werbung für Arzneimittel allein in den dort taxativ aufgezählten Fällen«; eine Einfuhrbewilligung nach dem AWEG genügt nicht.
* RS0111379 (OGH, ECLI:AT:OGH0002:1998:RS0111379): »Das Verbot der Öffentlichkeitswerbung für rezeptpflichtige Arzneimittel soll verhindern, daß die Entscheidung für oder gegen ein Arzneimittel aus anderen als aus medizinischen Überlegungen getroffen wird.«
* VwGH Ra 2021/09/0270 (ECLI:AT:VWGH:2022:RA2021090270.L01): Vorlage an den EuGH zum Verbot der Preiswerbung in der Berufsordnung der Apotheker; der VwGH entschied danach am 22. März 2023 (ECLI:AT:VWGH:2023:RA2021090270.L12) mit Hinweis auf EuGH C-530/20, Euroaptieka. Das Modell beantwortet die Preiswerbung nicht.

Der Begriff „Laienwerbung“ ist in § 50 Abs 1 Z 1 geregelt und im Modell ein Parameter der Zielgruppe (`AMG.WerbungBegriff`).

## Annahmen (Lesart)

* **Rezeptpflichtig:** Ob die Arzneispezialität der Rezeptpflicht unterliegt, folgt aus dem Rezeptpflichtgesetz und den Verordnungen darauf (`AMG.Rezeptpflicht`); das Modell nimmt das Ergebnis als Parameter. Ebenso ob ein Name „das gleiche
  Phantasiewort oder den gleichen wissenschaftlich üblichen Ausdruck“ wie der eines verschreibungspflichtigen Arzneimittels enthält (Parameter `namensgleich`).
* **Impfkampagnen:** Die Ausnahme in Abs 2 nimmt nur das Verbot der Z 1 aus; sie hebt weder Z 2 noch Z 3 noch das Erfordernis des § 50a Abs 1 auf (Wortlaut „Das Verbot nach Abs. 1 Z 1“).
* **Fachkreise:** Für Werbung an Fachkreise gelten §§ 54 und 55 mit eigenen Regeln (`AMG.Fachwerbung`, Inhalte `AMG.Werbeinhalt`); dieses Modul prüft dort nur § 50a Abs 1 und 5 und entscheidet sonst nicht (Ergebnis `fachwerbungNichtGeprueft`).

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`rezeptpflichtig_nie_an_laien`, `ohne_status_keine_werbung`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Rezeptpflichtiges nie an Laien (`rezeptpflichtig_nie_an_laien`):** Für eine rezeptpflichtige Arzneispezialität ist Laienwerbung unzulässig, außer in einer Impfkampagne einer Gebietskörperschaft, die weiter den übrigen Regeln unterliegt.
* **Ohne Status keine Werbung (`ohne_status_keine_werbung`):** Für Arzneispezialitäten, die keinen der fünf Status des § 50a Abs 1 haben, ist jede Werbung unzulässig, auch Fachwerbung; einzige Ausnahme ist die Fachwerbung
  bei einer wissenschaftlichen Veranstaltung, deren Teilnehmer überwiegend aus dem Ausland kommen (§ 50a Abs 5, `amg_auslandskongress`).
* **Die Impfkampagne ist eine enge Ausnahme (`impfkampagne_nur_fuer_rezeptpflicht`):** Sie ändert nur das Ergebnis der Z 1; ist die Spezialität auch homöopathisch registriert (Z 3), bleibt die Laienwerbung verboten.

## Nicht modelliert

* Der Begriff der Werbung (§ 50, `AMG.WerbungBegriff`), Inhalt und Gestaltung (`AMG.Werbeinhalt`, `AMG.Laienwerbung`), Fachwerbung und Verkaufsförderung (`AMG.Fachwerbung`), Informationsbeauftragter und Kontrolle
  (`AMG.Werbekontrolle`), die Unterlassungsklage (§ 85a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50a, 51 AMG (Werbung nur mit Status, Laienwerbung, Impfkampagne, Auslandskongress) | `rezeptpflichtig_nie_an_laien`, `ohne_status_keine_werbung`, `impfkampagne_nur_fuer_rezeptpflicht`, `amg_auslandskongress`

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
  /-- Fachwerbung: § 50a Abs 1 ist erfüllt; die Regeln für Fachwerbung (§§ 54, 55) prüft `AMG.Fachwerbung`. -/
  | fachwerbungNichtGeprueft
  deriving DecidableEq, Repr

/-- § 50a Abs 1 und 5 und § 51 Abs 1 und 2: Darf für die Arzneispezialität bei dieser Zielgruppe geworben werden? `impfkampagne`: Die Werbung gehört zu einer von einer Gebietskörperschaft durchgeführten
    oder unterstützten Impfkampagne (§ 51 Abs 2). `auslandsKongress`: wissenschaftliche Veranstaltung mit überwiegend ausländischen Teilnehmern (§ 50a Abs 5, nur für Fachwerbung von Belang).
    * @key p50a/abs1/satz1
    * @key p50a/abs1/z1
    * @key p50a/abs1/z2
    * @key p50a/abs1/z3
    * @key p50a/abs1/z4
    * @key p50a/abs1/z5
    * @key p50a/abs1/s1
    * @key p50a/abs5
    * @key p51/abs1/satz1
    * @key p51/abs1/z1
    * @key p51/abs1/z2
    * @key p51/abs1/z3
    * @key p51/abs1/s1
    * @key p51/abs2 -/
def pruefeWerbung (s : Spezialitaet) (z : Zielgruppe) (impfkampagne auslandsKongress : Bool) : Werbeergebnis :=
  if s.status = .keinStatus && !(z = .fachkreise && auslandsKongress) then .unzulaessigOhneStatus
  else match z with
    | .fachkreise => .fachwerbungNichtGeprueft
    | .laien =>
        if s.rezeptpflichtig && !impfkampagne then .unzulaessigRezeptpflichtigAnLaien
        else if s.namensgleichMitRezeptpflichtigem && !s.rezeptpflichtig then .unzulaessigNamensgleichAnLaien
        else if s.status = .registriertHomoeopathisch then .unzulaessigHomoeopathischAnLaien
        else .zulaessig

/-- Befund: Für eine rezeptpflichtige Arzneispezialität mit Status ist Laienwerbung außerhalb einer Impfkampagne nie zulässig. (ausgewiesen: entfaltet die Definition) -/
theorem rezeptpflichtig_nie_an_laien (s : Spezialitaet) (h : s.rezeptpflichtig = true) (hs : s.status ≠ .keinStatus) :
    pruefeWerbung s .laien false false = .unzulaessigRezeptpflichtigAnLaien := by
  simp [pruefeWerbung, h, hs]

/-- Befund: Ohne einen Status des § 50a Abs 1 ist außerhalb der Ausnahme des Abs 5 jede Werbung unzulässig, an Laien wie an Fachkreise. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_status_keine_werbung (s : Spezialitaet) (h : s.status = .keinStatus) (z : Zielgruppe) (i : Bool) :
    pruefeWerbung s z i false = .unzulaessigOhneStatus := by
  simp [pruefeWerbung, h]

/-- Befund: Die Impfkampagne hebt nur das Verbot der Z 1 auf: Eine registrierte homöopathische Spezialität bleibt für Laien gesperrt (Z 3). -/
theorem impfkampagne_nur_fuer_rezeptpflicht :
    pruefeWerbung ⟨.registriertHomoeopathisch, true, false⟩ .laien true false = .unzulaessigHomoeopathischAnLaien := by
  decide

/-- Beispiele: Alle Ausgänge. Ein nicht rezeptpflichtiges, zugelassenes Mittel darf Laien beworben werden; ein rezeptpflichtiges nicht, außer in einer Impfkampagne; ein Mittel mit dem Namen eines rezeptpflichtigen
    (aber selbst nicht rezeptpflichtig) nicht; ein homöopathisches nicht; ohne Status nicht; Fachwerbung wird nur auf § 50a geprüft. -/
theorem werbung_beispiele :
    pruefeWerbung ⟨.zugelassen, false, false⟩ .laien false false = .zulaessig ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien false false = .unzulaessigRezeptpflichtigAnLaien ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien true false = .zulaessig ∧
    pruefeWerbung ⟨.zugelassen, false, true⟩ .laien false false = .unzulaessigNamensgleichAnLaien ∧
    pruefeWerbung ⟨.registriertHomoeopathisch, false, false⟩ .laien false false = .unzulaessigHomoeopathischAnLaien ∧
    pruefeWerbung ⟨.keinStatus, false, false⟩ .laien false false = .unzulaessigOhneStatus ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .fachkreise false false = .fachwerbungNichtGeprueft ∧
    pruefeWerbung ⟨.keinStatus, true, false⟩ .fachkreise false false = .unzulaessigOhneStatus := by
  decide

/-- § 50a Abs 5: Bei einem Kongress mit überwiegend ausländischen Teilnehmern darf Fachkreisen auch ein nicht zugelassenes Mittel beworben werden (nur § 50a Abs 1 fällt weg); Laienwerbung bleibt verboten. -/
theorem amg_auslandskongress :
    pruefeWerbung ⟨.keinStatus, false, false⟩ .fachkreise false true = .fachwerbungNichtGeprueft ∧
    pruefeWerbung ⟨.keinStatus, false, false⟩ .laien false true = .unzulaessigOhneStatus ∧
    pruefeWerbung ⟨.keinStatus, false, false⟩ .fachkreise false false = .unzulaessigOhneStatus := by
  decide

end AustrianLawLean.AMG.Werbung
