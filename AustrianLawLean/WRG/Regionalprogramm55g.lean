import AustrianLawLean.WRG.Planungsorgan55
import AustrianLawLean.WRG.Anlagen

/-!
# §§ 55g und 55p WRG: Regionalprogramme und Nitrat

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 55g (`NOR40152039`), § 55p (`NOR40151494`).

Zitate:
* **§ 55g WRG:**
  * § 55g Abs 1 Satz 1: „Wenn dies zur Erreichung und Erhaltung der gemäß §§ 30a, 30c und 30d festgelegten Umweltziele in Umsetzung der konkreten Vorgaben (Maßnahmenprogramme) des Nationalen Gewässerbewirtschaftungsplanes oder zur Verringerung hochwasserbedingter nachteiliger Folgen für die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten erforderlich ist, hat der Landeshauptmann mit Verordnung für bestimmte Oberflächen- oder Grundwasserkörper oder Teile derselben, Einzugs-, Quell- oder Überflutungsgebiete“
  * § 55g Abs 1 Z 1 Satz 1: „– unbeschadet bestehender Rechte – wasserwirtschaftliche Regionalprogramme zu erlassen.“
  * § 55g Abs 1 Z 1 Satz 2: „Diese Regionalprogramme können zum Gegenstand haben:“
  * § 55g Abs 1 Z 1 lit a: „Widmungen für bestimmte wasserwirtschaftliche Zwecke,“
  * § 55g Abs 1 Z 1 lit b: „Einschränkungen bei der Verleihung von Wasserrechten,“
  * § 55g Abs 1 Z 1 lit c: „Gesichtspunkte bei der Handhabung der §§ 8, 9, 10, 15, 21, 21a, 28 bis 38, 40, 41, 42 und 112,“
  * § 55g Abs 1 Z 1 lit d: „die Beibehaltung eines bestimmten Zustandes,“
  * § 55g Abs 1 Z 1 lit e: „die Anerkennung wasserwirtschaftlicher Interessen bestimmter Beteiligter als rechtliche Interessen;“
  * § 55g Abs 1 Z 2 Satz 1: „Fristen für die Anpassung an einen gemäß § 33b verordneten Stand der Technik für bestehende Anlagen, die bereits einmal an den Stand der Technik angepasst haben, festzulegen.“
  * § 55g Abs 1 Z 2 Satz 2: „Die Übergangsfrist darf zehn Jahre nicht überschreiten;“
  * § 55g Abs 1 Z 3: „Programme gemäß § 33d Abs. 1und 2 zu erlassen;“
  * § 55g Abs 1 Z 4: „Programme gemäß § 33f Abs. 4 bis 6 zu erlassen;“
  * § 55g Abs 1 Z 5: „Standards (zB die Beste verfügbare Umweltpraxis) für Auswirkungen der Eingriffe von bestehenden und neu zu bewilligenden Anlagen auf der Grundlage von Katalogen gemäß § 55e Abs. 3 sowie Anpassungsfristen festzulegen.“
  * § 55g Abs 2: „Sofern im Nationalen Gewässerbewirtschaftungsplan gemäß § 55f Abs. 2 eine bundeseinheitliche Verwirklichung dieser Ziele oder einzelner Maßnahmen als kosteneffizientere Umsetzungsmaßnahme vorgesehen ist, ist der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zuständige Behörde für die Erlassung derartiger Maßnahmen.“
  * § 55g Abs 3 Satz 1: „Bescheide dürfen nur im Einklang mit dem Nationalen Gewässerbewirtschaftungsplan (Maßnahmenprogramm) sowie mit auf diesem basierenden Verordnungen (Abs. 1 Z 2 bis 5) erlassen werden.“
  * § 55g Abs 3 Satz 2: „Die Bewilligung eines mit einem wasserwirtschaftlichen Regionalprogramm (Abs. 1 Z 1) im Widerspruch stehenden Vorhabens ist nur zulässig, wenn das öffentliche Interesse an der Maßnahme jenes an der Einhaltung des Regionalprogrammes überwiegt.“
  * § 55g Abs 3 Satz 3: „Gegen einen Bescheid kann das wasserwirtschaftliche Planungsorgan im Rahmen seiner Parteistellung (§ 55 Abs. 5) wegen eines Widerspruchs mit einem Regional- oder Sanierungsprogramm Beschwerde an das Verwaltungsgericht erheben, sofern es dem Verfahren entweder nicht nachweislich beigezogen worden ist oder im Verfahren unter Bedachtnahme auf die in einem Regional- oder Sanierungsprogramm festgelegten Vorgaben (Maßnahmen) eine begründete negative Stellungnahme abgegeben hat.“
  * § 55g Abs 3 Satz 4: „Im Rahmen seiner Parteistellung besteht für das wasserwirtschaftliche Planungsorgan auch die Möglichkeit gegen das Erkenntnis eines Verwaltungsgerichtes Revision an den Verwaltungsgerichtshof zu erheben.“
* **§ 55p WRG:**
  * § 55p Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat durch Verordnung Programme zur schrittweisen Reduzierung und Verhinderung der weiteren Verschmutzung der Gewässer (§ 30) durch direkte oder indirekte Ableitungen von Stickstoffverbindungen aus landwirtschaftlichen Quellen zu erlassen.“
  * § 55p Abs 1 Satz 2: „Diese Programme haben Maßnahmen, Verfahren und Verhaltensweisen insbesondere betreffend Düngeverbotszeiträume, das Ausbringen von stickstoffhältigen Düngemitteln auf landwirtschaftlichen Nutzflächen und das Fassungsvermögen von Behältern zur Lagerung von Wirtschaftsdünger zu enthalten.“
  * § 55p Abs 1 Satz 3: „Durch diese Programme wird sichergestellt, dass bei landwirtschaftlichen Betrieben der auf den Boden ausgebrachte Wirtschaftsdünger, einschließlich des von den Tieren selbst ausgebrachten Dungs, eine Höchstmenge von 170 kg Stickstoff nach Abzug der Stall- und Lagerungsverluste pro Hektar und Jahr nicht überschreitet.“
  * § 55p Abs 1 Satz 4: „Diese Programme sind allgemein im öffentlichen Interesse einzuhalten.“
  * § 55p Abs 2 Satz 1: „In einem Programm mit den Zielsetzungen gemäß Abs. 1 können zusätzliche Kriterien (zB lange Wachstumsphasen, Pflanzen mit hohem Stickstoffbedarf, hoher Nettoniederschlag), Maßnahmen, Verfahren und Verhaltensweisen festgelegt werden, deren Vorliegen bzw. Einhaltung sicherstellen, dass die schrittweise Reduzierung und Verhinderung der weiteren Verschmutzung der Gewässer (§ 30) nicht gefährdet ist, wenn landwirtschaftliche Betriebe von der in Abs. 1 festgelegten Höchstmenge an Stickstoff abweichen.“
  * § 55p Abs 2 Satz 2: „Zugleich sind in einem solchen Programm Vorhaltungsverpflichtungen sowie die zur Einhaltung der Ausnahmebestimmungen weiters erforderlichen Regelungen, insbesondere Meldeverpflichtungen, zu treffen.“
  * § 55p Abs 2 Satz 3: „Strengere Regelungen gemäß § 34 bzw. § 33f betreffend wasserrechtlich besonders geschützter Gebiete bleiben unberührt.“
  * § 55p Abs 2 Satz 4: „Die Ausnahmebestimmungen bedürfen der Zustimmung der Europäischen Kommission gemäß Art. 9 iVm. Anhang III Z 2 lit. b der Richtlinie 91/676/EWG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026. Justiz: `WRG §55g` und `WRG §55p` je 0 Treffer. VwGH: `WRG 1959 §55g` (5 Treffer, alle gelesen), `WRG 1959 §55p` (1); in den Entscheidungstexten `'§ 55p WRG'` 0 Treffer. VfGH: `'Regionalprogramm' 'WRG'` 0 Treffer.

* **§ 55g Abs 3 Satz 2, VwGH Ra 2025/07/0022** (12. 3. 2026, `ECLI:AT:VWGH:2026:RA2025070022.L06`): »In einem Fall, in dem ein Vorhaben den öffentlichen Interessen, die durch ein wasserwirtschaftliches Regionalprogramm - wie das GWSP 2018 - definiert werden, widerspricht, kann eine Bewilligung im Sinn von § 55g Abs. 3 zweiter Satz WRG 1959 dennoch zu erteilen sein, wenn andere öffentliche Interessen für die Bewilligung sprechen und diese das Interesse an der Einhaltung des Regionalprogrammes überwiegen.« Die Abwägung (Eingabe `ueberwiegt`).
* **§ 55g Abs 3 Satz 2, VwGH Ra 2025/07/0022** (12. 3. 2026, `ECLI:AT:VWGH:2026:RA2025070022.L07`): »Ist das Vorhaben schon nach den - auch außerhalb des Regionalprogramms geltenden - Regelungen des WRG 1959 nicht bewilligungsfähig, kommt es also nicht darauf an, ob öffentliche Interessen, die für das Vorhaben sprechen, im Sinn von § 55g Abs. 3 zweiter Satz WRG 1959 jene an der Einhaltung des Regionalprogramms überwiegen.« Die übrigen Voraussetzungen gehen vor (Eingabe `sonstigeVoraussetzungen`).
* **§ 55g Abs 1, VwGH Ra 2025/07/0022** (12. 3. 2026, `ECLI:AT:VWGH:2026:RA2025070022.L04`): »Zum Verständnis des § 2 Abs. 1 GWSP 2018 ist zu beachten, dass die Bestimmung (im Sinn von § 55g Abs. 1 WRG 1959) den in § 30c Abs. 1 WRG 1959 festgelegten Umweltzielen dient.« Zum Zweck der Programme.
* **§ 55g Abs 3, VwGH Ra 2021/07/0003** (30. 6. 2022, `ECLI:AT:VWGH:2022:RA2021070003.L06`): »So regelt etwa § 55g Abs. 3 WRG 1959 ausdrücklich, dass Bescheide nur im Einklang mit dem Nationalen Gewässerbewirtschaftungsplan (Maßnahmenprogramm) sowie mit auf diesem basierenden Verordnungen erlassen werden dürfen und die Bewilligung eines mit einem wasserwirtschaftlichen Regionalprogramm im Widerspruch stehenden Vorhabens "nur" - aber immerhin - zulässig ist, wenn das öffentliche Interesse an der Maßnahme jenes an der Einhaltung des Regionalprogrammes überwiegt.« Bestätigt die Lesart von Abs 3.
* **§ 55g, VwGH Ro 2020/07/0004** (6. 5. 2024): zum Verbesserungsgebot, siehe `WRG.Planungszyklus55c`.
* **§ 55p Abs 1, VwGH Ro 2017/07/0008** (30. 5. 2017, `ECLI:AT:VWGH:2017:RO2017070008.J01`): »Bei Anträgen nach § 55p Abs 1 WRG 1959 handelt es sich um den Vollzugsbereich des WRG 1959 in mittelbarer Bundesverwaltung« Zur Zuständigkeit der Verwaltungsgerichte für Anträge auf ein Programm, nicht modelliert.

## Spannungen

### Das Überwiegen nach § 55g Abs 3 wird erst geprüft, wenn das Vorhaben sonst bewilligungsfähig ist
**Art:** Ergänzung

**Wortlaut:** § 55g Abs 3 Satz 2 WRG „Die Bewilligung eines mit einem wasserwirtschaftlichen Regionalprogramm (Abs. 1 Z 1) im Widerspruch stehenden Vorhabens ist nur zulässig, wenn das öffentliche Interesse an der Maßnahme jenes an der Einhaltung des Regionalprogrammes überwiegt.“ (`NOR40152039`)

**Rechtsprechung:** VwGH Ra 2025/07/0022, 12. 3. 2026: »Auch insoweit kann eine Abwägung, ob ein bestehendes öffentliches Interesse an einem beantragten Vorhaben im Sinn von § 55g Abs. 3 zweiter Satz WRG 1959 jenes an der Einhaltung des Regionalprogrammes überwiegt, somit erst dann einsetzen, wenn feststeht, dass dem Vorhaben nicht schon die allgemein nach dem WRG 1959 geltenden Bestimmungen für die Bewilligung von Vorhaben entgegenstehen.«

**Modell:** Das Ergebnis ist ‚unzulässig‘, sobald feststeht, dass die übrigen Voraussetzungen fehlen, auch wenn das Interesse überwiegt (`bewilligung55g_sonstige_zuerst`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚unbeschadet bestehender Rechte‘ (§ 55g Abs 1 Z 1):** Ob ein Regionalprogramm die Wiederverleihung eines bestehenden Rechts berühren kann, sagt der Text nicht; das Modell rechnet dazu nichts.
* **‚höchstens zehn Jahre‘ (§ 55g Abs 1 Z 2):** Ob der zehnte Jahrestag noch darunter fällt, ist eine Zählweise; das Modell zählt ihn mit.
* **‚Abs. 1und 2‘ (§ 55g Abs 1 Z 3):** Das Leerzeichen fehlt schon im BGBl I 2003/82; ohne Folge für den Inhalt.

## Annahmen

* Die Antworten zu Abs 3 gelten für Bescheide ab dem 1. Jänner 2014 (Fassung `NOR40152039`); davor keine Antwort.
* Ob ein Vorhaben im Widerspruch zum Plan oder Programm steht, ob das Interesse überwiegt und ob die übrigen Voraussetzungen vorliegen, sind Eingaben. Eine Ausnahme nach § 104a ist nicht geprüft.
* § 32 Abs 2 lit f rechnet den Wirtschaftsdünger ‚in feldfallender Wirkung‘ an, § 55p nach Abzug der Stall- und Lagerungsverluste; dass beide Mengen gleich sind, nimmt nur das Beispiel an.
* Höchstmenge nach § 55p: Stickstoff nach Abzug der Stall- und Lagerungsverluste in Kilogramm je Hektar und Jahr, aus Wirtschaftsdünger einschließlich des von den Tieren selbst ausgebrachten Dungs, bei landwirtschaftlichen Betrieben. Die Verordnung dazu ist die Nitrat-Aktionsprogramm-Verordnung (NAPV, BGBl II 2022/495, geändert durch BGBl II 2024/198 und 2024/277); ihren Inhalt rechnet dieses Modul nicht.

## Befunde

* **Befund in Alltagssprache (`bewilligung55g_ueberwiegen_noetig`):** Ein Vorhaben gegen ein Regionalprogramm kann nur bewilligt werden, wenn das öffentliche Interesse daran das Interesse an der Einhaltung des Programms überwiegt und auch sonst alles passt.
* **Befund in Alltagssprache (`wrg_170_und_175_verschiedene_grenzen`):** Die 170 Kilogramm Stickstoff des § 55p und die 175 Kilogramm des § 32 Abs 2 lit f sind zwei verschiedene Grenzen: Wer 170 aus Wirtschaftsdünger ausbringt, liegt an der einen Grenze; sind sie bei lit f voll anzurechnen, ist er mit 6 weiteren Kilogramm Handelsdünger ohne Gründeckung bewilligungspflichtig.

## Nicht modelliert

* Der Katalog der möglichen Regionalprogramm-Inhalte (Abs 1 Z 1 lit a bis e), Standards nach Z 5, die Inhalte der Nitratprogramme.

* @nicht-modelliert p55p/abs1/satz1: Ziel, Inhalt und Antragsverfahren des Nitrat-Aktionsprogramms: Verordnungsauftrag
* @nicht-modelliert p55p/abs1/satz2: Ziel, Inhalt und Antragsverfahren des Nitrat-Aktionsprogramms: Verordnungsauftrag
* @nicht-modelliert p55p/abs2/satz2: Ziel, Inhalt und Antragsverfahren des Nitrat-Aktionsprogramms: Verordnungsauftrag
* @nicht-modelliert p55p/abs2/satz3: Ziel, Inhalt und Antragsverfahren des Nitrat-Aktionsprogramms: Verordnungsauftrag
* @nicht-modelliert p55g/abs1/z1/satz2: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung
* @nicht-modelliert p55g/abs1/z1/lita: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung
* @nicht-modelliert p55g/abs1/z1/litb: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung
* @nicht-modelliert p55g/abs1/z1/litc: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung
* @nicht-modelliert p55g/abs1/z1/litd: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung
* @nicht-modelliert p55g/abs1/z1/lite: Inhalt der Programme (Aufzählung), Auftrag an die Behörde; keine Rechtsfolge für Einzelne ohne die Verordnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55g, 55p WRG: Regionalprogramme, Bescheide, Beschwerde, 170 kg Stickstoff, VwGH Ra 2025/07/0022 | `bewilligung55g_ueberwiegen_noetig`, `bewilligung55g_sonstige_zuerst`, `wrg_beschwerde55g`, `wrg_170_und_175_verschiedene_grenzen`

namespace AustrianLawLean.WRG.Regionalprogramm55g

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Planungsorgan55 (Parteistellung parteistellung)

/-- Wer die Maßnahmen erlässt (§ 55g Abs 1 und 2). -/
inductive Behoerde where
  | landeshauptmann
  | bundesminister
  | offen
  deriving DecidableEq, Repr

/-- § 55g Abs 2 WRG: Ist im Nationalen Gewässerbewirtschaftungsplan eine bundeseinheitliche Verwirklichung als kosteneffizienter vorgesehen, ist der Bundesminister zuständig,
    sonst der Landeshauptmann (Abs 1).
    @key p55g/abs2 -/
def zustaendig (bundeseinheitlichVorgesehen : Wertung) : Behoerde :=
  match bundeseinheitlichVorgesehen with
  | .ja => .bundesminister
  | .nein => .landeshauptmann
  | .offen => .offen

/-- Ob nach § 55g Abs 1 eine Verordnung zu erlassen ist. -/
inductive Programmpflicht where
  | zuErlassen
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 55g Abs 1 WRG: Der Landeshauptmann hat Programme zu erlassen, wenn es zur Erreichung der Umweltziele oder zur Verringerung hochwasserbedingter nachteiliger Folgen
    erforderlich ist. Ob es erforderlich ist, ist eine Wertung.
    @key p55g/abs1/satz1
    @key p55g/abs1/z1/satz1
    @key p55g/abs1/z3
    @key p55g/abs1/z4
    @key p55g/abs1/z5 -/
def programmpflicht (fuerUmweltzieleErforderlich fuerHochwasserfolgenErforderlich : Wertung) : Programmpflicht :=
  match fuerUmweltzieleErforderlich.oder fuerHochwasserfolgenErforderlich with
  | .ja => .zuErlassen
  | .nein => .nichtNachAbs1
  | .offen => .offen

/-- Ergebnis der Prüfung der Anpassungsfrist nach § 55g Abs 1 Z 2. -/
inductive Frist where
  | zulaessig
  | zuLang
  /-- Z 2 betrifft die Anlage nicht. -/
  | nichtNachZ2
  deriving DecidableEq, Repr

/-- § 55g Abs 1 Z 2 WRG: Fristen zur Anpassung an den Stand der Technik für bestehende Anlagen, die schon einmal angepasst haben; höchstens zehn Jahre. Lesart: Ein Ende am zehnten Jahrestag des Beginns zählt noch als zehn Jahre. Liegt das Ende vor dem Beginn, keine Antwort.
    @key p55g/abs1/z2/satz1
    @key p55g/abs1/z2/satz2 -/
def uebergangsfrist (bestehendeAnlage schonEinmalAngepasst : Bool) (beginn ende : Datum) : Option Frist :=
  if Datum.lt ende beginn then none
  else some (if !(bestehendeAnlage && schonEinmalAngepasst) then .nichtNachZ2
    else if Datum.le ende (beginn.plusJahre 10) then .zulaessig
    else .zuLang)

/-- Ergebnis der Prüfung nach § 55g Abs 3 Satz 1 und 2. -/
inductive Bescheidergebnis where
  /-- Ein Hindernis steht entgegen. -/
  | unzulaessig
  /-- § 55g steht nicht entgegen; die Bewilligung ist damit nicht zugesagt. -/
  | keinHindernisNach55g
  | offen
  deriving DecidableEq, Repr

/-- § 55g Abs 3 Satz 1 und 2 WRG: Bescheide nur im Einklang mit dem Nationalen Gewässerbewirtschaftungsplan und den darauf beruhenden Verordnungen (Abs 1 Z 2 bis 5);
    die Bewilligung eines Vorhabens gegen ein Regionalprogramm (Z 1) nur, wenn das öffentliche Interesse an der Maßnahme überwiegt. Die übrigen Voraussetzungen des WRG
    gehen vor (VwGH Ra 2025/07/0022). Vor dem 1. Jänner 2014 keine Antwort.
    @key p55g/abs3/satz1
    @key p55g/abs3/satz2 -/
def bewilligung55g (bescheidTag : Datum) (widerspruchPlanOderVerordnung widerspruchRegionalprogramm ueberwiegt sonstigeVoraussetzungen : Wertung) :
    Option Bescheidergebnis :=
  if Datum.lt bescheidTag ⟨2014, 1, 1⟩ then none
  else
    let regionalOk := widerspruchRegionalprogramm.nicht.oder ueberwiegt
    some (match widerspruchPlanOderVerordnung.nicht.und (regionalOk.und sonstigeVoraussetzungen) with
      | .ja => .keinHindernisNach55g
      | .nein => .unzulaessig
      | .offen => .offen)

/-- Ergebnis zur Beschwerde des Planungsorgans wegen eines Widerspruchs. -/
inductive Beschwerde where
  | zulaessig
  /-- Aus diesem Grund nicht; ein anderer Beschwerdegrund nach § 55 Abs 5 ist nicht geprüft. -/
  | nichtWegenWiderspruchs
  | offen
  deriving DecidableEq, Repr

/-- § 55g Abs 3 Satz 3 WRG: Beschwerde wegen Widerspruchs mit einem Regional- oder Sanierungsprogramm, im Rahmen der Parteistellung, wenn das Planungsorgan dem Verfahren
    nicht nachweislich beigezogen wurde oder eine begründete negative Stellungnahme abgegeben hat.
    @key p55g/abs3/satz3 -/
def beschwerde55g (partei : Parteistellung) (widerspruchProgramm : Wertung) (nachweislichBeigezogen : Bool) (negativeStellungnahme : Wertung) : Beschwerde :=
  let parteiW : Wertung := match partei with
    | .parteiBeschwerdeRevision => .ja
    | .nichtNachAbs5 => .nein
    | .offen => .offen
  let weg := if nachweislichBeigezogen then negativeStellungnahme else .ja
  match parteiW.und (widerspruchProgramm.und weg) with
  | .ja => .zulaessig
  | .nein => .nichtWegenWiderspruchs
  | .offen => .offen

/-- § 55g Abs 3 Satz 4 WRG: Kann das Planungsorgan gegen das Erkenntnis eines Verwaltungsgerichts Revision an den Verwaltungsgerichtshof erheben? Nur im Rahmen seiner Parteistellung.
    @key p55g/abs3/satz4 -/
def revision55g (partei : Parteistellung) (erkenntnisEinesVerwaltungsgerichts : Bool) : Wertung :=
  if !erkenntnisEinesVerwaltungsgerichts then .nein
  else match partei with
    | .parteiBeschwerdeRevision => .ja
    | .nichtNachAbs5 => .nein
    | .offen => .offen

/-- Ob ein Betrieb ein Aktionsprogramm nach § 55p einhält. -/
inductive Einhaltung where
  | eingehalten
  | verletzt
  /-- Das Programm verlangt das nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 55p Abs 1 Satz 4 WRG: Die Programme sind allgemein im öffentlichen Interesse einzuhalten. `vomProgrammVerlangt`: Verlangt ein Programm (Verordnung) die Maßnahme? `befolgt`: Wird sie befolgt?
    @key p55p/abs1/satz4 -/
def programmEinhaltung55p (vomProgrammVerlangt befolgt : Wertung) : Einhaltung :=
  match vomProgrammVerlangt with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
      match befolgt with
      | .ja => .eingehalten
      | .nein => .verletzt
      | .offen => .offen

/-- Ergebnis zur Stickstoffmenge nach § 55p. -/
inductive Stickstoff where
  /-- Höchstens 170 Kilogramm; andere Regeln (etwa §§ 32, 34, 33f) sind damit nicht geprüft. -/
  | innerhalbDerHoechstmenge
  /-- Mehr als 170 Kilogramm mit allen Voraussetzungen einer Ausnahme nach Abs 2. -/
  | ausnahmeNachProgramm
  /-- Mehr als 170 Kilogramm ohne Ausnahme. -/
  | ueberHoechstmenge
  | offen
  deriving DecidableEq, Repr

/-- § 55p Abs 1 Satz 3 und Abs 2 WRG: Höchstens 170 Kilogramm Stickstoff je Hektar und Jahr aus Wirtschaftsdünger. Abweichen kann ein Betrieb nur, wenn das Programm Kriterien
    festlegt, deren Einhaltung die Verschmutzungsreduktion sichert, und die Europäische Kommission der Ausnahme zugestimmt hat.
    @key p55p/abs1/satz3
    @key p55p/abs2/satz1
    @key p55p/abs2/satz4 -/
def stickstoffWirtschaftsduenger (kgJeHektarUndJahr : Nat) (ausnahmeImProgramm kommissionZugestimmt kriterienEingehalten : Wertung) : Stickstoff :=
  if kgJeHektarUndJahr ≤ 170 then .innerhalbDerHoechstmenge
  else match ausnahmeImProgramm.und (kommissionZugestimmt.und kriterienEingehalten) with
    | .ja => .ausnahmeNachProgramm
    | .nein => .ueberHoechstmenge
    | .offen => .offen

/-- Zuständigkeit: bundeseinheitlich im Plan vorgesehen heißt Bundesminister. -/
theorem wrg_zustaendig55g :
    zustaendig .ja = .bundesminister ∧ zustaendig .nein = .landeshauptmann ∧ zustaendig .offen = .offen := by decide

/-- Die Programmpflicht: einer der beiden Gründe genügt. -/
theorem wrg_programmpflicht :
    programmpflicht .ja .nein = .zuErlassen ∧ programmpflicht .nein .ja = .zuErlassen ∧ programmpflicht .nein .nein = .nichtNachAbs1 ∧
    programmpflicht .nein .offen = .offen := by decide

/-- Zehn Jahre sind noch zulässig, ein Tag mehr ist zu lang; ein Ende vor dem Beginn gibt keine Antwort. -/
theorem wrg_uebergangsfrist_grenze :
    uebergangsfrist true true ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = some .zulaessig ∧ uebergangsfrist true true ⟨2027, 1, 1⟩ ⟨2037, 1, 2⟩ = some .zuLang ∧
    uebergangsfrist true false ⟨2027, 1, 1⟩ ⟨2040, 1, 1⟩ = some .nichtNachZ2 ∧ uebergangsfrist false true ⟨2027, 1, 1⟩ ⟨2040, 1, 1⟩ = some .nichtNachZ2 ∧
    uebergangsfrist true true ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = none ∧ uebergangsfrist true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = some .zulaessig := by decide

/-- Revision nur als Partei und nur gegen ein Erkenntnis eines Verwaltungsgerichts. -/
theorem wrg_revision55g :
    revision55g .parteiBeschwerdeRevision true = .ja ∧ revision55g .parteiBeschwerdeRevision false = .nein ∧ revision55g .nichtNachAbs5 true = .nein ∧
    revision55g .offen true = .offen ∧ revision55g .offen false = .nein := by decide

/-- Was ein Programm verlangt, ist zu befolgen; was es nicht verlangt, regelt es nicht. -/
theorem wrg_programm55p_einhalten :
    programmEinhaltung55p .ja .ja = .eingehalten ∧ programmEinhaltung55p .ja .nein = .verletzt ∧ programmEinhaltung55p .nein .nein = .nichtGeregelt ∧
    programmEinhaltung55p .offen .ja = .offen ∧ programmEinhaltung55p .ja .offen = .offen := by decide

/-- Ohne Überwiegen ist ein Vorhaben gegen das Regionalprogramm unzulässig; mit Überwiegen steht § 55g nicht entgegen. -/
theorem bewilligung55g_ueberwiegen_noetig :
    bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .nein .ja = some .unzulaessig ∧ bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .ja .ja = some .keinHindernisNach55g ∧
    bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .offen .ja = some .offen ∧ bewilligung55g ⟨2026, 3, 1⟩ .nein .nein .nein .ja = some .keinHindernisNach55g ∧
    bewilligung55g ⟨2026, 3, 1⟩ .ja .nein .nein .ja = some .unzulaessig ∧ bewilligung55g ⟨2013, 12, 31⟩ .nein .ja .ja .ja = none := by
  decide

/-- Fehlt es an den übrigen Voraussetzungen, hilft auch Überwiegen nicht. -/
theorem bewilligung55g_sonstige_zuerst :
    bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .ja .nein = some .unzulaessig ∧ bewilligung55g ⟨2014, 1, 1⟩ .nein .offen .offen .nein = some .unzulaessig := by
  decide

/-- Beschwerde wegen Widerspruchs: nicht beigezogen oder begründet dagegen. -/
theorem wrg_beschwerde55g :
    beschwerde55g .parteiBeschwerdeRevision .ja false .nein = .zulaessig ∧ beschwerde55g .parteiBeschwerdeRevision .ja true .ja = .zulaessig ∧
    beschwerde55g .parteiBeschwerdeRevision .ja true .nein = .nichtWegenWiderspruchs ∧ beschwerde55g .nichtNachAbs5 .ja false .ja = .nichtWegenWiderspruchs ∧
    beschwerde55g .parteiBeschwerdeRevision .nein false .ja = .nichtWegenWiderspruchs ∧ beschwerde55g .parteiBeschwerdeRevision .ja true .offen = .offen ∧
    beschwerde55g .offen .ja false .nein = .offen := by
  decide

/-- Beschwerdeausschluss folgt § 55 Abs 5: Entscheidet der Landeshauptmann, gibt es auch keine Widerspruchsbeschwerde. -/
theorem wrg_beschwerde55g_landeshauptmann :
    (parteistellung ⟨2026, 3, 1⟩ .wrg .ja .ja true).map (fun p => beschwerde55g p .ja false .ja) = some .nichtWegenWiderspruchs := by
  decide

/-- 170 Kilogramm sind die Grenze; darüber nur mit allen Voraussetzungen der Ausnahme. -/
theorem wrg_stickstoff_grenze :
    stickstoffWirtschaftsduenger 170 .nein .nein .nein = .innerhalbDerHoechstmenge ∧ stickstoffWirtschaftsduenger 171 .nein .ja .ja = .ueberHoechstmenge ∧
    stickstoffWirtschaftsduenger 171 .ja .ja .ja = .ausnahmeNachProgramm ∧ stickstoffWirtschaftsduenger 171 .ja .nein .ja = .ueberHoechstmenge ∧
    stickstoffWirtschaftsduenger 171 .ja .offen .ja = .offen := by
  decide

/-- § 55p (170, nur Wirtschaftsdünger) und § 32 Abs 2 lit f (175 ohne Gründeckung, alle Dünger) sind verschiedene Grenzen. -/
theorem wrg_170_und_175_verschiedene_grenzen :
    stickstoffWirtschaftsduenger 170 .nein .nein .nein = .innerhalbDerHoechstmenge ∧
    AustrianLawLean.WRG.Anlagen.duengerErgebnis .ohneGruendeckung 6 170 = .bewilligungspflichtigLitF ∧
    AustrianLawLean.WRG.Anlagen.duengerErgebnis .ohneGruendeckung 5 170 = .nichtVonLitFErfasst := by
  decide

end AustrianLawLean.WRG.Regionalprogramm55g
