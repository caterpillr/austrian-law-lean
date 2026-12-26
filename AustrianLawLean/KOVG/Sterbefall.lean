import AustrianLawLean.KOVG.Leistungsbetrag
import AustrianLawLean.KOVG.Zusatzrente
import AustrianLawLean.KOVG.Witwenrente

/-!
# Diätzuschuss für Hinterbliebene, Sterbegeld, Sterbevierteljahr, Bezug nach dem Tod (§§ 46b bis 48a KOVG 1957)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 46b (`NOR40067152`, seit 1. 7. 2005), § 47 (`NOR40019710`) und § 48 (`NOR40019711`, beide seit
1. 1. 2002), § 48a (`NOR12094339`, seit 1. 7. 1972), § 113k (`NOR40170126`, seit 1. 7. 2015). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 47 Abs 2 Satz 1 KOVG:** „Das volle Sterbegeld beträgt 936,03 €.“
* **§ 48 Abs 1 Satz 2 KOVG:** „Die Gebührnisse für das Sterbevierteljahr sind auf die für die ersten drei Monate nach dem
  Sterbemonat gebührende Hinterbliebenenrente anzurechnen.“
* **§ 113k Satz 1 und 2 KOVG:** „Für ab dem in § 115 Abs. 16 Z 1 bezeichneten Zeitpunkt entstehende Ansprüche auf
  Gebührnisse für das Sterbevierteljahr nach diesem Bundesgesetz erfolgt keine Anrechnung im Sinne des § 48 Abs. 1 letzter
  Satz. Der Anspruch auf Sterbegeld (§ 47) entfällt in diesen Fällen.“

## Geltungsbeginn

§ 47 und § 48 in der Fassung seit 1. 1. 2002 (§ 115 Abs 6 Z 2); die Betragsfunktionen geben davor `none`, die Prüfungen der
Bezugsberechtigung (`vierteljahrBerechtigt`) und `anrechnung` prüfen die Fassung nicht. § 113k seit 1. 7. 2015 (§ 115 Abs 16 Z 1).
Übergangsregel einer früheren Novelle: Für Todesfälle vor 1978 gilt § 48 in der alten Fassung; sie liegen vor dem gerechneten
Zeitraum.

## Rechtsprechung

* VwGH 91/09/0194, 20. 2. 1992: Verschiedene Meldeadressen allein begründen das Fehlen der häuslichen Gemeinschaft nach
  § 48 Abs 2 nicht.
* VwGH 1305/79, 28. 5. 1979: Die häusliche Gemeinschaft muss bei allen angeführten Personen vorliegen.
* VwGH 92/09/0092, 4. 11. 1992: Für § 47 Abs 1 genügt Wahrscheinlichkeit des Zusammenhangs wie nach § 4 Abs 1.

## Materialien

ErläutRV 527 BlgNR XXV. GP, Zu Art. 1 Z 5 (§ 113k KOVG 1957), gelesen auf parlament.gv.at am 26. 12. 2026:
‚Der Personenkreis der Bezieher von Sterbegeld und von Gebührnissen für das Sterbevierteljahr ist nahezu ident.‘ Und:
‚Im Gegenzug soll das Sterbegeld entfallen, das im Durchschnitt in gleicher Betragshöhe zur Auszahlung gelangt.‘

## Spannungen

### Das Sterbegeld fällt nach dem Wortlaut nur mit einem Anspruch auf das Sterbevierteljahr weg
**Art:** Materialien

**Wortlaut:** § 113k Satz 2: „Der Anspruch auf Sterbegeld (§ 47) entfällt in diesen Fällen.“ (`NOR40170126`), gemeint sind
die Fälle, in denen ein Anspruch auf Gebührnisse für das Sterbevierteljahr entsteht.

**Materialien:** ErläutRV 527 BlgNR XXV. GP, Zu Art. 1 Z 5: ‚Im Gegenzug soll das Sterbegeld entfallen‘; die Personenkreise
seien ‚nahezu ident‘, nicht ganz.

**Modell:** Stirbt ein Beschädigter ab 1. 7. 2015 und hat niemand Anspruch auf das Sterbevierteljahr (etwa weil Witwe und
Waisen nicht in häuslicher Gemeinschaft lebten), ist das Sterbegeld `offen` (`ohne_vierteljahr_offen`).

## Befunde

* **Seit 1. 7. 2015 gibt es neben dem Sterbevierteljahr kein Sterbegeld mehr und keine Anrechnung auf die
  Hinterbliebenenrente (`sterbegeld_entfaellt`, `anrechnung_seit_2015`).**
* **Stirbt ein Hinterbliebener mit Anspruch auf Hinterbliebenenrente, bleibt das halbe Sterbegeld (`hinterbliebener_halb`):**
  Für diesen Tod entsteht kein Sterbevierteljahr, denn § 48 knüpft nur an den Tod eines Beschädigten an. Deshalb ist das
  Ergebnis hier sicher und nicht `offen` wie beim Beschädigten ohne Sterbevierteljahr.
* **Eine noch nicht ausgezahlte Geldleistung steht nach dem Tod zuerst dem Ehegatten (eingetragenen Partner) zu, dann den
  Kindern und weiteren Angehörigen; wer weder unterhaltsverbunden noch im Haushalt war, wird übergangen
  (`kovg_reihenfolge_beispiele`).**

**Annahmen:** (1) Geldleistungen werden nach § 67 auf volle 10 Cent gerundet (936,03 € zu 936,00 €, die Hälfte 468,015 € zu
468,00 €). (2) § 47 Abs 3 ‚in halber Höhe des sich aus Abs. 2 ergebenden Betrages‘ wird als Hälfte nach der
Anrechnung gelesen. (2a) § 111 Abs 2 erstreckt §§ 46b bis 48a auf eingetragene Partner; der Ehegatte steht hier auch für sie. (3) Die Monatsbeträge des § 48 Abs 1 sind eine Summe als Eingabe. (4) Der Diätzuschuss folgt den Gruppen
des § 14 (`Zusatzrente.diaetGruppe`): § 46b Abs 1 nennt dieselben Beträge und dieselben Krankheiten.

## Nicht modelliert

* § 46b Abs 2 Satz 2 (keine Absetzung vom Einkommen), Satz 3 (§ 29 sinngemäß).
* § 49 (Reisekosten): Fahrtklassen und Gebührenanspruchsgesetz.
* § 48a Abs 2 (Fortsetzung des Verfahrens) folgt derselben Reihenfolge, sonst den Rechtsnachfolgern: nicht als eigene
  Funktion.

@nicht-modelliert 10008166/p48a/abs2: Verfahrensfortsetzung, gleiche Reihenfolge wie Abs 1, sonst Rechtsnachfolger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46b bis 48a, 113k KOVG, VwGH 91/09/0194 | `sterbegeld_entfaellt`, `ohne_vierteljahr_offen`, `kovg_reihenfolge_beispiele`

namespace AustrianLawLean.KOVG.Sterbefall

open AustrianLawLean.Grundlagen
open AustrianLawLean.KOVG.Witwenrente (runden10)
open AustrianLawLean.KOVG.Zusatzrente (Erkrankung diaetGruppe diaetBetragCent)
open AustrianLawLean.KOVG.Leistungsbetrag (zeitpunktSterbevierteljahr)

/-- § 46b Abs 1 KOVG: monatlicher Diätzuschuss in Cent für Hinterbliebene. `zurErhoehtenRente`: Sie beziehen die Zusatzrente
(§ 35 Abs 3), die erhöhte Waisenrente (§ 42 Abs 3) oder die Elternrente (§ 46); auf Antrag; `verordnet`: Die
Diätverpflegung ist verordnet. `none`: kein Anspruch oder Jahr
nicht erfasst.
@key 10008166/p46b/abs1 -/
def diaetCent (stichtag : Datum) (verordnet zurErhoehtenRente beantragt : Bool) (e : Erkrankung) : Option Nat :=
  if !(verordnet && zurErhoehtenRente && beantragt) then none else (diaetGruppe e).bind (diaetBetragCent stichtag)

/-- § 46b Abs 1: Zucker 70 vH und Dialyse 147,10 €, ohne Zusatzrente oder Antrag nichts. -/
theorem diaet_beispiele :
    diaetCent ⟨2026, 1, 1⟩ true true true (.zuckerkrankheit 70) = some 14710 ∧
    diaetCent ⟨2026, 1, 1⟩ true true true .nierenMitDialyse = some 14710 ∧
    diaetCent ⟨2026, 1, 1⟩ true true true (.magenDarmLeberNieren 40) = none ∧
    diaetCent ⟨2026, 1, 1⟩ true false true .nierenMitDialyse = none ∧
    diaetCent ⟨2026, 1, 1⟩ true true false .nierenMitDialyse = none ∧
    diaetCent ⟨2026, 1, 1⟩ false true true .nierenMitDialyse = none := by decide

/-- § 46b Abs 2 Satz 1 (ausgewiesen, die Funktion ist nur `min`): Bei mehreren Versorgungsleistungen gebührt der Zuschuss nur
zu einer.
@key 10008166/p46b/abs2 -/
def diaetAuszahlungen (ansprueche : Nat) : Nat := min ansprueche 1

/-- § 46b Abs 2. -/
theorem kovg_diaet_nur_einmal : diaetAuszahlungen 3 = 1 := by decide

/-- § 47 Abs 1 und 3 KOVG: wer gestorben ist. -/
inductive Verstorben where
  /-- Beschädigter, Tod Folge der Dienstbeschädigung (auch § 47 Abs 1 Satz 2). -/
  | beschaedigterFolge
  /-- Schwerbeschädigter, Tod keine Folge; `mde60OderPflege`: er hatte bis zum Tod Anspruch auf eine Rente ab 60 vH oder auf
  Pflegezulage (§ 47 Abs 3 Satz 2). -/
  | schwerbeschaedigterOhneFolge (mde60OderPflege : Bool)
  /-- Hinterbliebener, der bis zum Tod Anspruch auf Hinterbliebenenrente hatte. -/
  | hinterbliebener
  | sonst
  deriving DecidableEq, Repr

/-- Das Sterbegeld; Beträge in Cent. -/
inductive Sterbegeld where
  | betrag (cent : Nat)
  /-- § 47 begründet keinen Anspruch. -/
  | keinAnspruch
  /-- § 113k: entfällt. -/
  | entfaellt
  /-- Siehe Spannungen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 47 Abs 2 und 3 und § 67 KOVG: das Sterbegeld ohne § 113k in Cent nach Anrechnung sonstiger einmaliger Leistungen
`angerechnet` (in Cent; das Sterbevierteljahr zählt nicht).
@key 10008166/p47/abs2
@key 10008166/p47/abs3 -/
def sterbegeldOhne113k (v : Verstorben) (angerechnet : Nat) : Option Nat :=
  let voll := runden10 (93603 - angerechnet)
  let halb := ((93603 - angerechnet) + 10) / 20 * 10
  match v with
  | .beschaedigterFolge => some voll
  | .schwerbeschaedigterOhneFolge true => some voll
  | .schwerbeschaedigterOhneFolge false => some halb
  | .hinterbliebener => some halb
  | .sonst => none

/-- § 47 mit § 113k KOVG: `vierteljahrAnspruch`: Jemand hat Anspruch auf Gebührnisse für das Sterbevierteljahr. `none` vor dem
1. 1. 2002 (Fassung des § 47).
@key 10008166/p47/abs1
@key 10008166/p113k -/
def sterbegeld (tod : Datum) (v : Verstorben) (angerechnet : Nat) (vierteljahrAnspruch : Bool) : Option Sterbegeld :=
  if Datum.lt tod ⟨2002, 1, 1⟩ then none
  else some (match sterbegeldOhne113k v angerechnet with
    | none => .keinAnspruch
    | some b =>
      if Datum.lt tod zeitpunktSterbevierteljahr then .betrag b
      else if v == .hinterbliebener then .betrag b
      else if vierteljahrAnspruch then .entfaellt else .offen)

/-- § 47 und § 113k: vor und nach dem 1. 7. 2015. -/
theorem sterbegeld_entfaellt :
    sterbegeld ⟨2015, 6, 30⟩ .beschaedigterFolge 0 true = some (.betrag 93600) ∧
    sterbegeld ⟨2015, 7, 1⟩ .beschaedigterFolge 0 true = some .entfaellt ∧
    sterbegeld ⟨2015, 6, 30⟩ (.schwerbeschaedigterOhneFolge false) 0 true = some (.betrag 46800) ∧
    sterbegeld ⟨2015, 6, 30⟩ .beschaedigterFolge 93603 true = some (.betrag 0) ∧
    sterbegeld ⟨2026, 1, 1⟩ .sonst 0 false = some .keinAnspruch ∧
    sterbegeld ⟨2001, 12, 31⟩ .beschaedigterFolge 0 false = none := by decide

/-- § 113k Satz 2: Ohne Anspruch auf das Sterbevierteljahr bleibt ab 1. 7. 2015 offen, ob das Sterbegeld zusteht. -/
theorem ohne_vierteljahr_offen :
    sterbegeld ⟨2020, 1, 1⟩ .beschaedigterFolge 0 false = some .offen := by decide

/-- § 47 Abs 3 mit § 113k: Der Tod eines Hinterbliebenen führt weiterhin zum halben Sterbegeld (gerundet 468,00 €). -/
theorem hinterbliebener_halb :
    sterbegeld ⟨2026, 1, 1⟩ .hinterbliebener 0 false = some (.betrag 46800) := by decide

/-- § 47 Abs 4 KOVG: Bezugsberechtigt sind nacheinander der Ehegatte und die waisenrentenberechtigten Kinder, sofern sie die
Bestattungskosten bestritten haben.
@key 10008166/p47/abs4 -/
def sterbegeldBezieher (ehegatteZahlte waisenZahlten : Bool) : Option String :=
  if ehegatteZahlte then some "Ehegatte" else if waisenZahlten then some "Waisen" else none

/-- § 47 Abs 4: Der Ehegatte geht den Kindern vor, ohne Bestattungskosten gibt es keinen Bezieher. -/
theorem bezieher_beispiele :
    sterbegeldBezieher true true = some "Ehegatte" ∧ sterbegeldBezieher false true = some "Waisen" ∧
    sterbegeldBezieher false false = none := by decide

/-- § 48 Abs 1 Satz 1 und § 67 KOVG: dreieinhalbfache Höhe der im Sterbemonat gebührenden Beträge (`monat`: Summe in Cent),
gerundet. `none` vor dem 1. 1. 2002.
@key 10008166/p48/abs1/satz1 -/
def vierteljahrCent (tod : Datum) (monat : Nat) : Option Nat :=
  if Datum.lt tod ⟨2002, 1, 1⟩ then none else some (runden10 (7 * monat / 2))

/-- § 48 Abs 1: 1 000,00 € im Sterbemonat ergeben 3 500,00 €. -/
theorem vierteljahr_beispiel : vierteljahrCent ⟨2026, 1, 1⟩ 100000 = some 350000 := by decide

/-- § 48 Abs 1 Satz 2 mit § 113k Satz 1: Ist das Sterbevierteljahr auf die Hinterbliebenenrente anzurechnen?
@key 10008166/p48/abs1/satz2 -/
def anrechnung (tod : Datum) : Bool := Datum.lt tod zeitpunktSterbevierteljahr

/-- Für Todesfälle ab dem 1. 7. 2015 wird nicht angerechnet. -/
theorem anrechnung_seit_2015 : anrechnung ⟨2015, 6, 30⟩ = true ∧ anrechnung ⟨2015, 7, 1⟩ = false := by decide

/-- § 48 Abs 2 KOVG: die Stellung zum Verstorbenen. -/
inductive VierteljahrStellung where
  /-- Ehegatte oder eingetragener Partner (§ 111 Abs 2). -/
  | ehegatte
  | waisenberechtigtesKind
  | andere
  deriving DecidableEq, Repr

/-- § 48 Abs 2 KOVG: Bezugsberechtigt sind nacheinander der Ehegatte und die waisenrentenberechtigten Kinder, die mit dem
Verstorbenen in häuslicher Gemeinschaft gelebt haben. Ein Kind kommt nur zum Zug, wenn kein selbst berechtigter Ehegatte
vorhanden ist (`ehegatteBerechtigtVorhanden`); andere Personen nie. Die Berechtigung besteht auch, wenn der Verstorbene beim Tod auf Dauer in einem Alters-
oder Pflegeheim war und seit der Aufnahme (`heimSeit`) nicht mehr als sechs Monate verstrichen sind. Eine frühere
Gemeinschaft verlangt der Wortlaut dafür nicht (VwGH 0792/70 zur früheren Fassung: Die Heimaufnahme auf Dauer hebt die
Gemeinschaft auf).
@key 10008166/p48/abs2 -/
def vierteljahrBerechtigt (tod : Datum) (stellung : VierteljahrStellung) (ehegatteBerechtigtVorhanden gemeinschaftBeimTod : Bool)
    (heimSeit : Option Datum) : Bool :=
  (match stellung with
    | .ehegatte => true
    | .waisenberechtigtesKind => !ehegatteBerechtigtVorhanden
    | .andere => false) &&
  (gemeinschaftBeimTod || match heimSeit with
    | some a => Datum.le tod (Datum.plusMonate a 6)
    | none => false)

/-- § 48 Abs 2: genau sechs Monate nach der Heimaufnahme noch berechtigt, einen Tag später nicht. -/
theorem kovg_heim_sechs_monate :
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .ehegatte false false (some ⟨2026, 1, 10⟩) = true ∧
    vierteljahrBerechtigt ⟨2026, 7, 11⟩ .ehegatte false false (some ⟨2026, 1, 10⟩) = false ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .ehegatte false false none = false ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .ehegatte false true none = true := by decide

/-- § 48 Abs 2: Der Ehegatte geht den Kindern vor, andere Personen sind nie berechtigt. -/
theorem kovg_vierteljahr_rangfolge :
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .ehegatte true true none = true ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .waisenberechtigtesKind true true none = false ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .waisenberechtigtesKind false true none = true ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .waisenberechtigtesKind false false none = false ∧
    vierteljahrBerechtigt ⟨2026, 7, 10⟩ .andere false true none = false := by decide

/-- § 48a Abs 1 KOVG: die Reihenfolge der Bezugsberechtigten einer fälligen, noch nicht ausgezahlten Geldleistung. -/
inductive Klasse where
  | ehegatte | leiblichesKind | wahlkind | stiefkind | vater | mutter | geschwister
  deriving DecidableEq, Repr

/-- Die Reihenfolge des § 48a Abs 1. -/
def reihenfolge : List Klasse := [.ehegatte, .leiblichesKind, .wahlkind, .stiefkind, .vater, .mutter, .geschwister]

/-- § 48a Abs 1: `personen` mit Klasse und der Voraussetzung (unterhaltspflichtig, unterhaltsberechtigt oder häusliche
Gemeinschaft beim Tod). Ergebnis: die erste Klasse mit einer berechtigten Person und deren Zahl (Kinder und Geschwister zu
gleichen Teilen); `none`: die Leistung fällt in den Nachlass.
@key 10008166/p48a/abs1 -/
def bezugsberechtigt (personen : List (Klasse × Bool)) : Option (Klasse × Nat) :=
  reihenfolge.findSome? fun k =>
    let n := (personen.filter fun p => p.1 == k && p.2).length
    if n = 0 then none else some (k, n)

/-- § 48a: Ehegatte vor Kind, ein Ehegatte ohne Bindung wird übergangen, zwei Geschwister teilen, sonst Nachlass. -/
theorem kovg_reihenfolge_beispiele :
    bezugsberechtigt [(.leiblichesKind, true), (.ehegatte, true)] = some (.ehegatte, 1) ∧
    bezugsberechtigt [(.ehegatte, false), (.leiblichesKind, true), (.leiblichesKind, true)] = some (.leiblichesKind, 2) ∧
    bezugsberechtigt [(.geschwister, true), (.geschwister, true), (.vater, false)] = some (.geschwister, 2) ∧
    bezugsberechtigt [(.mutter, false)] = none ∧ bezugsberechtigt [] = none := by decide

end AustrianLawLean.KOVG.Sterbefall
