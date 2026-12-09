import AustrianLawLean.ESAEG.Erstattung

/-!
# Beteiligungspublizität: Schwellen, Frist, Finanzinstrumente, Ruhen der Stimmrechte (§§ 130, 131, 132, 135, 137 BörseG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Börsegesetz 2018 (BörseG 2018), Gesetzesnummer `20009944`: § 130 (`NOR40195652`), § 131 (`NOR40195653`), § 132 (`NOR40195654`), § 135 (`NOR40195657`), § 137 (`NOR40195659`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 130 Abs 1 Satz 1 BörseG 2018:** „wenn als Folge dieses Erwerbs oder dieser Veräußerung der Anteil an den Stimmrechten 4 vH, 5 vH, 10 vH, 15 vH, 20 vH, 25 vH, 30 vH, 35 vH, 40 vH, 45 vH, 50 vH, 75 vH und 90 vH erreicht, übersteigt oder unterschreitet“
* **§ 130 Abs 1 Satz 2 BörseG 2018:** „Dies gilt auch für die Anteilsschwelle, die ein solcher Emittent gemäß § 27 Abs. 1 Z 1 ÜbG, in seiner Satzung vorgesehen hat.“
* **§ 130 Abs 1 Satz 4 BörseG 2018:** „Die Frist von zwei Handelstagen wird berechnet ab dem Tag, der auf den Tag folgt, an dem die Person 1. von dem Erwerb oder der Veräußerung oder der Möglichkeit der Ausübung der Stimmrechte Kenntnis erhält oder an dem sie unter den gegebenen Umständen davon hätte Kenntnis erhalten müssen“
* **§ 130 Abs 1 Satz 5 BörseG 2018:** „Die Emittenten können in ihrer Satzung zusätzlich noch eine Anteilsschwelle von 3 vH als relevante Schwelle festsetzen.“
* **§ 130 Abs 2 Satz 1 BörseG 2018:** „auch wenn die Ausübung dieser Stimmrechte ausgesetzt ist“
* **§ 131 Abs 2 BörseG 2018:** „es sei denn, das Finanzinstrument sieht ausschließlich einen Barausgleich vor; in diesem Fall wird die Anzahl der Stimmrechte auf einer Delta-angepassten Basis berechnet, wobei die nominale Anzahl der zugrunde liegenden Aktien mit dem Delta des Finanzinstruments multipliziert wird“
* **§ 131 Abs 3 Satz 2 BörseG 2018:** „In die Berechnung der Stimmrechte fließen nur Erwerbspositionen ein, welche nicht mit Veräußerungspositionen, die sich auf ein und denselben Emittenten beziehen, verrechnet werden.“
* **§ 135 Abs 3 BörseG 2018:** „wenn dieser Anteil die Schwelle von 5 vH oder 10 vH der Stimmrechte erreicht, über- oder unterschreitet“
* **§ 137 Abs 1 BörseG 2018:** „ruhen alle Stimmrechte an dem Emittenten, die dieser Person gehören oder die ihr gemäß § 133 zuzurechnen sind, im Ausmaß der Differenz zwischen dem neuen Stimmrechtsanteil und dem letzten von ihr gemeldeten Stimmrechtsanteil“ und „Die Stimmrechte können nach Ablauf von sechs Monaten ab Erfüllung der Meldepflicht wieder ausgeübt werden.“
* **§ 137 Abs 2 BörseG 2018:** „tritt die Rechtsfolge gemäß Abs. 1 nicht ein, wenn der Gesamtanteil des Meldepflichtigen am Emittenten 15 vH und die Anzahl der nicht gemeldeten Stimmrechte 3 vH nicht erreicht“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `ESAEG.Erstattung` (Arbeitstage als Näherung für Handelstage), `BoerseG.Strafen` (Strafen bei Verletzung nach § 141).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BörseG 2018 §130" --gericht Vwgh` (11 Treffer, die ersten zehn gelesen) und beim OGH (`Justiz`, 0 Treffer).
* **VwGH Ro 2022/02/0013 (29. 8. 2023), Rechtssatz J01 (ECLI:AT:VWGH:2023:RO2022020013.J01), zu § 130 Abs 1:** „Voraussetzung für eine Meldepflicht nach § 130 Abs. 1 BörseG 2018 ist der unmittelbare oder mittelbare Erwerb oder die Veräußerung von Aktien, sofern der Anteil an Stimmrechten, der nach diesem Erwerb oder dieser Veräußerung gehalten wird, einen in der Bestimmung genannten Schwellenwert erreicht, über- oder unterschreitet.“
  Das Modell prüft die Schwellenberührung (siehe `schwellenBeruehrt`); den Erwerb und die Zurechnung nach § 133 (die übrigen Rechtssätze der Entscheidung zur mittelbaren Veräußerung und zur Kontrollkette) prüft der Aufrufer.

## Befunde

* **Schwellenberührung (`schwellenBeruehrt`, `schwelle_exakt_erreicht`):** Meldepflicht besteht, wenn der Anteil nach dem Geschäft eine der dreizehn Schwellen erreicht, überschreitet oder unterschreitet. Das Modell rechnet ohne Rundung mit ganzen Stimmrechten (`T · Gesamtzahl ≤ Stimmrechte · 100`) und fragt, ob sich vor und nach dem Geschäft die Antwort auf „mindestens T vH“ ändert.
  Genau T vH zählt als erreicht (der Wortlaut „erreicht“). **Lesart:** Fällt der Anteil von oberhalb genau auf T vH, ist die Schwelle weder unterschritten noch hat sich die Antwort auf „mindestens T vH“ geändert; das Modell meldet dann nichts. Das Gesetz sagt nicht ausdrücklich, ob „erreicht“ auch beim Abstieg auf T gilt.
* **Erwerb und Veräußerung gleich (`schwellenBeruehrt_symmetrisch`):** Ob ein Anteil nach oben oder nach unten über eine Schwelle geht, ändert die Antwort nicht (Vertauschen von vorher und nachher gibt dieselbe Liste).
* **Satzungsschwelle 3 vH (`schwellen`):** Emittenten können eine zusätzliche Schwelle von 3 vH in der Satzung festsetzen; sie gilt nach dem Wortlaut erst, wenn die Satzungsbestimmung auf der Webseite veröffentlicht und der FMA mitgeteilt ist. Das Modell nimmt das als Schalter `satzung3` (Angabe des Aufrufers, ob beides geschehen ist).
* **Finanzinstrumente (`gewicht`, `zusammenrechnung_loest_aus`):** Instrumente zählen mit der vollen nominalen Anzahl der Aktien, bei reinem Barausgleich mit Delta-Anpassung (nominale Anzahl mal Delta). Das Modell rechnet Stimmrechte in Tausendsteln (Delta in Promille), damit auch das ohne Rundung geht. Nur Erwerbspositionen zählen, Veräußerungspositionen werden nicht verrechnet (§ 131 Abs 3 Satz 2, hier nur ausgeschlossen, nicht abgezogen).
  Nach § 132 Abs 1 werden Aktien und Instrumente zusammengerechnet; ein Anteil, der für sich keine Schwelle berührt, kann zusammen eine oder mehrere berühren.
* **Frist zwei Handelstage (`meldefristEnde`):** Die Frist beginnt mit dem Tag nach der Kenntnis (oder dem Tag, an dem die Person hätte Kenntnis erlangen müssen). **Lesart:** Handelstage sind hier Montag bis Freitag ohne die mitgegebenen Feiertage (`ESAEG.Erstattung.plusArbeitstage`); den Handelskalender der Börse kennt das Modell nicht. Dieselbe Frist gilt für die Veröffentlichung durch den Emittenten (§ 135 Abs 2 und 3, `veroeffentlichungEnde`).
* **Eigene Aktien (`eigeneAktienSchwelle`):** Der Emittent veröffentlicht den Anteil eigener Aktien, wenn er 5 vH oder 10 vH erreicht, über- oder unterschreitet (§ 135 Abs 3); Rechenweise wie bei § 130.
* **Ruhen der Stimmrechte (`ruhen`, `ruhen_ist_differenz`):** Bei Verletzung der Meldepflicht ruhen die Stimmrechte im Ausmaß der Differenz zwischen neuem und zuletzt gemeldetem Stimmrechtsanteil. Das Modell rechnet die Differenz in Stimmrechten (nur nach oben; geht der Anteil zurück, ruhen null) und gibt einen ehrlichen Ergebnistyp (`Ruhen.kein` oder `Ruhen.ruhen n`).
  Wird die Meldung binnen zwei Handelstagen nachgeholt und erreichen der Gesamtanteil 15 vH und die nicht gemeldeten Stimmrechte 3 vH nicht, tritt die Rechtsfolge nicht ein (Abs 2); beide Grenzen sind „nicht erreicht“, also streng kleiner (`ruhen_nachgeholt_unter_grenzen`). **Lesart:** „wenn der Gesamtanteil des Meldepflichtigen am Emittenten 15 vH und die Anzahl der nicht gemeldeten Stimmrechte 3 vH nicht erreicht“ ist hier so gelesen, dass keine der beiden Grenzen erreicht sein darf; der Wortlaut ließe auch zu, dass die Rechtsfolge nur bei Erreichen beider eintritt.
  Nach sechs Monaten ab Erfüllung der Meldepflicht können die Stimmrechte wieder ausgeübt werden (`wiederAusuebbarAb`; **Lesart:** ab dem Tag nach dem Ende der Sechsmonatsfrist, Klemmregel am Monatsende).
* **Ausgewiesen:** `schwellenBeruehrt_symmetrisch`, `ruhen_ist_differenz` und `ruhen_nachgeholt_unter_grenzen` entfalten Definitionen; `beteiligungen_beispiele` sind Rechenbeispiele.

**Annahmen:** Die Zahl der Stimmrechte und die Gesamtzahl der Stimmrechte (ausgehend von allen Aktien mit Stimmrechten, auch wenn die Ausübung ausgesetzt ist) liefert der Aufrufer. Ob ein Erwerb oder eine Veräußerung vorliegt, ob der Emittent seinen Sitz in Österreich hat (Herkunftsmitgliedstaat) und ob die Aktien zum Handel an einem geregelten Markt zugelassen sind, setzt der Aufrufer voraus.

## Nicht modelliert

* Die zusätzliche Schwelle, die ein Emittent nach § 27 Abs 1 Z 1 ÜbG in der Satzung vorsehen kann (Herabsetzen des Schwellenwerts nach § 22 Abs 2 ÜbG); § 130 Abs 1 Satz 2 erklärt auch sie zur Meldeschwelle. `schwellen` kennt nur die dreizehn Schwellen des Satzes 1 und die Satzungsschwelle von 3 vH.
* Die Zurechnung von Stimmrechten (§ 133), die Verfahrensvorschriften und Ausnahmen (§ 130 Abs 3 bis 5: Abrechnung und Abwicklung, Verwahrstellen, Market Maker, Handelsbuch bis 5 vH, Stabilisierung), die Mitteilung im Konzern (Abs 6) und die Gleichstellung der Erstzulassung (Abs 7).
* Der Inhalt der Mitteilung (§ 134), die Veröffentlichung der Gesamtzahl der Stimmrechte am Monatsende (§ 135 Abs 1), die Gleichwertigkeit der Informationen (§ 136), die Rechte der Aktiengattungen (§§ 138, 139).
* Rechtsfolgen jenseits des Ruhens: Strafen (§ 141 ff., siehe `BoerseG.Strafen`), Übernahmerecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BoerseG.Beteiligungen

open Grundlagen
open Grundlagen.Datum
open ESAEG.Erstattung (plusArbeitstage)

/-- Die Schwellen des § 130 Abs 1 in vH; mit `satzung3` kommt die Satzungsschwelle von 3 vH hinzu. -/
def schwellen (satzung3 : Bool) : List Nat :=
  (if satzung3 then [3] else []) ++ [4, 5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 75, 90]

/-- Ist ein Anteil mindestens `t` vH? `gewichtet` sind Stimmrechte in Tausendsteln, `gesamt` die Gesamtzahl der Stimmrechte in ganzen Stimmrechten; gerechnet ohne Rundung als `t · gesamt · 1000 ≤ gewichtet · 100`. -/
def mindestens (gewichtet gesamt t : Nat) : Bool := decide (t * gesamt * 1000 ≤ gewichtet * 100)

/-- Die Schwellen, die der Anteil vor und nach dem Geschäft verschieden schneidet (erreicht oder überschritten: vorher darunter, nachher mindestens; unterschritten: vorher mindestens, nachher darunter). Stimmrechte in Tausendsteln. -/
def schwellenBeruehrt (satzung3 : Bool) (vorher nachher gesamt : Nat) : List Nat :=
  (schwellen satzung3).filter fun t => mindestens vorher gesamt t != mindestens nachher gesamt t

/-- Ein Finanzinstrument nach § 131 (Angaben des Aufrufers). -/
structure Instrument where
  /-- Nominale Anzahl der zugrunde liegenden Aktien (ganze Stimmrechte). -/
  nominal : Nat
  /-- Das Instrument sieht ausschließlich Barausgleich vor (Delta-Anpassung). -/
  nurBarausgleich : Bool
  /-- Delta in Promille (nur bei Barausgleich erheblich). -/
  deltaPromille : Nat
  /-- Erwerbsposition (nur diese fließen ein; Veräußerungspositionen werden nicht verrechnet). -/
  erwerbsposition : Bool
  deriving DecidableEq, Repr

/-- Die Stimmrechte aus einem Instrument in Tausendsteln: volle nominale Anzahl, bei reinem Barausgleich mal Delta; Veräußerungspositionen zählen null. -/
def gewicht (i : Instrument) : Nat :=
  if i.erwerbsposition then (if i.nurBarausgleich then i.nominal * i.deltaPromille else i.nominal * 1000) else 0

/-- Die zusammengerechneten Stimmrechte aus mehreren Instrumenten desselben Emittenten (§ 131 Abs 3), in Tausendsteln. -/
def gewichtSumme (is : List Instrument) : Nat := is.foldl (fun acc i => acc + gewicht i) 0

/-- Schwellen, die der Aktienbestand allein berührt (§ 130). -/
def schwellenAktien (satzung3 : Bool) (aktienVorher aktienNachher gesamt : Nat) : List Nat :=
  schwellenBeruehrt satzung3 (aktienVorher * 1000) (aktienNachher * 1000) gesamt

/-- Schwellen, die die Instrumente allein berühren (§ 131). -/
def schwellenInstrumente (satzung3 : Bool) (vorher nachher : List Instrument) (gesamt : Nat) : List Nat :=
  schwellenBeruehrt satzung3 (gewichtSumme vorher) (gewichtSumme nachher) gesamt

/-- Schwellen, die Aktien und Instrumente zusammen berühren (§ 132 Abs 1). -/
def schwellenZusammen (satzung3 : Bool) (aktienVorher aktienNachher : Nat) (vorher nachher : List Instrument) (gesamt : Nat) : List Nat :=
  schwellenBeruehrt satzung3 (aktienVorher * 1000 + gewichtSumme vorher) (aktienNachher * 1000 + gewichtSumme nachher) gesamt

/-- Besteht eine Mitteilungspflicht nach §§ 130 bis 132: berührt eine der drei Rechnungen (Aktien, Instrumente, zusammen) eine Schwelle? -/
def meldepflichtig (satzung3 : Bool) (aktienVorher aktienNachher : Nat) (vorher nachher : List Instrument) (gesamt : Nat) : Bool :=
  !(schwellenAktien satzung3 aktienVorher aktienNachher gesamt).isEmpty ||
  !(schwellenInstrumente satzung3 vorher nachher gesamt).isEmpty ||
  !(schwellenZusammen satzung3 aktienVorher aktienNachher vorher nachher gesamt).isEmpty

/-- Letzter Tag der Frist von zwei Handelstagen (§ 130 Abs 1, § 135 Abs 2): zwei Arbeitstage nach dem Tag der Kenntnis (Lesart: Mo bis Fr ohne die mitgegebenen Feiertage; Handelskalender der Börse nicht modelliert). -/
def meldefristEnde (feiertage : List Datum) (kenntnis : Datum) : Datum := plusArbeitstage feiertage 2 kenntnis

/-- Frist der Veröffentlichung durch den Emittenten: dieselbe Rechnung, zwei Handelstage ab dem Tag des Erhalts der Mitteilung (§ 135 Abs 2) beziehungsweise ab dem Tag des Erwerbs oder der Veräußerung eigener Aktien (Abs 3). -/
def veroeffentlichungEnde (feiertage : List Datum) (erhalten : Datum) : Datum := plusArbeitstage feiertage 2 erhalten

/-- Berührt der Anteil eigener Aktien die Schwelle 5 vH oder 10 vH (§ 135 Abs 3)? Stimmrechte in ganzen Aktien. -/
def eigeneAktienSchwelle (vorher nachher gesamt : Nat) : Bool :=
  ([5, 10].filter fun t => mindestens (vorher * 1000) gesamt t != mindestens (nachher * 1000) gesamt t) != []

/-- Ergebnis der Prüfung nach § 137. -/
inductive Ruhen where
  /-- Die Stimmrechte ruhen nicht. -/
  | kein
  /-- So viele Stimmrechte ruhen (Differenz zwischen neuem und zuletzt gemeldetem Anteil). -/
  | ruhen (stimmrechte : Nat)
  deriving DecidableEq, Repr

/-- Das Ruhen nach § 137 bei Verletzung der Meldepflicht. Die Parameter sind: gehaltene Stimmrechte nach dem Geschäft, zuletzt gemeldete Stimmrechte, Gesamtzahl der Stimmrechte und (Bool) die Meldung wurde binnen zwei Handelstagen nachgeholt. -/
def ruhen (gehalten gemeldet gesamt : Nat) (nachgeholtBinnenZweiHandelstagen : Bool) : Ruhen :=
  if nachgeholtBinnenZweiHandelstagen && decide (gehalten * 100 < 15 * gesamt) && decide ((gehalten - gemeldet) * 100 < 3 * gesamt) then .kein
  else .ruhen (gehalten - gemeldet)

/-- Der erste Tag, an dem die Stimmrechte wieder ausgeübt werden können: der Tag nach dem Ende der sechs Monate ab Erfüllung der Meldepflicht (**Lesart**; Klemmregel am Monatsende). -/
def wiederAusuebbarAb (erfuellung : Datum) : Datum := folgetag (plusMonate erfuellung 6)

/-! ## Sätze -/

/-- Vertauscht man vorher und nachher, bleibt die Liste der berührten Schwellen gleich: Erwerb und Veräußerung werden gleich behandelt. -/
theorem schwellenBeruehrt_symmetrisch (s : Bool) (a b g : Nat) :
    schwellenBeruehrt s a b g = schwellenBeruehrt s b a g := by
  unfold schwellenBeruehrt
  congr 1
  funext t
  cases h1 : mindestens a g t <;> cases h2 : mindestens b g t <;> rfl

/-- Ändert sich der Bestand nicht, wird keine Schwelle berührt. -/
theorem keine_aenderung_keine_schwelle (s : Bool) (a g : Nat) : schwellenBeruehrt s a a g = [] := by
  simp [schwellenBeruehrt]

/-- Genau 5 vH (500 von 10 000 Stimmrechten) sind erreicht, 499 nicht: Bei 499 → 500 wird die Schwelle 5 berührt. -/
theorem schwelle_exakt_erreicht :
    schwellenAktien false 499 500 10000 = [5] ∧ schwellenAktien false 499 499 10000 = [] := by decide

/-- Die ruhenden Stimmrechte sind genau die Differenz zwischen gehaltenen und zuletzt gemeldeten Stimmrechten (nach unten abgeschnitten bei null); ausgewiesen: entfaltet `ruhen`. -/
theorem ruhen_ist_differenz (g m t : Nat) (b : Bool) (n : Nat) (h : ruhen g m t b = .ruhen n) : n = g - m := by
  unfold ruhen at h
  split at h
  · cases h
  · cases h
    rfl

/-- Wird die Meldung binnen zwei Handelstagen nachgeholt und bleiben beide Grenzen (15 vH Gesamtanteil, 3 vH nicht gemeldete) unerreicht, ruhen die Stimmrechte nicht; ausgewiesen. -/
theorem ruhen_nachgeholt_unter_grenzen (g m t : Nat) (h1 : g * 100 < 15 * t) (h2 : (g - m) * 100 < 3 * t) :
    ruhen g m t true = .kein := by
  unfold ruhen
  simp [h1, h2]

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

/-- Zusammenrechnung: 3,5 vH Aktien und 3 vH Instrumente (Gesamtzahl 100 000 Stimmrechte) berühren zusammen die Schwellen 4 vH und 5 vH, einzeln keine. -/
theorem zusammenrechnung_loest_aus :
    schwellenAktien false 0 3500 100000 = [] ∧
    schwellenInstrumente false [] [⟨3000, false, 0, true⟩] 100000 = [] ∧
    schwellenZusammen false 0 3500 [] [⟨3000, false, 0, true⟩] 100000 = [4, 5] ∧
    meldepflichtig false 0 3500 [] [⟨3000, false, 0, true⟩] 100000 = true := by decide

theorem beteiligungen_beispiele :
    -- Satzungsschwelle 3 vH: 2 999 → 3 000 von 100 000 berührt 3 nur mit Satzungsschwelle
    schwellenAktien true 2999 3000 100000 = [3] ∧ schwellenAktien false 2999 3000 100000 = [] ∧
    -- Delta: 1 000 000 nominal, reiner Barausgleich, Delta 400 Promille: 400 000 000 Tausendstel
    gewicht ⟨1000000, true, 400, true⟩ = 400000000 ∧ gewicht ⟨1000000, false, 400, true⟩ = 1000000000 ∧
    gewicht ⟨1000000, false, 400, false⟩ = 0 ∧
    -- Eigene Aktien: 4 999 → 5 000 von 100 000
    eigeneAktienSchwelle 4999 5000 100000 = true ∧ eigeneAktienSchwelle 4999 4999 100000 = false ∧
    -- Fristen: Kenntnis am Freitag, 4. Dezember 2026: zweiter Handelstag danach ist Dienstag, 8. Dezember (Feiertag) → Mittwoch, 9. Dezember
    meldefristEnde [] ⟨2026, 12, 4⟩ = ⟨2026, 12, 8⟩ ∧
    meldefristEnde [⟨2026, 12, 8⟩] ⟨2026, 12, 4⟩ = ⟨2026, 12, 9⟩ ∧
    wiederAusuebbarAb ⟨2026, 8, 31⟩ = ⟨2027, 3, 1⟩ := by
  decide

theorem ruhen_beispiele :
    -- 20 vH gehalten, 10 vH gemeldet: nicht nachgeholt → 10 000 von 100 000 ruhen
    ruhen 20000 10000 100000 false = .ruhen 10000 ∧
    -- nachgeholt, Gesamtanteil 10 vH, nicht gemeldet 2 vH: kein Ruhen
    ruhen 10000 8000 100000 true = .kein ∧
    -- nachgeholt, aber nicht gemeldet genau 3 vH: Grenze erreicht → Ruhen
    ruhen 13000 10000 100000 true = .ruhen 3000 ∧
    -- nachgeholt, aber Gesamtanteil genau 15 vH: Grenze erreicht → Ruhen
    ruhen 15000 14000 100000 true = .ruhen 1000 ∧
    -- Anteil gesunken: nichts ruht
    ruhen 8000 10000 100000 false = .ruhen 0 := by
  decide

end AustrianLawLean.BoerseG.Beteiligungen
