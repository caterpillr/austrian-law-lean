import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Vorlage

/-!
# Energieausweis: zivilrechtliche Folgen der Vorlage und der Unterlassung (§§ 6, 7, 8 EAVG 2012)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012): § 6
(`NOR40138535`), § 7 (`NOR40138536`), § 8 (`NOR40138537`). Diese drei Bestimmungen sind seit der Stammfassung unverändert; eine
kundgemachte spätere Fassung gibt es nicht. Dazu § 902 Abs 2 ABGB (`NOR12018626`) für die Frist von drei Jahren.

Zitate:
* **§ 6 EAVG:** „Wird dem Käufer oder Bestandnehmer vor Abgabe seiner Vertragserklärung ein Energieausweis vorgelegt, so gelten
  die darin angegebenen Energiekennzahlen für das Gebäude unter Berücksichtigung der bei ihrer Ermittlung unvermeidlichen
  Bandbreiten als bedungene Eigenschaft im Sinn des § 922 Abs. 1 ABGB. Unbeschadet gewährleistungsrechtlicher Ansprüche aus
  dem Kauf- oder Bestandvertrag haftet der Ausweisersteller dem Käufer oder Bestandnehmer unmittelbar für die Richtigkeit des
  Energieausweises.“
* **§ 7 Abs 1 EAVG:** „Wird dem Käufer oder Bestandnehmer entgegen § 4 nicht bis spätestens zur Abgabe seiner Vertragserklärung
  ein Energieausweis vorgelegt, so gilt zumindest eine dem Alter und der Art des Gebäudes entsprechende
  Gesamtenergieeffizienz als vereinbart.“
* **§ 7 Abs 2 EAVG:** „Wird dem Käufer oder Bestandnehmer entgegen § 4 nach Vertragsabschluss trotz Aufforderung kein
  Energieausweis ausgehändigt, so kann er entweder sein Recht auf Ausweisaushändigung gerichtlich geltend machen oder selbst
  einen Energieausweis einholen und die ihm daraus entstandenen angemessenen Kosten binnen dreier Jahre nach Vertragsabschluss
  vom Verkäufer oder Bestandgeber ersetzt begehren.“
* **§ 8 EAVG:** „Vereinbarungen, die die Vorlage- und Aushändigungspflicht nach § 4, die Rechtsfolge der Ausweisvorlage nach § 6,
  die Rechtsfolge unterlassener Vorlage nach § 7 Abs. 1 einschließlich des sich daraus ergebenden Gewährleistungsanspruchs oder
  die Rechtsfolge unterlassener Aushändigung nach § 7 Abs. 2 ausschließen oder einschränken, sind unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §6"`, `"EAVG 2012 §7"`, `"EAVG 2012 §8"` (Justiz und Verwaltungsgerichtshof), `"EAVG §7"`,
`"EAVG 2006 §7"`: je 0 Treffer. Keine Entscheidung zu den Rechtsfolgen; die Auslegung bleibt am Wortlaut.

## Befunde

* **Ein zu alter Ausweis ist ein Grenzfall, den das Gesetz nicht auflöst
  (`veralteter_ausweis_offen`):** § 6 knüpft an die Vorlage „eines Energieausweises“ (ohne Altersgrenze), § 7 Abs 1 an die
  Unterlassung der Vorlage „entgegen § 4“ (der einen höchstens zehn Jahre alten Ausweis verlangt). Wer vor der Erklärung einen
  mehr als zehn Jahre alten oder inhaltlich nicht genügenden Ausweis vorlegt, löst nach dem Wortlaut möglicherweise beide
  Rechtsfolgen aus; das Modell gibt `offen` (`Vorlagefolge.offenZuAlterOderUngenuegenderAusweis`).
* **Am Tag der Vertragserklärung klafft eine Lücke (`am_selben_tag_offen`):** § 6 verlangt die Vorlage „vor Abgabe“, § 7 Abs 1
  gilt nur, wenn nicht „bis spätestens zur Abgabe“ vorgelegt wurde. Wer am Tag der Erklärung vorlegt, erfüllt nach dem Wortlaut
  keine der beiden Voraussetzungen, wenn die Uhrzeit nicht bekannt ist: `offen`.
* **Wer nichts oder zu spät vorlegt, bekommt die Folge des § 7 Abs 1 (`keine_vorlage_abs_1`):** Eine dem Alter und der Art des
  Gebäudes entsprechende Gesamtenergieeffizienz gilt „zumindest“ als vereinbart.
* **Die Bandbreite entscheidet, ob ein Mangel vorliegt (`abweichung_beispiele`, `mangel_erst_ueber_bandbreite`):** Ein tatsächlich
  schlechterer Wert als der angegebene ist erst dann ein Abweichen von der bedungenen Eigenschaft, wenn er über die „unvermeidlichen
  Bandbreiten“ hinausgeht. Die Bandbreite steht nicht im Gesetz (Parameter).
* **Die Kosten des Ersatzausweises sind gedeckelt und fristgebunden (`kostenersatz_hoechstens_angemessen`,
  `kostenersatz_beispiele`):** Das Modell ersetzt die entstandenen Kosten höchstens in angemessener Höhe; das Begehren muss binnen dreier
  Jahre nach Vertragsabschluss erfolgen (der Tag des Abschlusses nicht mitgezählt: § 902 Abs 2 ABGB), ein Begehren am dritten
  Jahrestag ist rechtzeitig, einen Tag danach nicht.
* **§ 8 schützt vier Dinge, nicht alles (`abrede_beispiele`, `erweiterung_nie_unwirksam`):** Unwirksam sind Vereinbarungen, die die
  Pflicht nach § 4, die Folge der Vorlage nach § 6, die Folge nach § 7 Abs 1 oder die Folge nach § 7 Abs 2 ausschließen oder
  einschränken. Eine Vereinbarung, die den Schutz erweitert, ist nicht erfasst. Ob § 8 auch den zweiten Satz des § 6 (Haftung
  des Ausweiserstellers) schützt, sagt der Wortlaut („Rechtsfolge der Ausweisvorlage nach § 6“) nicht eindeutig; das Modell gibt
  `offen`.

**Annahmen:** Wurde der Ausweis nach dem Fristende, aber vor dem Begehren doch noch ausgehändigt, gibt das Modell keinen Anspruch
(`keinAnspruchInzwischenAusgehaendigt`): Lesart des Wortlauts „kein Energieausweis ausgehändigt“, das Gesetz sagt es nicht ausdrücklich.
Die „angemessenen Kosten“ des § 7 Abs 2 sind ein Parameter; als Ersatz gilt der niedrigere Betrag von entstandenen
und angemessenen Kosten. Das Begehren am dritten Jahrestag des Vertragsabschlusses ist noch rechtzeitig (§ 902 Abs 2 ABGB: Das
Ende der Jahresfrist fällt auf den Tag mit derselben Zahl; fehlt er, auf den Monatsletzten); die Verschiebung nach § 903 Satz 3
ABGB bei einem Fristende am Sonntag oder Feiertag ist hier nicht modelliert. Die Bandbreite und die Kennzahlen sind
nichtnegative ganze Zahlen in derselben Einheit; geringere Bedarfswerte gelten als besser.

## Nicht modelliert

* Die Gewährleistungsfolgen der bedungenen Eigenschaft (§ 922 ABGB, §§ 923 ff ABGB: Verbesserung, Preisminderung, Wandlung) und
  die unmittelbare Haftung des Ausweisherstellers (§ 6 Satz 2); der Anspruch auf Aushändigung im Prozess (§ 7 Abs 2 Fall 1).
* Die Höhe der „angemessenen Kosten“ und ihre Berechnung; Zinsen.
* Ob die Aufforderung „trotz Aufforderung“ in einer bestimmten Form oder zu einer bestimmten Zeit erfolgt sein muss.
* Die Gesamtenergieeffizienz, die dem Alter und der Art des Gebäudes entspricht (Wertung; der Wert hängt vom Gebäude ab).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Rechtsfolge

open Grundlagen
open Uebergang
open Vorlage

/-! ## Folge der Vorlage (§ 6, § 7 Abs 1) -/

/-- Die zivilrechtliche Folge der Vorlage (oder ihrer Unterlassung) für die Beschaffenheit des Gebäudes. -/
inductive Vorlagefolge where
  /-- § 6 Satz 1: Die angegebenen Energiekennzahlen gelten (unter Berücksichtigung der Bandbreiten) als bedungene
      Eigenschaft. -/
  | kennzahlenAlsBedungeneEigenschaft
  /-- § 7 Abs 1: Zumindest eine dem Alter und der Art des Gebäudes entsprechende Gesamtenergieeffizienz gilt als vereinbart. -/
  | gesamtenergieeffizienzNachAlterUndArt
  /-- Vorlage am Tag der Vertragserklärung: § 6 („vor Abgabe“) und § 7 Abs 1 („nicht bis spätestens zur Abgabe“) treffen nach
      dem Wortlaut beide nicht zu, wenn die Uhrzeit fehlt. -/
  | offenAmTagDerErklaerung
  /-- Vorgelegt vor der Erklärung, aber der Ausweis ist älter als zehn Jahre oder bezieht sich auf einen Gegenstand, der
      nach § 4 nicht genügt: § 6 („ein Energieausweis“) und § 7 Abs 1 („entgegen § 4“) sind beide denkbar. -/
  | offenZuAlterOderUngenuegenderAusweis
  deriving DecidableEq, Repr

/-- Die Folge der Vorlage (§ 6, § 7 Abs 1 EAVG) für den `gegenstand` bei Vertragserklärung am Tag `erklaerung`. -/
def vorlagefolge (g : Gegenstand) (erklaerung : Datum) : Option Vorgelegt → Vorlagefolge
  | none => .gesamtenergieeffizienzNachAlterUndArt
  | some v =>
    if Datum.lt erklaerung v.am then .gesamtenergieeffizienzNachAlterUndArt
    else if v.am = erklaerung then .offenAmTagDerErklaerung
    else if hoechstensZehnJahreAlt v.ausweis.ausgestellt v.am &&
            bezugGenuegt g v.ausweis.bezug v.ausweis.aehnlichkeitBestaetigt
         then .kennzahlenAlsBedungeneEigenschaft
    else .offenZuAlterOderUngenuegenderAusweis

/-- Befund: Wer nichts vorlegt, bekommt die Folge des § 7 Abs 1. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem keine_vorlage_abs_1 (g : Gegenstand) (erklaerung : Datum) :
    vorlagefolge g erklaerung none = .gesamtenergieeffizienzNachAlterUndArt := rfl

/-- Befund (Lücke): Am Tag der Vertragserklärung gibt das Modell weder die Folge des § 6 noch die des § 7 Abs 1,
    sondern `offen`, sofern nicht ohnehin nach der Erklärung vorgelegt wurde. -/
theorem am_selben_tag_offen (g : Gegenstand) (erklaerung : Datum) (a : Ausweis) :
    vorlagefolge g erklaerung (some ⟨a, erklaerung⟩) = .offenAmTagDerErklaerung := by
  simp [vorlagefolge, Datum.lt]

/-- Befund: Ein vor der Erklärung vorgelegter, mehr als zehn Jahre alter Ausweis ergibt `offen`, kein
    stilles `kennzahlenAlsBedungeneEigenschaft`. -/
theorem veralteter_ausweis_offen :
    vorlagefolge .nutzungsobjekt ⟨2026, 10, 20⟩
      (some ⟨{ ausgestellt := ⟨2016, 3, 15⟩, herkunft := .rl2010 }, ⟨2026, 10, 10⟩⟩)
      = .offenZuAlterOderUngenuegenderAusweis ∧
    vorlagefolge .nutzungsobjekt ⟨2026, 10, 20⟩
      (some ⟨{ ausgestellt := ⟨2020, 5, 4⟩, herkunft := .rl2010 }, ⟨2026, 10, 10⟩⟩)
      = .kennzahlenAlsBedungeneEigenschaft ∧
    vorlagefolge .nutzungsobjekt ⟨2026, 10, 20⟩
      (some ⟨{ ausgestellt := ⟨2020, 5, 4⟩, herkunft := .rl2010 }, ⟨2026, 10, 21⟩⟩)
      = .gesamtenergieeffizienzNachAlterUndArt := by
  decide

/-- Befund: Ein genügender, rechtzeitig vorgelegter Ausweis (Ergebnis `erfuellt` der Vorlageprüfung) führt immer zur Folge
    des § 6: Die Prüfungen `vorlageErgebnis` und `vorlagefolge` sind verträglich. -/
theorem erfuellt_gibt_kennzahlen (g : Gegenstand) (erklaerung : Datum) (v : Vorgelegt)
    (h : vorlageErgebnis g erklaerung (some v) = .erfuellt) :
    vorlagefolge g erklaerung (some v) = .kennzahlenAlsBedungeneEigenschaft := by
  obtain ⟨a, am⟩ := v
  by_cases h1 : hoechstensZehnJahreAlt a.ausgestellt am = true
  · by_cases h2 : Datum.lt erklaerung am = true
    · simp [vorlageErgebnis, maengel, h1, h2] at h
    · by_cases h3 : am = erklaerung
      · subst h3
        by_cases h4 : bezugGenuegt g a.bezug a.aehnlichkeitBestaetigt = true <;>
          simp [vorlageErgebnis, maengel, offenePunkte, h1, h2, h4] at h
      · by_cases h4 : bezugGenuegt g a.bezug a.aehnlichkeitBestaetigt = true
        · simp [vorlagefolge, h1, h2, h3, h4]
        · simp [vorlageErgebnis, maengel, h1, h2, h4] at h
  · have h1' : hoechstensZehnJahreAlt a.ausgestellt am = false := by simpa using h1
    simp [vorlageErgebnis, maengel, h1'] at h

/-! ## Abweichung der Kennzahlen (§ 6 Satz 1) -/

/-- Wie der tatsächliche Wert zur angegebenen Kennzahl steht (§ 6: „unter Berücksichtigung der bei ihrer Ermittlung
    unvermeidlichen Bandbreiten“). Bedarfswerte: kleiner ist besser. -/
inductive Abweichung where
  /-- Der tatsächliche Wert liegt innerhalb der Bandbreite um den angegebenen Wert. -/
  | innerhalbBandbreite
  /-- Der tatsächliche Wert ist schlechter (höher) als angegeben plus Bandbreite: Abweichen von der bedungenen Eigenschaft. -/
  | schlechterAlsBedungen
  /-- Der tatsächliche Wert ist besser (niedriger) als angegeben minus Bandbreite. -/
  | besserAlsBedungen
  deriving DecidableEq, Repr

/-- Abweichung des tatsächlichen Werts `tatsaechlich` vom angegebenen `angegeben` bei der Bandbreite `bandbreite`
    (alle in derselben Einheit, etwa Kilowattstunden je Quadratmeter und Jahr). Die Bandbreite ist ein Parameter. -/
def abweichung (angegeben tatsaechlich bandbreite : Nat) : Abweichung :=
  if angegeben + bandbreite < tatsaechlich then .schlechterAlsBedungen
  else if tatsaechlich + bandbreite < angegeben then .besserAlsBedungen
  else .innerhalbBandbreite

/-- Befund: Ein Mangel (`schlechterAlsBedungen`) liegt erst vor, wenn der tatsächliche Wert die angegebene Kennzahl um mehr als
    die Bandbreite übersteigt. -/
theorem mangel_erst_ueber_bandbreite (angegeben tatsaechlich bandbreite : Nat)
    (h : tatsaechlich ≤ angegeben + bandbreite) : abweichung angegeben tatsaechlich bandbreite ≠ .schlechterAlsBedungen := by
  unfold abweichung
  have : ¬ angegeben + bandbreite < tatsaechlich := by omega
  simp [this]
  split <;> simp

/-- Nicht-Leerheit: Alle drei Ausgänge: Angegeben 90, Bandbreite 10: 100 gerade noch innerhalb, 101 schlechter, 79 besser,
    80 innerhalb. -/
theorem abweichung_beispiele :
    abweichung 90 100 10 = .innerhalbBandbreite ∧ abweichung 90 101 10 = .schlechterAlsBedungen ∧
    abweichung 90 79 10 = .besserAlsBedungen ∧ abweichung 90 80 10 = .innerhalbBandbreite := by
  decide

/-! ## Unterlassene Aushändigung (§ 7 Abs 2) -/

/-- Ergebnis der Prüfung des Kostenersatzanspruchs nach § 7 Abs 2 EAVG. -/
inductive Kostenersatz where
  /-- Die Aushändigung war nicht versäumt (rechtzeitig, oder die Frist läuft noch): kein „entgegen § 4“. -/
  | keinAnspruchAushaendigungNichtVersaeumt
  /-- Der Ausweis wurde inzwischen ausgehändigt: „kein Energieausweis ausgehändigt“ trifft nicht mehr zu. -/
  | keinAnspruchInzwischenAusgehaendigt
  /-- Es gab keine Aufforderung („trotz Aufforderung“). -/
  | keinAnspruchNichtAufgefordert
  /-- Das Begehren kam nach Ablauf der drei Jahre nach Vertragsabschluss. -/
  | keinAnspruchFristVersaeumt
  /-- Anspruch auf Ersatz in dieser Höhe in Cent. -/
  | anspruch (cent : Nat)
  deriving DecidableEq, Repr

/-- Letzter Tag, an dem das Begehren auf Kostenersatz gestellt werden kann: drei Jahre nach dem Vertragsabschluss
    (§ 7 Abs 2 EAVG, § 902 Abs 2 ABGB). -/
def ersatzfristEnde (abschluss : Datum) : Datum := Datum.plusJahre abschluss 3

/-- Anspruch des Käufers oder Bestandnehmers auf Ersatz der Kosten eines selbst eingeholten Energieausweises
    (§ 7 Abs 2 EAVG). `stand` ist der Stand der Aushändigung, nochNichtAusgehaendigt sagt, ob der Ausweis bis zum Begehren
    nicht nachträglich ausgehändigt wurde, entstandenCent die tatsächlichen, angemessenCent die angemessenen Kosten. -/
def kostenersatz (stand : Aushaendigungsstand) (nochNichtAusgehaendigt aufgefordert : Bool)
    (abschluss begehrt : Datum) (entstandenCent angemessenCent : Nat) : Kostenersatz :=
  if stand ≠ .versaeumt then .keinAnspruchAushaendigungNichtVersaeumt
  else if !nochNichtAusgehaendigt then .keinAnspruchInzwischenAusgehaendigt
  else if !aufgefordert then .keinAnspruchNichtAufgefordert
  else if Datum.lt (ersatzfristEnde abschluss) begehrt then .keinAnspruchFristVersaeumt
  else .anspruch (min entstandenCent angemessenCent)

/-- Befund: Der Ersatz übersteigt weder die entstandenen noch die angemessenen Kosten. -/
theorem kostenersatz_hoechstens_angemessen (stand : Aushaendigungsstand) (n a : Bool) (abschluss begehrt : Datum)
    (e k c : Nat) (h : kostenersatz stand n a abschluss begehrt e k = .anspruch c) : c ≤ e ∧ c ≤ k := by
  unfold kostenersatz at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · simp at h
        · have h' : min e k = c := by simpa using h
          omega

/-- Nicht-Leerheit: Alle Ausgänge (Vertrag am 27. Oktober 2026; Kosten 480 Euro entstanden, 420 Euro angemessen):
    Begehren am 3. Jahrestag rechtzeitig (Anspruch auf 420 Euro), einen Tag später verspätet; ohne Aufforderung kein Anspruch;
    Frist läuft noch; inzwischen ausgehändigt. -/
theorem kostenersatz_beispiele :
    kostenersatz .versaeumt true true ⟨2026, 10, 27⟩ ⟨2029, 10, 27⟩ 48000 42000 = .anspruch 42000 ∧
    kostenersatz .versaeumt true true ⟨2026, 10, 27⟩ ⟨2029, 10, 28⟩ 48000 42000 = .keinAnspruchFristVersaeumt ∧
    kostenersatz .versaeumt true false ⟨2026, 10, 27⟩ ⟨2027, 1, 10⟩ 48000 42000 = .keinAnspruchNichtAufgefordert ∧
    kostenersatz .fristLaeuft true true ⟨2026, 10, 27⟩ ⟨2026, 11, 3⟩ 48000 42000
      = .keinAnspruchAushaendigungNichtVersaeumt ∧
    kostenersatz .versaeumt false true ⟨2026, 10, 27⟩ ⟨2027, 1, 10⟩ 48000 42000
      = .keinAnspruchInzwischenAusgehaendigt ∧
    kostenersatz .versaeumt true true ⟨2026, 10, 27⟩ ⟨2027, 1, 10⟩ 30000 42000 = .anspruch 30000 := by
  decide

/-! ## Abweichende Vereinbarungen (§ 8) -/

/-- Wovon eine Vereinbarung abweicht (§ 8 EAVG). -/
inductive Abredegegenstand where
  /-- Die Vorlage- und Aushändigungspflicht nach § 4. -/
  | vorlageUndAushaendigung
  /-- Die Rechtsfolge der Ausweisvorlage nach § 6 (Satz 1: Kennzahlen als bedungene Eigenschaft). -/
  | rechtsfolgeVorlage
  /-- Die Rechtsfolge unterlassener Vorlage nach § 7 Abs 1 samt Gewährleistungsanspruch. -/
  | rechtsfolgeUnterlasseneVorlage
  /-- Die Rechtsfolge unterlassener Aushändigung nach § 7 Abs 2. -/
  | rechtsfolgeUnterlasseneAushaendigung
  /-- Die unmittelbare Haftung des Ausweisherstellers (§ 6 Satz 2): § 8 nennt sie nicht ausdrücklich. -/
  | haftungAusweisersteller
  /-- Die Angabepflicht in der Anzeige nach § 3: von § 8 nicht genannt. -/
  | anzeigepflicht
  /-- Etwas anderes (Kaufpreis, Übergabetermin und so weiter). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wie die Vereinbarung wirkt. -/
inductive Abredewirkung where
  /-- Sie schließt den Gegenstand aus. -/
  | ausschliessen
  /-- Sie schränkt den Gegenstand ein. -/
  | einschraenken
  /-- Sie erweitert den Schutz zugunsten des Käufers oder Bestandnehmers. -/
  | erweitern
  deriving DecidableEq, Repr

/-- Ob § 8 EAVG die Vereinbarung unwirksam macht. -/
inductive Wirksamkeit where
  /-- Unwirksam nach § 8. -/
  | unwirksam
  /-- Von § 8 nicht erfasst (sagt nichts über die Wirksamkeit nach anderen Vorschriften). -/
  | vonParagraph8NichtErfasst
  /-- Der Wortlaut entscheidet nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Wirkung des § 8 EAVG auf eine Vereinbarung über den Gegenstand: Ausschluss oder Einschränkung der in § 8 genannten
    Pflichten und Rechtsfolgen ist unwirksam; alles andere ist von § 8 nicht erfasst, die Haftung des Ausweisherstellers
    (§ 6 Satz 2) ist offen. -/
def abrede (g : Abredegegenstand) (w : Abredewirkung) : Wirksamkeit :=
  match w with
  | .erweitern => .vonParagraph8NichtErfasst
  | _ =>
    match g with
    | .vorlageUndAushaendigung => .unwirksam
    | .rechtsfolgeVorlage => .unwirksam
    | .rechtsfolgeUnterlasseneVorlage => .unwirksam
    | .rechtsfolgeUnterlasseneAushaendigung => .unwirksam
    | .haftungAusweisersteller => .offen
    | .anzeigepflicht => .vonParagraph8NichtErfasst
    | .sonstiges => .vonParagraph8NichtErfasst

/-- Befund: Eine Erweiterung des Schutzes macht § 8 nie unwirksam. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem erweiterung_nie_unwirksam (g : Abredegegenstand) : abrede g .erweitern ≠ .unwirksam := by
  simp [abrede]

/-- Nicht-Leerheit: Alle Ausgänge: Ausschluss der Vorlagepflicht und Einschränkung der Folge unterlassener Aushändigung
    unwirksam; Erweiterung, Preisabrede und Abrede über die Anzeigepflicht nicht erfasst; Haftung des Ausweisherstellers
    offen. -/
theorem abrede_beispiele :
    abrede .vorlageUndAushaendigung .ausschliessen = .unwirksam ∧
    abrede .rechtsfolgeUnterlasseneAushaendigung .einschraenken = .unwirksam ∧
    abrede .rechtsfolgeVorlage .einschraenken = .unwirksam ∧
    abrede .rechtsfolgeUnterlasseneVorlage .ausschliessen = .unwirksam ∧
    abrede .vorlageUndAushaendigung .erweitern = .vonParagraph8NichtErfasst ∧
    abrede .sonstiges .ausschliessen = .vonParagraph8NichtErfasst ∧
    abrede .anzeigepflicht .ausschliessen = .vonParagraph8NichtErfasst ∧
    abrede .haftungAusweisersteller .ausschliessen = .offen := by
  decide

end AustrianLawLean.EAVG.Rechtsfolge
