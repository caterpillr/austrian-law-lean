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

* § 38 Abs 2 Satz 1 zählt die bekanntzumachenden Schriftstücke auf; `bekanntzumachen38` antwortet für nicht genannte mit `nein`, obwohl der Text kein ‚nur‘ sagt.

## Annahmen

* `alterBeiHandlung` in vollendeten Jahren; bei Zweifel `none` (§ 1 Abs 2 JGG). Die Funktionen antworten ab 1. Juni 2020; ist die beschuldigte Person nicht jugendlich, `nichtGeregelt` (dann gelten die allgemeinen Regeln).

## Nicht modelliert

* Die Fassungen vor dem 1. Juni 2020; die Zustellungsvorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38 JGG 1988, OGH RS0086923, RS0134901 | `jggVertreter_frist_anker`, `jggVertreter_verteidiger`

namespace AustrianLawLean.JGG.GesetzlicherVertreter

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/-- Ergebnis für jugendliche Beschuldigte am Tag der Handlung; `none` vor dem 1. Juni 2020. -/
def fuerJugendliche {α : Type} (alterBeiHandlung : Option Nat) (tag : Datum) (wert : α) : Option (Jgg α) :=
  if !gilt .bgbl20_2020 tag then none else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) wert)

/-- § 38 Abs 1 und Abs 4: Steht das Recht, gehört zu werden oder anwesend zu sein, neben dem Jugendlichen auch der Person zu (gesetzlicher Vertreter, oder wem nach Wissen des Gerichts Pflege und Erziehung zukommen)? `none`: vor dem 1. Juni 2020.
    @key p38/abs1/satz1, p38/abs4 -/
def vertreterRecht38 (alterBeiHandlung : Option Nat) (tag : Datum) (gesetzlicherVertreter gerichtKenntAnderePflegeperson : Bool) : Option (Jgg Bool) :=
  fuerJugendliche alterBeiHandlung tag (gesetzlicherVertreter || gerichtKenntAnderePflegeperson)

/-- § 38 Abs 1 Satz 2: Akteneinsicht, außer der Vertreter ist verdächtig, an der Tat beteiligt zu sein. `none`: vor dem 1. Juni 2020.
    @key p38/abs1/satz2 -/
def akteneinsicht38 (alterBeiHandlung : Option Nat) (tag : Datum) (verdaechtigDerBeteiligung : Wertung) : Option (Jgg Wertung) :=
  fuerJugendliche alterBeiHandlung tag (Wertung.nicht verdaechtigDerBeteiligung)

/-- § 38 Abs 1a: Belehrungen nach § 32a sind dem gesetzlichen Vertreter so bald wie möglich zur Kenntnis zu bringen, außer das widerspricht (seit 18. April 2024) dem Kindeswohl. `none`: vor dem 1. Juni 2020.
    @key p38/abs1a -/
def belehrungWeitergeben38 (alterBeiHandlung : Option Nat) (tag : Datum) (widersprichtKindeswohl : Wertung) : Option (Jgg Wertung) :=
  fuerJugendliche alterBeiHandlung tag (if gilt .bgbl34_2024 tag then Wertung.nicht widersprichtKindeswohl else .ja)

/-- Schriftstücke und Entscheidungen, um deren Bekanntmachung es geht (Abs 2). -/
inductive Schriftstueck38 where
  | ladungZurBeschuldigtenvernehmung | diversionsMitteilung | vorlaeufigerRuecktrittOderEinstellung
  | anklageschrift | strafantrag | antragAufUnterbringung
  | schuldspruch | strafbestimmung | haftVerhaengtFortgesetztAufgehoben | widerrufBedingterNachsichtOderEntlassung
  | bedingteEntlassungBewilligt | sonstiges
  /-- Abs 2 Satz 2: Anordnung einer mündlichen Verhandlung (Benachrichtigung mit Empfehlung zur Teilnahme). -/
  | anordnungMuendlicheVerhandlung
  deriving DecidableEq, Repr

/-- § 38 Abs 2: Ist dem gesetzlichen Vertreter bekanntzumachen oder (Satz 2, Anordnung einer mündlichen Verhandlung) er zu benachrichtigen? Die genannten Schriftstücke, wenn der Aufenthalt bekannt und im Inland liegt, und (seit 18. April 2024) nicht dem Kindeswohl widerspricht. `none`: vor dem 1. Juni 2020.
    @key p38/abs2/satz1, p38/abs2/satz2 -/
def bekanntzumachen38 (alterBeiHandlung : Option Nat) (tag : Datum) (s : Schriftstueck38) (aufenthaltBekanntImInland : Bool) (widersprichtKindeswohl : Wertung) : Option (Jgg Wertung) :=
  fuerJugendliche alterBeiHandlung tag (if !aufenthaltBekanntImInland then .nein
    else match s with
      | .bedingteEntlassungBewilligt | .sonstiges => .nein
      | _ => if gilt .bgbl34_2024 tag then Wertung.nicht widersprichtKindeswohl else .ja)

/-- § 38 Abs 3 Satz 1: Darf der Vertreter auch gegen den Willen des Jugendlichen Einspruch erheben und Rechtsmittel ergreifen? `none`: vor dem 1. Juni 2020.
    @key p38/abs3/satz1 -/
def rechtsmittelGegenWillen38 (alterBeiHandlung : Option Nat) (tag : Datum) : Option (Jgg Bool) :=
  fuerJugendliche alterBeiHandlung tag true

/-- § 38 Abs 3 Satz 2 und 3: Tag, ab dem die Frist für den gesetzlichen Vertreter läuft. Ist ihm die Entscheidung bekanntzumachen, ab der Eröffnung an ihn (innen `none`, solange nicht eröffnet); ist sie in einer mündlichen Verhandlung ergangen, an der er trotz ordnungsgemäßer Benachrichtigung nicht teilgenommen hat, wie für den Jugendlichen. `none`: vor dem 1. Juni 2020.
    @key p38/abs3/satz2, p38/abs3/satz3 -/
def fristbeginnVertreter38 (alterBeiHandlung : Option Nat) (beginnJugendlich : Datum) (bekanntzumachen muendlichOhneTeilnahme : Bool) (eroeffnetDemVertreter : Option Datum) : Option (Jgg (Option Datum)) :=
  fuerJugendliche alterBeiHandlung beginnJugendlich
    (if !bekanntzumachen || muendlichOhneTeilnahme then some beginnJugendlich else eroeffnetDemVertreter)

/-- **Satz (§ 38 Abs 3):** Zwei Anker und die Ausnahme der mündlichen Verhandlung. -/
theorem jggVertreter_frist_anker :
    fristbeginnVertreter38 (some 16) ⟨2026, 3, 2⟩ true false (some ⟨2026, 3, 9⟩) = some (.geregelt (some ⟨2026, 3, 9⟩)) ∧
    fristbeginnVertreter38 (some 16) ⟨2026, 3, 2⟩ true false none = some (.geregelt none) ∧
    fristbeginnVertreter38 (some 16) ⟨2026, 3, 2⟩ true true (some ⟨2026, 3, 9⟩) = some (.geregelt (some ⟨2026, 3, 2⟩)) ∧
    fristbeginnVertreter38 (some 16) ⟨2026, 3, 2⟩ false false none = some (.geregelt (some ⟨2026, 3, 2⟩)) ∧
    fristbeginnVertreter38 (some 19) ⟨2026, 3, 2⟩ false false none = some .nichtGeregelt ∧
    fristbeginnVertreter38 (some 16) ⟨2020, 5, 31⟩ false false none = none := by
  decide

/-- Rechte, die nach Abs 5 auf den Verteidiger übergehen. -/
inductive Vertreterrecht38 where
  | verzichtAufRechtsmittelGegenUrteil | anderes
  deriving DecidableEq, Repr

/-- § 38 Abs 5: Stehen die Rechte des gesetzlichen Vertreters dem Verteidiger zu? Außer dem Verzicht auf Rechtsmittel gegen ein Urteil, solange ein Vertreter verdächtig oder überwiesen ist oder keiner beistehen kann (Z 1), oder trotz Benachrichtigung zu Beweisaufnahme oder Verhandlung keiner erschienen ist (Z 2). `none`: vor dem 1. Juni 2020.
    @key p38/abs5/satz1, p38/abs5/z1, p38/abs5/z2 -/
def verteidigerHatVertreterrecht38 (alterBeiHandlung : Option Nat) (tag : Datum) (recht : Vertreterrecht38) (vertreterVerdaechtigOderUeberwiesen keinerKannBeistehen keinerErschienenTrotzBenachrichtigung : Bool) : Option (Jgg Bool) :=
  fuerJugendliche alterBeiHandlung tag (match recht with
    | .verzichtAufRechtsmittelGegenUrteil => false
    | .anderes => vertreterVerdaechtigOderUeberwiesen || keinerKannBeistehen || keinerErschienenTrotzBenachrichtigung)

/-- **Satz (§ 38 Abs 5):** Der Verzicht auf Rechtsmittel geht nie über. -/
theorem jggVertreter_verteidiger (a b c : Bool) :
    verteidigerHatVertreterrecht38 (some 16) ⟨2024, 1, 1⟩ .verzichtAufRechtsmittelGegenUrteil a b c = some (.geregelt false) ∧
    verteidigerHatVertreterrecht38 (some 16) ⟨2024, 1, 1⟩ .anderes false false false = some (.geregelt false) := by
  cases a <;> cases b <;> cases c <;> decide

/-- § 38 Abs 6 Satz 1: Sind beide Elternteile Vertreter und erscheint trotz Benachrichtigung nur einer, ist ein Verzicht des anderen auf Zustellungen anzunehmen, außer sein Verhalten zeigt offenbar etwas anderes. `none`: vor dem 1. Juni 2020.
    @key p38/abs6/satz1 -/
def zustellverzichtAngenommen38 (alterBeiHandlung : Option Nat) (tag : Datum) (beideElternVertreter nurEinerErschienen : Bool) (verhaltenZeigtOffenbarAnderes : Wertung) : Option (Jgg Wertung) :=
  fuerJugendliche alterBeiHandlung tag
    (if beideElternVertreter && nurEinerErschienen then Wertung.nicht verhaltenZeigtOffenbarAnderes else .nein)

/- @nicht-modelliert p38/abs6/satz2: Der nicht mehr zu verständigende Elternteil hat keine eigene Frist; es gilt die Frist des verständigten (`fristbeginnVertreter38` für diesen). -/

/-- **Beispiele (§ 38):** -/
theorem jggVertreter_beispiele :
    akteneinsicht38 (some 16) ⟨2024, 1, 1⟩ .ja = some (.geregelt .nein) ∧ akteneinsicht38 (some 16) ⟨2024, 1, 1⟩ .nein = some (.geregelt .ja) ∧
    akteneinsicht38 (some 19) ⟨2024, 1, 1⟩ .nein = some .nichtGeregelt ∧
    belehrungWeitergeben38 (some 16) ⟨2024, 4, 17⟩ .ja = some (.geregelt .ja) ∧ belehrungWeitergeben38 (some 16) ⟨2024, 4, 18⟩ .ja = some (.geregelt .nein) ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .anklageschrift true .nein = some (.geregelt .ja) ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .anordnungMuendlicheVerhandlung true .nein = some (.geregelt .ja) ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .bedingteEntlassungBewilligt true .nein = some (.geregelt .nein) ∧
    bekanntzumachen38 (some 16) ⟨2026, 1, 1⟩ .strafantrag false .nein = some (.geregelt .nein) := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 38):** Datumsgrenze und Zusammenspiel der Voraussetzungen. -/
theorem jggVertreter_tabelle :
    vertreterRecht38 (some 16) ⟨2020, 5, 31⟩ true false = none ∧ vertreterRecht38 (some 16) ⟨2020, 6, 1⟩ true false = some (.geregelt true) ∧
    vertreterRecht38 (some 16) ⟨2024, 1, 1⟩ false true = some (.geregelt true) ∧ vertreterRecht38 (some 16) ⟨2024, 1, 1⟩ false false = some (.geregelt false) ∧
    vertreterRecht38 (some 19) ⟨2024, 1, 1⟩ true true = some .nichtGeregelt ∧
    belehrungWeitergeben38 (some 19) ⟨2024, 1, 1⟩ .nein = some .nichtGeregelt ∧
    bekanntzumachen38 (some 16) ⟨2023, 1, 1⟩ .schuldspruch true .ja = some (.geregelt .ja) ∧
    rechtsmittelGegenWillen38 (some 16) ⟨2024, 1, 1⟩ = some (.geregelt true) ∧ rechtsmittelGegenWillen38 (some 19) ⟨2024, 1, 1⟩ = some .nichtGeregelt ∧
    verteidigerHatVertreterrecht38 (some 16) ⟨2024, 1, 1⟩ .anderes true false false = some (.geregelt true) ∧
    verteidigerHatVertreterrecht38 (some 16) ⟨2024, 1, 1⟩ .anderes false true false = some (.geregelt true) ∧
    verteidigerHatVertreterrecht38 (some 16) ⟨2024, 1, 1⟩ .anderes false false true = some (.geregelt true) ∧
    zustellverzichtAngenommen38 (some 16) ⟨2024, 1, 1⟩ true true .nein = some (.geregelt .ja) ∧
    zustellverzichtAngenommen38 (some 16) ⟨2024, 1, 1⟩ true true .ja = some (.geregelt .nein) ∧
    zustellverzichtAngenommen38 (some 16) ⟨2024, 1, 1⟩ false true .nein = some (.geregelt .nein) ∧
    zustellverzichtAngenommen38 (some 16) ⟨2024, 1, 1⟩ true false .nein = some (.geregelt .nein) := by
  decide

end AustrianLawLean.JGG.GesetzlicherVertreter
