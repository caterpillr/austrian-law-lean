import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung
import AustrianLawLean.UGB.SchifferLadungVerbodmung
import AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter

/-!
# Große Haverei: Pfandrecht, persönliche Haftung, Sicherheit, Dispache und gleichgestellte Verluste (§§ 725 bis 733 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 725 (`NOR12022262`), § 726 (`NOR12022263`), § 727 (`NOR12022264`), § 728 (`NOR12022265`), § 729 (`NOR12022266`), § 730 (`NOR12022267`), § 731 (`NOR12022268`), § 732 (`NOR12022269`), § 733 (`NOR12022270`).

Zur Gerichtszuständigkeit früher § 149 des Gesetzes über die Angelegenheiten der freiwilligen Gerichtsbarkeit, FGG (Gesetzesnummer `10001708`): § 149 (`NOR12022591`), außer Kraft seit Ablauf des 31. Dezember 1999.

Fünftes Buch ‚Seehandel‘, Siebenter Abschnitt ‚Haverei‘: wie die Beiträge gesichert werden und wer die Rechnung aufmacht. Laut RIS in Kraft seit 1. 3. 1939, § 732 seit 1. 1. 1940; frühere Fassungen sind nicht gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10; RIS-Anmerkung zu § 662: keine österreichischen Häfen). Beträge in Cent.

**Heutige Zuständigkeit zum § 729:** § 149 des Gesetzes über die freiwillige Gerichtsbarkeit (dRGBl. S 189/1898) wies die Verrichtungen zur Dispache dem Gericht am Verteilungsort zu; er steht laut RIS seit Ablauf des 31. Dezember 1999 nicht mehr in Geltung (aufgehoben durch BGBl. I Nr. 191/1999). Die RIS-Volltextsuche nach ‚Dispache‘ und ‚Dispacheur‘ in BrKons fand keine geltende Zuständigkeitsregel. Zwei geltende Bestimmungen helfen weiter: Nach § 104a der Jurisdiktionsnorm (`NOR12020894`) sind in Geschäften außer Streitsachen, soweit nicht anderes bestimmt ist, die Bezirksgerichte sachlich zuständig. Und § 87 des Gesetzes betreffend die privatrechtlichen Verhältnisse der Binnenschiffahrt (dRGBl. S 868/1898, Gesetzesnummer `10011191`, `NOR12144159`) regelt für die Binnen-Dispache, dass bei Fehlen eines ‚für Havereifälle bei der Binnen- oder Seeschiffahrt‘ ein für allemal bestellten Dispacheurs das Amtsgericht auf Antrag eine Person besonders bestellt. Für die See ist damit nur die örtliche Zuständigkeit offen; sie ist hier nicht modelliert.

Zitate:
* **§ 725 UGB:**
  * § 725 Satz 1: „Die Vergütungsberechtigten haben wegen der von dem Schiffe und der Fracht zu entrichtenden Beiträge die Rechte von Schiffsgläubigern.“
  * § 725 Satz 2: „Auch in Ansehung der beitragspflichtigen Güter steht ihnen an den einzelnen Gütern wegen des von diesen zu entrichtenden Beitrags ein Pfandrecht zu.“
  * § 725 Satz 3: „Das Pfandrecht kann jedoch nach der Auslieferung der Güter nicht zum Nachteile des dritten Erwerbers, welcher den Besitz in gutem Glauben erlangt hat, geltend gemacht werden.“
* **§ 726 UGB:**
  * § 726 Abs 1: „Eine persönliche Verpflichtung zur Entrichtung des Beitrags wird durch den Havereifall an sich nicht begründet.“
  * § 726 Abs 2: „Der Empfänger beitragspflichtiger Güter wird jedoch, wenn ihm bei der Annahme der Güter bekannt ist, daß davon ein Beitrag zu entrichten ist, für den letzteren bis zu dem Werte, welchen die Güter zur Zeit ihrer Auslieferung haben, insoweit persönlich verpflichtet, als der Beitrag, falls die Auslieferung nicht erfolgt wäre, aus den Gütern hätte geleistet werden können.“
* **§ 727 UGB:**
  * § 727: „Die Feststellung und Verteilung der Schäden erfolgt an dem Bestimmungsort und, wenn dieser nicht erreicht wird, in dem Hafen, wo die Reise endet.“
* **§ 728 UGB:**
  * § 728 Abs 1 Satz 1: „Der Schiffer ist verpflichtet, die Aufmachung der Dispache ohne Verzug zu veranlassen.“
  * § 728 Abs 1 Satz 2: „Handelt er dieser Verpflichtung zuwider, so macht er sich jedem Beteiligten verantwortlich.“
  * § 728 Abs 2: „Wird die Aufmachung der Dispache nicht rechtzeitig veranlaßt, so kann jeder Beteiligte die Aufmachung in Antrag bringen und betreiben.“
* **§ 729 UGB:**
  * § 729 Abs 1: „Im Gebiete dieses Gesetzbuchs wird die Dispache durch die ein für allemal bestellten oder in deren Ermangelung durch die vom Gerichte besonders ernannten Personen (Dispacheure) aufgemacht.“
  * § 729 Abs 2: „Jeder Beteiligte ist verpflichtet, die zur Aufmachung der Dispache erforderlichen Urkunden, soweit er sie zu seiner Verfügung hat, namentlich Chartepartien, Konnossemente und Fakturen, dem Dispacheur mitzuteilen.“
* **§ 730 UGB:**
  * § 730: „Für die von dem Schiffe zu leistenden Beiträge ist den Ladungsbeteiligten Sicherheit zu bestellen, bevor das Schiff den Hafen verlassen darf, in welchem nach § 727 die Feststellung und Verteilung der Schäden zu erfolgen hat.“
* **§ 731 UGB:**
  * § 731 Abs 1: „Der Schiffer darf Güter, auf denen Havereibeiträge haften, vor der Berichtigung oder Sicherstellung der letzteren (§ 615) nicht ausliefern, widrigenfalls er, unbeschadet der Haftung der Güter, für die Beiträge persönlich verantwortlich wird.“
  * § 731 Abs 2: „Hat der Reeder die Handlungsweise des Schiffers angeordnet, so kommen die Vorschriften des § 512, Abs. 2, 3, zur Anwendung.“
  * § 731 Abs 3 Satz 1: „Das an den beitragspflichtigen Gütern den Vergütungsberechtigten zustehende Pfandrecht wird für diese durch den Verfrachter ausgeübt.“
  * § 731 Abs 3 Satz 2: „Die Geltendmachung des Pfandrechts durch den Verfrachter erfolgt nach Maßgabe der Vorschriften, die für das Pfandrecht des Verfrachters wegen der Fracht und der Auslagen gelten.“
* **§ 732 UGB:**
  * § 732 Abs 1: „Hat der Schiffer zur Fortsetzung der Reise, jedoch zum Zwecke einer nicht zur großen Haverei gehörenden Aufwendung, die Ladung verbodmet oder über einen Teil der Ladung durch Verkauf oder Verwendung verfügt, so ist der Verlust, den ein Ladungsbeteiligter dadurch erleidet, daß er wegen seiner Ersatzansprüche aus Schiff und Fracht gar nicht oder nicht vollständig befriedigt werden kann (§§ 540, 541) von sämtlichen Ladungsbeteiligten nach den Grundsätzen der großen Haverei zu tragen.“
  * § 732 Abs 2 Satz 1: „Bei der Ermittelung des Verlustes ist im Verhältnisse zu den Ladungsbeteiligten in allen Fällen, namentlich auch im Falle des § 541, Abs. 2, Satz 2, die im § 711 bezeichnete Vergütung maßgebend.“
  * § 732 Abs 2 Satz 2: „Mit dem Werte, durch welchen diese Vergütung bestimmt wird, tragen die verkauften Güter auch zu einer etwa eintretenden großen Haverei bei (§ 718).“
* **§ 733 UGB:**
  * § 733: „Die in den Fällen der §§ 635, 732 zu entrichtenden Beiträge und eintretenden Vergütungen stehen in allen rechtlichen Beziehungen den Beiträgen und Vergütungen in den Fällen der großen Haverei gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 725 bis 733: 0 Treffer; außerdem die Suchworte ‚Haverei‘, ‚Havarei‘, ‚Havarie‘, ‚große Haverei‘, ‚Dispache‘, ‚Schiffszusammenstoß‘, ‚Zusammenstoß UND Schiffe‘, ‚Schiffskollision‘, ‚Bergelohn‘, ‚Hilfslohn‘, ‚Seenot‘ und ‚Hilfeleistung UND Seenot‘ in Rechtssätzen und Entscheidungstexten der Justiz, des VwGH und des VfGH (die Entscheidungstexte der Justiz ohne Normfilter). ‚Dispache‘ steht einmal in einem Entscheidungstext (OGH 7 Ob 42/88, 15. 12. 1988) in einer Versicherungsklausel. Zu den §§ 725 bis 733 wurde keine Entscheidung gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 725 Satz 3 schützt nur den gutgläubigen Dritterwerber; § 623 Abs 2, auf den § 731 Abs 3 Satz 2 verweist, verlangt nach der Ablieferung überhaupt, dass das Gut noch beim Empfänger ist. Wie sich beides zueinander verhält, sagt der Text nicht; das Modell verlangt beide.
* § 726 Abs 2 begrenzt die persönliche Haftung des Empfängers doppelt, durch den Wert bei Auslieferung und durch das, was aus den Gütern hätte geleistet werden können. Wer den zweiten Wert ermittelt, sagt der Text nicht (Eingabe).
* § 730 sagt nur, dass Sicherheit vor dem Verlassen des Hafens zu bestellen ist; ob sie bestellt werden muss, wenn der Vergütungsberechtigte verzichtet, sagt er nicht.
* § 731 Abs 2 verweist auf § 512 Abs 2 und 3. Die dort genannten ‚übrigen Personen‘ sind andere als die Vergütungsberechtigten; das Modell wendet den Verweis auf die Vergütungsberechtigten an.
* § 732 Abs 1 setzt voraus, dass der Ladungsbeteiligte ‚gar nicht oder nicht vollständig‘ befriedigt werden kann; wie das festzustellen ist, sagt er nicht (Eingabe).

## Befunde

* **Pfandrecht nach der Auslieferung (`pfandrecht_725_731_ausschluss`, `pfandrecht_dreissigtage_731`):** Gegen den gutgläubigen dritten Erwerber nicht; sonst nur, wenn binnen dreißig Tagen geklagt wird und das Gut noch beim Empfänger ist.
* **Sicherheit vor dem Auslaufen (`sicherheit_730_731`):** Nur wenn das Schiff Beiträge schuldet, hindert fehlende Sicherheit das Auslaufen.
* **Persönliche Haftung (`haftung_726_hoechstens`, `haftung_726_werte`):** Nur bei Kenntnis des Beitrags, höchstens der Beitrag, der Wert bei Auslieferung und das aus den Gütern Leistbare.
* **Auslieferungsverbot (`verbot_731_und_615`):** Wo der Schiffer nicht ausliefern darf, ist auch der Verfrachter nach § 615 nicht zur früheren Auslieferung verpflichtet.
* **Verlust aus Verbodmung oder Verkauf (`verlust_732_gegen_reinerloes`):** Maßgebend ist die Vergütung des § 711, auch wenn nach § 541 Abs 2 ein höherer Reinerlös an ihre Stelle träte.

**Annahmen:**
* ‚Ohne Verzug‘, ‚rechtzeitig‘, ‚erforderlich‘ und ‚guter Glaube‘ sind Wertungen des Aufrufers.

## Nicht modelliert

* @nicht-modelliert 10001702/p733/t1: Gleichstellung der Beiträge und Vergütungen in den Fällen der §§ 635 und 732 ohne eigene Rechtsfolge in diesem Titel; sie werden als Beträge mit denselben Funktionen zu §§ 716 bis 731 gerechnet, wie die der großen Haverei.
* Aufmachung und Bestätigung der Dispache, Gerichtsverfahren (früher §§ 149 bis 158 des Gesetzes über die freiwillige Gerichtsbarkeit, außer Kraft) und die Haftungsfolge des § 728 Abs 1 Satz 2 der Höhe nach.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 725 bis 733 UGB (große Haverei: Pfandrecht und persönliche Haftung, Dispache, Sicherheit vor dem Auslaufen, Auslieferungsverbot, Verlust aus Verbodmung oder Verkauf) | `pfandrecht_725_731_ausschluss`, `haftung_726_hoechstens`, `verbot_731_und_615`, `verlust_732_gegen_reinerloes`

namespace AustrianLawLean.UGB.HavereiSicherheitDispache

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## § 725: Rechte der Vergütungsberechtigten -/

/-- Von wem der Beitrag zu entrichten ist. -/
inductive Schuldner725 where
  | schiff
  | fracht
  | gueter
  deriving DecidableEq, Repr

/-- Das Sicherungsrecht. -/
inductive Sicherung where
  | rechteEinesSchiffsglaeubigers
  | pfandrechtAnDenGuetern
  deriving DecidableEq, Repr

/-- § 725 Satz 1 und 2: Wegen der Beiträge von Schiff und Fracht die Rechte von Schiffsgläubigern, an den beitragspflichtigen Gütern ein Pfandrecht wegen des von ihnen zu entrichtenden Beitrags.
    @key 10001702/p725/t1/satz1, 10001702/p725/t1/satz2 -/
def sicherung725 (s : Schuldner725) : Sicherung :=
  match s with
  | .schiff | .fracht => .rechteEinesSchiffsglaeubigers
  | .gueter => .pfandrechtAnDenGuetern

/-- § 725 Satz 3 und § 731 Abs 3 Satz 2 mit § 623 Abs 2: Ob das Pfandrecht an den Gütern (noch) geltend gemacht werden kann. Satz 3 schließt es nach der Auslieferung gegenüber dem dritten Erwerber aus, der den Besitz in gutem Glauben erlangt hat. Nach der Ablieferung besteht es außerdem nur fort, wenn es binnen dreißig Tagen nach deren Beendigung gerichtlich geltend gemacht wird und das Gut noch im Besitz des Empfängers ist (`ZeitfrachtPfandrechtVerfrachter.pfandrechtNachAblieferung`). Vor der Auslieferung sind die Daten ohne Bedeutung. Daten vor dem 1. 1. 2000 werden nach der Ablieferung nicht gerechnet (`offen`).
    @key 10001702/p725/t1/satz3, 10001702/p731/abs3/satz2 -/
def pfandrechtGeltendZuMachen (ausgeliefert dritterErwerber besitzInGutemGlauben : Wertung) (beendigungDerAblieferung stichtag : Datum)
    (gerichtlichGeltendGemachtAm : Option Datum) (gutImBesitzDesEmpfaengers : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht (Wertung.und ausgeliefert (Wertung.und dritterErwerber besitzInGutemGlauben)))
    (Wertung.oder (Wertung.nicht ausgeliefert) (ZeitfrachtPfandrechtVerfrachter.pfandrechtNachAblieferung
      beendigungDerAblieferung stichtag gerichtlichGeltendGemachtAm gutImBesitzDesEmpfaengers))

/-- **Befund (§ 725 Satz 3):** Nach der Auslieferung ist das Pfandrecht gegenüber dem gutgläubigen dritten Erwerber ausgeschlossen, gleich wann geklagt wurde; vor der Auslieferung besteht es. -/
theorem pfandrecht_725_731_ausschluss (b s : Datum) (g : Option Datum) (w d x : Wertung) :
    pfandrechtGeltendZuMachen .ja .ja .ja b s g w = .nein ∧ pfandrechtGeltendZuMachen .nein d x b s g w = .ja ∧
    sicherung725 .schiff = .rechteEinesSchiffsglaeubigers ∧ sicherung725 .fracht = .rechteEinesSchiffsglaeubigers ∧
    sicherung725 .gueter = .pfandrechtAnDenGuetern := by
  refine ⟨?_, ?_, rfl, rfl, rfl⟩
  · simp [pfandrechtGeltendZuMachen, Wertung.und, Wertung.nicht]
  · cases d <;> cases x <;> simp [pfandrechtGeltendZuMachen, Wertung.und, Wertung.nicht, Wertung.oder]

/-- **Befund (§ 731 Abs 3 Satz 2, § 623 Abs 2):** Ausgeliefert, kein dritter Erwerber, nie geklagt: nach Ablauf der dreißig Tage ist das Pfandrecht erloschen; rechtzeitige Klage erhält es, solange das Gut beim Empfänger ist. -/
theorem pfandrecht_dreissigtage_731 :
    pfandrechtGeltendZuMachen .ja .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ none .ja = .nein ∧
    pfandrechtGeltendZuMachen .ja .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ none .ja = .offen ∧
    pfandrechtGeltendZuMachen .ja .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) .ja = .ja ∧
    pfandrechtGeltendZuMachen .ja .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 2⟩) .ja = .nein ∧
    pfandrechtGeltendZuMachen .ja .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) .nein = .nein ∧
    pfandrechtGeltendZuMachen .ja .ja .offen ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) .ja = .offen ∧
    pfandrechtGeltendZuMachen .offen .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) .ja = .ja ∧
    pfandrechtGeltendZuMachen .offen .nein .nein ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ none .ja = .offen := by decide +kernel

/-! ## § 726: Persönliche Haftung -/

/-- § 726 Abs 1 und 2: Der Havereifall an sich begründet keine persönliche Pflicht (`some 0`). Der Empfänger beitragspflichtiger Güter, der bei der Annahme weiß, dass ein Beitrag davon zu entrichten ist, haftet für ihn persönlich bis zum Wert der Güter bei der Auslieferung und soweit der Beitrag ohne Auslieferung aus den Gütern hätte geleistet werden können. Bei offener Kenntnis steht der Betrag nur fest, wenn er null ist.
    @key 10001702/p726/abs1, 10001702/p726/abs2 -/
def persoenlicheHaftungCent (empfaenger : Bool) (kenntnisBeiAnnahme : Wertung)
    (beitragCent wertBeiAuslieferungCent ausGueternLeistbarCent : Nat) : Option Nat :=
  if empfaenger then
    let hoechst := min beitragCent (min wertBeiAuslieferungCent ausGueternLeistbarCent)
    match kenntnisBeiAnnahme with
    | .ja => some hoechst
    | .nein => some 0
    | .offen => if hoechst = 0 then some 0 else none
  else some 0

theorem haftung_726_hoechstens (e : Bool) (k : Wertung) (b w l x : Nat) (h : persoenlicheHaftungCent e k b w l = some x) :
    x ≤ b ∧ x ≤ w ∧ x ≤ l := by
  unfold persoenlicheHaftungCent at h
  cases e <;> cases k <;> simp at h <;> omega

theorem haftung_726_werte :
    persoenlicheHaftungCent true .ja 100 80 60 = some 60 ∧ persoenlicheHaftungCent true .ja 100 80 90 = some 80 ∧
    persoenlicheHaftungCent true .ja 50 80 90 = some 50 ∧ persoenlicheHaftungCent true .nein 100 80 60 = some 0 ∧
    persoenlicheHaftungCent true .offen 100 80 60 = none ∧ persoenlicheHaftungCent true .offen 100 80 0 = some 0 ∧
    persoenlicheHaftungCent false .ja 100 80 60 = some 0 := by decide

/-! ## §§ 727 bis 729: Die Dispache -/

/-- Wo festgestellt und verteilt wird. -/
inductive Verteilungsort where
  | bestimmungsort
  | hafenDesReiseendes
  | offen
  deriving DecidableEq, Repr

/-- § 727: Am Bestimmungsort, und wenn er nicht erreicht wird, in dem Hafen, wo die Reise endet.
    @key 10001702/p727/t1 -/
def verteilungsort727 (bestimmungsortErreicht : Wertung) : Verteilungsort :=
  match bestimmungsortErreicht with
  | .ja => .bestimmungsort
  | .nein => .hafenDesReiseendes
  | .offen => .offen

/-- § 728 Abs 1: Der Schiffer hat die Aufmachung ohne Verzug zu veranlassen; tut er es nicht, macht er sich jedem Beteiligten verantwortlich (`ja`); sonst sagt Satz 2 nichts.
    @key 10001702/p728/abs1/satz1, 10001702/p728/abs1/satz2 -/
def schifferVerantwortlich728 (ohneVerzugVeranlasst : Wertung) : Wertung :=
  if ohneVerzugVeranlasst = .nein then .ja else .offen

/-- § 728 Abs 2: Wird die Aufmachung nicht rechtzeitig veranlasst, kann jeder Beteiligte sie beantragen und betreiben; sonst sagt Abs 2 nichts.
    @key 10001702/p728/abs2 -/
def beteiligterKannBetreiben (rechtzeitigVeranlasst beteiligter : Wertung) : Wertung :=
  if Wertung.und (Wertung.nicht rechtzeitigVeranlasst) beteiligter = .ja then .ja else .offen

/-- Wer die Dispache aufmacht. -/
inductive Dispacheur where
  | dieFuerImmerBestellten
  | vomGerichtBesondersErnannte
  | offen
  deriving DecidableEq, Repr

/-- § 729 Abs 1: Die ein für allemal bestellten Dispacheure, in deren Ermangelung die vom Gericht besonders ernannten.
    @key 10001702/p729/abs1 -/
def dispacheur729 (bestellteVorhanden : Wertung) : Dispacheur :=
  match bestellteVorhanden with
  | .ja => .dieFuerImmerBestellten
  | .nein => .vomGerichtBesondersErnannte
  | .offen => .offen

/-- § 729 Abs 2: Jeder Beteiligte hat die zur Aufmachung erforderlichen Urkunden mitzuteilen, soweit er sie zu seiner Verfügung hat; die Zahl der zu liefernden ist die der erforderlichen, die er hat.
    @key 10001702/p729/abs2 -/
def mitzuteilendeUrkunden {α : Type} [DecidableEq α] (erforderlich zurVerfuegung : List α) : List α :=
  erforderlich.filter (zurVerfuegung.contains ·)

theorem dispache_727_729 :
    verteilungsort727 .ja = .bestimmungsort ∧ verteilungsort727 .nein = .hafenDesReiseendes ∧ verteilungsort727 .offen = .offen ∧
    schifferVerantwortlich728 .nein = .ja ∧ schifferVerantwortlich728 .ja = .offen ∧ schifferVerantwortlich728 .offen = .offen ∧
    beteiligterKannBetreiben .nein .ja = .ja ∧ beteiligterKannBetreiben .ja .ja = .offen ∧ beteiligterKannBetreiben .nein .nein = .offen ∧
    dispacheur729 .ja = .dieFuerImmerBestellten ∧ dispacheur729 .nein = .vomGerichtBesondersErnannte ∧ dispacheur729 .offen = .offen ∧
    mitzuteilendeUrkunden [1, 2, 3] [3, 1, 9] = [1, 3] ∧ mitzuteilendeUrkunden [1, 2] [9] = [] := by decide

/-! ## §§ 730 und 731: Sicherheit und Auslieferung -/

/-- § 730: Für die von dem Schiff zu leistenden Beiträge ist den Ladungsbeteiligten Sicherheit zu bestellen, bevor das Schiff den Hafen des § 727 verlassen darf: Schuldet das Schiff Beiträge und ist keine Sicherheit bestellt, hindert § 730 das Auslaufen (`ja`); mit Sicherheit hindert er nicht (`nein`); ohne Schiffsbeitrag und in anderen Häfen sagt er nichts (`offen`).
    @key 10001702/p730/t1 -/
def auslaufenGehindert730 (imHafenDer727Verteilung schiffSchuldetBeitraege sicherheitBestellt : Wertung) : Wertung :=
  if imHafenDer727Verteilung ≠ .ja then .offen
  else if sicherheitBestellt = .ja then .nein
  else if schiffSchuldetBeitraege = .ja then Wertung.nicht sicherheitBestellt
  else .offen

/-- § 731 Abs 1: Der Schiffer darf Güter mit Havereibeiträgen vor deren Berichtigung oder Sicherstellung nicht ausliefern (`ja`: verboten).
    @key 10001702/p731/abs1 -/
def auslieferungVerboten731 (gueterMitBeitraegen beitraegeBerichtigtOderSichergestellt : Wertung) : Wertung :=
  nurJa (Wertung.und gueterMitBeitraegen (Wertung.nicht beitraegeBerichtigtOderSichergestellt))

/-- § 731 Abs 1 (Folge): Liefert der Schiffer verbotswidrig aus, wird er für die Beiträge persönlich verantwortlich; die Güter haften weiter.
    @key 10001702/p731/abs1 -/
def schifferPersoenlichVerantwortlich731 (ausgeliefert gueterMitBeitraegen beitraegeBerichtigtOderSichergestellt : Wertung) : Wertung :=
  if Wertung.und ausgeliefert (auslieferungVerboten731 gueterMitBeitraegen beitraegeBerichtigtOderSichergestellt) = .ja then .ja else .offen

/-- § 731 Abs 2: Hat der Reeder die Handlung des Schiffers angeordnet, gelten § 512 Abs 2 und 3: Der Schiffer ist nicht befreit, der Reeder persönlich verpflichtet, wenn er bei der Anweisung unterrichtet war (erster Wert: Schiffer befreit, zweiter: Reeder persönlich).
    @key 10001702/p731/abs2 -/
def anordnungDesReeders731 (angeordnet : Bool) (reederUnterrichtet : Wertung) : Wertung × Wertung :=
  (Schiffer.befreitDurchAnweisung .ladungsempfaenger angeordnet, Schiffer.reederPersoenlichVerpflichtet angeordnet reederUnterrichtet)

/-- Wer das Pfandrecht der Vergütungsberechtigten ausübt. -/
inductive Ausueber731 where
  | verfrachter
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 731 Abs 3 Satz 1: Das Pfandrecht an den beitragspflichtigen Gütern übt für die Vergütungsberechtigten der Verfrachter aus; für die Rechte an Schiff und Fracht sagt Abs 3 nichts.
    @key 10001702/p731/abs3/satz1 -/
def pfandrechtAusgeuebt731 (s : Schuldner725) : Ausueber731 :=
  match s with
  | .gueter => .verfrachter
  | .schiff | .fracht => .nichtGeregelt

/-- **Befund (§ 731 Abs 1 und § 615):** Wo dem Schiffer die Auslieferung wegen der Havereibeiträge verboten ist, ist auch der Verfrachter nicht zur früheren Auslieferung verpflichtet (§ 615 Abs 1). -/
theorem verbot_731_und_615 (g b : Wertung) (h : auslieferungVerboten731 g b = .ja) :
    BesichtigungAnzeigeFrachtzahlung.auslieferungNichtGeschuldetVorSicherung b .ja .ja = .ja := by
  cases g <;> cases b <;> simp_all [auslieferungVerboten731, nurJa, Wertung.und, Wertung.nicht,
    BesichtigungAnzeigeFrachtzahlung.auslieferungNichtGeschuldetVorSicherung, Wertung.oder]

theorem sicherheit_730_731 :
    auslaufenGehindert730 .ja .ja .nein = .ja ∧ auslaufenGehindert730 .ja .ja .ja = .nein ∧ auslaufenGehindert730 .nein .ja .nein = .offen ∧
    auslaufenGehindert730 .offen .ja .nein = .offen ∧ auslaufenGehindert730 .ja .ja .offen = .offen ∧
    auslaufenGehindert730 .ja .nein .nein = .offen ∧ auslaufenGehindert730 .ja .offen .nein = .offen ∧
    auslaufenGehindert730 .ja .nein .ja = .nein ∧
    auslieferungVerboten731 .ja .nein = .ja ∧ auslieferungVerboten731 .ja .ja = .offen ∧ auslieferungVerboten731 .nein .nein = .offen ∧
    schifferPersoenlichVerantwortlich731 .ja .ja .nein = .ja ∧ schifferPersoenlichVerantwortlich731 .nein .ja .nein = .offen ∧
    schifferPersoenlichVerantwortlich731 .ja .ja .ja = .offen ∧
    anordnungDesReeders731 true .ja = (.nein, .ja) ∧ anordnungDesReeders731 true .nein = (.nein, .offen) ∧
    anordnungDesReeders731 false .ja = (.offen, .offen) ∧
    pfandrechtAusgeuebt731 .gueter = .verfrachter ∧ pfandrechtAusgeuebt731 .schiff = .nichtGeregelt ∧
    pfandrechtAusgeuebt731 .fracht = .nichtGeregelt := by decide

/-! ## § 732: Gleichgestellte Verluste -/

/-- § 732 Abs 1: Hat der Schiffer zur Fortsetzung der Reise, aber für eine Aufwendung, die nicht zur großen Haverei gehört, die Ladung verbodmet oder Ladungsteile verkauft oder verwendet, tragen alle Ladungsbeteiligten den Verlust nach den Grundsätzen der großen Haverei (`ja`); sonst sagt § 732 nichts.
    @key 10001702/p732/abs1 -/
def nachHavereiGrundsaetzenZuTragen (zurFortsetzungDerReise nichtGrosseHaverei verbodmetVerkauftOderVerwendet : Wertung) : Wertung :=
  nurJa (Wertung.und zurFortsetzungDerReise (Wertung.und nichtGrosseHaverei verbodmetVerkauftOderVerwendet))

/-- § 732 Abs 1 und Abs 2 Satz 1: Der Verlust ist der Teil der nach § 711 bezeichneten Vergütung, den der Beteiligte nicht aus Schiff und Fracht (§§ 540, 541) befriedigt bekommt.
    @key 10001702/p732/abs1, 10001702/p732/abs2/satz1 -/
def verlust732Cent (verguetung711Cent befriedigtAusSchiffUndFrachtCent : Nat) : Nat :=
  verguetung711Cent - befriedigtAusSchiffUndFrachtCent

/-- **Befund (§ 732 Abs 2 Satz 1):** Bei Verkauf über Wert gibt § 541 Abs 2 den Reinerlös; unter den Ladungsbeteiligten bleibt es bei der Vergütung des § 711. -/
theorem verlust_732_gegen_reinerloes :
    SchifferLadungVerbodmung.ersatzwert true (some 1000) true 1500 = some 1500 ∧ verlust732Cent 1000 0 = 1000 ∧
    verlust732Cent 1000 400 = 600 ∧ verlust732Cent 1000 1200 = 0 := by decide

theorem gleichgestellte_verluste_732 :
    nachHavereiGrundsaetzenZuTragen .ja .ja .ja = .ja ∧ nachHavereiGrundsaetzenZuTragen .ja .nein .ja = .offen ∧
    nachHavereiGrundsaetzenZuTragen .nein .ja .ja = .offen ∧ nachHavereiGrundsaetzenZuTragen .ja .ja .nein = .offen := by decide

end AustrianLawLean.UGB.HavereiSicherheitDispache
