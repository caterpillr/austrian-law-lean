import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.SpaetestesEnde2020

/-!
# Wiener Landes-Stiftungs- und Fondsgesetz (WrLSFG): Fristen, Höchstfrist und Abschlussprüfung (§§ 7, 8, 11, 12, 13, 14, 23, 24, 27, 29, 30)

Das Modell rechnet die Fristen, die das Gesetz an ein Ereignis oder an einen festen Tag knüpft: die Vorlage der Stiftungssatzung durch den Kurator
(§ 7 Abs 1: „binnen drei Monaten ab seiner Bestellung“), den Vorschlag für Organe (§ 8 Abs 2: „binnen drei Monaten andere, geeignete Personen
vorzuschlagen“), den Vorschlag des Kommissärs (§ 13 Abs 2: „binnen acht Wochen nach seiner Bestellung“), die Änderung der Satzung auf Auftrag
(§ 14 Abs 2: „innerhalb von acht Wochen nach“), die Rechnungslegung „bis Ende Juni eines jeden Jahres“ (§ 11 Abs 3), die Höchstfrist für die
Aufforderung an Organe (§ 12 Abs 6: „einer vier Wochen nicht übersteigenden Frist“) und die Abschlussprüfung über einem Vermögen von mehr als einer
Million Euro (§ 11 Abs 2a). Die Fonds-Fristen (§ 23 Abs 1, § 29 Abs 2, § 30 Abs 2) haben dieselben Zahlen wie die Stiftungsfristen; § 23 Abs 6 und § 24 Abs 2 haben die Zahlen von § 7 Abs 6 und § 8 Abs 2 und laufen über dieselben Fristfunktionen.

Fassung: RIS, Landesrecht Wien, WrLSFG, Gesetzesnummer `20000164`, Abruf vom 30. Dezember 2026. § 7 (`LWI40003150`), § 8 (`LWI40012560`), § 11
(`LWI40003154`), § 12 (`LWI40003155`), § 13 (`LWI40003156`), § 14 (`LWI40003157`), § 23 (`LWI40003166`), § 24 (`LWI40012561`), § 27
(`LWI40003170`), § 28 (`LWI40003171`), § 29 (`LWI40003172`), § 30 (`LWI40003173`).

## Geltungsbeginn

Die Fristen gelten in der Fassung, die der RIS-Auszug seit 1. Jänner 2014 ausweist (§§ 7, 11, 12, 13, 14, 23, 27, 28, 29, 30). Für § 8 und § 24 (Vorschlag
der Organe) gilt die Fassung seit 14. April 2018. Die Fassungen davor sind nicht gelesen. Deshalb sagt das Modell für ein Ereignis vor diesen Tagen
`offen` (`fassungStichtag`), statt die heutige Frist zurückzurechnen. Der Stand ist der 30. Dezember 2026.

**Frühjahr 2020:** Reicht die Frist in die Zeit vom 22. März bis 30. April 2020, bleibt es bis zum rechnerischen Ende bei `ja`, danach
`offen` bis zum spätestmöglichen Tag jeder Lesart (`Grundlagen.SpaetestesEnde2020`), dann `nein`. Die COVID-19-Gesetze
hemmen Fristen vor Behörden und Gerichten; ob sie die Pflichten der Stiftungsorgane berühren, ist hier nicht geprüft. Dasselbe gilt für den
Rechnungsabschluss 2019, fällig am 30. Juni 2020 (`abschlussRechtzeitig`): danach `offen` bis 10. August 2020, dann `nein`.

## Annahmen (Zählweise, Ereignis, „Ende Juni“, Verschiebung)

* **Ereignistag:** Bestellung, Auftrag, Rechtskraft sind Eingabewerte; wann ein Bescheid wirkt (Zustellung oder Erlassung), sagt das Gesetz nicht.
  Der Ereignistag zählt nicht mit.
* **Monate:** kalendermäßig (`Datum.plusMonate`, Monatsende bei fehlendem Tag). Wochen zählen als Tage (`Datum.plusTage`, 7 Tage je Woche).
* **„Ende Juni“ (§ 11 Abs 3, § 27 Abs 3) ist der 30. Juni.** Das Gesetz sagt „bis Ende Juni“, der Tag ist daraus gerechnet.
* **Verschiebung:** Fällt ein rechnerisches Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, sagt das Gesetz nicht, ob es auf
  den nächsten Werktag rückt. Das Modell rechnet beide Enden (`rechtzeitigMitOderOhneVerschiebung`): `ja` bis zum rechnerischen Ende, `nein` nach
  dem verschobenen, dazwischen `offen`.

## Befunde

* **Die Wiener Frist des Kurators ist drei Kalendermonate** (§ 7 Abs 1), **die Kommissär-Frist acht Wochen** (§ 13 Abs 2). Kärnten gibt dem Kurator
  sechs Monate (§ 6 Abs 4 lit b K-SFG): Eine Vorlage nach Ablauf von drei Monaten ist in Wien zu spät (`kurator_drei_monate_beispiel`); in Kärnten gilt sechs Monate (Kärntner Modul, `kaernten_fristen_beispiele`).
* **Die Rechnungslegung ist eine feste Frist im Jahr, keine Frist ab einem Ereignis** (`abschluss_ende_juni`): Der Abschluss 2027 ist bis 30. Juni 2028 (Freitag) vorzulegen: `ja` am 30. Juni 2028, `nein` am 1. Juli 2028. Das Gesetz setzt keine Nachfrist.
* **Die Höchstfrist für Organe ist eine Grenze, kein fester Wert** (`aufforderung_hoechstfrist`): Vier Wochen (28 Tage) sind zulässig, eine Frist von
  29 Tagen nicht. Kürzere Fristen sind nach dem Wortlaut zulässig.
* **Die Abschlussprüfung hängt an einem Vermögen über einer Million Euro** (`abschlusspruefung_grenze`): Genau eine Million Euro verlangt sie
  nicht, ein Cent mehr verlangt sie. Den Tag, an dem das Vermögen gemessen wird, nennt das Gesetz nicht; ohne Angabe ist das Ergebnis `offen`.
* **Keine Frist für die Bekanntgabe personeller Änderungen** (§ 12 Abs 4 Satz 1: „ist ihr jede personelle Änderung … bekanntzugeben“). Kärnten setzt
  dafür zwei Wochen (§ 10 Abs 4 K-SFG); das Wiener Gesetz nicht. Das Modell hat dafür kein Fristende.

## Rechtsprechung

Titelsuche (30. 12. 2026): vier Entscheidungen zum Gesetz, keine zu einer Frist. Die VwGH-Entscheidung Ro 2022/01/0003 (ECLI:AT:VWGH:2022:RO2022010003.J03) betrifft die Parteistellung nach § 14 Abs 3 und wird hier nicht zitiert.

## Nicht modelliert

* Die konkret gesetzte Frist der Aufforderung an Organe (§ 12 Abs 6, § 28 Abs 6): Modelliert ist nur die Obergrenze; die Behörde setzt die Frist. § 12 Abs 7 und § 28 Abs 7 (Abberufung) ordnen die Abberufung ohne Frist an.
* § 8 Abs 1 und § 24 Abs 1 (Anforderungen an Organe, Eigenberechtigung und Vertrauenswürdigkeit): keine Frist, sondern Voraussetzungen der Bestellung.
* § 16 Abs 1 (Umwandlung in einen Fonds, „mindestens zehn Jahre“): Die Prognose ist eine Wertung der Behörde, kein Fristende.
* § 22 (Fondskurator): § 22 Abs 4 Z 2 verweist auf die Frist des § 23 Abs 1; die Fondsfristen stehen im Modell als eigene Fälle mit den Zahlen der
  Stiftungsfälle.
* Wer die Frist trägt: Im Modell ist es der Kurator oder der Fondskurator. Nach § 7 Abs 6 und § 8 Abs 2 (und § 23 Abs 6, § 24 Abs 2) trifft sie im Fall des
  § 4 Abs 1 zweiter Satz den Stifter (den Fondsgründer nach § 21 Abs 1 zweiter Satz); das Modell benennt den Verpflichteten nicht.
* § 36 Abs 2 (anhängige Verfahren bleiben nach dem alten Recht): Ein Verfahren, das vor dem Inkrafttreten anhängig war, rechnet das Modell nicht.
  Die Fristen gelten nur für Ereignisse ab dem Tag des Geltungsbeginns (`fassungStichtag`).
* § 11 Abs 2a und § 27 Abs 2a (Abschlussprüfung): Die Frage, wer geprüft hat (Wirtschaftsprüfer, Revisor), wird hier nicht modelliert.
* Die Fassung vor 1. Jänner 2014 und die Fassung vor 14. April 2018 (§§ 8, 24): nicht gelesen.

@nicht-modelliert 20000164/p7@LWI40003150/abs2: Inhalt der Stiftungssatzung; Formvorschrift.
@nicht-modelliert 20000164/p7@LWI40003150/abs3: Verwaltung durch Organe einer öffentlich-rechtlichen Körperschaft; Zulässigkeit.
@nicht-modelliert 20000164/p7@LWI40003150/abs4: Genehmigung, Parteistellung und Versagungsgründe.
@nicht-modelliert 20000164/p7@LWI40003150/abs5: Ausfertigung nach Rechtskraft; Form.
@nicht-modelliert 20000164/p8@LWI40012560/abs1: Vorschlag der Organe mit der Satzung und Einverständnis; keine eigene Frist.
@nicht-modelliert 20000164/p8@LWI40012560/abs2/satz1: Erstmalige Bestellung durch die Behörde.
@nicht-modelliert 20000164/p8@LWI40012560/abs2/satz2: Bestellung der vorgeschlagenen Personen, wenn sie die Voraussetzungen erfüllen.
@nicht-modelliert 20000164/p8@LWI40012560/abs3: Ende der Tätigkeit des Kurators; Ereignis.
@nicht-modelliert 20000164/p11@LWI40003154/abs1: Anlage des Stammvermögens und Nachweis; keine Frist.
@nicht-modelliert 20000164/p11@LWI40003154/abs2: Änderung der Anlage, Belastung und Veräußerung mit Genehmigung; keine Frist.
@nicht-modelliert 20000164/p11@LWI40003154/abs3/strich1: Inhalt und Beilagen des Rechnungsabschlusses; Form.
@nicht-modelliert 20000164/p11@LWI40003154/abs3a: Berichtspflicht der Abschlussprüferin oder des Abschlussprüfers; Anzeige ohne Frist.
@nicht-modelliert 20000164/p11@LWI40003154/abs4: Einschau der Behörde; Befugnis.
@nicht-modelliert 20000164/p11@LWI40003154/abs5: Gebarungskontrolle des Stadtrechnungshofs; Zuständigkeit.
@nicht-modelliert 20000164/p12@LWI40003155/abs1: Anforderungen und Pflichten der Organe; keine Frist.
@nicht-modelliert 20000164/p12@LWI40003155/abs2: Entschädigung und Ehrenamt; keine Zahl.
@nicht-modelliert 20000164/p12@LWI40003155/abs3: Höhe der Entschädigung durch die Behörde.
@nicht-modelliert 20000164/p12@LWI40003155/abs4: Bekanntgabe jeder personellen Änderung; der Text nennt keine Frist (siehe Befunde).
@nicht-modelliert 20000164/p12@LWI40003155/abs5: Sinngemäße Geltung für leitende Angestellte.
@nicht-modelliert 20000164/p12@LWI40003155/abs7: Abberufung ohne Frist.
@nicht-modelliert 20000164/p13@LWI40003156/abs1: Voraussetzungen für die Bestellung eines Kommissärs.
@nicht-modelliert 20000164/p13@LWI40003156/abs2/satz1: Übergang der Befugnisse auf den Kommissär; Rechtsfolge ohne Frist.
@nicht-modelliert 20000164/p13@LWI40003156/abs2/satz3: Befugnis des Kommissärs zur Bestellung innerhalb der Frist des Satzes 2.
@nicht-modelliert 20000164/p13@LWI40003156/abs2/satz4: Sinngemäße Geltung von § 8.
@nicht-modelliert 20000164/p13@LWI40003156/abs3: Entschädigung; keine Zahl.
@nicht-modelliert 20000164/p13@LWI40003156/abs4: Abberufung eines säumigen Kommissärs; keine eigene Frist.
@nicht-modelliert 20000164/p14@LWI40003157/abs1: Änderung der Satzung durch Kommissär oder Organe; Zuständigkeit.
@nicht-modelliert 20000164/p14@LWI40003157/abs2/satz1: Auftrag der Behörde; die Frist rechnet Satz 2.
@nicht-modelliert 20000164/p14@LWI40003157/abs3: Parteistellung der Stiftung.
@nicht-modelliert 20000164/p14@LWI40003157/abs4: Antrag auf Genehmigung und Vermerk; Form.
@nicht-modelliert 20000164/p23@LWI40003166/abs2: Inhalt der Fondssatzung; Formvorschrift.
@nicht-modelliert 20000164/p23@LWI40003166/abs3: Sinngemäße Geltung der §§ 5 und 7 Abs 3.
@nicht-modelliert 20000164/p23@LWI40003166/abs4: Genehmigung, Parteistellung und Versagungsgründe.
@nicht-modelliert 20000164/p23@LWI40003166/abs5: Ausfertigung nach Rechtskraft; Form.
@nicht-modelliert 20000164/p24@LWI40012561/abs1: Vorschlag der Fondsorgane mit der Satzung und Einverständnis; keine eigene Frist.
@nicht-modelliert 20000164/p24@LWI40012561/abs2/satz1: Erstmalige Bestellung durch die Fondsbehörde.
@nicht-modelliert 20000164/p24@LWI40012561/abs2/satz2: Bestellung der vorgeschlagenen Personen, wenn sie die Voraussetzungen erfüllen.
@nicht-modelliert 20000164/p24@LWI40012561/abs3: Ende der Tätigkeit des Fondskurators; Ereignis.
@nicht-modelliert 20000164/p27@LWI40003170/abs1: Anlage des Fondsvermögens und Nachweis; keine Frist.
@nicht-modelliert 20000164/p27@LWI40003170/abs2: Belastung und Veräußerung mit Genehmigung; keine Frist.
@nicht-modelliert 20000164/p27@LWI40003170/abs3/satz2: Mindestinhalt des Rechnungsabschlusses; Form.
@nicht-modelliert 20000164/p27@LWI40003170/abs3/satz3: Tätigkeitsbericht als Beilage; Form.
@nicht-modelliert 20000164/p27@LWI40003170/abs3/satz4: Überprüfung bei Zweifeln; Befugnis.
@nicht-modelliert 20000164/p27@LWI40003170/abs3a: Berichtspflicht der Abschlussprüferin oder des Abschlussprüfers; keine Frist.
@nicht-modelliert 20000164/p27@LWI40003170/abs4: Einschau der Behörde; Befugnis.
@nicht-modelliert 20000164/p27@LWI40003170/abs5: Gebarungskontrolle des Stadtrechnungshofs; Zuständigkeit.
@nicht-modelliert 20000164/p28@LWI40003171/abs1: Anforderungen und Pflichten der Fondsorgane.
@nicht-modelliert 20000164/p28@LWI40003171/abs2: Entschädigung und Ehrenamt; keine Zahl.
@nicht-modelliert 20000164/p28@LWI40003171/abs3: Höhe der Entschädigung durch die Behörde.
@nicht-modelliert 20000164/p28@LWI40003171/abs4: Bekanntgabe personeller Änderungen; ohne Frist.
@nicht-modelliert 20000164/p28@LWI40003171/abs5: Sinngemäße Geltung für leitende Angestellte.
@nicht-modelliert 20000164/p28@LWI40003171/abs7: Abberufung ohne Frist.
@nicht-modelliert 20000164/p29@LWI40003172/abs1: Voraussetzungen für die Bestellung eines Fondskommissärs.
@nicht-modelliert 20000164/p29@LWI40003172/abs2/satz1: Übergang der Befugnisse; Rechtsfolge ohne Frist.
@nicht-modelliert 20000164/p29@LWI40003172/abs2/satz3: Befugnis zur Bestellung innerhalb der Frist des Satzes 2.
@nicht-modelliert 20000164/p29@LWI40003172/abs2/satz4: Sinngemäße Geltung von § 24.
@nicht-modelliert 20000164/p29@LWI40003172/abs3: Entschädigung; keine Zahl.
@nicht-modelliert 20000164/p29@LWI40003172/abs4: Abberufung eines säumigen Kommissärs; keine eigene Frist.
@nicht-modelliert 20000164/p30@LWI40003173/abs1: Änderung der Fondssatzung; Zuständigkeit.
@nicht-modelliert 20000164/p30@LWI40003173/abs2/satz1: Auftrag der Behörde; die Frist rechnet Satz 2.
@nicht-modelliert 20000164/p30@LWI40003173/abs3: Parteistellung des Fonds.
@nicht-modelliert 20000164/p30@LWI40003173/abs4: Antrag auf Genehmigung und Vermerk; Form.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wiener Landes-Stiftungs- und Fondsgesetz: Fristen des Kurators, der Organe und des Kommissärs, Höchstfrist für Organe, Abschlussprüfung über einer Million Euro | `kurator_drei_monate_beispiel`, `abschluss_ende_juni`, `aufforderung_hoechstfrist`, `abschlusspruefung_grenze`

namespace AustrianLawLean.WrSFG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.SpaetestesEnde2020 (beruehrt spaetestens)

/-- Die Fristen dieses Moduls; die Fonds-Fälle (§§ 23, 29, 30) haben dieselben Zahlen wie die Stiftungsfälle (§§ 7, 13, 14). -/
inductive Frist where
  /-- § 7 Abs 1: Vorlage der Stiftungssatzung „binnen drei Monaten ab seiner Bestellung“. -/
  | kuratorSatzung
  /-- § 8 Abs 2: „binnen drei Monaten andere, geeignete Personen vorzuschlagen“ (Vorschlag nach Auftrag). -/
  | neuerVorschlag
  /-- § 7 Abs 6: „binnen drei Monaten nach Eintritt der Rechtskraft dieses Bescheides“ (Satzung nach Versagung). -/
  | satzungNachVersagung
  /-- § 13 Abs 2: „binnen acht Wochen nach seiner Bestellung“ (Vorschlag des Stiftungskommissärs). -/
  | kommissaerVorschlag
  /-- § 14 Abs 2: „innerhalb von acht Wochen nach“ dem Auftrag der Behörde (Satzungsänderung durch die Organe). -/
  | satzungAuftrag
  /-- § 23 Abs 1: Vorlage der Fondssatzung „binnen drei Monaten ab seiner Bestellung“. -/
  | fondsSatzung
  /-- § 29 Abs 2: Vorschlag des Fondskommissärs „binnen acht Wochen nach seiner Bestellung“. -/
  | fondsKommissaerVorschlag
  /-- § 30 Abs 2: Satzungsänderung durch die Fondsorgane „innerhalb von acht Wochen nach“ dem Auftrag. -/
  | fondsSatzungAuftrag
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Fassung gilt, die das Modell kennt (Index: 1. Jänner 2014; § 8 und § 24 ab 14. April 2018). Für frühere Ereignisse `offen`. -/
def Frist.fassungStichtag : Frist → Datum
  | .neuerVorschlag => ⟨2018, 4, 14⟩
  | _ => ⟨2014, 1, 1⟩

/-- @key 20000164/p7@LWI40003150/abs1
    @key 20000164/p7@LWI40003150/abs6
    @key 20000164/p8@LWI40012560/abs2/satz3
    @key 20000164/p13@LWI40003156/abs2/satz2
    @key 20000164/p14@LWI40003157/abs2/satz2
    @key 20000164/p23@LWI40003166/abs1
    @key 20000164/p23@LWI40003166/abs6
    @key 20000164/p24@LWI40012561/abs2/satz3
    @key 20000164/p29@LWI40003172/abs2/satz2
    @key 20000164/p30@LWI40003173/abs2/satz2
    Das rechnerische Ende: drei Kalendermonate (§ 7 Abs 1, § 8 Abs 2, § 7 Abs 6, § 23 Abs 1), acht Wochen (§ 13 Abs 2, § 14 Abs 2, § 29 Abs 2,
    § 30 Abs 2) als 56 Tage. -/
def Frist.rechnerischesEnde : Frist → Datum → Datum
  | .kuratorSatzung, d => d.plusMonate 3
  | .neuerVorschlag, d => d.plusMonate 3
  | .satzungNachVersagung, d => d.plusMonate 3
  | .kommissaerVorschlag, d => d.plusTage 56
  | .satzungAuftrag, d => d.plusTage 56
  | .fondsSatzung, d => d.plusMonate 3
  | .fondsKommissaerVorschlag, d => d.plusTage 56
  | .fondsSatzungAuftrag, d => d.plusTage 56

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn die Frist am Tag `ereignis` beginnt. Vor `fassungStichtag` `offen` (Fassung nicht gelesen),
    bei einer Frist, die in die Zeit vom 22. März bis 30. April 2020 reicht, `ja` bis zum rechnerischen Ende,
    danach `offen` bis zum spätestmöglichen Tag und dann `nein`; sonst `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen Ende, dazwischen `offen` (Lesart, siehe Kopf). -/
def rechtzeitig (f : Frist) (ereignis tag : Datum) : Wertung :=
  let ende := f.rechnerischesEnde ereignis
  if Datum.lt ereignis f.fassungStichtag then .offen
  else if beruehrt ereignis f.rechnerischesEnde then
    (if Datum.le tag ende then .ja
     else if Datum.le tag (spaetestens ereignis f.rechnerischesEnde) then .offen else .nein)
  else rechtzeitigMitOderOhneVerschiebung ende tag

/-- @key 20000164/p11@LWI40003154/abs3/satz1
    @key 20000164/p27@LWI40003170/abs3/satz1
    Die Rechnungslegung über das Kalenderjahr `jahr` ist „bis Ende Juni eines jeden Jahres“ vorzulegen (§ 11 Abs 3, § 27 Abs 3): der 30. Juni des Folgejahres. -/
def abschlussEnde (jahr : Nat) : Datum := ⟨jahr + 1, 6, 30⟩

/-- Ob der Rechnungsabschluss am Tag `tag` rechtzeitig ist (Stiftung § 11 Abs 3, Fonds § 27 Abs 3), mit oder ohne Verschiebung auf einen Werktag.
    Für das Jahr 2019 (Frühjahr 2020, siehe Kopf) nach dem 30. Juni 2020 `offen`, nach dem spätestmöglichen Tag `nein`. -/
def abschlussRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if Datum.lt (abschlussEnde jahr) ⟨2014, 1, 1⟩ then .offen
  else if jahr = 2019 then
    (if Datum.le tag (abschlussEnde jahr) then .ja
     else if Datum.le tag (spaetestens ⟨2019, 12, 31⟩ (fun _ => abschlussEnde jahr)) then .offen else .nein)
  else rechtzeitigMitOderOhneVerschiebung (abschlussEnde jahr) tag

/-- @key 20000164/p12@LWI40003155/abs6
    @key 20000164/p28@LWI40003171/abs6
    § 12 Abs 6 und § 28 Abs 6: die Frist, die die Behörde Organen setzt, darf „einer vier Wochen nicht übersteigenden Frist“ entsprechen, also höchstens 28 Tage. `ja` bis 28 Tage, `nein` darüber. -/
def aufforderungHoechstfrist (tage : Nat) : Wertung :=
  if tage ≤ 28 then .ja else .nein

/-- @key 20000164/p11@LWI40003154/abs2a
    @key 20000164/p27@LWI40003170/abs2a
    § 11 Abs 2a (Stiftungen) und § 27 Abs 2a (Fonds): „Für Stiftungen mit einem Stiftungsvermögen von mehr als einer Million Euro“ ist eine
    Abschlussprüferin oder ein Abschlussprüfer zu bestellen. Das Vermögen in Cent (`Option Nat`). `ja` über einer Million Euro, `nein` bei einer
    Million oder darunter (der Abs 2a verlangt dann nichts), `offen` ohne Angabe des Vermögens. -/
def abschlusspruefungPflicht (vermoegenCent : Option Nat) : Wertung :=
  match vermoegenCent with
  | none => .offen
  | some v => if 100000000 < v then .ja else .nein

/-- Die Kurator-Frist ist drei Kalendermonate: Bestellung am 15. März 2027 (Montag) endet am 15. Juni 2027 (Dienstag), nicht am 16. Juni. -/
theorem kurator_drei_monate_beispiel :
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .nein ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 13⟩ = .ja ∧
    Frist.kuratorSatzung.rechnerischesEnde ⟨2027, 3, 15⟩ ≠ (⟨2027, 3, 15⟩ : Datum).plusTage 90 := by
  decide +kernel

/-- Ein Ereignis vor der Fassung, die das Modell kennt, ist `offen`: Für den Vorschlag der Organe (§ 8 Abs 2) ist die Fassung seit 14. April 2018 gelesen, die ältere nicht. -/
theorem vor_fassungStichtag_offen :
    rechtzeitig .neuerVorschlag ⟨2017, 6, 1⟩ ⟨2017, 8, 1⟩ = .offen ∧
    rechtzeitig .neuerVorschlag ⟨2018, 6, 1⟩ ⟨2018, 8, 1⟩ = .ja := by
  decide +kernel

/-- Der Rechnungsabschluss 2026 ist bis 30. Juni 2027 (Mittwoch) vorzulegen: `ja` am 30. Juni, `nein` am 1. Juli; vor 2014 `offen`. -/
theorem abschluss_ende_juni :
    abschlussRechtzeitig 2026 ⟨2027, 6, 30⟩ = .ja ∧
    abschlussRechtzeitig 2026 ⟨2027, 7, 1⟩ = .nein ∧
    abschlussRechtzeitig 2027 ⟨2028, 6, 30⟩ = .ja ∧
    abschlussRechtzeitig 2027 ⟨2028, 7, 1⟩ = .nein ∧
    abschlussRechtzeitig 2019 ⟨2020, 6, 30⟩ = .ja ∧
    abschlussRechtzeitig 2019 ⟨2020, 7, 1⟩ = .offen ∧
    abschlussRechtzeitig 2019 ⟨2020, 8, 10⟩ = .offen ∧
    abschlussRechtzeitig 2019 ⟨2020, 8, 11⟩ = .nein ∧
    abschlussRechtzeitig 2018 ⟨2019, 7, 2⟩ = .nein ∧
    abschlussRechtzeitig 2010 ⟨2011, 6, 30⟩ = .offen := by
  decide +kernel

/-- Die Höchstfrist für Organe: 28 Tage zulässig, 29 Tage nicht. -/
theorem aufforderung_hoechstfrist :
    aufforderungHoechstfrist 28 = .ja ∧
    aufforderungHoechstfrist 29 = .nein := by
  decide +kernel

/-- Die Grenze der Abschlussprüfung: eine Million Euro genau (100 000 000 Cent) verlangt sie nicht, ein Cent mehr verlangt sie; ohne Angabe `offen`. -/
theorem abschlusspruefung_grenze :
    abschlusspruefungPflicht (some 100000000) = .nein ∧
    abschlusspruefungPflicht (some 100000001) = .ja ∧
    abschlusspruefungPflicht none = .offen := by
  decide +kernel

/-- Beide Seiten der Grenze für die übrigen Fristen ab Montag, 1. März 2027: drei Monate enden am 1. Juni, acht Wochen am 26. April. -/
theorem wrlsfg_grenzen_uebrige :
    rechtzeitig .neuerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ rechtzeitig .neuerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    rechtzeitig .satzungNachVersagung ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ rechtzeitig .satzungNachVersagung ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    rechtzeitig .fondsSatzung ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ rechtzeitig .fondsSatzung ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    rechtzeitig .kommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ rechtzeitig .kommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    rechtzeitig .fondsKommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ rechtzeitig .fondsKommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    rechtzeitig .fondsSatzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ rechtzeitig .fondsSatzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- Frühjahr 2020: bis zum rechnerischen Ende `ja`, danach `offen`, nach dem spätestmöglichen Tag (1. August 2020, Samstag, also
    3. August) `nein`. -/
theorem wrlsfg_fruehjahr_2020 :
    rechtzeitig .kuratorSatzung ⟨2020, 1, 10⟩ ⟨2020, 2, 1⟩ = .ja ∧ rechtzeitig .kuratorSatzung ⟨2020, 1, 10⟩ ⟨2020, 4, 20⟩ = .offen ∧
    rechtzeitig .kuratorSatzung ⟨2020, 1, 10⟩ ⟨2020, 8, 3⟩ = .offen ∧ rechtzeitig .kuratorSatzung ⟨2020, 1, 10⟩ ⟨2020, 8, 4⟩ = .nein := by
  decide +kernel

-- Ereignis am ersten Tag der Fassung wird gerechnet; im Frühjahr 2020 ist das rechnerische Ende selbst noch rechtzeitig.
example : rechtzeitig .kuratorSatzung Frist.kuratorSatzung.fassungStichtag Frist.kuratorSatzung.fassungStichtag = .ja := by decide +kernel
example : rechtzeitig .kuratorSatzung ⟨2020, 1, 10⟩ ⟨2020, 4, 10⟩ = .ja := by decide +kernel
-- Rechnungsabschluss: Jahre vor 2013 sind nicht gerechnet, 2013 schon.
example : abschlussRechtzeitig 2012 ⟨2013, 6, 30⟩ = .offen ∧ abschlussRechtzeitig 2013 ⟨2014, 6, 30⟩ = .ja := by decide +kernel

end AustrianLawLean.WrSFG.Fristen
