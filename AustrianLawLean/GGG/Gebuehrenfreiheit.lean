import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gebührenfreiheit: Verfahrenshilfe, persönliche und sachliche Befreiungen (Art. 1 §§ 8 bis 10, 12 und 13 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 8 (`NOR40243691`), Art. 1 § 9 (`NOR40243692`), Art. 1 § 10 (`NOR40243693`), Art. 1 § 12 (`NOR40243694`), Art. 1 § 13 (`NOR40023411`). Übergang: Art. VI Z 74 und 76.

Zitate:
* **Art. 1 § 8 GGG:**
  * Art 1 § 8 Abs 1: „Die Bestimmungen über die Verfahrenshilfe im Zivilprozeß (§§ 63 bis 73 ZPO) sind hinsichtlich der Gebührenfreiheit auch außerhalb des Zivilprozesses in allen anderen Verfahrensarten einschließlich im Strafverfahren auf Grund von Privatanklagen sinngemäß anzuwenden.“
  * Art 1 § 8 Abs 2: „Die Gebührenfreiheit erstreckt sich nicht auf die Gebühren für bücherliche Eintragungen nach Tarifpost 9 lit. b, für Auszüge und Abfragen nach Tarifpost 9 lit. d und e oder nach Tarifpost 10 III und IV, für Abfragen nach Tarifpost 14 Z 17 sowie für Abschriften oder Ausdrucke nach Tarifpost 15 lit. a.“
* **Art. 1 § 9 GGG:**
  * Art 1 § 9 Abs 1 Satz 1: „Wird die Verfahrenshilfe bewilligt, so tritt die Gebührenfreiheit mit dem Tag ein, an dem sie beantragt worden ist; sie erstreckt sich nur auf Schriften und Amtshandlungen, deren Gebührenpflicht zu diesem Zeitpunkt oder erst später entsteht (§ 2), soweit gesetzlich nichts anderes angeordnet ist.“
  * Art 1 § 9 Abs 1 Satz 2: „Verfahrenshilfe zur einstweiligen Befreiung von der Entrichtung der Pauschalgebühr für den Kinderbeistand (Tarifpost 12 lit. h) sowie für den Besuchsmittler (Tarifpost 12 lit. i) kann wirksam noch bis zur rechtskräftigen Vorschreibung beantragt werden.“
  * Art 1 § 9 Abs 1 Satz 3: „Wird einer Partei die Verfahrenshilfe auf Grund eines Antrages bewilligt, den sie anläßlich ihrer ersten Verfahrenshandlung gestellt hat, so erstreckt sich die Gebührenfreiheit auch auf das vorangegangene Verfahren.“
  * Art 1 § 9 Abs 2 Satz 1: „Die Gebührenfreiheit auf Grund der Verfahrenshilfe gilt nur für das Verfahren, für das sie bewilligt wurde, einschließlich des Rechtsmittelverfahrens und des Exekutionsverfahrens, solange keine Änderung an der Gewährung der Verfahrenshilfe eintritt.“
  * Art 1 § 9 Abs 2 Satz 2: „Die Gebührenfreiheit im Exekutionsverfahren gilt auch für die sich im Laufe und aus Anlass des Exekutionsverfahrens ergebenden Streitigkeiten.“
* **Art. 1 § 10 GGG:**
  * Art 1 § 10 Abs 1 Satz 1: „Soweit Staatsverträge nicht entgegenstehen, sind in gesetzlichen Vorschriften vorgesehene persönliche Befreiungen von den Gerichts- und Justizverwaltungsgebühren unwirksam.“
  * Art 1 § 10 Abs 1 Satz 2: „Ausgenommen hievon sind die Befreiungen von den Gerichts- und Justizverwaltungsgebühren nach § 45 Bundesimmobiliengesetz, § 12 Abs. 2 Bundesforstegesetz 1996 und § 44 Abs. 4 ORF-Gesetz sowie die sich aus § 10 Bundesstatistikgesetz 2000 ergebende Gebührenbefreiung der Organe der Bundesstatistik für die Einsicht in die Register sowie die Abfrage und Datenübermittlung daraus.“
  * Art 1 § 10 Abs 2: „Nach Abs. 1 weiterhin bestehende Gebührenbefreiungen treten nur ein, wenn sie in der Eingabe, bei Aufnahme des Protokolls oder Vornahme einer sonstigen Amtshandlung unter Hinweis auf die gesetzliche Grundlage in Anspruch genommen werden.“
  * Art 1 § 10 Abs 3 Satz 1: „Von der Zahlung der Gerichts- und Justizverwaltungsgebühren sind befreit:“
  * Art 1 § 10 Abs 3 Z 1: „der Bund, soweit die Zahlung einer haushaltsführenden Stelle obliegen würde, die dem Wirkungsbereich des Bundesministers für Verfassung, Reformen, Deregulierung und Justiz als haushaltsleitenden Organ zugeordnet ist;“
  * Art 1 § 10 Abs 3 Z 2: „die Gerichtskommissäre, soweit sie Amtshandlungen nach § 1 Abs. 1 Gerichtskommissärsgesetz zu besorgen haben;“
  * Art 1 § 10 Abs 3 Z 3: „die Sicherheitsbehörden und -dienststellen im Rahmen der Erfüllung ihrer kriminal- und sicherheitspolizeilichen Aufgaben;“
  * Art 1 § 10 Abs 3 Z 4: „die Justizbetreuungsagentur;“
  * Art 1 § 10 Abs 3 Z 5: „die Europäische Staatsanwaltschaft.“
* **Art. 1 § 12 GGG:**
  * Art 1 § 12 Abs 1: „Die persönliche Gebührenfreiheit (§§ 8 und 10) kommt nur der Partei, der sie durch Bewilligung der Verfahrenshilfe oder durch das Gesetz gewährt wird, und ihrem Bevollmächtigten sowie ihrem gesetzlichen Vertreter zu und geht auf die Rechtsnachfolger nicht über.“
  * Art 1 § 12 Abs 2 Satz 1: „Wird eine gebührenpflichtige Eingabe gemeinschaftlich von einer oder mehreren gebührenpflichtigen und gebührenbefreiten Personen eingebracht, so hat die gebührenpflichtige Partei den vollen Gebührenbetrag zu entrichten.“
  * Art 1 § 12 Abs 2 Satz 2: „Das Gleiche gilt für Kopien oder Ausdrucke, Auszüge, Amtsbestätigungen, Registerauskünfte und für Beglaubigungen, die auf gemeinsames Ansuchen gebührenpflichtiger und gebührenbefreiter Personen ausgefertigt werden, weiters für die Gebühren für sonstige Amtshandlungen, an denen gebührenpflichtige und gebührenbefreite Parteien teilnehmen, sofern die Amtshandlung durch gemeinschaftliches Ansuchen dieser Parteien veranlasst wurde oder sie zur ungeteilten Hand zahlungspflichtig sind (§ 7 Abs. 4).“
* **Art. 1 § 13 GGG:**
  * Art 1 § 13 Abs 1 Satz 1: „Soweit Staatsverträge nicht entgegenstehen, sind in gesetzlichen Vorschriften ohne Beziehung auf bestimmte Personen aus sachlichen Gründen gewährte Befreiungen von den Gerichts- und Justizverwaltungsgebühren unwirksam.“
  * Art 1 § 13 Abs 1 Satz 2: „Ausgenommen hievon sind die Befreiungen von den Gerichts- und Justizverwaltungsgebühren nach § 15 Abs. 3 Agrarverfahrensgesetz, dem Arbeits- und Sozialgerichtsgesetz, dem Neugründungs-Förderungsgesetz, dem 1. Euro-Justiz-Begleitgesetz, dem Euro-Genossenschaftsbegleitgesetz und Art. 34 § 1 Budgetbegleitgesetz 2001.“
  * Art 1 § 13 Abs 2: „Nach Abs. 1 weiterhin bestehende Gebührenbefreiungen erstrecken sich auf alle am Verfahren beteiligten Personen, deren gesetzliche Vertreter und Bevollmächtigte; sie treten aber nur ein, wenn sie in der Eingabe, bei Aufnahme des Protokolls oder Vornahme einer sonstigen Amtshandlung unter Hinweis auf die gesetzliche Grundlage in Anspruch genommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 9 27, § 10 46, § 13 27 (VwGH).
* **VwGH 2011/16/0112**: Nur die rechtskräftig bewilligte Verfahrenshilfe wirkt, zurück auf den Antragstag; wird die Bewilligung im Rechtsmittel abgewiesen, entfällt sie rückwirkend.
* **VwGH 2011/16/0146**: Die Behörde ist an die Entscheidung des Gerichts gebunden, ein offener Antrag hindert die Vorschreibung nicht (daher `nichtFrei` für `offen`).
* **VwGH 2006/16/0021**: Bindung der Kostenbeamten an die Bewilligung.
* **VwGH Ro 2018/16/0017** und **2013/16/0100**: Staatsvertragsvorbehalt nur für die genannte materielle Befreiung; kein allgemeines Weitergelten aufgehobener Befreiungen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 10 Abs 2 verlangt, die Befreiung nach Abs 1 in Anspruch zu nehmen, Abs 3 nennt Befreite ohne diese Bedingung; das Modell trennt beide (`ggg10_befreiungen`).
* Ob eine versäumte Inanspruchnahme nachgeholt werden kann, sagt das Gesetz nicht (es verlangt Eingabe, Protokoll oder Amtshandlung); Rechtsprechung dazu wurde nicht gefunden.

## Befunde

* **Verfahrenshilfe befreit erst ab dem Antragstag**, außer man beantragt sie mit dem ersten Schritt im Verfahren (`ggg9_ab_antragstag`).
* **Für die Gebühr für Kinderbeistand oder Besuchsmittler kann man sie noch beantragen, bis die Vorschreibung rechtskräftig ist** (`ggg9_beistand_frei`).

**Annahmen:** Ob die Verfahrenshilfe bewilligt ist, ob eine Änderung eingetreten ist und ob eine Befreiung mit Grundlage beansprucht wurde, sind Eingaben. Die Bewilligung kann auch nur einen Teil erfassen (§ 64 ZPO); `freiheitAusVerfahrenshilfe` und `freiNachVerfahrenshilfe` nehmen an, dass sie die Befreiung von den Gerichtsgebühren (§ 64 Abs 1 Z 1 lit a ZPO) umfasst.

## Nicht modelliert

* Die Voraussetzungen der Verfahrenshilfe (ZPO), die einzelnen Staatsverträge, die Fassungen vor dem 1. Mai 2022 (§§ 8, 9, 12; § 10 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8–10, 12, 13 GGG, VwGH 2011/16/0112 | `ggg9_ab_antragstag`, `ggg12_wirkung`

namespace AustrianLawLean.GGG.Gebuehrenfreiheit

open AustrianLawLean.Grundlagen (Datum)

/-- §§ 8, 9, 10 und 12 werden ab diesem Stand gelesen. Art VI Z 74 nennt nur § 8 Abs 2, § 9 Abs 1, § 10 Abs 2 und § 12 Abs 2 in
    der Fassung BGBl. I Nr. 61/2022 (anzuwenden auf Gebührenpflichten nach dem 30. April 2022); für die übrigen Absätze ist der Stand
    hier nur der vorsichtige (§ 10 Abs 3 seit 29. Mai 2021). -/
def lesestand : Datum := ⟨2022, 5, 1⟩
def lesestand10Abs3 : Datum := ⟨2021, 5, 29⟩
def lesestand13 : Datum := ⟨2002, 1, 1⟩

inductive Freiheit where
  | frei
  | nichtFrei
  | nichtGeregelt
  deriving DecidableEq, Repr

inductive Verfahren where
  | zivilprozess
  | exekution
  | ausserStreit
  | privatanklage
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Die §§ 63 bis 73 ZPO gelten hinsichtlich der Gebührenfreiheit in allen anderen Verfahrensarten sinngemäß; die
    Voraussetzungen der Bewilligung rechnet die ZPO, die Bewilligung ist Eingabe. Die Verfahrensart ändert nichts.
    @key 10002667/art1p8/abs1 -/
def freiheitAusVerfahrenshilfe (_v : Verfahren) (bewilligt : Bool) (tag : Datum) : Freiheit :=
  if Datum.lt tag lesestand then .nichtGeregelt
  else if bewilligt then .frei else .nichtFrei

/-- Die Gebühren, die § 8 Abs 2 nennt, und alle anderen. -/
inductive Gebuehrentatbestand where
  | eintragungTP9litb
  | auszugTP9litd
  | abfrageTP9lite
  | tp10III
  | tp10IV
  | abfrageTP14Z17
  | abschriftTP15lita
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Die Gebührenfreiheit erstreckt sich nicht auf die genannten Gebühren.
    @key 10002667/art1p8/abs2 -/
def erstrecktSich (g : Gebuehrentatbestand) : Bool :=
  match g with
  | .andere => true
  | _ => false

/-- Stand des Antrags auf Verfahrenshilfe. -/
inductive Antragsstand where
  | bewilligt
  | keinAntrag
  | offen
  | abgewiesen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 2: Für Kinderbeistand (TP 12 lit h) und Besuchsmittler (TP 12 lit i) kann die Verfahrenshilfe noch bis zur
    rechtskräftigen Vorschreibung wirksam beantragt werden; am Tag der Rechtskraft selbst ist es offen, ohne
    rechtskräftige Vorschreibung ist der Antrag rechtzeitig.
    @key 10002667/art1p9/abs1/satz2 -/
def beistandAntragRechtzeitig (antragAm : Datum) (vorschreibungRechtskraftAm : Option Datum) (tag : Datum) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag lesestand then .offen
  else match vorschreibungRechtskraftAm with
    | none => .ja
    | some r => if Datum.lt antragAm r then .ja else if antragAm = r then .offen else .nein

/-- Für welche Gebühr die Freiheit geprüft wird: nur bei Kinderbeistand (TP 12 lit h) und Besuchsmittler (TP 12 lit i) wirkt ein
    Antrag bis zur rechtskräftigen Vorschreibung (§ 9 Abs 1 Satz 2). -/
inductive Gebuehrenart9 where
  | kinderbeistandOderBesuchsmittler (vorschreibungRechtskraftAm : Option Datum)
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Mit der Bewilligung tritt die Freiheit mit dem Antragstag ein, nur für Gebühren, die da oder später entstehen
    (Satz 1); auf Antrag anlässlich der ersten Verfahrenshandlung auch für das vorangegangene Verfahren (Satz 3); bei
    Kinderbeistand und Besuchsmittler auch bei einem Antrag bis zur rechtskräftigen Vorschreibung (Satz 2, `nichtGeregelt`, wenn er
    am Tag der Rechtskraft gestellt ist). Ohne Bewilligung gibt es keine Freiheit; der offene Antrag hindert die Vorschreibung nicht
    (VwGH 2011/16/0146).
    @key 10002667/art1p9/abs1/satz1
    @key 10002667/art1p9/abs1/satz3 -/
def freiNachVerfahrenshilfe (stand : Antragsstand) (antragAm entstehtAm : Datum) (beiErsterVerfahrenshandlung : Bool)
    (gebuehr : Gebuehrenart9) : Freiheit :=
  if Datum.lt entstehtAm lesestand then .nichtGeregelt
  else match stand with
    | .bewilligt =>
      if Datum.le antragAm entstehtAm || beiErsterVerfahrenshandlung then .frei
      else match gebuehr with
        | .andere => .nichtFrei
        | .kinderbeistandOderBesuchsmittler r =>
          match beistandAntragRechtzeitig antragAm r entstehtAm with
          | .ja => .frei
          | .nein => .nichtFrei
          | .offen => .nichtGeregelt
    | .keinAntrag => .nichtFrei
    | .offen => .nichtFrei
    | .abgewiesen => .nichtFrei

/-- Verhältnis der Gebühr zum Verfahren, für das bewilligt wurde. -/
inductive Zugehoerigkeit where
  | dasselbeVerfahren
  | rechtsmittelverfahren
  | exekutionsverfahren
  | streitigkeitAusExekution
  | anderesVerfahren
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Die Freiheit gilt nur für das bewilligte Verfahren samt Rechtsmittel- und Exekutionsverfahren (dort auch die
    Streitigkeiten aus Anlass der Exekution), „solange keine Änderung an der Gewährung der Verfahrenshilfe eintritt“; nach einer
    Änderung entscheidet deren Inhalt (`nichtGeregelt`).
    @key 10002667/art1p9/abs2/satz1
    @key 10002667/art1p9/abs2/satz2 -/
def freiImVerfahren (z : Zugehoerigkeit) (aenderungEingetreten : Bool) (tag : Datum) : Freiheit :=
  if Datum.lt tag lesestand then .nichtGeregelt
  else match z with
    | .anderesVerfahren => .nichtFrei
    | _ => if aenderungEingetreten then .nichtGeregelt else .frei

/-! ## § 10: Persönliche Befreiungen -/

/-- Woher eine persönliche Befreiung kommt. -/
inductive Befreiungsquelle where
  | staatsvertrag
  | paragraph45BIG
  | paragraph12Abs2BFG1996
  | paragraph44Abs4ORFG
  | paragraph10BStatGRegister
  | sonstigesGesetz
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Persönliche Befreiungen in anderen Gesetzen sind unwirksam, ausgenommen die genannten; Staatsverträge gehen vor.
    @key 10002667/art1p10/abs1/satz1
    @key 10002667/art1p10/abs1/satz2 -/
def befreiungWirksam : Befreiungsquelle → Bool
  | .staatsvertrag | .paragraph45BIG | .paragraph12Abs2BFG1996 | .paragraph44Abs4ORFG | .paragraph10BStatGRegister => true
  | .sonstigesGesetz => false

/-- § 10 Abs 2: Die weiterbestehende Befreiung tritt nur ein, wenn sie in der Eingabe, beim Protokoll oder bei der Amtshandlung
    unter Hinweis auf die Grundlage in Anspruch genommen wird.
    @key 10002667/art1p10/abs2 -/
def persoenlichFrei (q : Befreiungsquelle) (inAnspruchGenommenMitGrundlage : Bool) (tag : Datum) : Freiheit :=
  if Datum.lt tag lesestand then .nichtGeregelt
  else if befreiungWirksam q && inAnspruchGenommenMitGrundlage then .frei else .nichtFrei

/-- Die nach § 10 Abs 3 Befreiten. -/
inductive Befreiter3 where
  | bundHaushaltsfuehrendeStelleDesBMJ
  | gerichtskommissaerBeiAmtshandlungenNach1Abs1GKG
  | sicherheitsbehoerdeKriminalUndSicherheitspolizei
  | justizbetreuungsagentur
  | europaeischeStaatsanwaltschaft
  | andere
  deriving DecidableEq, Repr

/-- § 10 Abs 3: Von der Zahlung befreit sind die fünf Genannten (ohne Inanspruchnahme: Abs 2 spricht nur von Befreiungen nach
    Abs 1). Für andere sagt Abs 3 nichts.
    @key 10002667/art1p10/abs3/satz1
    @key 10002667/art1p10/abs3/z1
    @key 10002667/art1p10/abs3/z2
    @key 10002667/art1p10/abs3/z3
    @key 10002667/art1p10/abs3/z4
    @key 10002667/art1p10/abs3/z5 -/
def befreitNachAbs3 (p : Befreiter3) (tag : Datum) : Freiheit :=
  if Datum.lt tag lesestand10Abs3 then .nichtGeregelt
  else match p with
    | .andere => .nichtGeregelt
    | _ => .frei

/-! ## § 12: Wirkung der persönlichen Freiheit -/

inductive Person12 where
  | befreitePartei
  | ihrBevollmaechtigter
  | ihrGesetzlicherVertreter
  | rechtsnachfolger
  | andererBeteiligter
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Die persönliche Gebührenfreiheit kommt „nur“ der Partei, ihrem Bevollmächtigten und ihrem gesetzlichen Vertreter
    zu und geht auf Rechtsnachfolger nicht über.
    @key 10002667/art1p12/abs1 -/
def kommtZu : Person12 → Bool
  | .befreitePartei | .ihrBevollmaechtigter | .ihrGesetzlicherVertreter => true
  | .rechtsnachfolger | .andererBeteiligter => false

/-- § 12 Abs 2 Satz 1: Gemeinschaftliche Eingabe gebührenpflichtiger und gebührenbefreiter Personen: Die pflichtige Partei
    entrichtet den vollen Betrag. `none`: keine gemischte Eingabe.
    @key 10002667/art1p12/abs2/satz1 -/
def betragBeiGemischterEingabe (pflichtige befreite betrag : Nat) : Option Nat :=
  if 1 ≤ pflichtige ∧ 1 ≤ befreite then some betrag else none

/-- Der Vorgang nach § 12 Abs 2 Satz 2. -/
inductive Vorgang12 where
  /-- Kopien, Ausdrucke, Auszüge, Amtsbestätigungen, Registerauskünfte, Beglaubigungen. -/
  | schriftstueck (aufGemeinsamesAnsuchen : Bool)
  /-- Sonstige Amtshandlung, an der beide Gruppen teilnehmen. -/
  | sonstigeAmtshandlung (durchGemeinsamesAnsuchenVeranlasst zurUngeteiltenHandZahlungspflichtig : Bool)
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Satz 2: Dasselbe für Kopien, Auszüge, Amtsbestätigungen, Registerauskünfte und Beglaubigungen auf gemeinsames
    Ansuchen und für sonstige Amtshandlungen mit beiden Gruppen, wenn auf gemeinsames Ansuchen veranlasst oder die Parteien zur
    ungeteilten Hand zahlungspflichtig sind. `none`: keine gemischte Lage oder die Bedingung fehlt.
    @key 10002667/art1p12/abs2/satz2 -/
def betragBeiGemischterAmtshandlung (pflichtige befreite betrag : Nat) (v : Vorgang12) : Option Nat :=
  if 1 ≤ pflichtige ∧ 1 ≤ befreite then
    match v with
    | .schriftstueck ansuchen => if ansuchen then some betrag else none
    | .sonstigeAmtshandlung veranlasst ungeteilt => if veranlasst || ungeteilt then some betrag else none
  else none

/-! ## § 13: Sachliche Befreiungen -/

inductive Sachbefreiung where
  | staatsvertrag
  | paragraph15Abs3Agrarverfahrensgesetz
  | arbeitsUndSozialgerichtsgesetz
  | neugruendungsfoerderungsgesetz
  | ersterEuroJustizBegleitgesetz
  | euroGenossenschaftsBegleitgesetz
  | artikel34Paragraph1BudgetbegleitG2001
  | sonstigesGesetz
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Sachliche Befreiungen anderer Gesetze sind unwirksam, außer den genannten.
    @key 10002667/art1p13/abs1/satz1
    @key 10002667/art1p13/abs1/satz2 -/
def sachlicheBefreiungWirksam : Sachbefreiung → Bool
  | .sonstigesGesetz => false
  | _ => true

inductive Beteiligter13 where
  | partei
  | gesetzlicherVertreter
  | bevollmaechtigter
  deriving DecidableEq, Repr

/-- § 13 Abs 2: Die bestehende sachliche Befreiung erstreckt sich auf alle Beteiligten samt Vertretern, tritt aber nur ein, wenn
    sie unter Hinweis auf die Grundlage in Anspruch genommen wird.
    @key 10002667/art1p13/abs2 -/
def sachlichFrei (q : Sachbefreiung) (_b : Beteiligter13) (inAnspruchGenommenMitGrundlage : Bool) (tag : Datum) : Freiheit :=
  if Datum.lt tag lesestand13 then .nichtGeregelt
  else if sachlicheBefreiungWirksam q && inAnspruchGenommenMitGrundlage then .frei else .nichtFrei

/-! ## Sätze -/

theorem ggg8_verfahrensart_egal (v w : Verfahren) (b : Bool) (t : Datum) :
    freiheitAusVerfahrenshilfe v b t = freiheitAusVerfahrenshilfe w b t := by rfl

theorem ggg8_beispiele :
    freiheitAusVerfahrenshilfe .ausserStreit true ⟨2026, 1, 2⟩ = .frei ∧
      freiheitAusVerfahrenshilfe .privatanklage false ⟨2026, 1, 2⟩ = .nichtFrei ∧
      freiheitAusVerfahrenshilfe .zivilprozess true ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
      erstrecktSich .eintragungTP9litb = false ∧ erstrecktSich .auszugTP9litd = false ∧ erstrecktSich .abfrageTP9lite = false ∧
      erstrecktSich .tp10III = false ∧ erstrecktSich .tp10IV = false ∧ erstrecktSich .abfrageTP14Z17 = false ∧
      erstrecktSich .abschriftTP15lita = false ∧ erstrecktSich .andere = true := by decide

/-- § 9 Abs 1: am Antragstag ja, am Tag davor nein, außer der Antrag wurde anlässlich der ersten Verfahrenshandlung gestellt. -/
theorem ggg9_ab_antragstag :
    freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ false .andere = .frei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ false .andere = .nichtFrei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ true .andere = .frei ∧
      freiNachVerfahrenshilfe .offen ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ true .andere = .nichtFrei ∧
      freiNachVerfahrenshilfe .abgewiesen ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ true .andere = .nichtFrei ∧
      freiNachVerfahrenshilfe .keinAntrag ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ false .andere = .nichtFrei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2022, 1, 1⟩ ⟨2022, 4, 30⟩ false .andere = .nichtGeregelt := by decide

/-- § 9 Abs 1 Satz 2: Die Gebühr für den Kinderbeistand entsteht vor dem Antrag; frei, solange der Antrag vor der Rechtskraft
    der Vorschreibung kommt. -/
theorem ggg9_beistand_frei :
    freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false (.kinderbeistandOderBesuchsmittler none) = .frei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false
        (.kinderbeistandOderBesuchsmittler (some ⟨2026, 4, 1⟩)) = .frei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false
        (.kinderbeistandOderBesuchsmittler (some ⟨2026, 3, 10⟩)) = .nichtGeregelt ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false
        (.kinderbeistandOderBesuchsmittler (some ⟨2026, 3, 9⟩)) = .nichtFrei ∧
      freiNachVerfahrenshilfe .abgewiesen ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false (.kinderbeistandOderBesuchsmittler none) = .nichtFrei := by
  decide

theorem ggg9_beistand :
    beistandAntragRechtzeitig ⟨2026, 3, 9⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 3, 9⟩ = .ja ∧
      beistandAntragRechtzeitig ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ = .offen ∧
      beistandAntragRechtzeitig ⟨2026, 3, 11⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ = .nein ∧
      beistandAntragRechtzeitig ⟨2026, 3, 11⟩ none ⟨2026, 3, 11⟩ = .ja ∧
      beistandAntragRechtzeitig ⟨2022, 4, 30⟩ none ⟨2022, 4, 30⟩ = .offen := by decide

theorem ggg9_verfahren :
    freiImVerfahren .rechtsmittelverfahren false ⟨2026, 1, 2⟩ = .frei ∧
      freiImVerfahren .dasselbeVerfahren false ⟨2026, 1, 2⟩ = .frei ∧
      freiImVerfahren .exekutionsverfahren false ⟨2026, 1, 2⟩ = .frei ∧
      freiImVerfahren .streitigkeitAusExekution false ⟨2026, 1, 2⟩ = .frei ∧
      freiImVerfahren .anderesVerfahren false ⟨2026, 1, 2⟩ = .nichtFrei ∧
      freiImVerfahren .rechtsmittelverfahren true ⟨2026, 1, 2⟩ = .nichtGeregelt := by decide

theorem ggg10_befreiungen :
    befreiungWirksam .sonstigesGesetz = false ∧ befreiungWirksam .paragraph45BIG = true ∧
      befreiungWirksam .staatsvertrag = true ∧
      persoenlichFrei .paragraph44Abs4ORFG true ⟨2026, 1, 2⟩ = .frei ∧
      persoenlichFrei .paragraph44Abs4ORFG false ⟨2026, 1, 2⟩ = .nichtFrei ∧
      persoenlichFrei .sonstigesGesetz true ⟨2026, 1, 2⟩ = .nichtFrei ∧
      befreitNachAbs3 .justizbetreuungsagentur ⟨2026, 1, 2⟩ = .frei ∧ befreitNachAbs3 .andere ⟨2026, 1, 2⟩ = .nichtGeregelt ∧
      befreitNachAbs3 .europaeischeStaatsanwaltschaft ⟨2021, 5, 28⟩ = .nichtGeregelt := by decide

theorem ggg12_wirkung :
    kommtZu .befreitePartei = true ∧ kommtZu .ihrBevollmaechtigter = true ∧ kommtZu .ihrGesetzlicherVertreter = true ∧
      kommtZu .rechtsnachfolger = false ∧ kommtZu .andererBeteiligter = false ∧
      betragBeiGemischterEingabe 1 2 43600 = some 43600 ∧ betragBeiGemischterEingabe 1 0 43600 = none ∧
      betragBeiGemischterEingabe 0 1 43600 = none ∧
      betragBeiGemischterAmtshandlung 1 1 100 (.schriftstueck true) = some 100 ∧
      betragBeiGemischterAmtshandlung 1 1 100 (.schriftstueck false) = none ∧
      betragBeiGemischterAmtshandlung 1 1 100 (.sonstigeAmtshandlung true false) = some 100 ∧
      betragBeiGemischterAmtshandlung 1 1 100 (.sonstigeAmtshandlung false true) = some 100 ∧
      betragBeiGemischterAmtshandlung 1 1 100 (.sonstigeAmtshandlung false false) = none ∧
      betragBeiGemischterAmtshandlung 0 1 100 (.sonstigeAmtshandlung true true) = none ∧
      betragBeiGemischterAmtshandlung 1 0 100 (.schriftstueck true) = none := by decide

theorem ggg13_befreiungen :
    sachlicheBefreiungWirksam .sonstigesGesetz = false ∧ sachlicheBefreiungWirksam .arbeitsUndSozialgerichtsgesetz = true ∧
      sachlichFrei .neugruendungsfoerderungsgesetz .bevollmaechtigter true ⟨2026, 1, 2⟩ = .frei ∧
      sachlichFrei .neugruendungsfoerderungsgesetz .partei false ⟨2026, 1, 2⟩ = .nichtFrei ∧
      sachlichFrei .sonstigesGesetz .partei true ⟨2026, 1, 2⟩ = .nichtFrei ∧
      sachlichFrei .staatsvertrag .partei true ⟨2001, 12, 31⟩ = .nichtGeregelt := by decide

/-- Stichtage: §§ 8, 9, 10 Abs 2 ab dem 1. Mai 2022, § 10 Abs 3 ab dem 29. Mai 2021, § 13 ab dem 1. Jänner 2002. -/
theorem ggg8_stichtage :
    freiheitAusVerfahrenshilfe .ausserStreit true ⟨2022, 5, 1⟩ = .frei ∧
      freiNachVerfahrenshilfe .bewilligt ⟨2022, 4, 1⟩ ⟨2022, 5, 1⟩ false .andere = .frei ∧
      beistandAntragRechtzeitig ⟨2022, 5, 1⟩ none ⟨2022, 5, 1⟩ = .ja ∧
      freiImVerfahren .anderesVerfahren false ⟨2022, 5, 1⟩ = .nichtFrei ∧
      freiImVerfahren .dasselbeVerfahren false ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
      persoenlichFrei .staatsvertrag true ⟨2022, 5, 1⟩ = .frei ∧ persoenlichFrei .staatsvertrag true ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
      befreitNachAbs3 .justizbetreuungsagentur ⟨2021, 5, 29⟩ = .frei ∧
      sachlichFrei .staatsvertrag .partei true ⟨2002, 1, 1⟩ = .frei ∧
      betragBeiGemischterEingabe 1 1 100 = some 100 ∧ betragBeiGemischterAmtshandlung 1 0 100 (.sonstigeAmtshandlung true true) = none := by decide

end AustrianLawLean.GGG.Gebuehrenfreiheit
