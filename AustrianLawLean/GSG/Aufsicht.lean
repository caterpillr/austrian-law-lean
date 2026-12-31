import AustrianLawLean.GSG.Strafen
import AustrianLawLean.GSG.Einrichtung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewebe: Inspektion, Zertifikat, Sperre und Entziehung (§§ 26, 27, 28, 37 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 26 (`NOR40188213`), § 27 (`NOR40096694`), § 28 (`NOR40096695`), § 37 (`NOR40153064`).

Zitat (RIS, geltende Fassung):
* **§ 26 Abs 1 GSG:** „Die Inspektionen haben in regelmäßigen Abständen von nicht mehr als zwei Jahren stattzufinden.“
* **§ 26 Abs 1a GSG:** „innerhalb von 90 Tagen nach Abschluss einer Inspektion der Gewebebank ein Zertifikat darüber
  auszustellen“; „Das Zertifikat ist zurückzunehmen, wenn nachträglich bekannt wird, dass die Voraussetzungen nicht vorgelegen
  haben. Es ist zu widerrufen, wenn die Voraussetzungen nicht mehr gegeben sind.“
* **§ 27 Abs 2 GSG:** „hierüber ist jedoch binnen zwei Wochen ein schriftlicher Bescheid zu erlassen, widrigenfalls die
  getroffenen Maßnahmen außer Kraft treten.“
* **§ 28 Abs 2 GSG:** Die Behörde „kann einer verantwortlichen Person auf Zeit oder auf Dauer die Berechtigung zur Ausübung der
  Tätigkeit einer verantwortlichen Person untersagen, wenn diese mindestens dreimal wegen Verstößen gegen die Bestimmungen dieses
  Bundesgesetzes bestraft wurde.“

## Rechtsprechung

Suchweg am 28. Dezember 2026: Norm ‚GSG‘ bei `Justiz`, `Vwgh`, `Vfgh` und `Bvwg`, ‚GSG §9‘, ‚§12‘, ‚§26‘, ‚§27‘, ‚§28‘ bei
`Bvwg`, Suchworte ‚Gewebebank‘ (`Justiz`, `Vwgh`, `Vfgh`, `Bvwg`) und ‚Gewebesicherheitsgesetz‘ (`Justiz`, `Vwgh`); `Lvwg` nicht
abgefragt. Für die hier und in `GSG/Gewebebank.lean`, `GSG/Vereinbarungen.lean` und `GSG/Anwender.lean` modellierten Bestimmungen
fanden sich nur:

* BVwG 5. 9. 2019, W127 2219259-1, ECLI:AT:BVWG:2019:W127.2219259.1.00: Sperre einer nicht gemeldeten Entnahmeeinrichtung und
  nicht bewilligten Gewebebank nach § 27 Abs 3; die Maßnahmenbeschwerde wurde abgewiesen, weil gegen die Sperre schon
  Vorstellungen erhoben waren und darüber ein Verfahren anhängig war. Den Rechtsschutz modelliert das Modul nicht.
* BVwG 27. 8. 2026, W127 2349376-1, ECLI:AT:BVWG:2026:W127.2349376.1.00: Eine Gewebebank war an einen neuen Standort übersiedelt,
  für den es keine Bewilligung gab. Die Sperre nach § 27 Abs 3 wurde bestätigt, die Revision nicht zugelassen. Der neue Standort
  ist nach VwGH Ro 2016/11/0002 eine eigene Gewebebank und braucht eine Bewilligung nach § 22 Abs 1; ob sich durch die
  Übersiedlung die Qualität änderte, war nicht zu prüfen. Das passt zu `GSG.Einrichtung.erfordernis` für einen nicht bewilligten
  Standort.
* BVwG 24. 5. 2018, W173 2110851-1, betrifft Gebühren für Inspektionen; BVwG W174 2100448-1 steht in
  `GSG/Einrichtung.lean` (nur als Treffer gesehen, nicht gelesen).

## Befunde

* Eine Sperre ohne vorheriges Verfahren trägt nur zwei Wochen ohne schriftlichen Bescheid (`sperre_ohne_bescheid`). Fällt das Ende
  auf einen freien Tag, sagt der Text nicht, ob sich das Ende auf den nächsten Werktag
  verschiebt (§ 33 Abs 2 AVG, Art 5 EuFrÜb); das Modell bleibt dazwischen `offen`.
* Die Sperre wegen offenkundig fehlender Meldung oder Bewilligung (Abs 3) endet schon mit der Meldung oder Bewilligung selbst
  (`sperre_abs3_endet`).
* Für den Entzug genügt schon eine weggefallene oder von Anfang an fehlende Voraussetzung oder das zweimalige Nichtbefolgen von
  Aufträgen; daneben stehen die Strafen nach Z 3 und 4 (`zweimal_nicht_befolgt`).

## Geltungsbeginn

Frühere Fassungen, gelesen am 28. Dezember 2026: § 26 bis 15. Juli 2009 (`NOR40096693`) und bis 28. April 2017 (`NOR40107322`),
beide ohne Abs 1a, Abs 1, 5, 7 und 8 wie heute; § 37 bis 2. August 2013 (`NOR40096704`, Abs 1 bis 4 wie heute). Für §§ 27 und 28
nennt das RIS nur die Fassung von 2008.

Das GSG gilt seit 20. März 2008. § 26 Abs 1a kam mit BGBl. I Nr. 105/2016 am 29. April 2017 (§ 37a Abs 1); die Funktionen zum
Zertifikat geben davor `none`.

## Nicht modelliert

* § 26 Abs 2 bis 4, 6 und 9 bis 12 (Anlassinspektionen, Zutritt, Auskunft zwischen Staaten), § 27 Abs 4 (sofortige
  Vollstreckbarkeit).
* Ob Missstände vorliegen, eine gesetzte Frist angemessen ist und Gefahr droht: Eingaben und Wertungen.
* § 37 Abs 3 (Anordnungen vor der Entscheidung über den Antrag, Schließung bei Gefahr).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 27, 28, 37 GSG: Inspektionsabstand, Zertifikat, Sperre mit Zweiwochenfrist, Entziehung und Altbetriebe | `sperre_ohne_bescheid`, `zweimal_nicht_befolgt`

namespace AustrianLawLean.GSG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Strafenfenster (Strafe imFenster)
open AustrianLawLean.GSG.Einrichtung (inkrafttreten einfuhrRegelAb altbetriebFristEnde)
open AustrianLawLean.GSG.Strafen (entziehungZ3 entziehungZ4)

/-! ## § 26: Inspektion und Zertifikat -/

/-- § 26 Abs 1: ob seit der letzten Inspektion am `letzte` der Abstand von zwei Jahren am `stichtag` noch nicht überschritten ist.
Ob ein Ende auf einem freien Tag verschoben wird, sagt der Text nicht: zwischen dem rechnerischen und dem verschobenen Ende ist das
Ergebnis `offen`. -/
def inspektionAbstandEingehalten (letzte stichtag : Datum) : Option Wertung :=
  if Datum.lt letzte inkrafttreten then none
  else some (rechtzeitigMitOderOhneVerschiebung (letzte.plusJahre 2) stichtag)

/-- Was die Behörde nach einer Inspektion auszustellen hat. -/
inductive Ergebnis where
  /-- Zertifikat (Anforderungen und Bewilligung werden entsprochen). -/
  | zertifikat
  /-- Feststellung mit Bescheid, dass die Voraussetzung nicht erfüllt ist. -/
  | feststellungsbescheid
  /-- Offen, solange die Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1a Satz 1 und 2. `abschluss` ist der Abschluss der Inspektion; `none` vor dem 29. April 2017. -/
def nachInspektion (abschluss : Datum) (entsprochen : Wertung) : Option Ergebnis :=
  if Datum.lt abschluss einfuhrRegelAb then none
  else some (match entsprochen with
    | .ja => .zertifikat
    | .nein => .feststellungsbescheid
    | .offen => .offen)

/-- § 26 Abs 1a: ob die Entscheidung am `tag` innerhalb der 90 Tage nach Abschluss der Inspektion `abschluss` ergeht. `none` vor
dem 29. April 2017. -/
def zertifikatFrist (abschluss tag : Datum) : Option Wertung :=
  if Datum.lt abschluss einfuhrRegelAb then none else some (rechtzeitigMitOderOhneVerschiebung (abschluss.plusTage 90) tag)

/-- Die Folge für ein erteiltes Zertifikat. -/
inductive ZertifikatFolge where
  | bleibt
  /-- Die Voraussetzungen lagen nicht vor. -/
  | zuruecknehmen
  /-- Die Voraussetzungen sind weggefallen. -/
  | widerrufen
  deriving DecidableEq, Repr

/-- § 26 Abs 1a Satz 3 und 4: Rücknahme, wenn nachträglich bekannt wird, dass die Voraussetzungen nicht vorgelegen haben;
Widerruf, wenn sie nicht mehr gegeben sind. Fehlten sie von Anfang an, geht die Rücknahme vor. `stichtag` ist der Tag der
Entscheidung; `none` vor dem 29. April 2017. -/
def zertifikatFolge (stichtag : Datum) (lagenBeiAusstellungVor lagenHeuteVor : Bool) : Option ZertifikatFolge :=
  if Datum.lt stichtag einfuhrRegelAb then none
  else some (if !lagenBeiAusstellungVor then .zuruecknehmen
    else if !lagenHeuteVor then .widerrufen
    else .bleibt)

/-- § 26 Abs 5: ob eine Inspektion vorher anzukündigen ist. Ausnahme: Gefahr in Verzug oder begründete Annahme, dass die
Wirksamkeit beeinträchtigt würde. -/
def vorherAnzukuendigen (gefahrInVerzug wirksamkeitGefaehrdet : Wertung) : Wertung :=
  (gefahrInVerzug.oder wirksamkeitGefaehrdet).nicht

/-- § 26 Abs 7 Satz 1 und 2: eine entnommene Probe ist in drei gleiche Teile zu teilen, zwei amtlich zu verschließen und einer
der Partei zu lassen, soweit dies ihrer Natur nach möglich ist und die Beurteilung nicht vereitelt. -/
def probenTeilen (teilbar beurteilungNichtVereitelt : Bool) : Option (Nat × Nat) :=
  if teilbar && beurteilungNichtVereitelt then some (2, 1) else none

/-! ## § 27: Mängel und Sperre -/

/-- § 27 Abs 1: ob der Betrieb vorläufig zu untersagen ist: nur, wenn ein Auftrag ergangen ist, der Missstand nicht beseitigt wurde
und die von der Behörde gesetzte Frist abgelaufen ist. Endet sie an einem freien Tag, ist bis zum nächsten Werktag `offen`. -/
def vorlaeufigeUntersagung (auftrag : Bool) (fristEnde stichtag : Datum) (beseitigt : Bool) : Wertung :=
  if auftrag && !beseitigt then (rechtzeitigMitOderOhneVerschiebung fristEnde stichtag).nicht else .nein

/-- § 27 Abs 2: ob eine Sperre ohne vorheriges Verfahren ohne schriftlichen Bescheid am `stichtag` noch wirkt. `bescheid` ist der Tag,
an dem er erlassen wurde. Nach Ablauf der zwei Wochen ohne Bescheid treten die Maßnahmen außer Kraft; hängt das Ende am freien Tag,
ist das Ergebnis dazwischen `offen`. Ein rechtzeitig erlassener Bescheid trägt die Sperre (bis zum Widerruf, Abs 5); wegen eines
verspäteten lebt die schon außer Kraft getretene Maßnahme nicht wieder auf (Lesart). `widerrufen` ist der Tag eines Widerrufs
nach Abs 5; ab ihm wirkt die Sperre nicht mehr. -/
def sperreWirkt (sperre : Datum) (bescheid widerrufen : Option Datum) (stichtag : Datum) : Option Wertung :=
  if Datum.lt sperre inkrafttreten || Datum.lt stichtag sperre then none
  else
    let rechtzeitigBis (t : Datum) := rechtzeitigMitOderOhneVerschiebung (sperre.plusTage 14) t
    some (if (widerrufen.map (Datum.le · stichtag)).getD false then .nein
      else match bescheid with
        | some b => if Datum.le b stichtag then (rechtzeitigBis b).oder (rechtzeitigBis stichtag) else rechtzeitigBis stichtag
        | none => rechtzeitigBis stichtag)

/-- § 27 Abs 3 und 5: ob eine Sperre wegen offenkundig fehlender Meldung oder Bewilligung noch wirkt: Sie tritt mit der Meldung nach
§ 19 oder dem Bewilligungsbescheid nach § 22 außer Kraft. `nachgeholt` ist dieser Tag. -/
def sperreAbs3Wirkt (sperre : Datum) (nachgeholt : Option Datum) (stichtag : Datum) : Option Bool :=
  if Datum.lt sperre inkrafttreten || Datum.lt stichtag sperre then none
  else some (match nachgeholt with
    | none => true
    | some n => Datum.lt stichtag n)

/-- § 27 Abs 5 Satz 1: die nach Abs 1 oder 2 getroffenen Maßnahmen sind auf Antrag zu widerrufen, wenn die Voraussetzungen nicht
mehr vorliegen. -/
def widerrufPflicht (antrag : Bool) (voraussetzungenLiegenVor : Wertung) : Wertung :=
  if antrag then voraussetzungenLiegenVor.nicht else .nein

/-! ## § 28: Entziehung -/

/-- Die Tatsachen zu § 28 Abs 1. -/
structure Entzugslage where
  /-- Z 1: eine Voraussetzung ist weggefallen. -/
  voraussetzungWeggefallen : Wertung := .offen
  /-- Z 2: eine Voraussetzung war schon bei Ausstellung nicht erfüllt. -/
  voraussetzungFehlteAnfangs : Wertung := .offen
  /-- Z 1: Zahl der nicht befolgten Mängelbeseitigungsaufträge nach § 27 Abs 1. -/
  nichtBefolgteAuftraege : Nat
  /-- Rechtskräftige Strafen nach § 35 Abs 1. -/
  abs1Strafen : List Strafe
  /-- Rechtskräftige Strafen nach § 35 Abs 2. -/
  abs2Strafen : List Strafe
  deriving Repr

/-- § 28 Abs 1 Z 1 bis 4: ob Zertifikat oder Bewilligung zu entziehen sind. Ein Grund genügt. Die Strafgründe stehen in
`GSG.Strafen`. `none` vor dem 20. März 2008 oder wenn eine Strafe davor datiert ist (nach diesem Gesetz unmöglich). -/
def entziehungPflicht (stichtag : Datum) (l : Entzugslage) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten || (l.abs1Strafen ++ l.abs2Strafen).any (fun s => Datum.lt s.datum inkrafttreten) then none
  else some (
    (((l.voraussetzungWeggefallen.oder l.voraussetzungFehlteAnfangs).oder (.ofBool (2 ≤ l.nichtBefolgteAuftraege))).oder
      (entziehungZ3 stichtag l.abs1Strafen)).oder (entziehungZ4 stichtag l.abs2Strafen))

/-- § 28 Abs 2: ob die Behörde der verantwortlichen Person die Tätigkeit untersagen kann („kann“, mindestens drei Strafen). Ohne
Zeitgrenze im Wortlaut; reicht es nur mit Strafen, die älter als fünf Jahre und daher vielleicht getilgt sind (§ 55 VStG), bleibt das
Ergebnis `offen`. `nein` heißt: Abs 2 gibt die Befugnis nicht. `none` wie bei `entziehungPflicht`. -/
def verantwortlicheUntersagbar (stichtag : Datum) (strafen : List Strafe) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten || strafen.any (fun s => Datum.lt s.datum inkrafttreten) then none
  else some (
    if 3 ≤ (strafen.filter (imFenster stichtag)).length then .ja
    else if 3 ≤ (strafen.filter fun s => Datum.le s.datum stichtag).length then .offen
    else .nein)

/-! ## § 37: Altbetriebe -/

/-- § 37 Abs 2: ob eine am 20. März 2008 bestehende Gewebebank am `stichtag` bis zur Entscheidung weiterbetrieben werden darf: mit
rechtzeitigem Antrag nach Abs 1, solange die Beschaffenheit der Produkte und der Gesundheitsschutz gewährleistet sind (Wertung).
Vor dem Antrag, solange die Sechsmonatsfrist läuft, sagt Abs 2 nichts (`offen`). `none` vor dem 20. März 2008. -/
def altbankWeiterbetrieb (antragAm : Option Datum) (entschieden : Bool) (schutzGewaehrleistet : Wertung) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag inkrafttreten then none
  else some (
    let ohneAntrag : Wertung := if Datum.le stichtag altbetriebFristEnde then .offen else .nein
    match antragAm with
    | none => ohneAntrag
    | some a =>
      if Datum.lt stichtag a then ohneAntrag
      else if !entschieden && Datum.le a altbetriebFristEnde then schutzGewaehrleistet else .nein)

/-- § 37 Abs 4: ob der Betrieb mit Bescheid zu untersagen ist: die Meldung oder der Antrag unterblieb in der Frist, oder
Anordnungen nach Abs 3 wurden nicht befolgt. Solange die Frist am `stichtag` noch läuft, ist nichts unterblieben, auch wenn der
Antrag später verspätet einlangt. -/
def altbetriebUntersagung (antragAm : Option Datum) (anordnungenBefolgt : Bool) (stichtag : Datum) : Bool :=
  (Datum.lt altbetriebFristEnde stichtag && (match antragAm with
    | some a => Datum.lt altbetriebFristEnde a
    | none => true)) || !anordnungenBefolgt

/-! ## Sätze -/

/-- Zwei Jahre Abstand: der Jahrestag zählt, ein Samstag lässt das Ende offen. -/
theorem inspektion_grenze :
    inspektionAbstandEingehalten ⟨2024, 6, 30⟩ ⟨2026, 6, 30⟩ = some .ja ∧
    inspektionAbstandEingehalten ⟨2024, 6, 30⟩ ⟨2026, 7, 1⟩ = some .nein ∧
    inspektionAbstandEingehalten ⟨2025, 1, 2⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    inspektionAbstandEingehalten ⟨2008, 3, 19⟩ ⟨2010, 1, 1⟩ = none := by decide +kernel

/-- 90 Tage nach dem Abschluss: der 90. Tag zählt. -/
theorem zertifikat_grenze :
    zertifikatFrist ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ = some .ja ∧ zertifikatFrist ⟨2026, 1, 1⟩ ⟨2026, 4, 2⟩ = some .nein ∧
    zertifikatFrist ⟨2017, 4, 28⟩ ⟨2017, 6, 1⟩ = none := by decide +kernel

theorem zertifikat_folgen :
    nachInspektion ⟨2026, 1, 1⟩ .ja = some .zertifikat ∧ nachInspektion ⟨2026, 1, 1⟩ .nein = some .feststellungsbescheid ∧
    nachInspektion ⟨2026, 1, 1⟩ .offen = some .offen ∧ nachInspektion ⟨2017, 4, 28⟩ .ja = none ∧ nachInspektion ⟨2017, 4, 29⟩ .ja = some .zertifikat ∧
    zertifikatFolge ⟨2026, 1, 1⟩ false true = some .zuruecknehmen ∧ zertifikatFolge ⟨2026, 1, 1⟩ false false = some .zuruecknehmen ∧
    zertifikatFolge ⟨2026, 1, 1⟩ true false = some .widerrufen ∧ zertifikatFolge ⟨2026, 1, 1⟩ true true = some .bleibt ∧
    zertifikatFolge ⟨2017, 4, 28⟩ true true = none ∧
    zertifikatFolge ⟨2017, 4, 29⟩ true true = some .bleibt := by decide

theorem ankuendigung_ausnahmen :
    vorherAnzukuendigen .nein .nein = .ja ∧ vorherAnzukuendigen .ja .nein = .nein ∧ vorherAnzukuendigen .nein .ja = .nein ∧
    vorherAnzukuendigen .nein .offen = .offen := by decide

theorem proben_teilen :
    probenTeilen true true = some (2, 1) ∧ probenTeilen false true = none ∧ probenTeilen true false = none := by decide

/-- Ohne Bescheid endet die Sperre nach zwei Wochen (am 14. Tag noch wirksam, am 15. nicht); ein rechtzeitiger Bescheid trägt sie,
ein verspäteter nicht. -/
theorem sperre_ohne_bescheid :
    sperreWirkt ⟨2026, 3, 2⟩ none none ⟨2026, 3, 16⟩ = some .ja ∧
    sperreWirkt ⟨2026, 3, 2⟩ none none ⟨2026, 3, 17⟩ = some .nein ∧
    sperreWirkt ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) none ⟨2026, 6, 1⟩ = some .ja ∧
    sperreWirkt ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) none ⟨2026, 6, 1⟩ = some .nein ∧
    sperreWirkt ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) (some ⟨2026, 5, 1⟩) ⟨2026, 4, 30⟩ = some .ja ∧
    sperreWirkt ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) (some ⟨2026, 5, 1⟩) ⟨2026, 5, 1⟩ = some .nein ∧
    sperreWirkt ⟨2026, 3, 7⟩ none none ⟨2026, 3, 23⟩ = some .offen ∧
    sperreWirkt ⟨2026, 3, 2⟩ none none ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- Die Sperre nach Abs 3 endet mit dem Tag der Meldung oder Bewilligung. -/
theorem sperre_abs3_endet :
    sperreAbs3Wirkt ⟨2026, 3, 2⟩ none ⟨2030, 1, 1⟩ = some true ∧
    sperreAbs3Wirkt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 3, 31⟩ = some true ∧
    sperreAbs3Wirkt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 4, 1⟩ = some false := by decide

theorem untersagung_nach_frist :
    vorlaeufigeUntersagung true ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ false = .nein ∧
    vorlaeufigeUntersagung true ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ false = .ja ∧
    vorlaeufigeUntersagung true ⟨2026, 5, 9⟩ ⟨2026, 5, 11⟩ false = .offen ∧
    vorlaeufigeUntersagung true ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ true = .nein ∧
    vorlaeufigeUntersagung false ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ false = .nein := by decide +kernel

theorem sperre_widerruf_nur_auf_antrag :
    widerrufPflicht true .nein = .ja ∧ widerrufPflicht true .ja = .nein ∧ widerrufPflicht true .offen = .offen ∧
    widerrufPflicht false .nein = .nein := by decide

/-- Zwei nicht befolgte Aufträge sind ein Entziehungsgrund, einer nicht; die übrigen Gründe sind hier verneint. -/
theorem zweimal_nicht_befolgt :
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 1, [], []⟩ = some .nein ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 2, [], []⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.ja, .nein, 0, [], []⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .ja, 0, [], []⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.offen, .nein, 0, [], []⟩ = some .offen ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2025, 1, 1⟩, 100⟩, ⟨⟨2025, 6, 1⟩, 100⟩]⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2007, 1, 1⟩, 100⟩]⟩ = none ∧
    entziehungPflicht ⟨2008, 3, 19⟩ ⟨.ja, .ja, 2, [], []⟩ = none := by decide +kernel

theorem verantwortliche_drei_strafen :
    let s (j : Nat) : Strafe := ⟨⟨j, 1, 1⟩, 100⟩
    verantwortlicheUntersagbar ⟨2026, 1, 1⟩ [s 2024, s 2025] = some .nein ∧
    verantwortlicheUntersagbar ⟨2026, 1, 1⟩ [s 2023, s 2024, s 2025] = some .ja ∧
    verantwortlicheUntersagbar ⟨2026, 1, 1⟩ [s 2015, s 2024, s 2025] = some .offen ∧
    verantwortlicheUntersagbar ⟨2026, 1, 1⟩ [s 2006, s 2024, s 2025] = none ∧
    verantwortlicheUntersagbar ⟨2008, 3, 19⟩ [] = none := by decide +kernel

theorem altbank_weiter :
    altbankWeiterbetrieb (some ⟨2008, 9, 22⟩) false .ja ⟨2009, 1, 1⟩ = some .ja ∧
    altbankWeiterbetrieb (some ⟨2008, 9, 23⟩) false .ja ⟨2009, 1, 1⟩ = some .nein ∧
    altbankWeiterbetrieb (some ⟨2008, 9, 1⟩) true .ja ⟨2009, 1, 1⟩ = some .nein ∧
    altbankWeiterbetrieb (some ⟨2008, 9, 1⟩) false .offen ⟨2009, 1, 1⟩ = some .offen ∧
    altbankWeiterbetrieb (some ⟨2008, 9, 1⟩) false .ja ⟨2008, 8, 1⟩ = some .offen ∧
    altbankWeiterbetrieb none false .ja ⟨2008, 9, 22⟩ = some .offen ∧
    altbankWeiterbetrieb none false .ja ⟨2008, 9, 23⟩ = some .nein ∧
    altbankWeiterbetrieb none false .ja ⟨2008, 3, 19⟩ = none ∧
    altbetriebUntersagung none true ⟨2008, 9, 22⟩ = false ∧
    altbetriebUntersagung none true ⟨2008, 9, 23⟩ = true ∧
    altbetriebUntersagung (some ⟨2008, 9, 22⟩) true ⟨2030, 1, 1⟩ = false ∧
    altbetriebUntersagung (some ⟨2008, 9, 23⟩) true ⟨2030, 1, 1⟩ = true ∧
    altbetriebUntersagung (some ⟨2008, 9, 23⟩) true ⟨2008, 9, 22⟩ = false ∧
    altbetriebUntersagung (some ⟨2008, 9, 1⟩) false ⟨2030, 1, 1⟩ = true := by decide

end AustrianLawLean.GSG.Aufsicht
