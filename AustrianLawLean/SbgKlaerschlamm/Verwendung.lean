import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburg: Klärschlamm-Bodenschutzverordnung: Verbot der Klärschlammverwendung, Kompost-Verbote, Zulässigkeit, Aufzeichnungsfristen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg (Verordnung), Gesetzesnummer 20000210, Gesamttext in Kraft am 1. Jänner 2027 (Abruf
31. Dezember 2026, Zwischenspeicher `.ris-cache/GF_LrSbg_20000210_2027-01-01.html`). Dokumentnummern: § 1 `LSB40004239`, § 2 `LSB40004240`,
§ 3 `LSB40018657` (Abs 2 seit 1. Juli 2016; die Fassung 1. 11. 2002 bis 30. 6. 2016 `LSB40004241` ist nicht gelesen), § 4 `LSB40004242`,
§ 5 `LSB40004243`, § 6 `LSB40018775` (seit 1. September 2016; davor `LSB40004244`, nicht gelesen), § 7 `LSB40004245`, § 8 `LSB40004246`,
§ 9 `LSB40004247`, § 10 `LSB40004248`, § 11 `LSB40018776`. Die Verordnung gilt seit 1. November 2002 (§ 8).

## Annahmen (Lesarten)

* § 3 Abs 2 (‚Dieses Verbot gilt nicht‘, Schlussteil zu allen Unterpunkten dieses Punkts): der Schlussteil (Emissionsverordnung für kommunales
  Abwasser, BGBl. Nr. 869/1993, kommt zur Anwendung) gilt für beide Punkte, also auch für die Klärgrubeninhalte der Z 1. Die RIS-Fassung
  nennt vor dem Schlussteil eine Zahl („die 3.“), deren Bezug der Text nicht erklärt; das Modell folgt der Markierung des RIS.
* § 4 Z 3 lit. i (‚jedenfalls aber innerhalb eines 5 m breiten Streifens‘, gemessen von der Mittelwasseranschlagslinie; dazu die Kronentraufe bei Begleitgehölz): die Eingabe `abstandCm` ist der für die Grenze maßgebliche Abstand; die Grenze „innerhalb eines 5 m breiten Streifens“ schließt den Rand ein (Lesart).
* § 5 Abs 1 Z 1 (Schlussteil: „in den auf die Verwendung … folgenden vier Jahren“): die Sperre trifft die Nahrungsnutzung nach einer
  Kompostverwendung, nicht die Kompostverwendung selbst (`vierJahresSperre`, Aufruf für eine Nahrungsnutzung). Ob der Jahrestag noch in den
  vier Jahren liegt, ist nicht entschieden (`offen`).
* Die Zeit „vom 1. November bis 31. März“ (§ 4 Z 1) umfasst ganze Monate (Lesart: der 31. März ist ein Tag der Zeit).
* § 3 Abs 2 Z 1 („mindestens dreimonatige Lagerung“): drei Monate sind um, wenn der Tag drei Monate nach dem Beginn erreicht ist
  (Grenze eingeschlossen; Lesart).

## Rechtsprechung

Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh, Justiz): kein Rechtssatz gefunden.

## Befunde

* Klärschlamm und Klärschlammmischungen dürfen auf Böden nicht verwendet werden; das Verbot gilt nicht bei den beiden Ausnahmen
  des § 3 Abs 2 (`klaerschlamm_ohne_ausnahme_verboten`, `ausnahme_hausabwasser`).
* Klärschlammkompost darf nicht im Winter ausgebracht werden: am 31. Oktober ja, am 1. November nein, am 31. März nein, am 1. April
  ja (`winter_31_oktober`, `winter_1_november`, `winter_31_maerz`, `winter_1_april`).
* Die Verbote nach § 4 Z 3 mit einer Entfernung: fließende Gewässer innerhalb von 5 m (`fliessend_500`, `fliessend_501`), Gräben
  mit Wartungsbedarf innerhalb von 1 m (`graben_100`), stehende Gewässer innerhalb von 10 m auch ohne Ufer (`stehend_1000`).
  Ab einer Wasserfläche von mehr als 50 ha gilt zusätzlich das 10-jährliche Hochwassergebiet (`stehend_gross_hochwasser`), bis
  50 ha das Ufer und Begleitgehölz (`stehend_klein_ufer`).
* Qualitätsklärschlammkompost darf auf landwirtschaftlichen Böden nur, wenn die Böden nicht für Nahrung dienen und die Sperre von vier
  Jahren nach einer früheren Verwendung abgelaufen ist (`vier_jahre_mitte`, `vier_jahre_danach`, `vier_jahre_jahrestag_offen`).
* Die Meldepflicht der Betreiber von Abwasseranlagen mit mehr als 30 kg BSB5 pro Tag endet am 31. März des Folgejahres
  (`meldefrist_31_maerz`, `meldefrist_1_april`; für Eingänge vor dem 1. September 2016 gibt `meldungAm` `none`). Der Text nennt keine Rechtsfolge für eine verspätete Meldung; das Modell sagt nur,
  ob sie rechtzeitig war. Für 2019 fiel das Fristende in die Frühjahrszeit 2020: eine spätere Meldung ist `offen` (`meldung_2020_offen`).
* Die Meldung der Kompost-Hersteller innerhalb von drei Monaten nach dem Jahresende ist am 31. März fällig (`kompost_meldefrist`).

## Nicht modelliert

* § 1 (Zweck, Anwendungsbereich nach Bodenschutzgesetz, Wald): Zweck und Anwendungsbereich; die Einstufung als Boden ist Eingabe.
* § 2 Z 1 bis 3 (Begriffe Klärschlammmischung, Klärschlammkompost, Qualitätsklärschlammkompost): Eingaben als Tatsachen; die
  Kompostverordnung BGBl. II Nr. 292/2001 (§ 3 Z 1, § 12 Abs 8) ist nicht gelesen.
* § 4 Z 2 und § 5 Abs 1 Z 2, 3 und § 5 Abs 2 (Abgabe durch den Hersteller, Höchstmengen nach Anlage 4 der Kompostverordnung,
  Qualitätsklasse B, Landschaftsbau): als Eingaben; die Höchstmengen sind nicht gelesen.
* § 4 Z 3 lit. a bis h (Lebensräume, Naturschutzgebiete, Europaschutzgebiete, Pflanzenschutzgebiete nach dem Salzburger
  Naturschutzgesetz 1999): als Eingaben; die Schutzgebiete selbst sind nicht gelesen.
* § 5 Abs 1 Z 1 lit. a und b (Nahrungsmittel): Eingaben der Nutzung.
* § 6 Abs 1 (Register der Hersteller und Importeure) und § 6 Abs 3 (Materialregister, EU-Bericht): Führungspflicht ohne Frist.
* § 7 Abs 1 (Register), Abs 3 (Bestätigung der Abgabe) und die zehnjährige Aufbewahrung nach Abs 3: der Beginn der Frist ist im Text
  nicht eindeutig (Abgabe oder Ende des Jahres); nicht gerechnet.
* § 9 und § 10 (Umsetzung der Richtlinien 86/278/EWG und 91/271/EWG; Notifikation): kein Tatbestand.
* Strafbestimmungen: die Verordnung hat keine eigene; die Verletzung richtet sich nach dem Salzburger Bodenschutzgesetz (nicht gelesen).

## Geltungsbeginn

Die Verordnung gilt seit dem 1. November 2002 (§ 8). § 3 Abs 2 gilt in der Fassung der Verordnung LGBl. Nr. 55/2016 seit 1. Juli
2016 (§ 11 Abs 1), § 6 Abs 2 in der Fassung LGBl. Nr. 74/2016 seit 1. September 2016 (§ 11 Abs 2). Für Tage davor ist die
Ausnahme des § 3 Abs 2 `ausnahme1Am` `none`; die Meldefrist des § 6 Abs 2 gilt vor dem 1. September 2016 in der älteren Fassung,
die hier nicht gelesen ist (`meldefrist` ist deshalb nur für Jahre ab 2016 als Fassung gesichert).

## Stellen

Die Zuordnung der Absätze steht hier als Text. Keine Stellen-Tags, weil die Verordnung im Gesamtstand unter einem Verordnungs-Schlüssel
des Landes geführt wird, den die Tags nicht treffen.
Modelliert: § 3 Abs 1, 2; § 4 Z 1, 3; § 5 Abs 1 Z 1 Schlussteil, Z 2 und 3 als Eingabe; § 5 Abs 2; § 6 Abs 2; § 7 Abs 2; § 8.
Nicht modelliert: § 1, § 2, § 4 Z 2, § 5 Abs 1 Z 1 lit. a und b, § 6 Abs 1 und 3, § 7 Abs 1 und 3, § 9, § 10, § 11 (bis auf die Fassungsdaten).

-/

namespace AustrianLawLean.SbgKlaerschlamm

-- Modultabelle: §§ 3 bis 7 Klärschlamm-Bodenschutzverordnung (Gesetzesnummer 20000210) | `ausnahme_hausabwasser`, `winter_1_november`, `meldung_2020_offen`


open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Verordnung (§ 8): 1. November 2002. -/
def gesetzBeginn : Datum := ⟨2002, 11, 1⟩

/-- Gilt die Verordnung am Stichtag? -/
def gilt (stichtag : Datum) : Bool := Datum.le gesetzBeginn stichtag

/-- Beginn der Fassung des § 3 Abs 2 (LGBl. Nr. 55/2016, § 11 Abs 1). -/
def fassungAbs2Beginn : Datum := ⟨2016, 7, 1⟩

/-- § 3 Abs 2 Z 1 und 2: die Ausnahme in der geltenden Fassung. Vor dem 1. Juli 2016 ist die Fassung nicht gelesen: `none`. -/
def ausnahme1Am (stichtag : Datum) (w : Wertung) : Option Wertung :=
  if Datum.le fassungAbs2Beginn stichtag then some w else none

/-- Die Lagerung von mindestens drei Monaten ist vollendet, wenn der Tag drei Monate nach dem Beginn erreicht ist (Lesart). -/
def lagerungReicht (seit stichtag : Datum) : Bool :=
  Datum.le (Datum.plusMonate seit 3) stichtag

/-- § 3 Abs 2 Z 1: Klärgrubeninhalte oder Klärschlämme aus häuslichen Abwässern des eigenen landwirtschaftlichen Betriebes,
    mit landwirtschaftlichen Abwässern vermischt und mindestens drei Monate gelagert, wenn die Voraussetzungen der Anlage 1 zum
    Salzburger Bautechnikgesetz 2015 Z 1 bis 3 und 6 vorliegen. Der Schlussteil (Emissionsverordnung) gilt auch hier (Lesart). -/
def ausnahmeHausabwasser (eigenerBetrieb mischung lagerung bautechnik emissionsVO : Wertung) : Wertung :=
  und eigenerBetrieb (und mischung (und lagerung (und bautechnik emissionsVO)))

/-- § 3 Abs 2 Z 2: Klärschlämme aus Abwasserreinigungsanlagen für Einzelobjekte in Extremlagen, bei denen die Emissionsverordnung
    für kommunales Abwasser zur Anwendung kommt. -/
def ausnahmeExtremlage (einzelobjekt extremlage emissionsVO : Wertung) : Wertung :=
  und einzelobjekt (und extremlage emissionsVO)

/-- § 3 Abs 1 und 2: Die Verwendung von Klärschlamm und Klärschlammmischungen auf Böden ist verboten, außer eine Ausnahme
    trifft zu. Das Ergebnis `ja` heißt verboten. -/
def klaerschlammVerboten (ausnahme1 ausnahme2 : Wertung) : Wertung :=
  nicht (oder ausnahme1 ausnahme2)

/-- § 4 Z 1: Verwendung von Klärschlammkompost verboten vom 1. November bis 31. März (ganze Monate). -/
def winterVerbot (d : Datum) : Bool :=
  decide (11 ≤ d.monat) || decide (d.monat ≤ 3)

/-- Die Orte nach § 4 Z 3 lit. a bis k. Jeder Fall trägt die Tatsachen, die der Buchstabe verlangt. -/
inductive Ort where
  /-- lit. a: Moore, alpines Ödland einschließlich Gletscher und Umfeld (§ 24 Abs 1 lit. a und d NSchG 1999). -/
  | moorUndAlpin (lebensraum : Wertung)
  /-- lit. b: geschützte Landschaftsteile, Naturschutzgebiete, Europaschutzgebiete, Pflanzenschutzgebiete, Nationalparke. -/
  | geschuetzt (gebiet : Wertung)
  /-- lit. c: Kinderspielplatz. -/
  | kinderspielplatz (ort : Wertung)
  /-- lit. d: Boden einer Sport- oder Freizeiteinrichtung mit zu erwartendem regelmäßigem oder häufigem Hautkontakt. -/
  | sportHautkontakt (einrichtung hautkontakt : Wertung)
  /-- lit. e: freie Landschaft im Bereich von Hecken sowie Busch- und Gehölzgruppen. -/
  | heckeGehoelz (lage : Wertung)
  /-- lit. f: Mager- und Trockenstandorte. -/
  | magerTrocken (standort : Wertung)
  /-- lit. g: Almen und sonstiges alpines Grünland. -/
  | almGruenland (lage : Wertung)
  /-- lit. h: Streuwiesen, Feuchtwiesen, Schilf- und Röhrichtzonen. -/
  | streuFeuchtSchilf (lage : Wertung)
  /-- lit. i: fließende Gewässer, innerhalb eines 5 m breiten Streifens (Abstand in Zentimetern). -/
  | fliessend (abstandCm : Nat)
  /-- lit. i bei Begleitgehölz: gemessen von der Kronentraufe (Wertung: im Bereich der Kronentraufe), jedenfalls innerhalb des
      5 m breiten Streifens. -/
  | fliessendGehoelz (kronentraufe : Wertung) (abstandCm : Nat)
  /-- lit. j: Entwässerungsgräben, die einer ständigen Wartung bedürfen, innerhalb von 1 m (Abstand in Zentimetern). -/
  | graben (abstandCm : Nat) (wartung : Wertung)
  /-- lit. k: stehende Gewässer. `ueber50ha`: Wasserfläche über 50 ha. Innerhalb von 10 m immer; darüber hinaus bei mehr als
      50 ha das 10-jährliche Hochwassergebiet, bei höchstens 50 ha Ufer und Begleitgehölz. -/
  | stehend (ueber50ha : Bool) (abstandCm : Nat) (hochwasser10 : Wertung) (uferBegleit : Wertung)
  /-- Kein Ort mit einem Verbot nach lit. a bis k. -/
  | keiner

/-- § 4 Z 3 lit. a bis k: verboten an diesem Ort (`ja`), erlaubt (`nein`), unbekannt (`offen`). Die Entfernungen sind Lesart:
    der Rand des Streifens gehört zum Streifen. -/
def ortsVerbot : Ort → Wertung
  | .moorUndAlpin w => w
  | .geschuetzt w => w
  | .kinderspielplatz w => w
  | .sportHautkontakt e h => und e h
  | .heckeGehoelz w => w
  | .magerTrocken w => w
  | .almGruenland w => w
  | .streuFeuchtSchilf w => w
  | .fliessend a => ofBool (decide (a ≤ 500))
  | .fliessendGehoelz k a => oder (ofBool (decide (a ≤ 500))) k
  | .graben a w => und (ofBool (decide (a ≤ 100))) w
  | .stehend ue a h u => oder (ofBool (decide (a ≤ 1000))) (if ue then h else u)
  | .keiner => nein

/-- § 5 Abs 1 Z 1 (Schlussteil): Eine Nahrungsnutzung des Bodens ist vier Jahre nach einer Verwendung von
    Qualitätsklärschlammkompost nicht zulässig. Aufruf: `letzte` ist der Tag der Kompostverwendung, `heute` der Tag der Nahrungsnutzung.
    `nein` bis zum Tag vor dem vierten Jahrestag; am Tag der Verwendung selbst und am Jahrestag `offen` (Lesart: ob der Jahrestag
    noch zählt, ist nicht entschieden); danach `ja`. -/
def vierJahresSperre (letzte heute : Datum) : Wertung :=
  if Datum.le heute letzte then offen
  else if Datum.lt heute (Datum.plusJahre letzte 4) then nein
  else if heute = Datum.plusJahre letzte 4 then offen
  else ja

/-- § 5 Abs 1: Zulässig auf landwirtschaftlichen Böden nur mit Qualitätsklärschlammkompost der Klasse A (§ 2 Z 3), Abgabe
    unmittelbar vom Hersteller oder Importeur (Z 2), eingehaltene Höchstmengen (Z 3) und keine Nutzung für Nahrungsmittel (Z 1
    lit. a und b). Die Sperre nach Z 1 Schlussteil betrifft spätere Nahrungsnutzung und ist in `vierJahresSperre` geführt. -/
def zulaessigLandwirtschaft (qualitaetA direkt hoechstmenge unmittelbarNahrung mittelbarNahrung : Wertung) : Wertung :=
  und qualitaetA (und direkt (und hoechstmenge (und (nicht unmittelbarNahrung) (nicht mittelbarNahrung))))

/-- § 5 Abs 2: Auf anderen Böden mindestens Qualitätsklasse B; Landschaftsbau nur im erforderlichen Umfang. -/
def zulaessigAnders (klasseB landschaftsbau umfangErforderlich : Wertung) : Wertung :=
  und klasseB (oder (nicht landschaftsbau) umfangErforderlich)

/-- § 4 Z 1 und 3 und § 5: Ist die Verwendung von Klärschlammkompost an diesem Tag und Ort erlaubt? Der Fall der anderen
    Vorschriften geht vor. Auf landwirtschaftlichen Böden ist `zulaessig` die Fassung des § 5 Abs 1, sonst die des Abs 2
    (Aufruf durch den Fall, nicht durch die Funktion). -/
def kompostErlaubt (stichtag : Datum) (ortsVerbotWert andereVorschriftVerbietet zulaessig : Wertung) : Wertung :=
  if winterVerbot stichtag then nein
  else und (nicht ortsVerbotWert) (und (nicht andereVorschriftVerbietet) zulaessig)

/-- § 6 Abs 2: Betreiber von Abwasserreinigungsanlagen mit mehr als 30 kg BSB5 pro Tag (Eingabe in Gramm). -/
def meldepflichtBsb5 (ausbaugroesseG : Nat) : Bool := decide (30000 < ausbaugroesseG)

/-- § 6 Abs 2: Meldefrist 31. März des Folgejahres (Fixdatum; keine Verschiebung angenommen). -/
def meldefristJahr (jahr : Nat) : Datum := ⟨jahr + 1, 3, 31⟩

/-- Rechtzeitigkeit einer Meldung: `ja`, wenn der Eingang am Fristtag oder früher liegt. Berührt die Frist vom Ereignistag bis
    zum Fristende den Zeitraum vom 22. März bis 30. April 2020 (COVID-19-VwBG), ist ein späterer Eingang `offen`, sonst `nein`.
    Die Hemmung selbst ist nicht geprüft (Lesart: Meldepflicht gegenüber der Landesregierung). -/
def rechtzeitigMitFrist (ereignis frist eingang : Datum) : Wertung :=
  if Datum.le eingang frist then ja
  else if GrundverkehrFrist.beruehrt2020 ereignis frist then offen
  else nein

/-- § 6 Abs 2: Angaben über das Vorjahr bis zum 31. März, Ereignistag ist der 31. Dezember des Vorjahres. -/
def rechtzeitig (jahr : Nat) (eingang : Datum) : Wertung :=
  rechtzeitigMitFrist ⟨jahr, 12, 31⟩ (meldefristJahr jahr) eingang

/-- § 7 Abs 2: Kompost-Hersteller innerhalb von drei Monaten nach dem Ende des Kalenderjahres (31. Dezember), also bis zum
    31. März des Folgejahres. -/
def kompostMeldefrist (jahr : Nat) : Datum := Datum.plusMonate ⟨jahr, 12, 31⟩ 3

/-- § 6 Abs 2 in der geltenden Fassung (LGBl. Nr. 74/2016, § 11 Abs 2): ab dem 1. September 2016. Maßgeblich ist die Fassung zum
    Fristtag (Lesart: die Pflicht entsteht mit dem Fristtag, nicht mit dem Eingang); für einen Fristtag davor `none`. -/
def fassungAbs2Register : Datum := ⟨2016, 9, 1⟩

/-- Rechtzeitigkeit der Meldung nach § 6 Abs 2 in der geltenden Fassung; für einen Eingang vor dem 1. September 2016 `none`. -/
def meldungAm (jahr : Nat) (eingang : Datum) : Option Wertung :=
  if Datum.le fassungAbs2Register (meldefristJahr jahr) then some (rechtzeitig jahr eingang) else none

/-- Kompost-Meldung innerhalb von drei Monaten nach dem Jahresende (§ 7 Abs 2), Ereignistag der 31. Dezember. -/
def kompostRechtzeitig (jahr : Nat) (eingang : Datum) : Wertung :=
  rechtzeitigMitFrist ⟨jahr, 12, 31⟩ (kompostMeldefrist jahr) eingang

/-- § 3 Abs 1: Klärschlamm und Klärschlammmischungen dürfen auf Böden nicht verwendet werden. -/
theorem klaerschlamm_ohne_ausnahme_verboten : klaerschlammVerboten nein nein = ja := by decide

/-- Das Verbot entfällt bei der Hausabwasser-Ausnahme mit allen Voraussetzungen, auch mit dem Schlussteil (Lesart). -/
theorem ausnahme_hausabwasser : klaerschlammVerboten (ausnahmeHausabwasser ja ja ja ja ja) nein = nein := by decide

/-- Ohne den Schlussteil (Emissionsverordnung) ist die Hausabwasser-Ausnahme nicht erfüllt. -/
theorem ausnahme_hausabwasser_ohne_schlussteil :
    ausnahmeHausabwasser ja ja ja ja nein = nein := rfl

/-- Die Ausnahme für die Fassung vor dem 1. Juli 2016 ist nicht gelesen. -/
theorem ausnahme1_vor_2016 : ausnahme1Am ⟨2016, 6, 30⟩ ja = none := by decide

/-- Am 31. Oktober ist Winter nicht. -/
theorem winter_31_oktober : winterVerbot ⟨2026, 10, 31⟩ = false := by decide

/-- Am 1. November beginnt das Verbot. -/
theorem winter_1_november : winterVerbot ⟨2026, 11, 1⟩ = true := by decide

/-- Am 31. März gilt das Verbot noch. -/
theorem winter_31_maerz : winterVerbot ⟨2027, 3, 31⟩ = true := by decide

/-- Am 1. April ist das Verbot vorbei. -/
theorem winter_1_april : winterVerbot ⟨2027, 4, 1⟩ = false := by decide

/-- Drei Monate Lagerung: vom 15. Jänner bis zum 15. April reicht sie. -/
theorem lagerung_drei_monate : lagerungReicht ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide

/-- Zwei Monate und 30 Tage reichen nicht. -/
theorem lagerung_zu_kurz : lagerungReicht ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = false := by decide

/-- Fließendes Gewässer: genau 5 m sind innerhalb des Streifens (Lesart: der Rand gehört dazu). -/
theorem fliessend_500 : ortsVerbot (.fliessend 500) = ja := by decide

/-- Fließendes Gewässer: 5,01 m liegen außerhalb des Streifens. -/
theorem fliessend_501 : ortsVerbot (.fliessend 501) = nein := by decide

/-- Graben mit Wartungsbedarf: 1 m ist verboten. -/
theorem graben_100 : ortsVerbot (.graben 100 ja) = ja := by decide

/-- Graben ohne Wartungsbedarf ist nicht nach lit. j verboten. -/
theorem graben_ohne_wartung : ortsVerbot (.graben 50 nein) = nein := by decide

/-- Stehendes Gewässer: innerhalb von 10 m ist es verboten, auch ohne Ufer und ohne Hochwassergebiet. -/
theorem stehend_1000 : ortsVerbot (.stehend false 1000 nein nein) = ja := by decide

/-- Über 50 ha entscheidet das 10-jährliche Hochwassergebiet. -/
theorem stehend_gross_hochwasser : ortsVerbot (.stehend true 2000 ja nein) = ja := by decide

/-- Bis 50 ha entscheidet das Ufer und Begleitgehölz, das Hochwassergebiet zählt dann nicht. -/
theorem stehend_klein_ufer : ortsVerbot (.stehend false 2000 ja nein) = nein := by decide

/-- Vier Jahre nach der Verwendung ist die Sperre in der Mitte der Zeit noch wirksam. -/
theorem vier_jahre_mitte : vierJahresSperre ⟨2026, 6, 1⟩ ⟨2028, 1, 1⟩ = nein := by decide

/-- Am Jahrestag der vierjährigen Sperre ist die Frage offen. -/
theorem vier_jahre_jahrestag_offen : vierJahresSperre ⟨2026, 6, 1⟩ ⟨2030, 6, 1⟩ = offen := by decide

/-- Einen Tag danach ist die Sperre abgelaufen. -/
theorem vier_jahre_danach : vierJahresSperre ⟨2026, 6, 1⟩ ⟨2030, 6, 2⟩ = ja := by decide

/-- Im Winter ist die Verwendung von Klärschlammkompost unabhängig von allen anderen Angaben verboten. -/
theorem kompost_winter_nein : kompostErlaubt ⟨2026, 12, 1⟩ nein nein ja = nein := by decide

/-- Qualitätsklärschlammkompost der Klasse A auf landwirtschaftlichem Boden, Abgabe vom Hersteller, Höchstmengen eingehalten,
    Boden nicht für Nahrung, Sperre abgelaufen: erlaubt im Sommer. -/
theorem kompost_landwirtschaft_erlaubt :
    kompostErlaubt ⟨2026, 6, 1⟩ nein nein (zulaessigLandwirtschaft ja ja ja nein nein) = ja := by decide

/-- Dieselbe Verwendung auf einem Boden für Nahrungsmittel ist nicht zulässig. -/
theorem kompost_nahrung_nein : zulaessigLandwirtschaft ja ja ja ja nein = nein := rfl

/-- Vier Jahre nach einer Kompostverwendung ist eine Nahrungsnutzung am 1. Jänner des Folgejahres nicht zulässig. -/
theorem nahrung_nach_kompost_nein : vierJahresSperre ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ = nein := by decide

/-- Im Jahr des Kompostes ist keine Nahrungsnutzung mit dem Schlussteil zu erwarten. -/
theorem fliessend_gehoelz_traufe : ortsVerbot (.fliessendGehoelz ja 800) = ja := by decide

/-- Ohne Angabe, ob der Boden für Nahrung dient, bleibt es offen. -/
theorem kompost_nahrung_offen : zulaessigLandwirtschaft ja ja ja offen nein = offen := rfl

/-- Landschaftsbau ohne erforderlichen Umfang ist auf anderen Böden nicht zulässig. -/
theorem landschaftsbau_umfang : zulaessigAnders ja ja nein = nein := rfl

/-- Die Meldung am 31. März ist rechtzeitig. -/
theorem meldefrist_31_maerz : rechtzeitig 2026 ⟨2027, 3, 31⟩ = ja := by decide

/-- Die Meldung am 1. April ist nicht rechtzeitig. -/
theorem meldefrist_1_april : rechtzeitig 2026 ⟨2027, 4, 1⟩ = nein := by decide

/-- Vor dem 1. September 2016 ist die Fassung des § 6 Abs 2 nicht gelesen: `none`. -/
theorem meldung_vor_fassung : meldungAm 2015 ⟨2016, 3, 31⟩ = none := by decide

/-- Die Meldung für 2019 (Frist 31. März 2020) ist nach einem späteren Eingang im Frühjahr 2020 `offen`: die Hemmung ist nicht geprüft. -/
theorem meldung_2020_offen : rechtzeitig 2019 ⟨2020, 4, 1⟩ = offen := by decide

/-- Kompost-Meldung für 2019 nach dem 31. März 2020: `offen` (COVID-Zeit). -/
theorem kompost_meldung_2020_offen : kompostRechtzeitig 2019 ⟨2020, 4, 1⟩ = offen := by decide

/-- Mehr als 30 kg BSB5 pro Tag ist meldepflichtig, 30 kg genau nicht. -/
theorem bsb5_grenze : meldepflichtBsb5 30000 = false := by decide

/-- Kompost-Meldefrist: drei Monate nach dem 31. Dezember ist der 31. März. -/
theorem kompost_meldefrist : kompostMeldefrist 2026 = ⟨2027, 3, 31⟩ := by decide

/-- Die Verordnung gilt am ersten Tag, nicht am Tag davor. -/
theorem gilt_1_november_2002 : gilt ⟨2002, 11, 1⟩ = true := by decide

/-- Vor dem 1. November 2002 gilt sie nicht. -/
theorem gilt_31_oktober_2002 : gilt ⟨2002, 10, 31⟩ = false := by decide

end AustrianLawLean.SbgKlaerschlamm
