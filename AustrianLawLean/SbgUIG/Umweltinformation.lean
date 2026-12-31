import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Umweltschutz- und Umweltinformationsgesetz (UUIG): Begehren auf Umweltinformationen (§§ 26, 27, 28, 29, 30, 31)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Umweltschutz- und Umweltinformationsgesetz (Gesetzesnummer 20000403), geltende Fassung am
30. Dezember 2026 (LGBl. Nr. 59/2005, zuletzt geändert durch LGBl. Nr. 143/2026).
Dokumentnummern: § 27 `LSB40032334` (Fassung ab 23. 12. 2026), § 27 alte Fassung `LSB40008804` (1. 10. 2007 bis 22. 12. 2026),
§ 26 `LSB40018360` (ab 1. 1. 2016), § 28 `LSB40008805` (ab 1. 10. 2007), § 29 `LSB40021747` (ab 23. 11. 2018),
§ 30 `LSB40008807` (ab 1. 10. 2007), § 31 `LSB40018362` (ab 1. 1. 2016), § 52 `LSB40032335` (Übergangsrecht).

## Zitate (wörtlich, RIS)

* **§ 27 Abs 1 (neu, LGBl. Nr. 143/2026):** „unverzüglich, längstens aber innerhalb eines Monats“
* **§ 27 Abs 1 (alt, bis 22. 12. 2026):** „unverzüglich, längstens aber innerhalb von vier Wochen“
* **§ 27 Abs 2 (neu):** „Bei Begehren, denen auf Grund ihres Umfanges oder ihrer Komplexität nicht innerhalb eines Monats entsprochen
  werden kann, kann die Frist um einen weiteren Monat verlängert werden.“
* **§ 27 Abs 2 (alt):** „Bei Begehren, denen auf Grund ihres Umfanges oder ihrer Komplexität nicht innerhalb von vier Wochen entsprochen
  werden kann, kann die Frist um weitere vier Wochen verlängert werden.“
* **§ 28 Abs 2 Schlussteil:** „wenn nicht ein Ablehnungsgrund gemäß § 29 Abs. 1 und bei Umweltinformationen gemäß Z 4 weiters ein
  Ablehnungsgrund gemäß § 29 Abs. 2 Z 6 oder 7 vorliegt.“
* **§ 28 Abs 3 Satz 2:** „dürfen sie nicht aus den im § 29 Abs. 2 Z 2, 3, 6, 7 und 8 enthaltenen Gründen abgelehnt werden.“
* **§ 30 Abs 1:** „innerhalb von zwei Wochen“
* **§ 31 Abs 1:** „spätestens aber zwei Monate nach Einlangen des Informationsbegehrens“
* **§ 52 Abs 19 Z 2 (LGBl. Nr. 143/2026):** „Im Zeitpunkt des Inkrafttretens bereits laufende Verfahren sind nach den bisherigen
  Bestimmungen weiterzuführen.“

## Geltungsbeginn

* § 27 Abs 1 und 2 in der Fassung LGBl. Nr. 143/2026 gelten nach § 52 Abs 19 Z 2 vom Tag nach der Kundmachung an; das RIS nennt
  das Inkrafttretensdatum 23. 12. 2026. Das Kundmachungsdatum des LGBl. ist im Modell nicht gesondert nachgelesen. Begehren, die
  vor dem 23. 12. 2026 eingelangt sind, bleiben bei den alten Fristen (`erledigungsfrist`, `verlaengerteFrist`).
* Das Modell rechnet mit den Fassungen seit 23. 11. 2018 (`geltungsbeginn`, § 29 Abs 2 in der Fassung LGBl. Nr. 82/2018). Für
  Begehren, die früher eingelangt sind, geben `rechtzeitigErledigung`, `rechtzeitigBescheid` und `rechtzeitigGeheimhaltung`
  `offen`; `erledigungsfrist`, `verlaengerteFrist` und `mitzuteilen` rechnen ohne Datumsschranke. Diese Fassungen sind nicht geprüft.

## Rechtsprechung

Abgefragt im RIS am 30. Dezember 2026: VwGH, VfGH und OGH über den Kurztitel „UUIG Slbg“ ohne Treffer; LVwG über die Norm „UUIG“ vier
Dokumente zu zwei Entscheidungen. Je Paragraph ist nicht abgefragt.

* LVwG Salzburg 15. 11. 2019, 405-2/174/1/6-2019 (ECLI:AT:LVWGSA:2019:405.2.174.1.6.2019): betrifft § 25, hier nicht modelliert.
* LVwG Salzburg 17. 4. 2019, 405-2/166/1/8-2019 (ECLI:AT:LVWGSA:2019:405.2.166.1.8.2019), Erkenntnis zur Säumnisbeschwerde wegen eines
  Bescheids nach § 31 Abs 1: Der Beschwerde wurde stattgegeben und der Behörde aufgetragen, die Erledigung binnen acht Wochen ab Zustellung
  nachzuholen. Es stützt sich auf § 8 Abs 1 VwGVG mit der kürzeren Frist des § 31 Abs 1 und wandte § 27 Abs 1 in der alten Fassung an
  (vier Wochen). Eingaben, die nur um Aufklärung baten, waren kein Begehren; die Fristen begannen erst mit den konkreten Fragen.
* Rechtssatz zu § 26 Abs 2 (ECLI:AT:LVWGSA:2019:405.2.166.1.8.2019): »Die Rechtsfolge der Nicht-Befolgung eines Präzisierungsauftrages besteht darin, dass eine Mitteilungsschranke gemäß § 29 Abs 1 Z 5 UUIG vorliegen kann.«

## Befunde

* `erledigungsfrist` (§ 27 Abs 1): Für ein Begehren vom 23. 12. 2026 an ist die Frist der Tag, der dem Einlangen im nächsten
  Monat entspricht (Monatsende geklemmt: aus dem 31. Jänner wird der 28. Februar). Für ein Begehren vom 22. 12. 2026 ist sie vier
  Wochen später (`beispiel_fassungsgrenze`: 19. 1. 2027 gegen 23. 1. 2027).
* `rechtzeitigErledigung`: `ja` heißt: bis zur Höchstfrist gewahrt. Das Gesetz verlangt die Erledigung „unverzüglich“ (§ 27 Abs 1);
  das Modell rechnet nur die Höchstfrist. Eine Erledigung, die auf einen Samstag, Sonntag oder Feiertag fällt, verschiebt das UUIG nicht selbst.
  Ob § 33 Abs 2 AVG (auch das Landesverfahrensrecht) den letzten Tag auf den nächsten Werktag rückt, bleibt offen. Das Modell
  nennt beide Enden und gibt dazwischen `offen` (`beispiel_samstag_frist`: Samstag 23. 1. 2027 ist bis zum Samstag `ja`,
  Montag 25. 1. 2027 `offen`, Dienstag 26. 1. 2027 `nein`).
* `covidOffen` (Frühjahr 2020): Berührt eine Frist vor der Stelle, vom Ereignis bis zu ihrem eigenen Ende, den Zeitraum vom 22. 3. bis 30. 4. 2020 (COVID-19-VwBG § 2,
  Baustein `Grundlagen.GrundverkehrFrist`), ist ein `nein` bis zum verlängerten Ende `offen`; ein `ja` bleibt `ja`. Das gilt für
  Erledigung, Bescheid und Geheimhaltungsfrist; ob das UUIG-Fristen unmittelbar trifft, ist eine Lesart.
* `verlaengerung_kuerzt_nie`: Eine Verlängerung nach § 27 Abs 2 kann nur eine Frist verlängern. Steht die Erledigung nach der
  Grundfrist schon fest als rechtzeitig, bleibt sie es, gleich was über die Verlängerung gilt.
* `mitzuteilen` (§ 28 Abs 2 Schlussteil, Z 4): Ein `nein` heißt nur, dass keine Pflicht zur Mitteilung besteht; ob die Abwägung des
  § 29 Abs 3 die Ablehnung trägt, geben `abs1` und `abs2` ein. Der Satz kann auf zwei Arten gelesen werden. Nach der einen genügt für die
  Ablehnung ein Grund aus § 29 Abs 1 oder aus § 29 Abs 2 Z 6/7, nach der anderen braucht es beide. Ist nichts davon gegeben, ist
  mitzuteilen; liegen beide Gründe vor, nicht. Dazwischen ist das Ergebnis `offen` (`uuig_ueberschreitung_beispiel`). Für die Kategorien
  Z 1, 2, 3 und 5 kommt es nur auf § 29 Abs 1 an.
* `emissionAblehnbar` (§ 28 Abs 3 Satz 2): Bei Informationen über Emissionen dürfen von den Gründen des § 29 Abs 2 nur Z 1, 4 und 5
  herangezogen werden; die Gründe des § 29 Abs 1 bleiben unberührt.
* `rechtzeitigBescheid` (§ 31 Abs 1): Der Bescheid ist „ohne unnötigen Aufschub, spätestens aber“ zwei Monate nach dem Einlangen
  zu erlassen; das Modell rechnet die Höchstfrist, mit derselben Verschiebungsfrage wie oben.
* `rechtzeitigGeheimhaltung` (§ 30 Abs 1): Die Frist von zwei Wochen läuft ab dem Zugang der Verständigung. Lesart: Der Satz nennt
  keinen Anfangstag; das Modell nimmt den Tag der Verständigung.

## Nicht modelliert

* § 25 (Begriff der Umweltinformation, Abs 2 Besitz): Begriff ohne Frist und ohne Rechtsfolge; keine Rechnung.
* § 26 Abs 1 bis 3: Form der Begehren; Abs 2 Frist für die Präzisierung ist „angemessen zu bestimmen“ und wird nicht berechnet.
  Ihr Ende kommt als Einlangen der Präzisierung in die Funktionen (Eingabe `einlangen`).
* § 27 Abs 3 bis 5 (Form, Veröffentlichung, Entgelte): Entgelte und Kostenersatz sind „angemessen“ und werden nicht bewertet. Ob
  die Verlängerung nach Abs 2 Satz 3 rechtzeitig mitgeteilt wurde, geht in die Eingabe `verlaengert` ein; den rechnerisch letzten Tag
  gibt `verlaengerungsMitteilungBis`.
* § 28 Abs 1 und 2 Z 1 bis 5 ohne Ablehnungsgrund: der Zugang selbst ist keine Frist.
* § 28 Abs 3 Satz 1 (andere Umweltinformationen): die Mitteilung ist „soweit nicht ein Ablehnungsgrund … vorliegt“; die
  Verbindung mit allen Gründen des § 29 wird nicht als Funktion geführt.
* § 29 Abs 1 Z 1 bis 5 und Abs 2 Z 1 bis 8 (Ablehnungsgründe): Die Gründe sind Wertungen (missbräuchlich, „eng auszulegen“, Abwägung
  nach § 29 Abs 3, Schutzwürdigkeit nach § 29 Abs 4). Sie kommen als Eingaben, nicht als Rechnung.
* § 29 Abs 5 (Aussonderung und Auszug): tatsächlich, nicht berechenbar.
* § 30 Abs 2 (Verständigung nach der Abwägung): keine Frist.
* § 31 Abs 1a bis 4 (Antrag des Betroffenen, Weiterleitung, Zuständigkeit): keine Frist; die Zuständigkeitsregeln sind nicht
  modelliert.
* §§ 32 bis 34 (Veröffentlichung, Erleichterung, Amtshilfe): Pflichten ohne Frist.
* § 26 Abs 2 und § 27 Abs 2 Satz 1 (Beginn bei Präzisierung): Das Modell nimmt als `einlangen` den Tag, an dem der Beginn liegt.
  Ob eine Präzisierung nach dem 22. 12. 2026 ein vorher eingelangtes Begehren in das neue Recht bringt, ist nicht geregelt; der
  Aufrufer wählt den Tag (Lesart). War das Begehren am 23. 12. 2026 schon anhängig, sind nach § 52 Abs 19 Z 2 die bisherigen
  Bestimmungen weiterzuführen; dafür ist der Tag des ursprünglichen Einlangens zu übergeben, der spätere Beginn nach einer
  Präzisierung ist damit nicht abgebildet.
* Der Beginn der Frist nach einer Weiterleitung oder Verweisung (§ 24 Abs 4, § 26 Abs 3): nicht geregelt, Eingabe.
* § 31 Abs 4: Für Angelegenheiten des Datenschutzes im automationsunterstützten Datenverkehr gilt die Bescheidfrist des Abs 1
  nicht. `rechtzeitigBescheid` gibt dort `offen`, weil das Gesetz keine andere Frist nennt.
* § 52 Abs 2 bis 8 und 11 bis 18: andere Stellen (Umgebungslärm, Umweltschäden, Fassungen anderer Abschnitte). Abs 9 und 10
  sind über `geltungsbeginn` eingebaut, Abs 19 über `inkraftNeuFrist`.
* @nicht-modelliert 20000403/p26/abs1: Form und Präzision der Begehren; die Vereinfachung für tagesaktuelle Messwerte ist eine Formregel.
* @nicht-modelliert 20000403/p26/abs2: Präzisierungsauftrag mit angemessener Frist (Wertung); der Tag der Präzisierung geht als `einlangen` ein.
* @nicht-modelliert 20000403/p26/abs3: Weiterleitung oder Verweisung an die zuständige Stelle; Fristbeginn ist Eingabe.
* @nicht-modelliert 20000403/p27/abs1/z1: Art der Erledigung: vollständige Mitteilung.
* @nicht-modelliert 20000403/p27/abs1/z2: Art der Erledigung: Teilmitteilung mit Gründen.
* @nicht-modelliert 20000403/p27/abs1/z3: Art der Erledigung: Ablehnung mit Gründen.
* @nicht-modelliert 20000403/p27/abs1/s1: Begründung und Hinweis auf den Rechtsschutz.
* @nicht-modelliert 20000403/p27/abs3: Aktualität und Form der Informationen.
* @nicht-modelliert 20000403/p27/abs4: Verweis auf allgemein zugängliche Informationen.
* @nicht-modelliert 20000403/p27/abs5: Entgelte und Kostenersatz in angemessener Höhe.
* @nicht-modelliert 20000403/p28/abs1: Zugangsrecht ohne Frist.
* @nicht-modelliert 20000403/p28/abs3/satz1: Mitteilung anderer Informationen, soweit kein Ablehnungsgrund nach § 29 vorliegt; die Gründe sind Wertungen.
* @nicht-modelliert 20000403/p29: Ablehnungsgründe und Abwägung: Wertungen, die als Eingaben vorkommen; § 29 Abs 2 wirkt über `emissionAblehnbar`.
* @nicht-modelliert 20000403/p30/abs1/satz1: Verständigung eines möglichen Geheimnisinhabers, wenn Grund zur Annahme besteht.
* @nicht-modelliert 20000403/p30/abs2: Verständigung nach der Abwägung; keine Frist.
* @nicht-modelliert 20000403/p31/abs1a: Bescheid auf Antrag eines Betroffenen; keine Frist.
* @nicht-modelliert 20000403/p31/abs2: Verfahrensrecht für den Bescheid.
* @nicht-modelliert 20000403/p31/abs3: Zuständigkeit zur Bescheiderlassung.
* @nicht-modelliert 20000403/p52/abs1: Inkrafttreten der Fassung 2005; die Fassungen davor rechnet das Modell nicht.
* @nicht-modelliert 20000403/p52/abs2: Umgebungslärm.
* @nicht-modelliert 20000403/p52/abs3: Umweltschadensbestimmungen.
* @nicht-modelliert 20000403/p52/abs4: Zeitliche Grenze der Umweltschadensbestimmungen (§§ 35 bis 47).
* @nicht-modelliert 20000403/p52/abs5: Fassung anderer Bestimmungen.
* @nicht-modelliert 20000403/p52/abs6: Fassung anderer Bestimmungen.
* @nicht-modelliert 20000403/p52/abs7: Rechtskraft von Bescheiden mit Beschwerdeverfahren.
* @nicht-modelliert 20000403/p52/abs8: Fassung der §§ 1 bis 15.
* @nicht-modelliert 20000403/p52/abs11: Fassung anderer Bestimmungen.
* @nicht-modelliert 20000403/p52/abs12: Fassung anderer Bestimmungen.
* @nicht-modelliert 20000403/p52/abs13: Fassung anderer Bestimmungen.
* @nicht-modelliert 20000403/p52/abs14: Fassung des § 52 Abs 2.
* @nicht-modelliert 20000403/p52/abs15: Fassung des § 52 Abs 2.
* @nicht-modelliert 20000403/p52/abs16: Fassung des § 4.
* @nicht-modelliert 20000403/p52/abs17: Fassung des § 4.
* @nicht-modelliert 20000403/p52/abs18: Entfall des § 24 Abs 5.
* @nicht-modelliert 20000403/p52/abs19/satz1: Einleitungssatz des Inkrafttretens.
* @nicht-modelliert 20000403/p52/abs19/z1: Inkrafttreten des § 20.

-/

-- Modultabelle: §§ 26, 27, 28, 29, 30, 31 UUIG Salzburg: Fristen für Umweltinformationen, Bescheidfrist, Schranken | `verlaengerung_kuerzt_nie`, `emission_nur_z1_z4_z5`, `beispiel_samstag_frist`

namespace AustrianLawLean.SbgUIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 offenBis verlaengertEntscheidung)

/-- @key 20000403/p52/abs9
@key 20000403/p52/abs10

Beginn der Fassung, mit der das Modell rechnet: § 29 Abs 2 in der Fassung LGBl. Nr. 82/2018 (RIS: 23. 11. 2018). -/
def geltungsbeginn : Datum := ⟨2018, 11, 23⟩

/-- @key 20000403/p52/abs19/z2

Inkrafttreten des § 27 Abs 1 und 2 in der Fassung LGBl. Nr. 143/2026 (RIS: 23. 12. 2026). Begehren, die früher eingelangt
    sind, bleiben nach den bisherigen Bestimmungen (§ 52 Abs 19 Z 2). -/
def inkraftNeuFrist : Datum := ⟨2026, 12, 23⟩

/-- Liegt das Einlangen (oder der Zugang) im Zeitraum, den das Modell prüft? Sonst bleibt jede Antwort `offen`. -/
def imModellzeitraum (einlangen : Datum) : Bool := Datum.le geltungsbeginn einlangen

/-- Nur im geprüften Zeitraum gilt die Antwort; davor `offen`. -/
def mitFassung (einlangen : Datum) (w : Wertung.Wertung) : Wertung.Wertung :=
  if imModellzeitraum einlangen then w else .offen

/-- @key 20000403/p27/abs1/satz1
@key 20000403/p27/abs2/satz1

§ 27 Abs 1: die Frist für die Erledigung. Fassung ab 23. 12. 2026: „innerhalb eines Monats“, gerechnet als der Tag gleicher
    Zahl im nächsten Monat (Lesart: wie § 32 Abs 2 AVG, Monatsende geklemmt). Vor dem 23. 12. 2026 eingelangte Begehren:
    „innerhalb von vier Wochen“, gerechnet als 28 Tage (Lesart: gleicher Wochentag vier Wochen später). -/
def erledigungsfrist (einlangen : Datum) : Datum :=
  if Datum.le inkraftNeuFrist einlangen then einlangen.plusMonate 1 else einlangen.plusTage 28

/-- @key 20000403/p27/abs2/satz2

§ 27 Abs 2 Satz 2: die Frist nach einer Verlängerung. Neu: „um einen weiteren Monat“ auf die Grundfrist; alt: „um weitere
    vier Wochen“, also 28 Tage auf die Grundfrist (56 Tage insgesamt). -/
def verlaengerteFrist (einlangen : Datum) : Datum :=
  if Datum.le inkraftNeuFrist einlangen then (erledigungsfrist einlangen).plusMonate 1
  else (erledigungsfrist einlangen).plusTage 28

/-- Corona-Hemmung (COVID-19-VwBG § 2, Baustein `Grundlagen.GrundverkehrFrist`): Berührt die Frist vom Einlangen bis zum
    rechnerischen Ende den Zeitraum 22. 3. bis 30. 4. 2020, ist ein `nein` `offen` bis zum späteren, verlängerten Ende; ein `ja`
    bleibt `ja`, denn eine Hemmung verlängert nur. `Ende.am` nimmt das verlängerte Ende als letzten Tag. Die Tageszählung
    `toTag` ist für Daten ab 2000 richtig; `covidOffen` wird nur von Funktionen aufgerufen, die `mitFassung` vorschaltet
    (Eingaben ab 23. 11. 2018). -/
def covidOffen (ereignis ende tag : Datum) (r : Wertung.Wertung) : Wertung.Wertung :=
  -- Eingaben ab 2000 (`toTag` zählt ab 2000); nur aus `mitFassung` aufgerufen, also Daten ab 23. 11. 2018.
  offenBis r (beruehrt2020 ereignis ende)
    (Ende.am (verlaengertEntscheidung ereignis ende).toTag) tag

/-- § 27 Abs 2: ob die Erledigung am Tag `tag` in der verlängerten Frist liegt. Der Text sagt nicht, ob der weitere Monat (die weiteren
    vier Wochen) an das rechnerische Ende der Grundfrist, an deren auf einen Werktag verschobenes Ende oder an das Einlangen anschließt
    (‚zwei Monate ab Einlangen‘). Gerechnet wird die erste Lesart; reicht eine der beiden anderen noch, ist das Ergebnis statt
    `nein` `offen`. -/
def verlaengertRechtzeitig (einlangen tag : Datum) : Wertung.Wertung :=
  let neu := Datum.le inkraftNeuFrist einlangen
  let abVerschoben := Fristende.fristendeAvg33 (erledigungsfrist einlangen)
  let ausVerschobenem := if neu then abVerschoben.plusMonate 1 else abVerschoben.plusTage 28
  let abEinlangen := if neu then einlangen.plusMonate 2 else einlangen.plusTage 56
  match Fristende.rechtzeitigMitOderOhneVerschiebung (verlaengerteFrist einlangen) tag with
  | .nein =>
    if Fristende.rechtzeitigMitOderOhneVerschiebung ausVerschobenem tag != .nein
        || Fristende.rechtzeitigMitOderOhneVerschiebung abEinlangen tag != .nein then .offen else .nein
  | w => w

/-- § 27 Abs 1 und 2: ob die Erledigung am Tag `tag` rechtzeitig ist. `verlaengert` ist die Wertung, ob die Frist nach Abs 2 wirksam
    verlängert wurde (Umfang oder Komplexität des Begehrens und rechtzeitige Mitteilung mit Gründen nach Satz 3): `ja` oder `nein`
    gibt der Aufrufer an oder lässt es `offen`. Die Corona-Hemmung wird für die Grundfrist und die verlängerte Frist je für sich
    geprüft. Die Verlängerung kann die Grundfrist nur erweitern (`verlaengerung_kuerzt_nie`). -/
def rechtzeitigErledigung (einlangen tag : Datum) (verlaengert : Wertung.Wertung) : Wertung.Wertung :=
  mitFassung einlangen
    (Wertung.Wertung.oder
      (covidOffen einlangen (erledigungsfrist einlangen) tag
        (Fristende.rechtzeitigMitOderOhneVerschiebung (erledigungsfrist einlangen) tag))
      (Wertung.Wertung.und verlaengert
        (covidOffen einlangen (verlaengerteFrist einlangen) tag (verlaengertRechtzeitig einlangen tag))))

/-- @key 20000403/p31/abs1
@key 20000403/p31/abs4

§ 31 Abs 1: der Bescheid, „spätestens aber zwei Monate nach Einlangen des Informationsbegehrens“. Für Angelegenheiten des Schutzes
personenbezogener Daten im automationsunterstützten Verkehr (`datenschutz`) gilt Abs 1 nicht (Abs 4); das Ergebnis ist dann `offen`. -/
def rechtzeitigBescheid (datenschutz : Bool) (einlangen tag : Datum) : Wertung.Wertung :=
  if datenschutz then .offen
  else mitFassung einlangen (covidOffen einlangen (einlangen.plusMonate 2) tag (Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 2) tag))

/-- @key 20000403/p27/abs2/satz3

§ 27 Abs 2 Satz 3: letzter Tag, um die Verlängerung mitzuteilen: ein Monat nach dem Einlangen (alte Fassung: drei Wochen). Ob sich
das Ende verschiebt, ist nicht entschieden; die Funktion gibt den rechnerischen Tag. -/
def verlaengerungsMitteilungBis (einlangen : Datum) : Datum :=
  if Datum.le inkraftNeuFrist einlangen then einlangen.plusMonate 1 else einlangen.plusTage 21

/-- @key 20000403/p30/abs1/satz2

§ 30 Abs 1: der Inhaber eines möglichen Geschäfts- und Betriebsgeheimnisses gibt „innerhalb von zwei Wochen“ bekannt, ob es geheim
    bleiben soll. `zugang` ist der Tag, an dem die Verständigung zugeht. -/
def rechtzeitigGeheimhaltung (zugang tag : Datum) : Wertung.Wertung :=
  mitFassung zugang (covidOffen zugang (zugang.plusTage 14) tag (Fristende.rechtzeitigMitOderOhneVerschiebung (zugang.plusTage 14) tag))

/-- Die Kategorien des § 28 Abs 2 Z 1 bis 5 (freier Zugang): Z 1 Zustand, Z 2 Lärm und Strahlung, Z 3 Emissionen in
    zusammengefasster Form, Z 4 Überschreitungen von Emissionsgrenzwerten, Z 5 Verbrauch der Ressourcen. -/
inductive Kategorie where
  | zustand
  | laermStrahlung
  | emissionenZusammengefasst
  | grenzwertUeberschreitung
  | ressourcen
  deriving DecidableEq, Repr

/-- § 28 Abs 2 Schlussteil, Z 4: `abs1` ist ein Ablehnungsgrund nach § 29 Abs 1, `abs2` ein Grund nach § 29 Abs 2 Z 6 oder 7.
    Zwei Lesarten des Satzes ergeben verschiedene Antworten; das Ergebnis ist `ja` (mitteilen) nur, wenn beide Lesarten es
    sagen, `nein` nur, wenn beide es sagen. Ein Grund wirkt in der Lesart mit „oder“ allein, in der anderen nur mit dem anderen. -/
def ueberschreitung : Wertung.Wertung → Wertung.Wertung → Wertung.Wertung
  | .nein, .nein => .ja
  | .ja, .ja => .nein
  | _, _ => .offen

/-- @key 20000403/p28/abs2

§ 28 Abs 2 Schlussteil: ob eine Umweltinformation der Kategorie `k` mitzuteilen ist. Für Z 4 gilt `ueberschreitung`; für die
    übrigen Kategorien genügt die Frage, ob ein Grund nach § 29 Abs 1 vorliegt (`nicht abs1`). -/
def mitzuteilen (k : Kategorie) (abs1 abs2 : Wertung.Wertung) : Wertung.Wertung :=
  match k with
  | .grenzwertUeberschreitung => ueberschreitung abs1 abs2
  | _ => Wertung.Wertung.nicht abs1

/-- Die Ablehnungsgründe des § 29 Abs 2 Z 1 bis 8. -/
inductive Grund2 where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8
  deriving DecidableEq, Repr

/-- @key 20000403/p28/abs3/satz2

§ 28 Abs 3 Satz 2 (nur für die Informationen über Emissionen nach § 28 Abs 3, nicht für die Rechnung zu Abs 2 Z 4): Es darf nicht aus den Gründen Z 2, 3, 6, 7 und 8 abgelehnt werden; `true`
    heißt, der Grund bleibt als Ablehnung möglich. -/
def emissionAblehnbar : Grund2 → Bool
  | .z1 | .z4 | .z5 => true
  | _ => false

/-! ## Beispiele und Sätze -/

/-- Die Fassungsgrenze: ein Begehren vom 22. 12. 2026 hat nach den alten Fristen bis zum 19. 1. 2027 (vier Wochen), ein
    Begehren vom 23. 12. 2026 nach der neuen bis zum 23. 1. 2027 (ein Monat). -/
theorem beispiel_fassungsgrenze :
    erledigungsfrist ⟨2026, 12, 22⟩ = ⟨2027, 1, 19⟩ ∧ erledigungsfrist ⟨2026, 12, 23⟩ = ⟨2027, 1, 23⟩ := by
  decide +kernel

/-- Das Monatsende wird geklemmt: aus dem 31. Jänner 2027 wird der 28. Februar 2027. -/
theorem beispiel_monatsende : erledigungsfrist ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ := by decide +kernel

/-- Eine Frist, die am Samstag 23. 1. 2027 endet: bis Samstag rechtzeitig, am Sonntag und Montag offen (Verschiebung
    nach § 33 Abs 2 AVG offen), am Dienstag nicht mehr. Ohne Verlängerung (`nein`). -/
theorem beispiel_samstag_frist :
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 23⟩ .nein = .ja ∧
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 24⟩ .nein = .offen ∧
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 25⟩ .nein = .offen ∧
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 26⟩ .nein = .nein := by
  decide +kernel

/-- Eine Verlängerung kürzt nie: steht die Erledigung nach der Grundfrist schon als rechtzeitig fest, bleibt sie es bei jeder
    Wertung der Verlängerung. -/
theorem verlaengerung_kuerzt_nie_wertung (r1 v r2 : Wertung.Wertung)
    (h : Wertung.Wertung.oder r1 (Wertung.Wertung.und Wertung.Wertung.nein r2) = .ja) :
    Wertung.Wertung.oder r1 (Wertung.Wertung.und v r2) = .ja := by
  cases r1 <;> cases v <;> cases r2 <;> simp_all [Wertung.Wertung.oder, Wertung.Wertung.und]

theorem mitFassung_ja {e : Datum} {w : Wertung.Wertung} (h : imModellzeitraum e = true) : mitFassung e w = w := by
  unfold mitFassung
  simp [h]

theorem mitFassung_nein {e : Datum} {w : Wertung.Wertung} (h : imModellzeitraum e = false) :
    mitFassung e w = .offen := by
  unfold mitFassung
  simp [h]

theorem covidOffen_ja_iff (a b t : Datum) (r : Wertung.Wertung) :
    covidOffen a b t r = .ja ↔ r = .ja := by
  cases r
  · simp [covidOffen, offenBis]
  · simp only [covidOffen, offenBis]
    split <;> simp
  · simp only [covidOffen, offenBis]
    split <;> simp

theorem verlaengerung_kuerzt_nie (einlangen tag : Datum) (v : Wertung.Wertung)
    (h : rechtzeitigErledigung einlangen tag .nein = .ja) :
    rechtzeitigErledigung einlangen tag v = .ja := by
  unfold rechtzeitigErledigung at h ⊢
  by_cases hm : imModellzeitraum einlangen = true
  · rw [mitFassung_ja hm] at h ⊢
    exact verlaengerung_kuerzt_nie_wertung _ _ _ h
  · rw [mitFassung_nein (by simpa using hm)] at h
    cases h

/-- Verlängerung beim Monatsende: Begehren vom 31. 1. 2027, verlängert. Die erste Lesart endet am Sonntag, 28. 3. 2027; nach
    ‚zwei Monate ab Einlangen‘ wäre der 31. 3. 2027 noch rechtzeitig, deshalb `offen`, nicht `nein`. -/
example : rechtzeitigErledigung ⟨2027, 1, 31⟩ ⟨2027, 3, 31⟩ .ja = .offen := by decide +kernel

/-- Mit Verlängerung ist die Erledigung eines Begehrens vom 11. 1. 2027 am Donnerstag, 11. 3. 2027 rechtzeitig, ohne sie nicht. -/
example : rechtzeitigErledigung ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .ja = .ja ∧
    rechtzeitigErledigung ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .nein = .nein := by decide +kernel

/-- Frühjahr 2020: Die Grundfrist eines Begehrens vom 20. 2. 2020 endete vor dem 22. 3. 2020; ohne Verlängerung ist der 30. 3. 2020
    zu spät. -/
example : rechtzeitigErledigung ⟨2020, 2, 20⟩ ⟨2020, 3, 30⟩ .nein = .nein := by decide +kernel

/-- Die Wertungen des § 28 Abs 2 Schlussteil, Z 4, in den vier Fällen: beide Gründe fehlen (mitteilen), beide liegen vor
    (nicht mitteilen), sonst offen. -/
theorem uuig_ueberschreitung_beispiel :
    mitzuteilen .grenzwertUeberschreitung .nein .nein = .ja ∧
    mitzuteilen .grenzwertUeberschreitung .ja .ja = .nein ∧
    mitzuteilen .grenzwertUeberschreitung .ja .nein = .offen ∧
    mitzuteilen .zustand .ja .nein = .nein := by
  decide +kernel

/-- Bei Emissionen bleiben als Ablehnungsgründe nur § 29 Abs 2 Z 1, 4 und 5. -/
theorem emission_nur_z1_z4_z5 : ∀ g : Grund2, emissionAblehnbar g = true ↔ (g = .z1 ∨ g = .z4 ∨ g = .z5) := by
  intro g
  cases g <;> decide

/-- Der Bescheid nach § 31 Abs 1: ein Einlangen am 15. 1. 2027 führt zum 15. 3. 2027 (Montag, ohne Verschiebung) `ja`. -/
theorem beispiel_bescheid : rechtzeitigBescheid false ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja := by
  decide +kernel

/-- Datenschutzsachen: § 31 Abs 1 gilt nicht, das Ergebnis ist `offen`. Die Mitteilung der Verlängerung ist neu einen Monat, alt drei
    Wochen nach dem Einlangen fällig. -/
theorem beispiel_datenschutz_und_mitteilung :
    rechtzeitigBescheid true ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .offen ∧
    verlaengerungsMitteilungBis ⟨2027, 1, 15⟩ = ⟨2027, 2, 15⟩ ∧ verlaengerungsMitteilungBis ⟨2026, 12, 22⟩ = ⟨2027, 1, 12⟩ := by
  decide +kernel

/-- Zwei Monate, auch an den Rändern der Corona-Hemmung: nach dem letzten Tag `nein`; endet die Frist vor dem 22. 3. 2020, bleibt es
    dabei, reicht sie in den Zeitraum, ist es `offen`. Am 23. 12. 2026 gilt schon die neue Frist für die Mitteilung. -/
example : rechtzeitigBescheid false ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    rechtzeitigBescheid false ⟨2020, 1, 10⟩ ⟨2020, 3, 20⟩ = .nein ∧
    rechtzeitigBescheid false ⟨2020, 2, 20⟩ ⟨2020, 4, 25⟩ = .offen ∧
    verlaengerungsMitteilungBis ⟨2026, 12, 23⟩ = ⟨2027, 1, 23⟩ := by decide +kernel

/-- Die Geheimhaltungsfrist des § 30 Abs 1: Zugang am 1. 2. 2027, Frist bis Montag 15. 2. 2027. -/
theorem beispiel_geheimhaltung : rechtzeitigGeheimhaltung ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ = .ja := by
  decide +kernel

end AustrianLawLean.SbgUIG
