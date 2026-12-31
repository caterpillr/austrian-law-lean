import AustrianLawLean.BAO.Fristen
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung

/-!
# Arbeitsplatz und Honorarmeldung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 30.12.2026, Mitteilungen nach § 109a EStG §§ 1, 2, 3 und 5 (NOR40282084, NOR40025334, NOR40074917, NOR40282085). Für § 4 Abs 4 Z 8 EStG gilt bis 31.12.2026 die Fassung vom 30.6.2026 (NOR40274822), ab dem ersten nach dem 31.12.2026 beginnenden Wirtschaftsjahr die Fassung vom 20.12.2026 (NOR40282693; § 124b Z 495).
Zitate ohne Änderungsvermerk wurden am 20.12.2026 gelesen, damals: § 4 `NOR40279886`.

§ 4 Abs 4 Z 8 Satz 1 (Fassung 20.12.2026, Auszug): „Aufwendungen und Ausgaben für ergonomisch geeignetes Mobiliar (insbesondere Schreibtisch, Drehstuhl, Beleuchtung) eines in der Wohnung eingerichteten Arbeitsplatzes bis zu insgesamt 300 Euro (Höchstbetrag pro Kalenderjahr)“

Das Modul hat zwei voneinander unabhängige Teile. Der erste rechnet das Arbeitsplatzpauschale nach § 4 Abs 4 Z 8 EStG für Wirtschaftsjahre, die 2026 beginnen (Pauschale 1 200 Euro oder 300 Euro nach den anderen Einkünften, Zwölftel je Monat, Aufteilung auf mehrere Betriebe, Mobiliar neben der kleinen Pauschale), und verweist für später beginnende Wirtschaftsjahre auf die gesonderte Mobiliarprüfung. Der zweite rechnet die Mitteilungspflicht nach § 109a EStG und der Verordnung (Grenzen je Leistungsart, Termine). Der Grenzbetrag von 13 539 Euro ist aus der ersten Stufe des Tarifs `Tarif.tarif2026` abgeleitet, nicht als eigene Zahl geführt (der Text der Z 8 nennt dieselbe Zahl; sie stimmt mit § 33 Abs 1 überein).

Die Fristen rechnen über `BAO.Fristen.fristEnde` (§ 108 Abs 3 BAO) mit einem Kalender als Parameter, nicht nach dem AVG.

## Rechtsprechung

VwGH 8.2.2007, 2006/15/0363 erwähnt § 109a im Zusammenhang mit der Abgabenerhebung. Keine Entscheidung über die neuen Betragsgrenzen oder den Übergang beim Arbeitsplatz. Hier nur Gesetzesfälle.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20001654/p2: Das für die Mitteilung zuständige Finanzamt (Umsatzsteuerfinanzamt) ist ein Verwaltungsakt ohne Rechenfolge.
@nicht-modelliert 20001654/p3/abs1/satz1, 20001654/p3/abs1/satz2: Ob die elektronische Übermittlung zumutbar ist, ist Eingabe; die Verordnung für die elektronische Übermittlung steht außerhalb.
@nicht-modelliert 20001654/p5/abs1, 20001654/p5/abs2: Der Beginn der Verordnung (Entgelt ab 2002) und die Freien Dienstverträge ab August 2023 liegen vor dem Zeitraum des Modells.
@nicht-modelliert 10004570/p4/abs1-3, 10004570/p4/abs3a, 10004570/p4/abs3b, 10004570/p4/abs4/satz1-2, 10004570/p4/abs4/z1-7, 10004570/p4/abs4/z9, 10004570/p4/abs5-12: Das Modul rechnet von § 4 nur das Arbeitsplatzpauschale (Abs 4 Z 8); die übrigen Absätze (Gewinnermittlung, Betriebsausgaben, Wechsel der Gewinnermittlungsart, Privatstiftungen, Einlagenrückzahlung) sind nicht Gegenstand dieses Moduls.
@nicht-modelliert 10004570/p4/abs4/z8/satz2: Die Zuordnung zu den Werbungskosten oder Betriebsausgaben ohne Aufteilung ist eine Voraussetzung der Mobiliarprüfung, die dieses Modul nur für 2026 rechnet.
@nicht-modelliert 10004570/p124b/z495: Siehe Annotation bei `wohnung`.

## Befunde

* **Annahme** (`wohnung`) — EStG § 4 Abs 4 Z 8 (Fassung bis 31.12.2026) und § 124b Z 495. Das Pauschale beträgt je Wirtschaftsjahr 1 200 Euro, wenn die anderen Einkünfte aus aktiver Erwerbstätigkeit, für die ein anderer Raum zur Verfügung steht, 13 539 Euro nicht übersteigen, sonst 300 Euro; bei Rumpfwirtschaftsjahr oder Wegfall einer Voraussetzung gilt für jeden Monat ein Zwölftel. Der Berücksichtigung eines Arbeitszimmers schließt das Pauschale aus. Der anderen Raum und das Arbeitszimmer sind Eingaben.
* **Modellgrenze** (`wohnung`) — Ab einem nach dem 31. Dezember 2026 beginnenden Wirtschaftsjahr gilt § 4 Abs 4 Z 8 neu (nur Mobiliar bis 300 Euro, Z 8 Satz 1 und 2 der Fassung vom 20.12.2026); das Modul gibt dafür `nurMobiliarPruefen` zurück und prüft das Mobiliar nicht. Ob die Aufwendungen schon als Arbeitszimmer berücksichtigt wurden, entscheidet der Raum allein nicht.
* **Annahme** (`betriebe`) — EStG § 4 Abs 4 Z 8 lit c (Fassung bis 31.12.2026). Bei mehreren Betrieben steht das Pauschale nur einmal zu und wird nach dem Verhältnis der Betriebseinnahmen aufgeteilt. Sind alle Betriebseinnahmen null, sagt der Text nichts; das Modul gibt `keineEinnahmen` zurück statt eine Verteilung zu erfinden.
* **Modellgrenze** (`honorar`) — § 109a EStG und § 1 Abs 2 der Verordnung. Die Grenzen (900 Euro im Jahr und 450 Euro je Leistung bis 2026, 1 800 und 900 Euro ab 2027) gelten nur für die Leistungen der Z 1 bis 8; die Z 9 (Lizenzgebühren nach § 99a EStG) ist nie befreit. Bei Mischfällen bleibt der Einfluss der Z 9 auf die Grenzen für Z 1 bis 8 offen.
* **Annahme** (`meldedaten`) — Verordnung § 3 Abs 1 Satz 3, Abs 2 und 3. Die Mitteilung an das Finanzamt ist bis Ende Februar des Folgejahres elektronisch, sonst bis Ende Jänner mit dem amtlichen Vordruck zu übermitteln; die gleichlautende Mitteilung an den Empfänger bis Ende Jänner (Abs 3, unabhängig von der Zumutbarkeit der elektronischen Übermittlung). Das Datum der Frist an das Finanzamt rückt nach § 108 Abs 3 BAO auf den nächsten Werktag; ob die BAO-Regel auch für die Frist an den Empfänger gilt, ist offen, sie bleibt nominell.
* **Annahme** (`mobiliar2026`) — EStG § 4 Abs 4 Z 8 lit b Strich 2 (Fassung bis 31.12.2026). Neben dem kleinen Pauschale sind Aufwendungen für ergonomisches Mobiliar bis zu 300 Euro im Kalenderjahr abzugsfähig; die Kosten werden nach der Vorprüfung (einschließlich Vortrag) eingegeben, eine Aufteilung zwischen Werbungskosten und Betriebsausgaben gibt es nicht.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 114 Mutanten, 104 gültig, 102 getötet, 2 überlebt, 10 ungültig (Fehler in einer Definition). Die zwei Überlebenden sind gleichwertig: In `mobiliar2026` ist die Prüfung `andere > Grenze` neben `raum … == .pauschale (2500*monate)` schon durch `raum` gedeckt (kleines Pauschale gibt es nur über der Grenze), und `zimmer`/`andererRaum` werden in `raum` gleich behandelt (beide schließen aus). Satz ohne brechenden Mutanten: `summe_mal` (Hilfssatz über die Summe). Definitionen ohne Killer: keine. Nicht mutiert: `beispielKalender`, `beispielInhalt`.

## Nicht modelliert

Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
-/
-- Modultabelle: Arbeitsplatz und Mitteilungen nach § 109a | `pauschale_nach_einkuenften`, `anteile_ergeben_pauschale`, `unterbleiben_nur_unter_grenzen`, `lizenz_melden`, `empfaenger_ende_jaenner`, `finanzamt_nicht_vor_nominell`
namespace AustrianLawLean.EStG.BetrieblicheMeldung
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender)
open AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung
  (mitteilungsfrist Erbringer Kennzeichen kennzeichen109a Mitteilungsinhalt inhaltVollstaendig)

/-- Ausgang der Arbeitsplatzprüfung. Jeder Grund für „kein Pauschale“ ist ein eigener Fall. -/
inductive Arbeitsplatz where
  /-- Pauschale in Cent. -/
  | pauschale (cent : Nat)
  /-- Ab einem 2027 beginnenden Wirtschaftsjahr nur Mobiliar bis 300 Euro, gesondert zu prüfen. -/
  | nurMobiliarPruefen
  /-- Die Aufwendungen für ein Arbeitszimmer werden berücksichtigt: Das Pauschale ist ausgeschlossen (lit a Satz 2). -/
  | ausgeschlossenArbeitszimmer
  /-- Dem Steuerpflichtigen steht ein anderer Raum zur Verfügung: Das Pauschale steht nicht zu (lit a Satz 1). -/
  | ausgeschlossenAndererRaum
  /-- Das Wirtschaftsjahr beginnt vor 2026: nicht im Modell. -/
  | ausserhalbZeitraum
  /-- Mehr als zwölf Monate. -/
  | eingabeUngueltig
  deriving Repr, DecidableEq

/-- Der Grenzbetrag der anderen Einkünfte in Cent: die erste Stufe des Tarifs 2026 (13 539 Euro). Der Text der Z 8 nennt dieselbe Zahl.
    @key 10004570/p33/abs1/satz1 -/
def grenze2026Cent : Nat := 100 * Tarif.tarif2026.g1

/-- Pauschale je Monat in Cent: 1 200 Euro im Jahr bei anderen Einkünften bis zur Grenze, sonst 300 Euro im Jahr, jeweils ein Zwölftel.
    @key 10004570/p4/abs4/z8 -/
def monatsPauschaleCent (andereCent : Int) : Nat :=
  if andereCent ≤ (grenze2026Cent : Int) then 10000 else 2500

/-- Arbeitsplatzpauschale für ein Wirtschaftsjahr mit dem Beginn im `beginn`. Nur Beginnjahr 2026 mit maßgebenden aktiven Einkünften 2026 für Tätigkeiten
    mit anderem Raum. Qualifizierte Monate nach lit a und b werden vorgegeben (null Monate ergeben ein Pauschale von null).
    Ab Beginn 2027 ist die tatsächliche Möbelaufwendung gesondert zu prüfen.
    @key 10004570/p124b/z495, 10004570/p4/abs4/z8/satz1 -/
def wohnung (beginn monate : Nat) (andereCent : Int) (zimmer : Bool) : Arbeitsplatz :=
  if beginn < 2026 then .ausserhalbZeitraum
  else if monate > 12 then .eingabeUngueltig
  else if beginn ≥ 2027 then .nurMobiliarPruefen
  else if zimmer then .ausgeschlossenArbeitszimmer
  else .pauschale (monate * monatsPauschaleCent andereCent)

/-- Wie `wohnung`, mit der Eingabe, ob dem Steuerpflichtigen ein anderer Raum zur Verfügung steht (lit a Satz 1; für 2026 gerechnet). -/
def raum (beginn monate : Nat) (andereCent : Int) (zimmer andererRaum : Bool) : Arbeitsplatz :=
  match wohnung beginn monate andereCent zimmer with
  | .pauschale n => if beginn = 2026 && andererRaum then .ausgeschlossenAndererRaum else .pauschale n
  | r => r

/-- Die Pauschale 2026 beträgt ein Zwölftel je Monat: 100 Euro je Monat bei anderen Einkünften bis 13 539 Euro, sonst 25 Euro je Monat; sie
    wird nur ohne Arbeitszimmer und für höchstens zwölf Monate gewährt. -/
theorem pauschale_nach_einkuenften (m : Nat) (e : Int) (z : Bool) (n : Nat)
    (h : wohnung 2026 m e z = .pauschale n) :
    m ≤ 12 ∧ z = false ∧ (e ≤ (grenze2026Cent : Int) → n = m * 10000) ∧ ((grenze2026Cent : Int) < e → n = m * 2500) := by
  unfold wohnung at h
  by_cases c1 : m > 12
  · simp [c1] at h
  · by_cases c2 : z = true
    · simp [c1, c2] at h
    · have c2' : z = false := by simpa using c2
      simp [c1, c2'] at h
      refine ⟨by omega, c2', fun he => ?_, fun he => ?_⟩
      · simp [monatsPauschaleCent, he] at h
        omega
      · have : ¬ e ≤ (grenze2026Cent : Int) := by omega
        simp [monatsPauschaleCent, this] at h
        omega

/-- Ergebnis der Verteilung der Pauschale auf mehrere Betriebe. -/
inductive Verteilung where
  /-- Keine Betriebe eingegeben. -/
  | keinBetrieb
  /-- Mehrere Betriebe, alle Betriebseinnahmen null: Der Text sagt nichts zur Verteilung. -/
  | keineEinnahmen
  /-- Bruch je Betrieb als Zähler und Nenner in Cent vor Rundung (bei einem Betrieb die ganze Pauschale). -/
  | anteile (bruecheCent : List (Nat × Nat))
  deriving DecidableEq, Repr

/-- Bei mehreren Betrieben steht das Arbeitsplatzpauschale nur einmal zu und wird nach dem Verhältnis der Betriebseinnahmen aufgeteilt (Z 8 lit c, Fassung bis 31.12.2026).
    @key 10004570/p4/abs4/z8 -/
def betriebe (betrag : Nat) (einnahmen : List Nat) : Verteilung :=
  if einnahmen.isEmpty then .keinBetrieb
  else if einnahmen.length = 1 then .anteile [(betrag,1)]
  else if einnahmen.sum = 0 then .keineEinnahmen
  else .anteile (einnahmen.map fun n => (betrag*n,einnahmen.sum))

private theorem summe_mal (b : Nat) (es : List Nat) :
    ((es.map fun n => (b*n, es.sum)).map Prod.fst).sum = b * es.sum := by
  rw [List.map_map]
  have h : ∀ (xs : List Nat), (xs.map (Prod.fst ∘ fun n => (b*n, es.sum))).sum = b * xs.sum := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih => simp [Nat.mul_add] at ih ⊢; omega
  exact h es

/-- Bei mehreren Betrieben ergeben die Zähler zusammen das Pauschale mal die Summe der Betriebseinnahmen, bei gemeinsamem Nenner: Die Anteile geben genau die ganze Pauschale
    wieder, nie mehr. -/
theorem anteile_ergeben_pauschale (b : Nat) (es : List Nat) (xs : List (Nat × Nat)) (h2 : 1 < es.length)
    (h : betriebe b es = .anteile xs) :
    (xs.map Prod.fst).sum = b * es.sum ∧ ∀ p ∈ xs, p.2 = es.sum := by
  unfold betriebe at h
  have h1 : es.isEmpty = false := by
    cases es with
    | nil => simp at h2
    | cons _ _ => rfl
  have h3 : ¬ es.length = 1 := by omega
  simp only [h1, h3] at h
  by_cases c : es.sum = 0
  · simp [c] at h
  · simp [c] at h
    subst h
    refine ⟨summe_mal b es, ?_⟩
    intro p hp
    simp at hp
    obtain ⟨n, _, hn⟩ := hp
    rw [← hn]

/-- Ausgang der Mobiliarprüfung. -/
inductive Mobiliar where
  /-- Mehr als zwölf Monate. -/
  | eingabeUngueltig
  /-- Abzugsfähige Kosten in Cent. -/
  | betrag (cent : Nat)
  deriving DecidableEq, Repr

/-- Ergonomisches Mobiliar 2026: Neben dem kleinen Pauschale (andere Einkünfte über der Grenze) bis zu 300 Euro im Kalenderjahr, Kosten nach Vorprüfung einschließlich Vortrag.
    Keine Teilung zwischen Werbungskosten und Betriebsausgaben.
    @key 10004570/p4/abs4/z8 -/
def mobiliar2026 (monate : Nat) (andere : Int) (zimmer alsWerbungskosten : Bool)
    (kosten : Nat) (andererRaum : Bool := false) : Mobiliar :=
  if monate > 12 then .eingabeUngueltig
  else .betrag (if !alsWerbungskosten && andere > (grenze2026Cent : Int) && 0 < monate &&
      raum 2026 monate andere zimmer andererRaum == .pauschale (2500*monate) then min 30000 kosten else 0)

/-- Die Leistungsarten der Verordnung § 1 Abs 1: Aufsichtsrat (Z 1), Bausparkassen- und Versicherungsvertreter (Z 2), Stiftungsvorstand (Z 3), Vortragende (Z 4),
    Kolporteure (Z 5), Privatgeschäftsvermittler (Z 6), Funktionäre (Z 7), freie Dienstverträge (Z 8) und Lizenzgebühren (Z 9).
    @key 20001654/p1/abs1/satz1, 20001654/p1/abs1/z1, 20001654/p1/abs1/z2, 20001654/p1/abs1/z3, 20001654/p1/abs1/z4, 20001654/p1/abs1/z5, 20001654/p1/abs1/z6, 20001654/p1/abs1/z7, 20001654/p1/abs1/z8, 20001654/p1/abs1/z9 -/
inductive Art where
  | aufsicht | vertretungZ2 | stiftung | unterricht | zustellung | privatvermittlung
  | funktionZ7 | versicherterFreierVertrag | lizenz99a
  deriving Repr, DecidableEq

inductive Pflicht where
  /-- Das Zahlungsjahr liegt vor 2026: nicht im Modell. -/
  | ausserhalbZeitraum
  /-- Keine erfasste Leistung dieser Art oder nur Leistungen von null. -/
  | ausserhalb
  | kannUnterbleiben
  | melden
  /-- Mischfall mit Z 9: Die Reichweite der Ausnahme ist offen. -/
  | offen
  deriving Repr, DecidableEq

/-- Die Grenze je einzelne Leistung in Cent: 450 Euro bis 2026, 900 Euro ab 2027. Die Gesamtgrenze je Person beträgt das Doppelte.
    @key 20001654/p5/abs4 -/
def grenzeJe (jahr : Nat) : Nat := if jahr = 2026 then 45000 else 90000

/-- Alle Posten sind einzeln höchstens `limit` und zusammen höchstens das Doppelte. -/
def klein (limit : Nat) (ps : List (Art × Nat)) : Bool :=
  decide ((ps.map Prod.snd).sum ≤ 2*limit) && ps.all fun p => decide (p.2 ≤ limit)

/-- Je berechtigtem Auftraggeber, Empfänger und Zahlungsjahr alle erfassten
    Leistungen außerhalb eines Dienstverhältnisses. Je Leistung sind die Zahlungen
    einschließlich Reisekosten bereits zusammengefasst. Z 9 ist nie befreit.
    Bei Mischfällen bleibt der Einfluss von Z 9 auf die Grenzen für Z 1–8 offen. Die Art ist die Leistungsart, nach der gefragt wird.
    @key 20001654/p1/abs2, 20001654/p5/abs3, 20001654/p5/abs4
    -/
def honorar (jahr : Nat) (adressatenErfasst : Bool) (posten : List (Art × Nat)) (art : Art) : Pflicht :=
  if jahr < 2026 then .ausserhalbZeitraum
  else if !adressatenErfasst || !(posten.any fun p => p.1 == art) then .ausserhalb
  else if !(posten.any fun p => p.1 == art && p.2 != 0) then .ausserhalb
  else if art == .lizenz99a then .melden
  else
    if klein (grenzeJe jahr) posten then .kannUnterbleiben
    else if klein (grenzeJe jahr) (posten.filter fun p => p.1 != .lizenz99a) then .offen else .melden

/-- Die Mitteilung kann nur unterbleiben, wenn es sich nicht um Lizenzgebühren handelt, das Jahr 2026 oder später ist, alle Posten zusammen die Gesamtgrenze und
    jede Leistung die Einzelgrenze nicht überschreiten. -/
theorem unterbleiben_nur_unter_grenzen (j : Nat) (e : Bool) (ps : List (Art × Nat)) (art : Art)
    (h : honorar j e ps art = .kannUnterbleiben) :
    2026 ≤ j ∧ art ≠ .lizenz99a ∧ (ps.map Prod.snd).sum ≤ 2 * grenzeJe j ∧ ∀ p ∈ ps, p.2 ≤ grenzeJe j := by
  unfold honorar at h
  split at h
  · cases h
  · rename_i h1
    split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · rename_i h4
          split at h
          · rename_i h5
            refine ⟨by omega, ?_, ?_⟩
            · intro e'; subst e'; simp at h4
            · simp only [klein, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h5
              exact ⟨h5.1, fun p hp => by simpa using h5.2 p hp⟩
          · split at h <;> cases h

/-- Lizenzgebühren (Z 9) sind ab 2026 mit jedem Entgelt zu melden. -/
theorem lizenz_melden (j n : Nat) (h : 2026 ≤ j) (hn : n ≠ 0) :
    honorar j true [(.lizenz99a,n)] .lizenz99a = .melden := by
  simp [honorar, Nat.not_lt.mpr h, hn]

/-- Ausgang der Terminrechnung der Mitteilung. -/
inductive Meldung where
  /-- Das Zahlungsjahr liegt vor 2026. -/
  | ausserhalbZeitraum
  /-- Name und Anschrift, Art, Kalenderjahr oder Entgelt und Umsatzsteuer fehlen. -/
  | inhaltUnvollstaendig
  /-- Das Kennzeichen passt nicht zum Erbringer (Sozialversicherungsnummer, Geburtsdatum oder Steuernummer). -/
  | kennzeichenFalsch
  /-- Frist an das Finanzamt (nach § 108 Abs 3 BAO verschoben) und nominelle Frist an den Empfänger. -/
  | termine (finanzamt empfaenger : Datum)
  deriving DecidableEq, Repr

/-- Das Ende der Frist an das Finanzamt in Tageszahl: Ende Februar des Folgejahres (elektronisch zumutbar, § 3 Abs 1 Satz 3) oder Ende Jänner (Abs 2), nach § 108 Abs 3 BAO auf den nächsten Werktag
    verschoben, wenn es auf einen freien Tag fällt.
    @key 20001654/p3/abs1/satz3, 20001654/p3/abs2, 10003940/p108/abs3 -/
def finanzamtFrist (k : Kalender) (jahr : Nat) (elektronischZumutbar : Bool) : Nat :=
  BAO.Fristen.fristEnde k (.tage 0) (mitteilungsfrist jahr elektronischZumutbar)

/-- Die Verschiebung nach § 108 Abs 3 BAO rückt die Frist an das Finanzamt nie vor das nominelle Ende. -/
theorem finanzamt_nicht_vor_nominell (k : Kalender) (jahr : Nat) (z : Bool) :
    (mitteilungsfrist jahr z).toTag ≤ finanzamtFrist k jahr z := by
  simpa [finanzamtFrist, BAO.Fristen.rohEnde] using BAO.Fristen.fristEnde_ge_rohEnde k (.tage 0) (mitteilungsfrist jahr z)

/-- Bei Meldepflicht an das Umsatzsteuerfinanzamt und an den Empfänger. Die Frist an das Finanzamt rechnet `finanzamtFrist`, die an den Empfänger ist Ende Jänner des Folgejahres (§ 3 Abs 3),
    nominell, ohne Verschiebung (ob § 108 BAO dort gilt, ist offen), und unabhängig von der Zumutbarkeit der elektronischen Übermittlung.
    Das Feldschema folgt dem vorhandenen § 109a-Modell.
    @key 20001654/p3/abs3, 10004570/p109a/abs1/z1, 10004570/p109a/abs1/z2, 10004570/p109a/abs1/z3, 10004570/p109a/abs1/z4, 10004570/p109a/abs2
    -/
def meldedaten (k : Kalender) (jahr : Nat) (elektronischZumutbar : Bool) (daten : Mitteilungsinhalt)
    (person : Erbringer) (sv : Bool) (kennung : Kennzeichen) : Meldung :=
  if jahr < 2026 then .ausserhalbZeitraum
  else if !inhaltVollstaendig daten then .inhaltUnvollstaendig
  else if kennung != kennzeichen109a person sv then .kennzeichenFalsch
  else .termine (Datum.ofTag (finanzamtFrist k jahr elektronischZumutbar)) (mitteilungsfrist jahr false)

/-- Die Frist an den Empfänger ist Ende Jänner des Folgejahres. -/
theorem empfaenger_ende_jaenner (k : Kalender) (jahr : Nat) (z : Bool) (d : Mitteilungsinhalt) (p : Erbringer) (sv : Bool)
    (kn : Kennzeichen) (fa emp : Datum) (h : meldedaten k jahr z d p sv kn = .termine fa emp) :
    emp = ⟨jahr+1,1,31⟩ := by
  unfold meldedaten at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · cases h
        simp [mitteilungsfrist, VerrechnungMitteilungenWeitergeltung.endeMonat, Datum.tageImMonat]

private def beispielKalender : Kalender := {}
private def beispielInhalt : Mitteilungsinhalt := ⟨true,true,true,true⟩

example : honorar 2027 true [(.lizenz99a,0)] .lizenz99a = .ausserhalb := by decide

example : meldedaten beispielKalender 2026 true beispielInhalt .natuerlichePerson true .geburtsdatum = .kennzeichenFalsch ∧
    meldedaten beispielKalender 2026 true beispielInhalt .natuerlichePerson true .sozialversicherungsnummer =
      .termine ⟨2027,3,1⟩ ⟨2027,1,31⟩ ∧
    meldedaten beispielKalender 2026 false beispielInhalt .natuerlichePerson false .geburtsdatum =
      .termine ⟨2027,2,1⟩ ⟨2027,1,31⟩ ∧
    meldedaten beispielKalender 2026 true beispielInhalt .personenvereinigung false .steuernummer =
      .termine ⟨2027,3,1⟩ ⟨2027,1,31⟩ ∧
    meldedaten beispielKalender 2025 true beispielInhalt .natuerlichePerson true .sozialversicherungsnummer = .ausserhalbZeitraum ∧
    meldedaten beispielKalender 2026 true ⟨true,true,true,false⟩ .natuerlichePerson true .sozialversicherungsnummer =
      .inhaltUnvollstaendig := by decide +kernel

example : wohnung 2027 13 0 false = .eingabeUngueltig ∧
    wohnung 2025 12 0 false = .ausserhalbZeitraum ∧
    raum 2026 12 0 false true = .ausgeschlossenAndererRaum ∧
    wohnung 2026 0 0 false = .pauschale 0 ∧
    wohnung 2026 12 0 true = .ausgeschlossenArbeitszimmer := by decide +kernel

example : wohnung 2027 12 0 true = .nurMobiliarPruefen ∧
    honorar 2027 true [(.lizenz99a,90001),(.unterricht,100)] .unterricht = .offen := by decide

example : grenze2026Cent = 1353900 := by decide

example : wohnung 2026 12 1353900 false = .pauschale 120000 ∧
    wohnung 2026 6 1353901 false = .pauschale 15000 ∧
    wohnung 2027 12 0 false = .nurMobiliarPruefen ∧
    betriebe 120000 [2,1] = .anteile [(240000,3),(120000,3)] ∧
    betriebe 500 [0] = .anteile [(500,1)] ∧
    betriebe 500 [0,0] = .keineEinnahmen ∧
    betriebe 500 [] = .keinBetrieb ∧
    mobiliar2026 12 1400000 false false 40000 = .betrag 30000 ∧
    mobiliar2026 12 1400000 false false 40000 true = .betrag 0 ∧
    mobiliar2026 12 1400000 false false 20000 = .betrag 20000 ∧
    mobiliar2026 12 1300000 false false 40000 = .betrag 0 ∧
    mobiliar2026 13 1400000 false false 40000 = .eingabeUngueltig ∧
    honorar 2025 true [(.unterricht,100)] .unterricht = .ausserhalbZeitraum ∧
    honorar 2026 true [(.unterricht,45001)] .unterricht = .melden ∧
    honorar 2026 true [(.unterricht,45000),(.unterricht,45000)] .unterricht = .kannUnterbleiben ∧
    honorar 2027 true [(.unterricht,45001)] .unterricht = .kannUnterbleiben ∧
    honorar 2027 true [(.lizenz99a,1)] .lizenz99a = .melden ∧
    honorar 2027 true [(.unterricht,90000),(.unterricht,90000)] .unterricht = .kannUnterbleiben ∧
    honorar 2027 true [(.unterricht,90000),(.unterricht,90001)] .unterricht = .melden ∧
    honorar 2026 false [(.unterricht,100)] .unterricht = .ausserhalb ∧
    honorar 2026 true [(.aufsicht,100)] .unterricht = .ausserhalb ∧
    mobiliar2026 1 1400000 false false 40000 = .betrag 30000 ∧
    mobiliar2026 0 1400000 false false 40000 = .betrag 0 ∧
    mobiliar2026 12 1353900 false false 40000 = .betrag 0 ∧
    mobiliar2026 12 1353901 false false 40000 = .betrag 30000 := by decide
end AustrianLawLean.EStG.BetrieblicheMeldung
