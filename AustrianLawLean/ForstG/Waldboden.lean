import AustrianLawLean.ForstG.Wald
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Forstgesetz 1975: Verminderter Bewuchs, Nebenflächen, Hochlage und Zehnjahresfrist (§ 1a Abs 2 und 3, § 4 Abs 1 und 3)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 1a (`NOR40256546`), § 4 (`NOR40054054`).

Zitate:
* **§ 1a Abs 2 ForstG:** „Wald im Sinne des Abs. 1 sind auch Grundflächen, deren forstlicher Bewuchs infolge Nutzung oder aus sonstigem Anlaß vorübergehend vermindert oder beseitigt ist.“
* **§ 1a Abs 3 ForstG:** „Unbeschadet ihrer besonderen Nutzung gelten als Wald im Sinne des Abs. 1 auch dauernd unbestockte Grundflächen, insoweit sie in einem unmittelbaren räumlichen und forstbetrieblichen Zusammenhang mit Wald
  stehen und unmittelbar dessen Bewirtschaftung dienen (wie forstliche Bringungsanlagen, Holzlagerplätze, Waldschneisen und Rückewege).“
* **§ 4 Abs 1 Z 1 ForstG:** „der Aufforstung (Saat oder Pflanzung) nach Ablauf von zehn Jahren ab der Durchführung,“
* **§ 4 Abs 3 ForstG:** „Grundflächen, zu deren Aufforstung Förderungsmittel gemäß den Bestimmungen des X. Abschnittes gewährt wurden, gelten mit dem Zeitpunkt der Auszahlung der Förderungsmittel als Waldboden; im Falle von
  Aufforstungen in Hochlagen, das ist die Zone innerhalb von 500 Höhenmetern unterhalb der natürlichen Baumgrenze, gilt dies jedoch erst ab Sicherung der Kultur im Sinne des § 13 Abs. 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --anzahl 100 --text` (23. 12. 2026, 60 Treffer; nur Rechtssätze, nach Abs 2 und 3, Entfernung des Bewuchses und Nebenflächen durchgesehen).
* **VwGH 2009/10/0075, 13. 12. 2010** (`ECLI:AT:VWGH:2010:2009100075.X02`): »Die Entfernung des Bewuchses kann nicht zum Verlust der einmal eingetretenen Waldeigenschaft führen«.
* **VwGH 2009/10/0052, 13. 12. 2010** (`ECLI:AT:VWGH:2010:2009100052.X02`): Die Feststellung, eine unbestockte Fläche sei nicht Wald, kann unter anderem erfolgen, wenn sie »durch 10 Jahre hindurch unbestockt geblieben und zu einem anderen Zweck als dem der Waldkultur verwendet worden ist«.
* **VwGH Ra 2015/10/0016, 18. 3. 2015** (`ECLI:AT:VWGH:2015:RA2015100016.L01`): »Ein Holzlager- und Manipulationsplatz gilt nur dann gemäß § 1a Abs. 3 ForstG 1975 als Wald, wenn er zur Bewirtschaftung des Waldes erforderlich ist«.

Zur Berechnung materiellrechtlicher Fristen nach § 902 ABGB siehe die in `Landesverfassung.Aufloesung` belegten Entscheidungen (VfGH A5/68, VfSlg 5814; VwGH 92/12/0190); eine Entscheidung zur
tagesgenauen Grenze des § 4 Abs 1 Z 1 ForstG wurde nach der Recherche zu Issue #981 nicht gefunden. VwGH 95/08/0240 rechnet bei Dauerzuständen den ersten Tag mit (siehe `Grundlagen.Lebensalter`).

## Modellannahmen

* **Verminderter Bewuchs (Abs 2):** Ob die Fläche vorher Wald nach Abs 1 war, ist eine Tatsache (Lesart: Abs 2 setzt einen früheren forstlichen Bewuchs voraus). Ob die Verminderung nur vorübergehend ist, ist eine Wertung. Ist sie nicht
  (feststehend) vorübergehend, ist die Antwort offen, nicht nein: Nach VwGH 2009/10/0075 geht die Waldeigenschaft durch die Entfernung des Bewuchses nicht verloren; Rodungsbewilligung, Zeitablauf (VwGH 2009/10/0052) und Feststellung
  (§ 5) sind nicht modelliert.
* **Nebenflächen (Abs 3):** Dass die Fläche dauernd unbestockt ist, ist eine Tatsache; der Zusammenhang mit Wald und das unmittelbare Dienen für die Bewirtschaftung sind getrennte Wertungen. Ein Mindestmaß nennt Abs 3 nicht. Beim Holzlager- und Manipulationsplatz kommt die Erforderlichkeit dazu
  (VwGH Ra 2015/10/0016, `holzlagerplatz`); auf andere Nebenflächen ist sie nicht übertragen. „insoweit“
  (nur der dienende Teil) ist nicht modelliert.
* **Ausnahmen:** Eine Ausnahme nach Abs 4 oder 5 geht auch den Abs 2 und 3 vor (Lesart: beide Absätze sagen „Wald im Sinne des Abs. 1“, und Abs 4 und 5 sagen, was nicht als solcher Wald gilt). Ausgenommen davon ist Abs 4 lit a: Er
  gilt „unbeschadet anderer Bestimmungen dieses Bundesgesetzes“; trifft er zu und spricht Abs 2 oder 3 für Wald, ist die Antwort offen.
* **Reichweite:** „nein“ heißt nicht Wald nach § 1a; die Neubewaldung (§ 4) und die Feststellung (§ 5) sind eigene Wege.
* **Hochlage (Abs 3):** Höhen in Metern; die natürliche Baumgrenze ist Eingabe. Genau 500 Höhenmeter darunter und die Baumgrenze selbst zählen dazu („innerhalb“). Für Flächen über der Baumgrenze sagt der Text nichts (`hochlage` liefert `none`).
* **Zehnjahresfrist (§ 4 Abs 1 Z 1):** Das Modell (`Wald.neubewaldungUnterliegt`) folgt § 902 Abs 2 ABGB (Analogie) und zählt die Waldeigenschaft ab dem Tag nach dem zehnten Jahrestag. Die Gegenlesart für Dauerzustände steht als
  `aufforstungUnterliegtDauerzustand` daneben; sie wird nirgends verwendet.

## Befunde

* **Eine Kahlfläche bleibt Wald (`kahlflaeche_bleibt_wald`):** War die Fläche Wald, ist der Bewuchs nur vorübergehend beseitigt und liegt keine Ausnahme vor, ist sie Wald, obwohl Abs 1 mangels Bewuchs nicht erfüllt ist. Steht nicht fest, dass die Beseitigung vorübergehend
  ist, bleibt die Waldeigenschaft offen (`dauerhaft_entfernt_offen`).
* **Ein Holzlagerplatz braucht zusätzlich die Erforderlichkeit (`holzlagerplatz_nicht_erforderlich`).**
* **Ein Rückeweg ist ohne Mindestmaß Wald (`nebenflaeche_ohne_mindestmass`):** Für jede Fläche und Breite genügt der Zusammenhang und das Dienen; auch ein 4 m breiter Weg, den Abs 1 nicht erfasst.
* **Die Hochlage ist oft unerheblich (`foerderung_hochlage_unerheblich`):** (Die Antwort betrifft nur Abs 3.) Ist die Förderung nicht ausgezahlt oder die Kultur schon gesichert, kommt es auf die Höhe nicht an.
* **Die zwei Fristlesarten unterscheiden sich nur an einem Tag (`fristlesarten_unterschied`):** nur am zehnten Jahrestag der Aufforstung.

## Nicht modelliert

* Die Verordnungen nach § 1a Abs 1a und § 4 Abs 1a (Arten und Bewuchshöhen), der Anhang, die Anwendung der §§ 43 bis 46 (§ 1a Abs 4 Schlusssatz), das Feststellungsverfahren (§ 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1a Abs 2 und 3, § 4 Abs 1 Z 1 und Abs 3 ForstG (verminderter Bewuchs, Nebenflächen, Hochlage, Fristlesarten) | `kahlflaeche_bleibt_wald`, `nebenflaeche_ohne_mindestmass`, `dauerhaft_entfernt_offen`, `holzlagerplatz_nicht_erforderlich`, `foerderung_hochlage_unerheblich`, `fristlesarten_unterschied`

namespace AustrianLawLean.ForstG.Waldboden

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ForstG.Wald AustrianLawLean.ForstG.Wiederbewaldung

/-- § 1a Abs 2 ForstG: Wald wegen verminderten oder beseitigten Bewuchses: ja, wenn nur vorübergehend; sonst offen (VwGH 2009/10/0075), nie nein für eine frühere Waldfläche. -/
def nachAbs2 (warWald bewuchsVermindert : Bool) (voruebergehend : Wertung) : Wertung :=
  if warWald && bewuchsVermindert then Wertung.oder voruebergehend .offen else .nein

/-- § 1a Abs 3 ForstG: dauernd unbestockte Grundfläche als Wald, wenn sie im Zusammenhang mit Wald steht und unmittelbar dessen Bewirtschaftung dient. -/
def nachAbs3 (dauerndUnbestockt : Bool) (zusammenhang dient : Wertung) : Wertung :=
  if dauerndUnbestockt then Wertung.und zusammenhang dient else .nein

/-- § 1a Abs 3 ForstG für den Holzlager- und Manipulationsplatz: zusätzlich zur Bewirtschaftung erforderlich (VwGH Ra 2015/10/0016). -/
def holzlagerplatz (dauerndUnbestockt : Bool) (zusammenhang dient erforderlich : Wertung) : Wertung :=
  Wertung.und (nachAbs3 dauerndUnbestockt zusammenhang dient) erforderlich

/-- Ein nicht erforderlicher Holzlagerplatz ist nach Abs 3 nicht Wald, auch bei Zusammenhang und Dienen (für alle Wertungen). -/
theorem holzlagerplatz_nicht_erforderlich (d : Bool) (z b : Wertung) : holzlagerplatz d z b .nein = .nein := by
  unfold holzlagerplatz
  cases nachAbs3 d z b <;> rfl

/-- Beispiel zu `holzlagerplatz_nicht_erforderlich`, und der erforderliche Platz ist Wald. -/
example : holzlagerplatz true .ja .ja .nein = .nein ∧ holzlagerplatz true .ja .ja .ja = .ja :=
  ⟨holzlagerplatz_nicht_erforderlich true .ja .ja, by decide⟩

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
theorem nachAbs3_exakt : Exakt (fun p : Wertung × Wertung => nachAbs3 true p.1 p.2) := und_exakt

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
    istWald (waldeigenschaft false eigene angrenzende breite none) .nein (nachAbs3 true .ja .ja) = .ja := by
  simp [waldeigenschaft, istWald, nachAbs3, Wertung.und, Wertung.oder]

/-- Beispiel zu `nebenflaeche_ohne_mindestmass`: ein Weg von 400 m² und 4 m Breite, den Abs 1 auch mit Bewuchs nicht erfassen würde. -/
example : istWald (waldeigenschaft false 400 0 4 none) .nein (nachAbs3 true .ja .ja) = .ja ∧
    waldeigenschaft true 400 0 4 none = .keinWaldMindestmassOderBewuchs := ⟨nebenflaeche_ohne_mindestmass 400 0 4, by decide⟩

/-- Alle Ausgänge: Ja nach Abs 3, offen bei offenem Zusammenhang, nein ohne Dienen; eine Ausnahme geht vor (bei Abs 4 lit a offen); ohne früheren Wald hilft Abs 2 nicht. -/
theorem istWald_ausgaenge :
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .offen .ja) = .offen ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .nein) = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 true true .offen) .nein = .offen ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 false true .ja) .nein = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs (nachAbs2 true false .ja) .nein = .nein ∧
    istWald (.keinWald .baumreihe) .ja .ja = .nein ∧
    istWald (.keinWald .andersGenutztOhneDichtenBewuchs) .nein .ja = .offen ∧
    istWald (.keinWald .andersGenutztOhneDichtenBewuchs) .nein .nein = .nein ∧ istWald .wald .nein .nein = .ja ∧
    nachAbs3 false .ja .ja = .nein ∧
    istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .ja) = .ja := by decide

/-- § 4 Abs 3 ForstG: Liegt die Fläche in der Hochlage (höchstens 500 Höhenmeter unter der natürlichen Baumgrenze)? `none`: über der Baumgrenze, dazu sagt der Text nichts. -/
def hochlage (flaecheM baumgrenzeM : Nat) : Option Bool :=
  if baumgrenzeM < flaecheM then none else some (decide (baumgrenzeM ≤ flaecheM + 500))

/-- § 4 Abs 3 ForstG: Gilt die geförderte Aufforstung als Waldboden? Die Höhe zählt nur, wenn ausgezahlt und die Kultur noch nicht gesichert ist. -/
def foerderungUnterliegt (ausgezahlt gesichert : Bool) (flaecheM baumgrenzeM : Nat) : Option Bool :=
  if !ausgezahlt then some false
  else if gesichert then some true
  else (hochlage flaecheM baumgrenzeM).map (!·)

/-- Die Zone reicht genau 500 Höhenmeter hinab (für jede Baumgrenze ab 501 m): 500 darunter ist Hochlage, 501 nicht, die Baumgrenze selbst auch, ein Meter darüber ist nicht geregelt. -/
theorem hochlage_grenzen (g : Nat) (h : 501 ≤ g) :
    hochlage (g - 500) g = some true ∧ hochlage (g - 501) g = some false ∧ hochlage g g = some true ∧ hochlage (g + 1) g = none := by
  unfold hochlage
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [show ¬ g < g - 500 by omega]; omega
  · simp [show ¬ g < g - 501 by omega]; omega
  · simp
  · simp

/-- Beispiel zu `hochlage_grenzen`: Baumgrenze 1 900 m. -/
example : hochlage 1400 1900 = some true ∧ hochlage 1399 1900 = some false ∧ hochlage 1900 1900 = some true ∧ hochlage 1901 1900 = none :=
  hochlage_grenzen 1900 (by decide)

/-- Ohne Auszahlung oder mit gesicherter Kultur kommt es auf die Höhe nicht an (für alle Höhen). -/
theorem foerderung_hochlage_unerheblich (f g : Nat) (s : Bool) :
    foerderungUnterliegt false s f g = some false ∧ foerderungUnterliegt true true f g = some true := by
  simp [foerderungUnterliegt]

/-- Beispiel zu `foerderung_hochlage_unerheblich`: über der Baumgrenze, ausgezahlt und gesichert. -/
example : foerderungUnterliegt true true 2500 1900 = some true := (foerderung_hochlage_unerheblich 2500 1900 true).2

/-- Wo die Höhe zählt und geregelt ist, stimmt das Ergebnis mit `Wald.neubewaldungUnterliegt` überein (für alle Eingaben). -/
theorem foerderung_wie_neubewaldung (a : Bool) (f g w : Nat) (p k h : Bool) (d : Datum) (m : Nat) (e : hochlage f g = some h) :
    foerderungUnterliegt a (verjuengungGesichert w p k) f g = some (neubewaldungUnterliegt (.gefoerderteAufforstung a h w p k) m d) := by
  show _ = some (a && (if h then verjuengungGesichert w p k else true))
  unfold foerderungUnterliegt
  rw [e]
  generalize verjuengungGesichert w p k = v
  cases a <;> cases h <;> cases v <;> rfl

/-- Beispiel zu `foerderung_wie_neubewaldung`: 1 600 m bei Baumgrenze 1 900 m, ausgezahlt, eine Wachstumsperiode: noch kein Waldboden. -/
example : foerderungUnterliegt true (verjuengungGesichert 1 true true) 1600 1900 = some false :=
  (foerderung_wie_neubewaldung true 1600 1900 1 true true true ⟨2026, 12, 22⟩ 300 (by decide)).trans (by decide)

/-- Gegenlesart zu § 4 Abs 1 Z 1 ForstG (Dauerzustand, der erste Tag zählt mit): Die Waldeigenschaft tritt schon am zehnten Jahrestag ein. Nicht die Hauptlesart des Modells. -/
def aufforstungUnterliegtDauerzustand (durchfuehrung heute : Datum) : Bool :=
  Datum.le (Datum.plusJahre durchfuehrung 10) heute

/-- Die beiden Lesarten der Zehnjahresfrist unterscheiden sich genau am zehnten Jahrestag (für alle Tage der Durchführung und alle Stichtage). -/
theorem fristlesarten_unterschied (d h : Datum) (m : Nat) :
    aufforstungUnterliegtDauerzustand d h ≠ neubewaldungUnterliegt (.aufforstung d) m h ↔ h = Datum.plusJahre d 10 := by
  unfold aufforstungUnterliegtDauerzustand neubewaldungUnterliegt
  show Datum.le (Datum.plusJahre d 10) h ≠ Datum.lt (Datum.plusJahre d 10) h ↔ h = Datum.plusJahre d 10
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
  (fristlesarten_unterschied _ _ 300).2 (by decide)

end AustrianLawLean.ForstG.Waldboden
