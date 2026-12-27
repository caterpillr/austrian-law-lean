import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Gesperrte Orte: Platzverbot, Schutzzone, Waffenverbotszone, Besetzung (§§ 36, 36a, 36b, 37 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 36 (`NOR12063338`) in Kraft ab 1. Mai 1993, § 36a (`NOR40243229`) in Kraft ab 1. Jänner 2023,
§ 36b (`NOR40204855`) in Kraft ab 15. August 2018, § 37 (`NOR12063339`) in Kraft ab 1. Mai 1993.

* **Platzverbot:** Droht an einem Ort eine große Gefahr, muss die Behörde ihn sperren. Die Sperre gilt höchstens drei Monate. Ist die Gefahr schon da, muss sie räumen lassen; das gilt höchstens sechs Stunden.
* **Schutzzone:** Rund um Orte wie Schulen darf die Behörde eine Schutzzone einrichten, höchstens 150 Meter im Umkreis und höchstens sechs Monate lang. Verboten ist sie nur dem, dem es die Polizei sagt.
* **Waffenverbotszone:** An gefährlichen öffentlichen Orten darf die Behörde Waffen verbieten, höchstens drei Monate am Stück.
* **Besetzung:** Löst die Behörde eine Besetzung auf, müssen alle sofort gehen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 36, 36a, 36b und 37 SPG. Zu §§ 36a und 36b gab es keine Treffer, zu § 37 nur solche des VfGH.

* **VfGH V224/2025 ua** (Dokumentnummer `JFR_20260615_25V00224_01`), Schirennen in Gurgl: § 36 Abs 1 »dient nicht dazu, Veranstaltungen vor zu erwartenden bloßen Störungen durch Dritte« zu schützen, die keine allgemeine Gefahr sind. Viele Besucher und winterliche Verhältnisse genügen nicht. Ebenso VfGH V119/2024 (Dokumentnummer `JFR_20250625_24V00119_01`) zu einem Konzert in Ischgl.
* **VfGH V105/2014** (`ECLI:AT:VFGH:2015:V105.2014`): Ein Platzverbot trifft unterschiedslos jede Person. Sachliche Ausnahmen sind zulässig, etwa für Rettung und Anrainer. § 36 Abs 1 erlaubt nicht, »ein Platzverbot genau an dem Ort, an dem die (allenfalls zu schützende) Versammlung selbst stattfindet, zu verhängen«.
* **VfGH V1/2018** (`ECLI:AT:VFGH:2018:V1.2018`), Protestcamp an der Mur: § 37 gilt nur, »wenn jedenfalls keine Versammlung vorliegt«. Auch ein Camp, das Bauarbeiten blockiert, kann eine Versammlung sein.
* **VfGH V433/2020** (Dokumentnummer `JFR_20210309_20V00433_01`), Technische Universität Wien: Auch die Zusammenkunft im Festsaal war eine Versammlung. Die Verordnung nach § 37 war gesetzwidrig.

* **VwGH 96/01/0596** (Dokumentnummer `JWR_1996010596_20000629X01`): »Allein daraus, dass ein Sicherheitswacheorgan eine Aufforderung zum Verlassen einer Örtlichkeit ausspricht«, folgt noch keine Wegweisung. Der VwGH zieht dafür § 36 als Parallele heran.

## Befunde

* **Pfefferspray in der Waffenverbotszone** (`spg_waffenverbotszone`): Waffen darf dort nur mitführen, wer sie im Beruf oder auf Grund einer waffenrechtlichen Bewilligung trägt. Dass man eine Waffe sonst frei besitzen darf, hilft nicht.
* **Taschenmesser und Flaschen** (`spg_waffenverbotszone`): Verboten sind auch Gegenstände, die keine Waffen sind, aber nach den Umständen der Gewalt dienen sollen. Ein Messer für die Jause gehört nicht dazu.
* **Für Gegenstände, die keine Waffen sind, gilt die Ausnahme für Beruf und Bewilligung nicht** (`spg_waffenverbotszone`): § 36b Abs 1 Satz 2 nennt nur Waffen.
* **Schutzzone heißt nicht Sperrzone** (`spg_schutzzone_betreten`): Ohne Betretungsverbot darf jeder hinein. Das Verbot endet spätestens mit Ablauf des 30. Tages.
* **Räumung sechs Stunden, Platzverbot drei Monate** (`spg_sperren_dauer`). Fällt der Grund früher weg, muss die Behörde die Verordnung vorher aufheben (`spg_sperren_aufheben`).
* **Protestcamp oder Hörsaalbesetzung** (`spg_besetzung`): Ist die Aktion eine Versammlung, darf die Behörde sie nicht nach § 37 auflösen.
* **Konzert oder Schirennen** (`spg_platzverbot`): Große Veranstaltungen allein rechtfertigen kein Platzverbot. Es braucht Tatsachen, die für Straftaten mit großer Gefahr sprechen.

## Auslegung

* **Letzter Tag:** Die Verordnung tritt drei oder sechs Monate „nach ihrem Wirksamwerden“ außer Kraft. Am Tag, an dem die Frist abläuft, kommt es auf die Uhrzeit an; das Modell antwortet dort `offen`.
* **48 Stunden für die Überprüfung:** § 36a Abs 4 sagt nicht, ob sie ab der Anordnung oder ab der Mitteilung an die Behörde laufen. Das Modell sagt `ja`, wenn beide Lesarten eingehalten sind, `nein`, wenn keine eingehalten ist, und dazwischen `offen`.
* **Neue Verordnung:** Ob die Behörde sofort eine neue Verordnung mit gleichem Inhalt erlassen darf, sagt das Gesetz nicht ausdrücklich. Die Voraussetzungen müssen jedenfalls neu vorliegen.
* **Betretungsverbot in der Schutzzone:** Es bezieht sich auf die Zone. Endet sie früher, endet nach dem Modell auch das Verbot.
* **Verboten oder nicht:** Das Modell setzt voraus, dass die Verordnung gültig kundgemacht ist.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. §§ 36 und 37 gelten so seit 1. Mai 1993, § 36a seit 1. Jänner 2023, § 36b seit 15. August 2018.

## Nicht modelliert

* @nicht-modelliert p36/abs3/satz1, p36/abs3/satz2, p36/abs4/satz1, p36/abs4/satz2: Inhalt und Kundmachung der Verordnungen, auch mit Megaphon.
* @nicht-modelliert p36a/abs2/satz1, p36a/abs2/satz2, p36a/abs2/satz3: Inhalt und Kundmachung der Schutzzone.
* @nicht-modelliert p36b/abs2/satz1, p36b/abs2/satz2, p36b/abs2/satz3: Inhalt und Kundmachung der Waffenverbotszone.
* Die Strafen (§ 84 Abs 1 SPG); siehe `SPG.Verwaltungsstrafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 36a, 36b, 37 SPG | `spg_platzverbot`, `spg_sperren_dauer`, `spg_sperren_aufheben`, `spg_schutzzone`, `spg_schutzzone_betreten`, `spg_schutzzone_pruefung`, `spg_waffenverbotszone`, `spg_waffenverbotszone_durchsuchen`, `spg_besetzung`

namespace AustrianLawLean.SPG.Platzverbot

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Platzverbot und Räumung -/

/-- Was an einem bestimmten Ort droht oder schon besteht. -/
structure Gefahr where
  /-- Allgemeine Gefahr für Leben oder Gesundheit mehrerer Menschen. -/
  menschen : Wertung
  /-- Allgemeine Gefahr für Eigentum oder Umwelt in großem Ausmaß. -/
  eigentumUmwelt : Wertung
  deriving DecidableEq, Repr

/-- Wie nah die Gefahr ist. -/
inductive Stand where
  /-- Bestimmte Tatsachen sprechen dafür, dass sie entstehen wird. -/
  | wirdEntstehen
  | bestehtSchon
  /-- Eine bloße Vermutung ohne bestimmte Tatsachen. -/
  | blosseVermutung
  deriving DecidableEq, Repr

inductive Anordnung where
  /-- Betreten und Aufenthalt verbieten und mit Strafe bedrohen. -/
  | platzverbot
  /-- Verlassen anordnen, Betreten untersagen und die Polizei ermächtigen, jeden wegzuweisen. -/
  | raeumung
  deriving DecidableEq, Repr

/-- § 36 Abs 1 und 2: Was muss die Behörde mit Verordnung anordnen? Die Pflicht trifft die Behörde, sobald die Gefahr zutrifft.
    * @key p36/abs1
    * @key p36/abs2 -/
def mussAnordnen (g : Gefahr) (s : Stand) (a : Anordnung) : Wertung := match s, a with
  | .wirdEntstehen, .platzverbot | .bestehtSchon, .raeumung => oder g.menschen g.eigentumUmwelt
  | _, _ => nein

/-- Verordnungen, die einen Ort sperren. -/
inductive Verordnung where
  | platzverbot
  | raeumung
  | schutzzone
  | waffenverbotszone
  /-- Auflösung einer Besetzung (§ 37). -/
  | besetzung
  deriving DecidableEq, Repr

inductive Hoechstdauer where
  | monate (n : Nat)
  | stunden (n : Nat)
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 3, Abs 4 Satz 3, § 36a Abs 2 Satz 4, § 36b Abs 2 Satz 4, § 37 Abs 1 letzter Satz: Wie lange gilt die Verordnung höchstens? -/
def Verordnung.hoechstens : Verordnung → Hoechstdauer
  | .platzverbot | .waffenverbotszone => .monate 3
  | .schutzzone => .monate 6
  | .raeumung | .besetzung => .stunden 6

/-- Gilt eine Verordnung noch, die am Tag `wirksam` in Kraft getreten ist und nicht aufgehoben wurde? Bei einer Dauer in Stunden nennt der Tag allein die Antwort nicht. -/
def Verordnung.giltAm (v : Verordnung) (wirksam tag : Datum) : Wertung :=
  if lt tag wirksam then nein
  else match v.hoechstens with
    | .monate n => if lt tag (plusMonate wirksam n) then ja else if tag = plusMonate wirksam n then offen else nein
    | .stunden _ => if le tag (folgetag wirksam) then offen else nein

/-- Was an einem Tag mit der Verordnung ist. -/
inductive Geltung where
  | gilt
  /-- Die Behörde muss sie aufheben, weil der Grund weggefallen ist. Bis dahin steht sie noch in Kraft. -/
  | aufzuheben
  /-- Noch nicht oder nicht mehr in Kraft. -/
  | nichtInKraft
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 3, Abs 4 Satz 3, § 36a Abs 2 Satz 4, § 36b Abs 2 Satz 4, § 37 Abs 1 letzter Satz: Gilt die Verordnung an diesem Tag, und muss die Behörde sie aufheben? `grundBesteht`: Die Gefahr oder Gefährdung besteht noch oder ist weiter zu befürchten, bei § 37 der Grund der Auflösung.
    * @key p36/abs3/satz3
    * @key p36/abs4/satz3
    * @key p36a/abs2/satz4
    * @key p36b/abs2/satz4
    * @key p37/abs1/s1/satz2 -/
def Verordnung.geltung (v : Verordnung) (wirksam tag : Datum) (grundBesteht : Wertung) : Geltung := match v.giltAm wirksam tag, grundBesteht with
  | .nein, _ => .nichtInKraft
  | .ja, .ja => .gilt
  | .ja, .nein => .aufzuheben
  | _, _ => .offen

/-! ## Schutzzone -/

structure Schutzobjekt where
  /-- Überwiegend Minderjährige sind dort in besonderem Ausmaß von Straftaten nach dem Strafgesetzbuch, dem Verbotsgesetz oder dem Suchtmittelgesetz bedroht, auch wenn diese nicht unmittelbar gegen sie gerichtet sind. -/
  minderjaehrigeBedroht : Wertung
  /-- Umkreis der Zone in Metern. -/
  meter : Nat
  /-- Der Umkreis ist für einen wirksamen Schutz erforderlich. -/
  erforderlich : Wertung
  deriving DecidableEq, Repr

/-- § 36a Abs 1: Darf die Behörde die Schutzzone so festlegen? Sie kann es, muss aber nicht.
    * @key p36a/abs1/satz1
    * @key p36a/abs1/satz2 -/
def Schutzobjekt.zoneErlaubt (s : Schutzobjekt) : Wertung := und (ofBool (decide (s.meter ≤ 150))) (und s.minderjaehrigeBedroht s.erforderlich)

/-- § 36a Abs 3 Satz 1 und 3: Darf die Polizei einem Menschen das Betreten verbieten? `tatenAnzunehmen`: Bestimmte Tatsachen sprechen dafür, dass er in der Zone solche Straftaten begehen wird.
    `verhaeltnismaessig`: auch nach Berücksichtigung berechtigter Interessen, die er glaubhaft macht, etwa weil er dort wohnt oder arbeitet.
    * @key p36a/abs3/satz1
    * @key p36a/abs3/satz3 -/
def darfBetretenVerbieten (zoneGilt : Wertung) (tatenAnzunehmen verhaeltnismaessig : Wertung) : Wertung := und zoneGilt (und tatenAnzunehmen verhaeltnismaessig)

/-- Ein Betretungsverbot in der Schutzzone. -/
structure Betretungsverbot where
  anordnung : Datum
  /-- Dauer, die die Polizei bekannt gegeben hat, als letzter Tag. -/
  bekanntGegebenBis : Datum
  /-- Von der Behörde aufgehoben. -/
  aufgehoben : Bool
  deriving DecidableEq, Repr

/-- § 36a Abs 3 Satz 2, Abs 4 Satz 3: Letzter Tag des Verbots, spätestens der 30. Tag nach der Anordnung.
    * @key p36a/abs3/satz2
    * @key p36a/abs4/satz3 -/
def Betretungsverbot.letzterTag (b : Betretungsverbot) : Datum :=
  let grenze := plusTage b.anordnung 30
  if le b.bekanntGegebenBis grenze then b.bekanntGegebenBis else grenze

/-- § 36a: Darf dieser Mensch die Schutzzone an diesem Tag betreten? `none`: Ihm wurde nichts verboten. -/
def darfHinein (zoneGilt : Wertung) (verbot : Option Betretungsverbot) (tag : Datum) : Wertung := match verbot with
  | none => ja
  | some b => nicht (und zoneGilt (ofBool (!b.aufgehoben && le b.anordnung tag && le tag b.letzterTag)))

/-- § 36a Abs 4 Satz 1: Hat die Behörde das Betretungsverbot rechtzeitig überprüft? `seitAnordnung`, `seitMitteilung`: Stunden bis zur Überprüfung, gerechnet ab der Anordnung und ab der Mitteilung an die Behörde. `offen`, wo die zwei Lesarten auseinandergehen.
    * @key p36a/abs4/satz1 -/
def rechtzeitigGeprueft (seitAnordnung seitMitteilung : Nat) : Wertung :=
  if seitAnordnung ≤ 48 && seitMitteilung ≤ 48 then ja else if seitAnordnung ≤ 48 || seitMitteilung ≤ 48 then offen else nein

/-- § 36a Abs 4 Satz 2: Muss die Behörde das Betretungsverbot sofort aufheben und das mitteilen?
    * @key p36a/abs4/satz2 -/
def mussAufheben (voraussetzungenNochDa : Wertung) : Wertung := nicht voraussetzungenNochDa

/-! ## Waffenverbotszone -/

/-- § 36b Abs 1 Satz 1: Darf die Behörde an diesem Ort Waffen verbieten? `angriffeZuBefuerchten`: Bestimmte Tatsachen lassen dort gefährliche Angriffe gegen Leben, Gesundheit oder Eigentum befürchten. -/
def waffenverbotErlaubt (oeffentlicherOrt : Bool) (angriffeZuBefuerchten : Wertung) : Wertung := und (ofBool oeffentlicherOrt) angriffeZuBefuerchten

/-- Was jemand in der Waffenverbotszone bei sich hat. -/
inductive Mitgefuehrt where
  /-- Eine Waffe im Sinn von § 1 WaffG. `imBeruf`: in Ausübung des Berufs. `bewilligt`: auf Grund einer waffenrechtlichen Bewilligung an diesem Ort. -/
  | waffe (imBeruf bewilligt : Wertung)
  /-- Ein anderer Gegenstand. `geeignet`: Er ist geeignet, Gewalt auszuüben. `dientGewalt`: Nach den Umständen soll er dazu dienen. -/
  | gegenstand (geeignet dientGewalt : Wertung)
  deriving DecidableEq, Repr

/-- § 36b Abs 1: Ist es verboten, damit die Zone zu betreten?
    * @key p36b/abs1/satz1
    * @key p36b/abs1/satz2 -/
def Mitgefuehrt.verboten : Mitgefuehrt → Wertung
  | .waffe imBeruf bewilligt => nicht (oder imBeruf bewilligt)
  | .gegenstand geeignet dient => und geeignet dient

/-- § 36b Abs 3 Satz 1: Darf die Polizei in der Zone Kleidung, Taschen und Autos durchsuchen? `dringenderVerdacht`: auf Grund konkreter Anhaltspunkte, dass jemand gegen das Verbot verstößt.
    * @key p36b/abs3/satz1 -/
def darfDurchsuchen (zoneGilt dringenderVerdacht verhaeltnismaessig : Wertung) : Wertung := und zoneGilt (und dringenderVerdacht verhaeltnismaessig)

/-- § 36b Abs 3 Satz 2: Darf die Polizei den Gegenstand sicherstellen?
    * @key p36b/abs3/satz2 -/
def darfSicherstellen (zoneGilt : Wertung) (m : Mitgefuehrt) : Wertung := und zoneGilt m.verboten

/-- § 36b Abs 3 Satz 3: Ist die Sicherstellung ganz nach dem Gesetz abgelaufen? Dazu gehört, dass der Betroffene eine Bescheinigung bekommen hat.
    * @key p36b/abs3/satz3 -/
def richtigSichergestellt (zoneGilt : Wertung) (m : Mitgefuehrt) (bescheinigt : Bool) : Wertung := und (darfSicherstellen zoneGilt m) (ofBool bescheinigt)

/-! ## Besetzung -/

/-- Mehrere Menschen kommen in gemeinsamer Absicht auf einem Grundstück oder in einem Raum zusammen. -/
structure Besetzung where
  besitzerDuldet : Wertung
  /-- Die Ansammlung unterliegt dem Versammlungsgesetz. -/
  versammlung : Wertung
  /-- Die Auflösung ist zur Aufrechterhaltung der öffentlichen Ordnung notwendig. -/
  ordnungVerlangtAufloesung : Wertung
  schwererEingriffInBesitz : Wertung
  besitzerVerlangtAufloesung : Bool
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Muss die Behörde die Besetzung mit Verordnung auflösen und die Polizei zur Wegweisung ermächtigen?
    * @key p37/abs1/satz1
    * @key p37/abs1/z1
    * @key p37/abs1/z2
    * @key p37/abs1/s1/satz1 -/
def Besetzung.mussAufloesen (b : Besetzung) : Wertung :=
  und (nicht b.besitzerDuldet) (und (nicht b.versammlung) (oder b.ordnungVerlangtAufloesung (und b.schwererEingriffInBesitz (ofBool b.besitzerVerlangtAufloesung))))

/-- § 37 Abs 2: Muss man den Ort sofort verlassen? Das gilt für alle Anwesenden, auch für Unbeteiligte.
    * @key p37/abs2 -/
def mussGehen (fuerAufgeloestErklaert anwesend : Bool) : Bool := fuerAufgeloestErklaert && anwesend

/-! ## Sätze -/

/-- Droht die Gefahr erst, muss ein Platzverbot her, besteht sie schon, die Räumung. Eine bloße Vermutung genügt nicht. -/
theorem spg_platzverbot :
    let g : Gefahr := ⟨ja, nein⟩
    mussAnordnen g .wirdEntstehen .platzverbot = ja ∧ mussAnordnen g .wirdEntstehen .raeumung = nein ∧ mussAnordnen g .bestehtSchon .raeumung = ja ∧
    mussAnordnen g .bestehtSchon .platzverbot = nein ∧ mussAnordnen g .blosseVermutung .platzverbot = nein ∧ mussAnordnen ⟨nein, ja⟩ .wirdEntstehen .platzverbot = ja ∧
    mussAnordnen ⟨nein, nein⟩ .wirdEntstehen .platzverbot = nein ∧ mussAnordnen ⟨offen, nein⟩ .bestehtSchon .raeumung = offen := by
  decide

/-- Befund: Drei Monate für Platzverbot und Waffenverbotszone, sechs für die Schutzzone, sechs Stunden für Räumung und Besetzung. -/
theorem spg_sperren_dauer :
    Verordnung.platzverbot.hoechstens = .monate 3 ∧ Verordnung.waffenverbotszone.hoechstens = .monate 3 ∧ Verordnung.schutzzone.hoechstens = .monate 6 ∧
    Verordnung.raeumung.hoechstens = .stunden 6 ∧ Verordnung.besetzung.hoechstens = .stunden 6 ∧
    Verordnung.waffenverbotszone.giltAm ⟨2026, 9, 1⟩ ⟨2026, 11, 30⟩ = ja ∧ Verordnung.waffenverbotszone.giltAm ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = offen ∧
    Verordnung.waffenverbotszone.giltAm ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = nein ∧ Verordnung.waffenverbotszone.giltAm ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ = nein ∧
    Verordnung.schutzzone.giltAm ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ = ja ∧ Verordnung.raeumung.giltAm ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = offen ∧
    Verordnung.raeumung.giltAm ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ = offen ∧ Verordnung.raeumung.giltAm ⟨2026, 9, 1⟩ ⟨2026, 9, 3⟩ = nein := by
  decide +kernel

/-- Befund: Sobald der Grund weggefallen ist, muss die Behörde die Verordnung aufheben, auch vor Ablauf der Höchstdauer. -/
theorem spg_sperren_aufheben :
    let v : Verordnung := .platzverbot
    v.geltung ⟨2026, 9, 1⟩ ⟨2026, 9, 20⟩ ja = .gilt ∧ v.geltung ⟨2026, 9, 1⟩ ⟨2026, 9, 20⟩ nein = .aufzuheben ∧ v.geltung ⟨2026, 9, 1⟩ ⟨2026, 9, 20⟩ offen = .offen ∧
    v.geltung ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ ja = .nichtInKraft ∧ v.geltung ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ ja = .offen ∧ v.geltung ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ nein = .nichtInKraft ∧
    Verordnung.raeumung.geltung ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ nein = .offen := by
  decide +kernel

/-- Höchstens 150 Meter, und nur, wo überwiegend Minderjährige bedroht sind. -/
theorem spg_schutzzone :
    let s : Schutzobjekt := ⟨ja, 150, ja⟩
    s.zoneErlaubt = ja ∧ { s with meter := 151 }.zoneErlaubt = nein ∧ { s with minderjaehrigeBedroht := nein }.zoneErlaubt = nein ∧ { s with erforderlich := nein }.zoneErlaubt = nein ∧
    { s with minderjaehrigeBedroht := offen }.zoneErlaubt = offen := by
  decide

/-- Befund: Ohne persönliches Verbot darf jeder in die Schutzzone. Ein Verbot vom 1. März gilt höchstens bis 31. März, auch wenn die Polizei einen späteren Tag genannt hat. -/
theorem spg_schutzzone_betreten :
    let b : Betretungsverbot := ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩, false⟩
    darfHinein ja none ⟨2027, 3, 10⟩ = ja ∧ darfHinein ja (some b) ⟨2027, 3, 1⟩ = nein ∧ darfHinein ja (some b) ⟨2027, 3, 31⟩ = nein ∧ darfHinein ja (some b) ⟨2027, 4, 1⟩ = ja ∧
    darfHinein ja (some b) ⟨2027, 2, 28⟩ = ja ∧ darfHinein nein (some b) ⟨2027, 3, 10⟩ = ja ∧ darfHinein ja (some { b with aufgehoben := true }) ⟨2027, 3, 10⟩ = ja ∧
    darfHinein ja (some { b with bekanntGegebenBis := ⟨2027, 3, 8⟩ }) ⟨2027, 3, 8⟩ = nein ∧ darfHinein ja (some { b with bekanntGegebenBis := ⟨2027, 3, 8⟩ }) ⟨2027, 3, 9⟩ = ja := by
  decide +kernel

/-- Das Betretungsverbot braucht eine geltende Zone, eine Prognose und Verhältnismäßigkeit. Die Behörde muss es binnen 48 Stunden prüfen; ab wann sie laufen, ist offen. -/
theorem spg_schutzzone_pruefung :
    darfBetretenVerbieten ja ja ja = ja ∧ darfBetretenVerbieten nein ja ja = nein ∧ darfBetretenVerbieten ja nein ja = nein ∧ darfBetretenVerbieten ja ja nein = nein ∧
    rechtzeitigGeprueft 48 48 = ja ∧ rechtzeitigGeprueft 49 48 = offen ∧ rechtzeitigGeprueft 48 49 = offen ∧ rechtzeitigGeprueft 49 49 = nein ∧ mussAufheben nein = ja ∧ mussAufheben ja = nein ∧ mussAufheben offen = offen := by
  decide

/-- Befund: Eine Waffe ist in der Zone verboten, außer im Beruf oder mit Bewilligung. Ein anderer Gegenstand ist verboten, wenn er der Gewalt dienen soll; die Ausnahmen helfen dann nicht. -/
theorem spg_waffenverbotszone :
    (Mitgefuehrt.waffe nein nein).verboten = ja ∧ (Mitgefuehrt.waffe ja nein).verboten = nein ∧ (Mitgefuehrt.waffe nein ja).verboten = nein ∧ (Mitgefuehrt.waffe nein offen).verboten = offen ∧
    (Mitgefuehrt.gegenstand ja ja).verboten = ja ∧ (Mitgefuehrt.gegenstand ja nein).verboten = nein ∧ (Mitgefuehrt.gegenstand nein ja).verboten = nein ∧
    (Mitgefuehrt.gegenstand ja offen).verboten = offen ∧ waffenverbotErlaubt true ja = ja ∧ waffenverbotErlaubt false ja = nein ∧ waffenverbotErlaubt true nein = nein := by
  decide

/-- Durchsucht wird nur bei dringendem Verdacht, nicht jeder. Sichergestellt wird nur, was verboten ist, und nur gegen Bescheinigung. -/
theorem spg_waffenverbotszone_durchsuchen :
    darfDurchsuchen ja ja ja = ja ∧ darfDurchsuchen ja nein ja = nein ∧ darfDurchsuchen nein ja ja = nein ∧ darfDurchsuchen ja ja nein = nein ∧
    darfSicherstellen ja (.waffe nein nein) = ja ∧ darfSicherstellen ja (.waffe ja nein) = nein ∧ darfSicherstellen nein (.waffe nein nein) = nein ∧
    richtigSichergestellt ja (.waffe nein nein) true = ja ∧ richtigSichergestellt ja (.waffe nein nein) false = nein ∧ richtigSichergestellt ja (.waffe ja nein) true = nein := by
  decide

/-- Eine Besetzung muss die Behörde auflösen, wenn die Ordnung es verlangt oder der Besitzer bei einem schweren Eingriff. Bei Duldung oder einer Versammlung gilt § 37 nicht. -/
theorem spg_besetzung :
    let b : Besetzung := ⟨nein, nein, nein, ja, true⟩
    b.mussAufloesen = ja ∧ { b with besitzerVerlangtAufloesung := false }.mussAufloesen = nein ∧ { b with schwererEingriffInBesitz := nein }.mussAufloesen = nein ∧
    { b with schwererEingriffInBesitz := nein, ordnungVerlangtAufloesung := ja }.mussAufloesen = ja ∧ { b with besitzerDuldet := ja }.mussAufloesen = nein ∧
    { b with versammlung := ja }.mussAufloesen = nein ∧ mussGehen true true = true ∧ mussGehen false true = false ∧ mussGehen true false = false := by
  decide

end AustrianLawLean.SPG.Platzverbot
