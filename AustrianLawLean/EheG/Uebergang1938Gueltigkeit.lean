import AustrianLawLean.EheG.Uebergang1938Trennung

/-!
# Übergang 1938: Gültigkeit alter Ehen, anhängige Verfahren und Inkrafttreten (§§ 118 bis 120, 128 bis 130 EheG)

Die Gültigkeit einer vor dem 1. August 1938 geschlossenen Ehe richtet sich nach dem alten Recht, mit drei Ausnahmen (§ 118). Heute
ist das praktisch ohne Anwendungsfall. §§ 129 und 130 regeln Inkrafttreten und Verweisungen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 118 (`NOR12024859`), § 119
(`NOR12024860`), § 120 (`NOR12024861`), § 128 (`NOR12024869`), § 129 (`NOR12024870`), § 130 (`NOR12024871`).

Zitate:
* **§ 118 Abs 1 EheG:** „Die Gültigkeit einer vor Inkrafttreten dieses Gesetzes geschlossenen Ehe bestimmt sich nach den bisherigen Gesetzen. Für die vor dem 1. Mai 1934 vor einem Priester der katholischen Kirche geschlossenen Ehen gelten ausschließlich die Vorschriften, die vor diesem Tage in Kraft standen. Sie sind auch maßgebend, wenn die Ehegatten einer vor dem staatlichen Trauungsorgan abgeschlossenen Ehe ihre Eheerklärung nach dem 30. April 1934 vor einem katholischen Priester erneuert haben.“
* **§ 118 Abs 2 EheG:** „Ist der Ungültigkeitsgrund einem der Gründe gleichartig, die nach diesem Gesetz die Aufhebung der Ehe rechtfertigen, so finden jedoch die Bestimmungen dieses Gesetzes über die Aufhebung der Ehe Anwendung. Die Frist für die Klage auf Aufhebung endet frühestens ein Jahr nach Inkrafttreten dieses Gesetzes.“
* **§ 118 Abs 3 EheG:** „Eine nach den bisherigen Gesetzen ungültige Ehe ist als von Anfang an gültig anzusehen, wenn die Ehegatten am 1. April 1938 noch als Ehegatten miteinander gelebt haben und der Grund, auf dem die Ungültigkeit beruht, nach den Vorschriften dieses Gesetzes weder zur Nichtigerklärung noch zur Aufhebung der Ehe führen könnte.“
* **§ 119 EheG:** „Wurde vor Inkrafttreten dieses Gesetzes eine Ehe für ungültig erklärt, wurden ihr die bürgerlichen Rechtswirkungen aberkannt oder wurde eine kirchliche Ungültigkeitsentscheidung für vollstreckbar erklärt, so gilt dies als Nichtigerklärung im Sinne dieses Gesetzes. § 31 ist nicht anzuwenden.“
* **§ 120 Abs 1 EheG:** „Ein anhängiges Ungültigkeitsverfahren (Verfahren zur Aberkennung der bürgerlichen Rechtswirkungen) ist als Verfahren zur Nichtigerklärung oder zur Aufhebung der Ehe nur fortzusetzen, wenn ein am Verfahren bereits Beteiligter, der nach den Vorschriften dieses Gesetzes zur Einleitung eines solchen Verfahrens befugt wäre, dies begehrt. Andernfalls ist das Verfahren einzustellen.“
* **§ 120 Abs 2 EheG:** „Eine kirchliche Ungültigkeitsentscheidung kann nicht mehr vollstreckbar erklärt werden.“
* **§ 128 EheG:** „Vorschriften des österreichischen Rechts, die Gegenstände betreffen, die in diesem Gesetz geregelt sind, verlieren mit dem Inkrafttreten dieses Gesetzes ihre Wirksamkeit.“
* **§ 129 EheG:** „Dieses Gesetz tritt am 1. August 1938 in Kraft. Die Vorschriften des § 112 Abs. 2 und 3, des § 117 Abs. 2, des § 120 Abs. 2 und des § 121 Abs. 3 treten mit dem auf die Verkündung folgenden Tage in Kraft.“
* **§ 130 EheG:** „(1) Wo auf Vorschriften verwiesen wird, die durch dieses Gesetz oder die auf Grund dieses Gesetzes ergangenen Bestimmungen aufgehoben oder geändert werden, erhält die Verweisung ihren Inhalt aus den entsprechenden neuen Vorschriften. (2) Einer Verweisung steht es gleich, wenn die Anwendbarkeit der im Abs. 1 bezeichneten Vorschriften stillschweigend vorausgesetzt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): §§ 118, 119, 120, 128, 129 und 130 je 0 Treffer. Das heißt nur, dass unter diesen
Normen nichts verzeichnet ist. VwGH und VfGH nicht abgefragt.

## Spannungen

### § 118 Abs 1 Satz 2 sagt ‚ausschließlich‘, Abs 2 und 3 gelten ‚jedoch‘

**Art:** Ergänzung
**Wortlaut:** § 118 Abs 1 Satz 2: „gelten ausschließlich die Vorschriften, die vor diesem Tage in Kraft standen“; Abs 2 und 3 ordnen Ausnahmen von den bisherigen Gesetzen an.
**Rechtsprechung:** keine verzeichnet.
**Modell:** Ob Abs 2 und 3 auch für die katholischen Ehen vor dem 1. Mai 1934 gelten, ist `offen`.

**Wortlautfragen:**
* § 129 nennt zwei Tage: den 1. August 1938 und, für vier Stellen, den Tag nach der Verkündung. Der Verkündungstag steht nicht im Text der Bestimmung; er ist Eingabe.

## Annahmen

* ‚Vor Inkrafttreten dieses Gesetzes‘ ist vor dem 1. August 1938.
* Ob eine Ehe nach dem alten Recht ungültig ist, ist Eingabe; dieses Recht ist nicht gelesen.

## Nicht modelliert

Siehe die Stellen an den Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118 bis 120, 128 bis 130 EheG (Gültigkeit alter Ehen, alte Nichtigerklärungen, Inkrafttreten) | `ehegAlteEheGueltigkeit`, `ehegAlteEntscheidungGilt`, `ehegZweiInkrafttretenstage`

namespace AustrianLawLean.EheG.Uebergang1938Gueltigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.Uebergang1938Trennung (inkraft fruehestensBis Erledigung)

/-- Welches Recht für die Gültigkeit einer alten Ehe maßgebend ist. -/
inductive Recht118 where
  /-- Die bisherigen Gesetze. -/
  | bisherigeGesetze
  /-- Ausschließlich die vor dem 1. Mai 1934 geltenden Vorschriften. -/
  | vorschriftenVor1934
  /-- Die Ehe ist nicht vor dem Inkrafttreten geschlossen: § 118 gilt nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 118 Abs 1: `vorPriester`: die Ehe wurde vor einem katholischen Priester geschlossen; `erneuert`: eine vor dem staatlichen
    Organ geschlossene Ehe wurde nach dem 30. April 1934 vor einem katholischen Priester erneuert.
    * @key 10001871/p118/abs1 -/
def massgeblich118 (geschlossen : Datum) (vorPriester erneuert : Bool) : Recht118 :=
  if !Datum.lt geschlossen inkraft then .nichtErfasst
  else if (vorPriester && Datum.lt geschlossen ⟨1934, 5, 1⟩) || erneuert then .vorschriftenVor1934
  else .bisherigeGesetze

/-- Wie die Ehe nach § 118 zu behandeln ist. -/
inductive Folge118 where
  /-- Nach dem maßgebenden alten Recht gültig. -/
  | gueltig
  /-- Als von Anfang an gültig anzusehen (Abs 3). -/
  | vonAnfangAnGueltig
  /-- Die Aufhebungsregeln dieses Gesetzes gelten (Abs 2). -/
  | aufhebungNachEheG
  /-- Ungültig nach dem alten Recht. -/
  | ungueltig
  /-- Nicht entschieden. -/
  | offen
  /-- § 118 gilt nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 118 Abs 2 und 3. `ungueltig`: nach dem maßgebenden alten Recht; `gleichartig`: der Grund ist einem Aufhebungsgrund dieses
    Gesetzes gleichartig; `zusammen`: die Ehegatten lebten am 1. April 1938 noch als Ehegatten miteinander; `fuehrtWeiterhin`:
    der Grund könnte nach diesem Gesetz zur Nichtigerklärung oder Aufhebung führen. Für die Ehen nach den Vorschriften von 1934
    ist der Vorrang der Abs 2 und 3 nicht entschieden (Spannung).
    * @key 10001871/p118/abs2/satz1
    * @key 10001871/p118/abs3 -/
def folge118 (r : Recht118) (ungueltig : Bool) (gleichartig : Wertung) (zusammen : Bool) (fuehrtWeiterhin : Wertung) : Folge118 :=
  if r = .nichtErfasst then .nichtErfasst
  else if !ungueltig then .gueltig
  else
    let heilt : Wertung := if zusammen then fuehrtWeiterhin.nicht else .nein
    let sicher (f : Folge118) : Folge118 := if r = .vorschriftenVor1934 then .offen else f
    match heilt with
    | .ja => sicher .vonAnfangAnGueltig
    | .offen => .offen
    | .nein => match gleichartig with
      | .ja => sicher .aufhebungNachEheG
      | .nein => .ungueltig
      | .offen => .offen

/-- § 118 Abs 2 Satz 2: Die Frist der Aufhebungsklage endet frühestens ein Jahr nach dem Inkrafttreten.
    * @key 10001871/p118/abs2/satz2 -/
def endeAufhebung118 (ende : Datum) : Datum := fruehestensBis ende (inkraft.plusJahre 1)

/-- Die alten Entscheidungen, die § 119 nennt. -/
inductive AlteUngueltigkeit where
  /-- Die Ehe wurde für ungültig erklärt. -/
  | ungueltigErklaert
  /-- Die bürgerlichen Rechtswirkungen wurden aberkannt. -/
  | rechtswirkungenAberkannt
  /-- Eine kirchliche Ungültigkeitsentscheidung wurde für vollstreckbar erklärt. -/
  | kirchlichVollstreckbar
  /-- Eine andere Entscheidung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Rechtsfolge des § 119. -/
structure Folge119 where
  /-- Gilt als Nichtigerklärung im Sinne des Gesetzes. -/
  giltAlsNichtigerklaerung : Bool
  /-- § 31 ist anzuwenden. -/
  p31Anwendbar : Bool
  deriving DecidableEq, Repr

/-- § 119: Eine vor dem 1. August 1938 ergangene Entscheidung dieser Art gilt als Nichtigerklärung, ohne die Folgen des § 31
    (`Nichtigkeitsklage.vermoegensfolge`). `none`: eine andere Entscheidung oder
    nicht vor dem Inkrafttreten ergangen.
    * @key 10001871/p119/t1/satz1
    * @key 10001871/p119/t1/satz2 -/
def alteEntscheidung119 (art : AlteUngueltigkeit) (tag : Datum) : Option Folge119 :=
  if art ≠ .sonstige ∧ Datum.lt tag inkraft then some ⟨true, false⟩ else none

/-- § 120 Abs 1: Wird ein anhängiges Ungültigkeitsverfahren fortgesetzt? Nur auf Begehren eines bereits Beteiligten, der nach
    dem Gesetz klagebefugt wäre.
    * @key 10001871/p120/abs1/satz1
    * @key 10001871/p120/abs1/satz2 -/
def anhaengig120 (befugterBeteiligterBegehrt : Bool) : Erledigung :=
  if befugterBeteiligterBegehrt then .fortsetzen else .einstellen

/-- Die Stellen, die § 129 verschieden in Kraft setzt. -/
inductive Stelle129 where
  /-- Alle übrigen Bestimmungen. -/
  | allgemein
  /-- § 112 Abs 2 und 3, § 117 Abs 2, § 120 Abs 2, § 121 Abs 3. -/
  | amTagNachVerkuendung
  deriving DecidableEq, Repr

/-- § 129: Ist die Bestimmung am Tag `tag` in Kraft? `verkuendung`: Tag der Verkündung. ‚In Kraft‘ sagt nicht, auf welche
    Sachverhalte sie anzuwenden ist.
    * @key 10001871/p129/t1/satz1
    * @key 10001871/p129/t1/satz2 -/
def inKraft129 (s : Stelle129) (verkuendung tag : Datum) : Bool :=
  match s with
  | .allgemein => Datum.le inkraft tag
  | .amTagNachVerkuendung => Datum.lt verkuendung tag

/-- § 120 Abs 2: Kann eine kirchliche Ungültigkeitsentscheidung noch für vollstreckbar erklärt werden? Ab dem Inkrafttreten der
    Stelle nicht mehr; vorher sagt sie nichts.
    * @key 10001871/p120/abs2
    * @nicht-modelliert 10001871/p128/t1: Derogation älterer Vorschriften ohne benannte Norm.
    * @nicht-modelliert 10001871/p130/abs1: Regel zur Auslegung von Verweisungen; welche neue Vorschrift ‚entspricht‘, ist Auslegung.
    * @nicht-modelliert 10001871/p130/abs2: Dasselbe für stillschweigend vorausgesetzte Vorschriften. -/
def kirchlichErklaerbar (verkuendung tag : Datum) : Option Bool :=
  if inKraft129 .amTagNachVerkuendung verkuendung tag then some false else none

/-! ## Sätze -/

/-- § 118: Die Ehe vor 1938 folgt dem alten Recht; katholische Ehen vor Mai 1934 den Vorschriften von damals; wer am 1. April
    1938 noch zusammenlebte, hat bei einem heute unerheblichen Grund eine von Anfang an gültige Ehe. -/
theorem ehegAlteEheGueltigkeit :
    massgeblich118 ⟨1938, 7, 31⟩ false false = .bisherigeGesetze ∧ massgeblich118 ⟨1938, 8, 1⟩ true true = .nichtErfasst ∧
    massgeblich118 ⟨1934, 4, 30⟩ true false = .vorschriftenVor1934 ∧ massgeblich118 ⟨1934, 5, 1⟩ true false = .bisherigeGesetze ∧
    massgeblich118 ⟨1936, 1, 1⟩ false true = .vorschriftenVor1934 ∧
    folge118 .nichtErfasst true .ja true .nein = .nichtErfasst ∧ folge118 .bisherigeGesetze false .ja true .nein = .gueltig ∧
    folge118 .bisherigeGesetze true .nein true .nein = .vonAnfangAnGueltig ∧
    folge118 .bisherigeGesetze true .ja false .nein = .aufhebungNachEheG ∧
    folge118 .bisherigeGesetze true .nein false .nein = .ungueltig ∧ folge118 .bisherigeGesetze true .nein true .ja = .ungueltig ∧
    folge118 .bisherigeGesetze true .ja true .offen = .offen ∧ folge118 .bisherigeGesetze true .offen false .nein = .offen ∧
    folge118 .vorschriftenVor1934 true .nein true .nein = .offen ∧ folge118 .vorschriftenVor1934 true .ja false .nein = .offen ∧
    folge118 .vorschriftenVor1934 true .nein false .nein = .ungueltig := by decide

/-- § 118 Abs 2 Satz 2: Ein früheres Ende rückt auf den 1. August 1939, ein späteres bleibt. -/
theorem ehegAufhebungsfristNach118 :
    endeAufhebung118 ⟨1938, 9, 1⟩ = ⟨1939, 8, 1⟩ ∧ endeAufhebung118 ⟨1939, 8, 2⟩ = ⟨1939, 8, 2⟩ := by decide

/-- § 119: Nur Entscheidungen vor dem 1. August 1938 gelten als Nichtigerklärung, und dann ohne § 31; § 120 Abs 1 setzt fort
    oder stellt ein. -/
theorem ehegAlteEntscheidungGilt :
    alteEntscheidung119 .ungueltigErklaert ⟨1938, 7, 31⟩ = some ⟨true, false⟩ ∧
    alteEntscheidung119 .rechtswirkungenAberkannt ⟨1938, 7, 31⟩ = some ⟨true, false⟩ ∧
    alteEntscheidung119 .kirchlichVollstreckbar ⟨1938, 7, 31⟩ = some ⟨true, false⟩ ∧
    alteEntscheidung119 .kirchlichVollstreckbar ⟨1938, 8, 1⟩ = none ∧
    alteEntscheidung119 .sonstige ⟨1938, 7, 31⟩ = none ∧
    anhaengig120 true = .fortsetzen ∧ anhaengig120 false = .einstellen := by decide

/-- § 129: Die vier Stellen gelten ab dem Tag nach der Verkündung (nicht schon am Verkündungstag), die übrigen ab dem
    1. August 1938; vorher kann die kirchliche Entscheidung noch Gegenstand sein. -/
theorem ehegZweiInkrafttretenstage :
    inKraft129 .allgemein ⟨1938, 7, 8⟩ ⟨1938, 7, 31⟩ = false ∧ inKraft129 .allgemein ⟨1938, 7, 8⟩ ⟨1938, 8, 1⟩ = true ∧
    inKraft129 .amTagNachVerkuendung ⟨1938, 7, 8⟩ ⟨1938, 7, 8⟩ = false ∧
    inKraft129 .amTagNachVerkuendung ⟨1938, 7, 8⟩ ⟨1938, 7, 9⟩ = true ∧
    kirchlichErklaerbar ⟨1938, 7, 8⟩ ⟨1938, 7, 9⟩ = some false ∧ kirchlichErklaerbar ⟨1938, 7, 8⟩ ⟨1938, 7, 8⟩ = none := by
  decide

end AustrianLawLean.EheG.Uebergang1938Gueltigkeit
