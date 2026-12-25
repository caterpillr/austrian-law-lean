import AustrianLawLean.KartG.Pruefverfahren
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Nach dem Zusammenschluss: Bekanntmachung, spätere Aufträge, Anteile in der Hand von Banken (§§ 15, 16, 19 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 15 (`NOR40065800`), § 16 (`NOR40065801`), § 19 (`NOR40065804`).

* **Auch ein erlaubter Zusammenschluss kann Folgen haben.** Beruht die Erlaubnis auf falschen Angaben eines Beteiligten oder hält sich jemand nicht an eine Auflage, kann das Kartellgericht nachträglich Maßnahmen auftragen.
* **Banken** dürfen Anteile ohne Anmeldung erwerben, wenn sie diese weiterverkaufen, einen Betrieb sanieren oder eine Forderung sichern wollen. Das gilt auch für reine Beteiligungsgesellschaften.
* **Dafür gibt es Grenzen:** Sie dürfen mit den Stimmrechten nicht bestimmen, wie sich das Unternehmen im Wettbewerb verhält, und Banken müssen die Anteile wieder verkaufen.

Wann ein Zusammenschluss vorliegt, anzumelden ist und durchgeführt werden darf, rechnen `KartG.Zusammenschluss`, `KartG.Anmeldeschwellen` und `KartG.Pruefverfahren`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 15, 16 und 19 (Justiz, VwGH, VfGH): drei Treffer zu § 16, einer zu § 19, keiner zu § 15. 16 Ok 3/12 ist im Volltext gelesen.

* **OGH RS0128250** (16 Ok 3/12): Wer Maßnahmen nach § 16 Z 1 beantragt, muss konkret vorbringen, dass die Angaben falsch oder unvollständig waren. »Bloße Vermutungen in diese Richtung erfüllen die inhaltlichen Erfordernisse an einen schlüssigen Antrag nicht.«
* **OGH RS0128248** (16 Ok 3/12): Damals konnte auch ein Mitbewerber den Antrag stellen. Für Anträge ab 1. März 2013 gilt das nicht mehr, siehe `KartG.AntragUndVeroeffentlichung`.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 7 bis 19: Bei einem Verstoß gegen Auflagen stehen Maßnahmen nach § 16 und die Abstellung nach § 26 zur Wahl.

## Befunde

* **Ohne Verschulden der Beteiligten kein Auftrag wegen falscher Angaben** (`kartg_nachtraeglich`): Sie müssen die Angaben zu vertreten haben.
* **§ 16 Z 2 nennt nur Auflagen, nicht Beschränkungen** (`kartg_nachtraeglich`). Wer sich nicht an eine Beschränkung hält, verstößt aber gegen das Durchführungsverbot (§ 17 Abs 2), und das kann das Gericht nach § 26 abstellen.
* **Die Bank hat ein Jahr zum Weiterverkauf** (`kartg_bank_weiterverkauf`). Ist der Verkauf in dieser Zeit unzumutbar, muss das Gericht die Frist verlängern. Bei Sanierung und Sicherung läuft keine feste Frist.
* **Stimmen ja, aber nicht um das Geschäft zu lenken** (`kartg_bank_stimmrecht`).

## Auslegung

* **§ 16 „kann“:** `besteht` heißt, das Gericht darf Maßnahmen auftragen, wenn sie verhältnismäßig sind.
* **§ 19 Abs 2 Z 2, Frist von einem Jahr:** Endet sie an einem freien Tag, ist nicht geklärt, ob ein Verkauf am nächsten Werktag genügt. Das Modell antwortet für diese Tage `offen`.
* **§ 19 Abs 2 Z 2, Sanierung oder Sicherung:** Nach dem Ende des Zwecks ist zu verkaufen. Wie schnell, sagt der Text nicht.
* **§ 19 Abs 2 Z 1:** Für Stimmen zu anderen Zwecken, als der Text nennt, antwortet das Modell `nichtGeregelt`.

## Nicht modelliert

* Welche Maßnahmen das Gericht wählt und was unzumutbar ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 19 KartG, OGH RS0128250, RS0128248 (Bekanntmachung von Auflagen, nachträgliche Maßnahmen, Erwerb von Anteilen durch Banken, Weiterverkauf, Stimmrechte) | `kartg_auflagen_bekannt`, `kartg_nachtraeglich`, `kartg_bank_ausnahme`, `kartg_bank_stimmrecht`, `kartg_bank_weiterverkauf`, `kartg_bank_freier_tag`, `kartg_bank_auftrag`

namespace AustrianLawLean.KartG.NachDemZusammenschluss

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Bekanntmachung und nachträgliche Maßnahmen (§§ 15, 16) -/

/-- § 15: Muss die Bundeswettbewerbsbehörde den Spruch öffentlich bekanntmachen? Nur, wenn mit Beschränkungen oder Auflagen nicht untersagt wurde, und erst nach Rechtskraft.
    * @key p15 -/
def bekanntmachung (e : Pruefverfahren.Entscheidung) (rechtskraeftig : Bool) : Ausgang :=
  folgeWenn (ofBool (e = .nichtUntersagtMitAuflagen && rechtskraeftig))

/-- Eine rechtskräftige Erlaubnis mit Auflagen wird bekanntgemacht, vor der Rechtskraft noch nicht. Für eine Erlaubnis ohne Auflagen oder eine Untersagung gilt § 15 nicht. -/
theorem kartg_auflagen_bekannt :
    bekanntmachung .nichtUntersagtMitAuflagen true = .besteht ∧ bekanntmachung .nichtUntersagtMitAuflagen false = .nichtGeregelt ∧ bekanntmachung .nichtUntersagt true = .nichtGeregelt ∧ bekanntmachung .untersagung true = .nichtGeregelt := by
  decide

/-- Was nach der Durchführung herauskommt (§ 16). -/
inductive Anlass where
  /-- Z 1: Nichtuntersagung, Verzicht, Unterlassung oder Zurückziehung eines Prüfungsantrags beruht auf unrichtigen oder unvollständigen Angaben. `beruht`: das trifft zu. `zuVertreten`: ein beteiligtes Unternehmen hat die Angaben zu vertreten. -/
  | falscheAngaben (beruht zuVertreten : Wertung)
  /-- Z 2: Einer Auflage, die mit der Nichtuntersagung verbunden ist, wird zuwidergehandelt. -/
  | auflageVerletzt
  /-- Eine Beschränkung wird nicht eingehalten. § 16 nennt sie nicht. -/
  | beschraenkungVerletzt
  deriving DecidableEq, Repr

/-- § 16: Kann das Kartellgericht nachträglich eine Maßnahme auftragen, die die Wirkungen des Zusammenschlusses abschwächt oder beseitigt? `zulaessigDurchgefuehrt`: Ein anmeldebedürftiger Zusammenschluss wurde zulässig durchgeführt. `verhaeltnismaessig`: die Maßnahme. Den Antrag prüft `AntragUndVeroeffentlichung.antragsrecht`.
    * @key p16/t1, p16/z1, p16/z2 -/
def Anlass.massnahme (a : Anlass) (zulaessigDurchgefuehrt : Bool) (verhaeltnismaessig : Wertung) : Ausgang :=
  let grund : Wertung := match a with
    | .falscheAngaben beruht zuVertreten => und beruht zuVertreten
    | .auflageVerletzt => .ja
    | .beschraenkungVerletzt => .nein
  match folgeWenn (und (ofBool zulaessigDurchgefuehrt) grund), verhaeltnismaessig with
  | .nichtGeregelt, _ => .nichtGeregelt
  | _, .nein => .ausgeschlossen
  | .besteht, .offen => .offen
  | r, _ => r

/-- Der Käufer hat Umsätze verschwiegen und deshalb hat niemand eine Prüfung beantragt: Das Gericht kann Maßnahmen auftragen. Hat er den Fehler nicht zu vertreten, nicht. Hält er eine Auflage nicht ein, geht es ohne weitere Voraussetzung. Unverhältnismäßiges darf das Gericht nie auftragen. -/
theorem kartg_nachtraeglich :
    (Anlass.falscheAngaben .ja .ja).massnahme true .ja = .besteht ∧ (Anlass.falscheAngaben .ja .nein).massnahme true .ja = .nichtGeregelt ∧ (Anlass.falscheAngaben .nein .ja).massnahme true .ja = .nichtGeregelt ∧ (Anlass.falscheAngaben .offen .ja).massnahme true .ja = .offen ∧
    Anlass.auflageVerletzt.massnahme true .ja = .besteht ∧ Anlass.auflageVerletzt.massnahme true .nein = .ausgeschlossen ∧ Anlass.auflageVerletzt.massnahme true .offen = .offen ∧ Anlass.auflageVerletzt.massnahme false .ja = .nichtGeregelt ∧ Anlass.beschraenkungVerletzt.massnahme true .ja = .nichtGeregelt ∧ Anlass.beschraenkungVerletzt.massnahme true .nein = .nichtGeregelt := by
  decide

/-! ## Anteile bei Banken und Beteiligungsgesellschaften (§ 19) -/

/-- Wozu jemand Anteile an einer Gesellschaft erwirbt (§ 19 Abs 1). -/
inductive Zweck where
  /-- Z 1: um sie weiterzuverkaufen. -/
  | veraeusserung
  /-- Z 2: um eine notleidende Gesellschaft zu sanieren oder eine Forderung gegen sie zu sichern. -/
  | sanierungOderSicherung
  /-- Z 3: im Beteiligungsfonds- oder Kapitalfinanzierungsgeschäft oder durch eine Gesellschaft, die nur Beteiligungen erwirbt, verwaltet und verwertet. -/
  | beteiligungsgeschaeft
  /-- Ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Ist der Erwerb von den Regeln über Zusammenschlüsse (§§ 7 bis 18) ausgenommen? `kreditinstitut`: Der Erwerber ist ein Kreditinstitut. Das verlangen nur Z 1 und Z 2.
    * @key p19/abs1/satz1, p19/abs1/z1-3 -/
def Zweck.ausgenommen (z : Zweck) (kreditinstitut : Bool) : Bool :=
  match z with
  | .veraeusserung | .sanierungOderSicherung => kreditinstitut
  | .beteiligungsgeschaeft => true
  | .anderer => false

/-- Die Bank darf Anteile zum Weiterverkauf oder zur Sicherung ihres Kredits ohne Anmeldung erwerben, ein Industriebetrieb nicht. Eine reine Beteiligungsgesellschaft muss keine Bank sein. -/
theorem kartg_bank_ausnahme :
    Zweck.veraeusserung.ausgenommen true = true ∧ Zweck.veraeusserung.ausgenommen false = false ∧ Zweck.sanierungOderSicherung.ausgenommen true = true ∧ Zweck.sanierungOderSicherung.ausgenommen false = false ∧ Zweck.beteiligungsgeschaeft.ausgenommen false = true ∧ Zweck.anderer.ausgenommen true = false := by
  decide

/-- Wozu der Erwerber die Stimmrechte benützt (§ 19 Abs 2 Z 1). -/
inductive Stimmzweck where
  /-- Um zu bestimmen, wie sich das Unternehmen im Wettbewerb verhält. -/
  | wettbewerbsverhalten
  /-- Um den vollen Wert der Investition zu erhalten. -/
  | werterhalt
  /-- Um den Verkauf des Unternehmens, von Teilen, Vermögen oder der Anteile vorzubereiten. -/
  | verkaufVorbereiten
  /-- Zu einem anderen Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Z 1: Darf der Erwerber dazu abstimmen? `sonstAnmeldebeduerftig`: Ohne die Ausnahme wäre der Erwerb ein anmeldebedürftiger Zusammenschluss. Nur dann gelten die Beschränkungen.
    * @key p19/abs2/satz1, p19/abs2/z1 -/
def Stimmzweck.erlaubt (s : Stimmzweck) (sonstAnmeldebeduerftig : Bool) : Ausgang :=
  if !sonstAnmeldebeduerftig then .nichtGeregelt else match s with
  | .wettbewerbsverhalten => .ausgeschlossen
  | .werterhalt | .verkaufVorbereiten => .besteht
  | .anderer => .nichtGeregelt

/-- Die Bank darf mit ihren Stimmen verhindern, dass der Betrieb an Wert verliert, und den Verkauf vorbereiten. Die Preise des Betriebs darf sie damit nicht festlegen. -/
theorem kartg_bank_stimmrecht :
    Stimmzweck.wettbewerbsverhalten.erlaubt true = .ausgeschlossen ∧ Stimmzweck.werterhalt.erlaubt true = .besteht ∧ Stimmzweck.verkaufVorbereiten.erlaubt true = .besteht ∧ Stimmzweck.anderer.erlaubt true = .nichtGeregelt ∧ Stimmzweck.wettbewerbsverhalten.erlaubt false = .nichtGeregelt := by
  decide

/-- § 19 Abs 2 Z 2, Abs 3 Satz 2: Hält der Erwerber am Tag `heute` die Anteile noch zu Recht? `verlaengertBis`: Das Gericht hat die Jahresfrist bis zu diesem Tag verlängert. `zweckBeendet`: Sanierung oder Sicherung sind erledigt. `none`: Der Tag liegt vor dem Erwerb.
    * @key p19/abs2/z2 -/
def Zweck.haltenErlaubt (z : Zweck) (erwerb heute : KalenderTag) (verlaengertBis : Option KalenderTag) (zweckBeendet : Wertung) : Option Wertung :=
  if heute.val.lt erwerb.val then none else some (match z with
  | .veraeusserung =>
    oder (inFristVerschiebungOffen (argKalender .offen) (erwerb.val.plusJahre 1) heute.val)
      (match verlaengertBis with
       | some b => ofBool (heute.val.le b.val)
       | none => .nein)
  | .sanierungOderSicherung => match zweckBeendet with
    | .nein => .ja
    | _ => .offen
  | .beteiligungsgeschaeft | .anderer => .ja)

/-- Die Bank kauft Anteile zum Weiterverkauf am 10. März 2026. Am 10. März 2027 darf sie die Anteile noch halten, am 11. März nicht mehr, außer das Gericht hat die Frist verlängert. Bei einer Sanierung zählt nur, ob der Zweck erledigt ist. Eine Beteiligungsgesellschaft muss nicht verkaufen. -/
theorem kartg_bank_weiterverkauf :
    Zweck.veraeusserung.haltenErlaubt (kt 2026 3 10) (kt 2027 3 10) none .nein = some .ja ∧ Zweck.veraeusserung.haltenErlaubt (kt 2026 3 10) (kt 2027 3 11) none .nein = some .nein ∧
    Zweck.veraeusserung.haltenErlaubt (kt 2026 3 10) (kt 2027 6 30) (some (kt 2027 6 30)) .nein = some .ja ∧ Zweck.veraeusserung.haltenErlaubt (kt 2026 3 10) (kt 2027 7 1) (some (kt 2027 6 30)) .nein = some .nein ∧
    Zweck.sanierungOderSicherung.haltenErlaubt (kt 2020 3 10) (kt 2027 3 11) none .nein = some .ja ∧ Zweck.sanierungOderSicherung.haltenErlaubt (kt 2020 3 10) (kt 2027 3 11) none .ja = some .offen ∧
    Zweck.beteiligungsgeschaeft.haltenErlaubt (kt 2020 3 10) (kt 2027 3 11) none .ja = some .ja ∧ Zweck.veraeusserung.haltenErlaubt (kt 2026 3 10) (kt 2026 3 9) none .nein = none := by
  decide

/-- Der 13. März 2027 ist ein Samstag. Endet das Jahr an diesem Tag, ist bis Montag nicht geklärt, ob ein Verkauf noch rechtzeitig ist, am Dienstag ist er zu spät. -/
theorem kartg_bank_freier_tag :
    Zweck.veraeusserung.haltenErlaubt (kt 2026 3 13) (kt 2027 3 13) none .nein = some .ja ∧ Zweck.veraeusserung.haltenErlaubt (kt 2026 3 13) (kt 2027 3 15) none .nein = some .offen ∧ Zweck.veraeusserung.haltenErlaubt (kt 2026 3 13) (kt 2027 3 16) none .nein = some .nein := by
  decide

/-- § 19 Abs 3: Was das Gericht tun muss, wenn der Erwerber die Anteile länger hält als erlaubt oder falsch abstimmt. -/
inductive Auftrag where
  /-- Das Verhalten abstellen. -/
  | abstellen
  /-- Die Einjahresfrist verlängern, weil der Verkauf in dieser Zeit unzumutbar ist. -/
  | fristVerlaengern
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Wozu ist das Gericht verpflichtet? `verstossStimmen`: gegen Abs 2 Z 1. `verstossHalten`: gegen Abs 2 Z 2. `verkaufUnzumutbar`: innerhalb des Jahres; das zählt nur beim Erwerb zum Weiterverkauf.
    * @key p19/abs3/satz1, p19/abs3/satz2 -/
def Zweck.auftraege (z : Zweck) (verstossStimmen verstossHalten verkaufUnzumutbar : Wertung) : List (Auftrag × Ausgang) :=
  let laenger : Wertung := if z = .veraeusserung then verkaufUnzumutbar else .nein
  [(.abstellen, folgeWenn (oder verstossStimmen (und verstossHalten (nicht laenger)))), (.fristVerlaengern, folgeWenn laenger)]

/-- Hält die Bank die Anteile nach einem Jahr noch, muss das Gericht ihr den Verkauf auftragen. War der Verkauf unzumutbar, muss es stattdessen die Frist verlängern. Für den Verkauf nach einer Sanierung gibt es diese Verlängerung nicht. Verbotenes Abstimmen ist immer abzustellen. -/
theorem kartg_bank_auftrag :
    Zweck.veraeusserung.auftraege .nein .ja .nein = [(.abstellen, .besteht), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.veraeusserung.auftraege .nein .ja .ja = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .besteht)] ∧
    Zweck.sanierungOderSicherung.auftraege .nein .ja .ja = [(.abstellen, .besteht), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.veraeusserung.auftraege .ja .nein .ja = [(.abstellen, .besteht), (.fristVerlaengern, .besteht)] ∧ Zweck.veraeusserung.auftraege .nein .ja .offen = [(.abstellen, .offen), (.fristVerlaengern, .offen)] ∧ Zweck.veraeusserung.auftraege .nein .nein .nein = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .nichtGeregelt)] := by
  decide

end AustrianLawLean.KartG.NachDemZusammenschluss
