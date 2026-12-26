import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.BAO.Saeumnis
import AustrianLawLean.BAO.Verzinsung205a
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.BAO.Wiederaufnahme
import AustrianLawLean.EStG.Veranlagung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.ZustG.Zustellung

/-!
# Fall 5.9: Der Einkommensteuerbescheid kommt am Donnerstag

## Sachverhalt

Anna ist selbständige Grafikerin. Am Donnerstag, 3. Dezember 2026, wird ihr der Einkommensteuerbescheid
2024 zugestellt: Nachzahlung 6 000 Euro. Anna findet den Bescheid falsch und will Beschwerde erheben. Sie
fragt sich: Bis wann geht das? Gilt die Frist von vier Wochen wie bei einer Beschwerde an ein
Landesverwaltungsgericht oder eine andere? Reicht es, die Beschwerde am letzten Tag zur Post zu bringen? Wann ist die
Nachzahlung fällig, und was kostet es, wenn sie am 8. Jänner 2027 zahlt, weil sie auf das Ergebnis der
Beschwerde wartet? Kann sie um Raten ansuchen? Wie ist es, wenn der Bescheid nicht zugestellt, sondern
hinterlegt worden wäre, während sie bis Samstag, 12. Dezember, im Urlaub ist?

Daneben ordnet sie ihre Papiere: Für 2020 und 2021 hat sie nie eine Steuererklärung abgegeben, weil sie
Verlust gemacht hat. Kann sie für diese Jahre noch eine Veranlagung beantragen? Und das Finanzamt hat bei
einer Außenprüfung im Dezember 2026 eine Rechnung entdeckt, die den Bescheid für 2021 ändern würde (der
Bescheid wurde am 15. März 2022 rechtskräftig): Kann es das Verfahren noch wiederaufnehmen, auch noch im
Jänner 2027?

## Was der Fall zeigt

* **Ein Monat statt vier Wochen:** Nach § 245 Abs 1 BAO beträgt die Beschwerdefrist einen Monat, nach § 7
  Abs 4 VwGVG vier Wochen. Bei Zustellung am 3. Dezember 2026 endet sie nach der BAO am Montag, 4. Jänner
  2027 (der 3. Jänner ist ein Sonntag), nach dem VwGVG schon am Donnerstag, 31. Dezember 2026
  (`anna_beschwerdefrist`). Die BAO rechnet Fristen wie das AVG (`BAO.Fristen.bao_wie_avg`); der Monat ist
  nie kürzer als vier Wochen (`BAO.Beschwerde.bao_frist_nie_kuerzer_als_vwgvg`).
* **Postenlauf:** Zur Post am 4. Jänner, eingelangt am 7. Jänner: rechtzeitig, weil die Tage des
  Postenlaufes nicht eingerechnet werden (§ 108 Abs 4 BAO); wäre das Einlangen maßgeblich (VwGH Ro
  2024/16/0009), wäre es verspätet (`anna_postenlauf`).
* **Hinterlegung und Urlaub:** Bei Hinterlegung am 3. Dezember und Rückkehr am Samstag 12. Dezember wird
  die Zustellung am Montag 14. Dezember wirksam; die Frist endet am 14. Jänner 2027 (`anna_hinterlegung`).
* **Fälligkeit und Säumniszuschlag:** Die Abgabe ist am 4. Jänner 2027 fällig (ein Monat nach Bekanntgabe,
  § 210 BAO). Zahlt Anna am 8. Jänner, sind es drei Werktage Säumnis (der 6. Jänner ist ein Feiertag):
  war sie in den letzten sechs Monaten pünktlich, entsteht kein Zuschlag (§ 217 Abs 5); sonst sind es
  2 % von 6 000 Euro, also 120 Euro. Ist die Einhebung wegen der Beschwerde ausgesetzt (§ 212a), gibt es
  keinen Zuschlag. Beim Rückstand von 1 000 Euro läge der Zuschlag unter 50 Euro und würde nicht
  festgesetzt (`anna_saeumnis`).
* **Raten:** Bei erheblicher Härte und ungefährdeter Einbringlichkeit kann die Behörde Raten bewilligen
  („kann“, Ermessen); dafür fallen Stundungszinsen an (`anna_raten`).
* **Beschwerdevorentscheidung:** Beantragt Anna, keine Beschwerdevorentscheidung zu erlassen, genügt das
  allein nicht: Das Finanzamt muss binnen drei Monaten ab Einlangen vorlegen (`anna_bve`).
* **Antragsveranlagung und Verjährung:** Für 2021 kann sie bis 31. Dezember 2026 beantragen, für 2020 nicht
  mehr; die Antragsfrist (§ 41 Abs 2 EStG) deckt sich mit der Verjährung des Rechts auf Festsetzung
  (§§ 207, 208 BAO; `anna_antrag`, `BAO.Verjaehrung.antragsfrist_gleich_verjaehrung`).
* **Wiederaufnahme:** Das Finanzamt kann 2021 im Dezember 2026 noch wiederaufnehmen (Ermessen), im
  Jänner 2027 nicht mehr, wenn die Verjährung eingetreten ist und kein Antrag davor gestellt wurde und
  auch die drei Jahre ab Rechtskraft (15. März 2025) vorbei sind (§ 304 BAO; `finanzamt_wiederaufnahme`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: BAO § 108
(`NOR12043881`), § 109 (`NOR12043882`), § 110 (`NOR12043883`), § 207 (`NOR40161286`), § 208
(`NOR40143753`), § 209 (`NOR40178362`), § 209a (`NOR40205349`), § 210 (`NOR40013957`), § 212
(`NOR40254851`), § 217 (`NOR40205353`), § 245 (`NOR40145084`), § 262 (`NOR40263547`), § 264
(`NOR40189978`), § 303 (`NOR40145134`), § 304 (`NOR40205378`); außerdem EStG § 41 (siehe `EStG/Veranlagung.lean`), VwGVG § 7
(siehe `VwGVG/Beschwerde.lean`) und ZustG § 17 (siehe `ZustG/Zustellung.lean`).

## Nicht modelliert

* Ob der Bescheid richtig ist, die Begründung der Beschwerde und ihre Mängel, die Aussetzung der
  Einhebung (§ 212a) als Verfahren (hier nur als Schalter), die Verjährung der Einhebung (§ 238, siehe
  `BAO/Verjaehrung.lean`), die Berechnung der Einkommensteuer, die Wirkung eines Verlusts auf die
  Antragsveranlagung (es kommt nur auf die Frist an), das Verfahren vor dem Bundesfinanzgericht, das
  Ermessen bei Raten und Wiederaufnahme und das Finanzstrafrecht (AP 56).
* Der Basiszinssatz in den Raten-Beispielen ist erfunden (2 %), kein Wert aus dem RIS.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.9: Der Einkommensteuerbescheid kommt am Donnerstag (BAO, EStG § 41, VwGVG, ZustG) | `anna_beschwerdefrist`, `anna_postenlauf`, `anna_saeumnis`, `anna_antrag`, `finanzamt_wiederaufnahme`

namespace AustrianLawLean.Faelle.Steuerbescheid

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO

/-- Teil 1: Beschwerdefrist bei Zustellung am Donnerstag 3. Dezember 2026: nach der BAO endet sie am
    4. Jänner 2027, nach dem VwGVG am 31. Dezember 2026. -/
theorem anna_beschwerdefrist :
    let z := tagNr 2026 12 3
    Beschwerde.monatsfristEnde kalender2026 z = tagNr 2027 1 4 ∧
    VwGVG.Beschwerde.beschwerdefristEnde kalender2026 .bescheid z = tagNr 2026 12 31 := by
  decide

/-- Teil 2: Postenlauf. Anna gibt die Beschwerde am 4. Jänner zur Post, sie langt am 7. Jänner ein:
    rechtzeitig. Käme es auf das Einlangen an, wäre sie verspätet. Wäre sie am 5. Jänner zur Post
    gegeben worden, wäre sie verspätet. -/
theorem anna_postenlauf :
    let z := some (tagNr 2026 12 3)
    let e : Fristen.Einbringung := { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 7) }
    Beschwerde.pruefe kalender2026 z none e = .rechtzeitig ∧
    Beschwerde.pruefe kalender2026 z none e true = .verspaetet ∧
    Beschwerde.pruefe kalender2026 z none { e with uebergabe := tagNr 2027 1 5 } = .verspaetet := by
  decide

/-- Teil 3: Hinterlegung am 3. Dezember, Rückkehr am Samstag 12. Dezember: Die Zustellung wird am Montag
    14. Dezember wirksam, die Beschwerdefrist endet am 14. Jänner 2027 (Donnerstag). Nicht zugestellt ist
    nicht dasselbe wie zugestellt: ohne ordnungsgemäße Verständigung läuft keine Frist. -/
theorem anna_hinterlegung :
    let h : ZustG.Zustellung.Hinterlegung :=
      { beginn := tagNr 2026 12 3, rueckkehr := .zurueckAm (tagNr 2026 12 12) }
    let zu := ZustG.Zustellung.zustellungHinterlegung kalender2026 h
    let zu0 := ZustG.Zustellung.zustellungHinterlegung kalender2026 { h with verstaendigungOk := false }
    (Fristen.fristbeginnErledigung zu).map (Beschwerde.monatsfristEnde kalender2026 · none)
      = some (tagNr 2027 1 14) ∧
    Beschwerde.pruefe kalender2026 (Fristen.fristbeginnErledigung zu0) none
      { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 5) } = .keinFristbeginn := by
  decide

/-- Teil 4: Fälligkeit und Säumniszuschlag. Fällig am 4. Jänner 2027; Zahlung am 8. Jänner (drei Werktage
    Säumnis): ohne pünktliche Vorgeschichte 120 Euro, mit ihr keiner; bei Aussetzung keiner; bei 1 000 Euro
    Rückstand unter 50 Euro, nicht festgesetzt. Angenommen: Es liegt kein Antrag auf Herabsetzung vor (§ 217 Abs 7 BAO);
    dann kommt es auf das grobe Verschulden, eine Wertung, nicht an. -/
theorem anna_saeumnis :
    let f := Saeumnis.faelligkeitstag kalender2026 ⟨2026, 12, 3⟩
    let z : Saeumnis.Zahlung := { betragCent := 600000, faellig := f, entrichtet := tagNr 2027 1 8 }
    f = tagNr 2027 1 4 ∧
    Saeumnis.ersterMitSperren kalender2026 true z ⟨false, false, false, false⟩ = some (.festgesetzt 12000) ∧
    Saeumnis.ersterMitSperren kalender2026 true { z with puenktlichSechsMonate := true } ⟨false, false, false, false⟩ = some .keinWegenFuenfTagen ∧
    Saeumnis.ersterMitSperren kalender2026 true { z with ausgesetzt := true } ⟨false, false, false, false⟩ = some .keinWegenAussetzung ∧
    Saeumnis.ersterMitSperren kalender2026 true { z with betragCent := 100000 } ⟨false, false, false, false⟩ = some .keinWegenBagatelle := by
  decide

/-- Teil 5: Raten. Erhebliche Härte und glaubhafte Entrichtung binnen angemessener Frist: Ermessen der
    Behörde. Ohne Härte: nicht möglich. Stundungszinsen für 90 Tage auf 6 000 Euro bei einem angenommenen
    Basiszinssatz von 2 % (6,5 % pro Jahr), ab der Fälligkeit am 4. Jänner 2027: 96,12 Euro. -/
theorem anna_raten :
    Saeumnis.zahlungserleichterung true true true = .ermessen ∧
    Saeumnis.zahlungserleichterung false false false = .keineErheblicheHaerte ∧
    Verzinsung205a.stundungszinsen true 600000 ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ [(90, 200)] =
      .betragCent 9612 := by
  decide +kernel

/-- Teil 6: Beschwerdevorentscheidung. Die Beschwerde langt am 7. Jänner 2027 ein; Annas Antrag allein
    genügt nicht: Das Finanzamt legt am 7. April (noch rechtzeitig, drei Monate) vor: Beschwerdevorentscheidung
    unterbleibt; am 8. April wäre die Frist versäumt, und es bleibt bei der Pflicht. -/
theorem anna_bve :
    Beschwerde.bveStatus true (Beschwerde.vorlageBinnenDreiMonaten kalender2026 ⟨2027, 1, 7⟩ (tagNr 2027 4 7))
      false false = .unterbleibtAntragUndVorlage ∧
    Beschwerde.bveStatus true (Beschwerde.vorlageBinnenDreiMonaten kalender2026 ⟨2027, 1, 7⟩ (tagNr 2027 4 8))
      false false = .zuErlassen := by
  decide

/-- Teil 7: Antragsveranlagung und Verjährung. Stand 5. Dezember 2026: Der Antrag für 2021 ist
    rechtzeitig, der für 2020 verfristet; das Recht, die Einkommensteuer 2021 festzusetzen, besteht
    (verjährt mit Ablauf 2026), das für 2020 nicht mehr. -/
theorem anna_antrag :
    let heute := tagNr 2026 12 5
    EStG.Veranlagung.art {} true 2021 2026 = .antrag ∧
    EStG.Veranlagung.art {} true 2020 2026 = .verfristet ∧
    Verjaehrung.festsetzungsrecht { entstehung := ⟨2021, 12, 31⟩ } heute = .moeglich ∧
    Verjaehrung.festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩ } heute = .verjaehrtRelativ := by
  decide

/-- Teil 8: Wiederaufnahme für 2021. Am 5. Dezember 2026 im Ermessen des Finanzamts; am 15. Jänner 2027
    nicht mehr (verjährt, kein Antrag davor, drei Jahre ab 15. März 2022 vorbei). -/
theorem finanzamt_wiederaufnahme :
    let a : Verjaehrung.Anspruch := { entstehung := ⟨2021, 12, 31⟩ }
    Wiederaufnahme.pruefe kalender2026 a (some .neuHervorgekommen) true false ⟨2022, 3, 15⟩
      (tagNr 2026 12 5) = .ermessen ∧
    Wiederaufnahme.pruefe kalender2026 a (some .neuHervorgekommen) true false ⟨2022, 3, 15⟩
      (tagNr 2027 1 15) = .verjaehrtNichtMehrZulaessig := by
  decide

end AustrianLawLean.Faelle.Steuerbescheid
