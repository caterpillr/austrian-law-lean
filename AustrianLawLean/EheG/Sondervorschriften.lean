import AustrianLawLean.EheG.Wiederverheiratung

/-!
# Österreichische Ergänzungs- und Übergangsvorschriften (§§ 104, 108 bis 110 EheG)

§ 104 erstreckt eine Regel zur Todeserklärung auf deren Berichtigung. § 109 stellt frühere Trennungen dem Bande nach einer Scheidung
gleich. §§ 108 und 110 haben keine eigene Rechtsfolge im Modell.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 104 (`NOR40192913`), § 108
(`NOR12024849`, aufgehoben durch Art II Z 7 BGBl 566/1983), § 109 (`NOR12024850`), § 110 (`NOR12024851`). § 104 hatte vor der Neufassung
denselben Wortlaut (`NOR12024845`).

Zitate:
* **§ 104 EheG** (`NOR40192913`): „§ 43 Abs. 2 Satz 2 gilt für den Fall, daß die Todeserklärung durch gerichtlichen Beschluß aufgehoben oder berichtigt wird.“
* **§ 109 EheG** (`NOR12024850`): „Die Trennung der Ehe dem Bande nach gemäß den bisherigen Gesetzen gilt als Scheidung der Ehe nach den Vorschriften dieses Gesetzes. Der Trennung der Ehe dem Bande nach steht die richterliche Lösung einer Ehe nach dem bisherigen burgenländischen Eherecht und die vollstreckbar erklärte kirchliche Verfügung über die Nachsicht von einer nicht vollzogenen Ehe gleich.“
* **§ 110 EheG** (`NOR12024851`): „Ein Urteil, das auf Grund des bisherigen Rechts ergangen ist, steht in einem Scheidungsverfahren nach diesem Gesetz der Geltendmachung solcher Tatsachen nicht entgegen, die nach früherem Recht eine Trennung der Ehe dem Bande nach nicht rechtfertigten.“
* **§ 108 EheG** (`NOR12024849`): „(Anm.: § 108 aufgehoben durch Art. II Z 7 BGBl. Nr. 566/1983)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 104: 3 Treffer, § 108: 3 Treffer (nur ältere Fassung), §§ 109 und 110: 0 Treffer.
* **OGH RS0056361** (`ECLI:AT:OGH0002:1949:RS0056361`, 3Ob143/49): »Unter "Todeserklärung" im Sinne der §§ 43 und 104 EheG ist auch die "Beweisführung des Todes" gemäß dem § 10 des Gesetz vom 16.02.1883, RGBl 1883/20 (TEG) (nunmehr § 21 TEG 1950) zu verstehen.«

Einordnung: „Todeserklärung“ in §§ 43 und 104 umfasst auch die Beweisführung des Todes.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

## Annahmen

* Die Berichtigung eines Todesbeschlusses wirkt für § 43 Abs 2 Satz 2 wie die Aufhebung.

## Nicht modelliert

* § 108 ist aufgehoben.
* § 110 (ein Urteil nach früherem Recht steht Tatsachen nicht entgegen, die damals keine Trennung rechtfertigten): Verfahrensregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104, 109 EheG (Berichtigung der Todeserklärung, Trennung dem Bande nach) | `ehegBerichtigungWieAufhebung`, `ehegTrennungWieScheidung`

namespace AustrianLawLean.EheG.Sondervorschriften

open AustrianLawLean.EheG.Wiederverheiratung

/-- Was mit dem Beschluss über die Todeserklärung geschehen ist. -/
inductive Beschluss where
  | unveraendert
  | aufgehoben
  | berichtigt
  deriving DecidableEq, Repr

/-- § 104: Gilt § 43 Abs 2 Satz 2 (die frühere Ehe bleibt aufgelöst)? Er gilt nach § 43 bei Aufhebung; § 104 gilt ihn auch für die
    Berichtigung.
    * @key 10001871/p104/t1
    * @nicht-modelliert 10001871/p108/t1: aufgehoben
    * @nicht-modelliert 10001871/p110/t1: Verfahrensregel zum früheren Recht -/
def gilt43Abs2Satz2 : Beschluss → Bool
  | .aufgehoben => true
  | .berichtigt => true
  | .unveraendert => false

/-- Die Art der früheren Auflösung, die § 109 nennt. -/
inductive FruehereAufloesung where
  /-- Trennung der Ehe dem Bande nach nach bisherigen Gesetzen. -/
  | trennungDemBande
  /-- Richterliche Lösung nach dem bisherigen burgenländischen Eherecht. -/
  | burgenlaendischeLoesung
  /-- Vollstreckbar erklärte kirchliche Nachsicht von einer nicht vollzogenen Ehe. -/
  | kirchlicheNachsicht
  /-- Trennung von Tisch und Bett. -/
  | trennungVonTischUndBett
  deriving DecidableEq, Repr

/-- § 109: Gilt die frühere Auflösung als Scheidung nach diesem Gesetz?
    * @key 10001871/p109/t1/satz1
    * @key 10001871/p109/t1/satz2 -/
def giltAlsScheidung : FruehereAufloesung → Bool
  | .trennungDemBande => true
  | .burgenlaendischeLoesung => true
  | .kirchlicheNachsicht => true
  | .trennungVonTischUndBett => false

/-- Die Berichtigung wirkt wie die Aufhebung; ohne Änderung stellt sich die Frage nicht. -/
theorem ehegBerichtigungWieAufhebung :
    gilt43Abs2Satz2 .berichtigt = gilt43Abs2Satz2 .aufgehoben ∧ gilt43Abs2Satz2 .berichtigt = true ∧
    gilt43Abs2Satz2 .unveraendert = false := by decide

/-- Nur Trennung dem Bande nach und die ihr gleichgestellten Fälle gelten als Scheidung. -/
theorem ehegTrennungWieScheidung :
    giltAlsScheidung .trennungDemBande = true ∧ giltAlsScheidung .burgenlaendischeLoesung = true ∧
    giltAlsScheidung .kirchlicheNachsicht = true ∧ giltAlsScheidung .trennungVonTischUndBett = false := by decide

end AustrianLawLean.EheG.Sondervorschriften
