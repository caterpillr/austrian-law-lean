import AustrianLawLean.WKG.Kammerumlage

/-!
# Grundumlage der Fachgruppen und Fachverbände der Wirtschaftskammern, § 123 WKG 1998

Fassung: RIS, geltende Fassung am 7. Dezember 2026 (gleichlautend mit dem Abruf vom 8. Dezember), CC BY 4.0. Wirtschaftskammergesetz 1998 (WKG 1998), § 123 (`NOR40193340`; im RIS zum 1. Jänner 2027 und zum 1. Jänner 2028 gleichlautend); die zugehörige Umlage nach § 122 steht in
`WKG.Kammerumlage`. Die **Höhe der Grundumlage steht nicht im Gesetz**, sondern in den Beschlüssen der Fachgruppentagungen und Fachverbandsausschüsse (Verordnungen; VwGH
Ra 2020/04/0107: der Beschluss ist als Verordnung zu qualifizieren) und ist nicht im RIS gelesen; das Modell prüft sie nur gegen die gesetzlichen Höchstgrenzen. **Keine
Vollständigkeitsbehauptung.** Ältere Entscheidungen zitieren die Absätze noch in früherer Zählung (VwGH 2009/04/0170: „§ 123 Abs. 8 Z 3 bzw. nunmehr § 123 Abs. 10 Z 3“).

Zitate:
* **§ 123 Abs 1 WKG:** „Die Mitglieder der Fachgruppen (Fachverbände) haben eine Grundumlage zu entrichten, die 1. zur Bedeckung der in den Voranschlägen vorgesehenen und durch
  sonstige Erträge nicht gedeckten Aufwendungen der Fachgruppen, […] ferner 3. zur Bedeckung der in den Voranschlägen vorgesehenen und durch sonstige Erträge nicht gedeckten
  Aufwendungen der Fachverbände dient.“
* **§ 123 Abs 7 WKG:** „Die Grundumlage ist für die Mitgliedschaft je Fachgruppe (Fachverband) zu entrichten. Dies gilt auch, wenn die Mitgliedschaft zu mehreren Fachgruppen
  (Fachverbänden) durch nur eine Berechtigung begründet ist. Die Grundumlage ist bei verpachteten Berechtigungen nur vom Pächter zu entrichten.“
* **§ 123 Abs 9 WKG:** „Die Grundumlage ist eine unteilbare Jahresumlage; sie ist auch für das Kalenderjahr zu entrichten, in dem die Berechtigung erworben wird oder erlischt. Ruht
  (Ruhen) die gemäß § 2 Abs. 1 mitgliedschaftsbegründende(n) Berechtigung(en) für die gesamte Periode der Mitgliedschaft im Kalenderjahr, ist die Grundumlage höchstens in halber Höhe
  zu entrichten. Besteht die Mitgliedschaft zu einer Fachgruppe (Fachverband) nicht länger als die Hälfte eines Kalenderjahres, ist die Grundumlage für dieses Kalenderjahr nur in
  halber Höhe zu entrichten, besteht die Mitgliedschaft aber nicht länger als 31 Tage im ganzen Kalenderjahr, entfällt die Pflicht zur Entrichtung der Grundumlage zur Gänze.“
* **§ 123 Abs 10 WKG:** „Die Grundumlage kann festgesetzt werden: 1. ausgehend von einer allgemein leicht feststellbaren (zum Beispiel Brutto-Lohn- und Gehaltssumme, durchschnittliche
  Zahl der Beschäftigten oder von Betriebsmitteln, Rohstoffeinsatz, Sozialversicherungsbeiträge, Betriebsvermögen oder Anzahl der Betriebsstätten), nicht jedoch in einer Berechtigung
  gemäß § 2 bestehenden Bemessungsgrundlage, in einem Hundert- oder Tausendsatz der Bemessungsgrundlage oder mit festen Beträgen, 2. in einem festen Betrag, 3. in einer auch mehrfachen
  Kombination der Varianten nach Z 1 und Z 2.“
* **§ 123 Abs 12 WKG:** „Wird die Grundumlage mit einem festen Betrag festgesetzt, so ist dieser von physischen Personen, offenen Handelsgesellschaften, Kommanditgesellschaften sowie von
  eingetragenen Erwerbsgesellschaften in einfacher Höhe (Normalsatz), von juristischen Personen in doppelter Höhe zu entrichten, sofern diese Rechtsfolge im Beschluss der zuständigen
  Fachorganisation über die Grundumlage nicht ausgeschlossen wird.“
* **§ 123 Abs 13 WKG:** „Wird die Grundumlage in einem Hundertsatz von der Brutto-Lohn- und Gehaltssumme festgesetzt, so darf sie nicht mehr als 1 vH der Brutto-Lohn- und Gehaltssumme
  betragen; bei allen anderen variablen Bemessungsgrundlagen und bei Kombination der Varianten nach Abs. 10 Z 1 und Z 2 darf die Grundumlage nicht mehr als 0,4 vH der Summe der
  Gesamtumsätze betragen; eine Überschreitung dieser Höchstgrenzen ist nur in jenen Fällen zulässig, in denen die Grundumlage nicht mehr als 6 500 Euro beträgt. Wird die Grundumlage
  ausschließlich in einem festen Betrag festgesetzt (Abs. 10 Z 2), darf sie 6 500 Euro, nicht übersteigen. Die in diesem Absatz vorgesehenen Höchstsätze gelten für jede Berechtigung nach § 2.“
* **§ 123 Abs 14 WKG:** „Wer erstmalig, dies aber nicht im Wege einer Rechtsformänderung oder Umgründung, eine Berechtigung im Sinne des § 2 Abs. 1 erwirbt oder eine Unternehmung rechtmäßig
  selbständig betreibt, ist in dem auf das Jahr des Erwerbs der Berechtigung (des Beginns des rechtmäßigen selbständigen Betriebs der Unternehmung) folgenden Kalenderjahr von der Pflicht
  zur Entrichtung der Grundumlage gemäß Abs. 7 befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2020/04/0107 (6. September 2021), Rechtssatz L01:** Der Beschluss über die Grundumlage (§ 123 Abs 3) ist als Verordnung zu qualifizieren; § 131 WKG verlangt, dass die Grundumlagen nur in solcher
  Höhe festzusetzen sind, dass ihr Aufkommen den genehmigten Voranschlag deckt und „unter Bedachtnahme auf die unterschiedliche wirtschaftliche Leistungsfähigkeit der Unternehmungen der Grundsatz der
  Verhältnismäßigkeit gewahrt wird“; „die Abs. 10 bis 13 des § 123 WKG enthalten nähere Regelungen über die Festsetzung der Grundumlage“.
* **VwGH 2009/04/0170 (22. November 2011), Rechtssätze X02 und X03:** Eine „mehrfache Kombination“ der Varianten ist zulässig (auch mehrere Bemessungsgrundlagen nach Z 1); § 131 WKG ist eine
  Gebarungsrichtlinie neben den gesetzlichen Bemessungsgrundlagen und Höchstgrenzen (damals Abs 8 und 10).
* **VwGH Ra 2020/04/0089 (20. Juni 2022), Rechtssatz L01, und Ra 2019/04/0072 (14. Juni 2022), L06:** § 123 Abs 10 WKG „ist an den Verordnungsgeber gerichtet und räumt dem einzelnen Fachgruppenmitglied
  kein subjektiv-öffentliches Recht ein“.
* **VwGH 2013/04/0100 (23. Mai 2014), Rechtssatz X01:** Eine Rücksicht auf die Leistungsfähigkeit des einzelnen Unternehmens ist im Verfahren nach § 128 Abs 1 WKG nicht vorgesehen; nachzusehen ist nach der
  Umlagenordnung (§ 127 Abs 6) bei Unbilligkeit.
* Abfrage `ris.py judikatur "WKG 1998 §123" --gericht Vwgh`: 15 Treffer, zehn gelesen; `--gericht Vfgh`: 0 Treffer. Keine Entscheidung gefunden zur Frage, ob die Höchstgrenze von 6 500 Euro für den
  verdoppelten Betrag der juristischen Personen oder den Normalsatz gilt (siehe Annahmen).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Eine Unstimmigkeit im Wortlaut ändert das Modell nicht: Abs 13 zweiter Satz („darf sie 6 500 Euro, nicht übersteigen“) hat ein überzähliges Komma.
Die Neugründungsförderung (§ 1 Z 7 NeuFöG, siehe `WKG.Neugruendung`) nennt die Grundumlage nicht; Abs 14 ist die eigene Befreiung im Folgejahr.

## Befunde

* **Wer mitten im Jahr beginnt, zahlt trotz „Jahresumlage“ weniger (`entfaellt_31_tage`, `halb_bei_halbjahr`):** Bis 31 Tage Mitgliedschaft im Jahr entfällt die Grundumlage zur Gänze, bis zur Hälfte des Jahres sind es
  die Hälfte (bei 365 Tagen bis 182 Tage, im Schaltjahr bis 183 Tage), darüber voll (`ganz_ueber_halbjahr`).
* **Das Folgejahr ist frei (`erstjahr_befreit`, `befreit_nur_folgejahr`):** Wer erstmalig (nicht durch Umgründung) eine Berechtigung erwirbt, zahlt im Erwerbsjahr anteilig und im folgenden Jahr nichts, im übernächsten wieder voll.
* **Juristische Personen zahlen den festen Betrag doppelt, wenn der Beschluss es nicht ausschließt (`jur_doppelt`, `jur_einfach_wenn_ausgeschlossen`).**
* **Höchstgrenzen (`ueber_6500_nur_mit_deckel`, `variabel_lohn_deckel`):** Bis 6 500 Euro ist jede Grundumlage zulässig; darüber nur, wenn sie bei Lohnsummenbezug 1 vH der Lohnsumme und sonst 0,4 vH der Gesamtumsätze nicht
  übersteigt; ein fester Betrag allein darf 6 500 Euro nie übersteigen (`fest_deckel`).

**Annahmen:** (1) Beträge in Cent; Hundertsätze der Grundumlage in Hunderttausendsteln (1 vH sind 1 000). (2) Beträge werden auf Cent abgerundet. (3) Lesart: Die Höchstgrenzen des Abs 13 gelten für den
festgesetzten Betrag (bei festen Beträgen den Normalsatz), nicht für den nach Abs 12 verdoppelten Betrag der juristischen Personen; der Wortlaut sagt „die Grundumlage“ ohne Unterscheidung; keine Rechtsprechung gefunden (die Gegenlesart zeigt `deckel_lesarten`: bei 4 000 Euro Normalsatz hielte der Beschluss den Deckel nur in der Lesart des Modells ein).
(4) Lesart: Ruht die Berechtigung die ganze Mitgliedschaftsdauer im Jahr, ist die Grundumlage „höchstens“ halb; das Modell gibt dann nur die Obergrenze an (`Anteil.hoechstensHalb`), auch bei kurzer Mitgliedschaft (die
Beschlüsse der Fachorganisation können weniger vorsehen). (5) Die Tage der Mitgliedschaft im Kalenderjahr und die Jahreslänge (365 oder 366) sind Eingaben; die Hälfte des Jahres ist `2 · Tage ≤ Jahrestage`.
(6) Das Merkmal „erstmalig“ ohne Rechtsformänderung oder Umgründung ist die Eingabe `erstmalig` (ohne Vorgabe).

## Nicht modelliert

* Die Beschlüsse der einzelnen Fachgruppen und Fachverbände (Höhe, Bemessungsgrundlage: nicht im RIS), die Zuständigkeiten für Beschluss und Genehmigung (Abs 2 bis 5, 11), die Sondergrundumlage (Abs 6), die Regelung für
  das Handelsgewerbe (Abs 8), die Mehrfachmitgliedschaft je Berechtigung (Abs 7 ist nur als Rechenregel je Fachgruppe gelesen), die Umlagenordnung, die Nachsicht (§ 127 Abs 6), das Verfahren (§ 128), die Haftung des Pächters im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WKG.Grundumlage

/-- Nenner der Hundertsätze: Hunderttausendstel (wie `WKG.Kammerumlage.NENNER`). -/
def NENNER : Nat := WKG.Kammerumlage.NENNER

/-- Die feste Höchstgrenze des Abs 13: 6 500 Euro in Cent. -/
def hoechstFest : Nat := 650000

/-- Wer zahlt den Normalsatz und wer den doppelten Satz (Abs 12)? -/
inductive Rechtsform where
  /-- Physische Personen, offene Handelsgesellschaften, Kommanditgesellschaften und eingetragene Erwerbsgesellschaften: einfache Höhe. -/
  | physischOderPersonengesellschaft
  /-- Juristische Personen: doppelte Höhe, sofern der Beschluss das nicht ausschließt. -/
  | juristischePerson
  deriving DecidableEq, Repr

/-- Der feste Betrag der Grundumlage in Cent (Abs 12) bei Normalsatz `normalsatz`; `ausgeschlossen`: der Beschluss der Fachorganisation schließt die doppelte Höhe aus. -/
def festbetrag (normalsatz : Nat) (ausgeschlossen : Bool) : Rechtsform → Nat
  | .physischOderPersonengesellschaft => normalsatz
  | .juristischePerson => if ausgeschlossen then normalsatz else 2 * normalsatz

/-- Der Anteil der Jahresumlage, der geschuldet wird (Abs 9). -/
inductive Anteil where
  /-- Nicht länger als 31 Tage Mitgliedschaft im ganzen Kalenderjahr: entfällt zur Gänze. -/
  | entfaellt
  /-- Nicht länger als das halbe Jahr: die Hälfte. -/
  | halb
  /-- Die Berechtigung ruht die ganze Mitgliedschaftsdauer: höchstens die Hälfte (die Fachorganisation kann weniger vorsehen). -/
  | hoechstensHalb
  /-- Sonst: voll (unteilbare Jahresumlage). -/
  | ganz
  deriving DecidableEq, Repr

/-- Abs 9: Anteil bei `tage` Tagen Mitgliedschaft im Kalenderjahr mit `jahrestage` Tagen (365 oder 366); `ruht`: die mitgliedschaftsbegründende Berechtigung ruht die ganze Periode.
    Reihenfolge: bis 31 Tage nichts; wer ruht, höchstens die Hälfte; sonst bis zur halben Jahreslänge die Hälfte; sonst voll. -/
def anteil (tage jahrestage : Nat) (ruht : Bool) : Anteil :=
  if tage ≤ 31 then .entfaellt
  else if ruht then .hoechstensHalb
  else if 2 * tage ≤ jahrestage then .halb
  else .ganz

/-- Der Höchstbetrag in Cent bei gegebenem Jahresbetrag `b` (bei `Anteil.hoechstensHalb` die Obergrenze). -/
def hoechstbetrag (b : Nat) : Anteil → Nat
  | .entfaellt => 0
  | .halb => b / 2
  | .hoechstensHalb => b / 2
  | .ganz => b

/-- Abs 14: Im Kalenderjahr nach dem Erwerbsjahr entfällt die Grundumlage, wenn erstmalig (nicht durch Rechtsformänderung oder Umgründung) erworben wurde (`erstmalig`). -/
def befreitErstjahr (erwerbsjahr jahr : Nat) (erstmalig : Bool) : Bool := erstmalig && decide (jahr = erwerbsjahr + 1)

/-- Der Höchstbetrag der festen Grundumlage in Cent für ein Kalenderjahr: Befreiung nach Abs 14, sonst der Betrag nach Abs 12 mit dem Anteil nach Abs 9. -/
def hoechstbetragFest (normalsatz : Nat) (ausgeschlossen : Bool) (rf : Rechtsform) (erwerbsjahr jahr : Nat) (erstmalig : Bool)
    (tage jahrestage : Nat) (ruht : Bool) : Nat :=
  if befreitErstjahr erwerbsjahr jahr erstmalig then 0
  else hoechstbetrag (festbetrag normalsatz ausgeschlossen rf) (anteil tage jahrestage ruht)

/-- Ein variabler Teil: `basis` (Cent) mal `satz` (Hunderttausendstel), abgerundet. -/
def betragVariabel (basis satz : Nat) : Nat := basis * satz / NENNER

/-- Die Art der Festsetzung für die Höchstgrenzen des Abs 13. -/
inductive Art where
  /-- Hundertsatz der Brutto-Lohn- und Gehaltssumme: höchstens 1 vH der Lohnsumme. -/
  | lohnsumme
  /-- Alle anderen variablen Bemessungsgrundlagen und Kombinationen nach Abs 10 Z 1 und Z 3: höchstens 0,4 vH der Gesamtumsätze. -/
  | sonstigeVariable
  /-- Ausschließlich ein fester Betrag: höchstens 6 500 Euro. -/
  | festerBetrag
  deriving DecidableEq, Repr

/-- Die Höchstgrenze der Grundumlage in Cent (ohne die Ausnahme bis 6 500 Euro) bei Lohnsumme und Gesamtumsatz in Cent. -/
def deckel (art : Art) (lohnsumme gesamtumsatz : Nat) : Nat :=
  match art with
  | .lohnsumme => lohnsumme / 100
  | .sonstigeVariable => gesamtumsatz * 4 / 1000
  | .festerBetrag => hoechstFest

/-- Ist eine Grundumlage in Höhe von `umlage` (Cent; bei festen Beträgen der Normalsatz, siehe Annahme 3) nach Abs 13 zulässig? Bis 6 500 Euro immer; darüber nur
    bei variabler Bemessung innerhalb der Höchstgrenze; ein ausschließlich fester Betrag darf 6 500 Euro nie übersteigen. -/
def zulaessig (art : Art) (lohnsumme gesamtumsatz umlage : Nat) : Bool :=
  match art with
  | .festerBetrag => decide (umlage ≤ hoechstFest)
  | _ => decide (umlage ≤ hoechstFest ∨ umlage ≤ deckel art lohnsumme gesamtumsatz)

/-! ## Sätze -/

/-- Bis 31 Tage Mitgliedschaft im ganzen Kalenderjahr entfällt die Grundumlage zur Gänze, gleich wie hoch sie ist (Definitionssatz, ausgewiesen: entfaltet `anteil`). -/
theorem entfaellt_31_tage (jahrestage tage : Nat) (ruht : Bool) (h : tage ≤ 31) :
    anteil tage jahrestage ruht = .entfaellt := by
  simp [anteil, h]

/-- Bei 365 Tagen: 182 Tage Mitgliedschaft sind die Hälfte, 183 Tage voll; im Schaltjahr (366 Tage) sind 183 Tage noch die Hälfte. Wer nicht ruht, zahlt entsprechend. -/
theorem halb_bei_halbjahr :
    anteil 182 365 false = .halb ∧ anteil 183 365 false = .ganz ∧ anteil 183 366 false = .halb ∧ anteil 31 365 false = .entfaellt ∧
    anteil 32 365 false = .halb := by
  decide

/-- Über dem halben Jahr zahlt, wer nicht ruht, die ganze Jahresumlage (Definitionssatz, ausgewiesen: entfaltet `anteil`). -/
theorem ganz_ueber_halbjahr (tage jahrestage : Nat) (h : jahrestage < 2 * tage) (h2 : 31 < tage) :
    anteil tage jahrestage false = .ganz := by
  have h3 : ¬ tage ≤ 31 := by omega
  have h4 : ¬ 2 * tage ≤ jahrestage := by omega
  simp [anteil, h3, h4]

/-- Der Höchstbetrag ist nie größer als der Jahresbetrag. -/
theorem hoechstbetrag_le (b : Nat) (a : Anteil) : hoechstbetrag b a ≤ b := by
  cases a <;> simp [hoechstbetrag] <;> omega

/-- Juristische Personen zahlen den festen Betrag in doppelter Höhe, außer der Beschluss schließt das aus (Abs 12); alle anderen den Normalsatz (Definitionssatz, ausgewiesen: entfaltet `festbetrag`). -/
theorem jur_doppelt (n : Nat) : festbetrag n false .juristischePerson = 2 * n := by
  simp [festbetrag]

/-- Schließt der Beschluss die Verdopplung aus, zahlen alle den Normalsatz (Definitionssatz, ausgewiesen: entfaltet `festbetrag`). -/
theorem jur_einfach_wenn_ausgeschlossen (n : Nat) (rf : Rechtsform) : festbetrag n true rf = n := by
  cases rf <;> simp [festbetrag]

/-- Das Folgejahr nach erstmaligem Erwerb ist befreit, das Erwerbsjahr selbst und das übernächste nicht; bei Umgründung nie (Definitionssatz, ausgewiesen: wertet `befreitErstjahr` aus). -/
theorem befreit_nur_folgejahr :
    befreitErstjahr 2025 2026 true = true ∧ befreitErstjahr 2025 2025 true = false ∧ befreitErstjahr 2025 2027 true = false ∧
    befreitErstjahr 2025 2026 false = false := by
  decide

/-- Beispiel (erfundener Normalsatz von 120 Euro): Im Folgejahr nach erstmaligem Erwerb zahlt niemand etwas; im Erwerbsjahr mit 100 Tagen Mitgliedschaft (365 Tage) zahlt eine
    natürliche Person 120 Euro, eine juristische Person 240 Euro; im übernächsten Jahr voll. -/
theorem erstjahr_befreit :
    hoechstbetragFest 12000 false .juristischePerson 2025 2026 true 365 365 false = 0 ∧
    hoechstbetragFest 12000 false .physischOderPersonengesellschaft 2025 2025 true 100 365 false = 6000 ∧
    hoechstbetragFest 12000 false .physischOderPersonengesellschaft 2025 2027 true 365 365 false = 12000 ∧
    hoechstbetragFest 12000 false .juristischePerson 2025 2027 true 365 365 false = 24000 ∧
    hoechstbetragFest 12000 false .juristischePerson 2020 2027 false 365 365 false = 24000 := by
  decide

/-- Bis 6 500 Euro ist jede Grundumlage zulässig, gleich wie festgesetzt (Definitionssatz, ausgewiesen: entfaltet `zulaessig`). -/
theorem sechstausendfuenfhundert_immer_zulaessig (art : Art) (l u umlage : Nat) (h : umlage ≤ hoechstFest) :
    zulaessig art l u umlage = true := by
  cases art <;> simp [zulaessig, h]

/-- Ein ausschließlich fester Betrag darf 6 500 Euro nicht übersteigen (Definitionssatz, ausgewiesen: entfaltet `zulaessig`; der Gehalt liegt in § 123 Abs 13). -/
theorem fest_deckel (l u umlage : Nat) : zulaessig .festerBetrag l u umlage = true ↔ umlage ≤ 650000 := by
  simp only [zulaessig]
  exact decide_eq_true_iff

/-- Über 6 500 Euro ist eine variable Grundumlage nur innerhalb der Höchstgrenze zulässig (Definitionssatz, ausgewiesen: entfaltet `zulaessig` und `deckel`). -/
theorem ueber_6500_nur_mit_deckel (art : Art) (hart : art ≠ .festerBetrag) (l u umlage : Nat) (h : hoechstFest < umlage) :
    zulaessig art l u umlage = true ↔ umlage ≤ deckel art l u := by
  cases art with
  | festerBetrag => exact absurd rfl hart
  | lohnsumme =>
    simp only [zulaessig]; rw [decide_eq_true_iff]; unfold hoechstFest at h ⊢; omega
  | sonstigeVariable =>
    simp only [zulaessig]; rw [decide_eq_true_iff]; unfold hoechstFest at h ⊢; omega

/-- Der variable Teil mit einem Satz bis 1 vH (1 000 Hunderttausendstel) überschreitet 1 vH der Lohnsumme nie. -/
theorem variabel_lohn_deckel (lohn satz : Nat) (h : satz ≤ 1000) : betragVariabel lohn satz ≤ lohn / 100 := by
  unfold betragVariabel NENNER WKG.Kammerumlage.NENNER
  calc lohn * satz / 100000 ≤ lohn * 1000 / 100000 := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    _ = lohn / 100 := by omega

/-- Beispiele für die Höchstgrenzen: bei 2 Millionen Euro Lohnsumme sind 1 vH 20 000 Euro; bei 10 Millionen Euro Gesamtumsatz sind 0,4 vH 40 000 Euro; eine Grundumlage von
    7 000 Euro ist bei 100 000 Euro Lohnsumme nicht zulässig, wohl aber bei 1 Million Euro Lohnsumme. -/
theorem deckel_beispiele :
    deckel .lohnsumme 200000000 0 = 2000000 ∧ deckel .sonstigeVariable 0 1000000000 = 4000000 ∧
    zulaessig .lohnsumme 10000000 0 700000 = false ∧ zulaessig .lohnsumme 100000000 0 700000 = true ∧
    zulaessig .festerBetrag 0 0 650001 = false ∧ zulaessig .festerBetrag 0 0 650000 = true := by
  decide

/-- **Lesarten des Deckels bei juristischen Personen (Annahme 3 und ihre Gegenlesart):** Bei einem Normalsatz von 4 000 Euro ist der Deckel von 6 500 Euro eingehalten, wenn er für den Normalsatz
    gilt (Lesart des Modells); gälte er für den nach Abs 12 verdoppelten Betrag einer juristischen Person (8 000 Euro), wäre derselbe Beschluss unzulässig. Der Wortlaut („darf sie 6 500 Euro, nicht übersteigen“, so das RIS)
    entscheidet das nicht, Rechtsprechung gibt es nicht. -/
theorem deckel_lesarten :
    zulaessig .festerBetrag 0 0 400000 = true ∧
    zulaessig .festerBetrag 0 0 (festbetrag 400000 false .juristischePerson) = false := by
  decide

end AustrianLawLean.WKG.Grundumlage
