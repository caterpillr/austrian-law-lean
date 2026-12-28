import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.Gebuehren

/-!
# Krankenanstalt: Kostenbeitrag je Verpflegstag (§ 27a KAKuG, § 46a Wr. KAG, Kostenbeitragsverordnung Wien)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (§ 27a KAKuG: 28. Dezember 2026), CC BY 4.0. Krankenanstalten- und Kuranstaltengesetz (KAKuG,
Gesetzesnummer 10010285): § 27a (`NOR40190593`). **Landesrecht Wien:** Wiener Krankenanstaltengesetz 1987 (Gesetzesnummer
20000282): § 46a (`LWI40012480`); Kostenbeitragsverordnung der Wiener Landesregierung (Gesetzesnummer 20000739, LGBl.
für Wien Nr. 71/2025): § 1 (`LWI40017893`), § 2 (`LWI40017894`), in Kraft seit 1. Jänner 2026. Eine kundgemachte künftige
Fassung gibt es nicht (Abfrage von § 46a Wr. KAG und § 1 der Verordnung mit Fassungsdatum 1. Jänner 2028 liefert dieselben
Dokumentnummern; für § 27a KAKuG mit Fassungsdatum 1. Jänner 2027 und 1. Jänner 2030 ebenso).

Zitate Bundesrecht:
* **§ 27a Abs 1 KAKuG:** „Von sozialversicherten Pfleglingen der allgemeinen Gebührenklasse, für deren Anstaltspflege als
  Sachleistung entweder LKF-Gebührenersätze durch den Landesgesundheitsfonds oder Gebührenersätze zur Gänze durch einen
  Träger der Sozialversicherung getragen werden, ist durch den Träger der Krankenanstalt ein Kostenbeitrag in der Höhe von
  3,63 Euro pro Verpflegstag einzuheben. Dieser Beitrag darf pro Pflegling für höchstens 28 Kalendertage in jedem
  Kalenderjahr eingehoben werden.“
* **§ 27a Abs 2 KAKuG:** „Die Landesgesetzgebung wird ermächtigt, ab dem Jahr 2005 den in Abs. 1 genannten Betrag so weit zu
  erhöhen, dass die Summe aller Kostenbeiträge nach Abs. 1 bis 6 maximal zehn Euro (Basis 2005) beträgt.“
* **§ 27a Abs 3 Satz 1 KAKuG:** „Zusätzlich zum Kostenbeitrag gemäß Abs. 1 ist von sozialversicherten Pfleglingen der
  allgemeinen Gebührenklasse, für deren Anstaltspflege als Sachleistung entweder LKF-Gebührenersätze durch den
  Landesgesundheitsfonds oder Gebührenersätze zur Gänze durch einen Träger der Sozialversicherung getragen werden, durch den
  Träger der Krankenanstalt für die Landesgesundheitsfonds ein Beitrag in der Höhe von 1,45 Euro pro Verpflegstag
  einzuheben.“
* **§ 27a Abs 5 Satz 1 und 2 KAKuG:** „Zusätzlich zum Kostenbeitrag gemäß Abs. 1 und zum Beitrag gemäß Abs. 3 ist von
  sozialversicherten Pfleglingen der allgemeinen Gebührenklasse und von Pfleglingen der Sonderklasse ein Beitrag von 0,73
  Euro einzuheben. Dieser Beitrag darf pro Pflegling für höchstens 28 Kalendertage in jedem Kalenderjahr eingehoben werden.“
* **§ 27a Abs 7 KAKuG:** „Die Kostenbeiträge gemäß Abs. 1, 3 und 5 sind für Personen, die das 18. Lebensjahr noch nicht
  vollendet haben, nicht einzuheben.“

Zitate Landesrecht Wien:
* **§ 46a Abs 1 Satz 1 Wr. KAG:** „Von Patientinnen und Patienten der allgemeinen Gebührenklasse, für deren Anstaltspflege
  entweder LKF-Gebührenersätze durch den Wiener Gesundheitsfonds oder Pflegegebührenersätze zur Gänze (kein Selbstbehalt)
  durch einen Sozialversicherungsträger oder durch eine Krankenfürsorgeeinrichtung (§ 2 Abs. 1 Z 2 B-KUVG) getragen werden,
  ist durch den Rechtsträger der Krankenanstalt ein Kostenbeitrag in der Höhe von 3,63 Euro pro Tag, für den
  LKF-Gebührenersätze oder Pflegegebührenersätze zu entrichten sind, einzuheben.“ **Satz 2:** „Dieser Betrag darf pro
  Patientin und pro Patient für höchstens 28 Tage in jedem Kalenderjahr eingehoben werden.“
* **§ 46a Abs 2a Satz 1 Wr. KAG:** „Personen, deren monatliches Nettoeinkommen 853,06 Euro nicht übersteigt und die nicht
  gemäß Abs. 2 von der Leistung des Kostenbeitrages befreit sind, bezahlen den ermäßigten Kostenbeitrag von 6,09 Euro.“
  **Satz 2:** „Dies gilt auch für Ehepaare und Lebensgemeinschaften und eingetragene Partnerschaften, deren gemeinsames
  monatliches Einkommen maximal 1200 Euro beträgt.“ **Satz 3:** „Die genannten Beträge sind für jede unterhaltsberechtigte
  Angehörige oder jeden unterhaltsberechtigten Angehörigen, für die oder den ein Anspruch auf Familienbeihilfe besteht,
  jeweils um 127 Euro zu erhöhen.“
* **§ 46a Abs 5 Satz 1 und 2 Wr. KAG:** „Zusätzlich zum Kostenbeitrag gemäß Abs. 1 ist für jeden Verpflegungstag, für den ein
  Kostenbeitrag gemäß Abs. 1 eingehoben wird, in Fondskrankenanstalten ein Betrag von 1,45 Euro für den Wiener
  Gesundheitsfonds einzuheben. Dieser Betrag darf pro Patientin und pro Patient für höchstens 28 Tage in jedem Kalenderjahr
  eingehoben werden.“
* **§ 46a Abs 6 Satz 1 und 2 Wr. KAG:** „Zusätzlich zu den Kostenbeiträgen gemäß Abs. 1 und 5 ist von sozialversicherten
  Patientinnen und Patienten der allgemeinen Gebührenklasse und von Patientinnen und Patienten der Sonderklasse ein Beitrag
  von 0,73 Euro einzuheben. Dieser Beitrag darf pro Patientin und pro Patient für höchstens 28 Kalendertage in jedem
  Kalenderjahr eingehoben werden.“
* **§ 46a Abs 8 Wr. KAG:** „Die Kostenbeiträge gemäß Abs. 1, 2a, 5 und 6 sind für Personen, die das 18. Lebensjahr noch nicht
  vollendet haben, nicht einzuheben.“
* **§ 1 Kostenbeitragsverordnung Wien:** „Der Kostenbeitrag gemäß § 46a Abs. 1 Wr. KAG in Verbindung mit § 46a Abs. 1a Wr. KAG
  wird mit 13,41 Euro pro Pflegetag festgesetzt.“ **§ 2:** „Der ermäßigte Kostenbeitrag gemäß § 46a Abs. 2a Wr. KAG wird mit
  9,90 Euro pro Pflegetag festgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 20. 2. 2008, 2007/08/0308:** Die Befreiung wegen sozialer Schutzbedürftigkeit gilt nur für den Beitrag nach § 27a. Für
  den Kostenbeitrag nach § 447f Abs 7 ASVG fehlt sie, eine planwidrige Lücke ist das nicht. Auch die geltende Fassung (gelesen am
  28. Dezember 2026) nennt sie nicht, sondern nur Mutterschaft, Organspende, Personen unter 18 und mehr als vier Wochen im Jahr.
* **VwGH 30. 9. 2015, Ra 2014/15/0005:** Die Entschädigung für seltene, schwere Komplikationen ohne Haftung (§ 27a Abs 6 Satz 2) ist
  nach den Erläuterungen im Wesentlichen eine Klarstellung.

Abgefragt am 28. Dezember 2026: Rechtssätze von VwGH, OGH (0 Treffer) und VfGH (0 Treffer) zu `KAKuG §27a`. Zur Lesart, dass der Beitrag von 0,73 Euro
(Abs 5) je Verpflegstag zu bezahlen ist, fand sich daher keine Rechtsprechung (siehe Annahmen).

## Befunde

* **Wien zahlt 13,41 Euro, nicht 3,63 Euro (`wien_hoeher_als_grundsatz`):** Das Grundsatzgesetz nennt 3,63 Euro pro Verpflegstag; die
  Länder dürfen erhöhen. In Wien beträgt der Kostenbeitrag 2026 laut Kostenbeitragsverordnung 13,41 Euro pro Pflegetag, der
  ermäßigte 9,90 Euro. Dazu kommen in Wien 1,45 Euro (Fondskrankenanstalt) und 0,73 Euro je Verpflegstag
  (`wien_tagessatz_normal`, `wien_tagessatz_ermaessigt`).
* **Höchstens 28 Tage im Kalenderjahr (`hoechstens_28_tage`, `mehr_tage_nie_weniger`):** Kein Pflegling zahlt für mehr als 28
  Kalendertage im Jahr; mehr Tage kosten nie weniger, aber nie mehr als für 28 Tage (Wien: höchstens 28 mal 15,59 Euro =
  436,52 Euro).
* **Verlegung in ein anderes Spital (`verlegung_nur_einmal_zahlen`):** Den Tag der Verlegung verrechnet nur das Spital, in das der
  Patient kommt.
* **Woher die 7,82 Euro kommen (`hoechstbeitrag_2005`):** Für 2005 durften alle drei Beiträge zusammen zehn Euro nicht übersteigen. Nach
  Abzug von 1,45 und 0,73 Euro bleiben für den Kostenbeitrag 7,82 Euro. Diesen Betrag nennen mehrere Landesgesetze.
* **Schwere Komplikation ohne Fehler (`entschaedigung_ohne_haftung`):** Das Land muss auch dann eine Entschädigung vorsehen, wenn das
  Spital nicht haftet, die Komplikation aber selten und schwer war und erheblich geschadet hat.
* **Kinder zahlen nichts (`unter_achtzehn_zahlt_nichts`):** Wer das 18. Lebensjahr nicht vollendet hat, zahlt weder im
  Grundsatzgesetz noch in Wien einen der Beiträge.

**Annahmen:** (1) Die Beträge sind in Cent angegeben. (2) Lesart: Der Beitrag von 0,73 Euro (§ 27a Abs 5 KAKuG, § 46a Abs 6
Wr. KAG) wird je Verpflegstag eingehoben, weil das Gesetz die Einhebung auf höchstens 28 Kalendertage im Jahr begrenzt; der Wortlaut
sagt „ein Beitrag von 0,73 Euro“ ohne ausdrücklich „pro Verpflegstag“ zu sagen. Dafür spricht, dass § 27a Abs 2 KAKuG die „Summe aller
Kostenbeiträge nach Abs. 1 bis 6“ mit zehn Euro begrenzt (Abs 1 und 3 gelten je Verpflegstag) und § 46a Abs 4 Satz 2 Wr. KAG die Summe der
Beiträge nach Abs 1, 5 und 6 mit „10 Euro pro Kalendertag“ vergleicht; Rechtsprechung dazu fand sich nicht. (3) Die Ausnahmen (Mutterschaft, Organspende, anderer
bundesgesetzlicher Kostenbeitrag, besondere soziale Schutzbedürftigkeit) sind ein Wahrheitswert; die soziale Schutzbedürftigkeit ist
eine Wertung. (4) Die Einkommensgrenzen des § 46a Abs 2a Wr. KAG gelten im Wortlaut des Gesetzes (853,06, 1 200 und 127 Euro); die Verordnung
(§§ 1 und 2) setzt nur die beiden Kostenbeiträge fest (13,41 statt 3,63 und 7,82 Euro in Abs 1 und 1a; 9,90 statt 6,09 Euro in Abs 2a),
nicht die Einkommensgrenzen, und Abs 4 nennt nur „den Kostenbeitrag nach Abs. 1 in Verbindung mit Abs. 1a sowie nach Abs. 2a“. Ob die
Einkommensgrenzen mitvalorisiert werden, steht weder im Gesetz noch in der Verordnung (nicht entschieden). (4a) Der ermäßigte Kostenbeitrag
(Abs 2a) wird wie ein Kostenbeitrag nach Abs 1 behandelt: Die 1,45 Euro (Abs 5: „für jeden Verpflegungstag, für den ein Kostenbeitrag
gemäß Abs. 1 eingehoben wird“) und die 0,73 Euro (Abs 6) kommen dazu (Lesart, keine Rechtsprechung). (5) Die Wiener Zahlen gelten
für das Jahr 2026 (Fassung vom 9. Dezember 2026); die Valorisierung zum 1. Jänner 2027 steht (noch) nicht im RIS (Verordnungen werden zum
Jahreswechsel kundgemacht, § 46a Abs 4 Wr. KAG). Beispiele und Fall rechnen daher mit Verpflegstagen im Jahr 2026.

## Nicht modelliert

* Die anderen Länder: Steiermark, Oberösterreich, Salzburg und Tirol stehen in `StKAG/Kostenbeitrag.lean`, `OoeKAG/Kostenbeitrag.lean`,
  `SKAG/Kostenbeitrag.lean` und `TirKAG/Kostenbeitrag.lean`; Niederösterreich, Kärnten, Burgenland und Vorarlberg sind nicht gelesen.
  Nicht modelliert sind ferner die Valorisierung nach § 46a Abs 4 Wr. KAG, die Berechnung des monatlichen Nettoeinkommens
  (§ 46a Abs 2b), das Eintreiben, Begleitpersonen, Sonderklassegebühren, weitere Entgelte und die
  Pflegegebühr (dazu `KAKuG/Gebuehren.lean`).
* @nicht-modelliert 10010285/p27a/abs4/satz1: Jährliche Anpassung an den Verbraucherpreisindex 1986, die Indexwerte stehen nicht im Gesetz.
* @nicht-modelliert 10010285/p27a/abs4/satz2: Übergang für 2005 und 2006, wenn die Anpassung die zehn Euro überstiegen hätte.
* Wie viel jemand als Entschädigung bekommt und wer darüber entscheidet, steht im Landesrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27a KAKuG, § 46a Wr. KAG, Wr. Kostenbeitragsverordnung (Kostenbeitrag je Verpflegstag) | `unter_achtzehn_zahlt_nichts`, `hoechstens_28_tage`, `mehr_tage_nie_weniger`, `nie_mehr_als_28_tage`, `wien_tagessatz_normal`, `wien_tagessatz_ermaessigt`, `wien_hoeher_als_grundsatz`, `verlegung_nur_einmal_zahlen`, `hoechstbeitrag_2005`, `entschaedigung_ohne_haftung`, `keinen_kostenbeitrag_zahlen`, `befreit_zahlt_null`

namespace AustrianLawLean.KAKuG.Kostenbeitrag

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Gebührenklasse des Pfleglings. -/
inductive Klasse where
  | allgemein
  | sonderklasse
  deriving DecidableEq, Repr

/-- Der Pflegling mit den Merkmalen, auf die es für den Kostenbeitrag ankommt. Keine Voreinstellungen. -/
structure Pflegling where
  /-- Vollendete Lebensjahre. -/
  alter : Nat
  /-- Gebührenklasse. -/
  klasse : Klasse
  /-- Sozialversichert (oder durch eine Krankenfürsorgeeinrichtung gedeckt). -/
  sozialversichert : Bool
  /-- Die Anstaltspflege wird als Sachleistung durch LKF-Gebührenersätze des Gesundheitsfonds oder zur Gänze durch
      einen Sozialversicherungsträger getragen (kein Selbstbehalt). -/
  sachleistungGetragen : Bool
  /-- Die Anstalt ist eine Fondskrankenanstalt (Wien, Abs 5). -/
  fondskrankenanstalt : Bool
  /-- Ausnahme: anderer bundesgesetzlicher Kostenbeitrag, Mutterschaft, Organspende oder besondere soziale
      Schutzbedürftigkeit (Wertung). -/
  ausgenommen : Bool
  deriving DecidableEq, Repr

/-- Höchstens so viele Kalendertage je Kalenderjahr dürfen die Beiträge eingehoben werden (§ 27a Abs 1 und 5 KAKuG,
    § 46a Abs 1, 5 und 6 Wr. KAG). -/
def hoechsttage : Nat := 28

/-- Die Beitragsätze in Cent je Verpflegstag: der Kostenbeitrag, der Beitrag für den Gesundheitsfonds und der Beitrag für
    Entschädigungen. -/
structure Saetze where
  /-- Kostenbeitrag (Abs 1). -/
  kostenbeitrag : Nat
  /-- Beitrag für den Gesundheitsfonds (Abs 3; Wien Abs 5). -/
  fonds : Nat
  /-- Beitrag für Entschädigungen (Abs 5; Wien Abs 6). -/
  entschaedigung : Nat
  deriving DecidableEq, Repr

/-- Die Sätze des Grundsatzgesetzes (§ 27a Abs 1, 3 und 5 KAKuG): 3,63 Euro, 1,45 Euro, 0,73 Euro. -/
def grundsatz : Saetze := ⟨363, 145, 73⟩

/-- Die Sätze in Wien 2026: 13,41 Euro (§ 1 der Verordnung), 1,45 Euro (§ 46a Abs 5 Wr. KAG), 0,73 Euro (Abs 6). -/
def wien : Saetze := ⟨1341, 145, 73⟩

/-- Die Sätze in Wien 2026 bei ermäßigtem Kostenbeitrag: 9,90 Euro (§ 2 der Verordnung), sonst wie `wien`. -/
def wienErmaessigt : Saetze := ⟨990, 145, 73⟩

/-- Der Kostenbeitrag nach Abs 1 fällt an: sozialversichert, allgemeine Gebührenklasse, Sachleistung getragen, volljährig,
    keine Ausnahme. -/
def Pflegling.kostenbeitragPflichtig (p : Pflegling) : Bool :=
  decide (18 ≤ p.alter) && !p.ausgenommen && p.sozialversichert && decide (p.klasse = .allgemein) &&
    p.sachleistungGetragen

/-- Der Entschädigungsbeitrag fällt an: volljährig, keine Ausnahme, sozialversichert in der allgemeinen Klasse oder
    Sonderklasse (Abs 5). -/
def Pflegling.entschaedigungPflichtig (p : Pflegling) : Bool :=
  decide (18 ≤ p.alter) && !p.ausgenommen &&
    ((p.sozialversichert && decide (p.klasse = .allgemein)) || decide (p.klasse = .sonderklasse))

/-- Grundsatzgesetz § 27a Abs 1, 3, 5, 7: Betrag je Verpflegstag in Cent bei den Sätzen `s`: Kostenbeitrag und
    Fondsbeitrag, wenn Abs 1 gilt, dazu der Entschädigungsbeitrag, wenn Abs 5 gilt. Das gilt für öffentliche und gemeinnützige
    Spitäler, für andere private nennt § 40 den § 27a nicht (`tagessatzImSpital`).
    * @key 10010285/p27a/abs1/satz1
    * @key 10010285/p27a/abs3/satz1
    * @key 10010285/p27a/abs5/satz1
    * @key 10010285/p27a/abs7 -/
def tagessatz (s : Saetze) (p : Pflegling) : Nat :=
  (if p.kostenbeitragPflichtig then s.kostenbeitrag + s.fonds else 0) +
    (if p.entschaedigungPflichtig then s.entschaedigung else 0)

/-- Wien § 46a Abs 5: Der Fondsbeitrag kommt nur in Fondskrankenanstalten dazu. -/
def wienTagessatz (s : Saetze) (p : Pflegling) : Nat :=
  (if p.kostenbeitragPflichtig then s.kostenbeitrag + (if p.fondskrankenanstalt then s.fonds else 0) else 0) +
    (if p.entschaedigungPflichtig then s.entschaedigung else 0)

/-- Die einhebbaren Tage: höchstens 28 Kalendertage im Jahr, abzüglich der im Jahr schon verrechneten Tage.
    * @key 10010285/p27a/abs1/satz2
    * @key 10010285/p27a/abs3/satz2
    * @key 10010285/p27a/abs5/satz2 -/
def einhebbareTage (verpflegstage schonVerrechnet : Nat) : Nat := min verpflegstage (hoechsttage - schonVerrechnet)

/-- Betrag in Cent für verpflegstage Verpflegstage bei Tagessatz `satz`, wenn im Kalenderjahr schon schonVerrechnet
    Tage verrechnet wurden. -/
def betrag (satz verpflegstage schonVerrechnet : Nat) : Nat := einhebbareTage verpflegstage schonVerrechnet * satz

/-- Wien § 46a Abs 2a: Die Berechtigung zum ermäßigten Kostenbeitrag nach dem Einkommen: Einzelperson bis 853,06 Euro
    (85 306 Cent), Ehepaar, Lebensgemeinschaft oder eingetragene Partnerschaft bis 1 200 Euro (120 000 Cent) gemeinsam; je
    unterhaltsberechtigter Angehöriger mit Anspruch auf Familienbeihilfe 127 Euro (12 700 Cent) mehr. `nettoCent` ist das
    monatliche Nettoeinkommen (gemeinsames Einkommen bei Paaren). -/
def wienErmaessigtBerechtigt (paar : Bool) (nettoCent angehoerigeMitFamilienbeihilfe : Nat) : Bool :=
  decide (nettoCent ≤ (if paar then 120000 else 85306) + 12700 * angehoerigeMitFamilienbeihilfe)

/-- Befund (§ 27a Abs 7 KAKuG, § 46a Abs 8 Wr. KAG): Wer das 18. Lebensjahr nicht vollendet hat, zahlt nichts. -/
theorem unter_achtzehn_zahlt_nichts (s : Saetze) (p : Pflegling) (h : p.alter < 18) :
    tagessatz s p = 0 ∧ wienTagessatz s p = 0 := by
  have h1 : p.kostenbeitragPflichtig = false := by
    simp [Pflegling.kostenbeitragPflichtig]; omega
  have h2 : p.entschaedigungPflichtig = false := by
    simp [Pflegling.entschaedigungPflichtig]; omega
  simp [tagessatz, wienTagessatz, h1, h2]

/-- Befund (§ 27a Abs 1 und 5): Höchstens 28 Kalendertage im Jahr. -/
theorem hoechstens_28_tage (v b : Nat) : einhebbareTage v b ≤ 28 := by
  unfold einhebbareTage hoechsttage
  omega

/-- Befund (§ 27a Abs 1): Mehr Verpflegstage kosten nie weniger. -/
theorem mehr_tage_nie_weniger (satz v v' b : Nat) (h : v ≤ v') : betrag satz v b ≤ betrag satz v' b := by
  unfold betrag einhebbareTage
  exact Nat.mul_le_mul_right _ (by omega)

/-- Befund (§ 27a Abs 1): Mehr als 28 Tage im Jahr kosten nie mehr als 28 Tage. -/
theorem nie_mehr_als_28_tage (satz v b : Nat) : betrag satz v b ≤ betrag satz 28 0 := by
  unfold betrag einhebbareTage hoechsttage
  exact Nat.mul_le_mul_right _ (by omega)

/-- Eine Erwachsene in der allgemeinen Gebührenklasse, sozialversichert, Sachleistung, Fondskrankenanstalt, keine Ausnahme. -/
def erwachsene : Pflegling :=
  { alter := 40, klasse := .allgemein, sozialversichert := true, sachleistungGetragen := true,
    fondskrankenanstalt := true, ausgenommen := false }

/-- Befund (§ 46a Wr. KAG, Verordnung): In Wien kostet ein Verpflegstag 13,41 + 1,45 + 0,73 = 15,59 Euro (1 559 Cent). -/
theorem wien_tagessatz_normal : wienTagessatz wien erwachsene = 1559 := by
  decide

/-- Befund (§ 46a Abs 2a Wr. KAG, Verordnung): Bei ermäßigtem Kostenbeitrag kostet ein Verpflegstag in Wien
    9,90 + 1,45 + 0,73 = 12,08 Euro (1 208 Cent). -/
theorem wien_tagessatz_ermaessigt : wienTagessatz wienErmaessigt erwachsene = 1208 := by
  decide

/-- Befund (§ 27a Abs 1 KAKuG, § 46a Wr. KAG): Der Wiener Tagessatz liegt über dem des Grundsatzgesetzes
    (3,63 + 1,45 + 0,73 = 5,81 Euro, also 581 Cent). -/
theorem wien_hoeher_als_grundsatz :
    tagessatz grundsatz erwachsene = 581 ∧ wienTagessatz wien erwachsene = 1559 ∧
    tagessatz grundsatz erwachsene < wienTagessatz wien erwachsene := by
  decide

/-- Beispiele für beide Ausgänge der Pflicht: Eine Person in der Sonderklasse zahlt nur den Entschädigungsbeitrag, ein
    Kind nichts, eine Person mit Ausnahme (etwa Mutterschaft) nichts, die Sozialversicherte in der allgemeinen Klasse alles. -/
example :
    wienTagessatz wien { erwachsene with klasse := .sonderklasse } = 73 ∧
    wienTagessatz wien { erwachsene with alter := 17 } = 0 ∧
    wienTagessatz wien { erwachsene with ausgenommen := true } = 0 ∧
    wienTagessatz wien { erwachsene with sachleistungGetragen := false } = 73 ∧
    wienTagessatz wien { erwachsene with fondskrankenanstalt := false } = 1414 := by
  decide

/-- Beispiele für die Grenzen: Ab dem 18. Geburtstag fallen alle Beiträge an. Wer in der allgemeinen Klasse nicht sozialversichert ist,
    zahlt keinen davon. -/
example :
    tagessatz grundsatz { erwachsene with alter := 18 } = 581 ∧ tagessatz grundsatz { erwachsene with alter := 17 } = 0 ∧
    tagessatz grundsatz { erwachsene with sozialversichert := false } = 0 := by
  decide

/-- Beispiele (§ 46a Abs 2a Wr. KAG): Einzelperson mit 853,06 Euro berechtigt, mit 853,07 Euro nicht; Ehepaar mit 1 200 Euro
    berechtigt; mit einem Kind mit Familienbeihilfe erhöht sich die Grenze der Einzelperson auf 980,06 Euro. -/
example :
    wienErmaessigtBerechtigt false 85306 0 = true ∧ wienErmaessigtBerechtigt false 85307 0 = false ∧
    wienErmaessigtBerechtigt true 120000 0 = true ∧ wienErmaessigtBerechtigt false 98006 1 = true ∧
    wienErmaessigtBerechtigt false 98007 1 = false ∧ wienErmaessigtBerechtigt true 120001 0 = false ∧
    wienErmaessigtBerechtigt false 110706 2 = true ∧ wienErmaessigtBerechtigt false 110707 2 = false := by
  decide

/-- Beispiele für den Betrag: Zehn Tage in Wien kosten 155,90 Euro; wer schon 25 Tage im Jahr verrechnet hat, zahlt nur
    für drei weitere Tage. -/
example : betrag 1559 10 0 = 15590 ∧ betrag 1559 10 25 = 4677 ∧ betrag 1559 10 28 = 0 := by
  decide

/-! ## Ausnahmen, Verlegung, Höchstgrenze, Entschädigung (§ 27a Abs 1 bis 6 KAKuG) -/

/-- Umstand, der von den Beiträgen befreien kann. -/
inductive Befreiung where
  /-- Für die Person wird schon ein Kostenbeitrag nach einem anderen Bundesgesetz bezahlt. -/
  | andererKostenbeitrag
  /-- Mutterschaft, eine Krankheit damit oder eine Folge der Geburt. -/
  | mutterschaft
  | organspende
  /-- Besondere soziale Schutzbedürftigkeit. Zu berücksichtigen sind Familie, Einkommen, Vermögen, Art und Dauer der Krankheit. -/
  | sozialSchutzbeduerftig (gegeben : Wertung)
  deriving DecidableEq, Repr

/-- § 27a Abs 1, 3 und 5, je Satz 3: Befreit einer dieser Umstände von den Beiträgen? `landBefreitWeitere`: Das Landesgesetz befreit
    die Person aus einem anderen Grund, das Gesetz nennt seine Gruppen mit „jedenfalls“. Personen unter 18 zahlen schon nach Abs 7
    nichts, das rechnet `tagessatz`. Beides zusammen steht in `tagessatzImSpital`.
    * @key 10010285/p27a/abs1/satz3
    * @key 10010285/p27a/abs3/satz3
    * @key 10010285/p27a/abs5/satz3 -/
def befreit (landBefreitWeitere : Bool) (b : List Befreiung) : Wertung :=
  b.foldr (fun u w => oder (match u with
    | .andererKostenbeitrag | .mutterschaft | .organspende => .ja
    | .sozialSchutzbeduerftig gegeben => gegeben) w) (ofBool landBefreitWeitere)

/-- **Wer keinen Kostenbeitrag zahlt:** Mutterschaft, Organspende, ein anderer Kostenbeitrag und soziale Schutzbedürftigkeit befreien. Das Land kann weitere Gruppen befreien. -/
theorem keinen_kostenbeitrag_zahlen :
    [Befreiung.andererKostenbeitrag, .mutterschaft, .organspende, .sozialSchutzbeduerftig .ja].all (fun b => befreit false [b] == .ja) = true ∧
    befreit false [.sozialSchutzbeduerftig .nein] = .nein ∧ befreit false [.sozialSchutzbeduerftig .offen] = .offen ∧ befreit true [] = .ja ∧ befreit false [] = .nein := by decide

/-- § 27a Abs 1, 3, 5 und 7: Beitrag je Spitalstag in Cent in diesem Spital, mit den Befreiungen `b` und dem Alter. Das Feld `ausgenommen` von `p`
    zählt hier nicht, es folgt aus `befreit`. `none`: Das Spital ist privat und nicht gemeinnützig (§ 40 nennt § 27a dafür nicht), oder
    die Befreiung ist `offen` und es kommt auf sie an. -/
def tagessatzImSpital (sp : Gebuehren.Spital) (s : Saetze) (landBefreitWeitere : Bool) (b : List Befreiung) (p : Pflegling) : Option Nat :=
  let voll := tagessatz s { p with ausgenommen := false }
  if Gebuehren.gebuehrenregelnGelten sp then (match befreit landBefreitWeitere b with
    | .ja => some 0
    | .nein => some voll
    | .offen => if voll = 0 then some 0 else none)
  else none

/-- **Welche Spitäler:** Der Kostenbeitrag gilt in öffentlichen und gemeinnützigen Spitälern. -/
theorem kostenbeitrag_in_welchem_spital :
    tagessatzImSpital .oeffentlich grundsatz false [] erwachsene = some 581 ∧ tagessatzImSpital .gemeinnuetzig grundsatz false [] erwachsene = some 581 ∧
    tagessatzImSpital .oeffentlich grundsatz false [] { erwachsene with fondskrankenanstalt := false } = some 581 ∧
    tagessatzImSpital .sonstigesPrivat grundsatz false [] erwachsene = none := by decide

/-- **Befreit heißt null Euro:** Wer befreit ist, zahlt keinen der drei Beiträge. Unter 18 kommt es auf eine Befreiung nicht an. Ist offen, ob jemand sozial schutzbedürftig ist, ist bei Erwachsenen auch der Betrag offen. -/
theorem befreit_zahlt_null :
    [Befreiung.andererKostenbeitrag, .mutterschaft, .organspende, .sozialSchutzbeduerftig .ja].all (fun b => tagessatzImSpital .oeffentlich grundsatz false [b] erwachsene == some 0) = true ∧
    tagessatzImSpital .oeffentlich grundsatz true [] erwachsene = some 0 ∧ tagessatzImSpital .oeffentlich grundsatz false [.sozialSchutzbeduerftig .nein] erwachsene = some 581 ∧
    tagessatzImSpital .oeffentlich grundsatz false [.sozialSchutzbeduerftig .offen] erwachsene = none ∧
    [Befreiung.sozialSchutzbeduerftig .nein, .sozialSchutzbeduerftig .offen].all (fun b => tagessatzImSpital .oeffentlich grundsatz false [b] { erwachsene with alter := 17 } == some 0) = true ∧
    tagessatzImSpital .oeffentlich grundsatz false [] { erwachsene with ausgenommen := true } = some 581 := by decide

/-- § 27a Abs 1, 3 und 5, je Satz 4: Für wie viele Tage darf bei einer Verlegung das erste und das zweite Spital den Beitrag einheben?
    `ersteTage` und `zweiteTage` zählen beide den Tag der Verlegung mit. `schonVerrechnet`: Tage davor im selben Kalenderjahr.
    * @key 10010285/p27a/abs1/satz4
    * @key 10010285/p27a/abs3/satz4
    * @key 10010285/p27a/abs5/satz4 -/
def tageBeiVerlegung (ersteTage zweiteTage schonVerrechnet : Nat) : Nat × Nat :=
  let erstes := einhebbareTage (ersteTage - 1) schonVerrechnet
  (erstes, einhebbareTage zweiteTage (schonVerrechnet + erstes))

/-- **Verlegung in ein anderes Spital:** Den Tag der Verlegung verrechnet nur das zweite Spital. Wer fünf Tage im ersten und vier im zweiten liegt, zahlt für acht Tage, nicht für neun. Mehr als 28 Tage im Jahr werden es auch so nicht. -/
theorem verlegung_nur_einmal_zahlen :
    tageBeiVerlegung 5 4 0 = (4, 4) ∧ tageBeiVerlegung 5 4 22 = (4, 2) ∧ tageBeiVerlegung 1 4 0 = (0, 4) := by decide

/-- § 27a Abs 2: Durfte das Land den Kostenbeitrag für 2005 so festsetzen? In Cent. Es durfte die 3,63 Euro nur erhöhen, und alle drei
    Beiträge zusammen durften zehn Euro nicht übersteigen. Für spätere Jahre kommt die Anpassung an den Preisindex dazu.
    * @key 10010285/p27a/abs2 -/
def kostenbeitragZulaessig2005 (cent : Nat) : Bool :=
  decide (grundsatz.kostenbeitrag ≤ cent) && decide (cent + grundsatz.fonds + grundsatz.entschaedigung ≤ 1000)

/-- **Woher die 7,82 Euro kommen:** Das ist der höchste Kostenbeitrag, der 2005 neben 1,45 und 0,73 Euro erlaubt war. -/
theorem hoechstbeitrag_2005 : kostenbeitragZulaessig2005 782 = true ∧ kostenbeitragZulaessig2005 783 = false ∧
    kostenbeitragZulaessig2005 363 = true ∧ kostenbeitragZulaessig2005 362 = false := by decide

/-- Haftet das Spital für den Schaden aus der Behandlung? -/
inductive Haftung where
  | eindeutig
  | nichtEindeutig
  | keine
  deriving DecidableEq, Repr

/-- Woher der Patient Geld bekommen kann. -/
inductive Entschaedigung where
  /-- Vom Spital als Schadenersatz. -/
  | schadenersatz
  /-- Aus dem Topf, in den die Patienten 0,73 Euro einzahlen. Ob und wie viel, regelt das Land. -/
  | patientenentschaedigung
  /-- § 27a sagt es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27a Abs 6: Wofür ist der Topf für Behandlungsschäden da? `seltenUndSchwer`: seltene, schwerwiegende Komplikation. `erheblichGeschaedigt`: Sie hat zu einer erheblichen Schädigung geführt. Für private Spitäler, die nicht gemeinnützig sind, ist es `offen`.
    * @key 10010285/p27a/abs6/satz1
    * @key 10010285/p27a/abs6/satz2 -/
def entschaedigung (sp : Gebuehren.Spital) (h : Haftung) (seltenUndSchwer erheblichGeschaedigt : Wertung) : Entschaedigung :=
  if h = .eindeutig then .schadenersatz
  else if Gebuehren.gebuehrenregelnGelten sp && (h = .nichtEindeutig || und seltenUndSchwer erheblichGeschaedigt = .ja) then .patientenentschaedigung
  else .offen

/-- **Schwere Komplikation ohne Fehler:** Haftet das Spital nicht oder ist das unklar, kommt die Entschädigung aus dem Topf der Patienten in Frage. Ohne Haftung muss die Komplikation selten und schwer gewesen sein und erheblich geschadet haben. -/
theorem entschaedigung_ohne_haftung :
    entschaedigung .oeffentlich .keine .ja .ja = .patientenentschaedigung ∧ entschaedigung .oeffentlich .keine .nein .ja = .offen ∧ entschaedigung .oeffentlich .keine .ja .nein = .offen ∧
    entschaedigung .gemeinnuetzig .nichtEindeutig .nein .nein = .patientenentschaedigung ∧ entschaedigung .sonstigesPrivat .nichtEindeutig .ja .ja = .offen ∧
    entschaedigung .sonstigesPrivat .eindeutig .nein .nein = .schadenersatz := by decide

end AustrianLawLean.KAKuG.Kostenbeitrag
