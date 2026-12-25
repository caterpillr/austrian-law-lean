import AustrianLawLean.SbgWFG.Personen

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Grundpfand, Veräußerungsverbot und Rückzahlung von Zuschüssen (§§ 3 Abs 1 Z 15, 17 bis 19)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 3 (`LSB40028944`), § 17
(`LSB40028958`), § 18 (`LSB40028959`), § 19 (`LSB40028960`), alle in Kraft seit 1. Jänner 2025. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 3 Abs 1 Z 15 (`LSB40028944`, Auszug):** „a) nicht rückzahlbare Zuschüsse geleistet worden sind und deren Auszahlung noch nicht länger zurückliegt als“
  „fünf Jahre bei Sanierungsförderungen,“, „25 Jahre bei allen sonstigen Förderungen;“, „b) rückzahlbare Zuschüsse nicht vollständig (einschließlich der anfallenden Zinsen) zurückgezahlt sind.“
* **§ 17 Abs 1 (`LSB40028958`, Auszug):** „Zuschüsse sind für den Fall ihrer erforderlichen Rückzahlung durch ein Pfandrecht an der Liegenschaft sicherzustellen.“
* **§ 17 Abs 2 (`LSB40028958`, Auszug):** „a) bei Förderungen zur Errichtung von Mietwohnungen bis zur Höhe des Zuschusses und b) bei Förderungen zur Errichtung von Wohnheimen bis zum zweifachen des Zuschusses;“
* **§ 18 Abs 2 (`LSB40028959`, Auszug):** „nur mit schriftlicher Zustimmung der Landesregierung und Rückzahlung des Zuschusses (§ 19) übertragen werden.“
* **§ 19 Abs 1 (`LSB40028960`, Auszug):** „a) bei Eigentumsförderungen in voller Höhe bis zum fünften Jahr, danach anteilig in der Höhe, die dem Verhältnis der Gesamt- zur Restlaufzeit der Förderungsdauer in Monaten entspricht,“
  „b) ansonsten in Höhe des Eineinhalbfachen des Betrages, der sich aus der anteiligen Höhe des Verhältnisses der Gesamt- zur Restlaufzeit der Förderungsdauer in Monaten ergibt;“,
  „bei Ausübung der Mietkaufoption entfällt die Vervielfachung des anteiligen Zuschusses;“, „2. im Fall eines rückzahlbaren Zuschusses: mit dem noch offenen Betrag.“
* **§ 19 Abs 2 (`LSB40028960`, Auszug):** „Von einer Rückzahlung des Zuschusses nach Abs 1 kann im Fall einer Übertragung der Liegenschaft durch Rechtsgeschäft unter Lebenden abgesehen werden, wenn die Rechtsnachfolger die Rechte und Pflichten des Förderungsvertrags übernehmen“.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025; §§ 3, 17 bis 19 sind seither unverändert. Nach § 50 Abs 1 Z 1 sind § 19 Abs 1 Z 1 und Abs 2
Z 2 auch für nach dem S.WFG 2015 geförderte Fälle anzuwenden (`SbgWFG.Vertrag.gilt2025`); die Funktionen mit `stichtag` (Tag der
Auflösung oder Übertragung) geben vor 2025 `none`.

## Rechtsprechung

Abgefragt (25. 12. 2026), siehe `SbgWFG.Personen`: keine Entscheidung zu §§ 17 bis 19.

## Befunde

* **Bei Mietwohnungen kann mehr zurückzuzahlen sein, als gewährt wurde** (`mehr_als_zuschuss`): Außerhalb der Eigentumsförderung
  ist das Eineinhalbfache des anteiligen Betrags zurückzuzahlen; solange weniger als 100 der 300 Monate abgelaufen sind, ist das mehr
  als der Zuschuss (bei Auflösung im ersten Monat 150 %; der Satz ist für Vielfache von 6 € bewiesen, damit die Rundung nicht spielt).
* **Die Eigentumsförderung springt um das fünfte Jahr** (`sprung_nach_fuenf_jahren`): unter 48 vollendeten Monaten voll, von 48 bis 60
  offen, ab 61 der Anteil der Restlaufzeit.
* **Der anteilige Betrag steigt mit der Zeit nie und ist nach 25 Jahren null** (`rueckzahlung_monoton`, `nach_25_jahren_null`).

## Nicht modelliert

* Die Zinsen: § 19 Abs 1 letzter Satz nennt 5 % jährlich bei Zahlungsverzug, ohne Zählweise; § 39 Abs 4 siehe `SbgWFG.Vertrag`.
* Die Einverleibung und Löschung des Pfandrechts und des Veräußerungsverbots (§ 18 Abs 1 und 4) als Vorgang.
* § 19 Abs 1 Z 2 (rückzahlbarer Zuschuss: der offene Betrag): eine Zahl ohne Rechenregel.
* § 17 Abs 1 Z 2 (sonstige zulässige Besicherung) als eigene Prüfung: Tatsache.

## Lesarten

* **Lesart: ‚Verhältnis der Gesamt- zur Restlaufzeit‘ ist der Anteil Restlaufzeit durch Gesamtlaufzeit.** Wörtlich gelesen
  (Gesamt durch Rest) wäre der Betrag höher als der Zuschuss und wüchse ins Unermessliche; anteilig heißt hier der Rest.
* **Lesart: ‚bis zum fünften Jahr‘ lässt das fünfte Jahr offen.** Unter 48 vollendeten Monaten ist voll zurückzuzahlen, ab 61
  anteilig, dazwischen (auch an beiden Jahrestagen) gibt das Modell beide Beträge (Materialien nicht gelesen).
* **Lesart: Rundung ist nicht geregelt**, das Modell rundet Cent ab; die Beispiele gehen auf.
* **Lesart: Monate sind vollendete Monate seit der Auszahlung** (§ 3 Abs 1 Z 15 knüpft an die Auszahlung an).
-/

-- Modultabelle: §§ 17, 18, 19 SWFG 2025 | `mehr_als_zuschuss`, `sprung_nach_fuenf_jahren`, `rueckzahlung_monoton`

namespace AustrianLawLean.SbgWFG.Rueckzahlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-- § 3 Abs 1 Z 15 lit a: Förderungsdauer in Monaten (fünf Jahre bei Sanierungsförderungen, sonst 25 Jahre). -/
def foerderungsdauerMonate (sanierung : Bool) : Nat := if sanierung then 60 else 300

/-- § 3 Abs 1 Z 15: Die Förderung gilt (je Zuschuss) als noch laufend (‚gefördert‘). Nicht rückzahlbare Zuschüsse: solange die Auszahlung nicht länger als die
    Dauer zurückliegt; rückzahlbare: bis zur vollständigen Rückzahlung samt Zinsen (`vollZurueck`). -/
def gefoerdert (rueckzahlbar vollZurueck sanierung : Bool) (auszahlung stichtag : Datum) : Bool :=
  if rueckzahlbar then !vollZurueck
  else Datum.le stichtag (auszahlung.plusMonate (foerderungsdauerMonate sanierung))

/-- Die Restlaufzeit in Monaten nach `monate` abgelaufenen Monaten. -/
def restMonate (dauer monate : Nat) : Nat := dauer - monate

/-- § 19 Abs 1 Z 1 lit a, b: der anteilige Betrag (Restlaufzeit durch Gesamtlaufzeit). -/
def anteilCent (zuschuss dauer monate : Nat) : Nat := zuschuss * restMonate dauer monate / dauer

/-- § 19 Abs 1 Z 1: Betrag bei nicht rückzahlbarem Zuschuss nach Auflösung vor Ablauf der Förderungsdauer. Die Spanne ist
    (kleinster, größter) möglicher Betrag: nur das fünfte Jahr der Eigentumsförderung ist offen. `eigentum` ist die
    Eigentumsförderung, `mietkauf` die Ausübung der Mietkaufoption. -/
def nichtRueckzahlbar (eigentum mietkauf : Bool) (zuschuss dauer monate : Nat) : Nat × Nat :=
  if eigentum then
    if monate < 48 then (zuschuss, zuschuss)
    else if monate ≤ 60 then (anteilCent zuschuss dauer monate, zuschuss)
    else (anteilCent zuschuss dauer monate, anteilCent zuschuss dauer monate)
  else if mietkauf then (anteilCent zuschuss dauer monate, anteilCent zuschuss dauer monate)
  else (anteilCent zuschuss dauer monate * 3 / 2, anteilCent zuschuss dauer monate * 3 / 2)

/-- § 3 Abs 1 Z 15: die vollendeten Monate von der Auszahlung bis zum Tag `stichtag` (`Datum.plusMonate`; davor 0). -/
def abgelaufeneMonate (auszahlung stichtag : Datum) : Nat :=
  let k := stichtag.jahr * 12 + stichtag.monat - (auszahlung.jahr * 12 + auszahlung.monat)
  if Datum.lt stichtag (auszahlung.plusMonate k) then k - 1 else k

/-- § 19 Abs 1: Der Betrag bei Auflösung am Tag `stichtag` eines am Tag `auszahlung` ausgezahlten Zuschusses; vor 2025
    `none`. Vorausgesetzt ist eine Förderung nach dem S.WFG 2025 oder dem S.WFG 2015 (§ 50 Abs 1 Z 1); für noch ältere Förderungen gilt
    der Betrag nicht ohne Weiteres. -/
def betrag (auszahlung stichtag : Datum) (eigentum mietkauf : Bool) (zuschuss dauer : Nat) : Option (Nat × Nat) :=
  if gilt stichtag then
    some (nichtRueckzahlbar eigentum mietkauf zuschuss dauer (abgelaufeneMonate auszahlung stichtag))
  else none

/-! ### Anlass und Schuldner (§ 19 Abs 1, § 39 Abs 1) -/

/-- Wie der Förderungsvertrag steht. -/
inductive Vertragsende where
  /-- der Vertrag läuft weiter. -/
  | laeuft
  /-- § 19 Abs 1: Auflösung durch die Förderungswerberin oder den Förderungswerber. -/
  | aufgeloest
  /-- § 39 Abs 1: Kündigung durch die Landesregierung, mit Rückforderung nach § 19 Abs 1. -/
  | gekuendigt
  deriving DecidableEq, Repr

/-- Wer gefragt ist. -/
inductive Beteiligter where
  /-- wer den Zuschuss bekommen hat (Förderungswerber). -/
  | empfaenger
  /-- die Mieterin oder der Mieter einer mit dem Zuschuss errichteten Wohnung. -/
  | mieter
  deriving DecidableEq, Repr

/-- § 19 Abs 1 mit § 39 Abs 1: Der nicht rückzahlbare Zuschuss, den der Beteiligte zurückzahlen muss. `none`: diese Regel
    verlangt nichts (der Vertrag läuft weiter, oder es geht um die Mieterin oder den Mieter; **Lesart**: Schuldner ist, wer den
    Zuschuss als Förderungswerber bekommen hat). Die Übertragung (§ 18 Abs 2) und die Zwangsversteigerung (§ 39 Abs 5) sind hier
    nicht erfasst. -/
def rueckforderung (ende : Vertragsende) (wer : Beteiligter) (eigentum mietkauf : Bool) (zuschuss dauer monate : Nat) :
    Option (Nat × Nat) :=
  match ende, wer with
  | .laeuft, _ => none
  | _, .mieter => none
  | _, .empfaenger => some (nichtRueckzahlbar eigentum mietkauf zuschuss dauer monate)

/-! ### Übertragung (§§ 18, 19 Abs 2) -/

/-- § 18 Abs 3 und § 19 Abs 2 Z 1 bis 4: an wen die Liegenschaft übertragen wird. -/
inductive Erwerber where
  /-- § 18 Abs 3 Z 1: Anteil am Mindestanteil an den hinzutretenden Partner, der Ehegatte oder eingetragener Partner ist. -/
  | partnerHinzutritt
  /-- § 18 Abs 3 Z 2: Aufteilung bei Scheidung, Aufhebung, Nichtigerklärung oder Auflösung an den früheren Partner. -/
  | aufteilung
  /-- § 19 Abs 2 Z 2: nahestehende Person, und der bisherige Eigentümer oder die Rechtsnachfolgerin benützt die Wohnung künftig. -/
  | nahestehendBenuetzt
  /-- § 19 Abs 2 Z 2 ohne künftige Benützung durch eine der beiden. -/
  | nahestehendOhneBenuetzung
  /-- § 19 Abs 2 Z 3: Lebensgefährte nach Auflösung der Lebensgemeinschaft. -/
  | lebensgefaehrteNachTrennung
  /-- § 19 Abs 2 Z 4: begünstigte Person. -/
  | beguenstigt
  /-- alle anderen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 18 Abs 2 und 3: Braucht die Übertragung unter Lebenden die schriftliche Zustimmung der Landesregierung? Der Satz gilt
    „Auf Grund des einverleibten Veräußerungsverbots“: Ist keines einverleibt (`verbotEinverleibt`), sagt § 18 Abs 2 nichts (`none`). -/
def zustimmungNoetig (verbotEinverleibt : Bool) (e : Erwerber) : Option Bool :=
  if !verbotEinverleibt then none
  else some (match e with
    | .partnerHinzutritt => false
    | .aufteilung => false
    | _ => true)

/-- § 19 Abs 2: Kann von der Rückzahlung abgesehen werden? Voraussetzung ist die Übernahme der Rechte und Pflichten des
    Förderungsvertrags; dann ist es eine Befugnis (`offen`), sonst nicht möglich. Trifft auf den Erwerber mehr als ein Fall zu
    (etwa nahestehend und begünstigt, ohne künftige Benützung), ist der erfüllte Fall (`beguenstigt`) einzugeben. -/
def abgesehenWerdenKann (e : Erwerber) (uebernimmtVertrag : Bool) : Wertung :=
  if !uebernimmtVertrag then .nein
  else match e with
    | .nahestehendOhneBenuetzung => .nein
    | .sonstige => .nein
    | _ => .offen

/-- § 19 Abs 2 Z 4 lit a und b: Bei einer begünstigten Person kann der einmalige nicht rückzahlbare Zuschuss nur bis zur Höhe
    nach der Personenzahl der Erwerber (lit a) und bis zum fiktiven Rückzahlungsbetrag (lit b) übernommen werden. -/
def uebernahmeHoechstens (nachPersonen fiktiveRueckzahlung : Nat) : Nat := min nachPersonen fiktiveRueckzahlung

/-! ### Grundpfand (§ 17) -/

/-- § 17 Abs 2: Rechte, die dem Grundpfand vorangehen. -/
inductive Vorrecht where
  | festbetragMiete (betrag : Nat)
  | festbetragWohnheim (betrag : Nat)
  | festbetragEigentum (betrag : Nat)
  | fruehereFoerderung
  | dienstbarkeit
  | vorkaufsOderWiederkauf
  | reallastOhneGeld
  /-- § 17 Abs 2 Z 6 zweiter Fall: Reallast zur Sicherstellung des Bauzinses (eine Geldleistung). -/
  | reallastBauzins
  | sonstiges
  deriving Repr

/-- § 17 Abs 2: Darf das Recht dem Grundpfand über den Zuschuss `zuschuss` vorangehen? Bei den Festbeträgen ist
    vorausgesetzt, dass es sich um Einmalkredite zur Finanzierung förderbarer Maßnahmen handelt. Bei Festbetragspfandrechten ist der Betrag
    die Summe aller vorrangigen Festbeträge dieser Art (Lesart: die Grenze gilt für sie zusammen). Zweck der Finanzierung ist
    Tatsache. Die Dienstbarkeiten schließen Wohnungsgebrauchsrechte ein (Z 4); Reallasten gehen vor, wenn sie keine geldwerten
    Leistungen betreffen oder den Bauzins sicherstellen (Z 6). -/
def darfVorangehen (zuschuss : Nat) : Vorrecht → Bool
  | .festbetragMiete b => decide (b ≤ zuschuss)
  | .festbetragWohnheim b => decide (b ≤ 2 * zuschuss)
  | .festbetragEigentum _ => true
  | .fruehereFoerderung => true
  | .dienstbarkeit => true
  | .vorkaufsOderWiederkauf => true
  | .reallastOhneGeld => true
  | .reallastBauzins => true
  | .sonstiges => false

/-- § 17 Abs 1: Sicherstellung durch Pfandrecht ist nötig, außer die Gemeinde ist Förderungswerber oder Bürge, eine andere
    Besicherung erfolgt oder es ist eine Sanierungsförderung (dann „kann“ abgesehen werden: `offen`). -/
def grundpfandNoetig (gemeinde andereBesicherung sanierung : Bool) : Wertung :=
  if gemeinde || andereBesicherung || sanierung then .offen else .ja

/-! ## Sätze -/

private theorem rest_antitone (d n m : Nat) (h : n ≤ m) : restMonate d m ≤ restMonate d n := by
  unfold restMonate; omega

/-- § 19 Abs 1: Der anteilige Betrag wird mit mehr abgelaufenen Monaten nie höher. -/
theorem rueckzahlung_monoton (z d n m : Nat) (h : n ≤ m) : anteilCent z d m ≤ anteilCent z d n :=
  Nat.div_le_div_right (Nat.mul_le_mul_left z (rest_antitone d n m h))

example : anteilCent 3000000 300 120 = 1800000 ∧ anteilCent 3000000 300 180 = 1200000 := by decide

/-- § 3 Abs 1 Z 15 mit § 19: Nach 300 Monaten ist der anteilige Betrag null. -/
theorem nach_25_jahren_null (z n : Nat) (h : 300 ≤ n) : anteilCent z 300 n = 0 := by
  unfold anteilCent restMonate
  have : 300 - n = 0 := by omega
  simp [this]

example : anteilCent 3000000 300 300 = 0 ∧ anteilCent 3000000 300 299 = 10000 := by decide

/-- § 19 Abs 1 Z 1 lit b: Vor Ablauf von 100 der 300 Monate ist außerhalb der Eigentumsförderung mehr als der Zuschuss
    zurückzuzahlen (für jeden Zuschuss, der ein Vielfaches von 600 Cent ist; die Rundung spielt dann keine Rolle). -/
theorem mehr_als_zuschuss (k n : Nat) (hk : 0 < k) (hn : n < 100) :
    k * 600 < (nichtRueckzahlbar false false (k * 600) 300 n).1 := by
  have h1 : anteilCent (k * 600) 300 n = k * 2 * (300 - n) := by
    unfold anteilCent restMonate
    have : k * 600 * (300 - n) = (k * 2 * (300 - n)) * 300 := by
      rw [show k * 600 = k * 2 * 300 by omega, Nat.mul_right_comm]
    rw [this, Nat.mul_div_cancel _ (by omega)]
  have h2 : k * 2 * (300 - n) * 3 / 2 = k * (900 - 3 * n) := by
    have : k * 2 * (300 - n) * 3 = (k * (900 - 3 * n)) * 2 := by
      rw [show 900 - 3 * n = (300 - n) * 3 by omega]
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    rw [this, Nat.mul_div_cancel _ (by omega)]
  simp only [nichtRueckzahlbar, Bool.false_eq_true, ↓reduceIte, h1, h2]
  exact Nat.mul_lt_mul_of_pos_left (by omega) hk

/-- Zuschuss 30.000 €: im ersten Monat 45.000 €, nach genau 100 Monaten der Zuschuss, mit Mietkaufoption nie mehr als er. -/
theorem mietrueckzahlung_beispiel :
    nichtRueckzahlbar false false 3000000 300 0 = (4500000, 4500000) ∧
    nichtRueckzahlbar false false 3000000 300 100 = (3000000, 3000000) ∧
    nichtRueckzahlbar false true 3000000 300 0 = (3000000, 3000000) := by decide

/-- § 19 Abs 1 Z 1 lit a: Zuschuss 30.000 €: unter 48 Monaten voll, von 48 bis 60 offen zwischen Anteil und voll, danach anteilig. -/
theorem sprung_nach_fuenf_jahren :
    nichtRueckzahlbar true false 3000000 300 47 = (3000000, 3000000) ∧
    nichtRueckzahlbar true false 3000000 300 48 = (2520000, 3000000) ∧
    nichtRueckzahlbar true false 3000000 300 49 = (2510000, 3000000) ∧
    nichtRueckzahlbar true false 3000000 300 59 = (2410000, 3000000) ∧
    nichtRueckzahlbar true false 3000000 300 60 = (2400000, 3000000) ∧
    nichtRueckzahlbar true false 3000000 300 61 = (2390000, 2390000) := by decide

/-- § 3 Abs 1 Z 15: Am 25. Jahrestag der Auszahlung noch gefördert, am Tag danach nicht; bei Sanierung fünf Jahre; ein
    rückzahlbarer Zuschuss bis zur vollen Rückzahlung. -/
theorem gefoerdert_grenzen :
    gefoerdert false false false ⟨2025, 4, 1⟩ ⟨2050, 4, 1⟩ = true ∧
    gefoerdert false false false ⟨2025, 4, 1⟩ ⟨2050, 4, 2⟩ = false ∧
    gefoerdert false false true ⟨2025, 4, 1⟩ ⟨2030, 4, 1⟩ = true ∧
    gefoerdert false false true ⟨2025, 4, 1⟩ ⟨2030, 4, 2⟩ = false ∧
    gefoerdert true false false ⟨2025, 4, 1⟩ ⟨2090, 1, 1⟩ = true ∧
    gefoerdert true true false ⟨2025, 4, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-- § 18 Abs 2 und 3: Mit einverleibtem Verbot brauchen nur der Anteil an den Ehegatten und die Aufteilung nach der Ehe keine
    Zustimmung; an nahestehende Personen braucht es sie auch dann, wenn die Rückzahlung erlassen werden kann. -/
theorem zustimmung_und_erlass :
    zustimmungNoetig true .aufteilung = some false ∧ zustimmungNoetig true .partnerHinzutritt = some false ∧
    zustimmungNoetig true .nahestehendBenuetzt = some true ∧ zustimmungNoetig true .sonstige = some true ∧ abgesehenWerdenKann .nahestehendBenuetzt true = .offen ∧
    abgesehenWerdenKann .nahestehendOhneBenuetzung true = .nein ∧ abgesehenWerdenKann .sonstige true = .nein ∧
    abgesehenWerdenKann .aufteilung false = .nein := by decide

/-- § 18 Abs 2: Ohne einverleibtes Veräußerungsverbot sagt das Modell zur Zustimmung nichts, für jeden Erwerber. -/
theorem ohne_verbot_keine_aussage (e : Erwerber) : zustimmungNoetig false e = none := rfl

/-- § 19 Abs 1: Gefordert wird nur nach Auflösung oder Kündigung und nur vom Empfänger. -/
theorem rueckforderung_wer_und_wann :
    rueckforderung .laeuft .empfaenger false false 3000000 300 0 = none ∧
    rueckforderung .aufgeloest .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    rueckforderung .gekuendigt .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    rueckforderung .aufgeloest .mieter false false 3000000 300 0 = none ∧
    rueckforderung .gekuendigt .mieter false false 3000000 300 0 = none := by decide

/-- § 17 Abs 2: Bei Mietwohnungen bis zur Höhe des Zuschusses, bei Wohnheimen bis zum Doppelten, bei Eigentum ohne Deckel. -/
theorem vorrang_grenzen :
    darfVorangehen 1000 (.festbetragMiete 1000) = true ∧ darfVorangehen 1000 (.festbetragMiete 1001) = false ∧
    darfVorangehen 1000 (.festbetragWohnheim 2000) = true ∧ darfVorangehen 1000 (.festbetragWohnheim 2001) = false ∧
    darfVorangehen 1000 (.festbetragEigentum 999999) = true ∧ darfVorangehen 1000 .sonstiges = false ∧
    darfVorangehen 1000 .dienstbarkeit = true ∧ darfVorangehen 1000 .fruehereFoerderung = true ∧
    darfVorangehen 1000 .vorkaufsOderWiederkauf = true ∧ darfVorangehen 1000 .reallastOhneGeld = true ∧
    darfVorangehen 1000 .reallastBauzins = true := by decide

/-- § 17 Abs 1 und § 19 Abs 2 Z 4: Sanierung ohne Pfand möglich; Übernahme höchstens der kleinere Betrag. -/
theorem pfand_und_uebernahme :
    grundpfandNoetig false false false = .ja ∧ grundpfandNoetig false false true = .offen ∧
    grundpfandNoetig true false false = .offen ∧ grundpfandNoetig false true false = .offen ∧
    uebernahmeHoechstens 100 70 = 70 ∧ uebernahmeHoechstens 50 70 = 50 := by decide

/-- Vor 2025 keine Aussage, danach der Betrag. -/
theorem betrag_ab_2025 :
    betrag ⟨2019, 12, 31⟩ ⟨2024, 12, 31⟩ true false 3000000 300 = none ∧
    betrag ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ true false 3000000 300 = some (2400000, 3000000) ∧
    betrag ⟨2020, 1, 2⟩ ⟨2025, 1, 1⟩ true false 3000000 300 = some (2410000, 3000000) := by decide

end AustrianLawLean.SbgWFG.Rueckzahlung
