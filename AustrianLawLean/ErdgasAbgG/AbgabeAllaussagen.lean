import AustrianLawLean.ErdgasAbgG.Abgabe
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum

/-!
# Erdgasabgabe: Sätze, Rundung, Vergütung und Fristen für alle Eingaben (§§ 1 bis 6, 8 ErdgasAbgG)

Fassung: wie `AustrianLawLean.ErdgasAbgG.Abgabe` (RIS, geltende Fassung vom 7. Dezember 2026, am 17. Dezember 2026 gegen den Zwischenspeicher gelesen, Text unverändert, CC BY 4.0). ErdgasAbgG (Gesetzesnummer `10005028`): § 1 (`NOR40254822`), § 2 (`NOR40254823`), § 3 (`NOR40254824`), § 4 (`NOR40254825`), § 5 (`NOR40218273`), § 6 (`NOR40258751`), § 8 (`NOR40258752`). Dieses Modul ändert keine Definition;
es beweist für alle Zeitpunkte, Mengen und Verwendungen, was `Abgabe` nur an einzelnen Werten mit `decide` prüft.

Wortlaut (wie im Kopf von `Abgabe`): § 5 Abs 2: „Die Abgabe beträgt 0,066 Euro je m 3 .“ § 8 Abs 6: „Abweichend von § 5 Abs. 2 und 4,
jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2019, beträgt für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025
die Abgabe nach § 5 Abs. 2 0,01196 Euro anstelle von 0,066 Euro je m 3 und nach § 5 Abs. 4 0,0038 Euro anstelle von 0,021 Euro je m 3 .“
§ 6 Abs 1 Satz 1: „Der Abgabenschuldner gemäß § 4 Abs. 1 sowie der Netzbetreiber gemäß § 4 Abs. 2 hat bis zum 15. des auf den
Kalendermonat zweitfolgenden Monates (Fälligkeitstag) die Abgabe für die im Kalendermonat gelieferte oder verbrauchte bzw.
weitergeleitete Menge Erdgas selbst zu berechnen und zu entrichten.“ § 6 Abs 6: „Anträge auf Vergütung oder Erstattung nach § 3 Abs. 2
und 3 sind nur für volle Kalendermonate zulässig und bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Verwendung folgenden
Kalenderjahrs bei dem nach Abs. 5 zuständigen Finanzamt zu stellen.“

## Befunde

* **Der Satz nimmt ab Mai 2022 nie ab und hat nur vier Werte** (`satz_nur_vier_werte`, `satz_none_gdw`; `satz_monoton_zeit` und `satz_wasserstoff_unter_erdgas` sind ausgewiesen: sie entfalten die Satztabelle `satz`): Für jeden Zeitpunkt
  (Monate 1 bis 12; die Sätze rechnen mit dem Monatsindex) und jeden Energieträger ist der Satz 1 196, 6 600, 380 oder 2 100 Millicent je m³ (oder nicht modelliert, genau vor dem 1. Mai 2022);
  zu einem späteren Zeitpunkt ist er nie niedriger als zu einem früheren (beide ab Mai 2022; für Vorgänge nach dem 30. April 2022 senkte
  § 8 Abs 6 den Satz von 0,066 auf 0,01196 Euro je m³, davor rechnet das Modell nicht). Biogas hat denselben Satz wie Erdgas (`satz_biogas_wie_erdgas`),
  Wasserstoff stets einen niedrigeren (`satz_wasserstoff_unter_erdgas`, ausgewiesen); Biogas und Wasserstoff sind nach dem Stand vom 7. Dezember 2026
  aber nicht Steuergegenstand (`steuergegenstand` in `Abgabe`, Kundmachungsvorbehalt), der Satz gälte erst mit Kundmachung. Der Sprung am 1. Jänner 2025 ist der einzige Wechsel zwischen
  Mai 2022 und Dezember 2026 (`satz_konstant_zwischen`; überschneidet sich teils mit `Abgabe.satz_ab_2025` und `Abgabe.satz_2022_2024`).
* **Die Absenkung 2022 bis 2024 ist für jede Menge über null (Erdgas und Biogas) etwas weniger als ein Fünftel, in Cent nicht** (`abgabe_absenkung_millicent`,
  `absenkung_in_cent_nicht_immer`; Mengen in ganzen m³, `k : Nat`; `abgabe_absenkung_millicent` ist ein Rechenbeleg über die Zahlen 1 196 und 6 600, die Bindung an die Zeiträume tragen `satz_konstant_zwischen` und die Beispiele): In Millicent ist der Satz ab 2025 für jede Menge über null mehr als das Fünffache und weniger als das
  Sechsfache des abgesenkten. Nach der Rundung auf Cent gilt weniger als das Sechsfache nicht für jede Menge: 1 m³ kostet 2023 1 Cent,
  2025 aber 7 Cent (mehr als das Sechsfache).
* **Rundung (Lesart der Rechnung je Kalendermonat)** (`cent_erdgas_voll`, `cent_erdgas_genau_gdw`, `rundung_teilung`,
  `abgabe_teilung_erdgas`): Bei 0,066 Euro je m³ sind es für jede Menge `k` (ganze m³) genau `(66 k + 5) / 10` Cent, und der Betrag ist genau dann
  ein ganzer Cent-Betrag, wenn `k` durch 5 teilbar ist. Dass § 6 Abs 1 Satz 1 eine Berechnung „für die im Kalendermonat gelieferte oder
  verbrauchte bzw. weitergeleitete Menge“ verlangt, ist der Grund, die Menge eines Monats zu **einem** Betrag zu rechnen. Die Rundung auf Cent selbst ist § 204 BAO (`Energieabgaben.Gemeinsam.inCentGerundet`); dass sie auf den Monatsbetrag angewandt wird,
  gehört zur selben Lesart. Eine Rundung je Lieferung wäre eine andere Lesart und ist nicht modelliert; bei Zerlegung in zwei
  Teilmengen würde sie um höchstens einen Cent verändern, in beide Richtungen (`teilung_teurer`, `teilung_billiger`), bei mehr
  Teilmengen entsprechend mehr (zehn Lieferungen zu 1 m³: 70 Cent gegen 66 Cent). Das ist eine Aussage über die Arithmetik, keine über die Rechtslage.
* **Vergütung: genau die Fälle des § 3 Abs 2, im Modell mit einem Zweck je Verwendung** (`verguetung_gdw`, `verguetung_hoechstens_ein_grund`, `treibstoff_nie_verguetet`):
  Für jede Verwendung (ein Zweck je Verwendung, keine gemischte Verwendung) gibt es höchstens einen Vergütungsgrund; es gibt ihn genau dann, wenn nachweislich versteuert wurde, der Stoff
  Steuergegenstand ist und der Zweck passt (Erdgas und Biogas: andere Zwecke oder Stromerzeugung; Wasserstoff: alles außer Treibstoff).
  Treibstoff wird für keinen Stoff vergütet. Erdgas zum Verheizen nie, Wasserstoff zum Verheizen, wenn nachweislich versteuert, genau mit Kundmachung
  (`verheizen_erdgas_nie`, `verheizen_wasserstoff_gdw_kundmachung`). Die Kundmachung ändert nie einen bestehenden Grund
  (`kundmachung_aendert_nichts_bestehendes`); ohne sie gibt es Gründe nur für Erdgas (`ohne_kundmachung_nur_erdgas`).
* **Antrag und Fälligkeit** (`antrag_gdw`, `antrag_scharf`, `faelligkeit_index`; ausgewiesen: sie entfalten `antragRechtzeitig` und `faelligkeit`;
  Fristende mit Kalender: `Gemeinsam.antragEnde`, `antrag_ende_nie_vor_31_12`, `antrag_ende_sonntag_2028`): Mit **Jahresgranularität**, also ohne Fristverschiebung, ist der Antrag
  genau dann rechtzeitig, wenn das Antragsjahr höchstens das Jahr nach der Verwendung ist; die Sätze rechnen die ersten Tage des übernächsten Jahres mit (Grenze des Modells). Das rechnerische Fristende ist der 31. Dezember des Jahres nach der Verwendung. Fällt er auf einen Samstag, Sonntag oder Feiertag
  (31. 12. 2022 Samstag, 31. 12. 2023 Sonntag, 31. 12. 2028 Sonntag, danach Neujahr), rückt er nach Art 5 EuFrÜb
  oder § 108 Abs 3 BAO (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember) auf den nächsten Werktag, hier den 2. Jänner. **Ob eine dieser Regeln auf
  die Frist des § 6 Abs 6 wirkt (Handlungsfrist „bei sonstigem Verlust des Anspruchs“), ist offene Lesart:**
  `Gemeinsam.antragEnde` nimmt die Fristfunktion als Eingabe (`Fristfunktion.handlung Regel.keine` rechnet ohne Verschiebung, `.handlung Regel.avg33` wie § 108
  Abs 3 BAO, `.handlung Regel.art5` nach Art 5 EuFrÜb); am 2. 1. 2029 geben sie verschiedene Ergebnisse (`antrag_ende_sonntag_2028`).
  Die Fälligkeit liegt für jeden Monat genau zwei Monate später (ohne den 15. als Tag). Das Modell prüft nicht, dass der Antrag nach der Verwendung liegt:
  Ein Antrag in einem Jahr vor der Verwendung gilt als rechtzeitig (`antrag_vor_verwendung`; Grenze des Modells, nicht des Gesetzes).
* **Steuerbarkeit für jeden Sachverhalt des Modells** (`tatbestaende_ausserhalb`, `lieferung_gdw`, `verbrauch_gdw`,
  `selbsthergestellt_nur_mehr`, `haftender_nie_schuldner`; `lieferung_gdw` und `verbrauch_gdw` sind ausgewiesen: sie entfalten `tatbestaende`; Weiterlieferung nur ganz oder gar nicht, Lesart in `Vorgang.zurWeiterlieferung`): Außerhalb des Steuergebiets entsteht nie ein Tatbestand. Die Lieferung ist Tatbestand genau bei Lieferung im
  Steuergebiet ohne Bestimmung zur Weiterlieferung, der Verbrauch genau bei Verbrauch durch ein Erdgasunternehmen, von selbst hergestelltem
  oder von verbrachtem Erdgas im Steuergebiet. Die Rolle des Haftenden nach § 4 Abs 2 (Netzbetreiber) ist nie die des Schuldners nach § 4 Abs 1 (Rollen, nicht Personen).

## Lesarten (Nachtrag nach Review)

* **„im Steuergebiet“ in § 1 Abs 1 Z 2:** Der Satz `tatbestaende_ausserhalb` folgt der Lesart des Ausgangsmoduls, dass die Ortsangabe beide Alternativen erfasst; im Wortlaut steht sie nur hinter der zweiten.
* Bewiesen sind Teilungen in zwei Teilmengen; Aussagen über zehn Lieferungen (70 gegen 66 Cent) sind Rechenbeispiele, kein Satz.
* Die Fälligkeit rechnet nur den Monat, nicht den 15. als Tag (und verschiebt keinen 15. auf einen freien Tag).
* **Antragsfrist (§ 6 Abs 6):** Rechtlich eine Frist, vor deren Ablauf eine Handlung (der Antrag) vorzunehmen ist; ihr rechnerisches Ende ist der 31. Dezember des
  Jahres nach der Verwendung. `antragRechtzeitig` (Bestand in `Energieabgaben.Gemeinsam`) vergleicht nur Jahreszahlen und rechnet damit ohne Fristverschiebung.
  `Gemeinsam.antragEnde` rechnet mit `Grundlagen.Fristende`, die Fristfunktion ist Eingabe, weil offen ist, ob § 108 Abs 3 BAO oder Art 5 EuFrÜb die Frist erfasst
  (Stand der Suche im Kopf von `Energieabgaben.Gemeinsam`); `Gemeinsam.antragEnde` hat keine Voreinstellung, `antragRechtzeitigLesarten` rechnet beide Lesarten.
* **Mengen** sind ganze m³ (`Nat`); Bruchteile sind nicht darstellbar.

## Nicht modelliert

Wie in `Abgabe` (Kombinierte Nomenklatur, Erhebung, Zwölftel-Vorauszahlung, Jahresabgabenerklärung, Aufzeichnungspflichten,
Weiterlieferung nur ganz oder gar nicht, Vorgänge vor dem 1. Mai 2022, Anträge nur für volle Kalendermonate nach § 6 Abs 6, Fristverschiebung in `antragRechtzeitig` (dafür `Gemeinsam.antragEnde`; welche Regel gilt, ist offen), gemischte
Verwendung mit mehreren Zwecken). Die Rundung je Lieferung ist nicht modelliert (siehe Befunde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6, 8 ErdgasAbgG (Sätze, Rundung, Vergütung und Fristen für alle Eingaben) | `satz_nur_vier_werte`, `satz_none_gdw`, `cent_erdgas_voll`, `cent_erdgas_genau_gdw`, `abgabe_teilung_erdgas`, `kundmachung_aendert_nichts_bestehendes`, `selbsthergestellt_nur_mehr`

namespace AustrianLawLean.ErdgasAbgG.AbgabeAllaussagen

open Energieabgaben.Gemeinsam
open ErdgasAbgG.Abgabe
open Grundlagen (Datum)

/-! ## Sätze (§ 5, § 8 Abs 6) -/

/-- § 8 Abs 6 mit § 5: Vor dem 1. Mai 2022 ist der Satz nicht modelliert (`none`), ab diesem Monat gibt es einen Satz, und zwar für jeden
    Zeitpunkt und jeden Energieträger. -/
theorem satz_none_gdw (z : Zeitpunkt) (t : Energietraeger) : satz z t = none ↔ z.index < 2022 * 12 + 5 := by
  unfold satz Zeitpunkt.nichtVor
  by_cases h1 : 2025 * 12 + 1 ≤ z.index <;> by_cases h2 : 2022 * 12 + 5 ≤ z.index <;> simp [h1, h2] <;> omega

/-- Beispiel zu `satz_none_gdw`: April 2022 nicht modelliert, Mai 2022 ja (beidseitig der Grenze). -/
example : satz ⟨2022, 4⟩ .erdgas = none ∧ satz ⟨2022, 5⟩ .erdgas ≠ none := by decide

/-- Der Satz hat nur vier mögliche Werte: 1 196 und 6 600 Millicent je m³ bei Erdgas und Biogas, 380 und 2 100 bei Wasserstoff
    (§ 5 Abs 2 und 4, § 8 Abs 6); nach Energieträger getrennt. -/
theorem satz_nur_vier_werte (z : Zeitpunkt) (t : Energietraeger) (a : Nat) (h : satz z t = some a) :
    (t = .wasserstoff ∧ (a = 380 ∨ a = 2100)) ∨ (t ≠ .wasserstoff ∧ (a = 1196 ∨ a = 6600)) := by
  unfold satz at h
  by_cases p : z.nichtVor 2025 1 = true <;> by_cases q : z.nichtVor 2022 5 = true <;> cases t <;> simp [p, q] at h ⊢ <;> omega

/-- Beispiel zu `satz_nur_vier_werte`: ein Wert aus jedem der vier Fälle. -/
example : satz ⟨2023, 1⟩ .erdgas = some 1196 ∧ satz ⟨2026, 1⟩ .erdgas = some 6600 ∧
    satz ⟨2023, 1⟩ .wasserstoff = some 380 ∧ satz ⟨2026, 1⟩ .wasserstoff = some 2100 := by decide

/-- (Ausgewiesen: entfaltet die Satztabelle `satz`.) Der Satz nimmt mit der Zeit nie ab: Ist er zu beiden Zeitpunkten bestimmt (also ab Mai 2022, `satz_none_gdw`), ist er später nie
    niedriger. Über den 1. Mai 2022 hinweg gilt das nicht: Davor galten 0,066 Euro je m³, das Modell kennt diese Vorgänge nicht. -/
theorem satz_monoton_zeit (z1 z2 : Zeitpunkt) (t : Energietraeger) (h : z1.index ≤ z2.index) (a b : Nat)
    (h1 : satz z1 t = some a) (h2 : satz z2 t = some b) : a ≤ b := by
  unfold satz Zeitpunkt.nichtVor at h1 h2
  by_cases p : 2025 * 12 + 1 ≤ z1.index <;> by_cases q : 2025 * 12 + 1 ≤ z2.index <;>
    by_cases r : 2022 * 12 + 5 ≤ z1.index <;> by_cases s : 2022 * 12 + 5 ≤ z2.index <;>
    cases t <;> simp [p, q, r, s] at h1 h2 <;> omega

/-- Beispiel zu `satz_monoton_zeit`: Dezember 2024 (1 196) vor Jänner 2025 (6 600), mit dem Sprung dazwischen. -/
example : satz ⟨2024, 12⟩ .erdgas = some 1196 ∧ satz ⟨2025, 1⟩ .erdgas = some 6600 ∧ 1196 ≤ 6600 := by decide

/-- Zwischen Mai 2022 und Dezember 2024 ist der Satz derselbe (kein Wechsel im Lauf der Absenkung), und ab Jänner 2025 ebenfalls. -/
theorem satz_konstant_zwischen (z1 z2 : Zeitpunkt) (t : Energietraeger)
    (h : (2022 * 12 + 5 ≤ z1.index ∧ z1.index ≤ z2.index ∧ z2.index < 2025 * 12 + 1) ∨ 2025 * 12 + 1 ≤ z1.index ∧ z1.index ≤ z2.index) :
    satz z1 t = satz z2 t := by
  unfold satz Zeitpunkt.nichtVor
  have p : (2025 * 12 + 1 ≤ z1.index) ↔ (2025 * 12 + 1 ≤ z2.index) := by omega
  have r : (2022 * 12 + 5 ≤ z1.index) ∧ (2022 * 12 + 5 ≤ z2.index) := by omega
  simp [p, r.1, r.2]

/-- Beispiel zu `satz_konstant_zwischen`: Mai 2022 und Dezember 2024 gleich; Dezember 2024 und Jänner 2025 verschieden (Grenze). -/
example : satz ⟨2022, 5⟩ .erdgas = satz ⟨2024, 12⟩ .erdgas ∧ satz ⟨2024, 12⟩ .erdgas ≠ satz ⟨2025, 1⟩ .erdgas := by decide

/-- Biogas hat zu jedem Zeitpunkt denselben Satz wie Erdgas (§ 5 Abs 2 gilt für Erdgas im Sinn des § 2 Abs 1, Z 1 und 2). -/
theorem satz_biogas_wie_erdgas (z : Zeitpunkt) : satz z .biogas = satz z .erdgas := by
  unfold satz
  by_cases p : z.nichtVor 2025 1 = true <;> by_cases q : z.nichtVor 2022 5 = true <;> simp [p, q]

/-- (Ausgewiesen: entfaltet die Satztabelle `satz`.) Wasserstoff hat zu jedem Zeitpunkt einen niedrigeren Satz als Erdgas (0,021 gegen 0,066 Euro, 0,0038 gegen 0,01196 Euro). -/
theorem satz_wasserstoff_unter_erdgas (z : Zeitpunkt) (w e : Nat) (hw : satz z .wasserstoff = some w) (he : satz z .erdgas = some e) :
    w < e := by
  unfold satz at hw he
  by_cases p : z.nichtVor 2025 1 = true <;> by_cases q : z.nichtVor 2022 5 = true <;> simp [p, q] at hw he <;> omega

/-- Beispiel zu `satz_wasserstoff_unter_erdgas`: 2026 und 2023. -/
example : satz ⟨2026, 1⟩ .wasserstoff = some 2100 ∧ satz ⟨2026, 1⟩ .erdgas = some 6600 ∧
    satz ⟨2023, 1⟩ .wasserstoff = some 380 ∧ satz ⟨2023, 1⟩ .erdgas = some 1196 := by decide

/-! ## Absenkung 2022 bis 2024 und Rundung -/

/-- (Rechenbeleg über die Zahlen 1 196 und 6 600, nicht über `satz`.) Für jede Menge über null ist die Abgabe ab 2025 (in Millicent) mehr als das Fünffache und weniger als das Sechsfache der abgesenkten
    Abgabe (5 mal 1 196 ist 5 980, 6 mal 1 196 ist 7 176; 6 600 liegt dazwischen). -/
theorem abgabe_absenkung_millicent (k : Nat) (hk : 0 < k) :
    5 * abgabe k 1196 < abgabe k 6600 ∧ abgabe k 6600 < 6 * abgabe k 1196 := by
  unfold abgabe
  change 5 * (k * 1196 : Nat) < (k * 6600 : Nat) ∧ (k * 6600 : Nat) < 6 * (k * 1196 : Nat)
  constructor <;> omega

/-- Beispiel zu `abgabe_absenkung_millicent`: 1 000 m³ kosten abgesenkt 11,96 Euro, voll 66 Euro (5 980 000 gegen 6 600 000 gegen 7 176 000 Millicent). -/
example : 5 * abgabe 1000 1196 < abgabe 1000 6600 ∧ abgabe 1000 6600 < 6 * abgabe 1000 1196 := by decide

/-- Grenze des Satzes `abgabe_absenkung_millicent`: In Cent, nach der Rundung, gilt weniger als das Sechsfache nicht für jede Menge:
    1 m³ kostet abgesenkt 1 Cent, voll 7 Cent; mehr als das Fünffache gilt dort aber noch. -/
theorem absenkung_in_cent_nicht_immer :
    ¬ (∀ k : Nat, 0 < k → inCentGerundet (abgabe k 6600) < 6 * inCentGerundet (abgabe k 1196)) := by
  intro h
  have := h 1 (by decide)
  revert this
  decide

/-- Beispiel zu `absenkung_in_cent_nicht_immer`: 1 m³ kostet abgesenkt 1 Cent, voll 7 Cent, das ist mehr als das Fünffache und mehr als das Sechsfache. -/
example : inCentGerundet (abgabe 1 1196) = 1 ∧ inCentGerundet (abgabe 1 6600) = 7 ∧ 5 * 1 < 7 ∧ 6 * 1 < 7 := by decide

/-- Bei 0,066 Euro je m³ sind es für jede Menge `k` genau `(66 k + 5) / 10` Cent (6,6 Cent je m³, kaufmännisch gerundet nach § 204 BAO,
    `inCentGerundet`; Lesart: ein Betrag für die Menge des Monats). -/
theorem cent_erdgas_voll (k : Nat) : inCentGerundet (abgabe k 6600) = (66 * k + 5) / 10 := by
  unfold inCentGerundet abgabe
  omega

/-- Beispiel zu `cent_erdgas_voll`: 1 m³ sind 7 Cent, 2 m³ 13 Cent, 5 m³ genau 33 Cent. -/
example : inCentGerundet (abgabe 1 6600) = 7 ∧ inCentGerundet (abgabe 2 6600) = 13 ∧ inCentGerundet (abgabe 5 6600) = 33 := by decide

/-- Die Abgabe bei 0,066 Euro je m³ ist genau dann ein ganzer Cent-Betrag (ohne Rundung), wenn die Menge durch 5 teilbar ist. -/
theorem cent_erdgas_genau_gdw (k : Nat) : inCentGerundet (abgabe k 6600) * 1000 = abgabe k 6600 ↔ k % 5 = 0 := by
  unfold inCentGerundet abgabe
  omega

/-- Beispiel zu `cent_erdgas_genau_gdw`: 5 m³ genau (33 Cent), 4 m³ gerundet (26,4 Cent werden 26). -/
example : inCentGerundet (abgabe 5 6600) * 1000 = abgabe 5 6600 ∧ inCentGerundet (abgabe 4 6600) * 1000 ≠ abgabe 4 6600 := by decide

/-- Die Rundung auf Cent verträgt sich mit der Teilung eines Betrags bis auf einen Cent: Der gerundete Gesamtbetrag und die Summe der
    gerundeten Teilbeträge unterscheiden sich um höchstens einen Cent, in beide Richtungen. -/
theorem rundung_teilung (a b : Nat) :
    inCentGerundet (a + b) ≤ inCentGerundet a + inCentGerundet b + 1 ∧
    inCentGerundet a + inCentGerundet b ≤ inCentGerundet (a + b) + 1 := by
  unfold inCentGerundet
  omega

/-- Dasselbe für die Erdgasabgabe: Die Abgabe der Gesamtmenge im Monat (ein Betrag) und die Summe der Abgaben zweier Teilmengen
    (zwei Beträge) unterscheiden sich in Cent um höchstens einen, für jeden Satz und jede Aufteilung. Lesart: Rechnung je Kalendermonat
    (§ 6 Abs 1 Satz 1), siehe Kopf. -/
theorem abgabe_teilung_erdgas (a b s : Nat) :
    inCentGerundet (abgabe (a + b) s) ≤ inCentGerundet (abgabe a s) + inCentGerundet (abgabe b s) + 1 ∧
    inCentGerundet (abgabe a s) + inCentGerundet (abgabe b s) ≤ inCentGerundet (abgabe (a + b) s) + 1 := by
  have h : abgabe (a + b) s = abgabe a s + abgabe b s := by unfold abgabe; exact Nat.add_mul a b s
  rw [h]
  exact rundung_teilung _ _

/-- Die Grenze ist erreicht, in der Richtung „Teilung teurer“: 2 mal 1 m³ einzeln gerechnet 14 Cent, zusammen 13 Cent (Satz 2026). -/
theorem teilung_teurer :
    inCentGerundet (abgabe 1 6600) + inCentGerundet (abgabe 1 6600) = inCentGerundet (abgabe (1 + 1) 6600) + 1 := by
  decide

/-- Die Grenze ist erreicht, in der Richtung „Teilung billiger“: 1 m³ und 2 m³ einzeln gerechnet 3 Cent, zusammen 4 Cent (Satz 2023). -/
theorem teilung_billiger :
    inCentGerundet (abgabe (1 + 2) 1196) = inCentGerundet (abgabe 1 1196) + inCentGerundet (abgabe 2 1196) + 1 := by
  decide

/-! ## Vergütung (§ 3 Abs 2) -/

/-- Festhalten des Ausgangspunkts der Beispiele (`Verwendung.keine`): keine Befreiungsvoraussetzung, nicht nachweislich versteuert, Zweck
    Verheizen; die Beispiele unten ändern davon jeweils ein Feld. -/
example : Verwendung.keine.herstellungTransportSpeicherung = false ∧ Verwendung.keine.transportVerarbeitungMineraloel = false ∧
    Verwendung.keine.nachweislichVersteuert = false ∧ Verwendung.keine.zweck = .verheizen := by
  decide

/-- § 3 Abs 2 ErdgasAbgG für jede Verwendung, jeden Stoff und jede Kundmachungslage (ausgewiesen: entfaltet `verguetungsgruende`): Es gibt einen Vergütungsgrund genau dann, wenn
    nachweislich versteuert wurde, der Stoff Steuergegenstand ist und der Zweck passt (Erdgas, Biogas: andere Zwecke oder
    Stromerzeugung; Wasserstoff: jeder Zweck außer Treibstoff). -/
theorem verguetung_gdw (k : Bool) (t : Energietraeger) (v : Verwendung) :
    verguetungsgruende k t v ≠ [] ↔
      (v.nachweislichVersteuert = true ∧ steuergegenstand k t = true ∧
        ((t = .wasserstoff ∧ v.zweck ≠ .treibstoff) ∨ (t ≠ .wasserstoff ∧ (v.zweck = .andere ∨ v.zweck = .stromerzeugung)))) := by
  obtain ⟨a, b, c, z⟩ := v
  cases k <;> cases t <;> cases c <;> cases z <;> simp [verguetungsgruende, steuergegenstand]

/-- Beispiel zu `verguetung_gdw`: Erdgas, versteuert, Stromerzeugung (ja); dasselbe unversteuert (nein); Wasserstoff als Treibstoff (nein). -/
example :
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .stromerzeugung } ≠ [] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with zweck := .stromerzeugung } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff } = [] := by
  decide

/-- Für jede Verwendung gibt es höchstens einen Vergütungsgrund (das Modell kennt je Verwendung einen Zweck). -/
theorem verguetung_hoechstens_ein_grund (k : Bool) (t : Energietraeger) (v : Verwendung) :
    (verguetungsgruende k t v).length ≤ 1 := by
  obtain ⟨a, b, c, z⟩ := v
  cases k <;> cases t <;> cases c <;> cases z <;> simp [verguetungsgruende, steuergegenstand]

/-- Beispiel zu `verguetung_hoechstens_ein_grund`: genau ein Grund bei Stromerzeugung, keiner bei Treibstoff. -/
example :
    (verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .stromerzeugung }).length = 1 ∧
    (verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff }).length = 0 := by
  decide

/-- Treibstoff wird für keinen Stoff und bei keiner Kundmachungslage vergütet (Abs 2 Z 1 und 3 schließen ihn aus; Z 2 ist die
    Stromerzeugung). -/
theorem treibstoff_nie_verguetet (k : Bool) (t : Energietraeger) (v : Verwendung) (h : v.zweck = .treibstoff) :
    verguetungsgruende k t v = [] := by
  obtain ⟨a, b, c, z⟩ := v
  simp only at h
  subst h
  cases k <;> cases t <;> cases c <;> simp [verguetungsgruende, steuergegenstand]

/-- Beispiel zu `treibstoff_nie_verguetet`: Erdgas und Wasserstoff als Treibstoff, mit Kundmachung. -/
example :
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff } = [] := by
  decide

/-- Erdgas zum Verheizen wird nie vergütet, gleich ob nachweislich versteuert oder nicht und ob kundgemacht ist (Heizen ist die
    Ausnahme in Abs 2 Z 1). -/
theorem verheizen_erdgas_nie (k : Bool) (v : Verwendung) (h : v.zweck = .verheizen) :
    verguetungsgruende k .erdgas v = [] := by
  obtain ⟨a, b, c, z⟩ := v
  simp only at h
  subst h
  cases k <;> cases c <;> simp [verguetungsgruende, steuergegenstand]

/-- Wasserstoff zum Verheizen wird, wenn nachweislich versteuert, genau mit Kundmachung vergütet (Abs 2 Z 3 nimmt nur den Treibstoff aus). -/
theorem verheizen_wasserstoff_gdw_kundmachung (k : Bool) (v : Verwendung) (h : v.zweck = .verheizen)
    (hv : v.nachweislichVersteuert = true) : verguetungsgruende k .wasserstoff v ≠ [] ↔ k = true := by
  obtain ⟨a, b, c, z⟩ := v
  simp only at h hv
  subst h hv
  cases k <;> simp [verguetungsgruende, steuergegenstand]

/-- Beispiel zu `verheizen_wasserstoff_gdw_kundmachung` und `verheizen_erdgas_nie`: Verheizen, versteuert; Wasserstoff ohne und mit Kundmachung, Erdgas mit Kundmachung. -/
example :
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } ≠ [] ∧
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true } = [] := by
  decide

/-- Eine Kundmachung ändert nie einen schon bestehenden Vergütungsgrund: Gibt es ohne Kundmachung einen, ist es mit Kundmachung derselbe. -/
theorem kundmachung_aendert_nichts_bestehendes (t : Energietraeger) (v : Verwendung)
    (h : verguetungsgruende false t v ≠ []) : verguetungsgruende true t v = verguetungsgruende false t v := by
  obtain ⟨a, b, c, z⟩ := v
  cases t <;> cases c <;> cases z <;> simp_all [verguetungsgruende, steuergegenstand]

/-- Ohne Kundmachung gibt es Vergütungsgründe nur für Erdgas im engeren Sinn (Stand 7. Dezember 2026: Biogas und Wasserstoff nicht). -/
theorem ohne_kundmachung_nur_erdgas (t : Energietraeger) (v : Verwendung) (h : verguetungsgruende false t v ≠ []) : t = .erdgas := by
  obtain ⟨a, b, c, z⟩ := v
  cases t <;> cases c <;> cases z <;> simp_all [verguetungsgruende, steuergegenstand]

/-- Beispiel zu den beiden Sätzen: Biogas, versteuert, andere Zwecke: ohne Kundmachung keiner, mit Kundmachung einer. -/
example :
    verguetungsgruende false .biogas { Verwendung.keine with nachweislichVersteuert := true, zweck := .andere } = [] ∧
    verguetungsgruende true .biogas { Verwendung.keine with nachweislichVersteuert := true, zweck := .andere } ≠ [] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .andere } =
      verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .andere } := by
  decide

/-! ## Fristen (§ 6 Abs 1 und 6) -/

/-- § 6 Abs 6, **Jahresgranularität ohne Fristverschiebung** (ausgewiesen: entfaltet `antragRechtzeitig`, das nur Jahreszahlen vergleicht): Der Antrag ist genau
    dann rechtzeitig, wenn das Antragsjahr höchstens das Jahr nach der Verwendung ist. Eine Verschiebung des Fristendes (31. Dezember) auf einen freien Tag ist darin
    nicht modelliert; dafür `Gemeinsam.antragEnde`. -/
theorem antrag_gdw (verwendungsjahr antragsjahr : Nat) :
    antragRechtzeitig verwendungsjahr antragsjahr = true ↔ antragsjahr ≤ verwendungsjahr + 1 := by
  unfold antragRechtzeitig
  simp

/-- Scharf, nur auf Jahresebene und ohne Fristverschiebung: Im Jahr nach der Verwendung gilt der Antrag als rechtzeitig, im übernächsten Jahr als verspätet.
    Der 1. und 2. Jänner des übernächsten Jahres sind hier mitgemeint, obwohl ein Fristende am 31. Dezember auf einem freien Tag dorthin rücken könnte (`antrag_ende_sonntag_2028`): Das Modell rechnet nur Jahreszahlen. -/
theorem antrag_scharf (j : Nat) : antragRechtzeitig j (j + 1) = true ∧ antragRechtzeitig j (j + 2) = false := by
  unfold antragRechtzeitig
  simp

/-- Beispiel zu `antrag_scharf` (Jahresebene): Verwendung 2026, Antrag 2027 ja, 2028 nein. -/
example : antragRechtzeitig 2026 2027 = true ∧ antragRechtzeitig 2026 2028 = false := by decide

/-- Das Fristende der Antragsfrist liegt nie vor dem 31. Dezember des Jahres nach der Verwendung, für jede Fristfunktion mit Handlungsregel (Verschiebung nie rückwärts). -/
theorem antrag_ende_nie_vor_31_12 (r : Grundlagen.Fristende.Regel) (j : Nat) :
    Datum.toTag ⟨j + 1, 12, 31⟩ ≤ (antragEnde (.handlung r) j).frueh := by
  unfold antragEnde Grundlagen.Fristende.Fristfunktion.ende
  exact Grundlagen.Fristende.ende_frueh_nie_frueher r _ _

/-- Beispiel: Verwendung 2027, das rechnerische Ende ist Sonntag, der 31. Dezember 2028, danach Neujahr. Ohne Verschiebung (`Regel.keine`) ist der Antrag am Dienstag,
    2. Jänner 2029 verspätet, nach § 108 Abs 3 BAO (`avg33`) und nach Art 5 EuFrÜb rechtzeitig; am Freitag, 29. Dezember 2028 ist er nach allen drei Rechnungen rechtzeitig, am 3. Jänner 2029 nach allen verspätet. -/
theorem antrag_ende_sonntag_2028 :
    Datum.wochentag ⟨2028, 12, 31⟩ = 6 ∧
    antragRechtzeitigAm (.handlung .keine) 2027 ⟨2029, 1, 2⟩ = .nein ∧
    antragRechtzeitigAm (.handlung .avg33) 2027 ⟨2029, 1, 2⟩ = .ja ∧
    antragRechtzeitigAm (.handlung .art5) 2027 ⟨2029, 1, 2⟩ = .ja ∧
    antragRechtzeitigAm (.handlung .keine) 2027 ⟨2028, 12, 29⟩ = .ja ∧
    antragRechtzeitigAm (.handlung .avg33) 2027 ⟨2029, 1, 3⟩ = .nein ∧
    antragRechtzeitigAm (.handlung .art5) 2027 ⟨2029, 1, 3⟩ = .nein := by
  decide +kernel

/-- Grenze des Modells: Ein Antrag in einem Jahr vor der Verwendung gilt als rechtzeitig; dass der Antrag nach der Verwendung zu liegen
    hat (nur für volle Kalendermonate, § 6 Abs 6), ist nicht modelliert. -/
theorem antrag_vor_verwendung (j : Nat) : antragRechtzeitig (j + 1) j = true := by
  unfold antragRechtzeitig
  simp
  omega

/-- § 6 Abs 1 Satz 1 (ausgewiesen: entfaltet `faelligkeit`): Für jeden Kalendermonat liegt der Fälligkeitsmonat genau zwei Monate später (Monatszahl nach `Zeitpunkt.index`),
    und er ist wieder ein Kalendermonat zwischen 1 und 12. -/
theorem faelligkeit_index (z : Zeitpunkt) (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12) :
    (faelligkeit z).index = z.index + 2 ∧ 1 ≤ (faelligkeit z).monat ∧ (faelligkeit z).monat ≤ 12 := by
  unfold faelligkeit Zeitpunkt.index
  split <;> simp <;> omega

/-- Beispiel zu `faelligkeit_index`: Oktober (kein Jahreswechsel), November und Dezember (Jahreswechsel), beide Seiten der Grenze 11. -/
example : faelligkeit ⟨2026, 10⟩ = ⟨2026, 12⟩ ∧ faelligkeit ⟨2026, 11⟩ = ⟨2027, 1⟩ ∧ faelligkeit ⟨2026, 12⟩ = ⟨2027, 2⟩ := by decide

/-! ## Steuerbarkeit (§ 1 Abs 1, § 4) -/

/-- Außerhalb des Steuergebiets (Jungholz, Mittelberg) erfüllt kein Sachverhalt einen Tatbestand des § 1 Abs 1, für jeden Sachverhalt. -/
theorem tatbestaende_ausserhalb (v : Vorgang) (h : v.imSteuergebiet = false) : Abgabe.tatbestaende v = [] := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  simp only at h
  subst h
  simp [Abgabe.tatbestaende, Energieabgaben.Gemeinsam.tatbestaende]

/-- Die Lieferung ist Tatbestand genau bei Lieferung im Steuergebiet, die nicht zur Weiterlieferung bestimmt ist (§ 1 Abs 1 Z 1; ausgewiesen:
    entfaltet `tatbestaende`). -/
theorem lieferung_gdw (v : Vorgang) :
    Tatbestand.lieferung ∈ Abgabe.tatbestaende v ↔ (v.imSteuergebiet = true ∧ v.geliefert = true ∧ v.zurWeiterlieferung = false) := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [Abgabe.tatbestaende, Energieabgaben.Gemeinsam.tatbestaende]

/-- Ausgewiesen (entfaltet `tatbestaende`): Der Verbrauch ist Tatbestand genau bei Verbrauch im Steuergebiet durch ein Erdgasunternehmen oder von selbst hergestelltem oder
    verbrachtem Erdgas (§ 1 Abs 1 Z 2). -/
theorem verbrauch_gdw (v : Vorgang) :
    Tatbestand.verbrauch ∈ Abgabe.tatbestaende v ↔
      (v.imSteuergebiet = true ∧
        (v.verbrauchDurchEnergieunternehmen = true ∨ v.verbrauchSelbstHergestellt = true ∨ v.verbrauchVerbracht = true)) := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [Abgabe.tatbestaende, Energieabgaben.Gemeinsam.tatbestaende]

/-- Beispiel zu `lieferung_gdw` und `verbrauch_gdw`: Lieferung im Steuergebiet (ja), zur Weiterlieferung (nein); Verbrauch von selbst
    Hergestelltem im Steuergebiet (ja), in Jungholz (nein). -/
example :
    Tatbestand.lieferung ∈ Abgabe.tatbestaende ⟨true, true, false, false, false, false⟩ ∧
    Tatbestand.lieferung ∉ Abgabe.tatbestaende ⟨true, true, true, false, false, false⟩ ∧
    Tatbestand.verbrauch ∈ Abgabe.tatbestaende ⟨true, false, false, false, true, false⟩ ∧
    Tatbestand.verbrauch ∉ Abgabe.tatbestaende ⟨false, false, false, false, true, false⟩ := by
  decide

/-- Das ErdgasAbgG zählt den Verbrauch von selbst hergestelltem Erdgas, die Kohleabgabe nicht (`selbstHergestelltZaehlt`): Jeder
    Tatbestand ohne diese Alternative besteht auch mit ihr, und was dazukommt, ist nur der Verbrauch. -/
theorem selbsthergestellt_nur_mehr (v : Vorgang) (t : Tatbestand) :
    (t ∈ Energieabgaben.Gemeinsam.tatbestaende false v → t ∈ Abgabe.tatbestaende v) ∧
    (t ∈ Abgabe.tatbestaende v → t ∈ Energieabgaben.Gemeinsam.tatbestaende false v ∨ t = .verbrauch) := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  cases t <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [Abgabe.tatbestaende, Energieabgaben.Gemeinsam.tatbestaende]

/-- Beispiel zu `selbsthergestellt_nur_mehr`: Verbrauch von selbst Hergestelltem zählt nur beim ErdgasAbgG. -/
example : Tatbestand.verbrauch ∈ Abgabe.tatbestaende ⟨true, false, false, false, true, false⟩ ∧
    Tatbestand.verbrauch ∉ Energieabgaben.Gemeinsam.tatbestaende false ⟨true, false, false, false, true, false⟩ := by decide

/-- Der Haftende nach § 4 Abs 2 ist im Modell der Netzbetreiber, und zwar genau bei Verwendung des Netzes gegen Entgelt (ausgewiesen:
    entfaltet `haftender`). Die übrigen Voraussetzungen des § 4 Abs 2 (Lieferung im oder Verbringung in das Steuergebiet, Entnahme aus dem
    Netz dieses Betreibers) sind nicht Eingabe, sondern Annahme. -/
theorem haftender_gdw (b : Bool) (p : Person) :
    haftender b = some p ↔ (b = true ∧ p = .netzbetreiber) := by
  cases b <;> simp [haftender, eq_comm]

/-- Die Rolle des Haftenden ist nie die des Schuldners eines Tatbestands (Rollen, nicht Personen: derselbe Rechtsträger kann beide Rollen
    haben, das Modell sagt dazu nichts). -/
theorem haftender_nie_schuldner (b : Bool) (t : Tatbestand) : haftender b ≠ some (schuldner t) := by
  rw [Ne, haftender_gdw]
  cases t <;> simp [schuldner]

/-- Beispiel zu `haftender_gdw`: mit und ohne Netz gegen Entgelt. -/
example : haftender true = some .netzbetreiber ∧ haftender false = none ∧ haftender true ≠ some (schuldner .lieferung) := by decide

end AustrianLawLean.ErdgasAbgG.AbgabeAllaussagen
