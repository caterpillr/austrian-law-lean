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
* **Die Bank hat ein Jahr zum Weiterverkauf** (`kartg_bank_weiterverkauf`), aber nur, wenn der Erwerb ohne die Ausnahme anzumelden gewesen wäre. Kleine Erwerbe unterliegen keiner Frist (`kartg_bank_ohne_beschraenkung`). Ist der Verkauf in dieser Zeit unzumutbar, muss das Gericht die Frist verlängern. Bei Sanierung und Sicherung läuft keine feste Frist.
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

-- Modultabelle: §§ 15, 16, 19 KartG, OGH RS0128250, RS0128248 (Bekanntmachung von Auflagen, nachträgliche Maßnahmen, Erwerb von Anteilen durch Banken, Weiterverkauf, Stimmrechte) | `kartg_auflagen_bekannt`, `kartg_nachtraeglich`, `kartg_bank_ausnahme`, `kartg_bank_stimmrecht`, `kartg_bank_weiterverkauf`, `kartg_bank_ohne_beschraenkung`, `kartg_bank_freier_tag`, `kartg_bank_auftrag`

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

/-- § 19 Abs 2 Einleitungssatz: Gelten für den Erwerber die Beschränkungen des Abs 2? Nur, wenn der Erwerb nach Abs 1 ausgenommen ist und ohne die Ausnahme ein anmeldebedürftiger Zusammenschluss wäre (`sonstAnmeldebeduerftig`).
    * @key p19/abs2/satz1 -/
def Zweck.beschraenkt (z : Zweck) (kreditinstitut sonstAnmeldebeduerftig : Bool) : Bool :=
  z.ausgenommen kreditinstitut && sonstAnmeldebeduerftig

/-- § 19 Abs 2 Z 1: Darf der Erwerber dazu abstimmen? `beschraenkt`: Die Beschränkungen des Abs 2 gelten für ihn (`Zweck.beschraenkt`).
    * @key p19/abs2/z1 -/
def Stimmzweck.erlaubt (s : Stimmzweck) (beschraenkt : Bool) : Ausgang :=
  if !beschraenkt then .nichtGeregelt else match s with
  | .wettbewerbsverhalten => .ausgeschlossen
  | .werterhalt | .verkaufVorbereiten => .besteht
  | .anderer => .nichtGeregelt

/-- Die Bank darf mit ihren Stimmen verhindern, dass der Betrieb an Wert verliert, und den Verkauf vorbereiten. Die Preise des Betriebs darf sie damit nicht festlegen. -/
theorem kartg_bank_stimmrecht :
    Stimmzweck.wettbewerbsverhalten.erlaubt true = .ausgeschlossen ∧ Stimmzweck.werterhalt.erlaubt (Zweck.veraeusserung.beschraenkt true true) = .besteht ∧ Stimmzweck.verkaufVorbereiten.erlaubt true = .besteht ∧ Stimmzweck.anderer.erlaubt true = .nichtGeregelt ∧ Stimmzweck.wettbewerbsverhalten.erlaubt false = .nichtGeregelt := by
  decide

/-- § 19 Abs 2 Z 2, Abs 3 Satz 2: Darf der Erwerber am Tag `heute` die Anteile noch halten? `verlaengertBis`: Das Gericht hat die Jahresfrist bis zu diesem Tag verlängert. `zweckBeendet`: Sanierung oder Sicherung sind erledigt. `nichtGeregelt`: Die Beschränkungen des Abs 2 gelten für ihn nicht; ob der Erwerb nach §§ 7 bis 18 erlaubt ist, prüfen `KartG.Anmeldeschwellen` und `KartG.Pruefverfahren`. `none`: Der Tag liegt vor dem Erwerb.
    * @key p19/abs2/z2 -/
def Zweck.haltenErlaubt (z : Zweck) (kreditinstitut sonstAnmeldebeduerftig : Bool) (erwerb heute : KalenderTag) (verlaengertBis : Option KalenderTag) (zweckBeendet : Wertung) : Option Ausgang :=
  if heute.val.lt erwerb.val then none
  else if !z.beschraenkt kreditinstitut sonstAnmeldebeduerftig then some .nichtGeregelt
  else some (match z with
  | .veraeusserung =>
    match oder (inFristVerschiebungOffen (argKalender .offen) (erwerb.val.plusJahre 1) heute.val)
      (match verlaengertBis with
       | some b => ofBool (heute.val.le b.val)
       | none => .nein) with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  | .sanierungOderSicherung => match zweckBeendet with
    | .nein => .besteht
    | _ => .offen
  | .beteiligungsgeschaeft | .anderer => .besteht)

/-- Die Bank kauft Anteile zum Weiterverkauf am 10. März 2026, der Erwerb wäre sonst anzumelden. Am 10. März 2027 darf sie die Anteile noch halten, am 11. März nicht mehr, außer das Gericht hat die Frist verlängert. Bei einer Sanierung zählt nur, ob der Zweck erledigt ist. Eine Beteiligungsgesellschaft muss nicht verkaufen. -/
theorem kartg_bank_weiterverkauf :
    Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2027 3 10) none .nein = some .besteht ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2027 3 11) none .nein = some .ausgeschlossen ∧
    Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2027 6 30) (some (kt 2027 6 30)) .nein = some .besteht ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2027 7 1) (some (kt 2027 6 30)) .nein = some .ausgeschlossen ∧
    Zweck.sanierungOderSicherung.haltenErlaubt true true (kt 2020 3 10) (kt 2027 3 11) none .nein = some .besteht ∧ Zweck.sanierungOderSicherung.haltenErlaubt true true (kt 2020 3 10) (kt 2027 3 11) none .ja = some .offen ∧
    Zweck.beteiligungsgeschaeft.haltenErlaubt false true (kt 2020 3 10) (kt 2027 3 11) none .ja = some .besteht ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2026 3 9) none .nein = none ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 10) (kt 2026 3 10) none .nein = some .besteht := by
  decide

/-- Wäre der Erwerb auch ohne die Ausnahme nicht anzumelden, muss die Bank nach einem Jahr nicht verkaufen und das Gericht trägt ihr nichts auf. Dasselbe gilt für einen Käufer, der keine Bank ist oder einen anderen Zweck verfolgt; für ihn gelten die §§ 7 bis 18. -/
theorem kartg_bank_ohne_beschraenkung :
    Zweck.veraeusserung.haltenErlaubt true false (kt 2026 3 10) (kt 2027 3 11) none .nein = some .nichtGeregelt ∧ Zweck.veraeusserung.haltenErlaubt false true (kt 2026 3 10) (kt 2027 3 11) none .nein = some .nichtGeregelt ∧ Zweck.anderer.haltenErlaubt true true (kt 2026 3 10) (kt 2027 3 11) none .nein = some .nichtGeregelt := by
  decide

/-- Der 13. März 2027 ist ein Samstag. Endet das Jahr an diesem Tag, ist bis Montag nicht geklärt, ob ein Verkauf noch rechtzeitig ist, am Dienstag ist er zu spät. -/
theorem kartg_bank_freier_tag :
    Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 13) (kt 2027 3 13) none .nein = some .besteht ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 13) (kt 2027 3 15) none .nein = some .offen ∧ Zweck.veraeusserung.haltenErlaubt true true (kt 2026 3 13) (kt 2027 3 16) none .nein = some .ausgeschlossen := by
  decide

/-- § 19 Abs 3: Was das Gericht tun muss, wenn der Erwerber die Anteile länger hält als erlaubt oder falsch abstimmt. -/
inductive Auftrag where
  /-- Das Verhalten abstellen. -/
  | abstellen
  /-- Die Einjahresfrist verlängern, weil der Verkauf in dieser Zeit unzumutbar ist. -/
  | fristVerlaengern
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Wozu ist das Gericht verpflichtet? Nur, wenn die Beschränkungen des Abs 2 gelten (`Zweck.beschraenkt`). `verstossStimmen`: gegen Abs 2 Z 1. `verstossHalten`: Die Anteile sind entgegen Abs 2 Z 2 nicht verkauft; das betrifft nur Banken nach Abs 1 Z 1 und 2. `verkaufUnzumutbar`: innerhalb des Jahres; das zählt nur beim Erwerb zum Weiterverkauf.
    * @key p19/abs3/satz1, p19/abs3/satz2 -/
def Zweck.auftraege (z : Zweck) (kreditinstitut sonstAnmeldebeduerftig : Bool) (verstossStimmen verstossHalten verkaufUnzumutbar : Wertung) : List (Auftrag × Ausgang) :=
  let gilt := ofBool (z.beschraenkt kreditinstitut sonstAnmeldebeduerftig)
  let laenger : Wertung := if z = .veraeusserung then verkaufUnzumutbar else .nein
  let halten : Wertung := if z = .beteiligungsgeschaeft then .nein else und verstossHalten (nicht laenger)
  [(.abstellen, folgeWenn (und gilt (oder verstossStimmen halten))), (.fristVerlaengern, folgeWenn (und gilt laenger))]

/-- Hält die Bank die Anteile nach einem Jahr noch, muss das Gericht ihr den Verkauf auftragen. War der Verkauf unzumutbar, muss es stattdessen die Frist verlängern. Für den Verkauf nach einer Sanierung gibt es diese Verlängerung nicht. Verbotenes Abstimmen ist immer abzustellen, auch bei einer Beteiligungsgesellschaft. Wäre der Erwerb nicht anzumelden gewesen, trägt das Gericht nichts auf. -/
theorem kartg_bank_auftrag :
    Zweck.veraeusserung.auftraege true true .nein .ja .nein = [(.abstellen, .besteht), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.veraeusserung.auftraege true true .nein .ja .ja = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .besteht)] ∧
    Zweck.sanierungOderSicherung.auftraege true true .nein .ja .ja = [(.abstellen, .besteht), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.veraeusserung.auftraege true true .ja .nein .ja = [(.abstellen, .besteht), (.fristVerlaengern, .besteht)] ∧ Zweck.veraeusserung.auftraege true true .nein .ja .offen = [(.abstellen, .offen), (.fristVerlaengern, .offen)] ∧ Zweck.veraeusserung.auftraege true true .nein .nein .nein = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .nichtGeregelt)] ∧
    Zweck.beteiligungsgeschaeft.auftraege false true .ja .nein .nein = [(.abstellen, .besteht), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.beteiligungsgeschaeft.auftraege false true .nein .ja .nein = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .nichtGeregelt)] ∧
    Zweck.veraeusserung.auftraege true false .ja .ja .ja = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .nichtGeregelt)] ∧ Zweck.veraeusserung.auftraege false true .ja .ja .ja = [(.abstellen, .nichtGeregelt), (.fristVerlaengern, .nichtGeregelt)] := by
  decide

end AustrianLawLean.KartG.NachDemZusammenschluss
