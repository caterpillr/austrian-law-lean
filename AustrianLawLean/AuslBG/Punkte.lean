import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Punktesystem und Zulassung als Schlüsselkraft (§§ 12 bis 12c AuslBG, Anlagen A bis C)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. AuslBG (Ausländerbeschäftigungsgesetz,
Gesetzesnummer 10008365) § 12 (`NOR40245601`), § 12a (`NOR40257948`), § 12b (`NOR40245602`), § 12c
(`NOR40245603`), Anlage A (`NOR40252044`), Anlage B (`NOR40252045`), Anlage C (`NOR40252046`). Die
Höchstbeitragsgrundlage kommt aus `ASVG/Beitragsgrundlage.lean` (§ 108 Abs 3 ASVG, `NOR40248131`,
Anmerkung: „für 2026: 231,00 €“).

Zitate:
* **§ 12 AuslBG:** „Besonders hochqualifizierte Ausländer, welche die erforderliche Mindestpunkteanzahl
  für die in Anlage A angeführten Kriterien erreichen, werden zu einer Beschäftigung als Schlüsselkraft
  zugelassen, wenn die beabsichtigte Beschäftigung ihrer Qualifikation und den sonstigen für die
  Erreichung der Mindestpunkteanzahl maßgeblichen Kriterien entspricht und sinngemäß die Voraussetzungen
  des § 4 Abs. 1 mit Ausnahme der Z 1 erfüllt sind. Die Arbeitsmarktprüfung im Einzelfall entfällt.“
* **§ 12a Abs 1 AuslBG:** „Ausländer werden in einem in der Fachkräfteverordnung (§ 13) festgelegten
  Mangelberuf zu einer Beschäftigung als Fachkraft zugelassen, wenn sie 1. eine einschlägige
  abgeschlossene Berufsausbildung nachweisen können, 2. die erforderliche Mindestpunkteanzahl für die in
  Anlage B angeführten Kriterien erreichen, 3. für die beabsichtigte Beschäftigung das ihnen nach Gesetz,
  Verordnung oder Kollektivvertrag zustehende Mindestentgelt zuzüglich einer betriebsüblichen
  Überzahlung erhalten und sinngemäß die Voraussetzungen des § 4 Abs. 1 mit Ausnahme der Z 1 erfüllt
  sind. Die Arbeitsmarktprüfung im Einzelfall entfällt.“
* **§ 12b AuslBG:** „Ausländer werden zu einer Beschäftigung als Schlüsselkraft zugelassen, wenn sie 1.
  die erforderliche Mindestpunkteanzahl für die in Anlage C angeführten Kriterien erreichen und für die
  beabsichtigte Beschäftigung ein monatliches Bruttoentgelt erhalten, das mindestens 50 vH der
  monatlichen Höchstbeitragsgrundlage gemäß § 108 Abs. 3 des Allgemeinen Sozialversicherungsgesetzes
  (ASVG), BGBl. Nr. 189/1955, zuzüglich Sonderzahlungen beträgt, oder 2. ein Diplomstudium zumindest ab
  dem zweiten Studienabschnitt bzw. ein Bachelorstudium, ein Masterstudium oder ein (PhD-)Doktoratsstudium
  an einer inländischen Universität, Fachhochschule oder akkreditierten Privatuniversität absolviert und
  erfolgreich abgeschlossen haben und für die beabsichtigte Beschäftigung, die ihrem Ausbildungsniveau
  zu entsprechen hat, ein monatliches Bruttoentgelt erhalten, das mindestens dem ortsüblichen Entgelt
  inländischer Studienabsolventen mit einer vergleichbaren Tätigkeit und Berufserfahrung entspricht, und
  sinngemäß die Voraussetzungen des § 4 Abs. 1 mit Ausnahme der Z 1 erfüllt sind. Bei Studienabsolventen
  gemäß Z 2 entfällt die Arbeitsmarktprüfung im Einzelfall.“
* **§ 12c Abs 1 AuslBG:** „Ausländer werden zu einer Beschäftigung als Schlüsselkraft zugelassen, wenn
  sie über einen Abschluss eines Studiums an einer tertiären Bildungseinrichtung mit dreijähriger
  Mindestdauer verfügen, für eine dieser Ausbildung entsprechende Beschäftigung ein Bruttojahresgehalt
  erhalten, das dem Einfachen des von der Bundesanstalt „Statistik Österreich“ zuletzt veröffentlichten
  durchschnittlichen österreichischen Bruttojahresgehalts von Vollzeitbeschäftigten entspricht, sinngemäß
  die Voraussetzungen des § 4 Abs. 1 mit Ausnahme der Z 1 erfüllt sind und im Falle einer Beschäftigung
  in einem reglementierten Beruf die einschlägige Berufszugangsberechtigung nachgewiesen wird. Der
  Bundesminister für Arbeit und Wirtschaft kann im Falle einer überdurchschnittlich steigenden
  Lohnentwicklung oder im Falle einer ungünstigen Entwicklung des Arbeitsmarktes das erforderliche
  Bruttojahresgehalt durch Verordnung bis zum Eineinhalbfachen erhöhen.“
* **§ 12c Abs 5 AuslBG:** „Handelt es sich beim Antragsteller um einen Inhaber einer „Rot-Weiß-Rot –
  Karte“ als besonders Hochqualifizierter (§ 12), als sonstige Schlüsselkraft oder als Studienabsolvent
  (§ 12b) entfällt die Arbeitsmarktprüfung gemäß § 4b, wenn die Beschäftigung beim selben Arbeitgeber
  fortgesetzt wird.“
* **Anlage A, Anlage B, Anlage C** (Tabellen, hier nicht wörtlich, sondern in Zahlen wiedergegeben): Die
  Anlagen enthalten die Kriterien mit Punkten, die jeweilige „maximal anrechenbare“ Punktezahl je Gruppe
  und den Satz „erforderliche Mindestpunkteanzahl 70“ (A) beziehungsweise „erforderliche Mindestpunkteanzahl
  55“ (B und C). Die Zahlen im Modell stehen unten bei den Definitionen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AuslBG §12b" --gericht Vwgh` (66 Treffer, zehn angezeigt). Der
VwGH-Rechtssatz zu Ra 2023/09/0009 (ECLI:AT:VWGH:2024:RA2023090009.L01, Stammrechtssatz wie
Ra 2016/09/0104 B 13. Dezember 2016 RS 2) lautet: „Die Bestimmung des § 12a AuslBG (Fachkräfte in
Mangelberufen) ist mit der Bestimmung des § 12b Z 1 AuslBG (sonstige Schlüsselkräfte) nicht vergleichbar.
Während § 12a AuslBG in seiner Z 1 ausdrücklich auf eine einschlägige abgeschlossene Berufsausbildung
Bezug nimmt, ist eine solche Regelung § 12b Z 1 AuslBG fremd. In der zuletzt genannten Norm sind
ausbildungsrelevante Umstände ausschließlich im Rahmen der in Anlage C angeführten Kriterien bei der
Ermittlung der Mindestpunktezahl (allenfalls) zu berücksichtigen.“ Das Modell folgt dem: Die
Berufsausbildung ist bei § 12a eigene Voraussetzung und Punktekriterium, bei § 12b Z 1 nur Punktekriterium.
Weiter ECLI:AT:VWGH:2024:RA2023090009.L02: „Im Unterschied zu § 12b Z 1 AuslBG erfordert die Zulassung
als besonders hochqualifizierter Ausländer gemäß § 12 AuslBG schon nach dessen Wortlaut, dass die
beabsichtigte Beschäftigung der Qualifikation der Schlüsselkraft und den sonstigen für die Erreichung der
Mindestpunkteanzahl maßgeblichen Kriterien entspricht“ (so auch im Modell: `beschaeftigungEntspricht`
nur bei § 12).

## Befunde

* **Das Mindestentgelt der sonstigen Schlüsselkraft 2026 (`entgelt_schluesselkraft_2026`):** 50 vH der
  monatlichen Höchstbeitragsgrundlage; mit 231 Euro je Tag (30 Tage je Monat) sind das 3 465 Euro
  Bruttomonatsentgelt ohne Sonderzahlungen. Ein Cent weniger genügt nicht.
* **Höchstpunkte (`punkte_a_hoechstens_100`, `punkte_b_hoechstens_95`, `punkte_c_hoechstens_115`):** Die
  Punktesummen können die Summen der Anlagen (100, 90 + 5 Zusatzpunkte, 90 + 20 + 5) nicht übersteigen; die
  Mindestpunkte sind 70 (Anlage A) und 55 (Anlagen B und C).
* **Mehr Erfahrung nie schlechter (`mehr_erfahrung_nie_schlechter`):** Zusätzliche Halbjahre
  Berufserfahrung senken die Punkte der Anlagen nie.
* **Studienabsolventen brauchen keine Punkte (`studienabsolvent_ohne_punkte`):** Für § 12b Z 2 ist die
  Punktezahl nicht Voraussetzung; ob der inländische Abschluss und das ortsübliche Entgelt vorliegen,
  entscheidet allein.
* **Arbeitsmarktprüfung (`arbeitsmarktpruefung_entfaellt`):** Sie entfällt bei § 12, § 12a und § 12b
  Z 2, nicht bei § 12b Z 1 und nicht bei der Blauen Karte EU (§ 12c Abs 1; bei Fortsetzung beim selben
  Arbeitgeber entfällt sie für Inhaber der Karte als besonders Hochqualifizierter, sonstige Schlüsselkraft
  oder Studienabsolvent nach Abs 5).

**Annahmen:** (1) Beträge in Cent. (2) Die monatliche Höchstbeitragsgrundlage ist 30 mal die
tägliche (§ 108 Abs 3 ASVG nennt die tägliche; die 30 Tage je vollem Kalendermonat folgen aus § 45 Abs 1
letzter Satz ASVG, siehe `ASVG/Beitragsgrundlage.lean`); „zuzüglich Sonderzahlungen“ heißt im Modell: Die
Sonderzahlungen kommen zum geforderten laufenden Bruttoentgelt hinzu, zählen also nicht zur Erreichung der
Schwelle. (3) „Bis 35 Jahre“ und die weiteren Altersgrenzen heißen: vollendete Lebensjahre höchstens 35 usw.
(4) In den Anlagen B und C zählen Berufserfahrung im Ausland (1 Punkt je Halbjahr) und in Österreich (2
Punkte je Halbjahr) getrennt, höchstens 20; in Anlage A 1 Punkt je Halbjahr und 10 Punkte je Halbjahr in
Österreich (Wortlaut der Tabelle „sechsmonatige Berufserfahrung in Österreich … 10“), höchstens 20. (5) Bei
den Sprachen zählt jeweils die höchste Stufe je Sprache; „Deutsch- oder Englischkenntnisse“ in Anlage A
nimmt das Modell als die bessere der beiden Sprachen (A1: 5, A2: 10), eine höhere Stufe (B1) als A2.
(6) Das Bruttojahresgehalt in der Führungsposition (Anlage A) ist eine Stufe als Eingabe, weil die Tabelle die
Grenzen 60 000 und 70 000 Euro nicht eindeutig zuweist. (7) Die Fachkräfteverordnung (Mangelberuf), die
Berufsausbildung, die Eignung der Beschäftigung und § 4 Abs 1 ohne Z 1 sind Parameter.

## Nicht modelliert

* Die Mangelberufsliste (Fachkräfteverordnung nach § 13), die Prüfung von § 4 Abs 1 AuslBG (Parameter
  `allgemein`), die Arbeitsmarktprüfung im Einzelnen (§§ 4, 4b), das Verfahren (§ 20d, § 20e; Mitteilung des
  Arbeitsmarktservice, Gültigkeit), die Kollektivverträge (Mindestentgelt ist Parameter), das ortsübliche
  Entgelt (Parameter), der Durchschnittswert „Statistik Österreich“ (Parameter) und die Erhöhung durch
  Verordnung nach § 12c Abs 1 Satz 2 (Parameter in Prozent).
* § 12c Abs 2 bis 4 (Informations- und Kommunikationstechnologie ohne Studium, geschäftliche Tätigkeit mit
  Blauer Karte aus einem anderen Mitgliedstaat) wird nur als Bool (`ohneStudiumIKT`) berücksichtigt.
* Zusatzpunkte und Kriterien, die die Anlagen nur in Wortlaut-Beispielen nennen (Patentanmeldungen,
  Publikationen als Nachweis der Forschungstätigkeit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AuslBG.Punkte

/-! ## Sprachen -/

/-- Sprachstufe (Gemeinsamer Europäischer Referenzrahmen), wie in den Anlagen genannt. -/
inductive Stufe where
  /-- Keine Kenntnisse in der Sprache oder unter A1. -/
  | keine
  /-- Elementare Sprachverwendung auf einfachstem Niveau. -/
  | a1
  /-- Vertiefte elementare Sprachverwendung. -/
  | a2
  /-- Selbständige Sprachverwendung. -/
  | b1
  deriving DecidableEq, Repr

/-- Sprachkenntnisse des Antragstellers. -/
structure Sprachen where
  /-- Deutsch. -/
  deutsch : Stufe := .keine
  /-- Englisch. -/
  englisch : Stufe := .keine
  /-- Französisch auf der Stufe B1. -/
  franzoesischB1 : Bool := false
  /-- Spanisch auf der Stufe B1. -/
  spanischB1 : Bool := false
  /-- Bosnisch, Kroatisch oder Serbisch auf der Stufe B1. -/
  bksB1 : Bool := false
  deriving DecidableEq, Repr

/-- Fünf Punkte für jede der Sprachen Französisch, Spanisch, Bosnisch-Kroatisch-Serbisch auf B1
    (Anlagen A, B, C). -/
def andereSprachen (s : Sprachen) : Nat :=
  (if s.franzoesischB1 then 5 else 0) + (if s.spanischB1 then 5 else 0)
    + (if s.bksB1 then 5 else 0)

/-- Anlagen B und C: Punkte für Deutsch (A1 5, A2 10, B1 15). -/
def deutschBC : Stufe → Nat
  | .keine => 0
  | .a1 => 5
  | .a2 => 10
  | .b1 => 15

/-- Anlagen B und C: Punkte für Englisch (A2 5, B1 10; A1 zählt nicht). -/
def englischBC : Stufe → Nat
  | .keine => 0
  | .a1 => 0
  | .a2 => 5
  | .b1 => 10

/-- Anlage A: Punkte für Deutsch oder Englisch (A1 5, A2 10; B1 wie A2). -/
def stufeA : Stufe → Nat
  | .keine => 0
  | .a1 => 5
  | .a2 => 10
  | .b1 => 10

/-- Anlagen B und C, Sprachkenntnisse: Deutsch A1 5, A2 10, B1 15; Englisch A2 5, B1 10; andere
    Sprachen 5 je Sprache; höchstens 25. -/
def spracheBC (s : Sprachen) : Nat :=
  min 25 (deutschBC s.deutsch + englischBC s.englisch + andereSprachen s)

/-- Anlage A, Sprachkenntnisse: Deutsch oder Englisch A1 5, A2 10 (die bessere der beiden; B1 wie A2);
    andere Sprachen 5 je Sprache; höchstens 10. -/
def spracheA (s : Sprachen) : Nat :=
  min 10 (max (stufeA s.deutsch) (stufeA s.englisch) + andereSprachen s)

/-! ## Berufserfahrung -/

/-- Berufserfahrung in Halbjahren (ausbildungsadäquat beziehungsweise in einer Führungsposition). -/
structure Erfahrung where
  /-- Halbjahre Berufserfahrung außerhalb Österreichs. -/
  ausland : Nat := 0
  /-- Halbjahre Berufserfahrung in Österreich. -/
  oesterreich : Nat := 0
  deriving DecidableEq, Repr

/-- Anlagen B und C: 1 Punkt je Halbjahr (Ausland), 2 je Halbjahr in Österreich; höchstens 20. -/
def erfahrungBC (e : Erfahrung) : Nat := min 20 (e.ausland + 2 * e.oesterreich)

/-- Anlage A: 1 Punkt je Halbjahr, 10 je sechsmonatiger Berufserfahrung in Österreich; höchstens 20. -/
def erfahrungA (e : Erfahrung) : Nat := min 20 (e.ausland + 10 * e.oesterreich)

/-! ## Anlage A: besonders Hochqualifizierte (§ 12) -/

/-- Studienabschluss nach Anlage A (Qualifikationen). -/
inductive Studienabschluss where
  /-- Kein Abschluss der Anlage A. -/
  | keiner
  /-- Abschluss eines Studiums mit vierjähriger Mindestdauer (20 Punkte). -/
  | vierJahre
  /-- Vierjähriges Studium im Fachgebiet Mathematik, Informatik, Naturwissenschaften oder Technik
      (30 Punkte). -/
  | vierJahreMint
  /-- Mit Habilitation oder gleichwertiger Qualifikation, zum Beispiel PhD (40 Punkte). -/
  | habilitationOderPhd
  deriving DecidableEq, Repr

/-- Bruttojahresgehalt des Vorjahres in einer Führungsposition (Anlage A). -/
inductive Gehaltsstufe where
  /-- Keine Führungsposition oder unter 50 000 Euro. -/
  | keine
  /-- 50 000 bis 60 000 Euro (20 Punkte). -/
  | von50bis60
  /-- 60 000 bis 70 000 Euro (25 Punkte). -/
  | von60bis70
  /-- Über 70 000 Euro (30 Punkte). -/
  | ueber70
  deriving DecidableEq, Repr

/-- Studium in Österreich (Anlage A). -/
inductive StudiumAT where
  /-- Kein Studium in Österreich. -/
  | keines
  /-- Zweiter Studienabschnitt beziehungsweise Hälfte der ECTS-Anrechnungspunkte (5 Punkte). -/
  | zweiterAbschnitt
  /-- Gesamtes Diplom- oder Bachelor- und Masterstudium (10 Punkte). -/
  | gesamt
  deriving DecidableEq, Repr

/-- Profil nach Anlage A. -/
structure ProfilA where
  /-- Studienabschluss. -/
  abschluss : Studienabschluss := .keiner
  /-- Gehaltsstufe in Führungsposition. -/
  gehalt : Gehaltsstufe := .keine
  /-- Forschungs- oder Innovationstätigkeit (20 Punkte). -/
  forschung : Bool := false
  /-- Auszeichnungen, anerkannte Preisträgerschaft (20 Punkte). -/
  auszeichnung : Bool := false
  /-- Berufserfahrung. -/
  erfahrung : Erfahrung := {}
  /-- Sprachkenntnisse. -/
  sprachen : Sprachen := {}
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat := 99
  /-- Studium in Österreich. -/
  studiumAT : StudiumAT := .keines
  deriving DecidableEq, Repr

/-- Anlage A: Punkte für den Studienabschluss. -/
def abschlussPunkte : Studienabschluss → Nat
  | .keiner => 0
  | .vierJahre => 20
  | .vierJahreMint => 30
  | .habilitationOderPhd => 40

/-- Anlage A: Punkte für das Gehalt in einer Führungsposition. -/
def gehaltPunkte : Gehaltsstufe → Nat
  | .keine => 0
  | .von50bis60 => 20
  | .von60bis70 => 25
  | .ueber70 => 30

/-- Anlage A, Qualifikationen: Studium 20, 30 oder 40, Gehalt 20, 25 oder 30, Forschung 20,
    Auszeichnung 20; höchstens 40. -/
def qualifikationA (p : ProfilA) : Nat :=
  min 40 (abschlussPunkte p.abschluss + gehaltPunkte p.gehalt
    + (if p.forschung then 20 else 0) + (if p.auszeichnung then 20 else 0))

/-- Anlage A, Alter: bis 35 Jahre 20, bis 40 Jahre 15, bis 45 Jahre 10. -/
def alterA (alter : Nat) : Nat :=
  if alter ≤ 35 then 20 else if alter ≤ 40 then 15 else if alter ≤ 45 then 10 else 0

/-- Anlage A, Studium in Österreich: 5 oder 10 Punkte. -/
def studiumATPunkte : StudiumAT → Nat
  | .keines => 0
  | .zweiterAbschnitt => 5
  | .gesamt => 10

/-- Punkte nach Anlage A (höchstens 100). -/
def punkteA (p : ProfilA) : Nat :=
  qualifikationA p + erfahrungA p.erfahrung + spracheA p.sprachen + alterA p.alter
    + studiumATPunkte p.studiumAT

/-- Anlage A: erforderliche Mindestpunkteanzahl. -/
def mindestpunkteA : Nat := 70

/-! ## Anlage B: Fachkräfte in Mangelberufen (§ 12a) -/

/-- Profil nach Anlage B. -/
structure ProfilB where
  /-- Abgeschlossene Berufsausbildung im Mangelberuf (30 Punkte). -/
  berufsausbildung : Bool := false
  /-- Ausbildungsadäquate Berufserfahrung. -/
  erfahrung : Erfahrung := {}
  /-- Sprachkenntnisse. -/
  sprachen : Sprachen := {}
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat := 99
  /-- Zusatzpunkte für Englischkenntnisse, sofern Englisch die vorherrschende Unternehmenssprache ist
      (5 Punkte, zusätzlich zur Summe von 90). -/
  englischUnternehmenssprache : Bool := false
  deriving DecidableEq, Repr

/-- Anlage B, Alter: bis 30 Jahre 15, bis 40 Jahre 10, bis 50 Jahre 5. -/
def alterB (alter : Nat) : Nat :=
  if alter ≤ 30 then 15 else if alter ≤ 40 then 10 else if alter ≤ 50 then 5 else 0

/-- Punkte nach Anlage B (höchstens 90 plus 5 Zusatzpunkte). -/
def punkteB (p : ProfilB) : Nat :=
  (if p.berufsausbildung then 30 else 0) + erfahrungBC p.erfahrung + spracheBC p.sprachen
    + alterB p.alter + (if p.englischUnternehmenssprache then 5 else 0)

/-- Anlage B: erforderliche Mindestpunkteanzahl. -/
def mindestpunkteB : Nat := 55

/-! ## Anlage C: sonstige Schlüsselkräfte (§ 12b Z 1) -/

/-- Ausbildung nach Anlage C (Qualifikation, höchstens 30). -/
inductive Ausbildung where
  /-- Keine. -/
  | keine
  /-- Abgeschlossene Berufsausbildung oder spezielle Kenntnisse oder Fertigkeiten in der
      beabsichtigten Beschäftigung (20 Punkte). -/
  | berufsausbildungOderKenntnisse
  /-- Allgemeine Universitätsreife im Sinne des § 64 Abs 1 UG (25 Punkte). -/
  | universitaetsreife
  /-- Abschluss eines Studiums an einer tertiären Bildungseinrichtung mit dreijähriger Mindestdauer
      (30 Punkte). -/
  | studiumDreiJahre
  deriving DecidableEq, Repr

/-- Profil nach Anlage C. -/
structure ProfilC where
  /-- Ausbildung. -/
  ausbildung : Ausbildung := .keine
  /-- Berufserfahrung. -/
  erfahrung : Erfahrung := {}
  /-- Sprachkenntnisse. -/
  sprachen : Sprachen := {}
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat := 99
  /-- Zusatzpunkte für Profisportler und Profisporttrainer (20 Punkte). -/
  profisport : Bool := false
  /-- Zusatzpunkte für Englischkenntnisse bei Englisch als vorherrschender Unternehmenssprache
      (5 Punkte). -/
  englischUnternehmenssprache : Bool := false
  deriving DecidableEq, Repr

/-- Anlage C: Punkte für die Ausbildung (höchstens 30). -/
def ausbildungPunkte : Ausbildung → Nat
  | .keine => 0
  | .berufsausbildungOderKenntnisse => 20
  | .universitaetsreife => 25
  | .studiumDreiJahre => 30

/-- Anlage C, Alter: bis 30 Jahre 15, bis 40 Jahre 10. -/
def alterC (alter : Nat) : Nat :=
  if alter ≤ 30 then 15 else if alter ≤ 40 then 10 else 0

/-- Punkte nach Anlage C (höchstens 90 plus 20 plus 5 Zusatzpunkte). -/
def punkteC (p : ProfilC) : Nat :=
  ausbildungPunkte p.ausbildung
    + erfahrungBC p.erfahrung + spracheBC p.sprachen + alterC p.alter
    + (if p.profisport then 20 else 0) + (if p.englischUnternehmenssprache then 5 else 0)

/-- Anlage C: erforderliche Mindestpunkteanzahl. -/
def mindestpunkteC : Nat := 55

/-! ## Sätze über die Punkte -/

private theorem alterA_le (a : Nat) : alterA a ≤ 20 := by
  unfold alterA; split <;> (try split) <;> (try split) <;> omega

private theorem alterB_le (a : Nat) : alterB a ≤ 15 := by
  unfold alterB; split <;> (try split) <;> (try split) <;> omega

private theorem alterC_le (a : Nat) : alterC a ≤ 15 := by
  unfold alterC; split <;> (try split) <;> omega

private theorem studiumAT_le (s : StudiumAT) : studiumATPunkte s ≤ 10 := by
  cases s <;> decide

/-- Befund: Die Punkte der Anlage A übersteigen nie die Summe der Anlage (100). -/
theorem punkte_a_hoechstens_100 (p : ProfilA) : punkteA p ≤ 100 := by
  have h1 : qualifikationA p ≤ 40 := by unfold qualifikationA; omega
  have h2 : erfahrungA p.erfahrung ≤ 20 := by unfold erfahrungA; omega
  have h3 : spracheA p.sprachen ≤ 10 := by unfold spracheA; omega
  have := alterA_le p.alter
  have := studiumAT_le p.studiumAT
  unfold punkteA; omega

/-- Befund: Die Punkte der Anlage B übersteigen nie 90 plus 5 Zusatzpunkte. -/
theorem punkte_b_hoechstens_95 (p : ProfilB) : punkteB p ≤ 95 := by
  have h2 : erfahrungBC p.erfahrung ≤ 20 := by unfold erfahrungBC; omega
  have h3 : spracheBC p.sprachen ≤ 25 := by unfold spracheBC; omega
  have := alterB_le p.alter
  unfold punkteB; split <;> split <;> omega

/-- Befund: Die Punkte der Anlage C übersteigen nie 90 plus 20 plus 5 Zusatzpunkte. -/
theorem punkte_c_hoechstens_115 (p : ProfilC) : punkteC p ≤ 115 := by
  have h2 : erfahrungBC p.erfahrung ≤ 20 := by unfold erfahrungBC; omega
  have h3 : spracheBC p.sprachen ≤ 25 := by unfold spracheBC; omega
  have h4 : ausbildungPunkte p.ausbildung ≤ 30 := by cases p.ausbildung <;> decide
  have := alterC_le p.alter
  unfold punkteC
  split <;> split <;> omega

/-- Befund: Zusätzliche Halbjahre Berufserfahrung (im Ausland oder in Österreich) senken die Punkte
    der Anlagen A, B und C nie. -/
theorem mehr_erfahrung_nie_schlechter (e e' : Erfahrung) (h1 : e.ausland ≤ e'.ausland)
    (h2 : e.oesterreich ≤ e'.oesterreich) :
    erfahrungA e ≤ erfahrungA e' ∧ erfahrungBC e ≤ erfahrungBC e' := by
  unfold erfahrungA erfahrungBC
  omega

/-- Folgerung: Mit mehr Berufserfahrung erreicht ein Profil der Anlage C die Mindestpunkte nie
    schwerer. -/
theorem mehr_erfahrung_hilft_c (p : ProfilC) (e' : Erfahrung) (h1 : p.erfahrung.ausland ≤ e'.ausland)
    (h2 : p.erfahrung.oesterreich ≤ e'.oesterreich) (h : mindestpunkteC ≤ punkteC p) :
    mindestpunkteC ≤ punkteC { p with erfahrung := e' } := by
  have := (mehr_erfahrung_nie_schlechter _ _ h1 h2).2
  unfold punkteC at *
  simp only at *
  omega

/-! ## Mindestentgelt und Zulassung -/

/-- Die monatliche Höchstbeitragsgrundlage 2026 in Cent: 30 Tage zu 231 Euro (§ 108 Abs 3 ASVG,
    Anmerkung 2). -/
def hoechstbeitragsgrundlageMonat2026 : Nat := 30 * ASVG.Beitragsgrundlage.hbgTag2026

/-- § 12b Z 1: Das monatliche Bruttoentgelt (ohne Sonderzahlungen, diese kommen hinzu) beträgt
    mindestens 50 vH der monatlichen Höchstbeitragsgrundlage. -/
def entgeltSchluesselkraftOk (hbgMonat bruttoMonat : Nat) : Bool :=
  decide (hbgMonat ≤ 2 * bruttoMonat)

/-- Befund: 2026 sind es genau 3 465 Euro. -/
theorem entgelt_schluesselkraft_2026 :
    hoechstbeitragsgrundlageMonat2026 = 693000 ∧
    entgeltSchluesselkraftOk hoechstbeitragsgrundlageMonat2026 346500 = true ∧
    entgeltSchluesselkraftOk hoechstbeitragsgrundlageMonat2026 346499 = false := by
  decide

/-- Art der Zulassung als Schlüsselkraft. -/
inductive Art where
  /-- § 12: besonders Hochqualifizierte. -/
  | besondersHochqualifiziert
  /-- § 12a: Fachkräfte in Mangelberufen. -/
  | fachkraftMangelberuf
  /-- § 12b Z 1: sonstige Schlüsselkräfte. -/
  | sonstigeSchluesselkraft
  /-- § 12b Z 2: Studienabsolventen. -/
  | studienabsolvent
  /-- § 12c: Blaue Karte EU. -/
  | blaueKarteEU
  deriving DecidableEq, Repr

/-- Warum eine Zulassung scheitert. -/
inductive Grund where
  /-- Die erforderliche Mindestpunkteanzahl ist nicht erreicht. -/
  | punkteFehlen
  /-- Das Entgelt liegt unter dem geforderten. -/
  | entgeltZuNiedrig
  /-- Die einschlägige abgeschlossene Berufsausbildung fehlt (§ 12a Abs 1 Z 1). -/
  | berufsausbildungFehlt
  /-- Der Beruf ist kein Mangelberuf nach der Fachkräfteverordnung. -/
  | keinMangelberuf
  /-- Der geforderte Studienabschluss fehlt (§ 12b Z 2, § 12c). -/
  | studiumFehlt
  /-- Die Beschäftigung entspricht nicht der Qualifikation (§ 12). -/
  | beschaeftigungPasstNicht
  /-- § 4 Abs 1 AuslBG mit Ausnahme der Z 1 ist nicht (sinngemäß) erfüllt. -/
  | allgemeineVoraussetzungenFehlen
  /-- Reglementierter Beruf ohne Nachweis der Berufszugangsberechtigung (§ 12c Abs 1). -/
  | berufszugangFehlt
  deriving DecidableEq, Repr

/-- Entscheidung über die Zulassung. -/
inductive Entscheidung where
  /-- Zugelassen (zur Beschäftigung als Schlüsselkraft). -/
  | zugelassen
  /-- Nicht zugelassen, mit Grund (der erste geprüfte). -/
  | abgelehnt (grund : Grund)
  deriving DecidableEq, Repr

/-- Hilfsfunktion: der erste fehlende Grund, in der angegebenen Reihenfolge. -/
def ersterGrund : List (Bool × Grund) → Entscheidung
  | [] => .zugelassen
  | (ok, g) :: rest => if ok then ersterGrund rest else .abgelehnt g

/-- § 12: besonders Hochqualifizierte. `allgemein` steht für § 4 Abs 1 AuslBG ohne Z 1. -/
def zulassungHochqualifiziert (p : ProfilA) (beschaeftigungEntspricht allgemein : Bool) :
    Entscheidung :=
  ersterGrund [(beschaeftigungEntspricht, .beschaeftigungPasstNicht),
    (decide (mindestpunkteA ≤ punkteA p), .punkteFehlen), (allgemein, .allgemeineVoraussetzungenFehlen)]

/-- § 12a Abs 1: Fachkraft im Mangelberuf (laut Fachkräfteverordnung). Entgelt: tatsächliches
    Bruttomonatsentgelt gegen Mindestentgelt nach Gesetz, Verordnung oder Kollektivvertrag zuzüglich
    betriebsüblicher Überzahlung (alles in Cent, Parameter). -/
def zulassungFachkraft (p : ProfilB) (mangelberuf einschlaegigeAusbildung : Bool)
    (entgelt mindestentgelt ueberzahlung : Nat) (allgemein : Bool) : Entscheidung :=
  ersterGrund [(mangelberuf, .keinMangelberuf), (einschlaegigeAusbildung, .berufsausbildungFehlt),
    (decide (mindestpunkteB ≤ punkteB p), .punkteFehlen),
    (decide (mindestentgelt + ueberzahlung ≤ entgelt), .entgeltZuNiedrig),
    (allgemein, .allgemeineVoraussetzungenFehlen)]

/-- § 12b Z 1: sonstige Schlüsselkraft (Anlage C, 50 vH der Höchstbeitragsgrundlage). -/
def zulassungSchluesselkraft (p : ProfilC) (hbgMonat bruttoMonat : Nat) (allgemein : Bool) :
    Entscheidung :=
  ersterGrund [(decide (mindestpunkteC ≤ punkteC p), .punkteFehlen),
    (entgeltSchluesselkraftOk hbgMonat bruttoMonat, .entgeltZuNiedrig),
    (allgemein, .allgemeineVoraussetzungenFehlen)]

/-- § 12b Z 2: Studienabsolvent einer inländischen Hochschule; keine Punkte, Entgelt mindestens das
    ortsübliche (Parameter). -/
def zulassungStudienabsolvent (inlandsabschluss : Bool) (entgelt ortsueblich : Nat)
    (allgemein : Bool) : Entscheidung :=
  ersterGrund [(inlandsabschluss, .studiumFehlt), (decide (ortsueblich ≤ entgelt), .entgeltZuNiedrig),
    (allgemein, .allgemeineVoraussetzungenFehlen)]

/-- § 12c Abs 1 und 2: Blaue Karte EU. Bruttojahresgehalt mindestens das Einfache des durchschnittlichen
    Bruttojahresgehalts Vollzeitbeschäftigter (Statistik Österreich, Parameter), durch Verordnung bis zum
    Eineinhalbfachen erhöhbar (`faktorProzent` zwischen 100 und 150). Studium mit dreijähriger
    Mindestdauer oder (Abs 2) die IKT-Berufserfahrung ohne Studium. -/
def zulassungBlaueKarte (studiumDreiJahre ohneStudiumIKT : Bool) (jahresgehalt durchschnitt
    faktorProzent : Nat) (reglementiert berufszugangNachgewiesen allgemein : Bool) : Entscheidung :=
  ersterGrund [(studiumDreiJahre || ohneStudiumIKT, .studiumFehlt),
    (decide (durchschnitt * faktorProzent ≤ jahresgehalt * 100), .entgeltZuNiedrig),
    (!reglementiert || berufszugangNachgewiesen, .berufszugangFehlt),
    (allgemein, .allgemeineVoraussetzungenFehlen)]

/-- Entfällt die Arbeitsmarktprüfung im Einzelfall? § 12 Satz 2, § 12a Abs 1 Satz 2 und § 12b Satz 2
    (nur für Z 2): ja; § 12b Z 1 und § 12c Abs 1: nein (§ 12c Abs 5 gilt nur bei Fortsetzung beim
    selben Arbeitgeber und ist nicht modelliert). -/
def arbeitsmarktpruefungEntfaellt : Art → Bool
  | .besondersHochqualifiziert | .fachkraftMangelberuf | .studienabsolvent => true
  | .sonstigeSchluesselkraft | .blaueKarteEU => false

/-- Befund: Die Arbeitsmarktprüfung entfällt bei § 12, § 12a und § 12b Z 2, bei der sonstigen
    Schlüsselkraft (Z 1) und der Blauen Karte EU bleibt sie. -/
theorem arbeitsmarktpruefung_entfaellt :
    arbeitsmarktpruefungEntfaellt .besondersHochqualifiziert = true ∧
    arbeitsmarktpruefungEntfaellt .fachkraftMangelberuf = true ∧
    arbeitsmarktpruefungEntfaellt .studienabsolvent = true ∧
    arbeitsmarktpruefungEntfaellt .sonstigeSchluesselkraft = false ∧
    arbeitsmarktpruefungEntfaellt .blaueKarteEU = false := by
  decide

/-- Befund: Für Studienabsolventen (§ 12b Z 2) hängt die Entscheidung nicht von Punkten ab; sie ist
    allein durch Abschluss, Entgelt und § 4 Abs 1 bestimmt: Mit inländischem Abschluss, ortsüblichem
    Entgelt und erfüllten allgemeinen Voraussetzungen ist die Zulassung immer erreicht. -/
theorem studienabsolvent_ohne_punkte (e o : Nat) (h : o ≤ e) :
    zulassungStudienabsolvent true e o true = .zugelassen := by
  simp [zulassungStudienabsolvent, ersterGrund, h]

/-- Befund: Wer als sonstige Schlüsselkraft nach Anlage C zugelassen wird, hat mindestens 55 Punkte
    und mindestens die Hälfte der monatlichen Höchstbeitragsgrundlage als Bruttomonatsentgelt. -/
theorem schluesselkraft_zugelassen_hat_punkte_und_entgelt (p : ProfilC) (hbg e : Nat) (a : Bool)
    (h : zulassungSchluesselkraft p hbg e a = .zugelassen) :
    55 ≤ punkteC p ∧ hbg ≤ 2 * e := by
  by_cases h1 : 55 ≤ punkteC p <;> by_cases h2 : hbg ≤ 2 * e <;> cases a <;>
    simp [zulassungSchluesselkraft, entgeltSchluesselkraftOk, ersterGrund, mindestpunkteC, h1, h2]
      at h ⊢ <;> omega

/-! ## Beispiele (nicht-leer) -/

/-- Beispiel Anlage A: Forscherin mit PhD, 38 Jahre, Forschungstätigkeit, Deutsch A2, zwei Halbjahre
    in Österreich. -/
def forscherin : ProfilA :=
  { abschluss := .habilitationOderPhd, forschung := true, alter := 38,
    sprachen := { deutsch := .a2 }, erfahrung := { oesterreich := 2 } }

/-- Beispiel Anlage A: Vierjähriges Studium, 38 Jahre: 20 + 15 = 35 Punkte, zu wenig. -/
def absolventA : ProfilA := { abschluss := .vierJahre, alter := 38 }

/-- Anlage A: Die Forscherin hat 40 (Qualifikation: 40 + 20, auf 40 gedeckelt) + 20 (Erfahrung: zwei
    Halbjahre in Österreich zu je 10) + 10 (Deutsch A2) + 15 (Alter) = 85 Punkte; ein Profil mit nur dem
    Studium erreicht die 70 nicht. Alle Ausgänge von `zulassungHochqualifiziert`. -/
example :
    punkteA forscherin = 40 + 20 + 10 + 15 + 0 ∧
    zulassungHochqualifiziert forscherin true true = .zugelassen ∧
    zulassungHochqualifiziert absolventA true true = .abgelehnt .punkteFehlen ∧
    zulassungHochqualifiziert forscherin false true = .abgelehnt .beschaeftigungPasstNicht ∧
    zulassungHochqualifiziert forscherin true false = .abgelehnt .allgemeineVoraussetzungenFehlen := by
  decide

/-- Beispiel Anlage B: Berufsausbildung (30), acht Halbjahre (8), Deutsch B1 und Englisch A2 (15 + 5),
    33 Jahre (10): 68 Punkte. -/
def facharbeiter : ProfilB :=
  { berufsausbildung := true, erfahrung := { ausland := 8 },
    sprachen := { deutsch := .b1, englisch := .a2 }, alter := 33 }

/-- Anlage B: 68 Punkte; alle Ausgänge von `zulassungFachkraft` (Entgelt 3 000 Euro gegen 2 800 Euro
    Mindestentgelt plus 100 Euro Überzahlung). -/
example :
    punkteB facharbeiter = 68 ∧
    zulassungFachkraft facharbeiter true true 300000 280000 10000 true = .zugelassen ∧
    zulassungFachkraft facharbeiter true true 289999 280000 10000 true = .abgelehnt .entgeltZuNiedrig ∧
    zulassungFachkraft { berufsausbildung := true } true true 300000 280000 10000 true
      = .abgelehnt .punkteFehlen ∧
    zulassungFachkraft facharbeiter false true 300000 280000 10000 true = .abgelehnt .keinMangelberuf ∧
    zulassungFachkraft facharbeiter true false 300000 280000 10000 true
      = .abgelehnt .berufsausbildungFehlt ∧
    zulassungFachkraft facharbeiter true true 300000 280000 10000 false
      = .abgelehnt .allgemeineVoraussetzungenFehlen := by
  decide

/-- Beispiel Anlage C: Studium (30), sechs Halbjahre in Österreich (12), Deutsch B1 (15), 29 Jahre (15):
    72 Punkte. -/
def akademikerC : ProfilC :=
  { ausbildung := .studiumDreiJahre, erfahrung := { oesterreich := 6 },
    sprachen := { deutsch := .b1 }, alter := 29 }

/-- Anlage C: 72 Punkte; Entgelt genau an der Grenze von 3 465 Euro und einen Cent darunter. -/
example :
    punkteC akademikerC = 72 ∧
    zulassungSchluesselkraft akademikerC hoechstbeitragsgrundlageMonat2026 346500 true = .zugelassen ∧
    zulassungSchluesselkraft akademikerC hoechstbeitragsgrundlageMonat2026 346499 true
      = .abgelehnt .entgeltZuNiedrig ∧
    zulassungSchluesselkraft { ausbildung := .universitaetsreife, alter := 29 }
      hoechstbeitragsgrundlageMonat2026 400000 true = .abgelehnt .punkteFehlen ∧
    zulassungSchluesselkraft akademikerC hoechstbeitragsgrundlageMonat2026 400000 false
      = .abgelehnt .allgemeineVoraussetzungenFehlen := by
  decide

/-- Studienabsolvent und Blaue Karte EU: alle Ausgänge. Die Blaue Karte verlangt das Einfache des
    Durchschnittsgehalts (hier als Beispielzahl 5 000 000 Cent, nicht aus dem RIS) und, bei Erhöhung auf
    das Eineinhalbfache (150 vH), mehr. -/
example :
    zulassungStudienabsolvent true 300000 290000 true = .zugelassen ∧
    zulassungStudienabsolvent true 280000 290000 true = .abgelehnt .entgeltZuNiedrig ∧
    zulassungStudienabsolvent false 300000 290000 true = .abgelehnt .studiumFehlt ∧
    zulassungBlaueKarte true false 5000000 5000000 100 false false true = .zugelassen ∧
    zulassungBlaueKarte true false 5000000 5000000 150 false false true
      = .abgelehnt .entgeltZuNiedrig ∧
    zulassungBlaueKarte false false 6000000 5000000 100 false false true
      = .abgelehnt .studiumFehlt ∧
    zulassungBlaueKarte false true 6000000 5000000 100 true false true
      = .abgelehnt .berufszugangFehlt ∧
    zulassungBlaueKarte false true 6000000 5000000 100 true true false
      = .abgelehnt .allgemeineVoraussetzungenFehlen := by
  decide

end AustrianLawLean.AuslBG.Punkte
