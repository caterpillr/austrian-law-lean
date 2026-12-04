import AustrianLawLean.WaffG.Kategorien

/-!
# Waffenbesitzkarte und Waffenpass (§§ 7, 11, 20 bis 22, 44c WaffG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WaffG 1996 (Gesetzesnummer 10006016):
§ 7 (`NOR12066044`), § 11 (`NOR40271899`), § 20 (`NOR40271907`), § 21 (`NOR40271908`), § 22
(`NOR40271909`), § 44c (`NOR40271933`). Eine schon kundgemachte künftige Fassung gibt es nach
RIS-Abfrage (`--datum 2028-01-01`) nicht. Aufgehoben sind § 21 Abs 5 und 6 (BGBl. I Nr. 56/2025).

Zitate:
* **§ 7 WaffG:** „(1) Eine Waffe führt, wer sie bei sich hat. (2) Eine Waffe führt jedoch nicht, wer
  sie innerhalb von Wohn- oder Betriebsräumen oder eingefriedeten Liegenschaften mit Zustimmung des zu
  ihrer Benützung Berechtigten bei sich hat. (3) Eine Waffe führt weiters nicht, wer sie - in den
  Fällen einer Schußwaffe ungeladen - in einem geschlossenen Behältnis und lediglich zu dem Zweck, sie
  von einem Ort zu einem anderen zu bringen, bei sich hat (Transport).“
* **§ 11 Abs 1 und 2 Satz 1 WaffG:** „Der Besitz von Waffen, Munition und Knallpatronen ist Menschen
  unter 18 Jahren verboten. […] Die Behörde kann auf Antrag des gesetzlichen Vertreters Menschen nach
  Vollendung des 16. Lebensjahres für Schusswaffen der Kategorie C oder für Waffen gemäß § 45
  Ausnahmen vom Verbot des Abs. 1 für jagdliche oder sportliche Zwecke bewilligen, wenn der
  Jugendliche verlässlich und reif genug ist, die mit dem Gebrauch von Waffen verbundenen Gefahren
  einzusehen und sich dieser Einsicht gemäß zu verhalten.“
* **§ 11 Abs 3 und 4 WaffG:** „Abs. 1 gilt nicht, wenn und insoweit Waffen und Munition bei der
  beruflichen Ausbildung Jugendlicher im Rahmen eines gesetzlich anerkannten Lehr- oder
  Ausbildungsverhältnisses benötigt werden. (4) Rechtsgeschäfte, die dem Verbot des Abs. 1
  zuwiderlaufen, sind nichtig, soweit keine Ausnahme gemäß Abs. 2 bewilligt wurde.“
* **§ 20 Abs 1 WaffG:** „Der Erwerb, der Besitz und das Führen von Schusswaffen der Kategorie B ist nur
  auf Grund einer behördlichen Bewilligung zulässig. Die Bewilligung zum Erwerb, Besitz und zum Führen
  dieser Waffen ist von der Behörde durch die Ausstellung eines Waffenpasses, die Bewilligung zum
  Erwerb und zum Besitz dieser Waffen ist von der Behörde durch die Ausstellung einer
  Waffenbesitzkarte, zu erteilen.“
* **§ 20 Abs 2 WaffG:** „Eine dem Inhaber einer gültigen Jagdkarte ausgestellte Waffenbesitzkarte der
  Kategorie B berechtigt während der rechtmäßigen, nach den landesrechtlichen Vorschriften zulässigen
  und tatsächlichen Ausübung der Jagd auch zum Führen von Schusswaffen der Kategorie B.“
* **§ 21 Abs 1 WaffG:** „Die Behörde hat verlässlichen EWR-Bürgern, die das 25. Lebensjahr vollendet
  haben und bei denen – soweit es sich nicht um Angehörige der in § 22 Abs. 2 Z 2 bis 4 genannten
  Berufsgruppen handelt – keine Tatsachen die Annahme rechtfertigen, dass sie einen
  verfassungsgefährdenden Angriff gemäß § 6 Abs. 3 SNG begehen werden, und die für den Besitz einer
  Schusswaffe der Kategorie B eine Rechtfertigung anführen können, auf Antrag eine Waffenbesitzkarte
  auszustellen. Die Ausstellung einer Waffenbesitzkarte an andere verlässliche Menschen, die das 25.
  Lebensjahr vollendet haben und für den Besitz einer solchen Waffe eine Rechtfertigung anführen
  können, liegt im Ermessen der Behörde; ebenso die Ausstellung an verlässliche Menschen, die das 18.
  Lebensjahr vollendet haben, sofern sie den Nachweis erbringen, daß der Besitz einer solchen Waffe
  für die Ausübung ihres Berufes erforderlich ist.“
* **§ 21 Abs 1a Satz 1 WaffG:** „Für Inhaber einer gültigen Jagdkarte gilt als erforderliches
  Mindestalter hinsichtlich des Erwerbs und des Besitzes von Schusswaffen der Kategorie B das
  vollendete 21. Lebensjahr, sofern sie den Nachweis erbringen, dass der Besitz einer solchen Waffe
  für die Ausübung der Jagd erforderlich ist.“
* **§ 21 Abs 2 WaffG:** „Die Behörde hat verlässlichen EWR-Bürgern, die das 25. Lebensjahr vollendet
  haben und bei denen – soweit es sich nicht um Angehörige der in § 22 Abs. 2 Z 2 bis 4 genannten
  Berufsgruppen handelt – keine Tatsachen die Annahme rechtfertigen, dass sie einen
  verfassungsgefährdenden Angriff gemäß § 6 Abs. 3 SNG begehen werden und einen Bedarf zum Führen von
  Schusswaffen der Kategorie B nachweisen, einen Waffenpass auszustellen. Die Ausstellung eines
  Waffenpasses an andere verlässliche Menschen, die das 25. Lebensjahr vollendet haben und bei denen
  keine Tatsachen die Annahme rechtfertigen, dass sie einen verfassungsgefährdenden Angriff gemäß § 6
  Abs. 3 SNG begehen werden, liegt im Ermessen der Behörde.“
* **§ 21 Abs 3 Satz 1 WaffG:** „Die Ausstellung von Waffenpässen an verlässliche Menschen, die das 18.
  Lebensjahr vollendet haben und den Nachweis erbringen, daß sie entweder beruflichen oder als
  Inhaber einer gültigen Jagdkarte jagdlichen Bedarf zum Führen von Schusswaffen der Kategorie B
  haben, liegt im Ermessen der Behörde.“
* **§ 21 Abs 4 WaffG:** „Wird ein Waffenpaß nur im Hinblick auf die besonderen Gefahren ausgestellt,
  die bei der Ausübung einer bestimmten Tätigkeit auftreten, so hat die Behörde die Befugnis zum
  Führen durch einen Vermerk im Waffenpaß so zu beschränken, daß die Befugnis zum Führen erlischt,
  sobald der Berechtigte diese Tätigkeit künftig nicht mehr ausüben will oder darf. Tritt dies ein,
  so berechtigt ein solcher Waffenpaß nur mehr zum Besitz der Waffen im bisherigen Umfang; einer
  gesonderten Rechtfertigung bedarf es hierfür nicht.“
* **§ 22 Abs 1 WaffG:** „Eine Rechtfertigung im Sinne des § 21 Abs. 1 ist jedenfalls als gegeben
  anzunehmen, wenn der Betroffene glaubhaft macht, dass er 1. die Schusswaffe der Kategorie B
  innerhalb von Wohn- oder Betriebsräumen oder seiner eingefriedeten Liegenschaften zur
  Selbstverteidigung bereithalten will oder 2. Schusswaffen der Kategorie B sammelt oder 3. die
  Schusswaffe der Kategorie B für die Ausübung der Jagd oder des Schießsports benötigt.“
* **§ 22 Abs 2 WaffG:** „Ein Bedarf im Sinne des § 21 Abs. 2 ist jedenfalls als gegeben anzunehmen,
  wenn 1. der Betroffene glaubhaft macht, dass er außerhalb von Wohn- oder Betriebsräumen oder seiner
  eingefriedeten Liegenschaften besonderen Gefahren ausgesetzt ist, denen am zweckmäßigsten mit
  Waffengewalt wirksam begegnet werden kann oder 2. es sich um ein Organ des öffentlichen
  Sicherheitsdienstes handelt (§ 5 Abs. 2 SPG) oder 3. es sich um einen Angehörigen der
  Militärpolizei oder 4. es sich um einen Angehörigen der Justizwache handelt.“
* **§ 44c Abs 1 WaffG:** „Die Gültigkeitsdauer von Waffenbesitzkarten und Waffenpässen ist bei der
  Erstausstellung jeweils auf fünf Jahre befristet. Danach ist die Gültigkeitsdauer für solche
  Waffenpässe und Waffenbesitzkarten, die für EWR-Bürger ausgestellt werden, unbefristet; hingegen
  ist die Gültigkeitsdauer der für andere ausgestellten Waffenpässe und Waffenbesitzkarten
  angemessen zu befristen.“
* **§ 44c Abs 3 WaffG:** „Ein nach Ablauf der Gültigkeitsdauer der bisherigen Waffenbesitzkarte oder
  des bisherigen Waffenpasses eingebrachter Antrag gilt nur dann als rechtzeitig eingebracht, wenn 1.
  der Antragsteller gleichzeitig mit dem Antrag glaubhaft macht, dass er durch ein unvorhergesehenes
  oder unabwendbares Ereignis gehindert war, rechtzeitig den Antrag zu stellen, und ihn kein
  Verschulden oder nur ein minderer Grad des Versehens trifft, und 2. der Antrag binnen zwei Wochen
  nach dem Wegfall des Hindernisses gestellt wird. Bei Versäumung der Frist gemäß Z 2 gilt der Antrag
  jedenfalls als nicht rechtzeitig eingebracht.“
* **§ 44c Abs 4 WaffG:** „Bis zur Entscheidung über einen rechtzeitig eingebrachten Antrag auf
  Ausstellung einer neuen Waffenbesitzkarte oder eines neuen Waffenpasses ist der Besitz der
  entsprechenden Schusswaffen jedenfalls erlaubt. Wird dem Antrag auf Ausstellung einer
  Waffenbesitzkarte oder eines Waffenpasses nicht stattgegeben, hat der Antragsteller die
  Schusswaffen binnen zwei Wochen nach Eintritt der Rechtskraft des Bescheides einem Berechtigten zu
  überlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "WaffG §21" --gericht Vwgh --text` (die ersten zehn Treffer gesichtet).
* **VwGH Ra 2025/03/0051** (ECLI:AT:VWGH:2026:RA2025030051.L01): „§ 22 Abs. 2 Z 2 bis 4 WaffG normiert
  einen ex lege Bedarf zum Führen von Schusswaffen der Kategorie B für die dort genannten
  Berufsgruppen.“ Ehemalige Organe des öffentlichen Sicherheitsdienstes könnten sich „nicht mehr auf
  den ex lege Bedarf gemäß § 22 Abs. 2 Z 2 WaffG berufen“. Im Modell zählt die Berufsgruppe nur, wenn
  sie noch ausgeübt wird (`berufsgruppe`).
* **VwGH Ra 2025/03/0051** (ECLI:AT:VWGH:2026:RA2025030051.L02): „Das Erlöschen der Berechtigung zum
  Führen erfolgt bei Eintritt der im Beschränkungsvermerk festgelegten Voraussetzungen von Gesetzes
  wegen.“ Das Modell lässt die Führensbefugnis bei Wegfall der Tätigkeit ohne weiteren Bescheid
  entfallen (`umfang`).

## Befunde

* **Ermessen ist kein Anspruch (`ermessen_ist_kein_anspruch`):** Wer das Mindestalter nicht erreicht,
  keinen EWR-Bezug hat oder keine Rechtfertigung vorbringt, hat keinen Anspruch auf die Waffenbesitzkarte;
  das Modell gibt in diesen Fällen `Entscheidung.ermessen` oder `Entscheidung.versagt` aus, nie
  `anspruch`.
* **Jagd senkt das Mindestalter auf 21 (`jagdkarte_senkt_mindestalter`):** Ein verlässlicher
  EWR-Bürger mit Jagdkarte, Rechtfertigung und Nachweis jagdlicher Erforderlichkeit hat mit 21 Anspruch
  auf die Waffenbesitzkarte, ohne Jagdkarte erst mit 25.
* **Waffenpass ohne Bedarf nur im Ermessen (`waffenpass_ohne_bedarf_nur_ermessen`):** Ohne
  nachgewiesenen Bedarf gibt es den Waffenpass höchstens im Ermessen der Behörde (§ 21 Abs 2
  Satz 2), auch für verlässliche EWR-Bürger über 25.
* **Waffenbesitzkarte genügt für das Führen nur bei der Jagd (`wbk_fuehren_nur_bei_jagd`):** Ohne
  Waffenpass ist das Führen von Kategorie B nur mit Waffenbesitzkarte, gültiger Jagdkarte und
  während der tatsächlichen Jagd zulässig (§ 20 Abs 2).
* **Kein Führen im Haus (`daheim_ist_kein_fuehren`):** Wer eine Waffe in den eigenen Wohnräumen bei
  sich hat, führt sie nicht (§ 7 Abs 2); im Transportfall nur dann nicht, wenn sie (bei Schusswaffen)
  ungeladen im geschlossenen Behältnis zum Zweck des Transports ist (`fuehren_beispiele`).
* **Rechtzeitigkeit bei Ablauf (`antrag_rechtzeitigkeit`):** Ein Antrag nach Ablauf der Gültigkeit ist nur
  mit unabwendbarem Ereignis und binnen zwei Wochen nach dessen Wegfall rechtzeitig; bis zur
  Entscheidung über einen rechtzeitigen Antrag ist der Besitz erlaubt.

**Annahmen:** (1) „Andere verlässliche Menschen“ in § 21 Abs 1 Satz 2 sind alle, die Satz 1 nicht
erfüllen, auch EWR-Bürger, bei denen Tatsachen für einen verfassungsgefährdenden Angriff sprechen
(der Wortlaut des Satzes 2 enthält diese Einschränkung nicht). Das ist eine Lesart ohne Rechtsprechung.
(2) Das Mindestalter 21 nach Abs 1a wird für Anspruch und Ermessen in Abs 1 anstelle von 25
angewendet. (3) Fristen und Daten sind Tage ab beliebigem Bezugspunkt; Berechnung nach AVG nicht
modelliert.

## Nicht modelliert

* Ob eine Rechtfertigung oder ein Bedarf glaubhaft gemacht wurde (Parameter), die Prüfung der
  Verfassungsgefährdung (§ 6 Abs 3 SNG) im Einzelnen, Verlässlichkeit (siehe `WaffG.Verlaesslichkeit`).
* § 21 Abs 1a Satz 2 und Abs 3 Satz 2 (Vermerk: Faustfeuerwaffen bis 25 nicht), § 20 Abs 3 bis 5
  (Wohnsitz in anderem EU-Staat, Europäischer Feuerwaffenpass), § 22 Abs 3 (Rechtfertigung bei
  befristeter Karte), § 11 Abs 5 (Schützenvereinigungen), Waffen nach § 45 im Rahmen des § 11 Abs 2,
  Verfahren und Rechtsschutz, die Wartefrist (siehe `WaffG.Registrierung`).
* Anzahl der Waffen (siehe `WaffG.Anzahl`), Waffenverbote (siehe `WaffG.Waffenverbot`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WaffG.Dokumente

open Kategorien

/-! ### Führen (§ 7) und Bewilligungspflicht (§ 20) -/

/-- Lage, in der jemand eine Waffe bei sich hat. -/
structure Lage where
  /-- Die Waffe wird bei sich gehabt (§ 7 Abs 1). -/
  beiSich : Bool
  /-- Innerhalb von Wohn- oder Betriebsräumen oder eingefriedeten Liegenschaften mit Zustimmung des
      zur Benützung Berechtigten (§ 7 Abs 2). -/
  innerhalbMitZustimmung : Bool := false
  /-- Die Waffe ist eine Schusswaffe. -/
  schusswaffe : Bool := true
  /-- Die Schusswaffe ist geladen. -/
  geladen : Bool := false
  /-- In einem geschlossenen Behältnis (§ 7 Abs 3). -/
  geschlossenesBehaeltnis : Bool := false
  /-- Lediglich zu dem Zweck, die Waffe von einem Ort zu einem anderen zu bringen. -/
  nurTransportzweck : Bool := false
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 3: Führen. -/
def fuehrt (l : Lage) : Bool :=
  l.beiSich && !l.innerhalbMitZustimmung &&
    !((!l.schusswaffe || !l.geladen) && l.geschlossenesBehaeltnis && l.nurTransportzweck)

/-- Wer eine Waffe in den eigenen Wohnräumen bei sich hat, führt sie nicht. -/
theorem daheim_ist_kein_fuehren (l : Lage) (h : l.innerhalbMitZustimmung = true) :
    fuehrt l = false := by
  simp [fuehrt, h]

/-- Beispiele für beide Ausgänge. -/
theorem fuehren_beispiele :
    fuehrt { beiSich := true } = true ∧
    fuehrt { beiSich := false } = false ∧
    fuehrt { beiSich := true, innerhalbMitZustimmung := true } = false ∧
    fuehrt { beiSich := true, geschlossenesBehaeltnis := true, nurTransportzweck := true } = false ∧
    fuehrt { beiSich := true, geladen := true, geschlossenesBehaeltnis := true,
             nurTransportzweck := true } = true := by
  decide

/-- § 20 Abs 1 und 2: Das Führen von Schusswaffen der Kategorie B ist zulässig mit Waffenpass, oder
    mit Waffenbesitzkarte und gültiger Jagdkarte während der tatsächlichen Jagd. -/
def fuhrenKatBZulaessig (waffenpass wbk jagdkarte waehrendJagd : Bool) : Bool :=
  waffenpass || (wbk && jagdkarte && waehrendJagd)

/-- Ohne Waffenpass genügt die Waffenbesitzkarte nur bei der Jagd mit gültiger Jagdkarte. -/
theorem wbk_fuehren_nur_bei_jagd (wbk jagdkarte waehrendJagd : Bool)
    (h : fuhrenKatBZulaessig false wbk jagdkarte waehrendJagd = true) :
    wbk = true ∧ jagdkarte = true ∧ waehrendJagd = true := by
  simp_all [fuhrenKatBZulaessig]

/-- Nicht-Leerheit: beide Ausgänge. -/
theorem fuehren_katB_beispiele :
    fuhrenKatBZulaessig true false false false = true ∧
    fuhrenKatBZulaessig false true true true = true ∧
    fuhrenKatBZulaessig false true true false = false ∧
    fuhrenKatBZulaessig false true false true = false := by
  decide

/-! ### Mindestalter (§ 11) -/

/-- § 11 Abs 1 bis 3: Der Besitz ist Menschen unter 18 Jahren verboten, außer mit Bewilligung nach
    Abs 2 (ab 16 Jahren, nur Kategorie C, jagdlicher oder sportlicher Zweck) oder bei beruflicher
    Ausbildung im Lehr- oder Ausbildungsverhältnis (Abs 3). Waffen nach § 45 sind nicht modelliert. -/
def besitzVerboten (alter : Nat) (kat : Kategorie) (bewilligungAbs2 ausbildungAbs3 : Bool) : Bool :=
  alter < 18 && !ausbildungAbs3 && !(bewilligungAbs2 && 16 ≤ alter && kat == .c)

/-- § 11 Abs 4: Ein Rechtsgeschäft, das dem Verbot des Abs 1 zuwiderläuft, ist nichtig, soweit
    keine Ausnahme nach Abs 2 bewilligt wurde. Es läuft dem Verbot zuwider, wenn der Besitz verboten ist. -/
def rechtsgeschaeftNichtig (alter : Nat) (kat : Kategorie) (bewilligungAbs2 ausbildungAbs3 : Bool) :
    Bool :=
  besitzVerboten alter kat bewilligungAbs2 ausbildungAbs3

/-- Beispiele: 17 Jahre ohne Bewilligung: verboten; 17 mit Bewilligung für Kategorie C: erlaubt;
    mit Bewilligung für Kategorie B: verboten; 15 mit Bewilligung: verboten; 18: erlaubt. -/
theorem mindestalter_beispiele :
    besitzVerboten 17 .c false false = true ∧
    besitzVerboten 17 .c true false = false ∧
    besitzVerboten 17 .b true false = true ∧
    besitzVerboten 15 .c true false = true ∧
    besitzVerboten 18 .b false false = false ∧
    besitzVerboten 17 .b false true = false := by
  decide

/-- Ab 18 ist der Besitz nie nach § 11 verboten. -/
theorem volljaehrig_nie_verboten (alter : Nat) (h : 18 ≤ alter) (k : Kategorie) (b a : Bool) :
    besitzVerboten alter k b a = false := by
  have : ¬ alter < 18 := by omega
  simp [besitzVerboten, this]

/-! ### Rechtfertigung, Bedarf (§ 22) und Ausstellung (§ 21) -/

/-- Antragsteller auf Waffenbesitzkarte oder Waffenpass für Kategorie B. -/
structure Antragsteller where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- EWR-Bürger. -/
  ewr : Bool
  /-- Verlässlich (§ 8, siehe `WaffG.Verlaesslichkeit.verlaesslich`). -/
  verlaesslich : Bool := true
  /-- Tatsachen rechtfertigen die Annahme eines verfassungsgefährdenden Angriffs (§ 6 Abs 3 SNG). -/
  verfassungsgefaehrdung : Bool := false
  /-- Angehöriger einer in § 22 Abs 2 Z 2 bis 4 genannten Berufsgruppe (Organ des öffentlichen
      Sicherheitsdienstes, Militärpolizei, Justizwache), und zwar noch in dieser Tätigkeit. -/
  berufsgruppe : Bool := false
  /-- Inhaber einer gültigen Jagdkarte. -/
  jagdkarte : Bool := false
  /-- § 22 Abs 1 Z 1: Selbstverteidigung in Wohn- oder Betriebsräumen oder eingefriedeten
      Liegenschaften (glaubhaft gemacht). -/
  selbstverteidigungDaheim : Bool := false
  /-- § 22 Abs 1 Z 2: sammelt Schusswaffen der Kategorie B. -/
  sammelt : Bool := false
  /-- § 22 Abs 1 Z 3: benötigt die Waffe für Jagd oder Schießsport. -/
  jagdOderSport : Bool := false
  /-- Eine andere Rechtfertigung (§ 22 Abs 1 sagt „jedenfalls“). -/
  sonstigeRechtfertigung : Bool := false
  /-- § 21 Abs 1 Satz 2: Der Besitz ist für den Beruf erforderlich (nachgewiesen). -/
  berufErforderlich : Bool := false
  /-- § 21 Abs 1a: Der Besitz ist für die Ausübung der Jagd erforderlich (nachgewiesen). -/
  jagdErforderlich : Bool := false
  /-- § 22 Abs 2 Z 1: besondere Gefahren außerhalb von Wohn- oder Betriebsräumen. -/
  besondereGefahren : Bool := false
  /-- Anderer nachgewiesener Bedarf zum Führen (§ 22 Abs 2 sagt „jedenfalls“). -/
  sonstigerBedarf : Bool := false
  /-- § 21 Abs 3: beruflicher Bedarf zum Führen nachgewiesen. -/
  berufsbedarfFuehren : Bool := false
  /-- § 21 Abs 3: jagdlicher Bedarf zum Führen nachgewiesen (nur mit Jagdkarte). -/
  jagdbedarfFuehren : Bool := false
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Rechtfertigung für den Besitz. -/
def rechtfertigung (a : Antragsteller) : Bool :=
  a.selbstverteidigungDaheim || a.sammelt || a.jagdOderSport || a.sonstigeRechtfertigung

/-- § 22 Abs 2: Bedarf zum Führen. -/
def bedarf (a : Antragsteller) : Bool :=
  a.besondereGefahren || a.berufsgruppe || a.sonstigerBedarf

/-- Ergebnis der Prüfung eines Antrags. Nur `anspruch` heißt, dass die Behörde ausstellen muss. -/
inductive Entscheidung where
  /-- Die Behörde hat die Urkunde auszustellen (Anspruch). -/
  | anspruch
  /-- Die Ausstellung liegt im Ermessen der Behörde; das Modell entscheidet nicht. -/
  | ermessen
  /-- Weder Anspruch noch Ermessen nach den modellierten Tatbeständen: nicht auszustellen. -/
  | versagt
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 1a: Mindestalter für die Waffenbesitzkarte. Mit gültiger Jagdkarte und Nachweis
    der jagdlichen Erforderlichkeit 21 Jahre, sonst 25. -/
def mindestalterWbk (a : Antragsteller) : Nat :=
  if a.jagdkarte && a.jagdErforderlich then 21 else 25

/-- § 21 Abs 1: Waffenbesitzkarte für Kategorie B. Anspruch: verlässlicher EWR-Bürger im
    Mindestalter mit Rechtfertigung, bei dem (außer bei den Berufsgruppen des § 22 Abs 2 Z 2 bis 4)
    keine Tatsachen für einen verfassungsgefährdenden Angriff sprechen. Ermessen: andere
    verlässliche Menschen im Mindestalter mit Rechtfertigung (Annahme 1); verlässliche
    Menschen ab 18 Jahren mit nachgewiesener Berufserforderlichkeit. -/
def waffenbesitzkarte (a : Antragsteller) : Entscheidung :=
  if !a.verlaesslich then .versagt
  else if a.ewr && mindestalterWbk a ≤ a.alter && rechtfertigung a &&
      (!a.verfassungsgefaehrdung || a.berufsgruppe) then .anspruch
  else if mindestalterWbk a ≤ a.alter && rechtfertigung a then .ermessen
  else if 18 ≤ a.alter && a.berufErforderlich then .ermessen
  else .versagt

/-- § 21 Abs 2 und 3: Waffenpass. Anspruch: verlässlicher EWR-Bürger ab 25 mit nachgewiesenem Bedarf, bei
    dem (außer bei den Berufsgruppen) keine Tatsachen für einen verfassungsgefährdenden Angriff
    sprechen. Ermessen: sonstige verlässliche Menschen ab 25 ohne solche Tatsachen (auch ohne Bedarf);
    verlässliche Menschen ab 18 mit beruflichem oder (mit Jagdkarte) jagdlichem Bedarf. -/
def waffenpass (a : Antragsteller) : Entscheidung :=
  if !a.verlaesslich then .versagt
  else if a.ewr && 25 ≤ a.alter && bedarf a && (!a.verfassungsgefaehrdung || a.berufsgruppe)
  then .anspruch
  else if 25 ≤ a.alter && !a.verfassungsgefaehrdung then .ermessen
  else if 18 ≤ a.alter && (a.berufsbedarfFuehren || (a.jagdkarte && a.jagdbedarfFuehren))
  then .ermessen
  else .versagt

/-- Ein Anspruch auf die Waffenbesitzkarte setzt Verlässlichkeit, Rechtfertigung und das
    Mindestalter voraus: Fehlt eines davon, gibt es nie einen Anspruch (nur Ermessen oder Versagen). -/
theorem ermessen_ist_kein_anspruch (a : Antragsteller)
    (h : a.verlaesslich = false ∨ rechtfertigung a = false ∨ a.alter < mindestalterWbk a ∨
         a.ewr = false) :
    waffenbesitzkarte a ≠ .anspruch := by
  unfold waffenbesitzkarte
  rcases h with h | h | h | h
  · simp [h]
  · simp [h]
    repeat' split
    all_goals simp
  · have : ¬ mindestalterWbk a ≤ a.alter := by omega
    simp [this]
    repeat' split
    all_goals simp
  · simp [h]
    repeat' split
    all_goals simp

/-- Ohne Verlässlichkeit gibt es weder Waffenbesitzkarte noch Waffenpass, auch nicht im Ermessen. -/
theorem unverlaesslich_versagt (a : Antragsteller) (h : a.verlaesslich = false) :
    waffenbesitzkarte a = .versagt ∧ waffenpass a = .versagt := by
  simp [waffenbesitzkarte, waffenpass, h]

/-- Mit Jagdkarte, Jagdnachweis und Rechtfertigung hat der verlässliche EWR-Bürger ab 21 Anspruch;
    ohne Jagdkarte erst ab 25. -/
theorem jagdkarte_senkt_mindestalter :
    waffenbesitzkarte { alter := 21, ewr := true, jagdkarte := true, jagdErforderlich := true,
                        jagdOderSport := true } = .anspruch ∧
    waffenbesitzkarte { alter := 21, ewr := true, jagdOderSport := true } = .versagt ∧
    waffenbesitzkarte { alter := 25, ewr := true, jagdOderSport := true } = .anspruch := by
  decide

/-- Ohne nachgewiesenen Bedarf gibt es den Waffenpass höchstens im Ermessen. -/
theorem waffenpass_ohne_bedarf_nur_ermessen (a : Antragsteller) (h : bedarf a = false) :
    waffenpass a ≠ .anspruch := by
  unfold waffenpass
  simp [h]
  repeat' split
  all_goals simp

/-- Nicht-Leerheit: alle drei Ausgänge für beide Urkunden, und die Berufsgruppen trotz
    Verfassungsgefährdung. -/
theorem ausstellung_beispiele :
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true } = .anspruch ∧
    waffenbesitzkarte { alter := 30, ewr := false, sammelt := true } = .ermessen ∧
    waffenbesitzkarte { alter := 20, ewr := true, berufErforderlich := true } = .ermessen ∧
    waffenbesitzkarte { alter := 30, ewr := true } = .versagt ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := true }
      = .ermessen ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := true,
                        berufsgruppe := true } = .anspruch ∧
    waffenpass { alter := 30, ewr := true, besondereGefahren := true } = .anspruch ∧
    waffenpass { alter := 30, ewr := true } = .ermessen ∧
    waffenpass { alter := 30, ewr := true, verfassungsgefaehrdung := true } = .versagt ∧
    waffenpass { alter := 19, ewr := true, jagdkarte := true, jagdbedarfFuehren := true }
      = .ermessen ∧
    waffenpass { alter := 19, ewr := true, jagdbedarfFuehren := true } = .versagt ∧
    waffenpass { alter := 30, ewr := true, verlaesslich := false, besondereGefahren := true }
      = .versagt := by
  decide

/-! ### Beschränkungsvermerk (§ 21 Abs 4) -/

/-- Umfang der Berechtigung aus einem Waffenpass. -/
inductive Umfang where
  | fuehrenUndBesitz
  /-- Nur mehr Besitz der Waffen im bisherigen Umfang (§ 21 Abs 4 Satz 2). -/
  | nurBesitz
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Ist der Waffenpass nur wegen der besonderen Gefahren einer bestimmten Tätigkeit
    ausgestellt (Beschränkungsvermerk) und übt der Berechtigte diese Tätigkeit nicht mehr aus oder
    darf er sie nicht mehr ausüben, erlischt die Befugnis zum Führen; er berechtigt nur mehr zum
    Besitz. -/
def umfang (nurFuerTaetigkeit taetigkeitNochAusgeuebt : Bool) : Umfang :=
  if nurFuerTaetigkeit && !taetigkeitNochAusgeuebt then .nurBesitz else .fuehrenUndBesitz

/-- Beispiele für beide Ausgänge. -/
theorem umfang_beispiele :
    umfang true false = .nurBesitz ∧ umfang true true = .fuehrenUndBesitz ∧
    umfang false false = .fuehrenUndBesitz := by
  decide

/-! ### Gültigkeitsdauer und Verlängerung (§ 44c) -/

/-- Gültigkeitsdauer einer Urkunde. -/
inductive Geltung where
  /-- Befristet auf eine Zahl von Jahren. -/
  | befristet (jahre : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- § 44c Abs 1: Bei der Erstausstellung fünf Jahre; danach unbefristet für EWR-Bürger, für andere
    angemessen befristet (Parameter `angemesseneFrist`, Ermessen). -/
def geltung (erstausstellung ewr : Bool) (angemesseneFrist : Nat) : Geltung :=
  if erstausstellung then .befristet 5
  else if ewr then .unbefristet else .befristet angemesseneFrist

/-- Ein nach Ablauf der Gültigkeit gestellter Antrag ist nur rechtzeitig, wenn ein unvorhergesehenes
    oder unabwendbares Ereignis ohne (grobes) Verschulden den Antrag verhinderte und er binnen zwei
    Wochen nach dem Wegfall des Hindernisses gestellt wird (§ 44c Abs 3). Ein Antrag vor oder am
    letzten Tag der Gültigkeit ist rechtzeitig. -/
def antragRechtzeitig (nachAblauf : Bool) (unabwendbaresEreignis keinOderMinderesVerschulden : Bool)
    (tageNachWegfall : Nat) : Bool :=
  !nachAblauf ||
    (unabwendbaresEreignis && keinOderMinderesVerschulden && tageNachWegfall ≤ 14)

/-- Besitz während des Verfahrens (§ 44c Abs 4 Satz 1). -/
inductive BesitzImVerfahren where
  /-- Der Besitz ist bis zur Entscheidung jedenfalls erlaubt. -/
  | erlaubt
  /-- § 44c Abs 4 greift nicht (Antrag nicht rechtzeitig); das sagt nichts darüber, ob der Besitz
      sonst erlaubt ist (nicht geregelt in dieser Bestimmung). -/
  | keineRegelungHier
  deriving DecidableEq, Repr

/-- § 44c Abs 4 Satz 1. -/
def besitzImVerfahren (rechtzeitig : Bool) : BesitzImVerfahren :=
  if rechtzeitig then .erlaubt else .keineRegelungHier

/-- § 44c Abs 4 Satz 2: Ende der Frist zur Überlassung an einen Berechtigten: zwei Wochen (14 Tage)
    nach Eintritt der Rechtskraft des abweisenden Bescheides. -/
def ueberlassungsfrist (rechtskraftTag : Nat) : Nat := rechtskraftTag + 14

/-- Rechtzeitigkeit: Beispiele für beide Ausgänge, Frist genau 14 Tage, Besitz im Verfahren. -/
theorem antrag_rechtzeitigkeit :
    antragRechtzeitig false false false 0 = true ∧
    antragRechtzeitig true true true 14 = true ∧
    antragRechtzeitig true true true 15 = false ∧
    antragRechtzeitig true false true 3 = false ∧
    antragRechtzeitig true true false 3 = false ∧
    besitzImVerfahren (antragRechtzeitig true true true 3) = .erlaubt ∧
    besitzImVerfahren (antragRechtzeitig true false false 3) = .keineRegelungHier ∧
    ueberlassungsfrist 100 = 114 ∧
    geltung true true 3 = .befristet 5 ∧ geltung false true 3 = .unbefristet ∧
    geltung false false 3 = .befristet 3 := by
  decide

/-- Wird nach Ablauf der Gültigkeit der Antrag nicht binnen 14 Tagen nach Wegfall des Hindernisses
    gestellt, ist er nie rechtzeitig (§ 44c Abs 3 Satz 2), unabhängig von Ereignis und Verschulden. -/
theorem versaeumte_frist_nie_rechtzeitig (e v : Bool) (t : Nat) (h : 14 < t) :
    antragRechtzeitig true e v t = false := by
  have : ¬ t ≤ 14 := by omega
  simp [antragRechtzeitig, this]

end AustrianLawLean.WaffG.Dokumente
