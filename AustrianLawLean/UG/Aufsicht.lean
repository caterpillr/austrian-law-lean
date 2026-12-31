import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufsicht, Säumnis, Haftung, Finanzprokuratur (§§ 45, 47, 49, 50 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 45 (`NOR40261552`), § 47 (`NOR40232335`), § 49 (`NOR40109722`), § 50 (`NOR40261553`).

Zitate:
* **§ 45 UG:**
  * § 45 Abs 1 Satz 1: „Die Universitäten, die von ihnen gemäß § 10 Abs. 1 gegründeten Gesellschaften, Stiftungen und Vereine sowie jene Gesellschaften, deren Geschäftsanteile die Universität mittelbar oder unmittelbar zu mindestens 50 vH hält, unterliegen der Aufsicht des Bundes.“
  * § 45 Abs 1 Satz 2: „Diese umfasst die Einhaltung der Gesetze und Verordnungen einschließlich der Satzung (Rechtsaufsicht).“
  * § 45 Abs 2 Satz 1: „Die zuständigen Organe der Universität haben der Bundesministerin oder dem Bundesminister im Wege des Universitätsrats auf Verlangen unverzüglich alle zur Erfüllung ihrer oder seiner Aufgaben erforderlichen Auskünfte zu erteilen und alle erforderlichen Unterlagen zu übermitteln.“
  * § 45 Abs 2 Satz 2: „Dies kann allenfalls auch personenbezogene Daten (Art. 4 Nr. 1 DSGVO) umfassen.“
  * § 45 Abs 3 Satz 1: „Die Bundesministerin oder der Bundesminister hat mit Verordnung Verordnungen und mit Bescheid Entscheidungen von Universitätsorganen aufzuheben, wenn die betreffende Verordnung oder Entscheidung im Widerspruch zu geltenden Gesetzen oder Verordnungen einschließlich der Satzung steht.“
  * § 45 Abs 3 Satz 2: „Im Falle einer Verletzung von Verfahrensvorschriften hat eine Aufhebung nur dann zu erfolgen, wenn das Organ bei deren Einhaltung zu einem anderen Ergebnis hätte kommen können.“
  * § 45 Abs 4: „Die Bundesministerin oder der Bundesminister hat mit Bescheid Wahlen, die im Widerspruch zu geltenden Gesetzen oder Verordnungen einschließlich der Satzung stehen, aufzuheben.“
  * § 45 Abs 5 Satz 1: „Ab der formellen Einleitung eines aufsichtsbehördlichen Verfahrens durch die Bundesministerin oder den Bundesminister ist die Durchführung der diesem Verfahren zu Grunde liegenden Beschlüsse bis zum Abschluss des Verfahrens unzulässig.“
  * § 45 Abs 5 Satz 2: „Ein in diesem Zeitraum oder nach der aufsichtsbehördlichen Aufhebung des betreffenden Beschlusses dennoch ergangener Bescheid leidet an einem gemäß § 68 Abs. 4 Z 4 AVG mit Nichtigkeit bedrohten Fehler.“
  * § 45 Abs 5 Satz 3: „Hebt die Bundesministerin oder der Bundesminister eine Entscheidung eines Universitätsorganes mit Bescheid auf, so enden Arbeitsverhältnisse, die auf der aufgehobenen Entscheidung beruhen, mit Eintritt der Rechtskraft des Bescheides.“
  * § 45 Abs 6: „Die Universitätsorgane sind im Fall der Abs. 3 und 4 verpflichtet, den der Rechtsanschauung der Bundesministerin oder des Bundesministers entsprechenden Rechtszustand unverzüglich herzustellen.“
  * § 45 Abs 7: „Im aufsichtsbehördlichen Verfahren haben die Universitätsorgane Parteistellung sowie das Recht, gegen den das Verfahren abschließenden Bescheid vor dem Bundesverwaltungsgericht Beschwerde zu führen.“
* **§ 47 UG:**
  * § 47 Abs 1 Satz 1: „Kommt ein nicht zu den Leitungsorganen zählendes Organ einer Universität einer ihm nach diesem Bundesgesetz obliegenden Aufgabe nicht innerhalb angemessener Zeit nach, hat das Rektorat auf Antrag einer oder eines davon betroffenen Angehörigen der Universität oder von Amts wegen eine Frist von vier Wochen zu setzen, innerhalb der das säumige Organ die zu erfüllende Aufgabe nachzuholen hat.“
  * § 47 Abs 1 Satz 2: „Lässt dieses die Frist verstreichen, ist die zu erfüllende Aufgabe vom Rektorat durchzuführen (Ersatzvornahme).“
  * § 47 Abs 1 Satz 3: „Dies gilt nicht im Anwendungsbereich des § 73 AVG.“
  * § 47 Abs 2: „Ist der Senat, das Rektorat oder die Rektorin oder der Rektor im Sinne des Abs. 1 säumig, hat der Universitätsrat auf Antrag einer oder eines davon betroffenen Angehörigen der Universität oder von Amts wegen die Maßnahmen gemäß Abs. 1 zu setzen.“
  * § 47 Abs 3: „Ist der Universitätsrat im Sinne des Abs. 2 oder in einer Angelegenheit des § 21 Abs. 1 säumig, hat die Bundesministerin oder der Bundesminister die Ersatzvornahme vorzunehmen.“
* **§ 49 UG:**
  * § 49 Abs 1 Satz 1: „Die Universität kann für sich Rechte und Pflichten begründen.“
  * § 49 Abs 1 Satz 2: „Für Verbindlichkeiten, die daraus entstehen, trifft den Bund keine Haftung.“
  * § 49 Abs 1 Satz 3: „Die Rechte und Pflichten für die Obsorge für die ordnungsgemäße Instandhaltung, Instandsetzung und Abwendung von Schäden ergeben sich aus den einschlägigen gesetzlichen Bestimmungen, sofern im Mietvertrag nichts anderes geregelt ist.“
  * § 49 Abs 1 Satz 4: „Insbesondere ist hier auf §§ 1319 und 1319a des Allgemeinen bürgerlichen Gesetzbuches (ABGB), JGS Nr. 946/1811, zu verweisen.“
  * § 49 Abs 2 Satz 1: „Für den von Organen oder Arbeitnehmerinnen oder Arbeitnehmern der Universität oder von anderen Personen im Auftrag der Universität auf Grund dieses Bundesgesetzes in Wahrnehmung der hoheitlichen Aufgaben wem immer schuldhaft zugefügten Schaden haftet der Bund nach den Bestimmungen des Amtshaftungsgesetzes, BGBl. Nr. 20/1949.“
  * § 49 Abs 2 Satz 2: „Der Bund hat in diesem Fall derjenigen oder demjenigen, die oder den sie für den Rückersatzanspruch für haftbar erachtet, den Streit zu verkünden (§ 21 Zivilprozessordnung, RGBl. Nr. 113/1895).“
  * § 49 Abs 2 Satz 3: „Diese oder dieser kann dem Rechtsstreit als Nebenintervenientin oder Nebenintervenient beitreten (§ 17 Zivilprozessordnung).“
  * § 49 Abs 2 Satz 4: „Die Universität und diejenige oder derjenige, die oder der den Schaden zugefügt hat, haften der oder dem Geschädigten nicht.“
  * § 49 Abs 3 Satz 1: „Hat der Bund der oder dem Geschädigten gemäß Abs. 2 den Schaden ersetzt, ist er berechtigt, nach Maßgabe der §§ 3, 5 und 6 Abs. 2 des Amtshaftungsgesetzes von derjenigen oder demjenigen, die oder den sie für den Rückersatzanspruch für haftbar erachtet, Rückersatz zu fordern.“
  * § 49 Abs 3 Satz 2: „In diesem Verfahren sind die zum Rückersatz herangezogenen Personen von der Verschwiegenheitspflicht befreit.“
  * § 49 Abs 4: „Für die von Organen oder Arbeitnehmerinnen oder Arbeitnehmern der Universität oder von anderen Personen im Auftrag der Universität in Wahrnehmung der hoheitlichen Aufgaben dem Bund schuldhaft unmittelbar zugefügten Schäden haften diese Organe dem Bund nach den Bestimmungen des Organhaftpflichtgesetzes, BGBl. Nr. 181/1967, mit der Maßgabe, dass die zur Haftung herangezogenen Personen von der Verschwiegenheitspflicht befreit sind.“
* **§ 50 UG:**
  * § 50: „Die Universität sowie Gesellschaften, deren Geschäftsanteile die Universität mittelbar oder unmittelbar zu mindestens 50 vH hält, sind berechtigt, sich von der Finanzprokuratur gemäß dem Prokuraturgesetz, StGBl. Nr. 172/1945, gegen Entgelt rechtlich beraten und vertreten zu lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 45 Abs 5 und § 47 Abs 1 in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61); die Funktionen mit Tag rechnen ab dann. Die übrigen beschreiben die Fassung vom 31. Dezember 2026.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH und VfGH mit `UniversitätsG 2002 §45`, `§47`, `§48`, `§49`, Justiz mit `UG 2002 §45` bis `§50` (nur Justiz zu § 49 ein Treffer). Gelesen sind die Rechtssätze.

* VwGH 23. 10. 2012, 2011/10/0193: Auch der Dreiervorschlag des Senats zur Rektorswahl ist eine „Entscheidung“ nach § 45 Abs 3; die Aufsicht ist reine Rechtsaufsicht und greift in ermessensartige Wertentscheidungen nicht ein.
* VwGH 24. 4. 2025, Ro 2023/10/0018: „Entscheidungen“ sind Rechtsakte mit Normativität, keine bloß tatsächlichen Verrichtungen oder Mitteilungen.
* VwGH 10. 9. 2026, Ra 2025/10/0036: Eine Verordnung ist mit Verordnung aufzuheben, nicht mit Bescheid.
* VwGH 27. 1. 2011, 2010/10/0061, und 11. 12. 2024, Ra 2024/10/0149: Auf Aufsichtsmaßnahmen hat niemand einen Anspruch; die Ablehnung kann nicht bekämpft werden.
* VwGH 25. 1. 2017, Ra 2016/10/0150: Entscheidungen der Verwaltungsgerichte über Beschwerden gegen Bescheide der Universität sind kein Aufsichtsmittel.
* OGH **RS0124590**: Klagen gegen beliehene juristische Personen des Privatrechts wegen hoheitlichen Handelns sind nach § 9 Abs 5 AHG unzulässig. Die Universität ist eine juristische Person öffentlichen Rechts (§ 4 UG); der Satz wird hier nicht angewendet.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Für Schäden aus hoheitlichem Handeln haftet der Bund, nicht die Universität (`uni_haftung`).**

## Annahmen

* Vier Wochen Nachfrist laufen ab der Fristsetzung; am Wochenende beide Lesarten.
* `haftung` mit hoheitlich und ohne Verschulden: alles `offen`, denn § 49 Abs 2 handelt nur vom schuldhaft zugefügten Schaden.

## Nicht modelliert

* @nicht-modelliert 20002128/p45/abs1/satz2: Inhalt der Aufsicht (Rechtsaufsicht).
* @nicht-modelliert 20002128/p45/abs2: Auskunfts- und Vorlagepflicht gegenüber dem Ministerium, ohne Rechtsfolge.
* @nicht-modelliert 20002128/p45/abs6: Pflicht, den rechtmäßigen Zustand herzustellen, ohne Frist.
* @nicht-modelliert 20002128/p49/abs1/satz1: Rechtsfähigkeit der Universität.
* @nicht-modelliert 20002128/p49/abs1/satz3: Verweis auf andere Vorschriften für Instandhaltung.
* @nicht-modelliert 20002128/p49/abs1/satz4: Verweis auf §§ 1319, 1319a ABGB.
* @nicht-modelliert 20002128/p49/abs2/satz2: Streitverkündung im Prozess.
* @nicht-modelliert 20002128/p49/abs2/satz3: Nebenintervention.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 45, 47, 49, 50 UG: Aufsicht, Säumnis, Haftung, Finanzprokuratur; OGH RS0124590 | `uni_aufsicht_aufhebung`, `uni_aufsicht_verfahren`, `uni_saeumnis`, `uni_haftung`

set_option autoImplicit false

namespace AustrianLawLean.UG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 143 Abs 61: § 45 Abs 5 in der heutigen Fassung seit 1. Oktober 2021. -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- § 45 Abs 1 Satz 1: Aufsicht des Bundes über Universitäten, ihre Gesellschaften, Stiftungen und Vereine und
    Gesellschaften, an denen die Universität zu mindestens 50 vH beteiligt ist. `anteilProzent` zählt mittelbar und
    unmittelbar; `selbstOderGegruendet`: Universität oder von ihr gegründete Einrichtung nach § 10 Abs 1.
    * @key 20002128/p45/abs1/satz1 -/
def unterAufsicht (selbstOderGegruendet : Bool) (anteilProzent : Nat) : Wertung :=
  if selbstOderGegruendet || decide (50 ≤ anteilProzent) then .ja else .offen

/-- Art des Aktes, den die Aufsicht prüft. -/
inductive Akt where
  | verordnung
  /-- Ein anderer Rechtsakt eines Universitätsorgans (§ 45 Abs 3); nach VwGH 2011/10/0193 auch der Dreiervorschlag des
      Senats für die Rektorswahl. -/
  | entscheidung
  | wahl
  deriving DecidableEq, Repr

/-- Womit aufgehoben wird. -/
inductive Aufhebungsform where
  | verordnung
  | bescheid
  deriving DecidableEq, Repr

/-- § 45 Abs 3 Satz 1 und Abs 4: Verordnungen hebt die Bundesministerin oder der Bundesminister mit Verordnung auf,
    Entscheidungen und Wahlen mit Bescheid.
    * @key 20002128/p45/abs3/satz1
    * @key 20002128/p45/abs4 -/
def aufhebungsform : Akt → Aufhebungsform
  | .verordnung => .verordnung
  | .entscheidung | .wahl => .bescheid

/-- § 45 Abs 3 und 4: Muss die Bundesministerin oder der Bundesminister aufheben? Bei Widerspruch zu Gesetz, Verordnung
    oder Satzung. Bei Verordnungen und Entscheidungen, die nur Verfahrensvorschriften verletzen, nur, wenn das Organ sonst
    zu einem anderen Ergebnis hätte kommen können (§ 45 Abs 3 Satz 2). Für Wahlen (Abs 4) fehlt diese Einschränkung. Auf
    Aufsichtsmaßnahmen hat niemand einen Anspruch (VwGH 2010/10/0061).
    * @key 20002128/p45/abs3/satz1
    * @key 20002128/p45/abs3/satz2
    * @key 20002128/p45/abs4 -/
def aufzuheben (akt : Akt) (widerspruch : Wertung) (nurVerfahrensfehler : Bool) (anderesErgebnisMoeglich : Wertung) : Wertung :=
  if nurVerfahrensfehler && akt != .wahl then und widerspruch anderesErgebnisMoeglich else widerspruch

/-- § 45 Abs 5 Satz 1: Von der formellen Einleitung des Aufsichtsverfahrens bis zu seinem Abschluss dürfen die
    betroffenen Beschlüsse nicht durchgeführt werden.
    * @key 20002128/p45/abs5/satz1 -/
def durchfuehrungVerboten (heute : Datum) (einleitung : Datum) (abschluss : Option Datum) : Wertung :=
  if !ab.le heute then .offen
  else if heute.lt einleitung then .offen
  else match abschluss with
    | none => .ja
    | some a => if heute.lt a then .ja else .offen

/-- § 45 Abs 5 Satz 2: Ein Bescheid, der in diesem Zeitraum oder nach der Aufhebung des Beschlusses doch ergeht, leidet
    an einem mit Nichtigkeit bedrohten Fehler (§ 68 Abs 4 Z 4 AVG).
    * @key 20002128/p45/abs5/satz2 -/
def bescheidFehlerhaft (imVerfahren nachAufhebung : Bool) : Wertung :=
  if imVerfahren || nachAufhebung then .ja else .offen

/-- § 45 Abs 5 Satz 3: Arbeitsverhältnisse, die auf der aufgehobenen Entscheidung beruhen, enden mit Rechtskraft des
    Aufhebungsbescheids.
    * @key 20002128/p45/abs5/satz3 -/
def arbeitsverhaeltnisEndet (beruhtAufEntscheidung : Bool) (rechtskraft : Datum) (tag : Datum) : Wertung :=
  if !ab.le rechtskraft then .offen
  else if beruhtAufEntscheidung && rechtskraft.le tag then .ja else .offen

/-- § 45 Abs 7: Parteistellung und Beschwerderecht haben im Aufsichtsverfahren die Universitätsorgane.
    * @key 20002128/p45/abs7 -/
def parteiAufsichtsverfahren (universitaetsorgan : Bool) : Wertung := if universitaetsorgan then .ja else .offen

/-- Ein Organ der Universität, das seine Aufgabe nicht erfüllt. -/
inductive Organ where
  /-- Ein nicht zu den Leitungsorganen zählendes Organ. -/
  | sonstiges
  /-- Senat, Rektorat oder Rektorin oder Rektor. -/
  | senatRektoratRektor
  | universitaetsrat
  deriving DecidableEq, Repr

/-- Wer einschreitet. -/
inductive Ersatz where
  | rektorat
  | universitaetsrat
  | bundesministerin
  deriving DecidableEq, Repr

/-- § 47: Wer schreitet ein, wenn ein Organ eine Aufgabe nicht in angemessener Zeit erfüllt? Nicht im Anwendungsbereich
    des § 73 AVG (dann `none`).
    * @key 20002128/p47/abs1/satz1
    * @key 20002128/p47/abs1/satz3
    * @key 20002128/p47/abs2
    * @key 20002128/p47/abs3 -/
def einschreitend (o : Organ) (paragraf73 : Bool) : Option Ersatz :=
  if paragraf73 then none
  else match o with
    | .sonstiges => some .rektorat
    | .senatRektoratRektor => some .universitaetsrat
    | .universitaetsrat => some .bundesministerin

/-- § 47 Abs 1: Ist die Nachfrist von vier Wochen noch offen? Ersatzvornahme erst, wenn das Organ sie verstreichen lässt.
    Gilt für Rektorat und Universitätsrat als einschreitende Stelle.
    * @key 20002128/p47/abs1/satz2 -/
def nachfristOffen (gesetzt tag : Datum) : Wertung :=
  if !ab.le gesetzt || tag.lt gesetzt then .offen else rechtzeitigMitOderOhneVerschiebung (gesetzt.plusTage 28) tag

/-- Wer für einen Schaden einzustehen hat. -/
structure Haftung where
  bund : Wertung
  universitaetOderHandelnder : Wertung
  deriving DecidableEq, Repr

/-- § 49 Abs 1 Satz 2 und Abs 2: Für den bei hoheitlichem Handeln auf Grund des UG schuldhaft zugefügten Schaden haftet
    der Bund nach dem AHG, die Universität und die handelnde Person haften der oder dem Geschädigten dann nicht. Ohne
    Verschulden sagt Abs 2 nichts (`offen`). Verbindlichkeiten aus Rechten und Pflichten, die die
    Universität selbst begründet (`eigeneVerbindlichkeit`), treffen den Bund nicht. Andere Fälle sind `offen`.
    * @key 20002128/p49/abs1/satz2
    * @key 20002128/p49/abs2/satz1
    * @key 20002128/p49/abs2/satz4 -/
def haftung (hoheitlich schuldhaft eigeneVerbindlichkeit : Bool) : Haftung :=
  if hoheitlich then (if schuldhaft then ⟨.ja, .nein⟩ else ⟨.offen, .offen⟩)
  else if eigeneVerbindlichkeit then ⟨.nein, .offen⟩ else ⟨.offen, .offen⟩

/-- § 49 Abs 3 Satz 1: Hat der Bund ersetzt, ist er nach Maßgabe der §§ 3, 5, 6 Abs 2 AHG zum Rückersatz berechtigt
    (`ja` heißt: dieser Weg steht offen; die Grenzen dieser Bestimmungen rechnet die Funktion nicht). Ohne Ersatz sagt der
    Satz nichts (`offen`).
    * @key 20002128/p49/abs3/satz1 -/
def rueckersatzMoeglich (bundHatErsetzt : Bool) : Wertung := if bundHatErsetzt then .ja else .offen

/-- § 49 Abs 3 Satz 2 und Abs 4: Wer in Anspruch genommen wird, ist in diesem Verfahren von der Verschwiegenheit befreit.
    * @key 20002128/p49/abs3/satz2
    * @key 20002128/p49/abs4 -/
def verschwiegenheitBefreit (imRueckersatzOderOrganhaftung zumRueckersatzHerangezogen : Bool) : Wertung :=
  if imRueckersatzOderOrganhaftung && zumRueckersatzHerangezogen then .ja else .offen

/-- § 50: Die Universität und Gesellschaften mit mindestens 50 vH Anteil dürfen sich gegen Entgelt von der
    Finanzprokuratur beraten und vertreten lassen.
    * @key 20002128/p50/t1 -/
def finanzprokuraturBerechtigt (universitaet : Bool) (anteilProzent : Nat) : Wertung :=
  if universitaet || decide (50 ≤ anteilProzent) then .ja else .offen

/-- **Aufsicht** auch über Gesellschaften ab 50 vH. -/
theorem uni_aufsicht_reichweite :
    unterAufsicht true 0 = .ja ∧ unterAufsicht false 50 = .ja ∧ unterAufsicht false 49 = .offen := by decide

/-- **Aufhebung** bei Verfahrensfehlern nur, wenn das Ergebnis anders sein könnte; bei Wahlen immer. -/
theorem uni_aufsicht_aufhebung :
    aufzuheben .entscheidung .ja false .nein = .ja ∧ aufzuheben .entscheidung .ja true .nein = .nein ∧
    aufzuheben .verordnung .ja true .nein = .nein ∧ aufzuheben .entscheidung .ja true .ja = .ja ∧
    aufzuheben .wahl .ja true .nein = .ja ∧ aufzuheben .wahl .nein true .ja = .nein ∧
    aufzuheben .entscheidung .nein false .ja = .nein ∧ aufzuheben .entscheidung .offen false .ja = .offen ∧
    aufhebungsform .verordnung = .verordnung ∧ aufhebungsform .entscheidung = .bescheid ∧ aufhebungsform .wahl = .bescheid := by decide

/-- **Während des Verfahrens** keine Durchführung; Bescheid dann fehlerhaft; Arbeitsverhältnis endet mit Rechtskraft. -/
theorem uni_aufsicht_verfahren :
    durchfuehrungVerboten ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none = .ja ∧ durchfuehrungVerboten ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 3, 2⟩) = .ja ∧
    durchfuehrungVerboten ⟨2027, 3, 2⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 3, 2⟩) = .offen ∧ durchfuehrungVerboten ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ none = .offen ∧
    durchfuehrungVerboten ⟨2021, 9, 30⟩ ⟨2021, 9, 1⟩ none = .offen ∧
    bescheidFehlerhaft true false = .ja ∧ bescheidFehlerhaft false true = .ja ∧ bescheidFehlerhaft false false = .offen ∧
    arbeitsverhaeltnisEndet true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ arbeitsverhaeltnisEndet true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    arbeitsverhaeltnisEndet false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧ arbeitsverhaeltnisEndet true ⟨2021, 9, 30⟩ ⟨2027, 3, 1⟩ = .offen ∧
    parteiAufsichtsverfahren true = .ja ∧ parteiAufsichtsverfahren false = .offen := by decide +kernel

/-- **Säumnis:** je Organ eine andere Stelle, vier Wochen Nachfrist, nicht im Anwendungsbereich des § 73 AVG. -/
theorem uni_saeumnis :
    einschreitend .sonstiges false = some .rektorat ∧ einschreitend .senatRektoratRektor false = some .universitaetsrat ∧
    einschreitend .universitaetsrat false = some .bundesministerin ∧ einschreitend .sonstiges true = none ∧
    nachfristOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ nachfristOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    nachfristOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧ nachfristOffen ⟨2021, 9, 1⟩ ⟨2021, 9, 2⟩ = .offen ∧
    nachfristOffen ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- **Haftung:** Hoheitlich haftet der Bund, nicht Universität oder Person. -/
theorem uni_haftung :
    haftung true true false = ⟨.ja, .nein⟩ ∧ haftung true false false = ⟨.offen, .offen⟩ ∧ haftung false true true = ⟨.nein, .offen⟩ ∧
    haftung false true false = ⟨.offen, .offen⟩ ∧ rueckersatzMoeglich true = .ja ∧ rueckersatzMoeglich false = .offen ∧
    verschwiegenheitBefreit true true = .ja ∧ verschwiegenheitBefreit true false = .offen ∧ verschwiegenheitBefreit false true = .offen ∧
    finanzprokuraturBerechtigt true 0 = .ja ∧ finanzprokuraturBerechtigt false 50 = .ja ∧ finanzprokuraturBerechtigt false 49 = .offen := by decide

/-- **Stichtag** 1. Oktober 2021. -/
theorem uni_aufsicht_stichtag :
    durchfuehrungVerboten ⟨2021, 9, 30⟩ ⟨2021, 9, 1⟩ none = .offen ∧ durchfuehrungVerboten ⟨2021, 10, 1⟩ ⟨2021, 9, 1⟩ none = .ja ∧
    nachfristOffen ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧ nachfristOffen ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    arbeitsverhaeltnisEndet true ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧ arbeitsverhaeltnisEndet true ⟨2021, 10, 1⟩ ⟨2021, 10, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.UG.Aufsicht
