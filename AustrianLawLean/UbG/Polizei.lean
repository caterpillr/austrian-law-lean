import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Geltung

/-!
# Vorführung durch die Organe des öffentlichen Sicherheitsdienstes (§ 9 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 9 (`NOR40245847`).

Zitate:
* **§ 9 UbG:**
  * § 9 Abs 1: „Die Organe des öffentlichen Sicherheitsdienstes sind verpflichtet, eine Person, bei der sie aus besonderen Gründen die Voraussetzungen des § 3 Z 1 für gegeben erachten, zur Untersuchung zu einem Arzt im Sinn des § 8 Abs. 1 zu bringen oder diesen der Amtshandlung beizuziehen.“
  * § 9 Abs 2 Satz 1: „Bescheinigt der Arzt das Vorliegen der Voraussetzungen der Unterbringung, so haben die Organe des öffentlichen Sicherheitsdienstes die betroffene Person in eine psychiatrische Abteilung zu bringen oder die Verbringung zu veranlassen.“
  * § 9 Abs 2 Satz 2: „Wird eine solche Bescheinigung nicht ausgestellt, so darf die betroffene Person nicht länger angehalten werden.“
  * § 9 Abs 3 Satz 1: „Die Organe des öffentlichen Sicherheitsdienstes können die betroffene Person auch ohne Untersuchung und Bescheinigung im Sinn des § 8 in eine psychiatrische Abteilung bringen, wenn“
  * § 9 Abs 3 Z 1: „die Beiziehung eines Arztes nach § 8 Abs. 1 für die betroffene Person, insbesondere wegen der damit verbundenen Wartezeit oder Wegstrecken, unzumutbar ist,“
  * § 9 Abs 3 Z 2: „sie von einem Facharzt oder einem Facharzt für Kinder- und Jugendpsychiatrie beigezogen werden, der nachvollziehbar im Rahmen seiner Behandlung oder Betreuung der betroffenen Person die Voraussetzungen des § 3 für gegeben erachtet,“
  * § 9 Abs 3 Z 3: „sie von einem Notarzt beigezogen werden, der nachvollziehbar im Rahmen seiner Behandlung der betroffenen Person die Voraussetzungen des § 3 für gegeben erachtet,“
  * § 9 Abs 3 Z 4: „ein ohne Verlangen untergebrachter Patient nicht länger als sieben Tage der psychiatrischen Abteilung eigenmächtig ferngeblieben ist und der Abteilungsleiter die Voraussetzungen des § 3 weiterhin für gegeben erachtet,“
  * § 9 Abs 3 Z 5: „ein ohne Verlangen untergebrachter Patient nicht länger als sieben Tage in einer anderen Abteilung oder in einer anderen Krankenanstalt behandelt wurde und nun nicht freiwillig in die psychiatrische Abteilung zurückkehrt, obwohl der Abteilungsleiter die Voraussetzungen des § 3 weiterhin für gegeben erachtet, oder“
  * § 9 Abs 3 Z 6: „Gefahr im Verzug vorliegt.“
  * § 9 Abs 4 Satz 1: „Die Organe des öffentlichen Sicherheitsdienstes haben die notwendigen Vorkehrungen zur Abwehr von Gefahren zu treffen, unter möglichster Schonung der betroffenen Person vorzugehen und erforderlichenfalls den örtlichen Rettungsdienst beizuziehen.“
  * § 9 Abs 4 Satz 2: „Sie sind ermächtigt, die Vorführung mit unmittelbarer Zwangsgewalt durchzusetzen.“
  * § 9 Abs 4 Satz 3: „Die psychiatrische Abteilung, in die die betroffene Person gebracht werden soll, ist vom Rettungsdienst vorab zu verständigen.“
  * § 9 Abs 4 Satz 4: „Wird kein Rettungsdienst beigezogen, so haben die vorführenden Organe des öffentlichen Sicherheitsdienstes die psychiatrische Abteilung vorab zu verständigen.“
  * § 9 Abs 5 Satz 1: „Die Organe des öffentlichen Sicherheitsdienstes sind – wenn die betroffene Person nach entsprechender Belehrung nicht widerspricht – ermächtigt, von deren Vorführung in die psychiatrische Abteilung einen Angehörigen, der mit ihr im gemeinsamen Haushalt lebt oder für sie sorgt, zu verständigen.“
  * § 9 Abs 5 Satz 2: „Die betroffene Person hat das Recht, dass auf ihr Verlangen unverzüglich ein Angehöriger, ein gewählter Vertreter, ein gesetzlicher Vertreter oder eine von ihr namhaft gemachte Person von der Amtshandlung verständigt wird.“
  * § 9 Abs 6: „Die Organe des öffentlichen Sicherheitsdienstes sind verpflichtet, in einem Bericht über die Amtshandlung die Gründe, die zur Annahme des Vorliegens einer psychischen Krankheit sowie einer damit im Zusammenhang stehenden Gefährdung geführt haben, bei Gefährdung anderer, ob gegebenenfalls ein Betretungs- und Annäherungsverbot gemäß § 38a Abs. 1 SPG oder eine einstweilige Verfügung nach §§ 382b, 382c oder 382d EO, RGBl. Nr. 79/1896, erlassen wurde, die vorführende Sicherheitsdienststelle und die Sicherheitsbehörde, der die Amtshandlung zuzurechnen ist, anzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz (OGH) zu § 9: 2 Treffer; VwGH: 44 Treffer; VfGH: 0 Treffer; LVwG: 25 Treffer. Gelesen wurden die
beiden OGH-Sätze (beide zur alten Fassung) und im Volltext das Erkenntnis des VwGH vom 15. Oktober 2024, Ra 2023/11/0166 (zur alten Fassung) und die
Entscheidungen der Landesverwaltungsgerichte Niederösterreich vom 19. November 2025 (LVwG-M-48/001-2025) und 18. August 2026
(LVwG-M-29/001-2026) und Burgenland vom 16. September 2026 (E 263/07/2025.017/007) zur neuen Fassung.
* **RS0114872** (`ECLI:AT:OGH0002:2001:RS0114872`, 1Ob251/00v; 2001-02-27): »Die Beurteilung, ob die Unterbringungsvoraussetzungen des § 3 UbG gegeben sind, hat in unterschiedlicher Intensität zu erfolgen. Von Organen des öffentlichen Sicherheitsdienstes können medizinische Kenntnisse in einem Ausmaß, daß sie psychische Krankheiten einwandfrei erkennen und auch verlässlich beurteilen können müssten, ob bei einer Person die ernstliche und erhebliche Selbstgefährdung beziehungsweise Gemeingefährdung anzunehmen sei, nicht erwartet werden.«
* **RS0114881** (`ECLI:AT:OGH0002:2001:RS0114881`, 1Ob251/00v; 2001-02-27): »Da der Kläger das Rettungspersonal mit dem Umbringen bedrohte, die Mitarbeiter der Rettung den einschreitenden Polizeibeamten mitteilten, der Kläger habe schon oft angerufen und Selbstmordabsichten geäußert, er sei amtsbekannt, und sie seien beauftragt, ihn nur in Begleitung von Sicherheitswachebeamten aufzusuchen, weil er bereits mehrmals getobt habe und angeblich eine Schusswaffe besitze, da er sich ferner den Polizeibeamten gegenüber keineswegs kooperativ, sondern im Gegenteil überaus aggressiv zeigte sowie Drohungen und Beschimpfungen ausstieß, kann den Sicherheitswachebeamten kein Vorwurf gemacht werden, dass sie den Kläger sofort ins psychiatrische Krankenhaus überstellten.« — zur alten Fassung.

* VwGH Ra 2023/11/0166 (zur alten Fassung) verlangt für die Vorführung nach dem damaligen Abs 1 und Abs 2 die vertretbare Annahme der
  Voraussetzungen des § 3.
* VwGH Ra 2021/11/0084 und 2006/11/0086 (Rechtssätze, alte Fassung): Die Fesselung mit Handschellen ist nur gerechtfertigt, wenn sie
  unbedingt erforderlich ist (Verhältnismäßigkeit).
* LVwG NÖ M-48/001-2025 (neue Fassung): Die Ausnahme des § 9 Abs 3 Z 1 greift nur, wenn die Unzumutbarkeit auf einer nachvollziehbaren
  Grundlage beurteilt wurde; fehlen die Voraussetzungen des Abs 3, ist die Amtshandlung rechtswidrig. Bloßer körperlicher Widerstand war dort
  keine Gefahr im Verzug. Vor Z 1 und Z 6 wird dort als erste Stufe § 9 Abs 1 mit § 3 Z 1 geprüft (Punkte 5.2.2 bis 5.2.5).
* LVwG NÖ LVwG-M-29/001-2026 (18. August 2026, neue Fassung, Z 1): Die Polizei darf nicht bloß behaupten, der Amtsarzt sei zu weit oder die
  Wartezeit zu lang; ohne Erhebungen dazu war die Vorführung rechtswidrig. Die bloße Entfernung von 60 km (rund 50 Minuten) reichte dort nicht.
* LVwG Bgld E 263/07/2025.017/007 (neue Fassung): Vorführung nach Z 2 auf Grundlage des behandelnden Facharztes als rechtmäßig beurteilt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ob Z 1 und Z 6 die Gründe des Abs 1 verlangen.** `abs3` liest die dort genannte „betroffene Person“ als die des Abs 1. Der Wortlaut von Z 6
  nennt die Voraussetzungen nicht; die alte Fassung verlangte bei Gefahr im Verzug die Voraussetzungen der Unterbringung (VwGH, oben). LVwG NÖ
  M-48/001-2025 prüft auch für Z 6 zuerst § 3 Z 1.
* **Sieben Tage ab wann.** `abs3` rechnet in Z 4 und Z 5 ab dem Beginn des Fernbleibens oder der Behandlung; das Gesetz sagt „nicht länger als
  sieben Tage … eigenmächtig ferngeblieben“. Anders § 32 Abs 3, der an das Bekanntwerden anknüpft (`UbG.Entlassung.aufhebungNachAbs3`).
* **Ob die Aufzählung abschließend ist.** Abs 3 sagt nicht „nur“; aus § 8 Abs 1 („nur dann“) und der Entscheidung des LVwG NÖ folgt, dass ohne
  einen Fall nicht ohne Bescheinigung gebracht werden darf.

## Befunde

* **Ohne zulässige Vorführung kein Zwang** (`ubgPolizei_kein_zwang_ohne_grundlage`): Wer weder eine ärztliche Bescheinigung hat noch unter einen
  der Fälle des Abs 3 fällt, darf nicht mit Gewalt gebracht werden.
* **Eine bloße weite Anfahrt genügt nicht** als Grund, den Arzt wegzulassen (`abs3`, Eingabe `arztUnzumutbar`; LVwG NÖ, oben): Ob er
  unzumutbar ist, ist eine Wertung im Einzelfall.

**Annahmen:**

* **Wertungen** (Unzumutbarkeit, Gefahr im Verzug, Erforderlichkeit, die nachvollziehbare Annahme der Fachärztin oder des Notarztes) sind
  `Wertung`; `.offen` heißt nicht entschieden.
* **Besondere Gründe** (Abs 1) ist die Eingabe, ob die Organe die Voraussetzungen des § 3 Z 1 aus besonderen Gründen für gegeben erachten.
  § 3 Z 2 (andere Behandlung) prüfen sie nicht.
* **Die Belehrung und der Widerspruch** (Abs 5) sind Eingaben.
* **Tag der Amtshandlung:** Für die Vorführung ist `beginn` der `Lage` der Tag der Amtshandlung (`amtshandlung`), auch wenn keine Unterbringung
  folgt: § 9 in der neuen Fassung ist seit 1. Juli 2023 in Kraft (§ 42 Abs 5 Z 1) und regelt die Amtshandlung selbst.
* **Minderjährige:** Die §§ 40 ff ändern § 9 nicht (§ 40a betrifft die Abklärung durch Arzt und Abteilungsleiter).
* **Nur die neue Fassung** (§ 42 Abs 5 Z 2).

## Nicht modelliert

* Was die Amtshandlung an Kontrolle erlaubt (Maßnahmenbeschwerde) und § 8 selbst (`UbG.Aufnahme.bringung`).
* Die alte Fassung des § 9.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 UbG (Vorführung durch die Polizei) | `ubgPolizei_bescheinigung_bringen`, `ubgPolizei_ohne_fall_ausgeschlossen`, `ubgPolizei_kein_zwang_ohne_grundlage`, `ubgPolizei_sieben_tage_grenze`, `ubgPolizei_auf_verlangen_keine_rueckholung`, `ubgPolizei_beispiele`

namespace AustrianLawLean.UbG.Polizei

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Pflicht nach Abs 1 zur Untersuchung durch einen Arzt nach § 8 Abs 1. -/
inductive Untersuchungspflicht where
  /-- Zum Arzt bringen oder den Arzt beiziehen. -/
  | bringenOderBeiziehen
  /-- § 9 Abs 1 regelt diesen Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 9 Abs 1 UbG.

    @key 10002936/p9/abs1 -/
def abs1 (l : Lage) (besondereGruendeZ1 : Bool) : Zeitlich Untersuchungspflicht :=
  anwenden .ereignis l (if besondereGruendeZ1 = true then .bringenOderBeiziehen else .nichtGeregelt)

/-- Was nach der Untersuchung zu tun ist. -/
inductive NachUntersuchung where
  /-- In eine psychiatrische Abteilung bringen oder die Verbringung veranlassen. -/
  | bringenOderVeranlassen
  /-- Nicht länger anhalten. -/
  | nichtLaengerAnhalten
  deriving DecidableEq, Repr

/-- § 9 Abs 2 UbG: je nach Bescheinigung des Arztes.

    @key 10002936/p9/abs2/satz1
    @key 10002936/p9/abs2/satz2 -/
def abs2 (l : Lage) (bescheinigt : Bool) : Zeitlich NachUntersuchung :=
  anwenden .ereignis l (if bescheinigt = true then .bringenOderVeranlassen else .nichtLaengerAnhalten)

/-- Die `Lage` für die Vorführung an einem Tag: maßgeblich ist der Tag der Amtshandlung. -/
def amtshandlung (tag : Datum) : Lage := ⟨some tag, none⟩

/-- Die Lage nach § 9 Abs 3. -/
structure Fall where
  /-- Abs 1: Die Organe erachten aus besonderen Gründen die Voraussetzungen des § 3 Z 1 für gegeben. -/
  besondereGruendeZ1 : Bool
  /-- Z 1: Die Beiziehung eines Arztes ist unzumutbar. -/
  arztUnzumutbar : Wertung
  /-- Z 2: Ein beigezogener Facharzt (auch für Kinder- und Jugendpsychiatrie) erachtet nachvollziehbar im Rahmen seiner Behandlung oder
      Betreuung die Voraussetzungen des § 3 für gegeben (`.nein` auch, wenn keiner beigezogen ist). -/
  facharztBehandlungOderBetreuung : Wertung
  /-- Z 3: Ein beigezogener Notarzt erachtet sie nachvollziehbar im Rahmen seiner Behandlung für gegeben. -/
  notarztBehandlung : Wertung
  /-- Z 4 und Z 5: Die Person ist ohne Verlangen untergebracht. -/
  ohneVerlangenUntergebracht : Bool
  /-- Z 4: Eigenmächtig ferngeblieben, in Stunden seit Beginn (`none`: nicht ferngeblieben). -/
  ferngebliebenStunden : Option Nat
  /-- Z 5: In anderer Abteilung oder Krankenanstalt behandelt, in Stunden (`none`: nicht). -/
  andernortsStunden : Option Nat
  /-- Z 5: Sie kehrt nicht freiwillig zurück. -/
  kehrtNichtZurueck : Bool
  /-- Z 4 und Z 5: Der Abteilungsleiter erachtet die Voraussetzungen des § 3 weiterhin für gegeben. -/
  abteilungsleiterBejaht : Bool
  /-- Z 6: Gefahr im Verzug. -/
  gefahrImVerzug : Wertung
  deriving DecidableEq, Repr

/-- Ob ohne Untersuchung und Bescheinigung gebracht werden darf. -/
inductive Vorfuehrung where
  /-- Die Organe können bringen (Ermessen: „können“). -/
  | darf
  /-- Kein Fall des Abs 3 ist erfüllt: ohne Bescheinigung nicht. -/
  | ausgeschlossen
  /-- Ein Fall hängt an einer nicht entschiedenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 3: Sieben Tage in Stunden. -/
def siebenTage : Nat := 7 * 24

/-- Die sechs Ziffern als Wertungen. -/
def ziffern (f : Fall) : Wertung :=
  let gruende := Wertung.ofBool f.besondereGruendeZ1
  let z1 := Wertung.und gruende f.arztUnzumutbar
  let z2 := f.facharztBehandlungOderBetreuung
  let z3 := f.notarztBehandlung
  let z4 := Wertung.ofBool (f.ohneVerlangenUntergebracht && f.ferngebliebenStunden.any (· ≤ siebenTage) && f.abteilungsleiterBejaht)
  let z5 := Wertung.ofBool (f.ohneVerlangenUntergebracht && f.andernortsStunden.any (· ≤ siebenTage) && f.kehrtNichtZurueck &&
    f.abteilungsleiterBejaht)
  let z6 := Wertung.und gruende f.gefahrImVerzug
  Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 (Wertung.oder z4 (Wertung.oder z5 z6))))

/-- § 9 Abs 3 UbG.

    @key 10002936/p9/abs3/satz1
    @key 10002936/p9/abs3/z1
    @key 10002936/p9/abs3/z2
    @key 10002936/p9/abs3/z3
    @key 10002936/p9/abs3/z4
    @key 10002936/p9/abs3/z5
    @key 10002936/p9/abs3/z6 -/
def abs3 (l : Lage) (f : Fall) : Zeitlich Vorfuehrung :=
  anwenden .ereignis l (match ziffern f with
    | .ja => .darf
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-- Die Pflichten beim Vorgehen nach Abs 4. -/
structure Vorgehen where
  /-- Der örtliche Rettungsdienst ist beizuziehen. -/
  rettungsdienstBeiziehen : Wertung
  /-- Zwangsgewalt ist von der Ermächtigung gedeckt. -/
  zwang : Wertung
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 1 und 2 UbG: Rettungsdienst, wenn erforderlich; Zwang ist ermächtigt, um eine zulässige Vorführung durchzusetzen (mit
    ärztlicher Bescheinigung nach Abs 2 oder in einem Fall des Abs 3), aber unter möglichster Schonung (reicht ein gelinderes Mittel, ist er nicht
    gedeckt).

    @key 10002936/p9/abs4/satz1
    @key 10002936/p9/abs4/satz2 -/
def abs4 (l : Lage) (bescheinigt : Bool) (f : Fall) (rettungsdienstErforderlich gelinderesMittelAusreichend : Wertung) : Zeitlich Vorgehen :=
  anwenden .ereignis l ⟨rettungsdienstErforderlich,
    Wertung.und (Wertung.oder (Wertung.ofBool bescheinigt) (ziffern f)) (Wertung.nicht gelinderesMittelAusreichend)⟩

/-- Wer die psychiatrische Abteilung vorab verständigt. -/
inductive Vorabverstaendigung where
  /-- Der Rettungsdienst. -/
  | rettungsdienst
  /-- Die vorführenden Organe. -/
  | organe
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 3 und 4 UbG.

    @key 10002936/p9/abs4/satz3
    @key 10002936/p9/abs4/satz4 -/
def vorabverstaendigung (l : Lage) (rettungsdienstBeigezogen : Bool) : Zeitlich Vorabverstaendigung :=
  anwenden .ereignis l (if rettungsdienstBeigezogen = true then .rettungsdienst else .organe)

/-- Die Verständigungen nach § 9 Abs 5. -/
structure Verstaendigung where
  /-- Satz 1: Die Organe sind ermächtigt, einen Angehörigen zu verständigen. -/
  angehoerigenErmaechtigt : Bool
  /-- Satz 2: Die betroffene Person hat das Recht, dass unverzüglich verständigt wird. -/
  aufVerlangenVerstaendigen : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 5 UbG: zwei Verständigungen. Satz 1 braucht Belehrung ohne Widerspruch; Satz 2 läuft nur auf Verlangen.

    @key 10002936/p9/abs5/satz1
    @key 10002936/p9/abs5/satz2 -/
def abs5 (l : Lage) (belehrt widersprochen verlangt : Bool) : Zeitlich Verstaendigung :=
  anwenden .ereignis l ⟨belehrt && !widersprochen, verlangt⟩

/-- Was der Bericht nach § 9 Abs 6 anführen muss. -/
inductive Angabe where
  /-- Gründe für die Annahme einer psychischen Krankheit und Gefährdung. -/
  | gruende
  /-- Bei Gefährdung anderer: ob ein Betretungs- und Annäherungsverbot oder eine einstweilige Verfügung erlassen wurde. -/
  | schutzverfuegung
  /-- Die vorführende Sicherheitsdienststelle. -/
  | dienststelle
  /-- Die Sicherheitsbehörde, der die Amtshandlung zuzurechnen ist. -/
  | behoerde
  deriving DecidableEq, Repr

/-- § 9 Abs 6 UbG: An wen und bis wann der Bericht geht, sagt der Absatz nicht.

    @key 10002936/p9/abs6 -/
def abs6 (l : Lage) (gefaehrdungAnderer : Bool) : Zeitlich (List Angabe) :=
  anwenden .ereignis l
    (if gefaehrdungAnderer = true then [.gruende, .schutzverfuegung, .dienststelle, .behoerde] else [.gruende, .dienststelle, .behoerde])

/-- Ein Fall ohne jede Ziffer (für Beispiele). -/
def keinFall : Fall := ⟨false, .nein, .nein, .nein, false, none, none, false, false, .nein⟩

/-- Ein Fall für Z 4 und Z 5: Untergebracht (ohne Verlangen oder nicht), ferngeblieben oder andernorts behandelt, nicht zurückgekehrt, der
    Abteilungsleiter bejaht § 3 (für Beispiele). -/
def rueckholung (ohneVerlangen : Bool) (ferngeblieben andernorts : Option Nat) : Fall :=
  ⟨false, .nein, .nein, .nein, ohneVerlangen, ferngeblieben, andernorts, true, true, .nein⟩

/-- § 9 Abs 2: Mit Bescheinigung wird gebracht, ohne sie nicht länger angehalten. -/
theorem ubgPolizei_bescheinigung_bringen (b : Bool) :
    abs2 Geltung.neu b = .geprueft (if b = true then .bringenOderVeranlassen else .nichtLaengerAnhalten) := by
  cases b <;> decide

/-- § 9 Abs 3: Ohne irgendeine Ziffer ist das Bringen ohne Bescheinigung ausgeschlossen. -/
theorem ubgPolizei_ohne_fall_ausgeschlossen : abs3 Geltung.neu keinFall = .geprueft .ausgeschlossen := by
  decide

/-- § 9 Abs 3 Z 4: Genau sieben Tage zählen noch, eine Stunde mehr nicht. -/
theorem ubgPolizei_sieben_tage_grenze :
    abs3 Geltung.neu (rueckholung true (some 168) none) = .geprueft .darf ∧
    abs3 Geltung.neu (rueckholung true (some 169) none) = .geprueft .ausgeschlossen := by
  decide

/-- § 9 Abs 3 Z 4 und Z 5 gelten nur für ohne Verlangen Untergebrachte. -/
theorem ubgPolizei_auf_verlangen_keine_rueckholung (n : Nat) :
    abs3 Geltung.neu (rueckholung false (some n) (some n)) = .geprueft .ausgeschlossen := by
  unfold abs3 anwenden ziffern
  simp [rueckholung, Wertung.oder, Wertung.und, Wertung.ofBool, Geltung.regime, Geltung.neu, Geltung.nachStichtag]
  decide

/-- § 9 Abs 4: Ohne Bescheinigung und ohne Fall des Abs 3 gibt es keinen Zwang, was immer sonst gilt; mit Fall oder Bescheinigung hängt er am
    gelinderen Mittel. -/
theorem ubgPolizei_kein_zwang_ohne_grundlage :
    abs4 Geltung.neu false keinFall .ja .nein = .geprueft ⟨.ja, .nein⟩ ∧
    abs4 Geltung.neu false { keinFall with notarztBehandlung := .ja } .nein .nein = .geprueft ⟨.nein, .ja⟩ ∧
    abs4 Geltung.neu false { keinFall with notarztBehandlung := .offen } .nein .nein = .geprueft ⟨.nein, .offen⟩ ∧
    abs4 Geltung.neu true keinFall .nein .offen = .geprueft ⟨.nein, .offen⟩ := by
  decide

/-- § 9: Fälle und Grenzen. -/
theorem ubgPolizei_beispiele :
    abs1 Geltung.neu true = .geprueft .bringenOderBeiziehen ∧ abs1 Geltung.neu false = .geprueft .nichtGeregelt ∧
    abs3 Geltung.neu { keinFall with facharztBehandlungOderBetreuung := .ja } = .geprueft .darf ∧
    abs3 Geltung.neu { keinFall with notarztBehandlung := .ja } = .geprueft .darf ∧
    abs3 Geltung.neu { keinFall with besondereGruendeZ1 := true, gefahrImVerzug := .offen } = .geprueft .offen ∧
    abs3 Geltung.neu { keinFall with besondereGruendeZ1 := true, arztUnzumutbar := .ja } = .geprueft .darf ∧
    abs3 Geltung.neu { keinFall with gefahrImVerzug := .ja } = .geprueft .ausgeschlossen ∧
    abs3 Geltung.neu (rueckholung true none (some 2)) = .geprueft .darf ∧
    abs3 Geltung.neu { keinFall with facharztBehandlungOderBetreuung := .offen } = .geprueft .offen ∧
    abs3 Geltung.neu { keinFall with notarztBehandlung := .offen } = .geprueft .offen ∧
    abs3 (amtshandlung ⟨2023, 7, 1⟩) { keinFall with notarztBehandlung := .ja } = .geprueft .darf ∧
    abs3 (amtshandlung ⟨2023, 6, 30⟩) { keinFall with notarztBehandlung := .ja } = .nichtNeueFassung ∧
    abs4 Geltung.neu true keinFall .ja .ja = .geprueft ⟨.ja, .nein⟩ ∧
    abs4 Geltung.neu true keinFall .nein .nein = .geprueft ⟨.nein, .ja⟩ ∧ vorabverstaendigung Geltung.neu false = .geprueft .organe ∧
    abs5 Geltung.neu true false false = .geprueft ⟨true, false⟩ ∧ abs5 Geltung.neu true true true = .geprueft ⟨false, true⟩ ∧
    abs6 Geltung.neu false = .geprueft [.gruende, .dienststelle, .behoerde] ∧
    abs6 Geltung.neu true = .geprueft [.gruende, .schutzverfuegung, .dienststelle, .behoerde] ∧
    vorabverstaendigung Geltung.neu true = .geprueft .rettungsdienst ∧
    abs3 Geltung.neu (rueckholung true none (some 168)) = .geprueft .darf ∧
    abs3 Geltung.neu (rueckholung true none (some 169)) = .geprueft .ausgeschlossen := by
  decide

end AustrianLawLean.UbG.Polizei
