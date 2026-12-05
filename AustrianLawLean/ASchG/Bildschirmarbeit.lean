/-!
# Bildschirmarbeit: Arbeitsplatz, Pausen, Augenuntersuchung (§§ 67, 68 ASchG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 67 (`NOR40144429`), § 68 (`NOR40026465`). Künftige Fassungen: keine angekündigt (abgefragt mit
`--datum 2027-07-01`).

Zitate:
* **§ 67 Abs 2 ASchG:** „Arbeitgeber sind verpflichtet, Bildschirmarbeitsplätze ergonomisch zu
  gestalten. Es dürfen nur Bildschirmgeräte, Eingabe- oder Datenerfassungsvorrichtungen sowie
  Zusatzgeräte verwendet werden, die dem Stand der Technik und den ergonomischen Anforderungen
  entsprechen. Es sind geeignete Arbeitstische bzw. Arbeitsflächen und Sitzgelegenheiten zur Verfügung
  zu stellen.“
* **§ 67 Abs 4 ASchG:** „Auf tragbare Datenverarbeitungsgeräte ist Abs. 2 und 3 anzuwenden, wenn sie
  regelmäßig am Arbeitsplatz eingesetzt werden.“
* **§ 67 Abs 5 ASchG** (Eingang): „Bei den nachstehend angeführten Einrichtungen bzw. Geräten sind die
  nach der Art oder Zweckbestimmung der Einrichtung oder der Art der Arbeitsvorgänge erforderlichen
  Abweichungen von Abs. 2 und 3 zulässig: 1. Fahrer- und Bedienungsstände von Fahrzeugen und
  Maschinen, 2. Datenverarbeitungsanlagen an Bord eines Verkehrsmittels, 3. Datenverarbeitungsanlagen,
  die hauptsächlich zur Benutzung durch die Öffentlichkeit bestimmt sind, 4. Rechenmaschinen,
  Registrierkassen und Geräte mit einer kleinen Daten- oder Meßwertanzeigevorrichtung, die zur
  direkten Benutzung des Gerätes erforderlich ist, und 5. Display-Schreibmaschinen.“
* **§ 67 Abs 6 ASchG:** „Abs. 1, 2 mit Ausnahme des letzten Satzes und 4 gelten auch für die vom
  Arbeitgeber den Arbeitnehmern zur Erbringung von Arbeitsleistungen außerhalb der Arbeitsstätte zur
  Verfügung gestellten Bildschirmgeräte, Eingabe- oder Datenerfassungsvorrichtungen sowie
  Zusatzgeräte, Arbeitstische bzw. Arbeitsflächen und Sitzgelegenheiten.“
* **§ 68 Abs 3 ASchG:** „Bei Beschäftigung von Arbeitnehmern, die bei einem nicht unwesentlichen Teil
  ihrer normalen Arbeit ein Bildschirmgerät benutzen, gilt folgendes: 1. Die Arbeitgeber haben die
  Tätigkeit so zu organisieren, daß die tägliche Arbeit an Bildschirmgeräten regelmäßig durch Pausen
  oder durch andere Tätigkeiten unterbrochen wird, die die Belastung durch Bildschirmarbeit
  verringern. 2. Die Arbeitnehmer haben das Recht auf eine Untersuchung der Augen und des
  Sehvermögens, und zwar vor Aufnahme der Tätigkeit, sowie anschließend in regelmäßigen Abständen und
  weiters bei Auftreten von Sehbeschwerden, die auf die Bildschirmarbeit zurückgeführt werden können.
  3. Die Arbeitnehmer haben das Recht auf eine augenärztliche Untersuchung, wenn sich dies auf Grund
  der Ergebnisse der Untersuchung nach Z 2 als erforderlich erweist. 4. Den Arbeitnehmern sind
  spezielle Sehhilfen zur Verfügung zu stellen, wenn die Ergebnisse der Untersuchungen nach Z 2 und 3
  ergeben, daß diese notwendig sind.“
* **§ 68 Abs 4 ASchG:** „Maßnahmen nach Abs. 3 Z 2 bis 4 dürfen in keinem Fall zu einer finanziellen
  Mehrbelastung der Arbeitnehmer führen.“
* **§ 68 Abs 5 ASchG:** „Auf tragbare Datenverarbeitungsgeräte, die nicht regelmäßig am Arbeitsplatz
  eingesetzt werden, ist Abs. 2 nicht anzuwenden.“
* **§ 68 Abs 6 Satz 2 ASchG:** „Auf die in § 67 Abs. 5 angeführten Einrichtungen bzw. Geräte ist Abs. 2
  nur anzuwenden, soweit die Art oder Zweckbestimmung der Einrichtung oder die Art der Arbeitsvorgänge
  dem nicht entgegenstehen. Auf die in § 67 Abs. 5 Z 1 und 2 angeführten Fahrer- und Bedienungsstände
  von Fahrzeugen und Datenverarbeitungsanlagen an Bord eines Verkehrsmittels ist Abs. 3 Z 1 nur
  anzuwenden, soweit die Art oder Zweckbestimmung der Einrichtung oder die Art der Arbeitsvorgänge dem
  nicht entgegenstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §68" --gericht Vwgh` (4 Rechtssätze, VwGH 2011/11/0196 vom
24. 7. 2013). Sie betreffen die Frage, wann Arbeit am Bildschirm im Sinn des Nachtschwerarbeitsgesetzes
vorliegt (Telefonistin in einer Taxifunkzentrale); dazu Rechtssatz (ECLI:AT:VWGH:2013:2011110196.X01):
die „Arbeit mit dem Bildschirmgerät“ ist als Kommunikation mit dem Bildschirm über die
Dateneingabetastatur zu verstehen; eine reine Kontrolltätigkeit ist es nicht. Für § 68 Abs 3 ASchG
folgt daraus (**Analogie**, der Rechtssatz betrifft das NSchG), dass der Begriff „nicht
unwesentlichen Teil ihrer normalen Arbeit“ im Einzelfall festzustellen ist; er ist im Modell der
Parameter `nichtUnwesentlicherTeil`.

## Befunde

* **Alle Rechte hängen an einem Parameter (`ohne_bildschirmarbeit_keine_rechte`):** Die Rechte des
  § 68 Abs 3 (Untersuchung der Augen, augenärztliche Untersuchung, Sehhilfen, Pausen) hat nur, wer bei
  einem nicht unwesentlichen Teil der normalen Arbeit ein Bildschirmgerät benutzt.
* **Die Augenuntersuchung hat drei Anlässe (`augenuntersuchung_anlaesse`):** vor Aufnahme der Tätigkeit,
  anschließend regelmäßig und bei Sehbeschwerden, die auf die Bildschirmarbeit zurückgeführt werden
  können.
* **Keine Kosten für Arbeitnehmer (`kosten_nie_beim_arbeitnehmer`):** Untersuchung, augenärztliche
  Untersuchung und Sehhilfe dürfen nie zu einer finanziellen Mehrbelastung der Arbeitnehmer führen. Das
  Gesetz sagt nicht, wer sonst zahlt; im Modell trägt vereinfachend der Arbeitgeber den vollen Betrag
  (`kosten`), Kostenträger wie ein Sozialversicherungsträger sind nicht modelliert.
* **Homeoffice (`homeoffice_kein_tischanspruch`):** Für Bildschirmgeräte außerhalb der Arbeitsstätte
  gilt die Ergonomievorgabe, nicht aber die Pflicht, Arbeitstische und Sitzgelegenheiten zur Verfügung
  zu stellen (Abs 6 nimmt den letzten Satz des Abs 2 aus); was der Arbeitgeber zur Verfügung stellt,
  muss dem entsprechen.

**Annahmen:** Das Gesetz nennt keine Pausenlänge und keinen Abstand der regelmäßigen Untersuchungen;
das Modell prüft nur, ob ein Anspruch besteht (Ja oder Nein), nicht wann oder wie lange. Der Umkehrschluss
aus § 67 Abs 4, dass bei nicht regelmäßig am Arbeitsplatz eingesetzten tragbaren Geräten § 67 Abs 2 und 3
nicht gelten, steht im Wortlaut nur für § 68 Abs 2 ausdrücklich (§ 68 Abs 5).

## Nicht modelliert

* Die Inhalte der ergonomischen Anforderungen (Stand der Technik, § 67 Abs 3 Beleuchtung, Blendung,
  Platz) und der Software (§ 68 Abs 2), die Bildschirmarbeitsverordnung, der Abstand regelmäßiger
  Untersuchungen, Dauer und Lage der Pausen.
* Die Ermittlung und Beurteilung der Gefahren bei Bildschirmarbeit (§ 68 Abs 1), siehe
  `ASchG/Gefahrenermittlung`; die Anrechnung auf die Arbeitszeit (siehe `AZG/`).
* Die Strafe (§ 130 Abs 1 Z 25), siehe `ASchG/Strafbestimmungen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ASchG.Bildschirmarbeit

/-- Art des Geräts oder der Einrichtung für die Frage, wie weit § 67 Abs 2 und 3 gelten. -/
inductive Geraet where
  /-- Gewöhnlicher Bildschirmarbeitsplatz (§ 67 Abs 1). -/
  | arbeitsplatz
  /-- Tragbares Gerät, regelmäßig am Arbeitsplatz eingesetzt (§ 67 Abs 4). -/
  | tragbarRegelmaessig
  /-- Tragbares Gerät, nicht regelmäßig am Arbeitsplatz eingesetzt (§ 67 Abs 4, § 68 Abs 5). -/
  | tragbarGelegentlich
  /-- Einrichtung nach § 67 Abs 5 Z 1 bis 5 (Fahrerstand, Verkehrsmittel, öffentliche Anlage,
      Registrierkasse und ähnliche, Display-Schreibmaschine). -/
  | einrichtungAbs5
  deriving DecidableEq, Repr

/-- Wie weit gilt § 67 Abs 2 und 3 für das Gerät. -/
inductive Geltung where
  /-- Gilt voll. -/
  | voll
  /-- Gilt, aber die nach Art oder Zweckbestimmung erforderlichen Abweichungen sind zulässig
      (§ 67 Abs 5). -/
  | mitAbweichungen
  /-- Gilt nicht (Umkehrschluss aus § 67 Abs 4). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 67 Abs 1, 4 und 5: Geltung der Ergonomievorgaben (§ 67 Abs 2 und 3) für das Gerät. -/
def geltung : Geraet → Geltung
  | .arbeitsplatz => .voll
  | .tragbarRegelmaessig => .voll
  | .tragbarGelegentlich => .nichtAnwendbar
  | .einrichtungAbs5 => .mitAbweichungen

/-- Ort der Bildschirmarbeit. -/
inductive Ort where
  | arbeitsstaette
  | ausserhalbDerArbeitsstaette
  deriving DecidableEq, Repr

/-- § 67 Abs 2 letzter Satz und Abs 6: Der Arbeitgeber muss geeignete Arbeitstische und
    Sitzgelegenheiten zur Verfügung stellen, aber nur in der Arbeitsstätte. Außerhalb gilt Abs 2 mit
    Ausnahme dieses Satzes. -/
def tischPflicht : Ort → Bool
  | .arbeitsstaette => true
  | .ausserhalbDerArbeitsstaette => false

/-- § 67 Abs 2 Satz 1 und 2, Abs 6: Die Ergonomievorgabe für vom Arbeitgeber zur Verfügung gestellte
    Geräte gilt an beiden Orten. -/
def ergonomiePflicht (_ : Ort) : Bool := true

/-- Anlass einer Untersuchung der Augen und des Sehvermögens (§ 68 Abs 3 Z 2). -/
inductive Anlass where
  /-- Vor Aufnahme der Tätigkeit. -/
  | vorAufnahme
  /-- In regelmäßigen Abständen. -/
  | regelmaessig
  /-- Bei Sehbeschwerden, die auf die Bildschirmarbeit zurückgeführt werden können. -/
  | sehbeschwerden
  deriving DecidableEq, Repr

/-- § 68 Abs 3 Z 2: Recht auf Untersuchung der Augen und des Sehvermögens. Anlass `sehbeschwerden` nur
    mit `aufBildschirmarbeitZurueckzufuehren`. `nichtUnwesentlicherTeil`: Der Arbeitnehmer benutzt bei
    einem nicht unwesentlichen Teil seiner normalen Arbeit ein Bildschirmgerät. -/
def augenuntersuchungAnspruch (nichtUnwesentlicherTeil aufBildschirmarbeitZurueckzufuehren : Bool) :
    Anlass → Bool
  | .vorAufnahme => nichtUnwesentlicherTeil
  | .regelmaessig => nichtUnwesentlicherTeil
  | .sehbeschwerden => nichtUnwesentlicherTeil && aufBildschirmarbeitZurueckzufuehren

/-- § 68 Abs 3 Z 3: Recht auf augenärztliche Untersuchung, wenn die Untersuchung nach Z 2 sie als
    erforderlich erweist. -/
def augenarztAnspruch (nichtUnwesentlicherTeil ergebnisErfordertAugenarzt : Bool) : Bool :=
  nichtUnwesentlicherTeil && ergebnisErfordertAugenarzt

/-- § 68 Abs 3 Z 4: Anspruch auf spezielle Sehhilfen, wenn die Untersuchungen nach Z 2 und 3 ergeben,
    dass sie notwendig sind. -/
def sehhilfeAnspruch (nichtUnwesentlicherTeil ergebnisSagtNotwendig : Bool) : Bool :=
  nichtUnwesentlicherTeil && ergebnisSagtNotwendig

/-- § 68 Abs 3 Z 1: Die Organisation der Tätigkeit mit Pausen oder anderen Tätigkeiten ist
    Arbeitgeberpflicht, wenn ein nicht unwesentlicher Teil der normalen Arbeit am Bildschirm
    geleistet wird. -/
def pausenOrganisationPflicht (nichtUnwesentlicherTeil : Bool) : Bool := nichtUnwesentlicherTeil

/-- § 68 Abs 4: Aufteilung der Kosten von Maßnahmen nach Abs 3 Z 2 bis 4 (Cent): Arbeitgeber, Arbeitnehmer.
    Der Arbeitnehmer trägt nie etwas; der Rest wird hier vereinfachend dem Arbeitgeber zugerechnet (das
    Gesetz sagt nur, der Arbeitnehmer dürfe nicht mehr belastet werden). -/
def kosten (gesamt : Nat) : Nat × Nat := (gesamt, 0)

/-- Ohne nicht unwesentliche Bildschirmarbeit hat niemand diese Rechte aus § 68 Abs 3. -/
theorem ohne_bildschirmarbeit_keine_rechte (b e s : Bool) (an : Anlass) :
    augenuntersuchungAnspruch false b an = false ∧ augenarztAnspruch false e = false ∧
    sehhilfeAnspruch false s = false ∧ pausenOrganisationPflicht false = false := by
  cases an <;> simp [augenuntersuchungAnspruch, augenarztAnspruch, sehhilfeAnspruch,
    pausenOrganisationPflicht]

/-- Wer nicht unwesentlich am Bildschirm arbeitet, hat Anspruch auf Untersuchung vor Aufnahme und
    regelmäßig; bei Sehbeschwerden nur, wenn sie auf die Bildschirmarbeit zurückzuführen sind. -/
theorem augenuntersuchung_anlaesse :
    augenuntersuchungAnspruch true false .vorAufnahme = true ∧
    augenuntersuchungAnspruch true false .regelmaessig = true ∧
    augenuntersuchungAnspruch true true .sehbeschwerden = true ∧
    augenuntersuchungAnspruch true false .sehbeschwerden = false := by
  decide

/-- § 68 Abs 4: Der Arbeitnehmer trägt nie Kosten, der Arbeitgeber den vollen Betrag. -/
theorem kosten_nie_beim_arbeitnehmer (gesamt : Nat) :
    (kosten gesamt).2 = 0 ∧ (kosten gesamt).1 + (kosten gesamt).2 = gesamt := by
  simp [kosten]

/-- § 67 Abs 6: Außerhalb der Arbeitsstätte kein Anspruch auf Arbeitstisch und Sitzgelegenheit, die
    Ergonomiepflicht für zur Verfügung gestellte Geräte aber auch dort. -/
theorem homeoffice_kein_tischanspruch :
    tischPflicht .ausserhalbDerArbeitsstaette = false ∧
    tischPflicht .arbeitsstaette = true ∧
    ergonomiePflicht .ausserhalbDerArbeitsstaette = true := by
  decide

/-- Beispiele: jeder Ausgang jeder Entscheidung. -/
example :
    geltung .arbeitsplatz = .voll ∧ geltung .tragbarRegelmaessig = .voll ∧
    geltung .tragbarGelegentlich = .nichtAnwendbar ∧ geltung .einrichtungAbs5 = .mitAbweichungen ∧
    augenarztAnspruch true true = true ∧ augenarztAnspruch true false = false ∧
    sehhilfeAnspruch true true = true ∧ sehhilfeAnspruch true false = false ∧
    pausenOrganisationPflicht true = true := by
  decide

end AustrianLawLean.ASchG.Bildschirmarbeit
