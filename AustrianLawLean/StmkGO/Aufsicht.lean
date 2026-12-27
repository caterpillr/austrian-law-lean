import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Gemeindeordnung 1967: Staatliche Aufsicht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 27. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LST…`):

* **§ 98a** (`LST40024958`): Aufsichtsbeschwerden sind schriftlich einzubringen „und müssen die Identität des Beschwerdeführers
  erkennen lassen“; nicht weiter zu behandeln sind unter anderem anonyme oder pseudonyme, bereits erledigte, offenbar mutwillige,
  Beschwerden in genehmigungsbedürftigen Angelegenheiten und in Gegenständen anhängiger Verfahren (Abs 3). Die Erledigung „soll
  ohne Verzug, spätestens aber sechs Monate nach dem Einlangen bei der Aufsichtsbehörde erfolgen“.
* **§ 100** (`LST40003506`): Verordnungen sind „spätestens jedoch einen Monat nach Kundmachung“ vorzulegen; die Aufsichtsbehörde
  hat gesetzwidrige aufzuheben; „Vor der Erlassung einer solchen Verordnung ist der Gemeinde Gelegenheit zur Äußerung zu geben.“
* **§ 100a** (`LST40003507`): Gesetzwidrige Beschlüsse „können, sofern sie der Aufsichtsbehörde zur Kenntnis gelangen, von dieser
  aufgehoben werden. Nach Ablauf von drei Jahren ab Beschlussfassung oder wenn der Beschluss bereits vollzogen ist und ein Dritter
  bereits gutgläubig Rechte erworben hat, ist eine Aufhebung nach dieser Gesetzesstelle nicht mehr zulässig.“
* **§ 101** (`LST40013428`): Rechtskräftige Bescheide nur aus den Gründen des § 68 Abs 3 und 4 AVG, in Dienstrechtsangelegenheiten
  auch bei bewusstem Verstoß gegen zwingende Vorschriften; „Nach Ablauf von drei Jahren kann ein in Abs. 1 genannter Bescheid nicht
  mehr behoben werden.“
* **§ 101b** (`LST40003510`): Ordnungsstrafen gegen Bürgermeister und Vorstandsmitglieder bei beharrlicher Pflichtverletzung,
  „nach vorheriger Androhung“, bis zu 750 Euro.
* **§ 102** (`LST40003513`): Amtsverlust wegen Gesetzesverletzung oder Nichtbefolgung einer Verordnung, „soweit ihnen Vorsatz oder
  grobe Fahrlässigkeit zur Last fällt“.
* **§ 103** (`LST40024960`): Auflösung, „Wenn Umstände die Annahme rechtfertigen, daß die Gemeinde aus Gründen, die sie selbst zu
  vertreten hat, zur ordnungsgemäßen Besorgung ihrer Aufgaben außerstande ist“; „Nach der Auflösung ist innerhalb von 6 Monaten
  die Neuwahl des Gemeinderates auszuschreiben.“
* **§ 97 Abs 2** (`LST40003502`): Die Aufsichtsbehörde hat „unter möglichster Schonung erworbener Rechte Dritter vorzugehen“; unter
  mehreren Mitteln ist „das jeweils gelindeste noch zum Ziel führende Mittel anzuwenden“.

## Annahme zum Anwendungsbereich

Alle Funktionen setzen eine Angelegenheit des eigenen Wirkungsbereichs aus dem Bereich der Landesvollziehung voraus
(staatliche Aufsicht über die Selbstverwaltung).

## Geltungsbeginn

§ 98a ab dem 3. Dezember 2019, §§ 100, 100a und 101b ab dem 1. Mai 2010, § 101 ab dem 1. Jänner 2014, § 103 ab dem
3. Dezember 2019; § 102 führt das RIS ab 1967, das Modell rechnet ihn wie § 103 erst ab dem 3. Dezember 2019. Die Funktionen nehmen den Tag der Maßnahme und geben für einen früheren Tag `none`. Ältere Fassungen sind
nicht gelesen.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, VfGH) zu `GdO Stmk 1967` §§ 98a, 100, 101, 103 und 105.

* **VfGH 4. Oktober 2000, V1/97** (`ECLI:AT:VFGH:2000:V1.1997`): Eine Aufhebungsverordnung der Landesregierung ohne
  Gelegenheit zur Äußerung nach § 100 Abs 2 ist gesetzwidrig (Leitsatz; die Fassung damals ist nicht gelesen).
* **VwGH 30. November 2023, Ro 2020/06/0005** (`ECLI:AT:VWGH:2023:RO2020060005.J02`): Rechtskräftige Bescheide können nur aus den
  Gründen des § 68 Abs 3 und 4 AVG behoben werden; die Rechtsprechung dazu ist maßgeblich. Die Gründe führt das Modell als
  Wertung `grundNachAvg68`.
* **VwGH 17. Mai 1995, 93/01/0670** (`ECLI:AT:VWGH:1995:1993010670.X05`): »Bereits die ANNAHME, daß die Gemeinde zu einer
  ordnungsgemäßen Besorgung ihrer Aufgaben außerstande ist, rechtfertigt die Aufsichtsbehörde zur Auflösung des Gemeinderates.«
  Der Umstand muss nicht nachgewiesen sein. Deshalb ist die Eingabe `annahmeGerechtfertigt`, nicht „außerstande“. Die Entscheidung
  erging zu einer früheren Fassung des § 103.
* **VwGH 17. Mai 1995, 93/01/0670** (`ECLI:AT:VWGH:1995:1993010670.X06`): »Die Auflösung des Gemeinderates gem § 103 Abs 1 Stmk
  GdO 1967 setzt voraus, daß die Voraussetzung für die Auflösung von der Gemeinde selbst zu vertreten ist.«
* §§ 98a und 105 ohne weitere verarbeitete Entscheidung.

* **VwGH 27. Juni 2006, 2006/06/0053** (`ECLI:AT:VWGH:2006:2006060053.X03`): Der Grundsatz der Schonung erworbener Rechte
  »statuiert vielmehr ein Gebot der Verhältnismäßigkeit des Eingriffes in erworbene Rechte«.

## Lesarten

* **Unschriftliche oder nicht so eingebrachte Beschwerde:** § 98a Abs 1 verlangt die schriftliche Einbringung bei der
  Aufsichtsbehörde und gilt für Beschwerden über die Amtsführung von Gemeindeorganen; Abs 3 nennt beides nicht als
  Ausschlussgrund; `offen`.
* **Sechs Monate „soll“ (§ 98a):** Die Funktion sagt nur, ob die Frist gewahrt ist, nichts über die Folge.
* **Verhältnismäßigkeit** ist eine Wertung der Aufsichtsbehörde (`verhaeltnismaessig`) bei der Aufhebung von Bescheiden und
  Beschlüssen und bei der Auflösung als Ermessensentscheidung, nicht dort, wo das Gesetz die Aufhebung oder Auflösung vorschreibt.

* **Drei Jahre, sechs Monate:** Endet die Frist an einem freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen`.
* **§ 101 Abs 1 zweiter Satz:** Die zusätzliche Behebung bei Dienstverhältnissen verlangt, dass das Organ den Verstoß kannte oder
  kennen musste.

## Befunde

* **Nach drei Jahren hebt § 100a keinen Beschluss mehr auf, der weder Bescheid noch Verordnung betrifft
  (`beschluss_nach_drei_jahren_nicht_nach_100a`);** in Niederösterreich
  nennt § 92 keine Frist. Die Ungültigkeit nach § 58a Stmk. GemO bleibt unberührt.
* **Bescheide nach drei Jahren gar nicht mehr (`bescheid_nach_drei_jahren_gesperrt`)**, auch bei Nichtigkeitsgründen.
* **Anonym oder pseudonym heißt nie weiter behandeln (`anonym_nie_stmk`).**

## Nicht modelliert

* § 58a (Ungültigkeit bestimmter Beschlüsse ohne Aufhebungsbescheid).
* § 101a (Ersatzvornahme).
* § 97 (Aufsichtsbehörde), § 98 (Auskunfts- und Prüfungsrecht), § 99 (Genehmigungsvorbehalte nach anderen Gesetzen; nach Abs 2 werden
  genehmigungsbedürftige Maßnahmen erst mit der Genehmigung rechtswirksam), § 101c
  (Verwaltungsstrafen), § 101d (Widmung der Geldstrafen), § 103 Abs 2, 3, 5 und 6 (Regierungskommissär), § 104 (Verfahren,
  AVG-Ausschluss), § 105 (Parteistellung). § 90 steht in `StmkGO/Haushalt.lean`.
-/

-- Modultabelle: §§ 98a, 100 bis 103 Stmk. GemO (Steiermark, Aufsicht) | `beschluss_nach_drei_jahren_nicht_nach_100a`, `bescheid_nach_drei_jahren_gesperrt`, `anonym_nie_stmk`

namespace AustrianLawLean.StmkGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 98a: Aufsichtsbeschwerden -/

/-- Die Angaben, von denen § 98a Abs 1 und 3 abhängen. -/
structure Beschwerde where
  schriftlich : Bool
  /-- Abs 1: bei der Aufsichtsbehörde eingebracht und über die Amtsführung von Gemeindeorganen. -/
  beiAufsichtUeberAmtsfuehrung : Bool
  anonymOderPseudonym : Bool
  vonDerselbenPersonErledigt : Bool
  offenbarMutwillig : Wertung := .offen
  genehmigungspflichtigeAngelegenheit : Bool
  verfahrenAnhaengig : Bool

/-- § 98a: Ist die Beschwerde weiter zu behandeln? Unschriftlich oder nicht bei der Aufsichtsbehörde über die Amtsführung:
`offen` (Abs 3 nennt das nicht). -/
def weiterBehandeln (b : Beschwerde) (stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag
    ((Wertung.ofBool (!b.anonymOderPseudonym && !b.vonDerselbenPersonErledigt && !b.genehmigungspflichtigeAngelegenheit &&
        !b.verfahrenAnhaengig)).und (b.offenbarMutwillig.nicht.und (if b.schriftlich && b.beiAufsichtUeberAmtsfuehrung then .ja else .offen)))

/-- Eine anonyme oder pseudonyme Beschwerde wird nie weiter behandelt. -/
theorem anonym_nie_stmk (b : Beschwerde) (h : b.anonymOderPseudonym = true) (s : Datum) : weiterBehandeln b s ≠ some .ja := by
  unfold weiterBehandeln seit
  rw [h]
  split
  · simp [Wertung.ofBool, Wertung.und]
  · simp

example : weiterBehandeln ⟨true, true, false, false, .nein, false, false⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    weiterBehandeln ⟨false, true, false, false, .nein, false, false⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    weiterBehandeln ⟨true, false, false, false, .nein, false, false⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    weiterBehandeln ⟨true, true, true, false, .nein, false, false⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, true, .nein, false, false⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, .nein, true, false⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, .nein, false, true⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, .ja, false, false⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, .nein, false, false⟩ ⟨2019, 12, 2⟩ = none := by decide +kernel

example : weiterBehandeln ⟨true, true, false, false, .nein, false, false⟩ ⟨2019, 12, 3⟩ = some .ja := by decide +kernel

/-- § 98a Abs 2 Z 2: Äußerung des beschwerdeführenden Gemeinderates binnen zwei Wochen ab Zustellung der Stellungnahme. -/
def aeusserungRechtzeitig (zustellung tag stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag (binnenTagen zustellung tag 14)

/-- § 98a Abs 1 Z 5: Ist innerhalb der sechs Monate erledigt worden? „Soll“: Ein `nein` ist keine Rechtswidrigkeit. -/
def erledigtInSollfrist (einlangen erledigung stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag (binnenMonaten einlangen erledigung 6)

example : aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    erledigtInSollfrist ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    erledigtInSollfrist ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ ⟨2027, 9, 2⟩ = some .nein := by decide +kernel

/-! ## §§ 100 und 100a: Verordnungen und Beschlüsse -/

/-- § 100 Abs 1: Ist die äußerste Grenze (ein Monat nach Kundmachung) gewahrt? Das Gebot „unverzüglich“ prüft das nicht. -/
def verordnungVorlageInMonatsfrist (kundmachung vorlage stichtag : Datum) : Option Wertung :=
  seit ⟨2010, 5, 1⟩ stichtag (binnenMonaten kundmachung vorlage 1)

example : verordnungVorlageInMonatsfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    verordnungVorlageInMonatsfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ ⟨2027, 4, 2⟩ = some .nein := by decide +kernel

/-- Wie die Verordnungsprüfung ausgeht. -/
inductive Verordnungsergebnis where
  | aufzuheben
  | erstAnhoeren
  | keineAufhebung
  | offen
  deriving DecidableEq, Repr

/-- § 100 Abs 2: Aufzuheben ist eine gesetzwidrige Verordnung, aber erst nach Gelegenheit zur Äußerung. -/
def verordnungsPruefung (gesetzwidrig : Wertung) (gelegenheitZurAeusserung : Bool) (stichtag : Datum) :
    Option Verordnungsergebnis :=
  seit ⟨2010, 5, 1⟩ stichtag
    (match gesetzwidrig with
     | .nein => .keineAufhebung
     | .ja => if gelegenheitZurAeusserung then .aufzuheben else .erstAnhoeren
     | .offen => .offen)

/-- Ohne Gelegenheit zur Äußerung nie (vgl. VfGH V1/97). -/
theorem ohne_gelegenheit_keine_aufhebung (w : Wertung) (s : Datum) : verordnungsPruefung w false s ≠ some .aufzuheben := by
  unfold verordnungsPruefung seit
  split <;> cases w <;> simp

example : verordnungsPruefung .ja true ⟨2026, 1, 1⟩ = some .aufzuheben ∧
    verordnungsPruefung .ja false ⟨2026, 1, 1⟩ = some .erstAnhoeren ∧
    verordnungsPruefung .nein true ⟨2026, 1, 1⟩ = some .keineAufhebung ∧
    verordnungsPruefung .offen true ⟨2026, 1, 1⟩ = some .offen ∧
    verordnungsPruefung .ja true ⟨2010, 4, 30⟩ = none := by decide +kernel

/-- § 100a Abs 1: Kann der Beschluss aufgehoben werden? Für Beschlüsse, die Bescheide oder Verordnungen zum Gegenstand haben
(`bescheidOderVerordnung`), gilt § 100a nicht: `offen` (dafür §§ 100 und 101). Sonst muss er muss der Behörde zur Kenntnis
gelangt sein und gegen Gesetz oder Verordnung verstoßen; weder die drei Jahre ab Beschlussfassung dürfen abgelaufen sein noch ein
gutgläubiger Erwerb aus dem vollzogenen Beschluss vorliegen.
`verhaeltnismaessig`: Schonung erworbener Rechte und gelindestes Mittel (§ 97 Abs 2) sind gewahrt. -/
def beschlussAufhebbar (bescheidOderVerordnung zurKenntnisGelangt : Bool) (verletzt : Wertung) (vollzogen dritterGutglaeubigErworben : Bool)
    (verhaeltnismaessig : Wertung) (beschlossen tag : Datum) : Option Wertung :=
  seit ⟨2010, 5, 1⟩ tag
    (if bescheidOderVerordnung then .offen
     else (Wertung.ofBool (zurKenntnisGelangt && !(vollzogen && dritterGutglaeubigErworben))).und
      (verletzt.und (verhaeltnismaessig.und (binnenMonaten beschlossen tag 36))))

/-- Nach den drei Jahren (und dem nächsten Werktag) ist die Aufhebung ausgeschlossen. -/
theorem beschluss_nach_drei_jahren_nicht_nach_100a (bv z v d : Bool) (w : Wertung) (b t : Datum)
    (h : binnenMonaten b t 36 = .nein) : beschlussAufhebbar bv z w v d .ja b t ≠ some .ja := by
  unfold beschlussAufhebbar seit
  rw [h]
  split
  · cases bv <;> cases z <;> cases v <;> cases d <;> cases w <;> simp [Wertung.ofBool, Wertung.und]
  · simp

example : beschlussAufhebbar false true .ja false false .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    beschlussAufhebbar false true .ja false false .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein ∧
    beschlussAufhebbar false false .ja false false .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    beschlussAufhebbar false true .ja true true .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    beschlussAufhebbar false true .ja true false .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    beschlussAufhebbar false true .offen false false .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .offen ∧
    beschlussAufhebbar false true .ja false false .ja ⟨2007, 1, 4⟩ ⟨2010, 4, 30⟩ = none := by decide +kernel

/-- Ein Verordnungsbeschluss läuft nicht in die drei Jahre des § 100a. -/
example : beschlussAufhebbar true true .ja false false .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .offen := by decide +kernel

example : beschlussAufhebbar false true .ja false false .ja ⟨2010, 1, 4⟩ ⟨2010, 5, 1⟩ = some .ja := by decide +kernel

/-! ## § 101: Rechtskräftige Bescheide -/

/-- § 101: Kann der rechtskräftige Bescheid (eigener Wirkungsbereich, Landesvollziehung) am Tag `tag` behoben werden? Gründe nach
§ 68 Abs 3 und 4 AVG, oder in Dienstrechtsangelegenheiten bewusster bzw. erkennbarer Verstoß gegen zwingende Vorschriften; nach
drei Jahren ab Zustellung oder Verkündung nie. `verhaeltnismaessig` wie bei `beschlussAufhebbar` (§ 97 Abs 2). -/
def bescheidBehebbar (rechtskraeftig dienstrechtsangelegenheit : Bool) (grundNachAvg68 organKannteOderMusste verhaeltnismaessig : Wertung)
    (zugestellt tag : Datum) : Option Wertung :=
  seit ⟨2014, 1, 1⟩ tag
    ((Wertung.ofBool rechtskraeftig).und
      ((grundNachAvg68.oder (if dienstrechtsangelegenheit then organKannteOderMusste else .nein)).und
        ((binnenMonaten zugestellt tag 36).und verhaeltnismaessig)))

/-- Nach drei Jahren ist kein Bescheid mehr zu beheben. -/
theorem bescheid_nach_drei_jahren_gesperrt (r d : Bool) (g o : Wertung) (z t : Datum) (h : binnenMonaten z t 36 = .nein) :
    bescheidBehebbar r d g o .ja z t ≠ some .ja := by
  unfold bescheidBehebbar seit
  rw [h]
  split
  · cases r <;> cases d <;> cases g <;> cases o <;> simp [Wertung.ofBool, Wertung.und, Wertung.oder]
  · simp

example : bescheidBehebbar true false .ja .nein .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    bescheidBehebbar true false .ja .ja .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein ∧
    bescheidBehebbar true true .nein .ja .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    bescheidBehebbar true false .nein .ja .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    bescheidBehebbar false true .ja .ja .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    bescheidBehebbar true false .ja .ja .ja ⟨2010, 1, 4⟩ ⟨2013, 12, 31⟩ = none := by decide +kernel

/-! ## §§ 101b und 102: Ordnungsstrafe und Amtsverlust -/

/-- § 101b: Ordnungsstrafe gegen Bürgermeister oder Vorstandsmitglied: beharrliche Verletzung der Amtspflichten, vorherige
Androhung, höchstens 750 Euro; als gelindestes Mittel (§ 97 Abs 2). -/
def ordnungsstrafeZulaessig (buergermeisterOderVorstand : Bool) (beharrlich : Wertung) (angedroht : Bool) (betragCent : Nat)
    (verhaeltnismaessig : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2010, 5, 1⟩ stichtag
    (if buergermeisterOderVorstand && angedroht && betragCent ≤ 75000 then beharrlich.und verhaeltnismaessig else .nein)

/-- Mehr als 750 Euro sind nie zulässig. -/
theorem nie_ueber_750_stmk (o a : Bool) (w : Wertung) (c : Nat) (h : 75000 < c) (v : Wertung) (s : Datum) :
    ordnungsstrafeZulaessig o w a c v s ≠ some .ja := by
  have hb : decide (c ≤ 75000) = false := by simp; omega
  unfold ordnungsstrafeZulaessig seit
  rw [hb]
  split <;> simp

example : ordnungsstrafeZulaessig true .ja true 75000 .ja ⟨2026, 1, 1⟩ = some .ja ∧
    ordnungsstrafeZulaessig true .ja true 75001 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig true .ja false 100 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig false .ja true 100 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig true .offen true 100 .ja ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- § 102: Kann die Aufsichtsbehörde den Amtsverlust aussprechen? Gesetzesverletzung oder Nichtbefolgung einer Verordnung, und
Vorsatz oder grobe Fahrlässigkeit, als gelindestes Mittel (§ 97 Abs 2). Die Mitgliedschaft im Gemeinderat bleibt. -/
def amtsverlustZulaessig (buergermeisterOderVorstand : Bool) (verletzungOderNichtbefolgung vorsatzOderGrob verhaeltnismaessig : Wertung)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag
    ((Wertung.ofBool buergermeisterOderVorstand).und (verletzungOderNichtbefolgung.und (vorsatzOderGrob.und verhaeltnismaessig)))

/-- Leichte Fahrlässigkeit genügt nicht. -/
theorem leichte_fahrlaessigkeit_genuegt_nicht (b : Bool) (v w : Wertung) (s : Datum) :
    amtsverlustZulaessig b v .nein w s ≠ some .ja := by
  unfold amtsverlustZulaessig seit
  split
  · cases b <;> cases v <;> cases w <;> simp [Wertung.ofBool, Wertung.und]
  · simp

example : amtsverlustZulaessig true .ja .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧
    amtsverlustZulaessig true .ja .nein .ja ⟨2026, 1, 1⟩ = some .nein ∧
    amtsverlustZulaessig false .ja .ja .ja ⟨2026, 1, 1⟩ = some .nein ∧
    amtsverlustZulaessig true .ja .offen .ja ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-! ## § 103: Auflösung des Gemeinderates -/

/-- § 103 Abs 1: Darf die Aufsichtsbehörde den Gemeinderat auflösen? Die Umstände rechtfertigen die Annahme, die Gemeinde sei
außerstande (kein Nachweis nötig, VwGH 93/01/0670), die Gründe hat die Gemeinde selbst zu vertreten, und die Auflösung ist das
gelindeste noch zum Ziel führende Mittel (§ 97 Abs 2). -/
def aufloesungZulaessig (annahmeGerechtfertigt vonGemeindeZuVertreten verhaeltnismaessig : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag (annahmeGerechtfertigt.und (vonGemeindeZuVertreten.und verhaeltnismaessig))

/-- Hat die Gemeinde die Gründe nicht zu vertreten, wird nicht aufgelöst. -/
theorem ohne_vertreten_keine_aufloesung (a : Wertung) (s : Datum) : aufloesungZulaessig a .nein .ja s ≠ some .ja := by
  unfold aufloesungZulaessig seit
  split
  · cases a <;> simp [Wertung.und]
  · simp

example : aufloesungZulaessig .ja .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧ aufloesungZulaessig .ja .nein .ja ⟨2026, 1, 1⟩ = some .nein ∧
    aufloesungZulaessig .offen .ja .ja ⟨2026, 1, 1⟩ = some .offen ∧ aufloesungZulaessig .ja .ja .ja ⟨2019, 12, 2⟩ = none := by decide +kernel

/-- § 103 Abs 4: Ausschreibung der Neuwahl innerhalb von sechs Monaten nach der Auflösung. -/
def neuwahlRechtzeitig (aufloesung ausschreibung stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag (binnenMonaten aufloesung ausschreibung 6)

example : neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ ⟨2027, 9, 2⟩ = some .nein := by decide +kernel

/-! ## § 97 Abs 2: Verhältnismäßigkeit -/

/-- Ist die Behebung unverhältnismäßig, unterbleibt sie, gleich welche Gründe vorliegen. -/
theorem unverhaeltnismaessig_nie_stmk (r d : Bool) (g o : Wertung) (z t : Datum) :
    bescheidBehebbar r d g o .nein z t ≠ some .ja := by
  unfold bescheidBehebbar seit
  split
  · have h : ∀ x : Wertung, x.und .nein = .nein := fun x => by cases x <;> rfl
    simp [h]
  · simp

example : bescheidBehebbar true true .ja .ja .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ ≠ some .ja :=
  unverhaeltnismaessig_nie_stmk true true .ja .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩

end AustrianLawLean.StmkGO.Aufsicht
