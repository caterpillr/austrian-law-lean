import AustrianLawLean.MinStG.Steuerschuld
import AustrianLawLean.NEHG.Preis

/-!
# CO2-Bepreisung: Inverkehrbringen, Handelsteilnehmer, Befreiungen (§§ 2, 3, 4, 22 NEHG 2022)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2027, unverändert), CC BY 4.0. Nationales
Emissionszertifikatehandelsgesetz 2022 (NEHG 2022) § 2 (`NOR40262173`), § 3 (`NOR40262209`), § 4 (`NOR40262175`), § 22
(`NOR40262191`).

## Zitate

* **§ 2 Abs 1 NEHG 2022:** „Dieses Bundesgesetz gilt für Treibhausgasemissionen aus Energieträgern (§ 3 Abs. 1 Z 1), die im
  Bundesgebiet (ausgenommen die Gebiete Jungholz und Mittelberg) in Verkehr gebracht werden.“
* **§ 2 Abs 2 Z 1 NEHG 2022:** „Energieträger (§ 3 Abs. 1 Z 1) gelten gemäß Abs. 1 als in Verkehr gebracht, wenn: 1. die
  Steuerschuld für Mineralöle, Kraft- und Heizstoffe a) durch die ordnungsgemäße Entnahme aus dem Steueraussetzungsverfahren,
  Einfuhr oder Herstellung gemäß § 21 Abs. 1 Z 1, 7 und 8, Abs. 2 und Abs. 3 und § 31 Abs. 4 sowie durch eine Verbringung gemäß
  § 42 Abs. 1 und 2, § 43 Abs. 2 und § 44 Abs. 2 des Mineralölsteuergesetzes 2022 – MinStG 2022, BGBl. I Nr. 227/2021, b) im Falle
  einer bestimmungswidrigen Verwendung oder von Unregelmäßigkeiten gemäß § 17 Abs. 3, § 21 Abs. 1 Z 2 bis 4, § 38 Abs. 2, § 45a
  Abs. 1 und § 50 MinStG 2022, oder c) im Falle einer Abgabe oder Verwendung nach § 21 Abs. 1 Z 5 und 6 MinStG 2022 entsteht;“
* **§ 3 Abs 1 Z 4 NEHG 2022:** „die natürliche oder juristische Person oder Personengesellschaft, die für die Tatbestände nach § 2
  Abs. 2 oder Abs. 3 als Steuerschuldner oder Abgabenschuldner definiert ist, auch wenn sich ein Verfahren der Steuerbefreiung
  anschließt“.
* **§ 4 Abs 1 Satz 1 NEHG 2022:** „Handelsteilnehmer dürfen Energieträger nur dann gemäß § 2 Abs. 2 und 3 in Verkehr bringen, wenn
  sie vier Monate vor Aufnahme der Tätigkeit bei der zuständigen Behörde (§ 28) einen Antrag auf Registrierung gestellt haben, es
  sei denn, die zuständige Behörde hat für diese Vorlage eine andere Frist gesetzt.“
* **§ 22 Abs 1 NEHG 2022 (Befreiungen nach den Energieabgaben), Auszug:** „Das Inverkehrbringen folgender Energieträger ist von der
  Verpflichtung zur Abgabe von Emissionszertifikaten ausgenommen: 1. Luftfahrtbetriebsstoffe gemäß § 4 Abs. 1 Z 1 MinStG 2022; 2.
  Schiffsbetriebsstoffe gemäß § 4 Abs. 1 Z 2 MinStG 2022; […] 5. Mineralöle und Kraft- oder Heizstoffe für diplomatische oder
  konsularische Zwecke gemäß § 4 Abs. 1 Z 5 MinStG 2022; 6. Mineralöle ausschließlich aus biogenen Stoffen gemäß § 4 Abs. 1 Z 7
  MinStG 2022; […] 9. Verflüssigtes Erdgas gemäß § 4 Abs. 1 Z 10 MinStG 2022;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NEHG 2022 §2" --gericht Vwgh` (und Vfgh, Justiz): keine Entscheidung. Zu den Tatbeständen des MinStG,
auf die § 2 NEHG verweist, siehe `MinStG.Steuerschuld` (VwGH Ro 2023/16/0006 zu § 21 Abs 1 Z 1 und § 22 Abs 1 Z 1 MinStG).

## Befunde

* **Handelsteilnehmer ist, wer Steuerschuldner ist, nicht der Tankkunde (`handelsteilnehmer_ist_steuerschuldner`,
  `tankkunde_nie_handelsteilnehmer`):** § 3 Abs 1 Z 4 knüpft an den Steuerschuldner nach MinStG an. Wer Diesel oder Benzin an der
  Zapfsäule kauft, schuldet bei rechtmäßiger Entnahme aus dem Steuerlager weder Mineralölsteuer noch Zertifikate; die Kosten
  stecken im Preis, wenn sie der Handelsteilnehmer weitergibt (Preisgestaltung).
* **Das Inverkehrbringen fällt mit der Entstehung der Steuerschuld zusammen (`inVerkehr_gleich_entsteht`):** In allen
  modellierten Tatbeständen (Entnahme aus dem Steuerlager, Einfuhr, Herstellung ohne Bewilligung, Verwendung nach Abs 2, Abgabe und
  Verwendung von Kraft- oder Heizstoffen) ist der Energieträger in Verkehr gebracht, sobald die Steuerschuld entsteht und das
  Steuergebiet erreicht ist. Zerstörung oder Verlust nach § 21 Abs 5 MinStG verhindert beides.
* **Jeder Befreiungsgrund des MinStG im Modell ist auch nach § 22 NEHG ausgenommen (`befreiung_gleich_ausgenommen`):** Luftfahrt (Z 1),
  Schifffahrt (Z 2), diplomatische Zwecke (Z 5), ausschließlich biogene Stoffe (Z 6) und verflüssigtes Erdgas (Z 10 MinStG, Z 9 NEHG).
  Ob die Befreiung bei Bezug oder erst durch Vergütung wirkt, regelt das NEHG hier nicht; das Verfahren steht in der
  Durchführungsverordnung (§§ 27 und 28, nicht modelliert).
* **Registrierung vor dem Inverkehrbringen (`registrierung_vier_monate`):** Der Antrag ist grundsätzlich vier Monate vor Aufnahme
  der Tätigkeit zu stellen; die Behörde kann eine andere Frist setzen (Eingabe `andereFrist`).

**Annahme (Inverkehrbringen):** § 2 Abs 2 Z 1 lit a nennt die „ordnungsgemäße Entnahme“ aus dem Steueraussetzungsverfahren; ob eine
unrechtmäßige Wegbringung oder Entnahme (§ 21 Abs 1 Z 1 MinStG, Schuldner nach § 22 Abs 1 Z 1 auch der Wegbringer) darunter fällt,
sagt der Wortlaut nicht; lit b nennt § 21 Abs 1 Z 1 nicht. Das Modell setzt das Inverkehrbringen mit der Entstehung der Steuerschuld
gleich (`inVerkehr`) und beurteilt „ordnungsgemäß“ nicht. Keine Entscheidung dazu im RIS gefunden.

## Nicht modelliert

* § 2 Abs 2 Z 1 lit b (bestimmungswidrige Verwendung und Unregelmäßigkeiten nach § 17 Abs 3, § 21 Abs 1 Z 2 bis 4, § 38 Abs 2,
  § 45a und § 50 MinStG), Z 2 (Erdgas und Kohle, `Erdgasabgabegesetz` und `Kohleabgabegesetz`, AP 116) und Abs 3 (Fassung vor dem
  13. Februar 2023).
* § 3 Abs 1 Z 4 Halbsatz „auch wenn sich ein Verfahren der Steuerbefreiung anschließt“: Das Modell prüft nur, ob die Person
  Schuldner ist, nicht ob ein Befreiungsverfahren folgt.
* § 22 Abs 1 Z 3, 4, 7, 8, 10 bis 18 (weitere Befreiungen), § 23 (weitere Befreiungen nach Verordnung), die Befreiung bei Bezug oder
  durch Vergütung (Durchführungsverordnung §§ 27 und 28), die Behörde (§ 28) und die Registrierungsbescheide (§ 4 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NEHG.Inverkehrbringen

open MinStG.Steuerschuld

/-- § 2 Abs 1: Geltungsbereich ist das Bundesgebiet ohne Jungholz und Mittelberg (wie das Steuergebiet des MinStG). -/
def imGeltungsbereich (o : Ort) : Bool := imSteuergebiet o

/-- § 2 Abs 2 Z 1 lit a und c: in Verkehr gebracht, wenn in einem der modellierten Tatbestände des § 21 MinStG die Steuerschuld
    entsteht und der Ort im Geltungsbereich liegt. Alle Tatbestände von `Tatbestand` sind unter lit a (Z 1, 7, Abs 2, Abs 3)
    oder lit c (Z 5 und 6) genannt. Das Modell prüft die „ordnungsgemäße“ Entnahme (lit a) nicht gesondert: Eine unrechtmäßige
    Wegbringung nach § 21 Abs 1 Z 1 MinStG gilt hier ebenfalls als Inverkehrbringen (Deutung, siehe Annahme). -/
def inVerkehr (o : Ort) (t : Tatbestand) (u : Umstaende) : Bool := imGeltungsbereich o && entsteht t u

/-- § 3 Abs 1 Z 4: Handelsteilnehmer sind die Steuerschuldner nach MinStG (`schuldner`). -/
def handelsteilnehmer (t : Tatbestand) (unrechtmaessig betriebImSteuergebiet : Bool) : List Person :=
  schuldner t unrechtmaessig betriebImSteuergebiet

/-- § 22 Abs 1: die Ziffer, unter der der MinStG-Befreiungsgrund in § 22 Abs 1 NEHG steht. -/
def ziffer : Befreiungsgrund → Nat
  | .luftfahrt => 1
  | .schifffahrt => 2
  | .diplomatisch => 5
  | .nurBiogen => 6
  | .fluessigesErdgasNachhaltig => 9

/-- § 4 Abs 1: Der Registrierungsantrag ist rechtzeitig, wenn er mindestens vier Monate vor Aufnahme der Tätigkeit gestellt
    wird; die Behörde kann eine andere Frist setzen (dann `andereFrist = some Monate`). -/
def registrierungRechtzeitig (monateVorher : Nat) (andereFrist : Option Nat) : Bool :=
  decide (monateVorher ≥ andereFrist.getD 4)

/-- Die Bepflichtung eines Handelsteilnehmers für ein Kalenderjahr: Er muss Zertifikate abgeben, wenn die Energieträger in Verkehr
    gebracht sind, keine Befreiung nach § 22 gilt und die Bagatellschwelle (§ 21) überschritten ist. -/
def abgabepflicht (verkehr : Bool) (befreit : Option Befreiungsgrund) (jahrEmissionenG : Nat) : Bool :=
  verkehr && befreit.isNone && !Preis.bagatelle jahrEmissionenG

/-! ## Beispiele -/

/-- Geltungsbereich: Bundesgebiet ja; Jungholz, Mittelberg und das Ausland nein. -/
example : imGeltungsbereich .bundesgebiet = true ∧ imGeltungsbereich .jungholz = false ∧
    imGeltungsbereich .mittelberg = false ∧ imGeltungsbereich .ausland = false := by decide

/-- Inverkehrbringen: bei Entnahme aus dem Steuerlager im Bundesgebiet ja, in Jungholz nein, bei Verlust nein. -/
example :
    inVerkehr .bundesgebiet .entnahmeSteuerlager {} = true ∧ inVerkehr .jungholz .entnahmeSteuerlager {} = false ∧
    inVerkehr .bundesgebiet .entnahmeSteuerlager { zerstoertOderVerloren := true } = false := by decide

/-- Abgabepflicht: jeder Ausgang. Zertifikate abzugeben ist nur, wer in Verkehr bringt, nicht befreit ist und mindestens eine
    Tonne erreicht. -/
example :
    abgabepflicht true none 5000000 = true ∧ abgabepflicht false none 5000000 = false ∧
    abgabepflicht true (some .luftfahrt) 5000000 = false ∧ abgabepflicht true none 999999 = false := by decide

/-- Registrierung: vier Monate vorher rechtzeitig, drei nicht; mit einer kürzeren Frist der Behörde (zwei Monate) genügen drei. -/
example :
    registrierungRechtzeitig 4 none = true ∧ registrierungRechtzeitig 3 none = false ∧
    registrierungRechtzeitig 3 (some 2) = true := by decide

/-! ## Sätze -/

/-- Befund: Handelsteilnehmer sind genau die Steuerschuldner; bei rechtmäßiger Entnahme aus dem Steuerlager nur der
    Steuerlagerinhaber. (Ausgewiesen: Das ist `rfl`; § 3 Abs 1 Z 4 NEHG ist als Verweis auf `schuldner` modelliert, der Satz zeigt
    nur die Modellierung.) -/
theorem handelsteilnehmer_ist_steuerschuldner (t : Tatbestand) (a b : Bool) :
    handelsteilnehmer t a b = schuldner t a b := rfl

/-- Befund: Der Tankkunde (Verwender) ist bei rechtmäßiger Entnahme aus dem Steuerlager nie Handelsteilnehmer. -/
theorem tankkunde_nie_handelsteilnehmer (b : Bool) :
    Person.verwender ∉ handelsteilnehmer .entnahmeSteuerlager false b :=
  tankkunde_nicht_schuldner_bei_entnahme b

/-- Befund: Im Geltungsbereich ist ein Energieträger genau dann in Verkehr gebracht, wenn die Steuerschuld entsteht; außerhalb
    nie. Verlust oder Zerstörung (§ 21 Abs 5 MinStG) verhindert es. (Ausgewiesen: Faltet `inVerkehr` auf, das so definiert ist; der
    Satz dokumentiert die Gleichsetzung, siehe Annahme.) -/
theorem inVerkehr_gleich_entsteht (t : Tatbestand) (u : Umstaende) :
    inVerkehr .bundesgebiet t u = entsteht t u ∧ (∀ o, imSteuergebiet o = false → inVerkehr o t u = false) := by
  refine ⟨by simp [inVerkehr, imGeltungsbereich, imSteuergebiet], ?_⟩
  intro o h
  simp [inVerkehr, imGeltungsbereich, h]

/-- Befund: Jeder Befreiungsgrund des MinStG im Modell hat eine Ziffer in § 22 Abs 1 NEHG (1, 2, 5, 6 oder 9): Wer nach MinStG
    befreit ist, ist auch von der Abgabe der Zertifikate ausgenommen. (Ausgewiesen: Folgt aus der Wertetabelle `ziffer`; die
    inhaltliche Gleichheit der Befreiungstatbestände steht im Wortlaut des § 22 Abs 1 NEHG, der Satz zeigt nur, dass jedem
    modellierten Grund eine Ziffer zugeordnet ist.) -/
theorem befreiung_gleich_ausgenommen (l : Befreiungslage) (g : Befreiungsgrund) (h : befreiung l = some g) :
    ziffer g = 1 ∨ ziffer g = 2 ∨ ziffer g = 5 ∨ ziffer g = 6 ∨ ziffer g = 9 := by
  cases g <;> simp [ziffer]

/-- Befund: Ohne Befreiung und über der Bagatellschwelle besteht die Pflicht genau dann, wenn in Verkehr gebracht wurde. -/
theorem abgabepflicht_ohne_befreiung (g : Nat) (h : Preis.bagatelle g = false) (v : Bool) :
    abgabepflicht v none g = v := by
  simp [abgabepflicht, h]

/-- Befund: Mit einer Befreiung besteht nie eine Pflicht. -/
theorem befreit_keine_pflicht (v : Bool) (b : Befreiungsgrund) (g : Nat) :
    abgabepflicht v (some b) g = false := by
  simp [abgabepflicht]

/-- Befund: Die Registrierung vier Monate vorher ist ohne andere Frist immer rechtzeitig. -/
theorem registrierung_vier_monate (m : Nat) (h : 4 ≤ m) : registrierungRechtzeitig m none = true := by
  simp [registrierungRechtzeitig, h]

end AustrianLawLean.NEHG.Inverkehrbringen
