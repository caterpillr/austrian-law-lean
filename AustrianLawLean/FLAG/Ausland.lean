import AustrianLawLean.Grundlagen.Datum

/-!
# Ausländische Beihilfen, Ausgleichszahlung und Ausschlüsse (§§ 4 und 5 Abs 2 bis 4 FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 4 (`NOR40249599`, ab 1. März 2023), § 5 (`NOR40269644`, ab
1. Jänner 2026); FLAG 1967, Gesetzesnummer 10008220.

Zitate:
* **§ 4 Abs 1:** „Personen, die Anspruch auf eine gleichartige ausländische Beihilfe haben, haben keinen Anspruch auf
  Familienbeihilfe.“
* **Art. 68 Abs 2 VO (EG) 883/2004** (konsolidierte Fassung vom 31. Juli 2019, gelesen am 25. Dezember 2026 bei EUR-Lex):
  ‚Ansprüche auf Familienleistungen nach anderen widerstreitenden Rechtsvorschriften werden bis zur Höhe des nach den
  vorrangig geltenden Rechtsvorschriften vorgesehenen Betrags ausgesetzt; erforderlichenfalls ist ein Unterschiedsbetrag in Höhe
  des darüber hinausgehenden Betrags der Leistungen zu gewähren.‘ Welcher Staat vorrangig ist, sagt Abs 1 (Beschäftigung oder
  selbstständige Tätigkeit vor Rente vor Wohnort, dann Wohnort der Kinder).
* **§ 4 Abs 2:** „Österreichische Staatsbürger, die gemäß Abs. 1 oder gemäß § 5 Abs. 3 vom Anspruch auf die Familienbeihilfe
  ausgeschlossen sind, erhalten eine Ausgleichszahlung, wenn die Höhe der gleichartigen ausländischen Beihilfe, auf die sie oder
  eine andere Person Anspruch haben, geringer ist als die Familienbeihilfe, die ihnen nach diesem Bundesgesetz ansonsten zu
  gewähren wäre.“
* **§ 4 Abs 3:** „Die Ausgleichszahlung wird in Höhe des Unterschiedsbetrages zwischen der gleichartigen ausländischen Beihilfe
  und der Familienbeihilfe, die nach diesem Bundesgesetz zu gewähren wäre, geleistet.“
* **§ 4 Abs 7:** „Sind mehrere anspruchsberechtigte Kinder vorhanden, ist die Ausgleichszahlung durch die Anzahl der
  anspruchsberechtigten Kinder zu teilen.“
* **§ 5 Abs 2 bis 4:** „Kein Anspruch auf Familienbeihilfe besteht für Kinder, denen Unterhalt von ihrem Ehegatten oder ihrem
  früheren Ehegatten zu leisten ist.“ „Kein Anspruch auf Familienbeihilfe besteht für Kinder, die sich ständig im Ausland
  aufhalten.“ „Kein Anspruch auf Familienbeihilfe besteht für Kinder, für die Anspruch auf eine gleichartige ausländische
  Beihilfe besteht. Die Gewährung einer Ausgleichszahlung (§ 4 Abs. 2) wird dadurch nicht ausgeschlossen.“

* **§ 53 Abs 5 (`NOR40246368`):** „Ab 1. Jänner 2019 ist für Leistungen nach diesem Bundesgesetz § 26 Abs. 3 BAO nur für
  Personen mit Dienstort im Ausland, die im Auftrag einer Gebietskörperschaft tätig werden, sowie für deren Ehegatten und Kinder
  anwendbar.“
* **§ 53 Abs 1 (`NOR40246368`):** „Staatsbürger von Vertragsparteien des Übereinkommens über den Europäischen Wirtschaftsraum
  (EWR) sind, soweit es sich aus dem genannten Übereinkommen ergibt, in diesem Bundesgesetz österreichischen Staatsbürgern
  gleichgestellt. Hiebei ist der ständige Aufenthalt eines Kindes in einem Staat des Europäischen Wirtschaftsraums nach Maßgabe
  der gemeinschaftsrechtlichen Bestimmungen dem ständigen Aufenthalt eines Kindes in Österreich gleichzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`ausgleichszahlungCent` rechnet ab dem 1. März 2023 (§ 55 Abs 60: § 4 Abs 2 in der Fassung BGBl. I Nr. 226/2022), davor `none`.
§ 5 Abs 1 (hier nicht gerechnet) gilt nach § 55 Abs 69 Z 2 ab 1. Jänner 2026; die Ausschlüsse der Abs 2 bis 4 sind der
geltende Wortlaut, frühere Fassungen nicht gelesen.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §4 Abs2" --gericht Vwgh` (15 Treffer, 10 gezeigt).
**VwGH Ra 2021/15/0067, 6. 4. 2022** (`ECLI:AT:VWGH:2022:RA2021150067.L01`): Bei einer vergleichbaren ausländischen Beihilfe
besteht kein Anspruch auf Familienbeihilfe (Abs 1) oder nur ein verminderter im Ausmaß einer Ausgleichszahlung
(Unterschiedsbetrag, Abs 2 bis 7).
**VwGH 2008/15/0002, 19. 3. 2008** (`ECLI:AT:VWGH:2008:2008150002.X02`): § 4 Abs 2 ordnet die Ausgleichszahlung für das
Zusammentreffen mit einem Anspruch auf eine gleichartige ausländische Beihilfe an. Ohne einen solchen Anspruch (`auslandCent =
none`) gibt `ausgleichszahlungCent` deshalb 0. Zum Unionsrecht liegen Erkenntnisse vor (etwa VwGH 2009/15/0205, 23. 2. 2010, mit EuGH
C-363/08); die Koordinierung nach Unionsrecht ist nicht modelliert.

## Unionsrecht

Kommt die ausländische Beihilfe aus einem EU- oder EWR-Staat oder der Schweiz, regeln die Art. 67 und 68 der VO (EG) 883/2004,
welcher Staat zuerst zahlt; die Regel des § 4 Abs 1 und § 5 Abs 4 gilt dann nicht einfach. Art. 10 betrifft nur Leistungen
derselben Pflichtversicherungszeit. Die Anwendung im EWR und in der Schweiz folgt aus den Abkommen (Anhänge nicht gelesen;
**Lesart**). Beide Funktionen geben für diese Staaten deshalb keine Antwort (`none`). Für Beihilfen anderer Staaten bleibt die
Rechtsfolge des FLAG.

## Befunde

* **Ausländische Beihilfe in gleicher Höhe (`gleiche_hoehe_nichts`, `summe_nie_weniger`), aus einem Drittstaat:** Die Ausgleichszahlung füllt auf den
  inländischen Betrag auf; ausländische Beihilfe und Ausgleich ergeben zusammen nie weniger als die inländische Familienbeihilfe,
  und bei gleich hoher oder höherer ausländischer Beihilfe gibt es nichts.
* **Österreicher und EWR-Bürger (`ewr_wie_oesterreich`, `drittstaat_nicht_geregelt`):** § 53 Abs 1 stellt EWR-Bürger den
  österreichischen Staatsbürgern gleich; das Modell liest das Wort „soweit es sich aus dem genannten Übereinkommen ergibt“
  als für § 4 Abs 2 erfüllt (**Lesart**). Für andere Personen (auch die Schweiz) gibt es keine Antwort (`none`).
* **Aufenthalt im EWR (`ewr_aufenthalt_kein_ausschluss`):** Er steht dem Aufenthalt in Österreich gleich und schließt nach § 5
  Abs 3 nicht aus (§ 53 Abs 1 Satz 2, „nach Maßgabe der gemeinschaftsrechtlichen Bestimmungen“, **Lesart**).

## Nicht modelliert

* @nicht-modelliert 10008220/p4/abs4: Zeitpunkt und Antrag der Ausgleichszahlung, nicht modelliert.
* @nicht-modelliert 10008220/p4/abs5: Umrechnung ausländischer Währungen; die Beträge sind Eingaben in Cent.
* @nicht-modelliert 10008220/p4/abs6: Die Ausgleichszahlung gilt als Familienbeihilfe: Verweisung, nicht modelliert.
* @nicht-modelliert 10008220/p5/abs1: Einkommensgrenze des Kindes: in `FLAG/Familienbeihilfe.lean` gerechnet.
* @nicht-modelliert 10008220/p53/abs2: Gleichstellung in Amtssitz- und Privilegienabkommen, nicht modelliert.
* @nicht-modelliert 10008220/p53/abs3: Betrifft den Dienstgeberbeitrag (§ 41), nicht diese Leistungen.
* @nicht-modelliert 10008220/p53/abs5: Voraussetzungen des § 26 Abs 3 BAO, nicht modelliert; `kindAusgeschlossen` gibt für
  Kinder von Auslandsbediensteten außerhalb des EWR `none`.
* @nicht-modelliert 10008220/p4/abs7/satz1: Übergang des Anspruchs auf die Kinder dem Grunde nach; gerechnet wird nur die Teilung.
* Die Prioritätsregeln der VO (EG) 883/2004 (Art. 68 Abs 1), die Durchführungsverordnung und der Unterschiedsbetrag nach Unionsrecht:
  Bei ausländischer Beihilfe aus EU, EWR oder der Schweiz antworten die Funktionen `none`.
* Die Gleichstellung nach § 53 Abs 2 (Amtssitzabkommen), die Lage von Drittstaatsangehörigen mit Unionsrechten. Zu § 3 siehe `FLAG.Staatsbuergerschaft`.
* Die Schweiz (Freizügigkeitsabkommen) und zwischenstaatliche Abkommen: `kindAusgeschlossen` gibt für den Aufenthalt dort `none`.
* § 4 Abs 4 (die Ausgleichszahlung wird jährlich nach Ablauf des Kalenderjahres, oder nach Erlöschen des ausländischen
  Anspruchs, über Antrag gewährt).
* Die Umrechnung ausländischer Währungen (§ 4 Abs 5; die Beträge sind Eingaben in Cent), § 4 Abs 6 (Ausgleichszahlung als
  Familienbeihilfe), der Übergang auf die Kinder nach § 4 Abs 7 dem Grunde nach (nur die Teilung).
* Frühere Fassungen der §§ 4 und 5.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 5 Abs 2 bis 4 FLAG 1967: ausländische Beihilfe, Ausgleichszahlung, Ausschlüsse | `summe_nie_weniger`, `gleiche_hoehe_nichts`

namespace AustrianLawLean.FLAG.Ausland

open AustrianLawLean.Grundlagen

/-- Staatsangehörigkeit (§ 4 Abs 2 mit § 53 Abs 1). -/
inductive Staat where
  | oesterreich
  | ewr
  | sonstiger
  deriving DecidableEq, Repr

/-- Wo sich das Kind ständig aufhält (§ 5 Abs 3 mit § 53 Abs 1 Satz 2). -/
inductive Aufenthalt where
  | inland
  | ewrStaat
  | schweiz
  | drittstaat
  deriving DecidableEq, Repr

/-- Woher die gleichartige ausländische Beihilfe kommt. -/
inductive Beihilfenstaat where
  /-- Ein EU- oder EWR-Staat oder die Schweiz: Die VO (EG) 883/2004 entscheidet über den Vorrang. -/
  | euEwrSchweiz
  /-- Ein anderer Staat. -/
  | drittstaat
  deriving DecidableEq, Repr

/-- § 4 Abs 2 gilt in dieser Fassung ab 1. März 2023 (§ 55 Abs 60 FLAG). -/
def abParagraf4 : Datum := ⟨2023, 3, 1⟩

/-- § 4 Abs 1 und § 5 Abs 2 bis 4: Ist die Familienbeihilfe ausgeschlossen? `auslandsbeihilfe`: Herkunft eines Anspruchs auf eine
    gleichartige ausländische Beihilfe, `none` ohne Anspruch. Für eine Beihilfe aus EU, EWR oder der Schweiz (VO (EG) 883/2004)
    und für den Aufenthalt in der Schweiz gibt das Modell ohne anderen Ausschlussgrund keine Antwort (`none`). Der Aufenthalt in
    einem EWR-Staat steht dem Inland gleich. `auslandsdienst`: Kind einer Person mit Dienstort im Ausland im Auftrag einer
    Gebietskörperschaft (§ 53 Abs 5 mit § 26 Abs 3 BAO); dann ist der Aufenthalt außerhalb des EWR allein nicht entschieden
    (`none`).

    @key 10008220/p4/abs1
    @key 10008220/p5/abs2
    @key 10008220/p5/abs3
    @key 10008220/p5/abs4
    @key 10008220/p53/abs1/satz2 -/
def kindAusgeschlossen (unterhaltVomEhegattenZuLeisten : Bool) (aufenthalt : Aufenthalt)
    (auslandsbeihilfe : Option Beihilfenstaat) (auslandsdienst : Bool) : Option Bool :=
  if unterhaltVomEhegattenZuLeisten || auslandsbeihilfe == some .drittstaat ||
      (aufenthalt == .drittstaat && !auslandsdienst) then some true
  else if auslandsbeihilfe == some .euEwrSchweiz then none
  else match aufenthalt with
    | .drittstaat => none
    | .schweiz => none
    | _ => some false

/-- § 4 Abs 2 und 3: Die Ausgleichszahlung in Cent. `ausgeschlossen` heißt: nach § 4 Abs 1, § 5 Abs 3 oder § 5 Abs 4 (auch wenn
    die ausländische Beihilfe einer anderen Person zusteht) ausgeschlossen. `ausland`: Herkunft und Höhe der ausländischen
    Beihilfe, `none`, wenn weder die Person noch eine andere einen Anspruch darauf hat. Ergebnis `none`: vor dem 1. März 2023,
    weder österreichisch noch EWR, oder die Beihilfe kommt aus EU, EWR oder der Schweiz (VO (EG) 883/2004).

    @key 10008220/p4/abs2
    @key 10008220/p4/abs3
    @key 10008220/p53/abs1/satz1 -/
def ausgleichszahlungCent (stichtag : Datum) (staat : Staat) (ausgeschlossen : Bool) (inlandCent : Nat)
    (ausland : Option (Beihilfenstaat × Nat)) : Option Nat :=
  if Datum.lt stichtag abParagraf4 || staat == .sonstiger then none
  else match ausland with
    | none => some 0
    | some (.euEwrSchweiz, _) => none
    | some (.drittstaat, a) => some (if ausgeschlossen && decide (a < inlandCent) then inlandCent - a else 0)

/-- § 4 Abs 7 Satz 2: Stirbt der Anspruchsberechtigte vor der rechtzeitigen Geltendmachung, geht der Anspruch auf die Kinder über;
    bei mehreren Kindern wird die Zahlung durch die Anzahl der Kinder geteilt. Das Gesetz regelt die Rundung
    nicht; bei einem Rest ist das Ergebnis `none`.

    @key 10008220/p4/abs7/satz2 -/
def anteilCent (betrag kinder : Nat) : Option Nat :=
  if kinder = 0 || betrag % kinder ≠ 0 then none else some (betrag / kinder)

/-- Eine Beihilfe aus einem Drittstaat und die Ausgleichszahlung zusammen erreichen mindestens die inländische Familienbeihilfe. -/
theorem summe_nie_weniger (s : Datum) (inland ausland : Nat) (hs : Datum.lt s abParagraf4 = false) :
    ∃ a, ausgleichszahlungCent s .oesterreich true inland (some (.drittstaat, ausland)) = some a ∧ inland ≤ ausland + a := by
  refine ⟨if decide (ausland < inland) = true then inland - ausland else 0, ?_, ?_⟩
  · simp [ausgleichszahlungCent, hs]
  · split
    · rename_i h; simp at h; omega
    · rename_i h; simp at h; omega

/-- Ist die ausländische Beihilfe mindestens gleich hoch, gibt es keine Ausgleichszahlung. -/
theorem gleiche_hoehe_nichts (s : Datum) (inland ausland : Nat) (hs : Datum.lt s abParagraf4 = false)
    (h : inland ≤ ausland) : ausgleichszahlungCent s .oesterreich true inland (some (.drittstaat, ausland)) = some 0 := by
  have : ¬ ausland < inland := by omega
  simp [ausgleichszahlungCent, hs, this]

/-- Für andere als österreichische und EWR-Staatsbürger macht das Modell keine Aussage. -/
theorem drittstaat_nicht_geregelt (s : Datum) (a : Bool) (i : Nat) (l : Option (Beihilfenstaat × Nat)) :
    ausgleichszahlungCent s .sonstiger a i l = none := by
  simp [ausgleichszahlungCent]

/-- EWR-Bürger stehen Österreichern gleich (§ 53 Abs 1). -/
theorem ewr_wie_oesterreich (s : Datum) (a : Bool) (i : Nat) (l : Option (Beihilfenstaat × Nat)) :
    ausgleichszahlungCent s .ewr a i l = ausgleichszahlungCent s .oesterreich a i l := by
  simp [ausgleichszahlungCent]

/-- Der ständige Aufenthalt in einem EWR-Staat schließt nicht anders aus als der in Österreich. -/
theorem ewr_aufenthalt_kein_ausschluss (u d : Bool) (b : Option Beihilfenstaat) :
    kindAusgeschlossen u .ewrStaat b d = kindAusgeschlossen u .inland b d := by
  cases u <;> cases d <;> (cases b with
    | none => decide
    | some s => cases s <;> decide)

example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some (.drittstaat, 15000)) = some 5040 := by decide
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some (.drittstaat, 20039)) = some 1 := by decide
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some (.drittstaat, 20040)) = some 0 :=
  gleiche_hoehe_nichts _ _ _ (by decide) (by decide)
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich false 20040 (some (.drittstaat, 0)) = some 0 := by decide
/-- Ohne Anspruch auf eine ausländische Beihilfe keine Ausgleichszahlung. -/
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 none = some 0 := by decide
/-- Aus EU, EWR oder der Schweiz keine Antwort. -/
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich true 20040 (some (.euEwrSchweiz, 15000)) = none ∧
    ausgleichszahlungCent ⟨2026, 12, 25⟩ .oesterreich false 20040 (some (.euEwrSchweiz, 30000)) = none := by decide
example : ausgleichszahlungCent ⟨2023, 2, 28⟩ .oesterreich true 20040 (some (.drittstaat, 0)) = none := by decide
example : ausgleichszahlungCent ⟨2023, 3, 1⟩ .oesterreich true 20040 (some (.drittstaat, 0)) = some 20040 := by decide
example : ∃ a, ausgleichszahlungCent ⟨2026, 1, 1⟩ .oesterreich true 17180 (some (.drittstaat, 5000)) = some a ∧ 17180 ≤ 5000 + a :=
  summe_nie_weniger _ _ _ (by decide)
example : anteilCent 900 3 = some 300 ∧ anteilCent 1000 3 = none ∧ anteilCent 5 0 = none := by decide
example : kindAusgeschlossen false .inland none false = some false ∧ kindAusgeschlossen true .inland none false = some true ∧
    kindAusgeschlossen false .drittstaat none false = some true ∧ kindAusgeschlossen false .ewrStaat none false = some false ∧
    kindAusgeschlossen false .inland (some .drittstaat) false = some true ∧ kindAusgeschlossen false .schweiz none false = none ∧
    kindAusgeschlossen true .schweiz none false = some true := by decide
/-- Aus EU, EWR oder der Schweiz offen, aber ein anderer Ausschlussgrund gilt. -/
example : kindAusgeschlossen false .inland (some .euEwrSchweiz) false = none ∧
    kindAusgeschlossen false .ewrStaat (some .euEwrSchweiz) false = none ∧
    kindAusgeschlossen true .inland (some .euEwrSchweiz) false = some true ∧
    kindAusgeschlossen false .drittstaat (some .euEwrSchweiz) false = some true := by decide
example : kindAusgeschlossen false .drittstaat none true = none ∧ kindAusgeschlossen true .drittstaat none true = some true ∧
    kindAusgeschlossen false .drittstaat (some .euEwrSchweiz) true = none := by decide
example : ausgleichszahlungCent ⟨2026, 12, 25⟩ .sonstiger true 20040 (some (.drittstaat, 0)) = none ∧
    ausgleichszahlungCent ⟨2026, 12, 25⟩ .ewr true 20040 (some (.drittstaat, 15000)) = some 5040 := by decide

end AustrianLawLean.FLAG.Ausland
