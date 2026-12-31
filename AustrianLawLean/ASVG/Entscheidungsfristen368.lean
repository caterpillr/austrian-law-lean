import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entscheidungsfristen, Vorschuss, Widerspruch und Fortsetzung nach dem Tod (§§ 367a, 368, 368a, 408 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 367a (`NOR40211137`), § 368 (`NOR40121057`), § 368a (`NOR40191781`), § 408 (`NOR40114503`).

Ob ein Bescheid zu erlassen ist, steht in § 367 (`ASVG.Bescheid367`); dieses Modul rechnet, bis wann. Die Fristen der Behörde sind nicht die Fristen,
in denen man klagen darf (§ 67 ASGG, `ASGG.Sozialklage67`).

Zitate:
* **§ 368 Abs 1 ASVG:** „Bescheide über Anträge auf Zuerkennung von Leistungen aus der Krankenversicherung sind binnen zwei Wochen nach der Einbringung des Antrages“
* **§ 368 Abs 2 ASVG:** „so hat er, wenn seine Leistungspflicht dem Grunde nach feststeht, die Leistung zu bevorschussen.“
* **§ 367a Abs 5 ASVG:** „Erst mit dem Vorliegen eines Widerspruchsbescheides oder dem Ablauf der Frist nach Abs. 2 ohne Erlassung eines Widerspruchsbescheides werden Leistungssachen nach § 354 Z 5 nach § 67 ASGG einklagbar.“
* **§ 408 ASVG:** „alle diese Personen jedoch nur, wenn sie mit dem Anspruchsberechtigten zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz; § 367a: 1 Treffer, § 368: 9, § 408: 8, alle gelesen; § 368a: 0 unter der Norm; VwGH und VfGH nicht abgefragt).
* OGH RS0085514 (`ECLI:AT:OGH0002:1993:RS0085514`): Über den Vorschuss ergeht kein Bescheid; die Verständigung eröffnet kein Klagerecht.
* OGH RS0135220 (`ECLI:AT:OGH0002:2024:RS0135220`): Die Vorschusspflicht besteht auch bei der Neufeststellung der Ausgleichszulage.
* OGH RS0085539 (`ECLI:AT:OGH0002:1990:RS0085539`): Das Gericht trägt den geschuldeten Vorschuss auch ohne Antrag auf.
* OGH RS0128857 (`ECLI:AT:OGH0002:2013:RS0128857`): Häusliche Gemeinschaft ist eine wirtschaftliche Interessengemeinschaft mit einem gewissen Maß an Zusammenwohnen.
* OGH RS0084436 (`ECLI:AT:OGH0002:1988:RS0084436`): Sind keine bevorrechteten Personen da, fällt die Forderung in den Nachlass.
* OGH RS0085593 (`ECLI:AT:OGH0002:1993:RS0085593`): Stirbt der Werber vor Zustellung des Bescheids, ist eine Klage erst gegen den an die Fortsetzungsberechtigten zugestellten Bescheid zulässig.

## Befunde

* **Krankenversicherung: zuerst den Bescheid verlangen (`asvg_entscheidungsfrist_und_klage`):** Einen Bescheid gibt es bei abgelehnter Leistung oft nur auf ausdrückliches Verlangen; die drei Monate bis zur Säumnisklage zählen ab diesem Verlangen, nicht ab dem Antrag auf die Leistung.

## Annahmen und Lesarten

* §§ 32 und 33 AVG sind in Leistungssachen nicht ausgeschlossen (§ 360b): Das Ende einer Frist des Trägers und die drei Monate des Widerspruchs rücken auf den
  nächsten Werktag. Die ausgesetzten Tage werden vor der Verschiebung addiert.
* Die Frist des § 368 Abs 2 „schon vor Ablauf“ ist eine Befugnis, kein Anspruch.
* Die Rangfolge des § 408 ist die Reihenfolge der Aufzählung. Ob jemand in häuslicher Gemeinschaft gelebt hat, ist Wertung je Rang.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Geltung

Gerechnet ist die geltende Fassung. Laut RIS gilt: § 367a seit 1. Jänner 2020, § 368 seit 1. August 2010, § 368a seit 1. Jänner 2017, § 408 seit 1. Jänner 2010. Frühere Fassungen sind nicht gelesen. `bescheidBis`, `bescheidUeberfaellig`, `widerspruchGueltig` und `einklagbar` geben vor dem Stand der Norm keine Antwort (none bzw. offen); die Funktionen ohne Datum rechnen die geltende Fassung.

Die Fristenunterbrechung 2020 (COVID-19) ist nicht gerechnet; beim Widerspruch bleibt eine versäumte Frist, die ins Frühjahr 2020 reicht, offen. Ob sie die Entscheidungsfristen erfasst, ist nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10008147/p367a/abs2/satz2: Ermessen des Trägers, den Bescheid zu ändern.
* @nicht-modelliert 10008147/p367a/abs3/satz1: Einrichtung des Widerspruchs-Ausschusses.
* @nicht-modelliert 10008147/p367a/abs3/satz2: Ausschüsse bei Landesstellen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 367a, 368, 368a, 408 ASVG, OGH RS0085514, RS0135220, RS0128857, RS0084436 | `asvg_entscheidungsfrist_und_klage`, `asvg_fortsetzung_reihenfolge`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Entscheidungsfristen368

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## § 368: Frist für den Bescheid -/

/-- Wofür entschieden wird. -/
inductive Bescheidart where
  /-- Leistung der Krankenversicherung; ab Einbringung des Antrags. -/
  | krankenversicherung
  /-- Leistung der Unfallversicherung; ab Einlangen der Unfallmeldung oder des Antrags. -/
  | unfallversicherung
  /-- Leistung der Pensionsversicherung sowie Versicherungs- und Schwerarbeitszeiten außerhalb des Leistungsfeststellungsverfahrens; ab Einlangen. -/
  | pensionOderZeiten
  deriving DecidableEq, Repr

/-- § 368 Abs 1: Das Ende der Frist für den Bescheid: zwei Wochen oder sechs Monate, verlängert um die Tage der Aussetzung (§ 38 Satz 2 AVG),
    verschoben nach § 33 Abs 2 AVG. `none` bei einem Beginn vor dem 1. August 2010 (Stand des § 368).
    @key 10008147/p368/abs1/satz1
    @key 10008147/p368/abs1/satz2 -/
def bescheidBis (a : Bescheidart) (beginn : Datum) (ausgesetzteTage : Nat) : Option Datum :=
  if beginn.lt ⟨2010, 8, 1⟩ then none else
  let grund := match a with
    | .krankenversicherung => beginn.plusTage 14
    | .unfallversicherung | .pensionOderZeiten => beginn.plusMonate 6
  some (fristendeAvg33 (grund.plusTage ausgesetzteTage))

/-- § 368 Abs 1: Ist die Frist am Tag `heute` abgelaufen, ohne dass ein Bescheid ergangen ist? -/
def bescheidUeberfaellig (a : Bescheidart) (beginn heute : Datum) (ausgesetzteTage : Nat) (bescheidErlassen : Bool) : Wertung :=
  match bescheidBis a beginn ausgesetzteTage with
  | none => offen
  | some ende => ofBool (!bescheidErlassen && ende.lt heute)

/-- Was mit einer Vorschusszahlung ist. -/
inductive Vorschuss where
  | pflicht
  | ermessen
  | keiner
  /-- § 368 Abs 2 sagt nichts dazu. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 368 Abs 2: Vorschuss. Pflicht, wenn ein Bescheid zu erlassen ist, der Träger ihn in der Frist nicht erlassen kann, weil der Sachverhalt ungeklärt
    ist, und die Leistungspflicht dem Grunde nach feststeht; Ermessen, sobald sie feststeht, schon vor Ablauf der Frist. Ohne zu erlassenden Bescheid und
    nach Fristablauf ohne Unklarheit sagt der Absatz nichts.
    @key 10008147/p368/abs2/satz1
    @key 10008147/p368/abs2/satz2 -/
def vorschuss (bescheidZuErlassen demGrundeNachFest nichtInFristWegenUnklarheit fristAbgelaufen : Bool) : Vorschuss :=
  if !bescheidZuErlassen then .nichtGeregelt else
  if !demGrundeNachFest then .keiner else
  if nichtInFristWegenUnklarheit then .pflicht else
  if fristAbgelaufen then .nichtGeregelt else .ermessen

/-- § 368a: Muss der Pensionsversicherungsträger den Bescheid an den Krankenversicherungsträger übermitteln? Bei festgestellter vorübergehender
    Invalidität von zumindest sechs Monaten, wenn berufliche Rehabilitation nicht zweckmäßig oder nicht zumutbar ist.
    @key 10008147/p368a/t1 -/
def bescheidAnKrankenversicherung (voruebergehendZumindestSechsMonate berufsRehaZweckmaessig berufsRehaZumutbar : Bool) : Bool :=
  voruebergehendZumindestSechsMonate && (!berufsRehaZweckmaessig || !berufsRehaZumutbar)

/-! ## § 367a: Widerspruch gegen den Bescheid zur Kontoerstgutschrift -/

/-- § 367a Abs 1 Satz 1: Ende der drei Monate nach Zustellung.
    @key 10008147/p367a/abs1/satz1 -/
def widerspruchBis (zustellung : Datum) : Datum := fristendeAvg33 (zustellung.plusMonate 3)

/-- Was der Widerspruch enthält und wo er eingebracht wird. -/
structure Widerspruch where
  bezeichnetBescheid : Bool
  begruendeterAntrag : Bool
  schriftlich : Bool
  /-- Bei dem Träger eingebracht, der den Bescheid erlassen hat, oder bei Gericht (gilt als beim Träger eingebracht). -/
  beimTraegerOderGericht : Bool
  deriving DecidableEq, Repr

/-- § 367a Abs 1: Ist der Widerspruch ordnungsgemäß und rechtzeitig? `none`, wenn er vor der Zustellung liegt; offen bei Zustellung vor dem 1. Jänner
    2020 (Stand des § 367a) und bei einer versäumten Frist, die das Frühjahr 2020 berührt (Unterbrechung nicht gerechnet).
    @key 10008147/p367a/abs1/satz2
    @key 10008147/p367a/abs1/satz3
    @key 10008147/p367a/abs1/satz4 -/
def widerspruchGueltig (w : Widerspruch) (zustellung eingebracht : Datum) : Option Wertung :=
  if eingebracht.lt zustellung then none else
  if zustellung.lt ⟨2020, 1, 1⟩ then some offen else
  some <|
    if !(w.bezeichnetBescheid && w.begruendeterAntrag && w.schriftlich && w.beimTraegerOderGericht) then nein
    else if eingebracht.le (widerspruchBis zustellung) then ja
    else if ASGG.Sozialklage67.ueberFruehjahr2020 zustellung.toTag (widerspruchBis zustellung).toTag then offen
    else nein

/-- § 367a Abs 2 Satz 3: Ändert der Träger den Bescheid nicht im Sinne des Begehrens, muss der Widerspruch dem Ausschuss vorgelegt werden.
    @key 10008147/p367a/abs2/satz3 -/
def ausschussBefassen (imSinneDesBegehrensGeaendert : Bool) : Bool := !imSinneDesBegehrensGeaendert

/-- § 367a Abs 4: Ist das Widerspruchsverfahren auszusetzen, und muss der Träger das Verwaltungsverfahren selbst beantragen? Aussetzen, wenn eine der
    Vorfragen (Versicherungspflicht, Berechtigung, Beginn oder Ende, Beitragsgrundlage, Angehörigeneigenschaft) strittig ist; beantragen, wenn keines
    anhängig ist.
    @key 10008147/p367a/abs4/satz1
    @key 10008147/p367a/abs4/satz2 -/
def aussetzen (vorfrageStrittig verfahrenAnhaengig : Bool) : Bool × Bool :=
  (vorfrageStrittig, vorfrageStrittig && !verfahrenAnhaengig)

/-- § 367a Abs 2 Satz 1 und Abs 4: Tag, bis zu dem der Widerspruchsbescheid zu erlassen ist: ein Jahr ab Einbringung, gehemmt um die Tage der Aussetzung.
    @key 10008147/p367a/abs2/satz1 -/
def widerspruchsbescheidBis (eingebracht : Datum) (ausgesetzteTage : Nat) : Datum :=
  fristendeAvg33 ((eingebracht.plusJahre 1).plusTage ausgesetzteTage)

/-- § 367a Abs 5: Ist die Kontoerstgutschrift am Tag `heute` einklagbar? Mit Widerspruchsbescheid oder nach Ablauf der Frist ohne ihn; offen bei
    Einbringung vor dem 1. Jänner 2020.
    @key 10008147/p367a/abs5 -/
def einklagbar (widerspruchsbescheid : Bool) (eingebracht heute : Datum) (ausgesetzteTage : Nat) : Wertung :=
  if eingebracht.lt ⟨2020, 1, 1⟩ then offen else
  ofBool (widerspruchsbescheid || (widerspruchsbescheidBis eingebracht ausgesetzteTage).lt heute)

/-! ## § 408: Fortsetzung nach dem Tod -/

/-- Die Ränge der Angehörigen in der Reihenfolge des Gesetzes. -/
inductive Rang where
  | ehegatteOderPartner
  | leiblicheKinder
  | wahlkinder
  | stiefkinder
  | eltern
  | geschwister
  deriving DecidableEq, Repr

/-- Alle Ränge in der Reihenfolge des Gesetzes. -/
def raenge : List Rang := [.ehegatteOderPartner, .leiblicheKinder, .wahlkinder, .stiefkinder, .eltern, .geschwister]

/-- Wer das Verfahren fortsetzt. -/
inductive Fortsetzung where
  | angehoerige (r : Rang)
  | verlassenschaftOderErben
  | offen
  deriving DecidableEq, Repr

/-- Die Suche durch die Ränge: der erste, bei dem feststeht, dass jemand in häuslicher Gemeinschaft lebte; ist ein früherer Rang ungeklärt, offen. -/
def suche (gemeinschaft : Rang → Wertung) : List Rang → Fortsetzung
  | [] => .verlassenschaftOderErben
  | r :: rest =>
    match gemeinschaft r with
    | Wertung.ja => .angehoerige r
    | Wertung.offen => .offen
    | Wertung.nein => suche gemeinschaft rest

/-- § 408: Wer setzt das noch nicht abgeschlossene Leistungsverfahren fort? Die Angehörigen nacheinander, nur bei häuslicher Gemeinschaft zur Zeit des
    Todes (je Rang: jemand in Gemeinschaft, als Wertung); sonst Verlassenschaft oder Erben. `none`, wenn das Verfahren schon abgeschlossen war.
    @key 10008147/p408/t1/satz1
    @key 10008147/p408/t1/satz3 -/
def fortsetzen (verfahrenOffen : Bool) (gemeinschaft : Rang → Wertung) : Option Fortsetzung :=
  if verfahrenOffen then some (suche gemeinschaft raenge) else none

/-- § 408 Satz 2: Sind mehrere Kinder, Eltern oder Geschwister berechtigt, ist jedes nur für seinen Teil berechtigt; für den Ehegatten gilt das nicht.
    @key 10008147/p408/t1/satz2 -/
def nurFuerDenTeil (r : Rang) (mehrereBerechtigte : Bool) : Bool :=
  mehrereBerechtigte && r != .ehegatteOderPartner

/-! ## Sätze -/

/-- Krankenversicherung mit Bescheid nur auf Verlangen: Ohne Verlangen keine Säumnis; die drei Monate zählen ab dem Verlangen am 1. April, nicht ab
    dem Antrag am 1. März. Pension: sechs Monate. -/
theorem asvg_entscheidungsfrist_und_klage :
    bescheidBis .krankenversicherung ⟨2027, 3, 1⟩ 0 = some ⟨2027, 3, 15⟩ ∧
    ASGG.Sozialklage67.wartezeitMonate true = 3 ∧ bescheidBis .pensionOderZeiten ⟨2027, 3, 1⟩ 0 = some ⟨2027, 9, 1⟩ ∧
    ASGG.Sozialklage67.wartezeitMonate false = 6 ∧
    bescheidUeberfaellig .krankenversicherung ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ 0 false = ja ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 3, 1⟩, by decide⟩ none true false ⟨2027, 9, 1⟩ = nein ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 3, 1⟩, by decide⟩ (some ⟨⟨2027, 4, 1⟩, by decide⟩) true false ⟨2027, 6, 15⟩ = nein ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 3, 1⟩, by decide⟩ (some ⟨⟨2027, 4, 1⟩, by decide⟩) true false ⟨2027, 7, 2⟩ = ja := by decide +kernel

/-- Fristen mit Aussetzung und freiem Tag: 14 Tage ab 6. März 2027 enden rechnerisch am Samstag, 20., also am Montag, 22. März. -/
theorem asvg_bescheidfrist_beispiele :
    bescheidBis .krankenversicherung ⟨2027, 3, 6⟩ 0 = some ⟨2027, 3, 22⟩ ∧ bescheidBis .unfallversicherung ⟨2027, 3, 1⟩ 0 = some ⟨2027, 9, 1⟩ ∧
    bescheidBis .krankenversicherung ⟨2027, 3, 1⟩ 7 = some ⟨2027, 3, 22⟩ ∧
    bescheidUeberfaellig .krankenversicherung ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ 0 false = nein ∧
    bescheidUeberfaellig .krankenversicherung ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ 0 true = nein ∧
    bescheidBis .krankenversicherung ⟨2010, 7, 31⟩ 0 = none ∧ bescheidBis .krankenversicherung ⟨2010, 8, 1⟩ 0 = some ⟨2010, 8, 16⟩ ∧
    bescheidUeberfaellig .krankenversicherung ⟨2010, 7, 31⟩ ⟨2027, 3, 1⟩ 0 false = offen := by decide +kernel

/-- Der erste Rang mit häuslicher Gemeinschaft setzt fort; ohne jemanden die Verlassenschaft. -/
theorem asvg_fortsetzung_reihenfolge :
    fortsetzen true (fun _ => ja) = some (.angehoerige .ehegatteOderPartner) ∧
    fortsetzen true (fun r => ofBool (r = .leiblicheKinder || r = .eltern)) = some (.angehoerige .leiblicheKinder) ∧
    fortsetzen true (fun r => ofBool (r = .eltern || r = .geschwister)) = some (.angehoerige .eltern) ∧
    fortsetzen true (fun r => ofBool (r = .geschwister)) = some (.angehoerige .geschwister) ∧
    fortsetzen true (fun r => ofBool (r = .stiefkinder)) = some (.angehoerige .stiefkinder) ∧
    fortsetzen true (fun r => ofBool (r = .wahlkinder || r = .stiefkinder)) = some (.angehoerige .wahlkinder) ∧
    fortsetzen true (fun _ => nein) = some .verlassenschaftOderErben ∧
    fortsetzen true (fun r => if r = .ehegatteOderPartner then offen else ja) = some .offen ∧
    fortsetzen false (fun _ => ja) = none ∧
    nurFuerDenTeil .leiblicheKinder true = true ∧ nurFuerDenTeil .eltern true = true ∧ nurFuerDenTeil .geschwister true = true ∧
    nurFuerDenTeil .ehegatteOderPartner true = false ∧ nurFuerDenTeil .leiblicheKinder false = false := by decide

/-- Widerspruch: drei Monate, schriftlich beim Träger oder Gericht mit Begründung; Klage erst mit Widerspruchsbescheid oder nach einem Jahr. -/
theorem asvg_widerspruch_beispiele :
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some ja ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some nein ∧
    widerspruchGueltig ⟨false, true, true, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some nein ∧
    widerspruchGueltig ⟨true, false, true, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some nein ∧
    widerspruchGueltig ⟨true, true, false, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some nein ∧
    widerspruchGueltig ⟨true, true, true, false⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some nein ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2019, 12, 31⟩ ⟨2020, 1, 2⟩ = some offen ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2020, 1, 1⟩ ⟨2020, 4, 2⟩ = some offen ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2020, 1, 1⟩ ⟨2020, 4, 1⟩ = some ja ∧
    widerspruchGueltig ⟨false, true, true, true⟩ ⟨2020, 3, 1⟩ ⟨2020, 4, 1⟩ = some nein ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2020, 5, 1⟩ ⟨2020, 9, 1⟩ = some nein ∧
    widerspruchGueltig ⟨true, true, true, true⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    widerspruchBis ⟨2027, 2, 6⟩ = ⟨2027, 5, 7⟩ ∧
    widerspruchsbescheidBis ⟨2027, 3, 1⟩ 0 = ⟨2028, 3, 1⟩ ∧ widerspruchsbescheidBis ⟨2027, 3, 1⟩ 10 = ⟨2028, 3, 13⟩ ∧
    einklagbar false ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ 0 = nein ∧ einklagbar false ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ 0 = ja ∧
    einklagbar true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ 0 = ja ∧ einklagbar true ⟨2019, 12, 31⟩ ⟨2021, 3, 2⟩ 0 = offen ∧
    einklagbar true ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ 0 = ja ∧ ausschussBefassen false = true ∧ ausschussBefassen true = false ∧
    aussetzen true false = (true, true) ∧ aussetzen true true = (true, false) ∧ aussetzen false false = (false, false) := by decide +kernel

theorem asvg_vorschuss_und_uebermittlung :
    vorschuss true true true false = .pflicht ∧ vorschuss true true false false = .ermessen ∧ vorschuss true false true false = .keiner ∧
    vorschuss true true false true = .nichtGeregelt ∧ vorschuss false true true false = .nichtGeregelt ∧
    bescheidAnKrankenversicherung true false true = true ∧ bescheidAnKrankenversicherung true true false = true ∧
    bescheidAnKrankenversicherung true true true = false ∧ bescheidAnKrankenversicherung false false false = false := by decide

end AustrianLawLean.ASVG.Entscheidungsfristen368
