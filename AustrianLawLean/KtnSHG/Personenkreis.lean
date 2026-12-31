import AustrianLawLean.KtnSHG.Anspruch
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Sozialhilfegesetz 2021: Ausnahmen zum persönlichen Kreis (§ 6 Abs 2, 5 Z 6 und 7, Abs 6 und 7 K-SHG 2021)

Fassung: RIS, Stand 29. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 6
(`LKT40019895`, ab 1. Jänner 2025; frühere Fassung `LKT40018058`, 1. Mai 2023 bis 31. Dezember 2024). Die in Abs 5 Z 6 genannte
Leistung nach § 9 des Kärntner Pflege- und Betreuungsgesetzes (`LKT40017307`) ist die befristete stationäre Unterbringung
(Übergangspflege und Kurzzeitpflege).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 2 (bis 31. Dezember 2024):** „Obdachlose Personen, die ihren tatsächlichen dauernden Aufenthalt in Kärnten durch Vorlage
  einer Hauptwohnsitzbestätigung gemäß § 19a des Meldegesetzes 1991 nachweisen können, sind Personen gemäß Abs. 1 gleichgestellt.“
* **§ 6 Abs 5 Z 6:** „Personen mit Leistungen nach dem Kärntner Chancengleichheitsgesetz oder dem Kärntner Pflege- und
  Betreuungsgesetz, ausgenommen Leistungen nach § 9 des Kärntner Pflege- und Betreuungsgesetzes, sowie Personen in
  sozialpädagogischen Einrichtungen nach dem Kärntner Kinder- und Jugendhilfegesetz, ausgenommen kurzzeitige Unterbringungen;“
* **§ 6 Abs 5 Z 7:** „sonstige stationäre Einrichtungen, in denen der allgemeine Lebensunterhalt und der Wohnbedarf vollständig
  gedeckt ist und in denen keine Leistungen nach diesem Gesetz oder in Z 4 oder 6 genannte Leistungen erbracht werden.“
* **§ 6 Abs 6:** „Bei medizinisch indizierten Aufenthalten in Krankenanstalten, Einrichtungen für Suchterkrankte, Einrichtungen zur
  Rehabilitation oder vergleichbare Einrichtungen des Gesundheitswesens sind Änderungen des tatsächlichen Aufenthaltes gemäß Abs. 1
  für die Dauer der bewilligten oder notwendigen Leistung in dieser Einrichtung außer Acht zu lassen.“
* **§ 6 Abs 7:** „Im Einzelfall dürfen abweichend von Abs. 3 oder 4 Leistungen nach §§ 12 bis 17 oder abweichend von Abs. 1 bis 5
  Leistungen nach §§ 18 bis 20 an Personen erbracht werden, die sich rechtmäßig im Österreich aufhalten, wenn dies auf Grund der
  persönlichen, sozialen oder wirtschaftlichen Verhältnisse dieser Personen zur Vermeidung einer besonderen sozialen Härte oder zur
  Verhinderung einer Gewaltbedrohung (§ 18) geboten erscheint.“

## Geltungsbeginn

Abs 6 und 7 stehen seit 1. Mai 2023 im Gesetz (`LKT40018058`; die Fassung davor, `LKT40015145`, endet mit Abs 5 Z 5), Abs 5 Z 6 und
7 seit 1. Jänner 2025, Abs 2 entfiel mit diesem Tag. `persoenlich` rechnet ab 1. Mai 2023 und gibt davor `none`; für frühere Tage
siehe `KtnSHG.Verfahren.anspruchAm` (dort auch der Übergang für subsidiär Schutzberechtigte, § 44 Abs 7). Maßgeblich ist der Tag,
für den die Leistung beurteilt wird (**Lesart**). Für die Ausschlüsse ab 1. Jänner 2025 haben wir im Text der Schlussbestimmungen
keine Regel für laufende Leistungen nach §§ 12 bis 20 gefunden; die Neubemessung nach Art. IV Abs. 3 LGBl. Nr. 29/2023 (im
Gesamttext in der Anlage) betrifft das Jahr 2023.

## Lesarten

* Abs 6 wirkt auf den tatsächlichen Aufenthalt nach Abs 1 **und** auf den Ausschluss des Abs 5 Z 1 (‚ohne tatsächlichen Aufenthalt in
  Kärnten‘), weil beide dasselbe Merkmal nennen. Den Hauptwohnsitz ersetzt er nicht (`abs6_ersetzt_keinen_hauptwohnsitz`).
* Abs 6 spricht von ‚Änderungen‘: Außer Acht bleibt der Wechsel nur, wer vorher in Kärnten war.
* Abs 7 nennt die Gewaltbedrohung in beiden Zweigen, auch für §§ 12 bis 17 (Wortlaut).
* ‚Gewaltbedrohung (§ 18)‘: § 18 Abs 1 spricht von Gewalt durch Angehörige oder Lebensgefährten. Die Eingabe `gewalt` meint eine solche
  Bedrohung; ob der Verweis Gewalt anderer Personen ausschließt, ist offen und nicht entschieden.
* Abs 5 Z 7 gilt nach dem Wortlaut auch für eine Einrichtung nach Abs 6, wenn sie Lebensunterhalt und Wohnbedarf vollständig deckt:
  Abs 6 betrifft nur den Aufenthalt (`z7_auch_in_gesundheitseinrichtung`). Die Gegenlesart, Abs 6 setze den Anspruch dort voraus,
  führt das Modell nicht.
* Ob die von Z 6 ausgenommene Leistung nach § 9 K-PBG eine ‚in Z 4 oder 6 genannte Leistung‘ im Sinn der Z 7 ist, sagt der Text nicht:
  In einer voll deckenden Einrichtung mit nur dieser Leistung ist der Ausschluss `offen`.
* §§ 18 bis 20 an Personen, die schon Abs 1 bis 5 erfüllen, bleiben möglich; Abs 7 erweitert den Kreis nur.

## Rechtsprechung

Abgefragt am 29. 12. 2026 (RIS-Abkürzung „SHG Krnt 2021“, Norm § 6): beim LVwG Kärnten vier Treffer (KLVwG-1495/3/2024,
KLVwG-118/2/2024, KLVwG-1961/8/2022, KLVwG-1037/5/2021; laut Normenfeld zu § 6 Abs 1 und 2 sowie § 44 Abs 7, Einordnung in
`KtnSHG.Fassungen`), beim VwGH keine Rechtssätze. Zu Abs 6 und 7 und zu Abs 5 Z 6 und 7 haben wir keine Entscheidung gefunden.

## Befunde

* **Kurzzeit- und Übergangspflege schließen nicht aus (`kurzzeitpflege_schliesst_nicht_aus`):** Abs 5 Z 6 nimmt die Leistungen nach
  § 9 K-PBG aus; andere Leistungen nach dem K-PBG oder nach dem Chancengleichheitsgesetz schließen aus.
* **§§ 18 bis 20 auch für Asylwerber, subsidiär Schutzberechtigte und ohne Wohnsitz (`abs7_oeffnet_18_bis_20`):** im Einzelfall, bei
  rechtmäßigem Aufenthalt und Härte oder Gewaltbedrohung. Für §§ 12 bis 17 bleiben Asylwerber und subsidiär Schutzberechtigte ausgeschlossen (`asyl_subsidiaer_12_bis_17_nie`), und ohne
  Hauptwohnsitz bleibt es im Beispiel bei nein (`abs7_nicht_12_bis_17`).
* **Die Gewaltbedrohung genügt neben der Härte (`gewalt_genuegt`):** `KtnSHG.Anspruch.anspruch` kennt dafür keine eigene Eingabe.

## Nicht modelliert

* **Sozialhilfe-Grundsatzgesetz:** Das Verhältnis des § 6 (besonders Abs 7 für die Leistungen der §§ 12 bis 17) zum
  Sozialhilfe-Grundsatzgesetz des Bundes ist nicht geprüft; das Modell gibt den Wortlaut des Landesgesetzes wieder.
* Ob eine Unterbringung ‚kurzzeitig‘ ist, ein Aufenthalt medizinisch indiziert, bewilligt oder notwendig, eine Härte besteht oder eine
  Gewaltbedrohung zu verhindern ist: Wertungen.
* Die Leistungen selbst (`KtnSHG.Sonderleistungen`) und die Form der Zuerkennung nach Abs 8 (`KtnSHG.Sonderleistungen.rechtsanspruch`).
* Ein `ja` heißt nur, dass § 6 nicht entgegensteht: §§ 18 bis 20 und Abs 7 geben keinen Rechtsanspruch, die Notlage ist nicht geprüft.

* @nicht-modelliert 20000380/p6/abs8: Form der Zuerkennung und Weg des Ersatzes nach Abs 7; den Rechtsanspruch rechnet
  `KtnSHG.Sonderleistungen.rechtsanspruch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 2, 5 Z 6 und 7, Abs 6 und 7 K-SHG 2021 (Ausnahmen zum persönlichen Kreis) | `kurzzeitpflege_schliesst_nicht_aus`, `abs7_oeffnet_18_bis_20`, `gewalt_genuegt`

namespace AustrianLawLean.KtnSHG.Personenkreis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG

/-- Die zwei Gruppen von Leistungen, die § 6 Abs 7 unterscheidet. -/
inductive Leistungsart where
  /-- §§ 12 bis 17: Lebensunterhalt, Zuschläge und die weiteren Leistungen. -/
  | paragraphen12bis17
  /-- §§ 18 bis 20: Gewaltbedrohung, Schuldenberatung, Wohnungslosigkeit. -/
  | paragraphen18bis20
  deriving DecidableEq, Repr

/-- Versorgung und Unterbringung nach § 6 Abs 5 Z 6 und 7. -/
structure Versorgung where
  /-- Leistungen nach dem Kärntner Chancengleichheitsgesetz (Z 6). -/
  chancengleichheit : Bool
  /-- Leistungen nach dem Kärntner Pflege- und Betreuungsgesetz außer § 9 (Z 6). -/
  pflegeAusserParagraph9 : Bool
  /-- Leistungen nach § 9 K-PBG: Übergangs- oder Kurzzeitpflege (von Z 6 ausgenommen). -/
  pflegeParagraph9 : Bool
  /-- In einer sozialpädagogischen Einrichtung nach dem Kärntner Kinder- und Jugendhilfegesetz (Z 6). -/
  sozialpaedagogisch : Bool
  /-- Diese Unterbringung ist kurzzeitig (Wertung; Z 6 nimmt sie aus). -/
  kurzzeitig : Wertung
  /-- In einer sonstigen stationären Einrichtung, die Lebensunterhalt und Wohnbedarf vollständig deckt (Z 7). -/
  stationaerGedeckt : Bool
  /-- Dort werden Leistungen nach diesem Gesetz oder in Z 4 oder 6 genannte Leistungen erbracht (Z 7); die Leistung nach § 9 K-PBG
      zählt hier nicht mit, sie steht in `pflegeParagraph9`. -/
  genannteLeistungenDort : Bool

/-- Keine Versorgung und keine Einrichtung. -/
def musterOhne : Versorgung :=
  { chancengleichheit := false, pflegeAusserParagraph9 := false, pflegeParagraph9 := false, sozialpaedagogisch := false,
    kurzzeitig := offen, stationaerGedeckt := false, genannteLeistungenDort := false }

/-- § 6 Abs 5 Z 6: ausgeschlossen? Die Leistung nach § 9 K-PBG zählt nicht.
    @key 20000380/p6/abs5/z6 -/
def ausschlussZ6 (v : Versorgung) : Wertung :=
  oder (ofBool (v.chancengleichheit || v.pflegeAusserParagraph9))
    (und (ofBool v.sozialpaedagogisch) (nicht v.kurzzeitig))

/-- § 6 Abs 5 Z 7: ausgeschlossen?
    @key 20000380/p6/abs5/z7 -/
def ausschlussZ7 (v : Versorgung) : Wertung :=
  if v.stationaerGedeckt && !v.genannteLeistungenDort then (if v.pflegeParagraph9 then offen else ja) else nein

/-- Wohnsitz und Aufenthalt nach § 6 Abs 1, 2 und 6. -/
structure Aufenthalt where
  /-- Hauptwohnsitz in Kärnten (Abs 1). -/
  hauptwohnsitzKtn : Bool
  /-- Tatsächlicher Aufenthalt in Kärnten (Abs 1). -/
  tatsaechlichKtn : Bool
  /-- Vor dem Wechsel tatsächlich in Kärnten (Abs 6 spricht von Änderungen). -/
  vorherTatsaechlichKtn : Bool
  /-- Jetzt in Krankenanstalt, Sucht-, Reha- oder vergleichbarer Einrichtung des Gesundheitswesens (Abs 6). -/
  gesundheitseinrichtung : Bool
  /-- Der Aufenthalt dort ist medizinisch indiziert und die Leistung noch bewilligt oder notwendig (Abs 6, Wertung). -/
  medizinischUndInDauer : Wertung
  /-- Obdachlos und tatsächlicher dauernder Aufenthalt in Kärnten durch Hauptwohnsitzbestätigung nach § 19a MeldeG nachgewiesen
      (Abs 2 bis 31. Dezember 2024). -/
  obdachlosBestaetigt : Bool

/-- Muster: Hauptwohnsitz und Aufenthalt in Kärnten. -/
def musterKtn : Aufenthalt :=
  { hauptwohnsitzKtn := true, tatsaechlichKtn := true, vorherTatsaechlichKtn := true, gesundheitseinrichtung := false,
    medizinischUndInDauer := offen, obdachlosBestaetigt := false }

/-- Muster: Behandlung außerhalb Kärntens, Hauptwohnsitz geblieben. -/
def musterBehandlungAuswaerts : Aufenthalt :=
  { musterKtn with tatsaechlichKtn := false, gesundheitseinrichtung := true, medizinischUndInDauer := ja }

/-- § 6 Abs 1 mit Abs 6 und, bis 31. Dezember 2024, Abs 2.
    @key 20000380/p6/abs1
    @key 20000380/p6/abs2
    @key 20000380/p6/abs6 -/
def aufenthaltErfuellt (stichtag : Datum) (a : Aufenthalt) : Wertung :=
  let tatsaechlich :=
    if a.tatsaechlichKtn then ja
    else if a.gesundheitseinrichtung && a.vorherTatsaechlichKtn then a.medizinischUndInDauer else nein
  und (ofBool (a.hauptwohnsitzKtn || (Datum.lt stichtag ⟨2025, 1, 1⟩ && a.obdachlosBestaetigt))) tatsaechlich

/-- Abs 5 Z 6 und 7 in der Fassung des Stichtags. -/
def versorgungsAusschluss (stichtag : Datum) (v : Versorgung) : Wertung :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then nein else oder (ausschlussZ6 v) (ausschlussZ7 v)

/-- Abs 1 bis 5 samt Abs 6: Status, Aufenthalt und Ausschlüsse. Die Felder `wohnsitzUndAufenthaltKtn`, `anderweitigVersorgt` und
    `stationaer` von `p` werden nicht gelesen; an ihre Stelle treten `a` und `v`. `haerte` ist die Ausnahme von Abs 3 und 4. Status,
    Wartefrist und die Ausschlüsse Z 2 bis 5 rechnet `KtnSHG.Anspruch.anspruch`.
    @key 20000380/p6/abs3
    @key 20000380/p6/abs4
    @key 20000380/p6/abs5 -/
def kern (stichtag : Datum) (p : Anspruch.Person) (a : Aufenthalt) (v : Versorgung) (haerte : Wertung) : Wertung :=
  und (aufenthaltErfuellt stichtag a)
    (und (nicht (versorgungsAusschluss stichtag v))
      (Anspruch.anspruch { p with wohnsitzUndAufenthaltKtn := true, anderweitigVersorgt := false, stationaer := false,
                                  haerteAusnahme := haerte }))

/-- § 6: Steht der persönliche Kreis der Leistung entgegen? `ja`: nein, er steht nicht entgegen (bei Abs 7 und §§ 18 bis 20 ist die
    Leistung eine Kann-Leistung). `gewalt`: Die Leistung ist zur Verhinderung einer Gewaltbedrohung geboten (Abs 7). Vor dem 1. Mai 2023
    `none`.
    @key 20000380/p6/abs7 -/
def persoenlich (stichtag : Datum) (art : Leistungsart) (p : Anspruch.Person) (a : Aufenthalt) (v : Versorgung)
    (gewalt : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 5, 1⟩ then none else
  let haerte := oder p.haerteAusnahme gewalt
  some <| match art with
    | .paragraphen12bis17 => kern stichtag p a v haerte
    | .paragraphen18bis20 => oder (kern stichtag p a v nein) (if p.rechtmaessig then haerte else nein)

/-- Abs 5 Z 6: Kurzzeit- oder Übergangspflege schließt nicht aus, eine andere Leistung nach dem Pflege- und Betreuungsgesetz oder nach
    dem Chancengleichheitsgesetz schon. -/
theorem kurzzeitpflege_schliesst_nicht_aus :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
        { musterOhne with pflegeParagraph9 := true } nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
        { musterOhne with pflegeAusserParagraph9 := true } nein = some nein ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
        { musterOhne with chancengleichheit := true } nein = some nein := by decide

/-- Für alle Versorgungslagen: Die Leistung nach § 9 K-PBG ändert den Ausschluss nach Z 6 nicht. -/
theorem paragraph9_ohne_wirkung (v : Versorgung) (b : Bool) : ausschlussZ6 { v with pflegeParagraph9 := b } = ausschlussZ6 v := rfl

example : ausschlussZ6 { musterOhne with pflegeAusserParagraph9 := true, pflegeParagraph9 := true } = ja := by decide

/-- Abs 5 Z 6, zweiter Fall: sozialpädagogische Einrichtung; kurzzeitig nicht, sonst ja, ungeklärt offen. -/
theorem sozialpaedagogisch_nach_dauer :
    ausschlussZ6 { musterOhne with sozialpaedagogisch := true, kurzzeitig := ja } = nein ∧
    ausschlussZ6 { musterOhne with sozialpaedagogisch := true, kurzzeitig := nein } = ja ∧
    ausschlussZ6 { musterOhne with sozialpaedagogisch := true, kurzzeitig := offen } = offen := by decide

/-- Abs 5 Z 7: nur die Einrichtung ohne die genannten Leistungen schließt aus; mit bloß der Leistung nach § 9 K-PBG offen. -/
theorem stationaer_nur_ohne_leistungen :
    ausschlussZ7 { musterOhne with stationaerGedeckt := true } = ja ∧
    ausschlussZ7 { musterOhne with stationaerGedeckt := true, genannteLeistungenDort := true } = nein ∧
    ausschlussZ7 { musterOhne with stationaerGedeckt := true, pflegeParagraph9 := true } = offen ∧
    ausschlussZ7 musterOhne = nein := by decide

/-- Lesart nach dem Wortlaut: Auch während einer medizinischen Behandlung nach Abs 6 schließt Z 7 aus, wenn die Einrichtung alles deckt. -/
theorem z7_auch_in_gesundheitseinrichtung :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterBehandlungAuswaerts
      { musterOhne with stationaerGedeckt := true } nein = some nein := by decide

/-- Abs 5 Z 6 und 7 wirken ab 1. Jänner 2025. -/
theorem versorgung_ab_2025 :
    persoenlich ⟨2024, 12, 31⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
        { musterOhne with chancengleichheit := true } nein = some ja ∧
    persoenlich ⟨2025, 1, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
        { musterOhne with chancengleichheit := true } nein = some nein := by decide

/-- Abs 6: Die Behandlung außerhalb Kärntens ändert nichts, solange sie in der bewilligten oder notwendigen Dauer liegt; danach fehlt der
    Aufenthalt. -/
theorem abs6_behandlung :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterBehandlungAuswaerts musterOhne nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger
        { musterBehandlungAuswaerts with medizinischUndInDauer := nein } musterOhne nein = some nein ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger
        { musterBehandlungAuswaerts with medizinischUndInDauer := offen } musterOhne nein = some offen ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger
        { musterBehandlungAuswaerts with vorherTatsaechlichKtn := false } musterOhne nein = some nein := by decide

/-- Abs 6 ersetzt den Hauptwohnsitz nicht (ab 2025, ohne Abs 2): für jeden Tag ab 1. Jänner 2025 und alle Lagen ohne Hauptwohnsitz. -/
theorem abs6_ersetzt_keinen_hauptwohnsitz (t : Datum) (hz : Datum.lt t ⟨2025, 1, 1⟩ = false) (a : Aufenthalt)
    (h : a.hauptwohnsitzKtn = false) : aufenthaltErfuellt t a = nein := by
  cases ha : a.medizinischUndInDauer <;>
    simp [aufenthaltErfuellt, h, hz, ha, ofBool, und]

example : aufenthaltErfuellt ⟨2025, 1, 1⟩ { musterBehandlungAuswaerts with hauptwohnsitzKtn := false } = nein := by decide

/-- Abs 2: Die Bestätigung nach § 19a MeldeG ersetzt Abs 1 bis 31. Dezember 2024, danach nicht. -/
theorem obdachlose_bis_2024 :
    aufenthaltErfuellt ⟨2024, 12, 31⟩ { musterKtn with hauptwohnsitzKtn := false, obdachlosBestaetigt := true } = ja ∧
    aufenthaltErfuellt ⟨2025, 1, 1⟩ { musterKtn with hauptwohnsitzKtn := false, obdachlosBestaetigt := true } = nein := by decide

/-- Die Gleichgestellten nach Abs 2 sind Personen nach Abs 1: Abs 6 gilt auch für sie. -/
example : aufenthaltErfuellt ⟨2024, 6, 1⟩
    { musterBehandlungAuswaerts with hauptwohnsitzKtn := false, obdachlosBestaetigt := true } = ja := by decide

/-- Abs 7 für §§ 18 bis 20: auch Asylwerber, subsidiär Schutzberechtigte und Personen ohne Kärntner Wohnsitz, wenn sie sich rechtmäßig
    aufhalten und die Härte feststeht; ohne rechtmäßigen Aufenthalt nicht. -/
theorem abs7_oeffnet_18_bis_20 :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20 { Anspruch.musterFremd 12 with status := .asylwerber, haerteAusnahme := ja } musterKtn
        musterOhne nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20 { Anspruch.musterFremd 12 with status := .subsidiaer, haerteAusnahme := ja } musterKtn
        musterOhne nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20 { Anspruch.musterStaatsbuerger with haerteAusnahme := ja }
        { musterKtn with hauptwohnsitzKtn := false } musterOhne nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20
        { Anspruch.musterFremd 12 with status := .asylwerber, haerteAusnahme := ja, rechtmaessig := false } musterKtn
        musterOhne ja = some nein := by decide

/-- Abs 7 für §§ 12 bis 17 weicht nur von Abs 3 und 4 ab: Für Asylwerber, subsidiär Schutzberechtigte und ohne Hauptwohnsitz bleibt es bei
    nein, auch bei Härte und Gewaltbedrohung. -/
theorem abs7_nicht_12_bis_17 :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 { Anspruch.musterFremd 12 with status := .asylwerber, haerteAusnahme := ja } musterKtn
        musterOhne ja = some nein ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 { Anspruch.musterFremd 12 with status := .subsidiaer, haerteAusnahme := ja } musterKtn
        musterOhne ja = some nein ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 { Anspruch.musterStaatsbuerger with haerteAusnahme := ja }
        { musterKtn with hauptwohnsitzKtn := false } musterOhne ja = some nein := by decide

/-- Im Modell, für jeden Tag und jede Lage: `kern` gibt Asylwerbern und subsidiär Schutzberechtigten nie ein `ja` oder `offen`. Den
    Übergang des § 44 Abs 7 für subsidiär Schutzberechtigte (Jänner bis Mai 2021) erfasst das nicht, siehe
    `KtnSHG.Verfahren.anspruchAm`; `persoenlich` rechnet erst ab 1. Mai 2023. -/
theorem asyl_subsidiaer_12_bis_17_nie (t : Datum) (p : Anspruch.Person) (hp : p.status = .asylwerber ∨ p.status = .subsidiaer)
    (a : Aufenthalt) (v : Versorgung) (h : Wertung) : kern t p a v h = nein := by
  unfold kern
  rcases hp with hp | hp <;> simp only [Anspruch.anspruch, hp] <;>
    cases aufenthaltErfuellt t a <;> cases versorgungsAusschluss t v <;> simp [und, nicht]

example : kern ⟨2026, 3, 1⟩ { Anspruch.musterFremd 72 with status := .subsidiaer } musterKtn musterOhne ja = nein := by decide

/-- Abs 7: Die Gewaltbedrohung genügt ohne Härte, in beiden Gruppen; ohne beides bleibt es vor fünf Jahren bei nein. -/
theorem gewalt_genuegt :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 (Anspruch.musterFremd 12) musterKtn musterOhne ja = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 (Anspruch.musterFremd 12) musterKtn musterOhne offen = some offen ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 (Anspruch.musterFremd 12) musterKtn musterOhne nein = some nein ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20 { Anspruch.musterFremd 12 with status := .asylwerber } musterKtn
        musterOhne ja = some ja := by decide

/-- Wer die Voraussetzungen ohne Abs 7 erfüllt, verliert §§ 18 bis 20 nicht: für jeden Tag ab 1. Mai 2023, alle Personen und Lagen. -/
theorem kern_reicht_fuer_18_bis_20 (t : Datum) (hz : Datum.lt t ⟨2023, 5, 1⟩ = false) (p : Anspruch.Person) (a : Aufenthalt)
    (v : Versorgung) (g : Wertung) (h : kern t p a v nein = ja) :
    persoenlich t .paragraphen18bis20 p a v g = some ja := by
  simp [persoenlich, hz, h, oder]

example : kern ⟨2026, 3, 1⟩ Anspruch.musterStaatsbuerger musterKtn musterOhne nein = ja := by decide

/-- Vor dem 1. Mai 2023 rechnet die Funktion nicht. -/
theorem vor_mai_2023_none :
    persoenlich ⟨2023, 4, 30⟩ .paragraphen18bis20 Anspruch.musterStaatsbuerger musterKtn musterOhne nein = none ∧
    persoenlich ⟨2023, 5, 1⟩ .paragraphen18bis20 Anspruch.musterStaatsbuerger musterKtn musterOhne nein = some ja := by decide

end AustrianLawLean.KtnSHG.Personenkreis
