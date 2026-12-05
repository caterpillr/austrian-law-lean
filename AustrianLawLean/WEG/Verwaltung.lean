import AustrianLawLean.WEG.Frist
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.ABGB.Miteigentum

/-!
# Verwalter, Rücklage und Aufteilungsschlüssel (§§ 20, 28, 31, 32 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. § 20 (`NOR40240624`), § 28
(`NOR40240616`), § 31 (`NOR40240619`), § 32 (`NOR40240620`), alle in Kraft seit 1. Juli 2022.

Zitate:
* **§ 20 Abs 1 WEG 2002:** „Der Verwalter ist verpflichtet, die gemeinschaftsbezogenen Interessen aller
  Wohnungseigentümer zu wahren und Weisungen der Mehrheit der Wohnungseigentümer (§ 24 Abs. 4) zu
  befolgen, soweit diese nicht gesetzwidrig sind.“
* **§ 20 Abs 2 WEG 2002:** „Der Verwalter hat den Wohnungseigentümern bis spätestens zum Ende der
  laufenden Abrechnungsperiode auf die in § 24 Abs. 5 beschriebene Weise eine Vorausschau zur Kenntnis
  zu bringen, in der die in absehbarer Zeit notwendigen, über die laufende Instandhaltung hinausgehenden
  Erhaltungsarbeiten und die in Aussicht genommenen Verbesserungsarbeiten, die dafür erforderlichen
  Beiträge zur Rücklage sowie die sonst vorhersehbaren Aufwendungen, vor allem die Bewirtschaftungskosten,
  und die sich daraus ergebenden Vorauszahlungen bekannt zu geben sind.“
* **§ 20 Abs 3a WEG 2002:** „Soweit nichts anderes vereinbart oder beschlossen wird, hat der Verwalter
  dafür zu sorgen, dass ein höchstens zehn Jahre alter Energieausweis nach § 2 Z 3 EAVG für das gesamte
  Gebäude vorhanden ist, […]“
* **§ 20 Abs 4 Satz 1 und 2 WEG 2002:** „Beabsichtigt der Verwalter den Abschluss eines Rechtsgeschäfts
  mit einer Person, die mit ihm durch ein familiäres oder wirtschaftliches Naheverhältnis verbunden ist,
  so hat er die Wohnungseigentümer auf dieses Naheverhältnis hinzuweisen. Der Verwalter hat für
  Erhaltungsarbeiten, die über die laufende Instandhaltung hinausgehen, und für größere
  Verbesserungsarbeiten mindestens drei Angebote einzuholen.“
* **§ 20 Abs 6 WEG 2002:** „Der Verwalter hat alle die Eigentümergemeinschaft betreffenden Ein- und
  Auszahlungen entweder über ein für jeden Wohnungseigentümer einsehbares Eigenkonto der
  Eigentümergemeinschaft oder über ein ebenso einsehbares Anderkonto durchzuführen.“
* **§ 28 Abs 1 WEG 2002 (Auszug):** „In Angelegenheiten der ordentlichen Verwaltung der Liegenschaft
  entscheidet - unbeschadet der Rechte des einzelnen Wohnungseigentümers nach § 30 - die Mehrheit der
  Wohnungseigentümer (§ 24 Abs. 4). Zu diesen Angelegenheiten gehören insbesondere: […] 2. die Bildung
  einer angemessenen Rücklage (§ 31), […] 5. die Bestellung des Verwalters und die Auflösung des
  Verwaltungsvertrags, […]“
* **§ 31 Abs 1 Satz 1 und 3 WEG 2002:** „Die Wohnungseigentümer haben eine angemessene Rücklage zur
  Vorsorge für künftige Aufwendungen (§ 32) zu bilden.“ und „Die monatlichen Beiträge zur Rücklage dürfen
  insgesamt jenen Geldbetrag, der sich aus der Multiplikation der Nutzfläche aller
  Wohnungseigentumsobjekte mit dem Betrag von 0,90 Euro ergibt, nur dann ausnahmsweise unterschreiten,
  wenn ein Gesamtbetrag in dieser Höhe – entweder wegen des besonderen Ausmaßes der bereits vorhandenen
  Rücklage oder wegen einer erst kurz zurückliegenden Neuerrichtung oder durchgreifenden Sanierung des
  Gebäudes – zur Bildung einer angemessenen Rücklage nicht erforderlich ist oder wenn im Fall einer
  Reihen- oder Einzelhausanlage die Wohnungseigentümer die Erhaltungspflicht nach § 28 Abs. 1 Z 1 vertraglich
  übernommen haben.“
* **§ 31 Abs 5 Satz 1 bis 4 WEG 2002:** „Ab dem 1. Jänner 2024 vermindert oder erhöht sich der in Abs. 1
  angeführte Betrag von 0,90 Euro jedes zweite Jahr in dem Maß, das sich aus der Veränderung des von der
  Bundesanstalt Statistik Österreich verlautbarten Indexwerts des Verbraucherpreisindex 2020 für den Monat
  Juni des jeweiligen Vorjahrs gegenüber dem Indexwert 102,6 (Indexwert für den Monat Juni 2021) ergibt.
  Bei der Berechnung des neuen Betrags sind Beträge, die einen halben Cent nicht übersteigen, auf den
  nächstniedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den
  nächsthöheren ganzen Cent aufzurunden. Der neue Betrag gilt jeweils ab dem 1. Jänner des betreffenden
  Jahres. Die Wirtschaftskammer Österreich hat den neuen Betrag bis spätestens Ende November des jeweiligen
  Vorjahrs auf der Homepage des Fachverbandes der Immobilien- und Vermögenstreuhänder zu veröffentlichen.“
* **Der Betrag 2026 und 2027 (außerhalb des RIS):** Statistik Austria, Pressemitteilung vom 17. Juli 2025
  („Inflation im Juni 2025 bei 3,3 %“): „Im Juni 2025 lag der Verbraucherpreisindex laut Statistik Austria bei
  128,1 Punkten“ (VPI 2020). Veröffentlichung des Fachverbandes der Immobilien- und Vermögenstreuhänder der
  Wirtschaftskammer Österreich nach § 31 Abs 5 Satz 4 WEG, Wien, 10. September 2025 (wko.at, Seite
  „Mindestrücklage Wohnungseigentumsgesetz“): „Auf Basis des Indexwerts 102,6 (VPI 2020) für den Monat Juni
  2021 und dem Wert für den Monat Juni 2025 mit dem Indexwert 128,1 (VPI 2020) ergibt die Berechnung eine
  Veränderung des Ausgangswertes von € 0,90 auf € 1,12368421. Die Mindestrücklage beträgt ab 1. Jänner 2026
  € 1,12.“
* **§ 32 Abs 1 WEG 2002:** „Die Aufwendungen für die Liegenschaft einschließlich der Beiträge zur
  Rücklage sind von den Wohnungseigentümern nach dem Verhältnis ihrer Miteigentumsanteile bei Ende der
  Abrechnungsperiode zu tragen. Besteht aber ein vor Wohnungseigentumsbegründung über ein
  wohnungseigentumstaugliches Objekt geschlossener Hauptmiet- oder Nutzungsvertrag (§ 1 Abs. 1 MRG, § 13
  WGG) nach diesem Zeitpunkt weiter, so sind - soweit nichts anderes rechtswirksam vereinbart ist - nur
  die Beiträge zur Rücklage sowie die Kosten für die Erhaltung und Verbesserung nach der Regelung des
  ersten Satzes, die übrigen Aufwendungen jedoch nach dem Aufteilungsschlüssel zu tragen, der für das vor
  Wohnungseigentumsbegründung eingegangene Hauptmiet- oder Nutzungsverhältnis maßgeblich ist; […]“
* **§ 32 Abs 2 Satz 1 und 2 WEG 2002:** „Sämtliche Wohnungseigentümer können einen von der Regelung des
  Abs. 1 abweichenden Aufteilungsschlüssel oder eine von der Liegenschaft abweichende Abrechnungseinheit
  festlegen; […] Solche Vereinbarungen bedürfen zu ihrer Rechtswirksamkeit der Schriftform; sie werden
  frühestens für die ihrem Abschluss nachfolgende Abrechnungsperiode wirksam.“
* **§ 32 Abs 3 Satz 1 und 3 WEG 2002 (Auszug):** „Wenn einzelne Aufwendungen vom Verbrauch abhängig sind
  und die Anteile der Wohnungseigentumsobjekte am Gesamtverbrauch mit wirtschaftlich vernünftigem
  Kostenaufwand durch Messvorrichtungen ermittelt werden können, können die Wohnungseigentümer mit einer
  Mehrheit von zwei Dritteln der Anteile eine Aufteilung dieser Aufwendungen nach den Verbrauchsanteilen
  festlegen; dieser Beschluss wird frühestens für die ihm nachfolgende Abrechnungsperiode wirksam.“ […]
  „Konnten trotz zumutbarer Bemühungen Verbrauchsanteile nicht erfasst werden, so sind sie, sofern dies
  dem Stand der Technik entspricht, durch rechnerische Verfahren zu ermitteln; die Nutzfläche, für die auf
  diese Weise die Verbrauchsanteile ermittelt werden, darf 20 vH nicht übersteigen.“
* **§ 32 Abs 5 und 6 Satz 1 WEG 2002 (Auszug):** „Das Gericht kann bei einer wesentlichen Änderung der
  Nutzungsmöglichkeit seit einer Vereinbarung nach Abs. 2 oder bei erheblich unterschiedlichen
  Nutzungsmöglichkeiten den Aufteilungsschlüssel auf Antrag eines Wohnungseigentümers nach billigem
  Ermessen neu festsetzen.“ und „Das Gericht kann auf Antrag eines Wohnungseigentümers eine von der
  Liegenschaft abweichende Abrechnungseinheit festsetzen, wenn auf der Liegenschaft mehr als fünfzig
  Wohnungseigentumsobjekte oder eine gesondert abzurechnende Anlage, wie etwa eine Waschküche, ein
  Personenaufzug oder eine gemeinsame Wärmeversorgungsanlage, vorhanden sind.“
* **§ 32 Abs 7 WEG 2002:** „Durch den Wechsel eines Wohnungseigentümers werden der Aufteilungsschlüssel,
  die Abrechnungseinheit und die Abstimmungseinheit nicht berührt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §32"` und `"WEG §31"` (Justiz); Kernbestimmung § 32.
* **RS0135279** (ECLI:AT:OGH0002:2024:RS0135279, 5 Ob 42/24y, 5 Ob 127/24y): „Einer Vereinbarung nach § 32
  Abs 2 WEG 2002 kommt gegenüber dem subsidiär geltenden gesetzlichen Aufteilungsschlüssel des § 32 Abs 1
  WEG 2002 der Vorrang zu. Das gilt auch für die besondere gesetzliche Aufteilungsregel des § 32 Abs 1
  Satz 2 WEG 2002 bei Weiterbestehen auch nur eines Altmietverhältnisses.“ Das Modell stellt die
  Vereinbarung deshalb an die erste Stelle.
* **RS0110524** (ECLI:AT:OGH0002:1998:RS0110524, zu WEG 1975 und § 31 Abs 3): „Die Rücklage ist ein
  Sondervermögen der Wohnungseigentümergemeinschaft und nicht quotenmäßiges Miteigentum der
  Liegenschaftseigentümer.“ (nicht modelliert).
* **RS0083193** (ECLI:AT:OGH0002:1985:RS0083193, zu WEG 1975 § 19 Abs 1 Z 1 und WEG 2002 § 32 Abs 5):
  Maßstab für den Verteilungsschlüssel bei Gemeinschaftsanlagen ist „die objektive und nicht die
  subjektive Nutzungsmöglichkeit; auf die tatsächliche Nutzung kommt es nicht an.“ (nicht modelliert).

## Befunde

* **Betriebskosten nach Miteigentumsanteilen, nicht nach Fläche (`betriebskosten_nach_anteilen`):**
  Mangels Vereinbarung aller, ohne Verbrauchsbeschluss und ohne Altmieter werden alle Aufwendungen nach
  Miteigentumsanteilen getragen, und die entsprechen dem Nutzwert (§ 2 Abs 9). Zwei gleich große Wohnungen
  mit den Nutzwerten 60 und 40 zahlen 60 und 40 Prozent der Kosten, nicht je die Hälfte.
* **Vereinbarung geht vor (`vereinbarung_geht_vor`):** Ein von allen Wohnungseigentümern schriftlich
  festgelegter Schlüssel verdrängt den gesetzlichen, auch bei Altmietern (RS0135279). Ein
  Verbrauchsbeschluss braucht nur zwei Drittel der Anteile (nicht der abgegebenen Stimmen,
  `verbrauchsbeschluss_zwei_drittel`). Er betrifft nur verbrauchsabhängige Aufwendungen
  (`verbrauchsbeschluss_nur_verbrauch`), nicht etwa das Verwaltungshonorar.
* **Altmieter: nur die übrigen Aufwendungen folgen dem Mietschlüssel (`altmieter_schluessel`):** Bei einem
  weiterbestehenden Altmietvertrag und ohne Vereinbarung richten sich Rücklage sowie Erhaltung und
  Verbesserung weiter nach den Anteilen.
* **Mehrheit darf mehr Rücklage beschließen, nicht weniger als 0,90 Euro je Quadratmeter
  (`ruecklage_mindestbetrag`, `hoehere_ruecklage_mit_mehrheit`):** Die Mehrheit nach § 24 Abs 4 kann einen
  höheren Beitrag beschließen; ein niedrigerer als der gesetzliche Mindestbetrag ist nur wegen einer der
  im Gesetz genannten Ausnahmen zulässig. Ob ein Beitrag über dem Mindestbetrag „angemessen“ ist, sagt das
  Modell nicht. Jeder Überstimmte kann nach § 30 Abs 1 Z 2 das Gericht anrufen.
* **Index (`indexierter_satz_monoton`, `satz_bei_basisindex`):** Der Mindestsatz steigt mit dem Index und
  bleibt bei dem Basisindex 102,6 bei 90 Cent. Für 2026 und 2027 beträgt er 1,12 Euro, also 112 Cent
  (`satz_2026_2027`): Nach § 31 Abs 5 Satz 4 veröffentlicht die Wirtschaftskammer den neuen Betrag (nicht im
  RIS); die Veröffentlichung vom 10. September 2025 nennt 1,12 Euro, und die Rechnung aus dem VPI-2020-Wert
  Juni 2025 (128,1, Statistik Austria) ergibt 1,1237 Euro, gerundet 1,12. Beispiele und Fragen rechnen für
  diese Jahre mit `satzCent = 112`.
* **Die Verwalterpflichten (`verstoesse_beispiele`):** Jede der Pflichten ist ein eigener Verstoß;
  einen Ausnahmefall gibt es nur für den Energieausweis („soweit nichts anderes vereinbart“).
* **Weisungen der Mehrheit (`weisung_bindet`):** Der Verwalter folgt der Mehrheit, nicht der Gesetzwidrigkeit.

## Nicht modelliert

* Die Rechtsfolgen der Verstöße (§ 20 Abs 10: Herabsetzung des Entgelts; § 30 Abs 1 Z 5; § 21),
  die Abrechnung (§ 20 Abs 3, § 34), Auskunftspflichten (Abs 7, 8), die Bestellung und Auflösung des
  Verwaltungsvertrags (§§ 19, 21, 22), die vorläufige Verwaltung (§ 23).
* Die Angemessenheit der Rücklage, die Anlage und Herausgabe der Rücklage (§ 31 Abs 2, 3), gesonderte
  Rücklagen (Abs 4), der Betrag ab 2028 (Index Juni 2027, noch nicht veröffentlicht), die Abwägung der Ausnahmen des
  § 31 Abs 1 Satz 3 (Parameter `ausnahme`).
* Vom Aufteilungsschlüssel: die Kostenanteile bei Gemeinschaftsanlagen (§ 32 Abs 5 und 6: Gericht nach
  billigem Ermessen, objektive Nutzungsmöglichkeit), Wirksamkeit erst ab der nächsten Abrechnungsperiode
  (Abs 2 Satz 3, Abs 3), das Zusammentreffen eines Verbrauchsbeschlusses mit einem Altmieter oder einer
  Vereinbarung, die Heizkostenverteilung nach dem HeizKG, der Aufteilungsschlüssel des früheren Mietvertrags
  selbst (§ 24 MRG; Parameter), Energiekosten (Abs 4), die Eintragung im Grundbuch (Abs 8), die Fälligkeit
  (Abs 9), die Umsatzsteuer (Abs 10).
* Die Rundung der Kostenanteile (`Nat`-Division rundet ab; der Rest bleibt unverteilt, siehe
  `ABGB.Miteigentum.verteilungsrest`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Verwaltung

open Frist

/-! ## Pflichten des Verwalters (§ 20) -/

/-- Was der Verwalter getan oder unterlassen hat. Die Felder beziehen sich auf je einen Vorgang. Die
    Vorgaben beschreiben pflichtgemäßes Handeln (Konto einsehbar, Energieausweis vorhanden), damit bei
    einem Beispiel nur das Abweichende angegeben werden muss. -/
structure Verwalterhandeln where
  /-- Tag, an dem die Vorausschau (Abs 2) zugestellt wurde. -/
  vorausschauZugestellt : Tag
  /-- Letzter Tag der laufenden Abrechnungsperiode. -/
  endeAbrechnungsperiode : Tag
  /-- Abs 4 Satz 1: Er beabsichtigt ein Rechtsgeschäft mit einer Person, mit der er familiär oder
      wirtschaftlich verbunden ist. -/
  naheverhaeltnisGeschaeft : Bool := false
  /-- Abs 4 Satz 1: Er hat auf das Naheverhältnis hingewiesen. -/
  naheverhaeltnisGemeldet : Bool := false
  /-- Abs 4 Satz 2: Es geht um Erhaltungsarbeiten über die laufende Instandhaltung hinaus oder größere
      Verbesserungsarbeiten. -/
  groessereArbeiten : Bool := false
  /-- Abs 4 Satz 2: Zahl der eingeholten Angebote. -/
  angebote : Nat := 0
  /-- Abs 6: Alle Zahlungen laufen über ein einsehbares Eigenkonto oder Anderkonto. -/
  einsehbaresKonto : Bool := true
  /-- Abs 3a: Alter des Energieausweises in Monaten, falls es einen gibt. -/
  energieausweisAlterMonate : Option Nat := some 12
  /-- Abs 3a: Es wurde etwas anderes vereinbart oder beschlossen (kein Energieausweis nötig). -/
  energieausweisAbbedungen : Bool := false
  deriving DecidableEq, Repr

/-- Die Verstöße, die das Modell kennt. -/
inductive Verstoss where
  | vorausschauZuSpaet
  | naheverhaeltnisNichtGemeldet
  | zuWenigeAngebote
  | kontoNichtEinsehbar
  | energieausweisFehltOderZuAlt
  deriving DecidableEq, Repr

/-- Alle Verstöße des Verwalters gegen § 20 Abs 2, 3a, 4 und 6 (in dieser Reihenfolge). Die Vorausschau
    muss „bis spätestens zum Ende der laufenden Abrechnungsperiode“ zugestellt sein (nicht nach dem
    letzten Tag); der Energieausweis darf „höchstens zehn Jahre“ (120 Monate) alt sein. -/
def verstoesse (h : Verwalterhandeln) : List Verstoss :=
  (if h.vorausschauZugestellt.hoechstens h.endeAbrechnungsperiode then [] else [.vorausschauZuSpaet]) ++
  (if h.naheverhaeltnisGeschaeft && !h.naheverhaeltnisGemeldet then [.naheverhaeltnisNichtGemeldet]
   else []) ++
  (if h.groessereArbeiten && h.angebote < 3 then [.zuWenigeAngebote] else []) ++
  (if h.einsehbaresKonto then [] else [.kontoNichtEinsehbar]) ++
  (if h.energieausweisAbbedungen then []
   else match h.energieausweisAlterMonate with
     | some m => if m ≤ 120 then [] else [.energieausweisFehltOderZuAlt]
     | none => [.energieausweisFehltOderZuAlt])

/-- Ein pflichtgemäß handelnder Verwalter. -/
def mustergueltig : Verwalterhandeln :=
  { vorausschauZugestellt := ⟨2026, 11, 30⟩, endeAbrechnungsperiode := ⟨2026, 12, 31⟩ }

/-- Der Musterverwalter hat keinen Verstoß; jede einzelne Pflichtverletzung wird gefunden:
    Vorausschau am 1. Jänner (nach dem Ende der Periode), Geschäft mit dem Schwager ohne Hinweis, nur
    zwei Angebote für ein Dach, ein Konto, das nicht einsehbar ist, ein Energieausweis von zehn Jahren
    und einem Monat. Genau zehn Jahre sind erlaubt. -/
theorem verstoesse_beispiele :
    verstoesse mustergueltig = [] ∧
    verstoesse { mustergueltig with vorausschauZugestellt := ⟨2027, 1, 1⟩ } = [.vorausschauZuSpaet] ∧
    verstoesse { mustergueltig with naheverhaeltnisGeschaeft := true } = [.naheverhaeltnisNichtGemeldet] ∧
    verstoesse { mustergueltig with groessereArbeiten := true, angebote := 2 } = [.zuWenigeAngebote] ∧
    verstoesse { mustergueltig with groessereArbeiten := true, angebote := 3 } = [] ∧
    verstoesse { mustergueltig with einsehbaresKonto := false } = [.kontoNichtEinsehbar] ∧
    verstoesse { mustergueltig with energieausweisAlterMonate := some 121 }
      = [.energieausweisFehltOderZuAlt] ∧
    verstoesse { mustergueltig with energieausweisAlterMonate := some 120 } = [] ∧
    verstoesse { mustergueltig with energieausweisAlterMonate := none } = [.energieausweisFehltOderZuAlt] ∧
    verstoesse { mustergueltig with energieausweisAlterMonate := none, energieausweisAbbedungen := true }
      = [] := by decide

/-- Wer größere Arbeiten mit mindestens drei Angeboten vergibt, verstößt nie gegen Abs 4 Satz 2. -/
theorem drei_angebote_genuegen (h : Verwalterhandeln) (hn : 3 ≤ h.angebote) :
    Verstoss.zuWenigeAngebote ∉ verstoesse h := by
  simp only [verstoesse, Nat.not_lt.mpr hn]
  simp
  intro _
  split <;> (try split) <;> simp

/-- § 20 Abs 1 Satz 1: Eine Weisung der Mehrheit nach § 24 Abs 4 (`ja`, `nein` von `gesamt` Anteilen)
    muss der Verwalter befolgen, sofern sie nicht gesetzwidrig ist. -/
def mussWeisungBefolgen (gesamt ja nein : Nat) (gesetzwidrig : Bool) : Bool :=
  Beschluss.beschlossen gesamt ja nein && !gesetzwidrig

/-- Die Mehrheit bindet den Verwalter nur, wenn die Weisung rechtmäßig ist. -/
theorem weisung_bindet :
    mussWeisungBefolgen 100 60 40 false = true ∧ mussWeisungBefolgen 100 60 40 true = false ∧
    mussWeisungBefolgen 100 40 60 false = false := by decide

/-! ## Rücklage (§ 31) -/

/-- Der gesetzliche Mindestsatz in Cent je Quadratmeter und Monat (§ 31 Abs 1 Satz 3): 0,90 Euro. -/
def mindestsatzGrund : Nat := 90

/-- § 31 Abs 5: Der neue Mindestsatz nach dem Index in Zehntelpunkten (102,6 ist 1026). Es ist der
    Satz 90 Cent mal Index durch 1026, auf ganze Cent gerundet: bis einschließlich einem halben Cent
    abwärts, darüber aufwärts. -/
def indexierterSatz (indexZehntel : Nat) : Nat :=
  (2 * (mindestsatzGrund * indexZehntel) + 1026 - 1) / (2 * 1026)

/-- Beim Basisindex 102,6 bleibt es bei 90 Cent. -/
theorem satz_bei_basisindex : indexierterSatz 1026 = 90 := by decide

/-- Der Mindestsatz 2026 und 2027: VPI 2020 für Juni 2025 gleich 128,1 (Zehntel: 1281) ergibt nach § 31 Abs 5
    Satz 1 und 2 WEG 112 Cent, also 1,12 Euro je Quadratmeter und Monat. -/
theorem satz_2026_2027 : indexierterSatz 1281 = 112 := by decide

/-- Ein höherer Index ergibt nie einen niedrigeren Satz. -/
theorem indexierter_satz_monoton (a b : Nat) (h : a ≤ b) : indexierterSatz a ≤ indexierterSatz b := by
  simp only [indexierterSatz, mindestsatzGrund]
  omega

/-- Ein Index von mindestens 102,6 ergibt nie weniger als 90 Cent. -/
theorem satz_mindestens_90 (i : Nat) (h : 1026 ≤ i) : 90 ≤ indexierterSatz i := by
  simp only [indexierterSatz, mindestsatzGrund]
  omega

/-- Rundung nach Gesetz: Index 110,0 ergibt 96,49 Cent, also abgerundet 96 Cent; Index 110,3 ergibt
    96,75 Cent, also aufgerundet 97 Cent; Index 105,0 ergibt 92,11 Cent, also 92 Cent. -/
theorem indexierter_satz_beispiele :
    indexierterSatz 1100 = 96 ∧ indexierterSatz 1103 = 97 ∧ indexierterSatz 1050 = 92 := by decide

/-- Der Befund zur Rücklage. -/
inductive RuecklageBefund where
  /-- Der monatliche Gesamtbeitrag liegt unter Nutzfläche mal Mindestsatz, ohne Ausnahme: unzulässig. -/
  | unterMindestbetrag
  /-- Der Mindestbetrag ist erreicht. Ob der Beitrag angemessen ist, sagt das Modell nicht. -/
  | mindestbetragErreicht
  /-- Der Mindestbetrag ist unterschritten, aber eine Ausnahme des § 31 Abs 1 Satz 3 wird geltend
      gemacht; ob sie zutrifft, sagt das Modell nicht. -/
  | ausnahmeGeltendGemacht
  deriving DecidableEq, Repr

/-- § 31 Abs 1: `beitragCent` ist die Summe der monatlichen Beiträge zur Rücklage in Cent,
    `nutzflaecheHundertstel` die Nutzfläche aller Wohnungseigentumsobjekte in Hundertstel
    Quadratmetern (6550 sind 65,50 m²), `satzCent` der Mindestsatz in Cent je Quadratmeter (Grundwert 90, für 2026 und 2027 laut Verlautbarung 112). -/
def ruecklageBefund (beitragCent nutzflaecheHundertstel satzCent : Nat) (ausnahme : Bool) :
    RuecklageBefund :=
  if nutzflaecheHundertstel * satzCent ≤ 100 * beitragCent then .mindestbetragErreicht
  else if ausnahme then .ausnahmeGeltendGemacht
  else .unterMindestbetrag

/-- Ein Haus mit 1000 m² Nutzfläche braucht mindestens 900 Euro (90 000 Cent) im Monat: 899,99 Euro
    ist zu wenig, außer bei einer Ausnahme. -/
theorem ruecklage_mindestbetrag :
    ruecklageBefund 90000 100000 90 false = .mindestbetragErreicht ∧
    ruecklageBefund 89999 100000 90 false = .unterMindestbetrag ∧
    ruecklageBefund 89999 100000 90 true = .ausnahmeGeltendGemacht ∧
    ruecklageBefund 120000 100000 90 false = .mindestbetragErreicht := by decide

/-- Der Mindestbetrag wird nie zum Hindernis für eine höhere Rücklage: Wer den Mindestbetrag erreicht,
    erreicht ihn auch mit jedem höheren Beitrag. -/
theorem mehr_beitrag_bleibt_zulaessig (b b' n s : Nat) (e : Bool) (h : b ≤ b')
    (hb : ruecklageBefund b n s e = .mindestbetragErreicht) :
    ruecklageBefund b' n s e = .mindestbetragErreicht := by
  simp only [ruecklageBefund] at hb ⊢
  split at hb
  · rename_i hh; simp [show n * s ≤ 100 * b' by omega]
  · split at hb <;> simp at hb

/-- § 28 Abs 1 Z 2: Die Mehrheit nach § 24 Abs 4 beschließt die Bildung der Rücklage, auch eine über
    dem Mindestbetrag liegende. 60 von 100 Anteilen dafür, 40 dagegen: beschlossen; der höhere Beitrag
    (120 000 Cent bei 1000 m²) ist zulässig. Wer überstimmt wurde, kann nach § 30 Abs 1 Z 2 das Gericht
    anrufen (Angemessenheit). -/
theorem hoehere_ruecklage_mit_mehrheit :
    Beschluss.beschlossen 100 60 40 = true ∧
    ruecklageBefund 120000 100000 90 false = .mindestbetragErreicht ∧
    Beschluss.beschlossen 100 40 60 = false := by decide

/-! ## Aufteilungsschlüssel (§ 32) -/

/-- Welcher Schlüssel für eine Kostenart gilt. -/
inductive Schluessel where
  /-- § 32 Abs 1 Satz 1: nach dem Verhältnis der Miteigentumsanteile. -/
  | miteigentumsanteile
  /-- § 32 Abs 1 Satz 2: nach dem Aufteilungsschlüssel des Hauptmiet- oder Nutzungsverhältnisses vor der
      Begründung von Wohnungseigentum. -/
  | mietrechtlich
  /-- § 32 Abs 2: der von allen Wohnungseigentümern festgelegte Schlüssel. -/
  | vereinbart
  /-- § 32 Abs 3: nach den Verbrauchsanteilen. -/
  | verbrauch
  deriving DecidableEq, Repr

/-- Die Kostenarten des § 32 Abs 1 Satz 2. -/
inductive Kostenart where
  /-- Beiträge zur Rücklage. -/
  | ruecklage
  /-- Kosten der Erhaltung und Verbesserung. -/
  | erhaltungVerbesserung
  /-- Die übrigen Aufwendungen, die nicht vom Verbrauch abhängen (zum Beispiel Verwaltungshonorar,
      Versicherung). -/
  | uebrige
  /-- Die übrigen Aufwendungen, die vom Verbrauch abhängen und deren Anteile durch Messvorrichtungen
      ermittelt werden können (zum Beispiel Wasser, Heizung; Abs 3). -/
  | uebrigeVerbrauchsabhaengig
  deriving DecidableEq, Repr

/-- Woher die Abweichung vom gesetzlichen Schlüssel kommt. -/
inductive Grundlage where
  /-- Keine Abweichung. -/
  | gesetzlich
  /-- Abs 2: Alle Wohnungseigentümer haben einen anderen Schlüssel schriftlich festgelegt und die
      Vereinbarung ist wirksam geworden (nächste Abrechnungsperiode). -/
  | alleVereinbart
  /-- Abs 3: Zwei Drittel der Anteile haben für verbrauchsabhängige Aufwendungen die Aufteilung nach dem
      Verbrauch festgelegt (die Verbrauchsanteile sind messbar). -/
  | verbrauchsbeschluss
  deriving DecidableEq, Repr

/-- Der Schlüssel für eine Kostenart. `altmieter`: Ein vor Begründung des Wohnungseigentums über ein
    wohnungseigentumstaugliches Objekt geschlossener Hauptmiet- oder Nutzungsvertrag besteht weiter. Die
    Vereinbarung nach Abs 2 geht allem anderen vor (RS0135279); der Verbrauchsbeschluss betrifft nur die
    verbrauchsabhängigen Aufwendungen (Abs 3), nicht andere übrige wie das Verwaltungshonorar. Der
    Altmieter-Schlüssel gilt für alle übrigen Aufwendungen. -/
def schluessel (k : Kostenart) (g : Grundlage) (altmieter : Bool) : Schluessel :=
  match g with
  | .alleVereinbart => .vereinbart
  | .verbrauchsbeschluss =>
      if k = .uebrigeVerbrauchsabhaengig then .verbrauch
      else if altmieter && k = .uebrige then .mietrechtlich else .miteigentumsanteile
  | .gesetzlich =>
      if altmieter && (k = .uebrige || k = .uebrigeVerbrauchsabhaengig) then .mietrechtlich
      else .miteigentumsanteile

/-- Ohne Vereinbarung, ohne Verbrauchsbeschluss und ohne Altmieter gilt für jede Kostenart der Schlüssel
    der Miteigentumsanteile. Der entspricht dem Nutzwert (§ 2 Abs 9), nicht der Fläche: Zwei Wohnungen mit
    je 50 m² und Nutzwerten 60 und 40 tragen 600 und 400 Euro der Betriebskosten von 1000 Euro. -/
theorem betriebskosten_nach_anteilen :
    schluessel .uebrige .gesetzlich false = .miteigentumsanteile ∧
    ABGB.Miteigentum.verteile 100000 [60, 40] = [60000, 40000] := by decide

/-- Alle Kostenarten folgen den Anteilen, wenn nichts anderes gilt. -/
theorem ohne_abweichung_anteile (k : Kostenart) : schluessel k .gesetzlich false = .miteigentumsanteile := by
  cases k <;> rfl

/-- Mit Altmieter und ohne Vereinbarung: nur die übrigen Aufwendungen folgen dem Mietschlüssel, die
    Rücklage und die Erhaltung und Verbesserung folgen weiter den Anteilen. -/
theorem altmieter_schluessel :
    schluessel .uebrige .gesetzlich true = .mietrechtlich ∧
    schluessel .uebrigeVerbrauchsabhaengig .gesetzlich true = .mietrechtlich ∧
    schluessel .ruecklage .gesetzlich true = .miteigentumsanteile ∧
    schluessel .erhaltungVerbesserung .gesetzlich true = .miteigentumsanteile := by decide

/-- Der Verbrauchsbeschluss nach Abs 3 gilt nur für verbrauchsabhängige Aufwendungen: Wasser nach dem
    Verbrauch, das Verwaltungshonorar weiter nach den Anteilen. -/
theorem verbrauchsbeschluss_nur_verbrauch :
    schluessel .uebrigeVerbrauchsabhaengig .verbrauchsbeschluss false = .verbrauch ∧
    schluessel .uebrige .verbrauchsbeschluss false = .miteigentumsanteile ∧
    schluessel .ruecklage .verbrauchsbeschluss false = .miteigentumsanteile := by decide

/-- Eine Vereinbarung aller Wohnungseigentümer geht dem gesetzlichen Schlüssel immer vor, auch bei
    Altmietern und für jede Kostenart. -/
theorem vereinbarung_geht_vor (k : Kostenart) (a : Bool) : schluessel k .alleVereinbart a = .vereinbart := by
  rfl

/-- § 32 Abs 3 Satz 1: Der Beschluss über die Aufteilung nach dem Verbrauch braucht zwei Drittel der
    Anteile, berechnet von allen Anteilen (`gesamt`), nicht von den abgegebenen Stimmen. -/
def verbrauchsbeschlussGueltig (gesamt ja : Nat) : Bool := 2 * gesamt ≤ 3 * ja

/-- 67 von 100 Anteilen reichen, 66 nicht. Anders als bei § 24 Abs 4 kann der Beschluss nicht mit
    einer Mehrheit von zwei Dritteln der abgegebenen Stimmen gefasst werden: 40 von 100 Anteilen dafür,
    niemand dagegen, reicht für § 24 Abs 4, nicht für den Verbrauchsbeschluss. -/
theorem verbrauchsbeschluss_zwei_drittel :
    verbrauchsbeschlussGueltig 100 67 = true ∧ verbrauchsbeschlussGueltig 100 66 = false ∧
    Beschluss.beschlossen 100 40 0 = true ∧ verbrauchsbeschlussGueltig 100 40 = false := by decide

/-- § 32 Abs 3 Satz 3: Verbrauchsanteile dürfen nur für höchstens 20 vH der Nutzfläche rechnerisch
    ermittelt werden (`rechnerisch` und `gesamt` in derselben Einheit). -/
def rechnerischZulaessig (rechnerisch gesamt : Nat) : Bool := 5 * rechnerisch ≤ gesamt

/-- 200 von 1000 m² (20 vH) gehen noch, 201 nicht. -/
theorem rechnerisch_zwanzig_prozent :
    rechnerischZulaessig 200 1000 = true ∧ rechnerischZulaessig 201 1000 = false := by decide

/-- § 32 Abs 6: Das Gericht kann eine abweichende Abrechnungseinheit festsetzen, wenn mehr als fünfzig
    Wohnungseigentumsobjekte oder eine gesondert abzurechnende Anlage vorhanden sind. -/
def abrechnungseinheitFestsetzbar (objekte : Nat) (gesonderteAnlage : Bool) : Bool :=
  50 < objekte || gesonderteAnlage

/-- Bei genau 50 Objekten ohne Sonderanlage nicht, bei 51 oder mit Aufzug ja. -/
theorem abrechnungseinheit_beispiele :
    abrechnungseinheitFestsetzbar 50 false = false ∧ abrechnungseinheitFestsetzbar 51 false = true ∧
    abrechnungseinheitFestsetzbar 10 true = true := by decide

end AustrianLawLean.WEG.Verwaltung
