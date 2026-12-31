import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistungsfrist, Gefahrenübergang und Verzug bei Verbraucherverträgen (§§ 7a, 7b, 7c, 7d KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 7a (`NOR40162142`) und § 7b (`NOR40162143`) in der Fassung BGBl. I Nr. 33/2014, § 7c (`NOR40237231`) und § 7d (`NOR40237232`) in der
Fassung BGBl. I Nr. 175/2021.

Zitate:
* **§ 7a KSchG:** „Mangels anderer vertraglicher Vereinbarung hat der Unternehmer die Ware ohne unnötigen Aufschub, jedenfalls aber nicht
  später als 30 Tage nach Vertragsabschluss bereitzustellen oder – wenn die Übersendung der Ware vereinbart ist – beim Verbraucher
  abzuliefern.“
* **§ 7b KSchG:** „Wenn der Unternehmer die Ware übersendet, geht die Gefahr für den Verlust oder die Beschädigung der Ware erst auf den
  Verbraucher über, sobald die Ware an den Verbraucher oder an einen von diesem bestimmten, vom Beförderer verschiedenen Dritten
  abgeliefert wird. Hat aber der Verbraucher selbst den Beförderungsvertrag geschlossen, ohne dabei eine vom Unternehmer vorgeschlagene
  Auswahlmöglichkeit zu nützen, so geht die Gefahr bereits mit der Aushändigung der Ware an den Beförderer über. Mangels anderer
  Vereinbarung erwirbt der Verbraucher zugleich mit dem Gefahrenübergang das Eigentum an der Ware.“
* **§ 7c Abs 1 KSchG:** „Hat der Unternehmer seine Leistung trotz Fälligkeit nicht erbracht, so kann ihn der Verbraucher zur Leistung innerhalb
  einer den Umständen angemessenen Nachfrist auffordern. Erbringt der Unternehmer seine Leistung nicht innerhalb dieser Nachfrist, so kann
  der Verbraucher vom Vertrag zurücktreten.“
* **§ 7c Abs 2 KSchG:** „Bei einem Fixgeschäft kann der Verbraucher im Fall nicht fristgerechter Leistung sofort vom Vertrag zurücktreten. Ein
  Fixgeschäft liegt vor, wenn vereinbart wurde oder aus den den Vertragsabschluss begleitenden Umständen eindeutig zu erkennen ist, dass die
  Leistungserbringung binnen einer bestimmten Frist oder zu einem bestimmten Zeitpunkt für den Verbraucher von wesentlicher Bedeutung ist. Zu einem
  sofortigen Rücktritt ist der Verbraucher auch berechtigt, wenn der Unternehmer erklärt hat oder aus den Umständen eindeutig zu erkennen ist, dass er
  die Leistung nicht erbringen wird.“
* **§ 7c Abs 3 KSchG:** „Tritt der Verbraucher vom Vertrag zurück, so hat ihm der Unternehmer die aufgrund des Vertrags geleisteten Zahlungen
  unverzüglich zurückzuerstatten.“
* **§ 7d Abs 1 KSchG:** „Hat der Unternehmer eine digitale Leistung (§ 2 Z 1 bis 3, § 16 VGG) trotz Fälligkeit nicht bereitgestellt, so kann ihn der
  Verbraucher ohne Fristsetzung zur Bereitstellung auffordern. Stellt der Unternehmer die digitale Leistung nicht unverzüglich nach Aufforderung
  oder innerhalb einer allenfalls ausdrücklich vereinbarten Nachfrist bereit, so kann der Verbraucher vom Vertrag zurückzutreten. Ein sofortiger
  Rücktritt ist nach § 7c Abs. 2 möglich.“
* **§ 7d Abs 2 KSchG:** „Tritt der Verbraucher nach Abs. 1 vom Vertrag zurück, so gelten für die Rückerstattung der vom Verbraucher aufgrund des
  Vertrags geleisteten Zahlungen sowie für die sonstigen Pflichten der Vertragsparteien die §§ 24 bis 26 des Verbrauchergewährleistungsgesetzes
  entsprechend.“
* **§ 7d Abs 3 KSchG:** „Sobald der Verbraucher den Unternehmer vom Unterbleiben der Bereitstellung verständigt hat, können wirksam auch Vereinbarungen
  getroffen werden, die zum Nachteil des Verbrauchers von den Regelungen der vorstehenden Absätze abweichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §7a"`, `"KSchG §7b"`, `"KSchG §7c"` und `"KSchG §7d"` (Justiz): jeweils 0 Treffer. Zu diesen
Paragraphen wurde im RIS keine Rechtsprechung gefunden; auch nicht unter den Vorgängerbestimmungen, die nicht abgefragt wurden.

## Spannungen

* **„ohne dabei eine vom Unternehmer vorgeschlagene Auswahlmöglichkeit zu nützen“: Gefahrenübergang beim eigenen Beförderer, wenn der Unternehmer nichts vorgeschlagen hat.** Wortlaut: § 7b Satz 2 „Hat aber der Verbraucher selbst den Beförderungsvertrag geschlossen, ohne dabei eine vom Unternehmer vorgeschlagene Auswahlmöglichkeit zu nützen, so geht die Gefahr bereits mit der Aushändigung der Ware an den Beförderer über.“ (`NOR40162143`) Rechtsprechung: Keine gefunden (`ris.py judikatur "KSchG §7b"`: 0 Treffer). Unionsrecht: Nach Art 20 RL 2011/83 geht das Risiko mit der Übergabe an den Beförderer über, wenn der Verbraucher ihn beauftragt hat und der Unternehmer diese Möglichkeit nicht angeboten hat; das stützt die wörtliche Lesart. Modell: Ein Verbraucher, der selbst einen Beförderer beauftragt, wenn der Unternehmer gar keine Auswahl vorgeschlagen hat, „nützt“ wörtlich keine vorgeschlagene Auswahlmöglichkeit; dann geht die Gefahr schon bei der Aushändigung an den Beförderer über (`LesartAuswahl.woertlich`). Die Lesart `nurBeiVorschlag` verlangt, dass der Unternehmer eine Auswahl vorgeschlagen hat. Beide Lesarten ergeben dasselbe, außer wenn der Verbraucher selbst beauftragt hat und der Unternehmer keine Auswahl vorgeschlagen hat (`lesarten_weichen_nur_ohne_vorschlag_ab`). Das Modell entscheidet nicht und rechnet beide.

* **„Zu einem sofortigen Rücktritt ist der Verbraucher auch berechtigt“: vor Fälligkeit?** Wortlaut: § 7c Abs 2 Satz 3 „Zu einem sofortigen Rücktritt ist der Verbraucher auch berechtigt, wenn der Unternehmer erklärt hat oder aus den Umständen eindeutig zu erkennen ist, dass er die Leistung nicht erbringen wird.“ (`NOR40237231`); Abs 1 Satz 1 beginnt dagegen mit „trotz Fälligkeit“. Rechtsprechung zu § 7c: keine gefunden (`ris.py judikatur "KSchG §7c"`: 0 Treffer). Zu § 918 ABGB schon: Bei ernstlicher Weigerung, auch vor Fälligkeit, kann der Gläubiger ohne Nachfrist zurücktreten (OGH 3 Ob 382/59, RS0024465); Art 18 Abs 2 RL 2011/83 nennt die Weigerung als Fall ohne Nachfrist. Modell: Satz 3 nennt die Fälligkeit nicht. Die Lesart `auchVorFaelligkeit` gibt das Recht auch, bevor die Leistung fällig ist; die Lesart `nurBeiFaelligkeit` verlangt Fälligkeit (wie Abs 1). Sie unterscheiden sich genau bei Leistungsverweigerung vor Fälligkeit (`lesarten_7c_weichen_vor_faelligkeit_ab`). Das Modell entscheidet nicht.

## Befunde

* **§ 7a: 30 Tage sind die Obergrenze, wenn nichts anderes vereinbart ist (`ueber_30_tage_nie_rechtzeitig`, `grenze_30_tage_beidseitig`):** Am 30. Tag nach
  Vertragsabschluss ist die Leistung noch rechtzeitig (wenn kein unnötiger Aufschub vorliegt), am 31. Tag nie. Eine Vereinbarung schlägt die gesetzliche
  Frist (`vereinbarung_geht_vor`).
* **§ 7a: Bei vereinbarter Übersendung zählt der Tag der Ablieferung (`uebersendung_zaehlt_ablieferung`).**
* **§ 7b: Mit der Ablieferung geht die Gefahr über, beim eigenen Beförderer des Verbrauchers schon mit der Aushändigung an ihn; das Eigentum folgt dem
  Gefahrenübergang, wenn nichts anderes vereinbart ist (`eigentum_folgt_gefahr`).**
* **§ 7c: Fixgeschäft und Leistungsverweigerung geben das Rücktrittsrecht sofort (`fixgeschaeft_sofort`); sonst braucht es die Nachfrist und ihren Ablauf
  (`ohne_nachfrist_kein_ruecktritt`, `nachfrist_noch_nicht_abgelaufen_kein_ruecktritt`), und deren Angemessenheit ist eine Wertung (`nachfrist_offen`).**
  Wer geleistet hat, kann nicht zurücktreten (`erbracht_kein_ruecktritt`).
* **§ 7d: Bei digitalen Leistungen genügt die Aufforderung; ist keine Nachfrist vereinbart, entscheidet „unverzüglich“ (Wertung), sonst der Ablauf der Nachfrist
  mit beidseitiger Grenze (`digital_grenze_nachfrist`).** Abweichende Vereinbarungen gelten erst, nachdem der Verbraucher das Unterbleiben angezeigt hat
  (`abweichung_erst_nach_verstaendigung`).
* **Nicht-Leerheit:** `leistungsfrist_beispiele`, `gefahr_beispiele`, `ruecktritt_beispiele`, `digital_beispiele` erreichen alle Ausgänge der Entscheidungsfunktionen.

**Annahmen:** (1) Die 30 Tage rechnen ab dem Tag nach dem Vertragsabschluss ohne Kalender: Tag `abschluss + 30` ist der letzte rechtzeitige Tag (der
Wortlaut „nicht später als 30 Tage nach Vertragsabschluss“ regelt die Zählung nicht). (2) Eine Vereinbarung, die „anderer vertraglicher Vereinbarung“ entspricht, ersetzt die gesetzliche
Frist ganz, auch die Pflicht zur Leistung „ohne unnötigen Aufschub“ (Anwendung). (3) Die Aufforderung nach § 7d Abs 1 liegt vor; wann „unverzüglich“
verstrichen ist, ist Wertung. (4) Die Verständigung nach § 7d Abs 3 und die Vereinbarung am selben Tag gelten als in der richtigen Reihenfolge (`≤`).

## Nicht modelliert

* § 7a: Wann ein Aufschub „unnötig“ ist, ist Wertung (Parameter `unnoetigerAufschub`).
* § 7b: Die Abgrenzung, wer „Beförderer“ ist und was „abgeliefert“ heißt; die Rechtsfolgen des Gefahrenübergangs im Einzelnen (die Gefahrtragung selbst ist hier nur
  der Zeitpunkt); die Rechte gegen den Beförderer.
* § 7c Abs 1: Was „einer den Umständen angemessenen Nachfrist“ entspricht; Abs 3: Höhe und Zeitpunkt der Rückerstattung („unverzüglich“) und das Verhältnis zu § 4 und zum
  FAGG (nicht abgefragt).
* § 7d Abs 2: Der Verweis auf die §§ 24 bis 26 VGG ist nur zitiert; deren Rechtsfolgen sind nicht hier modelliert. Ob eine Leistung eine „digitale Leistung“ ist
  (§ 2 Z 1 bis 3, § 16 VGG), ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a, 7b, 7c, 7d KSchG (Leistungsfrist, Gefahrenübergang, Rücktritt bei Verzug, digitale Leistungen) | `grenze_30_tage_beidseitig`, `lesarten_weichen_nur_ohne_vorschlag_ab`, `lesarten_7c_weichen_vor_faelligkeit_ab`, `digital_grenze_nachfrist`, `abweichung_erst_nach_verstaendigung`

namespace AustrianLawLean.KSchG.Verzug

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Leistungsfrist (§ 7a KSchG) -/

/-- § 7a, Annahme 1: Die gesetzliche Frist beträgt 30 Tage. -/
def gesetzlicheFrist : Nat := 30

/-- § 7a: Der für die Frist maßgebliche Tag: bei vereinbarter Übersendung der Tag der Ablieferung beim Verbraucher, sonst der Tag der
    Bereitstellung. -/
def massgeblicherTag (uebersendungVereinbart : Bool) (bereitgestellt abgeliefert : Nat) : Nat :=
  if uebersendungVereinbart then abgeliefert else bereitgestellt

/-- § 7a: Ist die Leistung rechtzeitig? Mit vereinbartem Ende (Annahme 2) gilt dieses; sonst gilt die gesetzliche Frist (nie nach 30 Tagen) und,
    solange sie läuft, das Verbot unnötigen Aufschubs (Wertung). -/
def rechtzeitig (abschluss : Nat) (vereinbartesEnde : Option Nat) (leistungstag : Nat) (unnoetigerAufschub : Wertung) : Wertung :=
  match vereinbartesEnde with
  | some ende => ofBool (decide (leistungstag ≤ ende))
  | none => und (ofBool (decide (leistungstag ≤ abschluss + gesetzlicheFrist))) (nicht unnoetigerAufschub)

/-- Befund (§ 7a): Nach 30 Tagen ist die Leistung ohne Vereinbarung nie rechtzeitig, was auch immer über den Aufschub gewertet wird. -/
theorem ueber_30_tage_nie_rechtzeitig (a l : Nat) (u : Wertung) (h : a + 30 < l) : rechtzeitig a none l u = .nein := by
  have h' : ¬ l ≤ a + gesetzlicheFrist := by unfold gesetzlicheFrist; omega
  simp [rechtzeitig, h', ofBool, und]

/-- Befund (§ 7a), Grenze beidseitig: Am 30. Tag ist die Leistung ohne unnötigen Aufschub noch rechtzeitig, am 31. nicht mehr. -/
theorem grenze_30_tage_beidseitig (a : Nat) :
    rechtzeitig a none (a + 30) .nein = .ja ∧ rechtzeitig a none (a + 31) .nein = .nein := by
  have h1 : a + 30 ≤ a + gesetzlicheFrist := by unfold gesetzlicheFrist; omega
  have h2 : ¬ a + 31 ≤ a + gesetzlicheFrist := by unfold gesetzlicheFrist; omega
  simp [rechtzeitig, h1, h2, ofBool, und, nicht]

/-- Befund (§ 7a): Innerhalb der 30 Tage bleibt die Frage des unnötigen Aufschubs: Steht er fest, ist die Leistung nicht rechtzeitig; ist
    er offen, ist es auch das Ergebnis. -/
theorem innerhalb_30_tage_aufschub (a l : Nat) (h : l ≤ a + 30) :
    rechtzeitig a none l .ja = .nein ∧ rechtzeitig a none l .offen = .offen := by
  have h' : l ≤ a + gesetzlicheFrist := by unfold gesetzlicheFrist; omega
  simp [rechtzeitig, h', ofBool, und, nicht]

/-- Befund (§ 7a, „mangels anderer vertraglicher Vereinbarung“): Eine vereinbarte Frist geht vor, auch wenn sie länger als 30 Tage ist. -/
theorem vereinbarung_geht_vor (a ende l : Nat) (u : Wertung) (h : l ≤ ende) :
    rechtzeitig a (some ende) l u = .ja := by
  simp [rechtzeitig, h, ofBool]

/-- Befund (§ 7a): Ist die Übersendung vereinbart, zählt der Tag der Ablieferung, sonst der der Bereitstellung. -/
theorem uebersendung_zaehlt_ablieferung (b l : Nat) :
    massgeblicherTag true b l = l ∧ massgeblicherTag false b l = b := by
  simp [massgeblicherTag]

/-- Beispiele (alle Ausgänge): Vertrag am Tag 100 ohne Vereinbarung: Leistung am Tag 130 ohne Aufschub rechtzeitig, am Tag 131 nicht, am Tag 110
    mit festgestelltem unnötigem Aufschub nicht, bei offenem Aufschub offen. Vereinbartes Ende Tag 150: Tag 140 rechtzeitig, Tag 151 nicht. -/
theorem leistungsfrist_beispiele :
    rechtzeitig 100 none 130 .nein = .ja ∧ rechtzeitig 100 none 131 .nein = .nein ∧
    rechtzeitig 100 none 110 .ja = .nein ∧ rechtzeitig 100 none 110 .offen = .offen ∧
    rechtzeitig 100 (some 150) 140 .offen = .ja ∧ rechtzeitig 100 (some 150) 151 .nein = .nein := by
  decide

/-! ## Gefahrenübergang bei Übersendung (§ 7b KSchG) -/

/-- Das Ereignis, mit dem die Gefahr auf den Verbraucher übergeht. -/
inductive Ereignis where
  /-- Ablieferung an den Verbraucher oder an einen von ihm bestimmten, vom Beförderer verschiedenen Dritten (Satz 1). -/
  | ablieferung
  /-- Aushändigung der Ware an den Beförderer (Satz 2). -/
  | aushaendigungAnBefoerderer
  deriving DecidableEq, Repr

/-- Die Lesart der Wendung „ohne dabei eine vom Unternehmer vorgeschlagene Auswahlmöglichkeit zu nützen“ (siehe Spannungen). -/
inductive LesartAuswahl where
  /-- Wörtlich: Wer keine vorgeschlagene Auswahl nützt, erfüllt die Bedingung, auch wenn nichts vorgeschlagen wurde. -/
  | woertlich
  /-- Die Bedingung setzt voraus, dass der Unternehmer eine Auswahl vorgeschlagen hat. -/
  | nurBeiVorschlag
  deriving DecidableEq, Repr

/-- Sachverhalt einer Übersendung (§ 7b). Alle Felder sind Tatsachen. -/
structure Versendung where
  /-- Der Verbraucher hat selbst den Beförderungsvertrag geschlossen. -/
  verbraucherSchlossBefoerderungsvertrag : Bool
  /-- Der Unternehmer hat eine Auswahlmöglichkeit vorgeschlagen. -/
  unternehmerSchlugAuswahlVor : Bool
  /-- Der Verbraucher hat eine vorgeschlagene Auswahlmöglichkeit genützt. -/
  verbraucherNutzteAuswahl : Bool

/-- Eine Versendung ist wohlgeformt, wenn eine genützte Auswahl auch vorgeschlagen war. -/
def Versendung.wohlgeformt (v : Versendung) : Prop :=
  v.verbraucherNutzteAuswahl = true → v.unternehmerSchlugAuswahlVor = true

/-- § 7b Satz 1 und 2: Mit welchem Ereignis geht die Gefahr über? -/
def gefahrenuebergang (l : LesartAuswahl) (v : Versendung) : Ereignis :=
  let bedingung : Bool :=
    match l with
    | .woertlich => v.verbraucherSchlossBefoerderungsvertrag && !v.verbraucherNutzteAuswahl
    | .nurBeiVorschlag =>
        v.verbraucherSchlossBefoerderungsvertrag && v.unternehmerSchlugAuswahlVor && !v.verbraucherNutzteAuswahl
  if bedingung then .aushaendigungAnBefoerderer else .ablieferung

/-- § 7b Satz 3: Mangels anderer Vereinbarung erwirbt der Verbraucher das Eigentum zugleich mit dem Gefahrenübergang. -/
def eigentumserwerb (gefahr : Ereignis) (andereVereinbarung : Option Ereignis) : Ereignis :=
  andereVereinbarung.getD gefahr

/-- Befund (§ 7b Satz 3): Ohne andere Vereinbarung fallen Gefahrenübergang und Eigentumserwerb zusammen; mit Vereinbarung gilt sie. -/
theorem eigentum_folgt_gefahr (g e : Ereignis) :
    eigentumserwerb g none = g ∧ eigentumserwerb g (some e) = e := by
  simp [eigentumserwerb]

/-- Befund (§ 7b Satz 1): Hat der Verbraucher den Beförderungsvertrag nicht selbst geschlossen, geht die Gefahr mit der Ablieferung über, in
    jeder Lesart. -/
theorem fremder_befoerderer_ablieferung (l : LesartAuswahl) (v : Versendung) (h : v.verbraucherSchlossBefoerderungsvertrag = false) :
    gefahrenuebergang l v = .ablieferung := by
  cases l <;> simp [gefahrenuebergang, h]

/-- Befund (§ 7b Satz 2): Nützt der Verbraucher eine vorgeschlagene Auswahl, geht die Gefahr in jeder Lesart erst mit der Ablieferung über. -/
theorem genuetzte_auswahl_ablieferung (l : LesartAuswahl) (v : Versendung) (h : v.verbraucherNutzteAuswahl = true) :
    gefahrenuebergang l v = .ablieferung := by
  cases l <;> simp [gefahrenuebergang, h]

/-- Lesart (§ 7b Satz 2): Die beiden Lesarten weichen genau dann voneinander ab, wenn der Verbraucher selbst beauftragt hat und der Unternehmer
    nichts vorgeschlagen hat. -/
theorem lesarten_weichen_nur_ohne_vorschlag_ab (v : Versendung) (hw : v.wohlgeformt) :
    gefahrenuebergang .woertlich v ≠ gefahrenuebergang .nurBeiVorschlag v ↔
      (v.verbraucherSchlossBefoerderungsvertrag = true ∧ v.unternehmerSchlugAuswahlVor = false) := by
  obtain ⟨a, b, c⟩ := v
  unfold Versendung.wohlgeformt at hw
  cases a <;> cases b <;> cases c <;> simp_all [gefahrenuebergang]

/-- Beispiele (alle Ausgänge): Der Verbraucher beauftragt selbst, der Unternehmer hat nichts vorgeschlagen: wörtlich Aushändigung, nach der
    anderen Lesart Ablieferung. Der Unternehmer schlug etwas vor und der Verbraucher nützte es nicht: beide Aushändigung. Genützt: beide Ablieferung.
    Der Unternehmer beauftragt selbst: beide Ablieferung. -/
theorem gefahr_beispiele :
    gefahrenuebergang .woertlich ⟨true, false, false⟩ = .aushaendigungAnBefoerderer ∧
    gefahrenuebergang .nurBeiVorschlag ⟨true, false, false⟩ = .ablieferung ∧
    gefahrenuebergang .woertlich ⟨true, true, false⟩ = .aushaendigungAnBefoerderer ∧
    gefahrenuebergang .nurBeiVorschlag ⟨true, true, false⟩ = .aushaendigungAnBefoerderer ∧
    gefahrenuebergang .woertlich ⟨true, true, true⟩ = .ablieferung ∧
    gefahrenuebergang .nurBeiVorschlag ⟨true, true, true⟩ = .ablieferung ∧
    gefahrenuebergang .woertlich ⟨false, false, false⟩ = .ablieferung ∧
    gefahrenuebergang .nurBeiVorschlag ⟨false, false, false⟩ = .ablieferung := by
  decide

/-! ## Rücktritt bei Verzug (§ 7c KSchG) -/

/-- Die Lesart des § 7c Abs 2 Satz 3 (siehe Spannungen). -/
inductive LesartVerweigerung where
  /-- Der sofortige Rücktritt bei Leistungsverweigerung besteht auch vor Fälligkeit. -/
  | auchVorFaelligkeit
  /-- Er verlangt wie Abs 1 die Fälligkeit. -/
  | nurBeiFaelligkeit
  deriving DecidableEq, Repr

/-- Sachverhalt des Verzugs (§ 7c Abs 1 und 2). Die Angemessenheit der Nachfrist ist eine Wertung (Voreinstellung `offen`). -/
structure Verzugslage where
  /-- Die Leistung ist fällig. -/
  faellig : Bool
  /-- Der Unternehmer hat geleistet. -/
  erbracht : Bool
  /-- Der Verbraucher hat zur Leistung innerhalb einer Nachfrist aufgefordert. -/
  nachfristGesetzt : Bool
  /-- Die Nachfrist ist ohne Leistung abgelaufen. -/
  nachfristAbgelaufen : Bool
  /-- Die Nachfrist war den Umständen angemessen (Wertung). -/
  nachfristAngemessen : Wertung := .offen
  /-- Es wurde vereinbart, dass die Leistung binnen einer bestimmten Frist oder zu einem bestimmten Zeitpunkt wesentlich ist. -/
  fixgeschaeftVereinbart : Bool
  /-- Das ist aus den den Vertragsabschluss begleitenden Umständen eindeutig zu erkennen. -/
  fixgeschaeftEindeutigErkennbar : Bool
  /-- Die Leistung ist nicht fristgerecht erbracht (beim Fixgeschäft). -/
  nichtFristgerecht : Bool
  /-- Der Unternehmer hat erklärt oder es ist eindeutig zu erkennen, dass er die Leistung nicht erbringen wird. -/
  leistungVerweigert : Bool

/-- § 7c Abs 2 Satz 2: Fixgeschäft, wenn vereinbart oder eindeutig zu erkennen. -/
def Verzugslage.fixgeschaeft (l : Verzugslage) : Bool := l.fixgeschaeftVereinbart || l.fixgeschaeftEindeutigErkennbar

/-- § 7c Abs 2: Besteht ein Recht zum sofortigen Rücktritt? -/
def sofortigerRuecktritt (lesart : LesartVerweigerung) (l : Verzugslage) : Bool :=
  !l.erbracht &&
    ((l.fixgeschaeft && l.nichtFristgerecht) ||
      (l.leistungVerweigert && (match lesart with | .auchVorFaelligkeit => true | .nurBeiFaelligkeit => l.faellig)))

/-- § 7c Abs 1: Rücktritt nach Nachfrist: fällig, nicht erbracht, Nachfrist gesetzt und ohne Leistung abgelaufen, und die Nachfrist war angemessen. -/
def ruecktrittNachNachfrist (l : Verzugslage) : Wertung :=
  und (ofBool (l.faellig && !l.erbracht && l.nachfristGesetzt && l.nachfristAbgelaufen)) l.nachfristAngemessen

/-- § 7c Abs 1 und 2: Kann der Verbraucher zurücktreten? (Kleene: ein festes Recht zum sofortigen Rücktritt schlägt eine offene Nachfrist.) -/
def kannZuruecktreten (lesart : LesartVerweigerung) (l : Verzugslage) : Wertung :=
  oder (ofBool (sofortigerRuecktritt lesart l)) (ruecktrittNachNachfrist l)

/-- Befund (§ 7c Abs 2): Bei einem Fixgeschäft und nicht fristgerechter Leistung kann der Verbraucher sofort zurücktreten, auch ohne Nachfrist. -/
theorem fixgeschaeft_sofort (lesart : LesartVerweigerung) (l : Verzugslage) (hf : l.fixgeschaeft = true)
    (hn : l.nichtFristgerecht = true) (he : l.erbracht = false) : kannZuruecktreten lesart l = .ja := by
  simp [kannZuruecktreten, sofortigerRuecktritt, hf, hn, he, ofBool, oder]

/-- Befund (§ 7c Abs 1): Hat der Unternehmer geleistet, kann der Verbraucher nicht zurücktreten, was auch immer er sonst vorbringt. -/
theorem erbracht_kein_ruecktritt (lesart : LesartVerweigerung) (l : Verzugslage) (h : l.erbracht = true) :
    kannZuruecktreten lesart l = .nein := by
  simp [kannZuruecktreten, sofortigerRuecktritt, ruecktrittNachNachfrist, h, ofBool, oder, und]

/-- Befund (§ 7c Abs 1): Ohne Fixgeschäft und ohne Leistungsverweigerung gibt es ohne gesetzte Nachfrist kein Rücktrittsrecht. -/
theorem ohne_nachfrist_kein_ruecktritt (lesart : LesartVerweigerung) (l : Verzugslage) (hf : l.fixgeschaeft = false)
    (hv : l.leistungVerweigert = false) (hn : l.nachfristGesetzt = false) : kannZuruecktreten lesart l = .nein := by
  simp [kannZuruecktreten, sofortigerRuecktritt, ruecktrittNachNachfrist, hf, hv, hn, ofBool, oder, und]

/-- Befund (§ 7c Abs 1), Grenze: Solange die Nachfrist nicht abgelaufen ist, besteht ohne Fixgeschäft und Leistungsverweigerung kein Recht. -/
theorem nachfrist_noch_nicht_abgelaufen_kein_ruecktritt (lesart : LesartVerweigerung) (l : Verzugslage)
    (hf : l.fixgeschaeft = false) (hv : l.leistungVerweigert = false) (hn : l.nachfristAbgelaufen = false) :
    kannZuruecktreten lesart l = .nein := by
  simp [kannZuruecktreten, sofortigerRuecktritt, ruecktrittNachNachfrist, hf, hv, hn, ofBool, oder, und]

/-- Befund (§ 7c Abs 1): Ist die Angemessenheit der Nachfrist offen, ist es auch das Rücktrittsrecht, wenn sonst alles gegeben ist. -/
theorem nachfrist_offen (lesart : LesartVerweigerung) (l : Verzugslage) (hf : l.fixgeschaeft = false)
    (hv : l.leistungVerweigert = false) (hfa : l.faellig = true) (he : l.erbracht = false) (hg : l.nachfristGesetzt = true)
    (ha : l.nachfristAbgelaufen = true) (hw : l.nachfristAngemessen = .offen) : kannZuruecktreten lesart l = .offen := by
  simp [kannZuruecktreten, sofortigerRuecktritt, ruecktrittNachNachfrist, hf, hv, hfa, he, hg, ha, hw, ofBool, oder, und]

/-- Lesart (§ 7c Abs 2 Satz 3): Die beiden Lesarten weichen im Recht zum sofortigen Rücktritt genau dann ab, wenn der Unternehmer die Leistung verweigert,
    sie noch nicht fällig ist, nicht geleistet wurde und kein Fixgeschäft mit nicht fristgerechter Leistung vorliegt. -/
theorem lesarten_7c_weichen_vor_faelligkeit_ab (l : Verzugslage) :
    sofortigerRuecktritt .auchVorFaelligkeit l ≠ sofortigerRuecktritt .nurBeiFaelligkeit l ↔
      (l.erbracht = false ∧ l.leistungVerweigert = true ∧ l.faellig = false ∧
        ¬ (l.fixgeschaeft = true ∧ l.nichtFristgerecht = true)) := by
  obtain ⟨a, b, c, d, e, f, g, h, i⟩ := l
  cases a <;> cases b <;> cases f <;> cases g <;> cases h <;> cases i <;> simp [sofortigerRuecktritt, Verzugslage.fixgeschaeft]

/-- Beispiele (alle Ausgänge): Fixgeschäft nicht fristgerecht erfüllt: ja. Nachfrist gesetzt, abgelaufen, angemessen: ja. Nachfrist noch nicht abgelaufen: nein.
    Nachfrist abgelaufen, Angemessenheit offen: offen. Verweigerung vor Fälligkeit: nach der einen Lesart ja, nach der anderen nein. -/
theorem ruecktritt_beispiele :
    let grund : Verzugslage :=
      { faellig := true, erbracht := false, nachfristGesetzt := false, nachfristAbgelaufen := false, fixgeschaeftVereinbart := false,
        fixgeschaeftEindeutigErkennbar := false, nichtFristgerecht := false, leistungVerweigert := false }
    kannZuruecktreten .auchVorFaelligkeit { grund with fixgeschaeftVereinbart := true, nichtFristgerecht := true } = .ja ∧
    kannZuruecktreten .auchVorFaelligkeit { grund with nachfristGesetzt := true, nachfristAbgelaufen := true, nachfristAngemessen := .ja } = .ja ∧
    kannZuruecktreten .auchVorFaelligkeit { grund with nachfristGesetzt := true, nachfristAngemessen := .ja } = .nein ∧
    kannZuruecktreten .auchVorFaelligkeit { grund with nachfristGesetzt := true, nachfristAbgelaufen := true } = .offen ∧
    kannZuruecktreten .auchVorFaelligkeit { grund with faellig := false, leistungVerweigert := true } = .ja ∧
    kannZuruecktreten .nurBeiFaelligkeit { grund with faellig := false, leistungVerweigert := true } = .nein := by
  decide

/-! ## Verzug bei digitalen Leistungen (§ 7d KSchG) -/

/-- Sachverhalt des Verzugs bei einer digitalen Leistung (§ 7d Abs 1). -/
structure DigitalVerzug where
  /-- Die Bereitstellung ist fällig. -/
  faellig : Bool
  /-- Die Leistung wurde bereitgestellt. -/
  bereitgestellt : Bool
  /-- Tag der Aufforderung des Verbrauchers (ohne Fristsetzung), falls er aufgefordert hat. -/
  aufforderungTag : Option Nat
  /-- Eine Nachfrist wurde ausdrücklich vereinbart (in Tagen ab der Aufforderung). -/
  vereinbarteNachfrist : Option Nat
  /-- Heute (Tag der Prüfung). -/
  heute : Nat
  /-- Seit der Aufforderung ist mehr Zeit verstrichen, als „unverzüglich“ erlaubt (Wertung; nur ohne vereinbarte Nachfrist maßgeblich). -/
  unverzueglichVerstrichen : Wertung := .offen
  /-- Ein sofortiger Rücktritt nach § 7c Abs 2 ist möglich (Ergebnis von `sofortigerRuecktritt`). -/
  sofortNach7cAbs2 : Bool

/-- § 7d Abs 1: Kann der Verbraucher zurücktreten? Sofort nach § 7c Abs 2, sonst nach Aufforderung, wenn die Leistung nicht unverzüglich oder nicht innerhalb
    der ausdrücklich vereinbarten Nachfrist bereitgestellt wurde (Annahme 3). -/
def digitalKannZuruecktreten (d : DigitalVerzug) : Wertung :=
  oder (ofBool d.sofortNach7cAbs2)
    (match d.faellig && !d.bereitgestellt, d.aufforderungTag with
     | true, some a =>
         match d.vereinbarteNachfrist with
         | some n => ofBool (decide (a + n < d.heute))
         | none => d.unverzueglichVerstrichen
     | _, _ => .nein)

/-- § 7d Abs 3: Abweichende Vereinbarungen zum Nachteil des Verbrauchers sind wirksam, sobald der Verbraucher das Unterbleiben der Bereitstellung
    angezeigt hat (Annahme 4: Verständigung am selben Tag genügt). -/
def abweichungWirksam (verstaendigtAm : Option Nat) (vereinbartAm : Nat) : Bool :=
  match verstaendigtAm with
  | some v => decide (v ≤ vereinbartAm)
  | none => false

/-- Befund (§ 7d Abs 1), Grenze beidseitig: Mit vereinbarter Nachfrist ist die Frist am letzten Tag (Aufforderung plus Nachfrist) noch nicht abgelaufen, am Tag danach
    ja. -/
theorem digital_grenze_nachfrist (a n : Nat) (d : DigitalVerzug) (hf : d.faellig = true) (hb : d.bereitgestellt = false)
    (ha : d.aufforderungTag = some a) (hn : d.vereinbarteNachfrist = some n) (hs : d.sofortNach7cAbs2 = false) :
    (d.heute = a + n → digitalKannZuruecktreten d = .nein) ∧ (d.heute = a + n + 1 → digitalKannZuruecktreten d = .ja) := by
  constructor
  · intro h
    have : ¬ a + n < d.heute := by omega
    simp [digitalKannZuruecktreten, hf, hb, ha, hn, hs, this, ofBool, oder]
  · intro h
    have : a + n < d.heute := by omega
    simp [digitalKannZuruecktreten, hf, hb, ha, hn, hs, this, ofBool, oder]

/-- Befund (§ 7d Abs 1): Ohne Aufforderung gibt es ohne sofortigen Rücktritt kein Rücktrittsrecht. -/
theorem digital_ohne_aufforderung (d : DigitalVerzug) (ha : d.aufforderungTag = none) (hs : d.sofortNach7cAbs2 = false) :
    digitalKannZuruecktreten d = .nein := by
  simp [digitalKannZuruecktreten, ha, hs, ofBool, oder]

/-- Befund (§ 7d Abs 1): Ohne vereinbarte Nachfrist entscheidet die Wertung „unverzüglich“ (offen bleibt offen). -/
theorem digital_ohne_nachfrist_wertung (a : Nat) (d : DigitalVerzug) (hf : d.faellig = true) (hb : d.bereitgestellt = false)
    (ha : d.aufforderungTag = some a) (hn : d.vereinbarteNachfrist = none) (hs : d.sofortNach7cAbs2 = false) :
    digitalKannZuruecktreten d = d.unverzueglichVerstrichen := by
  simp [digitalKannZuruecktreten, hf, hb, ha, hn, hs, ofBool, oder]
  cases d.unverzueglichVerstrichen <;> rfl

/-- Befund (§ 7d Abs 1 Satz 3): Das Recht zum sofortigen Rücktritt nach § 7c Abs 2 besteht unabhängig von Aufforderung und Nachfrist. -/
theorem digital_sofort (d : DigitalVerzug) (h : d.sofortNach7cAbs2 = true) : digitalKannZuruecktreten d = .ja := by
  simp [digitalKannZuruecktreten, h, ofBool, oder]

/-- Befund (§ 7d Abs 3): Vor der Verständigung sind abweichende Vereinbarungen nicht wirksam; am Tag der Verständigung und danach sind sie es. -/
theorem abweichung_erst_nach_verstaendigung (v : Nat) :
    abweichungWirksam none v = false ∧ abweichungWirksam (some (v + 1)) v = false ∧
      abweichungWirksam (some v) v = true ∧ abweichungWirksam (some v) (v + 1) = true := by
  simp [abweichungWirksam]

/-- Beispiele (alle Ausgänge): Aufforderung am Tag 10, Nachfrist 5 Tage: am Tag 15 nein, am Tag 16 ja. Ohne Nachfrist: „unverzüglich“ offen, ja, nein. Ohne Aufforderung:
    nein. Sofortiger Rücktritt: ja. -/
theorem digital_beispiele :
    let d : DigitalVerzug :=
      { faellig := true, bereitgestellt := false, aufforderungTag := some 10, vereinbarteNachfrist := some 5, heute := 15,
        sofortNach7cAbs2 := false }
    digitalKannZuruecktreten d = .nein ∧ digitalKannZuruecktreten { d with heute := 16 } = .ja ∧
    digitalKannZuruecktreten { d with vereinbarteNachfrist := none } = .offen ∧
    digitalKannZuruecktreten { d with vereinbarteNachfrist := none, unverzueglichVerstrichen := .ja } = .ja ∧
    digitalKannZuruecktreten { d with vereinbarteNachfrist := none, unverzueglichVerstrichen := .nein } = .nein ∧
    digitalKannZuruecktreten { d with aufforderungTag := none } = .nein ∧
    digitalKannZuruecktreten { d with sofortNach7cAbs2 := true } = .ja := by
  decide

end AustrianLawLean.KSchG.Verzug
