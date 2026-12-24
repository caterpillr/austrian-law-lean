import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Gesundheit
import AustrianLawLean.StPO.Fristberechnung84

/-!
# Wer zahlt die verlangte Therapie (§ 41 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 41 (`NOR40220736`); in
diesem Wortlaut seit dem 1. Jänner 2020 (Bezeichnung der Versicherungsanstalt; die frühere `NOR40176837` regelt dasselbe).
Für frühere Tage gibt es keine Antwort.

Zitate:
* **§ 41 SMG:**
  * § 41 Abs 1 Satz 1: „Der Bund hat die Kosten gesundheitsbezogener Maßnahmen gemäß § 11 Abs. 2 Z 1 bis 4 in den Fällen der §§ 35 bis 37 und 39 dieses Bundesgesetzes und des § 173 Abs. 5 Z 9 StPO sowie die Kosten einer Entwöhnungsbehandlung, sonst einer medizinischen oder einer psychotherapeutischen Behandlung (§ 51 Abs. 1 und 3 StGB) eines Rechtsbrechers, dem aus Anlass einer mit seiner Gewöhnung an Suchtmittel im Zusammenhang stehenden Verurteilung die Weisung erteilt worden ist, sich einer solchen Behandlung zu unterziehen, zu übernehmen, wenn“
  * § 41 Abs 1 Z 1: „der Rechtsbrecher sich der Maßnahme in einer Einrichtung oder Vereinigung gemäß § 15 unterzieht,“
  * § 41 Abs 1 Z 2: „der Rechtsbrecher nicht Anspruch auf entsprechende Leistungen auf Grund von Gesetzen der Länder oder aus einer gesetzlichen Sozialversicherung hat und“
  * § 41 Abs 1 Z 3: „durch die Verpflichtung zur Zahlung der Kosten sein Fortkommen erschwert würde.“
  * § 41 Abs 2 Satz 1: „Der Bund trägt die Kosten jedoch nur bis zu dem Ausmaß, in dem die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau für die Kosten aufkäme, wenn der Rechtsbrecher in der Krankenversicherung öffentlich Bediensteter versichert wäre.“
  * § 41 Abs 2 Satz 2: „Anstelle des Behandlungsbeitrags (§ 63 Abs. 4 des Beamten-Kranken- und Unfallversicherungsgesetzes, BGBl. Nr. 200/1967) ist dem Rechtsbrecher für die Kosten der Maßnahme ein Pauschalkostenbeitrag aufzuerlegen, soweit dadurch nicht der zu einer einfachen Lebensführung notwendige Unterhalt des Rechtsbrechers und der Personen, zu deren Unterhalt er verpflichtet ist, gefährdet wäre.“
  * § 41 Abs 2 Satz 3: „Für die Bemessung des Kostenbeitrags gilt § 381 Abs. 3 und Abs. 5 StPO sinngemäß mit der Maßgabe, dass die Art der Maßnahme, deren Notwendigkeit, ihre Dauer und Erfolg sowie im Fall des § 39 auch ein dem Verurteilten auferlegter Kostenersatz angemessen zu berücksichtigen sind.“
  * § 41 Abs 3 Satz 1: „Der Bundesminister oder die Bundesministerin für Justiz kann mit Einrichtungen und Vereinigungen gemäß § 15 über die Höhe der nach Abs. 1 vom Bund zu übernehmenden Kosten Verträge nach bürgerlichem Recht abschließen.“
  * § 41 Abs 3 Satz 2: „Die Vereinbarung von Pauschalbeträgen ist zulässig.“
  * § 41 Abs 3 Satz 3: „Der Bundesminister oder die Bundesministerin für Justiz kann die Grundsätze der Pauschalierung im Einvernehmen mit dem Bundesminister oder der Bundesministerin für Gesundheit mit Verordnung festlegen.“
  * § 41 Abs 3 Satz 4: „Dabei ist insbesondere das Betreuungsangebot der Einrichtung oder Vereinigung zu berücksichtigen.“
  * § 41 Abs 4 Satz 1: „Die vom Bund zu übernehmenden Kosten hat das Gericht, das im Fall des § 35 im Ermittlungsverfahren zuständig wäre, das Strafverfahren nach § 37 vorläufig eingestellt, die Weisung im Sinne des Abs. 1 oder nach § 173 Abs. 5 Z 9 StPO erteilt oder den Strafvollzug nach § 39 aufgeschoben hat, mit Beschluss zu bestimmen und anzuweisen.“
  * § 41 Abs 4 Satz 2: „Gegen diesen Beschluss steht dem Beschuldigten (Verurteilten), der Staatsanwaltschaft und der Einrichtung oder Vereinigung die binnen 14 Tagen einzubringende Beschwerde an das übergeordnete Gericht zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: Rechtssätze zu § 41 (1 Treffer), Volltextsuche »"§ 41 SMG" Kosten gesundheitsbezogene
Maßnahme Bund Pauschalkostenbeitrag« (0 Treffer). VwGH und VfGH nicht abgefragt.
* § 41, OGH **RS0087064** (`ECLI:AT:OGH0002:1989:RS0087064`, 14Os24/89; 14Os101/89; 15Os96/89; 13Os87/05a; 11Os96/12w (11Os97/12t); 14Os84/14f (14Os85/14b); 2014-10-28): »Die subsidiäre Verpflichtung des Bundes zur Übernahme der Kosten notwendiger ärztlicher Entwöhnungsbehandlung eines Rechtsbrechers, dem im Zusammenhang mit einer Verurteilung nach den SGG eine derartige Weisung erteilt worden ist, ergibt sich dem Grund nach unmittelbar und abschließend aus § 21 Abs 1 erster Satz SGG wobei das Gesetz nach seinem insoweit klaren Wortlaut ausschließlich auf die Notwendigkeit der im Einzelfall zu ergreifenden Maßnahmen ärztlicher Behandlung abstellt. Lediglich zur Begrenzung des Ausmaßes der vom Bund zu ersetzenden Kosten verweist § 21 Abs 1 zweiter Satz SGG auf jene Kosten, für die die Versicherungsanstalt öffentlich Bediensteter aufkäme, wenn der Rechtsbrecher dort versichert wäre. Darunter ist freilich nur die ziffernmäßige Höhe der Gebührensätze der BVA für jene Leistungen der Krankenbehandlung oder Anstaltspflege aus dem Versicherungsfall der Krankheit (§ 52 Z 2 B-KUVG) zu verstehen, die der als notwendig erkannten Entwöhnungsbehandlung entsprechen oder zumindest vergleichbar sind (vgl § 46 JGG 1988 und § 179 a Abs 2 StVG).«

RS0087064 erging zum Suchtgiftgesetz (Tarife der Versicherungsanstalt) und ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Betragsgrenzen (§ 41 Abs 2 Satz 3):** § 381 Abs 3 StPO gilt „sinngemäß“ und nennt Betragsgrenzen für den Kostenbeitrag im Strafverfahren; ob diese Grenzen auch für den Beitrag zur Therapie gelten, sagt § 41 nicht. Das Modell rechnet keinen Betrag daraus.

## Befunde

* **Drei Voraussetzungen zusammen (`smg41DreiVoraussetzungen`):** Einrichtung nach § 15, kein Anspruch aus Landesrecht oder
  Sozialversicherung, erschwertes Fortkommen. Fehlt eine, muss der Bund nicht zahlen (über andere Kostenträger sagt § 41
  nichts).
* **Die psychosoziale Beratung (§ 11 Abs 2 Z 5) steht nicht im ersten Weg (`smg41Psychosozial`).** Für die Weisung nach
  § 51 StGB kommt es auf die Behandlung an, nicht auf die Ziffer.
* **Der Bund zahlt nur bis zur Höhe, die die Versicherungsanstalt zahlen würde (`smg41Deckelung`).**

**Annahmen:** (1) Die Fälle des ersten Weges sind Eingabewert (§§ 35 bis 37, 39 SMG, § 173 Abs 5 Z 9 StPO). (2) Der
angemessene Beitrag und das ohne Gefährdung des Unterhalts Tragbare sind Eingabewerte. (3) Ob eine entsprechende Leistung
anderswo zusteht und ob das Fortkommen erschwert würde, sind Wertungen. (4) Das Fristende der Beschwerde rechnet wie bei
§ 40 Abs 2 mit § 84 StPO (§ 45: Verweise in der jeweils geltenden Fassung).

## Nicht modelliert

* Abs 3 (Verträge, Verordnung) und die Zuständigkeit für den Beschluss (Abs 4 Satz 1). Die Gesundheitsleistungen der Sozialversicherung.
* @nicht-modelliert p41/abs2/satz3: Bemessung nach § 381 Abs 3 und 5 StPO mit Maßgaben, Ermessensausübung
* @nicht-modelliert p41/abs3/satz1: Ermächtigung zu Verträgen
* @nicht-modelliert p41/abs3/satz2: Ermächtigung zu Pauschalbeträgen
* @nicht-modelliert p41/abs3/satz3: Verordnungsermächtigung
* @nicht-modelliert p41/abs3/satz4: Vorgabe für die Verordnung
* @nicht-modelliert p41/abs4/satz1: Zuständigkeit und Beschluss

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 SMG | `smg41DreiVoraussetzungen`, `smg41Deckelung`, `smg41Beschwerdefrist`

namespace AustrianLawLean.SMG.Therapiekosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SMG.Gesundheit (Massnahme)
open AustrianLawLean.StPO.Fristberechnung84 (tagesfristRechtzeitig)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)

/-- Woher die Pflicht zur Maßnahme kommt. -/
inductive Anlass where
  /-- §§ 35 bis 37 oder 39 SMG, § 173 Abs 5 Z 9 StPO mit einer Maßnahme nach § 11 Abs 2. -/
  | verfahren (massnahme : Massnahme)
  /-- Weisung nach § 51 StGB (Entwöhnungs-, medizinische oder psychotherapeutische Behandlung) aus Anlass einer mit
      der Gewöhnung zusammenhängenden Verurteilung. -/
  | weisungNachVerurteilung
  | sonstiger
  deriving DecidableEq, Repr

/-- Erfasst der Anlass die Kosten? Im Verfahrensweg nur Z 1 bis 4.

    * @key p41/abs1/satz1 -/
def erfasst : Anlass → Bool
  | .verfahren m => m != .psychosozial
  | .weisungNachVerurteilung => true
  | .sonstiger => false

/-- § 41 Abs 1: Hat der Bund die Kosten zu übernehmen? `nein` heißt: nicht nach § 41.

    * @key p41/abs1/z1
    * @key p41/abs1/z2
    * @key p41/abs1/z3 -/
def bundTraegt (a : Anlass) (einrichtungNach15 : Bool) (anspruchAnderswo fortkommenErschwert : Wertung) : Wertung :=
  if erfasst a && einrichtungNach15 then anspruchAnderswo.nicht.und fortkommenErschwert else .nein

/-- § 41 Abs 2 erster Satz: Der Bund trägt die Kosten nur bis zu dem Betrag, den die Versicherungsanstalt zahlen würde.

    * @key p41/abs2/satz1 -/
def bundAnteilCent (kostenCent versicherungWuerdeZahlenCent : Nat) : Nat := min kostenCent versicherungWuerdeZahlenCent

/-- § 41 Abs 2 zweiter Satz: Pauschalkostenbeitrag, soweit der notwendige Unterhalt nicht gefährdet wäre.

    * @key p41/abs2/satz2 -/
def pauschalbeitragCent (angemessenCent ohneGefaehrdungTragbarCent : Nat) : Nat :=
  min angemessenCent ohneGefaehrdungTragbarCent

/-- § 41 am Tag; vor dem 1. Jänner 2020 keine Antwort. -/
def ergebnis (tag : Datum) (a : Anlass) (e : Bool) (an f : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2020 tag (bundTraegt a e an f)

/-- Wer gegen den Kostenbeschluss Beschwerde führen will. -/
inductive Beschwerdefuehrer where
  | beschuldigterOderVerurteilter
  | staatsanwaltschaft
  /-- Die Einrichtung oder Vereinigung. -/
  | einrichtung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 2: Wem steht die Beschwerde zu? `false` heißt: nicht nach § 41.

    * @key p41/abs4/satz2 -/
def beschwerdeBerechtigt : Beschwerdefuehrer → Bool
  | .sonstiger => false
  | _ => true

/-- § 41 Abs 4 Satz 2: Ist die Beschwerde binnen 14 Tagen rechtzeitig und steht sie der Person zu?

    * @key p41/abs4/satz2 -/
def beschwerdeNach41 (wer : Beschwerdefuehrer) (k : Fristkalender) (zustellung einbringung : Tag) : Bool :=
  beschwerdeBerechtigt wer && tagesfristRechtzeitig k zustellung 14 einbringung

/-- Die Beschwerde am Tag des Beschlusses; vor dem 1. Jänner 2020 keine Antwort. -/
def beschwerdeAm (tag : Datum) (wer : Beschwerdefuehrer) (k : Fristkalender) (zustellung einbringung : Tag) : Option Bool :=
  Geltung.ab Geltung.ab2020 tag (beschwerdeNach41 wer k zustellung einbringung)

/-! ## Sätze -/

/-- Fehlt eine der drei Voraussetzungen, zahlt der Bund nicht nach § 41; eine offene Wertung bleibt offen. -/
theorem smg41DreiVoraussetzungen :
    bundTraegt .weisungNachVerurteilung true .nein .ja = .ja ∧
    bundTraegt .weisungNachVerurteilung false .nein .ja = .nein ∧
    bundTraegt .weisungNachVerurteilung true .ja .ja = .nein ∧
    bundTraegt .weisungNachVerurteilung true .nein .nein = .nein ∧
    bundTraegt .weisungNachVerurteilung true .nein .offen = .offen ∧
    bundTraegt .weisungNachVerurteilung true .offen .nein = .nein ∧
    bundTraegt .sonstiger true .nein .ja = .nein ∧
    ergebnis ⟨2019, 12, 31⟩ .weisungNachVerurteilung true .nein .ja = none ∧
    ergebnis ⟨2020, 1, 1⟩ (.verfahren .psychotherapie) true .nein .ja = some .ja := by decide

/-- Der 14. Tag ist rechtzeitig, der nächste nicht; fällt er auf einen Sonntag, verschiebt er sich; wer nicht genannt ist,
    hat keine Beschwerde nach § 41. -/
theorem smg41Beschwerdefrist :
    beschwerdeNach41 .einrichtung (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 16) = true ∧
    beschwerdeNach41 .staatsanwaltschaft (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 17) = false ∧
    beschwerdeNach41 .beschuldigterOderVerurteilter (argKalender .offen) (tagNr 2026 3 1) (tagNr 2026 3 16) = true ∧
    beschwerdeNach41 .sonstiger (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 16) = false ∧
    beschwerdeNach41 .einrichtung (argKalender .offen) (tagNr 2026 3 3) (tagNr 2026 3 17) = true ∧
    beschwerdeAm ⟨2019, 12, 31⟩ .einrichtung (argKalender .offen) (tagNr 2019 12 2) (tagNr 2019 12 16) = none := by
  decide

/-- Im Verfahrensweg fehlt die psychosoziale Beratung. -/
theorem smg41Psychosozial :
    [Massnahme.aerztlicheUeberwachung, .aerztlicheBehandlung, .klinischPsychologisch, .psychotherapie, .psychosozial].map
      (fun m => erfasst (.verfahren m)) = [true, true, true, true, false] := by decide

/-- Der Bund zahlt nie mehr als die Kosten und nie mehr als die Versicherung; der Beitrag nie mehr als tragbar. -/
theorem smg41Deckelung (k v a t : Nat) :
    bundAnteilCent k v ≤ k ∧ bundAnteilCent k v ≤ v ∧ pauschalbeitragCent a t ≤ t ∧ pauschalbeitragCent a t ≤ a := by
  unfold bundAnteilCent pauschalbeitragCent
  omega

end AustrianLawLean.SMG.Therapiekosten
