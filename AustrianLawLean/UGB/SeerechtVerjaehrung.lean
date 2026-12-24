import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGGesellschafterpflichten
import AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung

/-!
# Seerecht: Verjährung (§§ 901 bis 905 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 901 (`NOR12022438`), § 902 (`NOR12022439`), § 903 (`NOR12022440`), § 904 (`NOR12022441`), § 905 (`NOR12022442`).

Weiter herangezogen: § 612 (`BesichtigungAnzeigeFrachtzahlung`), § 754 (Schiffsgläubigerrechte), § 907 Abs 19 (Bodmerei).

Fünftes Buch ‚Seehandel‘, Elfter Abschnitt ‚Verjährung‘. §§ 902 und 903 laut RIS seit 1. Jänner 1940, die übrigen seit 1. März 1939. **Geltung:** formell geltendes Recht, selten angewendet (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). **Bodmerei** (Darlehen auf Schiff oder Ladung, §§ 679 bis 699) ist mit Ablauf des 31. Dezember 2006 außer Kraft (§ 906 Abs 14); nur frühere Verbodmungen fallen noch unter § 904 (§ 907 Abs 19). Hemmung und Unterbrechung nach dem ABGB werden nicht gerechnet.

**Lesarten.** Die Verjährung beginnt ‚mit dem Ablaufe‘ eines Tages oder Jahres; die Frist wird als Jahresfrist berechnet, ihr Ende an einem freien Tag rückt (Voreinstellung). ‚Verjährt‘ heißt: am gefragten Tag ist die Frist abgelaufen. Der Zusammenstoß ist gegenüber § 903 Z 2 und § 901 die speziellere Regel (Tag des Ereignisses). Die Nichtablieferung regelt § 903 Z 2 nur für Güter, nicht für Reisegut. Forderungen nach § 754 Nr 10 sind von § 901 nicht erfasst. Vor dem Jahr 2000 gibt es keine Fristrechnung (‚offen‘). ‚Jenseits des Vorgebirges der Guten Hoffnung oder des Kap Horn‘ ist eine Eingabe.

Zitate:
* **§ 901 UGB:**
  * § 901 Satz 1: „Die im § 754, Nr. 1 bis 9, aufgeführten Forderungen verjähren in einem Jahre.“
  * § 901 Satz 2: „Es beträgt jedoch die Verjährungsfrist zwei Jahre:“
  * § 901 Z 1: „für die aus den Dienst- und Heuerverträgen herrührenden Forderungen der Schiffsbesatzung, wenn die Entlassung jenseits des Vorgebirgs der Guten Hoffnung oder des Kap Horn erfolgt ist;“
  * § 901 Z 2: „für die Entschädigungsforderungen aus einem Zusammenstoße von Schiffen oder aus einem unter § 738 fallenden Ereignis sowie für die Forderungen auf Berge- oder Hilfslohn.“
* **§ 902 UGB:**
  * § 902 Satz 1: „Die nach § 901 eintretende Verjährung bezieht sich zugleich auf die persönlichen Ansprüche, die dem Gläubiger etwa gegen den Reeder oder eine Person der Schiffsbesatzung zustehen.“
  * § 902 Satz 2: „§ 612 wird hierdurch nicht berührt.“
* **§ 903 UGB:**
  * § 903 Satz 1: „Die Verjährung beginnt:“
  * § 903 Z 1: „in Ansehung der Forderungen der Schiffsbesatzung (§ 754, Nr. 3) mit dem Ablaufe des Jahres, in welchem das Dienst- oder Heuerverhältnis endet und, falls die Anstellung der Klage früher möglich und zulässig ist, mit dem Ablaufe des Jahres, in welchem die Voraussetzung eintritt; jedoch kommt das Recht, Vorschuß- und Abschlagszahlungen zu verlangen, für den Beginn der Verjährung nicht in Betracht;“
  * § 903 Z 2: „in Ansehung der Forderungen wegen Beschädigung oder verspäteter Ablieferung von Ladungsgütern und Reisegut (§ 754, Nr. 7, 9) und wegen der Beiträge zur großen Haverei (§ 754, Nr. 5) mit der Auslieferung der Güter (§ 611 Abs. 1 Satz 1), in Ansehung der Forderung wegen Nichtablieferung von Gütern mit dem Zeitpunkt, zu dem die Güter hätten ausgeliefert werden müssen;“
  * § 903 Z 3: „in Ansehung der nicht unter Nr. 2 fallenden Forderungen aus dem Verschulden einer Person der Schiffsbesatzung (§ 754, Nr. 9) mit dem Ablaufe des Jahres, in welchem der Beteiligte von dem Schaden Kenntnis erlangt hat, in Ansehung der Entschädigungsforderungen aus dem Zusammenstoße von Schiffen oder aus einem unter den § 738 fallenden Ereignis mit dem Ablaufe des Tages, an welchem das Ereignis stattgefunden hat;“
  * § 903 Z 3a: „in Ansehung der Forderungen auf Berge- und Hilfslohn mit dem Ablaufe des Tages, an welchem das Bergungs- oder Hilfeleistungswerk beendigt worden ist;“
  * § 903 Z 4: „in Ansehung aller anderen Forderungen mit dem Ablaufe des Jahres, in welchem die Forderung fällig geworden ist.“
* **§ 904 UGB:**
  * § 904 Abs 1 Satz 1: „Die Rückgriffsforderungen, die den Reedern untereinander nach § 736, Abs. 2, zustehen, verjähren in einem Jahre.“
  * § 904 Abs 1 Satz 2: „Die Verjährung beginnt mit dem Ablaufe des Tages, an welchem die den Rückgriff begründende Zahlung erfolgt ist.“
  * § 904 Abs 1 Satz 3: „Ferner verjähren in einem Jahre die auf den Gütern wegen der Bodmereigelder und der Beiträge zur großen Haverei haftenden Forderungen sowie die wegen dieser Gelder und Beiträge begründeten persönlichen Ansprüche.“
  * § 904 Abs 2: „Die Verjährung beginnt in Ansehung der Bodmereigelder mit dem Ablaufe des Jahres, in welchem die Fälligkeit eingetreten ist, in Ansehung der Beiträge zur großen Haverei mit dem Ablaufe des Jahres, in welchem die beitragspflichtigen Güter abgeliefert sind.“
  * § 904 Abs 3 Satz 1: „Die auf den Gütern wegen der Bergungs- und Hilfskosten haftenden Forderungen sowie die wegen dieser Kosten begründeten persönlichen Ansprüche verjähren in zwei Jahren.“
  * § 904 Abs 3 Satz 2: „Die Verjährung beginnt mit dem Ablaufe des Tages, an welchem das Bergungs- oder Hilfeleistungswerk beendigt worden ist.“
* **§ 905 UGB:**
  * § 905 Abs 1: „Es verjähren in fünf Jahren die Forderungen des Versicherers und des Versicherten aus dem Versicherungsvertrage.“
  * § 905 Abs 2 Satz 1: „Die Verjährung beginnt mit dem Ablaufe des Jahres, in welchem die versicherte Reise beendigt ist, und bei der Versicherung auf Zeit mit dem Ablaufe des Tages, an welchem die Versicherungszeit endet.“
  * § 905 Abs 2 Satz 2: „Sie beginnt, wenn das Schiff verschollen ist, mit dem Ablaufe des Tages, an welchem die Verschollenheitsfrist endet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): je ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze) für §§ 901 bis 905: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Verjährung Seerecht Schiffsgläubiger‘ 0 (Justiz, VwGH, VfGH); ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz (OGH 6Ob590/88 und 1Ob517/52), VwGH und VfGH 0; ‚Ristorno‘ und ‚Seeversicherungspolizze‘ 0; ‚Transportversicherung‘ 33 Rechtssätze und 120 Entscheidungstexte der Justiz, 12 des VwGH, 2 des VfGH (Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen). Zu §§ 901 bis 905 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 903 Z 1 knüpft an die Klagbarkeit an, wenn die Klage schon vorher möglich und zulässig war; wann das der Fall ist, sagt der Text nicht.

## Befunde

* **Befund:** Die Regelfrist ist ein Jahr; zwei Jahre gelten bei Zusammenstoß, Bergelohn und bei Entlassung jenseits der Kaps, fünf Jahre beim Versicherungsvertrag (`dauer_901_905`).
* **Befund:** Jede Forderung hat ihren eigenen Beginn: Auslieferung, Fälligkeit, Zahlung oder das Ende des Jahres (`beginn_903`, `beginn_904_905`, `grenztage_verjaehrung`).
* **Befund:** Die persönlichen Ansprüche gegen Reeder und Besatzung verjähren mit; die kurze Frist bei Ladungsschäden nach § 612 wirkt daneben (`paragraph902`).

**Annahmen:** Die Anknüpfungstage sind Eingaben.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 901 bis 905 UGB (Verjährung im Seerecht) | `dauer_901_905`, `beginn_903`, `beginn_904_905`, `grenztage_verjaehrung`, `paragraph902`

namespace AustrianLawLean.UGB.SeerechtVerjaehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-! ## Die Forderungen -/

/-- Ob die Klage wegen der Heuer schon vor dem Ende des Dienstverhältnisses möglich und zulässig war (§ 903 Z 1). -/
inductive Klage where
  | erstMitBeendigung
  | frueher (am : Datum)
  /-- Vorher war nur das Recht auf Vorschuss- oder Abschlagszahlungen klagbar. -/
  | nurVorschussOderAbschlag
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Forderungen der §§ 901, 903, 904 und 905 mit den Tagen, an die ihre Frist anknüpft. -/
inductive Forderung where
  /-- § 754 Nr 3: Dienst- und Heuerverträge der Besatzung. -/
  | heuer (ende : Datum) (klage : Klage) (entlassungJenseitsDerKaps : Wertung)
  /-- § 754 Nr 7 oder 9: Beschädigung oder verspätete Ablieferung von Ladungsgütern und Reisegut. -/
  | ladungsschaden (auslieferung : Datum)
  /-- Nichtablieferung von Gütern: Zeitpunkt, zu dem sie hätten ausgeliefert werden müssen. -/
  | nichtablieferung (haetteAusgeliefertWerdenMuessen : Datum)
  /-- § 754 Nr 5: Beiträge zur großen Haverei, des Schiffes. -/
  | havereibeitragSchiff (auslieferung : Datum)
  /-- § 754 Nr 9, nicht unter § 903 Z 2: Verschulden der Besatzung. -/
  | besatzungsverschulden (kenntnisVomSchaden : Datum)
  /-- Zusammenstoß von Schiffen oder Ereignis nach § 738. -/
  | zusammenstoss (ereignis : Datum)
  /-- Berge- oder Hilfslohn (§ 754 Nr 4; § 904 Abs 3: auch gegen die Güter und persönlich). -/
  | bergelohn (beendigung : Datum)
  /-- Alle anderen Forderungen nach § 754 Nr 1, 2, 4, 6, 8. -/
  | andere (faellig : Datum)
  /-- § 904 Abs 1 Satz 1: Rückgriff der Reeder untereinander (§ 736 Abs 2). -/
  | reederRueckgriff (zahlung : Datum)
  /-- § 904 Abs 1 Satz 3, Abs 2: Bodmereigelder auf den Gütern und persönlich (nur Verbodmungen vor 2007, § 907 Abs 19). -/
  | bodmereigeld (faellig : Datum)
  /-- § 904 Abs 1 Satz 3, Abs 2: Beiträge zur großen Haverei auf den Gütern und persönlich. -/
  | havereibeitragGueter (ablieferung : Datum)
  /-- § 905: Forderungen aus dem Versicherungsvertrag bei Reiseversicherung. -/
  | versicherungReise (reiseBeendet : Datum)
  /-- § 905: bei Versicherung auf Zeit. -/
  | versicherungZeit (versicherungszeitEnde : Datum)
  /-- § 905 Abs 2 Satz 2: verschollenes Schiff. -/
  | versicherungVerschollen (verschollenheitsfristEnde : Datum)
  deriving DecidableEq, Repr

/-- Forderungen nach § 754 Nr 10 (Sozialversicherung) erfasst § 901 nicht; sie kommen hier nicht vor. Die Dauer in Jahren; `none`: offen (Lage des Entlassungsorts).

@key 10001702/p901/t1/satz1
@key 10001702/p901/t1/satz2
@key 10001702/p901/z1
@key 10001702/p901/z2
@key 10001702/p904/abs1/satz1
@key 10001702/p904/abs1/satz3
@key 10001702/p904/abs3/satz1
@key 10001702/p905/abs1 -/
def dauerJahre : Forderung → Option Nat
  | .heuer _ _ j => match j with | .ja => some 2 | .nein => some 1 | .offen => none
  | .zusammenstoss _ | .bergelohn _ => some 2
  | .versicherungReise _ | .versicherungZeit _ | .versicherungVerschollen _ => some 5
  | _ => some 1

/-- Das Jahresende: ‚mit dem Ablaufe des Jahres‘. -/
def jahresende (d : Datum) : Datum := ⟨d.jahr, 12, 31⟩

/-- Der Tag, mit dessen Ablauf die Verjährung beginnt (§§ 903, 904, 905). `none`: nicht bestimmbar (Klagbarkeit unbekannt).

@key 10001702/p903/t1/satz1
@key 10001702/p903/z1
@key 10001702/p903/z2
@key 10001702/p903/z3
@key 10001702/p903/z3a
@key 10001702/p903/z4
@key 10001702/p904/abs1/satz2
@key 10001702/p904/abs2
@key 10001702/p904/abs3/satz2
@key 10001702/p905/abs2/satz1
Ein bloßes Recht auf Vorschuss- und Abschlagszahlungen zählt für den Beginn nicht (§ 903 Z 1 Schluss).

@key 10001702/p905/abs2/satz2 -/
def beginnMitAblaufVon : Forderung → Option Datum
  | .heuer e .erstMitBeendigung _ | .heuer e .nurVorschussOderAbschlag _ => some (jahresende e)
  | .heuer e (.frueher a) _ => some (jahresende (if Datum.lt a e then a else e))
  | .heuer _ .unbekannt _ => none
  | .ladungsschaden a | .havereibeitragSchiff a => some a
  | .nichtablieferung t => some t
  | .besatzungsverschulden k => some (jahresende k)
  | .zusammenstoss t => some t
  | .bergelohn t => some t
  | .andere f => some (jahresende f)
  | .reederRueckgriff z => some z
  | .bodmereigeld f => some (jahresende f)
  | .havereibeitragGueter a => some (jahresende a)
  | .versicherungReise r => some (jahresende r)
  | .versicherungZeit z => some z
  | .versicherungVerschollen v => some v

/-- Ende der Verjährung: Beginn plus Dauer, Ende an einem freien Tag nach der Voreinstellung des Zivilrechts. Beginn vor 2000 ergibt `none` (Kalender ab 2000). -/
def ende (f : Forderung) : Option Ende :=
  match beginnMitAblaufVon f, dauerJahre f with
  | some b, some n => if b.jahr < 2000 then none
      else some (AustrianLawLean.UGB.OGGesellschafterpflichten.verjaehrungsende (Datum.plusJahre b n))
  | _, _ => none

/-- Ist am `tag` verjährt? Hemmung und Unterbrechung nach dem ABGB sind nicht gerechnet. -/
def verjaehrt (f : Forderung) (tag : Datum) : Wertung :=
  match ende f with
  | some e => (e.rechtzeitig tag.toTag).nicht
  | none => .offen

/-! ## § 902 -/

inductive Schuldner where
  | reeder
  | besatzungsmitglied
  | anderer
  deriving DecidableEq, Repr

/-- § 902 Satz 1: Die Verjährung nach § 901 erfasst auch die persönlichen Ansprüche gegen Reeder und Besatzung.

@key 10001702/p902/t1/satz1 -/
def erfasstPersoenlich : Schuldner → Wertung
  | .reeder | .besatzungsmitglied => .ja
  | .anderer => .offen

open AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung (haftungsfrei612) in
/-- § 902 Satz 2: § 612 bleibt unberührt: Bei Verlust oder Beschädigung von Gütern kann der Verfrachter trotz noch offener Verjährung nach § 612 frei sein. Wertung: Ist der Verfrachter frei oder die Forderung verjährt? `gueterVerlustOderSchaden`: Geht es um Verlust oder Beschädigung von Gütern (nicht um Verspätung oder Reisegut)? § 612 wirkt nur dort, bei anderen Forderungen zählt allein die Verjährung.

@key 10001702/p902/t1/satz2 -/
def durchsetzbarkeitGehindert (f : Forderung) (tag beginn612 : Datum) (geltendGemachtAm : Option Datum) (gueterVerlustOderSchaden : Wertung) : Wertung :=
  match f with
  | .ladungsschaden _ | .nichtablieferung _ =>
    Wertung.oder (verjaehrt f tag)
      (Wertung.und gueterVerlustOderSchaden (haftungsfrei612 .verlustOderBeschaedigung beginn612 tag geltendGemachtAm))
  | _ => verjaehrt f tag

/-! ## Sätze -/

/-- **Befund (§ 901):** Ein Jahr ist die Regel; zwei Jahre bei Entlassung jenseits der Kaps, Zusammenstoß und Bergelohn; fünf Jahre beim Versicherungsvertrag. -/
theorem dauer_901_905 (d : Datum) :
    dauerJahre (.ladungsschaden d) = some 1 ∧ dauerJahre (.andere d) = some 1 ∧
      dauerJahre (.heuer d .erstMitBeendigung .nein) = some 1 ∧ dauerJahre (.heuer d .erstMitBeendigung .ja) = some 2 ∧
      dauerJahre (.heuer d .erstMitBeendigung .offen) = none ∧ dauerJahre (.zusammenstoss d) = some 2 ∧
      dauerJahre (.bergelohn d) = some 2 ∧ dauerJahre (.reederRueckgriff d) = some 1 ∧
      dauerJahre (.bodmereigeld d) = some 1 ∧ dauerJahre (.havereibeitragGueter d) = some 1 ∧
      dauerJahre (.versicherungReise d) = some 5 ∧ dauerJahre (.versicherungZeit d) = some 5 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Befund (§ 903):** Jahres- und Tagesbeginn: Heuer mit dem Jahresende, bei früherer Klagbarkeit mit dem Jahresende dieses Jahres; Ladungsschaden mit der Auslieferung; Zusammenstoß mit dem Tag. -/
theorem beginn_903 :
    beginnMitAblaufVon (.heuer ⟨2027, 3, 5⟩ .erstMitBeendigung .nein) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.heuer ⟨2027, 3, 5⟩ (.frueher ⟨2026, 11, 1⟩) .nein) = some ⟨2026, 12, 31⟩ ∧
      beginnMitAblaufVon (.heuer ⟨2027, 3, 5⟩ (.frueher ⟨2028, 1, 1⟩) .nein) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.heuer ⟨2027, 3, 5⟩ .unbekannt .nein) = none ∧
      beginnMitAblaufVon (.heuer ⟨2027, 3, 5⟩ .nurVorschussOderAbschlag .nein) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.ladungsschaden ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.nichtablieferung ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.havereibeitragSchiff ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.besatzungsverschulden ⟨2027, 3, 5⟩) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.zusammenstoss ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.bergelohn ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.andere ⟨2027, 3, 5⟩) = some ⟨2027, 12, 31⟩ := by decide

/-- **Befund (§§ 904, 905):** Bodmerei und Haverei beginnen mit dem Jahresende, Rückgriff mit dem Zahlungstag, Zeit- und Verschollenheitsversicherung mit dem Tag. -/
theorem beginn_904_905 :
    beginnMitAblaufVon (.reederRueckgriff ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.bodmereigeld ⟨2005, 3, 5⟩) = some ⟨2005, 12, 31⟩ ∧
      beginnMitAblaufVon (.havereibeitragGueter ⟨2027, 3, 5⟩) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.versicherungReise ⟨2027, 3, 5⟩) = some ⟨2027, 12, 31⟩ ∧
      beginnMitAblaufVon (.versicherungZeit ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
      beginnMitAblaufVon (.versicherungVerschollen ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ := by decide

/-- **Befund (§§ 903, 904 Grenztage):** Je Frist letzter Tag und Folgetag; ein Ende am Sonntag (Ladung 5. 3. 2027 plus ein Jahr ist Sonntag, 5. 3. 2028) rückt auf den Montag. -/
theorem grenztage_verjaehrung :
    verjaehrt (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ = .nein ∧
      verjaehrt (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 7⟩ = .ja ∧
      verjaehrt (.andere ⟨2026, 4, 1⟩) ⟨2027, 12, 31⟩ = .nein ∧
      verjaehrt (.andere ⟨2026, 4, 1⟩) ⟨2028, 1, 1⟩ = .ja ∧
      verjaehrt (.zusammenstoss ⟨2027, 6, 1⟩) ⟨2029, 6, 1⟩ = .nein ∧
      verjaehrt (.zusammenstoss ⟨2027, 6, 1⟩) ⟨2029, 6, 2⟩ = .ja ∧
      verjaehrt (.versicherungReise ⟨2027, 3, 5⟩) ⟨2032, 12, 31⟩ = .nein ∧
      verjaehrt (.versicherungReise ⟨2027, 3, 5⟩) ⟨2033, 1, 4⟩ = .ja ∧
      verjaehrt (.heuer ⟨2027, 3, 5⟩ .unbekannt .nein) ⟨2040, 1, 1⟩ = .offen ∧
      verjaehrt (.andere ⟨1999, 4, 1⟩) ⟨2010, 1, 1⟩ = .offen ∧
      verjaehrt (.ladungsschaden ⟨2000, 3, 5⟩) ⟨2002, 1, 1⟩ = .ja := by decide +kernel

/-- **Befund (§ 902):** Persönliche Ansprüche gegen Reeder und Besatzung sind miterfasst; § 612 wirkt daneben. -/
theorem paragraph902 :
    erfasstPersoenlich .reeder = .ja ∧ erfasstPersoenlich .besatzungsmitglied = .ja ∧
      erfasstPersoenlich .anderer = .offen ∧
      verjaehrt (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ = .nein ∧
      durchsetzbarkeitGehindert (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ ⟨2027, 1, 5⟩ none .ja = .ja ∧
      durchsetzbarkeitGehindert (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ ⟨2027, 1, 5⟩ none .nein = .nein ∧
      durchsetzbarkeitGehindert (.ladungsschaden ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ ⟨2027, 1, 5⟩ none .offen = .offen ∧
      durchsetzbarkeitGehindert (.nichtablieferung ⟨2027, 3, 5⟩) ⟨2028, 3, 6⟩ ⟨2027, 1, 5⟩ (some ⟨2027, 6, 1⟩) .ja = .nein ∧
      durchsetzbarkeitGehindert (.andere ⟨2027, 3, 5⟩) ⟨2028, 6, 1⟩ ⟨2027, 3, 5⟩ none .ja = .nein := by decide +kernel

end AustrianLawLean.UGB.SeerechtVerjaehrung
