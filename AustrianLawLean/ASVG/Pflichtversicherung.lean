import AustrianLawLean.BPGG.Pflegegeld

/-!
# Pflichtversicherung und Geringfügigkeit (§§ 4, 5, 7, 18b, 19a ASVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 4 (`NOR40242654`), § 5
(`NOR40264322`), § 7 (`NOR40276428`), § 18b (`NOR40250330`), § 19a (`NOR40088140`), § 810
(`NOR40269758`), § 824 (`NOR40279637`), § 77 (`NOR40188778`); Verordnung
„Aufwertung und Anpassung nach dem ASVG, GSVG, BSVG, B-KUVG sowie dem Bundespflegegeldgesetz für das
Kalenderjahr 2026“ (BGBl. II Nr. 263/2025), Art. 1 § 1 (`NOR40272988`).

Zitate:
* **§ 4 Abs 1 Z 1 ASVG:** „In der Kranken-, Unfall- und Pensionsversicherung sind auf Grund dieses
  Bundesgesetzes versichert (vollversichert), wenn die betreffende Beschäftigung weder gemäß den §§ 5
  und 6 von der Vollversicherung ausgenommen ist, noch nach § 7 nur eine Teilversicherung begründet:
  1. die bei einem oder mehreren Dienstgebern beschäftigten Dienstnehmer;“ und „2. die in einem
  Lehrverhältnis stehenden Personen (Lehrlinge);“
* **§ 4 Abs 2 Satz 1 ASVG:** „Dienstnehmer im Sinne dieses Bundesgesetzes ist, wer in einem Verhältnis
  persönlicher und wirtschaftlicher Abhängigkeit gegen Entgelt beschäftigt wird; hiezu gehören auch
  Personen, bei deren Beschäftigung die Merkmale persönlicher und wirtschaftlicher Abhängigkeit
  gegenüber den Merkmalen selbständiger Ausübung der Erwerbstätigkeit überwiegen.“
* **§ 4 Abs 4 Einleitung ASVG:** „Den Dienstnehmern stehen im Sinne dieses Bundesgesetzes Personen
  gleich, die sich auf Grund freier Dienstverträge auf bestimmte oder unbestimmte Zeit zur Erbringung
  von Dienstleistungen verpflichten, und zwar für 1. einen Dienstgeber im Rahmen seines
  Geschäftsbetriebes, seiner Gewerbeberechtigung, seiner berufsrechtlichen Befugnis (Unternehmen,
  Betrieb usw.) oder seines statutenmäßigen Wirkungsbereiches (Vereinsziel usw.), mit Ausnahme der
  bäuerlichen Nachbarschaftshilfe,“
* **§ 5 Abs 1 Z 2 ASVG:** „Von der Vollversicherung nach § 4 sind – unbeschadet einer nach § 7 oder nach
  § 8 eintretenden Teilversicherung – ausgenommen: […] 2. Dienstnehmer und ihnen gemäß § 4 Abs. 4
  gleichgestellte Personen, ferner Heimarbeiter und ihnen gleichgestellte Personen sowie die im § 4
  Abs. 1 Z 6 genannten Personen, wenn das ihnen aus einem oder mehreren Beschäftigungsverhältnissen im
  Kalendermonat gebührende Entgelt den Betrag gemäß Abs. 2 nicht übersteigt (geringfügig beschäftigte
  Personen);“
* **§ 5 Abs 2 ASVG:** „Ein Beschäftigungsverhältnis gilt als geringfügig, wenn daraus im Kalendermonat
  kein höheres Entgelt als 425,70 € (Anm. 1) gebührt. An die Stelle dieses Betrages tritt ab Beginn
  jedes Beitragsjahres (§ 242 Abs. 10) der unter Bedachtnahme auf § 108 Abs. 6 mit der jeweiligen
  Aufwertungszahl (§ 108a Abs. 1) vervielfachte Betrag.“ Die Anmerkung nennt: „für 2025: 551,1 €“.
* **§ 5 Abs 3 Z 1 ASVG:** „Kein geringfügiges Beschäftigungsverhältnis liegt vor, wenn 1. das im
  Kalendermonat gebührende Entgelt den in Abs. 2 genannten Betrag nur deshalb nicht übersteigt, weil
  infolge Arbeitsmangels im Betrieb die sonst übliche Zahl von Arbeitsstunden nicht erreicht wird
  (Kurzarbeit) oder die für mindestens einen Monat oder auf unbestimmte Zeit vereinbarte Beschäftigung
  im Lauf des betreffenden Kalendermonates begonnen oder geendet hat oder unterbrochen wurde;“
* **§ 810 Abs 3 ASVG (Schlussbestimmung zu BGBl. I Nr. 25/2025):** „Der Betrag nach § 5 Abs. 2 erster Satz
  ist abweichend von § 5 Abs. 2 zweiter Satz für das Kalenderjahr 2026 nicht zu vervielfachen.“
* **§ 824 Abs 2a ASVG (Schlussbestimmung zu BGBl. I Nr. 62/2026, Budgetbegleitgesetz 2027-2028):** „Der
  Betrag nach § 5 Abs. 2 erster Satz ist abweichend von § 5 Abs. 2 zweiter Satz für das Kalenderjahr 2027
  nicht zu vervielfachen.“
* **§ 471f ASVG** (`NOR40172563`, Auszug): „wenn deren monatliche allgemeine Beitragsgrundlagen (§ 44 Abs. 2) aus zwei oder
  mehreren geringfügigen Beschäftigungsverhältnissen nach diesem Bundesgesetz oder dem Dienstleistungsscheckgesetz den im § 5
  Abs. 2 angeführten Betrag übersteigen“ (besondere Pflichtversicherung in der Kranken- und Pensionsversicherung; die Beiträge
  dort sind nicht modelliert).
* **§ 7 Z 3 lit a ASVG:** „Nur in den nachstehend angeführten Versicherungen sind von den im § 4
  genannten Personen auf Grund dieses Bundesgesetzes versichert (teilversichert): […] 3. in der
  Unfallversicherung hinsichtlich der nachstehend bezeichneten Tätigkeiten (Beschäftigungsverhältnisse):
  a) die im § 5 Abs. 1 Z. 2 von der Vollversicherung ausgenommenen Beschäftigten;“
* **§ 19a Abs 1 Sätze 1 und 3 ASVG:** „Personen, die von der Vollversicherung gemäß § 5 Abs. 1 Z 2 oder
  Teilversicherung nach § 7 Z 4 ausgenommen und auch sonst weder in der Krankenversicherung noch in der
  Pensionsversicherung nach diesem oder einem anderen Bundesgesetz pflichtversichert sind, können sich,
  solange sie ihren Wohnsitz im Inland haben, auf Antrag in der Kranken- und Pensionsversicherung
  selbstversichern.“ Und: „Ausgeschlossen von dieser Selbstversicherung sind jedoch die im § 123 Abs. 9
  und 10 genannten Personen sowie Personen, die einen bescheidmäßig zuerkannten Anspruch auf eine
  laufende Leistung aus einer eigenen gesetzlichen Pensionsversicherung haben.“
* **§ 18b Abs 1 ASVG:** „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf
  Pflegegeld zumindest in Höhe der Stufe 3 nach § 5 des Bundespflegegeldgesetzes oder nach den
  Bestimmungen der Landespflegegeldgesetze unter erheblicher Beanspruchung ihrer Arbeitskraft in
  häuslicher Umgebung pflegen, können sich, solange sie während des Zeitraumes dieser Pflegetätigkeit
  ihren Wohnsitz im Inland haben, in der Pensionsversicherung selbstversichern. Je Pflegefall kann nur
  eine Person selbstversichert sein.“
* **§ 18b Abs 1a ASVG:** „Die Selbstversicherung ist ausgeschlossen 1. für die Zeit, in der ein
  bescheidmäßig zuerkannter Anspruch auf eine monatlich wiederkehrende Geldleistung aus einer eigenen
  gesetzlichen Pensionsversicherung besteht; 2. für die Zeit einer Pflichtversicherung nach § 8 Abs. 1
  Z 2 lit. j auf Grund des Bezuges eines aliquoten Pflegekarenzgeldes; 3. für die Zeit, in der eine
  Selbstversicherung nach Abs. 1 bereits auf Grund eines anderen Pflegefalles besteht oder eine
  Selbstversicherung nach § 18a vorliegt.“
* **Art. 1 § 1 der Verordnung BGBl. II Nr. 263/2025:** „Für das Kalenderjahr bzw. Beitragsjahr 2026
  wurden ermittelt: 1. die Aufwertungszahl auf Grund des § 108 Abs. 2 ASVG in Verbindung mit § 108a ASVG
  mit 1,073; 2. die tägliche Höchstbeitragsgrundlage auf Grund des § 108 Abs. 3 ASVG mit 231,00 €;“

* **§ 77 Abs 2a ASVG:** „An die Stelle des Betrages von 41,79 € (Anm. 1) tritt ab 1. Jänner eines jeden
  Jahres der unter Bedachtnahme auf § 108 Abs. 6 mit der jeweiligen Aufwertungszahl (§ 108a Abs. 1)
  vervielfachte Betrag.“ Die Anmerkung nennt für 2026 83,49 Euro; BGBl. II Nr. 386/2026 (kundgemacht am
  23. Dezember 2026, abgerufen am 26. Dezember 2026,
  https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html) setzt
  für 2027 in § 77 Abs 2a statt 83,49 Euro den Betrag von 87,33 Euro fest.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfragen `ris.py judikatur "ASVG §4" --gericht Vwgh` und `"ASVG §5 Abs2"` (2742 und 132 Treffer,
je die ersten zehn gesehen). Im Wortlaut des Rechtssatzes VwGH 17. 12. 2024, Ra 2024/08/0124
(ECLI:AT:VWGH:2024:RA2024080124.L01) steht: Nach der Aufhebung der Wortfolge „Abs. 2“ in § 1 Abs. 4 AlVG sind »alle Dienstnehmerinnen und Dienstnehmer, die aus einer oder mehreren Beschäftigungen ein Entgelt
erzielen, das die Geringfügigkeitsgrenze des § 5 Abs. 2 ASVG übersteigt, gemäß § 1 Abs. 1 lit. a AlVG
arbeitslosenversichert«; das Entgelt aus mehreren Beschäftigungen zählt also zusammen (das Modell
wendet dieselbe Summenregel auf § 5 Abs 1 Z 2 ASVG an, dessen Wortlaut „aus einem oder mehreren
Beschäftigungsverhältnissen“ sie trägt). VwGH 3. 7. 2026, Ra 2025/08/0048
(ECLI:AT:VWGH:2026:RA2025080048.L17): »Der Begriff des Entgelts nach § 4 ASVG entspricht dem des
beitragspflichtigen Entgelts nach § 49 ASVG.« (Modell: das Entgelt ist ein Eingabewert in Cent.)

## Befunde

* **Die Grenze 2026: unverändert 551,10 Euro (`grenze2026_wert`), nach § 810 Abs 3 ASVG.** Nach § 5
  Abs 2 Satz 2 wäre der Betrag von 2025 (551,10 Euro, Anmerkung im RIS-Text) mit der Aufwertungszahl 2026
  (1,073) zu vervielfachen, das ergäbe 591,33 Euro. § 810 Abs 3 ASVG (Schlussbestimmung zum
  Budgetbegleitgesetz 2025, BGBl. I Nr. 25/2025) ordnet aber an, dass der Betrag nach § 5 Abs 2 erster
  Satz für 2026 nicht zu vervielfachen ist; dazu passt, dass die Kundmachung für 2026 (BGBl. II
  Nr. 263/2025) § 5 Abs 2 nicht anführt. Die Annahme, der Betrag 2026 sei der unveränderte Betrag
  von 2025 (551,10 Euro), ist die Lesart dieses Wortlauts („nicht zu vervielfachen“); einen
  ausdrücklich genannten Betrag 2026 gibt es nicht. Das Modell weist den aufgewerteten Betrag nur
  als Vergleich aus. Für 2027 gilt Entsprechendes nach § 824 Abs 2a ASVG (`grenze2027_wert`): Der Betrag
  bleibt auch 2027 bei 551,10 Euro; einen ausdrücklich genannten Betrag 2027 gibt es ebenfalls nicht.
* **Genau an der Grenze geringfügig, einen Cent darüber vollversichert (`grenze_genau`):** „kein höheres
  Entgelt als“ heißt `≤`. Wer mit 500 Euro im Monat bei einem Dienstgeber beschäftigt ist, ist
  geringfügig beschäftigt: nur unfallversichert, nicht kranken- und pensionsversichert
  (`fuenfhundert_euro_nur_unfallversichert`).
* **Mehrere Jobs zählen zusammen (`mehrere_jobs_zusammen`):** Zweimal 300 Euro übersteigen gemeinsam die
  Grenze; beide Beschäftigungen sind dann vollversichert, obwohl jede für sich geringfügig wäre.
* **Lehrlinge nie geringfügig (`lehrling_nie_geringfuegig`):** § 5 Abs 1 Z 2 nennt Lehrlinge nicht.
* **Mehr Entgelt macht nie geringfügiger (`geringfuegig_antitoton`):** Ist eine Beschäftigung bei einem
  Entgelt geringfügig, dann auch bei jedem niedrigeren.
* **Pflege naher Angehöriger (`pflege_selbstversicherung_braucht_stufe3`):** Die Selbstversicherung nach
  § 18b setzt Pflegegeld mindestens der Stufe 3 voraus; bei Stufe 1 oder 2 gibt es sie nicht.

**Annahmen:** (1) Der Aufrufer ordnet die Person ein (`Art`): „persönliche und wirtschaftliche
Abhängigkeit“ (§ 4 Abs 2) und die freie Dienstnehmerschaft (§ 4 Abs 4) sind Parameter; `weder` heißt:
kein Tatbestand des § 4 Abs 1 Z 1, 2, 7 oder Abs 4, andere Pflichtversicherungen (GSVG, § 4 Abs 1 Z 6
usw.) sind damit nicht ausgeschlossen. (2) Die sonstigen Ausnahmen (§ 5 Abs 1 Z 1, 3 bis 19, § 6) sind
ein Parameter. (3) Beträge in Cent; die Aufwertung rundet im Modell kaufmännisch, der Vergleichswert 591,33
Euro ist davon unabhängig. (4) „Nahe Angehörige“ und „erhebliche Beanspruchung der Arbeitskraft“ sind
Parameter.

## Nicht modelliert

* Beginn und Ende der Pflichtversicherung stehen in `ASVG/VersicherungsBeginn10` und `ASVG/VersicherungsEnde11`, die
  Teilversicherung nach §§ 7 und 8 in `ASVG/Teilversicherung7`; hier fehlen Meldepflichten und die Pflichtversicherung
  nach GSVG, BSVG, FSVG.
* Die Ausnahmen des § 5 Abs 1 und des § 6 ASVG und die Hausbesorger (§ 5 Abs 3 Z 2) stehen in `ASVG/Vollversicherung4`;
  nicht modelliert sind die Zusammenrechnung für Selbständige (GSVG), die Beitragsgrundlage der Selbstversicherten (§ 76b) und
  die Frage, wer den Beitrag nach § 18b zahlt.
* Die Ausschlussgründe des § 123 Abs 9 und 10 ASVG bei § 19a. Die Selbstversicherung nach §§ 16, 16a, 18a, 19 und die
  Weiterversicherung nach § 17 stehen in `ASVG/FreiwilligeVersicherung16`.
* Die Grenze ab 2028: § 5 Abs 2 Satz 2 gilt dann wieder; die Aufwertung 2028 steht noch nicht fest.
* Die Fassung ab 1. April 2027 (`NOR40281281`, BGBl. I Nr. 89/2026): Abs 1 Z 18 (Zusteller und Zustellerinnen
  von Zeitungen und sonstigen Druckwerken) ist als Ausnahme von der Vollversicherung aufgehoben (Anmerkung im
  RIS: „Z 18 aufgehoben durch VfGH, BGBl. I Nr. 89/2026“). Das Modell nennt die sonstigen Ausnahmen
  nur als Parameter (`sonstigeAusnahme`), ohne einzelne Ziffern: Es ändert sich daher nichts im Modell;
  für Beschäftigungen ab dem 1. April 2027 darf `sonstigeAusnahme` wegen Z 18 nicht mehr gesetzt werden.
  Abs 2 (Geringfügigkeitsgrenze) und Abs 3 bleiben im Wortlaut gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 7, 18b, 19a ASVG, VwGH Ra 2024/08/0124 | `grenze_genau`, `mehrere_jobs_zusammen`, `lehrling_nie_geringfuegig`, `geringfuegig_antitoton`

namespace AustrianLawLean.ASVG.Pflichtversicherung

open BPGG.Pflegegeld

/-- Die Geringfügigkeitsgrenze für 2025 in Cent (§ 5 Abs 2 ASVG, Anmerkung 1: „für 2025: 551,1 €“). -/
def geringfuegigkeitsgrenze2025 : Nat := 55110

/-- Die Aufwertungszahl 2026 in Tausendsteln (Art. 1 § 1 Z 1 der Verordnung BGBl. II Nr. 263/2025:
    1,073). -/
def aufwertungszahl2026 : Nat := 1073

/-- Ein fester Betrag in Cent, vervielfacht mit einer Aufwertungszahl in Tausendsteln und auf Cent
    gerundet (§ 5 Abs 2 Satz 2 mit § 108 Abs 6 ASVG; das Modell rundet kaufmännisch). -/
def aufgewertet (betrag zahl : Nat) : Nat := (betrag * zahl + 500) / 1000

/-- Die Geringfügigkeitsgrenze 2026 in Cent: unverändert 551,10 Euro, weil der Betrag nach § 5 Abs 2
    erster Satz nach § 810 Abs 3 ASVG für 2026 „nicht zu vervielfachen“ ist (die Gleichsetzung mit dem
    Betrag 2025 ist Lesart, siehe Dateikopf). -/
def grenze2026 : Nat := geringfuegigkeitsgrenze2025

/-- Vergleichswert: die Grenze, wenn sie 2026 nach § 5 Abs 2 Satz 2 mit 1,073 aufgewertet worden wäre. -/
def grenze2026Aufgewertet : Nat := aufgewertet geringfuegigkeitsgrenze2025 aufwertungszahl2026

/-- Die Grenze 2026 im Modell (551,10 Euro) und der Vergleichswert bei Aufwertung (591,33 Euro). -/
theorem grenze2026_wert : grenze2026 = 55110 ∧ grenze2026Aufgewertet = 59133 := by
  decide

/-- Die Geringfügigkeitsgrenze 2027 in Cent: unverändert 551,10 Euro, weil der Betrag nach § 5 Abs 2
    erster Satz nach § 824 Abs 2a ASVG für 2027 „nicht zu vervielfachen“ ist (Gleichsetzung mit dem
    Betrag 2026, siehe Dateikopf). -/
def grenze2027 : Nat := grenze2026

/-- § 77 Abs 2a ASVG: monatlicher Beitrag zur Selbstversicherung in der Kranken- und Pensionsversicherung nach
    § 19a für 2026 in Cent (83,49 Euro). -/
def selbstversicherungBeitrag2026 : Nat := 8349

/-- § 77 Abs 2a ASVG: derselbe Beitrag für 2027 in Cent (87,33 Euro, BGBl. II Nr. 386/2026). -/
def selbstversicherungBeitrag2027 : Nat := 8733

/-- **Satz:** Der Beitrag 2027 ist der von 2026 mal der Aufwertungszahl 2027 von 1,046, kaufmännisch auf Cent
    gerundet (§ 108 Abs 6 ASVG). -/
theorem selbstversicherungBeitrag2027_nach_aufwertung :
    (selbstversicherungBeitrag2026 * 1046 + 500) / 1000 = selbstversicherungBeitrag2027 := by
  decide

/-- Die Grenze 2027 gleicht der Grenze 2026 und 2025: 551,10 Euro (§ 810 Abs 3 und § 824 Abs 2a ASVG). -/
theorem grenze2027_wert : grenze2027 = 55110 ∧ grenze2027 = grenze2026 := by
  decide

/-- Wie die Person beschäftigt ist (Eingabe des Aufrufers nach § 4 Abs 1, 2 und 4). -/
inductive Art where
  /-- Dienstnehmer nach § 4 Abs 1 Z 1 mit Abs 2 (persönliche und wirtschaftliche Abhängigkeit). -/
  | dienstnehmer
  /-- Freier Dienstnehmer, der nach § 4 Abs 4 gleichsteht. -/
  | freierDienstnehmer
  /-- Lehrling (§ 4 Abs 1 Z 2). -/
  | lehrling
  /-- Heimarbeiter (§ 4 Abs 1 Z 7). -/
  | heimarbeiter
  /-- Kein Tatbestand des § 4 Abs 1 Z 1, 2, 7 oder Abs 4 (etwa selbständig). -/
  | weder
  deriving DecidableEq, Repr

/-- Eine Beschäftigung im Kalendermonat. -/
structure Beschaeftigung where
  art : Art
  /-- Das im Kalendermonat gebührende Entgelt in Cent (§ 5 Abs 2). -/
  entgelt : Nat
  /-- § 5 Abs 3 Z 1: Das Entgelt bleibt nur wegen Kurzarbeit oder wegen Beginn, Ende oder
      Unterbrechung einer auf mindestens einen Monat oder unbestimmte Zeit vereinbarten Beschäftigung
      im Lauf des Kalendermonats unter der Grenze. -/
  nurTeilmonatOderKurzarbeit : Bool := false
  /-- Eine Ausnahme nach § 5 Abs 1 Z 1, 3 bis 19 oder § 6 ASVG liegt vor. -/
  sonstigeAusnahme : Bool := false
  deriving DecidableEq, Repr

/-- Geringfügig im Sinn des § 5 Abs 1 Z 2, Abs 2 und 3 Z 1 ASVG: Das gebührende Entgelt aus dieser und
    den `andere` Beschäftigungen (Summe in Cent, Personengruppe der Z 2) übersteigt die Grenze nicht,
    und es greift weder Abs 3 Z 1 noch handelt es sich um einen Lehrling (Lehrlinge nennt Z 2 nicht).
    Ohne Tatbestand des § 4 (`weder`) ist nichts „geringfügig beschäftigt“: die Frage stellt sich nicht. -/
def geringfuegig (grenze : Nat) (b : Beschaeftigung) (andere : Nat) : Bool :=
  decide (b.art ≠ .lehrling) && decide (b.art ≠ .weder) && !b.nurTeilmonatOderKurzarbeit &&
    decide (b.entgelt + andere ≤ grenze)

/-- Ergebnis der Prüfung nach §§ 4, 5, 7. -/
inductive Ergebnis where
  /-- Vollversichert in der Kranken-, Unfall- und Pensionsversicherung (§ 4 Abs 1). -/
  | vollversichert
  /-- Nur in der Unfallversicherung teilversichert (§ 5 Abs 1 Z 2 mit § 7 Z 3 lit a). -/
  | nurUnfallversichert
  /-- Von der Vollversicherung nach § 5 Abs 1 (sonstige Z) oder § 6 ausgenommen; die Folge ist nicht
      weiter modelliert. -/
  | ausgenommen
  /-- Kein Tatbestand des § 4: Ob eine andere Pflichtversicherung besteht, ist offen (nicht geprüft). -/
  | keinTatbestand
  deriving DecidableEq, Repr

/-- Die Versicherung aus einer Beschäftigung nach §§ 4, 5, 7 ASVG. -/
def versicherung (grenze : Nat) (b : Beschaeftigung) (andere : Nat) : Ergebnis :=
  if b.art = .weder then .keinTatbestand
  else if b.sonstigeAusnahme then .ausgenommen
  else if geringfuegig grenze b andere then .nurUnfallversichert
  else .vollversichert

/-- § 19a Abs 1: Selbstversicherung in der Kranken- und Pensionsversicherung bei geringfügiger
    Beschäftigung. Eingaben: geringfügig nach § 5 Abs 1 Z 2; Wohnsitz im Inland; sonst in der Kranken-
    oder Pensionsversicherung pflichtversichert; bescheidmäßiger Anspruch auf eigene Pension. -/
def selbstversicherungGeringfuegig (geringfuegig wohnsitzInland sonstPflichtKvOderPv pensionsanspruch :
    Bool) : Bool :=
  geringfuegig && wohnsitzInland && !sonstPflichtKvOderPv && !pensionsanspruch

/-- Die pflegende Person (§ 18b Abs 1 und 1a ASVG). Die Rechtsbegriffe sind Parameter. -/
structure Pflegende where
  /-- Es handelt sich um einen nahen Angehörigen (Begriff nicht abgefragt: Parameter). -/
  naherAngehoeriger : Bool
  /-- Pflege unter erheblicher Beanspruchung der Arbeitskraft in häuslicher Umgebung. -/
  erheblicheBeanspruchung : Bool
  /-- Wohnsitz im Inland während der Pflege. -/
  wohnsitzInland : Bool := true
  /-- Bescheidmäßiger Anspruch auf eine eigene Pension (Abs 1a Z 1). -/
  eigenePension : Bool := false
  /-- Pflichtversicherung wegen aliquoten Pflegekarenzgeldes (Abs 1a Z 2). -/
  pflegekarenzgeld : Bool := false
  /-- Es besteht schon eine Selbstversicherung nach § 18b oder § 18a (Abs 1 Satz 2, Abs 1a Z 3). -/
  schonSelbstversichert : Bool := false
  deriving DecidableEq, Repr

/-- § 18b: Die Selbstversicherung in der Pensionsversicherung ist möglich, wenn die gepflegte Person
    Pflegegeld mindestens der Stufe 3 hat und die Voraussetzungen und Ausschlüsse der Abs 1 und 1a
    zutreffen. -/
def pflegeSelbstversicherung (stufe : Stufe) (p : Pflegende) : Bool :=
  decide (3 ≤ stufe.nr) && p.naherAngehoeriger && p.erheblicheBeanspruchung && p.wohnsitzInland &&
    !p.eigenePension && !p.pflegekarenzgeld && !p.schonSelbstversichert

/-- Befund: „Kein höheres Entgelt als“ die Grenze ist `≤`. Genau auf der Grenze ist die Beschäftigung
    geringfügig, einen Cent darüber vollversichert (ohne weitere Beschäftigung). -/
theorem grenze_genau :
    versicherung grenze2026 { art := .dienstnehmer, entgelt := grenze2026 } 0 = .nurUnfallversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := grenze2026 + 1 } 0 = .vollversichert := by
  decide

/-- Befund (Frage „Bin ich mit 500 Euro im Monat versichert?“): Ein Dienstnehmer mit 500 Euro im Monat
    ist nur unfallversichert; mit 600 Euro vollversichert. -/
theorem fuenfhundert_euro_nur_unfallversichert :
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 50000 } 0 = .nurUnfallversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 60000 } 0 = .vollversichert := by
  decide

/-- Befund: Zwei Beschäftigungen mit je 300 Euro zählen zusammen (600 Euro über der Grenze von 551,10 Euro): beide sind
    vollversichert; jede allein wäre geringfügig. -/
theorem mehrere_jobs_zusammen :
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 30000 } 30000 = .vollversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 30000 } 0 = .nurUnfallversichert := by
  decide

/-- Befund: Ein Lehrling ist auch bei kleinstem Entgelt nie geringfügig beschäftigt. -/
theorem lehrling_nie_geringfuegig (grenze : Nat) (b : Beschaeftigung) (andere : Nat)
    (h : b.art = .lehrling) : geringfuegig grenze b andere = false := by
  simp [geringfuegig, h]

/-- Befund: Ist eine Beschäftigung bei einem Entgelt geringfügig, dann auch bei jedem niedrigeren
    (sonst gleichen) Entgelt: Mehr Entgelt macht nie „geringfügiger“. -/
theorem geringfuegig_antitoton (grenze : Nat) (b b' : Beschaeftigung) (andere : Nat)
    (hart : b.art = b'.art) (hteil : b.nurTeilmonatOderKurzarbeit = b'.nurTeilmonatOderKurzarbeit)
    (h : b.entgelt ≤ b'.entgelt) (hg : geringfuegig grenze b' andere = true) :
    geringfuegig grenze b andere = true := by
  simp only [geringfuegig, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hg ⊢
  obtain ⟨⟨⟨h1, h0⟩, h2⟩, h3⟩ := hg
  exact ⟨⟨⟨by rw [hart]; exact h1, by rw [hart]; exact h0⟩, by rw [hteil]; exact h2⟩, by omega⟩

/-- Befund: Die Vollversicherung tritt (bei einer Beschäftigung ohne sonstige Ausnahme und mit einem
    Tatbestand des § 4) genau dann ein, wenn die Beschäftigung nicht geringfügig ist. -/
theorem voll_iff_nicht_geringfuegig (grenze : Nat) (b : Beschaeftigung) (andere : Nat)
    (h1 : b.art ≠ .weder) (h2 : b.sonstigeAusnahme = false) :
    versicherung grenze b andere = .vollversichert ↔ geringfuegig grenze b andere = false := by
  simp [versicherung, h1, h2]

/-- Befund: Ohne Pflegegeld mindestens der Stufe 3 gibt es keine Selbstversicherung nach § 18b. -/
theorem pflege_selbstversicherung_braucht_stufe3 (s : Stufe) (p : Pflegende)
    (h : pflegeSelbstversicherung s p = true) : 3 ≤ s.nr := by
  simp only [pflegeSelbstversicherung, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.1.1

/-- Beispiele (Nicht-Leerheit): alle vier Ergebnisse, die Selbstversicherung nach § 19a und § 18b in
    beiden Ausgängen. -/
example :
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 200000 } 0 = .vollversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 40000 } 0 = .nurUnfallversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 200000, sonstigeAusnahme := true } 0
      = .ausgenommen ∧
    versicherung grenze2026 { art := .weder, entgelt := 200000 } 0 = .keinTatbestand ∧
    geringfuegig grenze2026 { art := .weder, entgelt := 100 } 0 = false ∧
    versicherung grenze2026 { art := .lehrling, entgelt := 10000 } 0 = .vollversichert ∧
    selbstversicherungGeringfuegig true true false false = true ∧
    selbstversicherungGeringfuegig true true true false = false ∧
    pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true } = true ∧
    pflegeSelbstversicherung .s2 { naherAngehoeriger := true, erheblicheBeanspruchung := true } = false ∧
    pflegeSelbstversicherung .s3
      { naherAngehoeriger := true, erheblicheBeanspruchung := true, eigenePension := true } = false := by
  decide

end AustrianLawLean.ASVG.Pflichtversicherung
