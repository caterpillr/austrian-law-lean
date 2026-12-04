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

Abgefragt: `ris.py judikatur "VKrG §25"`, `"VKrG §29"`, `"VKrG §12"` und `"VKrG §16"`, Gericht `Justiz`
(zu § 16 alt, vorzeitige Rückzahlung: nur RS0120824 zu Entgelten bei Hypothekarkrediten mit
Kündigungsfrist nach § 33 Abs 8 BWG, nicht modelliert). Die Treffer betreffen das
VKrG in der Fassung vor 2026 (andere Paragraphennummern, etwa „§ 12“ für den Rücktritt); sie sind nur
**Analogie** für das neue Gesetz, soweit der Wortlaut gleich geblieben ist (nicht geprüft):
* **OGH RS0129532** (ECLI:AT:OGH0002:2014:RS0129532, VKrG alt § 12), im Wortlaut: „Die Klausel "Ich kann
  binnen einer Woche ab Erhalt der Bestätigung von dieser Ratenvereinbarung zurücktreten, ein Absenden der
  Rücktrittserklärung innerhalb dieser Frist genügt." in einem Vertragsformblatt, mit dem ein
  Inkassounternehmen Verbrauchern einen Zahlungsaufschub anbietet, verstößt gegen § 12 VKrG.“ (Analogie:
  eine kürzere Frist als die gesetzliche, hier eine Woche, wird nicht anerkannt; das Modell kennt nur die
  gesetzliche Frist.)
* **OGH RS0130494** (ECLI:AT:OGH0002:2015:RS0130494, VKrG alt § 12 Abs 1, § 25 Abs 1): Rückabwicklung nach
  Rücktritt von einem unter entgeltlichem Zahlungsaufschub geschlossenen Rechtsgeschäft „in Anlehnung an
  die Bestimmungen des § 4 KSchG“, wenn der Verbraucher vor seinem Rücktritt eine Dienstleistung bereits
  in Anspruch genommen hat (nicht modelliert).

## Befunde

* **Vierzehn Tage, ab Information (`ruecktritt_nach_frist`, `spaetere_info_verlaengert`):** Wer die
  Vertragsbedingungen samt § 20 erst nach dem Vertragsabschluss erhält, hat die Frist erst ab diesem Tag
  (`spaetere_info_verlaengert`); wer sie nie erhält, kann höchstens 12 Monate und 14 Tage nach Abschluss
  zurücktreten, wenn er über das Rücktrittsrecht belehrt wurde, sonst unbefristet
  (`ruecktritt_ohne_belehrung_unbefristet`). Die Höchstfrist gilt bei Belehrung auch, wenn die
  Information erst nach ihrem Ablauf kommt: Ein schon erloschenes Rücktrittsrecht lebt durch die späte
  Information nicht wieder auf (`hoechstfrist_gilt_immer`; Auslegung des „in jedem Fall“ in § 25 Abs 2
  Satz 1, Anwendung). Ein Rücktritt vor dem Vertragsabschluss ist im Modell nie wirksam.
* **Fristwahrung durch Absenden:** Maßgeblich ist der Tag der Absendung der Rücktrittserklärung, nicht
  der Zugang (Modell: `absendetag`).
* **Bis 10 000 Euro nichts für die vorzeitige Rückzahlung (`bis_10000_keine_entschaedigung`):** Beträgt
  der innerhalb von zwölf Monaten vorzeitig zurückgezahlte Betrag höchstens 10 000 Euro, darf der
  Kreditgeber keine Entschädigung verlangen (und auch bei Versicherungsleistung, variablem Zinssatz oder
  Überziehungsmöglichkeit nicht). Sonst höchstens 1 % (bei höchstens einem Jahr Restlaufzeit 0,5 %) des
  zurückgezahlten Betrags und nie mehr als die entgehenden Zinsen (`entschaedigung_hoechstens_ein_prozent`).
* **Kündigung ohne lange Frist (`kuendigungsfrist_hoechstens_ein_monat`,
  `kuendigungsfrist_ueber_ein_monat_unwirksam`):** Bei unbefristeten Kreditverträgen gilt eine
  Kündigungsfrist nur, wenn sie vereinbart ist und höchstens einen Monat beträgt; ist mehr als ein Monat
  vereinbart oder nichts, kündigt der Verbraucher sofort (Frist 0).

**Annahmen:** (1) Tage als Zahl seit einem Bezugstag; „innerhalb von vierzehn Tagen“ heißt `Absendetag`
höchstens `Fristbeginn + 14`. Die genaue Fristberechnung (ob der Tag des Abschlusses mitzählt, § 902
ABGB) ist nicht modelliert. (2) „12 Monate und 14 Tage“ werden als 365 + 14 Tage genähert (Schaltjahre
nicht berücksichtigt). (3) Zinsen auf Basis 365 Tage, Zinssatz in Promille je Jahr.

## Nicht modelliert

* Das Übergangsrecht des VKrG 2026 (für welche Verträge die neuen Regeln gelten; nicht geprüft), was als
  Kreditvertrag gilt und wer Verbraucher ist (§ 2), die Informationspflichten (§ 20, hier nur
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

/-- Der Rücktritt ist rechtzeitig abgesandt: nicht vor dem Vertragsabschluss (Modellannahme); mit
    Information innerhalb von vierzehn Tagen ab Fristbeginn (§ 25 Abs 1); und, außer der Verbraucher
    wurde nicht über sein Rücktrittsrecht belehrt (§ 25 Abs 2 Satz 2: dann keine Höchstfrist), spätestens
    12 Monate und 14 Tage nach Abschluss (§ 25 Abs 2 Satz 1: „in jedem Fall“), auch wenn die
    Information erst später kommt. Ohne Information (`infoTag = none`) gilt nur die Höchstfrist. -/
def rechtzeitig (r : Rucktritt) : Bool :=
  decide (r.abschlusstag ≤ r.absendetag) &&
    (match fristbeginn r with
      | some b => decide (r.absendetag ≤ b + ruecktrittsfristTage)
      | none => true) &&
    (!r.belehrt || decide (r.absendetag ≤ r.abschlusstag + aeussersteFristTage))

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
    belehrt: bis Tag 379; nie erhalten, nicht belehrt: unbefristet. Kommt die Information erst am Tag 500
    (nach Ablauf der Höchstfrist), lebt das Rücktrittsrecht bei Belehrung nicht wieder auf; ein Rücktritt
    vor dem Abschluss ist nie rechtzeitig. -/
example :
    rechtzeitig { abschlusstag := 0, infoTag := some 0, absendetag := 14 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 0, absendetag := 15 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 10, absendetag := 24 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 10, absendetag := 25 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, absendetag := 379 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, absendetag := 380 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := none, belehrt := false, absendetag := 1000 } = true ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 500, belehrt := true, absendetag := 510 } = false ∧
    rechtzeitig { abschlusstag := 0, infoTag := some 500, belehrt := false, absendetag := 510 } = true ∧
    rechtzeitig { abschlusstag := 10, infoTag := some 10, absendetag := 5 } = false := by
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

/-- Hilfssatz: Wortlaut von `rechtzeitig` als Aussage über Zahlen: Absendung nicht vor dem Abschluss,
    mit Information innerhalb von vierzehn Tagen ab Fristbeginn, und bei Belehrung innerhalb von 379
    Tagen (12 Monate und 14 Tage, Annahme 2) nach Abschluss. -/
theorem rechtzeitig_iff (r : Rucktritt) :
    rechtzeitig r = true ↔
      r.abschlusstag ≤ r.absendetag ∧ (∀ b, fristbeginn r = some b → r.absendetag ≤ b + 14) ∧
        (r.belehrt = true → r.absendetag ≤ r.abschlusstag + 379) := by
  unfold rechtzeitig ruecktrittsfristTage aeussersteFristTage
  cases hf : fristbeginn r with
  | none => cases r.belehrt <;> simp <;> omega
  | some b => cases r.belehrt <;> simp <;> omega

/-- Befund (§ 25 Abs 1): Hat der Verbraucher die Informationen am Abschlusstag erhalten, kann er
    innerhalb von vierzehn Tagen zurücktreten; maßgeblich ist der Tag der Absendung. -/
theorem ruecktritt_nach_frist (a b : Nat) (h0 : a ≤ b) (h : b ≤ a + 14) :
    rechtzeitig { abschlusstag := a, infoTag := some a, absendetag := b } = true := by
  rw [rechtzeitig_iff]
  refine ⟨h0, ?_, ?_⟩
  · intro c hc
    simp [fristbeginn] at hc
    show b ≤ c + 14
    omega
  · intro _
    show b ≤ a + 379
    omega

/-- Befund (§ 25 Abs 2 Satz 2): Wer die Informationen nie erhalten hat und nicht über sein
    Rücktrittsrecht belehrt wurde, kann unbefristet zurücktreten (nach dem Vertragsabschluss). -/
theorem ruecktritt_ohne_belehrung_unbefristet (a t : Nat) (h : a ≤ t) :
    rechtzeitig { abschlusstag := a, infoTag := none, belehrt := false, absendetag := t } = true := by
  rw [rechtzeitig_iff]
  refine ⟨h, ?_, ?_⟩
  · intro c hc
    simp [fristbeginn] at hc
  · intro hb
    simp at hb

/-- Befund (§ 25 Abs 2 Satz 1): Bei ordnungsgemäßer Belehrung ist ein rechtzeitiger Rücktritt nie später
    als 12 Monate und 14 Tage (im Modell 379 Tage) nach Abschluss abgesandt, auch wenn die Information
    erst später kommt oder nie kommt. -/
theorem hoechstfrist_gilt_immer (r : Rucktritt) (hb : r.belehrt = true)
    (h : rechtzeitig r = true) : r.abschlusstag ≤ r.absendetag ∧ r.absendetag ≤ r.abschlusstag + 379 :=
  ⟨((rechtzeitig_iff r).1 h).1, ((rechtzeitig_iff r).1 h).2.2 hb⟩

/-- Befund (§ 25 Abs 1 Satz 3): Eine spätere Information schiebt das Fristende nie nach vorn. War ein
    Rücktritt (bei gleichem Abschluss und gleichem Absendetag) mit früherem Informationstag `t1`
    rechtzeitig, so ist er es auch mit dem späteren `t2`. -/
theorem spaetere_info_verlaengert (a t1 t2 b : Nat) (h : t1 ≤ t2)
    (h1 : rechtzeitig { abschlusstag := a, infoTag := some t1, absendetag := b } = true) :
    rechtzeitig { abschlusstag := a, infoTag := some t2, absendetag := b } = true := by
  rw [rechtzeitig_iff] at h1 ⊢
  obtain ⟨h0, h2, h3⟩ := h1
  refine ⟨h0, ?_, h3⟩
  intro c hc
  have := h2 (max a t1) (by simp [fristbeginn])
  simp [fristbeginn] at hc
  show b ≤ c + 14
  have h4 : b ≤ max a t1 + 14 := this
  omega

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

/-- Befund (§ 28): Eine vereinbarte Kündigungsfrist von mehr als einem Monat ist unwirksam: Die
    wirksame Frist ist null. -/
theorem kuendigungsfrist_ueber_ein_monat_unwirksam (m : Nat) (h : 1 < m) :
    kuendigungsfristMonate (some m) = 0 := by
  simp [kuendigungsfristMonate]
  omega

/-- Befund (§ 28): Wirksam ist höchstens ein Monat Kündigungsfrist. -/
theorem kuendigungsfrist_hoechstens_ein_monat (v : Option Nat) : kuendigungsfristMonate v ≤ 1 := by
  unfold kuendigungsfristMonate
  split
  · omega
  · split <;> omega

end AustrianLawLean.VKrG.Verbraucherkredit
