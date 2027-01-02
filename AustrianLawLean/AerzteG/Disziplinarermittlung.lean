import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StPO.VorbereitungHauptverhandlung

/-!
# Ärztegesetz 1998: Anzeige, Erhebungen, Einleitung, Verhandlungsvorbereitung (§§ 150 bis 157)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 150 (`NOR40190753`), § 151 (`NOR40190754`), § 152 (`NOR40150165`), § 153 (`NOR40094001`), § 154 (`NOR40190755`),
§ 155 (`NOR40150167`), § 156 (`NOR40094002`), § 157 (`NOR12142795`).

Die Kette: Anzeige an den Disziplinaranwalt, Zurücklegung oder Antrag, Erhebungen des Untersuchungsführers, Einleitungs-
oder Einstellungsbeschluss, Ladung, Verhandlung in Abwesenheit und Einspruch.

Zitate:
* **§ 150 Abs 2** (Auszug): „… so hat er die Anzeige zurückzulegen und hievon den den Präsidenten der Österreichischen
  Ärztekammer zu verständigen.“
* **§ 155 Abs 1 Satz 4:** „Dem Beschuldigten sind 14 Tage Zeit zur Vorbereitung seiner Verteidigung zu gewähren.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 unter ‚ÄrzteG 1998 §N‘ bei VwGH und VfGH (§ 150: 6 VwGH-Treffer, § 151: 6 und 1, § 153: 7 VwGH-Treffer,
§ 154: 9 VwGH-Treffer; §§ 152, 155 bis 157: keine); Justiz keiner. Rechtssätze gelesen.
* **VfGH E427/2016** (2016-06-10, `ECLI:AT:VFGH:2016:E427.2016`): Die Beschwerdeführerin, die ein Verfahren gegen
  einen Arzt wollte, hatte im Verfahren über den Rücklegungsbeschluss keine Parteistellung und ist dadurch nicht in ihrer Rechtssphäre
  betroffen; Zurückweisung mangels Legitimation (Leit- und Rechtssatz)
  (`beschwerdeGegenEinstellung`).
* **VwGH Ra 2023/09/0001** (2023), **Ro 2015/09/0002** (2015), **Ra 2020/09/0012** (2020): Der Disziplinaranwalt setzt keine
  Verfolgungshandlungen; behördliche Befugnisse haben Untersuchungsführer und Kommission.
* **VwGH Ra 2021/09/0242** (2022), **Ra 2022/09/0034** (2023), **Ra 2024/09/0064** (2024): Der Einleitungsbeschluss muss die
  Beschuldigungspunkte bestimmt bezeichnen (`einleitungsbeschlussOrdentlich`); **Ra 2021/09/0001** (2023): ohne Bindung an die
  rechtliche Einordnung.
* **VwGH Ro 2014/09/0064** (2015): Bestraft werden darf nur, was im Einleitungsbeschluss vorgehalten wurde (siehe
  `Disziplinarverhandlung.ausdehnungZulaessig` zur Ausdehnung mit Zustimmung).

## Annahmen

* Die 14 Tage des § 155 Abs 1 zählen ab der Zustellung der Ladung und werden nach der StPO gerechnet (§ 167d Abs 1, Bausteine aus
  `StPO.VorbereitungHauptverhandlung`). Ob schon am letzten Tag der Frist verhandelt werden darf oder erst danach, sagt der Satz nicht;
  dort ist das Ergebnis offen.
* Wann die Rechtsmittelfrist gegen das Erkenntnis endet, steht nicht im Gesetz (§§ 157, 167d); der letzte Tag ist Eingabe.

## Nicht modelliert

* `@nicht-modelliert 10011138/p154/abs1/satz1: Übersendung der Akten an den Disziplinaranwalt nach der Untersuchung`
* `@nicht-modelliert 10011138/p154/abs1/satz2: Anträge des Anwalts nach der Untersuchung (Ergänzung, Einstellung, Verhandlung)`
* `@nicht-modelliert 10011138/p151/abs3/satz2: Verständigung der Kammern vom Rücklegungsbeschluss`
* `@nicht-modelliert 10011138/p151/abs4: Verständigung von Beschuldigtem und Anwalt über den Untersuchungsführer`
* `@nicht-modelliert 10011138/p153/abs1/satz2: Vernehmungen, Sachverständige, Augenschein (Befugnis des Untersuchungsführers)`
* `@nicht-modelliert 10011138/p153/abs3/satz1: Rechtshilfe durch die Staatsanwaltschaft`
* `@nicht-modelliert 10011138/p153/abs3/satz2: Verfahren der Staatsanwaltschaft nach der StPO`
* `@nicht-modelliert 10011138/p154/abs2/satz2: Zustellung des Einleitungsbeschlusses`
* `@nicht-modelliert 10011138/p154/abs3/satz2: Verständigung der Kammern vom Einstellungsbeschluss`
* `@nicht-modelliert 10011138/p155/abs2: Ergänzung der Erhebungen durch den Vorsitzenden (kann)`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150 bis 157 ÄrzteG (Anzeige, Erhebungen, Einleitungsbeschluss, Ladung, Abwesenheit, Einspruch) | `aerzteg_anzeiger_kann_nicht_anfechten`, `aerzteg_vierzehn_tage_vorbereitung`, `aerzteg_einspruch_nur_bei_unabweislichem_hindernis`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarermittlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (mindestfristEnde mindestfristGewahrt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anzeige und Disziplinaranwalt (§ 150) -/

/-- Wo eine Anzeige einlangt. -/
inductive Einlaufstelle where
  /-- Beim Disziplinarrat. -/
  | disziplinarrat
  /-- Bei einer Ärztekammer in einem Bundesland. -/
  | landeskammer
  /-- Bei der Österreichischen Ärztekammer. -/
  | bundeskammer
  /-- Bei einer anderen Stelle. -/
  | sonst
  deriving DecidableEq, Repr

/-- @key 10011138/p150/abs1
    § 150 Abs 1: Anzeigen beim Disziplinarrat oder bei einer Ärztekammer sind zunächst dem Disziplinaranwalt zuzuleiten; für
    andere Stellen sagt der Satz nichts. -/
def zuleitungAnAnwalt (wo : Einlaufstelle) : Wertung := if wo = .sonst then .offen else .ja

/-- Was der Disziplinaranwalt tut. -/
inductive Anwaltsschritt where
  /-- Die Anzeige zurücklegen und den Präsidenten verständigen. -/
  | zuruecklegen
  /-- Erhebungen beim Vorsitzenden beantragen. -/
  | erhebungenBeantragen
  /-- Die Einleitung des Verfahrens beantragen. -/
  | einleitungBeantragen
  /-- Nicht bestimmbar. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p150/abs2, 10011138/p150/abs3
    § 150 Abs 2 und 3: Ohne Beeinträchtigung oder Pflichtverletzung oder bei Verjährung, mangelnder Strafwürdigkeit oder
    anderem Ausschluss legt der Anwalt zurück; liegen die Voraussetzungen vor oder trägt der Präsident es auf, beantragt er
    Erhebungen oder, wenn sie nicht nötig sind, die Einleitung. -/
def schrittDesAnwalts (vergehenVorhanden ausgeschlossen : Wertung) (auftragPraesident erhebungenNoetig : Bool) : Anwaltsschritt :=
  if auftragPraesident || (vergehenVorhanden = .ja ∧ ausgeschlossen = .nein) then
    (if erhebungenNoetig then .erhebungenBeantragen else .einleitungBeantragen)
  else if vergehenVorhanden = .nein ∨ ausgeschlossen = .ja then .zuruecklegen
  else .offen

/-- @key 10011138/p150/abs4
    § 150 Abs 4: Reicht die Anzeige nicht zur Beurteilung, kann der Anwalt vorweg Äußerungen des Anzeigers und des Angezeigten
    einholen und Akten beischaffen. -/
def ergaenzendeAeusserungZulaessig (anzeigeReichtZurBeurteilung : Bool) : Wertung :=
  if anzeigeReichtZurBeurteilung then .offen else .ja

/-- @key 10011138/p150/abs5
    § 150 Abs 5: Solange der Angezeigte sich nicht geäußert hat, kann der Anwalt auch nach der Zurücklegung Erhebungen oder die
    Einleitung beantragen, ohne Wiederaufnahmsvoraussetzungen. -/
def erneuterAntragOhneWiederaufnahme (angezeigterGeaeussert : Bool) : Wertung := if angezeigterGeaeussert then .offen else .ja

/-! ## Disziplinarkommission (§§ 151, 154) -/

/-- Wie der Vorsitzende mit dem Antrag umgeht. -/
inductive Vorsitzschritt where
  /-- Den Untersuchungsführer mit den Erhebungen beauftragen. -/
  | untersuchungsfuehrerBeauftragen
  /-- Die Disziplinarkommission einberufen. -/
  | kommissionEinberufen
  deriving DecidableEq, Repr

/-- @key 10011138/p151/abs1/satz1, 10011138/p151/abs1/satz2, 10011138/p151/abs1/satz3
    § 151 Abs 1: Tritt der Vorsitzende dem Antrag auf Erhebungen bei, beauftragt er den Untersuchungsführer, ohne an den
    Inhalt der Anträge gebunden zu sein; sieht er Grund zur Zurücklegung, beruft er die Kommission ein. -/
def schrittDesVorsitzenden (trittBei grundZurZuruecklegung : Bool) : Option Vorsitzschritt :=
  if grundZurZuruecklegung then some .kommissionEinberufen
  else if trittBei then some .untersuchungsfuehrerBeauftragen else none

/-- Ein Beschluss der Kommission über Grund zur Verfolgung. -/
inductive Beschluss where
  /-- Rücklegung: kein Vergehen oder Verfolgung ausgeschlossen. -/
  | ruecklegung
  /-- Erhebungen durchführen. -/
  | erhebungen
  /-- Einleitungsbeschluss. -/
  | einleitung
  /-- Einstellung nach Untersuchung. -/
  | einstellung
  deriving DecidableEq, Repr

/-- @key 10011138/p151/abs2/satz1, 10011138/p151/abs2/satz2
    § 151 Abs 2: Rücklegungsbeschluss ohne Vergehen oder bei Ausschluss, sonst Erhebungen oder sogleich die Einleitung.
    `none`, solange die Beurteilung offen ist. -/
def kommissionBeschluss (vergehenVorhanden ausgeschlossen : Wertung) (erhebungenNoetig : Bool) : Option Beschluss :=
  if vergehenVorhanden = .nein ∨ ausgeschlossen = .ja then some .ruecklegung
  else if vergehenVorhanden = .ja ∧ ausgeschlossen = .nein then
    some (if erhebungenNoetig then .erhebungen else .einleitung)
  else none

/-- @key 10011138/p154/abs1/satz3
    § 154 Abs 1 Satz 3: Über einen solchen Antrag, also den des Anwalts auf Einstellung oder Einleitung (nicht auf weitere
    Erhebungen), entscheidet die Kommission, ob Grund zur Verhandlung vorliegt. `none` ohne solchen Antrag oder solange offen. -/
def nachUntersuchung (antragAufEinstellungOderEinleitung : Bool) (grundZurVerhandlung : Wertung) : Option Beschluss :=
  if !antragAufEinstellungOderEinleitung then none
  else match grundZurVerhandlung with
    | .ja => some .einleitung
    | .nein => some .einstellung
    | .offen => none

/-- @key 10011138/p154/abs2/satz1
    § 154 Abs 2 Satz 1: Ein Einleitungsbeschluss muss die Beschuldigungspunkte bestimmt bezeichnen; für andere Beschlüsse
    schweigt der Satz. -/
def einleitungsbeschlussOrdentlich (beschluss : Beschluss) (punkteBestimmtBezeichnet : Wertung) : Wertung :=
  if beschluss = .einleitung then punkteBestimmtBezeichnet else .offen

/-- Wer am Verfahren beteiligt ist. -/
inductive Beteiligter where
  /-- Der Disziplinaranwalt. -/
  | anwalt
  /-- Der Beschuldigte. -/
  | beschuldigter
  /-- Der Anzeiger, etwa eine Patientin. -/
  | anzeiger
  deriving DecidableEq, Repr

/-- @key 10011138/p151/abs3/satz1, 10011138/p154/abs3/satz1
    § 151 Abs 3 und § 154 Abs 3: Gegen Rücklegungs- und Einstellungsbeschluss kann der Disziplinaranwalt Beschwerde erheben.
    Dem Anzeiger gibt das Gesetz dieses Recht nicht; Parteistellung hat im Verfahren der Anwalt (§ 141). -/
def beschwerdeGegenEinstellung : Beteiligter → Wertung
  | .anwalt => .ja
  | .anzeiger => .nein
  | .beschuldigter => .offen

/-! ## Untersuchungsführer und Akteneinsicht (§§ 151 bis 153) -/

/-- @key 10011138/p151/abs5, 10011138/p152/t1/satz1, 10011138/p152/t1/satz2, 10011138/p152/t1/satz3
    § 151 Abs 5 und § 152: Der Untersuchungsführer kommt aus der Liste des Vorstandes; er kann wegen Befangenheit abgelehnt
    werden, die Ausschlussgründe des § 146 Abs 1 und 2 gelten sinngemäß; der Vorsitzende entscheidet. -/
def untersuchungsfuehrerTauglich (ausDerListe : Bool) (befangen ausgeschlossen : Wertung) : Wertung :=
  (Wertung.ofBool ausDerListe).und (befangen.oder ausgeschlossen).nicht

/-- @key 10011138/p153/abs2/satz1, 10011138/p153/abs2/satz2
    § 153 Abs 2: Wer als Zeuge vorgeladen ist, muss erscheinen (Vernehmung sinngemäß nach §§ 155 bis 159 StPO). -/
def erscheinenspflicht (alsZeugeVorgeladen : Bool) : Wertung := if alsZeugeVorgeladen then .ja else .offen

/-- @key 10011138/p153/abs1/satz1, 10011138/p153/abs2/satz3
    § 153 Abs 1 und 2: Ohne Gelegenheit zur Stellungnahme für den Beschuldigten oder mit einer Beeidigung durch den
    Untersuchungsführer ist die Untersuchung nicht ordnungsgemäß; sonst ist damit noch nichts bejaht. -/
def untersuchungOrdnungsgemaess (gelegenheitZurStellungnahme jemandBeeidet : Bool) : Wertung :=
  if !gelegenheitZurStellungnahme || jemandBeeidet then .nein else .offen

/-- @key 10011138/p153/abs3/satz3
    § 153 Abs 3 Satz 3: Die Kosten der Erhebungen trägt vorläufig die Österreichische Ärztekammer. -/
def vorlaeufigerKostentraeger (rechtshilfeErhebung : Bool) : Wertung := if rechtshilfeErhebung then .ja else .offen

/-- @key 10011138/p153/abs3/satz4, 10011138/p153/abs3/satz5
    § 153 Abs 3: Zu Vernehmungen und Augenscheinen sind Untersuchungsführer, Anwalt, Beschuldigter und Verteidiger zu laden;
    sie dürfen fragen. Der Anzeiger ist nicht genannt. -/
def ladungUndFragerecht : Beteiligter → Wertung
  | .anwalt | .beschuldigter => .ja
  | .anzeiger => .offen

/-- @key 10011138/p153/abs4/satz1, 10011138/p153/abs4/satz2, 10011138/p153/abs4/satz3, 10011138/p155/abs3/satz1, 10011138/p155/abs3/satz2
    § 153 Abs 4 und § 155 Abs 3: Beschuldigter, Verteidiger und Anwalt haben Akteneinsicht, ausgenommen Beratungsprotokolle und
    Berichtsentwürfe; bis zum Einleitungsbeschluss kann der Untersuchungsführer einzelne Stücke dem Beschuldigten vorenthalten,
    wenn die Untersuchung sonst gefährdet wäre. Die Gefahr allein nimmt die Einsicht nicht, er muss das Stück auch ausgeschlossen
    haben. -/
def akteneinsicht (wer : Beteiligter)
    (beratungsprotokollOderEntwurf vomUntersuchungsfuehrerAusgeschlossen gefaehrdetUntersuchung einleitungGefasst : Bool) : Wertung :=
  match wer with
  | .anzeiger => .offen
  | .anwalt => Wertung.ofBool (!beratungsprotokollOderEntwurf)
  | .beschuldigter =>
    Wertung.ofBool (!beratungsprotokollOderEntwurf &&
      (einleitungGefasst || !(vomUntersuchungsfuehrerAusgeschlossen && gefaehrdetUntersuchung)))

/-! ## Ladung, Verteidiger, Abwesenheit, Einspruch (§§ 155 bis 157) -/

/-- @key 10011138/p155/abs1/satz1, 10011138/p155/abs1/satz2, 10011138/p155/abs1/satz3
    § 155 Abs 1: Nach dem Einleitungsbeschluss bestimmt der Vorsitzende Ort, Tag und Stunde, lädt Beschuldigten, Verteidiger und
    Zeugen, verständigt den Anwalt und nennt dem Beschuldigten die Namen der Kommission. -/
def ladungVollstaendig (ortTagStunde geladen anwaltVerstaendigt namenMitgeteilt : Bool) : Bool :=
  ortTagStunde && geladen && anwaltVerstaendigt && namenMitgeteilt

/-- @key 10011138/p155/abs1/satz4
    § 155 Abs 1 Satz 4: 14 Tage Zeit zur Vorbereitung der Verteidigung ab Zustellung der Ladung. Gehen die beiden Zählweisen
    (Verhandlung erst nach dem Fristende oder schon am letzten Tag) auseinander, ist das Ergebnis offen. -/
def vorbereitungszeitGewahrt (k : Fristkalender) (zustellungLadung verhandlung : Datum) : Wertung :=
  let ende := mindestfristEnde k zustellungLadung.toTag 14
  let streng := mindestfristGewahrt .verhandlungNachFristende ende verhandlung.toTag
  if streng = mindestfristGewahrt .verhandlungAmFristendeZulaessig ende verhandlung.toTag then streng else .offen

/-- Wer verteidigt. -/
inductive Verteidiger where
  /-- Verteidiger im Sinn des § 58 StPO. -/
  | rechtsanwalt
  /-- Berufskollege des Beschuldigten. -/
  | berufskollege
  /-- Machthaber (§ 455 Abs 2 StPO). -/
  | machthaber
  deriving DecidableEq, Repr

/-- @key 10011138/p156/t1/satz1, 10011138/p156/t1/satz2, 10011138/p156/t1/satz3
    § 156: Der Beschuldigte darf sich verteidigen lassen, auch durch Berufskollegen; die Vertretung durch einen Machthaber ist
    unzulässig. -/
def verteidigerZulaessig : Verteidiger → Bool
  | .rechtsanwalt | .berufskollege => true
  | .machthaber => false

/-- @key 10011138/p157/abs1/satz1
    § 157 Abs 1 Satz 1: In Abwesenheit darf verhandelt und entschieden werden, wenn der Beschuldigte zuvor Gelegenheit zur
    Stellungnahme hatte, ordnungsgemäß geladen wurde und ohne ausreichende Entschuldigung fernbleibt. -/
def abwesenheitsverfahrenZulaessig (gelegenheitGehabt ladungOrdnungsgemaess : Bool) (entschuldigungAusreichend : Wertung) : Wertung :=
  (Wertung.ofBool (gelegenheitGehabt && ladungOrdnungsgemaess)).und entschuldigungAusreichend.nicht

/-- Ergebnis eines Einspruchs gegen ein Abwesenheitserkenntnis. -/
inductive Einspruch where
  /-- Unzulässig: kein Abwesenheitserkenntnis oder verspätet. -/
  | unzulaessig
  /-- Stattgeben: neue mündliche Verhandlung. -/
  | neueVerhandlung
  /-- Nicht stattzugeben. -/
  | abweisen
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p157/abs1/satz2, 10011138/p157/abs1/satz3, 10011138/p157/abs2/satz1, 10011138/p157/abs2/satz2
    § 157: Einspruch an die Kommission binnen der Rechtsmittelfrist; stattzugeben ist, wenn ein unabweisliches Hindernis
    nachgewiesen wird, dann ist neu zu verhandeln. -/
def einspruch (abwesenheitserkenntnis : Bool) (innerhalbRechtsmittelfrist hindernisNachgewiesen : Wertung) : Einspruch :=
  if !abwesenheitserkenntnis || innerhalbRechtsmittelfrist = .nein then .unzulaessig
  else if innerhalbRechtsmittelfrist = .offen then .offen
  else match hindernisNachgewiesen with
    | .ja => .neueVerhandlung
    | .nein => .abweisen
    | .offen => .offen

/-- @key 10011138/p157/abs2/satz3
    § 157 Abs 2 Satz 3: Bleibt der Beschuldigte auch bei der neuen Verhandlung aus, ist das angefochtene Erkenntnis ihm
    gegenüber rechtskräftig. -/
def erkenntnisRechtskraeftig (neueVerhandlungAngeordnet erneutAusgeblieben : Bool) : Wertung :=
  if neueVerhandlungAngeordnet && erneutAusgeblieben then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Nach dem Gesetzestext kann nur der Disziplinaranwalt gegen Einstellung und Rücklegung vorgehen, nicht der Anzeiger. -/
theorem aerzteg_anzeiger_kann_nicht_anfechten :
    beschwerdeGegenEinstellung .anzeiger = .nein ∧ beschwerdeGegenEinstellung .anwalt = .ja := by decide

/-- 14 Tage zur Vorbereitung, Ladung zugestellt am 1. März 2027: am 14. März darf nicht verhandelt werden, am 15. ist es offen, ab dem
    16. darf verhandelt werden. -/
theorem aerzteg_vierzehn_tage_vorbereitung :
    vorbereitungszeitGewahrt (argKalender .offen) ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = .nein ∧
    vorbereitungszeitGewahrt (argKalender .offen) ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .offen ∧
    vorbereitungszeitGewahrt (argKalender .offen) ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .ja := by
  decide +kernel

/-- Ein Einspruch hat nur bei nachgewiesenem unabweislichem Hindernis Erfolg. -/
theorem aerzteg_einspruch_nur_bei_unabweislichem_hindernis :
    einspruch true .ja .ja = .neueVerhandlung ∧ einspruch true .ja .nein = .abweisen ∧ einspruch true .nein .ja = .unzulaessig ∧
    einspruch false .ja .ja = .unzulaessig := by decide

example : zuleitungAnAnwalt .disziplinarrat = .ja ∧ zuleitungAnAnwalt .landeskammer = .ja ∧
    zuleitungAnAnwalt .bundeskammer = .ja ∧ zuleitungAnAnwalt .sonst = .offen := by decide
example : schrittDesAnwalts .ja .nein false false = .einleitungBeantragen ∧
    schrittDesAnwalts .ja .nein false true = .erhebungenBeantragen ∧ schrittDesAnwalts .nein .nein false false = .zuruecklegen ∧
    schrittDesAnwalts .ja .ja false false = .zuruecklegen ∧ schrittDesAnwalts .nein .nein true false = .einleitungBeantragen ∧
    schrittDesAnwalts .offen .nein false false = .offen ∧ schrittDesAnwalts .ja .offen false false = .offen := by decide
example : ergaenzendeAeusserungZulaessig false = .ja ∧ ergaenzendeAeusserungZulaessig true = .offen ∧
    erneuterAntragOhneWiederaufnahme false = .ja ∧ erneuterAntragOhneWiederaufnahme true = .offen := by decide
example : schrittDesVorsitzenden true false = some .untersuchungsfuehrerBeauftragen ∧
    schrittDesVorsitzenden true true = some .kommissionEinberufen ∧ schrittDesVorsitzenden false false = none := by decide
example : kommissionBeschluss .nein .nein false = some .ruecklegung ∧ kommissionBeschluss .ja .ja false = some .ruecklegung ∧
    kommissionBeschluss .ja .nein true = some .erhebungen ∧ kommissionBeschluss .ja .nein false = some .einleitung ∧
    kommissionBeschluss .offen .nein false = none ∧ kommissionBeschluss .ja .offen false = none := by decide
example : nachUntersuchung true .ja = some .einleitung ∧ nachUntersuchung true .nein = some .einstellung ∧
    nachUntersuchung true .offen = none ∧ nachUntersuchung false .ja = none := by decide
example : einleitungsbeschlussOrdentlich .einleitung .ja = .ja ∧ einleitungsbeschlussOrdentlich .einleitung .nein = .nein ∧
    einleitungsbeschlussOrdentlich .einstellung .nein = .offen := by decide
example : untersuchungOrdnungsgemaess true false = .offen ∧ untersuchungOrdnungsgemaess false false = .nein ∧
    untersuchungOrdnungsgemaess true true = .nein := by decide
example : beschwerdeGegenEinstellung .beschuldigter = .offen ∧ ladungUndFragerecht .anwalt = .ja ∧
    ladungUndFragerecht .beschuldigter = .ja ∧ ladungUndFragerecht .anzeiger = .offen := by decide
example : untersuchungsfuehrerTauglich true .nein .nein = .ja ∧ untersuchungsfuehrerTauglich true .ja .nein = .nein ∧
    untersuchungsfuehrerTauglich true .nein .ja = .nein ∧ untersuchungsfuehrerTauglich true .offen .nein = .offen ∧
    untersuchungsfuehrerTauglich false .nein .nein = .nein := by decide
example : erscheinenspflicht true = .ja ∧ erscheinenspflicht false = .offen ∧
    vorlaeufigerKostentraeger true = .ja ∧ vorlaeufigerKostentraeger false = .offen := by decide
example : akteneinsicht .anwalt false true true false = .ja ∧ akteneinsicht .anwalt true false false true = .nein ∧
    akteneinsicht .beschuldigter false false false false = .ja ∧ akteneinsicht .beschuldigter false true true false = .nein ∧
    akteneinsicht .beschuldigter false false true false = .ja ∧ akteneinsicht .beschuldigter false true false false = .ja ∧
    akteneinsicht .beschuldigter false true true true = .ja ∧ akteneinsicht .beschuldigter true false false true = .nein ∧
    akteneinsicht .anzeiger false false false true = .offen := by decide
example : ladungVollstaendig true true true true = true ∧ ladungVollstaendig false true true true = false ∧
    ladungVollstaendig true false true true = false ∧ ladungVollstaendig true true false true = false ∧
    ladungVollstaendig true true true false = false := by decide
example : verteidigerZulaessig .rechtsanwalt = true ∧ verteidigerZulaessig .berufskollege = true ∧
    verteidigerZulaessig .machthaber = false := by decide
example : abwesenheitsverfahrenZulaessig true true .nein = .ja ∧ abwesenheitsverfahrenZulaessig true true .ja = .nein ∧
    abwesenheitsverfahrenZulaessig true true .offen = .offen ∧ abwesenheitsverfahrenZulaessig false true .nein = .nein ∧
    abwesenheitsverfahrenZulaessig true false .nein = .nein := by decide
example : einspruch true .offen .ja = .offen ∧ einspruch true .offen .nein = .offen ∧ einspruch true .ja .offen = .offen := by
  decide
example : erkenntnisRechtskraeftig true true = .ja ∧ erkenntnisRechtskraeftig true false = .offen ∧
    erkenntnisRechtskraeftig false true = .offen := by decide

end AustrianLawLean.AerzteG.Disziplinarermittlung
