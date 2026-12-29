# Review baum-f (Thema F „Schulden“), 29. Dezember 2026

Stand: Commit `1f36df3c8`, drei Module, vier Seiten, zehn Bilder. Geprüft gegen den Normtext in der Fassung vom 29. Dezember 2026 (RIS; VO 1896/2006 über CELLAR; BGBl. II Nr. 386/2026). Nichts am Code geändert.

**Ergebnis: 5 × K1, 17 × K2, 7 × K3. So sollte der Branch nicht veröffentlicht werden.** Die Beträge stimmen. Die schweren Fehler liegen in den Weichen und Kästen, die die Sätze nicht prüfen.

Abkürzungen: PF = `AustrianLawLean/EO/DiagrammPfaendung.lean`, ZB = `AustrianLawLean/ZPO/DiagrammEinspruch.lean`, PK = `AustrianLawLean/IO/DiagrammPrivatkonkurs.lean`. „Belegt“ heißt: am Normtext oder an gelesener Rechtsprechung. „Vermutung“ ist eigens markiert.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Sachen: unpfändbare Dinge landen bei „schützt nicht“
PF:151–159, Bild 3.
**Dort:** Wer „Sache für den Haushalt oder für Sie persönlich?“ bejaht, wird nur noch nach bescheidener Lebensführung und Erlös gefragt (§ 250 Abs 1 Z 1). Die Frage nach Beruf, Schule, Behinderung und Haustier sieht nur, wer „nein“ sagt.
**Norm:** Z 2 (Berufsausübung), Z 4 („Haustiere, zu denen eine gefühlsmäßige Bindung besteht“), Z 6 (Lernbehelfe), Z 8 („Hilfsmittel … Behinderung … Therapie“) und Z 9 („Familienbilder …, Briefe … sowie der Ehering“) gelten unabhängig von Z 1. Ehering, Fotos und Briefe fragt kein Ast ab.
**Fall:** Goldener Ehering. „Persönlich?“ ja. „Braucht ihn ein bescheidener Haushalt, oder brächte der Verkauf fast nichts?“ nein. Ergebnis: „Offen: Diese Regel schützt nicht.“ Ebenso der Hund, der Berufslaptop, das teure Hörgerät. Die Person wehrt sich nicht.
**Vorschlag:** Zuerst für alle fragen: „Ist es der Ehering, ein Familienfoto, ein Brief, ein Haustier, oder brauchen Sie es für Beruf, Schule, Behinderung, Pflege oder Therapie?“ ja → „Unpfändbar“. Erst bei nein die Haushaltsfrage. Lebensmittel, Heizstoff und Bargeld in eine eigene Zeile. Beim Bargeld dazu: „nur wenn Ihr Einkommen Pfändungsschutz hat, und nur bis zum nächsten Zahltag“ (Z 5).

### K1-2 Konto: Arbeitslosengeld, Krankengeld, Unterhalt gelten als ungeschützt
PF:105 und :119, Bild 2.
**Dort:** „Kommt dorthin Lohn, Pension oder eine Beihilfe?“ nein → „Offen: Dieser Schutz hilft nicht.“
**Norm:** § 292i Abs 1 gilt für alle „beschränkt pfändbaren Geldforderungen“. Nach § 290a Abs 1 sind das auch Krankengeld, Reha-Geld, Wochengeld, Kinderbetreuungsgeld als Einkommensersatz, Arbeitslosengeld, Notstandshilfe, erhaltener Unterhalt und Schadenersatzrenten. Nach LG für ZRS Wien 47 R 173/20v gilt § 292i auch für einmalige Vergütungen Selbständiger (§ 291e).
**Fall:** Arbeitslosengeld geht auf das gepfändete Konto. Es ist weder Lohn noch Pension noch „Beihilfe“. Die Person stellt keinen Antrag, nach 14 Tagen zahlt die Bank, das Existenzminimum ist weg.
**Vorschlag:** „Kommt dorthin Einkommen (Lohn, Pension, Arbeitslosen- oder Krankengeld, Wochen- oder Kindergeld, Unterhalt) oder eine Beihilfe?“ Der Nein-Kasten zusätzlich: „Nicht sicher? Trotzdem Antrag stellen.“

### K1-3 „Unpfändbar“: kein Hinweis auf das Konto, falscher Rechtsbehelf
PF:106 und :120, Bild 2 („unpf“).
**Dort:** „Ist das Geld schon auf Ihrem gepfändeten Konto?“ nein, Familienbeihilfe, nicht für den Zweck: „Unpfändbar. Wird trotzdem gepfändet: binnen 14 Tagen ab Kenntnis Abhilfe beim Exekutionsgericht verlangen.“
**Norm, erstens:** Die Unpfändbarkeit des § 290 gilt für die Forderung. Liegt das Geld auf einem gepfändeten Konto, braucht es einen Antrag (§ 292i; für Unpfändbares entsprechend, LG 47 R 173/20v), und die Bank zahlt nach 14 Tagen (§ 292i Abs 2).
**Fall:** Die Beihilfe kommt nächste Woche auf das gepfändete Konto. Richtige Antwort auf die erste Frage ist „nein“. Die Person liest „Unpfändbar“, tut nichts und verliert das Geld.
**Norm, zweitens:** § 68 ist die Beschwerde gegen „einen Vorgang des Exekutionsvollzugs“. Eine Forderung wird durch Gerichtsbeschluss gepfändet. Dagegen gibt es den Rekurs (§ 65, 14 Tage ab Zustellung), ohne diese Frist den Antrag nach § 292g Abs 1 Z 2 oder die Einstellung nach § 39 Abs 1 Z 2.
**Folge:** Wer die 14 Tage versäumt, glaubt zu spät zu sein, obwohl zwei Wege ohne Frist offen sind. Auch der Kasten „schutz“ (PF:159) nennt § 39 Abs 1 Z 2 nicht.
**Vorschlag („unpf“):** „Unpfändbar. Kommt es auf ein gepfändetes Konto: sofort Freigabe beantragen, die Bank zahlt nach 14 Tagen. Gepfändet trotzdem: Rekurs binnen 14 Tagen; auch später Einstellung beim Exekutionsgericht beantragen.“
**Vorschlag („schutz“, anhängen):** „Auch später noch: Einstellung beantragen.“

### K1-4 „Geschah das erst nach dem Urteil oder Zahlungsbefehl?“
PF:192–193 und :201, Bild 4.
**Dort:** nein → „Offen: Diese Klage hilft nicht.“
**Norm:** § 35 Abs 1 Satz 2: Bei Gerichtsentscheidungen zählt, „bis zu welchem der Verpflichtete von den bezüglichen Tatsachen im vorausgegangenen gerichtlichen Verfahren wirksam Gebrauch machen konnte“. Das ist beim Urteil der Schluss der Verhandlung, nicht das Urteil. OGH RS0001416: Die Klage ist möglich, wenn Erlöschensgründe „zwischen dem Schluss der Verhandlung und der Fällung des vorbehaltenen Urteiles“ eingetreten sind.
**Fall:** Letzte Verhandlung im März, bezahlt im April, Urteil kommt im Mai, der Gläubiger pfändet. Antwort „nach dem Urteil?“ nein. Die Person gibt die Oppositionsklage auf und zahlt zweimal.
**Vermutung (nur Wortlaut, kein Rechtssatz gefunden):** Umgekehrt konnte, wer nach Zustellung des Zahlungsbefehls, aber in der Einspruchsfrist gezahlt hat, das noch mit Einspruch vorbringen. Die Antwort „ja“ führt dann in eine Klage, die wahrscheinlich abgewiesen wird.
**Vorschlag:** „Geschah das erst, als Sie es im Prozess nicht mehr vorbringen konnten (nach der letzten Verhandlung, nach Ablauf der Einspruchsfrist)?“ Im Nein- und im Weiß-nicht-Fall: „Offen: Nicht aufgeben, mit Belegen zum Amtstag.“

### K1-5 „Der unbezahlte Rest fällt weg“ ohne Bedingung
PK:170, Bild „Was bleibt“; auch Seite `privatkonkurs-diagramm.md`.
**Dort:** „Der unbezahlte Rest fällt weg. Pfandrechte und neue Schulden seit der Eröffnung bleiben.“ Der Ast gilt auch für den Zahlungsplan.
**Norm:** § 156a Abs 1 (mit § 193 Abs 1): Nachlass und Begünstigungen „werden für diejenigen Gläubiger hinfällig, gegenüber welchen der Schuldner … in Verzug gerät“. § 196 Abs 2: Werden die Masseforderungen nicht gezahlt, ist der Zahlungsplan nichtig. Beim Abschöpfungsverfahren fällt erst mit erteilter Restschuldbefreiung etwas weg (§§ 213, 214; Einstellung § 211, Widerruf § 216).
**Fall:** Zahlungsplan bestätigt, die Person hält sich für schuldenfrei, lässt Raten liegen, übergeht die Mahnung. Die volle Schuld lebt anteilig wieder auf. Verzug und Wiederaufleben stehen in keinem Bild und auf keiner Seite (nur § 198 für die unverschuldete Änderung).
**Vorschlag:** „Der Rest fällt weg, wenn Sie den Zahlungsplan ganz erfüllen, oder nach der Restschuldbefreiung. Raten nicht gezahlt: Die Schuld lebt wieder auf. Pfandrechte und neue Schulden bleiben.“

## K2: zu weit, ungedeckt oder wichtige Ausnahme fehlt

| Nr | Stelle | Was fehlt oder zu weit ist | Fall, Folge und Vorschlag |
|---|---|---|---|
| 1 | PF:200, Bild 4 „klage“ | „Klage beim Gericht, das die Exekution bewilligt hat.“ § 35 Abs 2 und § 36 Abs 2: bei Unterhalt das Unterhaltsgericht in dessen Verfahrensart, bei Arbeitssachen das Prozessgericht; bei Titeln nach § 1 Z 10, 12–14 die Behörde. Alle Gründe zugleich gilt bei geänderten Verhältnissen im Unterhalt nicht (§ 35 Abs 3). | Pfändung aus einem Unterhaltstitel oder Rückstandsausweis: Eingabe beim falschen Gericht, die Exekution läuft. Vorschlag: „Bei Unterhalt, Arbeitssachen und Titeln vom Amt ist eine andere Stelle zuständig: nachfragen.“ Außerdem § 40 nennen: Bei Zahlung oder Stundung mit Urkunde genügt ein Einstellungsantrag. |
| 2 | PF:192–201, Bild 4 | Der Verzicht auf die Exekution läuft in die Frage „nach dem Urteil?“. § 36 Abs 1 Z 3 und § 39 Abs 1 Z 6 hängen nicht an diesem Zeitpunkt. | Verzicht vor dem Urteil zugesagt: „Diese Klage hilft nicht“. Vorschlag: Verzicht als eigener Zweig mit Rekurs, Klage nach § 36 oder Einstellung. |
| 3 | PF:190 und :199, Bild 4 „titel“ | „ist er falsch“ fängt jeden, der das Urteil für unrichtig hält oder schon bezahlt hat. Der Einspruch nach § 54c Abs 1 kann nur Fehlen oder Abweichung des Titels geltend machen. | „Falsch, weil ich bezahlt habe“: schreibt, „was fehlt“, wird abgewiesen und erreicht den Kasten „klage“ nie. Vorschlag: „Gibt es das Urteil oder den Bescheid gar nicht, steht in der Bewilligung etwas anderes, oder haben Sie ihn nie bekommen?“ |
| 4 | PF:114, Bild 1 „mehrere“ | „Auf Antrag rechnet das Gericht zusammen, dann gibt es den Grundbetrag nur einmal“ (§ 292 Abs 2) sagt nicht, dass das dem Gläubiger nützt. | Schuldner:in mit zwei Teilzeitstellen beantragt es selbst und bekommt weniger. Vorschlag: „Das verlangt meist der Gläubiger. Für Sie ist es ein Nachteil.“ |
| 5 | PF:122, Bild 2 „nichtsvon“; Seite | Von § 290 Abs 1 stehen nur Familienbeihilfe, Pflegegeld, Wohnbeihilfe da. Es fehlen vor allem das pauschale Kinderbetreuungsgeld (Z 10), Stipendien und Schülerbeihilfen (Z 11), AMS-Beihilfen (Z 3), Diäten und Kilometergeld (Z 1). | Eine Mutter liest beim Kinderbetreuungsgeld „Andere Einkünfte: beim Gericht fragen“. Vorschlag: die Liste in die Frage oder auf die Seite. |
| 6 | ZB:74–87, Bild 1 | Der in Österreich erlassene Europäische Zahlungsbefehl kommt vom BG für Handelssachen Wien (§ 252 Abs 2 ZPO). Die erste Frage „Zahlungsbefehl eines österreichischen Gerichts?“ bejaht man dann. | Er landet in Bild 2 und 3, die ihm Wiedereinsetzung anbieten; § 252 Abs 5 schließt sie aus. Vorschlag: die europäische Frage zuerst. |
| 7 | ZB:87, Bild 1 „europa“; Seite | Nach 30 Tagen gibt es keinen Weg im Baum. Art 20 VO 1896/2006: Überprüfung bei Zustellung ohne Empfangsnachweis, höherer Gewalt („unverzüglich“) oder offensichtlich zu Unrecht. | Die Person gibt auf. Vorschlag: „Zu spät? Überprüfung beantragen, sofort.“ Auch: Der Einspruch braucht keinen Anwalt (Art 24). |
| 8 | ZB:132, Bild 2 „lg“ | „Verfahrenshilfe noch in der Frist beantragen, dann beginnt sie neu.“ § 73 Abs 2 verlangt den Antrag „einschließlich der Beigebung eines Rechtsanwalts“. | Nur Gebührenbefreiung beantragt: keine neue Frist, der Zahlungsbefehl wird rechtskräftig. Vorschlag: „Verfahrenshilfe mit Anwalt beantragen. Die vier Wochen beginnen mit der Bestellung oder der rechtskräftigen Ablehnung neu.“ |
| 9 | ZB:74–91, Bild 1 | Es fehlen die häufigen Schreiben mit Frist: Klage mit Auftrag zur Beantwortung (4 Wochen, § 230), Ladung zur Tagsatzung (Termin, § 442), Versäumungsurteil (Widerspruch 14 Tage, § 397a), Aufkündigung (4 Wochen). | Eine Ladung in zehn Tagen endet in „Rechnen Sie mit 14 Tagen“: Versäumungsurteil. Vorschlag: Frage „Steht ein Termin, eine Klage oder ‚Versäumungsurteil‘ darauf?“ |
| 10 | ZB:131, Bild 2; Seite „Nach dem Einspruch“ | Ohne Anwalt gilt beim BG für den Einspruch (§ 448 Z 1). Ab einem Streitwert über 5 000 € braucht man danach einen (§ 27 Abs 1). | 8 000 €: erscheint allein zum Termin, gilt als nicht vertreten, Versäumungsurteil. Vorschlag (Seite): „Über 5 000 Euro brauchen Sie für den Termin einen Anwalt, außer in Arbeitssachen.“ Für Arbeitssachen: §§ 39, 40 ASGG nicht geprüft. |
| 11 | PK:146, Bild 2 „abschoepfung“ | Der Bericht nennt die Frage nach früheren Unternehmern offen, der Kasten sagt ohne „Offen“ fünf Jahre. § 283 Abs 9 stellt auf „Verbraucher“ ab. | Wer den Betrieb geschlossen hat, verzichtet vielleicht auf drei Jahre. Vorschlag: „Früher selbständig? Ob der Tilgungsplan noch geht, ist offen: fragen.“ |
| 12 | PK:145, Bild 2 „tilgung“ | „Tilgungsplan … oder Abschöpfungsplan wählen.“ § 201 Abs 2: Der Tilgungsplan wird abgewiesen, wenn der Antrag nach Bekanntmachung der Zahlungsunfähigkeit im Exekutionsverfahren nicht binnen 30 Tagen kam, oder bei Z 3 innerhalb von fünf statt drei Jahren. | Unternehmer wählt drei Jahre und wird abgewiesen. Vorschlag: beide Bedingungen nennen, die 30 Tage auch auf der Seite und bei den Fristen. |
| 13 | PK:123, Bild „Welcher Weg“ | Der Unternehmer-Kasten sagt „Zahlungsplan und Abschöpfung gibt es auch dort“ und überspringt die Sperren von 10 (§ 194 Abs 2 Z 4) und 20 Jahren (§ 201 Abs 1 Z 6). | Abschöpfung vor fünf Jahren: Er plant mit etwas Unzulässigem. Vorschlag: Sperrfrage vor die Unternehmensfrage. |
| 14 | PK:160 und :167, „Was bleibt“ | „vorsätzliche Schädigung“ lässt die „vorsätzliche strafgesetzwidrige Unterlassung“ weg (§ 215 Z 1). | Wegen Verletzung der Unterhaltspflicht (§ 198 StGB) Verurteilte antworten „nein“ und lesen „fällt weg“. Vorschlag: „… oder daraus, dass Sie strafbar nichts getan haben (z. B. Unterhalt nicht gezahlt)?“ Dazu auf die Seite: Laufender Unterhalt ab der Eröffnung bleibt. |
| 15 | PK:125–126; Seite | Kein Wort zu den Voraussetzungen ohne Vermögen: § 183 Abs 1 (unterschriebenes Vermögensverzeichnis, zulässiger Zahlungsplan, Bescheinigungen in Urkundenform, Einkünfte decken die Kosten). § 184: Kosten aus Amtsgeldern sind nachzuzahlen. | „Zahlungsplan auch ohne Zahlungen möglich“: Wer die Kostendeckung nicht bescheinigen kann, dessen Antrag kann mangels Vermögens abgewiesen werden. Vorschlag: Punkt auf der Seite, „mit der Schuldenberatung vorbereiten“. |
| 16 | `exekution-diagramm.md:42`, `zahlungsbefehl-diagramm.md:38` | „Was bewiesen ist“ sagt zu viel. Die Sätze stellen Modellfakten und einzelne Auswertungen des Baums nebeneinander, ohne beide zu verbinden. `verfahrenshilfe_wie_modell` (ZB:160) wertet den Baum gar nicht aus; `einspruchsfristEuropaTage = 30` prüft die eigene Konstante. `sachen_wie_modell` hat K1-1 nicht bemerkt. | „Die Sachen … stimmen mit dem Modell überein“ ist falsch (Haustier und Hilfsmittel: Modell `besteht`, Baumweg „schützt nicht“). Vorschlag: „Einzelne Beispiele des Baums stehen neben dem Modell“; für die Sachen eine Abbildung `LageSachen → Gegenstand` mit Satz für alle Lagen. |
| 17 | `site/fristen.md`, `site/beitraege/fristen/` | Kein Beitrag aus diesem Branch. Es fehlen: Vollzugsbeschwerde 14 Tage ab Kenntnis (§ 68 EO); Konto, die Bank zahlt nach 14 Tagen ab Zustellung an sie (§ 292i Abs 2); Europäischer Zahlungsbefehl 30 Tage; Abschöpfungsantrag spätestens mit dem Zahlungsplan (§ 199 Abs 1); Tilgungsplan 30 Tage (§ 201 Abs 2 Z 1). Schon vorhanden: §§ 248, 148 ZPO, §§ 54c, 65 EO, §§ 69, 198 IO. | Vorschlag: `site/beitraege/fristen/EO.md`, `IO.md`, `ZPO.md` mit Beginn und Folge. |

## K3: klein

1. **ZB:119, Bild 2:** „Schon vier Wochen vorbei?“ Endet die Frist an einem freien Tag, gilt der nächste Werktag (§ 126 Abs 2). Das steht nur auf der Seite. Im Bild: „vorbei (Ende am Wochenende oder Feiertag: erst nach dem nächsten Werktag)?“
2. **`zahlungsbefehl-diagramm.md:25`:** „Den Rest sollten Sie zahlen, sonst wird dieser Teil verbindlich.“ Verbindlich wird er auch bei Zahlung (§ 249 Abs 1). Besser: „Der Rest wird verbindlich; zahlen Sie ihn, sonst kann gepfändet werden.“
3. **ZB:134–136, Bild 3:** Die Wiedereinsetzung nennt das zuständige Gericht nicht (§ 148 Abs 1) und nicht, dass Gründe und Belege dazugehören (§ 149 Abs 1). „binnen 14 Tagen prüfen“ im Zustell-Kasten hat keinen Beginn.
4. **ZB:89, Bild 1 „mahnung“:** „Widersprechen Sie“ gilt nur „wenn Sie nicht oder nicht so viel schulden“.
5. **ZB, `zahlungsbefehl-schreiben.dot`:** Die Kästen „amt“, „mahnung“, „nachfragen“ verlinken § 248 ZPO; „den Baum zum Bescheid“ ist kein Link auf diesen Baum.
6. **PK:122 und :169:** „schriftlich festhalten“ besser „am besten schriftlich“. „Bürgen … holen sich nichts von Ihnen zurück“ ist beim Zahlungsplan zu weit: Sie sind wie andere Gläubiger auf die Quote beschränkt (§ 156 Abs 2, „in gleicher Weise befreit“).
7. **Bild 3 Sachen:** Die vier Pfeile zu den zwei unteren Kästen kreuzen sich, die Beschriftungen „ja nein ja nein“ stehen nebeneinander. Bild 1 Lohn: „Kommt Ihr Geld nur von einer Stelle (ein Arbeitgeber, eine Kasse)?“ bejaht auch, wer selbständig für einen Auftraggeber arbeitet; „Selbständige: nachfragen“ ergänzen.

## Antworten auf die Zweifel des Autors

| Zweifel | Antwort |
|---|---|
| Gilt der Kontenschutz auch für Unpfändbares? | **Ja**, nach LG für ZRS Wien 47 R 173/20v (Volltext gelesen: „auch auf gänzliche unpfändbare Forderungen nach § 290 anzuwenden“). Zweite Instanz, kein OGH; der Rechtssatz RWZ0000219 spricht nur vom Härtefallfonds. Die Entscheidung trägt die Aussage im Modulkopf. Der Baum setzt sie nur halb um (K1-3). |
| Behördentitel: Frist und Stelle | **Offen** zur Frist; zur Stelle: Behörde (§ 35 Abs 2). Das Bild ist hier falsch (K2-1). |
| Rekurs oder Einspruch: 14 Tage für beides | **Ja** (§ 54c Abs 2; § 65 EO mit § 521 ZPO). Der Einspruch ist inhaltlich beschränkt (K2-3). |
| Zustellfehler ist Beweisfrage | **Ja.** Der Rat (Einspruch und Aufhebung der Bestätigung) ist vorsichtig. § 17 Abs 3 ZustG: Bei Abwesenheit wirkt die Zustellung am Tag nach der Rückkehr innerhalb der Abholfrist. |
| Unsicheres Schreiben: 14 Tage | **Nein**, nicht immer sicher: Ladungen haben eigene, oft frühere Termine (K2-9). |
| Abschöpfung ohne Zahlungsplan | **Nein** nach dem Wortlaut: § 200 Abs 1 setzt einen Zahlungsplan voraus, dem die Bestätigung versagt wurde. § 194 Abs 1 erlaubt ihn ohne Zahlungen. Der Rat des Baums ist richtig. Die Materialien habe ich nicht gelesen. |
| Tilgungsplan für frühere Unternehmer | **Offen.** Volltextsuche „Tilgungsplan“ (alle 46 Treffer geholt) zeigte beim maschinellen Durchsuchen nach „ehemalige/frühere Unternehmer“ nichts Einschlägiges. Das heißt nicht, dass es nichts gibt (K2-11). |
| Unterhaltsrückstand im Zahlungsplan | **Ja**, erfasst: Rückstände bei Eröffnung sind Insolvenzforderungen (§ 51 Abs 1); beim Abschöpfungsverfahren Ausnahme nach § 215 Z 1 möglich (K2-14). |
| 30 Tage nur aus CELLAR | **Ja**, Art 16 Abs 2 nennt 30 Tage ab Zustellung; § 252 Abs 6 ZPO: keine verhandlungsfreie Zeit. |

## Geprüft und richtig gefunden

* Alle Beträge in Bild 1: Richtsatz 2026 1 308,39 €, 2027 1 351,57 € (BGBl. II Nr. 386/2026 gelesen). 1 308 / 1 351, 1 526 / 1 576, +261 / +270, höchstens fünf, 981 / 1 144,50 / 1 013,25 / 1 182 €, Obergrenze 5 220 / 5 400 € (§§ 291, 291a, 291b). Unterhaltsgläubiger zählen nicht als Unterhaltsperson.
* Jänner/Februar: § 292f Abs 1a.
* § 292i Abs 2 (14 Tage, natürliche Person) und Abs 3 (Vorwegfreigabe).
* § 68: 14 Tage ab Kenntnis für Vorgänge des Vollzugs.
* Zahlungsbefehl: vier Wochen ab Zustellung, nicht verlängerbar, keine verhandlungsfreie Zeit (§§ 222, 248), Teileinspruch (§ 249), Einspruch beim BG ohne Anwalt und formlos, § 56 ASGG, Wiedereinsetzung 14 Tage samt Nachholen (§§ 148, 149), europäische 30 Tage.
* Privatkonkurs: § 69 Abs 2 und 3 (auch natürliche Personen, 60 und 120 Tage), Zuständigkeit (§§ 63, 182), Quote und sieben Jahre (§ 194 Abs 1), Sperren 10 und 20 Jahre samt Übergang (§ 279), Abweisung nur auf Antrag (§ 201 Abs 4), fünf und drei Jahre, § 283 Abs 9 (Anträge vor dem 17. Juli 2026), § 198, § 192, § 12a Grundsatz. Eine RIS-BGBl-Suche „Insolvenzordnung“ für 2026 (4 Treffer) zeigte keine Änderung; sie ist kein Vollbeweis.
* Geldstrafen bleiben in beiden Wegen (§§ 58 Z 2, 156 Abs 5, 214). Vorsatzschuld nach **erfülltem** Zahlungsplan fällt weg (§ 156 Abs 1; § 215 gilt nur für die Restschuldbefreiung). Vergessener Gläubiger: „wahrscheinlich“ ist vertretbar (§§ 156 Abs 4, 197, 215 Z 2; ohne Verschulden beim Zahlungsplan nur die Quote).
* Alle zehn Bilder als PNG (aus den `.dot`) angesehen: lesbar; SVG-Breiten 470 bis 793 pt. Verweise „Bild 1“, „Bild 4“, „zweites“, „drittes Bild“ stimmen.

## Nicht geprüft

* Kein Lean-Bau, kein Gate, keine Mutation, kein Seitenbau; die Zahlen des Berichts dazu habe ich nicht nachgestellt.
* Anwaltspflicht für Rekurs und Klagen im Exekutionsverfahren; §§ 39, 40 ASGG; Art 20 nur am Verordnungstext, keine Rechtsprechung dazu.
* Gesetzesmaterialien; Rechtsprechung zur Frage „nach dem Zahlungsbefehl“ bei § 35 (zwei Suchen ohne Treffer, heißt nicht „gibt es nicht“).
* §§ 292a/292b im Einzelnen, Liegenschaften, Verwaltungsvollstreckung und Abgabenexekution, Sozialhilfe nach Landesrecht.
* Linkziele der Modulseiten (`docs/…`), Seitendarstellung im Browser.
