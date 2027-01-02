import AustrianLawLean.GehG.Kuerzungen
import AustrianLawLean.VBG.HochschulEntgelt
import AustrianLawLean.Grundlagen.Wertung

/-!
# GehG 1956 §§ 14, 15, 15a: Wiederaufnahme, Nebengebühren, Pauschalierung, Ruhen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 14 (`NOR12099085`), § 15 (`NOR40274318`), § 15a (`NOR40274349`).

Zitate:
* **§ 14 GehG** (`p14/t1/satz1`): „Wird ein Beamter des Ruhestandes wieder in den Dienststand aufgenommen und ist damit keine Beförderung verbunden, so gebührt ihm die besoldungsrechtliche Stellung, die er im Zeitpunkt seiner Versetzung in den Ruhestand innegehabt hat.“
* **§ 15 GehG** (`p15/abs1/s1`): „Anspruch auf eine Nebengebühr kann immer nur für Zeiträume bestehen, für die auch ein Anspruch auf Gehalt besteht.“
* **§ 15 GehG** (`p15/abs5/satz1`): „Ist die Beamtin oder der Beamte länger als einen Monat vom Dienst abwesend, ruht die pauschalierte Nebengebühr vom Beginn des letzten Tages dieser Frist an bis zum Ablauf des letzten Tages der Abwesenheit vom Dienst.“
* **§ 15 GehG** (`p15/abs6/satz2`): „Die Neubemessung wird im Falle der Erhöhung der pauschalierten Nebengebühr mit dem auf die Änderung folgenden Monatsersten, in allen anderen Fällen mit dem auf die Zustellung des Bescheides folgenden Monatsersten wirksam.“
* **§ 15a GehG** (`p15a/abs1/s1`): „gebühren dem Beamten abweichend vom § 15 Abs. 2 bis 5 keine pauschalierten Nebengebühren der im § 15 Abs. 1 Z 1 und 3 bis 5 angeführten Art.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §15" --gericht Vwgh --text` (347 Treffer, die ersten sieben gelesen). Andere Gerichte und Entscheidungstexte nicht abgefragt.
* **VwGH Ra 2023/12/0090 (ECLI:AT:VWGH:2025:RA2023120090.L02):** Die Suspendierung ist eine Abwesenheit im Sinne des § 15 Abs 5 und führt zum Ruhen der pauschalierten Nebengebühr. Im Modell zählt jede Abwesenheit, die keine der Ausnahmen der Z 1 bis 3 ist.
* **VwGH Ro 2019/12/0010 (ECLI:AT:VWGH:2020:RO2019120010.J01):** Maßstab der wesentlichen Änderung (§ 15 Abs 6); die Wesentlichkeit ist Eingabe.

## Annahmen

Personenkreis: Beamtinnen und Beamte des Bundes; für Vertragsbedienstete gilt § 22 VBG (`VBG.Nebengebuehren`). Beträge in Cent. Die Monatsfrist des § 15 Abs 5 endet am Tag vor dem gleich bezeichneten Tag des Folgemonats
(wie `VBG.HochschulEntgelt.ruhenszeitraum`, das wiederverwendet wird). Ausgenommene Tage werden als Zahl eingegeben.

## Nicht modelliert

@nicht-modelliert 10008163/p15/abs2/satz4: Bei Pauschalen für Mehrleistungen ist der Überstundenzuschlag-Anteil zu bestimmen; die Aufteilung bestimmt die jeweilige Verordnung, hier ohne Zahl
@nicht-modelliert 10008163/p15/abs3/s1: Schlusswort zur Aufzählung, die in pauschaleEinheit gerechnet ist
@nicht-modelliert 10008163/p15/abs8: Gleichbehandlungspflicht der Bundeskanzlerin oder des Bundeskanzlers ohne Rechtsfolge im Einzelfall
@nicht-modelliert 10008163/p15/abs5a/satz2: Anordnung der ärztlichen Untersuchung nach § 52 BDG binnen drei Arbeitstagen und dann wöchentlich; Dienstbehördenpflicht, Verstoß ohne geregelte Folge

Mutation (`tools/mutiere.py`): Nach den Beispielen zu den Nachbarfällen bleiben nur gleichwertige Mutanten; der Satz zum Ruhen hat keinen eigenen
Mutanten, weil er die Rechnung aus `VBG.HochschulEntgelt` übernimmt (dort geprüft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 15a GehG 1956, VwGH Ra 2023/12/0090 | `gehg_pauschale_ruht_erst_nach_einem_monat`

namespace AustrianLawLean.GehG.Nebengebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wiederaufnahme in den Dienststand (§ 14) -/

/-- § 14 Satz 1: Beamtinnen und Beamte des Ruhestandes, wieder aufgenommen. Ohne Beförderung: die besoldungsrechtliche Stellung (Gehaltsstufe)
    von der Versetzung in den Ruhestand; mit Beförderung sagt der Satz nichts (`none`). @key 10008163/p14/t1/satz1 -/
def stufeNachWiederaufnahme (befoerderung : Bool) (stufeBeiRuhestand : Nat) : Option Nat :=
  if befoerderung then none else some stufeBeiRuhestand

/-- § 14 Satz 2: In diesem Fall wird die vor der Versetzung in den Ruhestand in dieser Stufe verbrachte Zeit angerechnet, soweit sie nach den
    damaligen Vorschriften für die Vorrückung wirksam war (`wirksamDamals` in Monaten, höchstens die verbrachte Zeit). Mit Beförderung `none`.
    @key 10008163/p14/t1/satz2 -/
def angerechneteMonate (befoerderung : Bool) (verbracht wirksamDamals : Nat) : Option Nat :=
  if befoerderung then none else some (min verbracht wirksamDamals)

example : stufeNachWiederaufnahme false 7 = some 7 ∧ stufeNachWiederaufnahme true 7 = none ∧ angerechneteMonate false 18 12 = some 12 ∧
    angerechneteMonate false 8 12 = some 8 ∧ angerechneteMonate true 18 12 = none := by decide

/-! ## Arten der Nebengebühren (§ 15 Abs 1) -/

/-- Die Nebengebühren des § 15 Abs 1 (Z 12 und 13 sind aufgehoben). -/
inductive Art where
  | ueberstunden | verlaengerterDienstplan | sonnFeiertagsverguetung | sonnFeiertagszulage | journaldienst | bereitschaft
  | mehrleistung | belohnung | erschwernis | gefahr | aufwand | fehlgeld | volksgruppen
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Die Ziffer, unter der die Art steht. @key 10008163/p15/abs1/satz1 @key 10008163/p15/abs1/z1 @key 10008163/p15/abs1/z2
    @key 10008163/p15/abs1/z3 @key 10008163/p15/abs1/z4 @key 10008163/p15/abs1/z5 @key 10008163/p15/abs1/z6 @key 10008163/p15/abs1/z7
    @key 10008163/p15/abs1/z8 @key 10008163/p15/abs1/z9 @key 10008163/p15/abs1/z10 @key 10008163/p15/abs1/z11 @key 10008163/p15/abs1/z14 -/
def ziffer : Art → Nat
  | .ueberstunden => 1
  | .verlaengerterDienstplan => 2
  | .sonnFeiertagsverguetung | .sonnFeiertagszulage => 3
  | .journaldienst => 4
  | .bereitschaft => 5
  | .mehrleistung => 6
  | .belohnung => 7
  | .erschwernis => 8
  | .gefahr => 9
  | .aufwand => 10
  | .fehlgeld => 11
  | .volksgruppen => 14

example : [Art.ueberstunden, .verlaengerterDienstplan, .sonnFeiertagsverguetung, .sonnFeiertagszulage, .journaldienst, .bereitschaft, .mehrleistung,
    .belohnung, .erschwernis, .gefahr, .aufwand, .fehlgeld, .volksgruppen].map ziffer = [1, 2, 3, 3, 4, 5, 6, 7, 8, 9, 10, 11, 14] := by decide

/-- § 15 Abs 1 Schlussteil: Anspruch nur für Zeiträume, für die auch Gehalt gebührt; ohne Gehaltsanspruch gebührt nichts. Bei Gehaltsanspruch folgt
    allein noch kein Anspruch (`offen`). @key 10008163/p15/abs1/s1 -/
def anspruchImZeitraum (gehaltsanspruch : Bool) : Wertung := if gehaltsanspruch then .offen else .nein

example : anspruchImZeitraum false = .nein ∧ anspruchImZeitraum true = .offen := by decide

/-! ## Pauschalierung (§ 15 Abs 2 bis 4) -/

/-- § 15 Abs 2 Satz 1: Pauschalierbar sind Z 1, 4 bis 6, 8 bis 11 und die Sonn- und Feiertagsvergütung (nicht die Zulage), wenn die
    Dienstleistungen dauernd oder so regelmäßig erbracht werden, dass monatliche Durchschnitte ermittelbar sind. Die Pauschalierung „kann“
    erfolgen: erfüllt folgt nur die Zulässigkeit (`ja`), kein Anspruch. @key 10008163/p15/abs2/satz1 -/
def pauschalierbar (art : Art) (dauerndOderRegelmaessig : Wertung) : Wertung :=
  match art with
  | .ueberstunden | .sonnFeiertagsverguetung | .journaldienst | .bereitschaft | .mehrleistung | .erschwernis | .gefahr | .aufwand | .fehlgeld =>
      dauerndOderRegelmaessig
  | .verlaengerterDienstplan | .sonnFeiertagszulage | .belohnung | .volksgruppen => .nein

example : pauschalierbar .ueberstunden .ja = .ja ∧ pauschalierbar .sonnFeiertagsverguetung .ja = .ja ∧ pauschalierbar .journaldienst .nein = .nein ∧
    pauschalierbar .bereitschaft .offen = .offen ∧ pauschalierbar .mehrleistung .ja = .ja ∧ pauschalierbar .erschwernis .ja = .ja ∧
    pauschalierbar .gefahr .ja = .ja ∧ pauschalierbar .aufwand .ja = .ja ∧ pauschalierbar .fehlgeld .ja = .ja ∧
    pauschalierbar .verlaengerterDienstplan .ja = .nein ∧ pauschalierbar .sonnFeiertagszulage .ja = .nein ∧ pauschalierbar .belohnung .ja = .nein ∧
    pauschalierbar .volksgruppen .ja = .nein := by decide

/-- § 15 Abs 2 Satz 2 und Abs 2a: Zustimmung der Bundeskanzlerin oder des Bundeskanzlers zur Pauschalierung: nötig bei Z 1, 3 bis 6 und 10.
    Für die Erschwernis-, Gefahren- und Fehlgeldzulage (Z 8, 9, 11) verlangen sie §§ 19a Abs 2, 19b Abs 2 und 20a Abs 2. Nicht
    nötig nach Z 1, 3 bis 6 und 10 bei der Aufnahme in das öffentlich-rechtliche Dienstverhältnis, wenn das Pauschale am Ende des unmittelbar vorangegangenen
    Dienstverhältnisses als Vertragsbediensteter des Bundes nach § 22 Abs 1 VBG mit § 15 Abs 2 bezogen wurde (Z 1) und Voraussetzungen, Art und
    Ausmaß unverändert sind (Z 2); diese Ausnahme gilt nur „abweichend vom Abs. 2“, also nicht für Z 8, 9 und 11. @key 10008163/p15/abs2/satz2 @key 10008163/p15/abs2a/satz1 @key 10008163/p15/abs2a/z1 @key 10008163/p15/abs2a/z2 -/
def zustimmungNoetig (art : Art) (beiAufnahme vorherAlsVbBezogen unveraendert : Bool) : Bool :=
  decide (ziffer art ∈ [8, 9, 11]) ||
    (decide (ziffer art ∈ [1, 3, 4, 5, 6, 10]) && !(beiAufnahme && vorherAlsVbBezogen && unveraendert))

example : zustimmungNoetig .ueberstunden false false false = true ∧ zustimmungNoetig .verlaengerterDienstplan false false false = false ∧
    zustimmungNoetig .erschwernis false false false = true ∧ zustimmungNoetig .gefahr true true true = true ∧
    zustimmungNoetig .fehlgeld true true true = true ∧ zustimmungNoetig .aufwand true true true = false ∧ zustimmungNoetig .aufwand false false false = true ∧
    zustimmungNoetig .journaldienst true true true = false ∧ zustimmungNoetig .journaldienst true true false = true ∧
    zustimmungNoetig .journaldienst true false true = true ∧ zustimmungNoetig .journaldienst false true true = true := by decide

/-- Wie das Pauschale festzusetzen ist (§ 15 Abs 3). -/
inductive Einheit where
  /-- Hundertsatz des Gehalts samt den angeführten Zulagen. -/
  | prozentGehalt
  /-- Hundertsatz des Referenzbetrags nach § 3 Abs 4. -/
  | prozentReferenzbetrag
  /-- Eurobetrag. -/
  | euro
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Einheit des Pauschales. Überstundenvergütung und Sonn- und Feiertagsvergütung: Einzelpauschale in Prozent des Gehalts samt Zulagen,
    Gruppenpauschale in Prozent des Referenzbetrags (Z 1, 2). Z 2, 4 bis 6, 8 und 9: Prozent des Referenzbetrags (Z 3). Übrige: Eurobetrag (Z 4).
    `verlaengerterDienstplan` wird über § 16a Abs 4 miterfasst; `none` für die Sonn- und Feiertagszulage, die Belohnung
    und die Vergütung nach § 20d, die nach Abs 2 nicht pauschaliert werden. Die Gruppenpauschale für im Wesentlichen gleichartige
    Dienste ist nach Abs 2 Satz 3 zulässig (`gruppenpauschale`).
    @key 10008163/p15/abs3/satz1 @key 10008163/p15/abs3/z1 @key 10008163/p15/abs3/z2 @key 10008163/p15/abs3/z3 @key 10008163/p15/abs3/z4 @key 10008163/p15/abs2/satz3 -/
def pauschaleEinheit (art : Art) (gruppenpauschale : Bool) : Option Einheit :=
  match art with
  | .ueberstunden | .sonnFeiertagsverguetung => some (if gruppenpauschale then .prozentReferenzbetrag else .prozentGehalt)
  | .verlaengerterDienstplan | .journaldienst | .bereitschaft | .mehrleistung | .erschwernis | .gefahr => some .prozentReferenzbetrag
  | .aufwand | .fehlgeld => some .euro
  | .sonnFeiertagszulage | .belohnung | .volksgruppen => none

example : pauschaleEinheit .ueberstunden false = some .prozentGehalt ∧ pauschaleEinheit .sonnFeiertagsverguetung true = some .prozentReferenzbetrag ∧
    pauschaleEinheit .verlaengerterDienstplan false = some .prozentReferenzbetrag ∧ pauschaleEinheit .gefahr false = some .prozentReferenzbetrag ∧
    pauschaleEinheit .fehlgeld false = some .euro ∧ pauschaleEinheit .aufwand true = some .euro ∧ pauschaleEinheit .sonnFeiertagszulage true = none ∧
    pauschaleEinheit .belohnung false = none ∧ pauschaleEinheit .volksgruppen false = none := by
  decide

/-- § 15 Abs 4: Pauschalierte Nebengebühren sind mit dem Monatsbezug im Voraus auszuzahlen; der Auszahlungstag ist der des Monatsbezugs
    (`GehG.Bezuege.auszahlungMonatsbezug`). @key 10008163/p15/abs4 -/
def auszahlung (arbeitstag : Datum → Bool) (jahr monat : Nat) : Datum := GehG.Bezuege.auszahlungMonatsbezug arbeitstag jahr monat

example : auszahlung (fun _ => true) 2027 3 = ⟨2027, 3, 1⟩ := by decide +kernel

/-! ## Ruhen bei Abwesenheit (§ 15 Abs 5, 5a) -/

/-- § 15 Abs 5: Ruhen pauschalierter Nebengebühren bei mehr als einem Monat Abwesenheit: vom Beginn des letzten Tages der Monatsfrist bis zum Ende
    des letzten Abwesenheitstages (`(von, bis)`), sonst `none`. `ausgenommeneTage`: Tage eines Urlaubs mit Bezügen, einer Verhinderung durch
    Dienstunfall oder akute psychische Belastungsreaktion samt anschließender dienstfreier Tage; sie verlängern die Frist. Jede andere Abwesenheit
    (auch Suspendierung) zählt. @key 10008163/p15/abs5/satz1 @key 10008163/p15/abs5/satz2 @key 10008163/p15/abs5/z1 @key 10008163/p15/abs5/z2
    @key 10008163/p15/abs5/z3 @key 10008163/p15/abs5/s1/satz1 @key 10008163/p15/abs5/s1/satz2 -/
def ruhenszeitraum (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  VBG.HochschulEntgelt.ruhenszeitraum beginn letzterTag ausgenommeneTage

/-- Befund: Erst eine Abwesenheit, die länger als einen Monat dauert, lässt das Pauschale ruhen; der Beginn 1. März ergibt Ruhen ab 31. März, wenn die
    Abwesenheit bis 1. April oder länger dauert. -/
theorem gehg_pauschale_ruht_erst_nach_einem_monat :
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 2 = none := by decide +kernel

/-- § 15 Abs 5a Satz 1: Akute psychische Belastungsreaktion im Sinne des Abs 5 Z 3: ausgelöst durch ein außergewöhnliches Ereignis im Zuge der
    Dienstausübung, das nicht typischerweise mit ihr verbunden ist. @key 10008163/p15/abs5a/satz1 -/
def belastungsreaktion (imZugeDerDienstausuebung typischVerbunden : Bool) (aussergewoehnlich : Wertung) : Wertung :=
  if !imZugeDerDienstausuebung || typischVerbunden then .nein else aussergewoehnlich

example : belastungsreaktion true false .ja = .ja ∧ belastungsreaktion true false .offen = .offen ∧ belastungsreaktion true true .ja = .nein ∧
    belastungsreaktion false false .ja = .nein := by decide

/-! ## Neubemessung und Wiederantritt (§ 15 Abs 6 und 7) -/

/-- § 15 Abs 6: Neu zu bemessen ist nur bei wesentlicher Änderung des Bemessungssachverhalts (`wesentlich`); wirksam bei Erhöhung mit dem auf die
    Änderung folgenden Monatsersten, sonst mit dem auf die Zustellung des Bescheides folgenden Monatsersten. Ohne wesentliche Änderung oder ohne
    Zustellung im zweiten Fall `none`. @key 10008163/p15/abs6/satz1 @key 10008163/p15/abs6/satz2 -/
def neubemessungAb (wesentlich erhoehung : Bool) (aenderung : Datum) (zustellung : Option Datum) : Option Datum :=
  if !wesentlich then none
  else if erhoehung then some (GehG.Bezuege.folgemonatserster aenderung) else zustellung.map GehG.Bezuege.folgemonatserster

example : neubemessungAb true true ⟨2027, 3, 1⟩ none = some ⟨2027, 4, 1⟩ ∧
    neubemessungAb true false ⟨2027, 3, 1⟩ (some ⟨2027, 5, 31⟩) = some ⟨2027, 6, 1⟩ ∧ neubemessungAb true false ⟨2027, 3, 1⟩ none = none ∧
    neubemessungAb true true ⟨2026, 12, 15⟩ (some ⟨2027, 5, 1⟩) = some ⟨2027, 1, 1⟩ ∧ neubemessungAb false true ⟨2027, 3, 1⟩ none = none := by decide

/-- § 15 Abs 7: Anlass des Wiederantritts. -/
inductive Wiederantritt where
  | karenzurlaubOderKarenz | praesenzAusbildungsZivildienst | andere
  deriving DecidableEq, Repr

/-- § 15 Abs 7: Wer mit Anspruch auf eine durch Verordnung pauschalierte Nebengebühr nach Karenzurlaub, Karenz, Präsenz-, Ausbildungs- oder
    Zivildienst erst nach dem ersten Arbeitstag eines Monats wieder antritt, erhält sie für diesen Monat im Ausmaß des § 12c Abs 1, also um die
    entfallenen Kalendertage gekürzt (`GehG.Kuerzungen.bezugBeiEntfall`, Teiler als Eingabe). `none`, wenn Abs 7 nicht greift (keine
    Verordnungspauschale, anderer Anlass, Antritt am ersten Arbeitstag). @key 10008163/p15/abs7/satz1 @key 10008163/p15/abs7/z1
    @key 10008163/p15/abs7/z2 @key 10008163/p15/abs7/s1 -/
def nachWiederantritt (verordnungsPauschale : Bool) (anlass : Wiederantritt) (nachErstemArbeitstag : Bool)
    (pauschale entfallTage monatsTage teiler : Nat) : Option Nat :=
  if !verordnungsPauschale || anlass == .andere || !nachErstemArbeitstag then none
  else GehG.Kuerzungen.bezugBeiEntfall pauschale entfallTage monatsTage teiler

example : nachWiederantritt true .karenzurlaubOderKarenz true 30000 10 30 30 = some 20000 ∧
    nachWiederantritt true .praesenzAusbildungsZivildienst true 30000 15 30 30 = some 15000 ∧
    nachWiederantritt false .karenzurlaubOderKarenz true 30000 10 30 30 = none ∧ nachWiederantritt true .andere true 30000 10 30 30 = none ∧
    nachWiederantritt true .karenzurlaubOderKarenz false 30000 10 30 30 = none := by decide

/-! ## Teilbeschäftigung (§ 15a) -/

/-- § 15a Abs 1: Maßnahme, die Abs 1 auslöst: Herabsetzung der Wochendienstzeit nach §§ 50a, 50b, 50e, 50f oder 50g BDG oder Teilzeit nach MSchG
    oder VKG. @key 10008163/p15a/abs1/satz1 @key 10008163/p15a/abs1/z1 @key 10008163/p15a/abs1/z2 -/
def massnahme (herabsetzung50abfg teilzeitMschgVkg : Bool) : Bool := herabsetzung50abfg || teilzeitMschgVkg

/-- § 15a Abs 1 Schlussteil, Abs 2: Pauschale während einer Maßnahme. Pauschalen der Z 1 und 3 bis 5 (`mehrleistungsArt`) gebühren nicht und
    erlöschen mit dem Wirksamwerden; die sonstigen gebühren im Ausmaß nach den geänderten Verhältnissen (`neu`). Während einer
    Wiedereingliederungsteilzeit nach § 50f BDG wegen Dienstunfalls oder akuter Belastungsreaktion bleiben die sonstigen ungekürzt (`voll`). Ohne
    Maßnahme `voll`. Die Ausnahme für Journaldienste nach § 155 Abs 5a BDG ist `journaldienstPflege`.
    @key 10008163/p15a/abs1/s1 @key 10008163/p15a/abs2/satz1 @key 10008163/p15a/abs2/satz3 @key 10008163/p15a/abs2/satz4 @key 10008163/p15a/abs3 -/
def pauschaleInMassnahme (hatMassnahme : Bool) (art : Art) (journaldienstPflege wietNachUnfall : Bool) (neu voll : Nat) : Nat :=
  if !hatMassnahme then voll
  else if decide (ziffer art = 1 ∨ ziffer art = 3 ∨ ziffer art = 4 ∨ ziffer art = 5) then
    (if art == .journaldienst && journaldienstPflege then neu else 0)
  else if wietNachUnfall then voll else neu

example : pauschaleInMassnahme false .ueberstunden false false 500 1000 = 1000 ∧ pauschaleInMassnahme true .ueberstunden false false 500 1000 = 0 ∧
    pauschaleInMassnahme true .sonnFeiertagsverguetung false false 500 1000 = 0 ∧ pauschaleInMassnahme true .bereitschaft false false 500 1000 = 0 ∧
    pauschaleInMassnahme true .journaldienst false false 500 1000 = 0 ∧ pauschaleInMassnahme true .journaldienst true false 500 1000 = 500 ∧
    pauschaleInMassnahme true .ueberstunden true false 500 1000 = 0 ∧ pauschaleInMassnahme true .verlaengerterDienstplan false false 500 1000 = 500 ∧
    pauschaleInMassnahme true .gefahr false true 500 1000 = 1000 ∧ pauschaleInMassnahme true .ueberstunden false true 500 1000 = 0 := by decide

/-- § 15a Abs 2 Satz 2: Die Verringerung der sonstigen Pauschalen wirkt abweichend von § 15 Abs 6 für den Zeitraum, für den die Maßnahme gilt.
    @key 10008163/p15a/abs2/satz2 -/
def verringerungWirkt (von_ bis tag : Datum) : Bool := Datum.le von_ tag && Datum.le tag bis

example : verringerungWirkt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 3, 1⟩ = true ∧ verringerungWirkt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧
    verringerungWirkt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 2, 28⟩ = false ∧ verringerungWirkt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 9, 1⟩ = false := by decide

/-! ## Nachbarfälle -/

example : [Art.ueberstunden, .verlaengerterDienstplan, .sonnFeiertagsverguetung, .sonnFeiertagszulage, .journaldienst, .bereitschaft, .mehrleistung,
    .belohnung, .erschwernis, .gefahr, .aufwand, .fehlgeld, .volksgruppen].map (fun a => zustimmungNoetig a false false false) =
    [true, false, true, true, true, true, true, false, true, true, true, true, false] := by decide

example : massnahme false false = false ∧ massnahme true false = true ∧ massnahme false true = true ∧
    nachWiederantritt true .karenzurlaubOderKarenz true 30000 10 31 30 = some 20000 := by decide

end AustrianLawLean.GehG.Nebengebuehren
