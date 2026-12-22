import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.WEG.Partnerschaft

/-!
# Verbindung mit dem Mindestanteil, Unteilbarkeit, Ehegatten (§§ 11, 12, 15 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 11 (`NOR40029895`), § 12 (`NOR40225243`), § 15 (`NOR40080374`).

Zitate:
* **§ 11 WEG 2002:**
  * § 11 Abs 1 Satz 1: „Das Wohnungseigentum ist mit dem Mindestanteil untrennbar verbunden.“
  * § 11 Abs 1 Satz 2: „Es kann nur mit diesem zusammen beschränkt, belastet, veräußert, von Todes wegen übertragen und der Zwangsvollstreckung unterworfen werden.“
  * § 11 Abs 2: „Bücherliche Eintragungen auf dem Mindestanteil erstrecken sich auch dann auf das Wohnungseigentum, wenn sie dem Wohnungseigentum im Rang vorangehen.“
  * § 11 Abs 3: „Im Fall der Zwangsversteigerung eines Miteigentumsanteils sind die durch das Wohnungseigentum bewirkten Beschränkungen vom Ersteher ohne Rücksicht auf den bücherlichen Rang und ohne Anrechnung auf das Meistbot zu übernehmen.“
* **§ 12 WEG 2002:**
  * § 12 Abs 1: „Der mit dem Wohnungseigentum untrennbar verbundene Mindestanteil darf, solange das Wohnungseigentum besteht, außer im Fall einer Eigentümerpartnerschaft (§ 2 Abs. 10, § 13), nicht geteilt werden.“
  * § 12 Abs 2: „Würde nach dem Tod des Wohnungseigentümers nach den Ergebnissen des Verlassenschaftsverfahrens der mit dem Wohnungseigentum verbundene Mindestanteil mehr als zwei natürlichen Personen oder zwei natürlichen Personen zu unterschiedlichen Anteilen oder zum Teil einer juristischen Person oder einer eingetragenen Personengesellschaft zufallen und kommt es auch nicht zur Bildung einer eingetragenen Personengesellschaft, die den Mindestanteil erwirbt, so hat das Verlassenschaftsgericht eine öffentliche Feilbietung des Mindestanteils und des damit verbundenen Wohnungseigentums durch Versteigerung vorzunehmen.“
  * § 12 Abs 3 Satz 1: „Hat trotz der Anordnung des Abs. 2 eine Personenmehrheit ohne Bildung einer Eigentümerpartnerschaft durch Rechtsnachfolge von Todes wegen Eigentum am Mindestanteil erworben, so kann deren Eigentum nicht im Grundbuch einverleibt werden.“
  * § 12 Abs 3 Satz 2: „Wird ein Antrag auf Einverleibung des Eigentumsrechts gestellt, so hat das Grundbuchsgericht den Antrag abzuweisen, die Antragsteller auf die Unmöglichkeit der begehrten Einverleibung hinzuweisen und ihnen eine angemessene Frist dafür einzuräumen, um stattdessen den Erwerb des Mindestanteils durch eine einzelne Person oder durch eine Eigentümerpartnerschaft zu beantragen.“
  * § 12 Abs 3 Satz 3: „Wenn diese Frist ungenützt verstreicht, hat das Grundbuchsgericht eine öffentliche Feilbietung nach Abs. 2 vorzunehmen.“
* **§ 15 WEG 2002:**
  * § 15 Abs 1: „Einigen sich im Fall der Nichtigerklärung, Aufhebung oder Scheidung der Ehe die bisherigen Ehegatten nicht über die Aufhebung ihrer Eigentümerpartnerschaft, so steht dem Begehren eines von ihnen auf Aufhebung der Partnerschaft (§ 830 ABGB) nach Ablauf eines Jahres seit dem Eintritt der Rechtskraft der Auflösung der Ehe der Einwand der Unzeit oder des Nachteils nicht entgegen.“
  * § 15 Abs 2: „Ist im Zeitpunkt des Todes eines der beiden bisherigen Ehegatten ein Verfahren zur Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse anhängig und gehört auch das gemeinsame Wohnungseigentumsobjekt zum Gegenstand dieses Verfahrens, so gehen die darüber im Aufteilungsverfahren getroffenen Anordnungen den Regelungen des § 14 vor.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 11 (2), § 12 (3), § 15 (0). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0119045 (§ 12 Abs 2): »Vor einer öffentlichen Feilbietung hat das Verlassenschaftsgericht (oder der Gerichtskommissär) die Erben auf die Möglichkeit der Gründung einer Erwerbsgesellschaft hinzuweisen und ihnen allenfalls hiezu eine angemessene Frist zu setzen.«
* RS0135455 (§ 12 Abs 2): »Ist die Wohnung Gegenstand eines Legats, ist dem Legatar zuvor unter Fristsetzung Gelegenheit zur Legatsklage zu geben.«
* RS0120068 (§ 12): »dass mehrere Erben das Wohnungseigentum nicht gemäß ihren Erbquoten unter sich aufteilen können, es sei denn, es gibt nur zwei Erben, wobei jedem eine Quote von 50 % zukommt.« (`MindestanteilBindung.teilungslage`).

Nicht übernommen:
* RS0060526, RS0061045 (Hinweis auf verbundenes Wohnungseigentum im Grundbuchsgesuch nicht nötig; § 7 WEG 1975, § 96 GBG): Form des Gesuchs, keine Regel des § 11.

## Spannungen

### Vor der Feilbietung ein Hinweis, den der Text nicht nennt
**Art:** Ergänzung

**Wortlaut:** § 12 Abs 2 … „so hat das Verlassenschaftsgericht eine öffentliche Feilbietung des Mindestanteils und des damit verbundenen Wohnungseigentums durch Versteigerung vorzunehmen.“ (`NOR40225243`)

**Rechtsprechung:** OGH RS0119045: »Die freiwillige Feilbietung soll nur ultima ratio sein.« und RS0135455: »Ist die Wohnung Gegenstand eines Legats, ist dem Legatar zuvor unter Fristsetzung Gelegenheit zur Legatsklage zu geben.«

**Modell:** folgt den Rechtssätzen: ohne Hinweis und Frist bzw. Klagsgelegenheit noch keine Versteigerung (`nachtod_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 12 Abs 2: ‚zum Teil einer juristischen Person‘ erfasst die Alleinerbin, die juristische Person ist, nicht.
* § 15 Abs 2: ist im anhängigen Verfahren noch keine Anordnung getroffen, sagt der Text nicht, ob § 14 gilt; das Modell lässt es offen.

## Befunde

* **Nur zusammen (`MindestanteilBindung.bindung_beispiele`):** Wohnungseigentum und Mindestanteil werden nur gemeinsam belastet oder übertragen.
* **Rang egal (`erstreckung_rangunabhaengig`):** Die Eintragung auf dem Mindestanteil erstreckt sich auch bei Vorrang.
* **Beschränkungen ohne Abzug (`wohnungseigentumslast_ohne_anrechnung`):** Der Ersteher übernimmt sie ohne Anrechnung auf das Meistbot.
* **Zwei Erben je zur Hälfte (`nachtod_beispiele`):** nur dann bleibt es ohne Versteigerung oder Gesellschaft.
* **Aufteilungsverfahren geht vor (`anteil_nach_tod_vorrang`).**

**Annahmen:** Quoten sind Zähler über demselben Nenner. ‚Nach Ablauf eines Jahres‘ heißt nach dem Jahrestag der Rechtskraft (Zeitablauf ohne Verschiebung).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 63 Mutanten, 61 gültig, 57 getötet, 4 überlebt, 2 ungültig. Die Überlebenden ändern ein Argument, das `ABGB.Miteigentum.aufhebung` nicht liest (gleichwertig). Ohne brechenden Mutanten: `erstreckung_rangunabhaengig` (Aussage über den unbeachtlichen Rang).

## Nicht modelliert

* Die Durchführung der Versteigerung (§ 12 Abs 2) und der Zwangsversteigerung; die Verteilung des Erlöses (vgl. `EO.Rang215`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 15 WEG 2002, OGH RS0119045, RS0135455, RS0120068 | `MindestanteilBindung.bindung_beispiele`, `erstreckung_rangunabhaengig`, `wohnungseigentumslast_ohne_anrechnung`, `nachtod_beispiele`, `anteil_nach_tod_vorrang`

namespace AustrianLawLean.WEG.MindestanteilBindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 11: Verbindung mit dem Mindestanteil -/

/-- Worauf der Vorgang sich richtet. -/
inductive Gegenstand11 where
  /-- Wohnungseigentum und Mindestanteil zusammen. -/
  | zusammen
  /-- Nur das Wohnungseigentum. -/
  | nurWohnungseigentum
  /-- Nur der Mindestanteil. -/
  | nurMindestanteil
  deriving DecidableEq, Repr

/-- Antwort auf die Frage, ob ein Vorgang an § 11 Abs 1 scheitert. -/
inductive Bindung where
  /-- Das „nur“ ist verfehlt: nicht möglich. -/
  | ausgeschlossen
  /-- § 11 Abs 1 steht nicht entgegen; mehr sagt er nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Wohnungseigentum und Mindestanteil sind untrennbar verbunden; „nur“ zusammen kann beschränkt, belastet, veräußert, von Todes
    wegen übertragen und der Zwangsvollstreckung unterworfen werden.

    Die aufgezählten Vorgänge behandelt der Satz gleich, darum hängt die Antwort nur am Gegenstand.

    @key p11/abs1/satz1
    @key p11/abs1/satz2 -/
def bindung (g : Gegenstand11) : Bindung :=
  if g = .zusammen then .nichtGeregelt else .ausgeschlossen

/-- Getrennt geht es nicht, zusammen steht der Satz nicht entgegen. -/
theorem bindung_beispiele :
    bindung .nurWohnungseigentum = .ausgeschlossen ∧ bindung .nurMindestanteil = .ausgeschlossen ∧
    bindung .zusammen = .nichtGeregelt := by decide

/-- Eine bücherliche Eintragung. -/
structure Eintragung where
  /-- Die Eintragung steht auf dem Mindestanteil. -/
  aufMindestanteil : Bool
  /-- Rang (Zahl der Reihenfolge). -/
  rang : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Eintragungen auf dem Mindestanteil erstrecken sich auf das Wohnungseigentum, auch im Vorrang (`some true`); zu anderen Eintragungen
    sagt Abs 2 nichts.

    @key p11/abs2 -/
def erstrecktAufWohnungseigentum (e : Eintragung) : Option Bool :=
  if e.aufMindestanteil then some true else none

/-- Der Rang ist unerheblich: Auch die vorangehende Eintragung erstreckt sich. -/
theorem erstreckung_rangunabhaengig (b : Bool) (r s : Nat) :
    erstrecktAufWohnungseigentum ⟨b, r⟩ = erstrecktAufWohnungseigentum ⟨b, s⟩ := rfl

/-- Die Eintragung auf dem Mindestanteil erstreckt sich, die anderswo regelt Abs 2 nicht. -/
theorem erstreckung_beispiele :
    erstrecktAufWohnungseigentum ⟨true, 1⟩ = some true ∧ erstrecktAufWohnungseigentum ⟨false, 1⟩ = none := by decide

/-- Eine Last, die bei der Zwangsversteigerung eines Miteigentumsanteils auf den Ersteher übergehen oder auf das Meistbot angerechnet
    werden kann. -/
inductive Lastart where
  /-- Beschränkung, die das Wohnungseigentum bewirkt. -/
  | wohnungseigentum
  /-- Eine andere Last, die auf das Meistbot angerechnet wird. -/
  | anrechenbar
  deriving DecidableEq, Repr

/-- Eine Last mit Wert in Cent. -/
structure Last where
  art : Lastart
  wert : Nat
  rang : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Vom Meistbot werden nur die anzurechnenden Lasten abgezogen; die Beschränkungen des Wohnungseigentums übernimmt der Ersteher ohne Anrechnung,
    ohne Rücksicht auf den Rang. Wie die anderen Lasten angerechnet werden, ist nicht Gegenstand (`EO.Rang215` rechnet die Verteilung).

    @key p11/abs3 -/
def meistbotRest (meistbot : Nat) (lasten : List Last) : Nat :=
  meistbot - ((lasten.filter fun l => l.art == .anrechenbar).map Last.wert).sum

/-- Die Last aus dem Wohnungseigentum mindert das Meistbot nicht, gleich in welchem Rang; die andere schon. -/
theorem meistbot_beispiele :
    meistbotRest 100000 [⟨.wohnungseigentum, 5000, 1⟩] = 100000 ∧
    meistbotRest 100000 [⟨.wohnungseigentum, 5000, 9⟩] = 100000 ∧
    meistbotRest 100000 [⟨.anrechenbar, 5000, 1⟩] = 95000 ∧
    meistbotRest 100000 [⟨.anrechenbar, 5000, 1⟩, ⟨.wohnungseigentum, 700, 2⟩] = 95000 := by decide

/-- Eine zusätzliche Beschränkung des Wohnungseigentums ändert das Meistbot nie. -/
theorem wohnungseigentumslast_ohne_anrechnung (m w r : Nat) (l : List Last) :
    meistbotRest m (⟨.wohnungseigentum, w, r⟩ :: l) = meistbotRest m l := by
  simp [meistbotRest]

/-! ## § 12: Unteilbarkeit des Mindestanteils -/

/-- § 12 Abs 1: Die Teilung des Mindestanteils. -/
inductive Teilung where
  /-- Solange das Wohnungseigentum besteht und keine Eigentümerpartnerschaft vorliegt, nicht. -/
  | ausgeschlossen
  /-- Abs 1 steht nicht entgegen (Partnerschaft oder kein Wohnungseigentum). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 12 Abs 1; `partnerschaft`: die Teilung ist die einer Eigentümerpartnerschaft (§§ 2 Abs 10, 13).

    @key p12/abs1 -/
def teilung (wohnungseigentumBesteht partnerschaft : Bool) : Teilung :=
  if wohnungseigentumBesteht && !partnerschaft then .ausgeschlossen else .nichtGeregelt

/-- Ausgeschlossen nur bei bestehendem Wohnungseigentum ohne Partnerschaft. -/
theorem teilung_beispiele :
    teilung true false = .ausgeschlossen ∧ teilung true true = .nichtGeregelt ∧ teilung false false = .nichtGeregelt ∧
    teilung false true = .nichtGeregelt := by decide

/-- Ein Erbe oder sonstiger Nachfolger. -/
inductive Person12 where
  /-- Natürliche Person. -/
  | natuerlich
  /-- Juristische Person oder eingetragene Personengesellschaft. -/
  | gesellschaft
  deriving DecidableEq, Repr

/-- Wem nach den Ergebnissen der Verlassenschaft der Mindestanteil mit welcher Quote (in Zählern) zufällt. -/
structure Nachfolger where
  wer : Person12
  quote : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Würde der Anteil mehr als zwei natürlichen Personen, zwei natürlichen mit verschiedenen Quoten oder zum Teil einer juristischen
    Person oder Personengesellschaft zufallen? (Eine juristische Person allein fällt nicht darunter: „zum Teil“.) -/
def teilungslage : List Nachfolger → Bool
  | [] => false
  | [_] => false
  | [a, b] =>
    a.wer == .gesellschaft || b.wer == .gesellschaft || a.quote != b.quote
  | _ => true

/-- Zwei gleiche natürliche Erben: keine Lage des Abs 2; ungleiche Quoten, drei Erben oder eine juristische Person dabei: schon. -/
theorem teilungslage_beispiele :
    teilungslage [⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩] = false ∧ teilungslage [⟨.natuerlich, 2⟩, ⟨.natuerlich, 1⟩] = true ∧
    teilungslage [⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩] = true ∧
    teilungslage [⟨.natuerlich, 1⟩, ⟨.gesellschaft, 1⟩] = true ∧ teilungslage [⟨.gesellschaft, 1⟩, ⟨.natuerlich, 1⟩] = true ∧
    teilungslage [⟨.gesellschaft, 1⟩] = false ∧ teilungslage [⟨.natuerlich, 1⟩] = false ∧ teilungslage [] = false := by decide

/-- Was das Verlassenschaftsgericht tun muss. -/
inductive Nachlass where
  /-- Öffentliche Feilbietung durch Versteigerung. -/
  | feilbietung
  /-- Zuerst auf die Möglichkeit einer Personengesellschaft hinweisen und eine Frist setzen (RS0119045). -/
  | zuerstHinweisUndFrist
  /-- Bei einem Legat zuerst Frist zur Legatsklage (RS0135455). -/
  | zuerstFristZurLegatsklage
  /-- Kein Fall des Abs 2. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Umstände der Verlassenschaft. -/
structure Verlassenschaft where
  nachfolger : List Nachfolger
  /-- Es kommt zur Bildung einer eingetragenen Personengesellschaft, die den Mindestanteil erwirbt. -/
  personengesellschaftErwirbt : Bool
  /-- Die Wohnung ist Gegenstand eines Legats. -/
  legat : Bool
  /-- Dem Legatar ist zuvor unter Fristsetzung Gelegenheit zur Legatsklage gegeben (RS0135455). -/
  legatsklageGelegenheit : Bool
  /-- Auf die Möglichkeit der Gründung einer Gesellschaft ist hingewiesen und die Frist abgelaufen (RS0119045). -/
  hingewiesen : Bool

/-- § 12 Abs 2 mit RS0119045 und RS0135455.

    @key p12/abs2 -/
def nachTod (v : Verlassenschaft) : Nachlass :=
  if !teilungslage v.nachfolger || v.personengesellschaftErwirbt then .keine
  else if v.legat && !v.legatsklageGelegenheit then .zuerstFristZurLegatsklage
  else if !v.hingewiesen then .zuerstHinweisUndFrist
  else .feilbietung

/-- Drei Erben, keine Gesellschaft, Hinweis erfolgt: Versteigerung; ohne Hinweis zuerst dieser; bei Legat zuerst die Klagsfrist; erwirbt eine
    Gesellschaft, keine. -/
theorem nachtod_beispiele :
    nachTod ⟨[⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩], false, false, false, true⟩ = .feilbietung ∧
    nachTod ⟨[⟨.natuerlich, 2⟩, ⟨.natuerlich, 1⟩], false, false, false, false⟩ = .zuerstHinweisUndFrist ∧
    nachTod ⟨[⟨.natuerlich, 2⟩, ⟨.natuerlich, 1⟩], false, true, false, true⟩ = .zuerstFristZurLegatsklage ∧
    nachTod ⟨[⟨.natuerlich, 2⟩, ⟨.natuerlich, 1⟩], false, true, true, true⟩ = .feilbietung ∧
    nachTod ⟨[⟨.natuerlich, 2⟩, ⟨.natuerlich, 1⟩], true, false, false, true⟩ = .keine ∧
    nachTod ⟨[⟨.natuerlich, 1⟩, ⟨.natuerlich, 1⟩], false, false, false, true⟩ = .keine := by decide

/-- Stand der Frist, die das Grundbuchsgericht gesetzt hat. -/
inductive Grundbuchsfrist where
  | nochNichtGesetzt
  | laeuft
  | ungenuetztVerstrichen
  deriving DecidableEq, Repr

/-- Was das Grundbuchsgericht beim Antrag auf Einverleibung tut. -/
inductive Grundbuch12 where
  /-- § 12 Abs 3 steht der Einverleibung nicht entgegen (eine Person oder Eigentümerpartnerschaft). -/
  | nichtGeregelt
  /-- Antrag abweisen, auf die Unmöglichkeit hinweisen, angemessene Frist einräumen. -/
  | abweisenHinweisFrist
  /-- Frist läuft. -/
  | abwarten
  /-- Frist ungenützt: öffentliche Feilbietung nach Abs 2. -/
  | feilbietung
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Hat eine Personenmehrheit ohne Eigentümerpartnerschaft durch Rechtsnachfolge von Todes wegen den Anteil erworben, wird nicht
    einverleibt.

    @key p12/abs3/satz1
    @key p12/abs3/satz2
    @key p12/abs3/satz3 -/
def grundbuchAntrag (mehrheitVonTodesWegen partnerschaft : Bool) (frist : Grundbuchsfrist) : Grundbuch12 :=
  if mehrheitVonTodesWegen && !partnerschaft then
    match frist with
    | .nochNichtGesetzt => .abweisenHinweisFrist
    | .laeuft => .abwarten
    | .ungenuetztVerstrichen => .feilbietung
  else .nichtGeregelt

/-- Die drei Schritte; mit Partnerschaft oder ohne Mehrheit greift Abs 3 nicht. -/
theorem grundbuch_beispiele :
    grundbuchAntrag true false .nochNichtGesetzt = .abweisenHinweisFrist ∧ grundbuchAntrag true false .laeuft = .abwarten ∧
    grundbuchAntrag true false .ungenuetztVerstrichen = .feilbietung ∧ grundbuchAntrag true true .ungenuetztVerstrichen = .nichtGeregelt ∧
    grundbuchAntrag false false .nochNichtGesetzt = .nichtGeregelt := by decide

/-! ## § 15: Partnerschaft nach Auflösung der Ehe -/

/-- Die Arten der Auflösung der Ehe, die § 15 Abs 1 nennt. -/
inductive Eheende where
  | nichtigerklaerung | aufhebung | scheidung
  deriving DecidableEq, Repr

/-- Die Lage nach Ende der Ehe. -/
structure Ehemalige where
  /-- Art der Auflösung; `none`, wenn die Ehe nicht so aufgelöst ist. -/
  ende : Option Eheende
  /-- Die bisherigen Ehegatten einigen sich über die Aufhebung der Partnerschaft. -/
  einig : Bool
  /-- Eintritt der Rechtskraft der Auflösung. -/
  rechtskraft : Datum
  /-- Tag des Begehrens. -/
  heute : Datum
  /-- Die Aufhebung wäre zur Unzeit. -/
  zurUnzeit : Bool
  /-- Die Aufhebung wäre zum Nachteil des anderen. -/
  zumNachteil : Bool

/-- Nach Ablauf eines Jahres seit Rechtskraft: Der Tag liegt nach dem Jahrestag (Zeitablauf, ohne Verschiebung). -/
def nachEinemJahr (rechtskraft heute : Datum) : Bool := Datum.lt (Datum.plusJahre rechtskraft 1) heute

/-- § 15 Abs 1: Einigen sie sich nicht und ist das Jahr abgelaufen, fallen die Einwände der Unzeit und des Nachteils weg; sonst gilt § 830 ABGB mit
    ihnen (`ABGB.Miteigentum.aufhebung`).

    @key p15/abs1 -/
def aufhebungsbegehren (e : Ehemalige) : ABGB.Miteigentum.Aufhebung :=
  if e.ende.isSome && !e.einig && nachEinemJahr e.rechtskraft e.heute then ABGB.Miteigentum.aufhebung 1 false false
  else ABGB.Miteigentum.aufhebung 1 e.zurUnzeit e.zumNachteil

/-- Musterfall: Scheidung, rechtskräftig am 29. 2. 2028 (Jahrestag 28. 2. 2029), Aufhebung zur Unzeit. -/
def musterEhemalige : Ehemalige :=
  { ende := some .scheidung, einig := false, rechtskraft := ⟨2028, 2, 29⟩, heute := ⟨2029, 3, 1⟩, zurUnzeit := true, zumNachteil := true }

/-- Nach dem Jahr kein Einwand; am Jahrestag noch; bei Einigung oder ohne Auflösung gilt § 830 ABGB unverändert. -/
theorem aufhebungsbegehren_beispiele :
    aufhebungsbegehren musterEhemalige = .anspruch ∧
    aufhebungsbegehren { musterEhemalige with heute := ⟨2029, 2, 28⟩ } = .aufschub ∧
    aufhebungsbegehren { musterEhemalige with einig := true } = .aufschub ∧
    aufhebungsbegehren { musterEhemalige with ende := none } = .aufschub ∧
    aufhebungsbegehren { musterEhemalige with ende := some .nichtigerklaerung } = .anspruch ∧
    aufhebungsbegehren { musterEhemalige with ende := some .aufhebung } = .anspruch ∧
    aufhebungsbegehren { musterEhemalige with zurUnzeit := false, zumNachteil := false, einig := true } = .anspruch := by
  decide +kernel

/-- § 15 Abs 2: Tod eines der früheren Ehegatten bei anhängiger Aufteilung des ehelichen Vermögens, zu deren Gegenstand die Wohnung gehört: Die dort
    getroffenen Anordnungen gehen § 14 vor. Ist noch keine getroffen, ist offen (`none`); sonst gilt § 14 (`WEG.Partnerschaft.anteilKommtZu`).

    @key p15/abs2 -/
def anteilNachTod (verfahrenAnhaengig wohnungGegenstand : Bool) (anordnung : Option Partnerschaft.Wohin) (t : Partnerschaft.Todesfall) :
    Option Partnerschaft.Wohin :=
  if verfahrenAnhaengig && wohnungGegenstand then anordnung else some (Partnerschaft.anteilKommtZu t)

/-- Ist das Verfahren anhängig und die Wohnung Gegenstand, gilt die Anordnung; sonst § 14. -/
theorem anteil_nach_tod_vorrang (t : Partnerschaft.Todesfall) (w : Partnerschaft.Wohin) :
    anteilNachTod true true (some w) t = some w ∧ anteilNachTod true true none t = none ∧
    anteilNachTod true false (some w) t = some (Partnerschaft.anteilKommtZu t) ∧
    anteilNachTod false true (some w) t = some (Partnerschaft.anteilKommtZu t) := ⟨rfl, rfl, rfl, rfl⟩

end AustrianLawLean.WEG.MindestanteilBindung
