import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwendung einzelner Entgeltbestandteile und Mehrerträge (§ 14 Abs 5a bis 9 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14 (`NOR40268884`).

Zitierte Absätze des § 39 WGG: Dokument `NOR40268886`, nur einzeln zitiert, nicht als Ganzes modelliert.

Zitate:
* **§ 14 WGG:**
  * § 14 Abs 5a Satz 1 WGG: „Von den Bestimmungen des Abs. 1 zweiter Satz in Verbindung mit Z 7 und den entsprechenden Regelungen des Heizkostenabrechnungsgesetzes kann abgewichen werden, wenn aus Entgeltsbestandteilen, deren Höhe vom Verbrauch oder von der anfallenden Menge abhängt, Aufwendungen zur Senkung des Verbrauchs (der anfallenden Menge) gedeckt werden sollen.“
  * § 14 Abs 5a Satz 2 WGG: „Diesfalls darf eine Abnahme der diesen Entgeltsbestandteilen zugrunde liegenden Kosten so lange, höchstens jedoch für 15 Jahre, unberücksichtigt bleiben, als es zur Deckung der Aufwendungen erforderlich ist.“
  * § 14 Abs 5a Satz 3 WGG: „Bei der sachgerechten Festlegung der gleichbleibenden Beträge auf Grund der Jahrespauschalverrechnung können Änderungen des Geldwertes während des erforderlichen Deckungszeitraumes berücksichtigt werden.“
  * § 14 Abs 6 WGG: „Beträge, die zur Tilgung und Verzinsung von rückzuzahlenden Eigen- oder Fremdmitteln zur Senkung des Entgelts gegeben wurden, sind bei der Berechnung des Entgelts betragsmindernd zu berücksichtigen und können ab dem Zeitpunkt der vereinbarten Rückzahlung nach Maßgabe der übrigen vertraglichen Vereinbarungen bei der Berechnung des Entgelts angerechnet werden.“
  * § 14 Abs 7 Satz 1 WGG: „Beträge gemäß Abs. 1 Z. 1 und 2, die nicht mehr zur Verzinsung und Tilgung von Fremdmitteln einschließlich von Darlehen aus öffentlichen Mitteln verwendet werden, können unverändert der Berechnung des Entgelts zugrunde gelegt werden.“
  * § 14 Abs 7 Satz 2 WGG: „Diese Beträge sind unbeschadet der Bestimmung des Abs. 6“
  * § 14 Abs 7 Z 1 WGG: „zur verstärkten Tilgung anderer noch aushaftender Fremdmittel, soweit Vertragsbestimmungen dem nicht entgegenstehen,“
  * § 14 Abs 7 Z 2 WGG: „weiters zur verstärkten Tilgung von noch aushaftenden Darlehen aus öffentlichen Mitteln,“
  * § 14 Abs 7 Z 2a WGG: „im Übrigen für die (verstärkte) Tilgung der von der Bauvereinigung unter besonderer Beachtung der Grundsätze des § 23 zur Deckung von Erhaltungs- und Verbesserungsmaßnahmen getätigten Eigenmitteleinsätze zu verwenden,“
  * § 14 Abs 7 Z 3 WGG: „sodann für fünf Jahre den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen nach Abs. 1 Z 5 und“
  * § 14 Abs 7 Z 4 WGG: „danach den Rücklagen zuzuführen.“
  * § 14 Abs 8 Satz 1 WGG: „Das gemäß § 13 Abs. 5 für die Benützung von sonstigen Räumlichkeiten und anderen Teilen der Liegenschaft geleistete Entgelt ist, nach Deckung deren Verwaltungskosten im festgesetzten Ausmaß gemäß Verordnung aufgrund § 13 Abs. 3, jeweils für jene Baulichkeit, der diese Miet- oder sonstigen Nutzungsgegenstände zugerechnet werden:“
  * § 14 Abs 8 Z 1 WGG: „im Ausmaß von 25 v.H. des Entgelts zur Deckung der Betriebskosten,“
  * § 14 Abs 8 Z 2 WGG: „der Rest zur Deckung der gesamten Herstellungskosten gemäß § 13 Abs. 2 zu verwenden und danach“
  * § 14 Abs 8 Z 3 WGG: „den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen zuzuführen.“
  * § 14 Abs 9 Satz 1 WGG: „Mehrerträge, die keiner sonstigen Verwendungsregel mehr unterliegen, sind bei einer Entgeltsberechnung auf Grund“
  * § 14 Abs 9 Z 1 WGG: „des § 13 Abs. 6, § 14 Abs. 7a und des § 39 Abs. 18 Z 2 für fünf Jahre den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen und danach den Rücklagen,“
  * § 14 Abs 9 Z 2 WGG: „des § 13 Abs. 4 und – soweit es sich um Geschäftsräume handelt – des § 13 Abs. 5 den Rücklagen“
  * § 14 Abs 9 Schlussteil WGG: „zuzuführen.“
* **§ 39 Abs 3 Satz 2 WGG (Auszug):** „sowie mit Ausnahme des § 14 Abs. 7 Z 4 Anwendung“ (für gemeinnützige Verwaltungsvereinigungen)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §14‘ (RIS Justiz, 86 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

* OGH **RS0132366** (`ECLI:AT:OGH0002:2018:RS0132366`, 5Ob72/18a): Wohnraum im Heim ist für § 13 Abs 5 und § 14 Abs 8 einer Wohnung gleichzustellen (Wortlaut bei `WGG.Wiedervermietung`); welches Entgelt ein Heimplatz für Abs 8 ist, entscheidet darum der Aufrufer.

Nicht übernommen: die Rechtssätze zu den Zinsen (RS0118032, RS0118034, RS0118036, RS0125920) betreffen § 14 Abs 1 Z 2 (`WGG.Entgelt`), RS0105720 und RS0034039 nicht die Verwendung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 7 Z 3 nennt ‚für fünf Jahre‘, aber nicht, ab wann; das Modell nimmt die Jahre seit dem Beginn der Verwendung nach Z 3 als Eingabe.
* Abs 9 Z 1 nennt ‚§ 39 Abs. 18 Z 2‘; für Entgelte, die auf anderer Grundlage berechnet sind, sagt der Absatz nichts.
* Abs 8 Z 1 nennt ‚25 v.H. des Entgelts‘, der Einleitungssatz aber die Verwendung ‚nach Deckung deren Verwaltungskosten‘: Ob die
  25 vH vom ganzen Entgelt oder vom Rest zu rechnen sind, sagt der Text nicht eindeutig. Das Modell rechnet beide Lesarten
  (`Bezug8`) und nennt nur bei Übereinstimmung eine Verteilung.
* Abs 8 Z 2 verwendet ‚den Rest‘ für die Herstellungskosten ‚und danach‘ für die Beiträge; wie viel nach den Herstellungskosten offen ist, ist Eingabe.

## Befunde

* **Nichts geht verloren (`verwendung7_vollstaendig`, `verteilung8_vollstaendig`):** Die Stufen des Abs 7 und des Abs 8 verteilen den Betrag vollständig.
* **Reihenfolge (`stufen_reihenfolge`):** Erst die Tilgung (Z 1, 2, 2a), dann die Beiträge für fünf Jahre, danach die Rücklagen.
* **Höchstens 15 Jahre (`abs5a_hoechstens_fuenfzehn`):** Die unberücksichtigte Abnahme ist auf 15 Jahre begrenzt.

**Annahmen:** Geld in Cent, Jahre ganzzahlig. Die Regeln gelten für Sachverhalte ab dem 1. Jänner 2016 (Art. 4 Abs 1q, § 14 Abs 5 und 8 idF 157/2015); Abs 7 und 9 ohne Zeitangabe.

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`verteilung8Nach`, `verteilung8`): 27 gültig, 27 getötet, 0 überlebt.

## Nicht modelliert

@nicht-modelliert p14/abs5b/satz1: Verordnungsermächtigung an den Bundesminister ohne prüfbare Voraussetzung; die Verordnung ist nicht Gegenstand.
@nicht-modelliert p14/abs5b/z1: Inhalt der Verordnung (sachgerechte Festlegung der Beträge), ohne Zahl oder Frist.
@nicht-modelliert p14/abs5b/z2: Inhalt der Verordnung (Zweckmäßigkeit der Maßnahmen), ohne Zahl oder Frist.
@nicht-modelliert p14/abs5b/z3: Inhalt der Verordnung (Vorteile für Mieter), ohne Zahl oder Frist.
@nicht-modelliert p14/abs5b/s1: Anhörung der Revisionsverbände im Verordnungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 Abs 5a bis 9 WGG (Verwendung der Entgeltbestandteile), OGH RS0132366 | `verwendung7_vollstaendig`, `stufen_reihenfolge`, `verteilung8_vollstaendig`, `abs5a_hoechstens_fuenfzehn`

namespace AustrianLawLean.WGG.Entgeltverwendung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 14 Abs 5a: Senkung des Verbrauchs -/

/-- § 14 Abs 5a Satz 1: Von Abs 1 Satz 2 mit Z 7 (und den Regeln des HeizKG) kann abgewichen werden, wenn aus
    verbrauchsabhängigen Bestandteilen Aufwendungen zur Senkung des Verbrauchs gedeckt werden sollen; sonst sagt der Satz nichts.

    @key p14/abs5a/satz1 -/
def abweichungZulaessig (verbrauchsabhaengig zurSenkungDesVerbrauchs : Bool) : Wertung :=
  if verbrauchsabhaengig && zurSenkungDesVerbrauchs then .ja else .offen

/-- § 14 Abs 5a Satz 2: Die Abnahme der zugrunde liegenden Kosten darf so lange unberücksichtigt bleiben, wie es zur Deckung der
    Aufwendungen erforderlich ist, höchstens 15 Jahre.

    @key p14/abs5a/satz2 -/
def unberuecksichtigtJahre (erforderlichJahre : Nat) : Nat := min erforderlichJahre 15

/-- § 14 Abs 5a Satz 3: Bei der Festlegung der gleichbleibenden Beträge auf Grund der Jahrespauschalverrechnung können
    Geldwertänderungen berücksichtigt werden.

    @key p14/abs5a/satz3 -/
def geldwertBeiPauschale (jahrespauschalverrechnung : Bool) : Wertung := if jahrespauschalverrechnung then .ja else .offen

theorem abs5a_hoechstens_fuenfzehn (j : Nat) : unberuecksichtigtJahre j ≤ 15 ∧ unberuecksichtigtJahre j ≤ j := by
  unfold unberuecksichtigtJahre; omega

theorem abs5a_beispiele :
    unberuecksichtigtJahre 14 = 14 ∧ unberuecksichtigtJahre 15 = 15 ∧ unberuecksichtigtJahre 16 = 15 ∧
    abweichungZulaessig true true = .ja ∧ abweichungZulaessig true false = .offen ∧ abweichungZulaessig false true = .offen ∧
    geldwertBeiPauschale true = .ja ∧ geldwertBeiPauschale false = .offen := by decide

/-! ## § 14 Abs 6: rückzuzahlende Mittel zur Senkung des Entgelts -/

/-- § 14 Abs 6: Mittel zur Senkung des Entgelts, die rückzuzahlen sind, sind betragsmindernd zu berücksichtigen; ab dem vereinbarten
    Rückzahlungszeitpunkt kann die Tilgungs- und Zinsrate angerechnet werden.

    @key p14/abs6 -/
def entgeltMitAbs6 (bruttoCent senkungCent rueckzahlungsrateCent : Nat) (abRueckzahlung : Bool) : Nat :=
  bruttoCent - senkungCent + if abRueckzahlung then rueckzahlungsrateCent else 0

theorem abs6_beispiel : entgeltMitAbs6 1000 200 50 false = 800 ∧ entgeltMitAbs6 1000 200 50 true = 850 := by decide

/-! ## § 14 Abs 7: Beträge nach Ende der Tilgung -/

/-- § 14 Abs 7 Satz 1: Beträge nach Abs 1 Z 1 und 2, die nicht mehr zur Tilgung und Verzinsung verwendet werden, können unverändert
    der Entgeltberechnung zugrunde gelegt werden.

    @key p14/abs7/satz1 -/
def weiterZugrundeLegbar (nochZurTilgungVerwendet : Bool) : Wertung := if nochZurTilgungVerwendet then .offen else .ja

/-- Die offenen Verpflichtungen, die die Stufen des Abs 7 bedienen, in Cent. -/
structure Stufenlage where
  restFremdmittelCent : Nat
  /-- Z 1: ‚soweit Vertragsbestimmungen dem nicht entgegenstehen‘. -/
  vertragStehtEntgegen : Bool
  restOeffentlicheDarlehenCent : Nat
  restEigenmittelErhaltungCent : Nat
  /-- Jahre seit Beginn der Verwendung nach Z 3. -/
  jahreSeitZ3 : Nat
  /-- Gemeinnützige Verwaltungsvereinigung nach § 39 Abs 3: § 14 Abs 7 Z 4 gilt nicht. -/
  verwaltungsvereinigung : Bool
  deriving DecidableEq, Repr

/-- Die Aufteilung eines Betrags auf die Stufen. -/
structure Verteilung7 where
  z1 : Nat
  z2 : Nat
  z2a : Nat
  z3 : Nat
  z4 : Nat
  /-- Rest, für den das Gesetz nichts bestimmt (Z 4 gilt für Verwaltungsvereinigungen nicht). -/
  nichtGeregelt : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 7 Satz 2 mit Z 1 bis 4 (unbeschadet Abs 6): erst verstärkte Tilgung anderer Fremdmittel (soweit vertraglich möglich),
    dann der öffentlichen Darlehen, dann der Eigenmitteleinsätze für Erhaltung und Verbesserung, dann für fünf Jahre die nicht
    verbrauchten Beiträge, danach die Rücklagen (nicht bei Verwaltungsvereinigungen, § 39 Abs 3).

    @key p14/abs7/satz2 p14/abs7/z1 p14/abs7/z2 p14/abs7/z2a p14/abs7/z3 p14/abs7/z4 -/
def verwendung7 (betrag : Nat) (l : Stufenlage) : Verteilung7 :=
  let a1 := if l.vertragStehtEntgegen then 0 else min betrag l.restFremdmittelCent
  let a2 := min (betrag - a1) l.restOeffentlicheDarlehenCent
  let a2a := min (betrag - a1 - a2) l.restEigenmittelErhaltungCent
  let rest := betrag - a1 - a2 - a2a
  if l.jahreSeitZ3 < 5 then ⟨a1, a2, a2a, rest, 0, 0⟩
  else if l.verwaltungsvereinigung then ⟨a1, a2, a2a, 0, 0, rest⟩
  else ⟨a1, a2, a2a, 0, rest, 0⟩

/-- Die Stufen und der nicht geregelte Rest ergeben zusammen den Betrag. -/
theorem verwendung7_vollstaendig (b : Nat) (l : Stufenlage) :
    let v := verwendung7 b l
    v.z1 + v.z2 + v.z2a + v.z3 + v.z4 + v.nichtGeregelt = b := by
  dsimp only
  unfold verwendung7
  split <;> split <;> (try split) <;> simp only <;> omega

/-- Reihenfolge und Fünfjahresgrenze beidseitig, mit Vertragsvorbehalt und Verwaltungsvereinigung. -/
theorem stufen_reihenfolge :
    verwendung7 1000 ⟨300, false, 200, 100, 0, false⟩ = ⟨300, 200, 100, 400, 0, 0⟩ ∧
    verwendung7 1000 ⟨300, true, 200, 100, 0, false⟩ = ⟨0, 200, 100, 700, 0, 0⟩ ∧
    verwendung7 1000 ⟨300, false, 200, 100, 4, false⟩ = ⟨300, 200, 100, 400, 0, 0⟩ ∧
    verwendung7 1000 ⟨300, false, 200, 100, 5, false⟩ = ⟨300, 200, 100, 0, 400, 0⟩ ∧
    verwendung7 1000 ⟨300, false, 200, 100, 5, true⟩ = ⟨300, 200, 100, 0, 0, 400⟩ ∧
    verwendung7 100 ⟨300, false, 200, 100, 0, false⟩ = ⟨100, 0, 0, 0, 0, 0⟩ ∧
    weiterZugrundeLegbar false = .ja ∧ weiterZugrundeLegbar true = .offen := by decide

/-! ## § 14 Abs 8: Entgelt für sonstige Räumlichkeiten -/

/-- Die Verteilung des Entgelts nach § 14 Abs 8. -/
structure Verteilung8 where
  verwaltung : Nat
  betriebskosten : Nat
  herstellung : Nat
  erhaltungsbeitraege : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 8 Z 1: Worauf sich die 25 vH ‚des Entgelts‘ beziehen; der Text sagt es nicht eindeutig. -/
inductive Bezug8 where
  /-- Auf das ganze Entgelt (Wortlaut der Z 1), höchstens auf den Rest nach den Verwaltungskosten. -/
  | ganzesEntgelt
  /-- Auf den Rest nach Deckung der Verwaltungskosten (Einleitungssatz: ‚nach Deckung deren Verwaltungskosten‘). -/
  | restNachVerwaltung
  deriving DecidableEq, Repr

/-- § 14 Abs 8 nach einer Lesart (`Bezug8`): Nach Deckung der Verwaltungskosten (laut Verordnung nach § 13 Abs 3) gehen 25 vH zu den
    Betriebskosten, der Rest zu den Herstellungskosten (soweit noch offen) und danach zu den nicht verbrauchten Beiträgen
    (abgerundet). Bleibt nach den Verwaltungskosten weniger als 25 vH des ganzen Entgelts, gehen nur dieser Rest zu den
    Betriebskosten.

    @key p14/abs8/satz1 p14/abs8/z1 p14/abs8/z2 p14/abs8/z3 -/
def verteilung8Nach (bezug : Bezug8) (entgeltCent verwaltungCent offeneHerstellungCent : Nat) : Verteilung8 :=
  let v := min entgeltCent verwaltungCent
  let netto := entgeltCent - v
  let bk := match bezug with
    | .ganzesEntgelt => min (entgeltCent * 25 / 100) netto
    | .restNachVerwaltung => netto * 25 / 100
  let h := min (netto - bk) offeneHerstellungCent
  ⟨v, bk, h, netto - bk - h⟩

/-- § 14 Abs 8 für das nach § 13 Abs 5 geleistete Entgelt: die Verteilung, wenn beide Lesarten (`Bezug8`) dasselbe ergeben, sonst
    `none` (keine Zahl steht fest). Für anderes Entgelt sagt der Absatz nichts (`none`).

    @key p14/abs8/satz1 p14/abs8/z1 -/
def verteilung8 (entgeltNach13Abs5 : Bool) (entgeltCent verwaltungCent offeneHerstellungCent : Nat) : Option Verteilung8 :=
  let ganz := verteilung8Nach .ganzesEntgelt entgeltCent verwaltungCent offeneHerstellungCent
  if entgeltNach13Abs5 && ganz == verteilung8Nach .restNachVerwaltung entgeltCent verwaltungCent offeneHerstellungCent then some ganz
  else none

theorem verteilung8_vollstaendig (bz : Bezug8) (e v h : Nat) :
    let t := verteilung8Nach bz e v h
    t.verwaltung + t.betriebskosten + t.herstellung + t.erhaltungsbeitraege = e := by
  cases bz <;> simp only [verteilung8Nach] <;> omega

theorem verteilung8_beispiele :
    verteilung8Nach .restNachVerwaltung 1100 100 500 = ⟨100, 250, 500, 250⟩ ∧
    verteilung8Nach .ganzesEntgelt 1100 100 500 = ⟨100, 275, 500, 225⟩ ∧
    verteilung8Nach .restNachVerwaltung 1100 100 5000 = ⟨100, 250, 750, 0⟩ ∧
    verteilung8Nach .ganzesEntgelt 1000 900 5000 = ⟨900, 100, 0, 0⟩ ∧
    verteilung8Nach .ganzesEntgelt 50 100 500 = ⟨50, 0, 0, 0⟩ ∧
    verteilung8 true 1100 100 500 = none ∧ verteilung8 true 1100 0 500 = some ⟨0, 275, 500, 325⟩ ∧
    verteilung8 true 50 100 500 = some ⟨50, 0, 0, 0⟩ ∧ verteilung8 false 1100 0 500 = none := by decide

/-! ## § 14 Abs 9: Mehrerträge -/

/-- Grundlage, auf der die Entgelte berechnet sind (§ 14 Abs 9 Z 1 und 2). -/
inductive Berechnung9 where
  /-- § 13 Abs 6, § 14 Abs 7a oder § 39 Abs 18 Z 2. -/
  | wiedervermietungOderAuslauf
  /-- § 13 Abs 4 oder, für Geschäftsräume, Abs 5. -/
  | vergleichsentgelt
  | andere
  deriving DecidableEq, Repr

/-- Wohin Mehrerträge gehen. -/
inductive Ziel9 where
  | erhaltungsbeitraegeDannRuecklage
  | ruecklage
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14 Abs 9: Mehrerträge, die keiner sonstigen Verwendungsregel unterliegen: bei Z 1 für fünf Jahre den Beiträgen und danach den
    Rücklagen, bei Z 2 den Rücklagen. Unterliegt der Ertrag sonst einer Regel oder ist die Berechnung eine andere, sagt der Absatz
    nichts.

    @key p14/abs9/satz1 p14/abs9/z1 p14/abs9/z2 p14/abs9/s1 -/
def mehrertrag (sonstigeRegel : Bool) : Berechnung9 → Ziel9
  | .wiedervermietungOderAuslauf => if sonstigeRegel then .nichtGeregelt else .erhaltungsbeitraegeDannRuecklage
  | .vergleichsentgelt => if sonstigeRegel then .nichtGeregelt else .ruecklage
  | .andere => .nichtGeregelt

theorem mehrertrag_faelle :
    mehrertrag false .wiedervermietungOderAuslauf = .erhaltungsbeitraegeDannRuecklage ∧ mehrertrag false .vergleichsentgelt = .ruecklage ∧
    mehrertrag true .vergleichsentgelt = .nichtGeregelt ∧ mehrertrag true .wiedervermietungOderAuslauf = .nichtGeregelt ∧
    mehrertrag false .andere = .nichtGeregelt := by decide

end AustrianLawLean.WGG.Entgeltverwendung
