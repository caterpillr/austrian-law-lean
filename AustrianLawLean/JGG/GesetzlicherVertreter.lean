import AustrianLawLean.JGG.Verteidigung

/-!
# Rechte des gesetzlichen Vertreters (§ 38 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 38 (`NOR40261201`).

Frühere Fassungen zum Vergleich: § 38 (`NOR40093033`, bis 31. Mai 2020; `NOR40221701`, bis 17. April 2024).

Zitate:
* **§ 38 JGG 1988** (`NOR40261201`):
  * § 38 Abs 1 Satz 1: „Soweit der Beschuldigte das Recht hat, gehört zu werden oder bei Ermittlungen oder Beweisaufnahmen anwesend zu sein, steht dieses Recht auch dem gesetzlichen Vertreter eines jugendlichen Beschuldigten zu.“
  * § 38 Abs 1 Satz 2: „Gleiches gilt für das Recht auf Akteneinsicht, es sei denn, dass der gesetzliche Vertreter verdächtig ist, sich an der Straftat beteiligt zu haben.“
  * § 38 Abs 1a: „Die Belehrungen, die der Jugendliche nach § 32a erhalten hat, sind so bald wie möglich auch dem gesetzlichen Vertreter zur Kenntnis zu bringen, es sei denn, dass dies dem Kindeswohl widerspricht.“
  * § 38 Abs 2 Satz 1: „Ladungen zur Vernehmung als Beschuldigter, Mitteilungen nach den §§ 200 Abs. 4, 201 Abs. 4 und 203 Abs. 3 StPO und nach § 35 des Suchtmittelgesetzes sowie der vorläufige Rücktritt von der Verfolgung und die vorläufige Einstellung des Strafverfahrens nach den §§ 201 Abs. 1, 203 Abs. 1 StPO sowie §§ 35 und 37 des Suchtmittelgesetzes, die Anklageschrift, der Strafantrag, der Antrag auf Unterbringung und gerichtliche Entscheidungen, mit denen der Jugendliche einer strafbaren Handlung schuldig gesprochen, die Strafe bestimmt, die Haft verhängt, fortgesetzt oder aufgehoben oder eine bedingte Strafnachsicht oder bedingte Entlassung widerrufen wird, sind – sofern dies nicht dem Kindeswohl widerspricht – auch dem gesetzlichen Vertreter bekanntzumachen, wenn dessen Aufenthalt bekannt und im Inland gelegen ist.“
  * § 38 Abs 2 Satz 2: „Unter diesen Voraussetzungen ist der gesetzliche Vertreter gegebenenfalls von der Anordnung einer mündlichen Verhandlung mit dem Beifügen zu benachrichtigen, dass seine Teilnahme empfohlen werde.“
  * § 38 Abs 3 Satz 1: „Der gesetzliche Vertreter ist berechtigt, für den Jugendlichen auch gegen dessen Willen Einspruch gegen die Anklageschrift oder den Antrag auf Unterbringung zu erheben und alle Rechtsmittel und sonstigen Rechtsbehelfe zu ergreifen, die das Gesetz dem Jugendlichen gewährt.“
  * § 38 Abs 3 Satz 2: „Die Frist zur Erhebung von Rechtsmitteln und Rechtsbehelfen läuft für den gesetzlichen Vertreter von dem Tag, an dem die Frist für den Jugendlichen beginnt.“
  * § 38 Abs 3 Satz 3: „Ist dem gesetzlichen Vertreter die Entscheidung bekanntzumachen, so läuft sie von dem Tag, an dem sie ihm eröffnet wird, es sei denn, daß die Entscheidung in einer mündlichen Verhandlung ergangen ist, an welcher der gesetzliche Vertreter trotz ordnungsgemäßer Benachrichtigung nicht teilgenommen hat.“
  * § 38 Abs 4: „Ist dem Gericht bekannt, daß Pflege und Erziehung des jugendlichen Beschuldigten jemand anderem als dem gesetzlichen Vertreter zukommen, so stehen die in den Abs. 1 bis 3 angeführten Rechte auch diesem zu.“
  * § 38 Abs 5 Satz 1: „Die Rechte des gesetzlichen Vertreters mit Ausnahme des Rechtes, auf die Ergreifung von Rechtsmitteln gegen ein Urteil zu verzichten, stehen dem Verteidiger zu,“
  * § 38 Abs 5 Z 1: „solange ein gesetzlicher Vertreter der Beteiligung an der strafbaren Handlung des Jugendlichen verdächtig oder überwiesen ist oder solange kein gesetzlicher Vertreter dem Jugendlichen im Strafverfahren beistehen kann;“
  * § 38 Abs 5 Z 2: „solange trotz ordnungsgemäßer Benachrichtigung zu einer Beweisaufnahme oder Verhandlung in Anwesenheit des Beschuldigten kein gesetzlicher Vertreter erschienen ist.“
  * § 38 Abs 6 Satz 1: „Sind beide Elternteile gesetzliche Vertreter, ist aber trotz ordnungsgemäßer Benachrichtigung nur einer von ihnen zu einer Beweisaufnahme und Verhandlung erschienen, so ist anzunehmen, daß der Nichterschienene in Zukunft auf Zustellungen und Verständigungen verzichtet, es sei denn, daß sich aus seinem Verhalten offenbar etwas anderes ergibt.“
  * § 38 Abs 6 Satz 2: „Anträge, Rechtsmittel und Rechtsbehelfe kann der nach den vorstehenden Bestimmungen nicht mehr zu verständigende Elternteil nur innerhalb der Frist einbringen, die dem verständigten Elternteil offensteht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0086923**: § 38 setzt voraus, dass die beschuldigte Person im Zeitpunkt der Verfahrenshandlung jugendlich ist.
* **OGH RS0134901**: Beschlüsse über die bedingte Entlassung müssen dem gesetzlichen Vertreter nicht zugestellt werden.
* **OGH RS0087053**, **RS0120788**, **RS0109119**: betreffen frühere Fassungen des § 38 (nicht modelliert).

## Spannungen

* § 38 Abs 2 Satz 1 zählt die bekanntzumachenden Schriftstücke auf; `bekanntzumachen38` antwortet für nicht genannte mit `nein`, obwohl der Text kein »nur« sagt.

## Annahmen

* `alterBeiHandlung` in vollendeten Jahren; bei Zweifel `none` (§ 1 Abs 2 JGG).

## Nicht modelliert

* Die Fassungen vor dem 1. Juni 2020; die Zustellungsvorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38 JGG 1988, OGH RS0086923, RS0134901 | `jggVertreter_frist_anker`, `jggVertreter_verteidiger`

namespace AustrianLawLean.JGG.GesetzlicherVertreter

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/-- § 38 Abs 1 und Abs 4: Steht das Recht, gehört zu werden oder anwesend zu sein, neben dem Jugendlichen auch der Person zu (gesetzlicher Vertreter, oder wem nach Wissen des Gerichts Pflege und Erziehung zukommen)? `none`: vor dem 1. Juni 2020.
    @key p38/abs1/satz1, p38/abs4 -/
def vertreterRecht38 (alterBeiHandlung : Option Nat) (tag : Datum) (gesetzlicherVertreter gerichtKenntAnderePflegeperson : Bool) : Option Bool :=
  if !gilt .bgbl20_2020 tag then none
  else some (jugendlicherBeschuldigter alterBeiHandlung && (gesetzlicherVertreter || gerichtKenntAnderePflegeperson))

/-- § 38 Abs 1 Satz 2: Akteneinsicht, außer der Vertreter ist verdächtig, an der Tat beteiligt zu sein.
    @key p38/abs1/satz2 -/
def akteneinsicht38 (alterBeiHandlung : Option Nat) (verdaechtigDerBeteiligung : Wertung) : Wertung :=
  if jugendlicherBeschuldigter alterBeiHandlung then Wertung.nicht verdaechtigDerBeteiligung else .nein

/-- § 38 Abs 1a: Belehrungen nach § 32a sind dem gesetzlichen Vertreter so bald wie möglich zur Kenntnis zu bringen, außer das widerspricht (seit 18. April 2024) dem Kindeswohl.
    @key p38/abs1a -/
def belehrungWeitergeben38 (alterBeiHandlung : Option Nat) (tag : Datum) (widersprichtKindeswohl : Wertung) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none
  else some (if !jugendlicherBeschuldigter alterBeiHandlung then .nein
    else if gilt .bgbl34_2024 tag then Wertung.nicht widersprichtKindeswohl else .ja)

/-- Schriftstücke und Entscheidungen, um deren Bekanntmachung es geht (Abs 2). -/
inductive Schriftstueck38 where
  | ladungZurBeschuldigtenvernehmung | diversionsMitteilung | vorlaeufigerRuecktrittOderEinstellung
  | anklageschrift | strafantrag | antragAufUnterbringung
  | schuldspruch | strafbestimmung | haftVerhaengtFortgesetztAufgehoben | widerrufBedingterNachsichtOderEntlassung
  | bedingteEntlassungBewilligt | sonstiges
  deriving DecidableEq, Repr

/-- § 38 Abs 2: Ist dem gesetzlichen Vertreter bekanntzumachen (und von einer mündlichen Verhandlung zu benachrichtigen)? Die genannten Schriftstücke, wenn der Aufenthalt bekannt und im Inland liegt, und (seit 18. April 2024) nicht dem Kindeswohl widerspricht. `none`: vor dem 1. Juni 2020.
    @key p38/abs2/satz1, p38/abs2/satz2 -/
def bekanntzumachen38 (alterBeiHandlung : Option Nat) (tag : Datum) (s : Schriftstueck38) (aufenthaltBekanntImInland : Bool) (widersprichtKindeswohl : Wertung) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none
  else some (if !jugendlicherBeschuldigter alterBeiHandlung || !aufenthaltBekanntImInland then .nein
    else match s with
      | .bedingteEntlassungBewilligt | .sonstiges => .nein
      | _ => if gilt .bgbl34_2024 tag then Wertung.nicht widersprichtKindeswohl else .ja)

/-- § 38 Abs 3 Satz 1: Darf der Vertreter auch gegen den Willen des Jugendlichen Einspruch erheben und Rechtsmittel ergreifen?
    @key p38/abs3/satz1 -/
def rechtsmittelGegenWillen38 (alterBeiHandlung : Option Nat) : Bool := jugendlicherBeschuldigter alterBeiHandlung

/-- § 38 Abs 3 Satz 2 und 3: Tag, ab dem die Frist für den gesetzlichen Vertreter läuft. Ist ihm die Entscheidung bekanntzumachen, ab der Eröffnung an ihn (`none`, solange nicht eröffnet); ist sie in einer mündlichen Verhandlung ergangen, an der er trotz ordnungsgemäßer Benachrichtigung nicht teilgenommen hat, wie für den Jugendlichen.
    @key p38/abs3/satz2, p38/abs3/satz3 -/
def fristbeginnVertreter38 (beginnJugendlich : Datum) (bekanntzumachen muendlichOhneTeilnahme : Bool) (eroeffnetDemVertreter : Option Datum) : Option Datum :=
  if !bekanntzumachen || muendlichOhneTeilnahme then some beginnJugendlich else eroeffnetDemVertreter

/-- **Satz (§ 38 Abs 3):** Zwei Anker und die Ausnahme der mündlichen Verhandlung. -/
theorem jggVertreter_frist_anker :
    fristbeginnVertreter38 ⟨2026, 3, 2⟩ true false (some ⟨2026, 3, 9⟩) = some ⟨2026, 3, 9⟩ ∧
    fristbeginnVertreter38 ⟨2026, 3, 2⟩ true false none = none ∧
    fristbeginnVertreter38 ⟨2026, 3, 2⟩ true true (some ⟨2026, 3, 9⟩) = some ⟨2026, 3, 2⟩ ∧
    fristbeginnVertreter38 ⟨2026, 3, 2⟩ false false none = some ⟨2026, 3, 2⟩ := by
  decide

/-- Rechte, die nach Abs 5 auf den Verteidiger übergehen. -/
inductive Vertreterrecht38 where
  | verzichtAufRechtsmittelGegenUrteil | anderes
  deriving DecidableEq, Repr

/-- § 38 Abs 5: Stehen die Rechte des gesetzlichen Vertreters dem Verteidiger zu? Außer dem Verzicht auf Rechtsmittel gegen ein Urteil, solange ein Vertreter verdächtig oder überwiesen ist oder keiner beistehen kann (Z 1), oder trotz Benachrichtigung zu Beweisaufnahme oder Verhandlung keiner erschienen ist (Z 2).
    @key p38/abs5/satz1, p38/abs5/z1, p38/abs5/z2 -/
def verteidigerHatVertreterrecht38 (recht : Vertreterrecht38) (vertreterVerdaechtigOderUeberwiesen keinerKannBeistehen keinerErschienenTrotzBenachrichtigung : Bool) : Bool :=
  match recht with
  | .verzichtAufRechtsmittelGegenUrteil => false
  | .anderes => vertreterVerdaechtigOderUeberwiesen || keinerKannBeistehen || keinerErschienenTrotzBenachrichtigung

/-- **Satz (§ 38 Abs 5):** Der Verzicht auf Rechtsmittel geht nie über. -/
theorem jggVertreter_verteidiger (a b c : Bool) :
    verteidigerHatVertreterrecht38 .verzichtAufRechtsmittelGegenUrteil a b c = false ∧
    verteidigerHatVertreterrecht38 .anderes false false false = false := by
  exact ⟨rfl, rfl⟩

/-- § 38 Abs 6 Satz 1: Sind beide Elternteile Vertreter und erscheint trotz Benachrichtigung nur einer, ist ein Verzicht des anderen auf Zustellungen anzunehmen, außer sein Verhalten zeigt offenbar etwas anderes.
    @key p38/abs6/satz1 -/
def zustellverzichtAngenommen38 (beideElternVertreter nurEinerErschienen : Bool) (verhaltenZeigtOffenbarAnderes : Wertung) : Wertung :=
  if beideElternVertreter && nurEinerErschienen then Wertung.nicht verhaltenZeigtOffenbarAnderes else .nein

/- @nicht-modelliert p38/abs6/satz2: Der nicht mehr zu verständigende Elternteil hat keine eigene Frist; es gilt die Frist des verständigten (`fristbeginnVertreter38` für diesen). -/

/-- **Beispiele (§ 38):** -/
theorem jggVertreter_beispiele :
    akteneinsicht38 (some 16) .ja = .nein ∧ akteneinsicht38 (some 16) .nein = .ja ∧ akteneinsicht38 (some 19) .nein = .nein ∧
    belehrungWeitergeben38 (some 16) ⟨2024, 4, 17⟩ .ja = some .ja ∧ belehrungWeitergeben38 (some 16) ⟨2024, 4, 18⟩ .ja = some .nein ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .anklageschrift true .nein = some .ja ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .bedingteEntlassungBewilligt true .nein = some .nein ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .strafantrag false .nein = some .nein := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 38):** Datumsgrenze und Zusammenspiel der Voraussetzungen. -/
theorem jggVertreter_tabelle :
    vertreterRecht38 (some 16) ⟨2020, 5, 31⟩ true false = none ∧ vertreterRecht38 (some 16) ⟨2020, 6, 1⟩ true false = some true ∧
    vertreterRecht38 (some 16) ⟨2024, 1, 1⟩ false true = some true ∧ vertreterRecht38 (some 16) ⟨2024, 1, 1⟩ false false = some false ∧
    vertreterRecht38 (some 19) ⟨2024, 1, 1⟩ true true = some false ∧
    belehrungWeitergeben38 (some 19) ⟨2024, 1, 1⟩ .nein = some .nein ∧
    bekanntzumachen38 (some 16) ⟨2023, 1, 1⟩ .schuldspruch true .ja = some .ja ∧
    verteidigerHatVertreterrecht38 .anderes true false false = true ∧ verteidigerHatVertreterrecht38 .anderes false true false = true ∧
    verteidigerHatVertreterrecht38 .anderes false false true = true ∧
    zustellverzichtAngenommen38 true true .nein = .ja ∧ zustellverzichtAngenommen38 true true .ja = .nein ∧
    zustellverzichtAngenommen38 false true .nein = .nein ∧ zustellverzichtAngenommen38 true false .nein = .nein := by
  decide

end AustrianLawLean.JGG.GesetzlicherVertreter
