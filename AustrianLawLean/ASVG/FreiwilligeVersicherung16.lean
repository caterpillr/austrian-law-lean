import AustrianLawLean.ASVG.Inland3
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Freiwillige Versicherung (§§ 16 bis 20 und 22a ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 16 (`NOR40275015`), § 16a
(`NOR40027849`), § 17 (`NOR40211020`), § 18 (`NOR40060005`), § 18a (`NOR40259096`), § 19 (`NOR40264331`), § 20
(`NOR40094976`), § 22a (`NOR12115843`), § 18b (`NOR40250330`), § 19a (`NOR40088140`).

Ob die Selbstversicherung nach § 18b und § 19a offensteht (Abs 1 und 1a), rechnet `ASVG/Pflichtversicherung`; hier stehen
die übrigen Regeln: Beginn, Ende, Meldung, Zweig.

**Verhältnis zum Unionsrecht:** Bei Auslandsbezug geht die Verordnung (EG) Nr. 883/2004 oder ein Abkommen vor; die Funktionen
fragen nur nach dem Wohnsitz im Inland.

Zitate:
* **§ 16 Abs 1 ASVG:** „Personen, die nicht in einer gesetzlichen Krankenversicherung pflichtversichert sind, können sich,
  solange ihr Wohnsitz im Inland gelegen ist, in der Krankenversicherung auf Antrag selbstversichern.“
* **§ 16 Abs 6 ASVG, Auszug:** „frühestens mit dem Ablauf von sechs aufeinanderfolgenden Kalendermonaten nach dem Beginn
  der Selbstversicherung“
* **§ 17 Abs 4 Z 1 ASVG:** „in den Fällen des Abs. 1 Z 1 bis zum Ende des sechsten auf das Ausscheiden aus der
  Pflichtversicherung oder der Selbstversicherung gemäß § 16a folgenden Monates,“
* **§ 18a Abs 6 ASVG, Auszug:** „Der Versicherte ist verpflichtet, den Wegfall der erhöhten Familienbeihilfe dem Träger der
  Pensionsversicherung binnen zwei Wochen anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (ECLI:AT:OGH0002:1995:RS0083747): Die freiwillige Versicherung in der Krankenversicherung ist subsidiär.
* OGH (ECLI:AT:OGH0002:1995:RS0083748): Die Selbstversicherung endet mit dem Beginn der Pflichtversicherung.
* OGH (ECLI:AT:OGH0002:1992:RS0083750): Gegen §§ 18 und 18a bestehen keine verfassungsrechtlichen Bedenken.

## Befunde

* **Wartezeit:** Nach § 124 ASVG gibt es für Selbstversicherte Leistungen der Krankenversicherung erst nach einer Wartezeit
  von drei Monaten (die Satzung kann auf sechs verlängern), außer bei 26 Wochen Versicherung in den zwölf Monaten davor oder
  sechs Wochen unmittelbar davor. Sie gilt nicht für die Pflege eines behinderten Kindes oder naher Angehöriger (§ 16
  Abs 2a und 2b) und nicht für Studierende, deren Beiträge nach § 76 Abs 1 Z 2 bemessen werden (§ 124 Abs 1 Satz 2). Das
  Modell rechnet die Wartezeit nicht.

## Annahmen

* Antworten gelten ab dem 1. Jänner 2026 (Stand der gelesenen Fassung); davor `offen` bzw. `none`.
* Die Sechswochenfrist des § 16 Abs 3 Z 1 und die Sechsmonatsfrist des § 17 Abs 4 sind Fristen für eine Erklärung; fällt das
  Ende auf einen freien Tag, ist zwischen § 33 Abs 2 AVG und Art 5 Europäisches Fristenübereinkommen offen (`offen`).
* ‚Sechs aufeinanderfolgende Kalendermonate‘ (§ 16 Abs 6) sind volle Kalendermonate, der Beginnmonat zählt nur, wenn die
  Selbstversicherung an seinem Ersten beginnt (Lesart).
* „Frühestens 60 Kalendermonate nach dem Ausscheiden“ (§ 16 Abs 3 Z 2) ist offen, wenn die tagesgenaue Zählung und die
  Zählung in vollen Kalendermonaten verschiedene Tage ergeben (etwa bei Ausscheiden in der Monatsmitte).
* Ob 60 Versicherungsmonate die Mindestzeiten des § 17 Abs 1 ersetzen, ist offen; hierzu wurde kein Rechtssatz belegt.
* Der 40. Geburtstag des Kindes: die Selbstversicherung nach § 18a besteht bis zum Vortag (Lesart von „bis zur Vollendung“).
* Die Höchstgrenzen des § 18 Abs 3 stehen in § 227 Abs 1 Z 1.
* ‚Nach Ablauf von drei Kalendermonaten nach dieser Beendigung‘ (§ 19a Abs 2 Z 2) sind die drei vollen Kalendermonate
  nach dem Monat des Endes (Lesart).

## Nicht modelliert

@nicht-modelliert p18b/abs1/satz1: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1/satz2: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1a: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1a/satz1: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1a/z1: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1a/z2: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs1a/z3: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p19a/abs1/satz1: gerechnet in `ASVG/Pflichtversicherung`
@nicht-modelliert p18b/abs4/satz1: regelmäßige Prüfung durch den Versicherungsträger
@nicht-modelliert p18b/abs5: Gleichstellung mit dem Ausscheiden; in `Weiter` als `ausgeschieden` einzusetzen
@nicht-modelliert p19a/abs4/satz1: Einbringungsstelle für den Antrag
@nicht-modelliert p19a/abs4/satz2: Zuständigkeit
@nicht-modelliert p19a/abs4/satz3: Zuständigkeit
@nicht-modelliert p19a/abs6/satz1: Gleichstellung der Krankenversicherung mit einer Pflichtversicherung im Leistungsrecht
@nicht-modelliert p19a/abs6/satz2: Gleichstellung für die Berechtigung zur Weiterversicherung
@nicht-modelliert p16/abs2/s1: angemessener Vorbereitungszeitraum für Prüfungen, unbestimmt
@nicht-modelliert p16/abs4: Einbringungsstelle für den Antrag
@nicht-modelliert p16/abs5: Zuständigkeit der ÖGK
@nicht-modelliert p16a/abs3/satz2: Einbringungsstelle für den Antrag
@nicht-modelliert p16a/abs3/z1: Zuständigkeit und Wahlrecht unter Versicherungsträgern
@nicht-modelliert p16a/abs3/z2: Einbringungsstelle für den Antrag
@nicht-modelliert p16a/abs4: Zuständigkeit
@nicht-modelliert p17/abs3/satz1: Zweig der Pensionsversicherung und Wahlrecht, Zuständigkeit
@nicht-modelliert p17/abs3/satz2: Zweig der Pensionsversicherung und Wahlrecht, Zuständigkeit
@nicht-modelliert p17/abs3/satz3: Zuständigkeit
@nicht-modelliert p17/abs3/satz4: Wahlrecht zwischen Pensionsversicherungen
@nicht-modelliert p17/abs7/satz2: freie Bestimmung der Beitragsmonate
@nicht-modelliert p17/abs9/satz1: Verweis auf § 231 für das Zählen der Versicherungsmonate
@nicht-modelliert p17/abs9/satz2: Verweis auf GSVG und BSVG für das Zählen der Versicherungsmonate
@nicht-modelliert p18a/abs1/satz2: Weiterbestehen des gemeinsamen Haushalts bei Heilbehandlung, ohne eigene Folge im Wortlaut
@nicht-modelliert p18a/abs4/satz1: Zweig der Pensionsversicherung
@nicht-modelliert p18a/abs4/satz2: Zweig der Pensionsversicherung
@nicht-modelliert p20/abs1/satz2: Beginn und Ende der Höherversicherung regelt die Satzung
@nicht-modelliert p22a/abs1/satz1: Verordnungsermächtigung
@nicht-modelliert p22a/abs1/z1: Verordnungsermächtigung, Personengruppen
@nicht-modelliert p22a/abs1/z2: Verordnungsermächtigung, Personengruppen
@nicht-modelliert p22a/abs1/z3: Verordnungsermächtigung, Personengruppen
@nicht-modelliert p22a/abs2/satz1: Verfahren zur Erlassung der Verordnung
@nicht-modelliert p22a/abs2/satz2: Verfahren zur Erlassung der Verordnung
@nicht-modelliert p22a/abs4/satz1: gesonderte Erklärung beim Unfallversicherungsträger, Formvorschrift

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 17, 18, 18a, 19, 20, 22a ASVG | `asvg_kv_sechs_monate_mindestdauer`, `asvg_weiterversicherung_bis_monatsende`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.FreiwilligeVersicherung16

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ASVG.Inland3 (PensionsZweig)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Der letzte Tag des Kalendermonats. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der erste Tag des Folgemonats. -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-! ## § 16: Krankenversicherung -/

/-- Wer sich nach § 16 selbstversichern will.
    @key p16/abs2/satz1, p16/abs2/z1, p16/abs2/z2, p16/abs2/z3, p16/abs2/z4 -/
inductive KvPersonenkreis where
  /-- Abs 1: allgemein. -/
  | allgemein
  /-- Abs 2 Z 1 bis 3: ordentliche Studierende, Vorbereitungslehrgänge, Studienberechtigung (gewöhnlicher Aufenthalt statt
      Wohnsitz, Schlussteil). -/
  | studierende
  /-- Abs 2 Z 4: Diplomatische Akademie (ebenfalls gewöhnlicher Aufenthalt). -/
  | diplomatischeAkademie
  /-- Abs 2a: Pflege eines behinderten Kindes; `voraussetzungen18a`: § 18a Abs 1 und 3 erfüllt. -/
  | pflegeKind (voraussetzungen18a : Bool)
  /-- Abs 2b: Pflege eines nahen Angehörigen mit Pflegegeld (Stufe), ganz überwiegend, im Inland. -/
  | pflegeAngehoeriger (naherAngehoeriger : Bool) (pflegegeldStufe : Nat) (ganzUeberwiegend : Bool)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 bis 2b: Kann sich die Person selbstversichern? `inland`: Wohnsitz (bei den Gruppen des Abs 2 der
    gewöhnliche Aufenthalt) im Inland; `angehoerig`: anspruchsberechtigte Angehörige einer Pflichtversicherten.
    @key p16/abs1, p16/abs2a/satz1, p16/abs2b/satz1 -/
def selbstversicherungKv (tag : Datum) (p : KvPersonenkreis) (inland pflichtKv angehoerig schutzbeduerftig : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag (.ofBool
    (match p with
     | .allgemein => inland && !pflichtKv
     | .studierende => inland && !pflichtKv
     | .diplomatischeAkademie => inland && !pflichtKv
     | .pflegeKind v => v && !pflichtKv && !angehoerig && schutzbeduerftig
     | .pflegeAngehoeriger nah stufe ganz =>
         nah && decide (3 ≤ stufe) && ganz && inland && !pflichtKv && !angehoerig && schutzbeduerftig))

/-- Was unmittelbar vor der Selbstversicherung bestand (§ 16 Abs 3). -/
inductive Vorversicherung where
  /-- Krankenversicherung oder Anspruchsberechtigung nach ASVG oder einem anderen Bundesgesetz ohne GSVG und BSVG. -/
  | andere
  /-- Pflichtversicherung nach § 2 GSVG oder BSVG, Selbstversicherung § 14a GSVG, § 14b GSVG oder die
      Versorgungseinrichtung einer beruflichen Vertretung. -/
  | gsvgOderBsvg
  /-- Nur anspruchsberechtigt (mitversichert) nach GSVG oder BSVG: Z 1 nimmt diese Gesetze aus, und Z 2 nennt nur das
      Ausscheiden aus einer eigenen Versicherung. -/
  | angehoerigGsvgOderBsvg
  | keine
  deriving DecidableEq, Repr

/-- Der spätere von zwei Tagen. -/
def spaeterer (u v : Datum) : Datum := if u.lt v then v else u

/-- § 16 Abs 3: Erster Tag der Selbstversicherung. `ende`: Ende der Vorversicherung; `pflege`: Abs 2a oder 2b (die Frist
    von 60 Monaten gilt nicht). Die 60 Kalendermonate des Z 2 werden in zwei Lesarten gerechnet (tagesgenau ab dem
    Ausscheiden, oder 60 volle Monate nach dem Monat des Ausscheidens); ergeben sie verschiedene Tage, ist das Ergebnis
    `none`. `none` auch, wenn die Frist des Z 1 offen ist.
    @key p16/abs2a/satz2, p16/abs2b/satz2, p16/abs3/satz1, p16/abs3/z1, p16/abs3/z2/satz1, p16/abs3/z2/lita
    @key p16/abs3/z2/litb, p16/abs3/z2/litc, p16/abs3/z2/s1 -/
def beginnKv (vorher : Vorversicherung) (ende antrag : Datum) (pflege : Bool) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ antrag (match vorher with
    | .andere =>
        match rechtzeitigAvgOderArt5 (ende.plusTage 42) antrag with
        | .ja => some ende.folgetag
        | .nein => some antrag.folgetag
        | .offen => none
    | .gsvgOderBsvg =>
        if pflege then some antrag.folgetag
        else
          let tagesgenau := spaeterer antrag.folgetag (ende.plusMonate 60).folgetag
          let volleMonate := spaeterer antrag.folgetag (naechsterMonatserster (ende.plusMonate 60))
          if tagesgenau = volleMonate then some tagesgenau else none
    | .angehoerigGsvgOderBsvg => some antrag.folgetag
    | .keine => some antrag.folgetag) |>.join

/-- Warum die Selbstversicherung nach § 16 endet. -/
inductive KvEndgrund where
  /-- Z 1: Austritt, erklärt an diesem Tag; `angehoerigeneigenschaft`: wegen Beginn der Angehörigeneigenschaft oder einer
      Krankenfürsorge. -/
  | austritt (erklaert : Datum) (angehoerigeneigenschaft : Bool)
  /-- Z 2: Beiträge für zwei Kalendermonate fällig und nicht entrichtet; `zweiterRueckstandMonat`: der zweite Monat. -/
  | rueckstand (zweiterRueckstandMonat : Datum)
  /-- Z 3: Studierende: `studienjahrEnde`: Ende des Studienjahres, in dem zuletzt inskribiert. -/
  | studienende (studienjahrEnde : Datum)
  deriving DecidableEq, Repr

/-- Frühestes Ende nach Abs 6 Schlussteil: sechs volle Kalendermonate ab Beginn. -/
def mindestEnde (beginn : Datum) : Datum :=
  monatsletzter (beginn.plusMonate (if beginn.tag = 1 then 5 else 6))

/-- § 16 Abs 6: Letzter Tag der Selbstversicherung (`beginn`: ihr erster Tag).
    @key p16/abs6/z1, p16/abs6/z2, p16/abs6/z3, p16/abs6/s1/satz1, p16/abs6/s1/satz2 -/
def endeKv (beginn : Datum) (g : KvEndgrund) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ beginn
    (match g with
     | .austritt e angehoerig =>
         let m := monatsletzter e
         if angehoerig then m else if m.lt (mindestEnde beginn) then mindestEnde beginn else m
     | .rueckstand z =>
         let m := monatsletzter z
         if m.lt (mindestEnde beginn) then mindestEnde beginn else m
     | .studienende s => monatsletzter (s.plusMonate 3))

/-- § 16 Abs 6 Schlussteil: Sperre für einen neuen Antrag. `some (some t)`: erst nach dem Tag `t` (sechs weitere Monate)
    wieder möglich; `some none`: keine Sperre. Sie trifft nur das Ende durch Austritt (ohne Angehörigeneigenschaft) oder
    Rückstand.
    @key p16/abs6/s1/satz1 -/
def wiederantragKv (ende : Datum) (g : KvEndgrund) : Option (Option Datum) :=
  let sperre := some (monatsletzter (ende.plusMonate 6))
  abStichtag ⟨2026, 1, 1⟩ ende
    (match g with
     | .austritt _ angehoerig => if angehoerig then none else sperre
     | .rueckstand _ => sperre
     | .studienende _ => none)

/-- § 16 Abs 6 Satz 1, § 16a Abs 5 und § 17 Abs 8 Satz 1: Die freiwillige Versicherung endet auch mit dem Wegfall ihrer
    Voraussetzungen (etwa Wohnsitz im Ausland). Ist sie am Tag `tag` deshalb beendet? Am Tag des Wegfalls selbst ist
    offen, ob er noch versichert ist.
    @key p16/abs6/satz1, p16a/abs5, p17/abs8/satz1 -/
def beendetDurchWegfall (wegfall tag : Datum) : Wertung :=
  seit ⟨2026, 1, 1⟩ wegfall (if wegfall.lt tag then .ja else if tag.lt wegfall then .nein else .offen)

/-! ## § 16a: Selbstversicherung in der Pensionsversicherung -/

/-- Was § 16a Abs 1 und 2 abfragen. -/
structure PvSelbst where
  geburt : Datum
  inland : Bool
  pflichtOderWeiterversichert : Bool
  /-- Ausnahme von der Pensionsversicherung auf Antrag nach § 5 GSVG. -/
  gsvg5Ausgenommen : Bool
  /-- Berechtigt zur Weiterversicherung oder nach § 17 Abs 1 Z 1 berechtigt. -/
  weiterversicherungBerechtigt : Bool
  /-- Bescheidmäßiger Anspruch auf eigene Pension oder Sozialhilfeleistung. -/
  eigenerAnspruch : Bool
  /-- Pragmatisches Dienstverhältnis mit Anwartschaft oder gleichwertiger Ruhegenuss. -/
  pragmatischOderRuhegenuss : Bool
  deriving DecidableEq, Repr

/-- § 16a Abs 1 und 2: Kann sich die Person in der Pensionsversicherung selbstversichern? Am Vortag des 15. Geburtstags
    ist offen.
    @key p16a/abs1/satz1, p16a/abs1/satz2, p16a/abs2/satz1, p16a/abs2/z1, p16a/abs2/z2, p16a/abs2/z3 -/
def selbstversicherungPv (tag : Datum) (s : PvSelbst) : Wertung :=
  let fuenfzehn := s.geburt.plusJahre 15
  if tag = fuenfzehn.vortag then .offen
  else
    seit ⟨2026, 1, 1⟩ tag
      (.ofBool (fuenfzehn.le tag && s.inland && !s.pflichtOderWeiterversichert && !s.gsvg5Ausgenommen &&
        !s.weiterversicherungBerechtigt && !s.eigenerAnspruch && !s.pragmatischOderRuhegenuss))

/-- § 16a Abs 3 und § 17 Abs 7: Beginn mit dem gewählten Zeitpunkt, spätestens dem Monatsersten nach dem Antrag (`none`,
    wenn der gewählte Tag später liegt). Rückwirkende Monate zählen nur bei Zahlung binnen zwölf Monaten (§ 225 Abs 1 Z 3).
    @key p16a/abs3/satz1, p17/abs7/satz1 -/
def beginnPv (antrag gewaehlt : Datum) : Option Datum :=
  if gewaehlt.le (naechsterMonatserster antrag) then abStichtag ⟨2026, 1, 1⟩ antrag gewaehlt else none

/-- § 16a Abs 5: Die Selbstversicherung endet mit dem Monatsletzten des Austritts.
    @key p16a/abs5 -/
def endePv16a (austritt : Datum) : Option Datum := abStichtag ⟨2026, 1, 1⟩ austritt (monatsletzter austritt)

/-! ## § 17: Weiterversicherung in der Pensionsversicherung -/

/-- Was § 17 Abs 1, 2 und 6 abfragen. -/
structure Weiter where
  /-- Ausgeschieden aus Pflichtversicherung, Selbstversicherung nach § 16a, früherer Pensionsversicherung oder
      Notariatsversorgung. -/
  ausgeschieden : Bool
  /-- Versicherungsmonate in den letzten 24 Monaten vor dem Ausscheiden. -/
  monate24 : Nat
  /-- In den letzten fünf Jahren jährlich mindestens drei Versicherungsmonate. -/
  jeJahrDrei : Bool
  /-- Bescheidmäßiger Anspruch aus einer Versicherung nach lit a, nicht Hinterbliebenenpension, hatte bestanden. -/
  frueherAnspruch : Bool
  /-- 60 Versicherungsmonate ohne Zeiten der Selbstversicherung nach § 16a. -/
  monate60Ohne16a : Bool
  /-- Zuletzt nach ASVG, Notarversicherungsgesetz oder in der Notarversorgung versichert. -/
  zuletztHier : Bool
  pflichtversichert : Bool
  eigenerAnspruch : Bool
  deriving DecidableEq, Repr

/-- § 17 Abs 1, 2 und 6: Ist die Weiterversicherung zulässig? Erfüllt die Person die Mindestzeiten des Abs 1 nicht, hat
    aber 60 Versicherungsmonate, ist das Ergebnis offen: Abs 6 sagt nur, dass das Recht jederzeit geltend gemacht werden
    kann, nicht dass die Mindestzeiten entfallen.
    @key p17/abs1/satz1, p17/abs1/z1/lita, p17/abs1/z1/litb, p17/abs1/z2, p17/abs1/s1, p17/abs2, p17/abs6 -/
def weiterversicherung (tag : Datum) (w : Weiter) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (if !(w.zuletztHier && !w.pflichtversichert && !w.eigenerAnspruch) then .nein
     else if (w.ausgeschieden && (decide (12 ≤ w.monate24) || w.jeJahrDrei)) || w.frueherAnspruch then .ja
     else if w.ausgeschieden && w.monate60Ohne16a then .offen
     else .nein)

/-- § 17 Abs 4 und 5: Letzter Tag für den Antrag auf Weiterversicherung, rechnerisch. `ereignis`: Ausscheiden (Z 1),
    Ende des Anspruchs (Z 2) oder Rechtskraft, wenn ein Bescheid nach § 410 Abs 1 Z 1 oder 2 zu erlassen ist;
    `verlaengerungMonate`: neutrale Zeiten und die übrigen Zeiten des Abs 5.
    @key p17/abs4/satz1, p17/abs4/z1, p17/abs4/z2, p17/abs4/s1, p17/abs5/satz1, p17/abs5/lita, p17/abs5/litb
    @key p17/abs5/litc, p17/abs5/litd, p17/abs5/lite -/
def weiterAntragsende (ereignis : Datum) (verlaengerungMonate : Nat) : Datum :=
  monatsletzter (ereignis.plusMonate (6 + verlaengerungMonate))

/-- § 17 Abs 4 und 6: Ist der Antrag am Tag `antrag` rechtzeitig? Mit 60 Versicherungsmonaten ohne § 16a jederzeit.
    @key p17/abs4/satz1, p17/abs6 -/
def weiterAntragRechtzeitig (ereignis antrag : Datum) (verlaengerungMonate : Nat) (monate60Ohne16a : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ antrag
    (if monate60Ohne16a then .ja else rechtzeitigAvgOderArt5 (weiterAntragsende ereignis verlaengerungMonate) antrag)

/-- Warum die Weiterversicherung endet (§ 17 Abs 8). -/
inductive PvEndgrund where
  | austritt (erklaert : Datum)
  /-- Beiträge für mehr als sechs aufeinanderfolgende Monate nicht entrichtet; `letzterEntrichteterMonat`. -/
  | rueckstand (monateRueckstand : Nat) (letzterEntrichteterMonat : Datum)
  deriving DecidableEq, Repr

/-- § 17 Abs 8: Letzter Tag der Weiterversicherung; `some none`: kein Ende.
    @key p17/abs8/z1, p17/abs8/z2 -/
def endeWeiter (g : PvEndgrund) : Option (Option Datum) :=
  match g with
  | .austritt e => abStichtag ⟨2026, 1, 1⟩ e (some (monatsletzter e))
  | .rueckstand n m => abStichtag ⟨2026, 1, 1⟩ m (if 6 < n then some (monatsletzter m) else none)

/-! ## § 18: Nachträgliche Selbstversicherung für Bildungszeiten -/

/-- Die Bildungseinrichtung nach § 227 Abs 1 Z 1. -/
inductive Bildung where
  | dentisten
  | mittlereSchule
  | hoehereSchuleOderAkademie
  | hochschule
  | vorgeschriebeneAusbildung
  deriving DecidableEq, Repr

/-- § 18 Abs 3 mit § 227 Abs 1 Z 1: Höchstdauer in Monaten (ein, zwei, drei Jahre, zwölf Semester, sechs Jahre).
    @key p18/abs3 -/
def hoechstMonate : Bildung → Nat
  | .dentisten => 12
  | .mittlereSchule => 24
  | .hoehereSchuleOderAkademie => 36
  | .hochschule => 72
  | .vorgeschriebeneAusbildung => 72

/-- § 18 Abs 1 und 2 Satz 1: Können Monate nachgekauft werden? `antragBisStichtag`: Antrag bis zum Stichtag (§ 223 Abs 2).
    @key p18/abs1, p18/abs2/satz1 -/
def nachkauf (tag : Datum) (bildung : Bildung) (versicherungsmonate monate : Nat) (antragBisStichtag : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (.ofBool (decide (1 ≤ versicherungsmonate) && decide (monate ≤ hoechstMonate bildung) && antragBisStichtag))

/-- § 18 Abs 2 Satz 2: Wird die Berechtigung erst nach dem Stichtag festgestellt, aber in einem vor dem Stichtag
    eingeleiteten Verfahren, können die Beiträge auch nach dem Stichtag wirksam bezahlt werden. Zu anderen Fällen sagt der
    Satz nichts (`offen`). `zahlung`: Tag der Zahlung.
    @key p18/abs2/satz2 -/
def zahlungNachStichtagWirksam (zahlung : Datum) (festgestelltNachStichtag verfahrenVorStichtagEingeleitet : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ zahlung (if festgestelltNachStichtag && verfahrenVorStichtagEingeleitet then .ja else .offen)

/-! ## § 18a: Selbstversicherung bei Pflege eines behinderten Kindes -/

/-- § 18a Abs 3: Die Umstände, unter denen die überwiegende Beanspruchung jedenfalls angenommen wird.
    @key p18a/abs3/satz1, p18a/abs3/z1, p18a/abs3/z2, p18a/abs3/z3 -/
inductive KindPflege where
  /-- Z 1: vor dem Schulpflichtalter, ständige Hilfe und besondere Pflege. -/
  | vorSchulpflicht (staendigeHilfe : Bool)
  /-- Z 2: während der Schulpflicht wegen Schulunfähigkeit befreit oder ständige Hilfe. -/
  | schulpflicht (befreit staendigeHilfe : Bool)
  /-- Z 3: nach der Schulpflicht, unter 40: dauernd bettlägrig oder ständige Hilfe. -/
  | danach (bettlaegrig staendigeHilfe : Bool)
  deriving DecidableEq, Repr

/-- § 18a Abs 3: Wird die überwiegende Beanspruchung jedenfalls angenommen? -/
def jedenfallsUeberwiegend : KindPflege → Bool
  | .vorSchulpflicht h => h
  | .schulpflicht b h => b || h
  | .danach b h => b || h

/-- Was § 18a Abs 1 und 2 abfragen. -/
structure PflegeKind where
  kindGeburt : Datum
  erhoehteFamilienbeihilfe : Bool
  ueberwiegendBeansprucht : Bool
  haeuslicheUmgebung : Bool
  wohnsitzInland : Bool
  /-- Für dieses Kind besteht schon die Selbstversicherung einer anderen Person. -/
  andereePersonVersichert : Bool
  /-- Abs 2 Z 1: bescheidmäßiger Anspruch auf eigene Pension. -/
  eigenePension : Bool
  /-- Abs 2 Z 2: Ausnahme nach § 5 Abs 1 Z 3 oder Ruhegenuss daraus. -/
  ausnahme5Abs1Z3 : Bool
  /-- Abs 2 Z 4: schon nach Abs 1 wegen eines anderen Pflegefalles oder nach § 18b selbstversichert. -/
  anderePflegeSelbstversicherung : Bool
  deriving DecidableEq, Repr

/-- § 18a Abs 1 und 2: Ist die Selbstversicherung in der Pensionsversicherung möglich (bis zum Tag vor dem 40. Geburtstag
    des Kindes)?
    @key p18a/abs1/satz1, p18a/abs1/satz3, p18a/abs2/satz1, p18a/abs2/z1, p18a/abs2/z2, p18a/abs2/z4 -/
def selbstversicherungKindPflege (tag : Datum) (p : PflegeKind) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (.ofBool (p.erhoehteFamilienbeihilfe && p.ueberwiegendBeansprucht && p.haeuslicheUmgebung && p.wohnsitzInland &&
      decide (tag.lt (p.kindGeburt.plusJahre 40)) && !p.andereePersonVersichert && !p.eigenePension && !p.ausnahme5Abs1Z3 &&
      !p.anderePflegeSelbstversicherung))

/-- § 18a Abs 5: Beginn mit dem gewählten Zeitpunkt, frühestens ab dem Monatsersten der erhöhten Familienbeihilfe, spätestens
    dem Monatsersten nach dem Antrag (`none` außerhalb). Rückwirkende Monate zusätzlich nach § 669 Abs 3
    (`ASVG/PflegeKindNachtraeglich669`).
    @key p18a/abs5 -/
def beginnKindPflege (antrag gewaehlt familienbeihilfeAb : Datum) : Option Datum :=
  if (⟨familienbeihilfeAb.jahr, familienbeihilfeAb.monat, 1⟩ : Datum).le gewaehlt &&
      gewaehlt.le (naechsterMonatserster antrag) then abStichtag ⟨2026, 1, 1⟩ antrag gewaehlt else none

/-- § 18a Abs 6 Z 1 und 2: Ende mit dem Monatsletzten des Wegfalls oder des Austritts; die Folge des § 17 Abs 1 Z 1 lit a
    (Abs 7).
    @key p18a/abs6/satz1, p18a/abs6/z1, p18a/abs6/z2, p18a/abs7 -/
def endeKindPflege (wegfallOderAustritt : Datum) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ wegfallOderAustritt (monatsletzter wegfallOderAustritt)

/-- § 18a Abs 6 Schlussteil: Ab dem erstmaligen Beginn gelten die Voraussetzungen bis zum Ablauf des folgenden Kalenderjahres
    als erfüllt.
    @key p18a/abs6/s1/satz1 -/
def vermutetBis (beginn : Datum) : Datum := ⟨beginn.jahr + 1, 12, 31⟩

/-- § 18a Abs 6 letzter Satz: Ist die Anzeige des Wegfalls der Familienbeihilfe binnen zwei Wochen rechtzeitig?
    @key p18a/abs6/s1/satz2 -/
def wegfallAnzeigeRechtzeitig (wegfall anzeige : Datum) : Wertung :=
  seit ⟨2026, 1, 1⟩ wegfall (rechtzeitigAvgOderArt5 (wegfall.plusTage 14) anzeige)

/-! ## § 18b: Selbstversicherung bei Pflege naher Angehöriger (Abs 1 und 1a in `ASVG/Pflichtversicherung`) -/

/-- § 18b Abs 1 Satz 3: Die Pflege in häuslicher Umgebung läuft weiter, wenn die gepflegte Person nur zeitweilig stationär
    ist.
    @key p18b/abs1/satz3 -/
def pflegeNichtUnterbrochen (haeuslich zeitweiligStationaer : Bool) : Bool := haeuslich || zeitweiligStationaer

/-- § 18b Abs 2: Beginn mit dem gewählten Zeitpunkt, frühestens ab dem Monatsersten der Pflegeaufnahme, spätestens dem
    Monatsersten nach dem Antrag (`none` außerhalb).
    @key p18b/abs2 -/
def beginnPflege (antrag gewaehlt pflegeAufnahme : Datum) : Option Datum :=
  if (⟨pflegeAufnahme.jahr, pflegeAufnahme.monat, 1⟩ : Datum).le gewaehlt &&
      gewaehlt.le (naechsterMonatserster antrag) then abStichtag ⟨2026, 1, 1⟩ antrag gewaehlt else none

/-- § 18b Abs 3: Ende mit dem Monatsletzten des Wegfalls oder der Austrittserklärung.
    @key p18b/abs3/satz1, p18b/abs3/z1, p18b/abs3/z2 -/
def endePflege (wegfallOderAustritt : Datum) : Option Datum :=
  abStichtag ⟨2026, 1, 1⟩ wegfallOderAustritt (monatsletzter wegfallOderAustritt)

/-- § 18b Abs 4 Satz 2: Ist die Meldung des Endes der Pflege binnen zwei Wochen rechtzeitig?
    @key p18b/abs4/satz2 -/
def pflegeEndeMeldungRechtzeitig (ende meldung : Datum) : Wertung :=
  seit ⟨2026, 1, 1⟩ ende (rechtzeitigAvgOderArt5 (ende.plusTage 14) meldung)

/-- § 18b Abs 6: Zweig der Pensionsversicherung.
    @key p18b/abs6/satz1, p18b/abs6/satz2 -/
def zweigPflege (zuletztErworben : Option PensionsZweig) : PensionsZweig := zuletztErworben.getD .angestellte

/-! ## § 19a: Selbstversicherung bei geringfügiger Beschäftigung (Abs 1 in `ASVG/Pflichtversicherung`) -/

/-- Welche Pflichtversicherung in der Pensionsversicherung besteht (§ 19a Abs 1 Satz 2). -/
inductive PvGrund where
  | kindererziehung8Z2g
  | gsvg3Abs3Z4
  | bsvg4aZ4
  | andere
  deriving DecidableEq, Repr

/-- § 19a Abs 1 Satz 2: Zählt diese Pflichtversicherung als Ausschluss?
    @key p19a/abs1/satz2 -/
def zaehltAlsPflicht19a : PvGrund → Bool
  | .kindererziehung8Z2g => false
  | .gsvg3Abs3Z4 => false
  | .bsvg4aZ4 => false
  | .andere => true

/-- § 19a Abs 1 Satz 3: Ausgeschlossen sind die Personen des § 123 Abs 9 und 10 und wer einen Bescheid über eine laufende
    eigene Pensionsleistung hat.
    @key p19a/abs1/satz3 -/
def ausgeschlossen19a (person123 eigenePension : Bool) : Bool := person123 || eigenePension

/-- Nach welchem Gesetz die Krankenversicherung läuft. -/
inductive KvGesetz where
  | asvg
  | bkuvg
  deriving DecidableEq, Repr

/-- § 19a Abs 1 Satz 4: Wer nach § 7 Z 4 ausgenommen ist, ist in der Krankenversicherung nach dem B-KUVG selbstversichert.
    @key p19a/abs1/satz4 -/
def kvGesetz19a (ausgenommenNach7Z4 : Bool) : KvGesetz := if ausgenommenNach7Z4 then .bkuvg else .asvg

/-- Wann der Antrag nach § 19a gestellt wird. -/
inductive GfBeginn where
  /-- Erstmalig, Beschäftigung ohne Dienstleistungsscheck. -/
  | erstmalig (beschaeftigungsbeginn antrag : Datum)
  /-- Erstmalig, Entlohnung mit Dienstleistungsscheck. -/
  | erstmaligDls (ersteBeschaeftigung antrag : Datum)
  /-- Sonst; `vorEnde`: Ende der früheren Selbstversicherung durch Austritt oder Beitragsrückstand. -/
  | sonst (antrag : Datum) (vorEnde : Option Datum)
  /-- Dienstleistungsscheck nach Pflichtversicherung nach § 471f. -/
  | dlsNachPflicht (pflichtEnde : Datum)
  deriving DecidableEq, Repr

/-- § 19a Abs 2: Erster Tag der Selbstversicherung; `none`: nicht entscheidbar (Frist offen) oder vor 2026.
    @key p19a/abs2/satz1, p19a/abs2/z1/lita, p19a/abs2/z1/litb, p19a/abs2/z2, p19a/abs2/z3 -/
def beginnGeringfuegig : GfBeginn → Option Datum
  | .erstmalig b a =>
      (abStichtag ⟨2026, 1, 1⟩ a (match rechtzeitigAvgOderArt5 (b.plusTage 42) a with
        | .ja => some b
        | .nein => some a.folgetag
        | .offen => none)).join
  | .erstmaligDls b a =>
      (abStichtag ⟨2026, 1, 1⟩ a (match rechtzeitigAvgOderArt5 (monatsletzter (b.plusMonate 1)) a with
        | .ja => some b
        | .nein => some a.folgetag
        | .offen => none)).join
  | .sonst a vorEnde =>
      abStichtag ⟨2026, 1, 1⟩ a (match vorEnde with
        | none => a.folgetag
        | some e =>
            let fruehestens := (monatsletzter (e.plusMonate 3)).folgetag
            if a.folgetag.lt fruehestens then fruehestens else a.folgetag)
  | .dlsNachPflicht e => abStichtag ⟨2026, 1, 1⟩ e e.folgetag

/-- Warum die Selbstversicherung nach § 19a endet. -/
inductive GfEndgrund where
  | wegfall (tag : Datum)
  /-- Dienstleistungsscheck: aufeinanderfolgende Kalendermonate ohne eingelösten Scheck ab `ersterMonatOhne`. -/
  | wegfallDls (monateOhne : Nat) (ersterMonatOhne : Datum)
  | austritt (tag : Datum)
  /-- Beitrag nicht binnen zwei Monaten nach Ablauf seines Monats gezahlt; letzter entrichteter Monat. -/
  | nichtZahlung (letzterEntrichteterMonat : Datum)
  deriving DecidableEq, Repr

/-- § 19a Abs 3 Z 3: Letzter Tag für die Zahlung des Beitrags zum Monat `beitragsMonat`: binnen zwei Monaten nach Ablauf
    des Monats, für den er gilt, gerechnet bis zum Monatsletzten. Ohne Verschiebung an freien Tagen.
    @key p19a/abs3/z3 -/
def beitragsFristEnde19a (beitragsMonat : Datum) : Datum :=
  monatsletzter ((monatsletzter beitragsMonat).plusMonate 2)

/-- § 19a Abs 3: Letzter Tag; `some none`: kein Ende.
    @key p19a/abs3/satz1, p19a/abs3/z1, p19a/abs3/z2, p19a/abs3/z3 -/
def endeGeringfuegig : GfEndgrund → Option (Option Datum)
  | .wegfall t => abStichtag ⟨2026, 1, 1⟩ t (some t)
  | .wegfallDls n m => abStichtag ⟨2026, 1, 1⟩ m (if 2 ≤ n then some (monatsletzter m) else none)
  | .austritt t => abStichtag ⟨2026, 1, 1⟩ t (some t)
  | .nichtZahlung m => abStichtag ⟨2026, 1, 1⟩ m (some (monatsletzter m))

/-- § 19a Abs 5: Zweig der Pensionsversicherung.
    @key p19a/abs5/satz1, p19a/abs5/satz2 -/
def zweigGeringfuegig (zuletztPflicht : Option PensionsZweig) (dienstleistungsscheck : Bool) : PensionsZweig :=
  if dienstleistungsscheck then .arbeiter else zuletztPflicht.getD .arbeiter

/-! ## §§ 19, 20 und 22a: Unfall- und Höherversicherung -/

/-- Wer nach § 19 Abs 1 beitreten kann. -/
inductive UvSelbst where
  /-- Z 1: selbständig Erwerbstätige mit Betriebssitz im Inland. -/
  | selbstaendig (betriebssitzInland : Bool)
  /-- Z 2: Angehörige, mit Zustimmung im Betrieb tätig. -/
  | angehoerigeImBetrieb (zustimmung taetigImBetrieb : Bool)
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Beitritt möglich? `bsvg11`: im § 11 BSVG genannte Personen.
    @key p19/abs1/satz1, p19/abs1/z1, p19/abs1/z2/satz1, p19/abs1/z2/satz2 -/
def selbstversicherungUv (tag : Datum) (s : UvSelbst) (bsvg11 : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (.ofBool (!bsvg11 && match s with
      | .selbstaendig sitz => sitz
      | .angehoerigeImBetrieb z t => z && t))

/-- § 19 Abs 2: Beginn mit dem Tag nach dem Beitritt.
    @key p19/abs2 -/
def beginnUv (beitritt : Datum) : Option Datum := abStichtag ⟨2026, 1, 1⟩ beitritt beitritt.folgetag

/-- § 19 Abs 3: Warum die Selbstversicherung endet. -/
inductive UvEndgrund where
  | wegfall (tag : Datum)
  | austritt (tag : Datum)
  /-- Beitrag nicht binnen einem Monat nach schriftlicher Mahnung gezahlt; letzter entrichteter Monat. -/
  | nichtZahlung (letzterEntrichteterMonat : Datum)
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Letzter Tag.
    @key p19/abs3/satz1, p19/abs3/z1, p19/abs3/z2, p19/abs3/z3 -/
def endeUv : UvEndgrund → Option Datum
  | .wegfall t => abStichtag ⟨2026, 1, 1⟩ t t
  | .austritt t => abStichtag ⟨2026, 1, 1⟩ t t
  | .nichtZahlung m => abStichtag ⟨2026, 1, 1⟩ m (monatsletzter m)

/-- § 20 Abs 1 und 3: Höherversicherung in der Unfallversicherung nur für die nach § 8 Abs 1 Z 3 lit a Teilversicherten; in
    der Pensionsversicherung für Pflicht-, Weiter- und Selbstversicherte, in einem Kalenderjahr nur in einer.
    @key p20/abs1/satz1, p20/abs1/satz3, p20/abs3/satz1, p20/abs3/satz2 -/
def hoeherversicherung (tag : Datum) (unfall teilversichertLitA pensionsversichert schonInAndererImJahr : Bool) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (.ofBool (if unfall then teilversichertLitA else pensionsversichert && !schonInAndererImJahr))

/-- § 22a Abs 3 Satz 1 und 2: Beginn der Zusatzversicherung mit der Mitgliedschaft, frühestens mit der Verordnung; Ende mit
    der Mitgliedschaft.
    @key p22a/abs3/satz1, p22a/abs3/satz2 -/
def beginnZusatz (mitgliedschaftAb verordnungAb : Datum) : Option Datum :=
  let b := if mitgliedschaftAb.lt verordnungAb then verordnungAb else mitgliedschaftAb
  abStichtag ⟨2026, 1, 1⟩ b b

/-- § 22a Abs 4 Satz 2: Der erweiterte Versicherungsschutz beginnt mit dem Tag nach dem Antrag.
    @key p22a/abs4/satz2 -/
def beginnErweitert (antrag : Datum) : Option Datum := abStichtag ⟨2026, 1, 1⟩ antrag antrag.folgetag

/-- § 22a Abs 4 Satz 3: Die Beendigung des erweiterten Schutzes kann nur mit Wirkung ab dem nächsten Kalenderjahr beantragt
    werden: frühester Tag der Wirkung.
    @key p22a/abs4/satz3 -/
def endeErweitertFruehestens (antrag : Datum) : Option Datum := abStichtag ⟨2026, 1, 1⟩ antrag ⟨antrag.jahr + 1, 1, 1⟩

/-! ## Sätze -/

/-- Beispiele zur Beitragsfrist des § 19a Abs 3 Z 3. -/
example :
    beitragsFristEnde19a ⟨2027, 2, 10⟩ = ⟨2027, 4, 30⟩ ∧ beitragsFristEnde19a ⟨2027, 11, 1⟩ = ⟨2028, 1, 31⟩ := by
  decide

/-- Befund (Frage ‚Nach zwei Monaten kündigen‘): Ein Austritt nach zwei Monaten beendet die Krankenversicherung erst mit dem
    Ende des sechsten Monats, außer wegen Angehörigeneigenschaft. -/
theorem asvg_kv_sechs_monate_mindestdauer :
    endeKv ⟨2026, 3, 1⟩ (.austritt ⟨2026, 4, 15⟩ false) = some ⟨2026, 8, 31⟩ ∧
    endeKv ⟨2026, 3, 1⟩ (.austritt ⟨2026, 4, 15⟩ true) = some ⟨2026, 4, 30⟩ ∧
    endeKv ⟨2026, 3, 2⟩ (.austritt ⟨2026, 4, 15⟩ false) = some ⟨2026, 9, 30⟩ := by
  decide

/-- Befund (Frage ‚Pension freiwillig weiterzahlen‘): Die Frist läuft bis zum Ende des sechsten folgenden Monats. -/
theorem asvg_weiterversicherung_bis_monatsende :
    weiterAntragsende ⟨2026, 1, 15⟩ 0 = ⟨2026, 7, 31⟩ ∧ weiterAntragsende ⟨2026, 1, 15⟩ 2 = ⟨2026, 9, 30⟩ := by
  decide

/-- Befund (Frage ‚Selbstversicherung in Frist‘): Nach sechs Wochen ab dem Ende der Vorversicherung beginnt sie erst mit dem Tag
    nach dem Antrag. -/
theorem asvg_kv_beginn_sechs_wochen :
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 4, 20⟩ false = some ⟨2026, 4, 1⟩ ∧
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 7, 1⟩ false = some ⟨2026, 7, 2⟩ := by
  decide

/-- Befund: Nach der GSVG- oder BSVG-Pflichtversicherung beginnt die Selbstversicherung frühestens 60 Monate später, bei Pflege
    sofort. -/
theorem asvg_kv_gsvg_sechzig_monate :
    beginnKv .gsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ false = some ⟨2031, 4, 1⟩ ∧
    beginnKv .gsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ true = some ⟨2026, 4, 11⟩ := by
  decide

/-- Beispiele (Nicht-Leerheit) zu den übrigen Regeln. -/
example :
    selbstversicherungKv ⟨2026, 3, 1⟩ .allgemein true false false false = .ja ∧
    selbstversicherungKv ⟨2025, 3, 1⟩ .allgemein true false false false = .offen ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ .studierende true true false false = .nein ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ .diplomatischeAkademie true false false false = .ja ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ (.pflegeKind true) true false false true = .ja ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ (.pflegeKind true) true false true true = .nein ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ (.pflegeKind true) true false false false = .nein ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ (.pflegeAngehoeriger true 3 true) true false false true = .ja ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ (.pflegeAngehoeriger true 2 true) true false false true = .nein ∧
    beginnKv .keine ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ false = some ⟨2026, 4, 11⟩ := by
  decide

example :
    beginnKv .keine ⟨2026, 3, 31⟩ ⟨2025, 4, 10⟩ false = none ∧
    endeKv ⟨2026, 3, 1⟩ (.rueckstand ⟨2026, 4, 1⟩) = some ⟨2026, 8, 31⟩ ∧
    endeKv ⟨2026, 3, 1⟩ (.studienende ⟨2026, 9, 30⟩) = some ⟨2026, 12, 31⟩ ∧
    wiederantragKv ⟨2026, 8, 31⟩ (.austritt ⟨2026, 8, 10⟩ false) = some (some ⟨2027, 2, 28⟩) ∧
    wiederantragKv ⟨2026, 8, 31⟩ (.rueckstand ⟨2026, 8, 1⟩) = some (some ⟨2027, 2, 28⟩) ∧
    wiederantragKv ⟨2026, 8, 31⟩ (.austritt ⟨2026, 8, 10⟩ true) = some none ∧
    wiederantragKv ⟨2026, 8, 31⟩ (.studienende ⟨2026, 9, 30⟩) = some none ∧
    wiederantragKv ⟨2025, 12, 31⟩ (.rueckstand ⟨2025, 12, 1⟩) = none ∧
    selbstversicherungPv ⟨2026, 3, 1⟩ ⟨⟨2000, 1, 1⟩, true, false, false, false, false, false⟩ = .ja ∧
    selbstversicherungPv ⟨2026, 3, 1⟩ ⟨⟨2012, 3, 1⟩, true, false, false, false, false, false⟩ = .nein ∧
    selbstversicherungPv ⟨2027, 2, 28⟩ ⟨⟨2012, 3, 1⟩, true, false, false, false, false, false⟩ = .offen ∧
    selbstversicherungPv ⟨2026, 3, 1⟩ ⟨⟨2000, 1, 1⟩, true, false, false, true, false, false⟩ = .nein ∧
    beginnPv ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    beginnPv ⟨2026, 3, 10⟩ ⟨2026, 5, 1⟩ = none := by
  decide

example :
    endePv16a ⟨2026, 3, 10⟩ = some ⟨2026, 3, 31⟩ ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 12, false, false, false, true, false, false⟩ = .ja ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 11, false, false, false, true, false, false⟩ = .nein ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 0, true, false, false, true, false, false⟩ = .ja ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨false, 0, false, true, false, true, false, false⟩ = .ja ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 12, false, false, false, false, false, false⟩ = .nein ∧
    weiterAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 31⟩ 0 false = .ja ∧
    weiterAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 8, 3⟩ 0 false = .nein ∧
    weiterAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2027, 8, 3⟩ 0 true = .ja ∧
    endeWeiter (.austritt ⟨2026, 3, 10⟩) = some (some ⟨2026, 3, 31⟩) := by
  decide

example :
    endeWeiter (.rueckstand 7 ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 31⟩) ∧
    endeWeiter (.rueckstand 6 ⟨2026, 3, 1⟩) = some none ∧
    hoechstMonate .dentisten = 12 ∧
    hoechstMonate .hochschule = 72 ∧
    nachkauf ⟨2026, 3, 1⟩ .hoehereSchuleOderAkademie 1 36 true = .ja ∧
    nachkauf ⟨2026, 3, 1⟩ .hoehereSchuleOderAkademie 1 37 true = .nein ∧
    nachkauf ⟨2026, 3, 1⟩ .mittlereSchule 0 24 true = .nein ∧
    nachkauf ⟨2026, 3, 1⟩ .vorgeschriebeneAusbildung 1 1 false = .nein ∧
    jedenfallsUeberwiegend (.vorSchulpflicht true) = true ∧
    jedenfallsUeberwiegend (.schulpflicht true false) = true := by
  decide

example :
    jedenfallsUeberwiegend (.danach false false) = false ∧
    selbstversicherungKindPflege ⟨2026, 3, 1⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .ja ∧
    selbstversicherungKindPflege ⟨2040, 1, 1⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .nein ∧
    selbstversicherungKindPflege ⟨2026, 3, 1⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, true, false, false, false⟩ = .nein ∧
    beginnKindPflege ⟨2026, 3, 10⟩ ⟨2026, 1, 1⟩ ⟨2026, 1, 15⟩ = some ⟨2026, 1, 1⟩ ∧
    beginnKindPflege ⟨2026, 3, 10⟩ ⟨2025, 12, 1⟩ ⟨2026, 1, 15⟩ = none ∧
    endeKindPflege ⟨2026, 3, 10⟩ = some ⟨2026, 3, 31⟩ ∧
    vermutetBis ⟨2026, 3, 1⟩ = ⟨2027, 12, 31⟩ ∧
    wegfallAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
    wegfallAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide

example :
    selbstversicherungUv ⟨2026, 3, 1⟩ (.selbstaendig true) false = .ja ∧
    selbstversicherungUv ⟨2026, 3, 1⟩ (.selbstaendig true) true = .nein ∧
    selbstversicherungUv ⟨2026, 3, 1⟩ (.angehoerigeImBetrieb true false) false = .nein ∧
    beginnUv ⟨2026, 3, 1⟩ = some ⟨2026, 3, 2⟩ ∧
    endeUv (.wegfall ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧
    endeUv (.austritt ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧
    endeUv (.nichtZahlung ⟨2026, 3, 1⟩) = some ⟨2026, 3, 31⟩ ∧
    hoeherversicherung ⟨2026, 3, 1⟩ true true false false = .ja ∧
    hoeherversicherung ⟨2026, 3, 1⟩ false false true false = .ja ∧
    hoeherversicherung ⟨2026, 3, 1⟩ false false true true = .nein := by
  decide

example :
    beginnZusatz ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 5, 1⟩ ∧
    beginnErweitert ⟨2026, 3, 1⟩ = some ⟨2026, 3, 2⟩ := by
  decide

/-- Befund (§ 19a Abs 2): Wird der erste Antrag binnen sechs Wochen ab Beschäftigungsbeginn gestellt, wirkt er zurück, sonst
    erst ab dem Tag danach. -/
theorem asvg_geringfuegig_sechs_wochen :
    beginnGeringfuegig (.erstmalig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩) = some ⟨2026, 3, 2⟩ ∧
    beginnGeringfuegig (.erstmalig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩) = some ⟨2026, 4, 15⟩ := by
  decide

example :
    pflegeNichtUnterbrochen false true = true ∧
    pflegeNichtUnterbrochen false false = false ∧
    beginnPflege ⟨2026, 3, 10⟩ ⟨2026, 2, 1⟩ ⟨2026, 2, 15⟩ = some ⟨2026, 2, 1⟩ ∧
    beginnPflege ⟨2026, 3, 10⟩ ⟨2026, 1, 1⟩ ⟨2026, 2, 15⟩ = none ∧
    beginnPflege ⟨2026, 3, 10⟩ ⟨2026, 5, 1⟩ ⟨2026, 2, 15⟩ = none ∧
    endePflege ⟨2026, 3, 10⟩ = some ⟨2026, 3, 31⟩ ∧
    pflegeEndeMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
    pflegeEndeMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    zweigPflege none = .angestellte ∧
    zweigPflege (some .knappschaftlich) = .knappschaftlich := by
  decide

example :
    zaehltAlsPflicht19a .kindererziehung8Z2g = false ∧
    zaehltAlsPflicht19a .gsvg3Abs3Z4 = false ∧
    zaehltAlsPflicht19a .bsvg4aZ4 = false ∧
    zaehltAlsPflicht19a .andere = true ∧
    ausgeschlossen19a true false = true ∧
    ausgeschlossen19a false true = true ∧
    ausgeschlossen19a false false = false ∧
    kvGesetz19a true = .bkuvg ∧
    kvGesetz19a false = .asvg ∧
    beginnGeringfuegig (.erstmaligDls ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩) = some ⟨2026, 3, 2⟩ := by
  decide

set_option maxRecDepth 10000 in
example :
    beginnGeringfuegig (.erstmaligDls ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩) = some ⟨2026, 5, 5⟩ ∧
    beginnGeringfuegig (.sonst ⟨2026, 3, 10⟩ none) = some ⟨2026, 3, 11⟩ ∧
    beginnGeringfuegig (.sonst ⟨2026, 4, 1⟩ (some ⟨2026, 3, 10⟩)) = some ⟨2026, 7, 1⟩ ∧
    beginnGeringfuegig (.sonst ⟨2026, 9, 1⟩ (some ⟨2026, 3, 31⟩)) = some ⟨2026, 9, 2⟩ ∧
    beginnGeringfuegig (.dlsNachPflicht ⟨2026, 3, 31⟩) = some ⟨2026, 4, 1⟩ ∧
    beginnGeringfuegig (.erstmalig ⟨2025, 3, 2⟩ ⟨2025, 4, 13⟩) = none ∧
    endeGeringfuegig (.wegfall ⟨2026, 3, 10⟩) = some (some ⟨2026, 3, 10⟩) ∧
    endeGeringfuegig (.austritt ⟨2026, 3, 10⟩) = some (some ⟨2026, 3, 10⟩) ∧
    endeGeringfuegig (.wegfallDls 2 ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 31⟩) ∧
    endeGeringfuegig (.wegfallDls 1 ⟨2026, 3, 1⟩) = some none := by
  decide

example :
    endeGeringfuegig (.nichtZahlung ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 31⟩) ∧
    zweigGeringfuegig (some .angestellte) false = .angestellte ∧
    zweigGeringfuegig none false = .arbeiter ∧
    zweigGeringfuegig (some .angestellte) true = .arbeiter := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    selbstversicherungKv ⟨2026, 1, 1⟩ .allgemein true false false false = .ja ∧
    selbstversicherungKv ⟨2025, 12, 31⟩ .allgemein true false false false = .offen ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ .allgemein false false false false = .nein ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ .studierende true false false false = .ja ∧
    selbstversicherungKv ⟨2026, 3, 1⟩ .diplomatischeAkademie false false false false = .nein ∧
    beginnKv .keine ⟨2025, 6, 30⟩ ⟨2026, 1, 1⟩ false = some ⟨2026, 1, 2⟩ ∧
    beginnKv .keine ⟨2025, 6, 30⟩ ⟨2025, 12, 31⟩ false = none ∧
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 5, 12⟩ false = some ⟨2026, 4, 1⟩ := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 5, 13⟩ false = some ⟨2026, 5, 14⟩ ∧
    endeKv ⟨2026, 1, 1⟩ (.austritt ⟨2026, 8, 15⟩ true) = some ⟨2026, 8, 31⟩ ∧
    endeKv ⟨2025, 12, 31⟩ (.austritt ⟨2026, 8, 15⟩ true) = none ∧
    endeKv ⟨2026, 1, 1⟩ (.rueckstand ⟨2026, 9, 10⟩) = some ⟨2026, 9, 30⟩ ∧
    naechsterMonatserster ⟨2026, 12, 15⟩ = ⟨2027, 1, 1⟩ ∧
    naechsterMonatserster ⟨2026, 11, 15⟩ = ⟨2026, 12, 1⟩ ∧
    selbstversicherungPv ⟨2026, 1, 1⟩ ⟨⟨1990, 1, 1⟩, true, false, false, false, false, false⟩ = .ja ∧
    selbstversicherungPv ⟨2025, 12, 31⟩ ⟨⟨1990, 1, 1⟩, true, false, false, false, false, false⟩ = .offen := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    beginnPv ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some ⟨2026, 1, 1⟩ ∧
    beginnPv ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = none ∧
    endePv16a ⟨2026, 1, 1⟩ = some ⟨2026, 1, 31⟩ ∧
    endePv16a ⟨2025, 12, 31⟩ = none ∧
    weiterversicherung ⟨2026, 1, 1⟩ ⟨true, 12, false, false, false, true, false, false⟩ = .ja ∧
    weiterversicherung ⟨2025, 12, 31⟩ ⟨true, 12, false, false, false, true, false, false⟩ = .offen ∧
    weiterAntragRechtzeitig ⟨2025, 11, 15⟩ ⟨2026, 1, 1⟩ 0 true = .ja ∧
    weiterAntragRechtzeitig ⟨2025, 11, 15⟩ ⟨2025, 12, 31⟩ 0 true = .offen := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    endeWeiter (.austritt ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 31⟩) ∧
    endeWeiter (.austritt ⟨2025, 12, 31⟩) = none ∧
    endeWeiter (.rueckstand 7 ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 31⟩) ∧
    endeWeiter (.rueckstand 7 ⟨2025, 12, 31⟩) = none ∧
    hoechstMonate .mittlereSchule = 24 ∧
    hoechstMonate .vorgeschriebeneAusbildung = 72 ∧
    jedenfallsUeberwiegend (.danach true false) = true ∧
    nachkauf ⟨2026, 1, 1⟩ .hochschule 1 1 true = .ja := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    nachkauf ⟨2025, 12, 31⟩ .hochschule 1 1 true = .offen ∧
    selbstversicherungKindPflege ⟨2026, 1, 1⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .ja ∧
    selbstversicherungKindPflege ⟨2025, 12, 31⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .offen ∧
    selbstversicherungKindPflege ⟨2039, 12, 31⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .ja ∧
    beginnKindPflege ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ = some ⟨2026, 1, 1⟩ ∧
    beginnKindPflege ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 1⟩ = none ∧
    beginnKindPflege ⟨2026, 3, 10⟩ ⟨2026, 5, 1⟩ ⟨2026, 1, 15⟩ = none ∧
    endeKindPflege ⟨2026, 1, 1⟩ = some ⟨2026, 1, 31⟩ := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    endeKindPflege ⟨2025, 12, 31⟩ = none ∧
    wegfallAnzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = .ja ∧
    wegfallAnzeigeRechtzeitig ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = .offen ∧
    wegfallAnzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧
    beginnPflege ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ = some ⟨2026, 1, 1⟩ ∧
    beginnPflege ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 1⟩ = none ∧
    endePflege ⟨2026, 1, 1⟩ = some ⟨2026, 1, 31⟩ ∧
    endePflege ⟨2025, 12, 31⟩ = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    pflegeEndeMeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = .ja ∧
    pflegeEndeMeldungRechtzeitig ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = .offen ∧
    pflegeEndeMeldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧
    beginnGeringfuegig (.erstmalig ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩) = some ⟨2025, 12, 1⟩ ∧
    beginnGeringfuegig (.erstmalig ⟨2025, 12, 1⟩ ⟨2025, 12, 31⟩) = none ∧
    beginnGeringfuegig (.erstmalig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩) = some ⟨2026, 3, 3⟩ ∧
    beginnGeringfuegig (.erstmaligDls ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩) = some ⟨2025, 12, 1⟩ ∧
    beginnGeringfuegig (.erstmaligDls ⟨2025, 12, 1⟩ ⟨2025, 12, 31⟩) = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    beginnGeringfuegig (.sonst ⟨2026, 1, 1⟩ none) = some ⟨2026, 1, 2⟩ ∧
    beginnGeringfuegig (.sonst ⟨2025, 12, 31⟩ none) = none ∧
    beginnGeringfuegig (.dlsNachPflicht ⟨2026, 1, 1⟩) = some ⟨2026, 1, 2⟩ ∧
    beginnGeringfuegig (.dlsNachPflicht ⟨2025, 12, 31⟩) = none ∧
    endeGeringfuegig (.wegfall ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 1⟩) ∧
    endeGeringfuegig (.wegfall ⟨2025, 12, 31⟩) = none ∧
    endeGeringfuegig (.austritt ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 1⟩) ∧
    endeGeringfuegig (.austritt ⟨2025, 12, 31⟩) = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    endeGeringfuegig (.wegfallDls 2 ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 31⟩) ∧
    endeGeringfuegig (.wegfallDls 2 ⟨2025, 12, 31⟩) = none ∧
    endeGeringfuegig (.nichtZahlung ⟨2026, 1, 1⟩) = some (some ⟨2026, 1, 31⟩) ∧
    endeGeringfuegig (.nichtZahlung ⟨2025, 12, 31⟩) = none ∧
    selbstversicherungUv ⟨2026, 1, 1⟩ (.selbstaendig true) false = .ja ∧
    selbstversicherungUv ⟨2025, 12, 31⟩ (.selbstaendig true) false = .offen ∧
    beginnUv ⟨2026, 1, 1⟩ = some ⟨2026, 1, 2⟩ ∧
    beginnUv ⟨2025, 12, 31⟩ = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    endeUv (.wegfall ⟨2026, 1, 1⟩) = some ⟨2026, 1, 1⟩ ∧
    endeUv (.wegfall ⟨2025, 12, 31⟩) = none ∧
    endeUv (.austritt ⟨2026, 1, 1⟩) = some ⟨2026, 1, 1⟩ ∧
    endeUv (.austritt ⟨2025, 12, 31⟩) = none ∧
    endeUv (.nichtZahlung ⟨2026, 1, 1⟩) = some ⟨2026, 1, 31⟩ ∧
    endeUv (.nichtZahlung ⟨2025, 12, 31⟩) = none ∧
    hoeherversicherung ⟨2026, 1, 1⟩ true true false false = .ja ∧
    hoeherversicherung ⟨2025, 12, 31⟩ true true false false = .offen := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    beginnZusatz ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = some ⟨2026, 1, 1⟩ ∧
    beginnZusatz ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = none ∧
    beginnErweitert ⟨2026, 1, 1⟩ = some ⟨2026, 1, 2⟩ ∧
    beginnErweitert ⟨2025, 12, 31⟩ = none := by
  decide

set_option maxRecDepth 10000 in
-- Mitversicherung nach GSVG oder BSVG, Wegfall der Voraussetzungen, Sperre am Stichtag.
example :
    beginnKv .angehoerigGsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ false = some ⟨2026, 4, 11⟩ ∧
    wiederantragKv ⟨2026, 1, 1⟩ (.rueckstand ⟨2026, 1, 1⟩) = some (some ⟨2026, 7, 31⟩) ∧
    beendetDurchWegfall ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .ja ∧
    beendetDurchWegfall ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .offen ∧
    beendetDurchWegfall ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .nein ∧
    beendetDurchWegfall ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = .ja ∧
    beendetDurchWegfall ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ = .offen ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 0, false, false, true, true, false, false⟩ = .offen ∧
    endeErweitertFruehestens ⟨2026, 1, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    endeErweitertFruehestens ⟨2025, 12, 31⟩ = none := by
  decide

-- § 18 Abs 2 Satz 2 und § 22a Abs 4 Satz 3.
example :
    zahlungNachStichtagWirksam ⟨2026, 1, 1⟩ true true = .ja ∧
    zahlungNachStichtagWirksam ⟨2026, 1, 1⟩ true false = .offen ∧
    zahlungNachStichtagWirksam ⟨2026, 1, 1⟩ false true = .offen ∧
    zahlungNachStichtagWirksam ⟨2025, 12, 31⟩ true true = .offen ∧
    endeErweitertFruehestens ⟨2026, 12, 31⟩ = some ⟨2027, 1, 1⟩ := by
  decide

end AustrianLawLean.ASVG.FreiwilligeVersicherung16
