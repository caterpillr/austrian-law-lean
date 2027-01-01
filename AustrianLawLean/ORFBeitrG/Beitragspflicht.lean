import AustrianLawLean.KommStG.Kommunalsteuer

/-!
# ORF-Beitrag: Beitragspflicht, Höhe und Dauer (§§ 2, 3, 4, 6, 8 ORF-Beitrags-Gesetz 2024; § 31 Abs 19 ORF-G)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ORF-Beitrags-Gesetz 2024 (Gesetzesnummer
20012352): § 2 (`NOR40255568`), § 3 (`NOR40271872`), § 4 (`NOR40271873`, gilt 1. 1. 2025 bis 31. 12. 2027;
ab 1. 1. 2028 `NOR40271874`), § 6 (`NOR40255573`), § 8 (`NOR40271877`, ab 1. 1. 2028 `NOR40271879`).
ORF-Gesetz (Gesetzesnummer 10000785): § 31 (`NOR40277103`, ab 1. 1. 2027 `NOR40279759`).

Zitate:
* **§ 2 Z 1 ORFBeitrG:** „Hauptwohnsitz: jene Unterkunft, die gemäß § 1 Abs. 7 des Meldegesetzes 1991 –
  MeldeG, BGBl. Nr. 9/1992 im Zentralen Melderegister (ZMR) als Hauptwohnsitz eingetragen ist;“
* **§ 3 Abs 1 ORFBeitrG:** „Für jede im Inland gelegene Adresse, an der zumindest eine Person, die das 18.
  Lebensjahr vollendet hat, mit Hauptwohnsitz (§ 2 Z 1) im Zentralen Melderegister eingetragen ist, ist der
  ORF-Beitrag für jeden Kalendermonat zu entrichten.“
* **§ 3 Abs 2 ORFBeitrG:** „Beitragsschuldner ist die im Zentralen Melderegister mit Hauptwohnsitz
  eingetragene Person. Sind an einer Adresse mehrere Personen mit Hauptwohnsitz eingetragen, so sind diese
  Personen Gesamtschuldner im Sinne des § 6 der Bundesabgabenordnung (BAO), BGBl. Nr. 194/1961. Der
  ORF-Beitrag ist von den Gesamtschuldnern nur einmal zu entrichten.“
* **§ 3 Abs 3 ORFBeitrG:** „Beitragsschuldner, die aufgrund des Wiener Übereinkommens über diplomatische
  Beziehungen, BGBl. Nr. 66/1966, Vorrechte genießen, und die an derselben Adresse mit diesen im
  gemeinsamen Haushalt lebenden Personen, haben den ORF-Beitrag nicht zu entrichten.“
* **§ 3 Abs 4 ORFBeitrG:** „Eine Beitragspflicht nach Abs. 1 besteht nicht, wenn für die Adresse eine
  Beitragspflicht nach § 4 oder eine Befreiung von der betrieblichen Beitragspflicht besteht, sofern eine an
  dieser Adresse mit Hauptwohnsitz gemeldete Person die Betriebsstätte entweder selbst betreibt oder die an
  dieser Adresse mit Hauptwohnsitz gemeldeten Personen Unterkünfte dieser Betriebsstätte in Anspruch
  nehmen.“
* **§ 3 Abs 5 ORFBeitrG:** „Eine Beitragspflicht nach Abs. 1 besteht nicht, wenn an der Adresse eine
  Körperschaft öffentlichen Rechts eine Einrichtung betreibt, die kein Betrieb gewerblicher Art nach § 3
  Abs. 3 KommStG 1993 ist, sofern die an dieser Adresse mit Hauptwohnsitz gemeldeten Personen Unterkünfte
  der von der Körperschaft öffentlichen Rechts betriebenen Einrichtung in Anspruch nehmen.“
* **§ 3 Abs 6 ORFBeitrG:** „Eine Beitragspflicht nach Abs. 1 besteht nicht für Insassen von
  Justizanstalten.“
* **§ 4 Abs 1 bis 4 ORFBeitrG** (Fassung 1. 1. 2025 bis 31. 12. 2027): „(1) Jeder Unternehmer, der zumindest
  für eine Betriebsstätte nach dem KommStG 1993 im vorangegangenen Kalenderjahr Kommunalsteuer entrichten
  musste, hat den ORF-Beitrag für jeden Kalendermonat nach Maßgabe der Staffelung nach Abs. 3 zu entrichten.
  (2) Bemessungsgrundlage für die Staffelung nach Abs. 3 ist die Summe der Arbeitslöhne im Sinne des § 5
  KommStG 1993, die im vorangegangenen Kalenderjahr an Dienstnehmer im Sinne des § 2 KommStG 1993 der
  Betriebsstätten gewährt worden sind. (3) Die Höhe des zu leistenden ORF-Beitrags beträgt bei einer
  Bemessungsgrundlage 1. bis 1,6 Millionen Euro einen ORF-Beitrag; 2. bis 3 Millionen Euro zwei
  ORF-Beiträge; 3. bis 10 Millionen Euro sieben ORF-Beiträge; 4. bis 50 Millionen Euro zehn ORF-Beiträge;
  5. bis 90 Millionen Euro zwanzig ORF-Beiträge; 6. über 90 Millionen Euro fünfzig ORF-Beiträge. (4) Je
  Kalendermonat sind von einem Unternehmer maximal 100 ORF-Beiträge zu entrichten.“
* **§ 4 Abs 1 ORFBeitrG** (Fassung ab 1. 1. 2028, `NOR40271874`): „Jeder Unternehmer hat je Gemeinde, in der
  zumindest eine Betriebsstätte liegt, für die der Unternehmer nach dem KommStG 1993 im vorangegangenen
  Kalenderjahr Kommunalsteuer entrichten musste, den ORF-Beitrag für jeden Kalendermonat nach Maßgabe der
  Staffelung nach Abs. 3 zu entrichten.“ (Abs 2: Summe der Arbeitslöhne „der in der Gemeinde gelegenen
  Betriebsstätten“; Abs 3 und 4 gleich.)
* **§ 6 ORFBeitrG:** „Unternehmer sind von der Beitragspflicht im betrieblichen Bereich nach § 4 Abs. 1
  befreit, wenn diese im vorangegangenen Kalenderjahr von der Kommunalsteuer gemäß § 8 Z 2 KommStG 1993
  befreit waren.“
* **§ 8 Abs 1 und 2 ORFBeitrG:** „(1) Die Beitragspflicht im privaten Bereich beginnt am Ersten des
  Folgemonats, in dem der Hauptwohnsitz im Zentralen Melderegister angemeldet wurde und endet mit Ablauf des
  Monats, in dem der Hauptwohnsitz abgemeldet wurde. (2) Die Beitragspflicht im betrieblichen Bereich
  beginnt mit 1. Jänner des darauffolgenden Kalenderjahres, in dem zum ersten Mal für eine Betriebsstätte
  Kommunalsteuer zu entrichten war, und endet mit Ablauf des darauffolgenden Jahres, in dem zuletzt
  Kommunalsteuer zu entrichten war.“
* **§ 8 Abs 3 Satz 1 ORFBeitrG:** „Für das Kalenderjahr der ersten Betriebsstättengründung ist der
  ORF-Beitrag rückwirkend für das gesamte Kalenderjahr zu entrichten und gemeinsam mit dem ORF-Beitrag für
  das darauffolgende Jahr zu zahlen.“
* **§ 8 Abs 4 Satz 1 ORFBeitrG:** „Auf Anzeige des Beitragsschuldners endet die Beitragspflicht im
  betrieblichen Bereich abweichend von Abs. 2 mit Ablauf des Jahres, in dem die letzte Betriebsstätte
  aufgegeben wurde.“
* **§ 31 Abs 19 ORF-G (Auszug):** „In den Jahren 2024 bis 2029 darf vorbehaltlich der nachfolgenden
  Bestimmungen […] 2. die Höhe des ORF-Beitrags den Betrag von monatlich 15,3 Euro nicht übersteigen.“
* **§ 7 ORFBeitrG:** „Die Höhe des ORF-Beitrags wird nach dem in § 31 des ORF-Gesetzes (ORF-G), BGBl. Nr.
  379/1984, festgelegten Verfahren festgesetzt.“ (`NOR40255574`)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "ORF-Beitrags-Gesetz 2024 §3" --gericht Vwgh` (7 Treffer), beim VfGH 0 Treffer.
* VwGH 2. 9. 2026, Ra 2025/15/0009, RS 1 (ECLI:AT:VWGH:2026:RA2025150009.L01): »Der VwGH schließt sich den
  Ausführungen des VfGH im Erkenntnis vom 24. Juni 2025, E 4624/2024, an. Aus § 31 Abs. 19 ORF-G iVm Abs. 20
  bis 22 sowie den Erläuterungen zur Regierungsvorlage (RV 2082 BlgNR 27. GP, 20) ergibt sich, dass der
  Gesetzgeber den ORF-Beitrag für den Übergangszeitraum mit monatlich 15,30 € festlegen wollte.« Daher ist
  `beitragMonat` 15,30 Euro.
* VwGH 7. 10. 2025, Ra 2025/15/0014, RS 2 (ECLI:AT:VWGH:2025:RA2025150014.L02): »Der ORF-Beitrag ist ein
  monatlich bemessener Beitrag (§ 3 Abs. 1 ORF-Beitrags-Gesetz iVm § 31 Abs. 19 ORF-Gesetz […]), der jedoch
  grundsätzlich jährlich zu entrichten ist (§ 17 Abs. 4 ORF-Beitrags-Gesetz 2024).«
* VwGH 29. 9. 2026, Ra 2026/15/0018, RS 2 (ECLI:AT:VWGH:2026:RA2026150018.L02): »Die Beitragspflicht ist im
  ORF-Beitrags-Gesetz 2024 geregelt. Nach dem eindeutigen Wortlaut dieses Gesetzes ist die Beitragspflicht
  nicht davon abhängig, dass dem Beitragspflichtigen ein Beschwerderecht nach dem ORF-Gesetz zukommt.«

## Befunde

* **Einmal je Adresse (`einmal_je_adresse`):** Wie viele Personen an einer Adresse mit Hauptwohnsitz gemeldet
  sind, der Beitrag fällt höchstens einmal an (im Modell: nie mehr als `beitragMonat`).
* **Ohne Erwachsene keine Pflicht (`ohne_volljaehrige_keine_pflicht`):** Sind alle Hauptwohnsitzler
  minderjährig, besteht keine Beitragspflicht für die Adresse (§ 3 Abs 1).
* **Betriebsstätte verdrängt Privatpflicht (`betriebsstaette_verdraengt_privatpflicht`):** Besteht die
  Voraussetzung des § 3 Abs 4, fällt für die Adresse kein privater Beitrag an.
* **Zwei Fassungen der Staffelung (`fassungen_unterschiedlich`):** Zwei Gemeinden mit je 1,6 Millionen Euro
  Arbeitslöhnen kosten bis 31. 12. 2027 sieben Beiträge im Monat (Summe 3,2 Millionen, Stufe 3), ab 1. 1.
  2028 zwei (je Gemeinde einer); umgekehrt zahlt ein Unternehmer mit 60 Kleinstbetriebsstätten in 60 Gemeinden ab
  2028 sechzig Beiträge statt einem, wegen der Deckelung aber höchstens 100 (`deckel_100`).
* **Kommunalsteuer-Freibetrag zählte (`kein_beitrag_unter_freibetrag`, Vorjahre bis 2026):** Blieb jeder Monat unter dem
  Freibetrag des § 9 KommStG (Arbeitslöhne bis 1 095 Euro im Monat), musste keine Kommunalsteuer entrichtet
  werden, und § 4 greift nicht. Ab 2027 gibt es den Freibetrag nicht mehr: Wer 2027 Arbeitslöhne zahlt, muss
  Kommunalsteuer entrichten und fällt ab dem Beitragsjahr 2028 unter § 4.
* **Beginn am Ersten des Folgemonats (`anmeldemonat_frei`):** Im Monat der Anmeldung des Hauptwohnsitzes ist
  noch nichts zu zahlen; im Monat der Abmeldung noch voll.

**Annahmen:** (1) Monate werden als fortlaufende Zahl gezählt (Jahr mal 12 plus Monat), Jahre als ganze
Zahl. (2) Der Beitrag ist 15,30 Euro (Rechtssatz des VwGH, Übergangszeitraum 2024 bis 2029); die Höhe nach
dem Verfahren des § 31 ORF-G (Stiftungsrat, Genehmigung) ist Parameter. (3) Arbeitslöhne sind Cent je
Gemeinde und Jahr; ob Kommunalsteuer entrichtet werden musste, ergibt sich aus `KommStG.Kommunalsteuer.steuer`.

## Nicht modelliert

* Was „Adresse“ und „im Inland gelegen“ ist (Adressregister), die Eintragung im ZMR selbst
  (siehe `MeldeG/Meldepflicht`), Hauptwohnsitz nach § 1 Abs 7 MeldeG als Eingabe.
* Beitragsschuldner im Sinn von § 3 Abs 3 und 6, wenn der einzige Erwachsene Diplomat oder Insasse ist und
  Minderjährige an der Adresse gemeldet sind (der Wortlaut ist hier nicht eindeutig; im Modell zahlt dann
  niemand).
* Der betriebliche Beitrag im Gründungsjahr (§ 8 Abs 3 Satz 2 bis 4) und die Befreiung nach § 8 Z 2 KommStG
  (Parameter `befreit`), Prüfung der Kommunalsteuer (§ 14 Abs 5 und 6), Körperschaften öffentlichen Rechts
  (§ 3 Abs 5 nur als Schalter), Übergangsrecht (§ 21).
* Die Aufteilung des Abzugs nach § 9 KommStG auf mehrere Gemeinden (§ 10 KommStG) bei der Prüfung nach § 4 Abs 1.
* Die Festsetzung der Höhe durch den Stiftungsrat und die Genehmigung durch die Regulierungsbehörde (§ 31
  Abs 1 bis 10 ORF-G) sowie die Mittelgrenze von 710 bzw. 780 Millionen Euro (§ 31 Abs 19 Z 1, Abs 20 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 7, 8 ORFBeitrG, § 31 Abs 19 ORF-G, VwGH Ra 2025/15/0009, Ra 2025/15/0014 | `einmal_je_adresse`, `betriebsstaette_verdraengt_privatpflicht`, `fassungen_unterschiedlich`, `deckel_100`, `staffelung_monoton`

namespace AustrianLawLean.ORFBeitrG.Beitragspflicht

/-! ## Höhe -/

/-- § 31 Abs 19 Z 2 ORF-G: Höchstbetrag des ORF-Beitrags in den Jahren 2024 bis 2029, in Cent
    (monatlich 15,3 Euro). -/
def hoechstbetrag : Nat := 1530

/-- Der ORF-Beitrag je Kalendermonat in Cent: 15,30 Euro (§ 7 ORFBeitrG mit § 31 Abs 19 ORF-G; VwGH
    Ra 2025/15/0009, RS 1). Parameter für die Zeit nach 2029 oder eine Neufestlegung. -/
def beitragMonat : Nat := 1530

/-- Der Beitrag je Monat im Jahr `jahr`: 2026 und 2027 ist keine Änderung kundgemacht; für andere Jahre `none`. -/
def beitragMonatImJahr (jahr : Nat) : Option Nat :=
  if 2026 ≤ jahr ∧ jahr ≤ 2027 then some beitragMonat else none

/-- **Satz:** 2026 und 2027 derselbe Beitrag, nie über dem Höchstbetrag; davor und danach `none`. -/
theorem beitragMonatImJahr_grenzen :
    beitragMonatImJahr 2025 = none ∧ beitragMonatImJahr 2026 = some 1530 ∧ beitragMonatImJahr 2027 = some 1530 ∧
    beitragMonatImJahr 2028 = none ∧ (beitragMonatImJahr 2027).all (· ≤ hoechstbetrag) = true := by decide

/-- Befund: Der Beitrag liegt nicht über dem Höchstbetrag des § 31 Abs 19 Z 2 ORF-G. -/
theorem beitrag_im_hoechstbetrag : beitragMonat ≤ hoechstbetrag := by decide

/-! ## Privater Bereich (§ 3) -/

/-- Eine im ZMR an einer Adresse erfasste Person (§ 3 Abs 1 bis 3 und 6). -/
structure Person where
  /-- Vollendete Lebensjahre (§ 3 Abs 1: 18 Jahre). -/
  alter : Nat
  /-- Mit Hauptwohnsitz (§ 2 Z 1) im ZMR eingetragen. -/
  hauptwohnsitz : Bool := true
  /-- § 3 Abs 3: Vorrechte nach dem Wiener Übereinkommen oder im gemeinsamen Haushalt mit einer solchen
      Person lebend. -/
  diplomatisch : Bool := false
  /-- § 3 Abs 6: Insasse einer Justizanstalt. -/
  insasse : Bool := false
  deriving DecidableEq, Repr

/-- Eine Adresse mit den gemeldeten Personen (§ 3 Abs 1, 4 und 5). -/
structure Adresse where
  /-- Die dort im ZMR erfassten Personen. -/
  personen : List Person
  /-- § 3 Abs 1: im Inland gelegen. -/
  inland : Bool := true
  /-- § 3 Abs 4: Für die Adresse besteht Beitragspflicht nach § 4 oder Befreiung davon, und eine
      Hauptwohnsitzperson betreibt die Betriebsstätte oder nimmt Unterkünfte darin in Anspruch. -/
  betriebsstaetteAbs4 : Bool := false
  /-- § 3 Abs 5: Eine Körperschaft öffentlichen Rechts betreibt eine Einrichtung (kein Betrieb gewerblicher
      Art), deren Unterkünfte die Gemeldeten in Anspruch nehmen. -/
  koerperschaftAbs5 : Bool := false
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Person mit Hauptwohnsitz, die das 18. Lebensjahr vollendet hat. -/
def volljaehrigMitHauptwohnsitz (p : Person) : Bool := p.hauptwohnsitz && decide (18 ≤ p.alter)

/-- § 3 Abs 2, 3 und 6: Die Beitragsschuldner an der Adresse (Gesamtschuldner): Personen mit Hauptwohnsitz,
    ohne Diplomaten (Abs 3) und Insassen (Abs 6). -/
def schuldner (a : Adresse) : List Person :=
  a.personen.filter fun p => p.hauptwohnsitz && !p.diplomatisch && !p.insasse

/-- § 3 Abs 1, 4 und 5: Die Adresse ist beitragspflichtig im privaten Bereich. -/
def adresseBeitragspflichtig (a : Adresse) : Bool :=
  a.inland && a.personen.any volljaehrigMitHauptwohnsitz && !a.betriebsstaetteAbs4 && !a.koerperschaftAbs5

/-- Monatlicher privater Beitrag der Adresse in Cent: einmal je Adresse (§ 3 Abs 2 Satz 3), wenn die Adresse
    beitragspflichtig ist und es einen Beitragsschuldner gibt. -/
def privatMonat (a : Adresse) : Nat :=
  if adresseBeitragspflichtig a && !(schuldner a).isEmpty then beitragMonat else 0

/-- Befund: Egal wie viele Personen an der Adresse gemeldet sind, der Beitrag fällt höchstens einmal an
    (§ 3 Abs 2 Satz 3). -/
theorem einmal_je_adresse (a : Adresse) : privatMonat a ≤ beitragMonat := by
  unfold privatMonat
  split <;> simp

/-- Befund: Sind alle an der Adresse gemeldeten Personen unter 18, besteht keine Beitragspflicht (§ 3 Abs 1). -/
theorem ohne_volljaehrige_keine_pflicht (a : Adresse) (h : ∀ p ∈ a.personen, p.alter < 18) :
    privatMonat a = 0 := by
  have : a.personen.any volljaehrigMitHauptwohnsitz = false := by
    rw [List.any_eq_false]
    intro p hp
    have := h p hp
    simp [volljaehrigMitHauptwohnsitz]
    omega
  simp [privatMonat, adresseBeitragspflichtig, this]

/-- Befund: Bei einer Betriebsstätte nach § 3 Abs 4 fällt kein privater Beitrag an. -/
theorem betriebsstaette_verdraengt_privatpflicht (a : Adresse) (h : a.betriebsstaetteAbs4 = true) :
    privatMonat a = 0 := by
  simp [privatMonat, adresseBeitragspflichtig, h]

/-- Befund: Auch bei einer Einrichtung einer Körperschaft öffentlichen Rechts nach § 3 Abs 5 fällt kein
    privater Beitrag an. -/
theorem koerperschaft_verdraengt_privatpflicht (a : Adresse) (h : a.koerperschaftAbs5 = true) :
    privatMonat a = 0 := by
  simp [privatMonat, adresseBeitragspflichtig, h]

/-! ## Beginn und Ende im privaten Bereich (§ 8 Abs 1) -/

/-- § 8 Abs 1: Im Monat `m` (fortlaufend gezählt) ist zu zahlen, wenn der Hauptwohnsitz im Monat `an`
    angemeldet wurde (Beginn am Ersten des Folgemonats) und nicht vor `m` abgemeldet wurde; im Monat der
    Abmeldung `ab` ist noch zu zahlen (Ende mit Ablauf des Monats). -/
def zahltImMonat (an : Nat) (ab : Option Nat) (m : Nat) : Bool :=
  decide (an + 1 ≤ m) && (match ab with | none => true | some e => decide (m ≤ e))

/-- Befund: Im Monat der Anmeldung selbst ist noch nichts zu zahlen. -/
theorem anmeldemonat_frei (an : Nat) (ab : Option Nat) : zahltImMonat an ab an = false := by
  have h : ¬ (an + 1 ≤ an) := by omega
  simp [zahltImMonat, h]

/-- Befund: Im Monat der Abmeldung ist noch zu zahlen, wenn schon im Vormonat angemeldet war. -/
theorem abmeldemonat_voll (an e : Nat) (h : an + 1 ≤ e) : zahltImMonat an (some e) e = true := by
  simp [zahltImMonat, h]

/-- Anzahl der zu zahlenden Monate bei Anmeldung im Monat `an` und Abmeldung im Monat `ab`:
    Monate `an + 1` bis `ab`. -/
def anzahlMonate (an ab : Nat) : Nat := ab - an

/-- Befund: Wer im Jänner (Monat 1) einzieht und im Dezember (Monat 12) auszieht, zahlt elf Monate. -/
theorem elf_monate : anzahlMonate 1 12 = 11 := by decide

/-! ## Betrieblicher Bereich (§§ 4, 6, 8 Abs 2) -/

/-- Fassung des § 4: bis 31. 12. 2027 (BGBl. I Nr. 59/2025, ab 1. 1. 2025) bundesweite Summe; vorher und
    ab 1. 1. 2028 je Gemeinde (BGBl. I Nr. 112/2023). -/
inductive Fassung where
  /-- Fassung 1. 1. 2025 bis 31. 12. 2027: Summe der Arbeitslöhne aller Betriebsstätten. -/
  | bundesweit
  /-- Fassung der Stammfassung (2024) und ab 1. 1. 2028: je Gemeinde. -/
  | jeGemeinde
  deriving DecidableEq, Repr

/-- Die für ein Beitragsjahr geltende Fassung des § 4 (§ 22 Abs 4 Z 1 und 5 ORFBeitrG). -/
def fassungFuer (jahr : Nat) : Fassung :=
  if 2025 ≤ jahr ∧ jahr ≤ 2027 then .bundesweit else .jeGemeinde

/-- § 4 Abs 3: Anzahl der ORF-Beiträge je Kalendermonat für eine Bemessungsgrundlage (Arbeitslöhne des
    Vorjahres) in Cent. -/
def staffelung (b : Nat) : Nat :=
  if b ≤ 160000000 then 1
  else if b ≤ 300000000 then 2
  else if b ≤ 1000000000 then 7
  else if b ≤ 5000000000 then 10
  else if b ≤ 9000000000 then 20
  else 50

/-- § 4 Abs 4: Je Kalendermonat höchstens 100 Beiträge. -/
def hoechstzahl : Nat := 100

/-- § 4 Abs 1 bis 4 in beiden Fassungen: Anzahl der monatlichen ORF-Beiträge eines Unternehmers, der
    Kommunalsteuer entrichten musste und nicht nach § 6 befreit ist. `loehne` sind die Arbeitslöhne des
    Vorjahres in Cent je Gemeinde mit Betriebsstätte. Ohne Betriebsstätten oder bei Befreiung: 0. -/
def beitraege (f : Fassung) (loehne : List Nat) (befreit : Bool) : Nat :=
  if befreit || loehne.isEmpty then 0
  else
    min hoechstzahl
      (match f with
       | .bundesweit => staffelung loehne.sum
       | .jeGemeinde => (loehne.map staffelung).sum)

/-- Monatlicher betrieblicher Beitrag in Cent. -/
def betriebMonat (f : Fassung) (loehne : List Nat) (befreit : Bool) : Nat :=
  beitraege f loehne befreit * beitragMonat

/-- § 4 Abs 1: Musste der Unternehmer im Vorjahr Kommunalsteuer entrichten? Eingabe: die
    Bemessungsgrundlagen der zwölf Kalendermonate **des Unternehmens** (alle Betriebsstätten zusammen) in
    Cent, `jahr` das Kalenderjahr dieser Monate (das Vorjahr des Beitragsjahres). § 9 Satz 2 KommStG (Vorfassung bis
    2026) gab den Abzug „bei einem Unternehmen“, nicht je Betriebsstätte; ab 2027 gibt es ihn nicht mehr. Steuer fällt an,
    wenn in mindestens einem Monat die Kommunalsteuer nach § 9 KommStG größer als null ist. Die Aufteilung
    des Abzugs auf mehrere Gemeinden (§ 10 KommStG) ist nicht modelliert. -/
def musstKommunalsteuerEntrichten (jahr : Nat) (monate : List Nat) : Bool :=
  monate.any fun b => decide (0 < KommStG.Kommunalsteuer.steuer jahr b)

/-- Schon ein Cent Steuer genügt (3 % von 34 Cent, gerundet). -/
example : musstKommunalsteuerEntrichten 2027 [34] = true ∧ musstKommunalsteuerEntrichten 2027 [16] = false := by decide

/-- Befund: Die Staffelung wächst mit der Bemessungsgrundlage nie ab (§ 4 Abs 3). -/
theorem staffelung_monoton {a b : Nat} (h : a ≤ b) : staffelung a ≤ staffelung b := by
  unfold staffelung
  repeat' split
  all_goals omega

/-- Befund: Eine Staffelstufe ist höchstens 50 Beiträge (§ 4 Abs 3 Z 6). -/
theorem staffelung_hoechstens_50 (b : Nat) : staffelung b ≤ 50 := by
  unfold staffelung
  repeat' split
  all_goals omega

/-- Befund: In keiner Fassung sind es mehr als 100 Beiträge je Kalendermonat (§ 4 Abs 4). -/
theorem deckel_100 (f : Fassung) (loehne : List Nat) (befreit : Bool) :
    beitraege f loehne befreit ≤ 100 := by
  unfold beitraege
  split
  · omega
  · exact Nat.min_le_left _ _

/-- Befund: Wer nach § 6 befreit ist, zahlt keinen betrieblichen Beitrag. -/
theorem befreit_zahlt_nichts (f : Fassung) (loehne : List Nat) : beitraege f loehne true = 0 := by
  simp [beitraege]

/-- Befund: Die beiden Fassungen des § 4 rechnen verschieden. Zwei Gemeinden mit je 1,6 Millionen Euro
    Arbeitslöhnen: bundesweit Summe 3,2 Millionen (sieben Beiträge), je Gemeinde zwei Beiträge. Sechzig
    Gemeinden mit je 10 000 Euro: bundesweit ein Beitrag (Summe 600 000 Euro), je Gemeinde sechzig. -/
theorem fassungen_unterschiedlich :
    beitraege .bundesweit [160000000, 160000000] false = 7 ∧
    beitraege .jeGemeinde [160000000, 160000000] false = 2 ∧
    beitraege .bundesweit (List.replicate 60 1000000) false = 1 ∧
    beitraege .jeGemeinde (List.replicate 60 1000000) false = 60 ∧
    beitraege .jeGemeinde (List.replicate 150 1000000) false = 100 := by
  decide

/-- Befund (Vorjahre bis 2026): Bleibt jede Monatsgrundlage unter dem Freibetrag von 1 095 Euro (`steuer jahr b = 0`
    bis 1 095 Euro), musste keine Kommunalsteuer entrichtet werden, und § 4 greift nicht. -/
theorem kein_beitrag_unter_freibetrag (jahr : Nat) (hj : jahr < 2027) (monate : List Nat) (h : ∀ b ∈ monate, b ≤ 109500) :
    musstKommunalsteuerEntrichten jahr monate = false := by
  unfold musstKommunalsteuerEntrichten
  rw [List.any_eq_false]
  intro b hb
  have := KommStG.Kommunalsteuer.bis_1095_steuerfrei jahr b hj (h b hb)
  simp [this]

/-- Beispiel: Ein Monat mit 3 000 Euro Arbeitslöhnen führt zu Kommunalsteuer, und damit ist § 4 anwendbar. Ab 2027
    reichen schon 1 000 Euro Arbeitslöhne. -/
theorem beispiel_kommunalsteuer :
    musstKommunalsteuerEntrichten 2026 [100000, 300000] = true ∧
    musstKommunalsteuerEntrichten 2026 [100000, 109500] = false ∧
    musstKommunalsteuerEntrichten 2027 [100000] = true ∧ musstKommunalsteuerEntrichten 2027 [0] = false := by
  decide

/-- § 8 Abs 2 bis 4: Für das Beitragsjahr `j` ist zu zahlen, wenn Kommunalsteuer erstmals im Jahr `erst`
    und zuletzt im Jahr `letzt` zu entrichten war: Das Gründungsjahr wird rückwirkend mitgezahlt (Abs 3), die
    Pflicht endet mit Ablauf des Jahres nach `letzt` (Abs 2) oder, auf Anzeige, mit Ablauf des Jahres der
    Aufgabe der letzten Betriebsstätte `anzeige` (Abs 4). -/
def zahltImJahr (erst letzt : Nat) (anzeige : Option Nat) (j : Nat) : Bool :=
  decide (erst ≤ j) && decide (j ≤ (match anzeige with | none => letzt + 1 | some y => y))

/-- Befund: Bei zuletzt 2026 entrichteter Kommunalsteuer läuft die Pflicht ohne Anzeige noch für 2027; mit
    Anzeige der Aufgabe im Jahr 2026 endet sie mit 2026. -/
theorem anzeige_verkuerzt :
    zahltImJahr 2024 2026 none 2027 = true ∧ zahltImJahr 2024 2026 none 2028 = false ∧
    zahltImJahr 2024 2026 (some 2026) 2027 = false ∧ zahltImJahr 2024 2026 (some 2026) 2026 = true ∧
    zahltImJahr 2024 2026 none 2024 = true ∧ zahltImJahr 2024 2026 none 2023 = false := by
  decide

/-! ## Beispiele für die Nicht-Leerheit -/

/-- Zwei Erwachsene und ein Kind an einer Adresse: ein Beitrag. -/
theorem beispiel_familie :
    privatMonat { personen := [{ alter := 40 }, { alter := 38 }, { alter := 9 }] } = 1530 := by
  decide

/-- Nur ein Kind gemeldet: kein Beitrag; Betriebsstätte, Körperschaft und Ausland: kein Beitrag. -/
theorem beispiel_keine_pflicht :
    privatMonat { personen := [{ alter := 17 }] } = 0 ∧
    privatMonat { personen := [{ alter := 40 }], betriebsstaetteAbs4 := true } = 0 ∧
    privatMonat { personen := [{ alter := 40 }], koerperschaftAbs5 := true } = 0 ∧
    privatMonat { personen := [{ alter := 40 }], inland := false } = 0 ∧
    privatMonat { personen := [{ alter := 40, diplomatisch := true }] } = 0 ∧
    privatMonat { personen := [{ alter := 40, insasse := true }] } = 0 ∧
    privatMonat { personen := [{ alter := 40, hauptwohnsitz := false }] } = 0 := by
  decide

end AustrianLawLean.ORFBeitrG.Beitragspflicht
