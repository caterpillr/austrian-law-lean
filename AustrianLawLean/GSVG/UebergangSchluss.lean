import AustrianLawLean.ASVG.PensionStichtag745
import AustrianLawLean.ASVG.Uebergang782bis828
import AustrianLawLean.GSVG.PvAlterspension
import AustrianLawLean.GSVG.UebergangAlter
import AustrianLawLean.GSVG.Pensionsanpassung

/-!
# GSVG: die letzten Übergangsbestimmungen (§§ 373 bis 430)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. § 373 (`NOR40210916`), § 374
(`NOR40211379`), § 375 (`NOR40216134`), § 376 (`NOR40239418`), § 377 (`NOR40264407`), § 378 (`NOR40253573`), § 379
(`NOR40225018`), § 381 (`NOR40226692`), § 382 (`NOR40227944`), § 383 (`NOR40228041`), § 385 (`NOR40229979`), § 386
(`NOR40241512`), § 387 (`NOR40233131`), § 388 (`NOR40233447`), § 389 (`NOR40234365`), § 390 (`NOR40235417`), § 391
(`NOR40238065`), § 392 (`NOR40239488`), § 392a (`NOR40241513`), § 392b (`NOR40242788`), § 393 (`NOR40241509`), § 394
(`NOR40241914`), § 395 (`NOR40242783`), § 398 (`NOR40249178`), § 398a (`NOR40246537`), § 399 (`NOR40249179`), § 400
(`NOR40245128`), § 400a (`NOR40248162`), § 402 (`NOR40252090`), § 403 (`NOR40248165`), § 404 (`NOR40249180`), § 405
(`NOR40248168`), § 406 (`NOR40251091`), § 407 (`NOR40252091`), § 408 (`NOR40269483`), § 408a (`NOR40261065`), § 408b
(`NOR40261066`), § 410 (`NOR40257491`), § 411 (`NOR40259151`), § 412 (`NOR40261463`), § 413 (`NOR40262604`), § 414
(`NOR40264408`), § 415 (`NOR40264410`), § 417 (`NOR40269764`), § 419 (`NOR40269765`), § 420 (`NOR40270627`), § 422
(`NOR40275042`), § 423 (`NOR40275049`), § 424 (`NOR40275053`), § 425 (`NOR40280815`), § 426 (`NOR40278481`), § 428
(`NOR40280105`), § 429 (`NOR40281492`), § 430 (`NOR40283221`). Die §§ 380, 396 und 397 führt das RIS nicht mehr.

Vorfassungen: § 120 (`NOR40218738`, Stand 31. Dezember 2021, historisch), § 27g (`NOR40261460`, Stand 31. Dezember 2025,
historisch).

Anderswo: Die §§ 384, 401, 409, 416, 421 und 427 stehen in `GSVG.KvImpfung` und `GSVG.Pensionsanpassung`. Die §§ 418 Abs 3
und 5 stehen in `GSVG.KvBehandlung` und `GSVG.BeitraegeWeitere`.

Personenkreis: je Funktion genannt (Stichtag, Jahrgang, Beitragsjahr).

Zitate:
* **§ 373 Abs 3 GSVG:** „sind weiterhin die §§ 36 und 127b in der am 31. Dezember 2019 geltenden Fassung anzuwenden; dies gilt nicht, soweit diese Beiträge zusammen mit Beiträgen, die ab 1. Jänner 2019 entrichtet wurden, für ein bestimmtes Kalenderjahr entrichtet wurden.“
* **§ 375 Abs 3 GSVG:** „gebührt der Bonus nach § 156a in der Höhe, die sich aus § 150 Abs. 1 lit. a sublit. cc ergibt, wenn dies günstiger ist und spätestens im Jahr 2020 beantragt wird.“
* **§ 378 Abs 6 GSVG:** „verlängert sich um die Monate der Kurzarbeit wegen der COVID19Pandemie, wenn diese Monate keine Schwerarbeitsmonate sind.“
* **§ 383 Abs 4 GSVG:** „ist die genannte Bestimmung weiterhin anzuwenden; § 144a ist dabei nicht anzuwenden.“
* **§ 406 Abs 2 GSVG:** „ist auch auf Pensionen aus eigener Pensionsversicherung mit einem Stichtag vor dem 1. Juli 2023 anzuwenden, wenn bei dieser Leistung eine Verminderung nach § 139 Abs. 4 dieses Bundesgesetzes bzw. nach den §§ 5 Abs. 2 und 25 Abs. 5 APG festgestellt wurde.“
* **§ 411 Abs 3 GSVG:** „tritt mit Ablauf des 31. Dezember 2025 außer Kraft.“ „bleibt davon unberührt.“
* **§ 27g Abs 1 GSVG** (Stand 31. Dezember 2025): „so trägt der Bund abweichend von § 27 Abs. 2 Z 1 den auf die Pflichtversicherten entfallenden Teil des Beitrages zur Pensionsversicherung bis zum Ausmaß von 10,25% des zweifachen Betrages nach § 5 Abs. 2 ASVG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze Justiz: `GSVG §375`, `§383`, `§406`, `§27g` je 0 Treffer, `GSVG §120 Abs7` 2
Treffer. VwGH, VfGH und BVwG nicht abgefragt, Entscheidungstexte nicht durchsucht.

* **RS0134147** (`ECLI:AT:OGH0002:2022:RS0134147`, 10 ObS 53/22z): »Ersatzzeiten auf Grund der Leistung des Präsenz- oder
  Zivildienstes gelten nicht als Beitragszeiten auf Grund von Erwerbstätigkeit iSd § 236 Abs 4b ASVG (idF BGBl I 2019/98).«
  Unter der Norm steht auch § 120 Abs 7 GSVG: In die Monate von `bonus383` gehören sie nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 383 Abs 4: wie § 745 Abs 4 ASVG (ob nur die 540 Monate, auch das Alter bis Ende 2021; ob der Frühstarterbonus auch ohne
  Abschlag entfällt), siehe `ASVG.PensionStichtag745`.
* § 406 Abs 2: § 306 Abs 9 nennt Frauen, die das 60. Lebensjahr ab 2024 vollenden, seine Tabelle beginnt mit dem 1. Jänner 1964;
  gerechnet wird nach der Tabelle (siehe `GSVG.UebergangAlter`).

## Befunde

* Wer die 540 Monate bis Ende 2021 hatte, bekommt auch bei späterer Pension keinen Frühstarterbonus (`gsvg_383_bonus`).
* Die Beitragsübernahme durch den Bund gibt es nur für 2024 und 2025; die Verrechnung für diese Jahre bleibt auch nach 2025
  (`gsvg_27g_jahre`).

## Annahmen und Lesarten

* Beträge in Cent, Rundung auf Cent kaufmännisch. Die Geringfügigkeitsgrenze (§ 5 Abs 2 ASVG) ist Eingabe.
* § 373 Abs 3: ‚für ein bestimmtes Kalenderjahr‘ ist je Beitragsteil zu beurteilen (`soweit`).
* § 406 Abs 2 lässt für Männer und vor 1964 Geborene nichts anzuwenden übrig; das Ergebnis ist dort offen, weil der Satz dazu
  nichts sagt.

## Mutationstest

`tools/mutiere.py`, 31. Dezember 2026. Gleichwertig: die um 1 erhöhte Rundungskonstante in `uebernahme27g` (kein Rest 4999).
`gsvg_383_anpassung` und `ersteAnpassungGestaffelt383` reichen den Import weiter und haben keinen eigenen Mutanten.
1. Jänner 2027, `nachentrichtung27g`: gleichwertig ist die um 1 gesenkte Jahresgrenze 2024 (für 2023 gibt es keine Übernahme,
das Ergebnis bleibt `none`).

## Nicht modelliert

@nicht-modelliert p27g/abs2/satz3-4: Zuständigkeit, Teilbeträge und Stichproben nach den Richtlinien; Verwaltungsvorschrift, die Teilbeträge ändern den Betrag nicht
@nicht-modelliert p27g/abs3: Bevorschussung durch den Bund an den Pensionsversicherungsträger, ohne Folge für Versicherte
@nicht-modelliert p373/abs1: Inkrafttreten der Organisationsreform mit 1. Jänner 2020
@nicht-modelliert p373/abs2: Außerkrafttreten der alten Organisationsabschnitte und von § 127b Abs 3 und § 250 mit Ende 2019; die Module rechnen die neue Fassung
@nicht-modelliert p374: Inkrafttreten des § 160 Abs 1 Z 1a
@nicht-modelliert p375/abs1-2: Inkrafttreten und Außerkrafttreten zum BGBl. I Nr. 84/2019
@nicht-modelliert p376/t1/satz1: Einleitung der Inkrafttretensliste
@nicht-modelliert p376/z1: Inkrafttreten mit 1. Jänner 2020, als Beginn des § 120 Abs 7 in `ASVG.PensionStichtag745.verschonung` berücksichtigt
@nicht-modelliert p376/z2: weitere Fassung der §§ 14f und 27 Abs 1a ab einem nach § 675 Abs 3 ASVG durch Verordnung festgestellten Zeitpunkt; ob die Verordnung erlassen ist, ist nicht geprüft, `GSVG.Selbstversicherung` und `GSVG.Beitrag` rechnen die Fassung, die das RIS als geltend führt
@nicht-modelliert p376/z3: Richtsatz 2020 mit Faktor 1,036, erledigt
@nicht-modelliert p377/abs1-6: Pensionsanpassung 2020, erledigt; die damals erhöhten Pensionen sind Grundlage der späteren Anpassungen, das Modell rechnet die Ausgangshöhe nicht
@nicht-modelliert p378/t1/satz1: Vermerk zur Aufhebung der Abs 1 bis 5
@nicht-modelliert p379/abs1: Rückwirkendes Inkrafttreten mit 2020
@nicht-modelliert p379/abs2: Rückwirkende Ausgleichszulage nur bei Antrag im Jahr 2020; das Antragsfenster ist zu
@nicht-modelliert p381: Inkrafttreten
@nicht-modelliert p382/abs1-6: Pensionsanpassung 2021 samt Richtsätzen und Boni, erledigt
@nicht-modelliert p383/abs1: Inkrafttreten
@nicht-modelliert p383/abs2: Außerkrafttreten des § 120 Abs 7 mit Ende 2021; er wirkt nach Abs 4 fort
@nicht-modelliert p385: Inkrafttreten
@nicht-modelliert p386: COVID-19-Tests in Apotheken, befristet bis 31. August 2021 (verlängerbar bis März 2022), abgelaufen
@nicht-modelliert p387: Inkrafttreten zu den COVID-19-Tests
@nicht-modelliert p388: Inkrafttreten
@nicht-modelliert p389: Inkrafttreten
@nicht-modelliert p390: Inkrafttreten
@nicht-modelliert p391: Inkrafttreten
@nicht-modelliert p392/abs1-7: Pensionsanpassung 2022 samt Richtsätzen, Boni und Meldungen, erledigt
@nicht-modelliert p392a/abs1-3: Einmalzahlung 2022, ausgezahlt
@nicht-modelliert p392b/abs1-6: Teuerungsausgleich 2022, ausgezahlt
@nicht-modelliert p393: Inkrafttreten
@nicht-modelliert p394/abs1: Inkrafttreten des § 27f ab dem Kalenderjahr 2022
@nicht-modelliert p394/abs2: Rückwirkendes Inkrafttreten mit 2022
@nicht-modelliert p394/abs3: Rückwirkende Ausgleichszulage nur bei Antrag im Jahr 2022; das Antragsfenster ist zu
@nicht-modelliert p395: Inkrafttreten
@nicht-modelliert p398: COVID-19-Sonderregeln, außer Kraft 2022 und 2023
@nicht-modelliert p398a/abs1-6: Gutschrift 2022, gutgeschrieben
@nicht-modelliert p399: Befristung bis 30. Juni 2023, abgelaufen
@nicht-modelliert p400/abs1-6: Teuerungsausgleich 2022, ausgezahlt
@nicht-modelliert p400a/abs1-4: außerordentliche Einmalzahlung 2022, ausgezahlt
@nicht-modelliert p402/abs1-4: Direktzahlung 2023, ausgezahlt
@nicht-modelliert p403: Inkrafttreten
@nicht-modelliert p404: COVID-19-Regeln, abgelaufen mit 30. Juni 2023; Honorare für Ausnahmebestätigungen bis Juli 2022 sind abgerechnet
@nicht-modelliert p405: Inkrafttreten
@nicht-modelliert p406/abs1: Inkrafttreten mit 1. Juli 2023
@nicht-modelliert p407/abs1-2: Rückwirkende Fassung und Nachzahlung zur Direktzahlung 2023, erledigt
@nicht-modelliert p408/abs2a: Befristung des § 380c bis 31. Jänner 2024, abgelaufen
@nicht-modelliert p408/abs1-5: Befristungen der COVID-19-Regeln, alle abgelaufen; § 384 gilt nach § 418 Abs 2 bis 2027 (`GSVG.KvImpfung`)
@nicht-modelliert p408a/abs1-8: Energiekostenzuschuss 2022, Gutschrift und Zahlung bis September 2024, ausgezahlt
@nicht-modelliert p408b/abs1-8: Energiekostenzuschuss 2023, Gutschrift und Zahlung bis September 2024, ausgezahlt
@nicht-modelliert p410: Inkrafttreten
@nicht-modelliert p411/abs1: Inkrafttreten der §§ 27g und 143a Abs 1
@nicht-modelliert p411/abs2: Rückwirkende Verrechnung nach technischer Umsetzung; ohne eigene Folge für die Höhe
@nicht-modelliert p411/abs4/satz1-2: Evaluierungsauftrag an den Dachverband, bis März 2025
@nicht-modelliert p412/abs1: Inkrafttreten
@nicht-modelliert p412/abs2: § 55 Abs 2 Z 1 Satz 3 auch für frühere Versicherungsfälle; `GSVG.Leistungsrecht.anfallHinterbliebene` hat keine Stichtagsgrenze
@nicht-modelliert p413/abs1-3: Inkrafttreten; § 102 Abs 1a ab 1. September 2024 für ab dann beanspruchte Leistungen, für heute beanspruchte Leistungen ohne Unterschied
@nicht-modelliert p414/t1/satz1: Einleitung der Inkrafttretensliste
@nicht-modelliert p414/z1-4: Inkrafttreten zum BGBl. I Nr. 106/2024, teils rückwirkend
@nicht-modelliert p415: Inkrafttreten
@nicht-modelliert p417: Inkrafttreten
@nicht-modelliert p418/abs1: Inkrafttreten; Z 4 als Beginn des § 384 in `GSVG.KvImpfung`
@nicht-modelliert p418/abs3: Rezeptgebühr 2026 nicht vervielfacht, gerechnet in `GSVG.KvBehandlung`
@nicht-modelliert p418/abs5/satz1-2: Einbehalt 5,1 % im Jahr 2025 für Ausgleichszulagenbezieher, gerechnet in `GSVG.BeitraegeWeitere`
@nicht-modelliert p419: Inkrafttreten
@nicht-modelliert p420: Inkrafttreten
@nicht-modelliert p422: Kürzung der Überweisungen an die Anstalt 2026 bis 2030, Finanzierung zwischen Bund und Träger
@nicht-modelliert p423: Inkrafttreten
@nicht-modelliert p424: Inkrafttreten
@nicht-modelliert p425/abs1: Inkrafttreten des § 27 Abs 6, in `GSVG.Beitrag` gerechnet
@nicht-modelliert p425/abs2: Außerkrafttreten des § 143 mit Ende 2026, gerechnet in `GSVG.PvAlterspension.hoeherversicherungsbetragGebuehrt`
@nicht-modelliert p425/abs3: Weitergeltung für Erwerbstätigkeit vor 2027, gerechnet in `GSVG.PvAlterspension.hoeherversicherungsbetragGebuehrt`
@nicht-modelliert p425/abs4/satz1-3: Evaluierungsauftrag 2030
@nicht-modelliert p426: Inkrafttreten des § 171a Abs 3a
@nicht-modelliert p428/abs1-2: Inkrafttreten; § 27f Abs 2 ab 2027 in `GSVG.Beitrag`
@nicht-modelliert p428/abs3: § 27f tritt mit Ende 2027 außer Kraft, in `GSVG.Beitrag` berücksichtigt
@nicht-modelliert p429: Inkrafttreten
@nicht-modelliert p430/abs1/satz1: Einleitung der Inkrafttretensliste
@nicht-modelliert p430/abs1/z1: Inkrafttreten der Mutterschaftsregeln mit 1. Jänner 2027, in `GSVG.KvGeld` gerechnet
@nicht-modelliert p430/abs1/z2: *§ 53b* GSVG (neu ab 1. Jänner 2028) ist nicht gerechnet; der Text ist in diesem Paket nicht gelesen
@nicht-modelliert p430/abs3-4: Anwendung auf Versicherungsfälle der Mutterschaft ab Mai und August 2027, in `GSVG.KvGeld` gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 373, 375, 378, 383, 406, 411 GSVG, § 120 Abs 7 und § 27g GSVG (Vorfassungen), OGH RS0134147 | `gsvg_383_bonus`, `gsvg_378_rahmenfrist`, `gsvg_406_alte_pension`, `gsvg_27g_jahre`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.UebergangSchluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.APG.Pension (Geschlecht)
open AustrianLawLean.ASVG.PensionStichtag745 (Monat)
open AustrianLawLean.ASVG.Uebergang782bis828 (Pension782)

/-! ## § 373 Abs 3: Erstattung alter Beiträge -/

/-- § 373 Abs 3: Gelten für die Erstattung dieses Beitragsteils die §§ 36 und 127b in der Fassung vom 31. Dezember 2019? Wenn er
    vor 2019 entrichtet wurde, außer soweit er zusammen mit ab 2019 entrichteten Beiträgen für dasselbe Kalenderjahr entrichtet
    wurde.
    @key p373/abs3 -/
def altesRecht373 (entrichtet : Datum) (mitSpaeterenFuerDasJahr : Bool) : Bool :=
  Datum.lt entrichtet ⟨2019, 1, 1⟩ && !mitSpaeterenFuerDasJahr

/-! ## § 375 Abs 3: Bonus nach dem alten Richtsatz -/

/-- § 375 Abs 3: Bonus in Cent für Pensionsbezieher mit Anspruch auf den alten Richtsatz für Langzeitversicherte bis Ende 2019:
    die höhere der alten und neuen Höhe, wenn der Antrag spätestens 2020 gestellt wurde. Gleich wie § 726 Abs 3 ASVG.
    @key p375/abs3 -/
def bonus375 (altAnspruch : Bool) (antrag : Option Datum) (neu alt : Nat) : Nat :=
  ASVG.PensionStichtag745.bonus726 altAnspruch antrag neu alt

/-! ## § 378 Abs 6: Rahmenfrist der Schwerarbeit -/

/-- § 378 Abs 6: Schwerarbeitsmonate in der um die COVID-19-Kurzarbeit verlängerten Rahmenfrist von 240 Monaten für
    § 298 Abs 13a (Männer 1954 bis 1958, Frauen 1959 bis 1963 geboren), als Eingabe für `GSVG.UebergangAlter.langzeit298`.
    `monate` beginnt beim Monat vor dem Stichtag. `none` für andere Jahrgänge.
    @key p378/abs6 -/
def schwerarbeit298 (g : Geschlecht) (geburtsjahr : Nat) (monate : List Monat) : Option Nat :=
  let kreis := match g with
    | .maennlich => decide (1954 ≤ geburtsjahr ∧ geburtsjahr ≤ 1958)
    | .weiblich => decide (1959 ≤ geburtsjahr ∧ geburtsjahr ≤ 1963)
  if kreis then some (ASVG.PensionStichtag745.schwerarbeitsmonate monate) else none

/-! ## § 383: Abschlagsfreiheit und Frühstarterbonus -/

/-- § 383 Abs 3: Gilt die halbe erste Anpassung des § 50 Abs 1a für diese Pension? Nur bei Stichtag ab 2021.
    @key p383/abs3 -/
def ersteAnpassungGestaffelt383 (stichtag : Datum) : Bool := ASVG.PensionStichtag745.ersteAnpassungGestaffelt stichtag

/-- § 383 Abs 4 und 5 mit § 144a: Frühstarterbonus je Monat in Cent. Wer bis Ende 2021 die 540 Beitragsmonate aus
    Erwerbstätigkeit hatte (`erwerb` und bis zu 60 `kindererziehung`, ohne Präsenz- und Zivildienst), bekommt ihn nicht, weil
    § 120 Abs 7 alt weiter gilt; Stichtage bis 2021 bekommen ihn auch nicht.
    @key p383/abs4
    @key p383/abs5 -/
def bonus383 (stichtag : Datum) (erwerb kindererziehung jahr beitragsmonate vorZwanzig : Nat) : Option Nat :=
  PvAlterspension.fruehstarterbonus stichtag
    (ASVG.PensionStichtag745.verschonung stichtag erwerb kindererziehung == .frei) jahr beitragsmonate vorZwanzig

/-! ## § 406 Abs 2: neue Altersgrenze für alte Pensionen -/

/-- § 406 Abs 2: Ist § 306 Abs 9 in der Fassung 2023 (Frauenpensionsalter) auch auf diese Pension anzuwenden? Gerechnet nur, wo
    § 306 Abs 9 selbst etwas sagt (Frau, ab 1964 geboren; `geburtVersicherte` ist die Person, aus deren Versicherung die Pension
    stammt); sonst offen. Die Rechtskraft steht nicht entgegen.
    @key p406/abs2/satz1
    @key p406/abs2/satz2
    @key p406/abs2/satz3 -/
def abs9AufAltePension (g : Geschlecht) (geburtVersicherte : Datum) (p : Pension782) : Wertung :=
  if g == .weiblich && (UebergangAlter.regelalterFrau306 geburtVersicherte).isSome then
    ASVG.Uebergang782bis828.abs11AufAltePension p
  else offen

/-! ## § 411 Abs 3 mit § 27g: Beitragsübernahme des Bundes 2024 und 2025 -/

/-- § 27g Abs 1 und 2 (Stand 31. Dezember 2025) mit § 411 Abs 3: Teil des Beitrags zur Pensionsversicherung in Cent je Monat,
    den der Bund trägt: höchstens 10,25 % der zweifachen Geringfügigkeitsgrenze `geringfuegig`, bei mehreren Tätigkeiten über
    alle zusammen. `versichertenAnteil` ist der auf die versicherte Person entfallende Teil aller dieser Beiträge. Nur für die
    Beitragsjahre 2024 und 2025, auch wenn die Pflicht erst später festgestellt wird; ab 2026 null. Vor 2024 `none`.
    @key p411/abs3/satz1
    @key p411/abs3/satz2
    @key p27g/abs1
    @key p27g/abs2/satz1 -/
def uebernahme27g (jahr : Nat) (eigenePension abMonatserstenNachRegelalter pflichtversicherteTaetigkeit : Bool)
    (versichertenAnteil geringfuegig : Nat) : Option Nat :=
  if jahr < 2024 then none
  else if jahr ≤ 2025 ∧ eigenePension ∧ abMonatserstenNachRegelalter ∧ pflichtversicherteTaetigkeit then
    some (min versichertenAnteil ((2 * geringfuegig * 1025 + 5000) / 10000))
  else some 0

/-- § 27g Abs 2 Satz 2 (mit § 411 Abs 3): Was die versicherte Person bei mehreren gleichzeitigen Erwerbstätigkeiten nachzuentrichten
    hat, weil die Begrenzung Beitragsteile ungedeckt lässt und sie auch sonst nicht entrichtet wurden (`entrichtet`). `none`, wenn
    es die Begrenzung für diesen Fall nicht gibt: nur eine Tätigkeit, vor 2024, ab 2026 oder ohne die Voraussetzungen des Abs 1.
    @key p27g/abs2/satz2 -/
def nachentrichtung27g (jahr : Nat) (mehrereTaetigkeiten eigenePension abMonatserstenNachRegelalter
    pflichtversicherteTaetigkeit : Bool) (versichertenAnteil geringfuegig entrichtet : Nat) : Option Nat :=
  if mehrereTaetigkeiten ∧ 2024 ≤ jahr ∧ jahr ≤ 2025 ∧ eigenePension ∧ abMonatserstenNachRegelalter ∧
      pflichtversicherteTaetigkeit then
    (uebernahme27g jahr eigenePension abMonatserstenNachRegelalter pflichtversicherteTaetigkeit versichertenAnteil
      geringfuegig).map (fun u => versichertenAnteil - u - entrichtet)
  else none

/-! ## Sätze -/

/-- Nachzuentrichten ist, was weder der Bund übernimmt noch entrichtet wurde; ohne Begrenzungsfall gibt es keine Nachentrichtung
    nach dieser Stelle. -/
theorem gsvg_27g_nachentrichtung :
    nachentrichtung27g 2025 true true true true 30000 50000 0 = some 19750 ∧
    nachentrichtung27g 2024 true true true true 30000 50000 5000 = some 14750 ∧
    nachentrichtung27g 2025 true true true true 5000 50000 0 = some 0 ∧
    nachentrichtung27g 2025 true true true true 30000 50000 30000 = some 0 ∧
    nachentrichtung27g 2025 false true true true 30000 50000 0 = none ∧
    nachentrichtung27g 2023 true true true true 30000 50000 0 = none ∧
    nachentrichtung27g 2026 true true true true 30000 50000 0 = none ∧
    nachentrichtung27g 2025 true false true true 30000 50000 0 = none ∧
    nachentrichtung27g 2025 true true false true 30000 50000 0 = none ∧
    nachentrichtung27g 2025 true true true false 30000 50000 0 = none := by decide +kernel

/-- Die Grenze ist der Tag des Entrichtens; gemeinsam mit Beiträgen ab 2019 entrichtete Beiträge folgen dem neuen Recht. -/
theorem gsvg_373_altes_recht :
    altesRecht373 ⟨2018, 12, 31⟩ false = true ∧ altesRecht373 ⟨2019, 1, 1⟩ false = false ∧
    altesRecht373 ⟨2018, 12, 31⟩ true = false := by decide +kernel

theorem gsvg_375_bonus :
    bonus375 true (some ⟨2020, 12, 31⟩) 2880 3512 = 3512 ∧ bonus375 true (some ⟨2021, 1, 1⟩) 2880 3512 = 2880 ∧
    bonus375 false (some ⟨2020, 3, 1⟩) 2880 3512 = 2880 := by decide

/-- 30 Monate Kurzarbeit ohne Schwerarbeit rücken 30 ältere Schwerarbeitsmonate in die Rahmenfrist, so dass die 120 Monate
    erreicht werden; ohne Kurzarbeit bleiben es 90. -/
theorem gsvg_378_rahmenfrist :
    schwerarbeit298 .maennlich 1958 (List.replicate 30 ⟨false, true⟩ ++ List.replicate 120 ⟨false, false⟩ ++
      List.replicate 120 ⟨true, false⟩) = some 120 ∧
    schwerarbeit298 .weiblich 1963 (List.replicate 30 ⟨false, false⟩ ++ List.replicate 120 ⟨false, false⟩ ++
      List.replicate 120 ⟨true, false⟩) = some 90 ∧
    schwerarbeit298 .maennlich 1954 [⟨true, false⟩] = some 1 ∧ schwerarbeit298 .maennlich 1953 [] = none ∧
    schwerarbeit298 .maennlich 1959 [] = none ∧ schwerarbeit298 .weiblich 1958 [] = none ∧
    schwerarbeit298 .weiblich 1959 [] = some 0 ∧ schwerarbeit298 .weiblich 1964 [] = none := by decide +kernel

theorem gsvg_383_anpassung :
    ersteAnpassungGestaffelt383 ⟨2020, 12, 31⟩ = false ∧ ersteAnpassungGestaffelt383 ⟨2021, 1, 1⟩ = true := by decide

/-- 540 Monate bis Ende 2021 (auch mit 60 Kindererziehungsmonaten): kein Bonus; 539: Bonus; Stichtag bis 2021: kein Bonus. -/
theorem gsvg_383_bonus :
    bonus383 ⟨2027, 1, 1⟩ 540 0 2027 540 60 = some 0 ∧ bonus383 ⟨2027, 1, 1⟩ 480 60 2027 540 60 = some 0 ∧
    bonus383 ⟨2027, 1, 1⟩ 479 100 2027 540 60 = some 7680 ∧ bonus383 ⟨2027, 1, 1⟩ 539 0 2027 539 60 = some 7680 ∧
    bonus383 ⟨2022, 1, 1⟩ 100 0 2027 540 60 = some 7680 ∧ bonus383 ⟨2021, 12, 31⟩ 100 0 2027 540 60 = some 0 ∧
    bonus383 ⟨2027, 1, 1⟩ 100 0 2028 540 60 = none := by decide +kernel

/-- Muster: eigene Pension mit Stichtag 1. Juni 2023 und Verminderung. -/
def muster406 : Pension782 := ⟨true, ⟨2023, 6, 1⟩, ja, nein, true⟩

theorem gsvg_406_alte_pension :
    abs9AufAltePension .weiblich ⟨1964, 1, 1⟩ muster406 = ja ∧
    abs9AufAltePension .weiblich ⟨1963, 12, 31⟩ muster406 = offen ∧
    abs9AufAltePension .maennlich ⟨1970, 1, 1⟩ muster406 = offen ∧
    abs9AufAltePension .weiblich ⟨1970, 1, 1⟩ { muster406 with stichtag := ⟨2023, 7, 1⟩ } = offen ∧
    abs9AufAltePension .weiblich ⟨1970, 1, 1⟩ { muster406 with verminderungFestgestellt := offen } = offen ∧
    abs9AufAltePension .weiblich ⟨1970, 1, 1⟩
      { muster406 with eigene := false, verminderungFestgestellt := nein, abgeleitetVonSolcher := ja } = ja := by
  decide +kernel

/-- Geringfügigkeitsgrenze 500 Euro als Beispielwert: der Deckel ist 102,50 Euro. -/
theorem gsvg_27g_jahre :
    uebernahme27g 2024 true true true 100000 50000 = some 10250 ∧ uebernahme27g 2025 true true true 5000 50000 = some 5000 ∧
    uebernahme27g 2026 true true true 100000 50000 = some 0 ∧ uebernahme27g 2023 true true true 100000 50000 = none ∧
    uebernahme27g 2025 false true true 100000 50000 = some 0 ∧ uebernahme27g 2025 true false true 100000 50000 = some 0 ∧
    uebernahme27g 2025 true true false 100000 50000 = some 0 ∧ uebernahme27g 2025 true true true 100 100 = some 21 := by decide

end AustrianLawLean.GSVG.UebergangSchluss
