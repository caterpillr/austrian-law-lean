/-!
# Verbraucherkredit: Rücktritt und vorzeitige Rückzahlung (§§ 25, 28, 29 VKrG 2026)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Verbraucherkreditgesetz 2026, BGBl. I Nr. 36/2026,
in Kraft seit 20. November 2026). VKrG § 25 (`NOR40278371`), § 28 (`NOR40278374`), § 29
(`NOR40278375`).

Zitate:
* **§ 25 Abs 1 VKrG:** „Der Verbraucher kann von einem Kreditvertrag innerhalb von vierzehn Tagen ohne
  Angabe von Gründen zurücktreten. Die Frist für die Ausübung des Rücktrittsrechts beginnt mit dem Tag,
  an dem der Kreditvertrag abgeschlossen wurde. Erhält der Verbraucher die Vertragsbedingungen und die
  Informationen gemäß § 20 erst später, so beginnt die Frist mit diesem Tag. Die Frist ist jedenfalls
  gewahrt, wenn die in Abs. 4 genannte Mitteilung vom Verbraucher vor Fristablauf an den Kreditgeber
  abgesandt wird.“
* **§ 25 Abs 2 VKrG:** „Hat der Verbraucher die Vertragsbedingungen und Informationen gemäß § 20 nicht
  erhalten, so endet die Rücktrittsfrist in jedem Fall 12 Monate und 14 Tage nach Abschluss des
  Kreditvertrags. Dies gilt nicht, wenn der Verbraucher nicht gemäß § 20 Abs. 2 Z 16 über sein
  Rücktrittsrecht belehrt wurde.“
* **§ 25 Abs 5 VKrG:** „Nach dem Rücktritt hat der Verbraucher dem Kreditgeber unverzüglich, spätestens
  jedoch binnen 30 Kalendertagen nach Absendung der Rücktrittserklärung, den ausbezahlten Betrag
  einschließlich der ab dem Tag der Inanspruchnahme des Kredits bis zum Tag der Rückzahlung des Kapitals
  aufgelaufenen Zinsen zurückzuzahlen. Die Zinsen sind auf der Grundlage des vereinbarten Sollzinssatzes
  zu berechnen.“
* **§ 28 VKrG:** „Der Verbraucher kann einen auf unbestimmte Zeit geschlossenen Kreditvertrag jederzeit
  kündigen. Für die Kündigung dürfen ihm keine Kosten verrechnet werden. Eine Kündigungsfrist ist
  abweichend von § 986 Abs. 2 ABGB nur dann einzuhalten, wenn sie im Vertrag vereinbart wurde und einen
  Monat nicht übersteigt.“
* **§ 29 Abs 1 VKrG:** „Der Verbraucher hat jederzeit das Recht auf vorzeitige Rückzahlung.“
* **§ 29 Abs 3 VKrG:** „Der Kreditgeber kann vom Verbraucher eine angemessene und objektiv gerechtfertigte
  Entschädigung für die möglicherweise entstandenen, unmittelbar mit der vorzeitigen Rückzahlung
  zusammenhängenden Kosten verlangen. Dies gilt nicht, wenn 1. die vorzeitige Rückzahlung mit einer
  Versicherungsleistung aus einem Versicherungsvertrag getätigt wird, der vereinbarungsgemäß die
  Rückzahlung des Kredits gewährleisten soll, 2. die Rückzahlung in einen Zeitraum fällt, für den kein
  fester Sollzinssatz vereinbart wurde, 3. der vorzeitig zurückgezahlte Betrag 10 000 Euro innerhalb eines
  Zeitraums von zwölf Monaten nicht übersteigt oder 4. der Kredit in Gestalt einer
  Überziehungsmöglichkeit gewährt worden ist.“
* **§ 29 Abs 4 VKrG:** „Die Entschädigung darf die Zinsen, die der Verbraucher bis zum Ende der Laufzeit
  des Kreditvertrags für den betreffenden Kreditbetrag hätte zahlen müssen, nicht übersteigen. Sie darf
  überdies höchstens 1. 0,5% des vorzeitig zurückgezahlten Kreditbetrags, wenn der Zeitraum zwischen der
  vorzeitigen Rückzahlung und dem vereinbarten Ablauf des Kreditvertrags ein Jahr nicht überschreitet,
  und 2. 1% in allen anderen Fällen betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VKrG §25"` und `"VKrG §29"`, Gericht `Justiz`. Die Treffer betreffen das
VKrG in der Fassung vor 2026 (andere Paragraphennummern, etwa „§ 12“ für den Rücktritt); sie sind nur
**Analogie** für das neue Gesetz, soweit der Wortlaut gleich geblieben ist (nicht geprüft):
* **OGH RS0130494** (ECLI:AT:OGH0002:2015:RS0130494, VKrG alt § 12 Abs 1, § 25 Abs 1): Rückabwicklung nach
  Rücktritt von einem unter entgeltlichem Zahlungsaufschub geschlossenen Rechtsgeschäft „in Anlehnung an
  die Bestimmungen des § 4 KSchG“, wenn der Verbraucher vor seinem Rücktritt eine Dienstleistung bereits
  in Anspruch genommen hat (nicht modelliert).

## Befunde

* **Vierzehn Tage, ab Information (`ruecktritt_nach_frist`):** Wer die Vertragsbedingungen samt § 20 erst
  nach dem Vertragsabschluss erhält, hat die Frist erst ab diesem Tag; wer sie nie erhält, kann
  höchstens 12 Monate und 14 Tage nach Abschluss zurücktreten, wenn er über das Rücktrittsrecht belehrt
  wurde, sonst unbefristet (`ruecktritt_ohne_belehrung_unbefristet`).
* **Fristwahrung durch Absenden:** Maßgeblich ist der Tag der Absendung der Rücktrittserklärung, nicht
  der Zugang (Modell: `absendetag`).
* **Bis 10 000 Euro nichts für die vorzeitige Rückzahlung (`bis_10000_keine_entschaedigung`):** Beträgt
  der innerhalb von zwölf Monaten vorzeitig zurückgezahlte Betrag höchstens 10 000 Euro, darf der
  Kreditgeber keine Entschädigung verlangen (und auch bei Versicherungsleistung, variablem Zinssatz oder
  Überziehungsmöglichkeit nicht). Sonst höchstens 1 % (bei höchstens einem Jahr Restlaufzeit 0,5 %) des
  zurückgezahlten Betrags und nie mehr als die entgehenden Zinsen (`entschaedigung_hoechstens_ein_prozent`).
* **Kündigung ohne lange Frist (`kuendigungsfrist_hoechstens_ein_monat`):** Bei unbefristeten
  Kreditverträgen gilt eine Kündigungsfrist nur, wenn sie vereinbart ist und höchstens einen Monat
  beträgt; sonst kündigt der Verbraucher sofort.

**Annahmen:** (1) Tage als Zahl seit einem Bezugstag; „innerhalb von vierzehn Tagen“ heißt `Absendetag`
höchstens `Fristbeginn + 14`. Die genaue Fristberechnung (ob der Tag des Abschlusses mitzählt, § 902
ABGB) ist nicht modelliert. (2) „12 Monate und 14 Tage“ werden als 365 + 14 Tage genähert (Schaltjahre
nicht berücksichtigt). (3) Zinsen auf Basis 365 Tage, Zinssatz in Promille je Jahr.

## Nicht modelliert

* Was als Kreditvertrag gilt und wer Verbraucher ist (§ 2), die Informationspflichten (§ 20, hier nur
  ob die Information erhalten wurde), die Angemessenheit der Entschädigung selbst (nur die Obergrenzen),
  verbundene Kreditverträge (§ 26), Rückgaberecht bei verbundenen Verträgen (§ 25 Abs 3).
* Die Form der Rücktrittserklärung (§ 25 Abs 4), der Ersatz der Zahlungen an öffentliche Stellen
  (§ 25 Abs 5 Satz 3), die Ermäßigung der Gesamtkosten (§ 29 Abs 2), der Tilgungsträger (§ 29 Abs 5),
  Verzug und Kündigung durch den Kreditgeber (§ 27).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VKrG.Verbraucherkredit

/-- Rücktrittsfrist in Tagen (§ 25 Abs 1 Satz 1: vierzehn Tage). -/
def ruecktrittsfristTage : Nat := 14

/-- Äußerste Rücktrittsfrist, wenn die Information nie erhalten wurde, in Tagen: „12 Monate und 14
    Tage“ als 365 + 14 genähert (§ 25 Abs 2, Annahme 2). -/
def aeussersteFristTage : Nat := 365 + 14

/-- Frist zur Rückzahlung nach dem Rücktritt in Tagen (§ 25 Abs 5: dreißig Kalendertage nach
    Absendung). -/
def rueckzahlungsfristTage : Nat := 30

/-- Sachverhalt zum Rücktritt (§ 25 Abs 1 und 2 VKrG). Alle Tage als Zahlen seit einem Bezugstag. -/
structure Rucktritt where
  /-- Tag des Vertragsabschlusses. -/
  abschlusstag : Nat
  /-- Tag, an dem der Verbraucher die Vertragsbedingungen und die Informationen nach § 20 erhalten
      hat (`none`: nie erhalten). -/
  infoTag : Option Nat := none
  /-- Wurde der Verbraucher gemäß § 20 Abs 2 Z 16 über sein Rücktrittsrecht belehrt? Nur wichtig, wenn
      er die Informationen nie erhalten hat (§ 25 Abs 2 Satz 2). -/
  belehrt : Bool := true
  /-- Tag, an dem die Rücktrittserklärung abgesandt wurde (Fristwahrung, § 25 Abs 1 Satz 4). -/
  absendetag : Nat
  deriving DecidableEq, Repr

/-- Beginn der Frist: der Abschlusstag, bei späterem Erhalt der Informationen dieser Tag
    (§ 25 Abs 1 Satz 2 und 3). `none`, wenn die Information nie erhalten wurde. -/
def fristbeginn (r : Rucktritt) : Option Nat :=
  match r.infoTag with
  | some t => some (max r.abschlusstag t)
  | none => none

/-- Der Rücktritt ist rechtzeitig abgesandt: Mit Information innerhalb von vierzehn Tagen ab
    Fristbeginn (§ 25 Abs 1); ohne Information spätestens 12 Monate und 14 Tage nach Abschluss
    (§ 25 Abs 2 Satz 1), außer der Verbraucher wurde nicht über sein Rücktrittsrecht belehrt (dann
    unbefristet, § 25 Abs 2 Satz 2). -/
def rechtzeitig (r : Rucktritt) : Bool :=
  match fristbeginn r with
  | some b => decide (r.absendetag ≤ b + ruecktrittsfristTage)
  | none =>
    if r.belehrt then decide (r.absendetag ≤ r.abschlusstag + aeussersteFristTage) else true

/-- Zinsen bei der Rückzahlung nach dem Rücktritt (§ 25 Abs 5): `kapital` in Cent, Sollzinssatz in
    Promille je Jahr, `tage` Tage ab Inanspruchnahme bis zur Rückzahlung, Basis 365 Tage (Annahme 3). -/
def zinsenNachRuecktritt (kapital sollzinsPromille tage : Nat) : Nat :=
  kapital * sollzinsPromille * tage / (1000 * 365)

/-- Wirksame Kündigungsfrist in Monaten bei einem unbefristeten Kreditvertrag (§ 28): nur eine
    vereinbarte Frist von höchstens einem Monat ist einzuhalten, sonst keine. -/
def kuendigungsfristMonate (vereinbart : Option Nat) : Nat :=
  match vereinbart with
  | none => 0
  | some m => if m ≤ 1 then m else 0

/-- Umstände der vorzeitigen Rückzahlung (§ 29 Abs 3). -/
structure Rueckzahlung where
  /-- Der Betrag, der innerhalb von zwölf Monaten vorzeitig zurückgezahlt wird, in Cent. -/
  betragCent : Nat
  /-- Verbleibende Laufzeit in Monaten bis zum vereinbarten Ablauf. -/
  restMonate : Nat
  /-- Zinsen, die der Verbraucher bis zum Ende der Laufzeit für diesen Betrag zahlen müsste, in Cent
      (§ 29 Abs 4 Satz 1). -/
  restzinsenCent : Nat
  /-- Z 1: Rückzahlung mit einer Versicherungsleistung aus einer Restschuldversicherung. -/
  ausVersicherung : Bool := false
  /-- Z 2: Zeitraum, für den kein fester Sollzinssatz vereinbart wurde. -/
  ohneFestenZins : Bool := false
  /-- Z 4: Kredit in Gestalt einer Überziehungsmöglichkeit. -/
  ueberziehung : Bool := false
  deriving DecidableEq, Repr

/-- Der Kreditgeber darf nach § 29 Abs 3 Satz 1 grundsätzlich eine Entschädigung verlangen: keine der
    Ausnahmen Z 1 bis 4 liegt vor (Z 3: bis einschließlich 10 000 Euro innerhalb von zwölf Monaten). -/
def entschaedigungMoeglich (q : Rueckzahlung) : Bool :=
  !(q.ausVersicherung || q.ohneFestenZins || decide (q.betragCent ≤ 1_000_000) || q.ueberziehung)

/-- Höchstbetrag der Entschädigung in Cent (§ 29 Abs 4): 0, wenn keine verlangt werden darf; sonst
    höchstens 0,5 % des zurückgezahlten Betrags bei höchstens einem Jahr Restlaufzeit, sonst 1 %, und nie
    mehr als die Restzinsen. Ob die Entschädigung dem Grunde und der Höhe nach angemessen und objektiv
    gerechtfertigt ist, sagt das Modell nicht; dies ist nur die Obergrenze. -/
def hoechstEntschaedigung (q : Rueckzahlung) : Nat :=
  if entschaedigungMoeglich q then
    min q.restzinsenCent
      (if q.restMonate ≤ 12 then q.betragCent * 5 / 1000 else q.betragCent / 100)
  else 0

/-- Beispiele zum Rücktritt: Abschluss an Tag 0, Informationen am selben Tag. Absendung am Tag 14
    rechtzeitig, am Tag 15 nicht; Informationen erst am Tag 10: Frist bis Tag 24; nie erhalten und
    belehrt: bis Tag 379; nie erhalten, nicht belehrt: unbefristet. -/
example :
    rechtzeitig { abschlusstag := 0, infoTag := some 0, absendetag := 14 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 0, absendetag := 15 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 10, absendetag := 24 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 10, absendetag := 25 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, absendetag := 379 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, absendetag := 380 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, belehrt := false, absendetag := 1000 } = true := by
  decide

/-- Beispiele zur vorzeitigen Rückzahlung: 8 000 Euro: nichts; 20 000 Euro mit zwei Jahren Rest und
    1 500 Euro Restzinsen: 1 % = 200 Euro; mit sechs Monaten Rest 0,5 % = 100 Euro; Restzinsen 50 Euro
    begrenzen auf 50 Euro; Überziehung: nichts. Kündigungsfristen und Zinsen. -/
example :
    hoechstEntschaedigung { betragCent := 800_000, restMonate := 24, restzinsenCent := 150_000 } = 0 ∧
    hoechstEntschaedigung { betragCent := 2_000_000, restMonate := 24, restzinsenCent := 150_000 }
      = 20_000 ∧
    hoechstEntschaedigung { betragCent := 2_000_000, restMonate := 6, restzinsenCent := 150_000 }
      = 10_000 ∧
    hoechstEntschaedigung { betragCent := 2_000_000, restMonate := 6, restzinsenCent := 5_000 }
      = 5_000 ∧
    hoechstEntschaedigung { betragCent := 2_000_000, restMonate := 6, restzinsenCent := 150_000,
                            ueberziehung := true } = 0 ∧
    kuendigungsfristMonate none = 0 ∧ kuendigungsfristMonate (some 1) = 1 ∧
    kuendigungsfristMonate (some 3) = 0 ∧
    zinsenNachRuecktritt 1_000_000 50 73 = 1_000_000 * 50 * 73 / 365000 := by
  decide

/-- Befund (§ 25 Abs 1): Hat der Verbraucher die Informationen am Abschlusstag erhalten, kann er
    innerhalb von vierzehn Tagen zurücktreten; maßgeblich ist der Tag der Absendung. -/
theorem ruecktritt_nach_frist (a b : Nat) (h : b ≤ a + 14) :
    rechtzeitig { abschlusstag := a, infoTag := some a, absendetag := b } = true := by
  simp [rechtzeitig, fristbeginn, ruecktrittsfristTage, h]

/-- Befund (§ 25 Abs 2 Satz 2): Wer die Informationen nie erhalten hat und nicht über sein
    Rücktrittsrecht belehrt wurde, kann unbefristet zurücktreten. -/
theorem ruecktritt_ohne_belehrung_unbefristet (a t : Nat) :
    rechtzeitig { abschlusstag := a, infoTag := none, belehrt := false, absendetag := t } = true := by
  simp [rechtzeitig, fristbeginn]

/-- Befund (§ 25 Abs 1 Satz 3): Eine spätere Information schiebt das Fristende nie nach vorn. War ein
    Rücktritt (bei gleichem Abschluss und gleichem Absendetag) mit früherem Informationstag `t1`
    rechtzeitig, so ist er es auch mit dem späteren `t2`. -/
theorem spaetere_info_verlaengert (a t1 t2 b : Nat) (h : t1 ≤ t2)
    (h1 : rechtzeitig { abschlusstag := a, infoTag := some t1, absendetag := b } = true) :
    rechtzeitig { abschlusstag := a, infoTag := some t2, absendetag := b } = true := by
  simp [rechtzeitig, fristbeginn, ruecktrittsfristTage] at h1 ⊢
  have h1' := of_decide_eq_true h1
  exact decide_eq_true (by omega)

/-- Befund (§ 29 Abs 3 Z 3): Bis einschließlich 10 000 Euro darf bei vorzeitiger Rückzahlung innerhalb
    von zwölf Monaten keine Entschädigung verlangt werden. -/
theorem bis_10000_keine_entschaedigung (q : Rueckzahlung) (h : q.betragCent ≤ 1_000_000) :
    hoechstEntschaedigung q = 0 := by
  simp [hoechstEntschaedigung, entschaedigungMoeglich, h]

/-- Befund (§ 29 Abs 4): Die Entschädigung beträgt nie mehr als 1 % des zurückgezahlten Betrags und nie
    mehr als die Restzinsen. -/
theorem entschaedigung_hoechstens_ein_prozent (q : Rueckzahlung) :
    hoechstEntschaedigung q ≤ q.betragCent / 100 ∧ hoechstEntschaedigung q ≤ q.restzinsenCent := by
  unfold hoechstEntschaedigung
  split
  · have h1 := Nat.min_le_right q.restzinsenCent
      (if q.restMonate ≤ 12 then q.betragCent * 5 / 1000 else q.betragCent / 100)
    have h2 := Nat.min_le_left q.restzinsenCent
      (if q.restMonate ≤ 12 then q.betragCent * 5 / 1000 else q.betragCent / 100)
    by_cases hm : q.restMonate ≤ 12
    · simp only [hm, ite_true] at h1 ⊢
      omega
    · simp only [hm, ite_false] at h1 ⊢
      omega
  · simp

/-- Befund (§ 28): Eine Kündigungsfrist von mehr als einem Monat ist unwirksam; wirksam ist höchstens
    ein Monat. -/
theorem kuendigungsfrist_hoechstens_ein_monat (v : Option Nat) : kuendigungsfristMonate v ≤ 1 := by
  unfold kuendigungsfristMonate
  split
  · omega
  · split <;> omega

end AustrianLawLean.VKrG.Verbraucherkredit
