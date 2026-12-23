import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Art der Unterhaltsgewährung und Reihenfolge der Haftung (§§ 70, 71 EheG)

Unterhalt wird als monatliche Rente im Voraus gezahlt. Der geschiedene Ehegatte haftet vor den Verwandten des Berechtigten.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 70 (`NOR12024811`), § 71
(`NOR12024812`). In dieser Fassung seit 1. August 1938 (Stammfassung).

Zitate:
* **§ 70 EheG** (`NOR12024811`): „(1) Der Unterhalt ist durch Zahlung einer Geldrente zu gewähren. Die Rente ist monatlich im voraus zu entrichten. Der Verpflichtete hat Sicherheit zu leisten, wenn die Gefahr besteht, daß er sich seiner Unterhaltspflicht zu entziehen sucht. Die Art der Sicherheitsleistung bestimmt sich nach den Umständen. (2) Statt der Rente kann der Berechtigte eine Abfindung in Kapital verlangen, wenn ein wichtiger Grund vorliegt und der Verpflichtete dadurch nicht unbillig belastet wird. (3) Der Verpflichtete schuldet den vollen Monatsbetrag auch dann, wenn der Berechtigte im Lauf des Monats stirbt.“
* **§ 71 EheG** (`NOR12024812`): „(1) Der unterhaltspflichtige geschiedene Ehegatte haftet vor den Verwandten des Berechtigten. Soweit jedoch der Verpflichtete bei Berücksichtigung seiner sonstigen Verpflichtungen den eigenen angemessenen Unterhalt gefährden würde, haften die Verwandten vor dem geschiedenen Ehegatten. Soweit einem geschiedenen Ehegatten ein Unterhaltsanspruch gegen den anderen Ehegatten nicht zusteht, haben die Verwandten des Berechtigten nach den allgemeinen Vorschriften über die Unterhaltspflicht den Unterhalt zu gewähren. (2) Die Verwandten haften auch, wenn die Rechtsverfolgung gegen den unterhaltspflichtigen Ehegatten im Inland ausgeschlossen oder erheblich erschwert ist. In diesem Falle geht der Anspruch gegen den Ehegatten auf den Verwandten über, der den Unterhalt gewährt hat. Der Übergang kann nicht zum Nachteil des Unterhaltsberechtigten geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 70: 2 Treffer, § 71: 11 Treffer.
* **OGH RS0107630** (`ECLI:AT:OGH0002:1997:RS0107630`, 8Ob2213/96s): »Auf einen Unterhaltsvertrag im Sinne des § 80 EheG ist die Bestimmung des § 71 Abs 1 Satz 1 EheG, wonach der unterhaltspflichtige geschiedene Ehegatte vor den Verwandten des Berechtigten haftet, analog anzuwenden.«
* **OGH RS0108788** (`ECLI:AT:OGH0002:1997:RS0108788`, 4Ob305/97z): »Die Unterhaltsverpflichtung der Eltern für ein verheiratetes Kind ist gegenüber der Ehegattenunterhaltspflicht nur subsidiär, kommt also nur dann und soweit zum Tragen, als der in erster Linie unterhaltspflichtige Ehepartner nicht in der Lage ist, seiner Unterhaltsverpflichtung nachzukommen (6 Ob 504/93 = EFSlg 70.751), haftet doch selbst der unterhaltsverpflichtete geschiedene Ehegatte vor den Verwandten des Berechtigten (§ 71 Abs 1 EheG).«
* **OGH RS0047949** (`ECLI:AT:OGH0002:1981:RS0047949`, 3Ob562/81): »Durch die Schaffung des § 143 Abs 2 ABGB idF BGBl 1977/403 wurde an der bisherigen Rangordnung der Unterhaltspflichtigen nach §§ 68, 71 EheG nichts geändert. Ein Unterhaltsbeitrag nach § 68 EheG ist also auch weiterhin erst zuzubilligen, wenn der Unterhalt des bedürftigen Ehegatten nicht durch unterhaltspflichtige Verwandte, zB Kinder, gedeckt werden kann.«
* **OGH RS0057450** (`ECLI:AT:OGH0002:1949:RS0057450`, 1Ob417/49): »Zur Rangordnung der Unterhaltspflichtigen nach dem § 68 EheG im Gegensatz zu § 71 EheG.«

Einordnung: RS0107630 (Analogie für vertragliche Ansprüche) und RS0108788 betreffen Sonderfälle (nicht gerechnet). RS0047949 und
RS0057450 sind Rechtsprechung zur alten Fassung des § 68 (bis 1999, `NOR12024808`, die die Verwandten im Text nannte; seit 2000 sind
sie gestrichen): danach kam der Beitrag erst nach den unterhaltspflichtigen Verwandten (RS0057450 sagt im Wortlaut zur Reihenfolge
selbst nichts). Ob das heute noch gilt, ist hier nicht entschieden; die Reihenfolge des § 71 gilt für die anderen Ansprüche.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

## Annahmen

* „monatlich im voraus“: fällig am Ersten des Monats; fällt er auf einen freien Tag, rückt er nicht (Lesart; es ist der Tag, an dem
  gezahlt sein soll, keine Frist).
* Beträge sind Monatsbeträge in Cent; `ohneGefaehrdung` ist, was der Verpflichtete leisten kann, ohne den eigenen angemessenen
  Unterhalt bei Berücksichtigung seiner sonstigen Verpflichtungen zu gefährden.

## Nicht modelliert

* Wann die Gefahr besteht, dass sich der Verpflichtete entzieht (§ 70 Abs 1 Satz 3, Eingabe `gefahr`), und die Art der Sicherheit
  (Satz 4).
* Was die Verwandten nach den allgemeinen Vorschriften schulden (`ABGB.UnterhaltVerwandte`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70, 71 EheG (Rente im Voraus, Abfindung, Sterbemonat, Haftung vor den Verwandten) | `ehegSterbemonatVoll`, `ehegHaftungTeiltNurDenBedarf`, `ehegUebergangNieZumNachteil`

namespace AustrianLawLean.EheG.Unterhaltsleistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 70 Abs 1 Satz 1 und 2: Die Rente ist monatlich im Voraus, also am Ersten des Monats fällig.
    * @key 10001871/p70/abs1/satz1
    * @key 10001871/p70/abs1/satz2 -/
def faelligAm (monat : Datum) : Datum := ⟨monat.jahr, monat.monat, 1⟩

/-- § 70 Abs 1 Satz 3: Hat Sicherheit zu leisten, wer unterhaltspflichtig ist und bei dem die Gefahr besteht, dass er sich der
    Pflicht zu entziehen sucht. `verpflichtet`: es besteht eine Unterhaltspflicht; `gefahr`: Wertung des Gerichts.
    * @key 10001871/p70/abs1/satz3 -/
def sicherheitZuLeisten (verpflichtet : Bool) (gefahr : Wertung) : Wertung := Wertung.und (.ofBool verpflichtet) gefahr

/-- § 70 Abs 2: Kapitalabfindung statt Rente: wichtiger Grund und keine unbillige Belastung des Verpflichteten.
    * @key 10001871/p70/abs2
    * @nicht-modelliert 10001871/p70/abs1/satz4: Art der Sicherheit nach den Umständen -/
def abfindungVerlangbar (wichtigerGrund nichtUnbilligBelastet : Wertung) : Wertung :=
  Wertung.und wichtigerGrund nichtUnbilligBelastet

/-- § 70 Abs 3: Geschuldet ist der volle Monatsbetrag bis einschließlich des Sterbemonats des Berechtigten, danach nichts.
    * @key 10001871/p70/abs3 -/
def monatsbetrag (betrag : Nat) (monat tod : Datum) : Nat :=
  if monat.jahr < tod.jahr ∨ (monat.jahr = tod.jahr ∧ monat.monat ≤ tod.monat) then betrag else 0

/-- § 71 Abs 1 Satz 1 und 2: Der Teil des Bedarfs, den der geschiedene Ehegatte vor den Verwandten trägt.
    * @key 10001871/p71/abs1/satz1 -/
def ehegattenAnteil (bedarf ohneGefaehrdung : Nat) : Nat := Nat.min bedarf ohneGefaehrdung

/-- § 71 Abs 1 Satz 2 und 3: Soweit der Ehegatte nicht leisten muss, haften die Verwandten.
    * @key 10001871/p71/abs1/satz2
    * @key 10001871/p71/abs1/satz3 -/
def verwandtenAnteil (bedarf ohneGefaehrdung : Nat) : Nat := bedarf - ohneGefaehrdung

/-- § 71 Abs 2 Satz 1: Die Verwandten haften auch, wenn die Rechtsverfolgung gegen den Ehegatten im Inland ausgeschlossen oder
    erheblich erschwert ist.
    * @key 10001871/p71/abs2/satz1 -/
def verwandteHaftenAuch (ausgeschlossen erheblichErschwert : Wertung) : Wertung := Wertung.oder ausgeschlossen erheblichErschwert

/-- § 71 Abs 2 Satz 2: Auf den Verwandten, der geleistet hat, geht der Anspruch höchstens in dieser Höhe über.
    * @key 10001871/p71/abs2/satz2 -/
def uebergang (geleistet anspruch : Nat) : Nat := Nat.min geleistet anspruch

/-- § 71 Abs 2 Satz 3: Der Übergang geht nicht zum Nachteil des Berechtigten: Von dem, was beim Ehegatten einbringlich ist, erhält
    der Verwandte nur, was nach dem offenen Anspruch des Berechtigten bleibt.
    * @key 10001871/p71/abs2/satz3 -/
def fuerVerwandten (einbringlich offenBerechtigter uebergegangen : Nat) : Nat :=
  Nat.min uebergegangen (einbringlich - offenBerechtigter)

/-- Sterbemonat: Auch wenn der Berechtigte am 2. des Monats stirbt, ist der Monat voll geschuldet, der nächste nicht. -/
theorem ehegSterbemonatVoll :
    monatsbetrag 70000 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = 70000 ∧ monatsbetrag 70000 ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = 0 ∧
    monatsbetrag 70000 ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ = 70000 ∧ monatsbetrag 70000 ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = 0 ∧
    faelligAm ⟨2026, 3, 17⟩ = ⟨2026, 3, 1⟩ := by decide

/-- Sicherheit nur bei Unterhaltspflicht und Gefahr. -/
theorem ehegSicherheitNurBeiGefahr :
    sicherheitZuLeisten true .ja = .ja ∧ sicherheitZuLeisten true .nein = .nein ∧ sicherheitZuLeisten true .offen = .offen ∧
    sicherheitZuLeisten false .ja = .nein ∧ sicherheitZuLeisten false .offen = .nein := by decide

/-- Die Abfindung braucht beide Voraussetzungen. -/
theorem ehegAbfindungBeide :
    abfindungVerlangbar .ja .ja = .ja ∧ abfindungVerlangbar .ja .nein = .nein ∧ abfindungVerlangbar .nein .ja = .nein ∧
    abfindungVerlangbar .offen .ja = .offen := by decide

/-- Ehegatte und Verwandte decken zusammen genau den Bedarf; die Verwandten nur, was der Ehegatte nicht muss. -/
theorem ehegHaftungTeiltNurDenBedarf (b g : Nat) : ehegattenAnteil b g + verwandtenAnteil b g = b := by
  simp [ehegattenAnteil, verwandtenAnteil, Nat.min_def]; split <;> omega

/-- Der Übergang und der Vorrang des Berechtigten: Beispiele. -/
theorem ehegUebergangNieZumNachteil :
    uebergang 500 300 = 300 ∧ uebergang 200 300 = 200 ∧
    fuerVerwandten 1000 800 300 = 200 ∧ fuerVerwandten 500 800 300 = 0 ∧ fuerVerwandten 1000 0 300 = 300 ∧
    verwandteHaftenAuch .ja .nein = .ja ∧ verwandteHaftenAuch .nein .ja = .ja ∧ verwandteHaftenAuch .nein .nein = .nein ∧
    ehegattenAnteil 1000 300 = 300 ∧ verwandtenAnteil 1000 300 = 700 := by decide

end AustrianLawLean.EheG.Unterhaltsleistung
