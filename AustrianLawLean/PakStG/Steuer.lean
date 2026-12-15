import AustrianLawLean.Einfuhr.Zoll

/-!
# Paketsteuer: Steuergegenstand, Versandhändler, Höhe, Entstehung (§§ 1 bis 5, 17 Paketsteuergesetz – PakStG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Paketsteuergesetz (PakStG, BGBl. I Nr. 62/2026 Art 44 = Budgetbegleitgesetz 2027-2028, Gesetzesnummer 20013257): § 1 (`NOR40280306`),
§ 2 (`NOR40280307`), § 3 (`NOR40280308`), § 4 (`NOR40280309`), § 5 (`NOR40280310`), § 17 (`NOR40280322`); Verfahrensregeln in `PakStG.Verfahren`. Das Gesetz trat am 1. Oktober 2026 in Kraft; die Fassung vom 1. Juni 2028 ist für die §§ 1 bis 13 und 17 wörtlich gleich (abgefragt).

Zitate:
* **§ 1 PakStG:** „Der Paketsteuer unterliegt die Zustellung von Paketen im Inland im Rahmen von Versandhandelsumsätzen von Versandhändlern.“
* **§ 2 Abs 1 PakStG:** „Eine „Zustellung“ liegt vor, wenn das Paket in die Verfügungsmacht des Empfängers gelangt. Von einer Zustellung ist auszugehen, solange der Versandhändler nicht nachweist,
  dass das Paket nie in die Verfügungsmacht des Empfängers gelangt ist.“
* **§ 2 Abs 2 PakStG:** „„Paket“ bezeichnet eine Postsendung im Sinne des § 3 Z 10 des Postmarktgesetzes – PMG, BGBl. I Nr. 123/2009, wobei Kataloge, Zeitungen und Zeitschriften nur umfasst sind,
  wenn sie in Postpaketen zugestellt werden.“
* **§ 2 Abs 3 PakStG:** „„Versandhandelsumsätze“ liegen vor bei Lieferungen eines Unternehmers im Sinne des Umsatzsteuergesetzes 1994 – UStG 1994, BGBl. Nr. 663/1994, an einen Abnehmer gemäß Art. 3 Abs. 4
  UStG 1994 – Anhang (Binnenmarkt), wenn die Gegenstände durch den Lieferer oder für dessen Rechnung versandt oder befördert werden, einschließlich jene, an deren Beförderung oder Versendung der Lieferer
  indirekt beteiligt ist. Dies gilt nur für Lieferungen, die im Rahmen eines Fernabsatzvertrages im Sinne des § 3 Z 2 des Fern- und Auswärtsgeschäfte-Gesetzes, BGBl. I Nr. 33/2014, ausgeführt werden.“
* **§ 2 Abs 4 PakStG:** „„Versandhändler“ ist ein Unternehmer, der Versandhandelsumsätze ausführt und dessen Versandhandelsumsätze mit Gegenständen, die in Paketen gemäß Abs. 2 versandt oder befördert wurden, im Inland
  im vorangegangenen Wirtschaftsjahr 100 Millionen Euro überschritten haben. Versandhandelsumsätze, die ein Unternehmer durch die Nutzung einer elektronischen Schnittstelle, beispielsweise eines Marktplatzes,
  einer Plattform, eines Portals oder Ähnlichem unterstützt, gelten für Zwecke dieses Bundesgesetzes als von diesem Unternehmer ausgeführt.“
* **§ 3 PakStG:** „(1) Die Steuer beträgt 2 Euro pro zugestelltem Paket. (2) Abweichend von Abs. 1 können Versandhändler die Steuer pro Bestellung, die zu einer Zustellung gemäß § 1 führt, berechnen.
  Diese Entscheidung gilt für alle Bestellungen innerhalb eines Erklärungszeitraumes.“
* **§ 4 PakStG:** „Steuerschuldner ist der Versandhändler.“
* **§ 5 PakStG:** „Die Steuerschuld entsteht im Zeitpunkt der Annahme der Zahlung für den Versandhandelsumsatz, im Rahmen dessen das Paket zugestellt werden soll. Die entstandene Steuerschuld kann nach der
  Zustellung des Pakets nicht mehr entfallen.“
* **§ 17 PakStG:** „Dieses Bundesgesetz tritt mit 1. Oktober 2026 in Kraft und ist auf Zustellungen anzuwenden, für die die Steuerschuld nach dem 30. September 2026 entsteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "PakStG"` und `"Paketsteuergesetz"` ergaben keine Entscheidung (das Gesetz ist seit 1. Oktober 2026 in Kraft). Es gibt keine gefestigte Rechtsprechung; die Zahlen im Fall
(`Faelle.Drittlandbestellung`) sind fiktiv.

## Befunde

* **Die Schwelle gilt für den Versandhändler, nicht für das Paket (`versandhaendler`):** Wer im Vorjahr genau 100 Millionen Euro Versandhandelsumsatz mit Paketen im Inland erzielt hat, ist kein Versandhändler
  („überschritten“); ein Cent mehr genügt. Umsätze, die ein Unternehmer durch eine elektronische Schnittstelle unterstützt, gelten als von ihm ausgeführt (§ 2 Abs 4 Satz 2) und zählen für seine Schwelle mit (`umsatzFuerSchwelle`); ob sie beim Verkäufer entfallen, sagt der Wortlaut nicht (das Modell rechnet nur die Seite des Unterstützers).
* **Die Wahl je Bestellung ist nie teurer als die Zählung je Paket (`bestellung_hoechstens_paket`):** Jede Bestellung, die zu einer Zustellung führt, umfasst mindestens ein Paket; die Wahl je Bestellung
  gilt für alle Bestellungen eines Erklärungszeitraums (`Berechnung`).
* **Die Schuld entsteht vor der Zustellung (`stand`):** Mit der Annahme der Zahlung; sie kann danach nur bis zur Zustellung entfallen (zum Beispiel, wenn das Paket nie in die Verfügungsmacht des Empfängers
  gelangt; Umkehrschluss aus § 5 Satz 2), nicht mehr nach der Zustellung. Eine Rücksendung nach der Zustellung ändert nichts (Wortlaut Satz 2; `stand` kennt kein späteres Ereignis).
* **Zustellung wird vermutet (`zustellungAngenommen`):** Solange der Versandhändler nicht nachweist, dass das Paket nie in die Verfügungsmacht des Empfängers gelangt ist.
* **Anwendungszeitpunkt (`anwendbar`):** Maßgeblich ist, wann die Steuerschuld entsteht (Annahme der Zahlung), nicht wann zugestellt wird: Zahlung im September 2026, Zustellung im Oktober 2026: nicht steuerpflichtig.

**Annahmen:** (1) Der Abnehmer nach Art. 3 Abs 4 Anhang UStG (Kreis der Abnehmer ohne Vorsteuerabzug) und der Fernabsatzvertrag sind Eingaben (`Lieferung.abnehmerKreis`, `Lieferung.fernabsatz`); die Frage, ob bei Lieferungen
aus einem Drittland der Verweis auf Art. 3 Abs 4 Anhang passt, ist nach dem Wortlaut kaum zweifelhaft: § 2 Abs 3 verweist nur auf den *Abnehmerkreis* des Art. 3 Abs 4 (nicht auf Abs 3, den innergemeinschaftlichen Versandhandel) und verlangt keinen Abgangsmitgliedstaat; § 9 Abs 1 (Fiskalvertreter für Versandhändler ohne Sitz in Union und EWR) setzt Händler aus Drittländern voraus (Wegweiser: Unternehmensserviceportal, „Die Ansässigkeit … spielt keine Rolle“, kein Beleg). Das Modell erfasst Drittlandlieferungen über die Eingabe `abnehmerKreis`; ein Issue ist nicht nötig. (2) Beträge in Cent; die Schwelle ist 100 Millionen Euro
(10 000 000 000 Cent); ob die Umsätze brutto oder ohne Umsatzsteuer zählen, sagt der Wortlaut nicht (Eingabe; das Unternehmensserviceportal nimmt die Bemessungsgrundlage ohne Umsatzsteuer, Wegweiser). (3) Monate als `Jahr * 100 + Monat` (`Einfuhr.Zoll.monat`). (4) Die Zahl der Pakete je Bestellung ist Eingabe.

## Nicht modelliert

Postmarktgesetz im Einzelnen (Postsendung nach § 3 Z 10 PMG), das Fern- und Auswärtsgeschäfte-Gesetz, die elektronische Schnittstelle im Einzelnen (Eingabe: Umsatz), das Wirtschaftsjahr (Eingabe: der Vorjahresumsatz),
die Frage, wer „Empfänger“ ist, die Zurechnung bei mehreren Beteiligten, Evaluierung (§ 16), Zusammenspiel mit der Umsatzsteuer und mit Zöllen (siehe `Einfuhr.Einfuhrabgaben`); das Verfahren steht in `PakStG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PakStG.Steuer

open AustrianLawLean.Einfuhr.Zoll (monat)

/-- Die Steuer pro Paket oder pro Bestellung in Cent: 2 Euro (§ 3 Abs 1). -/
def steuerJePaket : Nat := 200

/-- Die Umsatzschwelle des Versandhändlers in Cent: 100 Millionen Euro (§ 2 Abs 4); sie muss überschritten sein. -/
def schwelleCent : Nat := 10000000000

/-- § 2 Abs 4 Satz 2: Versandhandelsumsätze, die ein Unternehmer durch eine elektronische Schnittstelle unterstützt, gelten als von ihm ausgeführt. Für die Schwelle zählen seine eigenen
    Umsätze und die unterstützten (in Cent, jeweils mit Paketen im Inland im vorangegangenen Wirtschaftsjahr). -/
def umsatzFuerSchwelle (eigene unterstuetzte : Nat) : Nat := eigene + unterstuetzte

/-- § 2 Abs 4 Satz 1: Versandhändler ist, wer Versandhandelsumsätze ausführt und dessen Versandhandelsumsätze mit Paketen im Inland im vorangegangenen Wirtschaftsjahr 100 Millionen Euro überschritten
    haben. Eingabe `fuehrtVersandhandelsumsaetzeAus`: Er führt solche Umsätze aus (§ 2 Abs 3); `eigene`, `unterstuetzte`: Vorjahresumsatz in Cent. -/
def versandhaendler (fuehrtVersandhandelsumsaetzeAus : Bool) (eigene unterstuetzte : Nat) : Bool :=
  fuehrtVersandhandelsumsaetzeAus && decide (schwelleCent < umsatzFuerSchwelle eigene unterstuetzte)

/-- Genau 100 Millionen Euro sind nicht „überschritten“, ein Cent mehr genügt; ohne Versandhandelsumsätze nie; die Plattform zählt unterstützte Umsätze mit: 60 Millionen eigene und 40,01 Millionen unterstützte genügen. -/
example : versandhaendler true schwelleCent 0 = false ∧ versandhaendler true (schwelleCent + 1) 0 = true ∧
    versandhaendler false (schwelleCent + 1) 0 = false ∧ versandhaendler true 6000000000 4001000000 = true ∧
    versandhaendler true 6000000000 4000000000 = false := by decide

/-- Die Schwelle in Cent mit ausgeschriebenen Werten: genau 100 000 000,00 Euro sind kein Überschreiten, ein Cent mehr schon. -/
example : versandhaendler true 10000000000 0 = false ∧ versandhaendler true 10000000001 0 = true := by decide

/-- Die Schwelle ist monoton: Mehr Umsatz macht aus einem Versandhändler nie einen Nichtversandhändler. -/
theorem versandhaendler_monoton (v : Bool) {e u e' u' : Nat} (h1 : e ≤ e') (h2 : u ≤ u') :
    versandhaendler v e u = true → versandhaendler v e' u' = true := by
  intro h
  simp only [versandhaendler, Bool.and_eq_true] at h ⊢
  obtain ⟨h1', h2'⟩ := h
  have h3 : schwelleCent < umsatzFuerSchwelle e u := of_decide_eq_true h2'
  exact ⟨h1', decide_eq_true (by unfold umsatzFuerSchwelle at *; omega)⟩

/-! ## Der Tatbestand einer Zustellung (§ 1, § 2 Abs 1 bis 3) -/

/-- Eine Lieferung des Versandhändlers, wie sie die Paketsteuer anspricht (Eingaben). -/
structure Lieferung where
  /-- Das Paket ist eine Postsendung nach § 3 Z 10 PMG (Kataloge, Zeitungen, Zeitschriften nur in Postpaketen). -/
  paket : Bool
  /-- Zustellung im Inland. -/
  imInland : Bool
  /-- Der Abnehmer gehört zum Kreis des Art. 3 Abs 4 Anhang UStG (Annahme 1). -/
  abnehmerKreis : Bool
  /-- Die Gegenstände werden durch den Lieferer oder für dessen Rechnung versandt oder befördert (auch bei indirekter Beteiligung). -/
  versendetDurchLieferer : Bool
  /-- Fernabsatzvertrag im Sinn des § 3 Z 2 Fern- und Auswärtsgeschäfte-Gesetz. -/
  fernabsatz : Bool
  /-- Der Lieferer ist Versandhändler (§ 2 Abs 4). -/
  versandhaendlerIst : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Versandhandelsumsatz: Lieferung an einen Abnehmer des Kreises, durch den Lieferer oder für dessen Rechnung versandt, im Fernabsatz. -/
def versandhandelsumsatz (l : Lieferung) : Bool := l.abnehmerKreis && l.versendetDurchLieferer && l.fernabsatz

/-- § 1: Der Paketsteuer unterliegt die Zustellung von Paketen im Inland im Rahmen von Versandhandelsumsätzen von Versandhändlern. -/
def steuerbar (l : Lieferung) : Bool := l.paket && l.imInland && versandhandelsumsatz l && l.versandhaendlerIst

/-- Jedes der sechs Merkmale ist nötig; fehlt eines, unterliegt die Zustellung nicht der Paketsteuer. -/
theorem steuerbar_alle_merkmale (l : Lieferung) :
    steuerbar l = true ↔ (l.paket = true ∧ l.imInland = true ∧ l.abnehmerKreis = true ∧ l.versendetDurchLieferer = true ∧
      l.fernabsatz = true ∧ l.versandhaendlerIst = true) := by
  rcases l with ⟨a, b, c, d, e, f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Der Beispielfall: alles erfüllt. -/
def beispielLieferung : Lieferung := ⟨true, true, true, true, true, true⟩

/-- Steuerbar, wenn alles erfüllt ist; nicht steuerbar, wenn eines fehlt (Beispiel für jedes). -/
example : steuerbar beispielLieferung = true ∧ steuerbar { beispielLieferung with paket := false } = false ∧
    steuerbar { beispielLieferung with imInland := false } = false ∧ steuerbar { beispielLieferung with abnehmerKreis := false } = false ∧
    steuerbar { beispielLieferung with versendetDurchLieferer := false } = false ∧ steuerbar { beispielLieferung with fernabsatz := false } = false ∧
    steuerbar { beispielLieferung with versandhaendlerIst := false } = false := by decide

/-- § 2 Abs 1: Von einer Zustellung ist auszugehen, solange der Versandhändler nicht nachweist, dass das Paket nie in die Verfügungsmacht des Empfängers gelangt ist. Eingabe: `nachweisNie`. -/
def zustellungAngenommen (nachweisNie : Bool) : Bool := !nachweisNie

example : zustellungAngenommen false = true ∧ zustellungAngenommen true = false := by decide

/-! ## Höhe der Steuer (§ 3) -/

/-- Die Berechnung: je Paket (Abs 1) oder je Bestellung, die zu einer Zustellung führt (Abs 2). Die Entscheidung gilt für alle Bestellungen eines Erklärungszeitraums. -/
inductive Berechnung where
  | jePaket
  | jeBestellung
  deriving DecidableEq, Repr

/-- Die Steuer eines Erklärungszeitraums in Cent. `pakete` ist die Liste der zugestellten Pakete je Bestellung; Bestellungen ohne Zustellung (0 Pakete) lösen keine Steuer aus (§ 3 Abs 2: „Bestellung, die zu einer
    Zustellung gemäß § 1 führt“). -/
def steuer (b : Berechnung) (pakete : List Nat) : Nat :=
  match b with
  | .jePaket => steuerJePaket * pakete.sum
  | .jeBestellung => steuerJePaket * (pakete.filter (fun n => 0 < n)).length

/-- Die Wahl je Bestellung ist nie teurer als die Zählung je Paket. -/
theorem bestellung_hoechstens_paket (pakete : List Nat) : steuer .jeBestellung pakete ≤ steuer .jePaket pakete := by
  simp only [steuer]
  apply Nat.mul_le_mul_left
  induction pakete with
  | nil => simp
  | cons n l ih =>
    simp only [List.filter_cons, List.sum_cons]
    by_cases h : 0 < n
    · simp [h]
      omega
    · simp [h]
      omega

/-- Gleichheit, wenn jede Bestellung genau ein Paket umfasst; sonst ist die Wahl je Bestellung günstiger: Drei Bestellungen mit 1, 3 und 2 Paketen kosten je Paket 12 Euro, je Bestellung 6 Euro;
    eine Bestellung ohne Zustellung zählt nicht. -/
example : steuer .jePaket [1, 3, 2] = 1200 ∧ steuer .jeBestellung [1, 3, 2] = 600 ∧ steuer .jePaket [1, 1, 1] = steuer .jeBestellung [1, 1, 1] ∧
    steuer .jeBestellung [1, 0, 2] = 400 ∧ steuer .jePaket [] = 0 := by decide

/-- Eine Bestellung mit genau einem zugestellten Paket kostet in beiden Berechnungen 2 Euro. (Weniger als 2 Euro je Paket sind nur je Bestellung möglich, wenn eine Bestellung mehrere Pakete umfasst: `bestellung_hoechstens_paket`.) -/
theorem ein_paket_zwei_euro (b : Berechnung) : steuer b [1] = 200 := by
  cases b <;> decide

/-! ## Entstehung der Schuld und Anwendung (§ 5, § 17) -/

/-- Die Schuld entsteht mit der Annahme der Zahlung, vor der Zustellung. Danach hängt es ab, ob sie noch entfallen kann. -/
inductive Stand where
  /-- Keine Zahlung angenommen: keine Schuld. -/
  | keineSchuld
  /-- Die Schuld ist entstanden, das Paket aber nicht zugestellt: Sie kann noch entfallen (zum Beispiel, wenn das Paket nie zugestellt wird). -/
  | entstandenKannEntfallen
  /-- Die Schuld ist entstanden und das Paket zugestellt: Sie kann nicht mehr entfallen (§ 5 Satz 2). -/
  | entstandenEndgueltig
  deriving DecidableEq, Repr

/-- § 5: Stand der Schuld nach Annahme der Zahlung und Zustellung. -/
def stand (zahlungAngenommen zugestellt : Bool) : Stand :=
  if !zahlungAngenommen then .keineSchuld else if zugestellt then .entstandenEndgueltig else .entstandenKannEntfallen

/-- Nach der Zustellung kann die Schuld nicht mehr entfallen (§ 5 Satz 2): Ist die Zahlung angenommen und das Paket zugestellt, ist der Stand endgültig; `stand` kennt kein späteres Ereignis (zum Beispiel eine Rücksendung), das ihn ändern könnte. Die Schuld vor der Zustellung als „kann noch entfallen“ zu führen ist ein Umkehrschluss aus Satz 2 (Wortlaut: nur nach der Zustellung kann sie nicht mehr entfallen). -/
theorem nach_zustellung_endgueltig : stand true true = .entstandenEndgueltig ∧ stand true false = .entstandenKannEntfallen ∧ stand false true = .keineSchuld ∧
    stand false false = .keineSchuld := by decide

/-- § 17: anzuwenden auf Zustellungen, für die die Steuerschuld nach dem 30. September 2026 entsteht, also bei Annahme der Zahlung ab dem 1. Oktober 2026 (`m` ist der Monat der Zahlungsannahme). -/
def anwendbar (m : Nat) : Bool := decide (monat 2026 10 ≤ m)

/-- Die Zahlung im September 2026 (Zustellung im Oktober) löst keine Paketsteuer aus; die Zahlung im Oktober 2026 schon. Maßgeblich ist die Zahlung, nicht die Zustellung. -/
example : anwendbar (monat 2026 9) = false ∧ anwendbar (monat 2026 10) = true ∧ anwendbar (monat 2027 1) = true := by decide

/-- Steuer der Zustellung nach dem Gesetz (Cent): nur für steuerbare Lieferungen des anwendbaren Zeitraums; sonst 0. -/
def steuerDerZustellung (m : Nat) (l : Lieferung) (b : Berechnung) (pakete : List Nat) : Nat :=
  if anwendbar m && steuerbar l then steuer b pakete else 0

example : steuerDerZustellung (monat 2026 10) beispielLieferung .jePaket [2] = 400 ∧ steuerDerZustellung (monat 2026 9) beispielLieferung .jePaket [2] = 0 ∧
    steuerDerZustellung (monat 2026 10) { beispielLieferung with paket := false } .jePaket [2] = 0 := by decide

/-- Der Steuerschuldner ist der Versandhändler, nicht der Empfänger (§ 4): Der Empfänger ist nie Steuerschuldner. -/
inductive Beteiligter where
  | versandhaendler
  | empfaenger
  | fiskalvertreter
  deriving DecidableEq, Repr

/-- § 4: Steuerschuldner ist der Versandhändler. Der Fiskalvertreter (§ 9) ist nur Bevollmächtigter. -/
def steuerschuldner : Beteiligter → Bool
  | .versandhaendler => true
  | _ => false

example : steuerschuldner .versandhaendler = true ∧ steuerschuldner .empfaenger = false ∧ steuerschuldner .fiskalvertreter = false := by decide

end AustrianLawLean.PakStG.Steuer
