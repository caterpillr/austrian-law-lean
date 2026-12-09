import AustrianLawLean.IFG.Zugang
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Frist, Bescheid, Rechtsschutz und Kosten (§§ 8, 11, 12, 14 IFG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. IFG § 8 (`NOR40260542`), § 11 (`NOR40260545`),
§ 12 (`NOR40260546`), § 14 (`NOR40260548`); B-VG Art 130 (`NOR40211956`).

Zitate:
* **§ 8 Abs 1 IFG:** „Der Zugang zur Information ist ohne unnötigen Aufschub, spätestens aber binnen
  vier Wochen nach Einlangen des Antrages beim zuständigen Organ zu gewähren. Soweit die Information
  der Geheimhaltung unterliegt (§ 6), ist dem Antragsteller binnen derselben Frist die Nichtgewährung
  des Zugangs mitzuteilen.“
* **§ 8 Abs 2 IFG:** „Kann der Zugang zur Information aus besonderen Gründen sowie im Fall des § 10
  nicht innerhalb der Frist gemäß Abs. 1 gewährt werden, so kann die Frist um weitere vier Wochen
  verlängert werden. Dies ist dem Antragsteller unter Angabe der Gründe innerhalb der Frist gemäß Abs. 1
  mitzuteilen.“
* **§ 11 Abs 1 IFG:** „Wird der Zugang zur Information nicht gewährt, ist auf schriftlichen Antrag des
  Informationswerbers vom informationspflichtigen Organ hierüber binnen zwei Monaten nach Einlangen
  dieses Antrages ein Bescheid zu erlassen.“
* **§ 11 Abs 2 IFG:** „Wird gegen einen solchen Bescheid Beschwerde erhoben, wie auch im Fall der
  Erhebung einer Säumnisbeschwerde, hat das Verwaltungsgericht binnen zwei Monaten zu entscheiden. Die
  Frist zur Erlassung einer Beschwerdevorentscheidung (§ 14 des Verwaltungsgerichtsverfahrensgesetzes –
  VwGVG, BGBl. I Nr. 33/2013) beträgt drei Wochen. § 16 Abs. 1 VwGVG ist nicht anzuwenden; die Behörde
  hat dem Verwaltungsgericht die Beschwerde unter Anschluss der Akten des Verwaltungsverfahrens
  unverzüglich vorzulegen.“
* **§ 11 Abs 3 IFG:** „Im Fall der rechtswidrigen Nichtgewährung des Zugangs zu Informationen hat das
  Verwaltungsgericht auszusprechen, dass und in welchem Umfang Zugang zu gewähren ist.“
* **§ 12 Abs 1 IFG:** „Anbringen (Informationsbegehren), Anträge auf Informationserteilung und
  sonstige Anträge im Verfahren zur Informationserteilung, Informationen und Bescheide nach diesem
  Bundesgesetz sind von den Bundesverwaltungsabgaben und den Gebühren gemäß dem Gebührengesetz 1957,
  BGBl. Nr. 267/1957, befreit.“
* **§ 12 Abs 2 IFG** (Verfassungsbestimmung): „Anbringen (Informationsbegehren), Anträge auf
  Informationserteilung und sonstige Anträge im Verfahren zur Informationserteilung, Informationen und
  Bescheide nach diesem Bundesgesetz sind von den Verwaltungsabgaben der Länder und Gemeinden befreit.“
* **§ 14 Abs 1 IFG** (Auszug): „Über die Nichterteilung der Information durch Stiftungen, Fonds,
  Anstalten und Unternehmungen, soweit diese nicht mit der Besorgung von Geschäften der
  Bundesverwaltung oder der Landesverwaltung betraut sind, entscheidet 1. das
  Bundesverwaltungsgericht, wenn Stiftungen, Fonds oder Anstalten, die von Organen des Bundes oder von
  hiezu von Organen des Bundes bestellten Personen (Personengemeinschaften) verwaltet werden, oder
  Unternehmungen, an denen der Bund alleine oder gemeinsam mit anderen der Zuständigkeit des
  Rechnungshofes unterliegenden Rechtsträgern zu mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals
  beteiligt ist oder die der Bund allein oder gemeinsam mit anderen der Zuständigkeit des
  Rechnungshofes unterliegenden Rechtsträgern durch finanzielle oder sonstige wirtschaftliche oder
  organisatorische Maßnahmen tatsächlich beherrscht, die Information nicht erteilen; 2. im Übrigen das
  Verwaltungsgericht im Land. Sofern die Rechtssache nicht zur Zuständigkeit des
  Bundesverwaltungsgerichts gehört, ist jenes Verwaltungsgericht im Land örtlich zuständig, in dessen
  Sprengel die Stiftung, der Fonds, die Anstalt oder die Unternehmung ihren oder seinen Sitz hat. Lässt
  sich die Zuständigkeit danach nicht bestimmen, ist das Verwaltungsgericht im Land Wien örtlich
  zuständig.“
* **§ 14 Abs 2 Satz 1 IFG:** „Wurde die begehrte Information nicht erteilt, kann der Informationswerber
  binnen vier Wochen nach Ablauf der Frist zur Informationserteilung einen Antrag auf Entscheidung der
  Streitigkeit durch das Verwaltungsgericht stellen.“
* **§ 14 Abs 5 IFG:** „Ein solcher Antrag und Äußerungen im Verfahren sind unmittelbar beim
  Verwaltungsgericht einzubringen.“
* **§ 14 Abs 8 Satz 1 und 2 IFG:** „Über den Antrag hat das Verwaltungsgericht binnen zwei Monaten
  nach seinem Einlangen zu entscheiden. Im Fall der rechtswidrigen Nichtgewährung des Zugangs zu
  Informationen hat das Verwaltungsgericht auszusprechen, dass und in welchem Umfang Zugang zu gewähren
  ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IFG §11"` beim VwGH (8 Rechtssätze), `"IFG §6"` beim VfGH (kein Treffer).
* **VwGH Ro 2026/09/0012** (ECLI:AT:VWGH:2026:RO2026090012.J01), Rechtssatz: „Der VwGH schließt sich
  der Auslegung des VfGH im Erkenntnis VfGH 24.6.2026, G 43/2026 an: § 11 IFG stellt eine abschließende
  Regelung über den Rechtsschutz bei Nichtgewährung des Zugangs zu Informationen dar. Ein
  innergemeindlicher Instanzenzug gegen einen den Zugang zur Information im eigenen Wirkungsbereich einer
  Gemeinde nicht gewährenden Bescheid ist damit ausgeschlossen.“ Folge im Modell: Der Bescheid nach
  § 11 Abs 1 ist stets ein Bescheid des Organs; die Beschwerde geht an das Verwaltungsgericht, nie an
  ein Gemeindeorgan.
* **VwGH Ra 2026/09/0032** (ECLI:AT:VWGH:2026:RA2026090032.L04), Rechtssatz: „Nach § 11 Abs. 3 IFG hat
  das VwG im Fall der rechtswidrigen Nichtgewährung des Zugangs zu Informationen auszusprechen, dass und
  in welchem Umfang Zugang zu gewähren ist. § 14 Abs. 8 IFG normiert betreffend private
  Informationspflichtige, dass diese unverzüglich den entsprechenden Rechtszustand herzustellen haben.
  Gemäß dem vom Verwaltungsgericht nach § 17 VwGVG anzuwendenden § 59 Abs. 2 AVG ist im Fall des
  Ausspruchs der Verbindlichkeit zu einer Leistung oder zur Herstellung eines bestimmten Zustands eine
  angemessene Frist zur Leistung zu bestimmen.“ Das Modell enthält diese Leistungsfrist nicht (die
  Länge bestimmt das Verwaltungsgericht).
* **VwGH Ra 2025/03/0009** (ECLI:AT:VWGH:2026:RA2025030009.L10): Das Verwaltungsgericht hat die
  betroffenen Unterlagen anzufordern, wenn sie nicht im Verwaltungsakt enthalten sind (nicht
  modelliert).
* **VwGH Fr 2026/09/0007** (9. November 2026, ECLI:AT:VWGH:2026:FR2026090007.F01 bis .F03 und .F06, § 11 Abs 2 IFG),
  F02: „Gemäß § 11 Abs. 2 IFG hat das VwG binnen zwei Monaten zu entscheiden; die Behörde hat dem VwG die
  Beschwerde unter Anschluss der Akten des Verwaltungsverfahrens unverzüglich vorzulegen.“ F03: „Ein auf einem
  rechtlich nicht zugelassenen Weg eingebrachtes Anbringen gilt als nicht eingebracht“ (E-Mail ist beim BVwG kein
  zulässiger Weg). F06: Legt die Behörde nicht unverzüglich auf zulässigem Weg vor, hat die Partei die Möglichkeit
  zur Vorlage der Beschwerde „mit der Rechtsfolge zu, dass die Entscheidungsfrist zu laufen beginnt“. Das Modell hat
  die Zwei-Monats-Frist des Verwaltungsgerichts nur gegenüber Privaten (§ 14 Abs 8); Vorlage und Beginn der Frist
  nach § 11 Abs 2 sind nicht modelliert (siehe „Nicht modelliert“).

## Befunde

* **Vier plus vier Wochen (`verlaengerung_mindestens_vier_wochen_mehr`, `ohne_mitteilung_keine_verlaengerung`):**
  Die Frist von vier Wochen kann nur um weitere vier Wochen verlängert werden, und nur, wenn die
  Verlängerung samt Gründen innerhalb der ersten Frist mitgeteilt wird. Eine spätere Mitteilung
  verlängert nichts.
* **Zwei Monate statt sechs (`saeumnis_nach_zwei_monaten`):** Die Säumnisbeschwerde gegen die Nichtgewährung
  ist nach zwei Monaten (nicht nach den sechs Monaten, die § 8 VwGVG sonst vorsieht) erhebbar, wenn der
  Bescheid auf den schriftlichen Antrag nicht erlassen wurde. Das Modell nutzt dafür
  `VwGVG.Beschwerde.saeumnisErhebbar`.
* **Bescheid nur auf Antrag (`kein_bescheid_ohne_schriftlichen_antrag`):** Ein Bescheid ist nur nach
  schriftlichem Antrag und Nichtgewährung zu erlassen.
* **Private: Antrag beim Gericht (`privat_antrag_frist_beginnt_nach_fristende`):** Gegenüber Privaten gibt
  es keinen Bescheid; binnen vier Wochen nach Ablauf der Frist zur Informationserteilung ist der Antrag
  unmittelbar beim Verwaltungsgericht zu stellen (§ 14 Abs 2 und 5). Die Frist beginnt erst mit dem
  Ende der Informationsfrist: Vorher ist der Antrag verfrüht (`privatAntragZulaessig`).
* **Gebührenfrei (`alles_gebuehrenfrei`):** Anbringen, Anträge, Informationen und Bescheide sind von
  Bundesverwaltungsabgaben, Gebühren nach dem Gebührengesetz und den Verwaltungsabgaben der Länder und
  Gemeinden befreit. Kosten für das Beschwerdeverfahren oder Kostenersatz für Kopien regelt § 12 nicht.
* **Gericht (`bvwg_bei_bundesbeteiligung`, `kein_sitz_wien`):** Bei Bundesbeteiligung (Verwaltung durch
  Organe des Bundes, Beteiligung ab 50 vH oder Beherrschung) entscheidet das Bundesverwaltungsgericht,
  sonst das Landesverwaltungsgericht des Sitzlandes, im Zweifel Wien.

**Annahmen:** Fristen werden nach `AVG/Fristen.lean` gerechnet (Wochen am gleichen Wochentag,
Monate zum gleichen Datum, Verschiebung nach § 33 Abs 2 AVG bei freiem Tag). Dass § 33 Abs 2 AVG auch die
Frist des § 8 Abs 1 IFG und die Entscheidungsfrist des § 11 verschiebt, ist eine Anwendung (das IFG
verweist in § 7 Abs 4 auf das EGVG, also auf das AVG), keine Aussage des IFG selbst und nicht durch
Rechtsprechung geprüft. Dasselbe gilt für die Fristen gegenüber Privaten (§ 14 Abs 2: vier Wochen für den
Antrag an das Verwaltungsgericht; § 14 Abs 8: zwei Monate Entscheidungsfrist des Gerichts): Das Modell
verschiebt sie nach § 33 Abs 2 AVG (für das Gericht über § 17 VwGVG), ohne dass das IFG oder eine Entscheidung
es sagt. Die verlängerte Frist nach § 8 Abs 2 rechnet das Modell vom bereits verschobenen Ende der ersten
Frist aus (Wortlaut: „weitere vier Wochen“), auch das ist eine Lesart. Der Zeitpunkt der „Nichtgewährung“ als Voraussetzung des Bescheidantrags ist
ein Parameter.

## Nicht modelliert

* Die Beschwerdevorentscheidung (drei Wochen, Abs 2), die Vorlagepflicht, die Entscheidungsfrist des
  Verwaltungsgerichts nach § 11 Abs 2 (zwei Monate; Beginn mit der Vorlage, auch durch die Partei, Fr 2026/09/0007),
  der Instanzenzug über das
  Verwaltungsgericht hinaus (Revision, Beschwerde an den VfGH), Wiedereinsetzung im Verfahren gegen
  Private (§ 14 Abs 2 Satz 2 mit § 71 AVG), der Inhalt des Antrags (§ 14 Abs 4), das Verfahren vor dem
  Verwaltungsgericht (§ 14 Abs 3, 6, 7), die Pflicht zur Herstellung des Rechtszustands (Abs 8 Satz 3).
* Die Zuständigkeit des Bundesverwaltungsgerichts oder Landesverwaltungsgerichts bei Beschwerden gegen
  Bescheide von Verwaltungsorganen (Art 131 B-VG), die Eingabengebühr nach der BuLVwG-EGebV (von § 12
  nicht erwähnt), Kostenersatz für Kopien und Datenträger.
* Das Verhältnis von Mitteilung der Nichtgewährung nach § 8 Abs 1 Satz 2 zum Bescheidantrag (wann der
  Antrag nach § 11 Abs 1 frühestens gestellt werden kann).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IFG.Verfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde
open AustrianLawLean.Grundlagen hiding Datum

/-! ## Frist für den Zugang (§ 8) -/

/-- § 8 Abs 1 IFG: Ende der Frist von vier Wochen nach Einlangen des Antrags beim zuständigen Organ
    (Wochen nach § 32 Abs 2, danach § 33 Abs 2 AVG; Anwendung, siehe Dateikopf). -/
def zugangsfristEnde (k : Kalender) (einlangen : Tag) : Tag := fristEndeWochen k einlangen 4

/-- § 8 Abs 2 IFG: Ende der um weitere vier Wochen verlängerten Frist (vom Ende der ersten Frist an). -/
def verlaengerteFristEnde (k : Kalender) (einlangen : Tag) : Tag :=
  fristEndeWochen k (zugangsfristEnde k einlangen) 4

/-- § 8 Abs 2 IFG: Die Verlängerung ist wirksam, wenn besondere Gründe oder der Fall des § 10 vorliegen
    (`gruende`) und die Verlängerung samt Gründen dem Antragsteller innerhalb der Frist nach Abs 1
    mitgeteilt wurde (`mitgeteilt`: Tag der Mitteilung; `none`: nicht mitgeteilt). -/
def verlaengerungWirksam (k : Kalender) (einlangen : Tag) (gruende : Bool) (mitgeteilt : Option Tag) : Bool :=
  gruende && (match mitgeteilt with
    | none => false
    | some t => decide (t ≤ zugangsfristEnde k einlangen))

/-- Ende der geltenden Frist: acht Wochen bei wirksamer Verlängerung, sonst vier. -/
def geltendeFristEnde (k : Kalender) (einlangen : Tag) (gruende : Bool) (mitgeteilt : Option Tag) : Tag :=
  if verlaengerungWirksam k einlangen gruende mitgeteilt then verlaengerteFristEnde k einlangen
  else zugangsfristEnde k einlangen

/-- Befund: Die Verlängerung bringt mindestens vier Wochen (28 Tage) mehr. -/
theorem verlaengerung_mindestens_vier_wochen_mehr (k : Kalender) (e : Tag) :
    zugangsfristEnde k e + 28 ≤ verlaengerteFristEnde k e := by
  have := verschiebe_nie_frueher k maxVerschiebung (zugangsfristEnde k e + 7 * 4)
  unfold verlaengerteFristEnde fristEndeWochen
  omega

/-- Befund: Ohne Mitteilung (oder ohne Gründe) gibt es keine Verlängerung. -/
theorem ohne_mitteilung_keine_verlaengerung (k : Kalender) (e : Tag) (g : Bool) :
    geltendeFristEnde k e g none = zugangsfristEnde k e := by
  simp [geltendeFristEnde, verlaengerungWirksam]

/-- Befund: Eine Mitteilung nach Ablauf der ersten Frist verlängert nichts. -/
theorem verspaetete_mitteilung_wirkungslos (k : Kalender) (e t : Tag) (g : Bool)
    (h : zugangsfristEnde k e < t) : geltendeFristEnde k e g (some t) = zugangsfristEnde k e := by
  have : ¬ t ≤ zugangsfristEnde k e := Nat.not_le.mpr h
  simp [geltendeFristEnde, verlaengerungWirksam, this]

/-- Befund: Die geltende Frist ist nie kürzer als vier Wochen. -/
theorem frist_mindestens_vier_wochen (k : Kalender) (e : Tag) (g : Bool) (m : Option Tag) :
    e + 28 ≤ geltendeFristEnde k e g m := by
  have h1 := verschiebe_nie_frueher k maxVerschiebung (e + 7 * 4)
  have h2 := verlaengerung_mindestens_vier_wochen_mehr k e
  have h3 : e + 28 ≤ zugangsfristEnde k e := by unfold zugangsfristEnde fristEndeWochen; omega
  unfold geltendeFristEnde
  split
  · exact Nat.le_trans h3 (Nat.le_trans (Nat.le_add_right _ 28) h2)
  · exact h3

/-- Beispiele: Antrag eingelangt am Freitag 4. Dezember 2026. Vier Wochen: Freitag 1. Jänner 2027 ist
    Neujahr, die Frist endet am Montag 4. Jänner 2027. Verlängerung mitgeteilt am 29. Dezember 2026
    (rechtzeitig) bis Montag 1. Februar 2027; mitgeteilt am 5. Jänner 2027 (verspätet) oder ohne Gründe
    bleibt es beim 4. Jänner. -/
theorem beispiele_frist :
    let e := tagNr 2026 12 4
    zugangsfristEnde kalender2026 e = tagNr 2027 1 4 ∧
    verlaengerteFristEnde kalender2026 e = tagNr 2027 2 1 ∧
    geltendeFristEnde kalender2026 e true (some (tagNr 2026 12 29)) = tagNr 2027 2 1 ∧
    geltendeFristEnde kalender2026 e true (some (tagNr 2027 1 4)) = tagNr 2027 2 1 ∧
    geltendeFristEnde kalender2026 e true (some (tagNr 2027 1 5)) = tagNr 2027 1 4 ∧
    geltendeFristEnde kalender2026 e false (some (tagNr 2026 12 29)) = tagNr 2027 1 4 ∧
    geltendeFristEnde kalender2026 e true none = tagNr 2027 1 4 := by
  decide

/-! ## Bescheid und Beschwerde gegen Verwaltungsorgane (§ 11) -/

/-- Der Antrag auf Bescheid nach § 11 Abs 1 IFG. -/
structure Bescheidantrag where
  /-- Datum des Einlangens des schriftlichen Antrags beim informationspflichtigen Organ. -/
  eingelangt : Datum
  /-- Der Antrag ist schriftlich. -/
  schriftlich : Bool
  /-- Der Zugang zur Information wurde nicht gewährt (§ 11 Abs 1; Zeitpunkt: Parameter). -/
  nichtGewaehrt : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 1 IFG: Ein Bescheid ist zu erlassen, wenn der Zugang nicht gewährt wird und der
    Informationswerber es schriftlich beantragt. -/
def bescheidZuErlassen (a : Bescheidantrag) : Bool := a.schriftlich && a.nichtGewaehrt

/-- § 11 Abs 1 IFG: Letzter Tag für den Bescheid: zwei Monate nach Einlangen des Antrags
    (`VwGVG.Beschwerde.entscheidungsfristEnde`, ohne Zeiten nach § 8 Abs 2 VwGVG). -/
def bescheidfristEnde (k : Kalender) (a : Bescheidantrag) : Tag :=
  entscheidungsfristEnde k a.eingelangt 2 0

/-- § 11 Abs 2 IFG, § 8 VwGVG: Die Säumnisbeschwerde ist erhebbar, wenn ein Bescheid zu erlassen war, die
    zwei Monate vorbei sind und das Organ nicht entschieden hat. -/
def saeumnisbeschwerdeErhebbar (k : Kalender) (a : Bescheidantrag) (entschieden : Bool) (heute : Tag) : Bool :=
  bescheidZuErlassen a && saeumnisErhebbar k a.eingelangt 2 0 entschieden heute

/-- Befund: Ohne schriftlichen Antrag oder ohne Nichtgewährung gibt es keine Säumnisbeschwerde. -/
theorem kein_bescheid_ohne_schriftlichen_antrag (k : Kalender) (a : Bescheidantrag) (ent : Bool) (h : Tag)
    (hs : a.schriftlich = false) : saeumnisbeschwerdeErhebbar k a ent h = false := by
  simp [saeumnisbeschwerdeErhebbar, bescheidZuErlassen, hs]

/-- Befund: Vor Ablauf der zwei Monate ist die Säumnisbeschwerde nicht erhebbar. -/
theorem saeumnis_nicht_vor_zwei_monaten (k : Kalender) (a : Bescheidantrag) (ent : Bool) (heute : Tag)
    (h : heute ≤ (plusMonate a.eingelangt 2).toTag) : saeumnisbeschwerdeErhebbar k a ent heute = false := by
  have := saeumnis_nicht_vor_fristende k a.eingelangt 2 0 ent heute (by omega)
  simp [saeumnisbeschwerdeErhebbar, this]

/-- Beispiele: Antrag auf Bescheid eingelangt am 8. Jänner 2027 (Freitag); zwei Monate: Montag
    8. März 2027, die Säumnisbeschwerde ist ab Dienstag 9. März erhebbar; schon am 8. März nicht; nach
    entschiedener Sache nicht; ohne Schriftlichkeit oder Nichtgewährung nicht. Statt zwei Monaten würde
    § 8 VwGVG sonst sechs Monate verlangen (siehe `VwGVG/Beschwerde.lean`). Beschwerde gegen den am
    10. März 2027 zugestellten Bescheid: Frist bis 7. April 2027. -/
theorem saeumnis_nach_zwei_monaten :
    let a : Bescheidantrag := { eingelangt := ⟨2027, 1, 8⟩, schriftlich := true, nichtGewaehrt := true }
    bescheidfristEnde kalender2026 a = tagNr 2027 3 8 ∧
    saeumnisbeschwerdeErhebbar kalender2026 a false (tagNr 2027 3 8) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 a false (tagNr 2027 3 9) = true ∧
    saeumnisbeschwerdeErhebbar kalender2026 a true (tagNr 2027 3 9) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 { a with schriftlich := false } false (tagNr 2027 3 9) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 { a with nichtGewaehrt := false } false (tagNr 2027 3 9) = false ∧
    saeumnisErhebbar kalender2026 a.eingelangt 6 0 false (tagNr 2027 3 9) = false ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2027 3 10)) (tagNr 2027 4 7) = .zulaessig ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2027 3 10)) (tagNr 2027 4 8) = .verspaetet := by
  decide

/-! ## Private Informationspflichtige: Antrag an das Verwaltungsgericht (§ 14) -/

/-- Welches Verwaltungsgericht entscheidet (§ 14 Abs 1)? -/
inductive Gericht where
  /-- Bundesverwaltungsgericht (§ 14 Abs 1 Z 1). -/
  | bvwg
  /-- Verwaltungsgericht im Land, Sitzland (§ 14 Abs 1 Z 2). -/
  | lvwg (land : Bundesland)
  deriving DecidableEq, Repr

/-- § 14 Abs 1 IFG: Das Bundesverwaltungsgericht entscheidet bei Bundesbeteiligung (`bundesbeteiligt`:
    Stiftung, Fonds oder Anstalt wird von Organen des Bundes verwaltet, oder eine Unternehmung steht zu
    mindestens 50 vH im Bund-Eigentum oder wird vom Bund beherrscht), sonst das Verwaltungsgericht des
    Landes, in dem der Sitz liegt; lässt sich das nicht bestimmen (`none`), Wien. -/
def zustaendigesGericht (bundesbeteiligt : Bool) (sitz : Option Bundesland) : Gericht :=
  if bundesbeteiligt then .bvwg else .lvwg (sitz.getD .wien)

/-- Befund: Bei Bundesbeteiligung entscheidet stets das Bundesverwaltungsgericht. -/
theorem bvwg_bei_bundesbeteiligung (s : Option Bundesland) : zustaendigesGericht true s = .bvwg := by
  simp [zustaendigesGericht]

/-- Befund: Ohne Bundesbeteiligung und ohne bestimmbaren Sitz entscheidet das Verwaltungsgericht
    Wien. -/
theorem kein_sitz_wien : zustaendigesGericht false none = .lvwg .wien := by
  simp [zustaendigesGericht]

/-- § 14 Abs 2 IFG: Ende der Frist für den Antrag an das Verwaltungsgericht: vier Wochen nach Ablauf der
    Frist zur Informationserteilung (`fristEnde`, siehe `geltendeFristEnde`). -/
def privatAntragFristEnde (k : Kalender) (fristEnde : Tag) : Tag := fristEndeWochen k fristEnde 4

/-- § 14 Abs 2 IFG: Der Antrag ist zulässig, wenn die Information nicht erteilt wurde, die Frist zur
    Informationserteilung abgelaufen ist (der Antrag kommt frühestens am Tag danach) und die Frist von
    vier Wochen noch nicht vorbei ist. -/
def privatAntragZulaessig (k : Kalender) (fristEnde : Tag) (erteilt : Bool) (antragTag : Tag) : Bool :=
  !erteilt && decide (fristEnde < antragTag) && decide (antragTag ≤ privatAntragFristEnde k fristEnde)

/-- § 14 Abs 8 Satz 1 IFG: Ende der Entscheidungsfrist des Verwaltungsgerichts: zwei Monate nach Einlangen
    des Antrags (unmittelbar beim Verwaltungsgericht, § 14 Abs 5). -/
def privatGerichtsfristEnde (k : Kalender) (eingelangt : Datum) : Tag :=
  entscheidungsfristEnde k eingelangt 2 0

/-- Befund: Vor Ablauf der Frist zur Informationserteilung ist der Antrag nie zulässig. -/
theorem privat_antrag_frist_beginnt_nach_fristende (k : Kalender) (f : Tag) (erteilt : Bool) (t : Tag)
    (h : t ≤ f) : privatAntragZulaessig k f erteilt t = false := by
  have : ¬ f < t := Nat.not_lt.mpr h
  simp [privatAntragZulaessig, this]

/-- Befund: Wurde die Information erteilt, ist der Antrag nie zulässig. -/
theorem privat_antrag_nicht_wenn_erteilt (k : Kalender) (f t : Tag) :
    privatAntragZulaessig k f true t = false := by
  simp [privatAntragZulaessig]

/-- Beispiele: Die Informationsfrist der GmbH endete am Montag 4. Jänner 2027. Der Antrag am 4. Jänner
    ist verfrüht, am 5. Jänner zulässig, bis Montag 1. Februar 2027 (vier Wochen), am 2. Februar zu spät.
    Zuständiges Gericht: Landes-GmbH mit Sitz in Graz: Verwaltungsgericht Steiermark; Bundes-GmbH:
    Bundesverwaltungsgericht. Das Gericht entscheidet bei Einlangen am 5. Jänner bis Freitag
    5. März 2027. -/
theorem beispiele_privat_rechtsschutz :
    let f := tagNr 2027 1 4
    privatAntragFristEnde kalender2026 f = tagNr 2027 2 1 ∧
    privatAntragZulaessig kalender2026 f false (tagNr 2027 1 4) = false ∧
    privatAntragZulaessig kalender2026 f false (tagNr 2027 1 5) = true ∧
    privatAntragZulaessig kalender2026 f false (tagNr 2027 2 1) = true ∧
    privatAntragZulaessig kalender2026 f false (tagNr 2027 2 2) = false ∧
    privatAntragZulaessig kalender2026 f true (tagNr 2027 1 5) = false ∧
    zustaendigesGericht false (some .steiermark) = .lvwg .steiermark ∧
    zustaendigesGericht true (some .steiermark) = .bvwg ∧
    privatGerichtsfristEnde kalender2026 ⟨2027, 1, 5⟩ = tagNr 2027 3 5 := by
  decide

/-! ## Kosten (§ 12) -/

/-- Schritte im Verfahren zur Informationserteilung (§ 12). -/
inductive Schritt where
  /-- Anbringen (Informationsbegehren). -/
  | informationsbegehren
  /-- Antrag auf Informationserteilung. -/
  | antrag
  /-- Sonstiger Antrag im Verfahren (etwa auf Bescheid, § 11 Abs 1). -/
  | sonstigerAntrag
  /-- Die Information selbst. -/
  | information
  /-- Bescheid nach dem IFG. -/
  | bescheid
  deriving DecidableEq, Repr

/-- Abgaben, von denen § 12 befreit. -/
inductive Abgabe where
  /-- Bundesverwaltungsabgaben (§ 12 Abs 1). -/
  | bundesverwaltungsabgabe
  /-- Gebühren nach dem Gebührengesetz 1957 (§ 12 Abs 1). -/
  | gebuehrGebG
  /-- Verwaltungsabgaben der Länder (§ 12 Abs 2, Verfassungsbestimmung). -/
  | verwaltungsabgabeLand
  /-- Verwaltungsabgaben der Gemeinden (§ 12 Abs 2, Verfassungsbestimmung). -/
  | verwaltungsabgabeGemeinde
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2 IFG: Ist der Schritt von der Abgabe befreit? -/
def befreit (_ : Schritt) (_ : Abgabe) : Bool := true

/-- Befund: Jeder Schritt im Verfahren zur Informationserteilung ist von jeder der vier Abgaben
    befreit. Nicht geregelt in § 12 sind Kostenersatz für Kopien oder Datenträger und Gebühren im
    Beschwerdeverfahren; das Modell sagt dazu nichts. -/
theorem alles_gebuehrenfrei (s : Schritt) (a : Abgabe) : befreit s a = true := by
  rfl

end AustrianLawLean.IFG.Verfahren
