import AustrianLawLean.JN.Abstimmung
import AustrianLawLean.KartG.Uebergangsrecht

/-!
# Kartellgericht und Kartellobergericht: Wer entscheidet? (§§ 58 bis 63 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 58 (`NOR40065843`), § 59 (`NOR40065844`), § 60 (`NOR40236049`), § 61 (`NOR40236050`), § 62 (`NOR40065847`), § 63 (`NOR40065848`), § 74 (`NOR40146420`).

* **Kartellgericht** ist für ganz Österreich das Oberlandesgericht Wien. Darüber gibt es nur eine Instanz: den Obersten Gerichtshof als Kartellobergericht.
* **Nicht nur Richter entscheiden:** In jedem Senat sitzen auch zwei fachkundige Laienrichter, meist einer von der Arbeiterkammer und einer von der Wirtschaftskammer.
* **Vier Personen im Kartellgericht:** Steht es zwei zu zwei, gibt die Stimme der oder des Vorsitzenden den Ausschlag.
* **Allein entscheidet die oder der Vorsitzende** über Zwischenschritte. Über die Sache selbst nur, wenn eine Partei das beantragt und alle anderen zustimmen, oder wenn das Gesetz es vorsieht.

Zum Vergleich mit der Rechtslage bis 9. September 2021 dienen § 60 (`NOR40065845`) und § 61 (`NOR40065846`). Die Anlage (`NOR40207287`) nennt die landwirtschaftlichen Waren.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 58 bis 63 (Justiz, VwGH, VfGH). 16 Ok 3/10, 16 Ok 2/20k und 16 Ok 9/25x sind zu diesen Stellen im Volltext gelesen.

* **OGH RS0123890** (16 Ok 3/08): § 58 Abs 1 ist »keine Zuständigkeitsvorschrift, sondern« regelt, wie die Gerichte organisiert sind. Ob Österreich bei einem Fall mit Auslandsbezug zuständig ist, folgt daraus nicht.
* **OGH RS0123674:** Fehlt in der Entscheidung der Zusatz »als Kartellgericht«, macht das nichts, wenn der Senat richtig besetzt war und klar ist, in welcher Rolle das Gericht entschieden hat.
* **OGH 16 Ok 9/25x:** Über einen Rekurs gegen einen Hausdurchsuchungsbefehl entscheidet der Dreiersenat, weil ihn die Vorsitzende allein erlässt (§ 12 Abs 3 WettbG).
* **OGH 16 Ok 2/20k:** Auch über ein Rechtsmittel gegen eine Zwischenerledigung entscheidet der Dreiersenat.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 58 bis 82; ErläutRV 951 BlgNR XXVII. GP zu §§ 60 und 61.

## Befunde

* **Bei Dünger sitzt die Landwirtschaftskammer statt der Arbeiterkammer im Senat** (`kartg_senat_landwirtschaft`), aber nur beim Kartellgericht, nicht beim Kartellobergericht.
* **Milch und Weizen stehen nicht in der Anlage** (`kartg_anlage_waren`), obwohl sie landwirtschaftliche Waren sind. Es bleibt bei der Arbeiterkammer.
* **Beim Obersten Gerichtshof gibt es kein Unentschieden** (`kartg_oberster_gerichtshof_kein_gleichstand`): Dort ist die Zahl der Stimmen immer ungerade.

## Auslegung

* **Anlage:** Sie stammt aus dem Kartellgesetz 1988 und nennt Nummern des damaligen Zolltarifs. Wo sie nur einen Teil einer Nummer erfasst („aus 30.03 B“) oder eine Fußnote mit einer Ausnahme hat, ist das Ergebnis `offen`.
* **§ 59 Abs 3** spricht nur von Waren. Betrifft ein Kartell auch Dienstleistungen, hat es nicht »ausschließlich« Waren der Anlage zum Gegenstand. Es bleibt dann bei der Arbeiterkammer. Getrennte Verfahren schreibt Satz 2 nur für zwei Gruppen von Waren vor, nicht für Waren und Dienstleistungen.
* **§ 59 Abs 3** gilt für Kartelle. Zum Missbrauch von Marktmacht und zu Zusammenschlüssen sagt er nichts, dort bleibt es bei Abs 2.
* **§ 62 Abs 1:** Zu den anderen Parteien gehören auch die Bundeswettbewerbsbehörde und der Bundeskartellanwalt (§ 40).
* **§ 63:** Berichtet die oder der Vorsitzende selbst (das ist die Regel, § 61), ist kein eigener Berichterstatter bestellt. Dann stimmen die Laienrichter zuerst.

## Zeitlicher Bereich

* Das Gesetz gilt seit 1. Jänner 2006. Funktionen, die nach einem Tag fragen, geben davor `none`, die übrigen gelten ab diesem Tag.
* §§ 60 Abs 1 und 61 gelten in dieser Fassung seit 10. September 2021 (§ 86 Abs 11). Davor durften Kartellsachen beim Oberlandesgericht Wien nur auf zwei bis fünf Abteilungen verteilt werden, und ein Laienrichter konnte immer als Berichterstatter bestimmt werden.

## Nicht modelliert

* @nicht-modelliert p58/abs1: Es gibt ein einziges Kartellgericht; keine Bedingung.
* @nicht-modelliert p60/abs1/satz2: Die Auslastung von 50 % „soll“ nur nach Möglichkeit erreicht werden.
* @nicht-modelliert p60/abs2, p60/abs3: Aufgaben der Geschäftsverteilung ohne Bedingung.
* @nicht-modelliert p74/t1/satz1, p74/t1/satz2: Jährlicher Tätigkeitsbericht des Kartellobergerichts an den Justizminister; keine Bedingung.
* Wann der Oberste Gerichtshof in einem verstärkten Senat entscheidet (§ 8 OGHG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 63 und Anlage KartG, OGH RS0123890, RS0123674, 16 Ok 9/25x, 16 Ok 2/20k (Kartellgericht und Kartellobergericht: Besetzung, Laienrichter, landwirtschaftliche Waren, Entscheidung durch den Vorsitz, Dreiersenat, Abstimmung) | `kartg_instanzen`, `kartg_senat_besetzung`, `kartg_anlage_waren`, `kartg_anlage_vollstaendig`, `kartg_senat_landwirtschaft`, `kartg_senatsabteilungen`, `kartg_berichterstatter`, `kartg_vorsitz_allein`, `kartg_dreiersenat`, `kartg_reihenfolge`, `kartg_gleichstand`, `kartg_oberster_gerichtshof_kein_gleichstand`

namespace AustrianLawLean.KartG.Kartellgericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.JN.Besetzung (Besetzung)
open AustrianLawLean.JN.Abstimmung (Mitglied reihenfolge)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.KartG.Uebergangsrecht (abInkrafttreten novelle2021)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Gerichte und Senate (§§ 58, 59) -/

/-- Die zwei Gerichte in Kartellsachen. -/
inductive Gericht where
  /-- Oberlandesgericht Wien als Kartellgericht. -/
  | kartellgericht
  /-- Oberster Gerichtshof als Kartellobergericht. -/
  | kartellobergericht
  deriving DecidableEq, Repr

/-- § 58 Abs 2: Wohin geht ein Rekurs? Nach dem Kartellobergericht gibt es keine weitere Instanz.
    * @key p58/abs2 -/
def Gericht.rekursAn : Gericht → Option Gericht
  | .kartellgericht => some .kartellobergericht
  | .kartellobergericht => none

/-- Gegen das Kartellgericht kann man sich einmal wehren, beim Obersten Gerichtshof. Danach ist Schluss. -/
theorem kartg_instanzen : Gericht.kartellgericht.rekursAn = some .kartellobergericht ∧ Gericht.kartellobergericht.rekursAn = none := by
  decide

/-- Die Senate nach § 59 Abs 1. -/
inductive Senat where
  | kartellgericht
  /-- Einfacher Senat des Obersten Gerichtshofs. -/
  | einfach
  /-- Verstärkter Senat des Obersten Gerichtshofs. -/
  | verstaerkt
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Wie viele Richter (mit dem Vorsitz) und Laienrichter hat der Senat?
    * @key p59/abs1/satz1, p59/abs1/z1, p59/abs1/z2, p59/abs1/z3 -/
def Senat.besetzung : Senat → Besetzung
  | .kartellgericht => .senat 2 2
  | .einfach => .senat 3 2
  | .verstaerkt => .senat 7 2

/-- Im Kartellgericht entscheiden vier Personen, beim Obersten Gerichtshof fünf oder neun. Immer sind zwei Laienrichter dabei. -/
theorem kartg_senat_besetzung :
    [Senat.kartellgericht, .einfach, .verstaerkt].map (·.besetzung) = [.senat 2 2, .senat 3 2, .senat 7 2] := by
  decide

/-- Steht eine Ware mit dieser Nummer des alten Zolltarifs in der Anlage? 3102 steht für 31.02. `offen`: Die Anlage nennt nur einen Teil der Nummer oder macht in einer Fußnote eine Ausnahme.
    * @key anl1/t1 -/
def inAnlage (nummer : Nat) : Wertung :=
  if nummer ∈ [515, 1203, 2301, 2302, 2305, 2306, 2307, 3101, 3102, 3103, 3104, 3105, 3811, 4201, 4401, 4404, 8424, 8425, 8426, 8427, 8428] then .ja
  else if nummer ∈ [2303, 2304, 3003, 4403, 6909, 7323, 7331, 8201, 8202, 8209, 8213, 8406, 8417, 8418, 8421, 8422, 8701, 8702, 8714] then .offen
  else .nein

/-- Dünger (31.02), Saatgut (12.03), Sättel (42.01) und Melkmaschinen (84.26) stehen in der Anlage, von den Traktoren (87.01) nur die Radtraktoren. Milch (04.01) und Weizen (10.01) stehen nicht darin. -/
theorem kartg_anlage_waren :
    [3102, 1203, 4201, 8426].map inAnlage = [.ja, .ja, .ja, .ja] ∧ inAnlage 8701 = .offen ∧ [401, 1001].map inAnlage = [.nein, .nein] := by
  decide

/-- Alle Nummern der Anlage: 21 stehen ganz darin, 19 nur zum Teil. -/
theorem kartg_anlage_vollstaendig :
    [515, 1203, 2301, 2302, 2305, 2306, 2307, 3101, 3102, 3103, 3104, 3105, 3811, 4201, 4401, 4404, 8424, 8425, 8426, 8427, 8428].all (inAnlage · == .ja) = true ∧
    [2303, 2304, 3003, 4403, 6909, 7323, 7331, 8201, 8202, 8209, 8213, 8406, 8417, 8418, 8421, 8422, 8701, 8702, 8714].all (inAnlage · == .offen) = true := by
  decide

/-- Wer Laienrichter vorschlägt. -/
inductive Entsender where
  | arbeiterkammer
  | wirtschaftskammer
  | landwirtschaftskammern
  deriving DecidableEq, Repr

/-- § 59 Abs 2 und 3: Von wem kommen die zwei Laienrichter in einem Verfahren über ein Kartell? Eine Liste je Verfahren: `agrar`: Es betrifft Waren der Anlage. `sonstige`: Es betrifft andere Waren. Bei beiden gibt es beim Kartellgericht zwei getrennte Verfahren. `dienste`: Es betrifft auch Dienstleistungen.
    * @key p59/abs2, p59/abs3/satz1, p59/abs3/satz2 -/
def laienrichterAus (g : Gericht) (agrar sonstige dienste : Bool) : List (List Entsender) :=
  match g, agrar && (sonstige || !dienste), sonstige with
  | .kartellgericht, true, false => [[.landwirtschaftskammern, .wirtschaftskammer]]
  | .kartellgericht, true, true => [[.landwirtschaftskammern, .wirtschaftskammer], [.arbeiterkammer, .wirtschaftskammer]]
  | .kartellobergericht, true, true => [[.arbeiterkammer, .wirtschaftskammer], [.arbeiterkammer, .wirtschaftskammer]]
  | _, _, _ => [[.arbeiterkammer, .wirtschaftskammer]]

/-- Sprechen Düngerhersteller ihre Preise ab, sitzt beim Kartellgericht statt der Arbeiterkammer die Landwirtschaftskammer im Senat, beim Obersten Gerichtshof nicht. Geht es auch um andere Waren, werden daraus zwei Verfahren. Geht es um Dünger und das Ausbringen auf dem Feld, also auch um eine Dienstleistung, bleibt es bei einem Verfahren mit der Arbeiterkammer. -/
theorem kartg_senat_landwirtschaft :
    laienrichterAus .kartellgericht false true false = [[.arbeiterkammer, .wirtschaftskammer]] ∧ laienrichterAus .kartellgericht true false false = [[.landwirtschaftskammern, .wirtschaftskammer]] ∧ laienrichterAus .kartellobergericht true false false = [[.arbeiterkammer, .wirtschaftskammer]] ∧
    laienrichterAus .kartellgericht true true false = [[.landwirtschaftskammern, .wirtschaftskammer], [.arbeiterkammer, .wirtschaftskammer]] ∧ laienrichterAus .kartellobergericht true true false = [[.arbeiterkammer, .wirtschaftskammer], [.arbeiterkammer, .wirtschaftskammer]] ∧
    laienrichterAus .kartellgericht true false true = [[.arbeiterkammer, .wirtschaftskammer]] ∧ laienrichterAus .kartellgericht true true true = [[.landwirtschaftskammern, .wirtschaftskammer], [.arbeiterkammer, .wirtschaftskammer]] := by
  decide

/-! ## Geschäftsverteilung und Bericht (§§ 60, 61) -/

/-- § 60 Abs 1 Satz 1: Dürfen Kartellsachen beim Oberlandesgericht Wien auf so viele Abteilungen verteilt werden? Seit 10. September 2021 gibt es keine Obergrenze. Ob eine einzige Abteilung genügt, sagt der Text nicht ausdrücklich. `none`: vor 2006.
    * @key p60/abs1/satz1 -/
def abteilungenErlaubt (tag : KalenderTag) (abteilungen : Nat) : Option Wertung :=
  abInkrafttreten tag (if tag.val.lt novelle2021.val then .ofBool (2 ≤ abteilungen && abteilungen ≤ 5) else match abteilungen with
  | 0 => .nein
  | 1 => .offen
  | _ => .ja)

/-- Früher waren zwei bis fünf Abteilungen erlaubt, heute auch mehr. -/
theorem kartg_senatsabteilungen :
    [1, 2, 5, 6].map (abteilungenErlaubt (kt 2021 9 9)) = [some .nein, some .ja, some .ja, some .nein] ∧ [0, 1, 2, 6].map (abteilungenErlaubt (kt 2021 9 10)) = [some .nein, some .offen, some .ja, some .ja] ∧ abteilungenErlaubt (kt 2006 1 1) 5 = some .ja ∧ abteilungenErlaubt (kt 2005 12 31) 5 = none := by
  decide

/-- § 61: Darf der Vorsitzende des Kartellgerichts einen Laienrichter den Fall aufbereiten lassen (Berichterstatter)? Seit 10. September 2021 nur in Ausnahmefällen. `none`: vor 2006.
    * @key p61/t1 -/
def laieAlsBerichterstatter (tag : KalenderTag) (ausnahmefall : Wertung) : Option Ausgang :=
  abInkrafttreten tag (if tag.val.lt novelle2021.val then .besteht else match ausnahmefall with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen)

/-- Den Bericht macht heute in der Regel der Vorsitz selbst. -/
theorem kartg_berichterstatter :
    laieAlsBerichterstatter (kt 2021 9 9) .nein = some .besteht ∧ laieAlsBerichterstatter (kt 2021 9 10) .nein = some .ausgeschlossen ∧ laieAlsBerichterstatter (kt 2026 3 2) .ja = some .besteht ∧ laieAlsBerichterstatter (kt 2026 3 2) .offen = some .offen ∧ laieAlsBerichterstatter (kt 2005 12 31) .ja = none := by
  decide

/-! ## Entscheidung durch den Vorsitz (§ 62) -/

/-- Was das Kartellgericht entscheidet. -/
inductive Erledigung where
  /-- Ein Zwischenschritt, zum Beispiel ein Beschluss darüber, ob jemand am Verfahren teilnehmen und die Akten einsehen darf (16 Ok 2/20k). -/
  | zwischenerledigung
  /-- Eine Endentscheidung, die das Gesetz ausdrücklich dem Vorsitz zuweist, zum Beispiel die Gebühr (§ 54). -/
  | vomGesetzZugewiesen
  /-- Jede andere Endentscheidung. `antrag`: Eine Partei beantragt die Entscheidung durch den Vorsitz. `alleStimmenZu`: Alle anderen Parteien stimmen zu. -/
  | endentscheidung (antrag alleStimmenZu : Bool)
  deriving DecidableEq, Repr

/-- § 62 Abs 1: Entscheidet der Vorsitzende des Kartellgerichts allein oder der Senat?
    * @key p62/abs1 -/
def Erledigung.durch : Erledigung → Besetzung
  | .zwischenerledigung | .vomGesetzZugewiesen | .endentscheidung true true => .einzelrichter
  | .endentscheidung _ _ => Senat.kartellgericht.besetzung

/-- Über die Sache entscheidet der Senat, außer eine Partei will es anders und alle anderen sind einverstanden. -/
theorem kartg_vorsitz_allein :
    [Erledigung.zwischenerledigung, .vomGesetzZugewiesen, .endentscheidung true true].map (·.durch) = [.einzelrichter, .einzelrichter, .einzelrichter] ∧ [Erledigung.endentscheidung true false, .endentscheidung false true, .endentscheidung false false].map (·.durch) = [.senat 2 2, .senat 2 2, .senat 2 2] := by
  decide

/-- § 62 Abs 2: Welcher Senat des Obersten Gerichtshofs entscheidet über das Rechtsmittel? `nurGebuehrOderKosten`: Es richtet sich gegen eine Entscheidung über Gebühren oder über die Kosten. Der Dreiersenat besteht aus drei Richtern ohne Laienrichter (§ 7 OGHG).
    * @key p62/abs2 -/
def Erledigung.rechtsmittelsenat (e : Erledigung) (nurGebuehrOderKosten : Bool) : Besetzung :=
  if nurGebuehrOderKosten || e.durch = .einzelrichter then .senat 3 0 else Senat.einfach.besetzung

/-- Hat die Vorsitzende allein entschieden oder geht es nur um Gebühren oder Kosten, entscheiden beim Obersten Gerichtshof drei Richter. Sonst sind es fünf Personen. -/
theorem kartg_dreiersenat :
    Erledigung.zwischenerledigung.rechtsmittelsenat false = .senat 3 0 ∧ (Erledigung.endentscheidung true true).rechtsmittelsenat false = .senat 3 0 ∧ (Erledigung.endentscheidung false false).rechtsmittelsenat true = .senat 3 0 ∧ (Erledigung.endentscheidung false false).rechtsmittelsenat false = .senat 3 2 := by
  decide

/-! ## Abstimmung (§ 63) -/

/-- § 63 Satz 1: In welcher Reihenfolge wird abgestimmt? Wie nach § 10 Abs 2 JN (`JN.Abstimmung.reihenfolge`), aber unter den Laienrichtern stimmt der ältere zuerst. Bei Laienrichtern steht im Feld `dienstalter` das Lebensalter.
    * @key p63/t1/satz1 -/
def abstimmungsfolge (richter : List Mitglied) (alterLaien : List Nat) : List Mitglied :=
  reihenfolge (richter ++ alterLaien.map fun a => ⟨.fachkundigerLaienrichter, a⟩)

/-- Zuerst stimmt die 61-jährige Laienrichterin, dann der 48-jährige Laienrichter, dann der Richter, zuletzt die Vorsitzende. -/
theorem kartg_reihenfolge :
    abstimmungsfolge [⟨.vorsitzender, 20⟩, ⟨.richter, 12⟩] [48, 61] = [⟨.fachkundigerLaienrichter, 61⟩, ⟨.fachkundigerLaienrichter, 48⟩, ⟨.richter, 12⟩, ⟨.vorsitzender, 20⟩] := by
  decide

/-- § 63 Satz 2: Ist der Antrag angenommen? Bei Gleichstand zählt, wie der Vorsitz gestimmt hat (`vorsitzDafuer`).
    * @key p63/t1/satz2 -/
def angenommen (dafuer dagegen : Nat) (vorsitzDafuer : Bool) : Bool := dagegen < dafuer || (dafuer == dagegen && vorsitzDafuer)

/-- Bei zwei zu zwei entscheidet die Stimme der Vorsitzenden. Bei drei zu eins kann sie überstimmt werden, auch von den Laienrichtern. -/
theorem kartg_gleichstand :
    angenommen 2 2 true = true ∧ angenommen 2 2 false = false ∧ angenommen 3 1 false = true ∧ angenommen 1 3 true = false := by
  decide

/-- Beim Obersten Gerichtshof mit drei, fünf oder neun Stimmen kann es keinen Gleichstand geben. Die Stimme des Vorsitzes zählt dort nie mehr als eine andere. -/
theorem kartg_oberster_gerichtshof_kein_gleichstand (dafuer dagegen : Nat) (h : dafuer + dagegen = 3 ∨ dafuer + dagegen = 5 ∨ dafuer + dagegen = 9) :
    angenommen dafuer dagegen true = angenommen dafuer dagegen false := by
  have : dafuer ≠ dagegen := by omega
  simp [angenommen, this]

end AustrianLawLean.KartG.Kartellgericht
