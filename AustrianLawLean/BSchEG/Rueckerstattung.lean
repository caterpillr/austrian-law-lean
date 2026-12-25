import AustrianLawLean.BSchEG.Hoehe
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauarbeiter-Schlechtwetterentschädigung: Prüfung des Erstattungsantrags, Rückforderung und Ausscheiden aus dem BUAG (§§ 5, 10, 11, 19 BSchEG 1957)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026 (abgefragt am 24. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 5 (`NOR40163642`, ab 1. 11. 2014), § 10 (`NOR40163644`, ab 1. 11. 2014), § 11 (`NOR40028075`, ab 1. 5. 1996), § 19
(`NOR40279687`, ab 30. 7. 2026). Bauarbeiter-Urlaubs- und Abfertigungsgesetz (BUAG), Gesetzesnummer `10008275`:
§ 40 (`NOR40280789`, Abs 52, gelesen am 24. 12. 2026).

Zitate:
* **§ 5 Abs 3 BSchEG:** „Ansprüche auf Schlechtwetterentschädigung, die auf Grund von Kollektivverträgen oder dienstrechtlichen
  Regelungen zustehen, sind auf die Schlechtwetterentschädigung nach diesem Bundesgesetz anzurechnen. Für über das Höchstausmaß gemäß
  § 4 Abs. 3 hinaus gewährte Schlechtwetterentschädigungen besteht kein Anspruch auf Rückerstattung gemäß § 8.“
* **§ 10 Abs 2 Satz 2 und 3 BSchEG:** „Bezweifelt die Urlaubs- und Abfertigungskasse die Richtigkeit von Angaben im Antrag, so hat
  sie die Gründe hiefür dem Arbeitgeber mitzuteilen und von ihm eine Klarstellung einzuholen. Gibt der Arbeitgeber keine oder keine
  ausreichende Klarstellung, so hat die Urlaubs- und Abfertigungskasse die Rückerstattung zu verweigern.“
* **§ 10 Abs 3 BSchEG:** „Der Arbeitgeber hat der Urlaubs- und Abfertigungskasse auf Verlangen in die zur Überprüfung der
  Richtigkeit der Erstattungsanträge maßgebenden Unterlagen (Lohnaufzeichnungen, Schichtbücher und dgl.) Einsicht zu gewähren und
  alle hiefür erforderlichen Auskünfte zu erteilen, insbesondere jene, die zur Überprüfung des Vorliegens der Voraussetzungen für die
  Inanspruchnahme der Schlechtwetterentschädigung notwendig sind. Kommt der Arbeitgeber dieser Verpflichtung nicht nach, so verliert
  er den Anspruch auf Rückerstattung.“
* **§ 11 Abs 1 BSchEG:** „Stellt die Urlaubs- und Abfertigungskasse auf Grund einer nachträglichen Prüfung der Unterlagen fest, daß
  die Angaben im Antrag bzw. in der Klarstellung gemäß § 10 Abs. 2 den Tatsachen nicht entsprechen, oder verweigert der Arbeitgeber
  entgegen § 10 Abs. 3 die Prüfung, so hat die Urlaubs- und Abfertigungskasse Anspruch auf Rückforderung der bereits erstatteten
  Beträge. Die Aufrechnung solcher Beträge mit noch offenen Rückerstattungsansprüchen des Arbeitgebers ist zulässig.“
* **§ 19 Abs 19 Satz 4 und 5 BSchEG:** „Betriebe, die unter § 40 Abs. 52 BUAG fallen, können für Zeiträume, in denen das BUAG nicht
  mehr zur Anwendung kommt, keine Rückerstattung nach § 8 beantragen. Für diese Zeiträume entfällt auch die Beitragspflicht nach
  § 12 Abs. 4.“
* **§ 40 Abs 52 Satz 1 und 2 BUAG:** „Für Spenglerbetriebe, die gemäß § 43 in das System der Urlaubs- und Abfertigungskasse
  einbezogen wurden, kann bis spätestens 31. Oktober 2026 bei der Urlaubs- und Abfertigungskasse beantragt werden, dass sie mit
  Ablauf des Zuschlagszeitraumes Dezember 2026 nicht mehr in das System der Urlaubs- und Abfertigungskasse einbezogen sind, sofern im
  Betrieb ausschließlich vorgehängte hinterlüftete Fassaden ausgenommen solche nach § 2 Abs. 6 montiert werden, eine unbeschränkte
  oder eingeschränkte Gewerbeberechtigung Metalltechnik vorliegt sowie die vorgeschriebenen und fälligen Zuschlagsleistungen
  entrichtet sind. Ein solcher Antrag kann auch bis spätestens 31. Oktober 2027 gestellt werden; diesfalls endet die Einbeziehung in
  das System der Urlaubs- und Abfertigungskasse mit Ablauf des Zuschlagszeitraumes Dezember 2027.“

## Geltungsbeginn

`antragPruefen` rechnet § 10 in der Fassung ab 1. 11. 2014 und `rueckforderung` § 11 in der Fassung ab 1. 5. 1996; maßgeblich ist der
letzte Tag des Abrechnungszeitraums, für frühere Tage `none`. Nach § 18 Abs 3 werden Verfahren über Ausfallszeiten vor dem 1. 5. 1996
nach den alten Vorschriften erledigt.

## Rechtsprechung

Abfrage `ris.py judikatur "BArbSchlwEntschG" --gericht Vwgh --text` (62 Rechtssätze, 24. 12. 2026). Die Entscheidungen von 1995
ergingen zur früheren Gliederung (§ 9 Unterlagen, § 10 Abs 3 Rückforderung); sie sind keine harte Bedingung des geltenden Textes.
* **VwGH 13. 6. 1995, 95/08/0007** (ECLI:AT:VWGH:1995:1995080007.X05): »Das Gesetz knüpft hinsichtlich des Rückforderungsanspruches der Behörde nicht an eine strafgerichtliche Verurteilung«. Er sehe entweder die Rückzahlung des zu Unrecht geleisteten Betrags vor, sofern dieser aus den Aufzeichnungen zu errechnen ist, oder »die Rückforderung der gesamten Summe (ungeachtet der Frage, ob nicht ein Teil davon tatsächlich zurecht geleistet wurde) als Sanktion für die Nichtvorlage (oder das Nichtvorhandensein) der maßgeblichen Unterlagen« (`rueckforderungRechtssatz`).
* **VwGH 13. 6. 1995, 95/08/0007** (ECLI:AT:VWGH:1995:1995080007.X03): »Nur in diesem Fall kann nämlich ziffernmäßig festgestellt werden, inwiefern die Angaben nicht den Tatsachen entsprechen und IN DIESEM UMFANG eine Verpflichtung zur Rückzahlung ausgesprochen werden.« Er stützt die Untergrenze (nur der unrichtige Teil), wenn die Unterlagen vorhanden sind.
* **VwGH 13. 6. 1995, 95/08/0007** (ECLI:AT:VWGH:1995:1995080007.X04): Sind die Unterlagen nicht mehr vorhanden, verliert der Dienstgeber
  den Anspruch rückwirkend und hat zur Gänze zurückzuzahlen; bei Anerkennung durch rechtskräftigen Bescheid erst nach Wiederaufnahme.
* **VwGH 13. 6. 1995, 95/08/0007** (ECLI:AT:VWGH:1995:1995080007.X02): Eine Verjährung sieht das Gesetz nicht vor; die Verjährungsregeln
  des ABGB sind nicht analog anzuwenden. Das Modell führt keine Frist für die Rückforderung.
* **VwGH 10. 12. 1987, 87/09/0226** (ECLI:AT:VWGH:1987:1987090226.X01) und **VwGH 19. 5. 1998, 98/11/0037**: Den Antrag kann nur stellen,
  wer die Beträge selbst ausgezahlt hat (auch der Insolvenz-Ausfallgeld-Fonds an Stelle des Arbeitgebers). Modelliert als Eingabe
  `selbstAusgezahlt` (**Rechtsprechungssatz** `ohne_eigene_auszahlung_kein_antrag`).
* **VwGH 6. 5. 1966, 0024/66** (ECLI:AT:VWGH:1966:1966000024.X02): Die Entscheidung des Arbeitgebers nach § 5, die Arbeit
  einzustellen, nimmt der Prüfung, ob Schlechtwetter herrschte, nicht vorweg. Nicht als eigene Funktion modelliert.

## Befunde

* **Verweigerte Unterlagen kosten den ganzen Anspruch** (`einsicht_verweigert_verloren`, `rueckforderung_verweigert_alles`): Wer die
  Einsicht nicht gewährt, verliert die Rückerstattung; bereits Erstattetes kann zur Gänze zurückgefordert werden.
* **Bei bloß unrichtigen Angaben lässt der Wortlaut den Umfang offen** (`rueckforderung_unrichtig_spanne`): „der bereits erstatteten
  Beträge“ kann den unrichtigen Teil oder alles meinen. Die Rechtsprechung zur früheren Fassung beschränkt auf den errechenbaren
  unrichtigen Teil; die ganze Summe nennt sie nur als Sanktion dafür, dass die Unterlagen fehlen.

## Lesarten

* **Rückforderung bei unrichtigen Angaben:** Das Ergebnis ist eine Spanne vom unrichtigen Teil bis zum ganzen Erstatteten.
* **Klarstellung ohne Frist:** Das Gesetz nennt keine Frist für die Klarstellung; eine ausstehende Klarstellung ist nicht „keine“.
* **Anrechnung (§ 5 Abs 3 Satz 1):** Wer auf Grund eines Kollektivvertrags mehr erhält, erhält den höheren Betrag, nicht die Summe.
* **Antragsfrist des § 40 Abs 52 BUAG:** Der 31. 10. 2026 ist ein Samstag, der 31. 10. 2027 ein Sonntag, der 1. November ein Feiertag.
  Ob die Frist auf den 2. November rückt, ist offen (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`).
* **Antrag vor dem 30. 7. 2026:** BGBl. I Nr. 66/2026 ist am 29. 7. 2026 kundgemacht; § 40 Abs 52 BUAG nennt kein eigenes
  Inkrafttreten. `ausscheideJahr` gibt für frühere Tage `none`, `buagGiltNoch` behandelt sie wie ohne Antrag.
* **„mit Ablauf des Zuschlagszeitraumes Dezember“:** Das Modell rechnet nur mit dem Kalenderjahr des Ausscheidens; ein Zeitraum ab dem
  Folgejahr ist ‚ohne BUAG‘.

## Nicht modelliert

* Ob Unterlagen außerhalb der Aufbewahrungsfrist fehlen dürfen (95/08/0007, X03: ‚jedenfalls dann‘, wenn die Überprüfung innerhalb
  der Frist liegt) und dass nach X04 ein rechtskräftiger Bescheid erst in einem Wiederaufnahmsverfahren zu beseitigen ist.
* § 5 Abs 3 Satz 2 als eigene Funktion: Dass über das Höchstausmaß hinaus Gewährtes nicht rückerstattet wird, folgt für Baustellen
  im Inland aus der Kappung der Stunden in `Hoehe.kappung`.
* § 9 (Durchführung durch die Kasse, Weisungen, Verwaltungskosten), § 10 Abs 1 Satz 2 (Webanwendung; keine Folge genannt), § 10 Abs 2
  Satz 1 (Inhalt des Antrags), § 10 Abs 4 und § 11 Abs 2 (Arbeits- und Sozialgericht).
* § 40 Abs 52 BUAG Satz 3 und folgende (Bestreiten der Voraussetzungen, Bezirksverwaltungsbehörde, Zuschläge): Die Voraussetzungen
  sind eine `Wertung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 3, 10, 11, 19 Abs 19 BSchEG 1957, § 40 Abs 52 BUAG | `einsicht_verweigert_verloren`, `rueckforderung_unrichtig_spanne`, `aufrechnung_summe`, `ausscheiden_grenze`

namespace AustrianLawLean.BSchEG.Rueckerstattung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Anrechnung kollektivvertraglicher Ansprüche (§ 5 Abs 3 Satz 1) -/

/-- § 5 Abs 3 Satz 1: Was der Arbeitnehmer insgesamt erhält, wenn ihm nach dem Gesetz `gesetzlich` und nach Kollektivvertrag oder
    dienstrechtlicher Regelung `kv` Cent zustehen (**Lesart:** Anrechnung, nicht Summe). -/
def gesamtAnspruch (gesetzlich kv : Nat) : Nat := gesetzlich + (kv - gesetzlich)

/-- **Satz (Anrechnung):** Der Anspruch ist der höhere der beiden Beträge. -/
theorem gesamtAnspruch_eq_max (g k : Nat) : gesamtAnspruch g k = max g k := by
  unfold gesamtAnspruch; omega

example : gesamtAnspruch 9600 12000 = 12000 ∧ gesamtAnspruch 9600 8000 = 9600 := by decide
example : gesamtAnspruch 9600 12000 = max 9600 12000 := gesamtAnspruch_eq_max _ _

/-! ## Prüfung des Erstattungsantrags (§ 10 Abs 2 und 3) -/

/-- Stand der Klarstellung nach § 10 Abs 2. -/
inductive Klarstellung where
  /-- Noch nicht gegeben; eine Frist nennt das Gesetz nicht. -/
  | ausstehend
  /-- Der Arbeitgeber gibt keine. -/
  | keine
  /-- Gegeben; ob sie ausreicht, ist eine Wertung. -/
  | gegeben (ausreichend : Wertung)

/-- Der Antrag aus Sicht der Kasse. Alle Felder sind Pflichtfelder. -/
structure Antrag where
  /-- Der Antragsteller hat die Entschädigung selbst ausgezahlt (87/09/0226, 98/11/0037). -/
  selbstAusgezahlt : Bool
  /-- Ausfall auf einer Auslandsbaustelle (§ 4 Abs 4: §§ 8, 10 Abs 1 und 2 sind nicht anzuwenden). -/
  auslandsbaustelle : Bool
  /-- Der Arbeitgeber hat Einsicht oder Auskünfte auf Verlangen nicht gewährt (§ 10 Abs 3). -/
  einsichtVerweigert : Bool
  /-- Die Kasse bezweifelt die Richtigkeit von Angaben. -/
  zweifel : Bool
  /-- Die Kasse hat die Gründe des Zweifels mitgeteilt. -/
  gruendeMitgeteilt : Bool
  klarstellung : Klarstellung

/-- Ausgang der Prüfung. `keinHindernis` heißt nur, dass § 10 Abs 2 und 3 nicht entgegenstehen, nicht dass erstattet wird. -/
inductive Ergebnis where
  | keinAntragsrecht
  | anspruchVerloren
  | gruendeNochMitzuteilen
  | klarstellungAusstehend
  | verweigert
  | keinHindernis
  | offen
  deriving DecidableEq, Repr

/-- § 10 Abs 2 und 3: Prüfung eines Erstattungsantrags über einen Abrechnungszeitraum mit dem letzten Tag `stichtag`. Die
    feststehenden Ausschlüsse kommen vor der Wertung. `none` vor dem 1. 11. 2014. -/
def antragPruefen (stichtag : Datum) (a : Antrag) : Option Ergebnis :=
  if stichtag.lt ⟨2014, 11, 1⟩ then none
  else some <|
    if a.auslandsbaustelle || !a.selbstAusgezahlt then .keinAntragsrecht
    else if a.einsichtVerweigert then .anspruchVerloren
    else if !a.zweifel then .keinHindernis
    else if !a.gruendeMitgeteilt then .gruendeNochMitzuteilen
    else match a.klarstellung with
      | .ausstehend => .klarstellungAusstehend
      | .keine => .verweigert
      | .gegeben .ja => .keinHindernis
      | .gegeben .nein => .verweigert
      | .gegeben .offen => .offen

/-- Muster: ausgezahlt, Einsicht gewährt, keine Zweifel. -/
def musterAntrag : Antrag :=
  { selbstAusgezahlt := true, auslandsbaustelle := false, einsichtVerweigert := false, zweifel := false, gruendeMitgeteilt := false,
    klarstellung := .ausstehend }

/-- **Rechtsprechungssatz** (VwGH 87/09/0226, ECLI:AT:VWGH:1987:1987090226.X01): Ohne eigene Auszahlung gibt es kein Antragsrecht,
    was immer sonst vorliegt. -/
theorem ohne_eigene_auszahlung_kein_antrag (z : Datum) (hz : z.lt ⟨2014, 11, 1⟩ = false) (a : Antrag)
    (h : a.selbstAusgezahlt = false) : antragPruefen z a = some .keinAntragsrecht := by
  simp [antragPruefen, hz, h]

example : antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with selbstAusgezahlt := false } = some .keinAntragsrecht :=
  ohne_eigene_auszahlung_kein_antrag _ (by decide) _ rfl

/-- **Satz (§ 10 Abs 3 Satz 2):** Verweigerte Einsicht verliert den Anspruch, auch wenn die Kasse keine Zweifel hat oder die
    Klarstellung ausreicht. -/
theorem einsicht_verweigert_verloren (z : Datum) (hz : z.lt ⟨2014, 11, 1⟩ = false) (a : Antrag)
    (h0 : a.auslandsbaustelle = false)
    (h1 : a.selbstAusgezahlt = true) (h2 : a.einsichtVerweigert = true) : antragPruefen z a = some .anspruchVerloren := by
  simp [antragPruefen, hz, h0, h1, h2]

example : antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with einsichtVerweigert := true } = some .anspruchVerloren :=
  einsicht_verweigert_verloren _ (by decide) _ rfl rfl rfl

/-- § 10 Abs 2: Alle Ausgänge bei Zweifeln, und der Geltungsbeginn. -/
theorem zweifel_ausgaenge :
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with auslandsbaustelle := true } = some .keinAntragsrecht ∧
    antragPruefen ⟨2014, 10, 31⟩ musterAntrag = none ∧
    antragPruefen ⟨2014, 11, 1⟩ musterAntrag = some .keinHindernis ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true } = some .gruendeNochMitzuteilen ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true, gruendeMitgeteilt := true } = some .klarstellungAusstehend ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true, gruendeMitgeteilt := true, klarstellung := .keine } =
      some .verweigert ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true, gruendeMitgeteilt := true, klarstellung := .gegeben .ja } =
      some .keinHindernis ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true, gruendeMitgeteilt := true, klarstellung := .gegeben .nein } =
      some .verweigert ∧
    antragPruefen ⟨2026, 12, 31⟩ { musterAntrag with zweifel := true, gruendeMitgeteilt := true, klarstellung := .gegeben .offen } =
      some .offen := by decide

/-! ## Rückforderung (§ 11 Abs 1) -/

/-- Ergebnis einer nachträglichen Prüfung. Beträge in Cent. -/
structure Nachpruefung where
  /-- Die Kasse stellt fest, dass Angaben nicht den Tatsachen entsprechen. -/
  angabenUnrichtig : Bool
  /-- Der Arbeitgeber verweigert entgegen § 10 Abs 3 die Prüfung. -/
  pruefungVerweigert : Bool
  /-- Bereits erstattete Beträge. -/
  erstattet : Nat
  /-- Der aus den Aufzeichnungen errechenbare unrichtige Teil; `none`, wenn er nicht errechenbar ist. -/
  unrichtigerTeil : Option Nat
  /-- Die für die Überprüfung maßgebenden Unterlagen sind nicht (mehr) vorhanden (95/08/0007, X04 und X05, zur früheren Fassung). -/
  unterlagenFehlen : Bool

/-- Rückforderbarer Betrag als Spanne: `mindestens` und `hoechstens` in Cent. -/
structure Spanne where
  mindestens : Nat
  hoechstens : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 1 nach dem Wortlaut. Ohne Grund (weder unrichtige Angaben noch verweigerte Prüfung) nichts; bei verweigerter
    Prüfung alles (§ 10 Abs 3: Verlust des Anspruchs); bei unrichtigen Angaben vom errechenbaren Teil bis alles (**Lesart:** der
    Wortlaut nennt den Umfang nicht); ist der Teil nicht errechenbar, von null bis alles. Fehlen die Unterlagen, ohne dass Angaben als
    unrichtig feststehen, ist auch nichts nicht gesichert (null bis alles; 95/08/0007, X04). `none` vor dem 1. 5. 1996. -/
def rueckforderung (stichtag : Datum) (p : Nachpruefung) : Option Spanne :=
  if stichtag.lt ⟨1996, 5, 1⟩ then none
  else some <|
    if p.pruefungVerweigert then ⟨p.erstattet, p.erstattet⟩
    else if p.angabenUnrichtig then ⟨min (p.unrichtigerTeil.getD 0) p.erstattet, p.erstattet⟩
    else if p.unterlagenFehlen then ⟨0, p.erstattet⟩
    else ⟨0, 0⟩

/-- Die Lesart der Rechtsprechung zur früheren Fassung (95/08/0007, ECLI:AT:VWGH:1995:1995080007.X05 und X04): Bei verweigerter
    Prüfung oder fehlenden Unterlagen die gesamte Summe (Sanktion), sonst der errechenbare unrichtige Teil. `none`, wenn Angaben
    unrichtig sind, die Unterlagen vorhanden sind und der Teil nicht errechenbar ist: Dazu sagt die Rechtsprechung nichts. -/
def rueckforderungRechtssatz (p : Nachpruefung) : Option Nat :=
  if p.pruefungVerweigert || p.unterlagenFehlen then some p.erstattet
  else if p.angabenUnrichtig then p.unrichtigerTeil.map (min · p.erstattet)
  else some 0

/-- **Satz (Sanktion):** Bei verweigerter Prüfung ist die ganze erstattete Summe rückforderbar. -/
theorem rueckforderung_verweigert_alles (z : Datum) (hz : z.lt ⟨1996, 5, 1⟩ = false) (p : Nachpruefung)
    (h : p.pruefungVerweigert = true) : rueckforderung z p = some ⟨p.erstattet, p.erstattet⟩ := by
  simp [rueckforderung, hz, h]

/-- Muster: 1 000 Euro erstattet, davon 200 Euro nachweislich unrichtig, Unterlagen vorhanden. -/
def musterNachpruefung : Nachpruefung :=
  { angabenUnrichtig := true, pruefungVerweigert := false, erstattet := 100000, unrichtigerTeil := some 20000,
    unterlagenFehlen := false }

example : rueckforderung ⟨2026, 12, 31⟩ { musterNachpruefung with pruefungVerweigert := true } = some ⟨100000, 100000⟩ :=
  rueckforderung_verweigert_alles _ (by decide) _ rfl

/-- § 11: Die Spanne nach dem Wortlaut und der Wert nach der Rechtsprechung im Muster, ohne Grund nichts, fehlende Unterlagen, und der
    Geltungsbeginn. -/
theorem rueckforderung_unrichtig_spanne :
    rueckforderung ⟨2026, 12, 31⟩ musterNachpruefung = some ⟨20000, 100000⟩ ∧
    rueckforderungRechtssatz musterNachpruefung = some 20000 ∧
    rueckforderung ⟨2026, 12, 31⟩ { musterNachpruefung with unrichtigerTeil := none } = some ⟨0, 100000⟩ ∧
    rueckforderungRechtssatz { musterNachpruefung with unrichtigerTeil := none } = none ∧
    rueckforderungRechtssatz { musterNachpruefung with unrichtigerTeil := none, unterlagenFehlen := true } = some 100000 ∧
    rueckforderung ⟨2026, 12, 31⟩ { musterNachpruefung with angabenUnrichtig := false } = some ⟨0, 0⟩ ∧
    rueckforderungRechtssatz { musterNachpruefung with angabenUnrichtig := false } = some 0 ∧
    rueckforderung ⟨2026, 12, 31⟩ { musterNachpruefung with angabenUnrichtig := false, unterlagenFehlen := true } = some ⟨0, 100000⟩ ∧
    rueckforderungRechtssatz { musterNachpruefung with angabenUnrichtig := false, unterlagenFehlen := true } = some 100000 ∧
    rueckforderung ⟨1996, 4, 30⟩ musterNachpruefung = none ∧
    rueckforderung ⟨1996, 5, 1⟩ musterNachpruefung = some ⟨20000, 100000⟩ := by decide

/-- **Satz (Rechtsprechung im Rahmen des Wortlauts):** Sagt die Rechtsprechung einen Betrag, liegt er in der Spanne des Wortlauts. -/
theorem rechtssatz_in_spanne (z : Datum) (hz : z.lt ⟨1996, 5, 1⟩ = false) (p : Nachpruefung) (s : Spanne) (r : Nat)
    (h : rueckforderung z p = some s) (hr : rueckforderungRechtssatz p = some r) : s.mindestens ≤ r ∧ r ≤ s.hoechstens := by
  unfold rueckforderung at h
  rw [hz] at h
  unfold rueckforderungRechtssatz at hr
  cases hv : p.pruefungVerweigert <;> cases ha : p.angabenUnrichtig <;> cases hu : p.unterlagenFehlen <;>
    cases ht : p.unrichtigerTeil <;> simp [hv, ha, hu, ht] at h hr ⊢ <;> subst h <;> subst hr <;> simp <;> omega

example : (20000 : Nat) ≤ 20000 ∧ (20000 : Nat) ≤ 100000 :=
  rechtssatz_in_spanne ⟨2026, 12, 31⟩ (by decide) musterNachpruefung ⟨20000, 100000⟩ 20000 (by decide) (by decide)

/-! ## Aufrechnung (§ 11 Abs 1 Satz 2) -/

/-- § 11 Abs 1 Satz 2: Aufrechnung der Rückforderung `rueck` mit noch offenen Rückerstattungsansprüchen `offen`: verbleibende
    Rückforderung und verbleibender Anspruch des Arbeitgebers, in Cent. Zulässig ist die Aufrechnung, nicht geboten. -/
def aufgerechnet (rueck offen : Nat) : Nat × Nat := (rueck - min rueck offen, offen - min rueck offen)

/-- **Satz (Aufrechnung):** Danach bleibt höchstens eine Seite offen, und der Saldo ändert sich nicht. -/
theorem aufrechnung_summe (r o : Nat) :
    ((aufgerechnet r o).1 = 0 ∨ (aufgerechnet r o).2 = 0) ∧ (aufgerechnet r o).1 + o = (aufgerechnet r o).2 + r := by
  unfold aufgerechnet; dsimp only; omega

example : aufgerechnet 100000 30000 = (70000, 0) ∧ aufgerechnet 30000 100000 = (0, 70000) := by decide
example : (aufgerechnet 100000 30000).1 = 0 ∨ (aufgerechnet 100000 30000).2 = 0 := (aufrechnung_summe _ _).1

/-! ## Spenglerbetriebe, die aus dem BUAG ausscheiden (§ 19 Abs 19 BSchEG, § 40 Abs 52 BUAG) -/

/-- § 40 Abs 52 BUAG: Das Kalenderjahr, mit dessen Zuschlagszeitraum Dezember die Einbeziehung endet, bei Antrag am Tag `antrag` und
    erfüllten Voraussetzungen. `some (2026, 2026)`: fest; `some (2026, 2027)`: offen zwischen beiden (Fristende am Wochenende);
    `none`: zu spät, oder vor dem 30. 7. 2026 (vor Inkrafttreten, kein Antrag nach dieser Bestimmung). -/
def ausscheideJahr (antrag : Datum) : Option (Nat × Nat) :=
  if antrag.lt ⟨2026, 7, 30⟩ then none
  else
    match rechtzeitigMitOderOhneVerschiebung ⟨2026, 10, 31⟩ antrag, rechtzeitigMitOderOhneVerschiebung ⟨2027, 10, 31⟩ antrag with
    | .ja, _ => some (2026, 2026)
    | .offen, _ => some (2026, 2027)
    | .nein, .ja => some (2027, 2027)
    | .nein, .offen => some (2027, 9999)
    | .nein, .nein => none

/-- § 19 Abs 19 Satz 4 und 5: Ist der Zeitraum im Kalenderjahr `jahr` noch einer, für den das BUAG gilt (dann Rückerstattung nach § 8
    möglich und Beitragspflicht)? `voraussetzungen`: die Voraussetzungen des § 40 Abs 52 BUAG; `antrag`: Tag des Antrags, `none` ohne
    Antrag. -/
def buagGiltNoch (voraussetzungen : Wertung) (antrag : Option Datum) (jahr : Nat) : Wertung :=
  match antrag.bind ausscheideJahr with
  | none => .ja
  | some (frueh, spaet) =>
    if jahr ≤ frueh then .ja
    else match voraussetzungen with
      | .nein => .ja
      | .ja => if spaet < jahr then .nein else .offen
      | .offen => .offen

/-- Die Antragsfristen: 31. 10. 2026 (Samstag) und 31. 10. 2027 (Sonntag), dazwischen und danach. -/
theorem ausscheiden_grenze :
    ausscheideJahr ⟨2000, 1, 1⟩ = none ∧ ausscheideJahr ⟨2026, 7, 29⟩ = none ∧ ausscheideJahr ⟨2026, 7, 30⟩ = some (2026, 2026) ∧
    ausscheideJahr ⟨2026, 11, 1⟩ = some (2026, 2027) ∧ ausscheideJahr ⟨2027, 11, 1⟩ = some (2027, 9999) ∧
    ausscheideJahr ⟨2026, 10, 31⟩ = some (2026, 2026) ∧ ausscheideJahr ⟨2026, 11, 2⟩ = some (2026, 2027) ∧
    ausscheideJahr ⟨2026, 11, 3⟩ = some (2027, 2027) ∧ ausscheideJahr ⟨2027, 10, 31⟩ = some (2027, 2027) ∧
    ausscheideJahr ⟨2027, 11, 2⟩ = some (2027, 9999) ∧ ausscheideJahr ⟨2027, 11, 3⟩ = none := by decide +kernel

/-- Nach dem Ausscheiden gilt für den Betrieb weder die Rückerstattung noch die Beitragspflicht; ohne Antrag bleibt alles. -/
theorem buag_ende :
    buagGiltNoch .ja (some ⟨2026, 10, 30⟩) 2026 = .ja ∧ buagGiltNoch .ja (some ⟨2026, 10, 30⟩) 2027 = .nein ∧
    buagGiltNoch .ja (some ⟨2026, 11, 2⟩) 2027 = .offen ∧ buagGiltNoch .ja (some ⟨2026, 11, 2⟩) 2028 = .nein ∧
    buagGiltNoch .ja (some ⟨2027, 3, 1⟩) 2027 = .ja ∧ buagGiltNoch .ja (some ⟨2027, 3, 1⟩) 2028 = .nein ∧
    buagGiltNoch .offen (some ⟨2026, 8, 1⟩) 2027 = .offen ∧ buagGiltNoch .nein (some ⟨2026, 8, 1⟩) 2027 = .ja ∧
    buagGiltNoch .ja none 2030 = .ja ∧ buagGiltNoch .ja (some ⟨2027, 11, 3⟩) 2030 = .ja := by decide +kernel

end AustrianLawLean.BSchEG.Rueckerstattung
