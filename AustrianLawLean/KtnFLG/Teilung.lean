import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Teilung agrargemeinschaftlicher Grundstücke

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer `10000074`), geltende Fassung, abgerufen am
27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 52 (`LKT40008814`), § 55 (`LKT40009042`), § 56 (`LKT40009043`), § 59
(`LKT12000608`), § 73 (`LKT40009051`), § 75 (`LKT40009052`), § 83 (`LKT40008819`).

Wortlaut (Auszug):

* § 52 Abs 3: „die gänzliche oder teilweise Aufhebung der Gemeinschaft der Verbesserung der Agrarstruktur dient und nicht
  sonstigen Interessen der Landeskultur widerspricht“, „die Teilung für die Stammsitzliegenschaften dauerhaft vorteilhafter
  ist als die Aufrechterhaltung der Gemeinschaft“, „die pflegliche Behandlung und die zweckmäßige Bewirtschaftung der zu
  bildenden Teilflächen gewährleistet sind“.
* § 52 Abs 3a: „Eine Teilung im Einvernehmen ist zulässig, wenn ein Übereinkommen zwischen den Mitgliedern der
  Agrargemeinschaft zustande kommt und dieses Übereinkommen nicht allgemeinen volkswirtschaftlichen Interessen oder den
  Interessen der Landeskultur widerspricht.“
* § 55 Abs 3 Satz 2 und 3: „Der Antrag einer Partei genügt.“ und „wenn mindestens ein Drittel der gemeinschaftlich
  Nutzungsberechtigten oder der Rechtsnachfolger ehemaliger Untertanen dem Antrag durch Unterfertigung zugestimmt hat“.
* § 56: „so muss die Beschwerde von der Mehrheit der gemeinschaftlich Nutzungsberechtigten oder der Rechtsnachfolger
  ehemaliger Untertanen gefertigt sein, welche mehr als die Hälfte der Nutzungen bezogen hat.“
* § 59 Abs 1: „mindestens jedoch auf eine Abfindung, die dem Fünftel des Wertes der dieser Hauptteilung unterzogenen
  Liegenschaft entspricht“.
* § 73 Abs 2: „nach dem durchschnittlichen Ausmaß der tatsächlichen Nutzung in den der Entscheidung über die
  Verfahrenseinleitung vorausgegangenen letzten zehn Jahren“.
* § 75: „mit dem zwanzigfachen Betrag des reinen Wertes der auf das Jahr entfallenden Abgabe oder Verbindlichkeit“.

## Geltungsbeginn

* § 52 Abs 3 und 3a und § 83 gelten laut RIS in dieser Fassung seit dem 1. September 2013, die §§ 55, 56, 73
  und 75 seit dem 1. Jänner 2014, § 59 seit der Stammfassung.
* **§ 52 Abs 3 bis 31. August 2013** (`LKT12000601`) lautete anders: „Eine Teilung ist nur zulässig, wenn durch sie die
  pflegliche Behandlung und zweckmäßige Bewirtschaftung der einzelnen Teile nicht gefährdet wird und wenn die Aufhebung der
  Gemeinschaft im allgemeinen der Volkswirtschaft oder im besonderen der Landeskultur nicht abträglich ist.“
  `teilungZulaessigAm` wendet vor dem 1. September 2013 diesen Text an.
* Die §§ 73 Abs 2 und 75 hatten in den davor geltenden Fassungen (verglichen: Stand 31. Dezember
  2013) dieselbe Zahl und Bedingung. Noch frühere Fassungen der §§ 55, 56, 73 und 75 sind nicht verglichen; die Funktionen
  dazu geben vor dem 1. Jänner 2014 `none`.

## Lesarten

* **Zahlengrenzen:** „Mehr als“ und „mindestens“ werden mit Kreuzmultiplikation geprüft, ohne Rundung. Nutzungen werden als
  ganze Zahl in einer gemeinsamen Einheit eingegeben.
* **§ 52 Abs 3 ‚nur zulässig, wenn‘:** Die drei Voraussetzungen sind notwendig, nicht hinreichend (daneben etwa § 53 Abs 2):
  Sind sie erfüllt, ist das Ergebnis `offen`, `ja` kommt nur aus Abs 3a („ist zulässig, wenn“). Dasselbe gilt für den Text bis
  31. August 2013.
* **§ 59 Abs 1 Fünftel (Lesart):** Der Text nennt „mindestens“ ein Fünftel als Untergrenze der Abfindung der Ortsgemeinde.
  Die tatsächliche Nutzung wird als Geldwert in Cent eingegeben; das Fünftel wird auf ganze Cent aufgerundet.

## Befunde

* Vor dem 1. September 2013 schlossen nur eine Gefährdung der Bewirtschaftung oder ein Schaden für Volkswirtschaft oder
  Landeskultur die Teilung aus; seither muss sie ohne Übereinkommen (Abs 3a) zusätzlich der Agrarstruktur dienen und für die
  Stammsitzliegenschaften vorteilhafter sein (`nicht_schaedlich_reicht_nicht`).
* Eine im Einvernehmen zulässige Teilung wird nicht deshalb eingestellt, weil die Voraussetzungen des Abs 3 fehlen
  (`einvernehmen_keine_einstellung`).

## Nicht modelliert

* § 66 (Antrag auf Einzelteilung): siehe `KtnFLG.Wirkungen.einzelteilungMehrheit`.
* Die Wertungen selbst (Agrarstruktur, Landeskultur, Vorteilhaftigkeit, Bewirtschaftung): Eingaben als `Wertung`.
* § 53 Abs 1 (Vorfragen), Abs 2 (Teilungsanträge sind zu begründen) und Abs 3 (Abweisung offenkundig aussichtsloser Anträge
  schon vor der Einleitung).
* § 55 Abs 4 (Einleitung von Amts wegen).
* § 59 Abs 1 letzter Satz (größerer Anspruch der Ortsgemeinde aus besonderem Rechtstitel).
* § 59 Abs 2 (Geldausgleich für „unerhebliche“ Unterschiede), §§ 60 bis 65 außer der Ortsgemeinde-Untergrenze, §§ 67
  bis 72, 74, 76 bis 82, 84.
* § 73 Abs 3 und 4 (Haus- und Gutsbedarf: Schätzung), Abs 2 Sätze 1, 3 (Urkunden, Ersatzermittlung) und die Bereinigung um
  Überschreitungen und zufällige Verminderungen: Der Aufrufer gibt die bereinigten Jahreswerte.
* Übergangsbestimmungen der Änderungsnovellen für anhängige Verfahren: nicht untersucht.

-- Stand der Rechtsprechungssuche: siehe `reviews/2026-12-27-ktnflg-teilung-regelung.md`.
-/

-- Modultabelle: §§ 52, 55, 56, 59, 73, 75, 83 K-FLG (Teilung: Zulässigkeit, Antragsmehrheiten, Abfindung, Anteilsrechte) | `nicht_schaedlich_reicht_nicht`, `antrag_drittel_grenze`, `beschwerde_gegen_hauptteilung_grenze`, `einvernehmen_keine_einstellung`

namespace AustrianLawLean.KtnFLG.Teilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 52: Zulässigkeit der Teilung -/

/-- Die drei Voraussetzungen des § 52 Abs 3 lit a bis c K-FLG. -/
structure Voraussetzungen where
  /-- lit a: Verbesserung der Agrarstruktur und kein Widerspruch zu sonstigen Interessen der Landeskultur -/
  agrarstruktur : Wertung := .offen
  /-- lit b: für die Stammsitzliegenschaften dauerhaft vorteilhafter als die Gemeinschaft -/
  vorteilhafter : Wertung := .offen
  /-- lit c: pflegliche Behandlung und zweckmäßige Bewirtschaftung der Teilflächen gewährleistet -/
  bewirtschaftung : Wertung := .offen

/-- § 52 Abs 3 lit a bis c K-FLG: alle drei Voraussetzungen. -/
def abs3Erfuellt (v : Voraussetzungen) : Wertung :=
  Wertung.und v.agrarstruktur (Wertung.und v.vorteilhafter v.bewirtschaftung)

/-- § 52 Abs 3a K-FLG: ein Übereinkommen, das nicht den allgemeinen volkswirtschaftlichen Interessen oder den Interessen der
Landeskultur widerspricht. -/
def abs3aErfuellt (uebereinkommen : Bool) (widerspricht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool uebereinkommen) widerspricht.nicht

/-- § 52 Abs 3 und 3a K-FLG: Fehlt es an keiner Voraussetzung (des Abs 3 oder, im Einvernehmen, des Abs 3a)? Darauf stellt
§ 83 Abs 2 und 3 ab. -/
def voraussetzungenErfuellt (v : Voraussetzungen) (uebereinkommen : Bool) (widerspricht : Wertung) : Wertung :=
  Wertung.oder (abs3Erfuellt v) (abs3aErfuellt uebereinkommen widerspricht)

/-- § 52 Abs 3 und 3a K-FLG in der seit 1. September 2013 geltenden Fassung: Ist die Teilung zulässig? Abs 3 („nur zulässig,
wenn“) nennt notwendige Voraussetzungen: Sind sie erfüllt, ist das Ergebnis `offen`; `ja` nur über Abs 3a („ist zulässig,
wenn“). -/
def teilungZulaessig (v : Voraussetzungen) (uebereinkommen : Bool) (widerspricht : Wertung) : Wertung :=
  Wertung.oder (Wertung.und (abs3Erfuellt v) .offen) (abs3aErfuellt uebereinkommen widerspricht)

/-- Stichtagsfassung: vor der Stammfassung (8. August 1979) `offen`, bis 31. August 2013 die frühere Voraussetzung (nicht gefährdete Bewirtschaftung und nicht
abträglich; „nur zulässig, wenn“, erfüllt `offen`), danach `teilungZulaessig`. `gefaehrdet` und `abtraeglich` sind nur für den alten Text maßgeblich. -/
def teilungZulaessigAm (stichtag : Nat) (v : Voraussetzungen) (uebereinkommen : Bool)
    (widerspricht gefaehrdet abtraeglich : Wertung) : Wertung :=
  if stichtag < 19790808 then .offen
  else if stichtag < 20130901 then Wertung.und (Wertung.und gefaehrdet.nicht abtraeglich.nicht) .offen
  else teilungZulaessig v uebereinkommen widerspricht

/-- Alle drei Voraussetzungen des Abs 3 allein tragen kein `ja`, das Übereinkommen nach Abs 3a schon. -/
theorem teilung_alle_drei_offen :
    teilungZulaessig ⟨.ja, .ja, .ja⟩ false .offen = .offen ∧
    teilungZulaessig ⟨.ja, .ja, .ja⟩ true .nein = .ja := by decide

theorem teilung_eine_fehlt :
    teilungZulaessig ⟨.ja, .nein, .ja⟩ false .offen = .nein := by decide

/-- § 52 Abs 3a: Das Übereinkommen ersetzt die drei Voraussetzungen. -/
theorem teilung_einvernehmen_ersetzt :
    teilungZulaessig ⟨.nein, .nein, .nein⟩ true .nein = .ja := by decide

/-- Ohne Übereinkommen hilft ein fehlender Widerspruch nicht. -/
theorem teilung_ohne_uebereinkommen (v : Voraussetzungen) (w : Wertung)
    (h : v.vorteilhafter = .nein) : teilungZulaessig v false w = .nein := by
  obtain ⟨a, b, c⟩ := v
  subst h
  cases a <;> cases c <;> cases w <;> rfl

/-- **Befund:** Was nach dem alten Text nicht ausgeschlossen war (nicht gefährdet, nicht abträglich), ist nach dem neuen ohne
Vorteil für die Stammsitzliegenschaften und ohne Übereinkommen unzulässig. -/
theorem nicht_schaedlich_reicht_nicht :
    teilungZulaessigAm 20130831 ⟨.ja, .nein, .ja⟩ false .offen .nein .nein = .offen ∧
    teilungZulaessigAm 20130901 ⟨.ja, .nein, .ja⟩ false .offen .nein .nein = .nein := by decide

example : teilungZulaessigAm 20130831 ⟨.offen, .offen, .offen⟩ false .offen .offen .nein = .offen ∧
    teilungZulaessigAm 20130831 ⟨.ja, .ja, .ja⟩ false .offen .ja .nein = .nein := by decide

/-- Grenztage: die Stammfassung (8. August 1979), der 1. September 2013 und das geltende Recht ohne `ja` aus Abs 3. -/
example : teilungZulaessigAm 19790807 ⟨.ja, .ja, .ja⟩ false .offen .ja .nein = .offen ∧
    teilungZulaessigAm 19790808 ⟨.ja, .ja, .ja⟩ false .offen .ja .nein = .nein ∧
    teilungZulaessigAm 20260101 ⟨.ja, .ja, .ja⟩ false .offen .nein .nein = .offen := by decide

/-! ## § 55 Abs 3: Antrag auf Hauptteilung -/

/-- Wer den Antrag stellt (§ 55 Abs 2 und 3 K-FLG). -/
inductive Antragsteller where
  /-- eine Partei, die weder Agrargemeinschaft, Ortsgemeinde noch die Rechtsnachfolger ehemaliger Untertanen ist -/
  | partei
  /-- eine Ortsgemeinde; `beschluss`: ihr Antrag beruht auf einem der Gemeindeordnung entsprechenden Beschluss (§ 55 Abs 3
  Satz 4) -/
  | ortsgemeinde (beschluss : Bool)
  /-- eine Agrargemeinschaft -/
  | agrargemeinschaft
  /-- die Rechtsnachfolger ehemaliger Untertanen -/
  | rechtsnachfolger
  /-- wer im Hauptteilungsverfahren nicht Partei ist (§ 55 Abs 2) -/
  | keinePartei
  deriving DecidableEq

/-- § 55 Abs 3 K-FLG: Der Antrag einer Partei genügt; bei Agrargemeinschaft und Rechtsnachfolgern braucht es die
Unterschriften von mindestens einem Drittel der gemeinschaftlich Nutzungsberechtigten (Rechtsnachfolger).
Der Antrag einer Ortsgemeinde muss auf einem Gemeindebeschluss beruhen (Satz 4). `none`: Stichtag vor 2014 (frühere
Fassung nicht verglichen) oder unmögliche Zahlen. `some true` heißt nur, dass Antragsteller und Unterschriften reichen; die
Begründung des Antrags (§ 53 Abs 2) ist nicht geprüft. -/
def antragHauptteilungGenuegt (stichtag : Nat) (wer : Antragsteller) (berechtigte unterschriften : Nat) :
    Option Bool :=
  if stichtag < 20140101 ∨ berechtigte < unterschriften then none
  else match wer with
  | .partei => some true
  | .ortsgemeinde beschluss => some beschluss
  | .agrargemeinschaft | .rechtsnachfolger =>
    some (decide (0 < berechtigte ∧ berechtigte ≤ 3 * unterschriften))
  | .keinePartei => some false

theorem antrag_drittel_grenze :
    antragHauptteilungGenuegt 20260101 .agrargemeinschaft 30 10 = some true ∧
    antragHauptteilungGenuegt 20260101 .agrargemeinschaft 30 9 = some false ∧
    antragHauptteilungGenuegt 20260101 .rechtsnachfolger 31 10 = some false ∧
    antragHauptteilungGenuegt 20260101 .partei 31 0 = some true ∧
    antragHauptteilungGenuegt 20260101 (.ortsgemeinde false) 31 0 = some false ∧
    antragHauptteilungGenuegt 20260101 (.ortsgemeinde true) 31 0 = some true ∧
    antragHauptteilungGenuegt 20260101 .keinePartei 31 31 = some false := by decide

/-- Mehr Unterschriften schaden nicht. -/
theorem antrag_monoton (s : Nat) (w : Antragsteller) (b u u' : Nat) (h : u ≤ u') (hb : u' ≤ b)
    (hj : antragHauptteilungGenuegt s w b u = some true) :
    antragHauptteilungGenuegt s w b u' = some true := by
  unfold antragHauptteilungGenuegt at hj ⊢
  split at hj
  · cases hj
  · rename_i hn
    rw [ite_eq_right (by omega)]
    cases w <;> simp_all <;> omega

example : antragHauptteilungGenuegt 20260101 .agrargemeinschaft 30 12 = some true :=
  antrag_monoton 20260101 .agrargemeinschaft 30 10 12 (by decide) (by decide) (by decide)

/-! ## § 56: Beschwerde gegen die Einleitung der Hauptteilung -/

/-- § 56 K-FLG: Beschwerde einer Agrargemeinschaft oder der Rechtsnachfolger ehemaliger Untertanen. Bestehen
Verwaltungssatzungen, muss sie ihnen entsprechen (`entsprichtSatzung`); sonst muss sie die Mehrheit der Berechtigten
unterfertigen, die mehr als die Hälfte der Nutzungen bezogen hat. Das sind nur Formerfordernisse: `ja` heißt nicht, dass die
Beschwerde auch sonst wirksam ist (Frist und übrige Voraussetzungen sind nicht geprüft). -/
def beschwerdeHauptteilungWirksam (stichtag : Nat) (satzungen : Bool) (entsprichtSatzung : Wertung)
    (berechtigte unterfertiger nutzungGesamt nutzungUnterfertiger : Nat) : Option Wertung :=
  if stichtag < 20140101 ∨ berechtigte < unterfertiger ∨ nutzungGesamt < nutzungUnterfertiger then none
  else if satzungen then some entsprichtSatzung
  else some (Wertung.ofBool
    (decide (berechtigte < 2 * unterfertiger ∧ nutzungGesamt < 2 * nutzungUnterfertiger)))

/-- Genau die Hälfte der Köpfe oder der Nutzungen genügt nicht. -/
theorem beschwerde_gegen_hauptteilung_grenze :
    beschwerdeHauptteilungWirksam 20260101 false .offen 10 5 100 90 = some .nein ∧
    beschwerdeHauptteilungWirksam 20260101 false .offen 10 6 100 50 = some .nein ∧
    beschwerdeHauptteilungWirksam 20260101 false .offen 10 6 100 51 = some .ja ∧
    beschwerdeHauptteilungWirksam 20260101 true .offen 10 1 100 1 = some .offen ∧
    beschwerdeHauptteilungWirksam 20260101 false .ja 10 11 100 1 = none ∧
    beschwerdeHauptteilungWirksam 20131231 false .ja 10 10 100 100 = none := by decide

/-! ## § 59 Abs 1: Mindestabfindung der Ortsgemeinde -/

/-- § 59 Abs 1 Satz 3 und 4 K-FLG: Abfindungsanspruch der Ortsgemeinde bei Auseinandersetzung mit Agrargemeinschaften.
`nutzung` ist der Wert ihrer tatsächlichen durchschnittlichen Nutzung ohne ihre eigene Berechtigung als Eigentümerin
einer Stammsitzliegenschaft oder eines walzenden Anteils (vorletzter Satz), `wert` der Wert der geteilten Liegenschaft (Cent).
Die Untergrenze eines Fünftels besteht nur, wenn die Gemeinde als Eigentümerin eingetragen ist oder die Steuern aus
eigenen Mitteln trägt (`eingetragenOderSteuern`) und über ihre eigene Berechtigung hinaus genutzt hat (`darueberHinaus`).
Sonst `none`: Der Satz 4 knüpft den „Abfindungsanspruch“ an diese Bedingung; ob dann auch der Anspruch auf die Nutzung
entfällt, sagt der Text nicht sicher. -/
def abfindungOrtsgemeinde (eingetragenOderSteuern darueberHinaus : Bool) (nutzung wert : Nat) : Option Nat :=
  if eingetragenOderSteuern && darueberHinaus then some (max nutzung ((wert + 4) / 5)) else none

theorem ortsgemeinde_mindestens_fuenftel (e d : Bool) (n w x : Nat)
    (h : abfindungOrtsgemeinde e d n w = some x) : w ≤ 5 * x ∧ n ≤ x := by
  unfold abfindungOrtsgemeinde at h
  split at h
  · injection h with h; omega
  · cases h

example : abfindungOrtsgemeinde true true 1000 10000 = some 2000 := by decide
example : abfindungOrtsgemeinde true true 3000 10000 = some 3000 := by decide
example : abfindungOrtsgemeinde false true 3000 10000 = none := by decide
/-- „mindestens“: ein angebrochener Cent wird aufgerundet. -/
example : abfindungOrtsgemeinde true true 0 10004 = some 2001 := by decide

/-! ## § 73 Abs 2 und § 75: Anteilsrechte und Gegenleistungen -/

/-- § 73 Abs 2 Satz 2 K-FLG: Durchschnitt der (bereinigten) tatsächlichen Nutzung der letzten zehn Jahre vor der
Entscheidung über die Einleitung. Er gilt nur „In Ermangelung solcher Rechtstitel“ (`keinRechtstitel`: weder Übereinkommen
noch Urkunden, behördliche Erkenntnisse oder erhobener rechtmäßiger Besitzstand). `none` sonst, vor dem 1. Jänner 2014, für ein nicht jährlich auszuübendes Recht (`jaehrlich = false`, dort zählen „alle hiefür maßgebenden
Umstände“) und wenn nicht genau zehn Jahreswerte eingegeben werden; ob weniger Werte zu einem Durchschnitt genügen und die
Ersatzermittlung (Haus- und Gutsbedarf oder alle Umstände) sind nicht modelliert. -/
def durchschnittNutzung (stichtag : Nat) (keinRechtstitel jaehrlich : Bool) (jahreswerte : List Nat) : Option Rat :=
  if 20140101 ≤ stichtag ∧ keinRechtstitel = true ∧ jaehrlich = true ∧ jahreswerte.length = 10 then
    some ((jahreswerte.sum : Rat) / 10) else none

theorem durchschnitt_konstant_ktn (x : Nat) :
    durchschnittNutzung 20260101 true true (List.replicate 10 x) = some (x : Rat) := by
  unfold durchschnittNutzung
  rw [ite_eq_left (by simp)]
  congr 1
  rw [List.sum_replicate_nat, Rat.natCast_mul]
  have h10 : ((10 : Nat) : Rat) = 10 := by rfl
  rw [h10, Rat.mul_comm, Rat.mul_div_cancel (by decide)]

example : durchschnittNutzung 20260101 true true [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] = some (11 / 2 : Rat) := by decide +kernel
example : durchschnittNutzung 20260101 true true [1, 2, 3] = none := by decide
example : durchschnittNutzung 20260101 true false (List.replicate 10 1) = none := by decide
/-- Gibt es einen Rechtstitel (etwa eine Urkunde), zählt der Durchschnitt nicht. -/
example : durchschnittNutzung 20260101 false true (List.replicate 10 1) = none := by decide
example : durchschnittNutzung 20131231 true true (List.replicate 10 1) = none := by decide
example : durchschnittNutzung 20140101 true true (List.replicate 10 1) ≠ none := by decide +kernel

/-- § 75 Satz 1 K-FLG: Forderungsrechte (der geltende Text schreibt, offenkundig versehentlich, „Förderungsrechte“) auf Gegenleistungen sind mit dem zwanzigfachen Betrag des reinen Jahreswerts
(Cent) zu bewerten. `none` vor dem 1. Jänner 2014. -/
def gegenleistungswert (stichtag jahreswertCent : Nat) : Option Nat :=
  if stichtag < 20140101 then none else some (20 * jahreswertCent)

/-- Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem gegenleistung_zwanzigfach_monoton (a b : Nat) (h : a < b) :
    ∃ x y, gegenleistungswert 20260101 a = some x ∧ gegenleistungswert 20260101 b = some y ∧ x < y :=
  ⟨20 * a, 20 * b, rfl, rfl, by omega⟩

example : gegenleistungswert 20260101 12050 = some 241000 := by decide
example : gegenleistungswert 20131231 12050 = none := by decide
example : gegenleistungswert 20140101 12050 = some 241000 := by decide

/-! ## § 83 Abs 2 und 3: Einstellung des Einzelteilungsverfahrens -/

/-- § 83 Abs 2 und 3 K-FLG (nur Einzelteilungsverfahren): Einzustellen ist, wenn unüberwindliche Hindernisse entgegenstehen
(Undurchführbarkeit) oder die Teilung wegen Nichtvorliegens oder Wegfalls einer Voraussetzung des § 52 Abs 3 **unzulässig** ist (also auch kein
Übereinkommen nach Abs 3a sie trägt); ein von Amts wegen eingeleitetes Verfahren auch, wenn die wirtschaftlichen oder
rechtlichen Voraussetzungen fehlen. `none` vor dem 1. September 2013 (frühere Fassung nicht verglichen). -/
def einstellung (stichtag : Nat) (vonAmtsWegen : Bool) (undurchfuehrbar : Wertung) (v : Voraussetzungen)
    (uebereinkommen : Bool) (widerspricht wirtschaftlichRechtlich : Wertung) : Option Wertung :=
  if stichtag < 20130901 then none
  else some (Wertung.oder (Wertung.oder undurchfuehrbar (voraussetzungenErfuellt v uebereinkommen widerspricht).nicht)
    (Wertung.und (Wertung.ofBool vonAmtsWegen) wirtschaftlichRechtlich.nicht))

theorem einstellung_bei_hindernis (a ue : Bool) (v : Voraussetzungen) (w x : Wertung) :
    einstellung 20260101 a .ja v ue w x = some .ja := by
  simp only [einstellung]
  cases (voraussetzungenErfuellt v ue w) <;> cases a <;> cases x <;> rfl

theorem einvernehmen_keine_einstellung :
    einstellung 20260101 false .nein ⟨.nein, .nein, .nein⟩ true .nein .ja = some .nein ∧
    einstellung 20260101 false .nein ⟨.nein, .nein, .nein⟩ false .nein .ja = some .ja := by decide

theorem einstellung_amtswegig :
    einstellung 20260101 true .nein ⟨.ja, .ja, .ja⟩ false .offen .nein = some .ja ∧
    einstellung 20260101 false .nein ⟨.ja, .ja, .ja⟩ false .offen .nein = some .nein ∧
    einstellung 20260101 false .nein ⟨.offen, .ja, .ja⟩ false .offen .ja = some .offen ∧
    einstellung 20130831 false .ja ⟨.ja, .ja, .ja⟩ false .offen .ja = none := by decide

example : einstellung 20130901 false .nein ⟨.ja, .ja, .ja⟩ false .offen .nein = some .nein := by decide

end AustrianLawLean.KtnFLG.Teilung
