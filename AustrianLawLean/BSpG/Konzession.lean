import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Bausparkassengesetz: Geschäftsplan, Allgemeine Bedingungen, Konzession und Bestandsübertragung (§§ 3, 4, 5, 7 Abs 1 und 2, 13 BSpG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993, Gesetzesnummer 10004829).
§ 3 (`NOR40020801`), § 4 (`NOR40239137`, in Kraft seit 11. Dezember 2021), § 5 (`NOR40020802`), § 7 (`NOR40020804`, in Kraft
seit 1. April 2002), § 13 (`NOR40020807`), § 16 (`NOR12052584`).

Zitate:
* **§ 3 Abs 2 BSpG:** „Der Geschäftsplan hat insbesondere zu enthalten:“
* **§ 4 Abs 1 BSpG:** „Die Allgemeinen Bedingungen für das Bauspargeschäft sind jedem Bausparer bei Vertragsabschluß
  auszuhändigen und haben jedenfalls Bestimmungen zu enthalten über:“
* **§ 4 Abs 1 Z 7 BSpG:** „den Abschluß von Lebensversicherungen auf den Todesfall, die Höhe der Versicherungssumme sowie die
  Möglichkeit der Anrechnung bereits bestehender Lebensversicherungen, sofern der Bausparer zum Abschluß einer solchen
  Versicherung verpflichtet wird,“
* **§ 4 Abs 3 BSpG:** „Jede Werbung über die Bereitschaft zum Abschluß eines Bausparvertrages hat - sofern sie Zahlenangaben
  über den Zinssatz für Bauspareinlagen enthält - die jeweils gültige Effektivverzinsung gemäß Abs. 2, allenfalls an Hand eines
  repräsentativen Beispiels, anzugeben.“
* **§ 5 Abs 2 BSpG:** „Die FMA hat die Konzession außer aus den im § 6 Abs. 2 BWG genannten Gründen auch dann zurückzunehmen,
  wenn eine der Voraussetzungen des Abs. 1 nicht mehr vorliegt.“
* **§ 7 Abs 1 Satz 1 BSpG:** „Änderungen des Geschäftsplans und der in § 4 Abs. 1 Z 1 bis 7 genannten Allgemeinen Bedingungen
  für das Bauspargeschäft bedürfen der Bewilligung der FMA.“
* **§ 7 Abs 2 BSpG:** „Änderungen von sonstigen Bestimmungen der Allgemeinen Bedingungen für das Bauspargeschäft sind der FMA
  mindestens einen Monat vor Inkrafttreten anzuzeigen.“
* **§ 13 Abs 1 BSpG:** „Der Bestand an Bausparverträgen mit den zugehörigen Aktiva und Passiva kann auch ohne Zustimmung der
  Bausparer auf Grund eines schriftlichen Vertrages in seiner Gesamtheit oder teilweise im Wege der Gesamtrechtsnachfolge auf
  eine andere Bausparkasse übertragen werden.“
* **§ 13 Abs 2 Satz 1 BSpG:** „Die Bestandsübertragung bedarf zu ihrer Rechtswirksamkeit der Bewilligung durch die FMA.“
* **§ 16 Abs 2 BSpG:** „Bausparkassen, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes in der Rechtsform einer
  Genossenschaft oder einer Gesellschaft mit beschränkter Haftung betrieben werden, dürfen in dieser Rechtsform weiterbetrieben
  werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 5 Abs 1 ist unten je Ziffer wiedergegeben, nicht
wörtlich zitiert.

## Frühere Fassung von § 4

Bis 10. Dezember 2021 (`NOR12056102`, so im RIS zum 1. Jänner 1998 und zum 1. Jänner 2010) verlangte § 4 Abs 1 Z 3 auch die
Angabe der Mindestwartezeit; diese durfte 18 Monate nicht unterschreiten. Die geltende Fassung kennt keine Mindestwartezeit mehr.
Die Fassungen vor 1998 wurden nicht gelesen.

## Wie das Modell liest

* **Inhalte (§ 3 Abs 2, § 4 Abs 1):** Ob eine Bestimmung enthalten ist, gibt der Aufrufer je Punkt an; ob sie inhaltlich
  genügt, ist nicht geprüft. Eine leere Mängelliste heißt ‚kein angeführter Punkt fehlt‘. § 3 Abs 2 sagt „insbesondere“, die
  Liste ist nicht abschließend; § 4 Abs 1 sagt „jedenfalls“.
* **Frist des § 7 Abs 2:** „mindestens einen Monat vor Inkrafttreten“. Vorwärts (Anzeigetag plus ein Monat höchstens am
  Inkrafttreten) und rückwärts (Inkrafttreten minus ein Monat frühestens am Anzeigetag) gerechnet gehen an Monatsenden
  auseinander; das Modell antwortet dann `offen` (`monatsende_offen`). Ein Samstag, Sonntag oder Feiertag verschiebt nichts
  (**Lesart**: „mindestens“ lässt keine Verkürzung zu).
* **Zeitraum:** Außer `mindestwartezeitOk` und `anzeigeRechtzeitig` nehmen die Funktionen keinen Stichtag; sie gelten für die
  oben genannten Fassungen (§ 3 und § 5 Abs 2 idF BGBl. I Nr. 97/2001 ab 1. April 2002, § 4 ab 11. Dezember 2021 für die
  Inhaltsliste ohne Mindestwartezeit). Frühere Fassungen dieser Listen sind nicht abgebildet.
* **§ 5:** Die Konzession verlangt auch die Voraussetzungen des § 5 Abs 1 BWG (Eingabe); weitere Versagungs- und
  Rücknahmegründe nach dem BWG sind nicht modelliert. Die Ausnahme für bestehende Genossenschaften und GmbH (§ 16 Abs 2) und
  für treuhändig tätige Kreditinstitute (§ 6 Abs 2) ist je eine Eingabe.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1994 (§ 18 Abs 1); §§ 5 Abs 2, 6 Abs 1, 7 und 13 Abs 2 idF BGBl. I Nr. 97/2001 seit
1. April 2002 (§ 18 Abs 1c), § 4 Abs 1 in der geltenden Fassung seit 11. Dezember 2021. § 16 Abs 1 bis 3 regeln die am
1. Jänner 1994 bestehenden Bausparkassen. Gelesen: §§ 16 und 18.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BSpG §4"` bei Justiz, VwGH und VfGH: je 0 Treffer. §§ 3, 5, 7 und 13 nicht
abgefragt.

## Befunde

* **Ein Bausparer muss einer Bestandsübertragung nicht zustimmen** (`bausparkasse_zustimmung_unerheblich`), die Bewilligung der FMA ist
  aber Wirksamkeitsvoraussetzung (`ohne_bewilligung_unwirksam`).
* **Gebührenänderungen brauchen nur eine Anzeige** (`gebuehren_nur_anzeige`): § 7 Abs 1 nennt § 4 Abs 1 Z 1 bis 7, nicht Z 8.

## Nicht modelliert

* § 4 Abs 1 erster Halbsatz (Aushändigung bei Vertragsabschluss) und Abs 2 (Tarifangebote auf Verlangen).
* § 7 Abs 1 Satz 3 (Bewilligung mit Wirkung für bestehende Verträge) und § 13 Abs 2 Satz 2 und 3, Abs 3 (Bewilligungsmaßstab
  im Einzelnen, Veröffentlichung, Übergang der Rechte).
* § 16 Abs 1 und 3 (Fortgeltung bestehender Konzessionen, Einreichung binnen sechs Monaten ab 1. Jänner 1994).
* §§ 11, 12 und 14 (Verordnungsermächtigung, Jahresabschluss, Staatskommissär). Verordnungen der FMA nach § 11 Abs 1 können
  auch in bestehende Verträge eingreifen und damit Ergebnisse dieses Modells ändern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 7 Abs 1 und 2, 13 BSpG | `monatsende_offen`, `mangel_bedingungen_hindert_konzession`, `bausparkasse_zustimmung_unerheblich`

set_option autoImplicit false

namespace AustrianLawLean.BSpG.Konzession

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-! ## § 3 Abs 2: der Geschäftsplan -/

/-- Die in § 3 Abs 2 angeführten Inhalte des Geschäftsplans. -/
inductive Planinhalt where
  | einlagen | darlehen | zuteilung | sicherstellung | ruecklagen | rueckzahlung | abwicklung
  deriving DecidableEq, Repr

/-- Z 1 bis 7 in Reihenfolge. -/
def planinhalte : List Planinhalt :=
  [.einlagen, .darlehen, .zuteilung, .sicherstellung, .ruecklagen, .rueckzahlung, .abwicklung]

/-- § 3 Abs 2: Welche angeführten Inhalte fehlen (`enthaelt` sagt, welche vorhanden sind)?

    @key 10004829/p3/abs2

    @nicht-modelliert 10004829/p3/abs1: Pflicht, Geschäftsplan und Bedingungen zugrunde zu legen; die Inhalte prüfen planMaengel und bedingungsMaengel. -/
def planMaengel (enthaelt : Planinhalt → Bool) : List Planinhalt := planinhalte.filter (fun p => !enthaelt p)

theorem plan_vollstaendig : planMaengel (fun _ => true) = [] ∧ (planMaengel (fun _ => false)).length = 7 := by decide

example : planMaengel (fun p => p != .abwicklung) = [.abwicklung] := by decide

/-! ## § 4: die Allgemeinen Bedingungen -/

/-- Die Punkte des § 4 Abs 1 (Z 5 nach lit a und b getrennt). -/
inductive Bedingung where
  | leistungen | verzinsung | zuteilungsreihenfolge | sicherstellung | teilung | summenaenderung | abtretungKuendigung
  | lebensversicherung | gebuehren
  deriving DecidableEq, Repr

/-- Alle Punkte in Reihenfolge. -/
def bedingungen : List Bedingung :=
  [.leistungen, .verzinsung, .zuteilungsreihenfolge, .sicherstellung, .teilung, .summenaenderung, .abtretungKuendigung,
   .lebensversicherung, .gebuehren]

/-- § 4 Abs 1 Z 1 bis 8: Die fehlenden Punkte. Z 7 (Lebensversicherung) wird nur verlangt, wenn der Bausparer zum Abschluss
    verpflichtet wird.

    @key 10004829/p4/abs1

    @nicht-modelliert 10004829/p4/abs2: Aushändigung der Tarifangebote auf Verlangen samt Effektivverzinsung; keine eigene Prüfung.
    @nicht-modelliert 10004829/p7/abs3: Zinsgleitklausel, modelliert im Modul BSpG.Zinsen. -/
def bedingungsMaengel (versicherungspflicht : Bool) (enthaelt : Bedingung → Bool) : List Bedingung :=
  bedingungen.filter (fun b => !enthaelt b && (b != .lebensversicherung || versicherungspflicht))

theorem vollstaendig_ohne_maengel (v : Bool) : bedingungsMaengel v (fun _ => true) = [] := by cases v <;> decide

/-- Ohne Versicherungspflicht ist eine fehlende Lebensversicherungsklausel kein Mangel, mit ihr schon. -/
theorem versicherung_nur_bei_pflicht :
    bedingungsMaengel false (fun b => b != .lebensversicherung) = [] ∧
    bedingungsMaengel true (fun b => b != .lebensversicherung) = [.lebensversicherung] := by decide

example : bedingungsMaengel false (fun b => b != .gebuehren) = [.gebuehren] := by decide

/-- § 4 Abs 1 Z 3 in der Fassung bis 10. Dezember 2021: Die Mindestwartezeit darf 18 Monate nicht unterschreiten. Die
    geltende Fassung verlangt das nicht mehr. `none`: Stichtag vor 1998 (Fassung nicht gelesen). `monate` ist die in den
    Bedingungen angeführte Mindestwartezeit. -/
def mindestwartezeitOk (stichtag : Datum) (monate : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1998, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2021, 12, 11⟩ then some (18 ≤ monate)
  else some true

theorem mindestwartezeit_grenzen :
    mindestwartezeitOk ⟨2021, 12, 10⟩ 17 = some false ∧ mindestwartezeitOk ⟨2021, 12, 10⟩ 18 = some true ∧
    mindestwartezeitOk ⟨2021, 12, 11⟩ 0 = some true ∧ mindestwartezeitOk ⟨1997, 12, 31⟩ 24 = none ∧
    mindestwartezeitOk ⟨1998, 1, 1⟩ 17 = some false := by decide

/-- § 4 Abs 3: Fehlt der Werbung eine vorgeschriebene Angabe? Nur Werbung mit Zahlenangaben über den Einlagenzinssatz muss die
    Effektivverzinsung nennen.

    @key 10004829/p4/abs3 -/
def werbungOhneEffektivzins (zinsZahlen effektivzins : Bool) : Bool := zinsZahlen && !effektivzins

theorem werbung_faelle :
    werbungOhneEffektivzins true false = true ∧ werbungOhneEffektivzins true true = false ∧
    werbungOhneEffektivzins false false = false := by decide

/-! ## § 5: Konzession -/

/-- Die Rechtsform der Bausparkasse. -/
inductive Rechtsform where
  | aktiengesellschaft | genossenschaft | gmbh | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 1 mit § 6 Abs 2 und § 16 Abs 2: Ist die Rechtsform ausreichend? `bestandsschutz`: Die Bausparkasse wurde am
    1. Jänner 1994 in dieser Rechtsform betrieben. `treuhand`: Es geht um eine Bewilligung nach § 6 Abs 1.

    @key 10004829/p5/abs1/z1
    @key 10004829/p16/abs2

    @nicht-modelliert 10004829/p16/abs1: Fortgeltung der am 1. Jänner 1994 bestehenden Konzessionen und Bewilligungen.
    @nicht-modelliert 10004829/p16/abs3: Einreichung binnen sechs Monaten ab 1. Jänner 1994, ohne Wirkung für heutige Fälle. -/
def rechtsformOk (f : Rechtsform) (bestandsschutz treuhand : Bool) : Bool :=
  treuhand || f == .aktiengesellschaft || (bestandsschutz && (f == .genossenschaft || f == .gmbh))

theorem rechtsform_faelle :
    rechtsformOk .aktiengesellschaft false false = true ∧ rechtsformOk .gmbh false false = false ∧
    rechtsformOk .gmbh true false = true ∧ rechtsformOk .genossenschaft true false = true ∧
    rechtsformOk .sonstige true false = false ∧ rechtsformOk .sonstige false true = true := by decide

/-- Die Prüfung nach § 5 Abs 1. -/
structure Antrag where
  /-- Die Erfordernisse des § 5 Abs 1 BWG. -/
  bwg : Wertung
  rechtsform : Rechtsform
  bestandsschutz : Bool
  /-- Bewilligung nach § 6 Abs 1 (Z 1 entfällt, § 6 Abs 2). -/
  treuhand : Bool
  /-- Z 2: Der Geschäftsplan enthält keine Bestimmungen, die die dauerhafte Sicherheit der anvertrauten Werte gefährden. -/
  planSicher : Wertung
  /-- Z 4: Die Belange der Bausparer erscheinen ausreichend gewahrt, die Verpflichtungen dauernd erfüllbar. -/
  belangeGewahrt : Wertung
  /-- Z 5: Die Zuteilung wird nicht unangemessen hinausgeschoben. -/
  zuteilungAngemessen : Wertung
  /-- Z 3: Versicherungspflicht und die vorhandenen Bestimmungen der Allgemeinen Bedingungen. -/
  versicherungspflicht : Bool
  enthaelt : Bedingung → Bool

/-- § 5 Abs 1 Z 1 bis 5 (die „folgenden Voraussetzungen“ des BSpG). Z 3 rechnet das Modell selbst aus § 4 Abs 1. -/
def voraussetzungenZiffern (a : Antrag) : Wertung :=
  Wertung.und (Wertung.ofBool (rechtsformOk a.rechtsform a.bestandsschutz a.treuhand))
    (Wertung.und a.planSicher (Wertung.und
      (Wertung.ofBool (bedingungsMaengel a.versicherungspflicht a.enthaelt).isEmpty)
      (Wertung.und a.belangeGewahrt a.zuteilungAngemessen)))

/-- § 5 Abs 1: Liegen die Erfordernisse des § 5 Abs 1 BWG (Eingabe) und die Z 1 bis 5 vor?

    @key 10004829/p5/abs1 -/
def voraussetzungen (a : Antrag) : Wertung := Wertung.und a.bwg (voraussetzungenZiffern a)

/-- Musterantrag einer Aktiengesellschaft mit vollständigen Bedingungen. -/
def musterAntrag : Antrag := ⟨.ja, .aktiengesellschaft, false, false, .ja, .ja, .ja, true, fun _ => true⟩

theorem muster_voraussetzungen : voraussetzungen musterAntrag = .ja := by decide

/-- Fehlt ein Punkt der Allgemeinen Bedingungen, liegen die Voraussetzungen nicht vor, was immer die Wertungen sagen. -/
theorem mangel_bedingungen_hindert_konzession (a : Antrag)
    (h : (bedingungsMaengel a.versicherungspflicht a.enthaelt).isEmpty = false) : voraussetzungen a = .nein := by
  unfold voraussetzungen voraussetzungenZiffern
  rw [h]
  cases a.bwg <;> cases rechtsformOk a.rechtsform a.bestandsschutz a.treuhand <;> cases a.planSicher <;>
    cases a.belangeGewahrt <;> cases a.zuteilungAngemessen <;> decide

example : voraussetzungen { musterAntrag with enthaelt := fun b => b != .gebuehren, belangeGewahrt := .offen } = .nein :=
  mangel_bedingungen_hindert_konzession _ (by decide)

/-- § 5 Abs 2: Muss die FMA die Konzession zurücknehmen, weil eine Voraussetzung des Abs 1 nicht mehr vorliegt? Fehlt eine der
    Z 1 bis 5, ja. Fehlen nur Erfordernisse des § 5 Abs 1 BWG, ist offen, ob sie „Voraussetzungen des Abs. 1“ sind oder nur
    unter § 6 Abs 2 BWG fallen. `nein` heißt nur, dass § 5 Abs 2 BSpG nicht greift.

    @key 10004829/p5/abs2 -/
def ruecknahmeNachBspg (a : Antrag) : Wertung :=
  match voraussetzungenZiffern a, a.bwg with
  | .nein, _ => .ja
  | .ja, .ja => .nein
  | _, _ => .offen

theorem ruecknahme_faelle :
    ruecknahmeNachBspg musterAntrag = .nein ∧
    ruecknahmeNachBspg { musterAntrag with rechtsform := .gmbh } = .ja ∧
    ruecknahmeNachBspg { musterAntrag with rechtsform := .gmbh, bestandsschutz := true } = .nein ∧
    ruecknahmeNachBspg { musterAntrag with planSicher := .offen } = .offen ∧
    ruecknahmeNachBspg { musterAntrag with bwg := .nein } = .offen := by decide

/-! ## § 7 Abs 1 und 2: Änderungen -/

/-- Was geändert wird. -/
inductive Aenderung where
  /-- Der Geschäftsplan. -/
  | geschaeftsplan
  /-- Eine Bestimmung der Allgemeinen Bedingungen nach § 4 Abs 1, mit der Ziffer. -/
  | bedingung (b : Bedingung)
  /-- Eine sonstige Bestimmung der Allgemeinen Bedingungen. -/
  | sonstigeBedingung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2: Braucht die Änderung die Bewilligung der FMA (`true`) oder nur eine Anzeige (`false`)? Die Gebühren
    (§ 4 Abs 1 Z 8) sind nicht in Z 1 bis 7.

    @key 10004829/p7/abs1 -/
def bewilligungspflichtig : Aenderung → Bool
  | .geschaeftsplan => true
  | .bedingung b => b != .gebuehren
  | .sonstigeBedingung => false

theorem gebuehren_nur_anzeige :
    bewilligungspflichtig (.bedingung .gebuehren) = false ∧ bewilligungspflichtig (.bedingung .verzinsung) = true ∧
    bewilligungspflichtig .geschaeftsplan = true ∧ bewilligungspflichtig .sonstigeBedingung = false := by decide

/-- § 7 Abs 1 Satz 2: Die Bewilligung ist zu erteilen, wenn die Änderung der dauernden Funktionsfähigkeit dient und dabei die
    Belange der Bausparer berücksichtigt sind. Sonst sagt der Satz nichts (`offen`).

    @key 10004829/p7/abs1 -/
def bewilligungZuErteilen (dientFunktionsfaehigkeit belangeBeruecksichtigt : Wertung) : Wertung :=
  match Wertung.und dientFunktionsfaehigkeit belangeBeruecksichtigt with
  | .ja => .ja
  | _ => .offen

theorem bausparkasse_bewilligung_faelle :
    bewilligungZuErteilen .ja .ja = .ja ∧ bewilligungZuErteilen .ja .nein = .offen ∧
    bewilligungZuErteilen .offen .ja = .offen := by decide

/-- § 7 Abs 2: Ist die Anzeige rechtzeitig? `none`: Stichtag der Anzeige vor dem 1. April 2002 (frühere Fassung).

    @key 10004829/p7/abs2 -/
def anzeigeRechtzeitig (anzeige inkrafttreten : Datum) : Option Wertung :=
  if Datum.lt anzeige ⟨2002, 4, 1⟩ then none else
  let vor := Datum.le (Datum.plusMonate anzeige 1) inkrafttreten
  let zurueck := DatumZurueck.monateZurueck inkrafttreten 1
  let rueck := Datum.le anzeige zurueck
  some (if vor && rueck then .ja else if vor || rueck then .offen else .nein)

/-- Im Regelfall fallen beide Zählweisen zusammen: Anzeige am 15. Februar, Inkrafttreten am 15. März. -/
theorem bausparkasse_anzeige_grenze :
    anzeigeRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 2, 16⟩ ⟨2027, 3, 15⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 12, 15⟩ ⟨2027, 1, 15⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2002, 3, 31⟩ ⟨2002, 6, 1⟩ = none := by decide

/-- Am Monatsende gehen die Zählweisen auseinander: 31. Jänner plus ein Monat ist der 28. Februar, ein Monat vor dem
    28. Februar ist der 28. Jänner. -/
theorem monatsende_offen :
    anzeigeRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2027, 1, 28⟩ ⟨2027, 2, 28⟩ = some .ja := by decide

/-! ## § 13: Bestandsübertragung -/

/-- § 13 Abs 1 und 2: Wird die Bestandsübertragung auf eine andere Bausparkasse (`aufBausparkasse`) rechtswirksam? `_zustimmung` der Bausparer ist ohne Einfluss.

    @key 10004829/p13/abs1
    @key 10004829/p13/abs2/satz1

    @nicht-modelliert 10004829/p13/abs3: Übergang der Rechte und Pflichten mit der Bewilligung; keine eigene Prüfung.
    @nicht-modelliert 10004829/p13/abs2/satz3: Veröffentlichung der Bewilligung durch die übernehmende Bausparkasse, ohne Frist und ohne genannte Rechtsfolge. -/
def uebertragungWirksam (aufBausparkasse schriftlicherVertrag bewilligtDurchFma _zustimmung : Bool) : Bool :=
  aufBausparkasse && schriftlicherVertrag && bewilligtDurchFma

theorem bausparkasse_zustimmung_unerheblich (a v b : Bool) : uebertragungWirksam a v b true = uebertragungWirksam a v b false := rfl

theorem ohne_bewilligung_unwirksam (a v z : Bool) : uebertragungWirksam a v false z = false := by
  cases a <;> cases v <;> rfl

example : uebertragungWirksam true true true false = true := by decide
example : uebertragungWirksam true false true true = false := by decide
example : uebertragungWirksam false true true true = false := by decide
example : uebertragungWirksam true true false true = false := ohne_bewilligung_unwirksam _ _ _

/-- § 13 Abs 2 Satz 2: Muss die FMA die Bestandsübertragung bewilligen? Sind die Interessen der Bausparer und der Gläubiger
    ausreichend gewahrt und ist eine nachteilige Auswirkung bei der übernehmenden Bausparkasse auszuschließen, dann ja.
    Sonst `offen`: Der Satz sagt „wenn“ und ordnet für den anderen Fall nichts an.

    @key 10004829/p13/abs2/satz2 -/
def uebertragungZuBewilligen (interessenGewahrt nachteilAusgeschlossen : Wertung) : Wertung :=
  match Wertung.und interessenGewahrt nachteilAusgeschlossen with
  | .ja => .ja
  | _ => .offen

theorem uebertragungZuBewilligen_faelle :
    uebertragungZuBewilligen .ja .ja = .ja ∧ uebertragungZuBewilligen .nein .ja = .offen ∧
    uebertragungZuBewilligen .ja .nein = .offen ∧ uebertragungZuBewilligen .offen .ja = .offen := by decide

end AustrianLawLean.BSpG.Konzession
