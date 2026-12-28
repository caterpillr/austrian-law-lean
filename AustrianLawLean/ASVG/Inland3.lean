import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Geltungsbereich, Beschäftigung im Inland, Zweige der Pensionsversicherung (§§ 1 bis 3b, 13 bis 15 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 1 (`NOR12093434`), § 2
(`NOR40211009`), § 2a (`NOR40059923`), § 3 (`NOR40211010`), § 3a (`NOR12093437`), § 3b (`NOR40229980`), § 13 (`NOR40182319`), § 14 (`NOR40211017`), § 15 (`NOR40264329`).

**Vorrang des Unionsrechts und der Abkommen:** Im Verhältnis zu EU-Staaten, EWR-Staaten und der Schweiz bestimmt die
Verordnung (EG) Nr. 883/2004 (Art 11 bis 13, Entsendung 24 Monate), welches Recht gilt; mit anderen Staaten gehen
Abkommen über soziale Sicherheit vor. Dafür gibt es die Eingabe `auslandsRegelung`: Ist sie gesetzt, antwortet das
Modell `offen`. § 3 gilt also nur, wenn keine solche Regelung greift.

Zitate:
* **§ 1 ASVG:** „Dieses Bundesgesetz regelt die Allgemeine Sozialversicherung im Inland beschäftigter Personen
  einschließlich der den Dienstnehmern nach Maßgabe dieses Bundesgesetzes gleichgestellten selbständig Erwerbstätigen
  und die Krankenversicherung der Rentner aus der Allgemeinen Sozialversicherung.“
* **§ 3 Abs 1 ASVG:** „Als im Inland beschäftigt gelten unselbständig Erwerbstätige, deren Beschäftigungsort (Abs. 4) im
  Inland gelegen ist, selbständig Erwerbstätige, wenn der Sitz ihres Betriebes im Inland gelegen ist.“
* **§ 3 Abs 2 lit d ASVG:** „Dienstnehmer, deren Dienstgeber den Sitz in Österreich haben und die ins Ausland entsendet
  werden, sofern ihre Beschäftigung im Ausland die Dauer von fünf Jahren nicht übersteigt;“
* **§ 3 Abs 3 Satz 2 ASVG:** „Die Dienstnehmer eines ausländischen Betriebes, der im Inland keine Betriebsstätte
  (Niederlassung, Geschäftsstelle, Niederlage) unterhält, gelten nur dann als im Inland beschäftigt, wenn sie ihre
  Beschäftigung (Tätigkeit) von einem im Inland gelegenen Wohnsitz aus ausüben und sie nicht auf Grund dieser
  Beschäftigung einem System der sozialen Sicherheit im Ausland unterliegen.“
* **§ 3 Abs 4 Satz 3 ASVG:** „Wird eine Beschäftigung ohne feste Arbeitsstätte ausgeübt, so gilt der Wohnsitz des/der
  Versicherten als Beschäftigungsort.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 20. 4. 2016, Ra 2016/08/0067 (ECLI:AT:VWGH:2016:RA2016080067.L01): »Voraussetzung dafür, dass eine Entsendung vorliegt, ist, dass von vornherein klar ist, dass die Beschäftigung im Ausland nur für eine bestimmte Zeit oder einen bestimmten, vorübergehenden Zweck gedacht ist und sie auf Rechnung und Gefahr des im Inland befindlichen Arbeitgebers verrichtet wird.« Im Modell: `vonVornhereinBefristet` und `aufRechnungDesDienstgebers`.
* VwGH 20. 4. 2016, Ra 2016/08/0067 (ECLI:AT:VWGH:2016:RA2016080067.L02): »Dass auf Grund mehrerer Entsendungen (in unterschiedliche Länder) die Gesamtdauer der Auslandsaufenthalte fünf Jahre überschreitet, steht einem ausreichenden Inlandsbezug nicht entgegen, solange zum Zeitpunkt der jeweiligen Vertragsabschlüsse ein gewöhnlicher Aufenthalt im Inland gegeben ist.« Die Dauer zählt also je Entsendung.
* OGH (ECLI:AT:OGH0002:2001:RS0114614), zum IESG: Eine befristete Beschäftigung eines österreichischen Arbeitnehmers ist auch ohne frühere Tätigkeit beim selben Arbeitgeber im Inland eine Entsendung nach § 3 Abs 2 lit d.
* OGH (ECLI:AT:OGH0002:1995:RS0085424): Im Ausland verwirklichte Tatbestände wirken nur, wenn zwischenstaatliche Verträge das vorsehen.

## Annahmen

* Antworten mit Stichtag (`imInland`) gelten ab dem 1. Jänner 2026, davor `offen`. `inlandsregel`, `entsendungImRahmen`,
  `beschaeftigungsortInland`, `apgVorrang`, `asvgGilt`, `zweigBeschaeftigung` und `zweigOhneBeschaeftigung` haben keinen
  Stichtag: Sie beschreiben nur die modellierte Fassung.
* Die Verlängerung der Fünfjahresfrist durch das Ministerium (lit d zweiter Halbsatz) ist eine Eingabe
  (`verlaengertBis`); ohne sie bleibt es bei fünf Jahren.
* Der Betriebssitz, die Arbeitsstätte und die Wohnsitze sind Tatfragen und Eingaben.
* Bei §§ 13 bis 15 gehen die Merkmale (knappschaftlicher Betrieb mit bergmännischen Arbeiten, Angestelltenmerkmal nach
  § 14 Abs 1 oder 3 und 4) als Eingaben ein.

## Nicht modelliert

@nicht-modelliert p3a/t1/satz1: Sprachregel ohne eigene Rechtsfolge
@nicht-modelliert p3a/t1/satz2: Sprachregel ohne eigene Rechtsfolge
@nicht-modelliert p3b/t1/satz1: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z1: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z2: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z3: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z4: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z5: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z6: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z7: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z8: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z9: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z10: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z11: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z11a: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p3b/z12: Liste umgesetzter Richtlinien, nur Rahmen
@nicht-modelliert p14/abs2/satz1: Verordnungsermächtigung
@nicht-modelliert p14/abs2/satz2: Zustimmung des Hauptausschusses zur Verordnung
@nicht-modelliert p14/abs3/satz2: Verordnung bestimmt die Personengruppen
@nicht-modelliert p15/abs2: Abgrenzung der knappschaftlichen Betriebe nach dem Berggesetz 1975, Tatfrage (Eingabe)
@nicht-modelliert p15/abs3/satz1: Gleichstellung von Betrieben, Tatfrage (Eingabe)
@nicht-modelliert p15/abs3/z1: Gleichstellung von Betrieben, Tatfrage (Eingabe)
@nicht-modelliert p15/abs3/z2: Gleichstellung von Betrieben, Tatfrage (Eingabe)
@nicht-modelliert p15/abs3/z3: Gleichstellung von Betrieben, Tatfrage (Eingabe)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 2a, 3, 3a, 3b, 13, 14, 15 ASVG | `asvg_auslaendischer_betrieb_zwei_bedingungen`, `asvg_entsendung_fuenf_jahre`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Inland3

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit)

/-- Die drei Versicherungen der Allgemeinen Sozialversicherung (§ 2 Abs 1 Satz 1).
    @key p2/abs1/satz1 -/
inductive Versicherung where
  | kranken
  | unfall
  | pension
  deriving DecidableEq, Repr

/-- Die Zweige der Pensionsversicherung (§ 2 Abs 1 Satz 2).
    @key p2/abs1/satz2 -/
inductive PensionsZweig where
  | arbeiter
  | angestellte
  | knappschaftlich
  deriving DecidableEq, Repr

/-- Die Sonderversicherungen (§ 2 Abs 2 Z 1 bis 12).
    @key p2/abs2/satz1, p2/abs2/z1, p2/abs2/z2, p2/abs2/z3, p2/abs2/z4, p2/abs2/z5, p2/abs2/z6, p2/abs2/z7
    @key p2/abs2/z8, p2/abs2/z9, p2/abs2/z10, p2/abs2/z11, p2/abs2/z12 -/
inductive Sonderversicherung where
  | oeffentlichBedienstete
  | bauern
  | gewerblicheSelbstaendige
  | arbeitslosenKranken
  | kriegshinterbliebene
  | heeresversorgungHinterbliebene
  | kriegsopferAusbildung
  | heeresversorgungAusbildung
  | sonderunterstuetzungMutterschutz
  | sonderunterstuetzungBetrieb
  | ueberbrueckungshilfe
  | arbeitsmarktBeihilfe
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Einleitung: Gilt eine Vorschrift des ASVG für eine Sonderversicherung? Ohne Sonderversicherung ja; sonst
    nur, soweit die Sondervorschriften oder das ASVG selbst es anordnen.
    @key p2/abs2/satz1 -/
def asvgGilt (sonder : Option Sonderversicherung) (angeordnet : Bool) : Bool :=
  match sonder with
  | none => true
  | some _ => angeordnet

/-- Für welche Teile des ASVG das APG vorgeht (§ 2a). -/
inductive ApgVorrang where
  | keiner
  | vierterTeil
  | vierterUndZehnterTeil
  deriving DecidableEq, Repr

/-- § 2a: Wer erstmals nach dem 31. Dezember 2004 pensionspflichtversichert ist, unterliegt dem Vierten Teil nur, soweit
    das APG nichts anderes bestimmt; wer nach dem 31. Dezember 1954 geboren ist und bis Ende 2004 mindestens einen
    Versicherungsmonat hat, ebenso dem Vierten und Zehnten Teil. Beides zugleich ist unmöglich (`none`).
    @key p2a/abs1, p2a/abs2 -/
def apgVorrang (geburt : Datum) (erstmalsPflichtNach2004 monatBis2004 : Bool) : Option ApgVorrang :=
  if erstmalsPflichtNach2004 && monatBis2004 then none
  else if erstmalsPflichtNach2004 then some .vierterTeil
  else if monatBis2004 && Datum.lt ⟨1954, 12, 31⟩ geburt then some .vierterUndZehnterTeil
  else some .keiner

/-- Wie die Beschäftigung ausgeübt wird (§ 3 Abs 4). Die Orte sagen, ob sie im Inland liegen. -/
inductive Taetigkeit where
  /-- Ausübung an einem Ort. -/
  | einOrt (inland : Bool)
  /-- Abwechselnd an verschiedenen Orten, aber von einer festen Arbeitsstätte aus. -/
  | wechselndVonStaette (staetteInland : Bool)
  /-- Ohne feste Arbeitsstätte: Wohnsitz der Person. -/
  | ohneStaette (wohnsitzInland : Bool)
  /-- Hausgehilfin oder Hausgehilfe, beim Dienstgeber wohnend: dessen (überwiegender) Wohnsitz. -/
  | hausgehilfeBeimDienstgeber (ueberwiegenderWohnsitzInland : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 4: Liegt der Beschäftigungsort im Inland?
    @key p3/abs4/satz1, p3/abs4/satz2, p3/abs4/satz3, p3/abs4/satz4, p3/abs4/satz5 -/
def beschaeftigungsortInland : Taetigkeit → Bool
  | .einOrt i => i
  | .wechselndVonStaette s => s
  | .ohneStaette w => w
  | .hausgehilfeBeimDienstgeber w => w

/-- Die Entsendung nach § 3 Abs 2 lit d. -/
structure Entsendung where
  dienstgeberSitzInland : Bool
  /-- Von vornherein nur für bestimmte Zeit oder vorübergehend (VwGH Ra 2016/08/0067). -/
  vonVornhereinBefristet : Bool
  aufRechnungDesDienstgebers : Bool
  /-- Erster Tag der Beschäftigung im Ausland. -/
  beginn : Datum
  /-- Letzter Tag der Beschäftigung im Ausland. -/
  ende : Datum
  /-- Letzter Tag einer vom Ministerium verlängerten Frist, `none` ohne Verlängerung. -/
  verlaengertBis : Option Datum
  /-- Gewöhnlicher Aufenthalt im Inland beim Vertragsabschluss (VwGH Ra 2016/08/0067). -/
  inlandsAufenthaltBeiVertrag : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 2 lit d: Die Beschäftigung im Ausland übersteigt fünf Jahre nicht (oder die verlängerte Frist).
    @key p3/abs2/litd -/
def entsendungImRahmen (e : Entsendung) : Bool :=
  decide (e.ende.lt (e.beginn.plusJahre 5)) ||
    (match e.verlaengertBis with | some v => e.ende.le v | none => false)

/-- Der Tatbestand, nach dem geprüft wird (§ 3 Abs 1 bis 3). -/
inductive Fall where
  /-- Unselbständig: Beschäftigungsort (Abs 1 mit Abs 4). -/
  | unselbstaendig (t : Taetigkeit)
  /-- Selbständig: Sitz des Betriebes (Abs 1). -/
  | selbstaendig (betriebssitzInland : Bool)
  /-- Fahrendes Personal internationaler Fluss- oder Seeschifffahrt (lit a). -/
  | schiffFlussSee (wohnsitzInland keinWohnsitzImAuslandUndWohntAufSchiff unternehmenSitzOderZweigInland : Bool)
  /-- Besatzung eines Seeschiffes (lit a zweiter Fall). -/
  | seeschiff (oesterreichischeStaatsangehoerigkeit oesterreichischeFlagge : Bool)
  /-- Eisenbahnpersonal auf Anschlussstrecken oder Grenzbahnhöfen (lit b). -/
  | eisenbahnAnschluss
  /-- Fliegendes Personal (lit c). -/
  | flugpersonal (wohnsitzInland unternehmenSitzInland : Bool)
  /-- Entsendung (lit d). -/
  | entsendet (e : Entsendung)
  /-- Nach § 4 Abs 1 Z 9 oder 11 Versicherte im Ausland (lit e). -/
  | entwicklungshilfeOderFreiwillige
  /-- Berufsvertretungsbehörde im Ausland oder deren Mitglieder (lit f). -/
  | berufsvertretung (vomEmpfangsstaatBefreit : Bool)
  /-- Ausschließlich für den Dienst im Ausland bestellte Reisende (Abs 3 Satz 1). -/
  | auslandsreisender (wohnsitzImAusland : Bool)
  /-- Vorübergehend im Inland in Begleitung eines Dienstgebers ohne Inlandswohnsitz (Abs 3 Satz 1). -/
  | begleitungDienstgeber
  /-- Dienstnehmer eines ausländischen Betriebes ohne inländische Betriebsstätte (Abs 3 Satz 2). -/
  | auslandsBetrieb (vomInlandsWohnsitzAus auslandsSystem : Bool)
  /-- Freier Dienstnehmer (§ 4 Abs 4) eines solchen Betriebes (Abs 3 Satz 4). -/
  | freierAuslandsBetrieb (vomInlandsWohnsitzAus vonInlandsArbeitsstaetteAus : Bool)
  /-- Überlassene Arbeitskraft nach § 16 AÜG bei einem inländischen Betrieb (Abs 3 Satz 3). -/
  | ueberlassenParagraf16
  deriving DecidableEq, Repr

/-- Die Regel des § 3 ohne Vorrangrecht und Stichtag.
    @key p3/abs1, p3/abs2/satz1, p3/abs2/lita, p3/abs2/litb, p3/abs2/litc, p3/abs2/lite, p3/abs2/litf
    @key p3/abs3/satz1, p3/abs3/satz2, p3/abs3/satz3, p3/abs3/satz4, p1/t1 -/
def inlandsregel : Fall → Bool
  | .unselbstaendig t => beschaeftigungsortInland t
  | .selbstaendig s => s
  | .schiffFlussSee w schiff sitz => (w || schiff) && sitz
  | .seeschiff staat flagge => staat && flagge
  | .eisenbahnAnschluss => true
  | .flugpersonal w s => w && s
  | .entsendet e =>
      e.dienstgeberSitzInland && e.vonVornhereinBefristet && e.aufRechnungDesDienstgebers && entsendungImRahmen e
  | .entwicklungshilfeOderFreiwillige => true
  | .berufsvertretung befreit => befreit
  | .auslandsreisender _ => false
  | .begleitungDienstgeber => false
  | .auslandsBetrieb vomWohnsitz auslandsSystem => vomWohnsitz && !auslandsSystem
  | .freierAuslandsBetrieb w a => w || a
  | .ueberlassenParagraf16 => true

/-- Gilt die Person am Tag `tag` als im Inland beschäftigt (§ 3 ASVG)? `offen` vor 2026 und wenn
    `auslandsRegelung`: Verordnung (EG) Nr. 883/2004 oder ein Abkommen geht vor. Ein Reisender mit Wohnsitz im Inland
    fällt nicht unter Abs 3 Satz 1 und ist nach den anderen Fällen zu prüfen (`offen`). Bei einer Entsendung sagt das
    Ergebnis nur für die Tage der Beschäftigung im Ausland etwas (sonst `offen`); ohne gewöhnlichen Aufenthalt im Inland
    beim Vertragsabschluss ist es statt `ja` offen (Rechtssatz zum Inlandsbezug bei mehreren Entsendungen).
    @key p3/abs1 -/
def imInland (tag : Datum) (auslandsRegelung : Bool) (f : Fall) : Wertung :=
  if auslandsRegelung then .offen
  else
    seit ⟨2026, 1, 1⟩ tag
      (match f with
       | .auslandsreisender false => .offen
       | .entsendet e =>
           if tag.lt e.beginn || e.ende.lt tag then .offen
           else if inlandsregel f && !e.inlandsAufenthaltBeiVertrag then .offen
           else .ofBool (inlandsregel f)
       | _ => .ofBool (inlandsregel f))

/-- Merkmale einer Beschäftigung für die Zuordnung zum Zweig (§§ 13 bis 15). -/
structure ZweigMerkmale where
  /-- § 15 Abs 1 oder 4: bergmännische Arbeiten im knappschaftlichen Betrieb oder die Arbeiten des Abs 4. -/
  knappschaftlich : Bool
  /-- § 14 Abs 1 Z 1: AngG, GutsAngG, Theaterarbeitsgesetz oder gleichzuhaltende Dienstleistungen. -/
  angestelltenrecht : Bool
  /-- Z 2 und Abs 4: Vertragsbedienstete in den dort genannten Entlohnungsschemata oder gleichartigen. -/
  vertragsbedienstetenSchema : Bool
  /-- Z 3: Lehr- oder Ausbildungsverhältnis, das auf eine Beschäftigung nach Z 1 oder Abs 3 vorbereitet. -/
  lehreAufAngestellte : Bool
  /-- Z 4, 6, 7, 9 bis 14: Entwicklungshelfer, Rehabilitation aus der Angestelltenversicherung, geistliche Amtsträger,
      Eignungsausbildung und Freiwilligendienste, Militärpersonen auf Zeit, ÖBB-Stichtag, Wissenschaftliche Mitarbeiter,
      Fremdsprachenassistenz, Pflegekarenzgeld. -/
  sonstigeZiffer : Bool
  /-- Abs 3: Arbeiter mit besonderer Fachausbildung in gehobener Verwendung. -/
  fachArbeiterGehoben : Bool
  deriving DecidableEq, Repr

/-- §§ 13 bis 15: Der Zweig für eine Beschäftigung.
    @key p13/t1/satz1, p14/abs1/satz1, p14/abs1/z1, p14/abs1/z2/satz1, p14/abs1/z2/satz2, p14/abs1/z3, p14/abs1/z4
    @key p14/abs1/z6, p14/abs1/z7, p14/abs1/z9, p14/abs1/z10, p14/abs1/z11, p14/abs1/z12, p14/abs1/z13
    @key p14/abs1/z14, p14/abs3/satz1, p14/abs4, p15/abs1, p15/abs4 -/
def zweigBeschaeftigung (m : ZweigMerkmale) : PensionsZweig :=
  if m.knappschaftlich then .knappschaftlich
  else if m.angestelltenrecht || m.vertragsbedienstetenSchema || m.lehreAufAngestellte || m.sonstigeZiffer ||
      m.fachArbeiterGehoben then .angestellte
  else .arbeiter

/-- Die Versicherten ohne Beschäftigung nach § 8 Abs 1 Z 2: die Gruppe, die §§ 13 Satz 2, 14 Abs 5 und 15 Abs 5 nennen. -/
inductive OhneBeschaeftigung where
  /-- lit a bis g und k (Arbeiter auch die Überbrückungsgeld-Bezieher nach Z 5). -/
  | litAbisGoderK
  /-- lit j: Pflegekarenzgeld (Angestellte nach § 14 Abs 1 Z 14, außer zuletzt knappschaftlich, § 15 Abs 5). -/
  | litJ
  deriving DecidableEq, Repr

/-- §§ 13 Satz 2, 14 Abs 1 Z 14 und Abs 5, 15 Abs 5: Der Zweig nach der letzten Pflichtversicherung; wer noch nie
    versichert war, gehört bei lit a bis g und k zu den Angestellten. Bei lit j (Pflegekarenzgeld) sind es die Angestellten,
    außer die Person war zuletzt knappschaftlich versichert.
    @key p13/t1/satz2, p14/abs1/z14, p14/abs5, p15/abs5 -/
def zweigOhneBeschaeftigung (g : OhneBeschaeftigung) (zuletzt : Option PensionsZweig) : PensionsZweig :=
  match g, zuletzt with
  | .litAbisGoderK, none => .angestellte
  | .litAbisGoderK, some z => z
  | .litJ, some .knappschaftlich => .knappschaftlich
  | .litJ, _ => .angestellte

/-- Befund: Ein knappschaftliches Merkmal geht vor. -/
theorem asvg_knappschaft_geht_vor (m : ZweigMerkmale) (h : m.knappschaftlich = true) :
    zweigBeschaeftigung m = .knappschaftlich := by
  simp [zweigBeschaeftigung, h]

/-- Befund: Ein Dienstnehmer eines ausländischen Betriebes ohne Betriebsstätte gilt nur als im Inland beschäftigt, wenn er
    vom Inlandswohnsitz aus arbeitet und keinem ausländischen System unterliegt. -/
theorem asvg_auslaendischer_betrieb_zwei_bedingungen (v a : Bool) (h : inlandsregel (.auslandsBetrieb v a) = true) :
    v = true ∧ a = false := by
  cases v <;> cases a <;> simp [inlandsregel] at h ⊢

/-- Befund (Frage ‚Nach Brasilien für drei Jahre‘): Fünf Jahre werden auf den Tag genau gerechnet; ein Tag mehr
    fällt nicht mehr unter lit d, außer das Ministerium verlängert. -/
theorem asvg_entsendung_fuenf_jahre :
    imInland ⟨2027, 3, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2031, 2, 28⟩, none, true⟩) = .ja ∧
    imInland ⟨2027, 3, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2031, 3, 1⟩, none, true⟩) = .nein ∧
    imInland ⟨2027, 3, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2031, 3, 1⟩, some ⟨2032, 1, 1⟩, true⟩) = .ja := by
  decide

/-- Befund: Außerhalb der Auslandsbeschäftigung und ohne gewöhnlichen Aufenthalt beim Vertragsabschluss gibt das Modell
    kein Ja. -/
example :
    imInland ⟨2030, 1, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, true⟩) = .offen ∧
    imInland ⟨2026, 2, 28⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, true⟩) = .offen ∧
    imInland ⟨2026, 3, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, true⟩) = .ja ∧
    imInland ⟨2027, 2, 28⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, true⟩) = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, false⟩) = .offen ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨true, false, true, ⟨2026, 3, 1⟩, ⟨2027, 2, 28⟩, none, false⟩) = .nein := by
  decide

/-- Befund: Mit Unionsrecht oder Abkommen antwortet § 3 nicht. -/
theorem asvg_auslandsregelung_offen (tag : Datum) (f : Fall) : imInland tag true f = .offen := by
  simp [imInland]

/-- Beispiele (Nicht-Leerheit) zu allen Fällen des § 3 und zu § 2 und § 2a. -/
example :
    imInland ⟨2026, 6, 1⟩ false (.unselbstaendig (.einOrt true)) = .ja ∧
    imInland ⟨2025, 12, 31⟩ false (.unselbstaendig (.einOrt true)) = .offen ∧
    imInland ⟨2026, 6, 1⟩ false (.unselbstaendig (.wechselndVonStaette false)) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.unselbstaendig (.ohneStaette true)) = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.unselbstaendig (.hausgehilfeBeimDienstgeber false)) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.selbstaendig false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.schiffFlussSee false true true) = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.schiffFlussSee true false false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.seeschiff true false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false .eisenbahnAnschluss = .ja := by
  decide

example :
    imInland ⟨2026, 6, 1⟩ false (.flugpersonal true false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.flugpersonal true true) = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨true, false, true, ⟨2026, 3, 1⟩, ⟨2026, 9, 1⟩, none, true⟩) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨false, true, true, ⟨2026, 3, 1⟩, ⟨2026, 9, 1⟩, none, true⟩) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨true, true, false, ⟨2026, 3, 1⟩, ⟨2026, 9, 1⟩, none, true⟩) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 9, 1⟩, ⟨2026, 3, 1⟩, none, true⟩) = .offen ∧
    imInland ⟨2026, 6, 1⟩ false .entwicklungshilfeOderFreiwillige = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.berufsvertretung false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.auslandsreisender true) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.auslandsreisender false) = .offen := by
  decide

example :
    imInland ⟨2026, 6, 1⟩ false .begleitungDienstgeber = .nein ∧
    imInland ⟨2026, 6, 1⟩ false (.freierAuslandsBetrieb false true) = .ja ∧
    imInland ⟨2026, 6, 1⟩ false (.freierAuslandsBetrieb false false) = .nein ∧
    imInland ⟨2026, 6, 1⟩ false .ueberlassenParagraf16 = .ja ∧
    asvgGilt none false = true ∧
    asvgGilt (some .bauern) false = false ∧
    asvgGilt (some .bauern) true = true ∧
    apgVorrang ⟨1990, 1, 1⟩ true false = some .vierterTeil ∧
    apgVorrang ⟨1960, 1, 1⟩ false true = some .vierterUndZehnterTeil ∧
    apgVorrang ⟨1954, 12, 31⟩ false true = some .keiner := by
  decide

example :
    apgVorrang ⟨1990, 1, 1⟩ true true = none ∧
    zweigBeschaeftigung ⟨false, false, false, false, false, false⟩ = .arbeiter ∧
    zweigBeschaeftigung ⟨false, true, false, false, false, false⟩ = .angestellte ∧
    zweigBeschaeftigung ⟨false, false, false, false, false, true⟩ = .angestellte ∧
    zweigOhneBeschaeftigung .litAbisGoderK none = .angestellte ∧
    zweigOhneBeschaeftigung .litAbisGoderK (some .arbeiter) = .arbeiter ∧
    zweigOhneBeschaeftigung .litJ (some .knappschaftlich) = .knappschaftlich ∧
    zweigOhneBeschaeftigung .litJ (some .arbeiter) = .angestellte ∧
    zweigOhneBeschaeftigung .litJ none = .angestellte := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    apgVorrang ⟨1955, 1, 1⟩ false true = some .vierterUndZehnterTeil ∧
    imInland ⟨2026, 1, 1⟩ false (.unselbstaendig (.einOrt true)) = .ja ∧
    zweigBeschaeftigung ⟨false, false, true, false, false, false⟩ = .angestellte ∧
    zweigBeschaeftigung ⟨false, false, false, true, false, false⟩ = .angestellte ∧
    zweigBeschaeftigung ⟨false, false, false, false, true, false⟩ = .angestellte := by
  decide

end AustrianLawLean.ASVG.Inland3
