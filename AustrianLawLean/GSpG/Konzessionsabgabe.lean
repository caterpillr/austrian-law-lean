import AustrianLawLean.GSpG.Abgabenschuld

/-!
# Konzessionsabgabe des Konzessionärs (§ 17 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. GSpG § 17 (`NOR40282730`, idF BGBl. I Nr. 128/2026, seit 29. Dezember 2026; `NOR40269941` vom 1. Juli 2025 bis 28. Dezember 2026;
`NOR40248331` bis 30. Juni 2025), § 57 Abs 2 (`NOR40282765`, siehe `GSpG.Gluecksspielabgabe`).

Zitate:
* **§ 17 Abs 1 GSpG:** „Der Konzessionär hat für die Überlassung des Rechts zur Durchführung der Glücksspiele eine Konzessionsabgabe zu entrichten.“
* **§ 17 Abs 2 GSpG:** „Die Bemessungsgrundlage der Konzessionsabgabe bilden für 1. die in Abs. 3 Z 1 bis 6 genannten Ausspielungen die Summe der Einsätze der Glücksspiele während eines
  Kalenderjahres, 2. die in Abs. 3 Z 7 genannten Ausspielungen die Jahresbruttospieleinnahmen, wobei Jahresbruttospieleinnahmen die im Kalenderjahr dem Konzessionär zugekommenen
  Einsätze abzüglich der ausgezahlten Gewinne sind.“
* **§ 17 Abs 3 GSpG:** „Die Konzessionsabgabe beträgt: 1. für Lotto, Toto und Zusatzspiel nach § 8 für die ersten 400 Millionen Euro 18,5 vH; für alle weiteren Beträge 27,5 vH; 2. für
  Sofortlotterien ................... 17,5 vH; 3. für die Klassenlotterie .................. 2 vH; 4. für das Zahlenlotto .................. 27,5 vH; 5. für Nummernlotterien .............. 17,5 vH;
  6. für Bingo und Keno ................. 27,5 vH; 7. für Online-Glücksspiel (§ 14 Abs. 1 zweiter Satz in Verbindung mit § 13) ............ 45 vH.“ (bis 28. Dezember 2026: „Elektronische Lotterien, ausgenommen Elektronische
  Lotterien über Video Lotterie Terminals nach § 12a Abs. 2“; diese Regeln bleiben nach § 60 Abs 57 bis 30. September 2027 anzuwenden. Bis 30. Juni 2025: Z 7 „40 vH“, `NOR40248331`)
* **§ 17 Abs 5 GSpG (Satz 1):** „Die Konzessionsabgabe ist jeweils am 20. des der Leistung der Einsätze folgenden Kalendermonats fällig; bei Sofortlotterien berechnet sich die Frist ab dem Zeitpunkt, in dem
  im Verhältnis zwischen Konzessionär und Vertriebsstelle die Abrechenbarkeit der geleisteten Einsätze eingetreten ist.“
* **§ 17 Abs 6 GSpG:** „Der Konzessionär trägt die Glücksspielabgabe nach § 57 für die durchgeführten Glücksspiele.“
* **§ 57 Abs 2 Satz 2 GSpG:** „Besteht für diese Ausspielungen eine Abgabenpflicht nach § 17 Abs. 3, sind sie von der Glücksspielabgabe nach diesem Absatz befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §17" --gericht Vwgh --text` (7. Dezember 2026): Die Treffer betreffen Abs 7 (mediale Unterstützung, ORF), nicht die Höhe oder Bemessung der Konzessionsabgabe. Zur Jahresbruttospieleinnahme
(Saldierung über den Zeitraum, nicht je Ausspielung) siehe VwGH Ro 2018/17/0003 (24. 6. 2020, `ECLI:AT:VWGH:2020:RO2018170003.J04`) im Kopf von `GSpG.Gluecksspielabgabe`; sie betrifft die Jahresbruttospieleinnahmen im Sinn der Abgaben auf
elektronische Lotterien und gilt wortgleich in § 17 Abs 2 Z 2.

## Befunde

* **Die Konzessionsabgabe für Lotto und Toto hat zwei Stufen (`lotto_stufen_beispiel`):** Für die ersten 400 Millionen Euro der Einsätze eines Kalenderjahres 18,5 vH, für den Rest 27,5 vH. Bei Einsätzen von 500 Millionen Euro sind es
  74 Millionen Euro für die ersten 400 Millionen und 27,5 Millionen Euro für die weiteren 100 Millionen, zusammen 101,5 Millionen Euro (`lotto_500_millionen`). Die Stufen gelten für die Summe des Kalenderjahres, nicht je Monat
  (`lotto_summe_nicht_je_monat`: wer je Monat gesondert stufte, käme auf weniger).
* **Die Abgabe hat keinen Sprung an der Stufengrenze (`lotto_monoton`, `lotto_stufe_grenze`):** Sie wächst mit der Bemessungsgrundlage; die Abgabe liegt zwischen 18,5 und 27,5 vH der Einsätze (`lotto_zwischen`).
* **Eine elektronische Lotterie zahlt nie doppelt (`elektronische_lotterie_gleiche_last`):** Mit Konzession gilt die Konzessionsabgabe von 45 vH der Jahresbruttospieleinnahmen (bis 30. Juni 2025 40 vH); die Glücksspielabgabe nach § 57 Abs 2
  entfällt (Abs 2 Satz 2). Ohne Konzession gilt die Glücksspielabgabe von ebenfalls 45 vH. Die Gesamtlast ist in beiden Fällen gleich; die Konzession ändert nur, welche Abgabe gezahlt wird.
* **Bei den Lotterien der Z 1 bis 6 tritt zur Konzessionsabgabe die Glücksspielabgabe hinzu (`lotterie_gesamtlast_wortlaut`):** § 17 Abs 6 lässt den Konzessionär die Glücksspielabgabe nach § 57 „für die durchgeführten Glücksspiele“ tragen; § 57 Abs 6
  befreit die Ausspielungen der Z 1 bis 6 nicht, und § 57 Abs 2 Satz 2 befreit nur die elektronischen Lotterien. Nach dem Wortlaut sind es für Lotto bis 400 Millionen Euro 18,5 plus 17,5 vH (ab 1. Juli 2025). Ob die Praxis die Glücksspielabgabe auf die
  Konzessionsabgabe anrechnet, ist nicht geprüft (Lesart, Issue-Kandidat).
* **Die Fälligkeit folgt der Leistung der Einsätze (`faelligkeit_konzessionsabgabe`):** der 20. des folgenden Monats (wie § 59 Abs 3, `GSpG.Abgabenschuld.faelligMonat`).

**Annahmen:** (1) Jahresbruttospieleinnahmen: wie in `GSpG.Gluecksspielabgabe.jbse` (ein negativer Saldo ergibt null, das Gesetz regelt das nicht). (2) Die Rundung folgt § 204 Abs 2 BAO sinngemäß auf die Summe der Abgabe, nie auf die Teilbeträge der
Stufen (der Fehler „je Stufe gerundet“ summiert bis zu einem Cent zu viel). (3) Die Bemessungsgrundlage der Z 1 bis 6 ist die Summe der Einsätze (Eingabe); „Einsatz“ im Sinn der Rechtsprechung zu Boni (`GSpG.Gluecksspielabgabe.einsatzCent`) ist nicht
ausdrücklich auf § 17 übertragen (Anwendung).

## Nicht modelliert

* Die Zuständigkeit des Finanzamts, die Überwachung und die Kosten (Abs 4), die Abrechnung, Abgabenerklärung und Jahreserklärung bis 15. März (Abs 5 ab Satz 2), die mediale Unterstützung (Abs 7).
* Die Zuordnung einer Ausspielung zu Z 1 bis 7 (Eingabe `Konzessionsart`); die Konzession selbst (§§ 14, 15), VLT-Konzessionen (Abs 3 Z 7 nimmt die elektronischen Lotterien über Video-Lotterie-Terminals aus; für sie gilt § 57 Abs 4).
* Die Spielbankabgabe (§ 28, Modul `GSpG.Spielbankabgabe`) und die Zuschläge der Länder (Modul `GSpG.Landesabgaben`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 GSpG (Konzessionsabgabe: Lotto in zwei Stufen, elektronische Lotterien), § 57 Abs 2 GSpG | `elektronische_lotterie_gleiche_last`, `lotto_500_millionen`, `lotto_monoton`, `lotto_zwischen`, `lotto_stufe_grenze`, `lotterie_gesamtlast_wortlaut`, `faelligkeit_konzessionsabgabe`

namespace AustrianLawLean.GSpG.Konzessionsabgabe

open AustrianLawLean.GSpG.Gluecksspielabgabe
open AustrianLawLean.GSpG.Abgabenschuld

/-- Die Ausspielungen, die § 17 Abs 3 nennt. -/
inductive Konzessionsart where
  /-- Z 1: Lotto, Toto und Zusatzspiel nach § 8 (zwei Stufen). -/
  | lottoToto
  /-- Z 2: Sofortlotterien. -/
  | sofortlotterie
  /-- Z 3: Klassenlotterie. -/
  | klassenlotterie
  /-- Z 4: Zahlenlotto. -/
  | zahlenlotto
  /-- Z 5: Nummernlotterien. -/
  | nummernlotterie
  /-- Z 6: Bingo und Keno. -/
  | bingoKeno
  /-- Z 7: elektronische Lotterien, ausgenommen über Video-Lotterie-Terminals nach § 12a Abs 2. -/
  | elektronischeLotterie
  deriving DecidableEq, Repr

/-- Die Grenze der ersten Stufe von Z 1: 400 Millionen Euro in Cent. -/
def stufeCent : Nat := 400 * 1000000 * 100

/-- Der Satz in Promille für die Art, ohne die Stufung von Z 1 (dort der Satz der ersten Stufe, 185); Z 7 nach der Fassung (400 bis 30. Juni 2025, danach 450). -/
def satz (f : Fassung) : Konzessionsart → Nat
  | .lottoToto => 185
  | .sofortlotterie => 175
  | .klassenlotterie => 20
  | .zahlenlotto => 275
  | .nummernlotterie => 175
  | .bingoKeno => 275
  | .elektronischeLotterie => (match f with | .bisJuni2025 => 400 | _ => 450)

/-- Der Satz für die weiteren Beträge von Z 1 in Promille (27,5 vH). -/
def satzWeitere : Nat := 275

/-- § 17 Abs 3 Z 1: Die Konzessionsabgabe für Lotto, Toto und Zusatzspiel aus der Summe der Einsätze eines Kalenderjahres: 18,5 vH für die ersten 400 Millionen Euro, 27,5 vH für alle weiteren Beträge; auf
    die Summe gerundet (§ 204 BAO). -/
def lottoAbgabe (einsaetzeCent : Nat) : Nat :=
  rundeKaufm (min einsaetzeCent stufeCent * 185 + (einsaetzeCent - stufeCent) * satzWeitere) 1000

/-- Die Konzessionsabgabe nach § 17 Abs 3 für die Art `a`: Z 1 gestuft aus der Summe der Einsätze, Z 2 bis 6 ein Satz vom Einsatz, Z 7 vom Saldo (Jahresbruttospieleinnahmen aus Einsätzen und Gewinnen). -/
def konzessionsabgabe (f : Fassung) (a : Konzessionsart) (einsaetzeCent gewinneCent : Nat) : Nat :=
  match a with
  | .lottoToto => lottoAbgabe einsaetzeCent
  | .elektronischeLotterie => rundeKaufm (jbse einsaetzeCent gewinneCent * satz f a) 1000
  | _ => rundeKaufm (einsaetzeCent * satz f a) 1000

/-- Die Gesamtlast einer elektronischen Lotterie (ohne VLT): mit Konzession die Konzessionsabgabe (§ 17 Abs 3 Z 7; die Glücksspielabgabe entfällt nach § 57 Abs 2 Satz 2), ohne Konzession die Glücksspielabgabe nach § 57 Abs 2. -/
def gesamtlastElektronischeLotterie (f : Fassung) (mitKonzession : Bool) (einsaetzeCent gewinneCent : Nat) : Nat :=
  if mitKonzession then konzessionsabgabe f .elektronischeLotterie einsaetzeCent gewinneCent
  else match ergebnis f { art := .elektronischeLotterie, einsaetzeCent := einsaetzeCent, gewinneCent := gewinneCent } 20 with
    | .abgabe c => c
    | _ => 0

/-- Die Gesamtlast einer Lotterie der Z 1 bis 6 nach dem Wortlaut: Konzessionsabgabe plus Glücksspielabgabe nach § 57 Abs 1 (§ 17 Abs 6) auf dieselben Einsätze (Lesart: keine Anrechnung). -/
def gesamtlastLotterie (f : Fassung) (a : Konzessionsart) (einsaetzeCent : Nat) : Nat :=
  konzessionsabgabe f a einsaetzeCent 0 +
    (match ergebnis f { art := .ausspielung, einsaetzeCent := einsaetzeCent } 20 with
     | .abgabe c => c
     | _ => 0)

/-- Befund: Mit und ohne Konzession kostet eine elektronische Lotterie gleich viel (45 vH der Jahresbruttospieleinnahmen, bis 30. Juni 2025 40 vH): Die Konzession ändert nur, welche Abgabe zu zahlen ist, nie die Last. -/
theorem elektronische_lotterie_gleiche_last (f : Fassung) (e g : Nat) :
    gesamtlastElektronischeLotterie f true e g = gesamtlastElektronischeLotterie f false e g := by
  cases f <;> simp [gesamtlastElektronischeLotterie, konzessionsabgabe, ergebnis, satz, satzAbs2, jbse]

/-- Beispiel (Nicht-Leerheit): Einsätze 10 Millionen Euro, Gewinne 8 Millionen Euro: Jahresbruttospieleinnahmen 2 Millionen Euro, Last 900 000 Euro (45 vH) mit und ohne Konzession ab Juli 2025, 800 000 Euro (40 vH) bis Juni 2025. -/
theorem elektronische_lotterie_beispiel :
    gesamtlastElektronischeLotterie .ab2026 true 1000000000 800000000 = 90000000 ∧
    gesamtlastElektronischeLotterie .ab2026 false 1000000000 800000000 = 90000000 ∧
    gesamtlastElektronischeLotterie .bisJuni2025 true 1000000000 800000000 = 80000000 ∧
    gesamtlastElektronischeLotterie .bisJuni2025 false 1000000000 800000000 = 80000000 := by
  decide

/-- Befund: Die Konzessionsabgabe auf die elektronische Lotterie ist ab 1. Juli 2025 höher als davor (45 gegen 40 vH), sie sinkt nie. -/
theorem elektronische_lotterie_satz_nie_gesenkt : satz .bisJuni2025 .elektronischeLotterie ≤ satz .ab2026 .elektronischeLotterie := by
  decide

/-- Beispiel: Bei 500 Millionen Euro Einsätzen: 400 Millionen zu 18,5 vH (74 Millionen Euro) und 100 Millionen zu 27,5 vH (27,5 Millionen Euro), zusammen 101,5 Millionen Euro. -/
theorem lotto_500_millionen : lottoAbgabe (500 * 1000000 * 100) = 101500000 * 100 := by
  decide

/-- Beispiel (Nicht-Leerheit der Stufen): Unter der Grenze nur der niedrige Satz (100 Millionen Euro gibt 18,5 Millionen), genau an der Grenze 74 Millionen Euro, darüber der höhere Satz für den Rest. -/
theorem lotto_stufen_beispiel :
    lottoAbgabe (100 * 1000000 * 100) = 18500000 * 100 ∧ lottoAbgabe stufeCent = 74000000 * 100 ∧
    lottoAbgabe (stufeCent + 100) = 7400000000 + 28 := by
  decide

/-- Befund: Die Stufen gelten für die Summe des Kalenderjahres, nicht je Monat: Wer 500 Millionen Euro auf zwölf Monate verteilte und je Monat nach der Stufe von 400 Millionen rechnete, käme nur auf 18,5 vH und damit auf weniger (`lotto_500_millionen`
    gegen 18,5 vH von 500 Millionen Euro). -/
theorem lotto_summe_nicht_je_monat :
    lottoAbgabe (500 * 1000000 * 100) > rundeKaufm (500 * 1000000 * 100 * 185) 1000 := by
  decide

/-- Befund: Die Abgabe wächst mit der Bemessungsgrundlage (Monotonie) und hat damit keinen Sprung an der Stufengrenze. -/
theorem lotto_monoton (e e' : Nat) (h : e ≤ e') : lottoAbgabe e ≤ lottoAbgabe e' := by
  unfold lottoAbgabe
  apply Nat.div_le_div_right
  have h1 : min e stufeCent ≤ min e' stufeCent := by omega
  have h2 : e - stufeCent ≤ e' - stufeCent := by omega
  have h3 := Nat.mul_le_mul_right 185 h1
  have h4 := Nat.mul_le_mul_right satzWeitere h2
  omega

/-- Befund: Die Abgabe nach Z 1 liegt zwischen 18,5 und 27,5 vH der Einsätze (bei der Rundung auf volle Cent: nie mehr als der höhere Satz, nie weniger als der niedrigere, jeweils bis auf die Rundung). Genauer, mit dem Faktor 2 der
    kaufmännischen Rundung: das Doppelte der Abgabe zu 1000 (`2 * 1000 * Abgabe`) liegt, um 1000 vermehrt, nicht unter `2 * (Einsatz * 185)` und, ohne diese Zugabe, nicht über `2 * (Einsatz * 275) + 1000`. -/
theorem lotto_zwischen (e : Nat) :
    2 * 1000 * lottoAbgabe e + 1000 ≥ 2 * (e * 185) ∧ 2 * 1000 * lottoAbgabe e ≤ 2 * (e * 275) + 1000 := by
  unfold lottoAbgabe rundeKaufm
  have hmin : min e stufeCent ≤ e := Nat.min_le_left _ _
  have hz : e * 185 ≤ min e stufeCent * 185 + (e - stufeCent) * satzWeitere := by
    unfold satzWeitere stufeCent
    omega
  have hz2 : min e stufeCent * 185 + (e - stufeCent) * satzWeitere ≤ e * 275 := by
    unfold satzWeitere stufeCent
    omega
  constructor
  · have := Nat.lt_div_mul_add (a := 2 * (min e stufeCent * 185 + (e - stufeCent) * satzWeitere) + 1000) (b := 2 * 1000) (by omega)
    omega
  · have := Nat.div_mul_le_self (2 * (min e stufeCent * 185 + (e - stufeCent) * satzWeitere) + 1000) (2 * 1000)
    omega

/-- Befund: Es gibt nirgends einen Sprung (insbesondere nicht an der Stufengrenze): Ein Cent Einsatz mehr erhöht die Abgabe um höchstens einen Cent, für jeden Einsatz `e`. -/
theorem lotto_stufe_grenze (e : Nat) : lottoAbgabe (e + 1) ≤ lottoAbgabe e + 1 := by
  unfold lottoAbgabe rundeKaufm satzWeitere stufeCent
  omega

/-- Beispiel (Nicht-Leerheit der Sätze): Die Sätze der Z 2 bis 6 nach Art. -/
theorem saetze_beispiel :
    satz .ab2026 .sofortlotterie = 175 ∧ satz .ab2026 .klassenlotterie = 20 ∧ satz .ab2026 .zahlenlotto = 275 ∧
    satz .ab2026 .nummernlotterie = 175 ∧ satz .ab2026 .bingoKeno = 275 ∧ satz .ab2026 .lottoToto = 185 ∧
    konzessionsabgabe .ab2026 .klassenlotterie 1000000 0 = 20000 ∧
    konzessionsabgabe .ab2026 .bingoKeno 1000000 0 = 275000 := by
  decide

/-- Befund (Wortlaut, Lesart ohne Anrechnung): Bei Lotto bis 400 Millionen Euro kommen zur Konzessionsabgabe von 18,5 vH die Glücksspielabgabe nach § 57 Abs 1 von 17,5 vH (ab Juli 2025) dazu, zusammen 36 vH; bis Juni 2025 18,5 plus 16 vH. -/
theorem lotterie_gesamtlast_wortlaut :
    gesamtlastLotterie .ab2026 .lottoToto 1000000000 = 360000000 ∧
    gesamtlastLotterie .bisJuni2025 .lottoToto 1000000000 = 345000000 ∧
    gesamtlastLotterie .ab2026 .klassenlotterie 1000000 = 20000 + 175000 := by
  decide

/-- § 17 Abs 5 Satz 1: Die Konzessionsabgabe wird am 20. des der Leistung der Einsätze folgenden Kalendermonats fällig (wie die Abgabe nach § 59 Abs 3). -/
theorem faelligkeit_konzessionsabgabe :
    faelligMonat (monat 2026 3) = monat 2026 4 ∧ faelligMonat (monat 2025 12) = monat 2026 1 := by
  decide

end AustrianLawLean.GSpG.Konzessionsabgabe
