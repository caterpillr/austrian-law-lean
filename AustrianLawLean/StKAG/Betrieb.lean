import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SKAG.Betrieb

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Erlöschen der Errichtungsbewilligung, Aufnahme, Strafen (§§ 16, 67, 87, 115 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000106): § 16 (`LST40033313`, ab 15. November 2024; bis
25. April 2016 `LST40001615`), § 67 (`LST40014872`, ab 1. Jänner 2014), § 82
(`LST40022193`, ab 9. Jänner 2018), § 87 (`LST40001686`, ab 7. Dezember 2012), § 115 (`LST40014876`, ab
1. Jänner 2014). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 16 Abs 1:** „nach Erteilung der Errichtungsbewilligung nicht innerhalb von fünf Jahren die Betriebsbewilligung“ erteilt
  worden ist; „der Anstaltsbetrieb mehr als fünf Jahre unterbrochen worden ist“.
* **§ 16 Abs 2:** „Die im Abs. 1 gesetzten Fristen können auf Grund eines zumindest drei Monate vor ihrem Ablauf eingebrachten
  Antrages aus wichtigem Grund einmal um maximal fünf Jahre verlängert werden. Durch den Antrag wird die Frist bis zur
  rechtskräftigen Entscheidung erstreckt.“
* **§ 115 Abs 2:** „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 4500 Euro
  zu bestrafen.“
* **§ 87:** „Öffentliche Krankenanstalten sind nach Maßgabe der Bestimmungen des § 67 verpflichtet, Personen, für die
  Leistungsansprüche aus der sozialen Krankenversicherung bestehen, als Patientinnen/Patienten in die allgemeine Gebührenklasse
  aufzunehmen.“

Die Eingabe `ablehnbarOhneWohnsitz` steht für § 82 Abs 1: „kann die Aufnahme ausgenommen in Fällen der Unabweisbarkeit,
abgelehnt werden“.

## Stichtage

* **Erlöschen und Verlängerung:** ab 7. Dezember 2012; für Bewilligungen aus der Zeit davor `offen` (sie bleiben nach § 117 Abs 1
  aufrecht und sind nach diesem Gesetz zu beurteilen, ab wann ihre Frist läuft, sagt er nicht). Die Frist des Antrags richtet sich nach dem Tag seiner Einbringung: bis
  14. November 2024 genügt ein Antrag vor Ablauf, ab 15. November 2024 muss er mindestens drei Monate davor eingebracht sein
  (LGBl. Nr. 123/2024, § 118a; keine Übergangsbestimmung für laufende Fristen gefunden; läuft die Frist vor dem 15. Februar 2025
  ab und kommt der Antrag nach dem 14. November 2024, aber noch vor Ablauf, bleibt es `offen`).
* **Aufnahme:** ab 9. Jänner 2018; bis 25. April 2016 beschränkte § 82 Abs 1 (`LST40001681`) die Aufnahme ohne Sicherstellung auf die Fälle der
  Unabweisbarkeit, das rechnet `aufnahme` nicht (`offen`). **Strafrahmen:** Tattag ab 7. Dezember 2012.

## Rechtsprechung

Keine Entscheidung zu § 16 StKAG gefunden (RIS am 25. Dezember 2026): Abfrage nach der Norm ‚StKAG § 16‘ (Justiz, VwGH, LVwG)
ohne Treffer; ebenso ‚§ 67‘ und ‚§ 87‘.

## Befunde

* **Drei Monate Vorlauf seit November 2024 (`antrag_alt_neu`):** Ein Antrag, der zwei Monate vor Ablauf gestellt wird, genügte nach
  der alten Fassung, seit 15. November 2024 nicht mehr.

**Annahmen (Lesarten):** (1) ‚Nicht innerhalb von fünf Jahren‘: eine Betriebsbewilligung am fünften Jahrestag ist noch
rechtzeitig. (2) ‚Mindestens drei Monate vor Ablauf‘ heißt: Antragstag plus drei Monate liegt nicht nach dem Ablauftag; ob sich
ein auf einen freien Tag fallender letzter Antragstag verschiebt, sagt der Text nicht, das Modell rechnet den rechnerischen Tag und
gibt danach bis zum nächsten Werktag `offen`. Am Monatsende (Ablauf 28. Februar, Antrag am 29. November) gehen Vorwärts- und
Rückwärtsrechnung auseinander, dort ebenfalls `offen`. (3) § 87 gilt für die allgemeine Gebührenklasse. (4) „Bei der
Aufnahme ist auf den Zweck der Krankenanstalt und auf den Umfang der Anstaltseinrichtungen Bedacht zu nehmen.“ (§ 67 Abs 2 Satz 2) Steht das
entgegen, bleibt die Pflicht nach § 87 `offen` (wie in `SKAG/Betrieb.lean`).

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die ‚wichtigen Gründe‘ und die Verlängerung selbst (Wertung beim Aufrufer), die Entscheidung der Behörde (die Erstreckung bis dahin
ist Eingabe), der tagesklinische Eintritt und die Sonderklasse (§ 67 Abs 1 und § 87), die Ersatzfreiheitsstrafe (§ 16 Abs 2 VStG),
die Verjährung, der Verfall der Werbemittel und die Mitteilung an die Landesregierung (§ 115 Abs 3 bis 5).

@nicht-modelliert 20000106/p115/abs3: Verfall der verbotenen Werbemittel.
@nicht-modelliert 20000106/p115/abs4: Widmung der Geldstrafen an das Land.
@nicht-modelliert 20000106/p115/abs5: Mitteilung jeder Bestrafung an die Landesregierung.
@nicht-modelliert 20000106/p67/abs1: Aufnahme durch die Anstaltsleitung und tagesklinische Aufnahme, Verfahren.
@nicht-modelliert 20000106/p67/abs3: wer als anstaltsbedürftig gilt, geht als Wertung in `aufnahme` ein.
@nicht-modelliert 20000106/p67/abs4: Begriff der Unabweisbarkeit samt behördlich Eingewiesenen, geht als Wertung in `aufnahme` ein.
@nicht-modelliert 20000106/p67/abs5: Zurechnung bei dislozierten Betriebsformen.
-/

-- Modultabelle: §§ 16, 67, 87 und 115 StKAG (Erlöschen der Errichtungsbewilligung, Aufnahme, Strafrahmen) | `antrag_alt_neu`

namespace AustrianLawLean.StKAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SKAG.Betrieb

def inKraft : Datum := ⟨2012, 12, 7⟩

/-! ## Erlöschen (§ 16) -/

/-- Stand eines rechtzeitigen Verlängerungsantrags (§ 16 Abs 2). -/
inductive Antragsstand where
  | keiner
  /-- noch nicht rechtskräftig erledigt. -/
  | anhaengig
  /-- rechtskräftig erledigt am `tag`; bis dahin war die Frist erstreckt. -/
  | entschieden (tag : Datum)
  deriving Repr

/-- Ende der Frist: `jahre` nach `beginn`, bei einem erledigten Antrag nicht vor dem Tag der rechtskräftigen Entscheidung
(§ 16 Abs 2 letzter Satz). -/
def fristende (beginn : Datum) (jahre : Nat) : Antragsstand → Datum
  | .entschieden d => let e := Datum.plusJahre beginn jahre; if Datum.lt e d then d else e
  | _ => Datum.plusJahre beginn jahre

/-- § 16 Abs 1: erlischt die Bewilligung, weil die Betriebsbewilligung nicht innerhalb von fünf Jahren erteilt wurde?
`betriebsbewilligt`: Tag der Betriebsbewilligung, `none` bis zum `stichtag` keine; `jahre`: 5 oder, verlängert, höchstens 10;
`antrag`: ist er anhängig, ist die Frist erstreckt, ist er erledigt, endet sie nicht vor dem Tag der Entscheidung.
@key 20000106/p16/abs1 -/
def erloschen (errichtet stichtag : Datum) (betriebsbewilligt : Option Datum) (jahre : Nat)
    (antrag : Antragsstand) : Wertung :=
  if Datum.lt errichtet inKraft || !(decide (5 ≤ jahre) && decide (jahre ≤ 10)) then .offen
  else match antrag with
    | .anhaengig => .nein
    | a =>
      match betriebsbewilligt with
      | some t => .ofBool (Datum.lt (fristende errichtet jahre a) t)
      | none => .ofBool (Datum.lt (fristende errichtet jahre a) stichtag)

theorem erloeschen_grenze_stmk :
    erloschen ⟨2020, 3, 2⟩ ⟨2030, 1, 7⟩ (some ⟨2025, 3, 2⟩) 5 .keiner = .nein ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2030, 1, 7⟩ (some ⟨2025, 3, 3⟩) 5 .keiner = .ja ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2025, 3, 2⟩ none 5 .keiner = .nein ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ none 5 .keiner = .ja ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ none 5 .anhaengig = .nein ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2026, 1, 7⟩ (some ⟨2025, 6, 2⟩) 5 (.entschieden ⟨2025, 9, 1⟩) = .nein ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2026, 1, 7⟩ none 5 (.entschieden ⟨2025, 9, 1⟩) = .ja ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ none 10 .keiner = .nein ∧
      erloschen ⟨2012, 1, 2⟩ ⟨2025, 3, 3⟩ none 5 .keiner = .offen ∧
      erloschen ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ none 11 .keiner = .offen := by
  decide +kernel

/-- § 16 Abs 1 zweiter Fall: Unterbrechung des Betriebs um mehr als fünf Jahre (letzter Betriebstag `zuletzt`). `jahre`: 5 oder,
nach Verlängerung (§ 16 Abs 2), höchstens 10.
@key 20000106/p16/abs1 -/
def erloschenUnterbrechung (zuletzt tag : Datum) (jahre : Nat) (antrag : Antragsstand) : Wertung :=
  if Datum.lt zuletzt inKraft || !(decide (5 ≤ jahre) && decide (jahre ≤ 10)) then .offen
  else match antrag with
    | .anhaengig => .nein
    | a => .ofBool (Datum.lt (fristende zuletzt jahre a) tag)

theorem unterbrechung_grenze_stmk :
    erloschenUnterbrechung ⟨2020, 3, 2⟩ ⟨2025, 3, 2⟩ 5 .keiner = .nein ∧
      erloschenUnterbrechung ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ 5 .keiner = .ja ∧
      erloschenUnterbrechung ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ 10 .keiner = .nein ∧
      erloschenUnterbrechung ⟨2020, 3, 2⟩ ⟨2025, 3, 3⟩ 5 .anhaengig = .nein ∧
      erloschenUnterbrechung ⟨2020, 3, 2⟩ ⟨2025, 9, 1⟩ 5 (.entschieden ⟨2025, 9, 1⟩) = .nein := by
  decide +kernel

/-- Liegt `n` Tage vor `antrag` noch ein zulässiger Antragstag (plus drei Monate nicht nach `ablauf`), und sind alle Tage von ihm
bis zum Antrag (ohne den Antragstag) frei? -/
def folgtAufFreieTage (antrag ablauf : Datum) (k : Fristkalender) (n : Nat) : Bool :=
  Datum.le (Datum.plusMonate (Datum.ofTag (antrag.toTag - n)) 3) ablauf &&
    (List.range n).all (fun j => Regel.frei .avg33 k false (antrag.toTag - n + j))

/-- § 16 Abs 2: ist der Verlängerungsantrag rechtzeitig für eine Frist, die am `ablauf` endet? Der wichtige Grund bleibt Eingabe.
@key 20000106/p16/abs2 -/
def antragRechtzeitig (antrag ablauf : Datum) (k : Fristkalender) : Wertung :=
  if Datum.lt antrag inKraft then .offen
  else if Datum.lt antrag ⟨2024, 11, 15⟩ then .ofBool (Datum.le antrag ablauf)
  else if Datum.le (Datum.plusMonate antrag 3) ablauf then
    if Datum.le ablauf (Datum.plusMonate antrag 3) && (Datum.plusMonate antrag 3).tag != antrag.tag then .offen else .ja
  else if (List.range 6).any (fun n => folgtAufFreieTage antrag ablauf k (n + 1)) then .offen
  else if Datum.le antrag ablauf && Datum.lt ablauf ⟨2025, 2, 15⟩ then .offen
  else .nein

/-- Antrag zwei Monate vor Ablauf: nach alter Fassung genügt er, nach neuer nicht. -/
theorem antrag_alt_neu :
    antragRechtzeitig ⟨2024, 1, 8⟩ ⟨2024, 3, 8⟩ argKalender = .ja ∧
      antragRechtzeitig ⟨2025, 1, 8⟩ ⟨2025, 3, 10⟩ argKalender = .nein := by
  decide +kernel

theorem antrag_grenzen_stmk :
    antragRechtzeitig ⟨2025, 1, 8⟩ ⟨2025, 4, 8⟩ argKalender = .ja ∧
      antragRechtzeitig ⟨2025, 1, 9⟩ ⟨2025, 4, 8⟩ argKalender = .nein ∧
      antragRechtzeitig ⟨2025, 4, 8⟩ ⟨2025, 4, 8⟩ argKalender = .nein ∧
      antragRechtzeitig ⟨2025, 1, 9⟩ ⟨2025, 4, 6⟩ argKalender = .nein ∧
      antragRechtzeitig ⟨2025, 1, 7⟩ ⟨2025, 4, 6⟩ argKalender = .offen ∧
      antragRechtzeitig ⟨2012, 1, 9⟩ ⟨2025, 4, 8⟩ argKalender = .offen ∧
      antragRechtzeitig ⟨2024, 11, 28⟩ ⟨2025, 2, 28⟩ argKalender = .ja ∧
      antragRechtzeitig ⟨2024, 11, 29⟩ ⟨2025, 2, 28⟩ argKalender = .offen ∧
      antragRechtzeitig ⟨2024, 12, 2⟩ ⟨2025, 1, 15⟩ argKalender = .offen := by
  decide +kernel

/-! ## Aufnahme (§§ 67, 87) -/

/-- § 67 Abs 2 und § 87.
@key 20000106/p67/abs2 -/
def aufnahme (stichtag : Datum) (oeffentlich : Bool) (p : Person) : Aufnahme :=
  if Datum.lt stichtag ⟨2018, 1, 9⟩ then .offen else aufnahmeRegel oeffentlich p

theorem aufnahme_faelle_stmk :
    aufnahme ⟨2026, 1, 7⟩ true ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss ∧
      aufnahme ⟨2026, 1, 7⟩ false ⟨.nein, false, .nein, true, .nein, .nein⟩ = .darfNicht ∧
      aufnahme ⟨2026, 1, 7⟩ true ⟨.ja, false, .nein, true, .nein, .ja⟩ = .offen ∧
      aufnahme ⟨2018, 1, 8⟩ true ⟨.ja, false, .ja, true, .nein, .nein⟩ = .offen := by
  decide +kernel

/-! ## Strafen (§ 115) -/

/-- Höchstbetrag in Euro nach § 115 Abs 2; `none`: Tat vor dem Inkrafttreten.
@key 20000106/p115/abs2
@key 20000106/p115/abs1 -/
def hoechststrafe (tattag : Datum) : Option Nat :=
  if Datum.lt tattag inKraft then none else some 4500

theorem strafe_grenze_stmk : hoechststrafe ⟨2012, 12, 6⟩ = none ∧ hoechststrafe ⟨2012, 12, 7⟩ = some 4500 := by
  decide +kernel

/-- Vergleich der allgemeinen Rahmen: Salzburg § 93 Abs 2 (2 200 Euro), Steiermark § 115 Abs 2 (4 500 Euro). -/
theorem strafe_steiermark_salzburg :
    hoechststrafe ⟨2026, 1, 7⟩ = some 4500 ∧
      SKAG.Betrieb.strafrahmen ⟨2026, 1, 7⟩ false false = .rahmen ⟨2200, 2⟩ := by
  decide +kernel

end AustrianLawLean.StKAG.Betrieb
