import AustrianLawLean.SbgSG.Sammlung

/-!
# Salzburger Sammlungsgesetz 1969: Ausnahmen, Formen, Ausweise, Abrechnung und Strafen (§§ 2, 3, 5, 6, 8 bis 10 SbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fassung vom 25. Dezember 2026, CC BY 4.0. Salzburger Sammlungsgesetz 1969, LGBl. Nr. 107/1969,
Gesetzesnummer `10000178`: § 2 (`LSB12002053`), § 3 (`LSB12014003`, seit 27. 2. 1999), § 5 (`LSB12002056`), § 6 (`LSB12002057`),
§ 8 (`LSB12002059`), § 9 (`LSB12002060`), § 10 (`LSB40002350`, seit 1. 1. 2002).

Zitate (wörtlich, mit […] gekürzt):
* **§ 2 Abs 3** (`LSB12002053`): „Als öffentliches Sammeln gilt nicht das Veröffentlichen von Sammelaufrufen in Zeitungen und
  Zeitschriften, die Aufforderung von Vereinsleitungen an ihre ausübenden und unterstützenden Mitglieder zur Leistung von Spenden, die
  ausschließlich Vereinszwecken gewidmet sind, und das Sammeln durch Angehörige eines Betriebes bei den dort Beschäftigten für wohltätige
  Zwecke zugunsten der Angehörigen ihres Berufsstandes.“
* **§ 3 Abs 1** (`LSB12014003`): „Die Bestimmungen dieses Gesetzes finden keine Anwendung auf: 1. die von der Bundes- oder der
  Landesregierung für das Land oder Teile desselben angeordneten Sammlungen; 2. Sammlungen in Schulen, die von der Schulbehörde
  zugelassen sind; 3. Sammlungen, die von den politischen Parteien für ihre Zwecke vorgenommen werden; 4. Sammlungen, die von
  Verbänden und Rechtssubjekten gesetzlich anerkannter Kirchen und Religionsgesellschaften bei ihren Religionsangehörigen
  veranstaltet werden; […] 6. Vorführungen von Wanderzirkussen, Kasperltheater, sogenannte Bettelmusiken und ähnliche
  Unternehmungen, die nur dem Erwerb des Unternehmers dienen, auch wenn an Stelle eines festen Eintrittsgeldes im Rahmen der
  Darbietung ein freiwilliges Entgelt eingesammelt wird.“ (Z 5: Feuerwehren, Rotes Kreuz, Bergrettung, Wasserrettung,
  Höhlenrettung und nach dem Salzburger Rettungsgesetz anerkannte Rettungsorganisationen.)
* **§ 6 Abs 1 lit b** (`LSB12002057`): „durch Auflegen von Sammelbögen in Häusern, Geschäftslokalen und zugehörigen Anlagen unter der
  Voraussetzung der Zustimmung des Hausbesitzers oder Geschäftsinhabers,“
* **§ 6 Abs 1 lit d** (`LSB12002057`): „[…] die Ausgabe von Eintrittskarten für solche Veranstaltungen ohne bestimmte Angabe des
  Eintrittsgeldes oder mit der Aufforderung zur freiwilligen Überzahlung oder die Einhebung eines Regiebeitrages muß in der Bewilligung
  besonders zugelassen werden,“
* **§ 6 Abs 2** (`LSB12002057`): „Die Sammelbewilligungen sind für bestimmte Tage oder für eine bestimmte Zeit zu erteilen und müssen
  das Gebiet, für das die Sammelbewilligung erteilt wird, genau bezeichnen.“
* **§ 8 Abs 1** (`LSB12002059`): „Für die zum Sammeln verwendeten Personen können von der Behörde im Bescheid Ausweise vorgeschrieben
  werden. Sie sind von der Behörde oder über deren Ermächtigung vom Sammelwerber auszustellen und beim Sammeln über Verlangen
  vorzuweisen.“
* **§ 9 Abs 1** (`LSB12002060`): „Der Behörde ist auf ihr Verlangen über das Ergebnis einer jeden Sammlung, auf welche die Bestimmungen
  dieses Gesetzes Anwendung finden, ohne Unterschied, ob sie einer Bewilligung bedarf oder nach § 5 bewilligungsfrei ist, und über die
  Verwendung des Erträgnisses eine Abrechnung vorzulegen.“
* **§ 10 Abs 1 und 2** (`LSB40002350`): „[…] sind, sofern die Handlung nicht nach § 3b des Salzburger Landes-Polizeistrafgesetzes,
  LGBl. Nr. 58/1975, strafbar ist, von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 € oder mit einer Arreststrafe bis
  zu vier Wochen zu bestrafen. Neben dieser Strafe können die unbefugt gesammelten Spenden für verfallen erklärt werden. […] (2) Der
  gleichen Strafe unterliegt der Versuch einer Übertretung.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet vor dem Geltungsbeginn der verwendeten Fassung nicht (`none`): § 2, § 5, § 6, § 8, § 9 seit
20. 12. 1969, § 3 seit 27. 2. 1999, § 10 seit 1. 1. 2002 (RIS-Metadaten). Frühere Fassungen sind nicht modelliert.

## Rechtsprechung

Zu den hier modellierten Bestimmungen ist im RIS keine Entscheidung zum Salzburger Gesetz verzeichnet (Suchwort ‚Sammlungsgesetz‘,
Rechtssätze und Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten, 25. Dezember 2026).

## Befunde

* `sbg_ausnahme_keine_abrechnung`: Für eine nach § 3 Abs 1 ausgenommene Sammlung gibt es keine Abrechnungspflicht (das Gesetz findet
  keine Anwendung); eine nach § 5 bewilligungsfreie Sammlung schuldet sie auf Verlangen (`sbg_bewilligungsfrei_unerheblich`).
* Nach dem Wortlaut des § 10: Geldstrafe bis 220 Euro oder Arrest bis vier Wochen, der Versuch ist strafbar, und die Norm tritt hinter
  § 3b Salzburger Landes-Polizeistrafgesetz zurück.

## Nicht modelliert

* § 3 Abs 2 (Anzeigefrist): in `SbgSG.Sammlung`.
* § 6 Abs 1 lit a, c (nur Form), e (Büchsen) außer der Zustimmung und der Sonderzulassung; Abs 3 in `SbgSG.Sammlung`.
* § 8 Abs 2 (weitere Vorkehrungen) und § 9 Abs 2 (Belegprüfung) als Befugnisse ohne Voraussetzung.
* § 10 Abs 1 letzter Satz (Widmung der Strafgelder), § 11 (es gibt zwei: der erste ist gegenstandslos, der zweite regelt das Inkrafttreten, siehe Geltungsbeginn).
* Der Vorrang gerichtlich strafbarer Handlungen nach § 22 Abs 1 VStG ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 5, 6, 8 bis 10 Sbg. Sammlungsgesetz (Ausnahmen, Formen, Ausweise, Abrechnung, Strafen) | `sbg_ausnahme_keine_abrechnung`, `sbg_bewilligungsfrei_unerheblich`

namespace AustrianLawLean.SbgSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.SbgSG.Sammlung (Sammlung verbotRegel)

/-! ## Kein öffentliches Sammeln (§ 2 Abs 3) -/

inductive NichtOeffentlich where
  /-- Sammelaufruf in Zeitungen oder Zeitschriften -/
  | presseaufruf (inZeitung : Bool)
  /-- Vereinsleitung an ausübende und unterstützende Mitglieder, Spenden ausschließlich für Vereinszwecke -/
  | vereinsleitung (anMitglieder ausschliesslichVereinszweck : Bool)
  /-- durch Angehörige eines Betriebes bei den dort Beschäftigten, wohltätig, zugunsten Angehöriger ihres Berufsstandes -/
  | betriebsintern (durchAngehoerige beiBeschaeftigten wohltaetig fuerBerufsstand : Bool)

/-- § 2 Abs 3: Gilt die Handlung nicht als öffentliches Sammeln? -/
def keinOeffentlichesSammeln : NichtOeffentlich → Bool
  | .presseaufruf z => z
  | .vereinsleitung m v => m && v
  | .betriebsintern a d w b => a && d && w && b

/-- Ein Vereinsaufruf an Mitglieder ist nur bei ausschließlicher Vereinswidmung kein öffentliches Sammeln. -/
theorem sbg_verein_nur_bei_ausschliesslicher_widmung (m : Bool) : keinOeffentlichesSammeln (.vereinsleitung m false) = false := by
  cases m <;> rfl

/-- Eine Betriebssammlung für eine Spende an Dritte außerhalb des Berufsstandes fällt nicht unter § 2 Abs 3. -/
theorem sbg_betrieb_fuer_dritte_bleibt_oeffentlich (a d w : Bool) :
    keinOeffentlichesSammeln (.betriebsintern a d w false) = false := by
  cases a <;> cases d <;> cases w <;> rfl

/-- Wer als Betriebsangehöriger nicht nur bei den dort Beschäftigten sammelt, fällt nicht unter die Ausnahme des § 2 Abs 3.
    Folgt unmittelbar aus der Definition. -/
theorem sbg_betrieb_nicht_nur_beschaeftigte_nicht_ausgenommen (a w b : Bool) : keinOeffentlichesSammeln (.betriebsintern a false w b) = false := by
  cases a <;> cases w <;> cases b <;> rfl

example : keinOeffentlichesSammeln (.presseaufruf true) = true ∧ keinOeffentlichesSammeln (.presseaufruf false) = false ∧
    keinOeffentlichesSammeln (.vereinsleitung true true) = true ∧
    keinOeffentlichesSammeln (.betriebsintern true true true true) = true := by decide

/-! ## Ausnahmen (§ 3 Abs 1) -/

inductive Ausnahme where
  /-- Z 1: Anordnung der Bundes- oder Landesregierung für das Land oder Teile -/
  | angeordnet (regierung : Bool)
  /-- Z 2: in Schulen, von der Schulbehörde zugelassen -/
  | schule (inSchule zugelassen : Bool)
  /-- Z 3: politische Partei für ihre Zwecke -/
  | partei (partei eigeneZwecke : Bool)
  /-- Z 4: anerkannte Kirche oder Religionsgesellschaft bei ihren Religionsangehörigen -/
  | kirche (anerkannt beiAngehoerigen : Bool)
  /-- Z 5: Freiwillige Feuerwehr, Berufsfeuerwehr, Landesfeuerwehrverband, Rotes Kreuz (Landesverband Salzburg), Bergrettung
      (Landesstelle), Wasser- und Höhlenrettung (Landesverband Salzburg) oder eine nach dem Salzburger Rettungsgesetz anerkannte Rettungsorganisation -/
  | rettung (benannteOrganisation : Bool)
  /-- Z 6: Vorführungen (Wanderzirkus, Kasperltheater, Bettelmusik), die nur dem Erwerb des Unternehmers dienen -/
  | vorfuehrung (nurErwerbDesUnternehmers : Bool)

def ausnahmeRegel : Ausnahme → Bool
  | .angeordnet r => r
  | .schule s z => s && z
  | .partei p z => p && z
  | .kirche a b => a && b
  | .rettung o => o
  | .vorfuehrung e => e

/-- § 3 Abs 1 am Stichtag `stichtag` (Fassung seit 27. 2. 1999). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Bool := abGeltung ⟨1999, 2, 27⟩ stichtag (ausnahmeRegel a)

/-- Greift eine Ausnahme und ist eine etwaige Anzeige (Z 3 und 5) nicht versäumt, steht das Gesetz nicht entgegen, auch während
    der Salzburger Festspiele (§ 7) und ohne Bewilligung. -/
theorem sbg_ausnahme_befreit (a : Ausnahme) (h : ausnahmeRegel a = true) (bew sperre : Bool) :
    verbotRegel ⟨true, ausnahmeRegel a, bew, sperre, false, false, false, false, false, false, .offen⟩ = .ja := by
  rw [h]; cases bew <;> cases sperre <;> rfl

example : ausnahmeRegel (.angeordnet true) = true ∧ ausnahmeRegel (.schule true false) = false ∧
    ausnahmeRegel (.schule true true) = true ∧ ausnahmeRegel (.partei true false) = false ∧
    ausnahmeRegel (.kirche true true) = true ∧ ausnahmeRegel (.rettung false) = false ∧
    ausnahmeRegel (.vorfuehrung true) = true ∧ ausnahme ⟨1999, 2, 26⟩ (.rettung true) = none ∧
    ausnahme ⟨1999, 2, 27⟩ (.rettung true) = some true := by decide

/-! ## Formen der Sammlung (§ 6 Abs 1 und 2) -/

/-- Sammeln in Häusern und Geschäftslokalen mit aufgelegten Sammelbögen setzt die Zustimmung voraus (§ 6 Abs 1 lit b); eine
    Ausgabe von Eintrittskarten ohne festes Entgelt, mit Aufforderung zur Überzahlung oder mit Regiebeitrag die besondere
    Zulassung in der Bewilligung (lit d). -/
structure Form where
  sammelboegen : Bool
  zustimmungHausOderGeschaeft : Bool
  offenesEintrittsgeld : Bool
  besondersZugelassen : Bool

/-- Nur die zwei Bedingungen aus lit b und d; keine Aussage über die übrige Zulässigkeit der Form. -/
def zustimmungUndZulassungErfuellt (f : Form) : Bool :=
  (!f.sammelboegen || f.zustimmungHausOderGeschaeft) && (!f.offenesEintrittsgeld || f.besondersZugelassen)

/-- § 6 am Stichtag `stichtag`. -/
def form (stichtag : Datum) (f : Form) : Option Bool := abGeltung ⟨1969, 12, 20⟩ stichtag (zustimmungUndZulassungErfuellt f)

/-- Sammelbögen ohne Zustimmung des Hausbesitzers oder Geschäftsinhabers sind nie zulässig. -/
theorem sbg_boegen_brauchen_zustimmung (e b : Bool) : zustimmungUndZulassungErfuellt ⟨true, false, e, b⟩ = false := by
  cases e <;> cases b <;> rfl

/-- § 6 Abs 2: Die Bewilligung nennt Tage oder Zeit und das Gebiet genau. -/
def bescheidVollstaendig (zeitBestimmt gebietBezeichnet : Bool) : Bool := zeitBestimmt && gebietBezeichnet

example : form ⟨2027, 1, 4⟩ ⟨true, true, true, true⟩ = some true ∧ form ⟨2027, 1, 4⟩ ⟨false, false, true, false⟩ = some false ∧
    form ⟨1969, 12, 19⟩ ⟨true, true, false, false⟩ = none ∧ bescheidVollstaendig true false = false ∧
    bescheidVollstaendig true true = true := by decide

/-! ## Ausweise (§ 8 Abs 1) -/

/-- Sammler zeigen den Ausweis, wenn er im Bescheid vorgeschrieben ist und verlangt wird. -/
def ausweisVorzuweisen (vorgeschrieben verlangt : Bool) : Bool := vorgeschrieben && verlangt

theorem sbg_ohne_bescheid_kein_ausweis (v : Bool) : ausweisVorzuweisen false v = false := rfl

example : ausweisVorzuweisen true true = true := by decide

/-! ## Abrechnung (§ 9 Abs 1) -/

/-- Ist der Behörde eine Abrechnung vorzulegen? `gesetzAnwendbar`: keine Ausnahme nach § 3 Abs 1 und öffentliches Sammeln
    (nicht § 2 Abs 3). Ob die Sammlung nach § 5 bewilligungsfrei ist, ändert nach § 9 Abs 1 nichts. -/
def abrechnungGeschuldet (gesetzAnwendbar _bewilligungsfreiNach5 verlangt : Bool) : Bool := gesetzAnwendbar && verlangt

/-- § 9 Abs 1 am Stichtag `stichtag`. -/
def abrechnung (stichtag : Datum) (a f v : Bool) : Option Bool := abGeltung ⟨1969, 12, 20⟩ stichtag (abrechnungGeschuldet a f v)

/-- Befund `sbg_ausnahme_keine_abrechnung`: Ausgenommene Sammlungen schulden nie eine Abrechnung. -/
theorem sbg_ausnahme_keine_abrechnung (a : Ausnahme) (h : ausnahmeRegel a = true) (f v : Bool) :
    abrechnungGeschuldet (!ausnahmeRegel a) f v = false := by
  rw [h]; cases f <;> cases v <;> rfl

/-- § 9 Abs 1 „ohne Unterschied“: Die Bewilligungsfreiheit nach § 5 ist unerheblich. -/
theorem sbg_bewilligungsfrei_unerheblich (a v : Bool) : abrechnungGeschuldet a true v = abrechnungGeschuldet a false v := rfl

example : abrechnung ⟨1969, 12, 20⟩ true true true = some true ∧ abrechnung ⟨1969, 12, 20⟩ true false false = some false ∧
    abrechnung ⟨1969, 12, 19⟩ true false true = none := by decide

/-! ## Strafen (§ 10) -/

structure Ahndung where
  geldstrafeMaxCent : Nat
  arrestMaxTage : Nat
  /-- Geld und Arrest nebeneinander -/
  nebeneinander : Bool
  verfallMoeglich : Bool
  deriving DecidableEq, Repr

inductive Folge where
  | strafbar (a : Ahndung)
  /-- Die Tat ist nach § 3b Salzburger Landes-Polizeistrafgesetz strafbar; § 10 tritt zurück. -/
  | vorrangigAndereNorm
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2. Der Versuch wird wie die Tat bestraft; `unbefugtGesammelt`: es gibt unbefugt gesammelte Spenden. -/
def strafRegel (nachPolizeistrafgesetzStrafbar _versuch unbefugtGesammelt : Bool) : Folge :=
  if nachPolizeistrafgesetzStrafbar then .vorrangigAndereNorm
  else .strafbar ⟨22000, 28, false, unbefugtGesammelt⟩

/-- § 10 am Stichtag `stichtag` (Euro-Beträge seit 1. 1. 2002). -/
def strafe (stichtag : Datum) (p v u : Bool) : Option Folge := abGeltung ⟨2002, 1, 1⟩ stichtag (strafRegel p v u)

/-- Ausgewiesen (entfaltet `strafRegel`): Vorrang des Landes-Polizeistrafgesetzes. -/
theorem sbg_vorrang_landes_polizeistrafgesetz (v u : Bool) : strafRegel true v u = .vorrangigAndereNorm := rfl

/-- Versuch und Vollendung haben dieselbe Folge (§ 10 Abs 2). -/
theorem sbg_versuch_wie_vollendung (p u : Bool) : strafRegel p true u = strafRegel p false u := rfl

/-- Ausgewiesen (entfaltet `strafRegel`): höchstens 220 Euro oder 28 Tage, nicht nebeneinander. -/
theorem sbg_arrest_oder_geld (v u : Bool) : strafRegel false v u = .strafbar ⟨22000, 28, false, u⟩ := rfl

example : strafe ⟨2002, 1, 1⟩ false false true = some (.strafbar ⟨22000, 28, false, true⟩) ∧
    strafe ⟨2001, 12, 31⟩ false false true = none ∧ strafe ⟨2027, 1, 4⟩ true true true = some .vorrangigAndereNorm := by
  decide

end AustrianLawLean.SbgSG.Pflichten
