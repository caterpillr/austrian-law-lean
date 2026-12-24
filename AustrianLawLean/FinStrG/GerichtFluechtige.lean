import AustrianLawLean.FinStrG.Anwendungsbereich
import AustrianLawLean.FinStrG.GerichtSicherung
import AustrianLawLean.FinStrG.Strafrahmen
import AustrianLawLean.StPO.VerfahrenGegenAbwesende
import AustrianLawLean.StPO.WiedereinsetzungVorigerStand

/-!
# Gerichtliches Finanzstrafverfahren gegen Flüchtige (§§ 231 bis 235 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 231 `NOR40093047`, § 232 `NOR40093048`, § 233 `NOR40088809`, § 235 `NOR12050406`. § 234 (öffentliche Ladung) ist aufgehoben. Früher: § 235 `NOR12043268` (bis 30. September 1989), § 233 `NOR12050404` (1989 bis 2007). Strafprozessordnung: § 364 `NOR40093419`.

* **§ 231:** „Flüchtig ist, wer sich der inländischen Gerichtsbarkeit dadurch entzieht, daß er sich im Ausland aufhält oder im Inland verbirgt. Wie ein Flüchtiger wird auch behandelt, wer sonst unauffindbar ist.“
* **§ 232:** „Flüchtigen Beschuldigten ist im Verfahren von Amts wegen ein Verteidiger zu bestellen.“
* **§ 233 Abs 1:** Bei hinreichendem Verdacht „hat das Gericht auf Antrag der Staatsanwaltschaft zur Sicherung der Geldstrafe, des Verfalls und des Wertersatzes eine Beschlagnahme […] anzuordnen, wenn zu befürchten ist, dass andernfalls die Einbringung gefährdet oder wesentlich erschwert würde“. **Abs 2:** § 207a Abs 2 bis 4 gilt sinngemäß (Geldbetrag zur Abwendung, Rang, Beschwerde).
* **§ 235:** „Die Zustellung von Gerichtsstücken an den Flüchtigen gilt als bewirkt, sobald sie seinem Verteidiger zugestellt sind.“

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (Justiz/VwGH/VfGH): § 231 (7/0/0), § 232 (1/0/0), § 233 (0/0/0), § 235 (6/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **OGH 13 Os 102/23h:** Die Zustellung an den Verteidiger genügt auch beim Abwesenheitsurteil (§ 427 Abs 1 StPO).
* **OGH 14 Os 44/03:** Ebenso bei der »Vorladung zur Hauptverhandlung«. Anders noch OGH 13 Os 80/72 zur Fassung bis 1989, die Ladungen ausnahm.
* **OGH 12 Os 16/81:** Auch gegen Flüchtige darf ohne den Angeklagten »nur unter den Voraussetzungen des § 427 StPO« verhandelt werden. Das selbständige Verfahren über den Verfall ist nicht durchführbar, wenn der Aufenthalt bekannt ist.
* **OGH 12 Os 26/67:** Auch wer im Ausland seinen ständigen Wohnsitz hat, ist flüchtig, »sofern er nur seinen Aufenthalt im Ausland dazu benützt, sich dem inländischen Gericht nicht zu stellen«.
* **OGH 12 Os 141/71:** Wer im Ausland arbeitet und Ladungen nicht folgt, ist flüchtig, auch wenn er einen Rechtsanwalt bevollmächtigt hat.
* **OGH 11 Os 155/64:** Weil es Ausnahmen zum Nachteil des Angeklagten sind, »müssen zu Vermeidung einer Benachteiligung des Angeklagten alle Vorschriften, die zur Sicherung seiner Rechte dienen, genau eingehalten werden«.
* **OGH 11 Os 9/62:** Der bestellte Verteidiger darf auch selbständig Rechtsmittel ergreifen.
* **OGH 9 Os 158/78 und 13 Os 80/82:** »Zu den Rechtsmitteln des § 364 StPO zählt auch der Einspruch gegen ein Abwesenheitsurteil.«

## Befunde

* **Für den Flüchtigen läuft die Frist, ohne dass er vom Urteil weiß** (`frist_laeuft_ab_verteidiger`): Die 14 Tage für den Einspruch gegen das Abwesenheitsurteil beginnen mit der Zustellung an den Verteidiger. Danach bleibt nur die Wiedereinsetzung nach § 364 StPO (`wiedereinsetzung_nach_versaeumtem_einspruch`): „innerhalb von vierzehn Tagen nach dem Aufhören des Hindernisses“, mit dem versäumten Einspruch zugleich.
* **Wegen eines Verbrechens wird auch gegen Flüchtige nicht in Abwesenheit verhandelt** (`verbrechen_nie_in_abwesenheit`). In Finanzstrafsachen kommt es dafür nicht nur auf die Höhe der Strafdrohung an: Verbrechen ist eine Tat nur, wenn sie mit einer „zwingend zu verhängenden Freiheitsstrafe von mehr als drei Jahren bedroht“ ist (§ 1 Abs 3, `NOR40123205`). Eine Abgabenhinterziehung mit bis zu vier Jahren ist daher keines, ein Abgabenbetrug mit bis zu fünf Jahren schon (`hinterziehung_in_abwesenheit_betrug_nicht`).
* **Die Beschlagnahme gegen Flüchtige ist Pflicht, die nach § 207a nur zulässig** (`beschlagnahme_gegen_fluechtige_beispiele`).

## Auslegung

* **Aufenthalt im Ausland** genügt nicht; er muss dazu dienen, sich dem Gericht zu entziehen. Das ist die Eingabe `entziehtSich`.
* **Flüchtiger mit gewähltem Verteidiger (§ 232):** Lesart 1: Er braucht keinen weiteren. Lesart 2: Der Wortlaut macht keine Ausnahme. `offen`.
* **Wer nicht flüchtig ist (§ 232):** Die Bestimmung sagt nichts; ob er einen Verteidiger braucht und einer beizugeben ist, richtet sich nach § 61 StPO: `offen`.
* **Sicherung einer Haftung nach § 28:** § 233 nennt sie nicht; dafür bleibt § 207a (`GerichtSicherung.sicherungZulaessig`).
* **Wiedereinsetzung für Flüchtige (§ 364 StPO):** Sie setzt „unvorhersehbare oder unabwendbare Ereignisse“ voraus und scheitert an einem „Versehen nicht bloß minderen Grades“, auch des Vertreters. Lesart 1: Wer sich dem Gericht entzieht, hat selbst verschuldet, dass er vom Urteil nichts erfährt. Lesart 2: Es kommt auf den Grund im Einzelfall an, vor allem bei Personen, die nur unauffindbar waren und nach § 231 bloß wie Flüchtige behandelt werden. Keine Entscheidung dazu gefunden (Suche in den Texten der Justiz nach Wiedereinsetzung, flüchtig und FinStrG am 24. Dezember 2026: kein Treffer).
* **Zustellung an beide:** Es zählt die frühere.

## Zeitlicher Bereich

* § 235 gilt seit 1. Oktober 1989 auch für Ladungen, § 233 mit der Beschlagnahme nach der StPO seit 2008; § 231 ist seit 1976 inhaltlich gleich. Die Funktionen sind für die Zeit seit 2008 geschrieben; für ein davor zugestelltes Urteil rechnet `einspruchBis` keine Frist (`none`).

## Nicht modelliert

* Die weiteren Gründe gegen eine Verhandlung in Abwesenheit und die Abbrechung des Verfahrens (`StPO.VerfahrenGegenAbwesende`, `StPO.AbbrechungErmittlungsverfahren`), das sichere Geleit (§ 197 Abs 4 StPO).
* Die Höhe des Geldbetrags, durch den die Beschlagnahme abgewendet wird (`GerichtSicherung.betragDeckt`, `nachErlag`).
* Ob die Wiedereinsetzung zu bewilligen ist und wer darüber entscheidet (`StPO.WiedereinsetzungVorigerStand`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 231 bis 233, 235 FinStrG (Flüchtige, Verteidiger von Amts wegen, Beschlagnahme, Zustellung an den Verteidiger), OGH 13 Os 102/23h, 14 Os 44/03, 12 Os 16/81, 12 Os 26/67 | `frist_laeuft_ab_verteidiger`, `wiedereinsetzung_nach_versaeumtem_einspruch`, `verbrechen_nie_in_abwesenheit`, `hinterziehung_in_abwesenheit_betrug_nicht`, `beschlagnahme_gegen_fluechtige_beispiele`

namespace AustrianLawLean.FinStrG.GerichtFluechtige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)

/-- Wo sich der Beschuldigte aufhält. -/
inductive Aufenthalt where
  /-- Im Ausland, Aufenthalt bekannt. -/
  | ausland
  | imInlandVerborgen
  | unauffindbar
  /-- Im Inland und erreichbar. -/
  | erreichbar
  deriving DecidableEq, Repr

/-- § 231: Ist er flüchtig oder wie ein Flüchtiger zu behandeln? `entziehtSich`: Er entzieht sich durch diesen Aufenthalt der inländischen Gerichtsbarkeit. -/
def fluechtig (a : Aufenthalt) (entziehtSich : Wertung) : Wertung :=
  match a with
  | .ausland | .imInlandVerborgen => entziehtSich
  | .unauffindbar => .ja
  | .erreichbar => .nein

/-- Beispiele zu jedem Aufenthalt. -/
theorem finstrg_fluechtig_beispiele :
    fluechtig .ausland .ja = .ja ∧ fluechtig .ausland .nein = .nein ∧ fluechtig .ausland .offen = .offen ∧ fluechtig .imInlandVerborgen .ja = .ja ∧ fluechtig .unauffindbar .nein = .ja ∧ fluechtig .erreichbar .ja = .nein := by
  decide

/-- § 232: Muss das Gericht von Amts wegen einen Verteidiger bestellen? `offen` auch, wenn er nicht flüchtig ist: Dann gilt § 61 StPO. -/
def verteidigerBestellen (fluechtig : Wertung) (hatVerteidiger : Bool) : Wertung :=
  match fluechtig, hatVerteidiger with
  | .ja, false => .ja
  | _, _ => .offen

/-- Beispiele. -/
theorem verteidiger_bestellen_beispiele : verteidigerBestellen .ja false = .ja ∧ verteidigerBestellen .ja true = .offen ∧ verteidigerBestellen .nein false = .offen ∧ verteidigerBestellen .offen false = .offen := by
  decide

/-- § 233 Abs 1: Verlangt diese Bestimmung die Beschlagnahme zu diesem Zweck? `verdacht`: hinreichender Verdacht; `gefaehrdet`: Ohne sie wäre die Einbringung voraussichtlich gefährdet oder wesentlich erschwert. -/
def beschlagnahmePflicht (z : GerichtSicherung.Zweck) (antragStaatsanwaltschaft : Bool) (fluechtig verdacht gefaehrdet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (antragStaatsanwaltschaft && decide (z ≠ .haftung))) (Wertung.und fluechtig (Wertung.und verdacht gefaehrdet))

/-- **Befund:** Beispiele zu jedem Zweck und jeder Voraussetzung. -/
theorem beschlagnahme_gegen_fluechtige_beispiele :
    let b := beschlagnahmePflicht
    b .geldstrafe true .ja .ja .ja = .ja ∧ b .verfall true .ja .ja .ja = .ja ∧ b .wertersatz true .ja .ja .ja = .ja ∧ b .haftung true .ja .ja .ja = .nein ∧ b .geldstrafe false .ja .ja .ja = .nein ∧
    b .geldstrafe true .nein .ja .ja = .nein ∧ b .geldstrafe true .ja .nein .ja = .nein ∧ b .geldstrafe true .ja .ja .nein = .nein ∧ b .geldstrafe true .ja .ja .offen = .offen := by
  decide

/-- § 235: Tag, an dem ein Gerichtsstück, das dem Beschuldigten selbst zuzustellen ist, als zugestellt gilt. `selbst`, `verteidiger`: Tag der Zustellung an ihn und an seinen Verteidiger. `none`: noch nicht. -/
def zugestelltAm (istFluechtig : Bool) (selbst verteidiger : Option Datum) : Option Datum :=
  match istFluechtig, selbst, verteidiger with
  | true, some s, some v => some (if Datum.lt v s then v else s)
  | true, none, some v => some v
  | _, s, _ => s

/-- Beispiele. -/
theorem finstrg_235_beispiele :
    let s : Datum := ⟨2026, 12, 9⟩
    let v : Datum := ⟨2026, 12, 1⟩
    zugestelltAm true none (some v) = some v ∧ zugestelltAm true (some s) (some v) = some v ∧ zugestelltAm true (some v) (some s) = some v ∧ zugestelltAm true (some s) none = some s ∧ zugestelltAm false (some s) (some v) = some s ∧ zugestelltAm false none (some v) = none := by
  decide

/-- § 427 Abs 1 StPO mit § 235 (OGH 14 Os 44/03): Darf in Abwesenheit verhandelt werden? `verbrechen`: Die Tat ist ein Verbrechen (`Anwendungsbereich.istVerbrechen`); `vernommen`: Er wurde zum Vorwurf vernommen; `ladung`: Tag, an dem ihm die Ladung als zugestellt gilt. `ausgeschlossen`: nein; `nichtGeregelt`: Diese Voraussetzungen stehen nicht entgegen. -/
def inAbwesenheit (verbrechen vernommen : Bool) (ladung : Option Datum) : ZPO.Prozessfaehigkeit.Ausgang :=
  StPO.VerfahrenGegenAbwesende.abs1Voraussetzungen (!verbrechen) vernommen ladung.isSome

/-- Beispiele zu jeder Voraussetzung. -/
theorem in_abwesenheit_beispiele :
    let d := zugestelltAm true none (some ⟨2026, 12, 1⟩)
    inAbwesenheit false true d = .nichtGeregelt ∧ inAbwesenheit true true d = .ausgeschlossen ∧ inAbwesenheit false false d = .ausgeschlossen ∧ inAbwesenheit false true (zugestelltAm false none (some ⟨2026, 12, 1⟩)) = .ausgeschlossen := by
  decide

/-- **Satz:** Wegen eines Verbrechens hilft auch die Zustellung an den Verteidiger nicht. -/
theorem verbrechen_nie_in_abwesenheit (v : Bool) (l : Option Datum) : inAbwesenheit true v l = .ausgeschlossen := by
  cases v <;> cases l <;> rfl

/-- **Befund:** Der Flüchtige wurde vernommen, die Ladung ging an den Verteidiger. Wegen Abgabenhinterziehung (bis vier Jahre, nicht zwingend) darf ohne ihn verhandelt werden, wegen Abgabenbetrugs (bis fünf Jahre, zwingend) nicht. -/
theorem hinterziehung_in_abwesenheit_betrug_nicht :
    let verbrechen := fun d : Strafrahmen.Delikt => Anwendungsbereich.istVerbrechen ⟨2026, 3, 2⟩ true (Strafrahmen.freiheitsstrafeZwingend d) ((Strafrahmen.freiheitsstrafeHoechstMonate d .gericht).getD 0)
    let d := zugestelltAm true none (some ⟨2026, 12, 1⟩)
    inAbwesenheit (verbrechen .hinterziehung) true d = .nichtGeregelt ∧ inAbwesenheit (verbrechen (.abgabenbetrug false)) true d = .ausgeschlossen := by
  decide +kernel

/-- § 427 Abs 3 StPO mit § 235: Letzter Tag für den Einspruch gegen das Abwesenheitsurteil. `none`: noch nicht oder vor 2008 zugestellt. -/
def einspruchBis (k : Fristkalender) (urteilZugestellt : Option Datum) : Option Datum :=
  urteilZugestellt.bind fun d => Geltung.nurSeit2008 d <| Datum.ofTag (StPO.VerfahrenGegenAbwesende.einspruchsfristEnde k d.toTag)

/-- **Befund:** Urteil am 1. Dezember 2026 an den Verteidiger zugestellt: Der Flüchtige kann bis 15. Dezember Einspruch erheben. Wer nicht flüchtig ist, dem läuft ohne eigene Zustellung keine Frist. -/
theorem frist_laeuft_ab_verteidiger :
    einspruchBis kalender2026 (zugestelltAm true none (some ⟨2026, 12, 1⟩)) = some ⟨2026, 12, 15⟩ ∧ einspruchBis kalender2026 (zugestelltAm false none (some ⟨2026, 12, 1⟩)) = none ∧ einspruchBis kalender2026 (some ⟨2007, 12, 31⟩) = none := by
  decide +kernel

/-- Zustellung an den Verteidiger am 11. Dezember 2026: Die 14 Tage enden am Christtag, die Frist läuft bis Montag, 28. Dezember. -/
theorem einspruch_ende_am_feiertag : einspruchBis kalender2026 (some ⟨2026, 12, 11⟩) = some ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- **Befund (§ 364 Abs 1 Z 2 StPO):** Die Einspruchsfrist ist versäumt, das Hindernis fällt am 1. oder am 11. Dezember 2026 weg: Der Antrag auf Wiedereinsetzung ist bis 15. oder 28. Dezember möglich. Ob er bei einem Flüchtigen Erfolg haben kann, steht unter „Auslegung“. -/
theorem wiedereinsetzung_nach_versaeumtem_einspruch :
    let bis := fun d : Datum => Datum.ofTag (StPO.WiedereinsetzungVorigerStand.wiedereinsetzungsfristEnde kalender2026 d.toTag)
    bis ⟨2026, 12, 1⟩ = ⟨2026, 12, 15⟩ ∧ bis ⟨2026, 12, 11⟩ = ⟨2026, 12, 28⟩ := by
  decide +kernel

end AustrianLawLean.FinStrG.GerichtFluechtige
