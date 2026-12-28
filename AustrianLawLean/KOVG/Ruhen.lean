import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Frist
import AustrianLawLean.KOVG.Heilfuersorge
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ruhen von Zulagen während einer Spitalsbehandlung (§ 29 KOVG 1957)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 29 (`NOR40035573`).

## Geltungsbeginn

Die Regeln dieses Moduls sind die der heutigen Fassungen: § 29 seit 1. 1. 2003. Für einen Stichtag davor antworten
die Funktionen auf `…Am` mit `none` (`KOVG.Fassungen.gilt`); die übrigen Funktionen prüfen keinen Tag.

Zitate:
* **§ 29 Abs 1 Satz 1 KOVG:** „Der Anspruch auf Pflegezulage (§ 18) oder Blindenzulage (§ 19) ruht während einer mit voller
  Verpflegung verbundenen Heilbehandlung ab dem Tag, der auf den Beginn der Heilbehandlung folgt.“
* **§ 29 Abs 2 Satz 1 KOVG:** „Ein Zuschuss zu den Kosten für Diätverpflegung (§ 14), ein Kleider- und Wäschepauschale (§ 20a)
  und, sofern der Beschädigte für unterhaltsberechtigte Angehörige nicht zu sorgen hat, eine Zusatzrente ist mit dem ersten Tag
  des auf den Beginn einer mit voller Verpflegung verbundenen Heilbehandlung folgenden vierten Monates einzustellen und erst für
  den Monat wieder zu leisten, in dem die Heilbehandlung beendet wurde.“
* **§ 29 Abs 3 KOVG:** „Wird die Pflegezulage oder Blindenzulage aliquotiert, so ist der Kalendermonat einheitlich mit
  30 Tagen anzunehmen.“

## Lesarten

* **Ende des Ruhens** (Abs 1): Die Zulage ruht bis einschließlich des letzten Behandlungstags („während“).
* **Abs 2 Satz 2** (Antrag während der Behandlung): Ob die Einschränkung „für keine unterhaltsberechtigten Angehörigen“ nur
  die Zusatzrente oder alle drei Leistungen betrifft, lässt der Satzbau offen; bei Diätzuschuss und Pauschale mit Angehörigen
  gibt `fruehestensAb` `offen`.
* **Abs 1 Z 1 Satz 2:** Ob die Härtefall-Verlängerung auch ohne nachgewiesene Aufwendungen gilt, sagt der Text nicht (`offen`).
* **Abs 3:** Der Monat hat 30 Tage. Beginnt die Behandlung am letzten Tag eines Monats, sind alle 30 Tage gebührt; beginnt sie
  am 30. eines Monats mit 31 Tagen, sagt die Regel nicht, ob der 31. zählt (`none`).

## Rechtsprechung

Abfrage Justiz, VwGH (je Paragraph) und VfGH (§§ 26, 28, 29) nach der Norm ‚KOVG‘, 28. 12. 2026, RIS-Webseite.

* **VwGH 23. 2. 2000, 99/09/0178** (ECLI:AT:VWGH:2000:1999090178.X01): »Der Begriff Heilbehandlung in § 29 Abs 1 KOVG umfasst auch die erweiterte Heilbehandlung gemäß § 24 Abs 2 KOVG zB während eines Kuraufenthaltes« **Rechtsprechungssatz** `vwgh_99_09_0178`.

## Nicht modelliert

* § 29 Abs 1 Z 1 Satz 2: „besondere Härte“ ist eine Wertung (Eingabe `haerte`); die Höhe der nachgewiesenen pflegebedingten
  Aufwendungen und damit die Höhe der Weiterzahlung sind nicht gerechnet.
* Der Postlauf (§ 33 Abs 3 AVG) ist nicht gerechnet: `antrag` ist der Tag, an dem der Antrag als eingebracht gilt.
* § 29 Abs 3: Die Aliquotierung im Monat, in dem die Behandlung endet, ist nicht gerechnet.
* @nicht-modelliert 10008166/p29/abs5: Meldepflicht der Versicherungsträger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29 KOVG, Ruhen während der Heilbehandlung | `kovg_einstellung_vierter_monat`, `kovg_weiterzahlung_drei_monate`
namespace AustrianLawLean.KOVG.Ruhen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- § 29 Abs 1 Satz 1 KOVG (heutige Fassung, für Tage ab 1. 1. 2003; die Funktion prüft das nicht, siehe `…Am`): Ruht die Pflege- oder Blindenzulage am Tag `tag`? `beginn` und `ende` (letzter Tag, `none`: die
Behandlung läuft) einer mit voller Verpflegung verbundenen Heilbehandlung.
@key 10008166/p29/abs1/satz1 -/
def ruht (beginn : Datum) (ende : Option Datum) (tag : Datum) : Bool :=
  Datum.lt beginn tag && (match ende with | some e => Datum.le tag e | none => true)

/-- § 29 Abs 1 Satz 1: Am Aufnahmetag noch nicht, ab dem Folgetag. -/
theorem kovg_ruhen_ab_folgetag (b : Datum) : ruht b none b = false := by
  simp [ruht, Datum.lt]

example : ruht ⟨2026, 3, 10⟩ none ⟨2026, 3, 10⟩ = false := kovg_ruhen_ab_folgetag _

/-- § 29 Abs 1: Beginn und Ende. -/
theorem kovg_ruhen_grenzen :
    ruht ⟨2026, 3, 10⟩ (some ⟨2026, 3, 20⟩) ⟨2026, 3, 11⟩ = true ∧ ruht ⟨2026, 3, 10⟩ (some ⟨2026, 3, 20⟩) ⟨2026, 3, 20⟩ = true ∧
    ruht ⟨2026, 3, 10⟩ (some ⟨2026, 3, 20⟩) ⟨2026, 3, 21⟩ = false := by decide

/-- § 29 Abs 1 Satz 1: Ist das eine Heilbehandlung, während der die Zulage ruht? Mit voller Verpflegung verbunden: die Pflege in
einer Krankenanstalt und, nach VwGH 99/09/0178, auch die erweiterte Heilbehandlung des § 24 Abs 2 (etwa eine Kur). -/
def ruhensBehandlung (l : Heilfuersorge.Leistung) (volleVerpflegung : Bool) : Bool :=
  volleVerpflegung && (l == .anstaltspflege || l.erweitert)

/-- **Rechtsprechungssatz** (VwGH 99/09/0178, ECLI:AT:VWGH:2000:1999090178.X01): Auch jede erweiterte Heilbehandlung mit voller
Verpflegung lässt die Zulage ruhen. -/
theorem vwgh_99_09_0178 (l : Heilfuersorge.Leistung) (h : l.erweitert = true) : ruhensBehandlung l true = true := by
  simp [ruhensBehandlung, h]

example : ruhensBehandlung .kur true = true := vwgh_99_09_0178 .kur rfl

/-- Die Antragsfälle des § 29 Abs 1 Satz 2. -/
structure Weiterzahlung where
  /-- Die Zulage wurde beantragt. -/
  antrag : Bool
  /-- Pflegebedingte Aufwendungen aus einem pflichtversicherten Dienstverhältnis mit einer Pflegeperson oder dem Tatbestand des
  § 2 Abs 1 Z 4 GSVG sind nachgewiesen (Z 1). -/
  aufwendungenNachgewiesen : Bool
  /-- Die Weiterzahlung vermeidet eine besondere Härte (Z 1 Satz 2). -/
  haerte : Wertung
  /-- Die Pflegeperson ist als Begleitperson stationär aufgenommen oder ihre überwiegende Anwesenheit ist erforderlich (Z 2). -/
  begleitung : Wertung

/-- § 29 Abs 1 Z 1 und 2 KOVG: Wird die ruhende Zulage an einem Tag weiter geleistet? `monat`: der wievielte angefangene
Monat der Behandlung (1 bis 3 sind die „höchstens drei Monate“). Die Höhe im Fall der Z 1 richtet sich nach den
nachgewiesenen Aufwendungen.
@key 10008166/p29/abs1/satz2
@key 10008166/p29/abs1/z1
@key 10008166/p29/abs1/z2 -/
def weiter (w : Weiterzahlung) (monat : Nat) : Wertung :=
  if !w.antrag then .nein
  else
    let z1 : Wertung :=
      if monat ≤ 3 then Wertung.ofBool w.aufwendungenNachgewiesen
      else if w.aufwendungenNachgewiesen then w.haerte else w.haerte.und .offen
    Wertung.oder z1 w.begleitung

/-- § 29 Abs 1: Ohne Antrag nie. -/
theorem kovg_weiter_ohne_antrag (a : Bool) (h b : Wertung) (m : Nat) : weiter ⟨false, a, h, b⟩ m = .nein := rfl

example : weiter ⟨false, true, .ja, .ja⟩ 1 = .nein := kovg_weiter_ohne_antrag _ _ _ _

/-- § 29 Abs 1 Z 1 und 2: drei Monate mit Aufwendungen, danach nur bei Härte; die Begleitperson wirkt ohne Zeitgrenze. -/
theorem kovg_weiterzahlung_drei_monate :
    weiter ⟨true, true, .nein, .nein⟩ 3 = .ja ∧ weiter ⟨true, true, .nein, .nein⟩ 4 = .nein ∧
    weiter ⟨true, true, .ja, .nein⟩ 4 = .ja ∧ weiter ⟨true, false, .ja, .nein⟩ 1 = .nein ∧
    weiter ⟨true, false, .nein, .ja⟩ 12 = .ja ∧ weiter ⟨true, true, .offen, .nein⟩ 4 = .offen := by decide

/-- Die Leistungen des § 29 Abs 2. -/
inductive Leistung where
  | diaetzuschuss
  | kleiderpauschale
  | zusatzrente
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 1: Wird die Leistung eingestellt? Die Zusatzrente nur ohne unterhaltsberechtigte Angehörige. -/
def betroffen (l : Leistung) (angehoerigeZuVersorgen : Bool) : Bool :=
  l != .zusatzrente || !angehoerigeZuVersorgen

/-- Der Monatszähler seit Jahr 0. -/
def monatsNr (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- § 29 Abs 2 Satz 1 KOVG: Ruht die Leistung im Kalendermonat `jahr`/`monat`? Ab dem ersten Tag des vierten Monats, der auf
den Beginn folgt, bis zum Monat vor dem Ende der Behandlung; ab dem Monat, in dem sie endet, wird wieder geleistet.
`ende`: Tag, an dem die Behandlung beendet wurde, `none`: sie läuft.
@key 10008166/p29/abs2/satz1 -/
def eingestellt (l : Leistung) (angehoerige : Bool) (beginn : Datum) (ende : Option Datum) (jahr monat : Nat) : Bool :=
  betroffen l angehoerige && decide (monatsNr beginn + 4 ≤ jahr * 12 + monat)
    && (match ende with | some e => decide (jahr * 12 + monat < monatsNr e) | none => true)

/-- § 29 Abs 2: Beginn im März, Einstellung ab Juli; Ende im September, Zahlung wieder ab September. -/
theorem kovg_einstellung_vierter_monat :
    eingestellt .diaetzuschuss true ⟨2026, 3, 31⟩ none 2026 6 = false ∧
    eingestellt .diaetzuschuss true ⟨2026, 3, 31⟩ none 2026 7 = true ∧
    eingestellt .diaetzuschuss true ⟨2026, 3, 1⟩ (some ⟨2026, 9, 30⟩) 2026 8 = true ∧
    eingestellt .diaetzuschuss true ⟨2026, 3, 1⟩ (some ⟨2026, 9, 30⟩) 2026 9 = false ∧
    eingestellt .zusatzrente true ⟨2026, 3, 1⟩ none 2026 12 = false ∧
    eingestellt .zusatzrente false ⟨2026, 3, 1⟩ none 2026 7 = true ∧
    eingestellt .kleiderpauschale false ⟨2026, 11, 2⟩ none 2027 2 = false ∧
    eingestellt .kleiderpauschale false ⟨2026, 11, 2⟩ none 2027 3 = true := by decide

/-- § 29 Abs 2: Eine Behandlung, die vor dem vierten Folgemonat endet, führt zu keiner Einstellung. -/
theorem kovg_kurze_behandlung (l : Leistung) (a : Bool) (b e : Datum) (j m : Nat) (h : monatsNr e ≤ monatsNr b + 4) :
    eingestellt l a b (some e) j m = false := by
  have hn : ¬ (monatsNr b + 4 ≤ j * 12 + m ∧ j * 12 + m < monatsNr e) := by omega
  cases hb : betroffen l a <;> simp [eingestellt, hb]
  intro h1
  omega

example : eingestellt .diaetzuschuss false ⟨2026, 3, 1⟩ (some ⟨2026, 7, 31⟩) 2026 7 = false :=
  kovg_kurze_behandlung _ _ _ _ _ _ (by decide)

/-- Die Antwort des § 29 Abs 2 Satz 2. -/
inductive Antragsfolge where
  /-- Anspruch frühestens ab diesem Tag. -/
  | ab (erster : Datum)
  /-- Der Satz erfasst die Leistung nicht. -/
  | nichtErfasst
  /-- Ob der Satz die Leistung erfasst, lässt der Satzbau offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 2 KOVG: Wird die Leistung während der Behandlung beantragt, besteht der Anspruch frühestens vom Ersten des
Monats an, in dem die Behandlung beendet wurde. Die Zusatzrente eines Beschädigten mit unterhaltsberechtigten Angehörigen
erfasst der Satz nicht. `ende`: der Tag des Endes. Gilt für die heutige Fassung (seit 1. 1. 2003); die Funktion prüft das nicht.
@key 10008166/p29/abs2/satz2 -/
def fruehestensAb (l : Leistung) (angehoerige : Bool) (ende : Datum) : Antragsfolge :=
  if !angehoerige then .ab ⟨ende.jahr, ende.monat, 1⟩
  else if l == .zusatzrente then .nichtErfasst
  else .offen

/-- § 29 Abs 2 Satz 2: Ohne Angehörige der Erste des Monats des Endes; mit Angehörigen ist die Zusatzrente nicht erfasst, bei
Diätzuschuss und Pauschale sagt der Satzbau es nicht sicher. -/
theorem kovg_antrag_in_behandlung :
    fruehestensAb .zusatzrente false ⟨2026, 9, 17⟩ = .ab ⟨2026, 9, 1⟩ ∧
    fruehestensAb .zusatzrente true ⟨2026, 9, 17⟩ = .nichtErfasst ∧ fruehestensAb .diaetzuschuss true ⟨2026, 9, 17⟩ = .offen := by
  decide

/-- § 29 Abs 3 KOVG: Gebührte Dreißigstel der Pflege- oder Blindenzulage im Monat, in dem die Behandlung beginnt (bis
einschließlich Aufnahmetag). Endet die Behandlung noch im selben Monat, stimmt die Zahl nicht (nicht gerechnet). `none`, wenn
das einheitliche 30-Tage-Jahr die Frage nicht beantwortet oder die Behandlung vor der heutigen Fassung (1. 1. 2003) begann.
@key 10008166/p29/abs3 -/
def dreissigstelImBeginnmonat (beginn : Datum) : Option Nat :=
  if Datum.lt beginn (Fassungen.seit .p29) then none
  else if beginn.tag = Datum.tageImMonat beginn.jahr beginn.monat then some 30
  else if beginn.tag < 30 then some beginn.tag
  else none

/-- § 29 Abs 3: Aufnahme am 10.: 10/30. Am 28. Februar 2026: der ganze Monat. Am 30. März: offen. -/
theorem kovg_aliquot_dreissig :
    dreissigstelImBeginnmonat ⟨2026, 3, 10⟩ = some 10 ∧ dreissigstelImBeginnmonat ⟨2026, 2, 28⟩ = some 30 ∧
    dreissigstelImBeginnmonat ⟨2026, 4, 30⟩ = some 30 ∧ dreissigstelImBeginnmonat ⟨2026, 3, 31⟩ = some 30 ∧
    dreissigstelImBeginnmonat ⟨2026, 3, 30⟩ = none ∧ dreissigstelImBeginnmonat ⟨2026, 3, 29⟩ = some 29 := by decide

/-- § 29 Abs 4 KOVG: Ein Bescheid über das Ruhen wird nur erlassen, wenn er binnen drei Monaten nach Wegfall des
Ruhensgrundes beantragt wird. Ein Antrag vor dem Wegfall ist nicht „nach Wegfall“; ob er genügt, sagt der Text nicht
(`offen`). `none` auch für einen Wegfall vor der heutigen Fassung (1. 1. 2003). Fällt das Ende auf einen freien Tag, bleibt die Zeit bis zum nächsten Werktag offen; `none`,
wenn die Frist die Unterbrechung 2020 berührt.
Der Antrag in der Frist ist eine notwendige Bedingung („nur dann … zu erlassen, wenn“): `ja` heißt nur ‚rechtzeitig
beantragt‘, nicht, dass ein Bescheid zu erlassen ist.
@key 10008166/p29/abs4 -/
def bescheidAufAntrag (wegfall antrag : Datum) : Option Wertung :=
  let letzter := Datum.plusMonate wegfall 3
  if Datum.lt wegfall (Fassungen.seit .p29) || Frist.beruehrt2020 wegfall letzter then none
  else if Datum.lt antrag wegfall then some .offen
  else if Datum.le antrag letzter then some .ja
  else if Datum.le antrag (fristendeAvg33 letzter) then some .offen
  else some .nein

/-- § 29 Abs 4: Am letzten Tag der drei Monate rechtzeitig, danach nicht. Der 10. Mai 2026 ist ein Sonntag: der Montag danach
ist offen. -/
theorem kovg_bescheid_drei_monate :
    bescheidAufAntrag ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some .ja ∧ bescheidAufAntrag ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some .nein ∧
    bescheidAufAntrag ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ = some .offen ∧ bescheidAufAntrag ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ = some .nein ∧
    bescheidAufAntrag ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ = some .offen ∧ bescheidAufAntrag ⟨2002, 3, 10⟩ ⟨2002, 4, 1⟩ = none := by
  decide +kernel

/-- § 29 Abs 6 KOVG: Zu viel Angewiesenes wird auf künftige Versorgungsleistungen angerechnet.
@key 10008166/p29/abs6 -/
def nachAnrechnung (kuenftigCent ueberzahlungCent : Nat) : Nat × Nat :=
  (kuenftigCent - ueberzahlungCent, ueberzahlungCent - kuenftigCent)

/-- § 29 Abs 6: Auszahlung und Rest der Überzahlung ergänzen sich; nichts geht verloren. -/
theorem kovg_anrechnung_bilanz (k u : Nat) :
    (nachAnrechnung k u).1 + u = k + (nachAnrechnung k u).2 := by
  unfold nachAnrechnung; dsimp only; omega

example : (nachAnrechnung 100000 30000).1 + 30000 = 100000 + (nachAnrechnung 100000 30000).2 := kovg_anrechnung_bilanz _ _

/-! ## Zum Stichtag -/

/-- § 29 Abs 1: `weiter` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def weiterAm (stichtag : Grundlagen.Datum) (w : Weiterzahlung) (monat : Nat) : Option Wertung :=
  Fassungen.gilt .p29 stichtag (weiter w monat)

/-- § 29 Abs 2: `eingestellt` zum Stichtag (Tag, für den gefragt wird): `none`, wenn der Stichtag oder der gefragte Monat vor
der heutigen Fassung liegt. -/
def eingestelltAm (stichtag : Grundlagen.Datum) (l : Leistung) (angehoerige : Bool) (beginn : Datum) (ende : Option Datum) (jahr monat : Nat) : Option Bool :=
  if Datum.lt ⟨jahr, monat, 1⟩ (Fassungen.seit .p29) then none
  else Fassungen.gilt .p29 stichtag (eingestellt l angehoerige beginn ende jahr monat)

example : eingestelltAm ⟨2002, 12, 31⟩ .zusatzrente false ⟨2002, 1, 10⟩ none 2002 12 = none := by decide

end AustrianLawLean.KOVG.Ruhen
