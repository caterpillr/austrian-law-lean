import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Erfordernisse, Anerkennung ausländischer Qualifikationen, Asylberechtigte (§§ 4 bis 6, § 258 Abs 2)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 4 (`NOR40260674`), § 5 (`NOR40260676`), § 5a (`NOR40260677`), § 6 (`NOR40165438`), § 258 (`NOR40260720`).
Geltung: § 4 Abs 3 Z 2 und Abs 6, § 5 Z 1 bis 3 und § 5a Abs 1 bis 3 und 6 seit 1. Juni 2026 (§ 263 Abs 3), § 4
Abs 3a seit 1. Juli 2024 (§ 263 Abs 4). Frühere Fassungen rechnet das Modul nicht.

Ergänzt `AerzteG/Berufsberechtigung` (allgemeine und besondere Erfordernisse, Eintragung).

Zitate:
* **§ 4 Abs 3 Z 2 ÄrzteG** (Auszug): „wobei im Fall einer angestrebten Berufsberechtigung als Facharzt für Mund-,
  Kiefer- und Gesichtschirurgie das Erfordernis gemäß Z 1 lit. b längstens zum Zeitpunkt des Antritts zur fachärztlichen
  Prüfung erfüllt sein muss“.
* **§ 4 Abs 3a Satz 2:** „Voraussetzung für eine allfällig durchzuführende Deutschprüfung ist der Nachweis des
  Sprachniveaus GER-B2“; Satz 6: „dürfen erst nach der Anerkennung der Berufsqualifikation vorgenommen werden.“
* **§ 4 Abs 5** (Auszug): „so ist von der Verpflichtung zur Vorlage abzusehen, wenn innerhalb einer angemessenen Frist“
  […] „glaubhaft gemacht wird, dass die betreffenden Nachweise nicht beigebracht werden können.“
* **§ 5a Abs 6:** „Drittlanddiplome sind unter Anwendung der Abs. 2 bis 5 als ärztliche Ausbildungsnachweise
  anzuerkennen, sofern deren inhabende Person“ […].

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu § 4 ein Treffer (OGH RS0111591, siehe `AerzteG/Berufsberechtigung`), zu §§ 5, 5a, 6
0 Treffer. VfGH zu § 4: 0 Treffer. VwGH zu § 4: 47 Treffer, überwiegend zur Vertrauenswürdigkeit (§ 4 Abs 2 Z 2), nicht
gelesen und hier nicht gerechnet. VwGH zu § 5a: drei Treffer zu älteren Fassungen; zwei Rechtssätze davon gelesen
(Ra 2019/11/0088: Anwendungsbereich der Richtlinie; 2009/11/0212: Rückwirkung der 12. Ärztegesetz-Novelle), keiner
ändert das Modell.

## Spannungen

### § 5 Z 3 lit a: der Nachweis ist doppelt mit „Anhang V Nummer“ bezeichnet

**Art:** Wortlaut. **Wortlaut:** „ein Ausbildungsnachweis für den Facharzt gemäß Anhang V Nummer 5.1.2. der Richtlinie
2005/36/EG gemäß Anhang V Nummer 5.1.3. der Richtlinie 2005/36/EG“; zwischen den Nummern fehlt ein Bindewort.
**Modell:** Das Modell behandelt beide Nummern als die eine Facharzt-Art des Nachweises.

## Annahmen

* Ob Ausbildungsunterschiede bedeutend sind und ob die Berufserfahrung sie ausgleicht, sind Wertungen.
* Der partielle Berufszugang wird nur auf Antrag geprüft; die sechs Bedingungen sind Wertungen oder Angaben.

## Nicht modelliert

* Die Verordnung nach § 6 über die anzuerkennenden Qualifikationen und die Anhänge der Richtlinie 2005/36/EG.
* Organisation, Entgelt und Vorschriften der Eignungs- und der Deutschprüfung (§ 4 Abs 3a Sätze 1 und 3 bis 5, § 5a
  Abs 4 und 5).
* Die Verarbeitung der Anträge im Verfahren nach § 27 (Paket 2).

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p4/abs3a/satz1: Verordnungsermächtigung der Ärztekammer zu Sprachnachweis und Deutschprüfung samt Entgelt`
* `@nicht-modelliert 10011138/p4/abs3a/satz3: Zusammensetzung der Prüfungskommission`
* `@nicht-modelliert 10011138/p4/abs3a/satz4: Beschlussfassung der Kommission mit einfacher Mehrheit, ohne Wirkung für die Bewerber in diesem Modell`
* `@nicht-modelliert 10011138/p4/abs3a/satz5: Bemessung des Prüfungsentgelts nach Aufwand; die Verordnung ist nicht gelesen`
* `@nicht-modelliert 10011138/p5a/abs4: Organisation der Eignungsprüfung`
* `@nicht-modelliert 10011138/p5a/abs5: Verordnung über Eignungsprüfung und Prüfungsentgelt`
* `@nicht-modelliert 10011138/p6: Verordnungsermächtigung; die Verordnung ist nicht gelesen`
-/

-- Modultabelle: §§ 4 bis 6 ÄrzteG, § 258 Abs 2 (Mund-, Kiefer- und Gesichtschirurgie, Deutschprüfung, Asylberechtigte, EWR- und Drittlandanerkennung, partieller Zugang) | `aerzteg_mkg_ohne_zahnarzt_bis_zur_pruefung`, `aerzteg_deutschpruefung_erst_nach_anerkennung`, `aerzteg_partiell_alle_bedingungen`

namespace AustrianLawLean.AerzteG.Anerkennung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p4/abs3/satz1, 10011138/p4/abs3/z1
    § 4 Abs 3 Z 1 lit b und Z 2: Wer Facharzt für Mund-, Kiefer- und Gesichtschirurgie werden will, braucht zusätzlich
    den zahnärztlichen Qualifikationsnachweis, spätestens beim Antritt zur fachärztlichen Prüfung. Vor dem Antritt
    schadet sein Fehlen noch nicht. -/
def mkgZahnnachweisErfuellt (mkg zahnaerztlich antrittZurPruefung : Bool) : Bool :=
  !mkg || zahnaerztlich || !antrittZurPruefung

/-- @key 10011138/p4/abs3a/satz2
    § 4 Abs 3a: Eine Deutschprüfung setzt den Nachweis des Sprachniveaus GER-B2 voraus. -/
def deutschpruefungMoeglich (gerB2Nachgewiesen : Bool) : Wertung :=
  if gerB2Nachgewiesen then .offen else .nein

/-- @key 10011138/p4/abs3a/satz6
    § 4 Abs 3a Satz 6: Deutschkenntnisse dürfen erst nach der Anerkennung der Berufsqualifikation überprüft werden. -/
def ueberpruefungDeutschZulaessig (qualifikationAnerkannt : Bool) : Wertung :=
  if qualifikationAnerkannt then .offen else .nein

/-- Der Schutzstatus des § 4 Abs 5 Z 1 bis 3. -/
inductive Schutzstatus where
  /-- Asylberechtigt nach § 3 AsylG 2005. -/
  | asyl
  /-- Subsidiär schutzberechtigt nach § 8 AsylG 2005. -/
  | subsidiaer
  /-- Entsprechender Status nach früheren Vorschriften. -/
  | frueher
  /-- Keiner. -/
  | keiner
  deriving DecidableEq, Repr

/-- @key 10011138/p4/abs5
    § 4 Abs 5: Ist von der Vorlage eines Nachweises besonderer Erfordernisse abzusehen? Bei Schutzstatus, wenn die
    Nachweise nicht beigebracht werden können und das innerhalb angemessener Frist glaubhaft gemacht wird. Die
    Grundausbildung durch Nostrifizierung muss trotzdem erfüllt sein („unbeschadet“): Dafür hilft der Absatz nicht. -/
def vorlageEntfaellt (status : Schutzstatus) (unmoeglich fristGerechtGlaubhaft : Wertung)
    (nachweisIstNostrifizierung : Bool) : Wertung :=
  if status == .keiner || nachweisIstNostrifizierung then .nein
  else Wertung.und unmoeglich fristGerechtGlaubhaft

/-- Ergebnis des § 4 Abs 6 für Schutzberechtigte ohne Nachweise. -/
inductive Folge46 where
  /-- Die fehlenden Ausbildungszeiten sind als Turnusärztin oder Turnusarzt nachzuholen. -/
  | nachholen
  /-- Zugang zur fachärztlichen Prüfung; bei Erfolg Diplom nach § 15. -/
  | pruefungszugang
  /-- Zugang zur Prüfung zum Arzt für Allgemeinmedizin nach § 258 Abs 2 (Antrag bis 31. Mai 2027). -/
  | pruefungszugangAllgemeinmedizin
  deriving DecidableEq, Repr

/-- @key 10011138/p4/abs6, 10011138/p258/abs2
    § 4 Abs 6 mit § 258 Abs 2: Die Ärztekammer prüft die Erfordernisse anhand der Angaben (§§ 5a, 14). Fehlen
    Ausbildungszeiten, sind sie nachzuholen; sind die praktischen Erfordernisse erfüllt, besteht Zugang zur Prüfung.
    Wer den Antrag vor Ablauf des 31. Mai 2027 gestellt hat, erhält abweichend den Zugang zur Prüfung zum Arzt für
    Allgemeinmedizin, wenn er diese anstrebt. -/
def folgeNachPruefung (praktischErfuellt : Bool) (antrag : AustrianLawLean.Grundlagen.Datum)
    (allgemeinmedizinAngestrebt : Bool) : Folge46 :=
  if !praktischErfuellt then .nachholen
  else if allgemeinmedizinAngestrebt && AustrianLawLean.Grundlagen.Datum.le antrag ⟨2027, 5, 31⟩ then
    .pruefungszugangAllgemeinmedizin
  else .pruefungszugang

/-- Die angestrebte Berechtigung nach § 5. -/
inductive Ziel where
  /-- Turnusärztin oder Turnusarzt (Z 1). -/
  | turnus
  /-- Facharzt für Allgemeinmedizin und Familienmedizin (Z 2). -/
  | allgemeinmedizin
  /-- Facharzt eines anderen, harmonisierten und in Österreich bestehenden Sonderfaches (Z 3). -/
  | harmonisiertesFach
  /-- Ein nicht harmonisiertes Sonderfach. -/
  | nichtHarmonisiert
  deriving DecidableEq, Repr

/-- Der Nachweis, den § 5 nennt. -/
inductive Nachweis where
  /-- Grundausbildung nach Anhang V Nummer 5.1.1 der Richtlinie 2005/36/EG. -/
  | grundausbildung
  /-- Allgemeinmediziner nach Anhang V Nummer 5.1.4. -/
  | allgemeinmediziner
  /-- Ausbildungsnachweis mit Bescheinigung nach Art 30 der Richtlinie. -/
  | mitBescheinigungArt30
  /-- Facharzt nach Anhang V Nummern 5.1.2 und 5.1.3. -/
  | facharzt
  /-- Ausbildungsnachweis mit Bescheinigung nach Art 23 oder Art 27 Abs 1, 2 oder 2a. -/
  | mitBescheinigungArt23oder27
  /-- Ein anderer Nachweis. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- @key 10011138/p5
    § 5: Ist der Nachweis für das Ziel automatisch anzuerkennen? `false` heißt nur: § 5 hilft nicht (es kann die
    Anerkennung nach § 5a in Betracht kommen). -/
def automatischNachS5 : Ziel → Nachweis → Bool
  | .turnus, .grundausbildung => true
  | .allgemeinmedizin, .allgemeinmediziner => true
  | .allgemeinmedizin, .mitBescheinigungArt30 => true
  | .harmonisiertesFach, .facharzt => true
  | .harmonisiertesFach, .mitBescheinigungArt23oder27 => true
  | _, _ => false

/-- Die Nachweise des § 5a Abs 1. -/
inductive Nachweis5a where
  /-- Z 1: EWR- oder Schweizer Grundausbildung, die Art 24 und 25 nicht zur Gänze erfüllt, und die dreijährige
      Berufserfahrung fehlt (Art 10 lit b der Richtlinie). -/
  | unvollstaendigOhneErfahrung
  /-- Z 2: Spezialisierungsnachweis nach der Grundausbildung für ein in Österreich bestehendes Sonderfach (Art 10 lit d). -/
  | spezialisierungFuerBestehendesFach
  /-- Keiner der beiden. -/
  | anderer
  deriving DecidableEq, Repr

/-- @key 10011138/p5a/abs3
    § 5a Abs 3: Wesentlicher Ausbildungsunterschied: bedeutende Abweichung der Fächer in Dauer oder Inhalt, die eine
    wesentliche Voraussetzung für die Berufsausübung darstellen (Z 1), oder eine Tätigkeit des österreichischen
    Berufsbilds, die im Herkunftsstaat nicht dazugehört, und der Unterschied besteht in vorgeschriebener, nicht
    abgedeckter Ausbildung (Z 2 lit a und b). -/
def wesentlicherUnterschied (fachabweichungBedeutend fuerAusuebungWesentlich : Wertung)
    (taetigkeitFehltImHerkunftsstaat unterschiedInVorgeschriebenerAusbildung : Wertung) : Wertung :=
  Wertung.oder (Wertung.und fachabweichungBedeutend fuerAusuebungWesentlich)
    (Wertung.und taetigkeitFehltImHerkunftsstaat unterschiedInVorgeschriebenerAusbildung)

/-- @key 10011138/p5a/abs2
    § 5a Abs 2: Die Berufsberechtigung ist an Eignungsprüfung oder Anpassungslehrgang zu knüpfen, wenn ein wesentlicher
    Unterschied besteht und die Berufserfahrung ihn nicht ausgleicht. Abs 2 und 3 nennen nur die angestrebte Berechtigung
    als Facharzt; für Turnusärzte bleibt ein nicht ausgeglichener Unterschied offen. -/
def ausgleichsmassnahmeNoetig (facharztAngestrebt : Bool) (unterschied durchErfahrungAusgeglichen : Wertung) : Wertung :=
  match Wertung.und unterschied (Wertung.nicht durchErfahrungAusgeglichen) with
  | .ja => if facharztAngestrebt then .ja else .offen
  | w => w

/-- Das Ergebnis der Anerkennung nach § 5a Abs 1. -/
inductive Anerkennung5a where
  /-- Anzuerkennen. -/
  | anerkennen
  /-- Anzuerkennen erst nach erfolgreicher Ausgleichsmaßnahme. -/
  | nachAusgleich
  /-- Nicht nach § 5a Abs 1 (andere Wege bleiben). -/
  | nichtNach5a
  /-- Offen, weil der Ausgleichsbedarf nicht entschieden ist. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p5a/abs1
    § 5a Abs 1: Anerkennung für Facharzt oder Turnusarzt; Z 3: erforderlichenfalls zusätzlich die Ausgleichsmaßnahme. -/
def anerkennung5a (nachweis : Nachweis5a) (ausgleichNoetig : Wertung) (ausgleichBestanden : Bool) : Anerkennung5a :=
  if nachweis == .anderer then .nichtNach5a
  else if ausgleichBestanden then .anerkennen
  else match ausgleichNoetig with
    | .ja => .nachAusgleich
    | .nein => .anerkennen
    | .offen => .offen

/-- Die sechs Bedingungen des § 5a Abs 1a. -/
structure PartiellerZugang where
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Qualifikation in einem Teilgebiet eines Sonderfaches, in einem anderen EU-, EWR-Staat oder der Schweiz. -/
  teilgebietImAusland : Bool
  /-- Z 1: im Herkunftsstaat ohne Einschränkung für das Teilgebiet qualifiziert und berechtigt. -/
  imHerkunftsstaatBerechtigt : Wertung
  /-- Z 2: keine Qualifikation mit automatischer Anerkennung nach § 5. -/
  keineAutomatische : Bool
  /-- Z 3: keine Anerkennung in einem vergleichbaren reglementierten Beruf möglich. -/
  keinVergleichbarerBeruf : Wertung
  /-- Z 4: Ausgleichsmaßnahmen kämen dem vollständigen Ausbildungsprogramm gleich. -/
  ausgleichWaereVolleAusbildung : Wertung
  /-- Z 5: die Tätigkeiten lassen sich objektiv abtrennen. -/
  objektivTrennbar : Wertung
  /-- Z 6: keine zwingenden Gründe des Allgemeininteresses entgegen. -/
  keineZwingendenGruende : Wertung
  deriving DecidableEq, Repr

/-- @key 10011138/p5a/abs1a
    § 5a Abs 1a: Anspruch auf partiellen Berufszugang, „wenn sämtliche der folgenden Bedingungen erfüllt sind“. -/
def partiellerBerufszugang (p : PartiellerZugang) : Wertung :=
  if !p.antrag || !p.teilgebietImAusland || !p.keineAutomatische then .nein
  else Wertung.und p.imHerkunftsstaatBerechtigt (Wertung.und p.keinVergleichbarerBeruf
    (Wertung.und p.ausgleichWaereVolleAusbildung (Wertung.und p.objektivTrennbar p.keineZwingendenGruende)))

/-- @key 10011138/p5a/abs1b
    § 5a Abs 1b: Pflichten bei partiellem Zugang: Berufsbezeichnung des Herkunftsstaats mit Hinweis, erforderlichenfalls
    die deutschsprachige Bezeichnung aus dem Bescheid, und eindeutige Information über den eingeschränkten Umfang. -/
def partiellePflichtenErfuellt (herkunftsbezeichnungMitHinweis deutscheBezeichnungErforderlich deutscheBezeichnungGefuehrt
    informiert : Bool) : Bool :=
  herkunftsbezeichnungMitHinweis && (!deutscheBezeichnungErforderlich || deutscheBezeichnungGefuehrt) && informiert

/-- @key 10011138/p5a/abs6
    § 5a Abs 6: Drittlanddiplom: selbständig in einem anderen EU-, EWR-Staat oder der Schweiz berechtigt und Bescheinigung
    über drei Jahre tatsächlicher und rechtmäßiger Ausübung dort. Sonst hilft dieser Absatz nicht. Auch wenn er hilft,
    gelten Abs 2 bis 5: Bei einem wesentlichen Unterschied kommt eine Ausgleichsmaßnahme dazu
    (`ausgleichsmassnahmeNoetig`). -/
def drittlanddiplomNachAbs6 (dortBerechtigt : Bool) (bescheinigteJahre : Nat) : Bool :=
  dortBerechtigt && decide (3 ≤ bescheinigteJahre)

/-- Wer Mund-, Kiefer- und Gesichtschirurgie anstrebt, braucht den zahnärztlichen Nachweis spätestens beim Antritt zur
    fachärztlichen Prüfung, nicht vorher. -/
theorem aerzteg_mkg_ohne_zahnarzt_bis_zur_pruefung :
    mkgZahnnachweisErfuellt true false false = true ∧ mkgZahnnachweisErfuellt true false true = false ∧
    mkgZahnnachweisErfuellt true true true = true ∧ mkgZahnnachweisErfuellt false false true = true := by
  decide

/-- Vor der Anerkennung darf nicht auf Deutschkenntnisse geprüft werden; ohne GER-B2 gibt es keine Deutschprüfung. -/
theorem aerzteg_deutschpruefung_erst_nach_anerkennung :
    ueberpruefungDeutschZulaessig false = .nein ∧ ueberpruefungDeutschZulaessig true = .offen ∧
    deutschpruefungMoeglich false = .nein ∧ deutschpruefungMoeglich true = .offen := by
  decide

/-- Beispiel: alle Bedingungen des § 5a Abs 1a erfüllt. -/
def partiellErfuellt : PartiellerZugang :=
  { antrag := true, teilgebietImAusland := true, imHerkunftsstaatBerechtigt := .ja, keineAutomatische := true,
    keinVergleichbarerBeruf := .ja, ausgleichWaereVolleAusbildung := .ja, objektivTrennbar := .ja,
    keineZwingendenGruende := .ja }

/-- Jede der sechs Bedingungen ist nötig. -/
theorem aerzteg_partiell_alle_bedingungen :
    partiellerBerufszugang partiellErfuellt = .ja ∧
    partiellerBerufszugang { partiellErfuellt with antrag := false } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with teilgebietImAusland := false } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with keineAutomatische := false } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with imHerkunftsstaatBerechtigt := .nein } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with keinVergleichbarerBeruf := .nein } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with ausgleichWaereVolleAusbildung := .nein } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with objektivTrennbar := .nein } = .nein ∧
    partiellerBerufszugang { partiellErfuellt with keineZwingendenGruende := .offen } = .offen := by
  decide

example :
    vorlageEntfaellt .asyl .ja .ja false = .ja ∧ vorlageEntfaellt .subsidiaer .ja .offen false = .offen ∧
    vorlageEntfaellt .frueher .nein .ja false = .nein ∧ vorlageEntfaellt .keiner .ja .ja false = .nein ∧
    vorlageEntfaellt .asyl .ja .ja true = .nein ∧
    folgeNachPruefung false ⟨2027, 1, 2⟩ true = .nachholen ∧
    folgeNachPruefung true ⟨2027, 5, 31⟩ true = .pruefungszugangAllgemeinmedizin ∧
    folgeNachPruefung true ⟨2027, 6, 1⟩ true = .pruefungszugang ∧
    folgeNachPruefung true ⟨2027, 5, 31⟩ false = .pruefungszugang := by
  decide

example :
    automatischNachS5 .turnus .grundausbildung = true ∧ automatischNachS5 .turnus .facharzt = false ∧
    automatischNachS5 .allgemeinmedizin .allgemeinmediziner = true ∧
    automatischNachS5 .allgemeinmedizin .mitBescheinigungArt30 = true ∧
    automatischNachS5 .harmonisiertesFach .facharzt = true ∧
    automatischNachS5 .harmonisiertesFach .mitBescheinigungArt23oder27 = true ∧
    automatischNachS5 .nichtHarmonisiert .facharzt = false ∧ automatischNachS5 .allgemeinmedizin .sonstiger = false := by
  decide

example :
    wesentlicherUnterschied .ja .ja .nein .nein = .ja ∧ wesentlicherUnterschied .nein .ja .ja .ja = .ja ∧
    wesentlicherUnterschied .ja .nein .ja .nein = .nein ∧ wesentlicherUnterschied .offen .ja .nein .nein = .offen ∧
    ausgleichsmassnahmeNoetig true .ja .nein = .ja ∧ ausgleichsmassnahmeNoetig true .ja .ja = .nein ∧
    ausgleichsmassnahmeNoetig true .nein .offen = .nein ∧ ausgleichsmassnahmeNoetig false .ja .nein = .offen ∧
    ausgleichsmassnahmeNoetig false .nein .nein = .nein ∧ ausgleichsmassnahmeNoetig true .offen .nein = .offen ∧
    anerkennung5a .anderer .nein true = .nichtNach5a ∧
    anerkennung5a .unvollstaendigOhneErfahrung .ja false = .nachAusgleich ∧
    anerkennung5a .unvollstaendigOhneErfahrung .ja true = .anerkennen ∧
    anerkennung5a .spezialisierungFuerBestehendesFach .nein false = .anerkennen ∧
    anerkennung5a .spezialisierungFuerBestehendesFach .offen false = .offen := by
  decide

example :
    partiellePflichtenErfuellt true false false true = true ∧ partiellePflichtenErfuellt true true false true = false ∧
    partiellePflichtenErfuellt true true true true = true ∧ partiellePflichtenErfuellt false false true true = false ∧
    partiellePflichtenErfuellt true false true false = false ∧
    drittlanddiplomNachAbs6 true 3 = true ∧ drittlanddiplomNachAbs6 true 2 = false ∧ drittlanddiplomNachAbs6 false 5 = false := by
  decide

end AustrianLawLean.AerzteG.Anerkennung
