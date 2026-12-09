import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Landarbeitsgesetz 2021: Kündigung, Freizeit in der Frist, vorzeitige Beendigung (§§ 106 bis 110 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0. § 106 (`NOR40232725`), § 107 (`NOR40273796`), § 108
(`NOR40232727`), § 109 (`NOR40232728`), § 110 (`NOR40232729`); zum Übergangsrecht § 430 Abs 22 (`NOR40280861`). Alle fünf lauten in der Fassung vom 1. Jänner 2027 gleich; eine kundgemachte künftige
Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz (Begründung im Dateikopf von `LAG.Arbeitszeit`); es gibt keine Landes-Ausführungsgesetze zu modellieren.

Zitate:
* **§ 106 Abs 1 und 2 LAG:** „Arbeitsverhältnisse, die auf bestimmte Zeit abgeschlossen wurden, enden mit Ablauf der Zeit.“ „Arbeitsverhältnisse auf unbestimmte
  Zeit enden durch Kündigung.“
* **§ 107 Abs 2 LAG:** „Mangels einer für die Arbeitnehmerin bzw. den Arbeitnehmer günstigeren Vereinbarung kann die Arbeitgeberin bzw. der Arbeitgeber
  das Arbeitsverhältnis mit Ablauf eines jeden Kalendervierteljahres durch vorgängige Kündigung lösen. Die Kündigungsfrist beträgt sechs Wochen und
  erhöht sich nach dem vollendeten zweiten Arbeitsjahr auf zwei Monate, nach dem vollendeten fünften Arbeitsjahr auf drei, nach dem vollendeten 15.
  Arbeitsjahr auf vier und nach dem vollendeten 25. Arbeitsjahr auf fünf Monate.“
* **§ 107 Abs 3 LAG:** „Die Kündigungsfrist kann durch Vereinbarung nicht unter die im Abs. 2 bestimmte Dauer herabgesetzt werden; jedoch kann vereinbart
  werden, dass die Kündigungsfrist am 15. oder am Letzten des Kalendermonats endet.“
* **§ 107 Abs 4 LAG:** „Mangels einer für sie bzw. ihn günstigeren Vereinbarung kann die Arbeitnehmerin bzw. der Arbeitnehmer das Arbeitsverhältnis mit dem
  letzten Tage eines Kalendermonats unter Einhaltung einer einmonatigen Kündigungsfrist lösen. Diese Kündigungsfrist kann durch Vereinbarung bis zu einem
  halben Jahr ausgedehnt werden; doch darf die von der Arbeitgeberin bzw. vom Arbeitgeber einzuhaltende Frist nicht kürzer sein als die mit der
  Arbeitnehmerin bzw. dem Arbeitnehmer vereinbarte Kündigungsfrist.“
* **§ 108 Abs 1 LAG:** „Bei Kündigung durch die Arbeitgeberin bzw. den Arbeitgeber ist den Arbeitnehmerinnen und Arbeitnehmern während der
  Kündigungsfrist auf Verlangen wöchentlich mindestens ein Fünftel der wöchentlichen Normalarbeitszeit ohne Schmälerung des Entgelts freizugeben.“
* **§ 108 Abs 2 LAG:** „Ansprüche nach Abs. 1 bestehen nicht, wenn die Arbeitnehmerinnen und Arbeitnehmer einen Anspruch auf eine Pension aus der gesetzlichen
  Pensionsversicherung haben, sofern eine Bescheinigung über die vorläufige Krankenversicherung vom Pensionsversicherungsträger ausgestellt wurde (§ 10 Abs. 7
  ASVG).“
* **§ 109 Abs 1 LAG (Eingang, Z 6):** „Das Arbeitsverhältnis kann von der Arbeitnehmerin bzw. vom Arbeitnehmer, wenn es auf bestimmte Zeit eingegangen war, vor
  Ablauf dieser Zeit, sonst ohne Einhaltung einer Kündigungsfrist aus wichtigen Gründen, insbesondere dann aufgelöst werden (vorzeitiger Austritt), wenn“ „6.
  die Arbeitnehmerin bzw. der Arbeitnehmer eine Alterspension aus der gesetzlichen Pensionsversicherung in Anspruch nimmt.“
* **§ 109 Abs 2 LAG (Eingang):** „Das Arbeitsverhältnis kann von der Arbeitgeberin bzw. vom Arbeitgeber, wenn es auf bestimmte Zeit eingegangen war, vor Ablauf
  dieser Zeit, sonst ohne Einhaltung einer Kündigungsfrist aus wichtigen Gründen, insbesondere dann gelöst werden (Entlassung), wenn die Arbeitnehmerin bzw.
  der Arbeitnehmer“
* **§ 110 Abs 2 LAG:** „Soweit der im Abs. 1 genannte Zeitraum drei Monate nicht übersteigt, kann die Arbeitnehmerin bzw. der Arbeitnehmer das gesamte für
  diese Zeit gebührende Entgelt ohne Abzug sofort, für den restlichen, über drei Monate hinausgehenden Zeitraum zur vereinbarten oder gesetzlichen Zeit
  fordern.“
* **§ 430 Abs 22 LAG (Satz 1):** „§ 107 Abs. 2 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 111/2025 tritt rückwirkend mit 1. Juli 2025 in Kraft.“
* **§ 110 Abs 6 LAG:** „Schadenersatzansprüche wegen vorzeitiger Auflösung eines Arbeitsverhältnisses im Sinne des Abs. 1 müssen bei sonstigem Ausschluss
  binnen sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden konnten, gerichtlich geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG 2021 §107"` (Justiz): 0 Treffer; ebenso `"LAG 2021 §109"`. Zum Vorgängerrecht gibt es einen Rechtssatz:
* **OGH RS0066136** (`ECLI:AT:OGH0002:1981:RS0066136`, 4 Ob 36/81, zu „LAG § 34 Abs 2“): „Bei den dem Dienstnehmer auf Grund dieser Bestimmungen zustehenden
  Ansprüchen auf das bis zur ordnungsgemäßen Kündigung zustehende Entgelt, handelt es sich um pauschalierte Schadenersatzansprüche.“ Die Entscheidung stammt von 1981, also **vor dem LAG 1984**; sie
  betrifft das damals geltende (frühere) Landarbeitsgesetz, dessen § 34 Abs 2 nicht der § 35 Abs 2 des LAG 1984 und schon gar nicht § 110 LAG 2021 ist. Ob die frühere Bestimmung dem § 110 Abs 1 und 2 LAG 2021
  inhaltlich entspricht, ist nicht geprüft (Wortvergleich nicht möglich); die Übertragung auf § 110 wäre eine Analogie und ist hier nicht modelliert (Entschädigung selbst nicht gerechnet).

## Befunde

* **Fristen wie im AngG und ABGB (`agFrist_wie_angg`):** Die Arbeitgeberfristen des § 107 Abs 2 sind für jede Zahl vollendeter Arbeitsjahre dieselben wie in
  `AngG.Arbeitsvertrag.agKuendigungsfristRegulaer`; maßgeblich ist hier das vollendete Arbeitsjahr (OGH RS0134935 für das AngG, `AngG.Arbeitsvertrag`, ist nicht auf das LAG übertragen).
* **Das Datum der Kündigung entscheidet (`termin_grenzen`):** Die Frist für das Ende eines Kalendervierteljahres: Wer am 19. 11. 2026 mit sechs Wochen
  Frist kündigt, trifft den 31. 12. 2026; wer einen Tag später kündigt (20. 11. 2026), erst den 31. 3. 2027 (Lesart, Annahme 1).
* **Die Frist ist ein Mindestmaß (`agFrist_monoton`):** Mit mehr vollendeten Arbeitsjahren wird die Frist nie kürzer.
* **Eine Frist der Arbeitnehmerin bzw. des Arbeitnehmers über sechs Monate geht nicht (`anFrist_grenzen`):** Der Gesetzeswortlaut nennt „bis zu einem halben Jahr“; die
  Arbeitgeberfrist darf nicht kürzer sein als die vereinbarte Arbeitnehmerfrist. Kürzer ist günstiger und nicht ausgeschlossen.
* **Ein Fünftel der Normalarbeitszeit (`freizeit_mindestens_fuenftel`):** Das Modell rechnet in Minuten und rundet auf, weil das Gesetz ein „mindestens“ nennt.
* **Die Fristen des § 107 Abs 2 und 4 gelten seit 1. 7. 2025 (§ 430 Abs 22):** Die geltende Fassung ist rückwirkend ab 1. Juli 2025 in Kraft; Kollektivvertragsregeln, die zwischen dem 1. 1. 2018 und dem 30. 6. 2025
  neu aufgenommen wurden und abweichende Fristen oder Termine vorsehen, bleiben unter Einschränkungen aufrecht (Satz 2 bis Z 3; Fristen unter zwei Wochen werden auf zwei Wochen angehoben). Das Modell rechnet nur
  die gesetzlichen Fristen (Übergangsrecht nicht modelliert, Issue-Kandidat).
* **Der Katalog der wichtigen Gründe ist nicht abschließend (`katalog_ist_nicht_abschliessend`):** § 109 sagt „insbesondere“; ein sonstiger wichtiger Grund genügt, sein Vorliegen
  ist Parameter.

## Annahmen und Lesarten

1. **Fristberechnung:** Die Kündigung wird mit Zugang wirksam; die Frist endet nach der Lesart des § 902 Abs 2 ABGB (das LAG ordnet keine Fristberechnung an): sechs
  Wochen = 42 Tage ab Zugang (`Datum.plusTage`), Monate nach `Datum.plusMonate` (Tag gleicher Benennung, Klemmregel). Das früheste Fristende liegt am Tag, den das Modell
  `fristEnde` nennt, und der früheste Kündigungstermin ist der erste Termin an oder nach diesem Tag.
2. **Termine:** Das Ende des Kalendervierteljahres ist der 31. 3., 30. 6., 30. 9. oder 31. 12. Wird der 15. oder Letzte des Kalendermonats vereinbart (Abs 3), ist es der
  erste solche Tag an oder nach dem Fristende.
3. **Dienstjahre:** „Vollendetes Arbeitsjahr“ wird als Eingabe übernommen (ganze Zahl). Der Stichtag der Rechtsprechung zum AngG (RS0134935) ist nicht übertragen.
4. **Freizeit:** Wochennormalarbeitszeit in Minuten; es ist das Fünftel nach oben auf ganze Minuten gerundet.
5. **Entgelt bis zum Ende:** Der Zeitraum nach § 110 Abs 1 wird als ganze Monate eingegeben; das Monatsentgelt in Cent ist Parameter.

## Nicht modelliert

* Abweichende Kündigungsfristen und -termine aus Kollektivverträgen (§ 107 Abs 2 und 4 „Mangels einer … günstigeren Vereinbarung“, Übergangsrecht § 430 Abs 22 mit den Fassungen vor dem 1. 7. 2025), die Kündigung bei vorübergehendem Bedarf im ersten Monat (§ 107 Abs 5) und des freien Dienstverhältnisses (Abs 6), die Anrechnung anderweitigen Erwerbs und die Naturalbezüge
  (§ 110 Abs 1 Satz 2 und 3), Verschulden beider Teile (Abs 5), Kündigungs- und Entlassungsschutz (§§ 40 ff, 50 ff), Kollektivvertragsabweichungen (§ 108 Abs 3), Probezeit und
  Auflösungsarten außerhalb von Kündigung und Zeitablauf (einvernehmliche Lösung nur genannt), die Rechtsfolgen der Entlassungsgründe im Einzelnen und die Prüfung, ob ein
  Grund wichtig ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LAG.Kuendigung

open AustrianLawLean.Grundlagen
open AngG.Arbeitsvertrag (FristDauer)

/-- § 107 Abs 2 LAG: Gesetzliche Kündigungsfrist der Arbeitgeberin bzw. des Arbeitgebers nach den vollendeten Arbeitsjahren: sechs Wochen, ab
    zwei vollendeten Arbeitsjahren zwei Monate, ab fünf drei, ab 15 vier, ab 25 fünf Monate. -/
def agFrist (vollendeteArbeitsjahre : Nat) : FristDauer :=
  if 25 ≤ vollendeteArbeitsjahre then .monate 5
  else if 15 ≤ vollendeteArbeitsjahre then .monate 4
  else if 5 ≤ vollendeteArbeitsjahre then .monate 3
  else if 2 ≤ vollendeteArbeitsjahre then .monate 2
  else .wochen 6

/-- Befund (§ 107 Abs 2, beidseitig an jeder Stufe): Die Fristen an den Stufengrenzen 1, 2, 4, 5, 14, 15, 24 und 25 vollendeten Arbeitsjahren. -/
theorem agFrist_grenzen :
    agFrist 1 = .wochen 6 ∧ agFrist 2 = .monate 2 ∧ agFrist 4 = .monate 2 ∧ agFrist 5 = .monate 3 ∧
    agFrist 14 = .monate 3 ∧ agFrist 15 = .monate 4 ∧ agFrist 24 = .monate 4 ∧ agFrist 25 = .monate 5 := by decide

/-- Befund (Vergleich mit § 20 Abs 2 AngG und § 1159 Abs 2 ABGB): Dieselben Fristen wie im AngG-Modell, für jede Zahl vollendeter Jahre. -/
theorem agFrist_wie_angg (j : Nat) : agFrist j = AngG.Arbeitsvertrag.agKuendigungsfristRegulaer j := rfl

/-- Befund (§ 107 Abs 2): Mit mehr vollendeten Arbeitsjahren wird die Frist nie kürzer (gemessen in Tagen mit dem Rechenmaßstab von `FristDauer.inTagen`). -/
theorem agFrist_monoton (a b : Nat) (h : a ≤ b) : (agFrist a).inTagen ≤ (agFrist b).inTagen := by
  unfold agFrist FristDauer.inTagen
  by_cases h1 : 25 ≤ a <;> by_cases h2 : 15 ≤ a <;> by_cases h3 : 5 ≤ a <;> by_cases h4 : 2 ≤ a <;>
  by_cases g1 : 25 ≤ b <;> by_cases g2 : 15 ≤ b <;> by_cases g3 : 5 ≤ b <;> by_cases g4 : 2 ≤ b <;>
  simp [h1, h2, h3, h4, g1, g2, g3, g4] <;> omega

/-- Kündigungstermin, an dem das Arbeitsverhältnis enden soll. -/
inductive Termin where
  /-- Ende eines Kalendervierteljahres (§ 107 Abs 2, gesetzlicher Termin der Arbeitgeberkündigung). -/
  | kalendervierteljahr
  /-- Der 15. oder der Letzte eines Kalendermonats (§ 107 Abs 3, nur wenn vereinbart). -/
  | fuenfzehnterOderLetzter
  /-- Letzter Tag eines Kalendermonats (§ 107 Abs 4, gesetzlicher Termin der Arbeitnehmerkündigung). -/
  | monatsletzter
  deriving DecidableEq, Repr

/-- Letzter Tag des Monats von `d`. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Ende des Kalendervierteljahres, in dem `d` liegt (31. 3., 30. 6., 30. 9. oder 31. 12.). -/
def vierteljahresende (d : Datum) : Datum :=
  let qm := 3 * ((d.monat - 1) / 3 + 1)
  ⟨d.jahr, qm, Datum.tageImMonat d.jahr qm⟩

/-- Frühester Tag, an dem die Frist abgelaufen ist (Lesart, Annahme 1): Zugang plus die Frist. -/
def fristEnde (zugang : Datum) (f : FristDauer) : Datum :=
  match f with
  | .wochen n => zugang.plusTage (7 * n)
  | .monate n => zugang.plusMonate n

/-- Frühester möglicher Endtermin der Kündigung: der erste Termin der Art `t` an oder nach dem Fristende (Annahme 2). -/
def fruehesterTermin (zugang : Datum) (f : FristDauer) (t : Termin) : Datum :=
  let e := fristEnde zugang f
  match t with
  | .kalendervierteljahr => vierteljahresende e
  | .monatsletzter => monatsletzter e
  | .fuenfzehnterOderLetzter => if e.tag ≤ 15 then ⟨e.jahr, e.monat, 15⟩ else monatsletzter e

/-- Befund (§ 107 Abs 2, beidseitig am Zugangstag): Sechs Wochen Frist, Zugang 19. 11. 2026: Fristende 31. 12. 2026, Termin 31. 12. 2026; Zugang 20. 11. 2026: Fristende
    1. 1. 2027, nächster Termin 31. 3. 2027. Mit vereinbartem 15. oder Letzten (Abs 3) und Zugang 20. 11.: 1. 1. 2027 ist vor dem 15., Termin 15. 1. 2027. -/
theorem termin_grenzen :
    fruehesterTermin ⟨2026, 11, 19⟩ (.wochen 6) .kalendervierteljahr = ⟨2026, 12, 31⟩ ∧
    fruehesterTermin ⟨2026, 11, 20⟩ (.wochen 6) .kalendervierteljahr = ⟨2027, 3, 31⟩ ∧
    fruehesterTermin ⟨2026, 11, 20⟩ (.wochen 6) .fuenfzehnterOderLetzter = ⟨2027, 1, 15⟩ ∧
    fruehesterTermin ⟨2026, 11, 3⟩ (.monate 1) .monatsletzter = ⟨2026, 12, 31⟩ := by decide +kernel

/-- Befund (§ 107 Abs 4, beidseitig): Zugang 30. 11. 2026, einmonatige Frist: Fristende 30. 12. 2026, Termin 31. 12. 2026; Zugang 1. 12. 2026: Fristende 1. 1. 2027, Termin 31. 1. 2027. -/
theorem an_kuendigung_beispiel :
    fruehesterTermin ⟨2026, 11, 30⟩ (.monate 1) .monatsletzter = ⟨2026, 12, 31⟩ ∧
    fruehesterTermin ⟨2026, 12, 1⟩ (.monate 1) .monatsletzter = ⟨2027, 1, 31⟩ := by decide +kernel

/-- § 107 Abs 4 LAG: Ist die vereinbarte Frist der Arbeitnehmerin bzw. des Arbeitnehmers zulässig? Höchstens ein halbes Jahr (sechs Monate, in Tagen gemessen
    180), und die Arbeitgeberfrist darf nicht kürzer sein. Eine kürzere Frist als einen Monat ist für die Arbeitnehmerin bzw. den Arbeitnehmer günstiger („Mangels einer … günstigeren
    Vereinbarung“) und hier nicht ausgeschlossen. -/
def anFristZulaessig (vereinbart agFristVereinbart : FristDauer) : Bool :=
  decide (vereinbart.inTagen ≤ FristDauer.inTagen (.monate 6)) && decide (vereinbart.inTagen ≤ agFristVereinbart.inTagen)

/-- Befund (§ 107 Abs 4, beide Seiten): Sechs Monate mit gleich langer Arbeitgeberfrist zulässig; sieben Monate nicht; sechs Monate bei fünfmonatiger
    Arbeitgeberfrist nicht; ein Monat und drei Wochen (günstiger) zulässig. -/
theorem anFrist_grenzen :
    anFristZulaessig (.monate 6) (.monate 6) = true ∧ anFristZulaessig (.monate 7) (.monate 7) = false ∧
    anFristZulaessig (.monate 6) (.monate 5) = false ∧ anFristZulaessig (.monate 1) (.wochen 6) = true ∧
    anFristZulaessig (.wochen 3) (.monate 2) = true := by decide

/-- Befund (§ 107 Abs 4): Ist die Vereinbarung zulässig, ist die Arbeitgeberfrist mindestens so lang wie die der Arbeitnehmerin bzw. des Arbeitnehmers. -/
theorem anFrist_ag_nicht_kuerzer (v a : FristDauer) (h : anFristZulaessig v a = true) : v.inTagen ≤ a.inTagen := by
  unfold anFristZulaessig at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- § 108 Abs 1, 2 LAG: Ergebnis der Freizeit-Frage. -/
inductive Freizeit where
  /-- Wöchentlich mindestens diese Minuten Freizeit ohne Entgeltschmälerung. -/
  | mindestensMinuten (n : Nat)
  /-- Kein Anspruch: Die Kündigung ging nicht von der Arbeitgeberin bzw. vom Arbeitgeber aus. -/
  | keinAnspruchKeineArbeitgeberkuendigung
  /-- Kein Anspruch: Pensionsanspruch aus der gesetzlichen Pensionsversicherung und Bescheinigung über die vorläufige Krankenversicherung (Abs 2). -/
  | keinAnspruchPension
  /-- Die Arbeitnehmerin bzw. der Arbeitnehmer hat die Freizeit nicht verlangt („auf Verlangen“). -/
  | nichtVerlangt
  deriving DecidableEq, Repr

/-- § 108 LAG: Freizeit während der Kündigungsfrist. `normalarbeitszeitMinuten` ist die wöchentliche Normalarbeitszeit in Minuten; ein Fünftel, aufgerundet (Annahme 4). -/
def freizeit (arbeitgeberKuendigt verlangt pensionMitBescheinigung : Bool) (normalarbeitszeitMinuten : Nat) : Freizeit :=
  if !arbeitgeberKuendigt then .keinAnspruchKeineArbeitgeberkuendigung
  else if pensionMitBescheinigung then .keinAnspruchPension
  else if !verlangt then .nichtVerlangt
  else .mindestensMinuten ((normalarbeitszeitMinuten + 4) / 5)

/-- Befund (§ 108, alle Ausgänge): 40 Stunden Normalarbeitszeit (2 400 Minuten) ergeben acht Stunden (480 Minuten) in der Woche; die drei Ausschlüsse sind getrennte Ergebnisse. -/
theorem freizeit_ausgaenge :
    freizeit true true false 2400 = .mindestensMinuten 480 ∧ freizeit false true false 2400 = .keinAnspruchKeineArbeitgeberkuendigung ∧
    freizeit true true true 2400 = .keinAnspruchPension ∧ freizeit true false false 2400 = .nichtVerlangt := by decide

/-- Befund (§ 108 Abs 1): Die Freizeit ist nie weniger als ein Fünftel der Normalarbeitszeit (5 mal die Minuten sind mindestens die Wochenminuten). -/
theorem freizeit_mindestens_fuenftel (n : Nat) : n ≤ 5 * ((n + 4) / 5) := by omega

/-- Befund (§ 108 Abs 1): Hat die Arbeitgeberin bzw. der Arbeitgeber gekündigt, besteht ohne Pension und auf Verlangen ein Anspruch, mit 5 mal der Zahl der Minuten mindestens der Normalarbeitszeit. -/
theorem freizeit_anspruch (n m : Nat) (h : freizeit true true false n = .mindestensMinuten m) : n ≤ 5 * m := by
  simp [freizeit] at h
  omega

/-- Gründe, die § 109 Abs 2 LAG für eine Entlassung nennt (Z 1 bis 7). -/
inductive Entlassungsgrund where
  | strafbareHandlung | trunksucht | dienstversaeumnis | feuerUndLicht | taetlichkeitenOderEhrverletzung
  | sachbeschaedigung | arbeitsverweigerung
  deriving DecidableEq, Repr

/-- Ergebnis der Frage, ob die Arbeitgeberin bzw. der Arbeitgeber entlassen darf. -/
inductive Berechtigung where
  /-- Ein Fall des Katalogs des § 109 Abs 2 liegt vor (ob die Voraussetzungen der Z erfüllt sind, ist Eingabe). -/
  | katalogfall (g : Entlassungsgrund)
  /-- Kein Katalogfall, aber ein sonstiger wichtiger Grund („insbesondere“). -/
  | sonstigerWichtigerGrund
  /-- Weder Katalogfall noch sonstiger wichtiger Grund: nicht berechtigt. -/
  | nichtBerechtigt
  deriving DecidableEq, Repr

/-- § 109 Abs 2 LAG: Entlassung berechtigt? `katalog` ist der erfüllte Katalogfall, `sonstiger` ein anderer wichtiger Grund. Ob ein Grund wichtig ist, prüft das Modell nicht. -/
def entlassungBerechtigt (katalog : Option Entlassungsgrund) (sonstiger : Bool) : Berechtigung :=
  match katalog with
  | some g => .katalogfall g
  | none => if sonstiger then .sonstigerWichtigerGrund else .nichtBerechtigt

/-- Befund (§ 109, „insbesondere“): Der Katalog ist nicht abschließend: Ohne Katalogfall genügt ein sonstiger wichtiger Grund; ohne beides ist die Entlassung nicht berechtigt. -/
theorem katalog_ist_nicht_abschliessend :
    entlassungBerechtigt none true = .sonstigerWichtigerGrund ∧ entlassungBerechtigt none false = .nichtBerechtigt ∧
    entlassungBerechtigt (some .arbeitsverweigerung) false = .katalogfall .arbeitsverweigerung := by decide

/-- Zählung (§ 109 Abs 2): Der Katalog der Entlassungsgründe im Modell hat sieben Einträge, wie Z 1 bis 7 (der Austrittskatalog des Abs 1 mit sechs Z ist nicht abgebildet). -/
theorem arbeitgeberkatalog_hat_sieben :
    ([Entlassungsgrund.strafbareHandlung, .trunksucht, .dienstversaeumnis, .feuerUndLicht, .taetlichkeitenOderEhrverletzung, .sachbeschaedigung,
      .arbeitsverweigerung].length = 7) := by decide

/-- § 110 Abs 2 LAG: Von `monate` ganzen Monaten des Zeitraums nach Abs 1 sind sofort höchstens drei Monate zu zahlen; der Rest zur vereinbarten oder gesetzlichen Zeit. -/
def sofortMonate (monate : Nat) : Nat := min monate 3

/-- Der Rest, der erst zur vereinbarten oder gesetzlichen Zeit zu zahlen ist (§ 110 Abs 2 zweiter Teil). -/
def restMonate (monate : Nat) : Nat := monate - sofortMonate monate

/-- Befund (§ 110 Abs 2, beidseitig an der Grenze von drei Monaten): bis drei Monate alles sofort, bei vier Monaten drei sofort und einer später. -/
theorem sofort_rest_grenzen :
    sofortMonate 3 = 3 ∧ restMonate 3 = 0 ∧ sofortMonate 4 = 3 ∧ restMonate 4 = 1 ∧ sofortMonate 0 = 0 := by decide

/-- Befund (§ 110 Abs 2): Sofort und später ergeben genau den ganzen Zeitraum, und nie mehr als drei Monate sind sofort fällig. -/
theorem sofort_plus_rest (m : Nat) : sofortMonate m + restMonate m = m ∧ sofortMonate m ≤ 3 := by
  unfold restMonate sofortMonate
  omega

/-- Befund (§ 110 Abs 2): Betrag in Cent, der sofort gefordert werden kann: Monatsentgelt mal die sofort fälligen Monate. -/
def sofortBetragCent (monatsentgeltCent monate : Nat) : Nat := monatsentgeltCent * sofortMonate monate

/-- Beispiel (§ 110 Abs 2): Monatsentgelt 2 400 Euro und fünf Monate bis zur ordnungsgemäßen Beendigung: sofort 7 200 Euro (720 000 Cent), später 4 800 Euro. -/
theorem sofort_beispiel : sofortBetragCent 240000 5 = 720000 ∧ 240000 * restMonate 5 = 480000 := by decide

/-- § 110 Abs 6 LAG: Ist die Frist für die gerichtliche Geltendmachung von Schadenersatz wegen vorzeitiger Auflösung abgelaufen? Sechs Monate nach Ablauf des Tages, an dem der Anspruch
    erhoben werden konnte (Lesart: Tag gleicher Benennung, Annahme 1; abgelaufen am Tag danach). -/
def schadenersatzFristAbgelaufen (tagErhebbar stichtag : Datum) : Bool := Datum.lt (tagErhebbar.plusMonate 6) stichtag

/-- Befund (§ 110 Abs 6, beidseitig): Erhebbar am 15. 3. 2027: am 15. 9. 2027 noch rechtzeitig, am 16. 9. 2027 abgelaufen; erhebbar am 31. 8. 2027: Frist bis 29. 2. 2028 (Schaltjahr, Klemmregel). -/
theorem schadenersatz_frist_grenzen :
    schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = false ∧ schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = true ∧
    schadenersatzFristAbgelaufen ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = false ∧ schadenersatzFristAbgelaufen ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = true := by decide +kernel

end AustrianLawLean.LAG.Kuendigung
