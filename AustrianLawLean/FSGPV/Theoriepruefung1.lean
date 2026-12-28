import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.FSGPV.Pruefungsgebuehr15
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Theoretische Fahrprüfung (§§ 1 bis 5 FSG-PV)

Welche Module sind am Computer zu bestehen, wie werden sie gewertet, wer darf mündlich antreten?

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Fahrprüfungsverordnung (FSG-PV, BGBl. II Nr. 321/1997), Gesetzesnummer `10012725`: § 1 (`NOR40216798`) ab 1. Oktober 2019, § 2 (`NOR40147282`) ab 19. Jänner 2013, § 3 (`NOR40226744`) ab 1. Dezember 2020,
§ 4 (`NOR40147284`), § 5 (`NOR40172203`). Davor antwortet das Modell `offen` oder `none`.

§ 1 Abs 3 Sätze 1 und 6: „Der Erstbewerber um eine oder mehrere Lenkberechtigungsklassen (ausgenommen die Klasse AM) hat das Modul GW und das oder die klassenspezifische(n) Modul(e) zu absolvieren.“ „Im Fall einer Ausdehnung der Lenkberechtigung auf eine oder mehrere
weitere Klasse(n) ist (sind) – ausgenommen bei der Ausdehnung der Klasse AM auf andere Klassen – nur das (die) klassenspezifisch(en) Modul(e) der jeweils beantragte(n) Klasse(n) zu absolvieren.“

§ 2 Abs 1 und 2: „Eine Frage gilt nur dann als richtig beantwortet, wenn, im Falle daß es auch mehrere richtige Antworten gibt, alle erkannt und markiert worden sind; wird auch nur eine unrichtige Antwort markiert, so gilt die Frage als falsch beantwortet.“ „Wird eine Hauptfrage
richtig und die Zusatzfrage falsch beantwortet, so sind die Punkte für die Hauptfrage anzurechnen.“ „Ein Prüfungsmodul ist positiv absolviert, wenn mindestens 80 Prozent der höchstmöglichen Punkteanzahl erreicht worden ist.“

§ 3 Abs 6 Satz 1: „Die Behörde hat einer Person mit Verständnis- oder Leseschwierigkeiten auf deren Antrag die mündliche Ablegung der Prüfung zu bewilligen, wenn der Antragsteller durch ein psychologisches Gutachten nachweist, daß er nicht lesen oder gelesene Texte nicht verstehen kann.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Zur Theorieprüfung ist eine Entscheidung zum Ergebnisausdruck (§ 3 Abs 5) in `FSG/Fahrpruefungsverwaltung` verzeichnet (OGH RS0134466, `ECLI:AT:OGH0002:2023:RS0134466`); hier nicht wiederholt.
* **VwGH 2009/11/0062** (28. April 2011, `ECLI:AT:VWGH:2011:2009110062.X00`): Die Identität nach § 3 Abs 5 und § 14 Abs 1 konnte dort auch mit einer Aufenthaltsberechtigungskarte nach § 36b AsylG 1997 nachgewiesen werden (Übergangsrecht für vor dem 1. Mai 2004 gestellte Asylanträge). Nicht modelliert.
* Sonst ist zu §§ 1 bis 5 nichts gefunden: RIS-Abfrage der Norm ‚FSG-PV §1‘ (VwGH, auch ‚FSG-PV 1997 §1‘, und Landesverwaltungsgerichte) und ‚FSG-PV §1‘ bis ‚§5‘ (Justiz), je 0 Treffer außer dem OGH-Rechtssatz zu § 3.

## Befunde

* **Die mündliche Prüfung kostet zusätzlich:** Verwiesen wird auf den Betrag der praktischen Lkw- und Busprüfung, derzeit 90 Euro (`fsgpv_muendlich_kosten`).
* **Ein USB-Stick braucht mindestens 32 MB:** Mit kleineren Sticks genügt die Ausstattung der Prüfungsstelle nicht (`fsgpv_stelle_faelle`).

## Spannungen

**Wortlautfragen** (keine Entscheidung gefunden, deshalb keine Abweichung zwischen Wortlaut und Rechtsprechung):

* § 2 Abs 1 sagt nicht, was gilt, wenn die Hauptfrage falsch und die Zusatzfrage richtig ist: `zaehltHauptpunkte` gibt `offen`.
* § 1 Abs 3 sagt nicht, ob jemand, der nur die Klasse AM beantragt, eine Theorieprüfung nach diesen Modulen ablegt. Die Klasse AM regelt § 18 FSG (`FSG/Moped18`).
* § 11 Abs 6 FSG lässt die theoretische Prüfung 18 Monate gelten; § 1 Abs 3 Satz 2 behandelt jedes Modul als eigene Prüfung. Ob die 18 Monate je Modul laufen, ist nicht entschieden: welche Module noch zählen, ist Eingabe.
* § 3 Abs 6 Satz 4 verweist für die Kosten auf § 15 Abs 1 Z 3; diese Ziffer nennt die praktische Prüfung für C und D. Ob je Prüfung oder je Modul, sagt der Text nicht.
* § 3 Abs 5 Satz 6 sagt nicht, welche Tage Arbeitstage sind.
* § 1 Abs 3 Satz 7: Modul A gilt für A1, A2 und A, ohne Ausnahme für den Aufstieg von A1 oder A2. Ohne Prüfung geht der Aufstieg nach § 18a FSG (`FSG/Motorrad18a`); dann stellt sich die Frage nach Modulen nicht.

## Annahmen

* **Lesart:** ‚Erstbewerber‘ ist, wer außer AM keine Klasse besitzt (Satz 6 nimmt die Ausdehnung von AM ausdrücklich aus).
* **Lesart:** Der Kostenersatz für den mündlichen Fahrprüfer ist einmal der Betrag der Z 3.
* **Lesart:** ‚Arbeitstag‘ ist wie ein freier Tag nach dem Europäischen Fristenübereinkommen zu verstehen: Samstag, Sonntag und Feiertage zählen nicht.
* Die Zahl der Themenbereiche in §§ 4 und 5 ist aus dem Text gezählt. Die Themen selbst sind Prüfungsstoff (Katalog, nur der Rahmen).

## Nicht modelliert

* @nicht-modelliert 10012725/p1/abs1: Sachgebiete der Theorieprüfung (Inhalt, Katalog).
* @nicht-modelliert 10012725/p1/abs2: Form der Prüfung und Zufallsauswahl der Fragen; keine Rechnung.
* @nicht-modelliert 10012725/p1/abs3/satz2: Jedes Modul ist eine eigene Prüfung; die Folge steht in Satz 3.
* @nicht-modelliert 10012725/p1/abs3/satz4: Keine Reihenfolge der Module; es gibt nichts zu prüfen.
* @nicht-modelliert 10012725/p1/abs3/satz5: Keine Voraussetzung der Vorklasse für das klassenspezifische Modul; es gibt nichts zu prüfen.
* @nicht-modelliert 10012725/p3/abs1: Prüfungsstellen und Prüfungsserver; Organisation.
* @nicht-modelliert 10012725/p3/abs2/s1: Verwahrung, Netzwerk und Räume (teils Sollbestimmung); Organisation.
* @nicht-modelliert 10012725/p3/abs5/satz1: Bestellung der Aufsichtsperson.
* @nicht-modelliert 10012725/p3/abs5/satz3-5: Ablauf an der Prüfungsstelle (Identität, Start, Einsammeln).
* @nicht-modelliert 10012725/p3/abs5/satz7: Übermittlung des Antrags.
* @nicht-modelliert 10012725/p3/abs5/satz9: Übermittlung an die Behörde.
* @nicht-modelliert 10012725/p3/abs6/satz2: Wer die Fragen mündlich durchgeht; Organisation.
* @nicht-modelliert 10012725/p3/abs6/satz5: Keine Störung anderer Kandidaten.
* @nicht-modelliert 10012725/p4/z1-15: Themen des Moduls GW (Prüfungsstoff, Katalog; nur ihre Zahl steht in `themenZahl`).
* @nicht-modelliert 10012725/p5/abs1/z1-11: Themen der Klassen A (Prüfungsstoff, Katalog).
* @nicht-modelliert 10012725/p5/abs2/z1-10: Themen der Klasse B (Prüfungsstoff, Katalog).
* @nicht-modelliert 10012725/p5/abs3/z1-10: Themen der Klassen C1 und C (Prüfungsstoff, Katalog).
* @nicht-modelliert 10012725/p5/abs4/z1-6: Themen der Klassen D1 und D (Prüfungsstoff, Katalog).
* @nicht-modelliert 10012725/p5/abs5/z1-7: Themen der Module BE und E (Prüfungsstoff, Katalog).
* @nicht-modelliert 10012725/p5/abs6/z1-6: Themen der Klasse F (Prüfungsstoff, Katalog).
* Die Verlängerung der Prüfungszeit ‚entsprechend‘ (§ 3 Abs 6 und 8) hat keine Zahl.
* Ob die Hilfsperson nach § 3 Abs 7 Kosten verursacht, sagt die Verordnung nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 FSG-PV (Module je Klasse, Punkte, 80 Prozent, mündliche Prüfung, Prüfungsstelle) | `fsgpv_module_faelle`, `fsgpv_modul_grenze`, `fsgpv_frage_faelle`, `fsgpv_muendlich_faelle`, `fsgpv_muendlich_kosten`, `fsgpv_stelle_faelle`, `fsgpv_eintragung_grenzen`, `fsgpv_themenzahlen`, `fsgpv_theorie_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSGPV.Theoriepruefung1

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.Grundlagen

/-! ## Module (§ 1 Abs 3) -/

/-- Die Module des Fragenkatalogs. -/
inductive Modul where
  | GW | A | B | C | D | BE | E | F
  deriving DecidableEq, Repr

/-- Alle Module in der Reihenfolge des § 1 Abs 3 Satz 1. -/
def alleModule : List Modul := [.GW, .A, .B, .C, .D, .BE, .E, .F]

/-- Das klassenspezifische Modul einer Klasse: A1, A2, A haben das Modul A, C1 das Modul C, D1 das Modul D, CE, C1E, DE, D1E das Modul E. Für AM keines (`none`, § 1 Abs 3 Satz 1 nimmt AM aus).

* @key 10012725/p1/abs3/satz7
* @key 10012725/p1/abs3/satz8
* @key 10012725/p1/abs3/satz10 -/
def modulFuer : Klasse → Option Modul
  | .AM => none
  | .A1 | .A2 | .A => some .A
  | .B => some .B
  | .BE => some .BE
  | .C1 | .C => some .C
  | .D1 | .D => some .D
  | .CE | .C1E | .DE | .D1E => some .E
  | .F => some .F

/-- Die Klassen CE, C1E, DE, D1E. -/
def istEKlasse (k : Klasse) : Bool := k == .CE || k == .C1E || k == .DE || k == .D1E

/-- Braucht die beantragte Klasse `k` ihr klassenspezifisches Modul noch? Nicht bei C, wenn C1 vorhanden ist, nicht bei D, wenn D1 vorhanden ist (Ausdehnung C1 auf C, D1 auf D), und nicht bei einer E-Klasse, wenn schon eine E-Klasse vorhanden ist. -/
def klasseBraucht (vorhanden : List Klasse) (k : Klasse) : Bool :=
  !(k == .C && vorhanden.contains .C1) && !(k == .D && vorhanden.contains .D1) && !(istEKlasse k && vorhanden.any istEKlasse)

/-- Ist GW zu absolvieren? Erstbewerber: keine Klasse außer AM vorhanden und eine andere Klasse als AM beantragt. -/
def gwNoetig (angestrebt vorhanden : List Klasse) : Bool :=
  vorhanden.all (· == .AM) && angestrebt.any (· != .AM)

/-- § 1 Abs 3: Welche Module sind zu absolvieren, wenn `angestrebt` beantragt wird, `vorhanden` schon besessen wird und `bestanden` schon bestanden ist (und noch zählt)? Vor dem 1. Oktober 2019 `none`; nur AM beantragt: `none` (nicht geregelt).

* @key 10012725/p1/abs3/satz1
* @key 10012725/p1/abs3/satz3
* @key 10012725/p1/abs3/satz6
* @key 10012725/p1/abs3/satz9
* @key 10012725/p1/abs3/satz11
* @key 10012725/p1/abs3/satz12
* @key 10012725/p1/abs3/satz13 -/
def noetigeModule (tag : Datum) (angestrebt vorhanden : List Klasse) (bestanden : List Modul) : Option (List Modul) :=
  if Datum.lt tag ⟨2019, 10, 1⟩ || angestrebt.all (· == .AM) then none
  else some (alleModule.filter fun m =>
    !bestanden.contains m &&
      ((m == .GW && gwNoetig angestrebt vorhanden) ||
        angestrebt.any (fun k => modulFuer k == some m && klasseBraucht vorhanden k)))

/-- § 1 Abs 3 an Fällen: Erstbewerber B, A und B, Besitzer von AM, Ausdehnung B auf A2, C1 auf C, E nur einmal, BE neben einer E-Klasse, Wiederholung, Stichtag. -/
theorem fsgpv_module_faelle :
    noetigeModule ⟨2026, 12, 28⟩ [.B] [] [] = some [.GW, .B] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.A, .B] [] [] = some [.GW, .A, .B] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.B] [.AM] [] = some [.GW, .B] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.A2] [.B] [] = some [.A] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.B] [.F] [] = some [.B] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.C] [.B, .C1] [] = some [] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.C] [.B] [] = some [.C] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.D] [.B, .D1] [] = some [] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.CE, .DE] [.B, .C, .D] [] = some [.E] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.DE] [.B, .CE, .D] [] = some [] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.BE] [.B, .CE] [] = some [.BE] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.B] [] [.GW] = some [.B] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.B] [] [.B] = some [.GW] ∧
    noetigeModule ⟨2026, 12, 28⟩ [.AM] [] [] = none ∧
    noetigeModule ⟨2019, 9, 30⟩ [.B] [] [] = none ∧ noetigeModule ⟨2019, 10, 1⟩ [.B] [] [] = some [.GW, .B] := by
  decide +kernel

/-! ## Punkte und Zeit (§§ 1 Abs 4, 2) -/

/-- § 2 Abs 1 Satz 1 (gelesene Fassung ab 19. Jänner 2013): Ist eine Frage mit `richtige` richtigen Antworten richtig beantwortet, wenn davon `markiertRichtig` markiert wurden und `markiertFalsch` falsche? Unmögliche Eingaben (keine richtige Antwort, mehr richtige markiert als es gibt): `none`.

* @key 10012725/p2/abs1/satz1 -/
def frageRichtig (richtige markiertRichtig markiertFalsch : Nat) : Option Bool :=
  if richtige == 0 || decide (richtige < markiertRichtig) then none
  else some (markiertRichtig == richtige && markiertFalsch == 0)

/-- Alle richtigen und keine falsche: eine fehlende richtige oder eine falsche genügt für ‚falsch‘. -/
theorem fsgpv_frage_faelle :
    frageRichtig 2 2 0 = some true ∧ frageRichtig 2 1 0 = some false ∧ frageRichtig 2 2 1 = some false ∧ frageRichtig 2 3 0 = none ∧ frageRichtig 0 0 0 = none := by
  decide

/-- § 2 Abs 1 Sätze 2 und 3 (gelesene Fassung ab 19. Jänner 2013): Zählen die Punkte der Hauptfrage? Ist sie richtig, ja (auch bei falscher Zusatzfrage); ist beides falsch, nein; ist nur die Zusatzfrage richtig, sagt der Text nichts.

* @key 10012725/p2/abs1/satz2
* @key 10012725/p2/abs1/satz3 -/
def zaehltHauptpunkte (hauptRichtig zusatzRichtig : Bool) : Wertung :=
  if hauptRichtig then .ja else if zusatzRichtig then .offen else .nein

/-- § 2 Abs 2: Ist ein Modul bestanden? Mindestens 80 Prozent der höchstmöglichen Punkte, ganzzahlig gerechnet. Unmögliche Eingaben: `none`.

* @key 10012725/p2/abs2 -/
def modulBestanden (tag : Datum) (erreicht hoechst : Nat) : Option Bool :=
  if Datum.lt tag ⟨2013, 1, 19⟩ || hoechst == 0 || decide (hoechst < erreicht) then none
  else some (decide (4 * hoechst ≤ 5 * erreicht))

/-- § 2 Abs 2 beidseitig: 80 von 100 und 40 von 50 genügen, 79 und 39 nicht. -/
theorem fsgpv_modul_grenze :
    modulBestanden ⟨2026, 12, 28⟩ 80 100 = some true ∧ modulBestanden ⟨2026, 12, 28⟩ 79 100 = some false ∧
    modulBestanden ⟨2026, 12, 28⟩ 40 50 = some true ∧ modulBestanden ⟨2026, 12, 28⟩ 39 50 = some false ∧
    modulBestanden ⟨2026, 12, 28⟩ 101 100 = none ∧ modulBestanden ⟨2013, 1, 18⟩ 80 100 = none ∧
    zaehltHauptpunkte true false = .ja ∧ zaehltHauptpunkte false true = .offen ∧ zaehltHauptpunkte false false = .nein := by
  decide +kernel

/-- § 1 Abs 4 Satz 1: Genügt die Zahl der Hauptfragen eines Moduls (mindestens 20)?

* @key 10012725/p1/abs4/satz1 -/
def hauptfragenGenuegen (tag : Datum) (n : Nat) : Wertung := FSG.Stichtag.seit ⟨2019, 10, 1⟩ tag (ofBool (decide (20 ≤ n)))

/-- § 1 Abs 4 Satz 2 mit § 3 Abs 6 Satz 3 und Abs 8: Prüfungszeit eines Moduls in Minuten. 30, außer die Zeit ist zu verlängern (mündliche Form, Gehörlosigkeit oder starke Schwerhörigkeit): Dann nennt die Verordnung keine Zahl (`none`).

* @key 10012725/p1/abs4/satz2
* @key 10012725/p3/abs6/satz3
* @key 10012725/p3/abs8 -/
def pruefungszeitMinuten (tag : Datum) (muendlich gehoerlosOderStarkSchwerhoerig : Bool) : Option Nat :=
  if Datum.lt tag ⟨2020, 12, 1⟩ || muendlich || gehoerlosOderStarkSchwerhoerig then none else some 30

/-! ## Besondere Kandidaten, Prüfungsstelle (§ 3) -/

/-- § 3 Abs 6 Satz 1: Besteht ein Anspruch auf mündliche Ablegung nach dieser Bestimmung? Antrag und psychologisches Gutachten über Unvermögen zu lesen oder Gelesenes zu verstehen.

* @key 10012725/p3/abs6/satz1 -/
def anspruchMuendlich (tag : Datum) (antrag psychGutachten : Wertung) : Wertung :=
  FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (und antrag psychGutachten)

/-- § 3 Abs 6 Satz 4: Hat der Kandidat die zusätzlichen Kosten des Fahrprüfers zu ersetzen? Ja bei mündlicher Ablegung; die Höhe rechnet `kostenDesPrueferCent`.

* @key 10012725/p3/abs6/satz4 -/
def kostenDesPrueferZuErsetzen (tag : Datum) (muendlichBewilligt : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (ofBool muendlichBewilligt)

/-- § 3 Abs 6 Satz 4: Kostenersatz in Cent für den beigestellten Fahrprüfer. **Lesart:** einmal der Betrag des § 15 Abs 1 Z 3, obwohl diese Ziffer die praktische Prüfung nennt. Ohne mündliche Form nichts; vor dem 1. Dezember 2020 `none`.

* @key 10012725/p3/abs6/satz4 -/
def kostenDesPrueferCent (tag : Datum) (muendlichBewilligt : Bool) : Option Nat :=
  if Datum.lt tag ⟨2020, 12, 1⟩ then none
  else if muendlichBewilligt then Pruefungsgebuehr15.tarifCent tag .lkwBus else some 0

/-- Der Kostenersatz: 90 Euro bei mündlicher Form, sonst nichts; vor der gelesenen Fassung `none`. -/
theorem fsgpv_muendlich_kosten :
    kostenDesPrueferCent ⟨2026, 12, 28⟩ true = some 9000 ∧ kostenDesPrueferCent ⟨2026, 12, 28⟩ false = some 0 ∧
    kostenDesPrueferCent ⟨2020, 12, 1⟩ true = some 9000 ∧ kostenDesPrueferCent ⟨2020, 11, 30⟩ true = none := by
  decide +kernel

/-- § 3 Abs 7: Ist eine geeignete Person beizustellen? Wenn wegen körperlicher Behinderung der Computer nicht bedient werden kann.

* @key 10012725/p3/abs7 -/
def hilfspersonBeizustellen (tag : Datum) (koerperlicheBehinderung kannComputerBedienen : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (ofBool (koerperlicheBehinderung && !kannComputerBedienen))

/-- Mündliche Prüfung: nur mit beidem; Kosten nur bei mündlicher Form; Hilfsperson nur bei körperlicher Behinderung mit Unvermögen. -/
theorem fsgpv_muendlich_faelle :
    anspruchMuendlich ⟨2026, 12, 28⟩ .ja .ja = .ja ∧ anspruchMuendlich ⟨2026, 12, 28⟩ .ja .nein = .nein ∧ anspruchMuendlich ⟨2026, 12, 28⟩ .nein .ja = .nein ∧
    anspruchMuendlich ⟨2026, 12, 28⟩ .ja .offen = .offen ∧ anspruchMuendlich ⟨2020, 11, 30⟩ .ja .ja = .offen ∧
    kostenDesPrueferZuErsetzen ⟨2026, 12, 28⟩ true = .ja ∧ kostenDesPrueferZuErsetzen ⟨2026, 12, 28⟩ false = .nein ∧
    hilfspersonBeizustellen ⟨2026, 12, 28⟩ true false = .ja ∧ hilfspersonBeizustellen ⟨2026, 12, 28⟩ true true = .nein ∧ hilfspersonBeizustellen ⟨2026, 12, 28⟩ false false = .nein ∧
    pruefungszeitMinuten ⟨2026, 12, 28⟩ false false = some 30 ∧ pruefungszeitMinuten ⟨2026, 12, 28⟩ true false = none ∧ pruefungszeitMinuten ⟨2026, 12, 28⟩ false true = none ∧
    hauptfragenGenuegen ⟨2026, 12, 28⟩ 20 = .ja ∧ hauptfragenGenuegen ⟨2026, 12, 28⟩ 19 = .nein := by
  decide +kernel

/-- Ausstattung einer Prüfungsstelle. -/
structure Pruefungsstelle where
  verwaltungscomputerMitInternet : Nat
  pruefplaetze : Nat
  usbSticks : Nat
  /-- Kleinste Speicherkapazität der USB-Sticks in MB. -/
  usbKapazitaetMB : Nat
  drucker : Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Z 1 bis 4: Erfüllt die Fahrschule die Ausstattung für die Ermächtigung? Mindestens ein Verwaltungscomputer, sechs Prüfplätze, ein USB-Stick mit zumindest 32 MB je Platz, ein Drucker.

* @key 10012725/p3/abs2/satz1
* @key 10012725/p3/abs2/z1
* @key 10012725/p3/abs2/z2
* @key 10012725/p3/abs2/z3
* @key 10012725/p3/abs2/z4 -/
def ausstattungErfuellt (tag : Datum) (p : Pruefungsstelle) : Wertung :=
  FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (ofBool (decide (1 ≤ p.verwaltungscomputerMitInternet) && decide (6 ≤ p.pruefplaetze) && decide (p.pruefplaetze ≤ p.usbSticks) && decide (32 ≤ p.usbKapazitaetMB) && decide (1 ≤ p.drucker)))

/-- § 3 Abs 3: Darf die Landespolizeidirektion Wien ohne Ermächtigung eine Prüfungsstelle mit so vielen Plätzen einrichten (höchstens 15)?

* @key 10012725/p3/abs3 -/
def wienStelleZulaessig (tag : Datum) (plaetze : Nat) : Wertung := FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (ofBool (decide (plaetze ≤ 15)))

/-- § 3 Abs 4: Muss die ermächtigte Prüfungsstelle den Kandidaten annehmen und ihm vorher Üben auf ihren Geräten ermöglichen? Ja, wenn die Behörde ihn zugewiesen hat, gleich wo er ausgebildet wurde. Sonst sagt der Text nichts.

* @key 10012725/p3/abs4/satz1
* @key 10012725/p3/abs4/satz2 -/
def mussAnnehmen (tag : Datum) (ermaechtigt behoerdeZugewiesen : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (if ermaechtigt && behoerdeZugewiesen then .ja else .offen)

/-- § 3 Abs 5 Satz 2: Muss die Fahrschule eine Aufsichtsperson anfordern? Ab sechs Kandidaten; darunter sagt der Satz nichts.

* @key 10012725/p3/abs5/satz2 -/
def aufsichtAnzufordern (tag : Datum) (kandidaten : Nat) : Wertung := FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (if 6 ≤ kandidaten then .ja else .offen)

/-- § 3 Abs 5 Satz 8: Ist die Prüfung anzurechnen? Bei falscher Prüfsumme nicht; sonst sagt dieser Satz nichts.

* @key 10012725/p3/abs5/satz8 -/
def anzurechnen (tag : Datum) (pruefsummeRichtig : Bool) : Wertung := FSG.Stichtag.seit ⟨2020, 12, 1⟩ tag (if pruefsummeRichtig then .offen else .nein)

/-- Ausstattung an der Grenze, Wien 15 Plätze, Annahme, Aufsicht ab sechs, Prüfsumme. -/
theorem fsgpv_stelle_faelle :
    ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨1, 6, 6, 32, 1⟩ = .ja ∧ ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨1, 5, 5, 32, 1⟩ = .nein ∧ ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨1, 6, 6, 31, 1⟩ = .nein ∧ ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨1, 6, 5, 32, 1⟩ = .nein ∧
    ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨0, 6, 6, 32, 1⟩ = .nein ∧ ausstattungErfuellt ⟨2026, 12, 28⟩ ⟨1, 6, 6, 32, 0⟩ = .nein ∧
    wienStelleZulaessig ⟨2026, 12, 28⟩ 15 = .ja ∧ wienStelleZulaessig ⟨2026, 12, 28⟩ 16 = .nein ∧
    mussAnnehmen ⟨2026, 12, 28⟩ true true = .ja ∧ mussAnnehmen ⟨2026, 12, 28⟩ true false = .offen ∧ mussAnnehmen ⟨2026, 12, 28⟩ false true = .offen ∧
    aufsichtAnzufordern ⟨2026, 12, 28⟩ 6 = .ja ∧ aufsichtAnzufordern ⟨2026, 12, 28⟩ 5 = .offen ∧
    anzurechnen ⟨2026, 12, 28⟩ false = .nein ∧ anzurechnen ⟨2026, 12, 28⟩ true = .offen := by
  decide +kernel

/-! ## Eintragung des Ergebnisses (§ 3 Abs 5) -/

/-- § 3 Abs 5 Satz 6: Ist das Ergebnis rechtzeitig ins Führerscheinregister eingetragen? Spätestens am nächsten Arbeitstag nach der Prüfung (**Lesart:** freie Tage wie nach dem Europäischen Fristenübereinkommen; hängt das Ende am Karfreitag, `offen`). Ein Eintrag vor der Prüfung: `offen`.

* @key 10012725/p3/abs5/satz6 -/
def eintragungRechtzeitig (pruefung eintragung : Datum) : Wertung :=
  if Datum.lt eintragung pruefung || Datum.lt pruefung ⟨2020, 12, 1⟩ then .offen
  else (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) (Datum.folgetag pruefung).toTag).rechtzeitig eintragung.toTag

/-- Prüfung am Freitag, 11. Dezember 2026: Montag zählt noch, Dienstag nicht mehr. -/
theorem fsgpv_eintragung_grenzen :
    eintragungRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 14⟩ = .ja ∧ eintragungRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 15⟩ = .nein ∧
    eintragungRechtzeitig ⟨2026, 12, 9⟩ ⟨2026, 12, 10⟩ = .ja ∧ eintragungRechtzeitig ⟨2026, 12, 9⟩ ⟨2026, 12, 11⟩ = .nein ∧
    eintragungRechtzeitig ⟨2027, 3, 25⟩ ⟨2027, 3, 30⟩ = .offen ∧
    eintragungRechtzeitig ⟨2026, 12, 9⟩ ⟨2026, 12, 9⟩ = .ja ∧ eintragungRechtzeitig ⟨2026, 12, 9⟩ ⟨2026, 12, 8⟩ = .offen ∧
    eintragungRechtzeitig ⟨2020, 12, 1⟩ ⟨2020, 12, 1⟩ = .ja ∧ eintragungRechtzeitig ⟨2020, 11, 30⟩ ⟨2020, 11, 30⟩ = .offen := by
  decide +kernel

/-! ## Rahmen des Prüfungsstoffs (§§ 4, 5) -/

/-- §§ 4 und 5 (gelesene Fassungen NOR40147284 und NOR40172203): Zahl der Themenbereiche je Modul (nur der Rahmen; die Themen sind Katalog). § 4: GW 15; § 5 Abs 1 bis 6: A 11, B 10, C 10, D 6, BE und E je 7, F 6.

* @key 10012725/p4/t1
* @key 10012725/p5/abs1/satz1
* @key 10012725/p5/abs2/satz1
* @key 10012725/p5/abs3/satz1
* @key 10012725/p5/abs4/satz1
* @key 10012725/p5/abs5/satz1
* @key 10012725/p5/abs6/satz1 -/
def themenZahl : Modul → Nat
  | .GW => 15
  | .A => 11
  | .B => 10
  | .C => 10
  | .D => 6
  | .BE => 7
  | .E => 7
  | .F => 6

/-- Die Themenzahl je Modul; zusammen 72 (BE und E teilen sich die sieben Themen des Abs 5). -/
theorem fsgpv_themenzahlen :
    alleModule.map themenZahl = [15, 11, 10, 10, 6, 7, 7, 6] := by
  decide

/-! ## Grenzen -/

/-- Stichtage (Tag davor und erster Tag), Randwerte der Punkte und die Module aller Klassen. -/
theorem fsgpv_theorie_grenzen :
    modulBestanden ⟨2013, 1, 19⟩ 80 100 = some true ∧ modulBestanden ⟨2026, 12, 28⟩ 1 1 = some true ∧ modulBestanden ⟨2026, 12, 28⟩ 0 0 = none ∧
    hauptfragenGenuegen ⟨2019, 10, 1⟩ 20 = .ja ∧ hauptfragenGenuegen ⟨2019, 9, 30⟩ 20 = .offen ∧
    pruefungszeitMinuten ⟨2020, 12, 1⟩ false false = some 30 ∧ pruefungszeitMinuten ⟨2020, 11, 30⟩ false false = none ∧
    anspruchMuendlich ⟨2020, 12, 1⟩ .ja .ja = .ja ∧
    kostenDesPrueferZuErsetzen ⟨2020, 12, 1⟩ true = .ja ∧ kostenDesPrueferZuErsetzen ⟨2020, 11, 30⟩ true = .offen ∧
    hilfspersonBeizustellen ⟨2020, 12, 1⟩ true false = .ja ∧ hilfspersonBeizustellen ⟨2020, 11, 30⟩ true false = .offen ∧
    ausstattungErfuellt ⟨2020, 12, 1⟩ ⟨1, 6, 6, 32, 1⟩ = .ja ∧ ausstattungErfuellt ⟨2020, 11, 30⟩ ⟨1, 6, 6, 32, 1⟩ = .offen ∧
    wienStelleZulaessig ⟨2020, 12, 1⟩ 15 = .ja ∧ wienStelleZulaessig ⟨2020, 11, 30⟩ 15 = .offen ∧
    mussAnnehmen ⟨2020, 12, 1⟩ true true = .ja ∧ mussAnnehmen ⟨2020, 11, 30⟩ true true = .offen ∧
    aufsichtAnzufordern ⟨2020, 12, 1⟩ 6 = .ja ∧ aufsichtAnzufordern ⟨2020, 11, 30⟩ 6 = .offen ∧
    anzurechnen ⟨2020, 12, 1⟩ false = .nein ∧ anzurechnen ⟨2020, 11, 30⟩ false = .offen ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].map modulFuer =
      [none, some .A, some .A, some .A, some .B, some .BE, some .C, some .E, some .C, some .E, some .D, some .E, some .D, some .E, some .F] ∧
    klasseBraucht [.D1] .B = true ∧ klasseBraucht [] .D = true ∧ klasseBraucht [] .C = true := by
  decide +kernel

end AustrianLawLean.FSGPV.Theoriepruefung1
