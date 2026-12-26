import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenexekutionsordnung: Exekutionstitel, Verfahrensweg und Hemmung der Einbringung (§§ 3, 4 AbgEO; §§ 227, 229, 230 BAO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO, Gesetzesnummer `10003825`) § 3
(`NOR40218045`) und § 4 (`NOR40218046`).

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Bundesabgabenordnung (BAO, Gesetzesnummer `10003940`) § 227
(`NOR40246311`), § 228 (`NOR40145079`), § 229 (`NOR40145080`) und § 230 (`NOR40246313`).

Eine Abfrage der AbgEO mit `--datum 2027-06-01` liefert dieselbe Liste von Bestimmungen und
Dokumentnummern wie die Abfrage vom 10. Dezember 2026; `ris.py aenderungen` meldet keine kundgemachte Änderung der AbgEO
ab 2027. **Künftige Fassung der BAO:** Für § 227 BAO gibt es ab 1. Jänner 2027 eine neue Dokumentnummer (`NOR40274686`,
Fassung bis 31. Dezember 2026: `NOR40246311`); der Textvergleich beider Fassungen zeigt nur eine Änderung in Abs 4 lit a
(der Verweis „§ 98 Abs. 2“ wird „§ 99 Abs. 3“, BGBl. I Nr. 97/2025, Art. 13 Z 21; in Kraft ab 1. Jänner 2027 nach § 323 Abs 88
BAO). Abs 2 (Mahnfrist, Zustellungsvermutung), den dieses Modul rechnet, ist unverändert. Den Verweis in Abs 4 lit a bildet
das Modul in beiden Fassungen ab (`verweisLitA`); er zeigt ab 2027 auf eine andere Regel als bisher (Issue #388, siehe
„Spannungen“). Die Abfrage mit `--datum 2028-01-01` liefert für § 227 weiter `NOR40274686`. Für § 229 und § 230 BAO (und
§ 108 BAO) gibt es keine künftige Fassung.

Die AbgEO regelt, wie die Abgabenbehörde fällige Abgaben zwangsweise einbringt. Dieses Modul zeigt die Weichen davor:
Was ist der Titel (Rückstandsausweis), welche Vollstreckungsart darf die Abgabenbehörde selbst durchführen, und wann darf
sie sie nicht einleiten oder fortsetzen (Hemmung der Einbringung).

Zitate:
* **§ 3 Abs 2 AbgEO:** „Eine Vollstreckung auf bewegliche körperliche Sachen, auf grundbücherlich nicht sichergestellte
  Geldforderungen und auf Ansprüche auf Herausgabe und Leistung beweglicher körperlicher Sachen kann im
  abgabenbehördlichen oder gerichtlichen Vollstreckungsverfahren durchgeführt werden.“
* **§ 3 Abs 3 AbgEO:** „Bei allen übrigen Vollstreckungsarten ist nur ein gerichtliches Vollstreckungsverfahren
  zulässig. Die Durchführung eines solchen Verfahrens schließt die gleichzeitige Durchführung eines abgabenbehördlichen
  oder gerichtlichen Vollstreckungsverfahrens gemäß Abs. 2 nicht aus.“
* **§ 4 AbgEO:** „Als Exekutionstitel für die Vollstreckung von Abgabenansprüchen kommen die über Abgaben ausgestellten
  Rückstandsausweise in Betracht.“
* **§ 229 BAO:** „Als Grundlage für die Einbringung ist über die vollstreckbar gewordenen Abgabenschuldigkeiten ein
  Rückstandsausweis elektronisch oder in Papierform auszustellen. Dieser hat Namen und Anschrift des Abgabepflichtigen,
  den Betrag der Abgabenschuld, zergliedert nach Abgabenschuldigkeiten, und den Vermerk zu enthalten, daß die
  Abgabenschuld vollstreckbar geworden ist (Vollstreckbarkeitsklausel). Der Rückstandsausweis ist Exekutionstitel für das
  finanzbehördliche und gerichtliche Vollstreckungsverfahren.“
* **§ 227 Abs 2 BAO:** „Die Mahnung wird durch Zustellung eines Mahnschreibens (Mahnerlagscheines) vollzogen, in dem der
  Abgabepflichtige unter Hinweis auf die eingetretene Vollstreckbarkeit aufgefordert wird, die Abgabenschuld binnen zwei
  Wochen, von der Zustellung an gerechnet, zu bezahlen (Mahnklausel). Ein Nachweis der Zustellung des Mahnschreibens ist
  nicht erforderlich; bei Postversand wird die Zustellung des Mahnschreibens am dritten Tag nach der Aufgabe zur Post
  vermutet.“
* **§ 227 Abs 4 lit a BAO** (Fassung bis 31. Dezember 2026, `NOR40246311`): „Eine Mahnung ist nicht erforderlich, a) wenn dem
  Abgabepflichtigen spätestens eine Woche vor dem Eintritt der Fälligkeit oder, wenn eine Mahnung bis dahin nicht erfolgt sein
  sollte, spätestens eine Woche vor dem Ablauf einer gesetzlich zustehenden oder durch Bescheid zuerkannten Zahlungsfrist eine
  Verständigung (Buchungsmitteilung, Lastschriftanzeige) zugesendet wurde, die ihn über Art, Höhe und Zeitpunkt der
  Zahlungsverpflichtung unterrichtet oder der Abgabepflichtige auf elektronischem Wege (§ 98 Abs. 2) davon in Kenntnis gesetzt
  wurde, dass auf dem Abgabenkonto Buchungen erfolgt sind;“ Fassung ab 1. Jänner 2027 (`NOR40274686`) gleich, nur „auf
  elektronischem Wege (§ 99 Abs. 3)“. § 228 Satz 2 BAO verweist ab 2027 ebenso auf „(§ 99 Abs. 3)“ (`NOR40274687`, bis 31. Dezember
  2026 „(§ 98 Abs. 2)“, `NOR40145079`; BGBl. I Nr. 97/2025, Art. 13 Z 22).
* **§ 98 Abs 2 Satz 1 BAO** (Fassung bis 31. Dezember 2026, `NOR40269939`; Abs 2 entfällt ab 1. Jänner 2027): „Elektronisch
  zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind.“
* **§ 99 Abs 3 und Abs 4 Satz 1 BAO** in der Fassung BGBl. I Nr. 97/2025, Art. 13 Z 14 (ab 1. Jänner 2027, `NOR40274642`; im RIS
  steht der Paragraf erst ab diesem Tag, Abfragen mit `--datum 2025-01-01` und `2026-12-31` finden nichts): „(3) Zustellungen im
  Zusammenhang mit der Erstattung von Vorsteuerbeträgen in einem anderen Mitgliedstaat gemäß § 21 Abs. 11 UStG 1994 haben unabhängig vom Vorliegen einer Zustimmung elektronisch zu erfolgen. Sollte im
  Zeitpunkt der Entscheidung die Teilnahme des Empfängers an FinanzOnline nicht gegeben sein, ist die Entscheidung physisch
  zuzustellen. (4) Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen Verfügungsbereich
  des Empfängers gelangt sind.“
* **§ 230 Abs 1 BAO:** „Wenn eine vollstreckbar gewordene Abgabenschuldigkeit gemäß § 227 eingemahnt werden muß, dürfen
  Einbringungsmaßnahmen erst nach ungenütztem Ablauf der Mahnfrist eingeleitet werden. Ferner dürfen, wenn die
  Abgabenbehörde eine Abgabenschuldigkeit einmahnt, ohne daß dies erforderlich gewesen wäre, innerhalb der Mahnfrist
  Einbringungsmaßnahmen weder eingeleitet noch fortgesetzt werden.“
* **§ 230 Abs 2 BAO:** „Während einer gesetzlich zustehenden oder durch Bescheid zuerkannten Zahlungsfrist dürfen
  Einbringungsmaßnahmen nicht eingeleitet oder fortgesetzt werden.“
* **§ 230 Abs 3 BAO:** „Wurde ein Ansuchen um Zahlungserleichterungen (§ 212 Abs. 1) vor dem Ablauf der für die
  Entrichtung einer Abgabe zur Verfügung stehenden Frist oder während der Dauer eines diese Abgabe betreffenden
  Zahlungsaufschubes im Sinn des § 212 Abs. 2 zweiter Satz eingebracht, so dürfen Einbringungsmaßnahmen bis zur
  Erledigung des Ansuchens nicht eingeleitet werden; dies gilt nicht, wenn es sich bei der Zahlungsfrist um eine
  Nachfrist gemäß § 212 Abs. 3 erster oder zweiter Satz handelt.“
* **§ 230 Abs 4 BAO:** „Wurde ein Ansuchen um Zahlungserleichterungen nach dem im Abs. 3 bezeichneten Zeitpunkt
  eingebracht, so kann die Abgabenbehörde dem Ansuchen aufschiebende Wirkung hinsichtlich der Maßnahmen zur Einbringung
  zuerkennen“ […]
* **§ 230 Abs 5 BAO:** „Wurden Zahlungserleichterungen bewilligt, so dürfen Einbringungsmaßnahmen während der Dauer des
  Zahlungsaufschubes weder eingeleitet noch fortgesetzt werden. Erlischt eine bewilligte Zahlungserleichterung infolge
  Nichteinhaltung eines Zahlungstermines oder infolge Nichterfüllung einer in den Bewilligungsbescheid aufgenommenen
  Bedingung (Terminverlust), so sind Einbringungsmaßnahmen hinsichtlich der gesamten vom Terminverlust betroffenen
  Abgabenschuld zulässig.“ […]
* **§ 230 Abs 6 BAO:** „Wurde ein Antrag auf Aussetzung der Einhebung gestellt, so dürfen Einbringungsmaßnahmen
  hinsichtlich der davon nach Maßgabe des § 212 a Abs. 1, 2 lit. b, 2a und 3 letzter Satz betroffenen Abgaben bis zu
  seiner Erledigung weder eingeleitet noch fortgesetzt werden.“
* **§ 230 Abs 7 BAO:** „Kommen während der Zeit, in der gemäß Abs. 1 bis 6 Einbringungsmaßnahmen nicht eingeleitet oder
  fortgesetzt werden dürfen Umstände hervor die die Einbringung einer Abgabe gefährden oder zu erschweren drohen, so
  dürfen Einbringungsmaßnahmen durchgeführt werden, wenn spätestens bei Vornahme der Vollstreckungshandlung ein Bescheid
  zugestellt wird, der die Gründe der Gefährdung oder Erschwerung der Einbringung anzugeben hat (Vollstreckungsbescheid).
  Mit der Zustellung dieses Bescheides treten bewilligte Zahlungserleichterungen außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §4" --gericht Vwgh --text` (neun Rechtssätze) und `ris.py judikatur "BAO §230"
--gericht Vwgh --text` (die ersten zehn von 54); beide Fragen betreffen Verwaltungsrecht, daher der VwGH. Zu § 3 AbgEO
gibt es bei den abgefragten Normen keinen Rechtssatz, der den Verfahrensweg betrifft.
* **VwGH 2000/15/0141** (ECLI:AT:VWGH:2002:2000150141.X01), im Wortlaut: »Rückstandsausweise bilden als Exekutionstitel die
  Grundlage der finanzbehördlichen und gerichtlichen Vollstreckung. Sie sind öffentliche Urkunden über Bestand und
  Vollstreckbarkeit von Abgabeschulden, nicht aber Bescheide«.
* **VwGH 96/17/0454** (ECLI:AT:VWGH:1997:1996170454.X01), im Wortlaut: »Der Rückstandsausweis muß die Person des
  Verpflichteten sowie die Art und den Umfang der geschuldeten Leistung eindeutig bezeichnen.«
* **VwGH Ra 2019/16/0154** (ECLI:AT:VWGH:2019:RA2019160154.L01), im Wortlaut: »Nach dem eindeutigen und
  unmissverständlichen Wortlaut des § 230 Abs. 3 BAO entfaltet ein Ansuchen um Zahlungserleichterung nur dann die Wirkung
  der Hemmung von Einbringungsmaßnahmen und damit nach dem ebenso eindeutigen Wortlaut des § 217 Abs. 4 lit. b BAO die
  Wirkung, dass Säumniszuschläge für Abgabenschuldigkeiten insoweit nicht zu entrichten sind, wenn das Ansuchen um
  Zahlungserleichterungen vor dem Ablauf der für die Entrichtung einer Abgabe zur Verfügung stehenden Frist eingebracht
  wurde.« (So auch Ra 2022/13/0076, ECLI:AT:VWGH:2024:RA2022130076.L03.)
* **VwGH Ro 2019/16/0001** (ECLI:AT:VWGH:2020:RO2019160001.J06), im Wortlaut: »Die Bestimmung des § 230 Abs. 6 BAO
  bewirkt noch keinen Zahlungsaufschub, sondern hemmt lediglich die Einbringung.«
* **VwGH Ra 2020/16/0158** (ECLI:AT:VWGH:2021:RA2020160158.L03), im Wortlaut: »Die mit dem Antrag auf Aussetzung
  verbundene Wirkung der Hemmung der Einbringung nach § 230 Abs. 6 BAO besteht ab dem Zeitpunkt der Antragstellung«.

* **VwGH 85/14/0127** (ECLI:AT:VWGH:1985:1985140127.X04), im Wortlaut: »Das Gesetz selbst unterstreicht den bloßen
  Mitteilungscharakter einer Lastschriftanzeige. Sprechen doch die §§ 227 Abs 4 lit a und 228 BAO iZm der Lastschriftanzeige von
  einer Verständigung, die den Abgabepflichtigen über Art, Höhe und Zeitpunkt der Zahlungsverpflichtung unterrichtet«. Zum
  Verweis auf die elektronische Kenntnis sagt keiner der 19 Rechtssätze zu `BAO §227` etwas (abgefragt am 10. Dezember 2026 mit
  `ris.py judikatur "BAO §227" --gericht Vwgh --anzahl 50`; die jüngsten sind von 2016).

**Anwendung (nicht im Wortlaut der Rechtssätze):** Das Modell setzt die Hemmung des Abs 6 ab dem Tag des Antrags an
(`aussetzungBeantragt`).

## Spannungen

### Ab 2027 verweist § 227 Abs 4 lit a BAO auf die Zustellung bei der Vorsteuererstattung, die Zustellregel steht nach den Materialien in § 99 Abs 4
**Art:** Materialien

**Wortlaut:** § 227 Abs 4 lit a BAO ab 1. Jänner 2027: „oder der Abgabepflichtige auf elektronischem Wege (§ 99 Abs. 3) davon in
Kenntnis gesetzt wurde, dass auf dem Abgabenkonto Buchungen erfolgt sind“ (`NOR40274686`; bis 31. Dezember 2026 „(§ 98 Abs. 2)“,
`NOR40246311`). § 99 Abs 3 BAO in der Fassung BGBl. I Nr. 97/2025 regelt „Zustellungen im Zusammenhang mit der Erstattung von
Vorsteuerbeträgen in einem anderen Mitgliedstaat gemäß § 21 Abs. 11 UStG 1994“; der Satz „Elektronisch zugestellte Dokumente gelten
als zugestellt, sobald sie in den elektronischen Verfügungsbereich des Empfängers gelangt sind“ (bis 2026 § 98 Abs 2) steht ab 2027
in § 99 Abs 4. Derselbe Verweis steht ab 2027 in § 228 Satz 2 BAO (BGBl. I Nr. 97/2025, Art. 13 Z 22).

**Materialien:** ErläutRV 294 BlgNR XXVIII. GP (Abgabenänderungsgesetz 2025), zu Art. 13 „Zu Z 10, 11 bis 15, 21, 22 und 30“,
S. 46 f.: „Zudem wird der Inhalt des bisherigen § 98 Abs. 2 in § 99 übernommen.“ In der Liste der Entsprechungen: „– § 99 Abs. 3
entspricht dem bisherigen § 1 Abs. 4 FOnErklV“ und „– § 99 Abs. 4 entspricht dem bisherigen § 98 Abs. 2“. Zu § 227 Abs 4 lit a und
§ 228 sagen die Erläuterungen nur, dass sie zu dieser Gruppe von Änderungen gehören. Der Verweis „(§ 99 Abs. 3)“ steht schon so in der
Regierungsvorlage (294 BlgNR XXVIII. GP, Art. 13 Z 21 und 22) und unverändert im BGBl. Eine Berichtigung wurde im RIS nicht gefunden
(§ 227 mit `--datum 2028-01-01`: weiter `NOR40274686`; BAO zuletzt geändert durch BGBl. I Nr. 62/2026; `ris.py aenderungen` seit
24. Mai 2026 ohne weitere Änderung der BAO).

**Modell:** `verweisLitA` gibt den Klammerausdruck beider Fassungen wieder, `stelleZustellregel` die Stelle der Zustellregel nach
den Materialien. `verweis_lit_a_spannung` zeigt: bis 2026 fallen beide zusammen, ab 2027 nicht. Ob der Verweis ab 2027 als Verweis auf
§ 99 Abs 4 zu lesen ist, entscheidet das Modell nicht; die Fälle, in denen keine Mahnung nötig ist, gibt weiter der Aufrufer an
(`Mahnung.nichtErforderlich`).

## Befunde

* **Nur bei Sachen und Geldforderungen kann die Abgabenbehörde selbst vollstrecken (`weg_beweglich`,
  `weg_liegenschaft`):** Für Fahrnis, nicht im Grundbuch sichergestellte Geldforderungen (Lohn, Konto) und Ansprüche auf
  Herausgabe beweglicher Sachen stehen beide Wege offen; für alles andere, etwa die Liegenschaft, bleibt nur das Gericht
  (`weg_gerichtlich_oder_beide`).
* **Einleiten und Fortsetzen sind nicht dasselbe (`ansuchen_haelt_nur_einleiten`):** Ein rechtzeitiges Ansuchen um
  Zahlungserleichterung hindert nach Abs 3 nur das Einleiten von Einbringungsmaßnahmen; eine schon laufende Pfändung darf
  fortgesetzt werden. Bei Bewilligung (Abs 5) und Aussetzungsantrag (Abs 6) ist auch das Fortsetzen gehemmt
  (`bewilligung_haelt_beides`). Nie ist das Fortsetzen strenger gehemmt als das Einleiten
  (`fortsetzen_gehemmt_dann_auch_einleiten`).
* **Ein Vollstreckungsbescheid hebt jede Hemmung auf, wenn die Einbringung gefährdet ist
  (`vollstreckungsbescheid_hebt_hemmung_auf`):** Gefährdung allein genügt nicht, es braucht den zugestellten Bescheid
  (`gefaehrdung_ohne_bescheid_gehemmt`).
* **Ein verspätetes Ansuchen hemmt von selbst nichts (`spaetes_ansuchen_ohne_wirkung`):** Nur die Zuerkennung der
  aufschiebenden Wirkung (Ermessen der Behörde, Abs 4, Parameter) hemmt.
* **Mahnfrist:** Die Mahnfrist läuft zwei Wochen ab der vermuteten Zustellung, das ist der dritte Tag nach der Aufgabe zur
  Post (`mahnfrist_beispiele`); am Endtag ist sie noch offen, am Tag danach abgelaufen (`mahnfrist_grenze`).
* **Der Verweis in § 227 Abs 4 lit a wechselt am 1. Jänner 2027 die Regel (`verweis_lit_a_spannung`, `fassung_lit_a_grenze`):** Bis
  31. Dezember 2026 verweist lit a auf § 98 Abs 2, die Stelle der Zustellregel für elektronisch zugestellte Dokumente; ab 1. Jänner
  2027 auf § 99 Abs 3, der die Zustellung bei der Vorsteuererstattung in einem anderen Mitgliedstaat regelt, während die Zustellregel
  nach den Materialien in § 99 Abs 4 steht (ausgewiesen: Vergleich zweier Tabellen, siehe „Spannungen“).

## Annahmen und Lesarten

* Die Mahnfrist rechnet das Modell nach den Fristregeln der BAO (§ 108: Tag des Ereignisses nicht mitgerechnet, Ende am
  Tag gleicher Benennung, Verschiebung bei Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember). § 227 Abs 2 BAO sagt
  das nicht eigens; § 108 BAO gilt für die in der BAO bestimmten Fristen. **Lesart**: Eine Rechtsprechungsstelle, die die
  Verschiebung gerade für die Mahnfrist bestätigt, wurde nicht gefunden (abgefragt: `ris.py judikatur "BAO §227"
  --gericht Vwgh`, die ersten zehn von 19 Rechtssätzen; keiner betrifft die Fristrechnung).
* Eine Mahnung, die nach § 227 Abs 4 BAO nicht erforderlich ist, steht im Modell als `nichtErforderlich`; welche Fälle das
  sind, entscheidet der Aufrufer (Abs 4 lit a bis g). Von lit a bildet das Modell nur den Verweis auf die elektronische Kenntnis
  in beiden Fassungen ab; `fassungLitA` nimmt den Tag, für den die Fassung gefragt ist, als Eingabe (ab dem 1. Jänner 2027 die
  neue). § 323 Abs 88 BAO regelt nur das Inkrafttreten; welcher Tag bei einer Verständigung vor und einer Fälligkeit nach dem
  Stichtag maßgeblich ist, entscheidet das Modell nicht.
* `aufschiebendeWirkungZuerkannt` (Abs 4) ist ein Parameter: Ob die Behörde sie zuerkennt, ist Ermessen.

## Nicht modelliert

* Die Ausstellung des Rückstandsausweises selbst (wann Abgaben vollstreckbar sind: § 226 BAO), Einwendungen gegen den
  Titel (§§ 12, 13, 15 AbgEO, siehe `AbgEO.Einstellung`), Rückstandsausweis und Vollstreckbarkeitsbestätigung für Abgaben
  der Länder und Gemeinden (§ 2 Abs 2 lit d AbgEO), das Verfahren zur Erlangung eines Vermögensverzeichnisses (§ 3 Abs 3
  Satz 3, § 31a AbgEO).
* Die Wirkung einer Zahlungserleichterung auf Verzinsung und Verjährung (§ 212 Abs 2, § 238 BAO), die Nachfrist nach § 212
  Abs 3 BAO im Einzelnen (im Modell der Fall `beantragtInNachfrist`), Sicherstellung (§ 232 BAO, siehe
  `AbgEO.Zusammentreffen`).
* Die übrigen Voraussetzungen des § 227 Abs 4 lit a BAO (Zusendung „spätestens eine Woche vor“ Fälligkeit oder Ablauf der
  Zahlungsfrist, Inhalt der Verständigung, elektronische Kenntnis im Einzelnen) und die Voraussetzungen der lit b bis g;
  `mahnungErforderlich` nimmt jede lit als Angabe.
* Der Antrag nach § 214 Abs 5 BAO, der nach § 230 Abs 4 BAO wie ein spätes Ansuchen aufschiebende Wirkung bekommen kann, und
  die Frist von zwei Wochen nach Verständigung vom Terminverlust, vor der kein Rückstandsausweis ausgestellt werden darf, wenn der
  Terminverlust nicht auf einem versäumten Zahlungstermin beruht (§ 230 Abs 5 Satz 3 BAO).
* Der Verkauf gepfändeter Sachen mit Zustimmung des Abgabenschuldners bei erheblichem Wertverlust „ungeachtet einer
  Einbringungshemmung (§ 230 BAO) und auch vor Eintritt der Vollstreckbarkeit“ (§ 41a AbgEO): Die Hemmung in `einbringung`
  gilt dafür nicht.

@nicht-modelliert 10003940/p227/abs2/satz3: Aufhebungsvermerk zu Abs 3.
@nicht-modelliert 10003825/p3/abs3/satz3: Verfahren zur Erlangung eines Vermögensverzeichnisses.
@nicht-modelliert 10003825/p3/abs4: Begriffsbestimmung des abgabenbehördlichen Vollstreckungsverfahrens.
@nicht-modelliert 10003940/p230/abs5/satz3: Frist für den Rückstandsausweis nach Terminverlust aus anderen Gründen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 AbgEO; §§ 227 bis 230 BAO, § 227 Abs 4 lit a mit §§ 98, 99 BAO (Vollstreckungsweg je Art der Forderung, Rückstandsausweis als Titel, Mahnfrist, Verweis auf die elektronische Zustellung bis 2026 und ab 2027, Hemmung der Einbringung und Vollstreckungsbescheid) | `weg_beweglich`, `weg_liegenschaft`, `weg_gerichtlich_oder_beide`, `ausweis_beispiele`, `tauglich_gdw`, `mahnfrist_beispiele`, `mahnfrist_grenze`, `fassung_lit_a_grenze`, `verweis_lit_a_spannung`, `ohne_vollstreckbarkeit_nie`, `wiederaufgelebt_ohne_abs4`

namespace AustrianLawLean.AbgEO.Vollstreckbarkeit

open AustrianLawLean.AVG.Fristen

/-! ## Verfahrensweg (§ 3 AbgEO) -/

/-- Die Art der Vollstreckung nach § 3 Abs 2 und 3 AbgEO. Die ersten drei Arten nennt Abs 2; alles andere ist
    „übrige Vollstreckungsart“ im Sinn des Abs 3. Liegenschaft und grundbücherlich sichergestellte Forderung sind
    Beispiele für Abs 3, die `uebrige` nennt den Rest (etwa Rechte). -/
inductive Art where
  /-- Bewegliche körperliche Sachen (Abs 2). -/
  | beweglicheSachen
  /-- Grundbücherlich nicht sichergestellte Geldforderungen, etwa Lohn oder Kontoguthaben (Abs 2). -/
  | geldforderungOhneGrundbuch
  /-- Ansprüche auf Herausgabe und Leistung beweglicher körperlicher Sachen (Abs 2). -/
  | herausgabeBeweglicher
  /-- Liegenschaft (Abs 3: übrige Vollstreckungsart). -/
  | liegenschaft
  /-- Grundbücherlich sichergestellte Geldforderung (Abs 3: übrige Vollstreckungsart). -/
  | forderungImGrundbuch
  /-- Sonstige Vollstreckungsarten (Abs 3). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Der Verfahrensweg: Ergebnis des § 3. -/
inductive Weg where
  /-- Abgabenbehördliches oder gerichtliches Verfahren (Abs 2). -/
  | abgabenbehoerdlichOderGerichtlich
  /-- Nur gerichtliches Verfahren (Abs 3 Satz 1). -/
  | nurGerichtlich
  deriving DecidableEq, Repr

/-- § 3 Abs 2 und 3 Satz 1 AbgEO: Welcher Weg steht für die Art der Vollstreckung offen?
    @key 10003825/p3/abs1, 10003825/p3/abs2, 10003825/p3/abs3/satz1, 10003825/p3/abs3/satz2 -/
def Art.weg : Art → Weg
  | .beweglicheSachen => .abgabenbehoerdlichOderGerichtlich
  | .geldforderungOhneGrundbuch => .abgabenbehoerdlichOderGerichtlich
  | .herausgabeBeweglicher => .abgabenbehoerdlichOderGerichtlich
  | .liegenschaft => .nurGerichtlich
  | .forderungImGrundbuch => .nurGerichtlich
  | .uebrige => .nurGerichtlich

/-- § 3 Abs 2: Fahrnis, Lohn und Konto sowie Herausgabeansprüche kann die Abgabenbehörde selbst vollstrecken. -/
theorem weg_beweglich :
    Art.weg .beweglicheSachen = .abgabenbehoerdlichOderGerichtlich ∧
    Art.weg .geldforderungOhneGrundbuch = .abgabenbehoerdlichOderGerichtlich ∧
    Art.weg .herausgabeBeweglicher = .abgabenbehoerdlichOderGerichtlich := by
  decide

/-- § 3 Abs 3: Für die Liegenschaft und die übrigen Vollstreckungsarten bleibt nur das Gericht. -/
theorem weg_liegenschaft :
    Art.weg .liegenschaft = .nurGerichtlich ∧ Art.weg .forderungImGrundbuch = .nurGerichtlich ∧
    Art.weg .uebrige = .nurGerichtlich := by
  decide

/-- Befund: Nur die drei Arten des Abs 2 stehen auch der Abgabenbehörde offen; jede andere Art ist nur gerichtlich. -/
theorem weg_gerichtlich_oder_beide (a : Art) :
    a.weg = .abgabenbehoerdlichOderGerichtlich ↔
      (a = .beweglicheSachen ∨ a = .geldforderungOhneGrundbuch ∨ a = .herausgabeBeweglicher) := by
  cases a <;> simp [Art.weg]

/-! ## Der Titel: Rückstandsausweis (§ 4 AbgEO, § 229 BAO) -/

/-- Die Angaben eines Rückstandsausweises, soweit § 229 BAO sie verlangt. Jede Angabe ist eigens zu belegen, es gibt
    keine Voreinstellung.
    @key 10003825/p4/t1 -/
structure Rueckstandsausweis where
  /-- Name und Anschrift des Abgabepflichtigen sind angegeben. -/
  nameUndAnschrift : Bool
  /-- Der Betrag ist nach Abgabenschuldigkeiten zergliedert. -/
  betragZergliedert : Bool
  /-- Der Vermerk, dass die Abgabenschuld vollstreckbar geworden ist (Vollstreckbarkeitsklausel). -/
  klausel : Bool
  deriving DecidableEq, Repr

/-- Was an einem Rückstandsausweis fehlt (§ 229 Satz 2 BAO). -/
inductive Fehlt where
  | nameUndAnschrift
  | betragZergliedert
  | klausel
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Rückstandsausweises auf die Angaben des § 229 BAO. -/
inductive Titel where
  /-- Alle Angaben des § 229 Satz 2 BAO sind vorhanden. -/
  | tauglich
  /-- Eine Angabe fehlt (die erste fehlende wird genannt). Die Folge (Einwendung nach § 13, Berichtigung nach § 15
      AbgEO) ist nicht modelliert. -/
  | mangelhaft (fehlt : Fehlt)
  deriving DecidableEq, Repr

/-- § 229 Satz 2 BAO: Der Rückstandsausweis hat Namen und Anschrift, den nach Schuldigkeiten zergliederten Betrag und
    die Vollstreckbarkeitsklausel zu enthalten.
    @key 10003940/p229/t1/satz2 -/
def Rueckstandsausweis.pruefe (r : Rueckstandsausweis) : Titel :=
  if !r.nameUndAnschrift then .mangelhaft .nameUndAnschrift
  else if !r.betragZergliedert then .mangelhaft .betragZergliedert
  else if !r.klausel then .mangelhaft .klausel
  else .tauglich

/-- Alle drei Ausgänge: Ein vollständiger Ausweis ist tauglich, ohne Klausel mangelhaft, ohne Namen und Anschrift
    mangelhaft, ohne zergliederten Betrag mangelhaft. -/
theorem ausweis_beispiele :
    Rueckstandsausweis.pruefe ⟨true, true, true⟩ = .tauglich ∧
    Rueckstandsausweis.pruefe ⟨true, true, false⟩ = .mangelhaft .klausel ∧
    Rueckstandsausweis.pruefe ⟨false, true, true⟩ = .mangelhaft .nameUndAnschrift ∧
    Rueckstandsausweis.pruefe ⟨true, false, true⟩ = .mangelhaft .betragZergliedert := by
  decide

/-- Befund: Tauglich ist ein Rückstandsausweis genau dann, wenn alle drei Angaben vorhanden sind. -/
theorem tauglich_gdw (r : Rueckstandsausweis) :
    r.pruefe = .tauglich ↔ (r.nameUndAnschrift = true ∧ r.betragZergliedert = true ∧ r.klausel = true) := by
  rcases r with ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> simp [Rueckstandsausweis.pruefe]

/-- § 229 Satz 1 und 3 BAO: Über vollstreckbar gewordene Schuldigkeiten ausgestellt, ist der taugliche Rückstandsausweis Exekutionstitel
    (`ja`); zu anderen Ausweisen sagt § 229 nichts (`offen`).
    @key 10003940/p229/t1/satz1, 10003940/p229/t1/satz3 -/
def exekutionstitel (vollstreckbar : Bool) (r : Rueckstandsausweis) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if vollstreckbar && decide (r.pruefe = .tauglich) then .ja else .offen

/-! ## Mahnung (§§ 227 Abs 1 und 4, 228 BAO) -/

/-- Weshalb die Mahnung zu prüfen ist. -/
inductive Mahnanlass where
  /-- Regelfall: die Umstände des § 227 Abs 4 lit a bis g. -/
  | regulaer (litA litB litC litD litE litF litG : Bool)
  /-- § 228: Die Schuld lebt nach Umbuchung, Rückzahlung oder Rückgängigmachung der Verbuchung wieder auf; § 227 Abs 4 gilt nicht. -/
  | wiederaufgelebt (verstaendigtEineWocheVorNachfrist : Bool)
  deriving DecidableEq, Repr

/-- § 227 Abs 1 und 4, § 228: Ist eine vollstreckbar gewordene Schuld einzumahnen? Keine Mahnung bei einem Umstand des Abs 4; bei
    wiederaufgelebten Schulden stattdessen nur bei Verständigung eine Woche vor Ablauf der Nachfrist des § 210 Abs 5.
    @key 10003940/p227/abs1, 10003940/p227/abs4/satz1, 10003940/p227/abs4/lita, 10003940/p227/abs4/litb, 10003940/p227/abs4/litc,
      @key 10003940/p227/abs4/litd, 10003940/p227/abs4/lite, 10003940/p227/abs4/litf, 10003940/p227/abs4/litg,
      @key 10003940/p228/t1/satz1, 10003940/p228/t1/satz2 -/
def mahnungErforderlich (vollstreckbar : Bool) : Mahnanlass → Bool
  | .regulaer a b c d e f g => vollstreckbar && !(a || b || c || d || e || f || g)
  | .wiederaufgelebt v => vollstreckbar && !v

/-- § 228: Für wiederaufgelebte Schulden gelten die Ausnahmen des § 227 Abs 4 nicht. -/
theorem wiederaufgelebt_ohne_abs4 (v : Bool) : mahnungErforderlich true (.wiederaufgelebt v) = !v := by
  cases v <;> rfl

/-- Jede der sieben Ausnahmen genügt; ohne eine ist zu mahnen; ohne Vollstreckbarkeit nie. -/
example :
    mahnungErforderlich true (.regulaer false false false false false false false) = true ∧
    mahnungErforderlich true (.regulaer true false false false false false false) = false ∧
    mahnungErforderlich true (.regulaer false true false false false false false) = false ∧
    mahnungErforderlich true (.regulaer false false true false false false false) = false ∧
    mahnungErforderlich true (.regulaer false false false true false false false) = false ∧
    mahnungErforderlich true (.regulaer false false false false true false false) = false ∧
    mahnungErforderlich true (.regulaer false false false false false true false) = false ∧
    mahnungErforderlich true (.regulaer false false false false false false true) = false ∧
    mahnungErforderlich false (.regulaer false false false false false false false) = false ∧
    mahnungErforderlich true (.wiederaufgelebt false) = true ∧ mahnungErforderlich true (.wiederaufgelebt true) = false ∧
    mahnungErforderlich false (.wiederaufgelebt false) = false ∧
    exekutionstitel true ⟨true, true, true⟩ = .ja ∧ exekutionstitel false ⟨true, true, true⟩ = .offen ∧
    exekutionstitel true ⟨true, true, false⟩ = .offen := by
  decide

/-! ## Mahnfrist (§ 227 Abs 2 BAO) -/

/-- Letzter Tag der Mahnfrist (§ 227 Abs 2 BAO): zwei Wochen ab der Zustellung; bei Postversand gilt die Zustellung am
    dritten Tag nach der Aufgabe zur Post als vermutet. Die Fristrechnung ist die des § 108 BAO (`bao_wie_avg`,
    Lesart, siehe Kopf).
    @key 10003940/p227/abs2/satz1, 10003940/p227/abs2/satz2 -/
def mahnfristEnde (k : Kalender) (aufgabeZurPost : Datum) : Tag :=
  fristEndeWochen k (aufgabeZurPost.toTag + 3) 2

/-- Die Mahnfrist ist am Tag `tag` abgelaufen, wenn `tag` nach ihrem Endtag liegt („ungenütztem Ablauf“, § 230 Abs 1). -/
def mahnfristAbgelaufen (k : Kalender) (aufgabeZurPost : Datum) (tag : Tag) : Bool :=
  decide (mahnfristEnde k aufgabeZurPost < tag)

/-- Beispiele (Kalender 2026/27): Aufgabe zur Post am Freitag, 4. Dezember 2026: vermutete Zustellung Montag, 7. Dezember,
    Ende Montag, 21. Dezember. Aufgabe am Mittwoch, 9. Dezember: Zustellung Samstag, 12. Dezember, das rechnerische
    Ende fällt auf Samstag, 26. Dezember (Feiertag), verschoben auf Montag, 28. Dezember. -/
theorem mahnfrist_beispiele :
    mahnfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2026 12 21 ∧
    mahnfristEnde kalender2026 ⟨2026, 12, 9⟩ = tagNr 2026 12 28 := by
  decide

/-- Grenze (§ 230 Abs 1): Am Endtag, dem 21. Dezember 2026, ist die Mahnfrist noch offen, am 22. Dezember abgelaufen. -/
theorem mahnfrist_grenze :
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 21) = false ∧
    mahnfristAbgelaufen kalender2026 ⟨2026, 12, 4⟩ (tagNr 2026 12 22) = true := by
  decide

/-! ## Verweis in § 227 Abs 4 lit a BAO: Fassung bis 2026 und ab 2027 (Issue #388) -/

/-- Die Fassung des § 227 Abs 4 lit a BAO: bis 31. Dezember 2026 (`NOR40246311`) oder ab 1. Jänner 2027 (`NOR40274686`,
    BGBl. I Nr. 97/2025, Art. 13 Z 21, Inkrafttreten nach § 323 Abs 88 BAO). -/
inductive FassungLitA where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- Welche Fassung des § 227 Abs 4 lit a BAO an einem Tag gilt: ab dem 1. Jänner 2027 die neue (§ 323 Abs 88 BAO). -/
def fassungLitA (t : Tag) : FassungLitA := if t < tagNr 2027 1 1 then .bis2026 else .ab2027

/-- Eine Stelle der BAO: Paragraph und Absatz. -/
structure Stelle where
  paragraf : Nat
  absatz : Nat
  deriving DecidableEq, Repr

/-- § 227 Abs 4 lit a BAO, Klammerausdruck nach „auf elektronischem Wege“: bis 2026 „(§ 98 Abs. 2)“, ab 2027 „(§ 99 Abs. 3)“
    (BGBl. I Nr. 97/2025, Art. 13 Z 21). Ausgewiesen: gibt den Wortlaut beider Fassungen wieder. -/
def verweisLitA : FassungLitA → Stelle
  | .bis2026 => ⟨98, 2⟩
  | .ab2027 => ⟨99, 3⟩

/-- Die Stelle der Regel „Elektronisch zugestellte Dokumente gelten als zugestellt, sobald sie in den elektronischen
    Verfügungsbereich des Empfängers gelangt sind“: bis 2026 § 98 Abs 2 BAO, ab 2027 § 99 Abs 4 BAO (BGBl. I Nr. 97/2025,
    Art. 13 Z 14; ErläutRV 294 BlgNR XXVIII. GP, S. 47: „§ 99 Abs. 4 entspricht dem bisherigen § 98 Abs. 2“). -/
def stelleZustellregel : FassungLitA → Stelle
  | .bis2026 => ⟨98, 2⟩
  | .ab2027 => ⟨99, 4⟩

/-- Stichtag des Fassungswechsels, beidseitig an der Grenze: Am 31. Dezember 2026 gilt die alte Fassung mit „(§ 98 Abs. 2)“, am
    1. Jänner 2027 die neue mit „(§ 99 Abs. 3)“. -/
theorem fassung_lit_a_grenze :
    fassungLitA (tagNr 2026 12 31) = .bis2026 ∧ fassungLitA (tagNr 2027 1 1) = .ab2027 ∧
    verweisLitA (fassungLitA (tagNr 2026 12 31)) = ⟨98, 2⟩ ∧
    verweisLitA (fassungLitA (tagNr 2027 1 1)) = ⟨99, 3⟩ := by
  decide

/-- Spannung zu Issue #388 (siehe Kopf): Bis 2026 verweist lit a genau auf die Stelle der Zustellregel; ab 2027 verweist der
    Wortlaut auf § 99 Abs 3 (Zustellung bei der Vorsteuererstattung), die Zustellregel steht nach den Materialien in § 99 Abs 4.
    Ausgewiesen: Vergleich der beiden Tabellen `verweisLitA` und `stelleZustellregel`. -/
theorem verweis_lit_a_spannung :
    verweisLitA .bis2026 = stelleZustellregel .bis2026 ∧
    verweisLitA .ab2027 ≠ stelleZustellregel .ab2027 := by
  decide

/-! ## Hemmung der Einbringung (§ 230 BAO) -/

/-- Was die Abgabenbehörde tun will: Einbringungsmaßnahmen einleiten oder eine schon begonnene fortsetzen. -/
inductive Massnahme where
  | einleiten
  | fortsetzen
  deriving DecidableEq, Repr

/-- Stand der Mahnung (§ 227, § 230 Abs 1 BAO). -/
inductive Mahnung where
  /-- Eine Mahnung ist nicht erforderlich (§ 227 Abs 4) oder keine offen. -/
  | nichtErforderlich
  /-- Die Schuld ist einzumahnen, die Mahnfrist ist aber noch nicht (ungenützt) abgelaufen, oder es wurde noch nicht
      gemahnt (Abs 1 Satz 1). -/
  | erforderlichOffen
  /-- Die erforderliche Mahnfrist ist ungenützt abgelaufen. -/
  | erforderlichAbgelaufen
  /-- Es wurde gemahnt, ohne dass es nötig war, und die Mahnfrist läuft (Abs 1 Satz 2). -/
  | unnoetigeMahnungLaeuft
  deriving DecidableEq, Repr

/-- Stand eines Ansuchens um Zahlungserleichterung (§ 230 Abs 3 bis 5, § 212 BAO). -/
inductive Erleichterung where
  /-- Kein Ansuchen und keine Bewilligung. -/
  | keine
  /-- Ansuchen vor Ablauf der Zahlungsfrist oder während eines Zahlungsaufschubs eingebracht, noch nicht erledigt
      (Abs 3). -/
  | beantragtRechtzeitig
  /-- Ansuchen nach dem Zeitpunkt des Abs 3, der Behörde hat aufschiebende Wirkung zuerkannt (Abs 4). -/
  | beantragtSpaetMitWirkung
  /-- Ansuchen nach dem Zeitpunkt des Abs 3, aufschiebende Wirkung nicht zuerkannt (Abs 4, Ermessen). -/
  | beantragtSpaetOhneWirkung
  /-- Ansuchen während einer Nachfrist nach § 212 Abs 3 BAO (Ausnahme am Ende des Abs 3). -/
  | beantragtInNachfrist
  /-- Zahlungserleichterung bewilligt, Zahlungsaufschub läuft (Abs 5 Satz 1). -/
  | bewilligt
  /-- Terminverlust: bewilligte Zahlungserleichterung erloschen (Abs 5 Satz 2). -/
  | terminverlust
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Abgabenschuld, wenn Einbringungsmaßnahmen anstehen. Keine Voreinstellungen. -/
structure Sachlage where
  /-- Die Abgabenschuldigkeit ist vollstreckbar geworden (§ 226 BAO). -/
  vollstreckbar : Bool
  /-- Stand der Mahnung. -/
  mahnung : Mahnung
  /-- Eine gesetzlich zustehende oder durch Bescheid zuerkannte Zahlungsfrist läuft (Abs 2). -/
  zahlungsfristLaeuft : Bool
  /-- Stand des Ansuchens um Zahlungserleichterung. -/
  erleichterung : Erleichterung
  /-- Ein Antrag auf Aussetzung der Einhebung ist gestellt und noch nicht erledigt (Abs 6, ab Antragstellung). -/
  aussetzungBeantragt : Bool
  /-- Es sind Umstände hervorgekommen, die die Einbringung gefährden oder zu erschweren drohen (Abs 7). -/
  gefaehrdung : Bool
  /-- Ein Vollstreckungsbescheid ist spätestens bei der Vollstreckungshandlung zugestellt (Abs 7). -/
  vollstreckungsbescheid : Bool
  deriving DecidableEq, Repr

/-- Der Grund einer Hemmung der Einbringung. -/
inductive Hemmung where
  | mahnfrist
  | zahlungsfrist
  | ansuchenZahlungserleichterung
  | aufschiebendeWirkung
  | bewilligteZahlungserleichterung
  | aussetzung
  deriving DecidableEq, Repr

/-- Der Grund, der nach Abs 1 bis 6 die Maßnahme hemmt, falls einer vorliegt (der erste in der Reihenfolge der Absätze).
    @key 10003940/p230/abs1/satz1, 10003940/p230/abs1/satz2, 10003940/p230/abs2, 10003940/p230/abs3, 10003940/p230/abs4,
      @key 10003940/p230/abs5/satz1, 10003940/p230/abs5/satz2, 10003940/p230/abs6 -/
def hemmung (s : Sachlage) (m : Massnahme) : Option Hemmung :=
  if s.mahnung = .unnoetigeMahnungLaeuft then some .mahnfrist
  else if s.mahnung = .erforderlichOffen ∧ m = .einleiten then some .mahnfrist
  else if s.zahlungsfristLaeuft = true then some .zahlungsfrist
  else if s.erleichterung = .beantragtRechtzeitig ∧ m = .einleiten then some .ansuchenZahlungserleichterung
  else if s.erleichterung = .beantragtSpaetMitWirkung then some .aufschiebendeWirkung
  else if s.erleichterung = .bewilligt then some .bewilligteZahlungserleichterung
  else if s.aussetzungBeantragt = true then some .aussetzung
  else none

/-- Ergebnis für eine Einbringungsmaßnahme. -/
inductive Einbringung where
  /-- Die Schuld ist nicht vollstreckbar: keine Einbringungsmaßnahme (§ 226 BAO). -/
  | nichtVollstreckbar
  /-- Es besteht keine Hemmung. -/
  | zulaessig
  /-- Gehemmt durch den genannten Grund. -/
  | gehemmt (grund : Hemmung)
  /-- Trotz der Hemmung zulässig, weil wegen Gefährdung ein Vollstreckungsbescheid zugestellt ist (Abs 7). -/
  | zulaessigMitVollstreckungsbescheid (grund : Hemmung)
  deriving DecidableEq, Repr

/-- § 230 Abs 1 bis 7 BAO: Darf die Maßnahme gesetzt werden?
    @key 10003940/p230/abs7/satz1 -/
def einbringung (s : Sachlage) (m : Massnahme) : Einbringung :=
  if s.vollstreckbar = false then .nichtVollstreckbar
  else match hemmung s m with
    | none => .zulaessig
    | some g =>
      if s.gefaehrdung = true ∧ s.vollstreckungsbescheid = true then .zulaessigMitVollstreckungsbescheid g
      else .gehemmt g

/-- § 230 Abs 7 Satz 2: Mit der Zustellung des Vollstreckungsbescheides treten bewilligte Zahlungserleichterungen außer Kraft.
    @key 10003940/p230/abs7/satz2 -/
def nachVollstreckungsbescheid (e : Erleichterung) (zugestellt : Bool) : Erleichterung :=
  if zugestellt && decide (e = .bewilligt) then .keine else e

/-- Eine bewilligte Erleichterung endet mit der Zustellung, andere Stände bleiben. -/
example : nachVollstreckungsbescheid .bewilligt true = .keine ∧ nachVollstreckungsbescheid .bewilligt false = .bewilligt ∧
    nachVollstreckungsbescheid .beantragtRechtzeitig true = .beantragtRechtzeitig := by
  decide

/-- Eine Grundlage ohne jede Hemmung. -/
def frei : Sachlage :=
  { vollstreckbar := true, mahnung := .nichtErforderlich, zahlungsfristLaeuft := false, erleichterung := .keine,
    aussetzungBeantragt := false, gefaehrdung := false, vollstreckungsbescheid := false }

/-- Befund: Was nicht vollstreckbar ist, wird nie eingebracht, wie auch immer der Rest liegt. -/
theorem ohne_vollstreckbarkeit_nie (s : Sachlage) (m : Massnahme) (h : s.vollstreckbar = false) :
    einbringung s m = .nichtVollstreckbar := by
  simp [einbringung, h]

/-- Befund: Ohne Hemmungsgrund ist jede Maßnahme zulässig (vorausgesetzt, die Schuld ist vollstreckbar). -/
theorem ohne_hemmung_zulaessig (s : Sachlage) (m : Massnahme) (hv : s.vollstreckbar = true)
    (h : hemmung s m = none) : einbringung s m = .zulaessig := by
  simp [einbringung, hv, h]

/-- Befund (§ 230 Abs 3 gegen Abs 5): Ein rechtzeitiges Ansuchen hindert nur das Einleiten, nicht das Fortsetzen
    schon laufender Maßnahmen. -/
theorem ansuchen_haelt_nur_einleiten :
    einbringung { frei with erleichterung := .beantragtRechtzeitig } .einleiten
        = .gehemmt .ansuchenZahlungserleichterung ∧
    einbringung { frei with erleichterung := .beantragtRechtzeitig } .fortsetzen = .zulaessig := by
  decide

/-- Befund (§ 230 Abs 5 und 6): Eine bewilligte Zahlungserleichterung und ein Aussetzungsantrag hemmen beides. -/
theorem bewilligung_haelt_beides :
    einbringung { frei with erleichterung := .bewilligt } .einleiten = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with erleichterung := .bewilligt } .fortsetzen = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with aussetzungBeantragt := true } .einleiten = .gehemmt .aussetzung ∧
    einbringung { frei with aussetzungBeantragt := true } .fortsetzen = .gehemmt .aussetzung := by
  decide

/-- Befund: Das Fortsetzen ist nie strenger gehemmt als das Einleiten: Hemmt ein Grund das Fortsetzen, hemmt er auch das
    Einleiten. -/
theorem fortsetzen_gehemmt_dann_auch_einleiten (s : Sachlage) (g : Hemmung)
    (h : hemmung s .fortsetzen = some g) : ∃ g', hemmung s .einleiten = some g' := by
  rcases s with ⟨v, m, z, e, a, ge, b⟩
  cases m <;> cases z <;> cases e <;> cases a <;>
    simp_all [hemmung]

/-- Befund (§ 230 Abs 7): Ein Vollstreckungsbescheid wegen Gefährdung hebt jede Hemmung auf (bei vollstreckbarer
    Schuld). -/
theorem vollstreckungsbescheid_hebt_hemmung_auf (s : Sachlage) (m : Massnahme) (g : Hemmung)
    (hv : s.vollstreckbar = true) (hh : hemmung s m = some g) (hg : s.gefaehrdung = true)
    (hb : s.vollstreckungsbescheid = true) :
    einbringung s m = .zulaessigMitVollstreckungsbescheid g := by
  simp [einbringung, hv, hh, hg, hb]

/-- Befund: Die Gefährdung allein genügt nicht, es braucht den zugestellten Bescheid. -/
theorem gefaehrdung_ohne_bescheid_gehemmt :
    einbringung { frei with erleichterung := .bewilligt, gefaehrdung := true } .fortsetzen
        = .gehemmt .bewilligteZahlungserleichterung ∧
    einbringung { frei with erleichterung := .bewilligt, gefaehrdung := true, vollstreckungsbescheid := true }
        .fortsetzen = .zulaessigMitVollstreckungsbescheid .bewilligteZahlungserleichterung := by
  decide

/-- Befund (§ 230 Abs 4 und 5 Satz 2, Rechtsprechung Ra 2019/16/0154): Ein verspätetes Ansuchen, ein Ansuchen in der
    Nachfrist und ein Terminverlust hemmen von selbst nichts; nur die zuerkannte aufschiebende Wirkung hemmt. -/
theorem spaetes_ansuchen_ohne_wirkung :
    einbringung { frei with erleichterung := .beantragtSpaetOhneWirkung } .einleiten = .zulaessig ∧
    einbringung { frei with erleichterung := .beantragtInNachfrist } .einleiten = .zulaessig ∧
    einbringung { frei with erleichterung := .terminverlust } .fortsetzen = .zulaessig ∧
    einbringung { frei with erleichterung := .beantragtSpaetMitWirkung } .fortsetzen = .gehemmt .aufschiebendeWirkung := by
  decide

/-- Die weiteren Ausgänge der Hemmung (Abs 1 und 2) und die Nicht-Vollstreckbarkeit: Die Mahnfrist hemmt nur das
    Einleiten, eine unnötige Mahnung beides; eine Zahlungsfrist hemmt beides; eine abgelaufene Mahnfrist hemmt nichts;
    ohne Vollstreckbarkeit geschieht nichts. -/
theorem mahnung_und_zahlungsfrist :
    einbringung { frei with mahnung := .erforderlichOffen } .einleiten = .gehemmt .mahnfrist ∧
    einbringung { frei with mahnung := .erforderlichOffen } .fortsetzen = .zulaessig ∧
    einbringung { frei with mahnung := .unnoetigeMahnungLaeuft } .fortsetzen = .gehemmt .mahnfrist ∧
    einbringung { frei with mahnung := .erforderlichAbgelaufen } .einleiten = .zulaessig ∧
    einbringung { frei with zahlungsfristLaeuft := true } .fortsetzen = .gehemmt .zahlungsfrist ∧
    einbringung { frei with vollstreckbar := false } .einleiten = .nichtVollstreckbar := by
  decide

end AustrianLawLean.AbgEO.Vollstreckbarkeit
