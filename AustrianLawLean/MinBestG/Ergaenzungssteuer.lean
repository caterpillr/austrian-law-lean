import AustrianLawLean.Grundlagen.Datum
/-!
# Mindeststeuer: Anwendungsbereich, Effektivsteuersatz, Ergänzungssteuerbetrag und Substanzfreibetrag (MinBestG)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0.
Mindestbesteuerungsgesetz (MinBestG, Gesetzesnummer 20012474; nicht das Mineralölsteuergesetz, dessen Kürzel im Repo `MinStG`
ist) § 2 (`NOR40273514`), § 3 (`NOR40258635`), § 6 (`NOR40258638`), § 46 (`NOR40258678`), § 47 (`NOR40258679`), § 48
(`NOR40258680`), § 50 (`NOR40258682`), § 76 (`NOR40282495`), § 77 (`NOR40282496`, bis zur Änderung durch BGBl. I Nr. 129/2026 `NOR40258709`), § 84 (`NOR40282498`); Bundesabgabenordnung
§ 204 (`NOR40246305`). Eine künftige Fassung ist nicht kundgemacht: Die Gesetzesliste mit `--datum 2027-01-01` und
`--datum 2030-01-01` ist mit der heutigen Liste gleich (jede Bestimmung hat dieselbe Dokumentnummer).

Zitate:
* **§ 3 Abs 1 und 2 MinBestG:** „Der Mindeststeuer unterliegen in Österreich gelegene Geschäftseinheiten einer
  Unternehmensgruppe (§ 2 Z 3), wenn die jährlichen Umsatzerlöse gemäß den Konzernabschlüssen ihrer obersten Muttergesellschaft in
  mindestens zwei der vier vorangegangenen Geschäftsjahre mindestens 750 Millionen Euro (Umsatzgrenze) betragen. Für die Ermittlung
  der Umsatzgrenze sind auch Umsatzerlöse ausgenommener Einheiten (§ 4) zu berücksichtigen.“ „Sind eines oder mehrere der in Abs. 1
  genannten vier Geschäftsjahre länger oder kürzer als zwölf Monate, wird der in Abs. 1 genannte Schwellenwert für die
  Umsatzerlöse für jedes dieser Geschäftsjahre proportional angepasst.“
* **§ 2 Z 15 und 16 MinBestG:** „„Mindeststeuersatz“ bezeichnet einen Steuersatz von 15 %.“ „„Ergänzungssteuerbetrag“ bezeichnet den
  gemäß § 47 für ein Steuerhoheitsgebiet oder eine Geschäftseinheit berechneten Ergänzungssteuerbetrag.“
* **§ 6 Abs 1 und 2 MinBestG:** „Beträgt der Effektivsteuersatz (§ 46 Abs. 1) einer Unternehmensgruppe für die in Österreich
  gelegenen Geschäftseinheiten für ein Geschäftsjahr weniger als der Mindeststeuersatz, unterliegt die gemäß § 76 abgabepflichtige
  Geschäftseinheit der NES.“ „Die von der abgabepflichtigen Geschäftseinheit gemäß Abs. 1 zu entrichtende NES entspricht unabhängig
  von den Beteiligungsverhältnissen an den in Österreich gelegenen Geschäftseinheiten der Unternehmensgruppe dem gemäß § 47 für das
  betroffene Geschäftsjahr für Österreich berechneten Ergänzungssteuerbetrag.“
* **§ 46 Abs 1 MinBestG (Auszug):** „Der Effektivsteuersatz einer Unternehmensgruppe für ein Steuerhoheitsgebiet, in dem diese einen
  Mindeststeuer-Nettogewinn erzielt, wird für jedes Geschäftsjahr wie folgt ermittelt: Gesamtbetrag der angepassten erfassten Steuern
  der Geschäftseinheiten im Steuerhoheitsgebiet Mindeststeuer-Nettogewinn der Geschäftseinheiten im Steuerhoheitsgebiet“
* **§ 47 Abs 1 bis 4 MinBestG (Auszug):** „Liegt der Effektivsteuersatz der Unternehmensgruppe in einem Steuerhoheitsgebiet für ein
  Geschäftsjahr unter dem Mindeststeuersatz, ist für dieses Steuerhoheitsgebiet ein Ergänzungssteuerbetrag gemäß Abs. 4 zu
  ermitteln.“ „Der Ergänzungssteuersatz für ein Steuerhoheitsgebiet für ein Geschäftsjahr entspricht der positiven Differenz in
  Prozentpunkten zwischen dem Mindeststeuersatz (§ 3 Z 15) und dem Effektivsteuersatz gemäß § 46 Abs. 1.“ „Der Übergewinn des
  Steuerhoheitsgebiets für das Geschäftsjahr entspricht dem positiven Differenzbetrag zwischen dem Mindeststeuer-Nettogewinn für das
  Steuerhoheitsgebiet gemäß § 46 Abs. 2 und dem Substanzfreibetrag für das Steuerhoheitsgebiet gemäß § 48.“ „Der
  Ergänzungssteuerbetrag auf Steuerhoheitsgebietsebene für ein Geschäftsjahr wird wie folgt ermittelt: Ergänzungssteuersatz (Abs. 2) ×
  Übergewinn (Abs. 3) + zusätzlicher Ergänzungssteuerbetrag – NES-Beträge eines anderen Steuerhoheitsgebiets + nicht fristgerecht
  entrichtete NES-Beträge eines anderen Steuerhoheitsgebiets“ „NES-Beträge eines anderen Steuerhoheitsgebiets können den
  Ergänzungssteuerbetrag auf Steuerhoheitsgebietsebene bis auf maximal null reduzieren.“
* **§ 48 Abs 1 bis 3 MinBestG (Auszug):** „Bei der Ermittlung des Ergänzungssteuerbetrages in einem Steuerhoheitsgebiet gemäß § 47 ist
  ein Substanzfreibetrag für alle in diesem Steuerhoheitsgebiet gelegenen Geschäftseinheiten, ausgenommen die gemäß § 66 gesondert zu
  betrachtenden Investmenteinheiten, vom Mindeststeuer-Nettogewinn in diesem Steuerhoheitsgebiet abzuziehen.“ „Die Geltendmachung
  des Substanzfreibetrages kann für jedes Geschäftsjahr und für jedes Steuerhoheitsgebiet unterlassen werden.“ „Der Substanzfreibetrag
  beträgt für Geschäftsjahre, die ab dem Kalenderjahr 2033 beginnen: a) 5 % der berücksichtigungsfähigen Lohnkosten einer in einem
  Steuerhoheitsgebiet gelegenen Geschäftseinheit (Abs. 5) für berücksichtigungsfähige Beschäftigte (Abs. 4), die Tätigkeiten für die
  Unternehmensgruppe in diesem Steuerhoheitsgebiet ausüben und b) 5 % des Buchwerts (Abs. 7) der berücksichtigungsfähigen materiellen
  Vermögenswerte einer in einem Steuerhoheitsgebiet gelegenen Geschäftseinheit (Abs. 6).“ „Für Geschäftsjahre, die in den
  Kalenderjahren 2023 bis 2032 beginnen, sind abweichend von Z 1 die in der folgenden Tabelle angegebenen Prozentsätze anzusetzen:“
  Tabelle (Auszug): „2023 10,0 % 8,0 % 2024 9,8 % 7,8 % 2025 9,6 % 7,6 % 2026 9,4 % 7,4 % 2027 9,2 % 7,2 % 2028 9,0 % 7,0 % 2029 8,2 % 6,6 %
  2030 7,4 % 6,2 % 2031 6,6 % 5,8 % 2032 5,8 % 5,4 %“
* **§ 50 Abs 1 MinBestG:** „Abweichend von den §§ 46 bis 49 und 51 kann auf Antrag der für die in einem Steuerhoheitsgebiet gelegenen
  Geschäftseinheiten zu entrichtende Ergänzungssteuerbetrag für ein Geschäftsjahr mit null angesetzt werden, wenn für dieses
  Geschäftsjahr die folgenden Voraussetzungen erfüllt sind: 1. Die durchschnittlichen Mindeststeuer-Umsatzerlöse des Geschäftsjahres und
  der zwei vorangegangenen Geschäftsjahre aller in diesem Steuerhoheitsgebiet gelegenen Geschäftseinheiten betragen weniger als 10
  Millionen Euro und 2. der durchschnittliche Mindeststeuer-Nettogewinn (§ 46 Abs. 2) für das Geschäftsjahr und der zwei
  vorangegangenen Geschäftsjahre beträgt weniger als 1 Million Euro oder es liegt ein durchschnittlicher Mindeststeuer-Nettoverlust
  vor.“
* **§ 76 Abs 1 und 2 MinBestG (Auszug):** „Der Abgabenanspruch für die Mindeststeuer eines Geschäftsjahres entsteht mit Ablauf des
  Kalenderjahres, in dem das Geschäftsjahr endet.“ „Abgabepflichtige der Mindeststeuer, die im Wege der NES, der PES und der SES erhoben
  wird, ist: 1. Die von der obersten Muttergesellschaft beauftragte in Österreich gelegene Geschäftseinheit oder, 2. wenn keine in
  Österreich gelegene Geschäftseinheit im Sinne der Z 1 beauftragt wurde, die oberste in Österreich gelegene Geschäftseinheit (Abs. 3)
  oder, 3. wenn keine in Österreich gelegene Geschäftseinheit im Sinne der Z 1 beauftragt wurde und es keine oberste in Österreich
  gelegene Geschäftseinheit im Sinne der Z 2 gibt, die wirtschaftlich bedeutendste in Österreich gelegene Geschäftseinheit.“
* **§ 76 Abs 7 MinBestG:** „Jede in Österreich gelegene Geschäftseinheit haftet für die Mindeststeuer.“
* **§ 77 Abs 1 MinBestG (Auszug, Fassung BGBl. I Nr. 129/2026):** „Die Mindeststeuer wird am 15. Dezember des auf den Voranmeldungszeitraum
  (§ 76 Abs. 1) zweitfolgenden Kalenderjahres fällig;“ Nach § 84 erstmals auf Voranmeldungszeiträume ab 2026 anzuwenden; davor galt der
  31. Dezember.
* **§ 84 Abs 2 MinBestG:** „Die Bestimmungen dieses Bundesgesetzes sind auf Geschäftsjahre anzuwenden, die ab dem 31. Dezember 2023
  beginnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: beim VwGH, VfGH und BVwG die Suchworte ‚Mindestbesteuerungsgesetz‘ und ‚Ergänzungssteuer‘, jeweils ohne Treffer. Zum
Mindestbesteuerungsgesetz gibt es im RIS keine Rechtsprechung (Stand 8. Dezember 2026); die Auslegungsfragen sind ungeklärt.

## Befunde

* **Die Ergänzungssteuer füllt den Satz bis 15 % nur auf den Übergewinn auf (`null_wenn_frei`, `ergaenzung_monoton_uebergewinn`):** Der
  Ergänzungssteuerbetrag ist (15 % minus Effektivsteuersatz) mal Übergewinn; der Übergewinn ist der Nettogewinn nach
  Substanzfreibetrag. Deckt der Freibetrag den ganzen Nettogewinn, ist dieser Betrag null, auch bei einem Effektivsteuersatz von null; zusätzliche Beträge
  (§ 47 Abs 4) kommen aber hinzu.
* **Ein Verzicht auf den Substanzfreibetrag ist nie günstiger (`freibetrag_senkt_betrag`):** Der Betrag sinkt mit steigendem
  Freibetrag; der Freibetrag kann unterlassen werden (§ 48 Abs 2), das kostet nie weniger.
* **Die Sätze des Freibetrags sinken bis 2033 (`prozente_sinken`):** Die Sätze der Tabelle sinken von 10,0 % und 8,0 % (2023) auf 5,8 % und 5,4 %
  (2032) und ab 2033 gleichbleibend auf 5 % und 5 %; sie hängen vom Beginn des Geschäftsjahres ab, nicht vom Ende.
* **Bei einem Effektivsteuersatz ab 15 % keine Ergänzungssteuer (`ab_15_keine_ergaenzung`):** Genau 15 % genügen; § 6 Abs 1 und § 47
  Abs 1 verlangen „weniger als“ bzw. „unter“ dem Mindeststeuersatz. Lesart nach dem Wortlaut des § 47 Abs 1: Dann wird kein Betrag ermittelt, auch
  kein zusätzlicher Ergänzungssteuerbetrag nach § 49 (`Gebiet.zusaetzlich`) und keine nicht fristgerecht entrichtete NES (`nichtFristgerecht`);
  das Ergebnis `keineErgaenzungssteuer` sagt das, nicht „null Euro in jedem Fall“. § 49 Abs 2 und § 47 Abs 6 zeigen, dass die Formel des
  Abs 4 auch außerhalb von Abs 1 (kein Nettogewinn im laufenden Jahr) gilt; ob ein zusätzlicher Betrag bei einem Effektivsteuersatz ab 15 % anfällt,
  sagt das Gesetz nicht ausdrücklich (offen, Issue-Kandidat).
* **Der Umsatzgrenze genügen zwei von vier Jahren (`zwei_von_vier`):** Es zählen mindestens zwei der vier vorangegangenen
  Geschäftsjahre mit mindestens 750 Mio. Euro Umsatzerlösen; ein Geschäftsjahr mit nur zehn Monaten hat eine auf 10/12 gekürzte Grenze
  (625 Mio. Euro).
* **Verweisfehler im Gesetz (kein Einfluss auf das Ergebnis):** § 47 Abs 2 nennt den Mindeststeuersatz „(§ 3 Z 15)“, § 3 hat aber keine
  Ziffern; die Definition steht in § 2 Z 15 (so zitieren § 41 Abs 3, § 42 Abs 1, § 49 Abs 2 und 3, § 66 Abs 5 und § 80a Abs 6 richtig „§ 2 Z 15“).
  Der Satz ist 15 %.
* **Lesart zur Reihenfolge in § 47 Abs 4 (`betrag_reihenfolge`):** Die Formel lautet „Ergänzungssteuersatz (Abs. 2) × Übergewinn (Abs. 3) + zusätzlicher Ergänzungssteuerbetrag –
  NES-Beträge eines anderen Steuerhoheitsgebiets + nicht fristgerecht entrichtete NES-Beträge eines anderen Steuerhoheitsgebiets“, und
  die NES-Beträge anderer Gebiete „können den Ergänzungssteuerbetrag auf Steuerhoheitsgebietsebene bis auf maximal null reduzieren“. Das Modell rechnet (Satz × Übergewinn + zusätzlicher
  Betrag − NES eines anderen Gebiets, nicht unter null) + nicht fristgerecht entrichtete NES. Die andere Lesart (alles zusammen, dann erst
  Untergrenze null) ergibt bei hohen NES-Beträgen des anderen Gebiets weniger; das Gesetz sagt es nicht ausdrücklich.

**Annahmen:** Beträge in Cent. Der Mindeststeuer-Nettogewinn, die angepassten erfassten Steuern, die Lohnkosten und die Buchwerte sind
Eingaben für ein Steuerhoheitsgebiet (hier Österreich), schon ermittelt; es gibt hier keine vollständige Gewinnermittlung. Die angepassten
erfassten Steuern sind nicht negativ (ein negativer Betrag wird nach § 41 Abs 5 vorgetragen, nicht modelliert). Der Ergänzungssteuerbetrag
wird nach § 204 Abs 2 BAO kaufmännisch auf Cent gerundet. Der Mindeststeuer-Umsatz im Sinn des § 50 ist eine Eingabe.

## Nicht modelliert

* Die Gewinnermittlung (§§ 14 bis 36), die angepassten erfassten Steuern (§§ 37 bis 45, insbesondere latente Steuern und
  Verlustwahlrecht), der Fall ohne Mindeststeuer-Nettogewinn (§ 41: zusätzlicher Ergänzungssteuerbetrag; das Modell meldet
  `keinNettogewinn`), die Neuberechnung früherer Jahre (§ 49), die Zuordnung des Ergänzungssteuerbetrags auf Geschäftseinheiten
  (§ 47 Abs 5), PES und SES (§§ 7 bis 13: Steuer auf niedrig besteuerte Einheiten im Ausland), Safe-Harbour-Regeln (§§ 52 bis 57), Sondervorschriften für
  Umstrukturierungen, Joint Ventures, Investmenteinheiten (§§ 58 bis 68), im Minderheitseigentum stehende Geschäftseinheiten (§ 51),
  ausgenommene Einheiten (§ 4), Standort (§ 5), die Ermittlung der berücksichtigungsfähigen Lohnkosten und Vermögenswerte (§ 48 Abs 4
  bis 9), der Mindeststeuerbericht und die Fristen seiner Einreichung (§§ 69 bis 73), Wahlrechte (§ 74), Strafbestimmung (§ 75),
  Voranmeldung und Erhebung (§ 77 im Übrigen), Zuständigkeit, Währungsumrechnung (§ 79a), Übergangsbestimmungen
  (§§ 80 bis 82).
* Die MinBestG-Durchführungsverordnung (BGBl. II Nr. 332/2025, Gesetzesnummer 20013077) regelt die elektronische Übermittlung und das Ausfüllen
  des Mindeststeuerberichts (§§ 1 und 2), weitere Anbringen (§ 3) und Schlussbestimmungen (§ 4); sie enthält keine Berechnungsregel und ist
  nicht modelliert.
* Die nationale Ergänzungssteuer (NES) wird nur mit dem Betrag nach § 47 modelliert; ob die Steuer eines anderen Staates (andere
  NES-Beträge) anrechenbar ist, ist ein Parameter (`Gebiet.nesAnderes`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 46 bis 48, 50, 76, 77 MinBestG (Umsatzgrenze, Effektivsteuersatz, Ergänzungssteuerbetrag, Substanzfreibetrag mit Tabelle, De-minimis, Fälligkeit); Verweisfehler in § 47 Abs 2; Lesart zur Reihenfolge in § 47 Abs 4 | `ab_15_keine_ergaenzung`, `null_wenn_frei`, `freibetrag_senkt_betrag`, `verzicht_nie_guenstiger`, `betrag_reihenfolge`, `prozente_sinken`, `zwei_von_vier`

namespace AustrianLawLean.MinBestG.Ergaenzungssteuer

/-- § 204 Abs 1 und 2 BAO: kaufmännische Rundung eines Bruchs `z / n` auf ganze Einheiten: `(2 z + n) / (2 n)`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-! ## Anwendungsbereich (§ 3) -/

/-- § 3 Abs 1: 750 Millionen Euro Umsatzerlöse, in Cent. -/
def umsatzgrenze : Nat := 75000000000

/-- Ein Geschäftsjahr der obersten Muttergesellschaft für die Umsatzgrenze (§ 3 Abs 1 und 2). -/
structure Geschaeftsjahr where
  /-- Umsatzerlöse laut Konzernabschluss, in Cent. -/
  umsatz : Nat
  /-- Dauer des Geschäftsjahres in Monaten (zwölf oder, bei Rumpf- oder Langjahr, anders). -/
  monate : Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Die Umsatzerlöse des Geschäftsjahres betragen mindestens 750 Mio. Euro, die Grenze proportional zur Dauer
    angepasst (`umsatz / monate ≥ grenze / 12`, in Kreuzmultiplikation). -/
def grenzeErreicht (g : Geschaeftsjahr) : Bool := decide (umsatzgrenze * g.monate ≤ 12 * g.umsatz)

/-- § 3 Abs 1: Die Gruppe unterliegt der Mindeststeuer, wenn in mindestens zwei der (bis zu) vier vorangegangenen
    Geschäftsjahre die Umsatzgrenze erreicht ist. Die Liste soll höchstens diese vier Geschäftsjahre enthalten (Eingabe; die Funktion zählt alle). -/
def unterliegt (vorjahre : List Geschaeftsjahr) : Bool :=
  decide (2 ≤ (vorjahre.filter grenzeErreicht).length)

/-! ## Effektivsteuersatz und Ergänzungssteuerbetrag (§§ 46, 47) -/

/-- § 2 Z 15: der Mindeststeuersatz in Prozent. -/
def mindeststeuersatz : Nat := 15

/-- Die Angaben für ein Steuerhoheitsgebiet und ein Geschäftsjahr (§ 46, § 47, § 48). Alle Felder sind Eingaben. -/
structure Gebiet where
  /-- § 46 Abs 2: Mindeststeuer-Nettogewinn (negativ: Nettoverlust), in Cent. -/
  nettogewinn : Int
  /-- § 46 Abs 1: Gesamtbetrag der angepassten erfassten Steuern, in Cent (nicht negativ, Annahme). -/
  steuern : Nat
  /-- § 48: Substanzfreibetrag, in Cent (null, wenn auf die Geltendmachung verzichtet wird, § 48 Abs 2). -/
  freibetrag : Nat
  /-- § 47 Abs 4 Z 1 mit § 49: zusätzlicher Ergänzungssteuerbetrag, in Cent. -/
  zusaetzlich : Nat
  /-- § 47 Abs 4 Z 2: NES-Beträge eines anderen Steuerhoheitsgebiets, in Cent. -/
  nesAnderes : Nat
  /-- § 47 Abs 4 Z 3: nicht fristgerecht entrichtete NES-Beträge eines anderen Steuerhoheitsgebiets, in Cent. -/
  nichtFristgerecht : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 1, § 47 Abs 1: Es gibt einen Mindeststeuer-Nettogewinn und der Effektivsteuersatz liegt unter 15 %
    (`steuern / nettogewinn < 15 / 100`, in Kreuzmultiplikation). -/
def etrUnterMindest (g : Gebiet) : Bool :=
  decide (0 < g.nettogewinn) && decide (100 * (g.steuern : Int) < 15 * g.nettogewinn)

/-- § 47 Abs 3: der Übergewinn: Nettogewinn nach Substanzfreibetrag, nicht unter null. -/
def uebergewinn (g : Gebiet) : Nat := g.nettogewinn.toNat - g.freibetrag

/-- § 47 Abs 2 und 3: Ergänzungssteuersatz mal Übergewinn, `(15 % − Steuern / Nettogewinn) × Übergewinn`, auf Cent gerundet. Nur
    sinnvoll, wenn `etrUnterMindest`. -/
def basisbetrag (g : Gebiet) : Nat :=
  rundeKaufm ((15 * g.nettogewinn.toNat - 100 * g.steuern) * uebergewinn g) (100 * g.nettogewinn.toNat)

/-- Ausgang der Berechnung für ein Steuerhoheitsgebiet. -/
inductive Ergebnis where
  /-- Der Effektivsteuersatz liegt bei mindestens 15 %: kein Ergänzungssteuerbetrag. -/
  | keineErgaenzungssteuer
  /-- Der Ergänzungssteuerbetrag in Cent (null, wenn der Übergewinn null ist). -/
  | betrag (cent : Nat)
  /-- Kein Mindeststeuer-Nettogewinn: § 41 (zusätzlicher Ergänzungssteuerbetrag) ist nicht modelliert. -/
  | keinNettogewinn
  deriving DecidableEq, Repr

/-- § 47 Abs 4: Ergänzungssteuerbetrag auf Steuerhoheitsgebietsebene: `(Satz × Übergewinn + zusätzlicher Betrag − NES eines anderen
    Gebiets, nicht unter null) + nicht fristgerecht entrichtete NES` (Lesart, siehe Befunde). Das ist zugleich die NES nach § 6 Abs 2. -/
def ergebnis (g : Gebiet) : Ergebnis :=
  if g.nettogewinn ≤ 0 then .keinNettogewinn
  else if etrUnterMindest g then .betrag (((basisbetrag g + g.zusaetzlich) - g.nesAnderes) + g.nichtFristgerecht)
  else .keineErgaenzungssteuer

/-! ## Substanzfreibetrag (§ 48) -/

/-- § 48 Abs 3: die Sätze in Zehntelprozent (`94` sind 9,4 %) für berücksichtigungsfähige Lohnkosten und für berücksichtigungsfähige
    materielle Vermögenswerte je Kalenderjahr, in dem das Geschäftsjahr beginnt; vor 2023 `none`. -/
def prozente (beginnJahr : Nat) : Option (Nat × Nat) :=
  if beginnJahr < 2023 then none
  else if beginnJahr = 2023 then some (100, 80)
  else if beginnJahr = 2024 then some (98, 78)
  else if beginnJahr = 2025 then some (96, 76)
  else if beginnJahr = 2026 then some (94, 74)
  else if beginnJahr = 2027 then some (92, 72)
  else if beginnJahr = 2028 then some (90, 70)
  else if beginnJahr = 2029 then some (82, 66)
  else if beginnJahr = 2030 then some (74, 62)
  else if beginnJahr = 2031 then some (66, 58)
  else if beginnJahr = 2032 then some (58, 54)
  else some (50, 50)

/-- § 48 Abs 3: Substanzfreibetrag in Cent aus berücksichtigungsfähigen Lohnkosten und dem Buchwert der berücksichtigungsfähigen
    materiellen Vermögenswerte (beide schon nach § 48 Abs 4 bis 9 ermittelt), auf Cent gerundet; `none` vor 2023. -/
def substanzfreibetrag (beginnJahr lohn buchwert : Nat) : Option Nat :=
  (prozente beginnJahr).map (fun p => rundeKaufm (lohn * p.1 + buchwert * p.2) 1000)

/-! ## De-minimis (§ 50) -/

/-- Ein Geschäftsjahr für die De-minimis-Ausnahme: Mindeststeuer-Umsatzerlöse und Nettogewinn im Steuerhoheitsgebiet. -/
structure DeMinimisJahr where
  umsatz : Nat
  nettogewinn : Int
  deriving DecidableEq, Repr

/-- Summe der Umsatzerlöse einer Liste von Geschäftsjahren. -/
def umsatzSumme : List DeMinimisJahr → Nat
  | [] => 0
  | j :: r => j.umsatz + umsatzSumme r

/-- Summe der Nettogewinne einer Liste von Geschäftsjahren. -/
def gewinnSumme : List DeMinimisJahr → Int
  | [] => 0
  | j :: r => j.nettogewinn + gewinnSumme r

/-- § 50 Abs 1 und 2: Die Voraussetzungen der De-minimis-Ausnahme: Der Durchschnitt der (bis zu drei, Abs 2) Geschäftsjahre liegt bei
    den Umsatzerlösen unter 10 Mio. Euro und beim Nettogewinn unter 1 Mio. Euro (ein Verlust genügt). Durchschnitt `< Grenze` heißt
    Summe `< Anzahl × Grenze`. -/
def deMinimisErfuellt (jahre : List DeMinimisJahr) : Bool :=
  decide (0 < jahre.length) && decide (umsatzSumme jahre < jahre.length * 1000000000) &&
  decide (gewinnSumme jahre < (jahre.length : Int) * 100000000)

/-- § 50: Auf Antrag und bei erfüllten Voraussetzungen wird der Ergänzungssteuerbetrag mit null angesetzt; sonst gilt § 47. -/
def mitDeMinimis (antrag : Bool) (jahre : List DeMinimisJahr) (g : Gebiet) : Ergebnis :=
  if antrag && deMinimisErfuellt jahre then .betrag 0 else ergebnis g

/-! ## Entstehung, Fälligkeit und Abgabepflichtiger (§ 76, § 77) -/

/-- § 76 Abs 1: Der Abgabenanspruch entsteht mit Ablauf des Kalenderjahres, in dem das Geschäftsjahr endet. -/
def entstehungsjahr (endeJahr : Nat) : Nat := endeJahr

/-- § 77 Abs 1: Fällig im zweitfolgenden Kalenderjahr nach dem Voranmeldungszeitraum (dem Kalenderjahr, in dem das Geschäftsjahr
    endet). -/
def faelligJahr (endeJahr : Nat) : Nat := endeJahr + 2

/-- § 77 Abs 1 mit § 84: der Fälligkeitstag: für Voranmeldungszeiträume ab 2026 der 15. Dezember (BGBl. I Nr. 129/2026), davor der
    31. Dezember des zweitfolgenden Kalenderjahres. -/
def faelligTag (endeJahr : Nat) : Grundlagen.Datum := ⟨faelligJahr endeJahr, 12, if 2026 ≤ endeJahr then 15 else 31⟩

/-- § 76 Abs 2: Wer die Mindeststeuer als Abgabepflichtiger schuldet. -/
inductive Abgabepflichtiger where
  /-- Z 1: die von der obersten Muttergesellschaft beauftragte Geschäftseinheit. -/
  | beauftragte
  /-- Z 2: die oberste in Österreich gelegene Geschäftseinheit. -/
  | oberste
  /-- Z 3: die wirtschaftlich bedeutendste in Österreich gelegene Geschäftseinheit. -/
  | bedeutendste
  deriving DecidableEq, Repr

/-- § 76 Abs 2: die Reihenfolge Z 1, Z 2, Z 3. -/
def abgabepflichtiger (beauftragt hatOberste : Bool) : Abgabepflichtiger :=
  if beauftragt then .beauftragte else if hatOberste then .oberste else .bedeutendste

/-! ## Beispiele (jeder Ausgang) -/

/-- Eine Gruppe mit 100 Mio. Euro Nettogewinn in Österreich (10 000 000 000 Cent) und 10 Mio. Euro angepassten erfassten Steuern
    (Effektivsteuersatz 10 %), Substanzfreibetrag 20 Mio. Euro: Ergänzungssteuersatz 5 Prozentpunkte, Übergewinn 80 Mio. Euro,
    Ergänzungssteuerbetrag 4 Mio. Euro. -/
def beispiel : Gebiet := ⟨10000000000, 1000000000, 2000000000, 0, 0, 0⟩

example : ergebnis beispiel = .betrag 400000000 := by decide

/-- Alle drei Ausgänge: ab 15 % keine Ergänzungssteuer, ohne Nettogewinn nicht modelliert, mit Nettogewinn der Betrag. -/
example :
    ergebnis { beispiel with steuern := 1500000000 } = .keineErgaenzungssteuer ∧
    ergebnis { beispiel with steuern := 1499999999 } ≠ .keineErgaenzungssteuer ∧
    ergebnis { beispiel with nettogewinn := 0 } = .keinNettogewinn ∧
    ergebnis { beispiel with nettogewinn := -100 } = .keinNettogewinn := by
  decide

/-- Zusätzliche Beträge: ein zusätzlicher Ergänzungssteuerbetrag von 1 Mio. Euro erhöht, NES eines anderen Staats von 6 Mio. Euro
    senken den Betrag, aber nie unter null. -/
example :
    ergebnis { beispiel with zusaetzlich := 100000000 } = .betrag 500000000 ∧
    ergebnis { beispiel with nesAnderes := 600000000 } = .betrag 0 ∧
    ergebnis { beispiel with nesAnderes := 100000000 } = .betrag 300000000 := by
  decide

/-- Umsatzgrenze: zwei von vier Jahren mit 750 Mio. Euro genügen, eines nicht; ein Zehnmonatsjahr hat die Grenze 625 Mio. Euro. -/
example :
    unterliegt [⟨75000000000, 12⟩, ⟨75000000000, 12⟩, ⟨0, 12⟩, ⟨0, 12⟩] = true ∧
    unterliegt [⟨75000000000, 12⟩, ⟨74999999999, 12⟩, ⟨0, 12⟩, ⟨0, 12⟩] = false ∧
    grenzeErreicht ⟨62500000000, 10⟩ = true ∧ grenzeErreicht ⟨62499999999, 10⟩ = false := by
  decide

/-- Substanzfreibetrag 2026: 9,4 % von 100 Mio. Euro Lohnkosten und 7,4 % von 200 Mio. Euro Buchwert: 9,4 + 14,8 = 24,2 Mio. Euro;
    ab 2033 5 % und 5 %. -/
example :
    substanzfreibetrag 2026 10000000000 20000000000 = some 2420000000 ∧
    substanzfreibetrag 2033 10000000000 20000000000 = some 1500000000 ∧
    substanzfreibetrag 2022 10000000000 20000000000 = none := by
  decide

/-- De-minimis: Drei Jahre mit 9 Mio. Euro Umsatz und 0,9 Mio. Euro Gewinn erfüllen die Voraussetzungen; 10 Mio. Euro Umsatz im
    Durchschnitt nicht; ein Verlust genügt. Mit Antrag gilt null, ohne Antrag der Betrag nach § 47. -/
example :
    deMinimisErfuellt [⟨900000000, 90000000⟩, ⟨900000000, 90000000⟩, ⟨900000000, 90000000⟩] = true ∧
    deMinimisErfuellt [⟨1000000000, 0⟩, ⟨1000000000, 0⟩, ⟨1000000000, 0⟩] = false ∧
    deMinimisErfuellt [⟨900000000, -500⟩] = true ∧
    deMinimisErfuellt [] = false ∧
    mitDeMinimis true [⟨900000000, 90000000⟩] beispiel = .betrag 0 ∧
    mitDeMinimis false [⟨900000000, 90000000⟩] beispiel = .betrag 400000000 := by
  decide

/-- Fälligkeit und Abgabepflichtiger: Ein Geschäftsjahr, das 2025 endet, ist am 31. Dezember 2027 fällig, eines, das 2026 endet, am
    15. Dezember 2028. -/
example :
    faelligJahr 2025 = 2027 ∧ faelligTag 2025 = ⟨2027, 12, 31⟩ ∧ faelligTag 2026 = ⟨2028, 12, 15⟩ ∧ entstehungsjahr 2025 = 2025 ∧
    abgabepflichtiger true true = .beauftragte ∧ abgabepflichtiger false true = .oberste ∧
    abgabepflichtiger false false = .bedeutendste := by
  decide

/-! ## Sätze -/

/-- Hilfssatz: Die kaufmännische Rundung ist monoton im Zähler. -/
theorem rundeKaufm_monoton {z1 z2 : Nat} (n : Nat) (h : z1 ≤ z2) : rundeKaufm z1 n ≤ rundeKaufm z2 n := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Bei einem Effektivsteuersatz von mindestens 15 % fällt keine Ergänzungssteuer an (genau 15 % genügen). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ab_15_keine_ergaenzung (g : Gebiet) (h0 : 0 < g.nettogewinn)
    (h : 15 * g.nettogewinn ≤ 100 * (g.steuern : Int)) : ergebnis g = .keineErgaenzungssteuer := by
  have h1 : ¬ g.nettogewinn ≤ 0 := by omega
  have h2 : etrUnterMindest g = false := by
    simp only [etrUnterMindest, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    right; omega
  simp [ergebnis, h1, h2]

/-- Befund: Deckt der Substanzfreibetrag den ganzen Nettogewinn, ist der Übergewinn null und der Betrag null, auch wenn der
    Effektivsteuersatz null ist (ohne zusätzliche und andere Beträge). -/
theorem null_wenn_frei (g : Gebiet) (h : g.nettogewinn.toNat ≤ g.freibetrag) : basisbetrag g = 0 := by
  have : uebergewinn g = 0 := by unfold uebergewinn; omega
  unfold basisbetrag
  rw [this, Nat.mul_zero]
  unfold rundeKaufm
  rw [Nat.mul_zero, Nat.zero_add]
  by_cases hn : g.nettogewinn.toNat = 0
  · simp [hn]
  · exact Nat.div_eq_of_lt (by omega)

/-- Befund: Je höher der Substanzfreibetrag, desto niedriger oder gleich der Betrag aus Satz mal Übergewinn. Ein
    Verzicht auf den Freibetrag (null) ist also nie günstiger. -/
theorem freibetrag_senkt_betrag (g : Gebiet) {f1 f2 : Nat} (h : f1 ≤ f2) :
    basisbetrag { g with freibetrag := f2 } ≤ basisbetrag { g with freibetrag := f1 } := by
  unfold basisbetrag uebergewinn
  apply rundeKaufm_monoton
  apply Nat.mul_le_mul_left
  simp only
  omega

/-- Befund: Ohne den Freibetrag (Verzicht nach § 48 Abs 2) ist die Ergänzungssteuer nie niedriger als mit ihm. -/
theorem verzicht_nie_guenstiger (g : Gebiet) (f : Nat) :
    basisbetrag { g with freibetrag := f } ≤ basisbetrag { g with freibetrag := 0 } :=
  freibetrag_senkt_betrag g (Nat.zero_le f)

/-- Befund: Bei festem Satz (festen Steuern und festem Nettogewinn) wächst der Betrag aus Satz mal Übergewinn mit dem Übergewinn. -/
theorem ergaenzung_monoton_uebergewinn (g : Gebiet) {u1 u2 : Nat} (h : u1 ≤ u2) :
    rundeKaufm ((15 * g.nettogewinn.toNat - 100 * g.steuern) * u1) (100 * g.nettogewinn.toNat) ≤
    rundeKaufm ((15 * g.nettogewinn.toNat - 100 * g.steuern) * u2) (100 * g.nettogewinn.toNat) :=
  rundeKaufm_monoton _ (Nat.mul_le_mul_left _ h)

/-- Befund: Die NES eines anderen Staates mindert den Betrag aus Satz mal Übergewinn und zusätzlichem Betrag, aber nie unter null
    (§ 47 Abs 4 Z 2); der Ausgang ist ein Betrag, wenn Nettogewinn und Effektivsteuersatz unter 15 % vorliegen. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem betrag_reihenfolge (g : Gebiet) (h0 : 0 < g.nettogewinn) (h : etrUnterMindest g = true) :
    ergebnis g = .betrag (((basisbetrag g + g.zusaetzlich) - g.nesAnderes) + g.nichtFristgerecht) := by
  have h1 : ¬ g.nettogewinn ≤ 0 := by omega
  simp [ergebnis, h1, h]

/-- Befund: Die Sätze der Tabelle des § 48 Abs 3 Z 2 sinken von Jahr zu Jahr (schwach), 2023 bis 2033: kein Satz steigt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem prozente_sinken :
    (List.range 10).all (fun i =>
      match prozente (2023 + i), prozente (2024 + i) with
      | some a, some b => decide (b.1 ≤ a.1) && decide (b.2 ≤ a.2)
      | _, _ => false) = true := by
  decide

/-- Befund: Der Freibetrag hängt vom Beginn des Geschäftsjahres ab; vor 2023 gibt es keinen Satz (`none`), nicht null. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem vor_2023_kein_satz (j lohn buch : Nat) (h : j < 2023) : substanzfreibetrag j lohn buch = none := by
  simp [substanzfreibetrag, prozente, h]

/-- Befund: Zwei von vier Jahren genügen: Wer der Umsatzgrenze unterliegt, hat mindestens in zwei der angegebenen Jahre die
    Grenze erreicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem zwei_von_vier (vorjahre : List Geschaeftsjahr) (h : unterliegt vorjahre = true) :
    2 ≤ (vorjahre.filter grenzeErreicht).length := by
  unfold unterliegt at h
  simpa using h

end AustrianLawLean.MinBestG.Ergaenzungssteuer
