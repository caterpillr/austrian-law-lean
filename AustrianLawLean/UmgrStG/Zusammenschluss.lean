import AustrianLawLean.UmgrStG.Einbringung

/-!
# Zusammenschluss und Realteilung (Art IV und V UmgrStG: §§ 23, 24, 27, 29)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 23 (`NOR40072175`), § 24 (`NOR40254345`), § 27 (`NOR40118920`),
§ 29 (`NOR40178816`). Alle vier lauten in der Fassung vom 1. Jänner 2030 gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 23 Abs 1 Satz 1 und 2 UmgrStG:** „Ein Zusammenschluss im Sinne dieses Bundesgesetzes liegt vor, wenn Vermögen (Abs. 2) ausschließlich gegen Gewährung von Gesellschafterrechten auf Grundlage
  eines schriftlichen Zusammenschlussvertrages (Gesellschaftsvertrages) und einer Zusammenschlussbilanz einer Personengesellschaft tatsächlich übertragen wird. Voraussetzung ist, dass das übertragene
  Vermögen am Zusammenschlussstichtag, jedenfalls aber am Tag des Abschlusses des Zusammenschlussvertrages, für sich allein einen positiven Verkehrswert besitzt.“
* **§ 23 Abs 2 UmgrStG:** „Zum Vermögen zählen nur Betriebe, Teilbetriebe und Mitunternehmeranteile im Sinne des § 12 Abs. 2.“
* **§ 24 Abs 1 Z 1 UmgrStG:** „Für den Übertragenden gilt Folgendes: 1. Hinsichtlich des Zusammenschlußstichtages, der Behandlung des Übertragenden und der zum Zwecke der Darstellung des Vermögens
  erstellten Zusammenschlußbilanz sind die §§ 13 bis 15 sowie § 16 Abs. 1 und 5 anzuwenden.“
* **§ 24 Abs 2 Satz 1 UmgrStG:** „Die Buchwertfortführung ist in Anwendung des § 16 Abs. 1 nur zulässig, wenn für die weitere Gewinnermittlung Vorsorge getroffen wird, dass es bei den am Zusammenschluß
  beteiligten Steuerpflichtigen durch den Vorgang der Übertragung zu keiner endgültigen Verschiebung der Steuerbelastung kommt.“
* **§ 27 Abs 1 UmgrStG:** „Eine Realteilung im Sinne dieses Bundesgesetzes liegt vor, wenn Vermögen (Abs. 2 oder 3) von Personengesellschaften auf Grundlage eines schriftlichen Teilungsvertrages
  (Gesellschaftsvertrages) und einer Teilungsbilanz zum Ausgleich untergehender Gesellschafterrechte ohne oder ohne wesentliche Ausgleichszahlung (§ 29 Abs. 2) tatsächlich auf Nachfolgeunternehmer
  übertragen wird, denen das Vermögen zur Gänze oder teilweise zuzurechnen war. Voraussetzung ist, dass das übertragene Vermögen am Teilungsstichtag, jedenfalls aber am Tag des Abschlusses des
  Teilungsvertrages, für sich allein einen positiven Verkehrswert besitzt. […] Besteht die Personengesellschaft weiter, muss ihr aus der Realteilung Vermögen (Abs. 2 oder 3) verbleiben.“
* **§ 29 Abs 1 Z 2 Satz 1 und 2 UmgrStG:** „Die Teilung zu Buchwerten (Buchwertteilung) ist nur zulässig, wenn für die weitere Gewinnermittlung Vorsorge getroffen wird, daß es bei den an der Teilung
  beteiligten Steuerpflichtigen durch den Vorgang der Teilung zu keiner endgültigen Verschiebung der Steuerbelastung kommt. Die dafür bei den Nachfolgeunternehmern eingestellten Ausgleichsposten sind
  ab dem dem Teilungsstichtag folgenden Wirtschaftsjahr gleichmäßig verteilt auf fünfzehn Wirtschaftsjahre abzusetzen oder aufzulösen.“
* **§ 29 Abs 2 UmgrStG:** „Sind im Hinblick auf die Wertverhältnisse des übertragenen Vermögens Ausgleichszahlungen erforderlich, dürfen sie ein Drittel des Wertes des empfangenen Vermögens des
  Zahlungsempfängers nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §23"` und `"UmgrStG §29"` (Vwgh, Volltext).

* **VwGH Ra 2025/13/0080 (ECLI:AT:VWGH:2026:RA2025130080.L04):** „§ 23 UmgrStG ist dahingehend zu interpretieren, dass diese Bestimmung auch einen Zusammenschluss von begünstigtem Vermögen im Sinn des § 23 Abs. 2 UmgrStG einerseits
  mit nicht begünstigtem Vermögen andererseits erfasst.“ Das Modell lässt daher bei einem Zusammenschluss nicht begünstigtes Vermögen neben begünstigtem zu (`nicht_beguenstigtes_neben_beguenstigtem`); verlangt ist mindestens
  ein begünstigtes Vermögen. Das nicht begünstigte Vermögen unterliegt dem allgemeinen Ertragsteuerrecht (VwGH 2012/13/0013, ECLI:AT:VWGH:2016:2012130013.X02: „Eine gesetzliche Anordnung für den für die Bewertung der in Rede
  stehenden (kein begünstigtes Vermögen nach § 23 Abs. 2 UmgrStG bildenden) Wirtschaftsgüter nach § 6 Z 5 EStG 1988 maßgeblichen Zeitpunkt enthält das UmgrStG nicht“); das ist nicht modelliert.
* **VwGH 2008/16/0126 (ECLI:AT:VWGH:2009:2008160126.X01):** „Unter Zusammenschluss im Sinn des UmgrStG ist die Vereinigung zweier oder mehrerer Personen zu einer Mitunternehmerschaft gegen Gewährung von Gesellschafterrechten
  unter gleichzeitiger Übertragung von Unternehmen, Betrieben, Teilbetrieben oder Anteilen an Mitunternehmerschaften zu verstehen“.
* **VwGH 2011/15/0046 (ECLI:AT:VWGH:2013:2011150046.X05):** „Die bei den Nachfolgeunternehmern eingestellten Ausgleichsposten sind ab dem Wirtschaftsjahr, das dem Teilungsstichtag folgt, gleichmäßig verteilt auf fünfzehn
  Wirtschaftsjahre abzusetzen oder aufzulösen.“ Und: „Es entspricht der herrschenden Auffassung, dass sich Ausgleichsposten iSd § 29 Abs. 1 Z 2 UmgrStG nur auf stille Reserven beziehen, die aus der Differenz zwischen
  Teilwerten und bilanzierten Buchwerten resultieren“.

## Befunde

* **Ein Kapitalanteil allein genügt nicht (`kapitalanteil_allein_nicht_zusammenschluss`):** Anders als bei der Einbringung zählen Kapitalanteile nicht zum Vermögen eines Zusammenschlusses (§ 23 Abs 2 verweist nur auf Betriebe, Teilbetriebe und
  Mitunternehmeranteile); bringen alle nur Kapitalanteile ein, ist Art IV nicht anzuwenden. Kommt begünstigtes Vermögen hinzu, schadet der Kapitalanteil nicht (VwGH Ra 2025/13/0080).
* **Ausgleichszahlung höchstens ein Drittel (`ausgleich_hoechstens_ein_drittel`):** Bei der Realteilung darf die Ausgleichszahlung höchstens ein Drittel des Werts des empfangenen Vermögens des
  Zahlungsempfängers sein; bei einem empfangenen Vermögen von 900 000 Euro also höchstens 300 000 Euro, 300 000,01 Euro nicht.
* **Ausgleichsposten über 15 Jahre (`ausgleichsposten_summe`):** Die Teile ergeben immer den Ausgleichsposten; im Beispiel 15 Teile zu 40 000 Euro bei 600 000 Euro.
* **Das Zusammenschlussvermögen braucht positiven Verkehrswert wie bei der Einbringung (`zusammenschluss_verlangt_verkehrswert`).**

**Annahmen:** Beträge sind ganze Cent. Die Frist des Stichtages ist die der Einbringung (§ 24 Abs 1 Z 1: §§ 13 bis 15 gelten); `Einbringung.stichtagsregel` wird mit der Maßgabe verwendet, dass die Meldung bei dem für die
Feststellung der Einkünfte der Personengesellschaft zuständigen Finanzamt erfolgt (§ 24 Abs 1 Z 2; nicht modelliert). „Gleichmäßig“ auf fünfzehn Jahre wird als gleiche Teile mit dem Rest im letzten Jahr gelesen.

## Nicht modelliert

* Die Prüfung, ob die Steuerbelastung sich endgültig verschiebt (§ 24 Abs 2, § 29 Abs 1 Z 2: Parameter `vorsorge`), die Wertansätze bei eingeschränktem Besteuerungsrecht und im Ausland, Grund und Boden, die Übernahme durch
  die Personengesellschaft (§ 25) und den Nachfolgeunternehmer (§ 30), Forstbetriebe und Klientenstock als Teilbetrieb (§ 27 Abs 3), Verlustabzug, die weiteren Rechtsfolgen (§§ 26, 31).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Zusammenschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.UmgrStG.Einbringung (Vermoegen)

/-! ## Zusammenschluss (Art IV) -/

/-- § 23 Abs 2: Das Vermögen des Zusammenschlusses: Betriebe, Teilbetriebe und Mitunternehmeranteile im Sinne des § 12 Abs 2, aber keine Kapitalanteile. -/
def vermoegenZaehlt : Vermoegen → Bool
  | .kapitalanteil _ _ => false
  | v => Einbringung.beguenstigt v

/-- Warum ein Zusammenschluss nicht unter Art IV fällt. -/
inductive Grund where
  /-- Kein schriftlicher Zusammenschlussvertrag oder nicht tatsächlich übertragen (§ 23 Abs 1). -/
  | keinVertragOderNichtUebertragen
  /-- Gegenleistung nicht ausschließlich Gesellschafterrechte (§ 23 Abs 1). -/
  | nichtAusschliesslichGesellschafterrechte
  /-- Kein positiver Verkehrswert am Stichtag oder am Vertragstag (§ 23 Abs 1 Satz 2). -/
  | keinPositiverVerkehrswert
  /-- Kein begünstigtes Vermögen im Sinn des § 23 Abs 2 ist dabei (nicht begünstigtes allein genügt nicht). -/
  | vermoegenZaehltNicht
  /-- Die Frist des § 13 Abs 1 ist versäumt (§ 24 Abs 1 Z 1). -/
  | stichtagVersaeumt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Zusammenschlusses. -/
inductive Ergebnis where
  /-- Art IV ist anzuwenden. -/
  | anwendbar
  /-- Art IV ist nicht anzuwenden; was stattdessen gilt, ist nicht modelliert (allgemeines Steuerrecht). -/
  | nichtAnwendbar (grund : Grund)
  deriving DecidableEq, Repr

/-- Sachverhalt eines Zusammenschlusses. -/
structure Sachverhalt where
  /-- Das übertragene Vermögen aller Einbringenden (begünstigtes und nicht begünstigtes). -/
  vermoegen : List Vermoegen
  /-- Es gibt einen schriftlichen Vertrag, und das Vermögen wird tatsächlich übertragen. -/
  vertragUndUebertragung : Bool
  /-- Die Gegenleistung besteht ausschließlich aus Gesellschafterrechten. -/
  nurGesellschafterrechte : Bool
  /-- Verkehrswert am Stichtag und am Vertragstag positiv. -/
  verkehrswertPositiv : Bool
  /-- Stichtag oder Ersatzstichtag gilt (`Einbringung.stichtagsregel` ist nicht `versaeumt`). -/
  stichtag : Einbringung.Stichtag

/-- § 23 Abs 1 und 2, § 24 Abs 1 Z 1: Die Voraussetzungen, in der Reihenfolge des Gesetzes. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.vertragUndUebertragung = false then .nichtAnwendbar .keinVertragOderNichtUebertragen
  else if s.nurGesellschafterrechte = false then .nichtAnwendbar .nichtAusschliesslichGesellschafterrechte
  else if s.verkehrswertPositiv = false then .nichtAnwendbar .keinPositiverVerkehrswert
  else if s.vermoegen.any vermoegenZaehlt = false then .nichtAnwendbar .vermoegenZaehltNicht
  else if s.stichtag = .versaeumt then .nichtAnwendbar .stichtagVersaeumt
  else .anwendbar

/-- Befund (§ 23 Abs 2): Ein Kapitalanteil allein macht den Zusammenschluss nie anwendbar, auch bei hundert Prozent und Stimmenmehrheit; bei einer Einbringung wäre er begünstigt. -/
theorem kapitalanteil_allein_nicht_zusammenschluss (p : Nat) (m : Bool) (v n g : Bool) (st : Einbringung.Stichtag) :
    pruefe ⟨[.kapitalanteil p m], v, n, g, st⟩ ≠ .anwendbar := by
  unfold pruefe
  split <;> try simp
  split <;> try simp
  split <;> try simp
  split <;> simp_all [vermoegenZaehlt]

/-- Befund (VwGH Ra 2025/13/0080): Tritt zu einem begünstigten Teilbetrieb ein nicht begünstigter Kapitalanteil hinzu, bleibt der Zusammenschluss anwendbar. -/
theorem nicht_beguenstigtes_neben_beguenstigtem :
    pruefe ⟨[.betriebOderTeilbetrieb true, .kapitalanteil 100 false], true, true, true, .gilt⟩ = .anwendbar := by
  decide

/-- Hauptsatz: Ein anwendbarer Zusammenschluss hat positiven Verkehrswert und mindestens ein begünstigtes Vermögen. -/
theorem zusammenschluss_verlangt_verkehrswert (s : Sachverhalt) (h : pruefe s = .anwendbar) :
    s.verkehrswertPositiv = true ∧ s.vermoegen.any vermoegenZaehlt = true := by
  unfold pruefe at h
  by_cases a : s.vertragUndUebertragung = true <;> by_cases b : s.nurGesellschafterrechte = true <;>
    by_cases c : s.verkehrswertPositiv = true <;> by_cases d : s.vermoegen.any vermoegenZaehlt = true <;>
    by_cases e : s.stichtag = .versaeumt <;> simp_all

/-- Beispiel: Ein Teilbetrieb mit Bilanz gegen Gesellschafterrechte ist anwendbar; ein Kapitalanteil allein, eine zusätzliche Barzahlung, fehlende Verkehrswerte und ein versäumter Stichtag
    sind es nicht. Alle Ausgänge treten auf. -/
theorem beispiel_zusammenschluss :
    pruefe ⟨[.betriebOderTeilbetrieb true], true, true, true, .gilt⟩ = .anwendbar ∧
    pruefe ⟨[.kapitalanteil 1000 true], true, true, true, .gilt⟩ = .nichtAnwendbar .vermoegenZaehltNicht ∧
    pruefe ⟨[.betriebOderTeilbetrieb true], true, false, true, .gilt⟩ = .nichtAnwendbar .nichtAusschliesslichGesellschafterrechte ∧
    pruefe ⟨[.betriebOderTeilbetrieb true], true, true, false, .gilt⟩ = .nichtAnwendbar .keinPositiverVerkehrswert ∧
    pruefe ⟨[.betriebOderTeilbetrieb true], false, true, true, .gilt⟩ = .nichtAnwendbar .keinVertragOderNichtUebertragen ∧
    pruefe ⟨[.mitunternehmeranteil true], true, true, true, .versaeumt⟩ = .nichtAnwendbar .stichtagVersaeumt ∧
    pruefe ⟨[.mitunternehmeranteil true], true, true, true, .ersatzstichtag⟩ = .anwendbar := by
  decide

/-! ## Realteilung (Art V) -/

/-- Ob eine Ausgleichszahlung bei der Realteilung zulässig ist: höchstens ein Drittel des Werts des empfangenen Vermögens des Zahlungsempfängers (§ 29 Abs 2); Cent. -/
def ausgleichZulaessig (ausgleich empfangenesVermoegen : Nat) : Bool := decide (ausgleich * 3 ≤ empfangenesVermoegen)

/-- Befund: Ausgleichszahlung höchstens ein Drittel: genau bei `3 * ausgleich ≤ Wert` (ausgewiesen: entfaltet die Definition); bei 900 000 Euro empfangenem Vermögen sind 300 000 Euro zulässig, 300 000,01 Euro nicht. -/
theorem ausgleich_hoechstens_ein_drittel :
    ausgleichZulaessig 30000000 90000000 = true ∧ ausgleichZulaessig 30000001 90000000 = false ∧
    ausgleichZulaessig 0 0 = true := by
  decide

/-- Befund: Je mehr Vermögen der Zahlungsempfänger empfängt, desto weniger schadet eine gegebene Ausgleichszahlung: Ist sie zulässig, bleibt sie es bei größerem empfangenen Vermögen. -/
theorem ausgleich_monoton (a w w' : Nat) (h : ausgleichZulaessig a w = true) (hw : w ≤ w') :
    ausgleichZulaessig a w' = true := by
  simp [ausgleichZulaessig] at *
  omega

/-- Warum eine Realteilung nicht unter Art V fällt. -/
inductive RealteilungGrund where
  /-- Kein schriftlicher Teilungsvertrag oder nicht tatsächlich übertragen (§ 27 Abs 1). -/
  | keinVertragOderNichtUebertragen
  /-- Kein positiver Verkehrswert (§ 27 Abs 1 Satz 2). -/
  | keinPositiverVerkehrswert
  /-- Das Vermögen zählt nicht (§ 27 Abs 2). -/
  | vermoegenZaehltNicht
  /-- Die Ausgleichszahlung übersteigt ein Drittel (§ 29 Abs 2; die Realteilung ist dann „mit wesentlicher“ Ausgleichszahlung). -/
  | ausgleichZuHoch
  /-- Die Gesellschaft besteht weiter, aber ihr verbleibt kein Vermögen (§ 27 Abs 1 Satz 4). -/
  | nichtsVerbleibt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Realteilung. -/
inductive RealteilungErgebnis where
  /-- Art V ist anzuwenden. -/
  | anwendbar
  /-- Art V ist nicht anzuwenden (was stattdessen gilt, ist nicht modelliert). -/
  | nichtAnwendbar (grund : RealteilungGrund)
  deriving DecidableEq, Repr

/-- Sachverhalt einer Realteilung. -/
structure Teilung where
  /-- Das übertragene Vermögen. -/
  vermoegen : Vermoegen
  /-- Schriftlicher Teilungsvertrag und tatsächliche Übertragung. -/
  vertragUndUebertragung : Bool
  /-- Verkehrswert am Stichtag und am Vertragstag positiv. -/
  verkehrswertPositiv : Bool
  /-- Ausgleichszahlung (Cent). -/
  ausgleich : Nat
  /-- Wert des empfangenen Vermögens des Zahlungsempfängers (Cent). -/
  empfangenesVermoegen : Nat
  /-- Die Personengesellschaft besteht weiter. -/
  gesellschaftBesteht : Bool
  /-- Der weiter bestehenden Gesellschaft verbleibt Vermögen. -/
  vermoegenVerbleibt : Bool

/-- § 27 Abs 1 und 2, § 29 Abs 2: Die Voraussetzungen der Realteilung, in der Reihenfolge des Gesetzes. -/
def pruefeTeilung (t : Teilung) : RealteilungErgebnis :=
  if t.vertragUndUebertragung = false then .nichtAnwendbar .keinVertragOderNichtUebertragen
  else if t.verkehrswertPositiv = false then .nichtAnwendbar .keinPositiverVerkehrswert
  else if vermoegenZaehlt t.vermoegen = false then .nichtAnwendbar .vermoegenZaehltNicht
  else if ausgleichZulaessig t.ausgleich t.empfangenesVermoegen = false then .nichtAnwendbar .ausgleichZuHoch
  else if t.gesellschaftBesteht && !t.vermoegenVerbleibt then .nichtAnwendbar .nichtsVerbleibt
  else .anwendbar

/-- Beispiel: Alle Ausgänge: anwendbar, zu hohe Ausgleichszahlung, Gesellschaft ohne Restvermögen, fehlender Verkehrswert. -/
theorem beispiel_realteilung :
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, true, true, 30000000, 90000000, true, true⟩ = .anwendbar ∧
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, true, true, 30000001, 90000000, true, true⟩ = .nichtAnwendbar .ausgleichZuHoch ∧
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, true, true, 0, 90000000, true, false⟩ = .nichtAnwendbar .nichtsVerbleibt ∧
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, true, true, 0, 90000000, false, false⟩ = .anwendbar ∧
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, true, false, 0, 90000000, false, false⟩ = .nichtAnwendbar .keinPositiverVerkehrswert ∧
    pruefeTeilung ⟨.kapitalanteil 500 true, true, true, 0, 90000000, false, false⟩ = .nichtAnwendbar .vermoegenZaehltNicht ∧
    pruefeTeilung ⟨.betriebOderTeilbetrieb true, false, true, 0, 90000000, false, false⟩ = .nichtAnwendbar .keinVertragOderNichtUebertragen := by
  decide

/-- § 29 Abs 1 Z 2 Satz 2 (Lesart): Der Ausgleichsposten wird gleichmäßig auf fünfzehn Wirtschaftsjahre verteilt: vierzehn gleiche Teile (abgerundet), der Rest im fünfzehnten. -/
def ausgleichsposten (betrag : Int) : List Int :=
  List.replicate 14 (betrag / 15) ++ [betrag - 14 * (betrag / 15)]

/-- Befund: Die fünfzehn Teile ergeben den Ausgleichsposten. -/
theorem ausgleichsposten_summe (b : Int) : (ausgleichsposten b).sum = b := by
  simp [ausgleichsposten, List.replicate_succ]
  omega

/-- Beispiel: 600 000 Euro: 15 Teile zu 40 000 Euro. -/
theorem beispiel_ausgleichsposten :
    (ausgleichsposten 60000000).length = 15 ∧ (ausgleichsposten 60000000).head? = some 4000000 ∧
    (ausgleichsposten 60000000).getLast? = some 4000000 := by
  decide

end AustrianLawLean.UmgrStG.Zusammenschluss
