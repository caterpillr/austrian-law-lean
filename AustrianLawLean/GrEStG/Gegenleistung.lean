import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: die Gegenleistung (GrEStG § 5)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 5 (`NOR12049301`). Der
Paragraf ist seit der Stammfassung unverändert; er gilt für Erwerbsvorgänge, die nach dem 30. Juni 1987 verwirklicht werden (§ 18 Abs 1,
`GrEStG/Uebergang`).

Zitate:
* **§ 5 Abs 1 Z 1 GrEStG:** „bei einem Kauf der Kaufpreis einschließlich der vom Käufer übernommenen sonstigen Leistungen und der dem
  Verkäufer vorbehaltenen Nutzungen,“
* **§ 5 Abs 1 Z 2 GrEStG:** „bei einem Tausch die Tauschleistung des anderen Vertragsteiles einschließlich einer vereinbarten zusätzlichen
  Leistung,“
* **§ 5 Abs 1 Z 6 GrEStG:** „bei der Abtretung des Übereignungsanspruches die Übernahme der Verpflichtung aus dem Rechtsgeschäft, das den
  Übereignungsanspruch begründet hat, einschließlich der besonderen Leistungen, zu denen sich der Übernehmer dem Abtretenden gegenüber
  verpflichtet (Leistungen, die der Abtretende dem Übernehmer gegenüber übernimmt, sind abzusetzen),“
* **§ 5 Abs 2 Z 2 GrEStG:** „Belastungen, die auf dem Grundstück ruhen, soweit sie auf den Erwerber kraft Gesetzes übergehen, ausgenommen
  dauernde Lasten.“
* **§ 5 Abs 4 GrEStG:** „Die Grunderwerbsteuer, die für den zu besteuernden Erwerbsvorgang zu entrichten ist, wird der Gegenleistung weder
  hinzugerechnet noch von ihr abgezogen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §5“ (325 Treffer, die neuesten 50 gelesen) und mit den Suchworten
Umsatzsteuer, dauernde Lasten und Meistbot.
* **VwGH 25. 6. 2025, Ra 2023/16/0007** (ECLI:AT:VWGH:2025:RA2023160007.L01): »Werden vom Erwerber im Hinblick auf den beabsichtigten
  Erwerbszustand des Grundstückes - beispielsweise als bebaut, freigemacht oder unbelastet - neben dem als Kaufpreis bezeichneten Betrag - an
  wen auch immer - weitere Leistungen erbracht, sind diese als Teil der Gegenleistung anzusehen«, wenn sie mit dem Grundstückserwerb in einer
  finalen Verknüpfung stehen (dort gekürzt wiedergegeben). Das trägt `drittleistung`.
* **VwGH 23. 4. 2025, Ra 2023/16/0081** (ECLI:AT:VWGH:2025:RA2023160081.L00, Beschluss, Text gelesen; Rechtssätze .L01 bis .L03): »Zur Gegenleistung gehört auch die Übernahme von Schulden
  durch den Erwerber, die sich im Vermögen des bisherigen Eigentümers zu dessen Gunsten auswirken«. L02: Pfandrechtlich sichergestellte
  Forderungen zählen »nur dann«, »wenn sich der Erwerber der Liegenschaft vertraglich verpflichtet hat, den bisherigen Eigentümer bezüglich
  der hypothekarisch sichergestellten Verpflichtungen schad- und klaglos zu halten«. L03: auch die Erfüllungsübernahme (§ 1404 ABGB) zählt.
  Eine befreiende Schuldübernahme (§ 1405 ABGB) zählt ebenso. Das trägt `uebernommeneHypothek`: maßgebend ist, ob der Erwerber die
  Verpflichtung übernimmt, nicht das Pfandrecht allein.
* **VwGH 17. 3. 2005, 2004/16/0278** (ECLI:AT:VWGH:2005:2004160278.X03): »bei Grundstückslieferungen gesondert in Rechnung gestellte
  Umsatzsteuerbeträge in die Bemessungsgrundlage einzubeziehen«. Das trägt das Feld `umsatzsteuer`.
* **VwGH 15. 3. 2001, 99/16/0312** (ECLI:AT:VWGH:2001:1999160312.X01): Dauernde Lasten sind solche, »mit deren Wegfall der Eigentümer in
  absehbarer Zeit nicht rechnen kann«.
* **VwGH 22. 10. 2015, Ro 2014/16/0021** (ECLI:AT:VWGH:2015:RO2014160021.J01): Die Realteilung kann grunderwerbsteuerrechtlich als
  wechselseitiger Tausch ideeller Miteigentumsanteile angesehen werden (dort in eigenen Worten: `GrEStG/Realteilung`).

## Befunde

* **Umsatzsteuer und übernommene Grunderwerbsteuer (`grest_umsatzsteuer_zaehlt`, `grest_uebernommene_grest_bleibt_draussen`):** Die
  gesondert verrechnete Umsatzsteuer erhöht die Gegenleistung; die vom Käufer übernommene Grunderwerbsteuer nicht.
* **Die Hypothek zählt nicht automatisch (`grest_hypothek_nur_bei_schadloshaltung`):** Das Pfandrecht allein macht die Forderung nicht zur
  Gegenleistung. Sie zählt, wenn der Erwerber die Schuld übernimmt (befreiend oder als Erfüllungsübernahme) oder die bisherige Eigentümerseite
  schad- und klaglos hält; ist das offen, liefert das Modell kein Ergebnis.

**Annahmen:** Alle Beträge in Cent. Die Höhe jeder Leistung (etwa der Kapitalwert vorbehaltener Nutzungen nach dem BewG, der gemeine Wert
einer Tauschleistung) ist Eingabe. Ob eine Leistung in finaler Verknüpfung mit dem Erwerb steht und ob eine Belastung dauernd ist, ist
Eingabe. Abzüge, die größer sind als die Summe, ergeben 0.

## Nicht modelliert

* Die Bewertung der Leistungen nach dem Bewertungsgesetz (etwa Renten, Wohnrechte).
* Die Bauherreneigenschaft selbst (VwGH Ra 2023/16/0007 L02, OGH RS0060940): Eingabe über `finaleVerknuepfung`.
* Die Schätzung einer nicht zu ermittelnden Gegenleistung (`Hoehe.nichtZuErmitteln`; § 7 Abs 1 Z 1 lit d rechnet `GrEStG/Tarif`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 GrEStG (Gegenleistung: Kauf, Tausch, Zuschlag, Übernahme, Abtretung, Enteignung; Hinzurechnungen) | `grest_umsatzsteuer_zaehlt`, `grest_uebernommene_grest_bleibt_draussen`, `grest_hypothek_nur_bei_schadloshaltung`

namespace AustrianLawLean.GrEStG.Gegenleistung

open AustrianLawLean.Grundlagen.Wertung

/-- Die Höhe der Gegenleistung im Sachverhalt. `nichtZuErmitteln` ist eine Feststellung (§ 7 Abs 1 Z 1 lit d), `offen` heißt, dass noch
    nicht beurteilt ist, was dazugehört; daraus folgt keine Steuer. -/
inductive Hoehe where
  | bekannt (cent : Nat)
  | nichtZuErmitteln
  | offen
  deriving DecidableEq, Repr

/-- Ein Ergebnis von `drittleistung` oder `uebernommeneHypothek` als Höhe: `none` ist noch nicht beurteilt, nie nicht zu ermitteln. -/
def Hoehe.ausBeurteilung : Option Nat → Hoehe
  | some b => .bekannt b
  | none => .offen

/-- § 5 Abs 1 Z 1: Kauf. Kaufpreis, die vom Käufer übernommenen sonstigen Leistungen (einschließlich der gesondert verrechneten
    Umsatzsteuer) und der Wert der dem Verkäufer vorbehaltenen Nutzungen. Was von den übernommenen Leistungen Grunderwerbsteuer ist, bleibt
    außer Ansatz (Abs 4). -/
structure Kauf where
  kaufpreis : Nat
  umsatzsteuer : Nat
  sonstigeLeistungen : Nat
  /-- Teil von `sonstigeLeistungen`, der Grunderwerbsteuer des Vorgangs ist. -/
  davonGrunderwerbsteuer : Nat
  vorbehalteneNutzungen : Nat
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und Abs 4: die Gegenleistung beim Kauf.
    @key 10004531/p5/abs1/satz1, 10004531/p5/abs1/z1, 10004531/p5/abs4 -/
def beimKauf (k : Kauf) : Nat :=
  k.kaufpreis + k.umsatzsteuer + (k.sonstigeLeistungen - k.davonGrunderwerbsteuer) + k.vorbehalteneNutzungen

/-- § 5 Abs 1 Z 2: Tausch: die Tauschleistung (ihr gemeiner Wert) samt vereinbarter zusätzlicher Leistung.
    @key 10004531/p5/abs1/z2 -/
def beimTausch (tauschleistung zusatzleistung : Nat) : Nat := tauschleistung + zusatzleistung

/-- § 5 Abs 1 Z 3: Leistung an Erfüllungs Statt: der Wert, zu dem sie angenommen wird (VwGH Ro 2015/16/0034: die Höhe der getilgten
    Forderung), samt einer Zuzahlung.
    @key 10004531/p5/abs1/z3 -/
def anErfuellungsStatt (annahmewert zuzahlung : Nat) : Nat := annahmewert + zuzahlung

/-- § 5 Abs 1 Z 4: Zuschlag im Zwangsversteigerungsverfahren. Erhält der Überbieter den Zuschlag, tritt das Überbot an die Stelle des
    Meistbots; die bestehen bleibenden Rechte und die Erhöhung bei einem Überbot kommen dazu.
    @key 10004531/p5/abs1/z4/satz1, 10004531/p5/abs1/z4/satz2 -/
def beimZuschlag (meistbot bestehenbleibendeRechte erhoehungBeiUeberbot : Nat) (ueberbotZugeschlagen : Option Nat) : Nat :=
  match ueberbotZugeschlagen with
  | some ueberbot => ueberbot + bestehenbleibendeRechte
  | none => meistbot + bestehenbleibendeRechte + erhoehungBeiUeberbot

/-- § 5 Abs 1 Z 5: Übernahme auf Grund eines Übernahmsanerbietens.
    @key 10004531/p5/abs1/z5 -/
def beiUebernahme (uebernahmspreis rechteOhneAnrechnung versteigerungskosten : Nat) : Nat :=
  uebernahmspreis + rechteOhneAnrechnung + versteigerungskosten

/-- § 5 Abs 1 Z 6: Abtretung des Übereignungsanspruchs: die übernommene Verpflichtung samt besonderen Leistungen an den Abtretenden,
    abzüglich der Leistungen des Abtretenden an den Übernehmer.
    @key 10004531/p5/abs1/z6 -/
def beiAbtretung (uebernommeneVerpflichtung besondereLeistungen leistungenDesAbtretenden : Nat) : Nat :=
  uebernommeneVerpflichtung + besondereLeistungen - leistungenDesAbtretenden

/-- § 5 Abs 1 Z 7: Enteignung oder freiwillige Veräußerung zur Vermeidung der Enteignung: die Entschädigung; die besondere Entschädigung für
    die Wertminderung nicht enteigneter Grundstücke derselben wirtschaftlichen Einheit gehört nicht dazu.
    @key 10004531/p5/abs1/z7/satz1, 10004531/p5/abs1/z7/satz2 -/
def beiEnteignung (entschaedigung davonWertminderungAndererGrundstuecke : Nat) : Nat :=
  entschaedigung - davonWertminderungAndererGrundstuecke

/-- § 5 Abs 2 Z 1 und 2: zusätzliche Leistungen an den Veräußerer und kraft Gesetzes übergehende Belastungen ohne die dauernden Lasten.
    @key 10004531/p5/abs2/satz1, 10004531/p5/abs2/z1, 10004531/p5/abs2/z2 -/
def zugehoerig (zusaetzlicheLeistungen gesetzlicheBelastungen davonDauerndeLasten : Nat) : Nat :=
  zusaetzlicheLeistungen + (gesetzlicheBelastungen - davonDauerndeLasten)

/-- § 5 Abs 3: Leistungen des Erwerbers an andere Personen dafür, dass sie auf den Erwerb verzichten (Z 1), und Leistungen eines Dritten an
    den Veräußerer dafür, dass er dem Erwerber das Grundstück überlässt (Z 2).
    @key 10004531/p5/abs3/satz1, 10004531/p5/abs3/z1, 10004531/p5/abs3/z2 -/
def hinzuzurechnen (verzichtsentgeltAnDritte leistungDritterAnVeraeusserer : Nat) : Nat :=
  verzichtsentgeltAnDritte + leistungDritterAnVeraeusserer

/-- VwGH Ra 2023/16/0007: eine weitere Leistung an wen auch immer gehört zur Gegenleistung, wenn sie mit dem Grundstückserwerb in finaler
    Verknüpfung steht; `none`: das ist noch nicht beurteilt und die Leistung nicht null. -/
def drittleistung (betrag : Nat) (finaleVerknuepfung : Wertung) : Option Nat :=
  if betrag = 0 then some 0
  else match finaleVerknuepfung with
    | .ja => some betrag
    | .nein => some 0
    | .offen => none

/-- VwGH Ra 2023/16/0081: eine pfandrechtlich sichergestellte Forderung zählt, wenn der Erwerber die Verpflichtung übernimmt: befreiende
    Schuldübernahme (§ 1405 ABGB), Erfüllungsübernahme (§ 1404 ABGB) oder Schad- und Klagloshaltung; das Pfandrecht allein genügt nicht.
    `none`: offen. -/
def uebernommeneHypothek (forderung : Nat) (verpflichtungUebernommen : Wertung) : Option Nat :=
  if forderung = 0 then some 0
  else match verpflichtungUebernommen with
    | .ja => some forderung
    | .nein => some 0
    | .offen => none

/-! ## Sätze -/

/-- Befund: Gesondert verrechnete Umsatzsteuer erhöht die Gegenleistung beim Kauf um genau ihren Betrag. -/
theorem grest_umsatzsteuer_zaehlt (k : Kauf) (u : Nat) :
    beimKauf { k with umsatzsteuer := u } = beimKauf { k with umsatzsteuer := 0 } + u := by
  simp [beimKauf]
  omega

/-- Befund (Abs 4): Übernimmt der Käufer die Grunderwerbsteuer, ändert sich die Gegenleistung nicht. -/
theorem grest_uebernommene_grest_bleibt_draussen (k : Kauf) (steuer : Nat) :
    beimKauf { k with sonstigeLeistungen := k.sonstigeLeistungen + steuer,
                      davonGrunderwerbsteuer := k.davonGrunderwerbsteuer + steuer } = beimKauf k := by
  simp only [beimKauf]
  omega

/-- Befund: Die Hypothek zählt genau dann, wenn die Verpflichtung übernommen wird; ohne Antwort kein Ergebnis. -/
theorem grest_hypothek_nur_bei_schadloshaltung (f : Nat) (h : 0 < f) :
    uebernommeneHypothek f .ja = some f ∧ uebernommeneHypothek f .nein = some 0 ∧ uebernommeneHypothek f .offen = none := by
  simp [uebernommeneHypothek, Nat.ne_of_gt h]

/-- Beispiele: Kauf um 300 000 Euro mit 10 000 Euro Ablöse an den Verkäufer und 5 000 Euro Wohnrecht; Abtretung: übernommene 200 000 Euro plus
    20 000 Euro Aufgeld, abzüglich 5 000 Euro Leistung des Abtretenden; beim Zuschlag an den Überbieter gilt das Überbot; bei der Enteignung
    fällt die Wertminderung heraus; dauernde Lasten zählen nicht. -/
theorem grest_gegenleistung_beispiele :
    beimKauf ⟨30000000, 0, 1000000, 0, 500000⟩ = 31500000 ∧
    beiAbtretung 20000000 2000000 500000 = 21500000 ∧
    beimZuschlag 10000000 1000000 200000 none = 11200000 ∧
    beimZuschlag 10000000 1000000 200000 (some 12000000) = 13000000 ∧
    beiEnteignung 5000000 800000 = 4200000 ∧ zugehoerig 100 900 300 = 700 ∧
    beimTausch 25000000 2000000 = 27000000 ∧ anErfuellungsStatt 100 20 = 120 ∧ beiUebernahme 100 20 3 = 123 ∧ hinzuzurechnen 5 7 = 12 ∧
    drittleistung 1000 .ja = some 1000 ∧ drittleistung 1000 .nein = some 0 ∧ drittleistung 1000 .offen = none ∧ drittleistung 0 .offen = some 0 ∧
    uebernommeneHypothek 0 .offen = some 0 ∧
    Hoehe.ausBeurteilung (some 7) = .bekannt 7 ∧ Hoehe.ausBeurteilung (drittleistung 1000 .offen) = .offen := by
  decide

end AustrianLawLean.GrEStG.Gegenleistung
