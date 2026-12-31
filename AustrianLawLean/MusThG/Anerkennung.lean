import AustrianLawLean.GesundheitsAnerkennung.Gemeinsam

/-!
# Anerkennung ausländischer Ausbildungen in der Musiktherapie (§§ 14, 14a, 14b, 14c, 14d, 14e Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`.
Dokumentnummern: § 14 (`NOR40261845`), § 14a (`NOR40261846`) (beide seit 1. 1. 2025), § 14b (`NOR40179914`), § 14c (`NOR40179915`),
§ 14d (`NOR40179916`) (seit 18. 1. 2016), § 14e (`NOR40261847`) (seit 1. 1. 2025).

Zitate (am 31. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 14 Abs 1a:** „Die Berufsanerkennung ist an die Bedingung der erfolgreichen Absolvierung eines höchstens dreijährigen
  Anpassungslehrgangs (§ 14b) oder einer Eignungsprüfung (§ 14c) zu knüpfen“.
* **§ 14 Abs 1a letzter Satz:** „Die Wahl zwischen dem Anpassungslehrgang und der Eignungsprüfung steht dem Antragsteller (der
  Antragstellerin) zu, sofern das Niveau der Ausbildung im Herkunftsstaat“ dem Artikel 11 Buchstabe c, d oder e entspricht.
* **§ 14 Abs 2a:** „Das Erfordernis der einjährigen Berufsausübung entfällt, sofern die Befähigungs- oder Ausbildungsnachweise eine
  reglementierte Ausbildung bestätigen.“
* **§ 14a Abs 6:** „Die Berechtigung zur Berufsausübung der Musiktherapie entsteht erst mit Eintragung in die
  Musiktherapeutenliste.“
* **§ 14d Abs 1:** „Ein Anpassungslehrgang oder eine Eignungsprüfung, der (die) mit „nicht bestanden“ beurteilt wird, darf
  höchstens zweimal wiederholt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Antrags (`antrag`) und antworten `none` vor dem Beginn der modellierten Fassung:
§§ 14, 14a und 14e ab 1. 1. 2025 (§ 39 Abs 6, BGBl. I Nr. 49/2024), §§ 14b bis 14d ab 18. 1. 2016 (§ 39 Abs 3, BGBl. I Nr. 9/2016).
Frühere Fassungen der §§ 14, 14a und 14e sind nicht modelliert. Eine Übergangsregel für am 1. Jänner 2025 anhängige
Anerkennungsverfahren wurde in § 39 nicht gefunden; maßgeblich ist hier der Tag des Antrags.

## Lesarten

* **Flucht.** Für Asylberechtigte, subsidiär Schutzberechtigte und Vertriebene gilt neben diesem Gesetz § 8 AuBG
  (`GesundheitsAnerkennung.mitAubg`): Können sie Unterlagen wegen der Flucht nicht vorlegen, ist die Unvollständigkeit nur `offen`.
* **Wahlrecht bei Niveau b.** Der Text gibt das Wahlrecht, „sofern“ das Niveau c, d oder e ist, und sagt nicht, wer bei
  Niveau b wählt: `nichtGeregelt`. Niveau a ist nach § 14 Abs 1 von der Berufsanerkennung ausgenommen.
* **Zeitraum der zehn Jahre (§ 14 Abs 2a).** `monateVollzeit` sind die in den vorhergehenden zehn Jahren ausgeübten Monate in
  Vollzeit oder gleichwertiger Teilzeit; wie Teilzeit umzurechnen ist, sagt der Text nicht.
* **Nachweise bei der Anerkennung.** § 14a nennt für die Nachweise keine Höchstalter; anders als § 10 Abs 9 MMHmG und § 18
  Abs 9 SanG. Das Modell prüft hier keines.

## Rechtsprechung

Eine RIS-Abfrage nach dem Gesetzestitel ‚Musiktherapiegesetz‘ (VwGH, Verwaltungsgerichte, VfGH; 29. Dezember 2026) ergab keinen Rechtssatz zu diesem
Gesetz; die ordentlichen Gerichte wurden nicht abgefragt. Ein Rechtsprechungssatz fehlt daher.

## Nicht modelliert

* Welche Unterschiede wesentlich sind (§ 14 Abs 1b) und ob die Verhältnismäßigkeit gewahrt ist (Abs 1c): Wertungen, Eingaben.
* @nicht-modelliert 20005868/p14/abs3: Bescheinigung für die Dienstleistung im Ausland (Ausstellungspflicht ohne Frist).
* @nicht-modelliert 20005868/p14a/abs2: elektronische Einbringung und beglaubigte Kopien.
* @nicht-modelliert 20005868/p14a/abs4: Verfahren über den einheitlichen Ansprechpartner.
* @nicht-modelliert 20005868/p14a/abs8: Amtshilfe.
* @nicht-modelliert 20005868/p14b/abs1/z2: Zusatzausbildung, sofern fachlich erforderlich.
* @nicht-modelliert 20005868/p14b/abs1/z3: Bewertung durch die Ausbildungseinrichtung.
* @nicht-modelliert 20005868/p14b/abs1/z4: Absolvierung im Dienstverhältnis ist möglich, nicht verlangt.
* @nicht-modelliert 20005868/p14b/abs2: schriftliche Zustimmung; `lehrgangZustimmungErfuellt` prüft nur, ob sie vorliegt.
* @nicht-modelliert 20005868/p14c/abs1: Begriff der Eignungsprüfung.
* @nicht-modelliert 20005868/p14c/abs2: Verzeichnis der Sachgebiete.
* @nicht-modelliert 20005868/p14d/abs2: Bestätigung mit Unterschrift und Stampiglie.
* @nicht-modelliert 20005868/p14/abs1b: Begriff des wesentlichen Unterschieds (Wertung, Eingabe).
* @nicht-modelliert 20005868/p14e/abs2: Verweis; die Funktionen dieses Moduls gelten auch für den partiellen Zugang.
* @nicht-modelliert 20005868/p14a/abs5/satz1: Recht, die Aussetzung zu beantragen.
* @nicht-modelliert 20005868/p14a/abs5/satz2: Fortsetzung auf Antrag.
* @nicht-modelliert 20005868/p14a/abs6/satz1: Nachweis der erfüllten Ausgleichsmaßnahme.
* @nicht-modelliert 20005868/p14a/abs6/satz2: Antrag auf Eintragung.
* § 14 Abs 2 (Personen ohne EWR-Staatsangehörigkeit sind gleichgestellt): keine Eingabe der Staatsangehörigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 14a bis 14e MusThG | `wahlrecht_nur_ab_niveau_c`, `nichtReglementiert_ohne_ausbildung`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

namespace AustrianLawLean.MusThG.Anerkennung

open AustrianLawLean.GesundheitsAnerkennung

/-- Beginn der Fassung der §§ 14, 14a und 14e (§ 39 Abs 6 MusThG, BGBl. I Nr. 49/2024). -/
def geltungsbeginn2025 : Datum := ⟨2025, 1, 1⟩

/-- Beginn der Fassung der §§ 14b bis 14d (§ 39 Abs 3 MusThG, BGBl. I Nr. 9/2016). -/
def geltungsbeginn2016 : Datum := ⟨2016, 1, 18⟩

/-- Niveau der Ausbildung nach Art 11 der Richtlinie 2005/36/EG. -/
inductive Niveau where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Wer zwischen Anpassungslehrgang und Eignungsprüfung wählt. -/
inductive Wahl where
  /-- Die Antragstellerin oder der Antragsteller wählt. -/
  | antragsteller
  /-- Der Text sagt nicht, wer wählt. -/
  | nichtGeregelt
  /-- Nachweise des Niveaus a fallen nach § 14 Abs 1 nicht unter die Berufsanerkennung. -/
  | keineAnerkennung
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 1a: Wer wählt bei vorgeschriebener Ausgleichsmaßnahme?
    @key 20005868/p14/abs1a -/
def wahlrecht (antrag : Datum) (n : Niveau) : Option Wahl :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (match n with
      | .a => .keineAnerkennung
      | .b => .nichtGeregelt
      | .c | .d | .e => .antragsteller)

/-- § 14 Abs 1: Anerkennbar ist ein von einer Behörde eines EWR-Staats oder der Schweiz ausgestellter Qualifikationsnachweis,
    oder ein nach Abs 1d gleichgestelltes Drittlanddiplom (`drittlandGleichgestellt`, siehe `drittlanddiplom`), nicht aber einer auf
    dem Niveau des Art 11 lit a der Richtlinie.
    @key 20005868/p14/abs1 -/
def anerkennbar (antrag : Datum) (vonEwrBehoerdeAusgestellt : Bool) (drittlandGleichgestellt : Wertung) (n : Niveau) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (Wertung.und (Wertung.oder (Wertung.ofBool vonEwrBehoerdeAusgestellt) drittlandGleichgestellt) (Wertung.ofBool (decide (n ≠ .a))))

example : anerkennbar ⟨2027, 1, 4⟩ true .nein .b = some .ja ∧ anerkennbar ⟨2027, 1, 4⟩ true .nein .a = some .nein ∧
    anerkennbar ⟨2027, 1, 4⟩ false .nein .e = some .nein ∧ anerkennbar ⟨2027, 1, 4⟩ false .ja .e = some .ja := by decide

/-- § 14 Abs 1a Z 1 und 2, Abs 1c: Ist eine Ausgleichsmaßnahme vorzuschreiben? Z 1: wesentlich andere Ausbildungsinhalte.
    Z 2: in Österreich reglementierte Tätigkeiten fehlen im Herkunftsstaat **und** die geforderte Ausbildung dazu ist
    wesentlich anders. Anerkannte Berufspraxis kann den Unterschied ganz ausgleichen (Abs 1c).
    @key 20005868/p14/abs1c -/
def ausgleichVorgeschrieben (antrag : Datum) (inhalteWesentlichAnders taetigkeitFehlt ausbildungDazuWesentlichAnders
    ganzAusgeglichen : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (ausgleichNoetig (Wertung.oder inhalteWesentlichAnders (Wertung.und taetigkeitFehlt ausbildungDazuWesentlichAnders))
      ganzAusgeglichen)

/-- § 14 Abs 1a: Ein vorgeschriebener Anpassungslehrgang darf höchstens drei Jahre dauern.
    @key 20005868/p14/abs1a/satz1 -/
def lehrgangZulaessigLang (antrag : Datum) (monate : Nat) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (lehrgangsDauerInGrenze monate)

/-- § 14 Abs 1d: Drittlanddiplom: Berechtigung in einem EWR-Staat oder der Schweiz und drei Jahre rechtmäßige Ausübung dort, über die dieser Staat
    eine Bescheinigung ausstellt (`monateBescheinigt`: die bescheinigten Monate).
    @key 20005868/p14/abs1d -/
def drittlanddiplom (antrag : Datum) (berechtigtDort : Wertung) (monateBescheinigt : Nat) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (drittlandGleichgestellt berechtigtDort monateBescheinigt)

/-- § 14 Abs 2a: Nachweis aus einem Staat, in dem der Beruf nicht reglementiert ist: ein Jahr Ausübung in Vollzeit (oder
    gleichwertiger Teilzeit) in den vorhergehenden zehn Jahren, außer der Nachweis bestätigt eine reglementierte Ausbildung.
    @key 20005868/p14/abs2a -/
def nichtReglementiertGenuegt (antrag : Datum) (reglementierteAusbildung : Bool) (monateVollzeit : Nat) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (reglementierteAusbildung || decide (12 ≤ monateVollzeit))

/-- Die sechs Nachweise des § 14a Abs 1. -/
structure Unterlagen where
  staatsangehoerigkeit : Bool
  qualifikation : Bool
  gesundheit : Bool
  vertrauenswuerdigkeit : Bool
  keineUntersagung : Bool
  wohnsitzOderZustellungsbevollmaechtigter : Bool

/-- § 14a Abs 1: Ändern sich während des Verfahrens Wohnsitz oder Zustellungsbevollmächtigter (`geaendert`), ist die Behörde umgehend zu
    benachrichtigen. `true`: es ist zu melden.
    @key 20005868/p14a/abs1/s1/satz2 -/
def aenderungMelden (antrag : Datum) (geaendert : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag geaendert

/-- § 14a Abs 1: Alle sechs Nachweise sind vorgelegt.
    Daneben gilt für Flüchtlinge § 8 AuBG (`GesundheitsAnerkennung.mitAubg`).
    @key 20005868/p14a/abs1
 -/
def unterlagenVollstaendig (antrag : Datum) (schutz : Schutz) (nichtBeibringbar : Wertung) (u : Unterlagen) :
    Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (mitAubg antrag schutz nichtBeibringbar
      (Wertung.ofBool (u.staatsangehoerigkeit && u.qualifikation && u.gesundheit && u.vertrauenswuerdigkeit && u.keineUntersagung &&
        u.wohnsitzOderZustellungsbevollmaechtigter)))

/-- § 14a Abs 3 Satz 1: Ist die Behörde am Tag `tag` noch in der Frist zur Empfangsbestätigung (ein Monat ab Eingang)?
    @key 20005868/p14a/abs3/satz1 -/
def empfangsbestaetigungOffen (eingang tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 eingang (bestaetigungsfrist eingang tag)

/-- § 14a Abs 3: Ist die Behörde am Tag `tag` noch in der Entscheidungsfrist (vier Monate ab den vollständigen Unterlagen)?
    Die Aufforderung zu beglaubigten Kopien verschiebt den Beginn nicht (Satz 3): `vollstaendig` ist davon unberührt.
    @key 20005868/p14a/abs3/satz2
    @key 20005868/p14a/abs3/satz3 -/
def entscheidungOffen (antrag vollstaendig tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (entscheidungsfrist vollstaendig tag)

/-- § 14a Abs 5: Aussetzung auf Antrag: neue Nachweise mit dem Fortsetzungsantrag nach mehr als sechs Monaten.
    @key 20005868/p14a/abs5/satz3
    @key 20005868/p14a/abs5/z1
    @key 20005868/p14a/abs5/z2 -/
def neueNachweiseNoetig (antrag aussetzungsantrag fortsetzungsantrag : Datum) : Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn2025 antrag (neueNachweise aussetzungsantrag fortsetzungsantrag)).join

/-- § 14a Abs 5 letzter Satz: Ist das Verfahren am Tag `tag` einzustellen (zwei Jahre ab dem Aussetzungsantrag)?
    @key 20005868/p14a/abs5/s1 -/
def verfahrenEinzustellen (antrag aussetzungsantrag tag : Datum) (fortsetzungsantrag : Option Datum) : Option Wertung :=
  (Berufsanerkennung.abFassung geltungsbeginn2025 antrag (einzustellen aussetzungsantrag tag fortsetzungsantrag)).join

/-- § 14a Abs 6: Berechtigt nach erfüllter Ausgleichsmaßnahme erst mit Eintragung (vorausgesetzt ist, dass eine Maßnahme oder Bedingung vorgeschrieben wurde) in die Musiktherapeutenliste.
    @key 20005868/p14a/abs6/satz3 -/
def berechtigtNachAusgleich (antrag : Datum) (eingetragen : Bool) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (berechtigtNachAuflage eingetragen)

/-- § 14a Abs 7: Ist die Meldung gefälschter Nachweise an die anderen Staaten am Tag `tag` noch binnen drei Tagen ab der
    rechtskräftigen Entscheidung des ordentlichen Gerichts?
    @key 20005868/p14a/abs7 -/
def meldungOffen (antrag rechtskraft tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag (meldefrist rechtskraft tag)

/-! ## Anpassungslehrgang und Eignungsprüfung (§§ 14b bis 14d) -/

/-- § 14b Abs 3: Die Ausbildungseinrichtung hat zuzustimmen, wenn die Leistungen die Kompetenzen vermitteln und die
    Anleitung fachlich und pädagogisch geeignet ist.
    @key 20005868/p14b/abs3 -/
def lehrgangZustimmungZuErteilen (antrag : Datum) (kompetenzenVermittelt anleitungGeeignet : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag (Wertung.und kompetenzenVermittelt anleitungGeeignet)

/-- § 14b Abs 2: Ist das Erfordernis der schriftlichen Zustimmung der Einrichtung erfüllt? Notwendig, nicht hinreichend. -/
def lehrgangZustimmungErfuellt (antrag : Datum) (zustimmung schriftlich : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag (zustimmung && schriftlich)

/-- § 14b Abs 1 Z 1 und Abs 5: Im Lehrgang nur unselbständig (mitverantwortlich) in Österreich unter der Verantwortung einer zur
    eigenverantwortlichen Ausübung berechtigten Person, an oder in Verbindung mit einer Ausbildungseinrichtung. Die Zusatzausbildung
    (Z 2) und die Bewertung (Z 3) sind nicht gerechnet, darum höchstens `offen`.
    @key 20005868/p14b/abs1/satz1
    @key 20005868/p14b/abs1/z1
    @key 20005868/p14b/abs5 -/
def lehrgangAusuebungZulaessig (antrag : Datum) (unselbstaendig inOesterreich unterEigenverantwortlich
    anOderMitEinrichtung : Bool) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag
    (Wertung.und (Wertung.ofBool (unselbstaendig && inOesterreich && unterEigenverantwortlich && anOderMitEinrichtung)) .offen)

/-- § 14b Abs 4 Satz 1: Nur Tätigkeiten in unmittelbarem Zusammenhang mit den zu erlernenden Kompetenzen (notwendig).
    @key 20005868/p14b/abs4 -/
def lehrgangTaetigkeit (antrag : Datum) (unmittelbarerZusammenhang : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag (Wertung.und unmittelbarerZusammenhang .offen)

/-- § 14b Abs 4 Satz 2: Aufzeichnungen führen, abzeichnen lassen und **nach Abschluss** des Lehrgangs vorlegen. Eine Folge
    für die Zulässigkeit der Tätigkeit nennt der Text nicht. -/
def lehrgangAufzeichnungenGenuegen (antrag : Datum) (abgeschlossen gefuehrt abgezeichnet vorgelegt : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag (gefuehrt && abgezeichnet && (!abgeschlossen || vorgelegt))

/-- § 14d Abs 1: Darf nach `fehlversuche` mit „nicht bestanden“ beurteilten Antritten nochmals angetreten werden
    (höchstens zwei Wiederholungen)?
    @key 20005868/p14d/abs1 -/
def nochEinAntritt (antrag : Datum) (fehlversuche : Nat) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2016 antrag (PsychThG.Anerkennung.nochEinAntritt fehlversuche)

/-! ## Partieller Zugang (§ 14e) -/

/-- § 14e Abs 1: Partieller Zugang nur zur **mitverantwortlichen** Berufsausübung, bei uneingeschränkter Qualifikation im
    Teilgebiet und allen drei Voraussetzungen.
    @key 20005868/p14e/abs1 -/
def partiellerZugangMitverantwortlich (antrag : Datum) (qualifiziertOhneEinschraenkung ganzeAusbildungNoetig trennbar
    keineZwingendenGruende : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (partiellerZugang qualifiziertOhneEinschraenkung ganzeAusbildungNoetig trennbar keineZwingendenGruende)

/-- § 14e Abs 3: Bezeichnung des Herkunftsstaats (gegebenenfalls zusätzlich die deutsche) und Information der Patienten und
    Dienstgeber über den Umfang.
    @key 20005868/p14e/abs3 -/
def partiellPflichtenErfuellt (antrag : Datum) (herkunftsbezeichnung deutscheErforderlich deutscheGefuehrt
    umfangInformiert : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn2025 antrag
    (herkunftsbezeichnung && (!deutscheErforderlich || deutscheGefuehrt) && umfangInformiert)

/-! ## Sätze -/

instance : Verfeinerbar Wahl := Verfeinerbar.flach Wahl.nichtGeregelt

/-- Das Wahlrecht gibt der Text erst ab Niveau c: Bei b sagt er nichts, bei a gibt es keine Berufsanerkennung. -/
theorem wahlrecht_nur_ab_niveau_c (antrag : Datum) (n : Niveau) (h : wahlrecht antrag n = some .antragsteller) :
    n = .c ∨ n = .d ∨ n = .e := by
  unfold wahlrecht Berufsanerkennung.abFassung at h
  cases n <;> split at h <;> simp at h ⊢

/-- Ohne reglementierte Ausbildung entscheidet allein, ob mindestens zwölf Monate ausgeübt wurden (ausgewiesen, entfaltet die
Definition). -/
theorem nichtReglementiert_ohne_ausbildung (antrag : Datum) (h : Datum.le geltungsbeginn2025 antrag = true) (m : Nat) :
    nichtReglementiertGenuegt antrag false m = some (decide (12 ≤ m)) := by
  simp [nichtReglementiertGenuegt, Berufsanerkennung.abFassung, h]

/-- Anders als bei der Musiktherapie geben § 18 Abs 5 SanG und § 10 Abs 5 MMHmG die
    Wahl ohne Niveauvoraussetzung (`SanG.Anerkennung.wahlrecht_immer`, `MMHmG.Anerkennung`). -/
example : wahlrecht ⟨2025, 1, 1⟩ .c = some .antragsteller ∧ wahlrecht ⟨2025, 1, 1⟩ .b = some .nichtGeregelt ∧
    wahlrecht ⟨2025, 1, 1⟩ .a = some .keineAnerkennung ∧ wahlrecht ⟨2024, 12, 31⟩ .c = none := by decide

example : ausgleichVorgeschrieben ⟨2027, 1, 4⟩ .nein .ja .ja .nein = some .ja ∧
    ausgleichVorgeschrieben ⟨2027, 1, 4⟩ .nein .ja .nein .nein = some .nein ∧
    ausgleichVorgeschrieben ⟨2027, 1, 4⟩ .ja .nein .nein .ja = some .nein ∧
    ausgleichVorgeschrieben ⟨2024, 12, 31⟩ .ja .nein .nein .nein = none := by decide

example : lehrgangZulaessigLang ⟨2027, 1, 4⟩ 36 = some true ∧ lehrgangZulaessigLang ⟨2027, 1, 4⟩ 37 = some false := by
  decide
example : drittlanddiplom ⟨2027, 1, 4⟩ .ja 36 = some .ja ∧ drittlanddiplom ⟨2027, 1, 4⟩ .ja 35 = some .nein := by decide
example : nichtReglementiertGenuegt ⟨2027, 1, 4⟩ false 12 = some true ∧
    nichtReglementiertGenuegt ⟨2027, 1, 4⟩ false 11 = some false ∧
    nichtReglementiertGenuegt ⟨2027, 1, 4⟩ true 0 = some true := by decide
example : nichtReglementiertGenuegt ⟨2027, 1, 4⟩ false 24 = some true :=
  nichtReglementiert_ohne_ausbildung ⟨2027, 1, 4⟩ (by decide) 24
example : wahlrecht ⟨2027, 1, 4⟩ .d = some .antragsteller → Niveau.d = .c ∨ Niveau.d = .d ∨ Niveau.d = .e :=
  wahlrecht_nur_ab_niveau_c ⟨2027, 1, 4⟩ .d
example : aenderungMelden ⟨2027, 1, 4⟩ true = some true ∧ aenderungMelden ⟨2027, 1, 4⟩ false = some false ∧
    aenderungMelden ⟨2024, 12, 31⟩ true = none := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .ja ⟨true, true, true, true, false, true⟩ = some .nein ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .subsidiaer .ja ⟨true, true, true, true, false, true⟩ = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .asylberechtigt .nein ⟨true, true, true, true, false, true⟩ = some .nein := by decide
example : empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein ∧
    empfangsbestaetigungOffen ⟨2024, 3, 1⟩ ⟨2024, 4, 1⟩ = none := by decide +kernel
example : entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = some .nein := by decide +kernel
example : neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = some false ∧
    neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = some true ∧
    neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = none := by decide +kernel
example : verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = some .nein ∧
    verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = some .ja := by decide +kernel
example : berechtigtNachAusgleich ⟨2027, 1, 4⟩ false = some .nein ∧ berechtigtNachAusgleich ⟨2027, 1, 4⟩ true = some .offen := by
  decide
example : meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 5⟩ = some .ja ∧
    meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel
example : lehrgangZustimmungZuErteilen ⟨2027, 1, 4⟩ .ja .ja = some .ja ∧
    lehrgangZustimmungZuErteilen ⟨2027, 1, 4⟩ .ja .nein = some .nein ∧
    lehrgangZustimmungErfuellt ⟨2027, 1, 4⟩ true false = some false ∧
    lehrgangZustimmungZuErteilen ⟨2016, 1, 17⟩ .ja .ja = none := by decide
example : lehrgangAusuebungZulaessig ⟨2027, 1, 4⟩ true true true true = some .offen ∧
    lehrgangAusuebungZulaessig ⟨2027, 1, 4⟩ true true false true = some .nein ∧
    lehrgangAusuebungZulaessig ⟨2027, 1, 4⟩ true false true true = some .nein := by decide
example : lehrgangTaetigkeit ⟨2027, 1, 4⟩ .nein = some .nein ∧ lehrgangTaetigkeit ⟨2027, 1, 4⟩ .ja = some .offen := by
  decide
example : lehrgangAufzeichnungenGenuegen ⟨2027, 1, 4⟩ false true true false = some true ∧
    lehrgangAufzeichnungenGenuegen ⟨2027, 1, 4⟩ true true true false = some false := by decide
example : nochEinAntritt ⟨2027, 1, 4⟩ 2 = some true ∧ nochEinAntritt ⟨2027, 1, 4⟩ 3 = some false := by decide
example : partiellerZugangMitverantwortlich ⟨2027, 1, 4⟩ .ja .ja .ja .ja = some .ja ∧
    partiellerZugangMitverantwortlich ⟨2027, 1, 4⟩ .ja .ja .nein .ja = some .nein := by decide
example : partiellPflichtenErfuellt ⟨2027, 1, 4⟩ true true false true = some false ∧
    partiellPflichtenErfuellt ⟨2027, 1, 4⟩ true false false true = some true := by decide

example : unterlagenVollstaendig ⟨2024, 12, 31⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = none ∧
    unterlagenVollstaendig ⟨2025, 1, 1⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = some .ja := by decide

end AustrianLawLean.MusThG.Anerkennung
