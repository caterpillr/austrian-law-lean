import AustrianLawLean.AktG.PruefungAnmeldung
import AustrianLawLean.PSG.Stiftungserklaerung

/-!
# Entstehung der Privatstiftung: Errichtung, Stiftungskurator, Gründungsprüfung und Firmenbuch (§§ 7, 8 und 11 bis 13 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 7 (`NOR12037013`), § 8 (`NOR12037014`), § 11 (`NOR12037017`), § 12 (`NOR12036411`), § 13 (`NOR12037019`).

* **Zwei Schritte:** Mit der Stiftungserklärung ist die Privatstiftung errichtet. Als eigene Rechtsperson gibt es sie erst, wenn sie im Firmenbuch steht.
* **Wer vorher für sie handelt, haftet selbst.**
* **Auch im Testament** kann man eine Privatstiftung errichten. Kommt sie nicht in Gang, bestellt das Gericht einen Stiftungskurator.
* **Gründungsprüfung:** Sie ist nötig, wenn die 70 000 Euro nicht in Euro-Geld aufgebracht werden, sondern etwa mit einem Grundstück oder mit Anteilen.
* **Stirbt der Stifter** nach der Stiftungserklärung, wird die Privatstiftung trotzdem eingetragen.

Zum Vergleich mit früher dient § 12 (`NOR12037018`); bis Ende 1993 sprach Z 3 von einer Bank statt von einem Kreditinstitut.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 7 bis 13 (Justiz). 6 Ob 148/15f ist in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0115634:** Schon vor der Eintragung kann die Privatstiftung als »"Vorstiftung"« Verträge schließen, vertreten durch ihre Organe.
* **OGH RS0131233:** Wer vor der Eintragung handelt, haftet auch für die Kosten eines Prozesses.
* **OGH RS0130465 und RS0130466** (6 Ob 148/15f): Gibt es schon einen Vorstand, vertritt der Kurator die Privatstiftung nicht. Bestellt werden kann er trotzdem, um den Vorstand zu überwachen und auf die Eintragung hinzuwirken. Umgesetzt in `aufgabenDesKurators`.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 7, 8 und 11 bis 13.

## Befunde

* **50 000 Euro in Geld und ein Bild dazu: Es braucht eine Prüfung** (`psg_gruendungspruefung`). Entscheidend ist, ob schon das Geld allein für das Mindestvermögen reicht.
* **Wer den Kurator bezahlt, hängt vom Ergebnis ab** (`psg_kostenschuldner`): die Privatstiftung, wenn sie entsteht; sonst der Erbe, bei einem Gründungsprüfer der Stifter.
* **Fremdwährung zählt wie eine Sache:** Dollar auf dem Konto ersparen die Prüfung nicht.

## Auslegung

* **§ 7 Abs 2:** Am Tag der Eintragung selbst ist offen, ob vorher oder nachher gehandelt wurde.
* **§ 8 Abs 3:** Ist noch kein Vorstand bestellt, ist die Eintragung in der Regel nicht rechtzeitig zu erwarten. Das Modell nimmt die Erwartung als Eingabe.
* **§ 8 Abs 5, § 11 Abs 4:** Solange nicht feststeht, ob die Privatstiftung entsteht, steht der Schuldner nicht fest (`none`).
* **§ 11 Abs 4:** Der Gründungsprüfer bekommt „Barauslagen“ ersetzt, nach § 27 Abs 2 AktG nur die notwendigen. Das Gericht bestimmt die Beträge, und gegen die Entscheidung zweiter Instanz gibt es kein Rechtsmittel (`AktG.PruefungAnmeldung.rekursGegenEntlohnung27`). Die Erläuterungen sprechen dagegen von einer Klage.
* **§ 12 Abs 2 Z 3:** Das Gesetz verlangt die Bestätigung der Bank für den „Geldbetrag“. Ob das auch Fremdwährung meint, sagt es nicht. Fehlt sie dafür, meldet das Modell einen offenen Punkt.
* **§ 12 Abs 2:** Die Liste ist nach den Erläuterungen nicht vollständig: Dazu kommen der Nachweis der Bestellung und die Musterzeichnung (`PSG.Stiftungsvorstand.beilagen`).

## Zeitlicher Bereich

Das Gesetz gilt seit 1. September 1993. Alle Bestimmungen dieses Moduls sind seither inhaltlich gleich. Nur der Betrag des Mindestvermögens war bis Ende 2001 ein anderer (`PSG.Stiftungserklaerung.mindestvermoegenAm`); die Gründungsprüfung ist hier für die Zeit ab 2002 gerechnet.

## Nicht modelliert

* @nicht-modelliert p11/abs3/satz1: Wem der Prüfungsbericht vorzulegen ist (Stifter und Vorstand); keine Bedingung.
* @nicht-modelliert p13/abs1: Privatstiftungen gehören ins Firmenbuch; die Folge steht in § 7 Abs 1.
* @nicht-modelliert p13/abs2: Zuständig ist das Firmenbuchgericht am Sitz (siehe `JN.Firmenbuchgericht`).
* Wann die Entstehung „unmöglich“ ist; das ist eine Wertung. Nach den Erläuterungen ist ‚kein zu strenger Maßstab anzulegen‘.
* Die Eintragungen nach § 3 FBG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 11, 12 und 13 PSG, OGH RS0115634, RS0131233, RS0130465, RS0130466 (Errichtung und Eintragung, Haftung vor der Eintragung, Stiftungskurator, Gründungsprüfung, Beilagen, Eintragungen, Tod des Stifters) | `psg_entstehung`, `psg_handelndenhaftung`, `psg_kurator`, `psg_kurator_aufgaben`, `psg_kostenschuldner`, `psg_gruendungspruefung`, `psg_anmeldung`, `psg_eintragungen`

namespace AustrianLawLean.PSG.Entstehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.PruefungAnmeldung (Instanz27)

/-! ## Errichtung und Eintragung (§§ 7, 8 Abs 1, 13 Abs 4) -/

/-- Wie die Privatstiftung errichtet wird. -/
inductive Art where
  | unterLebenden
  /-- Von Todes wegen, durch letztwillige Stiftungserklärung (§ 8 Abs 1). -/
  | vonTodesWegen
  deriving DecidableEq, Repr

/-- Wie weit die Gründung ist. -/
inductive Phase where
  /-- Es gibt noch keine wirksame Stiftungserklärung. -/
  | nichtErrichtet
  /-- Errichtet, aber noch nicht eingetragen (Vorstiftung). -/
  | errichtet
  /-- Im Firmenbuch eingetragen. -/
  | entstanden
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1, § 8 Abs 1, § 13 Abs 4 Satz 1:** Wie weit ist die Gründung? Eine letztwillige Stiftungserklärung wirkt erst mit dem Tod des Stifters.
    Stirbt der Stifter einer Stiftung unter Lebenden, ändert das nichts. Eine Eintragung ohne Stiftungserklärung oder zu Lebzeiten bei einer Stiftung von
    Todes wegen ist als Eingabe ausgeschlossen (`none`).
    * @key p7/abs1
    * @key p8/abs1
    * @key p13/abs4/satz1 -/
def phase (art : Art) (erklaerungAbgegeben stifterVerstorben eingetragen : Bool) : Option Phase :=
  let errichtet := erklaerungAbgegeben && (art = .unterLebenden || stifterVerstorben)
  if eingetragen then (if errichtet then some .entstanden else none)
  else some (if errichtet then .errichtet else .nichtErrichtet)

/-- **§ 7 Abs 2:** Haften die Handelnden für eine Handlung im Namen der Privatstiftung? Ja, zur ungeteilten Hand, wenn sie vor der Eintragung liegt.
    `eingetragenAm`: `none`, wenn sie noch nicht eingetragen ist.
    * @key p7/abs2 -/
def handelndenhaftung (imNamenDerPrivatstiftung : Bool) (handlung : KalenderTag) (eingetragenAm : Option KalenderTag) : Ausgang :=
  if !imNamenDerPrivatstiftung then .nichtGeregelt
  else match eingetragenAm with
    | none => .besteht
    | some e => if Datum.lt handlung.1 e.1 then .besteht else if handlung.1 = e.1 then .offen else .nichtGeregelt

/-! ## Stiftungskurator (§ 8 Abs 2 bis 5, § 13 Abs 4) -/

/-- **§ 8 Abs 2:** Muss das Gericht den ersten Vorstand im Verlassenschaftsverfahren verständigen?
    * @key p8/abs2 -/
def vorstandVerstaendigen (letztwilligeErklaerungLiegtVor ersterVorstandBestellt : Bool) : Ausgang :=
  folgeWenn (ofBool (letztwilligeErklaerungLiegtVor && ersterVorstandBestellt))

/-- **§ 8 Abs 3, § 13 Abs 4 Satz 2:** Muss das Gericht einen Stiftungskurator bestellen? Bei einer Stiftung von Todes wegen, und wenn der Stifter nach der
    Stiftungserklärung gestorben ist, sobald die Eintragung nicht in angemessener Frist zu erwarten ist.
    * @key p8/abs3/satz1
    * @key p13/abs4/satz2 -/
def kuratorBestellen (art : Art) (erklaerungAbgegeben stifterVerstorben eingetragen : Bool) (rechtzeitigZuErwarten : Wertung) : Option Ausgang :=
  (phase art erklaerungAbgegeben stifterVerstorben eingetragen).map fun p =>
    folgeWenn (und (ofBool (p = .errichtet && stifterVerstorben)) rechtzeitigZuErwarten.nicht)

/-- Was der Stiftungskurator zu tun hat. -/
inductive Aufgabe where
  /-- Z 1: dafür sorgen, dass die Privatstiftung entsteht. -/
  | entstehungFoerdern
  /-- Z 1: den ersten Stiftungsvorstand bestellen. -/
  | vorstandBestellen
  /-- Z 1: den ersten Aufsichtsrat bestellen. -/
  | aufsichtsratBestellen
  /-- Den schon bestellten ersten Vorstand überwachen (OGH RS0130466). -/
  | vorstandUeberwachen
  /-- Z 2: das gewidmete Vermögen einfordern und verwalten. -/
  | vermoegenEinfordernUndVerwalten
  deriving DecidableEq, Repr

/-- **§ 8 Abs 3 Z 1 und 2 mit OGH RS0130465 und RS0130466:** Die Aufgaben des Stiftungskurators. Ist der Vorstand bestellt, darf er das Vermögen nicht mehr
    einfordern oder verwalten; dafür überwacht er ihn.
    * @key p8/abs3/z1
    * @key p8/abs3/z2 -/
def aufgabenDesKurators (vorstandBestellt aufsichtsratNoetig aufsichtsratBestellt : Bool) : List Aufgabe :=
  [.entstehungFoerdern] ++ (if vorstandBestellt then [.vorstandUeberwachen] else [.vorstandBestellen]) ++
  (if aufsichtsratNoetig && !aufsichtsratBestellt then [.aufsichtsratBestellen] else []) ++
  (if vorstandBestellt then [] else [.vermoegenEinfordernUndVerwalten])

/-- **§ 8 Abs 4:** Muss das Gericht den Kurator entheben?
    * @key p8/abs4 -/
def kuratorEntheben (entstanden : Bool) (entstehungUnmoeglich : Wertung) : Ausgang :=
  folgeWenn (oder (ofBool entstanden) entstehungUnmoeglich)

/-! ## Kosten (§ 8 Abs 5, § 11 Abs 4) -/

/-- Wer Kosten verlangt. -/
inductive Glaeubiger where
  | stiftungskurator
  | gruendungspruefer
  deriving DecidableEq, Repr

/-- Wie die Gründung ausgegangen ist. -/
inductive Ergebnis where
  | entstanden
  | gescheitert
  | nochOffen
  deriving DecidableEq, Repr

/-- Wer zahlt. -/
inductive Schuldner where
  | privatstiftung
  | stifter
  | rechtsnachfolgerDesStifters
  deriving DecidableEq, Repr

/-- **§ 8 Abs 5 Satz 4, § 11 Abs 4 Satz 3:** Wer schuldet Barauslagen und Entlohnung? `none`, solange der Ausgang der Gründung nicht feststeht.
    * @key p8/abs5/satz4
    * @key p11/abs4/satz3 -/
def kostenschuldner (g : Glaeubiger) : Ergebnis → Option Schuldner
  | .nochOffen => none
  | .entstanden => some .privatstiftung
  | .gescheitert => some (match g with | .stiftungskurator => .rechtsnachfolgerDesStifters | .gruendungspruefer => .stifter)

/-- **§ 8 Abs 5 Satz 1 und 2, § 11 Abs 4 Satz 1:** Der Betrag: Barauslagen und angemessene Entlohnung, die das Gericht bestimmt (Cent). `none`, solange das
    Gericht die Entlohnung nicht bestimmt hat.
    * @key p8/abs5/satz1
    * @key p8/abs5/satz2
    * @key p11/abs4/satz1 -/
def kostenbetrag (barauslagen : Nat) (entlohnungVomGericht : Option Nat) : Option Nat := entlohnungVomGericht.map (barauslagen + ·)

/-- **§ 8 Abs 5 Satz 3, § 11 Abs 4 Satz 2 mit § 27 Abs 2 AktG:** Gibt es gegen die Bestimmung der Kosten ein Rechtsmittel? Gegen die erste Instanz ja, gegen die
    zweite nein. Für den Gründungsprüfer rechnet § 27 Abs 2 AktG (ab 1. August 2011).
    * @key p8/abs5/satz3
    * @key p11/abs4/satz2 -/
def rekursGegenKosten (g : Glaeubiger) (tag : KalenderTag) (i : Instanz27) : Option Ausgang :=
  match g with
  | .gruendungspruefer => AktG.PruefungAnmeldung.rekursGegenEntlohnung27 tag.1 i
  | .stiftungskurator => if Datum.lt tag.1 ⟨1993, 9, 1⟩ then none else some (match i with | .erste => .besteht | .zweite => .ausgeschlossen)

/-! ## Gründungsprüfung (§ 11) -/

/-- Das gewidmete Vermögen (Cent). -/
structure Widmung where
  /-- Geld in inländischer Währung. -/
  geldInEuro : Nat
  /-- Wert von allem anderen: Fremdwährung, Grundstücke, Anteile, Bilder. -/
  anderesVermoegen : Nat
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1:** Ist eine Gründungsprüfung nötig? Ja, wenn das Geld in inländischer Währung nicht schon allein das Mindestvermögen erreicht.
    * @key p11/abs1 -/
def Widmung.gruendungspruefungNoetig (w : Widmung) : Bool := decide (w.geldInEuro < Privatstiftung.mindestvermoegen)

/-- **§ 4, § 11 Abs 1:** Erreicht das gewidmete Vermögen das Mindestvermögen?
    * @key p11/abs1 -/
def Widmung.genuegt (w : Widmung) : Bool := decide (Privatstiftung.mindestvermoegen ≤ w.geldInEuro + w.anderesVermoegen)

/-- Wer das Gericht bei einem Streit über die Prüfung anruft. -/
inductive Antragsteller11 where
  | stiftungsvorstand
  | gruendungspruefer
  | andere
  deriving DecidableEq, Repr

/-- **§ 11 Abs 3 Satz 2:** Entscheidet das Gericht über die Meinungsverschiedenheit zwischen Prüfer und Vorstand?
    * @key p11/abs3/satz2 -/
def gerichtEntscheidetStreit : Antragsteller11 → Ausgang
  | .stiftungsvorstand | .gruendungspruefer => .besteht
  | .andere => .nichtGeregelt

/-! ## Anmeldung (§ 12) -/

/-- Die Bestätigung über eingezahltes Geld (§ 12 Abs 2 Z 3). -/
structure Bankbestaetigung where
  /-- Kreditinstitut mit Sitz im Inland. -/
  sitzImInland : Bool
  /-- Eingezahlt auf ein Konto der Privatstiftung oder des Stiftungsvorstands. -/
  richtigesKonto : Bool
  /-- Zur freien Verfügung des Stiftungsvorstands. -/
  freieVerfuegung : Bool
  deriving DecidableEq, Repr

/-- Ob auch Fremdwährung gewidmet ist und ob eine Bank sie bestätigt. -/
inductive Fremdwaehrung where
  | keine
  | bestaetigt
  | nichtBestaetigt
  deriving DecidableEq, Repr

/-- Was mit der Anmeldung vorgelegt wird. -/
structure Anmeldung where
  /-- Vom ersten Stiftungsvorstand angemeldet (Abs 1). -/
  durchErstenVorstand : Bool
  /-- Stiftungsurkunde in öffentlich beglaubigter Abschrift. -/
  stiftungsurkunde : Bool
  /-- Mitglieder des Stiftungsvorstands. -/
  mitglieder : Nat
  /-- Mitglieder, die öffentlich beglaubigt erklärt haben, dass sie frei über das Vermögen verfügen. -/
  erklaerungen : Nat
  widmung : Widmung
  /-- Für das Geld in Euro. -/
  bankbestaetigung : Option Bankbestaetigung
  fremdwaehrung : Fremdwaehrung
  /-- Prüfungsbericht des Gründungsprüfers. -/
  pruefungsbericht : Bool
  deriving DecidableEq, Repr

/-- Was an der Anmeldung fehlt. -/
inductive Mangel where
  | nichtVomErstenVorstand
  | stiftungsurkunde
  | erklaerungAllerMitglieder
  | bankbestaetigung
  /-- Offen, ob eine Bestätigung für die Fremdwährung nötig ist. -/
  | bankbestaetigungFremdwaehrungOffen
  | pruefungsbericht
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1 und 2 Z 1 bis 4:** Was fehlt der Anmeldung? Die Bankbestätigung braucht es nur für gewidmetes Geld, den Prüfungsbericht nur bei einer
    Gründungsprüfung. `none` bei mehr Erklärungen als Mitgliedern oder Fremdwährung ohne anderes Vermögen als Euro.
    * @key p12/abs1
    * @key p12/abs2/satz1
    * @key p12/abs2/z1
    * @key p12/abs2/z2
    * @key p12/abs2/z3
    * @key p12/abs2/z4 -/
def Anmeldung.maengel (a : Anmeldung) : Option (List Mangel) :=
  if a.mitglieder < a.erklaerungen || (a.fremdwaehrung ≠ .keine && a.widmung.anderesVermoegen = 0) then none else some <|
  (if a.durchErstenVorstand then [] else [.nichtVomErstenVorstand]) ++
  (if a.stiftungsurkunde then [] else [.stiftungsurkunde]) ++
  (if 0 < a.mitglieder && a.mitglieder = a.erklaerungen then [] else [.erklaerungAllerMitglieder]) ++
  (if a.widmung.geldInEuro = 0 || a.bankbestaetigung = some ⟨true, true, true⟩ then [] else [.bankbestaetigung]) ++
  (if a.fremdwaehrung = .nichtBestaetigt then [.bankbestaetigungFremdwaehrungOffen] else []) ++
  (if a.widmung.gruendungspruefungNoetig && !a.pruefungsbericht then [.pruefungsbericht] else [])

/-! ## Eintragungen (§ 13 Abs 3) -/

/-- Was zusätzlich zu den Angaben nach § 3 FBG eingetragen wird. -/
inductive Eintragung where
  | angabenNachFBG
  | kurzeAngabeDesZwecks
  | datumDerStiftungsurkunde
  | datumDerZusatzurkunde
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 13 Abs 3:** Was im Firmenbuch steht. Den Inhalt der Zusatzurkunde sieht man dort nicht, aber dass es sie gibt.
    * @key p13/abs3/satz1
    * @key p13/abs3/satz2
    * @key p13/abs3/z1
    * @key p13/abs3/z2
    * @key p13/abs3/z3
    * @key p13/abs3/z4 -/
def eintragungen (zusatzurkunde aufsichtsrat : Bool) : List Eintragung :=
  [.angabenNachFBG, .kurzeAngabeDesZwecks, .datumDerStiftungsurkunde] ++ (if zusatzurkunde then [.datumDerZusatzurkunde] else []) ++
  (if aufsichtsrat then [.aufsichtsrat] else [])

/-! ## Sätze und Beispiele -/

/-- **§ 7 Abs 1, § 8 Abs 1, § 13 Abs 4:** Die Privatstiftung entsteht mit der Eintragung. Im Testament errichtet wirkt sie erst ab dem Tod. Der Tod des
    Stifters ändert bei einer Stiftung unter Lebenden nichts. -/
theorem psg_entstehung :
    phase .unterLebenden true false false = some .errichtet ∧ phase .unterLebenden true false true = some .entstanden ∧
    phase .vonTodesWegen true false false = some .nichtErrichtet ∧ phase .vonTodesWegen true true false = some .errichtet ∧
    phase .vonTodesWegen true true true = some .entstanden ∧ phase .unterLebenden false false false = some .nichtErrichtet ∧
    phase .unterLebenden false false true = none ∧ phase .vonTodesWegen true false true = none ∧
    (∀ e, phase .unterLebenden true true e = phase .unterLebenden true false e) := by
  decide

/-- **§ 7 Abs 2:** Wer am Tag vor der Eintragung einen Vertrag schließt, haftet; am Tag danach nicht mehr nach dieser Bestimmung. Am Tag selbst ist es offen. -/
theorem psg_handelndenhaftung :
    handelndenhaftung true (kt 2026 3 2) none = .besteht ∧ handelndenhaftung true (kt 2026 3 2) (some (kt 2026 3 3)) = .besteht ∧
    handelndenhaftung true (kt 2026 3 3) (some (kt 2026 3 3)) = .offen ∧ handelndenhaftung true (kt 2026 3 4) (some (kt 2026 3 3)) = .nichtGeregelt ∧
    handelndenhaftung false (kt 2026 3 2) none = .nichtGeregelt := by
  decide

/-- **§ 8 Abs 2 bis 4, § 13 Abs 4:** Ein Kurator kommt nur, wenn der Stifter tot und die Eintragung nicht bald zu erwarten ist. Er geht, wenn die Privatstiftung
    eingetragen ist oder nicht mehr entstehen kann. -/
theorem psg_kurator :
    kuratorBestellen .vonTodesWegen true true false .nein = some .besteht ∧ kuratorBestellen .vonTodesWegen true true false .ja = some .nichtGeregelt ∧
    kuratorBestellen .vonTodesWegen true true false .offen = some .offen ∧ kuratorBestellen .unterLebenden true true false .nein = some .besteht ∧
    kuratorBestellen .unterLebenden true false false .nein = some .nichtGeregelt ∧ kuratorBestellen .vonTodesWegen true true true .nein = some .nichtGeregelt ∧
    kuratorBestellen .unterLebenden false true false .nein = some .nichtGeregelt ∧
    kuratorEntheben true .nein = .besteht ∧ kuratorEntheben false .ja = .besteht ∧ kuratorEntheben false .nein = .nichtGeregelt ∧
    kuratorEntheben false .offen = .offen ∧ vorstandVerstaendigen true true = .besteht ∧ vorstandVerstaendigen true false = .nichtGeregelt ∧
    vorstandVerstaendigen false true = .nichtGeregelt := by
  decide

/-- **§ 8 Abs 3, OGH RS0130465 und RS0130466:** Hat der Stifter schon einen Vorstand bestellt, überwacht ihn der Kurator und wirkt auf die Eintragung hin. -/
theorem psg_kurator_aufgaben :
    aufgabenDesKurators true false false = [.entstehungFoerdern, .vorstandUeberwachen] ∧
    aufgabenDesKurators false false false = [.entstehungFoerdern, .vorstandBestellen, .vermoegenEinfordernUndVerwalten] ∧
    aufgabenDesKurators true true false = [.entstehungFoerdern, .vorstandUeberwachen, .aufsichtsratBestellen] ∧
    aufgabenDesKurators true true true = [.entstehungFoerdern, .vorstandUeberwachen] := by
  decide

/-- **§ 8 Abs 5, § 11 Abs 4:** Scheitert die Gründung, zahlt den Kurator der Erbe und den Gründungsprüfer der Stifter. -/
theorem psg_kostenschuldner :
    kostenschuldner .stiftungskurator .entstanden = some .privatstiftung ∧ kostenschuldner .gruendungspruefer .entstanden = some .privatstiftung ∧
    kostenschuldner .stiftungskurator .gescheitert = some .rechtsnachfolgerDesStifters ∧ kostenschuldner .gruendungspruefer .gescheitert = some .stifter ∧
    kostenschuldner .gruendungspruefer .nochOffen = none ∧ kostenbetrag 12000 (some 150000) = some 162000 ∧ kostenbetrag 12000 none = none := by
  decide

/-- **§ 8 Abs 5 Satz 3, § 11 Abs 4 Satz 2:** Für beide geht das Rechtsmittel nur bis zur zweiten Instanz. -/
theorem psg_kosten_rekurs (g : Glaeubiger) :
    rekursGegenKosten g (kt 2026 3 2) .erste = some .besteht ∧ rekursGegenKosten g (kt 2026 3 2) .zweite = some .ausgeschlossen ∧
    rekursGegenKosten g (kt 1993 8 31) .erste = none ∧ rekursGegenKosten .stiftungskurator (kt 1993 9 1) .erste = some .besteht := by
  cases g <;> decide

/-- **§ 11 Abs 1:** Mit 70 000 Euro in Geld braucht es keine Prüfung, auch wenn ein Grundstück dazukommt. Mit 69 999,99 Euro schon, und mit 80 000 Dollar auch. -/
theorem psg_gruendungspruefung :
    (Widmung.mk 7000000 50000000).gruendungspruefungNoetig = false ∧ (Widmung.mk 6999999 50000000).gruendungspruefungNoetig = true ∧
    (Widmung.mk 0 8000000).gruendungspruefungNoetig = true ∧ (Widmung.mk 5000000 2000000).genuegt = true ∧ (Widmung.mk 5000000 1999999).genuegt = false ∧
    gerichtEntscheidetStreit .stiftungsvorstand = .besteht ∧ gerichtEntscheidetStreit .gruendungspruefer = .besteht ∧
    gerichtEntscheidetStreit .andere = .nichtGeregelt := by
  decide

/-- **§ 12:** Bei 70 000 Euro in Geld genügen Urkunde, Erklärungen aller Mitglieder und Bankbestätigung. Bei einem Grundstück braucht es statt der Bestätigung den
    Prüfungsbericht. Bei Dollar ist offen, ob es beides braucht. -/
theorem psg_anmeldung :
    let a : Anmeldung := ⟨true, true, 3, 3, ⟨7000000, 0⟩, some ⟨true, true, true⟩, .keine, false⟩
    a.maengel = some [] ∧ { a with bankbestaetigung := none }.maengel = some [.bankbestaetigung] ∧
    { a with bankbestaetigung := some ⟨false, true, true⟩ }.maengel = some [.bankbestaetigung] ∧
    { a with bankbestaetigung := some ⟨true, false, true⟩ }.maengel = some [.bankbestaetigung] ∧
    { a with bankbestaetigung := some ⟨true, true, false⟩ }.maengel = some [.bankbestaetigung] ∧
    { a with erklaerungen := 2 }.maengel = some [.erklaerungAllerMitglieder] ∧ { a with mitglieder := 0, erklaerungen := 0 }.maengel = some [.erklaerungAllerMitglieder] ∧
    { a with mitglieder := 1, erklaerungen := 1 }.maengel = some [] ∧
    { a with durchErstenVorstand := false, stiftungsurkunde := false }.maengel = some [.nichtVomErstenVorstand, .stiftungsurkunde] ∧
    { a with widmung := ⟨0, 9000000⟩, bankbestaetigung := none }.maengel = some [.pruefungsbericht] ∧
    { a with widmung := ⟨0, 9000000⟩, bankbestaetigung := none, pruefungsbericht := true }.maengel = some [] ∧
    { a with widmung := ⟨0, 9000000⟩, bankbestaetigung := none, fremdwaehrung := .nichtBestaetigt, pruefungsbericht := true }.maengel = some [.bankbestaetigungFremdwaehrungOffen] ∧
    { a with widmung := ⟨0, 9000000⟩, bankbestaetigung := none, fremdwaehrung := .bestaetigt, pruefungsbericht := true }.maengel = some [] ∧
    { a with fremdwaehrung := .bestaetigt }.maengel = none ∧ { a with erklaerungen := 4 }.maengel = none := by
  decide

/-- **§ 13 Abs 3:** Gibt es eine Zusatzurkunde, steht ihr Datum im Firmenbuch. -/
theorem psg_eintragungen :
    eintragungen true false = [.angabenNachFBG, .kurzeAngabeDesZwecks, .datumDerStiftungsurkunde, .datumDerZusatzurkunde] ∧
    eintragungen false true = [.angabenNachFBG, .kurzeAngabeDesZwecks, .datumDerStiftungsurkunde, .aufsichtsrat] := by
  decide

end AustrianLawLean.PSG.Entstehung
