import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Straßengesetz 2005: Widmung, Straßenplanungsgebiet, Nachbarpflichten, Anschlüsse, Strafen (§§ 3, 24, 33 bis 36, 41)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Abruf des Gesamttextes am 26. Dezember 2026. Dokumentnummern: § 3 `LBG40028076` (seit 23. 5. 2025;
Vorfassung `LBG40005840`, Abs 1 bis 7 gleichlautend, Abs 8 neu), § 24 `LBG40005861`, § 33 `LBG40005870`, § 34 `LBG40005871` (alle seit
1. 10. 2005), § 35 `LBG40007624` (seit 10. 2. 2007; Vorfassung `LBG40005872` mit Interessentenwegen statt Güterwegen), § 36 `LBG40005873`,
§ 41 `LBG40015777` (seit 1. 1. 2014). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Burgenland.

Zitate:
* **§ 3 Abs 2:** „Eine stillschweigende Widmung liegt vor, wenn die Eigentümerin oder der Eigentümer der Straße den Gemeingebrauch auf dieser Straße durch mindestens 20 Jahre geduldet hat“, ohne durch „Absperrungen, Aufschriften oder ähnliche Vorkehrungen“ unmissverständlich Gegenteiliges erkennen zu geben, „und die Straße in diesem Zeitraum auf Grund eines dringenden Verkehrsbedürfnisses allgemein und ungehindert benutzt wurde.“
* **§ 24 Abs 6 Satz 1:** „Die mit der Erklärung zum Straßenplanungsgebiet verbundenen Rechtsfolgen sind auf die Dauer von höchstens drei Jahren befristet; eine einmalige Verlängerung ist bei unvorhersehbaren Schwierigkeiten bis zu drei Jahren zulässig.“
* **§ 34 Abs 5:** „Auf den gegen eine Straße nicht eingefriedeten Grundstücken darf innerhalb einer Entfernung von 4 m von der Straße (§ 32 Abs. 3) nur parallel zu dieser gepflügt werden.“
* **§ 35 Abs 1 Satz 3:** „Wird die Zustimmung nicht binnen sechs Wochen ab Einlangen des Ansuchens erteilt, entscheidet die Behörde auf Antrag über die Ausnahmebewilligung.“
* **§ 41 (Strafrahmen):** „ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.000 Euro zu bestrafen“

## Rechtsprechung

Abgefragt am 26. 12. 2026: Normsuche ‚StraßenG Bgld 2005‘ zu § 3, § 34 und § 35 bei VwGH und Justiz ohne Treffer; Wortsuche
‚Burgenländisches Straßengesetz 2005‘ beim VwGH ein Rechtssatz (Ra 2024/06/0177, zu § 12 Abs 3, nicht Gegenstand), beim LVwG fünf
Entscheidungstexte, davon drei des LVwG Burgenland (§§ 10, 12 und ein Parkverstoß). Zu den hier modellierten Bestimmungen wurde keine
Entscheidung gefunden.

## Geltungsbeginn

Vor dem 1. 10. 2005 (§ 3), vor dem 10. 2. 2007 (§ 35 und die Frist der §§ 35, 36) und vor dem 1. 1. 2014 (§ 41) sagen die Funktionen
mit Datum `none`. Die Funktionen zu §§ 24, 33 und 34 haben kein Datum und beschreiben die Fassung seit 1. 10. 2005.

## Lesarten

* **20 Jahre (§ 3 Abs 2):** Nach einer Absperrung oder Aufschrift beginnt die Zeit am folgenden Tag neu (Lesart: Das Gesetz verlangt 20 Jahre ohne
  solche Zeichen). Der Tag vor dem 20. Jahrestag ist `offen` (Zählung des ersten Tags), ab dem Jahrestag genügt die Dauer.
* **20 Jahre vor dem 1. 10. 2005:** Endete der Zeitraum vorher und gab es später eine Absperrung, ist offen, ob die Straße
  öffentlich blieb (§ 42 Abs 5 erhält nur nach altem Recht gewidmete Straßen).
* **4 m (§§ 33, 34 Abs 5):** gemessen nach § 32 Abs 3; der Abstand ist Eingabe.
* **Drei Jahre (§ 24 Abs 6):** „höchstens“ ist eine Obergrenze; die angeordnete Dauer in Monaten ist Eingabe. Eine Dauer über 36 Monate
  ist unzulässig.
* **§ 41 lit d, e, h bis k** verlangen auch, dass der rechtswidrige Zustand aufrecht erhalten wird; bei lit h genügt stattdessen die Nichtbefolgung
  eines Bescheids nach § 34 Abs 7, bei lit i der Verstoß gegen einen Bescheid nach § 35 Abs 3.

## Nicht modelliert

* § 42 Abs 1: Zustimmungen der Straßenverwaltung aus der Zeit vor diesem Gesetz bleiben unberührt; bestehende Zustimmungen sind keine Eingabe.
  § 42 Abs 5: Nach altem Recht gewidmete Straßen behalten diese Eigenschaft (keine Frage an `stillschweigendGewidmet`).
* § 24 Abs 6 Satz 2 (mit Fertigstellung der Landesstraße tritt die Verordnung außer Kraft); § 34 Abs 4 (Weide-, Baum- und Grasnutzungsverbot).
* § 3 Abs 1, 4 bis 8 (Begriff, Verhandlung, Bescheid, Behebung von Behinderungen, Ersitzungsverbot).
* § 24 Abs 1 bis 3 und 5 (Voraussetzungen der Verordnung, Anhörung, Beseitigung) und die Ausnahmen innerhalb der Frist von Abs 4 außer der
  Zulassungspflicht.
* § 34 Abs 6 Satz 1 und Abs 7, die Höhe jeder Entschädigung (§ 30), § 35 Abs 2 außer den Änderungskosten (siehe `BgldStrG.Benuetzung`) und Abs 3, § 36 (Betriebe) außer der Frist.
* Die Vorrangregel des § 41 gegenüber Gerichten und Straßenpolizei ist Eingabe; Verschulden, Verjährung (§ 31 VStG) und Strafbemessung.
-/

-- Modultabelle: §§ 3, 24, 33, 34, 35, 41 Bgld. StraßenG 2005 (stillschweigende Widmung, Planungsgebiet, Nachbarpflichten, Anschlüsse, Strafen) | `zwanzig_jahre_grenze`, `sachschaden_ohne_verschulden`, `bgld_strafe_vorrang`

namespace AustrianLawLean.BgldStrG.Anrainer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-! ## § 3 Abs 2: stillschweigende Widmung -/

/-- Beginn der ältesten Fassung von § 3 Abs 2, § 24, § 33, § 34, § 36. -/
def geltungAlt : Datum := ⟨2005, 10, 1⟩

/-- Duldung des Gemeingebrauchs durch den Eigentümer. -/
structure Duldung where
  /-- Beginn der Duldung. -/
  seit : Datum
  /-- Tage, an denen Absperrungen, Aufschriften oder ähnliche Vorkehrungen den Gemeingebrauch unmissverständlich ausschlossen oder als
      nur vorübergehend bezeichneten. -/
  vorkehrungen : List Datum
  /-- Wurde die Straße in diesem Zeitraum allgemein und ungehindert benutzt? -/
  allgemeinUngehindert : Bool
  /-- Beruhte die Benützung auf einem dringenden Verkehrsbedürfnis (unbestimmter Begriff)? -/
  dringendesBeduerfnis : Wertung

/-- „mindestens 20 Jahre“: ab dem Jahrestag `ja`, am Vortag `offen`, davor `nein`. -/
def zwanzigJahre (beginn stichtag : Datum) : Wertung :=
  if Datum.le (beginn.plusJahre 20) stichtag then ja
  else if stichtag.folgetag = beginn.plusJahre 20 then offen
  else nein

/-- Die möglichen Anfänge eines Duldungszeitraums: der Beginn und der Tag nach jeder Vorkehrung. -/
def anfaenge (d : Duldung) : List Datum := d.seit :: (d.vorkehrungen.filter (Datum.le d.seit ·)).map Datum.folgetag

/-- Ist der Zeitraum ab `b` frei von Vorkehrungen bis zum Ende der 20 Jahre? -/
def freiVonVorkehrungen (d : Duldung) (b : Datum) : Bool :=
  d.vorkehrungen.all fun v => Datum.lt v b || Datum.le (b.plusJahre 20) v

/-- 20 Jahre ohne Vorkehrung, die bis zum Stichtag erfüllt sind (eine spätere Vorkehrung hebt die schon eingetretene Widmung nicht auf):
    die beste Antwort über alle möglichen Anfänge. -/
def zwanzigJahreOhneVorkehrung (d : Duldung) (stichtag : Datum) : Wertung :=
  (anfaenge d).foldl (fun w b => oder w (if freiVonVorkehrungen d b then
      (if Datum.lt (b.plusJahre 20) geltungAlt && d.vorkehrungen.any (Datum.le (b.plusJahre 20) ·)
        then und offen (zwanzigJahre b stichtag) else zwanzigJahre b stichtag)
    else nein)) nein

/-- § 3 Abs 2: Liegt am Stichtag eine stillschweigende Widmung vor? `none`: vor dem 1. 10. 2005. -/
def stillschweigendGewidmet (d : Duldung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag geltungAlt then none
  else if !d.allgemeinUngehindert then some nein
  else some (und (zwanzigJahreOhneVorkehrung d stichtag) d.dringendesBeduerfnis)

/-- Ohne allgemeine und ungehinderte Benützung keine stillschweigende Widmung, gleich wie lange geduldet wurde. -/
theorem ohne_allgemeine_benuetzung (d : Duldung) (s : Datum) (hg : Datum.lt s geltungAlt = false) (h : d.allgemeinUngehindert = false) :
    stillschweigendGewidmet d s = some nein := by
  simp [stillschweigendGewidmet, hg, h]

/-- Muster: geduldet seit 1. 4. 2007, dringendes Bedürfnis. -/
def musterDuldung : Duldung := { seit := ⟨2007, 4, 1⟩, vorkehrungen := [], allgemeinUngehindert := true, dringendesBeduerfnis := ja }

/-- Grenze der 20 Jahre. -/
theorem zwanzig_jahre_grenze :
    stillschweigendGewidmet musterDuldung ⟨2027, 3, 30⟩ = some nein
      ∧ stillschweigendGewidmet musterDuldung ⟨2027, 3, 31⟩ = some offen
      ∧ stillschweigendGewidmet musterDuldung ⟨2027, 4, 1⟩ = some ja := by decide +kernel

/-- Eine Absperrung im Jahr 2015 lässt die 20 Jahre neu beginnen. -/
example :
    stillschweigendGewidmet { musterDuldung with vorkehrungen := [⟨2015, 8, 3⟩] } ⟨2027, 4, 1⟩ = some nein
      ∧ stillschweigendGewidmet musterDuldung ⟨2005, 9, 30⟩ = none
      ∧ stillschweigendGewidmet { musterDuldung with vorkehrungen := [⟨1990, 1, 1⟩] } ⟨2027, 4, 1⟩ = some ja
      ∧ stillschweigendGewidmet { musterDuldung with seit := ⟨1970, 1, 1⟩, vorkehrungen := [⟨2000, 1, 1⟩] } ⟨2010, 1, 1⟩
          = some offen := by
  decide +kernel

/-- § 3 Abs 3 Satz 2: Ein Feststellungsverfahren ist jedenfalls einzuleiten, wenn es Verfügungsberechtigte, Gemeinde oder
    Verkehrsinteressenten verlangen; von Amts wegen bei Zweifeln (Satz 1). -/
def feststellungsverfahren (zweifel verlangtBerechtigte verlangtGemeinde verlangtInteressenten : Bool) : Bool :=
  zweifel || verlangtBerechtigte || verlangtGemeinde || verlangtInteressenten

example : feststellungsverfahren false false false false = false ∧ feststellungsverfahren false false false true = true
    ∧ feststellungsverfahren true false false false = true ∧ feststellungsverfahren false true false false = true
    ∧ feststellungsverfahren false false true false = true := by decide

/-- Eine Absperrung erst nach vollen 20 Jahren ändert nichts. -/
example : stillschweigendGewidmet { musterDuldung with vorkehrungen := [⟨2028, 1, 1⟩] } ⟨2028, 6, 1⟩ = some ja := by decide +kernel

/-! ## § 24: Straßenplanungsgebiet -/

/-- § 24 Abs 6 Satz 1: Höchstdauer in Monaten (je für die erste Befristung und die eine Verlängerung). -/
def hoechstMonate : Nat := 36

/-- § 24 Abs 6 Satz 1: Zulässige Dauer der ersten Befristung. -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ hoechstMonate)

/-- § 24 Abs 6 Satz 1: Zulässigkeit einer Verlängerung: höchstens einmal, nur bei unvorhersehbaren Schwierigkeiten, bis zu drei Jahren. -/
def verlaengerungZulaessig (bisherigeVerlaengerungen monate : Nat) (unvorhersehbareSchwierigkeiten : Wertung) : Wertung :=
  if bisherigeVerlaengerungen ≠ 0 || !decide (monate ≤ hoechstMonate) then nein else unvorhersehbareSchwierigkeiten

/-- Eine zweite Verlängerung ist nie zulässig. -/
theorem keine_zweite_verlaengerung (n m : Nat) (w : Wertung) (h : n ≠ 0) : verlaengerungZulaessig n m w = nein := by
  simp [verlaengerungZulaessig, h]

example : befristungZulaessig 36 = true ∧ befristungZulaessig 37 = false
    ∧ verlaengerungZulaessig 0 36 ja = ja ∧ verlaengerungZulaessig 0 37 ja = nein
    ∧ verlaengerungZulaessig 1 12 ja = nein ∧ verlaengerungZulaessig 0 12 offen = offen := by decide

/-- § 24 Abs 4: Ausnahme im Planungsgebiet. `ja`: die Behörde hat sie zuzulassen (nach Anhörung der Straßenverwaltung), wenn der
    geplante Straßenbau nicht erheblich erschwert oder wesentlich verteuert wird. Gelesen als: weder das eine noch das andere. -/
def ausnahmeZuzulassen (erheblichErschwert wesentlichVerteuert : Wertung) : Wertung :=
  und (nicht erheblichErschwert) (nicht wesentlichVerteuert)

/-- Eine vor der Erklärung rechtmäßig begonnene Bauführung berührt das Verbot nicht (§ 24 Abs 4 letzter Satz). -/
def vomVerbotErfasst (bauvorhaben rechtmaessigVorherBegonnen : Bool) : Bool := bauvorhaben && !rechtmaessigVorherBegonnen

example : ausnahmeZuzulassen nein nein = ja ∧ ausnahmeZuzulassen ja nein = nein ∧ ausnahmeZuzulassen nein ja = nein
    ∧ ausnahmeZuzulassen offen nein = offen ∧ vomVerbotErfasst true true = false ∧ vomVerbotErfasst true false = true
    ∧ vomVerbotErfasst false false = false := by decide

/-! ## § 33: Waldstreifen -/

/-- § 33: Befugnis zur Anordnung durch Bescheid. `ja` heißt nur: die Behörde **kann** anordnen. -/
def waldAnordnungMoeglich (antragDerStrassenverwaltung wald landesOderGemeindestrasse : Bool) (abstandCm : Nat)
    (erforderlich : Wertung) : Wertung :=
  if antragDerStrassenverwaltung && wald && landesOderGemeindestrasse && decide (abstandCm ≤ 400) then erforderlich else nein

example : waldAnordnungMoeglich true true true 400 ja = ja ∧ waldAnordnungMoeglich true true true 401 ja = nein
    ∧ waldAnordnungMoeglich false true true 100 ja = nein ∧ waldAnordnungMoeglich true false true 100 ja = nein
    ∧ waldAnordnungMoeglich true true false 100 ja = nein ∧ waldAnordnungMoeglich true true true 100 offen = offen := by decide

/-! ## § 34: Verpflichtungen der Nachbarn -/

/-- Die Duldungen des § 34 Abs 2 und 3. -/
inductive Duldung34 where
  /-- Abs 2 Satz 1: freier, nicht gesammelter Wasserabfluss von der Straße. -/
  | wasserabfluss
  /-- Abs 2 Satz 1: Ablagerung des Schneeräumguts entlang des Grundstücks. -/
  | schneeraeumgut
  /-- Abs 2 Satz 2: Ableitungsgräben, Sickergruben und dergleichen. -/
  | ableitungsgraben
  /-- Abs 3: Schneezäune und jahreszeitliche Vorkehrungen. -/
  | schneezaun
  deriving DecidableEq, Repr

/-- Was die Duldung einbringt. -/
inductive Ausgleich where
  | ohneEntschaedigung
  | gegenEntschaedigung
  /-- Ohne Anspruch auf Entschädigung für die Duldung; entstehende Schäden an der Liegenschaft werden vergütet (Abs 3 Satz 2). -/
  | nurSchadensverguetung
  deriving DecidableEq, Repr

/-- § 34 Abs 2 und 3. -/
def ausgleich : Duldung34 → Ausgleich
  | .wasserabfluss | .schneeraeumgut => .ohneEntschaedigung
  | .ableitungsgraben => .gegenEntschaedigung
  | .schneezaun => .nurSchadensverguetung

/-- Nur für Gräben gibt es eine Entschädigung für die Duldung. -/
theorem entschaedigung_nur_fuer_graeben (d : Duldung34) (h : ausgleich d = .gegenEntschaedigung) : d = .ableitungsgraben := by
  cases d <;> simp [ausgleich] at h ⊢

/-- § 34 Abs 1 Satz 2: Die Straßenverwaltung darf nur zustimmen, wenn keine Beeinträchtigung zu befürchten ist. -/
def zustimmungMoeglich (beeintraechtigungZuBefuerchten : Wertung) : Wertung := nicht beeintraechtigungZuBefuerchten

/-- § 34 Abs 5: Pflügen an der Straße. Auf nicht eingefriedeten Grundstücken in 4 m Entfernung nur parallel; sonst regelt Abs 5 nichts
    (`none`). -/
def pfluegenErlaubt (eingefriedet : Bool) (abstandCm : Nat) (parallel : Bool) : Option Bool :=
  if !eingefriedet && decide (abstandCm ≤ 400) then some parallel else none

example : pfluegenErlaubt false 400 false = some false ∧ pfluegenErlaubt false 400 true = some true
    ∧ pfluegenErlaubt false 401 false = none ∧ pfluegenErlaubt true 100 false = none := by decide

/-- § 34 Abs 6: Die Umstände einer Einwirkung aus Straßenbauarbeiten. -/
structure Einwirkung where
  /-- Wird die ortsübliche Benützung des nachbarlichen Grundes wesentlich beeinträchtigt? -/
  wesentlicheBeeintraechtigung : Wertung
  /-- Trifft die Organe der Straßenverwaltung ein Verschulden? -/
  verschulden : Wertung
  /-- Geht es um den Ersatz von Sachschäden an Bauwerken? -/
  sachschadenAnBauwerk : Bool
  /-- Nicht bloß vorübergehende oder unerhebliche Beeinträchtigung einer rechtmäßigen Nutzung des Grund- oder Quellwassers? -/
  wassernutzung : Wertung

/-- § 34 Abs 6 Satz 2: Besteht ein Schadenersatzanspruch gegen die Straßenverwaltung? Ohne wesentliche Beeinträchtigung regelt die
    Vorschrift nichts (`offen`, andere Anspruchsgrundlagen sind nicht geprüft). Ohne Verschulden reicht er nur so weit wie der
    Sachschaden an Bauwerken oder die Wassernutzung („soweit“); der Umfang wird nicht gerechnet. -/
def schadenersatz (e : Einwirkung) : Wertung :=
  let inhalt := oder e.verschulden (oder (ofBool e.sachschadenAnBauwerk) e.wassernutzung)
  if e.wesentlicheBeeintraechtigung = ja then inhalt else offen

/-- § 34 Abs 6 Satz 2: Ohne wesentliche Beeinträchtigung sagt die Vorschrift nichts, auch nicht bei Verschulden. -/
theorem schaden_ohne_beeintraechtigung_offen (e : Einwirkung) (h : e.wesentlicheBeeintraechtigung = nein) :
    schadenersatz e = offen := by
  unfold schadenersatz
  rw [h]
  rfl

/-- § 34 Abs 6 Satz 2: Bei Sachschäden an Bauwerken kommt es auf Verschulden nicht an. -/
theorem sachschaden_ohne_verschulden (e : Einwirkung) (hw : e.wesentlicheBeeintraechtigung = ja) (h : e.sachschadenAnBauwerk = true) :
    schadenersatz e = ja := by
  unfold schadenersatz
  rw [hw, h]
  simp only [↓reduceIte]
  cases e.verschulden <;> cases e.wassernutzung <;> rfl

/-- Muster: wesentliche Beeinträchtigung ohne Verschulden, ohne Bauwerksschaden, ohne Wassernutzung. -/
def musterEinwirkung : Einwirkung :=
  { wesentlicheBeeintraechtigung := ja, verschulden := nein, sachschadenAnBauwerk := false, wassernutzung := nein }

example : schadenersatz musterEinwirkung = nein
    ∧ schadenersatz { musterEinwirkung with verschulden := ja } = ja
    ∧ schadenersatz { musterEinwirkung with sachschadenAnBauwerk := true } = ja
    ∧ schadenersatz { musterEinwirkung with wassernutzung := ja } = ja
    ∧ schadenersatz { musterEinwirkung with verschulden := offen } = offen
    ∧ zustimmungMoeglich ja = nein ∧ zustimmungMoeglich nein = ja := by decide

/-! ## §§ 35 und 36: Anschlüsse an Straßen und Betriebe an Landesstraßen -/

/-- Beginn der geltenden Fassung von § 35. -/
def geltung35 : Datum := ⟨2007, 2, 10⟩

/-- § 35 Abs 1 Satz 2: Die Zustimmung zum Anschluss ist zu erteilen, wenn für die Leistungsfähigkeit der Straße keine Nachteile zu erwarten
    sind und dies den §§ 7 und 8 nicht widerspricht. `none`: vor dem 10. 2. 2007. -/
def anschlussZustimmungZuErteilen (nachteile widerspricht7und8 : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag geltung35 then none
  else some (und (nicht nachteile) (nicht widerspricht7und8))

example : anschlussZustimmungZuErteilen nein nein ⟨2007, 2, 10⟩ = some ja
    ∧ anschlussZustimmungZuErteilen ja nein ⟨2026, 1, 1⟩ = some nein
    ∧ anschlussZustimmungZuErteilen nein ja ⟨2026, 1, 1⟩ = some nein
    ∧ anschlussZustimmungZuErteilen offen nein ⟨2026, 1, 1⟩ = some offen
    ∧ anschlussZustimmungZuErteilen nein nein ⟨2007, 2, 9⟩ = none := by decide +kernel

/-- Die sechs Wochen der §§ 35 Abs 1 und 36 Abs 2 in Tagen. -/
def fristTage : Nat := 42

/-- Ende der sechs Wochen nach dem Einlangen (frühestens rechnerisch, spätestens nach der Regel `r` verschoben). -/
def fristEnde (r : Regel) (k : Fristkalender) (einlangen : Datum) : Ende :=
  Ende.aus (einlangen.toTag + fristTage) (r.ende k (einlangen.toTag + fristTage)).spaet

/-- Kann am Stichtag die Behörde angerufen werden (§§ 35 Abs 1 Satz 3, 36 Abs 2)? Erst nach Ablauf der sechs Wochen ohne Zustimmung.
    `none`: vor dem 10. 2. 2007 (für § 36 ist die Grenze damit enger als sein Geltungsbeginn). -/
def behoerdeAnrufbar (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) (zustimmungErteilt : Bool) : Option Wertung :=
  if Datum.lt einlangen geltung35 || Datum.lt stichtag geltung35 then none
  else some (if zustimmungErteilt then nein
    else if stichtag.toTag ≤ (fristEnde r k einlangen).frueh then nein
    else if (fristEnde r k einlangen).spaet < stichtag.toTag then ja
    else offen)

example :
    behoerdeAnrufbar Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 17⟩ false = some nein
      ∧ behoerdeAnrufbar Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 18⟩ false = some ja
      ∧ behoerdeAnrufbar Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 18⟩ true = some nein := by
  decide +kernel

/-! ## § 41: Strafbestimmungen -/

/-- Beginn der geltenden Fassung von § 41. -/
def geltung41 : Datum := ⟨2014, 1, 1⟩

/-- Die Tatbestände des § 41 lit a bis l. Die Tat ist als Verstoß gegen die genannte Vorschrift vorausgesetzt: Dass eine nötige
    Zustimmung oder Bewilligung fehlt, ist darin enthalten und keine eigene Eingabe. -/
inductive Tat where
  /-- lit a: entgegen Bescheid nach § 3 Abs 7 Behinderungen des Gemeingebrauchs nicht beseitigen. -/
  | behinderungNichtBeseitigt
  /-- lit b: Duldungspflichten des § 26 Abs 1 vorsätzlich missachten. -/
  | duldungMissachtet
  /-- lit c: Vermessungsmarken, Zeichen, Wegweiser oder Markierungen vorsätzlich entfernen oder beschädigen. -/
  | zeichenEntfernt
  /-- lit d: Bauvorhaben im Straßenplanungsgebiet entgegen § 24 Abs 4. -/
  | bauImPlanungsgebiet
  /-- lit e: Bauverbote des § 32 Abs 1 missachten, ohne Zustimmung zur Ausnahme. -/
  | bauverbotMissachtet
  /-- lit f: Bescheid nach § 32 Abs 4 nicht befolgen. -/
  | bescheid32Nicht
  /-- lit g: Bescheid nach § 33 nicht befolgen. -/
  | bescheid33Nicht
  /-- lit h erster Fall: gegen § 34 verstoßen. -/
  | verstoss34
  /-- lit h zweiter Fall: Bescheid nach § 34 Abs 7 nicht befolgen. -/
  | bescheid34Nicht
  /-- lit i erster Fall: Anschlüsse entgegen § 35 anlegen. -/
  | anschlussOhneZustimmung
  /-- lit i zweiter Fall: gegen einen Bescheid nach § 35 Abs 3 verstoßen. -/
  | bescheid35Verstoss
  /-- lit j: Betrieb an einer Landesstraße entgegen § 36 errichten. -/
  | betriebOhneZustimmung
  /-- lit k: Straße entgegen § 37 Abs 1 gröblich verunreinigen oder beschädigen. -/
  | grobeVerunreinigung
  /-- lit l: Straßengrund entgegen § 37 Abs 2 unbefugt benützen. -/
  | unbefugteBenuetzung
  deriving DecidableEq, Repr

/-- Verlangt der Tatbestand, dass der rechtswidrige Zustand aufrecht erhalten wird? -/
def verlangtAufrechterhaltung : Tat → Bool
  | .bauImPlanungsgebiet | .bauverbotMissachtet | .verstoss34 | .anschlussOhneZustimmung | .betriebOhneZustimmung
  | .grobeVerunreinigung => true
  | _ => false

/-- Verlangt der Tatbestand Vorsatz (lit b und c)? -/
def verlangtVorsatz : Tat → Bool
  | .duldungMissachtet | .zeichenEntfernt => true
  | _ => false

/-- Umstände einer Tat. -/
structure Umstaende where
  /-- Vorsatz. -/
  vorsatz : Bool
  /-- Wird der rechtswidrige Zustand aufrecht erhalten? -/
  zustandAufrecht : Bool
  /-- Bildet die Tat einen in die Zuständigkeit der ordentlichen Gerichte fallenden Tatbestand oder einen straßenpolizeilich zu
      ahndenden Tatbestand (Vorrangregel des § 41 Satz 1)? -/
  anderweitigStrafbar : Bool

/-- Höchststrafe des § 41 in Euro. -/
def hoechstEuro : Nat := 2000

/-- Ergebnis nach § 41. -/
inductive Strafe where
  /-- Nicht nach § 41 strafbar (andere Vorschriften bleiben). -/
  | nichtNach41
  /-- Geldstrafe bis zu diesem Betrag in Euro. -/
  | bisEuro (hoechstens : Nat)
  deriving DecidableEq, Repr

/-- Strafrahmen nach § 41; `none`: Stichtag vor dem 1. 1. 2014. -/
def strafrahmen (t : Tat) (u : Umstaende) (stichtag : Datum) : Option Strafe :=
  if Datum.lt stichtag geltung41 then none
  else if u.anderweitigStrafbar || (verlangtVorsatz t && !u.vorsatz) || (verlangtAufrechterhaltung t && !u.zustandAufrecht) then some .nichtNach41
  else some (.bisEuro hoechstEuro)

/-- *Ausgewiesen* (entfaltet die Definition): Die Höchststrafe des § 41 wird nie überschritten. -/
theorem bgld_strafrahmen_hoechstens (t : Tat) (u : Umstaende) (s : Datum) (n : Nat) (h : strafrahmen t u s = some (.bisEuro n)) :
    n ≤ hoechstEuro := by
  unfold strafrahmen at h
  split at h
  · cases h
  · split at h
    · cases h
    · injection h with h; injection h with h; omega

/-- § 41 Satz 1: Ist die Tat gerichtlich oder straßenpolizeilich zu ahnden, ist sie nicht nach § 41 strafbar. -/
theorem bgld_strafe_vorrang (t : Tat) (u : Umstaende) (s : Datum) (hg : Datum.lt s geltung41 = false) (h : u.anderweitigStrafbar = true) :
    strafrahmen t u s = some .nichtNach41 := by
  simp [strafrahmen, hg, h]

/-- Muster: unbeabsichtigt, Zustand nicht aufrecht erhalten, nicht anderweitig strafbar. -/
def musterUmstaende : Umstaende := { vorsatz := false, zustandAufrecht := false, anderweitigStrafbar := false }

/-- Vorsatz (lit b, c) und Aufrechterhaltung (lit d, e, h bis k) sind eigene Voraussetzungen; Bescheidverstöße brauchen beides nicht. -/
example :
    strafrahmen .zeichenEntfernt musterUmstaende ⟨2026, 1, 1⟩ = some .nichtNach41
      ∧ strafrahmen .zeichenEntfernt { musterUmstaende with vorsatz := true } ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .duldungMissachtet { musterUmstaende with vorsatz := true } ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .duldungMissachtet musterUmstaende ⟨2026, 1, 1⟩ = some .nichtNach41
      ∧ strafrahmen .bauverbotMissachtet musterUmstaende ⟨2026, 1, 1⟩ = some .nichtNach41
      ∧ strafrahmen .bauverbotMissachtet { musterUmstaende with zustandAufrecht := true } ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .bescheid35Verstoss musterUmstaende ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .unbefugteBenuetzung musterUmstaende ⟨2014, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .unbefugteBenuetzung musterUmstaende ⟨2013, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.BgldStrG.Anrainer
