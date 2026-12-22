import AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug

/-!
# Allaussagen zu Krankengeld, Wochengeld, Beitrag und Abgeltung der Leistungsbezieher (Art. 2 §§ 41 bis 43a AlVG)

Ergänzt `AlVG.KrankenversicherungLeistungsbezug`. Dort prüfen die Sätze die Rechenregeln an einzelnen Werten (`abgeltungstage_beispiele`,
`monatsabgeltung_beispiele`, `beitragssatz_grenzfaelle`, `einmalzahlung_beispiele`, `wochengeld_nh_beispiele`). Dieses Modul beweist dieselben
Regeln **für alle Eingaben** im Rahmen des Modells; die Definitionen des Grundmoduls bleiben unverändert.

Fassung und Wortlaut: siehe `AlVG.KrankenversicherungLeistungsbezug` (RIS, geltende Fassung vom 16. Dezember 2026, Arbeitslosenversicherungsgesetz 1977,
Gesetzesnummer `10008407`; Art. 2 § 41 `NOR40240907`, § 42 `NOR40269863`, § 43a `NOR40210707`). Dieses Modul zitiert den Gesetzestext nicht neu;
jede Aussage unten bezieht sich auf die Definition im Grundmodul, die den Wortlaut dort wörtlich nennt.

Was bewiesen ist (alle Sätze mit Allquantor, Beispiele mit konkreten Zahlen stehen jeweils darunter):

* **Abgeltung ab dem vierten Tag** (§ 42 Abs 2 Satz 1): `abgeltungstage_null_gdw` (null genau bis zum dritten Tag), `abgeltungstage_succ` (ab dem vierten Tag
  zählt jeder weitere Tag genau einmal).
* **Zwölftel und Ausgleich** (§ 42 Abs 2 Satz 2 und 3): `zwoelf_monate_unter_jahresaufwand` und `jahresaufwand_unter_zwoelf_monate_plus_elf` (die Abrundung
  verliert höchstens elf Einheiten), `ausgleich_nach_zwoelf_monaten` (bei gleicher Grundlage im Zweitvorjahr und im Vorjahr ist der Ausgleich nie negativ und
  höchstens elf; er ist genau der Rest der Division).
* **Beitragssatz** (§ 42 Abs 1 und Abs 5 Satz 1): `beitragssatz_grenzen`, `beitragssatz_2005_bis_2007`, `beitragssatz_2005_2007_niedriger` und
  `beitragssatz_vor_2005` (Modellverhalten für Jahre vor 2005, keine Aussage über das damalige Recht), `beitragssatz_ab_2008`, `beitrag_mono_leistung`, `beitrag_anti_zusatzbetrag`, `beitrag_null_nur_zusatzbetrag`, `beitrag_ab_2008_linear`.
* **Krankengeld** (§ 41 Abs 1 Satz 1): `krankengeld_hoechstens_bezug`, `krankengeld_gdw_basis`, `krankengeld_basis_gleich`, `krankengeld_pensionsvorschuss`, `krankengeld_z3_unerheblich` (die Beantragung nach § 23 Abs 1 Z 2
  wirkt nur beim Pensionsvorschuss).
* **Wochengeld** (§ 41 Abs 1 Satz 2 und 3): `wochengeld_allgemein` und `wochengeld_asvg_sonst_unerheblich` (nur Rechnung nach Satz 2),
  `wochengeld_nh_untere_schranken`, `wochengeld_nh_gdw` (die Vergleichsrechnung bringt genau dann nichts, wenn der Arbeitsverdienst hundertfach höchstens das 1,8-fache der Notstandshilfe
  hundertfach ist), `wochengeld_nh_mono`, `wochengeld_nh_mono_notstandshilfe`, `arbeitsverdienst_kbg_hoechstens`, `arbeitsverdienst_ohne_zusatzbetrag`.
* **Einmalzahlungen** (§ 41 Abs 5 und 6): `tageImFenster_hoechstens`, `tageImFenster_mono_bis`, `tageImFenster_mono_von`, `einmalzahlung_jaenner_mono_bis`,
  `einmalzahlung_jaenner_staffel_gdw`, `einmalzahlung_jaenner_ohne_anschluss`, `einmalzahlung_dezember_gdw`, `einmalzahlung_dezember_mono_bis`.
* **Abgeltung der Schutzfrist** (§ 43a Abs 1): `abgeltung_additiv`, `faelligkeit_letzter_februartag`, `rechtzeitig_nach_februar_nie`, `rechtzeitig_bis_februar` (beide in der Lesart des Grundmoduls: kein Verschieben der Frist auf einen Werktag, denn es ist ein Zahlungstermin zwischen Rechtsträgern).

**Welche Sätze nur die Definition entfalten (ausgewiesen):** `abgeltungstage_null_gdw`, `einmalzahlung_jaenner_staffel_gdw`, `einmalzahlung_dezember_gdw`, `krankengeld_basis_gleich`, `wochengeld_allgemein`, `wochengeld_asvg_sonst_unerheblich`, `beitrag_ab_2008_linear` und `abgeltung_additiv` sagen für alle Eingaben, was die Definition ohnehin festlegt; sie halten die Rechenregel gegen Verschiebungen fest. Aussagekräftig im Sinn einer Eigenschaft sind die Monotonie-, Schranken- und Nicht-Monotonie-Sätze.

**Geltung:** § 42 in der hier verwendeten Fassung `NOR40269863` gilt bis 31. Dezember 2026. Wenn ein Satz oder eine Frage von „jedem Jahr ab 2008“ spricht, ist
das eine Aussage über `beitragssatz` dieser Fassung, nicht über spätere Änderungen (die Fassung ab 1. Jänner 2027, `NOR40269908`, nennt 7,65 vH schon in Abs 1; ihr Abs 5 betrifft das Wochengeld).

**Lesarten und Annahmen des Grundmoduls bleiben:** Die Zählung der Bezugstage in den Fenstern (Bezugstage, nicht Kalendertage) und die Abrundung der
Monatsabgeltung (bei Aufrundung wäre der Ausgleich negativ) und das Nicht-Verschieben der Fälligkeit sind Lesarten des Grundmoduls (Dateikopf dort), keine Aussage des Gesetzestextes. Die Sätze über das Wochengeld gelten für die dort
gewählte Rechnung: der Arbeitsverdienst wird als Tagesbetrag hundertfach genommen (Annahme des Grundmoduls, Docstring von `wochengeldNotstandshilfe`).
Die Sätze zu den Einmalzahlungen vergleichen Tageszahlen über `Grundlagen.Datum.toTag` und setzen nichts über die Gültigkeit der Daten voraus; sie sagen daher
auch für ungültige Daten dasselbe.

## Rechtsprechung

Keine eigene Abfrage; die Rechtsprechung zu §§ 40 bis 43a AlVG steht im Kopf von `AlVG.KrankenversicherungLeistungsbezug` (Rechtssatz RS0126328 zum
Wochengeld ohne Arbeitsverdienst, dort). Dieses Modul stützt keinen Satz auf Rechtsprechung.

## Befunde

* **Karenz von drei Tagen im Modell (`abgeltungstage_succ`):** Bis zum dritten Tag der Erkrankung null Abgeltungstage, ab dem
  vierten Tag zählt jeder Tag. Abgeltung ist die Zahlung der Arbeitslosenversicherung an den Krankenversicherungsträger, keine Leistung an die Person.
* **Der Ausgleich nach § 42 Abs 2 Satz 3 ist bei gleicher Grundlage nie negativ und höchstens elf Einheiten (`ausgleich_nach_zwoelf_monaten`)** (Annahme: Tage und
  Höhe des Zweitvorjahrs und des Vorjahrs sind gleich; sonst ist über sein Vorzeichen nichts bewiesen); die Abrundung ist eine Lesart des Grundmoduls.
* **Beitragssatz nach § 42 Abs 5 Satz 1:** 2005 bis 2007 gelten 7,5 vH (`beitragssatz_2005_bis_2007`), ab 2008 7,65 vH (`beitragssatz_ab_2008`). Für Jahre vor 2005 rechnet das Modell mit 7,55 vH aus dem heutigen Abs 1; das ist Modellverhalten und keine Aussage über das damalige Recht.
* **Die Vergleichsrechnung beim Wochengeld der Notstandshilfebezieherin ändert genau dann etwas, wenn der Arbeitsverdienst über dem 1,8-fachen der
  Notstandshilfe liegt (`wochengeld_nh_gdw`)** (im Modell, mit den Annahmen des Grundmoduls: „günstiger“ heißt das Maximum der beiden Beträge, der Arbeitsverdienst wird als Tagesbetrag hundertfach genommen).
* **Die Einmalzahlung nach Abs 5 sinkt nie, wenn der Bezug (bei gleichem Beginn) später endet (`einmalzahlung_jaenner_mono_bis`)** (Lesart des Grundmoduls: Bezugstage im Fenster, ein zusammenhängender Bezug).

## Nicht modelliert

* Alles, was das Grundmodul nicht modelliert (siehe dort „Nicht modelliert“); dieses Modul fügt keine Bestimmung hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 42, 43a AlVG (Allaussagen) | `ausgleich_nach_zwoelf_monaten`, `beitrag_mono_leistung`, `einmalzahlung_jaenner_mono_bis`

namespace AustrianLawLean.AlVG.KrankenversicherungLeistungsbezugAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug

/-! ## § 42 Abs 2 Satz 1: Abgeltung ab dem vierten Tag -/

/-- **Satz (Karenz, ausgewiesen: entfaltet die Definition):** Die Zahl der Abgeltungstage ist genau dann null, wenn der Krankenstand höchstens drei Tage dauert. -/
theorem abgeltungstage_null_gdw (n : Nat) : abgeltungstage n = 0 ↔ n ≤ 3 := by
  unfold abgeltungstage; omega

/-- **Satz (jeder weitere Tag zählt):** Ab dem vierten Tag erhöht jeder Krankenstandstag die Abgeltungstage um genau einen. -/
theorem abgeltungstage_succ (n : Nat) (h : 3 ≤ n) : abgeltungstage (n + 1) = abgeltungstage n + 1 := by
  unfold abgeltungstage; omega

/-- **Satz (Monotonie):** Ein längerer Krankenstand hat nie weniger Abgeltungstage. -/
theorem abgeltungstage_mono (m n : Nat) (h : m ≤ n) : abgeltungstage m ≤ abgeltungstage n := by
  unfold abgeltungstage; omega

example : abgeltungstage 3 = 0 ∧ abgeltungstage 4 = 1 ∧ abgeltungstage 5 = abgeltungstage 4 + 1 := by decide

/-! ## § 42 Abs 2 Satz 2 und 3: Zwölftel und Ausgleich -/

/-- **Satz (Abrunden nach unten; Lesart des Grundmoduls: die Monatsabgeltung ist abgerundet):** Zwölf Monatsabgeltungen übersteigen nie den Jahresaufwand. -/
theorem zwoelf_monate_unter_jahresaufwand (tage hoehe : Nat) :
    12 * monatsabgeltung tage hoehe ≤ jahresaufwand tage hoehe := by
  unfold monatsabgeltung jahresaufwand
  generalize tage * hoehe = x
  omega

/-- **Satz (Verlust höchstens elf):** Der Jahresaufwand liegt weniger als zwölf Einheiten über zwölf Monatsabgeltungen. -/
theorem jahresaufwand_unter_zwoelf_monate_plus_elf (tage hoehe : Nat) :
    jahresaufwand tage hoehe < 12 * monatsabgeltung tage hoehe + 12 := by
  unfold monatsabgeltung jahresaufwand
  generalize tage * hoehe = x
  omega

/-- **Satz (Ausgleich bei gleicher Grundlage):** Haben das Zweitvorjahr und das Vorjahr dieselben Tage und dieselbe durchschnittliche Höhe, ist der Ausgleich nach
    zwölf geleisteten Monatsabgeltungen nicht negativ, höchstens elf und genau der Rest der Division des Jahresaufwands durch zwölf. -/
theorem ausgleich_nach_zwoelf_monaten (tage hoehe : Nat) :
    0 ≤ ausgleich (12 * monatsabgeltung tage hoehe) tage hoehe ∧
    ausgleich (12 * monatsabgeltung tage hoehe) tage hoehe ≤ 11 ∧
    ausgleich (12 * monatsabgeltung tage hoehe) tage hoehe = ((jahresaufwand tage hoehe % 12 : Nat) : Int) := by
  unfold ausgleich monatsabgeltung jahresaufwand
  generalize tage * hoehe = x
  omega

/-- **Satz (Ausgleich null genau bei Teilbarkeit):** Der Ausgleich verschwindet genau dann, wenn zwölf den Jahresaufwand teilen. -/
theorem ausgleich_null_gdw (tage hoehe : Nat) :
    ausgleich (12 * monatsabgeltung tage hoehe) tage hoehe = 0 ↔ jahresaufwand tage hoehe % 12 = 0 := by
  unfold ausgleich monatsabgeltung jahresaufwand
  generalize tage * hoehe = x
  omega

example : ausgleich (12 * monatsabgeltung 1201 100) 1201 100 = 4 ∧ ausgleich (12 * monatsabgeltung 1200 100) 1200 100 = 0 := by decide

/-! ## § 42 Abs 1 und Abs 5 Satz 1: Beitrag -/

/-- **Satz (Grenzen des Satzes):** Der Beitragssatz liegt in jedem Jahr (jedes `Nat`; für Jahre vor Geltung des Gesetzes gibt das Modell keinen eigenen Ausgang) zwischen 7,5 und 7,65 vH (750 bis 765 Hundertstel Prozent). -/
theorem beitragssatz_grenzen (jahr : Nat) : 750 ≤ beitragssatz jahr ∧ beitragssatz jahr ≤ 765 := by
  unfold beitragssatz
  repeat' split
  all_goals omega

/-- **Satz (Modellverhalten vor 2005):** Für jedes Jahr vor 2005 rechnet das Modell mit 7,55 vH aus dem heutigen Abs 1; über das damalige Recht sagt der Satz nichts. -/
theorem beitragssatz_vor_2005 (jahr : Nat) (h : jahr < 2005) : beitragssatz jahr = 755 := by
  unfold beitragssatz
  repeat' split
  all_goals omega

/-- **Satz (ab 2008):** Für jedes Jahr ab 2008 gilt 7,65 vH (765 Hundertstel Prozent). -/
theorem beitragssatz_ab_2008 (jahr : Nat) (h : 2008 ≤ jahr) : beitragssatz jahr = 765 := by
  unfold beitragssatz
  repeat' split
  all_goals omega

/-- **Satz (2005 bis 2007, § 42 Abs 5 Satz 1):** In diesen Jahren gilt 7,5 vH. -/
theorem beitragssatz_2005_bis_2007 (jahr : Nat) (h1 : 2005 ≤ jahr) (h2 : jahr ≤ 2007) : beitragssatz jahr = 750 := by
  unfold beitragssatz
  repeat' split
  all_goals omega

/-- **Satz (Modellverhalten, nicht monoton):** Im Modell liegt der Satz der Jahre 2005 bis 2007 unter dem jedes früheren und jedes Jahres ab 2008. Die Werte vor 2005 sind die des heutigen Abs 1 und sagen nichts über das damalige Recht. -/
theorem beitragssatz_2005_2007_niedriger (frueher mitte spaeter : Nat) (h1 : frueher < 2005) (h2 : 2005 ≤ mitte) (h3 : mitte ≤ 2007) (h4 : 2008 ≤ spaeter) :
    beitragssatz mitte < beitragssatz frueher ∧ beitragssatz mitte < beitragssatz spaeter := by
  unfold beitragssatz
  repeat' split
  all_goals omega

/-- **Satz (Monotonie in der Leistung):** Bei gleichem Zusatzbetrag und Jahr ist der Beitrag nie niedriger, wenn die bezogene Leistung höher ist. -/
theorem beitrag_mono_leistung (l l' zusatz jahr : Nat) (h : l ≤ l') :
    krankenversicherungsbeitrag l zusatz jahr ≤ krankenversicherungsbeitrag l' zusatz jahr := by
  unfold krankenversicherungsbeitrag
  exact Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h _)

/-- **Satz (Zusatzbetrag mindert die Grundlage):** Ein höherer Zusatzbetrag nach § 20 Abs 6 macht den Beitrag nie höher. -/
theorem beitrag_anti_zusatzbetrag (l z z' jahr : Nat) (h : z ≤ z') :
    krankenversicherungsbeitrag l z' jahr ≤ krankenversicherungsbeitrag l z jahr := by
  unfold krankenversicherungsbeitrag
  exact Nat.mul_le_mul_right _ (Nat.sub_le_sub_left h _)

/-- **Satz (Zusatzbetrag allein):** Ist die Leistung höchstens der Zusatzbetrag, ist die Beitragsgrundlage null und der Beitrag null. -/
theorem beitrag_null_nur_zusatzbetrag (l z jahr : Nat) (h : l ≤ z) : krankenversicherungsbeitrag l z jahr = 0 := by
  unfold krankenversicherungsbeitrag
  simp [Nat.sub_eq_zero_of_le h]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (ab 2008 linear):** Ab 2008 beträgt der Beitrag stets die Leistung ohne Zusatzbetrag mal 765. -/
theorem beitrag_ab_2008_linear (l z jahr : Nat) (h : 2008 ≤ jahr) : krankenversicherungsbeitrag l z jahr = (l - z) * 765 := by
  unfold krankenversicherungsbeitrag
  rw [beitragssatz_ab_2008 jahr h]

example := beitragssatz_2005_bis_2007 2006 (by decide) (by decide)

example : beitragssatz 2006 < beitragssatz 2004 ∧ beitragssatz 2006 < beitragssatz 2008 ∧
    krankenversicherungsbeitrag 10000 1000 2026 = 9000 * 765 ∧ krankenversicherungsbeitrag 1000 1000 2026 = 0 := by decide

/-! ## § 41 Abs 1 Satz 1: Krankengeld -/

/-- **Satz (nie mehr als der Bezug):** Ein Krankengeld, das das Modell ausweist, übersteigt die zuletzt bezogene Leistung nicht. -/
theorem krankengeld_hoechstens_bezug (z : Leistung) (f : Bool) (bezogen zusatz k : Nat) (h : krankengeld z f bezogen zusatz = some k) : k ≤ bezogen := by
  unfold krankengeld at h
  split at h
  · simp at h; omega
  · simp at h

/-- **Satz (Höhe, ausgewiesen: entfaltet die Definition):** Für die Basisleistungen ist das Krankengeld genau die zuletzt bezogene Leistung ohne den Zusatzbetrag. -/
theorem krankengeld_basis_gleich (z : Leistung) (f : Bool) (bezogen zusatz : Nat) (h : krankengeldBasis z f = true) :
    krankengeld z f bezogen zusatz = some (bezogen - zusatz) := by
  simp [krankengeld, h]

/-- **Satz (Aussage genau für die Basisleistungen):** Das Modell sagt über das Krankengeld genau dann etwas, wenn die zuletzt bezogene Leistung zu den Leistungen
    des Satzes 1 zählt. -/
theorem krankengeld_gdw_basis (z : Leistung) (f : Bool) (bezogen zusatz : Nat) :
    (krankengeld z f bezogen zusatz).isSome = krankengeldBasis z f := by
  by_cases hb : krankengeldBasis z f = true <;> simp [krankengeld, hb]

/-- **Satz (die Beantragung wirkt nur beim Pensionsvorschuss):** Außer beim Pensionsvorschuss ändert die Beantragung einer Leistung nach § 23 Abs 1 Z 2 am
    Krankengeld nichts. -/
theorem krankengeld_z3_unerheblich (z : Leistung) (h : z ≠ .pensionsvorschuss) (bezogen zusatz : Nat) :
    krankengeld z true bezogen zusatz = krankengeld z false bezogen zusatz := by
  cases z <;> simp_all [krankengeld, krankengeldBasis]

/-- **Satz (beim Pensionsvorschuss genau die Beantragung):** Beim Pensionsvorschuss gebührt das Krankengeld im Modell genau bei Beantragung. -/
theorem krankengeld_pensionsvorschuss (f : Bool) (bezogen zusatz : Nat) :
    (krankengeld .pensionsvorschuss f bezogen zusatz).isSome = f := by
  cases f <;> simp [krankengeld, krankengeldBasis]

example : krankengeld .pensionsvorschuss true 5000 0 = some 5000 ∧ krankengeld .pensionsvorschuss false 5000 0 = none ∧
    krankengeld .arbeitslosengeld true 5000 300 = krankengeld .arbeitslosengeld false 5000 300 := by decide

/-! ## § 41 Abs 1 Satz 2 und 3: Wochengeld -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (allgemeine Regel):** Außer bei Weiterbildungsgeld und Bildungsteilzeitgeld ergibt die Rechnung nach § 41 Abs 1 Satz 2 (`wochengeld`) den um 80 vH erhöhten Leistungsbezug (hundertfach: mal 180),
    gleich, was an Beträgen aus dem ASVG vorliegt. Die Vergleichsrechnung des Satzes 3 für die Notstandshilfe, bei der der Arbeitsverdienst zählt, steht in `wochengeldNotstandshilfe`, nicht hier. -/
theorem wochengeld_allgemein (z : Leistung) (h1 : z ≠ .weiterbildungsgeld) (h2 : z ≠ .bildungsteilzeitgeld) (l : Nat) (a : Option Nat) :
    wochengeld z l a = l * 180 := by
  cases z <;> simp_all [wochengeld]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (ASVG-Betrag sonst unerheblich):** Außer bei Weiterbildungsgeld und Bildungsteilzeitgeld ist der Betrag aus dem Arbeitsverdienst in der Rechnung nach Satz 2 (`wochengeld`) unerheblich (dass er dort wirkt, zeigt das Beispiel am Ende des Abschnitts; für die Notstandshilfe gilt zusätzlich Satz 3, `wochengeldNotstandshilfe`). -/
theorem wochengeld_asvg_sonst_unerheblich (z : Leistung) (h1 : z ≠ .weiterbildungsgeld) (h2 : z ≠ .bildungsteilzeitgeld) (l : Nat) (a b : Option Nat) :
    wochengeld z l a = wochengeld z l b := by
  rw [wochengeld_allgemein z h1 h2, wochengeld_allgemein z h1 h2]

/-- **Satz (Wochengeld und Notstandshilfe, nie unter der erhöhten Notstandshilfe; Annahmen des Grundmoduls: „günstiger“ ist das Maximum, der Arbeitsverdienst gilt hundertfach):** Mit der Vergleichsrechnung ist das Wochengeld nie niedriger als die um 80 vH
    erhöhte Notstandshilfe und nie niedriger als der hundertfache Arbeitsverdienst. -/
theorem wochengeld_nh_untere_schranken (nh : Nat) (z : Bezugszeit) :
    nh * 180 ≤ wochengeldNotstandshilfe nh z ∧ arbeitsverdienst z * 100 ≤ wochengeldNotstandshilfe nh z := by
  unfold wochengeldNotstandshilfe
  omega

/-- **Satz (wann die Vergleichsrechnung etwas ändert):** Das Wochengeld mit Vergleichsrechnung ist genau dann die erhöhte Notstandshilfe, wenn der hundertfache
    Arbeitsverdienst höchstens 180-mal die Notstandshilfe beträgt; sonst ist es der hundertfache Arbeitsverdienst. -/
theorem wochengeld_nh_gdw (nh : Nat) (z : Bezugszeit) :
    wochengeldNotstandshilfe nh z = nh * 180 ↔ arbeitsverdienst z * 100 ≤ nh * 180 := by
  unfold wochengeldNotstandshilfe
  omega

/-- **Satz (Monotonie im Arbeitsverdienst):** Ein höherer Arbeitsverdienst der Bezugszeit macht das Wochengeld nie niedriger. -/
theorem wochengeld_nh_mono (nh : Nat) (z z' : Bezugszeit) (h : arbeitsverdienst z ≤ arbeitsverdienst z') :
    wochengeldNotstandshilfe nh z ≤ wochengeldNotstandshilfe nh z' := by
  unfold wochengeldNotstandshilfe
  omega

/-- **Satz (Monotonie in der Notstandshilfe):** Eine höhere Notstandshilfe macht das Wochengeld nie niedriger. -/
theorem wochengeld_nh_mono_notstandshilfe (nh nh' : Nat) (z : Bezugszeit) (h : nh ≤ nh') :
    wochengeldNotstandshilfe nh z ≤ wochengeldNotstandshilfe nh' z := by
  unfold wochengeldNotstandshilfe
  omega

/-- **Satz (Kinderbetreuungsgeld gedeckelt):** Der Arbeitsverdienst aus Kinderbetreuungsgeld übersteigt weder das bezogene Kinderbetreuungsgeld noch den
    Höchstbetrag nach § 162 Abs 3a Z 2 ASVG. -/
theorem arbeitsverdienst_kbg_hoechstens (bezogen hoechst : Nat) :
    arbeitsverdienst (.kinderbetreuungsgeld bezogen hoechst) ≤ bezogen ∧ arbeitsverdienst (.kinderbetreuungsgeld bezogen hoechst) ≤ hoechst := by
  simp only [arbeitsverdienst]
  omega

/-- **Satz (Zusatzbetrag zählt nicht):** Bei einer Leistung nach dem AlVG ist der Arbeitsverdienst die bezogene Leistung ohne Zusatzbetrag; mit dem Zusatzbetrag
    ergibt er wieder die bezogene Leistung, sofern der Zusatzbetrag darin enthalten ist (`zusatz ≤ bezogen`). -/
theorem arbeitsverdienst_ohne_zusatzbetrag (bezogen zusatz : Nat) (h : zusatz ≤ bezogen) :
    arbeitsverdienst (.leistungNachAlvg bezogen zusatz) + zusatz = bezogen := by
  simp only [arbeitsverdienst]
  omega

example : wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9000 0) = 900000 ∧ wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9001 0) = 900100 ∧
    wochengeld .weiterbildungsgeld 5000 (some 7000) = 700000 ∧ wochengeld .arbeitslosengeld 5000 (some 7000) = 900000 := by decide

/-! ## § 41 Abs 5 und 6: Einmalzahlungen -/

/-- **Satz (nie mehr Tage als der Bezug oder das Fenster):** Die Bezugstage im Fenster sind null oder höchstens so viele wie die Tage des Bezugs und höchstens so
    viele wie die Tage des Fensters (beides gerechnet mit den Tageszahlen `toTag`, beide Enden eingeschlossen). -/
theorem tageImFenster_hoechstens (von bis fv fb : Datum) :
    tageImFenster von bis fv fb = 0 ∨
      (tageImFenster von bis fv fb ≤ Datum.toTag bis - Datum.toTag von + 1 ∧ tageImFenster von bis fv fb ≤ Datum.toTag fb - Datum.toTag fv + 1) := by
  unfold tageImFenster
  dsimp only
  repeat' split
  all_goals omega

/-- **Satz (ein späteres Bezugsende zählt nie weniger Tage):** Reicht der Bezug bei gleichem Beginn bis zu einem späteren Tag, liegen nie weniger Tage im Fenster. -/
theorem tageImFenster_mono_bis (von bis bis' fv fb : Datum) (h : Datum.toTag bis ≤ Datum.toTag bis') :
    tageImFenster von bis fv fb ≤ tageImFenster von bis' fv fb := by
  unfold tageImFenster
  dsimp only
  repeat' split
  all_goals omega

/-- **Satz (ein früherer Beginn zählt nie weniger Tage):** Beginnt der Bezug bei gleichem Ende früher, liegen nie weniger Tage im Fenster. -/
theorem tageImFenster_mono_von (von von' bis fv fb : Datum) (h : Datum.toTag von' ≤ Datum.toTag von) :
    tageImFenster von bis fv fb ≤ tageImFenster von' bis fv fb := by
  unfold tageImFenster
  dsimp only
  repeat' split
  all_goals omega

/-- **Satz (Staffel nach Abs 5, ausgewiesen: entfaltet die Definition):** Im Anschluss an Arbeitslosengeld oder Notstandshilfe gibt es nach Abs 5 genau dann nichts, wenn weniger als 47 Bezugstage
    im Fenster September bis November 2020 liegen; 150 Euro, wenn es 47 bis 61 sind, 300 Euro bei 62 bis 76, 450 Euro ab 77 Tagen. -/
theorem einmalzahlung_jaenner_staffel_gdw (von bis : Datum) :
    (einmalzahlungJaenner2021 true von bis = none ↔ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ < 47) ∧
    (einmalzahlungJaenner2021 true von bis = some 15000 ↔ 47 ≤ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ ∧ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ < 62) ∧
    (einmalzahlungJaenner2021 true von bis = some 30000 ↔ 62 ≤ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ ∧ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ < 77) ∧
    (einmalzahlungJaenner2021 true von bis = some 45000 ↔ 77 ≤ tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩) := by
  unfold einmalzahlungJaenner2021
  generalize tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = t
  by_cases a : 77 ≤ t <;> by_cases b : 62 ≤ t <;> by_cases c : 47 ≤ t <;> simp [a, b, c] <;> omega

/-- **Satz (ohne Anschluss nichts):** Ohne Anschluss an Arbeitslosengeld oder Notstandshilfe gibt es die Einmalzahlung nach Abs 5 nie, gleich wie lange der Bezug dauert. -/
theorem einmalzahlung_jaenner_ohne_anschluss (von bis : Datum) : einmalzahlungJaenner2021 false von bis = none := by
  simp [einmalzahlungJaenner2021]

/-- **Satz (Monotonie im Bezugsende):** Dauert der Bezug bei gleichem Beginn länger, ist die Einmalzahlung nach Abs 5 nie niedriger (ohne Anspruch als null gelesen). -/
theorem einmalzahlung_jaenner_mono_bis (a : Bool) (von bis bis' : Datum) (h : Datum.toTag bis ≤ Datum.toTag bis') :
    (einmalzahlungJaenner2021 a von bis).getD 0 ≤ (einmalzahlungJaenner2021 a von bis').getD 0 := by
  have h1 := tageImFenster_mono_bis von bis bis' ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ h
  unfold einmalzahlungJaenner2021
  generalize tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = t at *
  generalize tageImFenster von bis' ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = t' at *
  cases a
  · simp
  · by_cases a : 77 ≤ t <;> by_cases b : 62 ≤ t <;> by_cases c : 47 ≤ t <;>
    by_cases a' : 77 ≤ t' <;> by_cases b' : 62 ≤ t' <;> by_cases c' : 47 ≤ t' <;> simp [a, b, c, a', b', c'] <;> omega

/-- **Satz (Abs 6, ausgewiesen: entfaltet die Definition):** Die Einmalzahlung von 150 Euro nach Abs 6 gebührt im Anschluss genau dann, wenn mindestens 32 Bezugstage im Fenster
    November bis Dezember 2021 liegen; ohne Anschluss nie. -/
theorem einmalzahlung_dezember_gdw (a : Bool) (von bis : Datum) :
    einmalzahlungDezember2021 a von bis = some 15000 ↔ a = true ∧ 32 ≤ tageImFenster von bis ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ := by
  unfold einmalzahlungDezember2021
  cases a <;> simp

/-- **Satz (Abs 6, Monotonie):** Ein späteres Bezugsende lässt die Einmalzahlung nach Abs 6 nie wegfallen, wenn sie vorher gebührte. -/
theorem einmalzahlung_dezember_mono_bis (von bis bis' : Datum) (h : Datum.toTag bis ≤ Datum.toTag bis')
    (hz : einmalzahlungDezember2021 true von bis = some 15000) : einmalzahlungDezember2021 true von bis' = some 15000 := by
  rw [einmalzahlung_dezember_gdw] at hz ⊢
  have := tageImFenster_mono_bis von bis bis' ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ h
  exact ⟨hz.1, by have := hz.2; omega⟩

example : tageImFenster ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = 91 ∧
    (einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 11, 15⟩).getD 0 ≤ (einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 11, 16⟩).getD 0 ∧
    einmalzahlungDezember2021 true ⟨2021, 11, 1⟩ ⟨2021, 12, 2⟩ = some 15000 := by decide +kernel

/-! ## § 43a Abs 1: Abgeltung der Schutzfrist -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (Additivität der Tage):** Der Betrag zu den Tagen nach § 122 Abs 2 Z 2 lit b ASVG und nach § 40 Abs 3 ist die Summe der Beträge zu den beiden Tagezahlen
    (bei gleicher Beitragsgrundlage und gleichem Beitragssatz). -/
theorem abgeltung_additiv (t1 t2 grundlage satz : Nat) :
    abgeltungBetrag (abgeltungsTage t1 t2) grundlage satz = abgeltungBetrag t1 grundlage satz + abgeltungBetrag t2 grundlage satz := by
  unfold abgeltungBetrag abgeltungsTage
  rw [Nat.add_mul, Nat.add_mul]

/-- **Satz (Fälligkeit am letzten Februartag):** Der Fälligkeitstag liegt im Februar des Folgejahres, am 28. oder am 29. (am 29. genau, wenn das Folgejahr ein
    Schaltjahr ist). -/
theorem faelligkeit_letzter_februartag (jahr : Nat) :
    (faelligkeit jahr).jahr = jahr + 1 ∧ (faelligkeit jahr).monat = 2 ∧
    ((faelligkeit jahr).tag = 28 ∨ (faelligkeit jahr).tag = 29) ∧
    ((faelligkeit jahr).tag = 29 ↔ Datum.schaltjahr (jahr + 1) = true) := by
  unfold faelligkeit Datum.tageImMonat
  simp only []
  by_cases h : Datum.schaltjahr (jahr + 1) = true <;> simp [h]

/-- **Satz (nach Februar nie rechtzeitig; Lesart: keine Fristverschiebung):** Eine Zahlung im März des Folgejahres oder später (oder in einem späteren Jahr) ist nie rechtzeitig. -/
theorem rechtzeitig_nach_februar_nie (jahr : Nat) (z : Datum) (h : jahr + 1 < z.jahr ∨ (z.jahr = jahr + 1 ∧ 3 ≤ z.monat)) :
    rechtzeitigEntrichtet jahr z = false := by
  unfold rechtzeitigEntrichtet Datum.le faelligkeit
  simp only []
  rcases h with h | ⟨h1, h2⟩
  · simp; omega
  · simp [h1]; omega

/-- **Satz (bis Ende Februar immer rechtzeitig; Lesart: keine Fristverschiebung):** Eine Zahlung im Jänner des Folgejahres oder im Februar des Folgejahres bis zum letzten Februartag ist rechtzeitig. -/
theorem rechtzeitig_bis_februar (jahr : Nat) (z : Datum) (h1 : z.jahr = jahr + 1) (h2 : z.monat = 1 ∨ (z.monat = 2 ∧ z.tag ≤ Datum.tageImMonat (jahr + 1) 2)) :
    rechtzeitigEntrichtet jahr z = true := by
  unfold rechtzeitigEntrichtet Datum.le faelligkeit
  simp only [h1]
  rcases h2 with h | ⟨h, h'⟩
  · simp [h]
  · simp [h, h']

example : rechtzeitigEntrichtet 2026 ⟨2027, 2, 28⟩ = true ∧ rechtzeitigEntrichtet 2027 ⟨2028, 3, 1⟩ = false ∧
    rechtzeitigEntrichtet 2027 ⟨2028, 2, 29⟩ = true ∧ abgeltungBetrag (abgeltungsTage 100 20) 3000 765 = abgeltungBetrag 100 3000 765 + abgeltungBetrag 20 3000 765 := by
  decide +kernel

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := abgeltungstage_null_gdw 3
example := abgeltungstage_succ 10 (by decide)
example := abgeltungstage_mono 10 30 (by decide)
example := zwoelf_monate_unter_jahresaufwand 30 4000
example := jahresaufwand_unter_zwoelf_monate_plus_elf 30 4000
example := ausgleich_nach_zwoelf_monaten 30 4000
example := ausgleich_null_gdw 30 4000
example := beitragssatz_grenzen 2026
example := beitragssatz_vor_2005 2004 (by decide)
example := beitragssatz_ab_2008 2026 (by decide)
example := beitragssatz_2005_2007_niedriger 2004 2006 2008 (by decide) (by decide) (by decide) (by decide)
example := beitrag_mono_leistung 100000 120000 5000 2026 (by decide)
example := beitrag_anti_zusatzbetrag 100000 3000 5000 2026 (by decide)
example := beitrag_null_nur_zusatzbetrag 3000 5000 2026 (by decide)
example := beitrag_ab_2008_linear 100000 5000 2026 (by decide)
example := krankengeld_hoechstens_bezug .arbeitslosengeld false 120000 5000 115000 (by decide)
example := krankengeld_basis_gleich .arbeitslosengeld false 120000 5000 (by decide)
example := krankengeld_gdw_basis .notstandshilfe false 120000 5000
example := krankengeld_z3_unerheblich .arbeitslosengeld (by decide) 120000 5000
example := krankengeld_pensionsvorschuss true 120000 5000
example := wochengeld_allgemein .arbeitslosengeld (by decide) (by decide) 120000 none
example := wochengeld_asvg_sonst_unerheblich .arbeitslosengeld (by decide) (by decide) 120000 none (some 200000)
example := wochengeld_nh_untere_schranken 100000 (.leistungNachAlvg 120000 5000)
example := wochengeld_nh_gdw 100000 (.leistungNachAlvg 120000 5000)
example := wochengeld_nh_mono 100000 (.leistungNachAlvg 110000 5000) (.leistungNachAlvg 120000 5000) (by decide)
example := wochengeld_nh_mono_notstandshilfe 100000 110000 (.kinderbetreuungsgeld 120000 100000) (by decide)
example := arbeitsverdienst_kbg_hoechstens 120000 100000
example := arbeitsverdienst_ohne_zusatzbetrag 120000 5000 (by decide)
example := tageImFenster_hoechstens ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩
example := tageImFenster_mono_bis ⟨2021, 11, 1⟩ ⟨2021, 11, 30⟩ ⟨2021, 12, 31⟩ ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ (by decide +kernel)
example := tageImFenster_mono_von ⟨2021, 12, 1⟩ ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ (by decide +kernel)
example := einmalzahlung_jaenner_staffel_gdw ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩
example := einmalzahlung_jaenner_ohne_anschluss ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩
example := einmalzahlung_jaenner_mono_bis true ⟨2021, 11, 1⟩ ⟨2021, 11, 30⟩ ⟨2021, 12, 31⟩ (by decide +kernel)
example := einmalzahlung_dezember_gdw true ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩
example := einmalzahlung_dezember_mono_bis ⟨2021, 11, 1⟩ ⟨2021, 12, 15⟩ ⟨2021, 12, 31⟩ (by decide +kernel) (by decide +kernel)
example := abgeltung_additiv 10 20 4000 765
example := faelligkeit_letzter_februartag 2027
example := rechtzeitig_nach_februar_nie 2026 ⟨2027, 3, 1⟩ (by decide)
example := rechtzeitig_bis_februar 2026 ⟨2027, 2, 28⟩ (by decide) (by decide)

end AustrianLawLean.AlVG.KrankenversicherungLeistungsbezugAllaussagen
