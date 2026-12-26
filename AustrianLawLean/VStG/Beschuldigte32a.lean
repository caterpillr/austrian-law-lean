import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Zeugen

/-!
# Verteidiger, Vernehmung, Beratung statt Strafe, Zeugenbefreiung (§§ 32a, 33, 33a, 38 VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 32a (`NOR40205662`), § 33
(`NOR40261210`), § 33a (`NOR40205663`), § 38 (`NOR40205639`). § 32a und § 33 Abs 2 und 3 in der Fassung von BGBl. I Nr. 57/2018, § 33 Abs 2 in
der von BGBl. I Nr. 34/2024 (§ 69 Abs 23); § 33a seit 1. Jänner 2019 (§ 69 Abs 20 Z 2); § 38 seit 1. August 2018 (§ 69 Abs 21).

Zitate:
* **§ 32a Satz 1 VStG:** „Beschuldigte haben in jeder Lage des Verfahrens das Recht, mit einem Verteidiger Kontakt aufzunehmen, ihn zu bevollmächtigen und sich mit ihm zu besprechen, ohne dabei überwacht zu werden.“
* **§ 32a Satz 2 VStG:** „Als Verteidiger sind die in § 48 Abs. 1 Z 5 der Strafprozeßordnung 1975 – StPO, BGBl. Nr. 631/1975, genannten Personen zugelassen.“
* **§ 33 Abs 1 Satz 1 VStG:** „Jeder Beschuldigte ist bei Beginn seiner ersten Vernehmung über den Vornamen und den Familiennamen, Tag und Ort der Geburt, die Staatsangehörigkeit, den Personenstand, die Beschäftigung und den Wohnort sowie über die Einkommens- und Vermögensverhältnisse und allfällige Sorgepflichten zu befragen.“
* **§ 33 Abs 1 Satz 2 VStG:** „Sind die Angaben darüber schon in den Akten enthalten, so sind sie dem Beschuldigten zur Anerkennung oder Richtigstellung vorzuhalten.“
* **§ 33 Abs 2 Satz 1 VStG:** „Der Beschuldigte ist, erforderlichenfalls unter Beiziehung eines Dolmetschers, in einer für ihn verständlichen Sprache zu informieren:“
* **§ 33 Abs 2 Z 1 VStG:** „über die gegen ihn erhobenen Anschuldigungen, und über das Recht, sich zur Sache zu äußern oder nicht auszusagen;“
* **§ 33 Abs 2 Z 2 VStG:** „über das Recht auf Beiziehung eines Verteidigers;“
* **§ 33 Abs 2 Z 3 VStG:** „über die Möglichkeit eines Verzichts auf das Recht auf Beiziehung eines Verteidigers, die möglichen Folgen eines solchen Verzichts und über die Möglichkeit, den Verzicht jederzeit während des Strafverfahrens zu widerrufen.“
* **§ 33 Abs 2 Schlussteil Satz 1 VStG:** „Eine Verzichtserklärung muss freiwillig und unmissverständlich abgegeben werden.“
* **§ 33 Abs 2 Schlussteil Satz 2 VStG:** „Die Erteilung der Information sowie ein allfälliger Verzicht auf das Recht auf Beiziehung eines Verteidigers sind schriftlich festzuhalten.“
* **§ 33 Abs 3 Satz 1 VStG:** „Der Beschuldigte darf zur Beantwortung der an ihn gestellten Fragen nicht gezwungen werden.“
* **§ 33 Abs 3 Satz 2 VStG:** „Er darf nicht durch Zwangsmittel, Drohungen, Versprechungen oder Vorspiegelungen zu Äußerungen genötigt oder bewogen werden.“
* **§ 33 Abs 3 Satz 3 VStG:** „Die Stellung von Fragen, in welchen eine nicht zugestandene Tatsache als bereits zugestanden angenommen wird, ist nicht zulässig.“
* **§ 33 Abs 3 Satz 4 VStG:** „Fragen, wodurch Umstände vorgehalten werden, die erst durch die Antwort festgestellt werden sollen, dürfen erst dann gestellt werden, wenn der Befragte nicht in anderer Weise zu einer Erklärung über dieselben geführt werden konnte; die Fragen sind in solchen Fällen wörtlich in die Niederschrift aufzunehmen.“
* **§ 33 Abs 3 Satz 5 VStG:** „Der Beschuldigte darf nicht durch Zwangsstrafen zur Herausgabe von Tatgegenständen und Beweismitteln verhalten werden.“
* **§ 38 VStG:** „Die Angehörigen (§ 36a AVG) des Beschuldigten, die mit seiner Obsorge betrauten Personen, sein Erwachsenenvertreter, sein Vorsorgebevollmächtigter nach Wirksamwerden der Vorsorgevollmacht oder die von ihm in einer dieser Eigenschaften vertretenen Person sind von der Aussagepflicht befreit.“
* **§ 33a Abs 1 VStG:** „Stellt die Behörde eine Übertretung fest und sind die Bedeutung des strafrechtlich geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat und das Verschulden des Beschuldigten gering, so hat ihn die Behörde, soweit die Verwaltungsvorschriften nicht anderes bestimmen, mit dem Ziel einer möglichst wirksamen Beendigung des strafbaren Verhaltens oder der strafbaren Tätigkeiten zu beraten und ihn schriftlich unter Angabe der festgestellten Sachverhalte aufzufordern, innerhalb einer angemessenen Frist den den Verwaltungsvorschriften und behördlichen Verfügungen entsprechenden Zustand herzustellen.“
* **§ 33a Abs 2 VStG:** „Wird der schriftlichen Aufforderung innerhalb der von der Behörde festgelegten oder erstreckten Frist entsprochen, dann ist die weitere Verfolgung einer Person wegen jener Übertretungen, betreffend welche der den Rechtsvorschriften und behördlichen Verfügungen entsprechende Zustand hergestellt worden ist, unzulässig.“
* **§ 33a Abs 3 VStG:** „Die Intensität der Beeinträchtigung des strafrechtlich geschützten Rechtsgutes ist jedenfalls nicht gering, wenn die Übertretung nachteilige Auswirkungen auf Personen oder Sachgüter bewirkt hat oder das Auftreten solcher Auswirkungen bei auch nur kurzem Andauern des strafbaren Verhaltens oder der strafbaren Tätigkeiten zu erwarten ist.“
* **§ 33a Abs 4 VStG:** „Die Intensität der Beeinträchtigung des strafrechtlich geschützten Rechtsgutes gilt als gering, wenn geringfügige Abweichungen von technischen Maßen festgestellt wurden und keine der im Abs. 3 genannten Umstände vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: VwGH (§ 33a acht Treffer) und OGH (§ 33 ein Treffer). §§ 32a, 33 und 38: VwGH nicht abgefragt. LVwG (§ 33a 14 Treffer): nur Kurztexte gesehen.

* **VwGH Ra 2020/16/0165** (`ECLI:AT:VWGH:2021:RA2020160165.L03`): »Damit werden in erster Linie sogenannte Dauerdelikte angesprochen«. Einordnung: §33a zielt auf die Herstellung des Zustands; Parameter `herstellbar`.
* **VwGH Ra 2025/06/0122** (`ECLI:AT:VWGH:2025:RA2025060122.L01`): »weil die Bedeutung des durch die Strafbestimmungen des BStMG geschützten Rechtsgutes nicht gering im Sinne des § 33a Abs. 1 VStG ist«. Einordnung: Mautprellerei; Beispiel für die Wertung rechtsgutGering.
* **VwGH Ro 2018/02/0023** (`ECLI:AT:VWGH:2019:RO2018020023.J04`): »dass die juristische Person als Beschuldigte nach § 32 VStG anzusehen ist«. Einordnung: auch für juristische Personen gelten die Verteidigungsrechte; das Modell unterscheidet nicht.
* **OGH RS0082326** (`ECLI:AT:OGH0002:1985:RS0082326`): »sich überhaupt nicht oder nicht wahrheitsgemäß verantworten zu müssen«. Einordnung: Aussagefreiheit (§ 33 Abs 2 Z 1).

## Befunde

* **Befund:** Bei geringem Gewicht muss die Behörde zuerst beraten und eine Frist setzen; wird der schriftlichen Aufforderung entsprochen, darf sie
  nicht mehr verfolgen (`verfolgungUnzulaessig`, `zustand_rechtzeitig_keine_strafe`), außer in den Fällen des Abs 5 (`ausschluss_nie_unzulaessig`).
* **Befund:** § 33a Abs 5 ist in `UWG/KennzeichnungUndZoll` (`beratungAusgeschlossen`) modelliert; sein Ergebnis geht hier als `ausschluss` ein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 33 Abs 3 Satz 4, „wörtlich in die Niederschrift“:** Ob eine Verletzung dieser Pflicht die Frage selbst unzulässig macht, sagt das Gesetz
  nicht. Das Modell rechnet nur, ob die Frage gestellt werden darf.

Die Frist nach § 33a Abs 2 wird ab der Zustellung der schriftlichen Aufforderung gerechnet; § 33a Abs 1 und 2 nennen nur die Behörde und die
schriftliche Aufforderung, eine mündliche Beratung an Ort und Stelle durch Organe löst die Folge des Abs 2 nicht aus. Weitere Gründe, die
Aussage zu verweigern, stehen in § 49 AVG (`AVG/Zeugen`), der über § 24 VStG gilt.

## Nicht modelliert

* § 33 Abs 1 (Befragung zu den Personalien), § 48 Abs 1 Z 5 StPO (Liste der Verteidiger), § 36a AVG (Angehörige). Eine Erstreckung der Frist
  zählt in der Zahl der Fristtage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32a, 33, 33a, 38 VStG, VwGH Ra 2025/06/0122, Ra 2020/16/0165 | `zwang_verboten`, `verzicht_freiwillig_und_klar`, `beraten_nur_bei_allem_gering`, `zustand_rechtzeitig_keine_strafe`, `aussagebefreit_nach_38`

namespace AustrianLawLean.VStG.Beschuldigte32a

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.AVG.Zeugen (Weigerung musterWeigerung)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Verteidiger (§ 32a) -/

/-- § 32a: Beschuldigte dürfen jederzeit Verteidiger kontaktieren und unüberwacht besprechen; zugelassen sind die in § 48 Abs 1 Z 5 StPO
    genannten Personen. Ergebnis: Ist das Gespräch mit dieser Person rechtmäßig möglich (unüberwacht)?
    * @key 10005770/p32a/t1/satz1
    * @key 10005770/p32a/t1/satz2 -/
def verteidigungGewahrt (personNachStpo : Wertung) (ueberwacht : Bool) : Wertung :=
  if ueberwacht then .nein else personNachStpo

/-- **§ 32a:** Überwachung verletzt das Recht; ein Verteidiger muss zum Kreis der StPO gehören. -/
theorem verteidiger_unueberwacht :
    verteidigungGewahrt .ja false = .ja ∧ verteidigungGewahrt .ja true = .nein ∧ verteidigungGewahrt .nein false = .nein := by decide

/-! ## Vernehmung (§ 33) -/

/-- Die Information nach § 33 Abs 2. -/
structure Belehrung33 where
  anschuldigungenUndSchweigerecht : Bool
  verteidiger : Bool
  verzichtFolgenUndWiderruf : Bool
  verstaendlicheSprache : Bool
  schriftlichFestgehalten : Bool
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Z 1 bis 3 und Schlussteil Satz 2: vollständige, verständliche und schriftlich festgehaltene Information.
    * @key 10005770/p33/abs2/satz1
    * @key 10005770/p33/abs2/z1
    * @key 10005770/p33/abs2/z2
    * @key 10005770/p33/abs2/z3
    * @key 10005770/p33/abs2/s1/satz2
    * @nicht-modelliert 10005770/p33/abs1/satz1: Katalog der Befragung zu den Personalien ohne Rechtsfolge
    * @nicht-modelliert 10005770/p33/abs1/satz2: Vorhalt aktenkundiger Angaben ohne Rechtsfolge -/
def belehrungVollstaendig (b : Belehrung33) : Bool :=
  b.anschuldigungenUndSchweigerecht && b.verteidiger && b.verzichtFolgenUndWiderruf && b.verstaendlicheSprache && b.schriftlichFestgehalten

/-- § 33 Abs 2 Schlussteil Satz 1 und Z 3: Der Verzicht auf den Verteidiger wirkt nur freiwillig und unmissverständlich und ist jederzeit
    widerrufbar. `informiert`: die Information nach Abs 2 ist erteilt (`belehrungVollstaendig`); ohne sie sagt das Gesetz nicht, ob der
    Verzicht wirkt.
    * @key 10005770/p33/abs2/s1/satz1 -/
def verzichtWirksam (freiwillig unmissverstaendlich : Wertung) (informiert widerrufen : Bool) : Wertung :=
  if widerrufen then .nein
  else match und freiwillig unmissverstaendlich with
    | .nein => .nein
    | v => if informiert then v else .offen

/-- **§ 33 Abs 2:** Der Verzicht braucht beides und endet mit dem Widerruf; ohne die Information ist seine Wirkung offen. -/
theorem verzicht_freiwillig_und_klar :
    verzichtWirksam .ja .ja true false = .ja ∧ verzichtWirksam .ja .nein true false = .nein ∧ verzichtWirksam .ja .ja true true = .nein ∧
    verzichtWirksam .ja .ja (belehrungVollstaendig ⟨true, true, true, true, false⟩) false = .offen := by decide

/-- Womit auf den Beschuldigten eingewirkt wird. -/
inductive Methode where
  | zwangsmittel
  | drohung
  | versprechung
  | vorspiegelung
  /-- Frage, die eine nicht zugestandene Tatsache als zugestanden annimmt. -/
  | unterstellendeFrage
  /-- Zwangsstrafe zur Herausgabe von Tatgegenständen oder Beweismitteln. -/
  | zwangsstrafeHerausgabe
  | offeneFrage
  deriving DecidableEq, Repr

/-- § 33 Abs 3 Satz 1 bis 3 und 5: Ist die Einwirkung zulässig?
    * @key 10005770/p33/abs3/satz1
    * @key 10005770/p33/abs3/satz2
    * @key 10005770/p33/abs3/satz3
    * @key 10005770/p33/abs3/satz5 -/
def methodeZulaessig : Methode → Bool
  | .offeneFrage => true
  | _ => false

/-- § 33 Abs 3 Satz 4: Vorhaltende Fragen erst, wenn der Befragte nicht anders zur Erklärung geführt werden konnte.
    * @key 10005770/p33/abs3/satz4 -/
def vorhaltFrageZulaessig (weg : Methode) (andersNichtMoeglich : Wertung) : Wertung :=
  if methodeZulaessig weg then andersNichtMoeglich else .nein

/-- **§ 33 Abs 3:** Zwang, Drohung, Versprechung, Vorspiegelung und unterstellende Fragen sind unzulässig. -/
theorem zwang_verboten :
    methodeZulaessig .zwangsmittel = false ∧ methodeZulaessig .drohung = false ∧ methodeZulaessig .versprechung = false ∧
    methodeZulaessig .vorspiegelung = false ∧ methodeZulaessig .unterstellendeFrage = false ∧ methodeZulaessig .zwangsstrafeHerausgabe = false ∧
    methodeZulaessig .offeneFrage = true ∧ vorhaltFrageZulaessig .offeneFrage .nein = .nein ∧
    vorhaltFrageZulaessig .offeneFrage .ja = .ja ∧ vorhaltFrageZulaessig .drohung .ja = .nein := by decide

/-! ## Beratung statt Strafe (§ 33a) -/

/-- Die Gewichtung der Tat. -/
structure Gewicht where
  rechtsgutGering : Wertung
  /-- Beurteilung der Behörde zur Intensität, soweit Abs 3 und 4 nichts sagen. -/
  intensitaetGering : Wertung
  verschuldenGering : Wertung
  /-- Nachteilige Auswirkungen bewirkt oder bei auch nur kurzem Andauern zu erwarten (Abs 3). -/
  auswirkungen : Wertung
  /-- Geringfügige Abweichung von technischen Maßen (Abs 4). -/
  technischGering : Wertung
  deriving DecidableEq, Repr

/-- § 33a Abs 3 und 4: Ist die Intensität gering? Abs 3 schließt „gering“ aus; Abs 4 gilt nur ohne die Umstände des Abs 3.
    * @key 10005770/p33a/abs3
    * @key 10005770/p33a/abs4 -/
def intensitaetGering33a (g : Gewicht) : Wertung :=
  und (nicht g.auswirkungen) (oder g.technischGering g.intensitaetGering)

/-- Seit diesem Tag gilt § 33a (§ 69 Abs 20 Z 2). -/
def ab2019 : Tag := tagNr 2019 1 1

/-- § 33a Abs 1: Muss die Behörde zuerst beraten und eine Frist setzen? `tag`: Feststellung der Übertretung; `andereRegel`: die
    Verwaltungsvorschrift bestimmt anderes. `ausschluss`: ein Fall des Abs 5 (`UWG.KennzeichnungUndZoll.beratungAusgeschlossen`). `herstellbar`:
    der Zustand kann noch hergestellt werden (VwGH Ra 2020/16/0165). `none` vor 2019.
    * @key 10005770/p33a/abs1 -/
def zuerstBeraten (tag : Tag) (g : Gewicht) (andereRegel : Bool) (ausschluss herstellbar : Wertung) : Option Wertung :=
  if tag < ab2019 then none
  else some (if andereRegel then .offen
    else und herstellbar (und (nicht ausschluss) (und g.rechtsgutGering (und (intensitaetGering33a g) g.verschuldenGering))))

/-- **§ 33a Abs 1, 3 und 4:** Alle drei Gewichte müssen gering sein; nachteilige Auswirkungen schließen das aus; ein vollendetes Delikt, dessen
    Zustand nicht mehr hergestellt werden kann, führt nicht zur Beratung; vor 2019 gibt es die Regel nicht. -/
theorem beraten_nur_bei_allem_gering :
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .ja = some .ja ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .ja, .ja⟩ false .nein .ja = some .nein ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .nein, .ja, .nein, .ja⟩ false .nein .ja = some .ja ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.nein, .ja, .ja, .nein, .nein⟩ false .nein .ja = some .nein ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .ja .ja = some .nein ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .nein = some .nein ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ true .nein .ja = some .offen ∧
    zuerstBeraten (tagNr 2019 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .ja = some .ja ∧
    zuerstBeraten (tagNr 2018 12 31) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .ja = none := by decide

/-- § 33a Abs 2: Macht die Herstellung des Zustands die Verfolgung unzulässig? Nur, wenn Abs 5 nicht greift (`ausschluss`), die Behörde
    schriftlich aufgefordert hat (`schriftlich`) und der Zustand bis zum Ende der Frist hergestellt ist. Die Frist zählt ab der Zustellung
    (`zugestellt`, `fristTage` samt Erstreckung); zwischen ihrem letzten Tag und dem nach § 33 Abs 2 AVG verschobenen Tag ist es offen.
    `none` vor 2019.
    * @key 10005770/p33a/abs2 -/
def verfolgungUnzulaessig (kal : Fristkalender) (ausschluss : Wertung) (schriftlich : Bool) (zugestellt : Tag) (fristTage : Nat)
    (hergestellt : Tag) : Option Wertung :=
  if zugestellt < ab2019 then none
  else some (und (nicht ausschluss)
    (if !schriftlich then .nein
     else if hergestellt ≤ zugestellt + fristTage then .ja
     else if hergestellt ≤ (Regel.avg33.ende kal (zugestellt + fristTage)).spaet then .offen
     else .nein))

/-- **§ 33a Abs 2:** Zustellung am Freitag, 4. Dezember 2026, 15 Tage: Ende Samstag, 19. Dezember; rechtzeitig bis dahin, am Sonntag und
    Montag offen, ab Dienstag nicht mehr. -/
theorem zustand_rechtzeitig_keine_strafe :
    verfolgungUnzulaessig {} .nein true (tagNr 2026 12 4) 15 (tagNr 2026 12 19) = some .ja ∧
    verfolgungUnzulaessig {} .nein true (tagNr 2026 12 4) 15 (tagNr 2026 12 21) = some .offen ∧
    verfolgungUnzulaessig {} .nein true (tagNr 2026 12 4) 15 (tagNr 2026 12 22) = some .nein ∧
    verfolgungUnzulaessig {} .nein true (tagNr 2018 12 31) 15 (tagNr 2019 1 2) = none ∧
    verfolgungUnzulaessig {} .nein true (tagNr 2019 1 1) 15 (tagNr 2019 1 2) = some .ja := by decide

/-- **§ 33a Abs 5:** Bei einem ausgeschlossenen Delikt oder ohne schriftliche Aufforderung sperrt die Herstellung die Verfolgung nicht. -/
theorem ausschluss_nie_unzulaessig :
    verfolgungUnzulaessig {} .ja true (tagNr 2026 12 4) 15 (tagNr 2026 12 10) = some .nein ∧
    verfolgungUnzulaessig {} .offen true (tagNr 2026 12 4) 15 (tagNr 2026 12 10) = some .offen ∧
    verfolgungUnzulaessig {} .nein false (tagNr 2026 12 4) 15 (tagNr 2026 12 10) = some .nein := by decide

/-! ## Zeugen (§ 38) -/

/-- Wer nach § 38 in Betracht kommt. -/
inductive Zeuge where
  /-- Angehöriger (§ 36a AVG). -/
  | angehoeriger
  | obsorge
  | erwachsenenvertreter
  /-- Vorsorgebevollmächtigter; `wirksam` sagt, ob die Vollmacht wirksam ist. -/
  | vorsorgebevollmaechtigter (wirksam : Bool)
  /-- Person, die der Beschuldigte in einer dieser Eigenschaften vertritt. -/
  | vertreteneDesBeschuldigten
  | sonst
  deriving DecidableEq, Repr

/-- § 38: Befreit § 38 den Zeugen von der Aussagepflicht? Für andere Zeugen sagt § 38 nichts (`offen`): Sie können nach § 49 AVG
    verweigern (`AVG/Zeugen`).
    * @key 10005770/p38/t1 -/
def befreitNach38 : Zeuge → Wertung
  | .angehoeriger | .obsorge | .erwachsenenvertreter | .vertreteneDesBeschuldigten => .ja
  | .vorsorgebevollmaechtigter w => if w then .ja else .offen
  | .sonst => .offen

/-- **§ 38 und § 49 AVG:** Der Vorsorgebevollmächtigte ist erst nach Wirksamwerden der Vollmacht befreit; wer nicht unter § 38 fällt, kann
    nach § 49 AVG dennoch ein Weigerungsrecht haben (etwa beim geheimen Wahlrecht). -/
theorem aussagebefreit_nach_38 :
    befreitNach38 .angehoeriger = .ja ∧ befreitNach38 (.vorsorgebevollmaechtigter true) = .ja ∧
    befreitNach38 (.vorsorgebevollmaechtigter false) = .offen ∧ befreitNach38 .vertreteneDesBeschuldigten = .ja ∧
    befreitNach38 .sonst = .offen ∧ ({ musterWeigerung with wahlgeheimnis := true } : Weigerung).recht = .ja := by
  decide

end AustrianLawLean.VStG.Beschuldigte32a
