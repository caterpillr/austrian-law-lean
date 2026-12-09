import AustrianLawLean.UmgrStG.Zusammenschluss

/-!
# Spaltung (Art VI UmgrStG: §§ 32, 36, 37, 38a)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 32 (`NOR40254346`), § 36 (`NOR40254349`), § 37 (`NOR40254350`), § 38a (`NOR40143794`).
Alle vier lauten in der Fassung vom 1. Jänner 2030 gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 32 Abs 1 UmgrStG:** „Spaltungen im Sinne dieses Bundesgesetzes sind 1. Auf- und Abspaltungen zur Neugründung oder zur Aufnahme auf Grund gesellschaftsrechtlicher Vorschriften, und 2. Spaltungen
  ausländischer Körperschaften im Ausland auf Grund vergleichbarer Vorschriften, wenn nur Vermögen im Sinne der Abs. 2 und/oder 3 auf die neuen oder übernehmenden Körperschaften tatsächlich übertragen wird.“
* **§ 32 Abs 2 UmgrStG:** „Zum Vermögen zählen Betriebe, Teilbetriebe, Mitunternehmeranteile und Kapitalanteile im Sinne des § 12 Abs. 2.“
* **§ 36 Abs 2 Z 1 UmgrStG:** „Bei einer Aufspaltung haben die Anteilsinhaber den Buchwert oder die Anschaffungskosten der Anteile an der spaltenden Körperschaft, abzüglich erhaltener Zuzahlungen der
  beteiligten Körperschaften (§ 2 Abs. 1 Z 3 SpaltG und § 2 Abs. 2 GenSpaltG) fortzuführen und den gewährten Anteilen entsprechend den Wertverhältnissen zuzuordnen.“
* **§ 37 Abs 2 Satz 1 UmgrStG:** „Tauschvorgänge im Sinne des Abs. 1, die ohne oder ohne wesentliche Zuzahlung (Abs. 4) erfolgen, gelten nicht als Veräußerung und Anschaffung; dabei ist jedoch § 36 Abs. 3
  sinngemäß anzuwenden.“
* **§ 37 Abs 4 UmgrStG:** „Zuzahlungen von Anteilsinhabern sind nicht wesentlich, wenn sie ein Drittel des gemeinen Wertes der in Anteilen empfangenen Gegenleistung des Zahlungsempfängers nicht übersteigen.
  Abweichend von Abs. 2 gilt in diesem Fall die Zahlung beim Empfänger als Veräußerungsentgelt und beim Leistenden als Anschaffung.“
* **§ 38a Abs 2 Satz 4 und 5 UmgrStG:** „Die Auflösung der spaltenden Körperschaft wird innerhalb von neun Monaten nach dem Einbringungsstichtag zur Eintragung in das Firmenbuch angemeldet. Im Rahmen der
  Liquidation der spaltenden Körperschaft kommen die Kapitalanteile und restlichen liquiden Mittel den Anteilsinhabern im Verhältnis ihrer Beteiligungen im Sinne des § 38d oder nach Maßgabe des § 38e zu;
  dabei dürfen die restlichen liquiden Mittel 10% des gemeinen Wertes des zu verteilenden Gesamtvermögens nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §32"` und `"UmgrStG §37"` (Vwgh): jeweils kein Treffer, also kein Rechtssatz, auf den sich das Modell stützt. Die Rechtssätze zum Einbringungsvorgang gelten über
§ 38a Abs 2 und 3 (Spaltung „nach Art. III“) auch für die Steuerspaltung; das ist hier nicht eigens modelliert.

## Befunde

* **Spaltungsvermögen wie bei der Einbringung (`kapitalanteil_zaehlt_wie_einbringung`):** Anders als beim Zusammenschluss zählen bei der Spaltung Kapitalanteile als Vermögen (§ 32 Abs 2), und zwar nach den
  Schwellen des § 12 Abs 2: mindestens ein Viertel oder Stimmenmehrheit.
* **Buchwert wandert in die neuen Anteile (`buchwert_zuordnung_summe`):** Bei der Aufspaltung ist der Buchwert der alten Anteile auf die neuen Anteile nach den Wertverhältnissen aufzuteilen; die Teile ergeben
  immer den ursprünglichen Buchwert. Bei 1 000 000 Euro Buchwert und Wertverhältnis 3 : 1 sind das 750 000 und 250 000 Euro. Die Aufteilung ist keine Veräußerung.
* **Zuzahlung bei nicht verhältniswahrender Spaltung (`zuzahlung_drittel`):** Bei einem empfangenen Anteilswert von 900 000 Euro sind 300 000 Euro Zuzahlung nicht wesentlich, 300 000,01 Euro wesentlich. Auch eine nicht wesentliche
  Zuzahlung ist für sich Veräußerungsentgelt (Teilveräußerung); die Stille Reserve darin wird aufgedeckt.
* **Fristen der Steuerspaltung (`steuerspaltung_aufloesung_frist`):** Die Anmeldung der Auflösung muss binnen neun Monaten nach dem Einbringungsstichtag erfolgen; ein Fristende am Wochenende verschiebt sich nach § 108 BAO.
* **Liquide Mittel höchstens 10 Prozent (`liquide_mittel_hoechstens_zehn_prozent`):** Bei 5 000 000 Euro Gesamtvermögen dürfen höchstens 500 000 Euro an restlichen liquiden Mitteln verteilt werden.

**Annahmen:** Beträge sind ganze Cent. Die drei Behandlungen einer Zuzahlung (keine, nicht wesentlich, wesentlich) sind eine Lesart: Für die wesentliche Zuzahlung sagt § 37 Abs 2 nur, dass die Regel „nicht
als Veräußerung“ nicht gilt; was stattdessen gilt (Tausch mit Gewinnverwirklichung), ergibt sich aus dem allgemeinen Steuerrecht und wird hier als `veraeusserung` bezeichnet.

## Nicht modelliert

* Bewertung bei der spaltenden und übernehmenden Körperschaft (§§ 33, 34), Verlustabzug (§ 35), die internationalen Schachtelbeteiligungen, die EU/EWR-Fälle mit eingeschränktem Besteuerungsrecht (§ 36 Abs 3),
  Abspaltung zur Aufnahme (§ 36 Abs 4), die Verteilung bei der Steuerspaltung nach §§ 38d und 38e, die weiteren Rechtsfolgen (§ 38, § 38f), Forstbetriebe und Klientenstock als Teilbetrieb (§ 32 Abs 3) und
  die gesellschaftsrechtliche Spaltung (SpaltG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Spaltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.UmgrStG.Einbringung (Vermoegen)

/-! ## Anwendungsbereich (§ 32) -/

/-- Art der Spaltung. -/
inductive Art where
  /-- Aufspaltung: Die spaltende Körperschaft geht unter. -/
  | aufspaltung
  /-- Abspaltung: Die spaltende Körperschaft besteht weiter. -/
  | abspaltung
  deriving DecidableEq, Repr

/-- § 32 Abs 2: Zum Vermögen zählen Betriebe, Teilbetriebe, Mitunternehmeranteile und Kapitalanteile im Sinne des § 12 Abs 2: dieselbe Auswahl wie bei der Einbringung. -/
def vermoegenZaehlt (v : Vermoegen) : Bool := Einbringung.beguenstigt v

/-- Warum eine Spaltung nicht unter Art VI fällt. -/
inductive Grund where
  /-- Keine Spaltung auf Grund gesellschaftsrechtlicher Vorschriften (§ 32 Abs 1 Z 1 und 2). -/
  | keineGesellschaftsrechtlicheSpaltung
  /-- Es wird nicht nur Vermögen im Sinn des § 32 Abs 2 und 3 tatsächlich übertragen (§ 32 Abs 1). -/
  | vermoegenZaehltNicht
  /-- Es wird gar kein Vermögen übertragen. -/
  | keinVermoegen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Art VI ist anzuwenden. -/
  | anwendbar
  /-- Art VI ist nicht anzuwenden (was stattdessen gilt, ist nicht modelliert). -/
  | nichtAnwendbar (grund : Grund)
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 2: Die Voraussetzungen, in der Reihenfolge des Gesetzes. `uebertragen` ist das tatsächlich übertragene Vermögen. -/
def pruefe (gesellschaftsrechtlich : Bool) (uebertragen : List Vermoegen) : Ergebnis :=
  if gesellschaftsrechtlich = false then .nichtAnwendbar .keineGesellschaftsrechtlicheSpaltung
  else if uebertragen = [] then .nichtAnwendbar .keinVermoegen
  else if uebertragen.all vermoegenZaehlt = false then .nichtAnwendbar .vermoegenZaehltNicht
  else .anwendbar

/-- Befund (§ 32 Abs 2): Ein Kapitalanteil zählt bei der Spaltung nach denselben Schwellen wie bei der Einbringung: bei 250 Promille oder bei Stimmenmehrheit, sonst nicht. Der Zusammenschluss
    zählt einen Kapitalanteil dagegen nicht als begünstigtes Vermögen. -/
theorem kapitalanteil_zaehlt_wie_einbringung :
    vermoegenZaehlt (.kapitalanteil 250 false) = true ∧ vermoegenZaehlt (.kapitalanteil 249 false) = false ∧
    vermoegenZaehlt (.kapitalanteil 100 true) = true ∧ Zusammenschluss.vermoegenZaehlt (.kapitalanteil 1000 true) = false := by
  decide

/-- Hauptsatz: Eine anwendbare Spaltung überträgt Vermögen, und alles Übertragene zählt. -/
theorem spaltung_anwendbar_verlangt_vermoegen (g : Bool) (l : List Vermoegen) (h : pruefe g l = .anwendbar) :
    l ≠ [] ∧ l.all vermoegenZaehlt = true := by
  unfold pruefe at h
  by_cases a : g = true <;> by_cases b : l = [] <;> by_cases c : l.all vermoegenZaehlt = true <;> simp_all

/-- Beispiel: Alle Ausgänge: Teilbetrieb und Kapitalanteil über 25 Prozent anwendbar; ein einzelnes Wirtschaftsgut, ein Kapitalanteil mit 10 Prozent ohne Stimmenmehrheit, kein Vermögen
    und fehlende gesellschaftsrechtliche Grundlage nicht. -/
theorem beispiel_pruefe :
    pruefe true [.betriebOderTeilbetrieb true, .kapitalanteil 300 false] = .anwendbar ∧
    pruefe true [.sonstiges] = .nichtAnwendbar .vermoegenZaehltNicht ∧
    pruefe true [.kapitalanteil 100 false] = .nichtAnwendbar .vermoegenZaehltNicht ∧
    pruefe true [] = .nichtAnwendbar .keinVermoegen ∧
    pruefe false [.betriebOderTeilbetrieb true] = .nichtAnwendbar .keineGesellschaftsrechtlicheSpaltung := by
  decide

/-! ## Anteilsinhaber bei der Aufspaltung (§ 36 Abs 2 Z 1) -/

/-- § 36 Abs 2 Z 1 (Lesart für zwei neue Körperschaften): Der Buchwert (Anschaffungskosten) der alten Anteile, vermindert um erhaltene Zuzahlungen, wird nach den Wertverhältnissen `w1 : w2`
    auf die gewährten Anteile verteilt; der erste Teil ist abgerundet, der zweite der Rest. Cent. -/
def buchwertZuordnung (buchwert zuzahlung : Int) (w1 w2 : Nat) : Int × Int :=
  let rest := buchwert - zuzahlung
  (rest * w1 / (w1 + w2 : Nat), rest - rest * w1 / (w1 + w2 : Nat))

/-- Befund (§ 36 Abs 2 Z 1): Die Teile ergeben immer den fortzuführenden Buchwert (nach Abzug der Zuzahlungen): kein Buchwert geht verloren oder kommt hinzu. -/
theorem buchwert_zuordnung_summe (b z : Int) (w1 w2 : Nat) :
    (buchwertZuordnung b z w1 w2).1 + (buchwertZuordnung b z w1 w2).2 = b - z := by
  simp only [buchwertZuordnung]
  omega

/-- Beispiel: 1 000 000 Euro Buchwert, keine Zuzahlung, Wertverhältnis 3 : 1: 750 000 und 250 000 Euro; mit 100 000 Euro Zuzahlung 675 000 und 225 000 Euro. -/
theorem beispiel_buchwert_zuordnung :
    buchwertZuordnung 100000000 0 3 1 = (75000000, 25000000) ∧
    buchwertZuordnung 100000000 10000000 3 1 = (67500000, 22500000) := by
  decide

/-! ## Zuzahlung bei der nicht verhältniswahrenden Spaltung (§ 37) -/

/-- Wie ein Anteilstausch bei nicht verhältniswahrender Spaltung behandelt wird. -/
inductive Tausch where
  /-- Keine Zuzahlung: Der Tausch gilt nicht als Veräußerung und Anschaffung (§ 37 Abs 2). -/
  | keineVeraeusserung
  /-- Nicht wesentliche Zuzahlung: Der Tausch gilt nicht als Veräußerung, aber die Zahlung selbst ist beim Empfänger Veräußerungsentgelt und beim Leistenden Anschaffung (§ 37 Abs 4 Satz 2). -/
  | zuzahlungIstVeraeusserungsentgelt
  /-- Wesentliche Zuzahlung: § 37 Abs 2 gilt nicht; der Tausch ist eine Veräußerung. -/
  | veraeusserung
  deriving DecidableEq, Repr

/-- § 37 Abs 4 Satz 1: Eine Zuzahlung ist nicht wesentlich, wenn sie ein Drittel des gemeinen Wertes der in Anteilen empfangenen Gegenleistung des Zahlungsempfängers nicht übersteigt (Cent). -/
def zuzahlungNichtWesentlich (zuzahlung gemeinerWertAnteile : Nat) : Bool := decide (zuzahlung * 3 ≤ gemeinerWertAnteile)

/-- § 37 Abs 2 und 4: Die Behandlung des Anteilstauschs. -/
def tauschBehandlung (zuzahlung gemeinerWertAnteile : Nat) : Tausch :=
  if zuzahlung = 0 then .keineVeraeusserung
  else if zuzahlungNichtWesentlich zuzahlung gemeinerWertAnteile = true then .zuzahlungIstVeraeusserungsentgelt
  else .veraeusserung

/-- Befund (§ 37 Abs 4): Alle drei Ausgänge; bei 900 000 Euro empfangenem Anteilswert sind 300 000 Euro Zuzahlung nicht wesentlich (aber Veräußerungsentgelt), 300 000,01 Euro wesentlich. -/
theorem zuzahlung_drittel :
    tauschBehandlung 0 90000000 = .keineVeraeusserung ∧
    tauschBehandlung 30000000 90000000 = .zuzahlungIstVeraeusserungsentgelt ∧
    tauschBehandlung 30000001 90000000 = .veraeusserung := by
  decide

/-- Befund: Wer nichts zuzahlt, hat nie eine Veräußerung. -/
theorem ohne_zuzahlung_keine_veraeusserung (g : Nat) : tauschBehandlung 0 g = .keineVeraeusserung := by
  simp [tauschBehandlung]

/-- Befund: Eine Veräußerung ist nur bei wesentlicher Zuzahlung möglich: ist die Zuzahlung nicht wesentlich, ist das Ergebnis nie `veraeusserung`. -/
theorem veraeusserung_nur_bei_wesentlicher_zuzahlung (z g : Nat) (h : zuzahlungNichtWesentlich z g = true) :
    tauschBehandlung z g ≠ .veraeusserung := by
  unfold tauschBehandlung
  split <;> simp_all

/-! ## Steuerspaltung (§ 38a Abs 2) -/

/-- § 38a Abs 2 Satz 5: Die restlichen liquiden Mittel dürfen 10 % des gemeinen Wertes des zu verteilenden Gesamtvermögens nicht übersteigen (Cent). -/
def liquideMittelZulaessig (liquideMittel gesamtvermoegen : Nat) : Bool := decide (liquideMittel * 10 ≤ gesamtvermoegen)

/-- Befund (§ 38a Abs 2): Bei 5 000 000 Euro Gesamtvermögen sind 500 000 Euro restliche liquide Mittel zulässig, 500 000,01 Euro nicht. -/
theorem liquide_mittel_hoechstens_zehn_prozent :
    liquideMittelZulaessig 50000000 500000000 = true ∧ liquideMittelZulaessig 50000001 500000000 = false := by
  decide

/-- § 38a Abs 2 Satz 4: Die Anmeldung der Auflösung am Tag `anmeldung` ist rechtzeitig, wenn sie spätestens am Ende der Frist von neun Monaten nach dem Einbringungsstichtag erfolgt (§ 108 BAO). -/
def aufloesungRechtzeitig (k : AVG.Fristen.Kalender) (einbringungsstichtag anmeldung : Datum) : Bool :=
  decide (anmeldung.toTag ≤ Einbringung.fristEnde k einbringungsstichtag)

/-- Befund (§ 38a Abs 2 Satz 4): Bei Einbringungsstichtag 31. Dezember 2025 ist die Anmeldung am 30. September 2026 rechtzeitig, am 1. Oktober 2026 nicht; beim Stichtag 20. Dezember 2025 fällt das
    Fristende auf einen Sonntag (20. September 2026) und verschiebt sich auf Montag, 21. September 2026. -/
theorem steuerspaltung_aufloesung_frist :
    aufloesungRechtzeitig AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ = true ∧
    aufloesungRechtzeitig AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 10, 1⟩ = false ∧
    aufloesungRechtzeitig AVG.Fristen.kalender2026 ⟨2025, 12, 20⟩ ⟨2026, 9, 21⟩ = true ∧
    aufloesungRechtzeitig AVG.Fristen.kalender2026 ⟨2025, 12, 20⟩ ⟨2026, 9, 22⟩ = false := by
  decide

/-- Warum eine Steuer-Aufspaltung scheitert. -/
inductive AufspaltungGrund where
  /-- Der spaltenden Körperschaft verbleibt mehr als liquide Mittel und restliche Verbindlichkeiten (§ 38a Abs 2 Satz 3). -/
  | sonstigesVermoegenVerbleibt
  /-- Die Auflösung ist nicht rechtzeitig angemeldet (§ 38a Abs 2 Satz 4). -/
  | aufloesungVerspaetet
  /-- Die restlichen liquiden Mittel übersteigen 10 % (§ 38a Abs 2 Satz 5). -/
  | liquideMittelZuHoch
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Steuer-Aufspaltung. -/
inductive AufspaltungErgebnis where
  /-- Die Voraussetzungen des § 38a Abs 2 liegen vor. -/
  | steuerspaltung
  /-- Sie liegen nicht vor. -/
  | keineSteuerspaltung (grund : AufspaltungGrund)
  deriving DecidableEq, Repr

/-- § 38a Abs 2: Die Prüfung der Aufspaltung, in der Reihenfolge des Gesetzes. -/
def pruefeAufspaltung (k : AVG.Fristen.Kalender) (nurLiquiditaetVerbleibt : Bool) (einbringungsstichtag anmeldung : Datum)
    (liquideMittel gesamtvermoegen : Nat) : AufspaltungErgebnis :=
  if nurLiquiditaetVerbleibt = false then .keineSteuerspaltung .sonstigesVermoegenVerbleibt
  else if aufloesungRechtzeitig k einbringungsstichtag anmeldung = false then .keineSteuerspaltung .aufloesungVerspaetet
  else if liquideMittelZulaessig liquideMittel gesamtvermoegen = false then .keineSteuerspaltung .liquideMittelZuHoch
  else .steuerspaltung

/-- Hauptsatz: Eine Steuer-Aufspaltung hat rechtzeitige Auflösung und höchstens 10 % liquide Mittel. -/
theorem steuerspaltung_verlangt_alles (k : AVG.Fristen.Kalender) (n : Bool) (s a : Datum) (l g : Nat)
    (h : pruefeAufspaltung k n s a l g = .steuerspaltung) :
    n = true ∧ aufloesungRechtzeitig k s a = true ∧ liquideMittelZulaessig l g = true := by
  unfold pruefeAufspaltung at h
  by_cases a1 : n = true <;> by_cases a2 : aufloesungRechtzeitig k s a = true <;>
    by_cases a3 : liquideMittelZulaessig l g = true <;> simp_all

/-- Beispiel: Alle Ausgänge. -/
theorem beispiel_aufspaltung :
    pruefeAufspaltung AVG.Fristen.kalender2026 true ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ 50000000 500000000 = .steuerspaltung ∧
    pruefeAufspaltung AVG.Fristen.kalender2026 false ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ 0 500000000 = .keineSteuerspaltung .sonstigesVermoegenVerbleibt ∧
    pruefeAufspaltung AVG.Fristen.kalender2026 true ⟨2025, 12, 31⟩ ⟨2026, 10, 1⟩ 0 500000000 = .keineSteuerspaltung .aufloesungVerspaetet ∧
    pruefeAufspaltung AVG.Fristen.kalender2026 true ⟨2025, 12, 31⟩ ⟨2026, 9, 30⟩ 50000001 500000000 = .keineSteuerspaltung .liquideMittelZuHoch := by
  decide

end AustrianLawLean.UmgrStG.Spaltung
