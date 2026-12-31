import AustrianLawLean.ForstG.Wald
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Forstgesetz 1975: Verminderter Bewuchs, Nebenflächen, Hochlage und Zehnjahresfrist (§ 1a Abs 2 und 3, § 4 Abs 1 und 3)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 1a (`NOR40256546`), § 4 (`NOR40054054`).

**Geltungsbeginn:** § 1a gilt seit 1. Juni 2002 (§ 179 Abs 5a, BGBl. I Nr. 59/2002; vorher § 1); § 4 Abs 1 Z 1 (Aufforstung nach zehn Jahren) seit 1. Jänner 1976 (`NOR12132133`), § 4 Abs 1 Z 2 mit der Höhe von 3 m seit 1. Juni 2002;
die Hochlage als Zone von 500 Höhenmetern in § 4 Abs 3 seit 16. Juli 2004 (BGBl. I Nr. 83/2004; davor „Hochlagenaufforstungen“ ohne Maß, `NOR40029260`). Funktionen mit Stichtag geben für frühere Tage `none`; die Abs 2 und 3 des § 1a haben keinen Stichtag und
gelten für die seit 2002 geltende Fassung.

Zitate:
* **§ 1a Abs 2 ForstG:** „Wald im Sinne des Abs. 1 sind auch Grundflächen, deren forstlicher Bewuchs infolge Nutzung oder aus sonstigem Anlaß vorübergehend vermindert oder beseitigt ist.“
* **§ 1a Abs 3 ForstG:** „Unbeschadet ihrer besonderen Nutzung gelten als Wald im Sinne des Abs. 1 auch dauernd unbestockte Grundflächen, insoweit sie in einem unmittelbaren räumlichen und forstbetrieblichen Zusammenhang mit Wald
  stehen und unmittelbar dessen Bewirtschaftung dienen (wie forstliche Bringungsanlagen, Holzlagerplätze, Waldschneisen und Rückewege).“
* **§ 4 Abs 1 Z 1 ForstG:** „der Aufforstung (Saat oder Pflanzung) nach Ablauf von zehn Jahren ab der Durchführung,“
* **§ 4 Abs 3 ForstG:** „Grundflächen, zu deren Aufforstung Förderungsmittel gemäß den Bestimmungen des X. Abschnittes gewährt wurden, gelten mit dem Zeitpunkt der Auszahlung der Förderungsmittel als Waldboden; im Falle von
  Aufforstungen in Hochlagen, das ist die Zone innerhalb von 500 Höhenmetern unterhalb der natürlichen Baumgrenze, gilt dies jedoch erst ab Sicherung der Kultur im Sinne des § 13 Abs. 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: `ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --anzahl 100 --text` (60 Treffer, nur Rechtssätze) und, weil die Abfrage zu § 1a die Rechtssätze zur früheren Nummer § 1 nicht erfasst,
`ris.py judikatur "ForstG 1975 §1 Abs3" --gericht Vwgh --anzahl 100` (38 Treffer) und `... "ForstG 1975 §1 Abs2" ...`. Nicht alle Treffer wurden gelesen; im Volltext gelesen wurden 93/10/0227 und 96/10/0071.
* **VwGH 2009/10/0075, 13. 12. 2010** (`ECLI:AT:VWGH:2010:2009100075.X02`): »Die Entfernung des Bewuchses kann nicht zum Verlust der einmal eingetretenen Waldeigenschaft führen«.
* **VwGH 2009/10/0052, 13. 12. 2010** (`ECLI:AT:VWGH:2010:2009100052.X02`): Die Feststellung, eine unbestockte Fläche sei nicht Wald, kann unter anderem erfolgen, wenn sie »durch 10 Jahre hindurch unbestockt geblieben und zu einem anderen Zweck als dem der Waldkultur verwendet worden ist«.
* **VwGH Ra 2015/10/0016, 18. 3. 2015** (`ECLI:AT:VWGH:2015:RA2015100016.L01`): »Ein Holzlager- und Manipulationsplatz gilt nur dann gemäß § 1a Abs. 3 ForstG 1975 als Wald, wenn er zur Bewirtschaftung des Waldes erforderlich ist«.
* **VwGH 93/10/0227, 24. 10. 1994** (`ECLI:AT:VWGH:1994:1993100227.X03`, zu § 1 Abs 3 alt, gleich in den operativen Teilen), zu einem Weg: zu prüfen ist, »ob ein Weg (eine Bringungsanlage; vgl. §§ 59 ff FG) vorlag, der im unmittelbaren räumlichen und forstbetrieblichen
  Zusammenhang mit Wald steht und im Sinne des § 1 Abs. 3 FG dessen Bewirtschaftung dient, sofern dies der ordnungsgemäße forstliche Betrieb erfordert«.
* **VwGH 96/10/0071, 22. 3. 1999** (`ECLI:AT:VWGH:1999:1996100071.X04`): Voraussetzung für die Zuordnung zu § 1 Abs 3 alt ist der »unmittelbare räumliche und forstbetriebliche Zusammenhang der betreffenden Einrichtung mit Wald, die Zweckwidmung für dessen
  Bewirtschaftung und die Erforderlichkeit dieser Widmung für den ordnungsgemäßen forstlichen Betrieb«.
* **VwGH 97/10/0244, 2. 4. 1998** (`ECLI:AT:VWGH:1998:1997100244.X01`, Rechtssatz, zu § 1 Abs 4 lit a alt): Andere Bestimmungen »"verdrängen"« die Fiktion der lit a, »wenn die jeweils angeordneten Tatbestandsvoraussetzungen vorliegen«; ebenso 93/10/0231 (zu § 4). Zu Abs 2 und 3
  ist damit nicht ausdrücklich entschieden; das spricht eher für Wald.

Zur Berechnung materiellrechtlicher Fristen nach § 902 ABGB siehe die in `Landesverfassung.Aufloesung` belegten Entscheidungen (VfGH A5/68, VfSlg 5814; VwGH 92/12/0190); eine Entscheidung zur
tagesgenauen Grenze des § 4 Abs 1 Z 1 ForstG wurde nach der Recherche zu Issue #981 nicht gefunden. VwGH 95/08/0240 rechnet bei Dauerzuständen den ersten Tag mit (siehe `Grundlagen.Lebensalter`).

## Modellannahmen

* **Verminderter Bewuchs (Abs 2):** Ob die Fläche vorher Wald nach Abs 1 war, ist eine Tatsache (Lesart: Abs 2 setzt einen früheren forstlichen Bewuchs voraus). Ob die Verminderung nur vorübergehend ist, ist eine Wertung. Ist sie nicht
  (feststehend) vorübergehend, ist die Antwort offen, nicht nein: Nach VwGH 2009/10/0075 geht die Waldeigenschaft durch die Entfernung des Bewuchses nicht verloren; Rodungsbewilligung, Zeitablauf (VwGH 2009/10/0052) sind hier nicht modelliert, die
  Feststellung (§ 5) steht in `ForstG.Feststellung`.
* **Nebenflächen (Abs 3):** Dass die Fläche dauernd unbestockt ist, ist eine Tatsache; der Zusammenhang mit Wald, das unmittelbare Dienen für die Bewirtschaftung und die Erforderlichkeit für den ordnungsgemäßen forstlichen Betrieb sind getrennte Wertungen. Ein Mindestmaß nennt Abs 3 nicht. Die Erforderlichkeit steht nicht im Wortlaut;
  sie folgt für alle Nebenflächen aus der Rechtsprechung (93/10/0227 zum Weg, 96/10/0071, Ra 2015/10/0016 zum Holzlagerplatz; Annahme: sie gilt nach der Neunummerierung weiter). „insoweit“
  (nur der dienende Teil) ist nicht modelliert.
* **Ausnahmen:** Eine Ausnahme nach Abs 4 oder 5 geht auch den Abs 2 und 3 vor (Lesart: beide Absätze sagen „Wald im Sinne des Abs. 1“, und Abs 4 und 5 sagen, was nicht als solcher Wald gilt). Ausgenommen davon ist Abs 4 lit a: Er
  gilt „unbeschadet anderer Bestimmungen dieses Bundesgesetzes“; trifft er zu und spricht Abs 2 oder 3 für Wald, ist die Antwort offen (97/10/0244 spricht eher für Wald, hat Abs 2 und 3 aber nicht entschieden).
* **Reichweite:** „nein“ heißt nicht Wald nach § 1a; die Neubewaldung (§ 4) und die Feststellung (§ 5, `ForstG.Feststellung`) sind eigene Wege.
* **Hochlage (Abs 3):** Höhen in Metern; die natürliche Baumgrenze ist Eingabe. Genau 500 Höhenmeter darunter und die Baumgrenze selbst zählen dazu („innerhalb“). Für Flächen über der Baumgrenze sagt der Text nichts (`hochlage` liefert `none`).
* **Zehnjahresfrist (§ 4 Abs 1 Z 1):** Das Modell (`Wald.neubewaldungUnterliegt`) folgt § 902 Abs 2 ABGB (Analogie) und zählt die Waldeigenschaft ab dem Tag nach dem zehnten Jahrestag. Die Gegenlesart für Dauerzustände steht als
  `aufforstungUnterliegtDauerzustand` daneben; sie wird nirgends verwendet.

## Befunde

* **Eine Kahlfläche bleibt Wald (`kahlflaeche_bleibt_wald`):** War die Fläche Wald, ist der Bewuchs nur vorübergehend beseitigt und liegt keine Ausnahme vor, ist sie Wald, obwohl Abs 1 mangels Bewuchs nicht erfüllt ist. Steht nicht fest, dass die Beseitigung vorübergehend
  ist, bleibt die Waldeigenschaft offen (`dauerhaft_entfernt_offen`).
* **Eine nicht erforderliche Nebenfläche ist nicht Wald nach Abs 3 (`nebenflaeche_nicht_erforderlich`).**
* **Ein Rückeweg ist ohne Mindestmaß Wald (`nebenflaeche_ohne_mindestmass`):** Für jede Fläche und Breite genügen Zusammenhang, Dienen und Erforderlichkeit; auch ein 4 m breiter Weg, den Abs 1 nicht erfasst.
* **Die Hochlage ist oft unerheblich (`foerderung_hochlage_unerheblich`):** (Die Antwort betrifft nur Abs 3.) Ist die Förderung nicht ausgezahlt oder die Kultur schon gesichert, kommt es auf die Höhe nicht an.
* **Die zwei Fristlesarten unterscheiden sich nur an einem Tag (`fristlesarten_unterschied`):** nur am zehnten Jahrestag der Aufforstung.

## Nicht modelliert

* Die Verordnungen nach § 1a Abs 1a und § 4 Abs 1a (Arten und Bewuchshöhen), der Anhang, die Anwendung der §§ 43 bis 46 (§ 1a Abs 4 Schlusssatz). Das Feststellungsverfahren (§ 5) steht in `ForstG.Feststellung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1a Abs 2 und 3, § 4 Abs 1 Z 1 und Abs 3 ForstG (verminderter Bewuchs, Nebenflächen, Hochlage, Fristlesarten) | `kahlflaeche_bleibt_wald`, `nebenflaeche_ohne_mindestmass`, `dauerhaft_entfernt_offen`, `nebenflaeche_nicht_erforderlich`, `foerderung_hochlage_unerheblich`, `fristlesarten_unterschied`

namespace AustrianLawLean.ForstG.Waldboden

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ForstG.Wald AustrianLawLean.ForstG.Wiederbewaldung

/-- § 1a Abs 2 ForstG: Wald wegen verminderten oder beseitigten Bewuchses: ja, wenn nur vorübergehend; sonst offen (VwGH 2009/10/0075), nie nein für eine frühere Waldfläche. -/
def nachAbs2 (warWald bewuchsVermindert : Bool) (voruebergehend : Wertung) : Wertung :=
  if warWald && bewuchsVermindert then Wertung.oder voruebergehend .offen else .nein

/-- § 1a Abs 3 ForstG: dauernd unbestockte Grundfläche als Wald, wenn sie im Zusammenhang mit Wald steht, unmittelbar dessen Bewirtschaftung dient und diese Widmung für den ordnungsgemäßen forstlichen Betrieb erforderlich ist (VwGH 93/10/0227, 96/10/0071). -/
def nachAbs3 (dauerndUnbestockt : Bool) (zusammenhang dient erforderlich : Wertung) : Wertung :=
  if dauerndUnbestockt then Wertung.und (Wertung.und zusammenhang dient) erforderlich else .nein

/-- Eine nicht erforderliche Nebenfläche ist nach Abs 3 nicht Wald, auch bei Zusammenhang und Dienen (für alle Wertungen). -/
theorem nebenflaeche_nicht_erforderlich (d : Bool) (z b : Wertung) : nachAbs3 d z b .nein = .nein := by
  unfold nachAbs3
  cases d <;> cases z <;> cases b <;> rfl

/-- Beispiel zu `nebenflaeche_nicht_erforderlich`, und die erforderliche Fläche ist Wald. -/
example : nachAbs3 true .ja .ja .nein = .nein ∧ nachAbs3 true .ja .ja .ja = .ja :=
  ⟨nebenflaeche_nicht_erforderlich true .ja .ja, by decide⟩

/-- § 1a Abs 1 bis 5 ForstG: Ist die Fläche Wald? Abs 1 (`Wald.waldeigenschaft`), Abs 2 oder Abs 3 genügen. Eine Ausnahme nach Abs 4 oder 5 geht vor (Lesart); bei Abs 4 lit a („unbeschadet anderer Bestimmungen“) bleibt es offen, wenn Abs 2 oder 3 nicht ausscheiden. -/
def istWald (abs1 : Waldeigenschaft) (abs2 abs3 : Wertung) : Wertung :=
  match abs1 with
  | .keinWald .andersGenutztOhneDichtenBewuchs => Wertung.und (Wertung.oder abs2 abs3) .offen
  | .keinWald _ => .nein
  | .wald => .ja
  | .keinWaldMindestmassOderBewuchs => Wertung.oder abs2 abs3

/-- Die Ergebnisfunktion ist monoton in den Wertungen der Abs 2 und 3: Wer eine offene Wertung entscheidet, verfeinert nur das Ergebnis. -/
theorem istWald_monoton (a : Waldeigenschaft) : Monoton (fun p : Wertung × Wertung => istWald a p.1 p.2) := by
  intro p q h
  cases a with
  | wald => exact Wertung.verfeinert_refl _
  | keinWald g =>
    cases g
    case andersGenutztOhneDichtenBewuchs => exact Wertung.und_mono (Wertung.oder_mono h.1 h.2) (Wertung.verfeinert_refl _)
    all_goals exact Wertung.verfeinert_refl _
  | keinWaldMindestmassOderBewuchs => exact Wertung.oder_mono h.1 h.2

/-- Die offene Antwort des Abs 3 ist exakt: offen genau dann, wenn die Entscheidung der offenen Wertungen zu verschiedenen Ergebnissen führen kann. -/
theorem nachAbs3_exakt : Exakt (fun p : Wertung × Wertung => nachAbs3 true p.1 p.2 .ja) := by
  have h : (fun p : Wertung × Wertung => nachAbs3 true p.1 p.2 .ja) = fun p => Wertung.und p.1 p.2 := by
    funext p
    cases p with
    | mk a b => cases a <;> cases b <;> rfl
  rw [h]
  exact und_exakt

/-- Ist der Bewuchs einer früheren Waldfläche nicht feststehend vorübergehend entfernt, ist die Antwort nach Abs 2 offen, auch wenn feststeht, dass er nicht nur vorübergehend entfernt ist (für beide Werte). -/
theorem dauerhaft_entfernt_offen (v : Wertung) (h : v ≠ .ja) : nachAbs2 true true v = .offen := by
  cases v <;> simp_all [nachAbs2, Wertung.oder]

/-- Beispiel zu `dauerhaft_entfernt_offen`. -/
example : nachAbs2 true true .nein = .offen := dauerhaft_entfernt_offen .nein (by decide)

/-- Eine Kahlfläche, die vorher Wald war und deren Bewuchs nur vorübergehend beseitigt ist, ist Wald, für jede Fläche und Breite, obwohl Abs 1 ohne Bewuchs nicht erfüllt ist. -/
theorem kahlflaeche_bleibt_wald (eigene angrenzende breite : Nat) :
    waldeigenschaft false eigene angrenzende breite none = .keinWaldMindestmassOderBewuchs ∧
    istWald (waldeigenschaft false eigene angrenzende breite none) (nachAbs2 true true .ja) .nein = .ja ∧
    wiederbewaldungspflichtig (waldzustand 0 false) = true := by
  refine ⟨?_, ?_, by decide⟩ <;> simp [waldeigenschaft, istWald, nachAbs2, Wertung.oder]

/-- Beispiel zu `kahlflaeche_bleibt_wald`: 5 000 m², 40 m breit. -/
example : istWald (waldeigenschaft false 5000 0 40 none) (nachAbs2 true true .ja) .nein = .ja := (kahlflaeche_bleibt_wald 5000 0 40).2.1

/-- Eine Nebenfläche wie ein Rückeweg ist ohne jedes Mindestmaß Wald, wenn Zusammenhang und Dienen gegeben sind (für alle Maße). -/
theorem nebenflaeche_ohne_mindestmass (eigene angrenzende breite : Nat) :
    istWald (waldeigenschaft false eigene angrenzende breite none) .nein (nachAbs3 true .ja .ja .ja) = .ja := by
  simp [waldeigenschaft, istWald, nachAbs3, Wertung.und, Wertung.oder]

/-- Beispiel zu `nebenflaeche_ohne_mindestmass`: ein Weg von 400 m² und 4 m Breite, den Abs 1 auch mit Bewuchs nicht erfassen würde. -/
example : istWald (waldeigenschaft false 400 0 4 none) .nein (nachAbs3 true .ja .ja .ja) = .ja ∧
    waldeigenschaft true 400 0 4 none = .keinWaldMindestmassOderBewuchs := ⟨nebenflaeche_ohne_mindestmass 400 0 4, by decide⟩

/-- Alle Ausgänge: Ja nach Abs 3, offen bei offenem Zusammenhang oder offener Erforderlichkeit, nein ohne Dienen oder Erforderlichkeit; eine Ausnahme geht vor (bei Abs 4 lit a offen); ohne früheren Wald hilft Abs 2 nicht. -/
theorem istWald_ausgaenge :
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .offen .ja .ja) = .offen ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .nein .ja) = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .ja .offen) = .offen ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .ja .nein) = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 true true .offen) .nein = .offen ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 false true .ja) .nein = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 true false .ja) .nein = .nein ∧
    istWald (.keinWald .baumreihe) .ja .ja = .nein ∧
    istWald (.keinWald .andersGenutztOhneDichtenBewuchs) .nein .ja = .offen ∧
    istWald (.keinWald .andersGenutztOhneDichtenBewuchs) .nein .nein = .nein ∧ istWald .wald .nein .nein = .ja ∧
    nachAbs3 false .ja .ja .ja = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .ja .ja) = .ja := by decide

/-- § 4 Abs 3 ForstG: Liegt die Fläche am Tag `stichtag` in der Hochlage (höchstens 500 Höhenmeter unter der natürlichen Baumgrenze)? `none`: vor dem 16. Juli 2004 (noch kein Maß) oder über der Baumgrenze (dazu sagt der Text nichts). -/
def hochlage (stichtag : Datum) (flaecheM baumgrenzeM : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2004, 7, 16⟩ then none
  else if baumgrenzeM < flaecheM then none else some (decide (baumgrenzeM ≤ flaecheM + 500))

/-- § 4 Abs 3 ForstG: Gilt die geförderte Aufforstung am Tag `stichtag` als Waldboden? Die Höhe zählt nur, wenn ausgezahlt und die Kultur noch nicht gesichert ist. `some false` heißt nur „nicht nach § 4 Abs 3“: Die Fläche kann nach anderen Bestimmungen
    Wald sein, etwa weil sie schon vorher Wald war (§ 1a Abs 2). `none`: vor dem 1. Jänner 1976, oder die Höhe zählt und ist nicht bestimmbar (`hochlage`). -/
def foerderungUnterliegt (stichtag : Datum) (ausgezahlt gesichert : Bool) (flaecheM baumgrenzeM : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1976, 1, 1⟩ then none
  else if !ausgezahlt then some false
  else if gesichert then some true
  else (hochlage stichtag flaecheM baumgrenzeM).map (!·)

/-- Die Zone reicht genau 500 Höhenmeter hinab (für jede Baumgrenze ab 501 m): 500 darunter ist Hochlage, 501 nicht, die Baumgrenze selbst auch, ein Meter darüber ist nicht geregelt. -/
theorem hochlage_grenzen (d : Datum) (hd : Datum.lt d ⟨2004, 7, 16⟩ = false) (g : Nat) (h : 501 ≤ g) :
    hochlage d (g - 500) g = some true ∧ hochlage d (g - 501) g = some false ∧ hochlage d g g = some true ∧ hochlage d (g + 1) g = none := by
  unfold hochlage
  rw [hd]
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [show ¬ g < g - 500 by omega]; omega
  · simp [show ¬ g < g - 501 by omega]; omega
  · simp
  · simp

/-- Beispiel zu `hochlage_grenzen`: Baumgrenze 1 900 m. -/
example : hochlage ⟨2026, 12, 22⟩ 1400 1900 = some true ∧ hochlage ⟨2026, 12, 22⟩ 1399 1900 = some false ∧ hochlage ⟨2026, 12, 22⟩ 1900 1900 = some true ∧ hochlage ⟨2026, 12, 22⟩ 1901 1900 = none :=
  hochlage_grenzen _ (by decide) 1900 (by decide)

/-- Grenztests zum Geltungsbeginn: Die Hochlage ist ab dem 16. Juli 2004 bestimmt, die Förderungsregel ab dem 1. Jänner 1976; davor gibt es keine Antwort, auch wenn die Höhe nicht zählt. -/
theorem geltungsbeginn_foerderung :
    hochlage ⟨2004, 7, 15⟩ 1600 1900 = none ∧ hochlage ⟨2004, 7, 16⟩ 1600 1900 = some true ∧
    foerderungUnterliegt ⟨1975, 12, 31⟩ true true 1600 1900 = none ∧ foerderungUnterliegt ⟨1976, 1, 1⟩ true true 1600 1900 = some true ∧
    foerderungUnterliegt ⟨1975, 12, 31⟩ false false 1600 1900 = none ∧ foerderungUnterliegt ⟨1976, 1, 1⟩ false false 1600 1900 = some false ∧
    foerderungUnterliegt ⟨2004, 7, 15⟩ true false 1600 1900 = none ∧ foerderungUnterliegt ⟨2004, 7, 16⟩ true false 1600 1900 = some false := by decide

/-- Ohne Auszahlung oder mit gesicherter Kultur kommt es auf die Höhe nicht an (für alle Höhen und jeden Stichtag ab 1976). -/
theorem foerderung_hochlage_unerheblich (d : Datum) (hd : Datum.lt d ⟨1976, 1, 1⟩ = false) (f g : Nat) (s : Bool) :
    foerderungUnterliegt d false s f g = some false ∧ foerderungUnterliegt d true true f g = some true := by
  simp [foerderungUnterliegt, hd]

/-- Beispiel zu `foerderung_hochlage_unerheblich`: über der Baumgrenze, ausgezahlt und gesichert. -/
example : foerderungUnterliegt ⟨2026, 12, 22⟩ true true 2500 1900 = some true := (foerderung_hochlage_unerheblich _ (by decide) 2500 1900 true).2

/-- Wo die Höhe zählt und geregelt ist, stimmt das Ergebnis mit `Wald.neubewaldungUnterliegt` überein (für alle Eingaben). -/
theorem foerderung_wie_neubewaldung (a : Bool) (f g w : Nat) (p k h : Bool) (d : Datum) (m : Nat) (hd : Datum.lt d ⟨1976, 1, 1⟩ = false) (e : hochlage d f g = some h) :
    foerderungUnterliegt d a (verjuengungGesichert w p k) f g = neubewaldungUnterliegt (.gefoerderteAufforstung a h w p k) m d := by
  have hn : neubewaldungUnterliegt (.gefoerderteAufforstung a h w p k) m d = some (a && (if h then verjuengungGesichert w p k else true)) := by
    simp [neubewaldungUnterliegt, hd]
  rw [hn]
  unfold foerderungUnterliegt
  rw [hd, e]
  generalize verjuengungGesichert w p k = v
  cases a <;> cases h <;> cases v <;> rfl

/-- Beispiel zu `foerderung_wie_neubewaldung`: 1 600 m bei Baumgrenze 1 900 m, ausgezahlt, eine Wachstumsperiode: noch kein Waldboden. -/
example : foerderungUnterliegt ⟨2026, 12, 22⟩ true (verjuengungGesichert 1 true true) 1600 1900 = some false :=
  (foerderung_wie_neubewaldung true 1600 1900 1 true true true ⟨2026, 12, 22⟩ 300 (by decide) (by decide)).trans (by decide)

/-- Gegenlesart zu § 4 Abs 1 Z 1 ForstG (Dauerzustand, der erste Tag zählt mit): Die Waldeigenschaft tritt schon am zehnten Jahrestag ein. Nicht die Hauptlesart des Modells. `none`: Stichtag vor dem 1. Jänner 1976. -/
def aufforstungUnterliegtDauerzustand (durchfuehrung heute : Datum) : Option Bool :=
  if Datum.lt heute ⟨1976, 1, 1⟩ then none else some (Datum.le (Datum.plusJahre durchfuehrung 10) heute)

/-- Grenztest zum Geltungsbeginn der Gegenlesart. -/
theorem geltungsbeginn_dauerzustand :
    aufforstungUnterliegtDauerzustand ⟨1960, 1, 1⟩ ⟨1975, 12, 31⟩ = none ∧ aufforstungUnterliegtDauerzustand ⟨1960, 1, 1⟩ ⟨1976, 1, 1⟩ = some true := by decide

/-- Die beiden Lesarten der Zehnjahresfrist unterscheiden sich genau am zehnten Jahrestag (für alle Tage der Durchführung und alle Stichtage ab 1976). -/
theorem fristlesarten_unterschied (d h : Datum) (m : Nat) (hd : Datum.lt h ⟨1976, 1, 1⟩ = false) :
    aufforstungUnterliegtDauerzustand d h ≠ neubewaldungUnterliegt (.aufforstung d) m h ↔ h = Datum.plusJahre d 10 := by
  have h1 : aufforstungUnterliegtDauerzustand d h = some (Datum.le (Datum.plusJahre d 10) h) := by
    simp [aufforstungUnterliegtDauerzustand, hd]
  have h2 : neubewaldungUnterliegt (.aufforstung d) m h = some (Datum.lt (Datum.plusJahre d 10) h) := by
    simp [neubewaldungUnterliegt, hd]
  rw [h1, h2, ne_eq, Option.some.injEq, ← ne_eq]
  generalize Datum.plusJahre d 10 = x
  have key : Datum.le x h = true ↔ (Datum.lt x h = true ∨ h = x) := by
    cases x; cases h
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Datum.mk.injEq]
    omega
  have irr : Datum.lt x x = false := by
    simp [Datum.lt]
  constructor
  · intro ne
    cases hlt : Datum.lt x h
    · cases hle : Datum.le x h
      · exact absurd (hle.trans hlt.symm) ne
      · rcases key.1 hle with c | c
        · simp [hlt] at c
        · exact c
    · have := key.2 (Or.inl hlt)
      exact absurd (this.trans hlt.symm) ne
  · intro e
    subst e
    rw [irr, key.2 (Or.inr rfl)]
    decide

/-- Beispiel zu `fristlesarten_unterschied`: Aufforstung am 15. April 2020, Stichtag 15. April 2030. -/
example : aufforstungUnterliegtDauerzustand ⟨2020, 4, 15⟩ ⟨2030, 4, 15⟩ ≠ neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 15⟩ :=
  (fristlesarten_unterschied _ _ 300 (by decide)).2 (by decide)

end AustrianLawLean.ForstG.Waldboden
