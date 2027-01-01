import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WeinbauLaender.Gemeinsam

/-!
# Niederösterreich: Auspflanzen, Sonderanlagen und Rodung (NÖ Weinbaugesetz 2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Weinbaugesetz 2019 (Gesetzesnummer `20001272`): § 2 (`LNO40045409`), § 3 (`LNO40045410`),
§ 4 (`LNO40056246`, seit 1. September 2021), § 7 (`LNO40045414`), § 9 (`LNO40045416`), § 10 (`LNO40045417`), § 11 (`LNO40045418`), § 12 (`LNO40045419`),
§ 14 (`LNO40045427`, seit 1. Jänner 2022; davor `LNO40045421`), § 17 (`LNO40053962`), § 18 (`LNO40083453`). § 14 Abs 1 und Abs 3 bis 7
lauten in der früheren Fassung gleich; neu ist dort nur Abs 2.

Zitate (wörtlich):
* **§ 2 Z 4:** „eine mit Reben bepflanzte Fläche im Gesamtausmaß von weniger als 500 m², deren Weine oder Weinbauerzeugnisse
  ausschließlich zum Verbrauch im Haushalt der oder des Weinbautreibenden bestimmt sind (Selbstversorgung);“
* **§ 3 Abs 2:** „Nur Flächen innerhalb einer Weinbauflur dürfen als Weingartenflächen bepflanzt werden. Dies gilt nicht für
  Weingartenflächen geringfügigen Ausmaßes.“
* **§ 4 Abs 7 Satz 1:** „Eine Weinbauparzelle darf im Gesamtausmaß von weniger als 500 m² außerhalb der Weinbauflur ausgepflanzt sein,
  wenn zumindest ein Teil der betreffenden Weinbauparzelle innerhalb der Weinbauflur gelegen ist.“
* **§ 9 Abs 3:** „Mit der Errichtung der Anlage darf begonnen werden, - wenn die Behörde das Vorhaben nicht binnen sechs Wochen mit Bescheid
  untersagt oder - die Behörde formlos mitteilt, dass mit dem Vorhaben begonnen werden darf.“
* **§ 10 Abs 8:** „Bei negativem Versuchsergebnis sind die Pflanzungen innerhalb von zwei Monaten nach Abschluss des Versuches zu roden.“
* **§ 11 Abs 5:** „… unter Festsetzung einer vier Monate nicht übersteigenden Frist aufzutragen, …“
* **§ 14 Abs 2 Satz 2:** „Wer dieser Verpflichtung verspätet, und zwar nicht innerhalb von acht Wochen nach Ablauf des Tages, an dem der
  „Mehrfachantrag Flächen“ abzugeben ist, nachkommt, …“
* **§ 14 Abs 4 Z 2:** „aufgetragene Rodungen vor Ablauf eines Jahres nach dem in Abs. 1 genannten Zeitraum nicht oder nicht vollständig
  durchführt“
* **§ 14 Abs 7:** „Abs. 5 und 6 kommen im Fall höherer Gewalt nicht zur Anwendung, wobei Krankheit des Genehmigungsinhabers keinen Fall
  höherer Gewalt darstellt.“
* **§ 17 Abs 1:** „§ 3 Abs. 2 erster Satz ist nicht anwendbar auf Flächen, auf denen bis zum 27. Jänner 2015 eine Bepflanzung erfolgt ist,
  für die Dauer und im Ausmaß dieser Bepflanzung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit der Kundmachung Anfang 2020 (§ 18 Abs 1; das RIS führt die Fassung ab 8. Jänner 2020). Die Funktionen mit Datum
geben für frühere Ereignisse `none` oder `offen`. § 4 Abs 7 ist ab der Fassung vom 1. September 2021 gerechnet, § 14 Abs 2 gilt ab 1. Jänner 2022
(§ 18 Abs 2). § 8 Abs 1 (neu seit 1. Jänner 2026, § 18 Abs 5) ist nicht modelliert.

Frühjahr 2020: Die Unterbrechung von Fristen in Verfahren (22. März bis 30. April 2020) ist nicht gerechnet; die Funktionen mit Fristen
aus einer Anzeige geben für Anzeigen, deren sechs Wochen in diese Zeit reichen, `offen` (`beginnErlaubt`; die zurückgerechnete `anzeigeFruehGenug` nicht).

## Rechtsprechung

Abgefragt im RIS (‚WeinbauG NÖ 2019‘ und ‚WeinbauG NÖ 2002‘ bei Vwgh, Lvwg, Vfgh und Justiz, 31. 12. 2026). Zum Gesetz von 2019 gibt es
eine Entscheidung (LVwG-AV-545/001-2021, Rodungsauftrag nach § 11 Abs 5; sie entscheidet keine Lesart dieses Moduls). VwGH
Ra 2019/10/0124 betrifft § 4 Abs 1 NÖ Weinbaugesetz 2002 (Unionsrechtskonformität der Beschränkung auf Weinbaufluren), nicht eine der
Lesarten hier.

## Lesarten

* **Verweis in § 14 Abs 4 Z 2 und 3:** Dort steht „nach dem in Abs. 1 genannten Zeitraum“; Abs 1 nennt aber keinen Zeitraum. Das Modell
  liest ‚Z 1‘ (den Zeitraum von vier Monaten), vermutlich ein Redaktionsfehler.
* **Stufen der Rodungsstrafe (§ 14 Abs 4):** Innerhalb des ersten Jahres nach den vier Monaten erfüllt die Unterlassung Z 1 und, dem Wortlaut
  nach, auch Z 2. Das Modell gibt deshalb den Rahmen vom Mindestbetrag der Z 1 bis zum Höchstbetrag der Z 2; nach einem Jahr gilt Z 3.
* **Beginn der vier Monate:** Sie laufen ab dem Rodungsauftrag (`auftrag`); ob ab Zustellung oder ab Rechtskraft, ist eine Eingabe.
* **Fristende:** Bei Anzeigen und Meldungen (Verfahrensfristen) ist `offen`, wo AVG und Art 5 EuFrÜb verschieden ausgehen. Bei der
  Rodung ist offen, ob ein Wochenende das Ende überhaupt verschiebt.
* **Nachfrist des § 14 Abs 2 Satz 2:** Wer verspätet, aber innerhalb der acht Wochen meldet, wird nach Satz 2 nicht bestraft. Ob Satz 1
  daneben greift, ist nicht gesagt; das Modell gibt dafür `innerhalbNachfrist`.
* **Sechs Wochen vor Beginn (§ 9 Abs 1, § 10 Abs 3):** zurückberechnet; ob ein freier letzter Tag die Frist auf den Werktag davor
  zurückschiebt, ist offen.
* **Genehmigungen (§ 14 Abs 5 und 6):** „je nicht in Anspruch genommenem Hektar“ ist nur für ganze Hektar gerechnet.

## Spannungen

### Krankheit und nicht genutzte Pflanzgenehmigungen
**Art:** Unionsrecht

**Wortlaut:** § 14 Abs 7: „Abs. 5 und 6 kommen im Fall höherer Gewalt nicht zur Anwendung, wobei Krankheit des Genehmigungsinhabers keinen
Fall höherer Gewalt darstellt.“ (LNO40045427). Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 in der Fassung der Verordnung (EU) 2026/471
(CELEX 32026R0471) erlaubt der Behörde, auf begründeten Antrag bei höherer Gewalt nach Art 3 Abs 1 der Verordnung (EU) 2021/2116
(darunter länger andauernde Berufsunfähigkeit) von Sanktionen abzusehen, und schließt sie für viele Genehmigungen ganz aus.

**Modell:** `nichtInanspruchnahmeStrafbar` folgt dem Unionsrecht und gibt bei Krankheit `offen`.

**Annahme:** Kein Verzicht nach einer Verlängerung wegen höherer Gewalt in einem festgelegten Gebiet (`WeinbauLaender.Gemeinsam`, nicht
modelliert); auch dann entfiele die Sanktion.

**Gültigkeitsdauer:** Derselbe Art 62 Abs 3 neu bestimmt die Dauer selbst: Eine Genehmigung zur Neuauspflanzung gilt bis zum letzten Tag des
dritten, eine zur Wiederbepflanzung (ab 18. März 2026 erteilt oder an diesem Tag gültig) bis zum letzten Tag des achten Wirtschaftsjahres nach
dem Jahr der Erteilung. Soweit das Landesgesetz drei Jahre ab Erteilung nennt, ist das überholt; das Ende ist im Modell die Eingabe `ablauf`.

## Befunde

* **Krankheit ist keine höhere Gewalt (`krankheit_befreit_nicht`):** Für Genehmigungen, die vor dem 18. März 2026 endeten, befreit die
  eigene Krankheit nach § 14 Abs 7 nicht (ohne Prüfung von Günstigkeitsvergleich und Verjährung). Später ist wegen des Unionsrechts offen, ob die Behörde absieht.
* **Alte Weingärten außerhalb der Flur (`alte_bepflanzung_bleibt`):** Bepflanzung bis 27. Jänner 2015 bleibt für ihre Dauer und ihr Ausmaß
  vom Verbot des § 3 Abs 2 ausgenommen (§ 17 Abs 1).

## Nicht modelliert

* § 1 (Ziele), § 2 Z 1, 2 und 5 bis 7 (Begriffe), § 3 Abs 1, 3 bis 5 (Selbstversorgung ohne Vermarktung, Nachpflanzen, Rebsorten,
  Bewässerung), § 4 Abs 1 bis 6 (Lage und Änderung der Weinbaufluren), § 5 (Rieden), § 6 (Auspflanzungen nach agrarischen Operationen),
  § 7 Abs 2 und 4 (Verfahren).
* § 8 (Wiederbepflanzung): Fristen bis zum Ende des fünften Weinwirtschaftsjahres (Begriff aus dem Unionsrecht).
* § 9 Abs 1 Satz 2 (Stellungnahme der Kammer und der Agrarbehörde), Abs 2 und 4; § 10 Abs 1 (Versuchszwecke), Abs 2, Abs 3 Satz 2
  (Inhalt der Anzeige), Abs 4, 6 und 7.
* § 11 Abs 1 bis 4 und 6: Überwachung und Duldungspflichten; ihre Verletzung ist nach § 14 Abs 1 strafbar (1 000 bis 5 000 Euro).
* § 12 Abs 1, 2, 4 und 5 (Weinbaukataster), § 13 (Daten), § 15, § 16, § 17 Abs 2 bis 5 (Umwandlung alter Pflanzungsrechte bis 2020 bzw. 2022, erste
  Meldung), § 18.

@nicht-modelliert 20001272/p3@LNO40045410/abs1: Selbstversorgung, Verbot der Vermarktung
@nicht-modelliert 20001272/p3@LNO40045410/abs3: Nachpflanzen gestattet
@nicht-modelliert 20001272/p3@LNO40045410/abs4: klassifizierte Rebsorten und Verordnung
@nicht-modelliert 20001272/p3@LNO40045410/abs5: Bewässerung zulässig
@nicht-modelliert 20001272/p4@LNO40056246/abs1: Lage der Weinbaufluren im Weinbaugebiet
@nicht-modelliert 20001272/p4@LNO40056246/abs2: keine Neubestimmung von Weinbaufluren
@nicht-modelliert 20001272/p4@LNO40056246/abs3: Änderung bestehender Fluren durch Verordnung
@nicht-modelliert 20001272/p4@LNO40056246/abs4: Zuständigkeit bei mehreren Bezirken
@nicht-modelliert 20001272/p4@LNO40056246/abs5: Anhörungen vor einer Verordnung
@nicht-modelliert 20001272/p4@LNO40056246/abs6: entfallen
@nicht-modelliert 20001272/p7@LNO40045414/abs2: Übermittlung der Flächensumme binnen einer Woche
@nicht-modelliert 20001272/p7@LNO40045414/abs4: Erteilung der Genehmigung nach der Reihung
@nicht-modelliert 20001272/p9@LNO40045416/abs1/satz2: Stellungnahme der Kammer und der Agrarbehörde im Verfahren, ohne Folge für die Anzeigepflicht
@nicht-modelliert 20001272/p10@LNO40045417/abs3/satz2: Inhalt der Anzeige (Ort, Größe, Rebsorten, Zweck, Beginn); ob eine unvollständige Anzeige die sechs Wochen in Gang setzt, ist nicht geprüft
@nicht-modelliert 20001272/p9@LNO40045416/abs2: Untersagung wegen ungeeigneter Lage
@nicht-modelliert 20001272/p9@LNO40045416/abs4: Rodung bis Ende des laufenden Jahres außerhalb der Flur, nur als Tatbestand der Z 2 in § 14 Abs 3
@nicht-modelliert 20001272/p10@LNO40045417/abs1: Versuchszwecke und Lage in der Flur
@nicht-modelliert 20001272/p10@LNO40045417/abs2: Anstalten zeigen nicht an
@nicht-modelliert 20001272/p10@LNO40045417/abs4: Untersagungsgründe, Auflagen
@nicht-modelliert 20001272/p10@LNO40045417/abs6: Erntedaten, Aufbewahrung drei Jahre
@nicht-modelliert 20001272/p10@LNO40045417/abs7: Kontrolle durch Anstalten und Kammer
@nicht-modelliert 20001272/p11@LNO40045418/abs1: Überwachung durch die Bezirksverwaltungsbehörde
@nicht-modelliert 20001272/p11@LNO40045418/abs2: Beiziehung von Organen
@nicht-modelliert 20001272/p11@LNO40045418/abs3: Auskunfts- und Duldungspflichten (Strafbarkeit nach § 14 Abs 1)
@nicht-modelliert 20001272/p11@LNO40045418/abs4: Begleitung bei Begehungen
@nicht-modelliert 20001272/p11@LNO40045418/abs6: Fiktion der Bewirtschaftung gesetzwidriger Pflanzungen
@nicht-modelliert 20001272/p12@LNO40045419/abs1: Führung des Weinbaukatasters durch die Behörde
@nicht-modelliert 20001272/p12@LNO40045419/abs2: jährliche Meldung aller Parzellen mit dem Mehrfachantrag
@nicht-modelliert 20001272/p12@LNO40045419/abs4: Hilfe der Landwirtschaftskammer beim Melden
@nicht-modelliert 20001272/p12@LNO40045419/abs5: Bildung der Schläge
@nicht-modelliert 20001272/p17@LNO40053962/abs2: Umwandlung alter Pflanzungsrechte bis 2020 bzw. 2022 (abgelaufen)
@nicht-modelliert 20001272/p17@LNO40053962/abs3: keine Rodung bei erster Meldung unter Bedingungen bis 2020
@nicht-modelliert 20001272/p17@LNO40053962/abs4: Meldungsbogen bis zum Online-Formular
@nicht-modelliert 20001272/p17@LNO40053962/abs5: Formular für Neuauspflanzungen bis zum Online-Formular
@nicht-modelliert 20001272/p2@LNO40045409/t1: Einleitung der Begriffsbestimmungen
@nicht-modelliert 20001272/p2@LNO40045409/z1: Begriff Weinbaufluren, Festlegung durch Verordnung
@nicht-modelliert 20001272/p2@LNO40045409/z2: Begriff Weinbauriede
@nicht-modelliert 20001272/p2@LNO40045409/z5: Begriff Weinbautreibende
@nicht-modelliert 20001272/p2@LNO40045409/z6: Begriff Nachpflanzen
@nicht-modelliert 20001272/p2@LNO40045409/z7: Begriff Schlag
@nicht-modelliert 20001272/p18@LNO40083453/abs1: Inkrafttreten mit Ablauf des Tages der Kundmachung, in Geltungsbeginn
@nicht-modelliert 20001272/p18@LNO40083453/abs3: Auslaufen alter Meldebestimmungen zwei Monate nach Verfügbarkeit des Online-Formulars
@nicht-modelliert 20001272/p18@LNO40083453/abs4: Außerkrafttreten von Bestimmungen mit 31. August 2021
@nicht-modelliert 20001272/p18@LNO40083453/abs5: Inkrafttreten des neuen § 8 Abs 1 am 1. Jänner 2026, § 8 nicht modelliert
-/

-- Modultabelle: §§ 2, 3, 4, 7, 9, 10, 11, 14, 17 NÖ Weinbaugesetz 2019 (Auspflanzen in der Flur, Antragsfrist, Anzeigen, Rodungsstrafe, ungenutzte Genehmigung) | `krankheit_befreit_nicht`, `alte_bepflanzung_bleibt`

namespace AustrianLawLean.NOeWeinbauG.Weinbau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen und oder nicht ofBool)
open AustrianLawLean.WeinbauLaender

/-- Erster Tag der Fassung im RIS. -/
def inkrafttreten : Datum := ⟨2020, 1, 8⟩

/-- § 2 Z 3: Weingartenfläche (zum Inverkehrbringen bewirtschaftet oder mindestens 500 m²). @key 20001272/p2@LNO40045409/z3 -/
def weingartenflaeche (f : Flaeche) : Bool := istWeingartenflaeche f

/-- § 2 Z 4: Weingartenfläche geringfügigen Ausmaßes. @key 20001272/p2@LNO40045409/z4 -/
def geringfuegig (f : Flaeche) : Bool := istGeringfuegig f

/-- Tatsachen zu einer Bepflanzung (§§ 3, 4 und 17). Alle Felder sind Pflichtangaben. -/
structure Bepflanzung where
  /-- Die Fläche. -/
  flaeche : Flaeche
  /-- Liegt die Fläche innerhalb einer Weinbauflur? -/
  inDerFlur : Bool
  /-- § 4 Abs 7: Die Parzelle liegt zumindest zum Teil in der Flur; Ausmaß der außerhalb bepflanzten Teile in m² (`none`: kein Teil in
  der Flur). -/
  ausserhalbM2DerParzelle : Option Nat
  /-- § 17 Abs 1: Bepflanzt bis 27. Jänner 2015, und die Nutzung hält sich an Dauer und Ausmaß jener Bepflanzung. -/
  altbepflanzungImUmfang : Bool
  /-- § 9 Abs 1 Satz 1: Vorstufen- oder Basisanlage; sie darf auch außerhalb der Weinbaufluren errichtet werden (Anzeige und Genehmigung
  bleiben nötig). -/
  vorstufenOderBasisanlage : Bool

/-- § 3 Abs 2, § 4 Abs 7, § 9 Abs 1, § 17 Abs 1: Steht die Beschränkung auf Weinbaufluren der Bepflanzung am Tag `t` nicht entgegen? `ja`: sie steht
nicht entgegen (andere Regeln, etwa Genehmigung und Rebsorte, bleiben). `none` vor Inkrafttreten. Die Ausnahme des § 4 Abs 7 ist ab
1. September 2021 gerechnet; davor `offen`. @key 20001272/p3@LNO40045410/abs2 @key 20001272/p4@LNO40056246/abs7
@key 20001272/p17@LNO40053962/abs1 -/
def flurStehtNichtEntgegen (b : Bepflanzung) (t : Datum) : Option Wertung :=
  if Datum.lt t inkrafttreten then none
  else if b.inDerFlur || geringfuegig b.flaeche || !weingartenflaeche b.flaeche || b.altbepflanzungImUmfang ||
      b.vorstufenOderBasisanlage then some ja
  else match b.ausserhalbM2DerParzelle with
    | none => some nein
    | some m =>
      if !decide (m < 500) then some nein
      else if Datum.lt t ⟨2021, 9, 1⟩ then some offen
      else some ja

/-- § 7 Abs 1: Wird der Antrag auf Neuauspflanzung am Tag `t` des Jahres `jahr` in der Zeit von 15. Jänner bis 15. Februar gestellt?
`none` vor 2020. @key 20001272/p7@LNO40045414/abs1 -/
def antragZeit (jahr : Nat) (t : Datum) : Option Wertung :=
  if jahr < 2020 then none else some (fensterAntrag jahr t)

/-- § 7 Abs 3: Gilt das Prioritätskriterium (Gesamtfläche der Anträge über 1 % der bepflanzten Fläche)? @key 20001272/p7@LNO40045414/abs3 -/
def prioritaetsKriteriumGilt (antragM2 bepflanztM2 : Nat) : Bool := ueberEinProzent antragM2 bepflanztM2

/-- Reichen die sechs Wochen ab `anzeige` in die Zeit der Unterbrechung im Frühjahr 2020? -/
def beruehrtFruehjahr2020 (anzeige : Datum) : Bool :=
  Datum.le anzeige ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (anzeige.plusTage 42)

/-- § 9 Abs 1 Satz 1 (Vorstufen- und Basisanlagen) und § 10 Abs 3 Satz 1 (Versuchspflanzungen): Wurde mindestens sechs Wochen vor dem
Beginn angezeigt? Die Frist rechnet zurück: Fällt ihr letzter Tag auf einen freien Tag, ist zwischen ihm und dem vorangehenden Werktag
`offen`. `none` bei Anzeige vor dem Inkrafttreten. @key 20001272/p9@LNO40045416/abs1/satz1
@key 20001272/p10@LNO40045417/abs3/satz1 -/
def anzeigeFruehGenug (anzeige beginn : Datum) : Option Wertung :=
  if Datum.lt anzeige inkrafttreten then none
  else if Datum.lt beginn anzeige then some nein
  else some ((Fristende.Fristfunktion.rueckwaertsBehoerde.ende Fristende.argKalender (beginn.toTag - 42)).rechtzeitig anzeige.toTag)

/-- § 9 Abs 1 Satz 3 und Abs 3, § 10 Abs 3 Satz 3 und Abs 5: Darf am Tag `t` begonnen werden? Dafür braucht es beides: eine Genehmigung
für Neuauspflanzung oder Wiederbepflanzung (`genehmigung`) und entweder die formlose Zustimmung der Behörde (`zugestimmt`) oder den Ablauf
der sechs Wochen ohne untersagenden Bescheid. `untersagtBinnenSechsWochen`: ein untersagender Bescheid binnen der sechs Wochen. `none` bei
Anzeige vor dem Inkrafttreten. @key 20001272/p9@LNO40045416/abs1/satz3 @key 20001272/p9@LNO40045416/abs3
@key 20001272/p10@LNO40045417/abs3/satz3 @key 20001272/p10@LNO40045417/abs5 -/
def beginnErlaubt (anzeige t : Datum) (genehmigung : Wertung) (zugestimmt untersagtBinnenSechsWochen : Bool) : Option Wertung :=
  if Datum.lt anzeige inkrafttreten then none
  else some (und genehmigung
    (if untersagtBinnenSechsWochen then nein
    else if zugestimmt then ja
    else if beruehrtFruehjahr2020 anzeige then offen
    else nicht (Fristende.rechtzeitigAvgOderArt5 (anzeige.plusTage 42) t)))

/-- § 10 Abs 8: Ist die Rodung versäumt? Nur bei negativem Versuchsergebnis (`negativ`), zwei Monate nach Abschluss des Versuches.
`gerodetBinnenFrist`: innerhalb dieser zwei Monate vollständig gerodet; eine spätere Rodung heilt nicht (§ 14 Abs 3 Z 3: „nicht rechtzeitig“).
`none` bei Abschluss vor dem Inkrafttreten. @key 20001272/p10@LNO40045417/abs8 -/
def versuchsRodungVersaeumt (abschluss t : Datum) (negativ : Wertung) (gerodetBinnenFrist : Bool) : Option Wertung :=
  if Datum.lt abschluss inkrafttreten then none
  else some (und (und negativ (ofBool (!gerodetBinnenFrist)))
    (nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (abschluss.plusMonate 2) t)))

/-- § 11 Abs 5: Die im Auftrag gesetzte Frist darf vier Monate nicht übersteigen. @key 20001272/p11@LNO40045418/abs5 -/
def auftragsFristZulaessig (auftrag fristEnde : Datum) : Bool :=
  Datum.le fristEnde (auftrag.plusMonate 4)

/-- § 14 Abs 1: Strafrahmen in Euro für die Verletzung der Pflichten nach § 11 Abs 3 und 4. @key 20001272/p14@LNO40045427/abs1 -/
def strafeDuldungEuro : Nat × Nat := (1000, 5000)

/-- Ergebnis zur Meldung nach § 12 Abs 3 (§ 14 Abs 2). -/
inductive Meldung where
  /-- Innerhalb der acht Wochen nach Ablauf des Abgabetags: nach Satz 2 keine Strafe. -/
  | innerhalbNachfrist
  /-- Nach den acht Wochen: Geldstrafe bis 500 Euro, im Wiederholungsfall bis 5 000 Euro. -/
  | verspaetet (bisEuro : Nat)
  /-- Offen, ob die acht Wochen gewahrt sind. -/
  | offenObInNachfrist
deriving DecidableEq

/-- § 14 Abs 2 Satz 2: Eine Meldung am Tag `gemeldet`, wenn der Mehrfachantrag bis `abgabetag` abzugeben war. `none` für Abgabetage vor
dem 1. Jänner 2022 (§ 18 Abs 2). Die unvollständige oder unrichtige Meldung (Satz 1, 1 000 bis 5 000 Euro) ist nicht Teil dieser
Funktion. @key 20001272/p12@LNO40045419/abs3 @key 20001272/p14@LNO40045427/abs2 @key 20001272/p18@LNO40083453/abs2 -/
def meldungVerspaetet (abgabetag gemeldet : Datum) (wiederholung : Bool) : Option Meldung :=
  if Datum.lt abgabetag ⟨2022, 1, 1⟩ then none
  else some (match Fristende.rechtzeitigAvgOderArt5 (abgabetag.plusTage 56) gemeldet with
    | ja => .innerhalbNachfrist
    | offen => .offenObInNachfrist
    | nein => .verspaetet (if wiederholung then 5000 else 500))

/-- § 14 Abs 3: Strafrahmen in Cent je Fläche (0,15 bis 0,60 Euro je m²) für gesetzwidrige Pflanzungen und die dort genannten
Unterlassungen. @key 20001272/p14@LNO40045427/abs3 -/
def strafrahmenPflanzungCent (flaecheM2 : Nat) : Nat × Nat := (15 * flaecheM2, 60 * flaecheM2)

/-- § 14 Abs 4: Rahmen in Cent je Quadratmeter für die unterlassene aufgetragene Rodung am Tag `t`. `some (0, 0)`: noch keine Strafe nach
Abs 4 (die vier Monate ab `auftrag` laufen). Im ersten Jahr nach den vier Monaten vom Mindestbetrag der Z 1 bis zum Höchstbetrag der Z 2,
danach Z 3. An den Tagen, an denen offen ist, ob die Frist schon abgelaufen ist, gibt die Funktion `none`, ebenso für Aufträge vor dem
Inkrafttreten. @key 20001272/p14@LNO40045427/abs4 -/
def rodungsRahmenCent (auftrag t : Datum) : Option (Nat × Nat) :=
  if Datum.lt auftrag inkrafttreten then none
  else match Fristende.rechtzeitigMitOderOhneVerschiebung (auftrag.plusMonate 4) t,
      Fristende.rechtzeitigMitOderOhneVerschiebung ((auftrag.plusMonate 4).plusJahre 1) t with
    | ja, _ => some (0, 0)
    | offen, _ => none
    | nein, ja => some (60, 150)
    | nein, offen => none
    | nein, nein => some (200, 250)

/-- Warum eine Genehmigung nicht genutzt wurde (§ 14 Abs 5 bis 7). -/
inductive Hindernis where
  /-- Kein Hindernis behauptet. -/
  | keines
  /-- Krankheit des Genehmigungsinhabers. -/
  | krankheitDesInhabers
  /-- Anderes Ereignis; ob es höhere Gewalt ist, ist eine Wertung. -/
  | anderes (hoehereGewalt : Wertung)

/-- § 14 Abs 5 bis 7: Ist die Nichtnutzung einer Genehmigung eine Verwaltungsübertretung? `befristungAbgelaufen`: die Gültigkeitsdauer
(bis `ablauf`) ist vorbei. Das Unionsrecht schließt die Sanktion in den Fällen von `unionsrechtOhneSanktion` aus (Verordnung (EU)
2026/471). Bei Krankheit: nach § 14 Abs 7 keine höhere Gewalt; für Genehmigungen, die nicht vor dem 18. März 2026 endeten, kann die
Behörde auf Antrag wegen länger andauernder Berufsunfähigkeit von der Sanktion absehen (Art 62 Abs 3 mit Art 3 Abs 1 der Verordnung
(EU) 2021/2116), daher `offen`. Annahme: Günstigkeitsvergleich (§ 1 Abs 2 VStG) und Verfolgungsverjährung (§ 31 VStG) sind nicht geprüft;
`ablauf` ist das Ende der Gültigkeit nach Unionsrecht (Spannungen). @key 20001272/p14@LNO40045427/abs5 @key 20001272/p14@LNO40045427/abs6
@key 20001272/p14@LNO40045427/abs7 -/
def nichtInanspruchnahmeStrafbar (art : Genehmigungsart) (erteilt ablauf : Datum) (mitgeteilt : Option Datum)
    (befristungAbgelaufen : Bool) (genehmigtM2 inAnspruchM2 : Nat) (h : Hindernis) : Wertung :=
  und (ofBool (befristungAbgelaufen && unterAchtzig genehmigtM2 inAnspruchM2 &&
      !unionsrechtOhneSanktion art erteilt ablauf mitgeteilt))
    (match h with
      | .keines => ja
      | .krankheitDesInhabers => if Datum.le unionsAenderungAb ablauf then offen else ja
      | .anderes w => nicht w)

/-- § 14 Abs 5 und 6: Höchstbetrag in Euro je ganzem ungenutztem Hektar. @key 20001272/p14@LNO40045427/abs5 -/
def hoechststrafeJeHektarEuro : Genehmigungsart → Nat
  | .neuauspflanzung => 500
  | .wiederbepflanzung => 250
  | .umgewandelt => 250

/-! ## Beispiele -/

/-- Ein 2 000 m² großer Weingarten außerhalb der Flur, ohne Teil in der Flur, ohne alte Bepflanzung. -/
def musterBepflanzung : Bepflanzung :=
  { flaeche := ⟨2000, true, false⟩, inDerFlur := false, ausserhalbM2DerParzelle := none, altbepflanzungImUmfang := false,
    vorstufenOderBasisanlage := false }

example : weingartenflaeche ⟨500, false, true⟩ = true := rfl
example : geringfuegig ⟨499, false, true⟩ = true := rfl
example : flurStehtNichtEntgegen musterBepflanzung ⟨2027, 1, 1⟩ = some nein := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with inDerFlur := true } ⟨2027, 1, 1⟩ = some ja := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with flaeche := ⟨499, false, true⟩ } ⟨2027, 1, 1⟩ = some ja := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with ausserhalbM2DerParzelle := some 499 } ⟨2027, 1, 1⟩ = some ja := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with ausserhalbM2DerParzelle := some 500 } ⟨2027, 1, 1⟩ = some nein := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with ausserhalbM2DerParzelle := some 499 } ⟨2021, 8, 31⟩ = some offen := rfl
example : flurStehtNichtEntgegen musterBepflanzung ⟨2020, 1, 7⟩ = none := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with vorstufenOderBasisanlage := true } ⟨2027, 1, 1⟩ = some ja := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with flaeche := ⟨499, false, false⟩ } ⟨2027, 1, 1⟩ = some ja := rfl
example : flurStehtNichtEntgegen { musterBepflanzung with flaeche := ⟨500, false, false⟩ } ⟨2027, 1, 1⟩ = some nein := rfl
example : antragZeit 2027 ⟨2027, 2, 15⟩ = some ja := rfl
example : antragZeit 2027 ⟨2027, 2, 16⟩ = some nein := rfl
example : antragZeit 2019 ⟨2019, 2, 1⟩ = none := rfl
example : prioritaetsKriteriumGilt 100 10000 = false := rfl
example : prioritaetsKriteriumGilt 101 10000 = true := rfl
example : anzeigeFruehGenug ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some ja := by decide +kernel
example : anzeigeFruehGenug ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = some nein := by decide +kernel
example : anzeigeFruehGenug ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = some nein := rfl
/-- Sechs Wochen vor dem 11. April 2027 ist Sonntag, 28. Februar: Eine Anzeige am Samstag, 27. Februar, ist offen. -/
example : anzeigeFruehGenug ⟨2027, 2, 27⟩ ⟨2027, 4, 11⟩ = some offen := by decide +kernel
example : anzeigeFruehGenug ⟨2019, 12, 1⟩ ⟨2020, 4, 11⟩ = none := rfl
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ ja false false = some nein := by decide +kernel
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ ja false false = some ja := by decide +kernel
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ja true false = some ja := rfl
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ja true true = some nein := rfl
example : beginnErlaubt ⟨2020, 3, 1⟩ ⟨2020, 6, 1⟩ ja false false = some offen := by decide +kernel
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ nein true false = some nein := by decide +kernel
example : beginnErlaubt ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ offen true false = some offen := by decide +kernel
/-- Anzeige am Dienstag, 2. März: Die sechs Wochen enden am Dienstag, 13. April. -/
example : beginnErlaubt ⟨2027, 3, 2⟩ ⟨2027, 4, 13⟩ ja false false = some nein := by decide +kernel
/-- Eine Anzeige am ersten Tag der Geltung zählt. -/
example : beginnErlaubt ⟨2020, 1, 8⟩ ⟨2020, 3, 1⟩ ja false false = some ja := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ ja false = some ja := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ ja false = some nein := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ ja true = some nein := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ nein false = some nein := by decide +kernel
example : auftragsFristZulaessig ⟨2027, 1, 12⟩ ⟨2027, 5, 12⟩ = true := rfl
example : auftragsFristZulaessig ⟨2027, 1, 12⟩ ⟨2027, 5, 13⟩ = false := rfl
example : strafeDuldungEuro = (1000, 5000) := rfl
example : meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 12⟩ false = some .innerhalbNachfrist := by decide +kernel
example : meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 13⟩ false = some (.verspaetet 500) := by decide +kernel
example : meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 13⟩ true = some (.verspaetet 5000) := by decide +kernel
example : meldungVerspaetet ⟨2021, 5, 17⟩ ⟨2021, 7, 30⟩ false = none := rfl
example : strafrahmenPflanzungCent 100 = (1500, 6000) := rfl
/-- Auftrag am 12. Jänner 2027: Die vier Monate enden am Mittwoch, 12. Mai 2027. -/
example : rodungsRahmenCent ⟨2027, 1, 12⟩ ⟨2027, 5, 12⟩ = some (0, 0) := by decide +kernel
example : rodungsRahmenCent ⟨2027, 1, 12⟩ ⟨2027, 5, 13⟩ = some (60, 150) := by decide +kernel
/-- Das Jahr danach endet am Freitag, 12. Mai 2028. -/
example : rodungsRahmenCent ⟨2027, 1, 12⟩ ⟨2028, 5, 12⟩ = some (60, 150) := by decide +kernel
example : rodungsRahmenCent ⟨2027, 1, 12⟩ ⟨2028, 5, 13⟩ = some (200, 250) := by decide +kernel
/-- Auftrag am 10. März 2027: Die vier Monate enden am Samstag, 10. Juli; am Sonntag ist offen, ob sie vorbei sind. -/
example : rodungsRahmenCent ⟨2027, 3, 10⟩ ⟨2027, 7, 11⟩ = none := by decide +kernel
example : rodungsRahmenCent ⟨2019, 3, 10⟩ ⟨2027, 7, 11⟩ = none := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 7999 .keines = ja := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 8000 .keines = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none false 10000 0 .keines = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 0 (.anderes ja) = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 0 (.anderes offen) = offen := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2022, 3, 1⟩ ⟨2025, 7, 31⟩ none true 10000 0 .krankheitDesInhabers = ja := rfl
example : nichtInanspruchnahmeStrafbar .wiederbepflanzung ⟨2023, 5, 1⟩ ⟨2026, 7, 31⟩ none true 10000 0 .keines = nein := rfl
example : hoechststrafeJeHektarEuro .neuauspflanzung = 500 := rfl
example : hoechststrafeJeHektarEuro .wiederbepflanzung = 250 := rfl

/-! ## Befunde -/

/-- § 14 Abs 7: Für Genehmigungen, die vor dem 18. März 2026 endeten, befreit die Krankheit des Inhabers nicht, anders als höhere
Gewalt. -/
theorem krankheit_befreit_nicht (art : Genehmigungsart) (e abl : Datum) (m : Option Datum) (a : Bool) (g i : Nat)
    (h : Datum.le unionsAenderungAb abl = false) :
    nichtInanspruchnahmeStrafbar art e abl m a g i .krankheitDesInhabers =
        nichtInanspruchnahmeStrafbar art e abl m a g i .keines ∧
      nichtInanspruchnahmeStrafbar art e abl m a g i (.anderes ja) = nein := by
  constructor
  · simp [nichtInanspruchnahmeStrafbar, h]
  · unfold nichtInanspruchnahmeStrafbar
    cases a && unterAchtzig g i && !unionsrechtOhneSanktion art e abl m <;> rfl

example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2022, 3, 1⟩ ⟨2025, 7, 31⟩ none true 10000 0 (.anderes ja) = nein :=
  (krankheit_befreit_nicht _ _ _ _ _ _ _ rfl).2

/-- § 17 Abs 1: Eine bis 27. Jänner 2015 erfolgte Bepflanzung im alten Umfang steht auch außerhalb der Flur nicht entgegen. -/
theorem alte_bepflanzung_bleibt (b : Bepflanzung) (t : Datum) (ht : Datum.lt t inkrafttreten = false)
    (h : b.altbepflanzungImUmfang = true) : flurStehtNichtEntgegen b t = some ja := by
  unfold flurStehtNichtEntgegen
  simp [ht, h]

example : flurStehtNichtEntgegen { musterBepflanzung with altbepflanzungImUmfang := true } ⟨2027, 1, 1⟩ = some ja :=
  alte_bepflanzung_bleibt _ _ rfl rfl

end AustrianLawLean.NOeWeinbauG.Weinbau
