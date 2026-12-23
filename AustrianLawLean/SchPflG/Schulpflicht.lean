import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Allgemeine Schulpflicht: Beginn, Dauer, Fernbleiben, häuslicher Unterricht, Strafen (SchPflG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Schulpflichtgesetz 1985 (Gesetzesnummer
10009576): § 1 (`NOR12121399`), § 2 (`NOR40197105`), § 3 (`NOR12121401`), § 5 (`NOR40212186`), § 9
(`NOR40197109`), § 11 (`NOR40252108`), § 24 (`NOR40273740`, ab 1. September 2026; die Fassung davor ist
`NOR40264651`), § 25 (`NOR40203802`).

Zitate:
* **§ 1 Abs 1 SchPflG:** „Für alle Kinder, die sich in Österreich dauernd aufhalten, besteht allgemeine
  Schulpflicht nach Maßgabe dieses Abschnittes.“
* **§ 2 Abs 1 SchPflG:** „Die allgemeine Schulpflicht beginnt mit dem auf die Vollendung des sechsten
  Lebensjahres folgenden 1. September.“
* **§ 2 Abs 2 Satz 1 SchPflG:** „Wenn die Geburt des Kindes vor dem gemäß dem Mutter-Kind-Pass als Tag
  der Geburt festgestellten Tag erfolgte, dann tritt für die Bestimmung des Beginns der allgemeinen
  Schulpflicht auf Wunsch der Erziehungsberechtigten dieser Tag an die Stelle des Tages der Geburt.“
* **§ 3 SchPflG:** „Die allgemeine Schulpflicht dauert neun Schuljahre.“
* **§ 5 Abs 1 SchPflG:** „Die allgemeine Schulpflicht ist durch den Besuch von allgemein bildenden
  Pflichtschulen sowie von mittleren oder höheren Schulen (einschließlich der land- und
  forstwirtschaftlichen Fachschulen und der höheren land- und forstwirtschaftlichen Lehranstalten) zu
  erfüllen.“
* **§ 9 Abs 2 SchPflG:** „Ein Fernbleiben von der Schule ist während der Schulzeit nur im Falle
  gerechtfertigter Verhinderung des Schülers zulässig.“
* **§ 9 Abs 3 SchPflG:** „Als Rechtfertigungsgründe für die Verhinderung gelten insbesondere: 1.
  Erkrankung des Schülers, 2. mit der Gefahr der Übertragung verbundene Erkrankungen von Hausangehörigen
  des Schülers, 3. Erkrankung der Eltern oder anderer Angehöriger, wenn sie der Hilfe des Schülers
  bedürfen, 4. außergewöhnliche Ereignisse im Leben des Schülers, in der Familie oder im Hauswesen des
  Schülers, 5. Ungangbarkeit des Schulweges oder schlechte Witterung, wenn die Gesundheit des Schülers
  dadurch gefährdet ist.“
* **§ 9 Abs 4 SchPflG:** „Die Verwendung von Schülern zu häuslichen, landwirtschaftlichen, gewerblichen
  oder sonstigen Arbeiten sowie die Mitnahme von Schülern auf die Wanderschaft durch Personen, die eine
  Wanderbeschäftigung ausüben, ist nicht als Rechtfertigungsgrund für eine Verhinderung anzusehen.“
* **§ 9 Abs 6 SchPflG:** „Im übrigen kann die Erlaubnis zum Fernbleiben aus begründetem Anlaß für
  einzelne Stunden bis zu einem Tag der Klassenlehrer (Klassenvorstand) und für mehrere Tage bis zu einer
  Woche der Schulleiter erteilen. Die Entscheidung des Klassenlehrers (Klassenvorstandes) bzw. des
  Schulleiters ist durch Widerspruch nicht anfechtbar. Für die Erlaubnis zu längerem Fernbleiben ist die
  zuständige Schulbehörde, für die allgemeinbildenden Praxisschulen gemäß § 33a Abs. 1 des
  Schulorganisationsgesetzes, BGBl. Nr. 242/1962, in der jeweils geltenden Fassung, jedoch die
  Bildungsdirektion zuständig.“
* **§ 11 Abs 2 SchPflG:** „Die allgemeine Schulpflicht kann ferner durch die Teilnahme an häuslichem
  Unterricht erfüllt werden, sofern der Unterricht jenem an einer im § 5 genannten Schule – ausgenommen
  die Polytechnische Schule – mindestens gleichwertig ist.“
* **§ 11 Abs 2a Satz 1 SchPflG:** „Die Abs. 1 und 2 gelten nicht für Schülerinnen und Schüler, die eine
  Deutschförderklasse gemäß § 8h Abs. 2 oder einen Deutschförderkurs gemäß § 8h Abs. 3 des
  Schulorganisationsgesetzes zu besuchen haben.“
* **§ 11 Abs 3 Satz 1 und 2 Z 1 SchPflG:** „Die Eltern oder sonstigen Erziehungsberechtigten haben die
  Teilnahme ihres Kindes an einem im Abs. 1 oder 2 genannten Unterricht der Bildungsdirektion
  anzuzeigen. Die Anzeige hat 1. jeweils bis eine Woche nach dem Ende des vorhergehenden
  Unterrichtsjahres zu erfolgen […]“
* **§ 11 Abs 4 SchPflG** (Auszug): „Der zureichende Erfolg eines im Abs. 1 oder 2 genannten Unterrichtes
  ist jährlich zwischen dem 1. Juni und dem Ende des Unterrichtsjahres durch eine Prüfung an einer in § 5
  genannten entsprechenden Schule nachzuweisen […] Bei Teilnahme am häuslichen Unterricht gemäß Abs. 2
  hat ein Reflexionsgespräch über den Leistungsstand bis spätestens zwei Wochen nach Ende der
  Semesterferien stattzufinden […]“
* **§ 11 Abs 6 SchPflG:** „Die Bildungsdirektion hat die Teilnahme an einem solchen Unterricht zu
  untersagen und anzuordnen, dass das Kind seine Schulpflicht im Sinne des § 5 zu erfüllen hat, wenn 1.
  mit überwiegender Wahrscheinlichkeit anzunehmen ist, dass die im Abs. 1 oder 2 geforderte
  Gleichwertigkeit des Unterrichtes nicht gegeben ist, oder 2. gemäß Abs. 2a eine öffentliche Schule
  oder eine mit dem Öffentlichkeitsrecht ausgestattete Schule mit gesetzlich geregelter
  Schulartbezeichnung zu besuchen ist, oder 3. das Reflexionsgespräch gemäß Abs. 4 nicht durchgeführt
  wurde, oder 4. eine Prüfung aufgrund der Bestimmung gemäß § 42 Abs. 6 letzter Satz des
  Schulunterrichtsgesetzes vor dem Ende des Unterrichtsjahres, für welche der häusliche Unterricht
  angezeigt wurde, nicht möglich ist, oder 5. Umstände hervortreten, aufgrund welcher mit überwiegender
  Wahrscheinlichkeit anzunehmen ist, dass die Teilnahme am häuslichen Unterricht gemäß Abs. 2 dem Besuch
  einer öffentlichen Schule nicht mindestens gleichwertig ist, oder 6. der Nachweis des zureichenden
  Erfolges vor dem Ende des Unterrichtsjahres nicht erbracht wurde.“
* **§ 24 Abs 1 Satz 1 und 2 SchPflG:** „Die Eltern oder sonstigen Erziehungsberechtigten sind verpflichtet,
  für die Erfüllung der Schulpflicht, insbesondere für den regelmäßigen Schulbesuch und die Einhaltung
  der Schulordnung durch den Schüler bzw. in den Fällen der §§ 11, 13 und 22 Abs. 4 für die Ablegung der
  dort vorgesehenen Prüfungen zu sorgen. Minderjährige Schulpflichtige treten, sofern sie das 14.
  Lebensjahr vollendet haben, hinsichtlich dieser Pflichten neben die Eltern oder sonstigen
  Erziehungsberechtigten.“
* **§ 24 Abs 4 SchPflG** (ab 1. September 2026): „Die Nichterfüllung der in den Abs. 1 bis 3 angeführten
  Pflichten stellt eine Verwaltungsübertretung dar, die nach Setzung geeigneter Maßnahmen gemäß § 25
  Abs. 2 und je nach Schwere der Pflichtverletzung, jedenfalls aber bei ungerechtfertigtem Fernbleiben
  der Schülerin oder des Schülers vom Unterricht an jeweils mehr als drei aufeinander- oder nicht
  aufeinanderfolgenden Schultagen der neunjährigen allgemeinen Schulpflicht, bei der
  Bezirksverwaltungsbehörde zur Anzeige zu bringen ist und von dieser jeweils mit einer Geldstrafe von
  150 € bis zu 800 €, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen zu
  bestrafen ist.“ Bis 31. August 2026 lautete der Strafrahmen „110 € bis zu 440 €“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 2 keine Entscheidung zum Geburtstag am 1. September (Abfrage 5. Dezember 2026 mit `"Schulpflichtgesetz §2"`:
null Treffer, weil das RIS die Norm als `SchPflG 1985 §2` führt; mit diesem Filter am 7. Dezember 2026 zehn
VwGH-Rechtssätze, darunter 2008/10/0332, 2001/10/0232 (§ 2 iVm § 7, vorzeitige Aufnahme) und 99/09/0174 (§ 2 mit „auf die Vollendung des
sechsten Lebensjahres folgenden 1. September“ nur wiedergegeben), keiner zum 1. September als Geburtstag; VfGH-Abfrage nicht wiederholt). Zur Vollendung eines Lebensjahres VwGH 95/08/0240 (Rechtssatz, `ECLI:AT:VWGH:1996:1995080240.X02`):
das Lebensjahr ist ‚mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet‘; siehe
`Grundlagen/Lebensalter.lean`. Zum 1. September als Geburtstag gibt es eine Veröffentlichung des
Amtsportals oesterreich.gv.at (Verwaltungsauskunft, **keine Rechtsnorm**, bindet weder Gericht noch
Behörde): ‚Ein Lebensjahr ist mit Ablauf des dem Geburtstag vorangehenden Tages vollendet. Daher beginnt
für ein am 1. September geborenes Kind die Schulpflicht mit seinem 6. Geburtstag.‘ Sie stimmt mit
Annahme 2 überein. Der VwGH sagt zu § 2 Abs 1 (VwGH 2008/10/0332, 29. 1. 2009, Rechtssatz
`ECLI:AT:VWGH:2009:2008100332.X02`; der Sachverhalt betrifft ein am 3. November 2002 geborenes Kind, also
nicht den 1. September): „Die allgemeine Schulpflicht beginnt gemäß § 2 Schulpflichtgesetz ab dem der Vollendung
des sechsten Lebensjahres folgenden 1. September. Ein Kind, welches das sechste Lebensjahr erst nach dem 1.
September vollendet, ist im betreffenden Schuljahr daher nicht schulpflichtig.“ Das schließt ein Kind aus, das
das Lebensjahr nach dem 1. September vollendet; wann ein am 1. September geborenes Kind (Vollendung mit Ablauf des
31. August, VwGH 95/08/0240) beginnt, sagt es nicht; es widerspricht Annahme 2 nicht. Eine Entscheidung zu
genau diesem Geburtstag, ein Erlass oder Materialien dazu wurden nicht gefunden (Issue 80, teilweise).
Abgefragt (Issue #80, Stand 9. 12. 2026): Volltextsuche der RIS-OGD-API mit „Schulpflicht 1. September Geburtstag
sechsten Lebensjahr“ und „Schulpflichtgesetz Vollendung sechstes Lebensjahr 1. September“ in Vwgh, Vfgh, Lvwg und Bvwg:
keine Entscheidung zu § 2 Abs 1 (einziger Lvwg-Treffer LVwG Tirol LVwG-2024/32/0517-6 betrifft § 24 Abs 4; die Bvwg-Treffer
nach den Geschäftszahlen Fremdenrecht, nicht gelesen). Erläuterungen zur 15a-Vereinbarung Elementarpädagogik (RIS-Gesetzesnummer 20012012) und
Landtagsmaterialien zu § 19a NÖ KG waren damals nicht erreichbar. Seit 23. 12. 2026 gelesen: ErläutRV 1494 BlgNR XXVII. GP zu
Art. 5 der Vereinbarung und der Motivenbericht Ltg.-298/K-4-2009; sie nennen als Zweck das letzte Jahr vor der
Schulpflicht, legen § 2 SchPflG aber nicht aus (`NOeKGG/Anschluss.lean`, Abschnitt Materialien).

Zu § 24 Abs 4 (Issue #94, teilweise): Fassungsgeschichte nach RIS: Bis 31. August 2018 war die Verletzung der Pflicht zum
regelmäßigen Schulbesuch nach § 24 Abs 4 (NOR40163134) „erst nach erfolgloser Durchführung der Maßnahmen gemäß § 25 Abs. 2 bis 6“
eine Verwaltungsübertretung (Fünf-Stufen-Plan). Seit 1. September
2018 (BGBl. I Nr. 35/2018, § 30 Abs 23 Z 3 SchPflG; § 24 NOR40203801, § 25 NOR40203802) steht „jedenfalls aber“ im Text. Die
Regierungsvorlage (107 BlgNR XXVI. GP, Erläuterungen zu Art. 4 Z 8 und 9) hatte noch keinen Verweis auf § 25 Abs 2 und sagte:
„eine klare Grenze, ab der eine Schulpflichtverletzung jedenfalls zur Anzeige zu bringen ist“. Den Verweis „nach Setzung
geeigneter Maßnahmen gemäß § 25 Abs. 2“ fügte erst der Abänderungsantrag AA-17 XXVI. GP (Taschner, Mölzer) ein, mit der
Begründung (parlament.gv.at/dokument/XXVI/AA/17/imfname_695104.pdf): „die große Bedeutung, die dem Einsatz sinnvoller
pädagogischer Maßnahmen zur Vermeidung von Schulpflichtverletzungen zukommt, bevor eine Anzeige gemäß § 24 Abs. 4 erstattet
wird, durch einen Verweis auf § 25 Abs. 2 herausgestrichen werden“. Der Ausschussbericht (120 BlgNR XXVI. GP) nennt als Ziel
„die Anzeigepflicht jedenfalls bei mehr als drei Unterrichtstagen des ungerechtfertigten Fernbleibens“. Materialien binden nicht.
Der VwGH hat die Frage zur Neufassung nicht entschieden (VwGH-Abfrage mit „SchPflG 1985 §24“: 23 Treffer, die zehn gezeigten Rechtssätze 2021 bis
2024 betreffen überwiegend § 25a Abs 4 VwGG; VfGH null Treffer). Zur Altfassung (Maßnahmen als Voraussetzung nur beim nicht regelmäßigen
Schulbesuch) VwGH Ro 2018/10/0020, 24. 10. 2018, Rechtssatz ECLI:AT:VWGH:2018:RO2018100020.J03 (JWR_2018100020_20181024J03): »In einem Fall, in dem die aus § 5 Abs. 1 iVm § 24 Abs. 1 SchPflG 1985 resultierende Pflicht der Eltern, für den Besuch einer
für die Erfüllung der Schulpflicht geeigneten Schule durch ihr schulpflichtiges Kind zu sorgen, von vornherein nicht erfüllt
wird, bedarf es für die Verhängung einer Verwaltungsstrafe keiner vorherigen Durchführung der in § 25 Abs. 2 bis 6 SchPflG 1985
vorgesehenen Maßnahmen.« (Sachverhalt dort: über mehrere Monate keine einzige Unterrichtsstunde besucht; Altfassung; kein
Fall von fünf Fehltagen.) Das Landesverwaltungsgericht Tirol (LVwG-2025/27/1507-3, 16. 9. 2026,
ECLI:AT:LVWGTI:2026:LVwG.2025.27.1507.3, LVWGT_TI_20260916_LVwG_2025_27_1507_3_00) liest die Neufassung anders als das Modell:
bei mehr als drei ungerechtfertigten Schultagen sei „jedenfalls und somit unabhängig von Maßnahmen nach § 25 Abs 2
Schulpflichtgesetz 1985 eine Bestrafung auszusprechen“ (LVwG-2026/27/2553-1, 29. 9. 2026,
ECLI:AT:LVWGTI:2026:LVwG.2026.27.2553.1, sagt dazu weniger: beim durchgängigen Nichtbesuch sei nach VwGH Ro 2018/10/0020 keine Maßnahme
nach § 25 Abs 2 Voraussetzung, also die Aussage zur Altfassung, nicht die Lesart „jedenfalls“ der Neufassung). Das ist ein Verwaltungsgericht, kein Höchstgericht, und der Sachverhalt war ein
durchgängiger Nichtbesuch; Spannung siehe unten.

## Spannungen

### Anzeige bei mehr als drei ungerechtfertigten Schultagen auch ohne Maßnahmen nach § 25 Abs 2?
**Art:** Gerichte

**Wortlaut:** § 24 Abs 4 SchPflG (NOR40273740): „… die nach Setzung geeigneter Maßnahmen gemäß § 25 Abs. 2 und je nach Schwere der
Pflichtverletzung, jedenfalls aber bei ungerechtfertigtem Fernbleiben … an jeweils mehr als drei … Schultagen … bei der
Bezirksverwaltungsbehörde zur Anzeige zu bringen ist …“

**Rechtsprechung:** LVwG Tirol LVwG-2025/27/1507-3, 16. 9. 2026: „jedenfalls und somit unabhängig von Maßnahmen nach § 25 Abs 2
Schulpflichtgesetz 1985 eine Bestrafung auszusprechen“. **Materialien:** AA-17 XXVI. GP: Anzeige erst nach „sinnvoller[n]
pädagogische[n] Maßnahmen“ („bevor eine Anzeige gemäß § 24 Abs. 4 erstattet wird“); Erläuterungen zur Regierungsvorlage:
„eine klare Grenze, ab der eine Schulpflichtverletzung jedenfalls zur Anzeige zu bringen ist“.

**Modell:** `anzeige` folgt der Lesart „Maßnahmen zuerst“ (Wortlaut „nach Setzung … und … jedenfalls aber“ mit den Maßnahmen als
Voraussetzung auch für die Drei-Tage-Grenze). Die Lesart des LVwG Tirol bildet `anzeigeOhneMassnahmenVoraussetzung` ab;
`anzeige_lesarten_weichen_ab` zeigt den Unterschied bei fünf Tagen ohne Maßnahmen. Offen; Höchstgericht fehlt.

## Befunde

* **Neun Schuljahre, 15 bis 16 Jahre (`schulpflichtig_alter`):** Wer am Stichtag schulpflichtig ist, hat
  das 6. Lebensjahr vollendet und noch nicht das 16. (Vollendung nach § 903 ABGB mit Beginn des
  Geburtstags, Annahme siehe unten). Ein Kind, das am 1. September 6 wird, beginnt am selben 1. September: Es
  vollendet das Lebensjahr mit Ablauf des 31. August, der 1. September „folgt“ darauf. Erst ein am 2.
  September geborenes Kind beginnt ein Jahr später (`beginn_stichtag_september`). Das ist eine Lesart
  (Annahme 2).
* **Urlaub ist kein Rechtfertigungsgrund (`urlaub_braucht_erlaubnis`):** Ohne Verhinderung nach § 9
  Abs 3 ist ein Fernbleiben nur mit Erlaubnis zulässig. Für eine Woche vor den Ferien braucht es die
  Erlaubnis des Schulleiters (`woche_vor_den_ferien`); der Klassenvorstand allein reicht nur für einen
  Tag (`klassenvorstand_nur_ein_tag`), und was er erlauben darf, darf auch der Schulleiter
  (`schulleiter_vor_klassenvorstand`). Ob ein „begründeter Anlass“ vorliegt, entscheidet das
  Organ; die Entscheidung ist durch Widerspruch nicht anfechtbar.
* **Arbeit im Haushalt rechtfertigt nie (`arbeit_rechtfertigt_nie`)** (§ 9 Abs 4).
* **Häuslicher Unterricht (`haeuslich_lage`, `jeder_untersagungsgrund_wirkt`):** Jeder der sechs
  Gründe des § 11 Abs 6 führt für sich zur Untersagung. Eine zu späte oder fehlende Anzeige steht nicht
  in dieser Liste (`anzeige_fehlt_ist_kein_untersagungsgrund`).
* **Strafrahmen 2026 (`strafrahmen_erhoeht`):** Seit 1. September 2026 150 bis 800 Euro statt 110 bis 440
  Euro. Die Anzeige bei der Bezirksverwaltungsbehörde ist erst nach geeigneten Maßnahmen nach § 25 Abs 2
  vorgesehen; bei mehr als drei ungerechtfertigten Schultagen ist sie jedenfalls zu erstatten
  (`anzeige_beispiele`).

**Annahmen:** (1) Ein Schuljahr rechnet das Modell von 1. September bis 31. August; der echte Beginn ist
nach § 2 Abs 1 SchZG der erste bzw. zweite Montag im September (Hauptferien gehören zum Schuljahr). (2)
„Vollendung“ des sechsten Lebensjahres heißt mit Beginn des Geburtstags (§ 903 Satz 1 ABGB), das ist der
Ablauf des Vortags (VwGH 95/08/0240; siehe `Grundlagen/Lebensalter.lean`); der „folgende“ 1. September
ist der erste 1. September, der am oder nach diesem Zeitpunkt beginnt. Wer am 1. September geboren ist,
beginnt also am 1. September des Jahres seines sechsten Geburtstags. Die strengere Lesart („folgend“
heißt nach dem Tag der Vollendung) verschöbe den Beginn für diese Kinder um ein Jahr; für sie spricht
keine Fundstelle, und sie machte aus der Kindergartenpflicht ‚bis inklusive 1. September‘ (§ 19a NÖ KG
2006) zwei Pflichtjahre (siehe Review `reviews/2026-12-05-ap65-ap86-lebensalter.md`). (3) „Bis zu einer Woche“
sind fünf Schultage. (4) Der Wunsch nach § 2 Abs 2 ist als Eingabe `some Tag` modelliert.

## Nicht modelliert

* Dauernder Aufenthalt (§ 1 Abs 1), Vorzeitiger Schuleintritt, Schulreife, Zurückstellung (§ 7), die
  Pflichtschulsprengel (§ 5 ff), Berufsschulpflicht (§§ 20 ff), Schulbesuch in Privatschulen (§ 11 Abs 1)
  und Externistenprüfung.
* Ob Gleichwertigkeit „mit überwiegender Wahrscheinlichkeit“ fehlt (§ 11 Abs 6 Z 1 und 5): Parameter.
  Auch Kindeswohlgefährdung (§ 11 Abs 6 Satz 2), Reflexionsgespräch und Prüfung selbst.
* Die Rechtsfolgen der fehlenden Anzeige, die Prüfung der Strafbarkeit (Verschulden, Strafbemessung
  nach VStG) und die Maßnahmen nach § 25 SchPflG im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 5, 9, 11, 24, 25 SchPflG | `schulpflichtig_alter`, `beginn_charakterisierung`, `urlaub_braucht_erlaubnis`, `jeder_untersagungsgrund_wirkt`, `strafrahmen_erhoeht`

namespace AustrianLawLean.SchPflG.Schulpflicht

open AustrianLawLean.Grundlagen

/-! ## Beginn und Dauer (§§ 2, 3) -/

/-- § 2 Abs 1: Beginn der Schulpflicht, der auf die Vollendung des sechsten Lebensjahres folgende
    1. September. Das Lebensjahr ist mit Ablauf des Vortags des sechsten Geburtstags vollendet
    (`Datum.vollendetAmAnfang`); der Beginn ist der erste 1. September, an dessen Anfang es vollendet
    ist. Fällt der sechste Geburtstag auf einen Tag bis einschließlich 1. September, ist es der 1.
    September dieses Jahres, sonst der des Folgejahres. -/
def beginn (geb : Datum) : Datum :=
  if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1) then ⟨geb.jahr + 6, 9, 1⟩
  else ⟨geb.jahr + 7, 9, 1⟩

/-- § 2 Abs 2: Auf Wunsch der Erziehungsberechtigten tritt der im Mutter-Kind-Pass festgestellte
    Geburtstermin an die Stelle des Geburtstags, wenn das Kind davor geboren wurde. `mkpTag = none`
    heißt: kein Wunsch oder kein früherer Geburtstag als der Termin. -/
def beginnMitMKP (geb : Datum) (mkpTag : Option Datum) : Datum :=
  match mkpTag with
  | some t => if Datum.lt geb t then beginn t else beginn geb
  | none => beginn geb

/-- § 3 mit § 2: Die Schulpflicht dauert neun Schuljahre; ihr Ende ist der 1. September nach dem
    neunten Schuljahr (Annahme: Schuljahr von 1. September bis 31. August). -/
def ende (geb : Datum) : Datum :=
  ⟨(beginn geb).jahr + 9, 9, 1⟩

/-- § 1 Abs 1, §§ 2, 3: Ist ein Kind mit Geburtstag `geb` am `stichtag` allgemein schulpflichtig
    (dauernder Aufenthalt in Österreich vorausgesetzt)? -/
def schulpflichtig (geb stichtag : Datum) : Bool :=
  Datum.le (beginn geb) stichtag && Datum.lt stichtag (ende geb)

/-- § 3: Die Schulpflicht umfasst genau neun Schuljahre. -/
theorem ende_neun_jahre (geb : Datum) : (ende geb).jahr = (beginn geb).jahr + 9 := rfl

/-- Der Beginn ist immer ein 1. September. -/
theorem beginn_ist_erster_september (geb : Datum) :
    (beginn geb).monat = 9 ∧ (beginn geb).tag = 1 := by
  unfold beginn
  split <;> simp

/-- Hilfssatz: Jeder Monat eines gültigen Datums hat mindestens einen Tag. -/
private theorem tage_pos (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 1 ≤ Datum.tageImMonat j m := by
  have : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨
      m = 12 := by omega
  rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> subst h <;>
    simp [Datum.tageImMonat] <;> split <;> omega

/-- Aus einem gültigen Datum folgen Monat 1 bis 12 und Tag mindestens 1. -/
private theorem gueltig_schranken (geb : Datum) (hg : geb.gueltig = true) :
    1 ≤ geb.monat ∧ geb.monat ≤ 12 ∧ 1 ≤ geb.tag := by
  unfold Datum.gueltig at hg
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hg
  omega

/-- Befund: Der Beginn ist der erste 1. September, an dem das sechste Lebensjahr vollendet ist (der
    sechste Geburtstag liegt am oder vor diesem 1. September; für ein gültiges Geburtsdatum). -/
theorem beginn_charakterisierung (geb : Datum) (hg : geb.gueltig = true) :
    Datum.le (Datum.geburtstag geb 6) (beginn geb) = true ∧
    ∀ j : Nat, Datum.le (Datum.geburtstag geb 6) ⟨j, 9, 1⟩ = true → (beginn geb).jahr ≤ j := by
  obtain ⟨m1, m2, t1⟩ := gueltig_schranken geb hg
  have hp := tage_pos (geb.jahr + 6) geb.monat m1 m2
  constructor
  · unfold Datum.le Datum.geburtstag beginn
    by_cases hm : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
    · simp only [hm, ite_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, true_and]
      omega
    · simp only [hm, ite_false, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
      omega
  · intro j h
    unfold Datum.le Datum.geburtstag at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    unfold beginn
    have hs : geb.monat = 9 → geb.tag ≤ 30 ∧ Datum.tageImMonat (geb.jahr + 6) geb.monat = 30 := by
      intro h9
      have hg' := hg
      unfold Datum.gueltig at hg'
      simp only [Bool.and_eq_true, decide_eq_true_eq, h9] at hg'
      exact ⟨by simpa [Datum.tageImMonat] using hg'.2, by rw [h9]; rfl⟩
    by_cases hm : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
    · simp only [hm, ite_true]
      omega
    · simp only [hm, ite_false]
      omega

/-- Befund: Wer schulpflichtig ist, hat das 6. Lebensjahr vollendet und das 16. noch nicht (für ein
    gültiges Geburtsdatum). -/
theorem schulpflichtig_alter (geb stichtag : Datum) (hg : geb.gueltig = true)
    (h : schulpflichtig geb stichtag = true) :
    Datum.vollendetAmAnfang geb stichtag 6 = true ∧
    Datum.vollendetAmAnfang geb stichtag 16 = false := by
  obtain ⟨m1, m2, t1⟩ := gueltig_schranken geb hg
  have hp := tage_pos (geb.jahr + 16) geb.monat m1 m2
  have hp6 := tage_pos (geb.jahr + 6) geb.monat m1 m2
  unfold schulpflichtig ende beginn Datum.le Datum.lt at h
  unfold Datum.vollendetAmAnfang Datum.geburtstag Datum.le
  by_cases hm : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
  · simp only [hm, ite_true, Bool.and_eq_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.eq_false_iff, ne_eq]
    constructor <;> omega
  · simp only [hm, ite_false, Bool.and_eq_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.eq_false_iff, ne_eq]
    constructor <;> omega

example : schulpflichtig ⟨2019, 5, 10⟩ ⟨2026, 12, 4⟩ = true := by decide

/-- Ein Kind, das am 31. August oder am 1. September 2019 geboren ist, beginnt im September 2025; eines
    vom 2. September 2019 erst im September 2026. Die Schulpflicht endet nach neun Jahren. -/
theorem beginn_stichtag_september :
    beginn ⟨2019, 8, 31⟩ = ⟨2025, 9, 1⟩ ∧ beginn ⟨2019, 9, 1⟩ = ⟨2025, 9, 1⟩ ∧
    beginn ⟨2019, 9, 2⟩ = ⟨2026, 9, 1⟩ ∧
    ende ⟨2019, 8, 31⟩ = ⟨2034, 9, 1⟩ ∧
    schulpflichtig ⟨2019, 9, 1⟩ ⟨2025, 12, 4⟩ = true ∧
    schulpflichtig ⟨2019, 9, 2⟩ ⟨2025, 12, 4⟩ = false ∧
    schulpflichtig ⟨2019, 8, 31⟩ ⟨2025, 12, 4⟩ = true ∧
    schulpflichtig ⟨2011, 3, 15⟩ ⟨2026, 10, 1⟩ = false ∧
    schulpflichtig ⟨2011, 3, 15⟩ ⟨2026, 8, 31⟩ = true := by
  decide

/-- Beispiel zu § 2 Abs 2: Ein Kind, am 20. August 2019 geboren, hätte Geburtstermin 5. September 2019
    gehabt. Auf Wunsch beginnt die Schulpflicht erst 2026 statt 2025. -/
example : beginn ⟨2019, 8, 20⟩ = ⟨2025, 9, 1⟩ ∧
    beginnMitMKP ⟨2019, 8, 20⟩ (some ⟨2019, 9, 5⟩) = ⟨2026, 9, 1⟩ ∧
    beginnMitMKP ⟨2019, 8, 20⟩ none = ⟨2025, 9, 1⟩ := by
  decide

/-! ## Fernbleiben (§ 9) -/

/-- Gründe für ein Fernbleiben nach § 9 Abs 3 und 4. -/
inductive Verhinderung where
  /-- Abs 3 Z 1: Erkrankung des Schülers. -/
  | erkrankung
  /-- Abs 3 Z 2: ansteckende Erkrankung von Hausangehörigen. -/
  | ansteckendeKrankheitHausangehoeriger
  /-- Abs 3 Z 3: Erkrankung der Eltern oder Angehöriger, die der Hilfe des Schülers bedürfen. -/
  | erkrankungAngehoerigerHilfe
  /-- Abs 3 Z 4: außergewöhnliche Ereignisse im Leben des Schülers, in der Familie oder im Hauswesen. -/
  | aussergewoehnlichesEreignis
  /-- Abs 3 Z 5: Ungangbarkeit des Schulweges oder schlechte Witterung bei Gesundheitsgefahr. -/
  | schulwegOderWitterung
  /-- Abs 4: Verwendung zu häuslichen, landwirtschaftlichen, gewerblichen oder sonstigen Arbeiten. -/
  | arbeit
  /-- Ein anderer Grund. Die Liste des Abs 3 ist nicht abschließend („insbesondere“); ob er
      rechtfertigt, ist ein Parameter (`anerkannt`). -/
  | sonstiger (anerkannt : Bool)
  deriving DecidableEq, Repr

/-- § 9 Abs 3 und 4: Rechtfertigt der Grund das Fernbleiben? -/
def Verhinderung.rechtfertigt : Verhinderung → Bool
  | .arbeit => false
  | .sonstiger a => a
  | _ => true

/-- Die Organe, die ein Fernbleiben erlauben können (§ 9 Abs 6). -/
inductive Organ where
  | klassenvorstand
  | schulleiter
  | schulbehoerde
  deriving DecidableEq, Repr

/-- Rang der Zuständigkeit: Je höher, desto weiter reicht die Erlaubnis. -/
def Organ.rang : Organ → Nat
  | .klassenvorstand => 0
  | .schulleiter => 1
  | .schulbehoerde => 2

/-- § 9 Abs 6: Das mindestens erforderliche Organ für ein Fernbleiben von `schultage` Schultagen:
    bis zu einem Tag der Klassenvorstand, bis zu einer Woche (Annahme: fünf Schultage) der
    Schulleiter, darüber die Schulbehörde. -/
def erforderlichesOrgan (schultage : Nat) : Organ :=
  if schultage ≤ 1 then .klassenvorstand
  else if schultage ≤ 5 then .schulleiter
  else .schulbehoerde

/-- Ein Fernbleiben vom Unterricht. -/
structure Fernbleiben where
  /-- Dauer in Schultagen. -/
  schultage : Nat
  /-- Der geltend gemachte Verhinderungsgrund, falls einer vorliegt (Abs 3). -/
  verhinderung : Option Verhinderung := none
  /-- Das Organ, das die Erlaubnis erteilt hat (Abs 6), falls eine erteilt wurde. Dass ein „begründeter
      Anlass“ vorliegt, hat das Organ nach seinem Ermessen entschieden. -/
  erlaubnis : Option Organ := none
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Ein Fernbleiben ist zulässig bei gerechtfertigter Verhinderung (Abs 3, 4) oder mit
    Erlaubnis des dafür zuständigen Organs (Abs 6), das mindestens so hoch stehen muss wie das nach
    der Dauer erforderliche. -/
def zulaessig (f : Fernbleiben) : Bool :=
  (match f.verhinderung with
    | some v => v.rechtfertigt
    | none => false) ||
  (match f.erlaubnis with
    | some o => decide ((erforderlichesOrgan f.schultage).rang ≤ o.rang)
    | none => false)

/-- Befund: Ohne Verhinderungsgrund und ohne Erlaubnis ist ein Fernbleiben (etwa Urlaub) nie zulässig. -/
theorem urlaub_braucht_erlaubnis (f : Fernbleiben) (hv : f.verhinderung = none)
    (he : f.erlaubnis = none) : zulaessig f = false := by
  simp [zulaessig, hv, he]

/-- Befund (§ 9 Abs 4): Arbeit im Haushalt oder Betrieb rechtfertigt nie; zulässig wird das Fernbleiben
    dann nur durch eine Erlaubnis. -/
theorem arbeit_rechtfertigt_nie (f : Fernbleiben) (hv : f.verhinderung = some .arbeit)
    (he : f.erlaubnis = none) : zulaessig f = false := by
  simp [zulaessig, hv, he, Verhinderung.rechtfertigt]

/-- Befund: Was der Klassenvorstand erlauben darf, darf auch der Schulleiter. -/
theorem schulleiter_vor_klassenvorstand (f : Fernbleiben)
    (h : f.erlaubnis = some .klassenvorstand) (hz : zulaessig f = true) :
    zulaessig { f with erlaubnis := some .schulleiter } = true := by
  simp only [zulaessig, h, Bool.or_eq_true, decide_eq_true_eq] at hz ⊢
  rcases hz with hz | hz
  · exact Or.inl hz
  · right
    generalize erforderlichesOrgan f.schultage = o at hz ⊢
    cases o <;> simp [Organ.rang] at hz ⊢

/-- Befund (§ 9 Abs 6): Ohne Verhinderungsgrund reicht die Erlaubnis des Klassenvorstands genau für
    ein Fernbleiben von höchstens einem Schultag. -/
theorem klassenvorstand_nur_ein_tag (f : Fernbleiben) (hv : f.verhinderung = none)
    (h : f.erlaubnis = some .klassenvorstand) : zulaessig f = true ↔ f.schultage ≤ 1 := by
  simp only [zulaessig, hv, h, Bool.false_or, erforderlichesOrgan]
  constructor
  · intro hz
    by_cases h1 : f.schultage ≤ 1
    · exact h1
    · by_cases h5 : f.schultage ≤ 5 <;> simp [h1, h5, Organ.rang] at hz
  · intro h1
    simp [h1, Organ.rang]

/-- Beispiele für alle Ausgänge: Krankheit ist ohne Erlaubnis zulässig, Arbeit nicht; eine Woche
    Urlaub vor den Ferien nur mit Erlaubnis des Schulleiters, nicht mit der des Klassenvorstands; zwei
    Wochen nur mit der Schulbehörde. -/
theorem woche_vor_den_ferien :
    zulaessig { schultage := 3, verhinderung := some .erkrankung } = true ∧
    zulaessig { schultage := 1, verhinderung := some .arbeit } = false ∧
    zulaessig { schultage := 5 } = false ∧
    zulaessig { schultage := 5, erlaubnis := some .klassenvorstand } = false ∧
    zulaessig { schultage := 5, erlaubnis := some .schulleiter } = true ∧
    zulaessig { schultage := 10, erlaubnis := some .schulleiter } = false ∧
    zulaessig { schultage := 10, erlaubnis := some .schulbehoerde } = true ∧
    zulaessig { schultage := 1, verhinderung := some (.sonstiger true) } = true ∧
    zulaessig { schultage := 1, verhinderung := some (.sonstiger false) } = false := by
  decide

/-! ## Häuslicher Unterricht (§ 11) -/

/-- Sachverhalt zu häuslichem Unterricht nach § 11 Abs 2 bis 6. -/
structure Haeuslich where
  /-- Tage nach Ende des vorhergehenden Unterrichtsjahres, an denen die Teilnahme angezeigt wurde;
      `none` heißt nicht angezeigt (Abs 3). -/
  anzeigeTage : Option Nat := none
  /-- Abs 6 Z 1 und 5: Es ist mit überwiegender Wahrscheinlichkeit anzunehmen, dass der Unterricht
      nicht gleichwertig ist (Parameter, Beurteilung der Bildungsdirektion). -/
  gleichwertigkeitUnwahrscheinlich : Bool := false
  /-- Abs 6 Z 2 mit Abs 2a: Das Kind hat eine Deutschförderklasse oder einen Deutschförderkurs zu
      besuchen. -/
  deutschfoerderung : Bool := false
  /-- Abs 6 Z 3: Das Reflexionsgespräch nach Abs 4 wurde nicht durchgeführt. -/
  reflexionsgespraechVersaeumt : Bool := false
  /-- Abs 6 Z 4: Die Prüfung ist vor dem Ende des Unterrichtsjahres nicht möglich. -/
  pruefungVorJahresendeUnmoeglich : Bool := false
  /-- Abs 6 Z 6: Der Nachweis des zureichenden Erfolges wurde vor dem Ende des Unterrichtsjahres
      nicht erbracht (Abs 4, Prüfung zwischen 1. Juni und Jahresende). -/
  nachweisFehlt : Bool := false
  deriving DecidableEq, Repr

/-- Die Lage eines Kindes im häuslichen Unterricht. -/
inductive Lage where
  /-- Abs 2: Die Schulpflicht wird durch den häuslichen Unterricht erfüllt. -/
  | erfuellt
  /-- Abs 6: Die Bildungsdirektion hat den häuslichen Unterricht zu untersagen; das Kind hat die
      Schulpflicht nach § 5 zu erfüllen. -/
  | zuUntersagen
  /-- Abs 3: Die Teilnahme ist nicht (rechtzeitig) angezeigt. Die Rechtsfolge ist in § 11 nicht
      geregelt und hier nicht modelliert; erfüllt ist die Schulpflicht in diesem Fall nicht
      gesichert. -/
  | anzeigeFehlt
  deriving DecidableEq, Repr

/-- § 11 Abs 6: Liegt einer der sechs Untersagungsgründe vor? -/
def untersagungsgrund (h : Haeuslich) : Bool :=
  h.gleichwertigkeitUnwahrscheinlich || h.deutschfoerderung || h.reflexionsgespraechVersaeumt ||
  h.pruefungVorJahresendeUnmoeglich || h.nachweisFehlt

/-- Abs 3 Z 1: Die Anzeige erfolgt bis eine Woche (sieben Tage) nach Ende des Unterrichtsjahres. -/
def anzeigeRechtzeitig (h : Haeuslich) : Bool :=
  match h.anzeigeTage with
  | some t => decide (t ≤ 7)
  | none => false

/-- Lage nach § 11 Abs 2, 3 und 6: Untersagungsgründe gehen vor; sonst muss die Anzeige vorliegen. -/
def haeuslichLage (h : Haeuslich) : Lage :=
  if untersagungsgrund h then .zuUntersagen
  else if anzeigeRechtzeitig h then .erfuellt
  else .anzeigeFehlt

/-- Befund: Jeder der sechs Untersagungsgründe führt für sich zur Untersagung, auch bei rechtzeitiger
    Anzeige. -/
theorem jeder_untersagungsgrund_wirkt (h : Haeuslich) (hg : untersagungsgrund h = true) :
    haeuslichLage h = .zuUntersagen := by
  simp [haeuslichLage, hg]

/-- Befund: Eine fehlende Anzeige ist kein Untersagungsgrund nach Abs 6 (sie steht nicht in der Liste). -/
theorem anzeige_fehlt_ist_kein_untersagungsgrund :
    untersagungsgrund { anzeigeTage := none } = false ∧
    haeuslichLage { anzeigeTage := none } = .anzeigeFehlt ∧
    haeuslichLage { anzeigeTage := some 10 } = .anzeigeFehlt := by
  decide

/-- Beispiele für alle drei Lagen. -/
theorem haeuslich_lage :
    haeuslichLage { anzeigeTage := some 3 } = .erfuellt ∧
    haeuslichLage { anzeigeTage := some 3, nachweisFehlt := true } = .zuUntersagen ∧
    haeuslichLage { anzeigeTage := some 3, deutschfoerderung := true } = .zuUntersagen ∧
    haeuslichLage { anzeigeTage := some 3, reflexionsgespraechVersaeumt := true } = .zuUntersagen ∧
    haeuslichLage { anzeigeTage := some 3, gleichwertigkeitUnwahrscheinlich := true } = .zuUntersagen ∧
    haeuslichLage { anzeigeTage := some 3, pruefungVorJahresendeUnmoeglich := true } = .zuUntersagen ∧
    haeuslichLage {} = .anzeigeFehlt := by
  decide

/-! ## Verantwortung und Strafen (§ 24) -/

/-- Wer für die Erfüllung der Schulpflicht verantwortlich ist (§ 24 Abs 1). -/
inductive Verantwortlich where
  /-- Die Eltern oder sonstigen Erziehungsberechtigten allein. -/
  | eltern
  /-- Die Eltern und, ab 14, auch der minderjährige Schulpflichtige. -/
  | elternUndSchueler
  /-- Volljährige Berufsschulpflichtige selbst. -/
  | schuelerSelbst
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Verantwortlich sind die Eltern; ab dem vollendeten 14. Lebensjahr tritt der Schüler
    daneben; volljährige (ab 18) Berufsschulpflichtige tragen die Pflichten selbst. -/
def verantwortlich (alter : Nat) (berufsschulpflichtig : Bool) : Verantwortlich :=
  if alter ≥ 18 && berufsschulpflichtig then .schuelerSelbst
  else if alter ≥ 14 then .elternUndSchueler
  else .eltern

/-- Die Fassungen des Strafrahmens in § 24 Abs 4. -/
inductive Fassung where
  | bis31Aug2026
  | ab1Sep2026
  deriving DecidableEq, Repr

/-- § 24 Abs 4: Strafrahmen in Cent (von, bis); Ersatzfreiheitsstrafe bis zu zwei Wochen. -/
def strafrahmen : Fassung → Nat × Nat
  | .bis31Aug2026 => (11000, 44000)
  | .ab1Sep2026 => (15000, 80000)

/-- Befund: Der Strafrahmen wurde mit 1. September 2026 in beiden Grenzen erhöht. -/
theorem strafrahmen_erhoeht :
    (strafrahmen .bis31Aug2026).1 < (strafrahmen .ab1Sep2026).1 ∧
    (strafrahmen .bis31Aug2026).2 < (strafrahmen .ab1Sep2026).2 := by
  decide

/-- Ob die Verwaltungsübertretung anzuzeigen ist (§ 24 Abs 4). -/
inductive Anzeige where
  /-- Es wurden noch keine Maßnahmen nach § 25 Abs 2 gesetzt: noch nicht anzuzeigen. -/
  | nochNicht
  /-- Nach Maßnahmen und mehr als drei ungerechtfertigten Schultagen: jedenfalls anzuzeigen. -/
  | jedenfalls
  /-- Nach Maßnahmen, aber höchstens drei Tage: je nach Schwere der Pflichtverletzung (Ermessen). -/
  | jeNachSchwere
  deriving DecidableEq, Repr

/-- § 24 Abs 4 mit § 25 Abs 2. Lesart: Die Maßnahmen nach § 25 Abs 2 sind Voraussetzung jeder Anzeige, auch
    der „jedenfalls“-Anzeige (Materialien AA-17 XXVI. GP). Dagegen liest das LVwG Tirol (LVwG-2025/27/1507-3) die
    Drei-Tage-Grenze als von Maßnahmen unabhängig (`anzeigeOhneMassnahmenVoraussetzung`); Issue #94, teilweise,
    siehe `## Spannungen` im Dateikopf. -/
def anzeige (ungerechtfertigteTage : Nat) (massnahmenGesetzt : Bool) : Anzeige :=
  if !massnahmenGesetzt then .nochNicht
  else if ungerechtfertigteTage > 3 then .jedenfalls
  else .jeNachSchwere

/-- Befund: Nach Maßnahmen sind mehr als drei, also ab vier ungerechtfertigte Tage jedenfalls
    anzuzeigen, gleich wie viele es darüber hinaus sind; bei drei Tagen kommt es auf die Schwere an
    (`anzeige_beispiele`). -/
theorem jedenfalls_bleibt (t : Nat) (h : 4 ≤ t) : anzeige t true = .jedenfalls := by
  simp [anzeige]; omega

/-- Lesart des LVwG Tirol (LVwG-2025/27/1507-3, 16. 9. 2026): mehr als drei ungerechtfertigte Schultage sind
    „jedenfalls“ anzuzeigen, unabhängig von Maßnahmen nach § 25 Abs 2; sonst ist die Anzeige nur nach Maßnahmen
    und je nach Schwere vorgesehen. Keine Lesart des Höchstgerichts. -/
def anzeigeOhneMassnahmenVoraussetzung (ungerechtfertigteTage : Nat) (massnahmenGesetzt : Bool) : Anzeige :=
  if ungerechtfertigteTage > 3 then .jedenfalls
  else if massnahmenGesetzt then .jeNachSchwere
  else .nochNicht

/-- Spannung (Issue #94): Bei fünf ungerechtfertigten Tagen ohne Maßnahmen weichen die Lesarten ab; mit
    Maßnahmen oder bei höchstens drei Tagen stimmen sie überein. -/
theorem anzeige_lesarten_weichen_ab :
    anzeige 5 false ≠ anzeigeOhneMassnahmenVoraussetzung 5 false ∧
    anzeigeOhneMassnahmenVoraussetzung 5 false = .jedenfalls ∧
    anzeige 5 true = anzeigeOhneMassnahmenVoraussetzung 5 true ∧
    anzeige 3 false = anzeigeOhneMassnahmenVoraussetzung 3 false ∧
    anzeige 3 true = anzeigeOhneMassnahmenVoraussetzung 3 true := by
  decide

/-- Beispiele für alle drei Ausgänge. -/
theorem anzeige_beispiele :
    anzeige 5 false = .nochNicht ∧ anzeige 4 true = .jedenfalls ∧ anzeige 3 true = .jeNachSchwere := by
  decide

/-- Die Verantwortlichen nach § 24 Abs 1 in allen drei Fällen. -/
theorem verantwortlich_beispiele :
    verantwortlich 12 false = .eltern ∧ verantwortlich 14 false = .elternUndSchueler ∧
    verantwortlich 18 true = .schuelerSelbst := by
  decide

end AustrianLawLean.SchPflG.Schulpflicht
