import AustrianLawLean.WaffG.Kategorien
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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
* **Verfassungsgefährdung und Erforderlichkeit sind Wertungen (AP 209c, Gruppe 6; `waffenbesitzkarte_wie_bisher`,
  `waffenpass_wie_bisher`, `waffenbesitzkarte_monoton_exakt`, `waffenpass_monoton_exakt`, `ausstellung_offen_beispiele`):** Ob „Tatsachen die
  Annahme rechtfertigen“, dass jemand einen verfassungsgefährdenden Angriff begehen wird (§ 21 Abs 1 und 2, § 6 Abs 3 SNG), ist eine
  Gefahrenprognose; ob der Besitz für den Beruf (§ 21 Abs 1 Satz 2) oder für die Jagd (§ 21 Abs 1a) „erforderlich“ ist und das
  nachgewiesen wurde, eine Beurteilung der Behörde. Alle drei sind unbestimmte Rechtsbegriffe, keine Tatsachen. Sie waren
  `Bool := false` (stillschweigend: keine Verfassungsgefährdung, nicht erforderlich); jetzt haben sie den Typ
  `Grundlagen.Wertung.Wertung` mit der Voreinstellung `offen` (`verfassungsgefaehrdung`, `berufErforderlich`, `jagdErforderlich`).
  Der Ergebnistyp `Entscheidung` hat dafür den Ausgang `Dokumente.Entscheidung.offen`: Er heißt weder „Anspruch“ noch „Ermessen“ noch
  „versagt“. Das Ergebnis ist die **Supervaluation** über alle Entscheidungen der offenen Wertungen: Gehen alle Entscheidungen gleich
  aus, gilt dieser Ausgang (Feststehendes schlägt Offenes: etwa ist ein Unverlässlicher immer `versagt`, auch bei allen drei Wertungen
  offen, und mit 30 Jahren, EWR-Bürgerschaft und Rechtfertigung bleibt die Berufserforderlichkeit ohne Belang), sonst `offen`. Bei
  entschiedenen Wertungen rechnet das Modell wie bisher. Der Offen-Ausgang ist monoton, exakt und vollständig
  (`Grundlagen.WertungSchnittstelle`): offen genau dann, wenn zwei Entscheidungen der Wertungen verschieden ausgehen. Ob der Nachweis der
  Erforderlichkeit „erbracht“ ist, wird nicht von der Erforderlichkeit selbst getrennt: Das Feld ist die Beurteilung des Nachweises
  (Annahme 4).

**Annahmen:** (1) „Andere verlässliche Menschen“ in § 21 Abs 1 Satz 2 sind alle, die Satz 1 nicht
erfüllen, auch EWR-Bürger, bei denen Tatsachen für einen verfassungsgefährdenden Angriff sprechen
(der Wortlaut des Satzes 2 enthält diese Einschränkung nicht). Das ist eine Lesart ohne Rechtsprechung.
(2) Das Mindestalter 21 nach Abs 1a wird für Anspruch und Ermessen in Abs 1 anstelle von 25
angewendet. (3) Fristen und Daten sind Tage ab beliebigem Bezugspunkt; Berechnung nach AVG nicht
modelliert. (4) „Den Nachweis erbringen, dass der Besitz erforderlich ist“ (§ 21 Abs 1 Satz 2, Abs 1a) ist ein einziges Feld
(`berufErforderlich`, `jagdErforderlich`): `ja` heißt, der Nachweis der Erforderlichkeit gilt als erbracht, `nein`, er gilt als nicht
erbracht. Eine Trennung von Beweis (Tatsache) und Erforderlichkeit (Wertung) ist nicht modelliert. (5) Die Voreinstellung der drei
Wertungen ist `offen`; die Beispiele und Fälle in diesem Modul und in `Fragen.Waffen` und `Faelle.Jungjaeger` nennen ihre Annahme
(`verfassungsgefaehrdung := .nein`, `jagdErforderlich := .ja`, `berufErforderlich := .nein`) ausdrücklich.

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
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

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

/-- Antragsteller auf Waffenbesitzkarte oder Waffenpass für Kategorie B. Die Verfassungsgefährdung und die Erforderlichkeit für Beruf
    und Jagd sind Wertungen und stehen auf `offen`. -/
structure Antragsteller where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- EWR-Bürger. -/
  ewr : Bool
  /-- Verlässlich (§ 8, siehe `WaffG.Verlaesslichkeit.verlaesslich`). -/
  verlaesslich : Bool := true
  /-- Tatsachen rechtfertigen die Annahme eines verfassungsgefährdenden Angriffs (§ 6 Abs 3 SNG). Eine Wertung (Gefahrenprognose),
      kein Faktum; Voreinstellung offen (früher stillschweigend `false`: keine Verfassungsgefährdung). -/
  verfassungsgefaehrdung : Wertung := .offen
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
  /-- § 21 Abs 1 Satz 2: Der Besitz ist für den Beruf erforderlich (nachgewiesen). Eine Wertung („erforderlich“), kein Faktum;
      Voreinstellung offen (früher stillschweigend `false`: nicht erforderlich). -/
  berufErforderlich : Wertung := .offen
  /-- § 21 Abs 1a: Der Besitz ist für die Ausübung der Jagd erforderlich (nachgewiesen). Eine Wertung, Voreinstellung offen
      (früher stillschweigend `false`). -/
  jagdErforderlich : Wertung := .offen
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
  /-- Ob Anspruch, Ermessen oder Versagung gilt, ist nicht entschieden, weil eine Wertung offen ist (Verfassungsgefährdung,
      Erforderlichkeit für Beruf oder Jagd) und je nach ihrer Entscheidung verschiedene Ausgänge folgen. Weder Anspruch noch Ermessen
      noch Versagung und nie eine Ausstellung. -/
  | offen
  deriving DecidableEq, Repr

/-- Rang der entschiedenen Ausgänge: `versagt` unter `ermessen` unter `anspruch`. Der Offen-Ausgang kommt in den Bool-Fassungen
    (`waffenbesitzkarteBool`, `waffenpassBool`) nicht vor; sein Rang ist ohne Bedeutung. -/
def Entscheidung.rang : Entscheidung → Nat
  | .versagt => 0
  | .ermessen => 1
  | .anspruch => 2
  | .offen => 0

/-- § 21 Abs 1 und 1a: Mindestalter für die Waffenbesitzkarte. Mit gültiger Jagdkarte und Nachweis
    der jagdlichen Erforderlichkeit (`jagdErf`, die entschiedene Wertung `jagdErforderlich`, `true` für `ja`) 21 Jahre, sonst 25. -/
def mindestalterWbk (a : Antragsteller) (jagdErf : Bool) : Nat :=
  if a.jagdkarte && jagdErf then 21 else 25

/-- § 21 Abs 1: Waffenbesitzkarte für Kategorie B, **Bool-Fassung** mit entschiedenen Wertungen (so rechnete das Modell, bevor die
    drei Felder Wertungen wurden): `keinVg` heißt, keine Tatsachen rechtfertigen die Annahme eines verfassungsgefährdenden Angriffs,
    `berufErf` und `jagdErf` heißen, der Nachweis der Erforderlichkeit für Beruf und Jagd ist erbracht. Anspruch: verlässlicher EWR-Bürger
    im Mindestalter mit Rechtfertigung, bei dem (außer bei den Berufsgruppen des § 22 Abs 2 Z 2 bis 4) keine Tatsachen für einen
    verfassungsgefährdenden Angriff sprechen. Ermessen: andere verlässliche Menschen im Mindestalter mit Rechtfertigung (Annahme 1);
    verlässliche Menschen ab 18 Jahren mit nachgewiesener Berufserforderlichkeit. Die drei Wertungen der Felder gehen über
    `waffenbesitzkarte` ein. -/
def waffenbesitzkarteBool (a : Antragsteller) (keinVg berufErf jagdErf : Bool) : Entscheidung :=
  if !a.verlaesslich then .versagt
  else if a.ewr && mindestalterWbk a jagdErf ≤ a.alter && rechtfertigung a && (keinVg || a.berufsgruppe) then .anspruch
  else if mindestalterWbk a jagdErf ≤ a.alter && rechtfertigung a then .ermessen
  else if 18 ≤ a.alter && berufErf then .ermessen
  else .versagt

/-- § 21 Abs 2 und 3: Waffenpass, **Bool-Fassung** mit entschiedener Wertung (`keinVg` wie bei `waffenbesitzkarteBool`). Anspruch:
    verlässlicher EWR-Bürger ab 25 mit nachgewiesenem Bedarf, bei dem (außer bei den Berufsgruppen) keine Tatsachen für einen
    verfassungsgefährdenden Angriff sprechen. Ermessen: sonstige verlässliche Menschen ab 25 ohne solche Tatsachen (auch ohne Bedarf);
    verlässliche Menschen ab 18 mit beruflichem oder (mit Jagdkarte) jagdlichem Bedarf. -/
def waffenpassBool (a : Antragsteller) (keinVg : Bool) : Entscheidung :=
  if !a.verlaesslich then .versagt
  else if a.ewr && 25 ≤ a.alter && bedarf a && (keinVg || a.berufsgruppe) then .anspruch
  else if 25 ≤ a.alter && keinVg then .ermessen
  else if 18 ≤ a.alter && (a.berufsbedarfFuehren || (a.jagdkarte && a.jagdbedarfFuehren)) then .ermessen
  else .versagt

/-! ### Offene Wertungen entscheiden: Intervall der Entscheidungen

Die Ausgänge sind in den günstigen Wertungen monoton (mehr „günstig“ gibt nie einen niedrigeren Rang): Keine Verfassungsgefährdung,
erbrachter Nachweis der Erforderlichkeit für Beruf und für Jagd. Darum genügt es, die offenen Wertungen einmal ungünstig (`offen` als
`nein`, für die Verfassungsgefährdung als `ja`) und einmal günstig zu entscheiden: Gehen beide Grenzfälle gleich aus, ist jede
Entscheidung der Wertungen gleich ausgegangen (Supervaluation); sonst ist das Ergebnis `Entscheidung.offen`, und die beiden Grenzfälle
sind zwei verschiedene Entscheidungen. -/

/-- Untere Schranke einer Wertung: `offen` zählt als `nein`; wahr genau dann, wenn `ja` feststeht. -/
def untenFeststehend (w : Wertung) : Bool := decide (w = .ja)

/-- Obere Schranke einer Wertung: `offen` zählt als `ja`. -/
def oben (w : Wertung) : Bool := decide (w ≠ .nein)

/-- Das Ergebnis einer Bool-Fassung `f` bei drei Wertungen `(x, y, z)`, die für `f` günstig sind (mehr `ja` gibt nie weniger): der
    gemeinsame Ausgang von unterer und oberer Schranke, wenn beide gleich ausgehen, sonst `Entscheidung.offen`. -/
def intervall (f : Bool → Bool → Bool → Entscheidung) (p : Wertung × Wertung × Wertung) : Entscheidung :=
  if f (untenFeststehend p.1) (untenFeststehend p.2.1) (untenFeststehend p.2.2) = f (oben p.1) (oben p.2.1) (oben p.2.2)
  then f (untenFeststehend p.1) (untenFeststehend p.2.1) (untenFeststehend p.2.2) else .offen

/-- Hilfssatz: Bei entschiedenen Wertungen sind untere und obere Schranke gleich, und `intervall` ist die Bool-Fassung. -/
theorem intervall_entschieden (f : Bool → Bool → Bool → Entscheidung) (p : Wertung × Wertung × Wertung)
    (hx : p.1 ≠ .offen) (hy : p.2.1 ≠ .offen) (hz : p.2.2 ≠ .offen) :
    intervall f p = f (untenFeststehend p.1) (untenFeststehend p.2.1) (untenFeststehend p.2.2) := by
  have e : ∀ w : Wertung, w ≠ .offen → oben w = untenFeststehend w := by intro w hw; cases w <;> simp_all [oben, untenFeststehend]
  simp [intervall, e _ hx, e _ hy, e _ hz]

/-- Hilfssatz: Steht schon bei der unteren Schranke kein Anspruch fest, gibt `intervall` keinen Anspruch aus. -/
theorem intervall_ne_anspruch (f : Bool → Bool → Bool → Entscheidung) (p : Wertung × Wertung × Wertung)
    (h : f (untenFeststehend p.1) (untenFeststehend p.2.1) (untenFeststehend p.2.2) ≠ .anspruch) : intervall f p ≠ .anspruch := by
  unfold intervall
  split <;> simp_all

/-- Die drei Wertungen als Tripel, so geordnet, dass mehr `ja` für die Bool-Fassungen günstiger ist: die Verneinung der
    Verfassungsgefährdung (keine Verfassungsgefährdung ist günstig), der Nachweis der Erforderlichkeit für den Beruf und für die Jagd. -/
def Antragsteller.wertungen (a : Antragsteller) : Wertung × Wertung × Wertung :=
  (Wertung.nicht a.verfassungsgefaehrdung, a.berufErforderlich, a.jagdErforderlich)

/-- § 21 Abs 1 und 1a: Waffenbesitzkarte für Kategorie B. Die Bool-Fassung `waffenbesitzkarteBool` über die drei Wertungen: keine
    Verfassungsgefährdung (`Wertung.nicht verfassungsgefaehrdung`), Nachweis der Erforderlichkeit für den Beruf und für die Jagd.
    Sind sie entschieden, rechnet das Modell wie die Bool-Fassung (`waffenbesitzkarte_wie_bisher`); ist eine offen, gilt der
    Ausgang, den alle Entscheidungen der offenen Wertungen gemeinsam haben, sonst `Entscheidung.offen`
    (`waffenbesitzkarte_monoton_exakt`). -/
def waffenbesitzkarte (a : Antragsteller) : Entscheidung :=
  intervall (waffenbesitzkarteBool a) a.wertungen

/-- § 21 Abs 2 und 3: Waffenpass. Die Bool-Fassung `waffenpassBool` über die Wertung der Verfassungsgefährdung; Beruf und Jagd
    (Erforderlichkeit des Besitzes) gehen hier nicht ein, der Bedarf zum Führen ist in `berufsbedarfFuehren` und
    `jagdbedarfFuehren` geführt (Tatsachenparameter, nicht in AP 209c Gruppe 6). Ausgang wie bei `waffenbesitzkarte`. -/
def waffenpass (a : Antragsteller) : Entscheidung :=
  intervall (fun k _ _ => waffenpassBool a k) a.wertungen

/-- **Satz (Verhalten wie bisher, Waffenbesitzkarte):** Sind die drei Wertungen entschieden, rechnet `waffenbesitzkarte` wie die frühere
    Bool-Fassung (`Bool := false` für „keine Verfassungsgefährdung“ usw., `ja` als `true`). -/
theorem waffenbesitzkarte_wie_bisher (a : Antragsteller) (h1 : a.verfassungsgefaehrdung ≠ .offen)
    (h2 : a.berufErforderlich ≠ .offen) (h3 : a.jagdErforderlich ≠ .offen) :
    waffenbesitzkarte a =
      (if !a.verlaesslich then .versagt
       else if a.ewr && mindestalterWbk a (decide (a.jagdErforderlich = .ja)) ≤ a.alter && rechtfertigung a &&
           (!decide (a.verfassungsgefaehrdung = .ja) || a.berufsgruppe) then .anspruch
       else if mindestalterWbk a (decide (a.jagdErforderlich = .ja)) ≤ a.alter && rechtfertigung a then .ermessen
       else if 18 ≤ a.alter && decide (a.berufErforderlich = .ja) then .ermessen
       else .versagt) := by
  have e3 : untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung) = !decide (a.verfassungsgefaehrdung = .ja) := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [untenFeststehend, Wertung.nicht]
  have h1' : (Wertung.nicht a.verfassungsgefaehrdung) ≠ .offen := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [Wertung.nicht]
  unfold waffenbesitzkarte
  rw [intervall_entschieden _ _ h1' h2 h3]
  show waffenbesitzkarteBool a (untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung)) (untenFeststehend a.berufErforderlich)
    (untenFeststehend a.jagdErforderlich) = _
  rw [e3]
  rfl

/-- **Satz (Verhalten wie bisher, Waffenpass):** Sind alle drei Wertungen des Antragstellers entschieden, rechnet `waffenpass` wie die
    frühere Bool-Fassung. Dass die Wertungen für Beruf und Jagd in den Waffenpass nicht eingehen und es darauf nicht ankommt, steht
    erst in `waffenpass_wie_bisher_vg` (nur die Verfassungsgefährdung muss entschieden sein). -/
theorem waffenpass_wie_bisher (a : Antragsteller) (h1 : a.verfassungsgefaehrdung ≠ .offen)
    (h2 : a.berufErforderlich ≠ .offen) (h3 : a.jagdErforderlich ≠ .offen) :
    waffenpass a =
      (if !a.verlaesslich then .versagt
       else if a.ewr && 25 ≤ a.alter && bedarf a && (!decide (a.verfassungsgefaehrdung = .ja) || a.berufsgruppe) then .anspruch
       else if 25 ≤ a.alter && !decide (a.verfassungsgefaehrdung = .ja) then .ermessen
       else if 18 ≤ a.alter && (a.berufsbedarfFuehren || (a.jagdkarte && a.jagdbedarfFuehren)) then .ermessen
       else .versagt) := by
  have e3 : untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung) = !decide (a.verfassungsgefaehrdung = .ja) := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [untenFeststehend, Wertung.nicht]
  have h1' : (Wertung.nicht a.verfassungsgefaehrdung) ≠ .offen := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [Wertung.nicht]
  unfold waffenpass
  rw [intervall_entschieden _ _ h1' h2 h3]
  show waffenpassBool a (untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung)) = _
  rw [e3]
  rfl

/-- **Satz (Verhalten wie bisher, Waffenpass, nur die Verfassungsgefährdung entschieden):** Ist die Verfassungsgefährdung entschieden,
    rechnet `waffenpass` wie die frühere Bool-Fassung, auch wenn die Wertungen für Beruf und Jagd offen sind: Sie gehen in den
    Waffenpass nicht ein. (Die rechte Seite ist die von `waffenpass_wie_bisher`.) -/
theorem waffenpass_wie_bisher_vg (a : Antragsteller) (h1 : a.verfassungsgefaehrdung ≠ .offen) :
    waffenpass a =
      (if !a.verlaesslich then .versagt
       else if a.ewr && 25 ≤ a.alter && bedarf a && (!decide (a.verfassungsgefaehrdung = .ja) || a.berufsgruppe) then .anspruch
       else if 25 ≤ a.alter && !decide (a.verfassungsgefaehrdung = .ja) then .ermessen
       else if 18 ≤ a.alter && (a.berufsbedarfFuehren || (a.jagdkarte && a.jagdbedarfFuehren)) then .ermessen
       else .versagt) := by
  have e3 : untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung) = !decide (a.verfassungsgefaehrdung = .ja) := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [untenFeststehend, Wertung.nicht]
  have e4 : oben (Wertung.nicht a.verfassungsgefaehrdung) = untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung) := by
    cases hv : a.verfassungsgefaehrdung <;> rw [hv] at h1 <;> try exact absurd rfl h1
    all_goals simp [untenFeststehend, oben, Wertung.nicht]
  unfold waffenpass intervall
  simp only [Antragsteller.wertungen, e4, ite_true]
  show waffenpassBool a (untenFeststehend (Wertung.nicht a.verfassungsgefaehrdung)) = _
  rw [e3]
  rfl

/-- Hilfssatz: Die Bool-Fassung der Waffenbesitzkarte gibt keinen Anspruch aus, wenn die Verlässlichkeit, die Rechtfertigung, das
    Mindestalter oder die EWR-Bürgerschaft fehlt. -/
theorem waffenbesitzkarteBool_ne_anspruch (a : Antragsteller) (x y z : Bool)
    (h : a.verlaesslich = false ∨ rechtfertigung a = false ∨ a.alter < mindestalterWbk a z ∨ a.ewr = false) :
    waffenbesitzkarteBool a x y z ≠ .anspruch := by
  unfold waffenbesitzkarteBool
  rcases h with h | h | h | h
  · simp [h]
  · simp [h]
    repeat' split
    all_goals simp
  · have : ¬ mindestalterWbk a z ≤ a.alter := by omega
    simp [this]
    repeat' split
    all_goals simp
  · simp [h]
    repeat' split
    all_goals simp

/-- Ein Anspruch auf die Waffenbesitzkarte setzt Verlässlichkeit, Rechtfertigung und das
    Mindestalter voraus: Fehlt eines davon, gibt es nie einen Anspruch (nur Ermessen, Versagen oder, bei offener Wertung, den
    Offen-Ausgang). Das Mindestalter 21 gilt nur bei feststehendem (`ja`) Nachweis der jagdlichen Erforderlichkeit. -/
theorem ermessen_ist_kein_anspruch (a : Antragsteller)
    (h : a.verlaesslich = false ∨ rechtfertigung a = false ∨
         a.alter < mindestalterWbk a (decide (a.jagdErforderlich = .ja)) ∨ a.ewr = false) :
    waffenbesitzkarte a ≠ .anspruch :=
  intervall_ne_anspruch _ _ (waffenbesitzkarteBool_ne_anspruch a _ _ _ h)

/-- Ohne Verlässlichkeit gibt es weder Waffenbesitzkarte noch Waffenpass, auch nicht im Ermessen und auch dann, wenn alle Wertungen
    offen sind: Feststehendes schlägt Offenes. -/
theorem unverlaesslich_versagt (a : Antragsteller) (h : a.verlaesslich = false) :
    waffenbesitzkarte a = .versagt ∧ waffenpass a = .versagt := by
  simp [waffenbesitzkarte, waffenpass, intervall, waffenbesitzkarteBool, waffenpassBool, h]

/-- Mit Jagdkarte, Jagdnachweis und Rechtfertigung hat der verlässliche EWR-Bürger ab 21 Anspruch;
    ohne Jagdkarte erst ab 25. **Annahme:** keine Verfassungsgefährdung (`nein`) und, wo es darauf ankommt, die Erforderlichkeit für
    Beruf und Jagd ausdrücklich entschieden (Wertungen; mit der Voreinstellung `offen` siehe `ausstellung_offen_beispiele`). -/
theorem jagdkarte_senkt_mindestalter :
    waffenbesitzkarte { alter := 21, ewr := true, jagdkarte := true, jagdErforderlich := .ja,
                        jagdOderSport := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenbesitzkarte { alter := 21, ewr := true, jagdOderSport := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 25, ewr := true, jagdOderSport := true, verfassungsgefaehrdung := .nein } = .anspruch := by
  decide

/-- Ohne nachgewiesenen Bedarf gibt es den Waffenpass höchstens im Ermessen (oder, bei offener Wertung, den Offen-Ausgang). -/
theorem waffenpass_ohne_bedarf_nur_ermessen (a : Antragsteller) (h : bedarf a = false) :
    waffenpass a ≠ .anspruch := by
  refine intervall_ne_anspruch _ _ ?_
  unfold waffenpassBool
  simp [h]
  repeat' split
  all_goals simp

/-- Nicht-Leerheit: alle drei Ausgänge für beide Urkunden, und die Berufsgruppen trotz
    Verfassungsgefährdung. **Annahme:** Wo es darauf ankommt, sind die Wertungen ausdrücklich entschieden: keine Verfassungsgefährdung
    (`nein`) oder Verfassungsgefährdung (`ja`), Erforderlichkeit für den Beruf (`ja`) oder nicht (`nein`). Mit der Voreinstellung
    `offen` ist der Ausgang an diesen Stellen `Entscheidung.offen` (siehe `ausstellung_offen_beispiele`). -/
theorem ausstellung_beispiele :
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenbesitzkarte { alter := 30, ewr := false, sammelt := true } = .ermessen ∧
    waffenbesitzkarte { alter := 20, ewr := true, berufErforderlich := .ja } = .ermessen ∧
    waffenbesitzkarte { alter := 30, ewr := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := .ja }
      = .ermessen ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := .ja,
                        berufsgruppe := true } = .anspruch ∧
    waffenpass { alter := 30, ewr := true, besondereGefahren := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenpass { alter := 30, ewr := true, verfassungsgefaehrdung := .nein } = .ermessen ∧
    waffenpass { alter := 30, ewr := true, verfassungsgefaehrdung := .ja } = .versagt ∧
    waffenpass { alter := 19, ewr := true, jagdkarte := true, jagdbedarfFuehren := true }
      = .ermessen ∧
    waffenpass { alter := 19, ewr := true, jagdbedarfFuehren := true } = .versagt ∧
    waffenpass { alter := 30, ewr := true, verlaesslich := false, besondereGefahren := true }
      = .versagt := by
  decide

/-! ### Offene Wertungen: Verfassungsgefährdung (§ 21) und Erforderlichkeit für Beruf und Jagd (§ 21 Abs 1 Satz 2, Abs 1a) -/

/-- Die Antragsteller als Eingabe: `a'` verfeinert `a`, wenn es sich nur in den Wertungen `verfassungsgefaehrdung`, `berufErforderlich`
    und `jagdErforderlich` unterscheidet und diese verfeinert; entschieden heißt: keine von den dreien ist `offen`. -/
instance : WertungSchnittstelle.Verfeinerbar Antragsteller :=
  ⟨fun a a' => ∃ v b j, a' = { a with verfassungsgefaehrdung := v, berufErforderlich := b, jagdErforderlich := j } ∧
      Wertung.Verfeinert a.verfassungsgefaehrdung v ∧ Wertung.Verfeinert a.berufErforderlich b ∧
      Wertung.Verfeinert a.jagdErforderlich j,
   fun a => a.verfassungsgefaehrdung ≠ .offen ∧ a.berufErforderlich ≠ .offen ∧ a.jagdErforderlich ≠ .offen⟩

/-- Die Entscheidung als flacher Ergebnistyp mit dem Offen-Ausgang `Entscheidung.offen`. -/
instance : WertungSchnittstelle.Verfeinerbar Entscheidung :=
  WertungSchnittstelle.Verfeinerbar.flach Entscheidung.offen

/-- Die Rangfolge der Bool-Fassung ist in den drei günstigen Wertungen monoton: Wer mehr günstige Wertungen hat, bekommt nie einen
    niedrigeren Ausgang. -/
def MonotonGuenstig (f : Bool → Bool → Bool → Entscheidung) : Prop :=
  ∀ x x' y y' z z' : Bool, (x = true → x' = true) → (y = true → y' = true) → (z = true → z' = true) →
    (f x y z).rang ≤ (f x' y' z').rang

/-- Hilfssatz: Die Bool-Fassung der Waffenbesitzkarte ist in den drei günstigen Wertungen monoton. -/
theorem waffenbesitzkarteBool_monotonGuenstig (a : Antragsteller) : MonotonGuenstig (waffenbesitzkarteBool a) := by
  intro x x' y y' z z' hx hy hz
  have mz : mindestalterWbk a z' ≤ mindestalterWbk a z := by
    unfold mindestalterWbk
    cases hj : a.jagdkarte <;> cases z <;> cases z' <;> simp_all
  unfold waffenbesitzkarteBool
  repeat' split
  all_goals simp_all [Entscheidung.rang]
  all_goals omega

/-- Hilfssatz: Die Bool-Fassung des Waffenpasses ist in der günstigen Wertung monoton. -/
theorem waffenpassBool_monotonGuenstig (a : Antragsteller) : MonotonGuenstig (fun k _ _ => waffenpassBool a k) := by
  intro x x' y y' z z' hx _ _
  simp only [waffenpassBool]
  repeat' split
  all_goals simp_all [Entscheidung.rang]

/-- Hilfssatz: Die Bool-Fassungen liefern nie den Offen-Ausgang. -/
theorem waffenbesitzkarteBool_ne_offen (a : Antragsteller) (x y z : Bool) : waffenbesitzkarteBool a x y z ≠ .offen := by
  unfold waffenbesitzkarteBool
  split <;> (try split) <;> (try split) <;> (try split) <;> simp

/-- Hilfssatz: Der Waffenpass der Bool-Fassung liefert nie den Offen-Ausgang. -/
theorem waffenpassBool_ne_offen (a : Antragsteller) (x : Bool) : waffenpassBool a x ≠ .offen := by
  unfold waffenpassBool
  split <;> (try split) <;> (try split) <;> (try split) <;> simp

/-- Hilfssatz: Der Rang bestimmt den Ausgang, wenn keiner der beiden der Offen-Ausgang ist. -/
theorem Entscheidung.eq_of_rang_eq {e e' : Entscheidung} (h : e ≠ .offen) (h' : e' ≠ .offen) (hr : e.rang = e'.rang) :
    e = e' := by
  cases e <;> cases e' <;> simp_all [Entscheidung.rang]

/-- Hilfssatz: Verfeinert man eine Wertung, sinkt die obere Schranke nicht unter und steigt die untere nicht über die Schranken der
    verfeinerten Wertung; die untere Schranke einer Wertung liegt nie über ihrer oberen. -/
theorem unten_oben_verfeinert {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    (untenFeststehend w = true → untenFeststehend w' = true) ∧ (oben w' = true → oben w = true) ∧ (untenFeststehend w' = true → oben w' = true) := by
  cases w <;> cases w' <;> simp_all [Wertung.Verfeinert, untenFeststehend, oben]

/-- **Satz (Intervall, Monotonie, Exaktheit und Vollständigkeit):** Ist die Bool-Fassung `f` in den drei günstigen Wertungen monoton
    und liefert sie nie den Offen-Ausgang, ist `intervall f` auf den drei Wertungen monoton, exakt und vollständig: Das Ergebnis
    ist genau dann offen, wenn zwei Entscheidungen der Wertungen (alle offenen ungünstig, alle offenen günstig) verschieden ausgehen,
    und bei entschiedenen Wertungen ist es nie offen. -/
theorem intervall_monoton_exakt (f : Bool → Bool → Bool → Entscheidung) (hm : MonotonGuenstig f)
    (ho : ∀ x y z, f x y z ≠ .offen) :
    WertungSchnittstelle.Monoton (intervall f) ∧ WertungSchnittstelle.Exakt (intervall f) ∧
      WertungSchnittstelle.Vollstaendig (intervall f) := by
  have hmono : WertungSchnittstelle.Monoton (intervall f) := by
    rintro ⟨x, y, z⟩ ⟨x', y', z'⟩ ⟨hx, hy, hz⟩
    have hx : Wertung.Verfeinert x x' := hx
    have hy : Wertung.Verfeinert y y' := hy
    have hz : Wertung.Verfeinert z z' := hz
    show intervall f (x, y, z) = .offen ∨ intervall f (x, y, z) = intervall f (x', y', z')
    by_cases h : f (untenFeststehend x) (untenFeststehend y) (untenFeststehend z) = f (oben x) (oben y) (oben z)
    · right
      obtain ⟨a1, a2, a3⟩ := unten_oben_verfeinert hx
      obtain ⟨b1, b2, b3⟩ := unten_oben_verfeinert hy
      obtain ⟨c1, c2, c3⟩ := unten_oben_verfeinert hz
      have r1 := hm (untenFeststehend x) (untenFeststehend x') (untenFeststehend y) (untenFeststehend y') (untenFeststehend z) (untenFeststehend z') a1 b1 c1
      have r2 := hm (untenFeststehend x') (oben x') (untenFeststehend y') (oben y') (untenFeststehend z') (oben z') a3 b3 c3
      have r3 := hm (oben x') (oben x) (oben y') (oben y) (oben z') (oben z) a2 b2 c2
      have hr : (f (untenFeststehend x) (untenFeststehend y) (untenFeststehend z)).rang = (f (oben x) (oben y) (oben z)).rang := by rw [h]
      have e1 : f (untenFeststehend x') (untenFeststehend y') (untenFeststehend z') = f (untenFeststehend x) (untenFeststehend y) (untenFeststehend z) :=
        Entscheidung.eq_of_rang_eq (ho _ _ _) (ho _ _ _) (by omega)
      have e2 : f (oben x') (oben y') (oben z') = f (untenFeststehend x) (untenFeststehend y) (untenFeststehend z) :=
        Entscheidung.eq_of_rang_eq (ho _ _ _) (ho _ _ _) (by omega)
      simp [intervall, h, e1, e2]
    · left; simp [intervall, h]
  have hex : WertungSchnittstelle.Exakt (intervall f) := by
    rintro ⟨x, y, z⟩ hne
    have h : f (untenFeststehend x) (untenFeststehend y) (untenFeststehend z) ≠ f (oben x) (oben y) (oben z) := by
      intro h
      apply hne
      show intervall f (x, y, z) ≠ .offen
      simp [intervall, h, ho]
    have vx : ∀ w : Wertung, Wertung.Verfeinert w (Wertung.ofBool (untenFeststehend w)) ∧ Wertung.Verfeinert w (Wertung.ofBool (oben w)) := by
      intro w; cases w <;> simp [Wertung.Verfeinert, untenFeststehend, oben, Wertung.ofBool]
    have uo : ∀ b : Bool, untenFeststehend (Wertung.ofBool b) = b ∧ oben (Wertung.ofBool b) = b := by
      intro b; cases b <;> simp [untenFeststehend, oben, Wertung.ofBool]
    refine ⟨(Wertung.ofBool (untenFeststehend x), Wertung.ofBool (untenFeststehend y), Wertung.ofBool (untenFeststehend z)),
      (Wertung.ofBool (oben x), Wertung.ofBool (oben y), Wertung.ofBool (oben z)),
      ⟨(vx x).1, (vx y).1, (vx z).1⟩, ⟨(vx x).2, (vx y).2, (vx z).2⟩, ?_, ?_, ?_⟩
    · show intervall f _ ≠ .offen
      simp [intervall, (uo _).1, (uo _).2, ho]
    · show intervall f _ ≠ .offen
      simp [intervall, (uo _).1, (uo _).2, ho]
    · show ¬ (intervall f _ = .offen ∨ intervall f _ = intervall f _)
      simp [intervall, (uo _).1, (uo _).2, ho, h]
  refine ⟨hmono, hex, ?_⟩
  rintro ⟨x, y, z⟩ ⟨hx, hy, hz⟩
  have e : ∀ w : Wertung, w ≠ .offen → oben w = untenFeststehend w := by intro w hw; cases w <;> simp_all [oben, untenFeststehend]
  show intervall f (x, y, z) ≠ .offen
  simp [intervall, e _ hx, e _ hy, e _ hz, ho]

/-- Die Bool-Fassungen hängen von den Feldern nur außerhalb der drei Wertungen ab: Verfeinern ändert sie nicht. -/
theorem fest_unter_verfeinerung (a a' : Antragsteller) (h : WertungSchnittstelle.Verfeinerbar.Verfeinert a a') :
    waffenbesitzkarteBool a' = waffenbesitzkarteBool a ∧ waffenpassBool a' = waffenpassBool a := by
  obtain ⟨v, b, j, rfl, _⟩ := h
  exact ⟨rfl, rfl⟩

/-- Hilfssatz: Das Tripel der Wertungen ist monoton in der Verfeinerung des Antragstellers. -/
theorem wertungen_monoton : WertungSchnittstelle.Monoton Antragsteller.wertungen := by
  rintro a _ ⟨v, b, j, rfl, hv, hb, hj⟩
  exact ⟨Wertung.nicht_mono hv, hb, hj⟩

/-- Hilfssatz: Jede Verfeinerung des Tripels der Wertungen kommt von einer Verfeinerung des Antragstellers. -/
theorem wertungen_heben (a : Antragsteller) (c : Wertung × Wertung × Wertung)
    (h : WertungSchnittstelle.Verfeinerbar.Verfeinert a.wertungen c) :
    ∃ a', WertungSchnittstelle.Verfeinerbar.Verfeinert a a' ∧ a'.wertungen = c := by
  obtain ⟨x, y, z⟩ := c
  obtain ⟨hx, hy, hz⟩ := h
  have hx : Wertung.Verfeinert (Wertung.nicht a.verfassungsgefaehrdung) x := hx
  refine ⟨{ a with verfassungsgefaehrdung := Wertung.nicht x, berufErforderlich := y, jagdErforderlich := z },
    ⟨Wertung.nicht x, y, z, rfl, ?_, hy, hz⟩, ?_⟩
  · have := Wertung.nicht_mono hx
    rwa [Wertung.nicht_nicht] at this
  · simp [Antragsteller.wertungen, Wertung.nicht_nicht]

/-- **Satz (Intervall auf dem Antragsteller):** Hängt die Bool-Fassung `f a` von den Feldern nur über die drei Wertungen ab (Verfeinern
    ändert sie nicht), ist in den günstigen Wertungen monoton und liefert nie den Offen-Ausgang, ist `intervall (f a)` auf den
    Wertungen des Antragstellers monoton, exakt und vollständig (aus `intervall_monoton_exakt` mit `Monoton.zerlegt` und
    `Exakt.zerlegt`). -/
theorem intervall_antragsteller (f : Antragsteller → Bool → Bool → Bool → Entscheidung)
    (hfix : ∀ a a' : Antragsteller, WertungSchnittstelle.Verfeinerbar.Verfeinert a a' → f a' = f a)
    (hm : ∀ a, MonotonGuenstig (f a)) (ho : ∀ a x y z, f a x y z ≠ .offen) :
    WertungSchnittstelle.Monoton (fun a : Antragsteller => intervall (f a) a.wertungen) ∧
    WertungSchnittstelle.Exakt (fun a : Antragsteller => intervall (f a) a.wertungen) ∧
    WertungSchnittstelle.Vollstaendig (fun a : Antragsteller => intervall (f a) a.wertungen) := by
  have hfix' : ∀ a a' : Antragsteller, WertungSchnittstelle.Verfeinerbar.Verfeinert a a' →
      intervall (f a') = intervall (f a) := by
    intro a a' h; rw [hfix a a' h]
  have hex : WertungSchnittstelle.Exakt (fun a : Antragsteller => intervall (f a) a.wertungen) :=
    WertungSchnittstelle.Exakt.zerlegt (g := fun (a : Antragsteller) (p : Wertung × Wertung × Wertung) => intervall (f a) p)
      (r := Antragsteller.wertungen) (fun a => (intervall_monoton_exakt (f a) (hm a) (ho a)).2.1) hfix' wertungen_heben
  refine ⟨WertungSchnittstelle.Monoton.zerlegt
      (g := fun (a : Antragsteller) (p : Wertung × Wertung × Wertung) => intervall (f a) p)
      (r := Antragsteller.wertungen) (fun a => (intervall_monoton_exakt (f a) (hm a) (ho a)).1) hfix' wertungen_monoton,
    hex, WertungSchnittstelle.Exakt.vollstaendig ?_ hex⟩
  rintro a _ ha ⟨v, b, j, rfl, hv, hb, hj⟩
  rw [← Wertung.gleich_wenn_bestimmt hv ha.1, ← Wertung.gleich_wenn_bestimmt hb ha.2.1,
    ← Wertung.gleich_wenn_bestimmt hj ha.2.2]

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, Waffenbesitzkarte, Schnittstelle):** Entscheidet man die
    Wertungen, verfeinert sich die Entscheidung (`anspruch`, `ermessen` und `versagt` bleiben), ist sie `Entscheidung.offen`, gibt es zwei
    Entscheidungen der Wertungen mit verschiedenem Ausgang (`WertungSchnittstelle.offen_gdw`), und bei entschiedenen Wertungen ist sie nie
    offen. Der Beweis geht über das Intervall (`intervall_antragsteller`): Die Wertungen gehen mehrfach ein (das Mindestalter hängt an der
    Jagderforderlichkeit, Anspruch und Ermessen an derselben Verfassungsgefährdung), ein read-once-Ausdruck wie bei
    `WertungSchnittstelle.einmalig_exakt` ist es nicht; dafür sind die Ausgänge in den günstigen Wertungen monoton. -/
theorem waffenbesitzkarte_monoton_exakt :
    WertungSchnittstelle.Monoton waffenbesitzkarte ∧ WertungSchnittstelle.Exakt waffenbesitzkarte ∧
      WertungSchnittstelle.Vollstaendig waffenbesitzkarte :=
  intervall_antragsteller waffenbesitzkarteBool (fun a a' h => (fest_unter_verfeinerung a a' h).1)
    waffenbesitzkarteBool_monotonGuenstig waffenbesitzkarteBool_ne_offen

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, Waffenpass, Schnittstelle):** wie `waffenbesitzkarte_monoton_exakt`; nur die
    Verfassungsgefährdung geht ein. -/
theorem waffenpass_monoton_exakt :
    WertungSchnittstelle.Monoton waffenpass ∧ WertungSchnittstelle.Exakt waffenpass ∧
      WertungSchnittstelle.Vollstaendig waffenpass :=
  intervall_antragsteller (fun a k _ _ => waffenpassBool a k) (fun a a' h => by
      have := (fest_unter_verfeinerung a a' h).2; funext k y z; rw [this])
    waffenpassBool_monotonGuenstig (fun a _ _ _ => waffenpassBool_ne_offen a _)

/-- Die Waffenbesitzkarte wird bei offenen Wertungen nie als Anspruch oder Ermessen ausgegeben, wenn die Entscheidung davon abhängt:
    Mit der Voreinstellung (alle Wertungen offen) ist der Ausgang je nach Tatsachen `offen` oder feststehend. -/
theorem ausstellung_offen_beispiele :
    -- Voreinstellung: alle drei Wertungen offen
    ({ alter := 30, ewr := true } : Antragsteller).verfassungsgefaehrdung = .offen ∧
    ({ alter := 30, ewr := true } : Antragsteller).berufErforderlich = .offen ∧
    ({ alter := 30, ewr := true } : Antragsteller).jagdErforderlich = .offen ∧
    -- Waffenbesitzkarte: Anspruch oder Ermessen, je nach Verfassungsgefährdung
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true } = .offen ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verfassungsgefaehrdung := .ja } = .ermessen ∧
    -- die Berufsgruppe macht die Verfassungsgefährdung bedeutungslos (Feststehendes schlägt Offenes)
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, berufsgruppe := true } = .anspruch ∧
    -- ohne EWR kein Anspruch: Verfassungsgefährdung belanglos
    waffenbesitzkarte { alter := 30, ewr := false, sammelt := true } = .ermessen ∧
    -- Mindestalter 21 mit Jagdkarte: hängt an der Jagderforderlichkeit
    waffenbesitzkarte { alter := 22, ewr := true, jagdkarte := true, jagdOderSport := true, verfassungsgefaehrdung := .nein,
                        berufErforderlich := .nein } = .offen ∧
    waffenbesitzkarte { alter := 22, ewr := true, jagdkarte := true, jagdOderSport := true, verfassungsgefaehrdung := .nein,
                        berufErforderlich := .nein, jagdErforderlich := .ja } = .anspruch ∧
    waffenbesitzkarte { alter := 22, ewr := true, jagdkarte := true, jagdOderSport := true, verfassungsgefaehrdung := .nein,
                        berufErforderlich := .nein, jagdErforderlich := .nein } = .versagt ∧
    -- Mindestalter nicht erreicht (unter 21) oder ohne Jagdkarte: Jagderforderlichkeit belanglos
    waffenbesitzkarte { alter := 20, ewr := true, jagdkarte := true, jagdOderSport := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 22, ewr := true, jagdOderSport := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 26, ewr := true, jagdOderSport := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    -- Berufserforderlichkeit (Abs 1 Satz 2): offen entscheidet zwischen Ermessen und Versagung
    waffenbesitzkarte { alter := 20, ewr := true } = .offen ∧
    waffenbesitzkarte { alter := 20, ewr := true, berufErforderlich := .ja } = .ermessen ∧
    waffenbesitzkarte { alter := 20, ewr := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 17, ewr := true } = .versagt ∧
    -- Unverlässlich: nie, auch bei allen Wertungen offen
    waffenbesitzkarte { alter := 30, ewr := true, sammelt := true, verlaesslich := false } = .versagt ∧
    -- Waffenpass: nur die Verfassungsgefährdung geht ein
    waffenpass { alter := 30, ewr := true, besondereGefahren := true } = .offen ∧
    waffenpass { alter := 30, ewr := true, besondereGefahren := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenpass { alter := 30, ewr := true, besondereGefahren := true, verfassungsgefaehrdung := .ja } = .versagt ∧
    waffenpass { alter := 30, ewr := true, besondereGefahren := true, berufsgruppe := true } = .anspruch ∧
    waffenpass { alter := 30, ewr := false } = .offen ∧
    waffenpass { alter := 30, ewr := false, berufsbedarfFuehren := true } = .ermessen ∧
    waffenpass { alter := 24, ewr := true } = .versagt := by
  decide

/-- Altersgrenzen beidseitig, auch bei der Wertung: Die Berufserforderlichkeit (§ 21 Abs 1 Satz 2) wirkt ab 18 (mit 17 gilt sie nie, auch
    nicht mit `ja`), der Waffenpass im Ermessen (§ 21 Abs 2 Satz 2) und der Anspruch erst ab 25 (mit 24 nie, auch mit `nein` für die
    Verfassungsgefährdung). Mit offener Wertung ist der Ausgang an der Grenze `offen`, darunter feststehend `versagt`. -/
theorem altersgrenzen_mit_wertungen :
    waffenbesitzkarte { alter := 17, ewr := true, berufErforderlich := .ja } = .versagt ∧
    waffenbesitzkarte { alter := 18, ewr := true, berufErforderlich := .ja } = .ermessen ∧
    waffenbesitzkarte { alter := 18, ewr := true, berufErforderlich := .nein } = .versagt ∧
    waffenbesitzkarte { alter := 18, ewr := true } = .offen ∧
    waffenpass { alter := 24, ewr := true, besondereGefahren := true, verfassungsgefaehrdung := .nein } = .versagt ∧
    waffenpass { alter := 25, ewr := true, besondereGefahren := true, verfassungsgefaehrdung := .nein } = .anspruch ∧
    waffenpass { alter := 25, ewr := true, besondereGefahren := true } = .offen ∧
    waffenpass { alter := 24, ewr := true, besondereGefahren := true } = .versagt := by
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
