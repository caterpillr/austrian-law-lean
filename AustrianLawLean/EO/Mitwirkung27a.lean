import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.AbgEO.Vollzug
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Vollstreckungsorgan24

/-!
# Mitwirkungspflicht, Verkehrsanstalten, Bundesheer, Vollzugszeit, Immunität und Beteiligung am Vollzug (§§ 27a, 28, 29, 30, 31, 32 EO)

Das Modul erfasst die Mitwirkungspflicht des Verpflichteten mit Erzwingung, Haft, Datenschutz und der Frist von 14 Tagen (§ 27a), die Schranke für Exekutionsakte gegen dem öffentlichen Verkehr dienende Anstalten (§ 28), den Beginn des Vollzugs gegen Personen des Bundesheeres oder der Bundespolizei im Dienst (§ 29), die Vollzugszeit mit Samstagen, Sonntagen, Feiertagen und der Nacht (§ 30), die Immunität und militärische Gebäude (§ 31) und die Beteiligung am Vollzug (§ 32). Die Sperrzeit des § 30 Abs 2 rechnet über den Kalender von `Grundlagen.Fristende` (`Grundlagen.Fristende.argKalender`, `Grundlagen.Fristende.kalender2026`) und wird mit `AbgEO.Vollzug` (§ 9 AbgEO, der § 30 Abs 2 EO nachgebildet ist) abgeglichen; die Frist des § 27a Abs 4 rechnet als materielle Frist über `Fristart78.ende78` (Beginn nach § 125 ZPO über § 78 Abs 1 EO, Ende an einem freien Tag nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb). Wer als Vollstreckungsorgan einschreitet, rechnet `Vollstreckungsorgan24.vollstreckungsorgan24` (§ 24 Abs 1); `alsOrgan27a` schließt die Befugnisse des Vollstreckungsorgans daran an. Sichten über `Zustaendigkeit5b.Sicht5b` und `Zustaendigkeit5b.beide5b`, Organe nach `Vollzug16.Organ16`. `Vollzugsort25b` verwendet die Sperrzeit für § 26a Abs 1 Z 1 und `alsOrgan27a`, `Verbindung33` den Baustein `zuvor27a`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 27a (`NOR40233564`), § 28 (`NOR40237065`), § 29 (`NOR40233544`), § 30 (`NOR40041557`), § 31 (`NOR40233545`), § 32 (`NOR40237066`).

Zitate:
* **§ 27a EO:**
  * § 27a Abs 1 Satz 1: „Der Verpflichtete hat dem Vollstreckungsorgan und dem Verwalter alle zur Durchführung des Exekutionsverfahrens nötigen Unterlagen zu übergeben und alle erforderlichen Aufklärungen zu erteilen.“
  * § 27a Abs 1 Satz 2: „Er hat an der Aufhebung von Sperren, die den bestimmungsgemäßen Gerbrauch gepfändeter Vermögensobjekte einschränken oder verhindern, mitzuwirken.“
  * § 27a Abs 2 Satz 1: „Das Exekutionsgericht kann die Ausfolgung der Unterlagen durch den Verpflichteten und die Mitwirkung des Verpflichteten auch nach §§ 346 ff erzwingen.“
  * § 27a Abs 2 Satz 2: „Es kann den Verpflichteten in Haft nehmen, wenn er die Verpflichtungen beharrlich und ohne hinreichenden Grund nicht erfüllt.“
  * § 27a Abs 3 Satz 1: „Der Verpflichtete hat die auf zu pfändenden Vermögensobjekten gespeicherten personenbezogenen Daten im Sinne von Art. 4 Z 1 DSGVO und des DSG im Zuge der Pfändung zu löschen und Verbindungen, die den Zugriff auf solche personenbezogenen Daten ermöglichen, zu trennen.“
  * § 27a Abs 3 Satz 2: „Ihm ist zu ermöglichen, Daten, welche sich auf dem zu pfändenden Vermögensobjekt befinden, anderweitig zu speichern.“
  * § 27a Abs 4 Satz 1: „Ist ein Vorgehen nach Abs. 3 nicht möglich oder tunlich, so ist dies im Pfändungsprotokoll zu vermerken und der Verpflichtete aufzufordern, die nach Abs. 3 erforderlichen Vorkehrungen binnen 14 Tagen nachzuholen.“
  * § 27a Abs 4 Satz 2: „Kommt der Verpflichtete dieser Aufforderung nicht nach, so ist vor der Verwertung ein Sachverständiger mit der Vornahme der Vorkehrungen zu beauftragen.“
* **§ 28 EO:**
  * § 28: „In das Eigentum einer unter staatlicher Aufsicht stehenden, dem öffentlichen Verkehr dienenden Anstalt dürfen Exekutionsakte, welche geeignet wären, die Aufrechterhaltung des öffentlichen Verkehrs zu stören, nur im Einvernehmen mit der Aufsichtsbehörde und unter den von dieser Behörde im Interesse des öffentlichen Verkehrs für notwendig befundenen Einschränkungen vorgenommen werden.“
* **§ 29 EO:**
  * § 29: „Gegen eine in Ausübung des Dienstes befindliche Person des Bundesheeres oder der Bundespolizei darf mit dem Exekutionsvollzug erst begonnen werden, nachdem das vorgesetzte Kommando dieser Person von der Bewilligung der Exekution verständigt wurde.“
* **§ 30 EO:**
  * § 30 Abs 1 Satz 1: „Das Vollstreckungsorgan hat die Zeit des Vollzugs selbst zu wählen.“
  * § 30 Abs 1 Satz 2: „Hiebei ist darauf Bedacht zu nehmen, wann der Vollzug am wahrscheinlichsten erfolgreich durchgeführt werden kann.“
  * § 30 Abs 2 Satz 1: „An Samstagen, Sonntagen und gesetzlichen Feiertagen sowie von 22 bis 6 Uhr darf das Vollstreckungsorgan Exekutionshandlungen nur“
  * § 30 Abs 2 Z 1: „in dringenden Fällen, insbesondere wenn der Zweck der Exekution nicht anders erreicht werden kann, oder“
  * § 30 Abs 2 Z 2: „wenn ein Vollzugsversuch an Werktagen zur Tageszeit erfolglos war,“
  * § 30 Abs 2 Schlussteil: „vornehmen.“
* **§ 31 EO:**
  * § 31 Abs 1: „Exekutionshandlungen gegen Personen, die in Österreich auf Grund des Völkerrechts Immunität genießen, sowie auf Exekutionsobjekte und in Räumlichkeiten solcher Personen dürfen nur über das Bundesministerium für Justiz im Einvernehmen mit dem Bundesministerium für auswärtige Angelegenheiten vorgenommen werden.“
  * § 31 Abs 2: „In militärischen oder von Militär besetzten Gebäuden kann die Vornahme von Exekutionshandlungen erst nach vorgängiger Anzeige an den Commandanten des Gebäudes und unter Zuziehung einer von diesem beigegebenen Militärperson erfolgen.“
* **§ 32 EO:**
  * § 32 Abs 1 Satz 1: „Alle an einer Exekutionshandlung Beteiligten können bei deren Vornahme anwesend sein.“
  * § 32 Abs 1 Satz 2: „Personen, welche die Exekutionshandlung stören oder sich unangemessen betragen, können vom Vollstreckungsorgan entfernt werden.“
  * § 32 Abs 2: „Die Ladung zu einer vom Vollstreckungsorgan vorzunehmenden Amtshandlung obliegt diesem.“
  * § 32 Abs 3 Satz 1: „Beantragt der betreibende Gläubiger, dass der Vollzug unter seiner Beteiligung vorgenommen wird, so ist ihm Zeit und Ort des Vollzugs bekannt zu geben.“
  * § 32 Abs 3 Satz 2: „Kommt der betreibende Gläubiger nicht zu diesem Termin, so wird in seiner Abwesenheit vollzogen.“
  * § 32 Abs 3 Satz 3: „Der betreibende Gläubiger ist in diesem Fall von weiteren Vollzügen nur mehr auf neuerlichen Antrag zu benachrichtigen.“
  * § 32 Abs 3 Satz 4: „Wird der betreibende Gläubiger trotz Antrags nicht vom Termin verständigt, so hat ein weiterer Termin von Amts wegen unter seiner Beteiligung stattzufinden.“

Verweisziel des § 78 Abs 1 EO (nur zitiert, Text nach RIS-Gesamtfassung): ‚Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden.‘

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 27a (2 Treffer), § 28 (3 Treffer), § 29 (0 Treffer), § 30 (2 Treffer), § 31 (2 Treffer), § 32 (0 Treffer); alle Treffer gelesen. 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 27a, OGH **RS0135402** (`ECLI:AT:OGH0002:2025:RS0135402`, 3Ob21/25x; 2025-02-26): »Der Verpflichtete hat dem Verwalter bzw dem Betreibenden sämtliche zur überwiesenen Forderung vorhandenen Urkunden herauszugeben. Eine Prüfung der Notwendigkeit der konkreten Urkunden kann mangels Kenntnis ihres genauen Inhalts höchstens abstrakt erfolgen.« Einordnung: Geht über den Wortlaut des Abs 1 Satz 1 hinaus (dem Betreibenden, ohne konkrete Prüfung der Notwendigkeit); als Sicht der Rechtsprechung in `unterlagen27a` (siehe Spannungen).
* § 27a, OGH **RS0135334** (`ECLI:AT:OGH0002:2025:RS0135334`, 3Ob24/25p; 2025-02-26): »Die Bewilligung der Hilfsexekution im Rahmen des Forderungsexekutionsverfahrens erfordert einen (detaillierten) Antrag des Betreibenden, der allerdings erst dann gestellt werden kann, wenn der Verpflichtete seine Mitwirkungspflicht verletzt hat. Für eine gerichtliche Aufforderung ohne gleichzeitige exekutive Maßnahmen an den Verpflichteten, Auskünfte zu erteilen und Urkunden herauszugeben, fehlt eine gesetzliche Grundlage.« Einordnung: Antrag und vorangehende Verletzung als notwendige Bedingungen der Erzwingung, keine bloße Aufforderung; Sicht der Rechtsprechung in `erzwingung27a` (siehe Spannungen). Der Rechtssatz betrifft die Forderungsexekution; die Anwendung auf jede Erzwingung nach Abs 2 ist Analogie.
* § 28, OGH **RS0000685** (`ECLI:AT:OGH0002:1951:RS0000685`, 1Ob299/51; 1951-05-13): »Zur Auslegung des § 28 EO.« Einordnung: Ohne Inhalt; Quelle, kein Rechtsprechungssatz.
* § 28, OGH **RS0000683** (`ECLI:AT:OGH0002:1934:RS0000683`, 2Ob1146/33; 1934-01-17): »Die Verweigerung der Zustimmung der Verleihungs(Aufsichts)-behörde zur Verpachtung einer Kraftfahrlinienkonzession im Wege der öffentlichen Versteierung bewirkt die Unzulässigkeit einer solchen Exekution oder zieht deren Einstellung nach sich.« Einordnung: Bestätigt das Einvernehmen als notwendige Bedingung (`verkehrsanstalt28`); Quelle. Die Einstellung als Folge ist nicht modelliert.
* § 28, OGH **RS0000684** (`ECLI:AT:OGH0002:1923:RS0000684`, 2Ob240/23; 1923-04-18): »Bewilligung der Exekution durch Räumung von Aufräumen des Ärars unter der Beschränkung des $ 28 EO.« Einordnung: Bestätigt, dass die Exekution unter der Beschränkung des § 28 bewilligt werden kann; Quelle.
* § 30, OGH **RS0110840** (`ECLI:AT:OGH0002:1998:RS0110840`, 3Ob160/98w; 3Ob347/99x; 3Ob211/05h; 18OCg7/19g; 2020-03-06): »Vollstreckbarerklärungen fremdsprachiger Exekutionstitel setzen das Vorliegen einer Übersetzung desselben in die deutsche Sprache voraus, so daß dann, wenn eine abweisende Entscheidung darauf beruht, daß eine unzureichende oder fehlerhafte Übersetzung vorliegt, einem neuerlichen Antrag unter Beifügung einer korrekten Übertragung in die deutsche Sprache die materielle Rechtskraft der ersten Entscheidung nicht entgegensteht.« Einordnung: Nicht einschlägig für den geltenden § 30 (Vollstreckbarerklärung fremder Titel); nicht modelliert.
* § 30, OGH **RS0000687** (`ECLI:AT:OGH0002:1955:RS0000687`, 4Ob10/55; 2Ob148/55; 1955-03-09): »Der 8. Dezember 1954 war kein gesetzlicher Feiertag.« Einordnung: Betrifft die Rechtslage von 1954; heute ist der 8. Dezember Feiertag nach § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`), das Modell rechnet ihn als Ruhetag (`vollzugszeit30_feiertag`). Für 1954 kann der Kalender nicht rechnen (Tage erst ab 2000).
* § 31, OGH **RS0128009** (`ECLI:AT:OGH0002:2012:RS0128009`, 3Ob18/12m; 2012-07-11): »Grundsätzlich trifft die Behauptungs- und Beweislast für jene Tatsachen, die Vollstreckungsimmunität begründen, die Partei, die sich darauf beruft. Kunstgegenstände, die im Eigentum eines fremden Staates stehen, sind nicht á priori immun, sondern nur dann, wenn sie einem hoheitlichen Verwendungszweck dienen. Ist die Verwendung zu hoheitlichen Zwecken nicht schon aus dem Exekutionsantrag abzuleiten, ist die Klärung dieser Frage dem Exekutionseinstellungsverfahren nach § 39 Abs 1 Z 2 EO vorbehalten.« Einordnung: Hoheitlicher Zweck als notwendige Bedingung der Immunität von Kunstgegenständen (`immunitaetKunstgegenstand31`) und Ort der Klärung (`klaerung31`); die Beweislast ist nicht modelliert.
* § 31, OGH **RS0053186** (`ECLI:AT:OGH0002:1995:RS0053186`, 3Ob113/94 (3Ob114/94 -3Ob148/94); 3Ob44/98m; 3Ob258/98g; 1998-11-11): »Inländische Gerichtsbarkeit ist Exekutionsvoraussetzung; ihr Fehlen ist bis zur Beendigung des Exekutionsverfahrens in jeder Lage des Verfahrens von Amts wegen wahrzunehmen; ein dennoch gestellter Exekutionsantrag ist zurückzuweisen, eine schon bewilligte Exekution ist einzustellen.« Einordnung: `ohneGerichtsbarkeit31` (Zurückweisung oder Einstellung).
* §§ 29 und 32: keine Treffer.

## Spannungen

### Dem Verwalter und dem Betreibenden sind sämtliche Urkunden zur überwiesenen Forderung herauszugeben
**Art:** Ergänzung

**Wortlaut:** § 27a Abs 1 Satz 1 EO: „Der Verpflichtete hat dem Vollstreckungsorgan und dem Verwalter alle zur Durchführung des Exekutionsverfahrens nötigen Unterlagen zu übergeben und alle erforderlichen Aufklärungen zu erteilen.“ (`NOR40233564`)

**Rechtsprechung:** OGH RS0135402, Entscheidung von 2025: »Der Verpflichtete hat dem Verwalter bzw dem Betreibenden sämtliche zur überwiesenen Forderung vorhandenen Urkunden herauszugeben.«

**Modell:** `unterlagen27a` rechnet beide Sichten: Nach dem Wortlaut nur dem Vollstreckungsorgan und dem Verwalter und nur das Nötige (Wertung), nach der Rechtsprechung für Urkunden zur überwiesenen Forderung auch dem Betreibenden und ohne konkrete Prüfung der Notwendigkeit. `unterlagenBeide27a` gibt dort `offen`; `unterlagen27a_sichten` zeigt den Unterschied.

### Erzwingung nur auf Antrag nach einer Verletzung, keine bloße Aufforderung
**Art:** Einschränkung

**Wortlaut:** § 27a Abs 2 Satz 1 EO: „Das Exekutionsgericht kann die Ausfolgung der Unterlagen durch den Verpflichteten und die Mitwirkung des Verpflichteten auch nach §§ 346 ff erzwingen.“ (`NOR40233564`)

**Rechtsprechung:** OGH RS0135334, Entscheidung von 2025: »Die Bewilligung der Hilfsexekution im Rahmen des Forderungsexekutionsverfahrens erfordert einen (detaillierten) Antrag des Betreibenden, der allerdings erst dann gestellt werden kann, wenn der Verpflichtete seine Mitwirkungspflicht verletzt hat.«

**Modell:** `erzwingung27a` rechnet beide Sichten: Nach dem Wortlaut eine Befugnis, soweit die Pflicht besteht; nach der Rechtsprechung ohne Antrag oder ohne Verletzung `ausgeschlossen`, eine bloße gerichtliche Aufforderung ebenso. `erzwingung27a_beispiele` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Samstag als Werktag (§ 30 Abs 2 Z 2):** Der Samstag gehört zur Sperrzeit des Abs 2 Satz 1; ob er ein ‚Werktag‘ der Z 2 ist, sagt der Text nicht. `Lesart30` führt beide Lesarten, `vollzugszeit30` gibt dort `offen` (`vollzugszeit30_lesarten`). `AbgEO.Vollzug` nimmt zur gleichlautenden Bestimmung der AbgEO den Samstag aus; in dieser Lesart rechnet das Modell wie dort (`vollzugszeit30_wie_abgeo9`).
* **6:00 Uhr (§ 30 Abs 2 Satz 1):** ‚von 22 bis 6 Uhr‘ schließt 22:00 Uhr ein (der Anfang ist mit ‚von 22‘ genannt); ob ‚bis 6‘ die Grenze 6:00 Uhr einschließt, sagt der Text nicht. `Sechs30` führt beide Lesarten (`nachtsNach30`), `vollzugszeit30` gibt um 6:00 Uhr `offen` (`vollzugszeit30_sechs_uhr_lesarten`). § 9 AbgEO hat denselben Wortlaut; `AbgEO.Vollzug` rechnet 6:00 Uhr als Modellentscheidung zur Sperrzeit, in dieser Lesart rechnet das Modell wie dort (`vollzugszeit30_wie_abgeo9`). Das ist eine Uneinheitlichkeit der Modelle der Bibliothek, keine Abweichung im Recht.
* **Verschiebung der 14 Tage (§ 27a Abs 4):** Die Einordnung ist streitig. Die Frist gilt einer Vorkehrung des Verpflichteten, keiner Prozesshandlung; das Modell rechnet sie deshalb als materielle Frist (`Fristart78.Art78.materiell`). Gegenlesart: Die Aufforderung kommt vom Vollstreckungsorgan im laufenden Verfahren, einen privaten Gegenüber gibt es nicht; dann gälte § 126 Abs 2 ZPO über § 78 Abs 1 EO. Der Unterschied zeigt sich nur am Karfreitag. Im Modell: Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (`nachholfristEnde27a`, `sachverstaendiger27a_karfreitag`).
* **Verspätet nachgeholt (§ 27a Abs 4 Satz 2):** Holt der Verpflichtete die Vorkehrungen nach Ablauf der Frist, aber vor der Verwertung nach, ist offen, ob er der Aufforderung ‚nicht nachgekommen‘ ist (`sachverstaendiger27a`: `offen`).
* **‚nicht möglich oder tunlich‘ (§ 27a Abs 4 Satz 1):** gelesen als ‚nicht möglich oder nicht tunlich‘ (`vermerk27a`).
* **Gleicher Tag (§§ 29 und 31 Abs 2):** ‚erst … nachdem‘ und ‚erst nach vorgängiger Anzeige‘ verlangen eine Reihenfolge; liegen Verständigung oder Anzeige und Beginn am selben Tag, kennt das Modell die Uhrzeit nicht (`offen`).
* **Benachrichtigung ohne Verständigung (§ 32 Abs 3):** Satz 3 knüpft ‚in diesem Fall‘ an Satz 2, also an das Nichterscheinen nach einer Verständigung (`benachrichtigung32` über `vollzugInAbwesenheit32`); ohne Verständigung gilt Satz 4 (`weitererTermin32`), und ob in seiner Abwesenheit vollzogen werden durfte, sagt der Text nicht (`vollzugInAbwesenheit32`). Ist der Gläubiger zum Termin gekommen, sagt Satz 2 nichts.
* **Entfernung (§ 32 Abs 1 Satz 2):** ‚können … entfernt werden‘ gibt dem Vollstreckungsorgan eine Befugnis; das Recht auf Anwesenheit nach Satz 1 nimmt erst die tatsächliche Entfernung (Folgerung, `anwesenheit32_erst_entfernt`).

## Befunde

Das Modul `Mitwirkung27a` bildet §§ 27a bis 32 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Uneinheitlichkeit mit `AbgEO.Vollzug` (`vollzugszeit30_wie_abgeo9`, `vollzugszeit30_sechs_uhr_lesarten`):** § 9 AbgEO und § 30 Abs 2 EO haben denselben Wortlaut. In den Lesarten, die `AbgEO.Vollzug` als Modellentscheidung trifft (6:00 Uhr eingeschlossen, Samstag kein Werktag), rechnet § 30 Abs 2 EO im Kalender 2026/27 und bei entschiedener Dringlichkeit für alle Zeitpunkte, mit und ohne früheren Versuch, wie § 9 AbgEO (zulässig `besteht`, unzulässig `ausgeschlossen`). In der anderen Lesart zu 6:00 Uhr ist der Vollzug um 6:00 Uhr ohne Grund zulässig; beide Lesarten zusammen `offen`. Die Abweichung liegt in den Modellen, nicht im Recht.
* **8. Dezember (`vollzugszeit30_feiertag`):** Am Dienstag, 8. 12. 2026, 10:00 Uhr ohne Grund `ausgeschlossen`, nach einem erfolglosen Versuch am Montag, 7. 12., 10:00 Uhr `besteht`, nach einem Versuch am 7. 12. um 23:00 Uhr nicht. Der 24. Dezember und der Karfreitag sind keine Ruhetage, der 8. 12. 2028 (über `Grundlagen.Fristende.argKalender`) ist einer.
* **Sperrzeit (`vollzugszeit30_ausserhalb`, `vollzugszeit30_ausschluss_nur_in_sperrzeit`, `vollzugszeit30_uhrzeit_grenze`):** Außerhalb der Sperrzeit darf immer vollzogen werden, ein `ausgeschlossen` gibt es nur in ihr (für alle Eingaben, je Lesart); 21:59 Uhr frei, 22:00 Uhr gesperrt, 6:00 Uhr je nach Lesart, 6:01 Uhr frei.
* **Frist des § 27a Abs 4 (`sachverstaendiger27a_feiertag`, `sachverstaendiger27a_grenze`):** Aufforderung am 24. 11. 2026: rechnerisches Ende am Feiertag 8. 12., verschoben auf den 9. 12.; der Sachverständige ist erst ab 10. 12. zu beauftragen; ‚nachgeholt‘ vor der Aufforderung ist unmöglich (`none`).
* **Ein Fristrahmen (`rahmen7_wie_tagesfrist27a`):** Für alle Tage ist der offene Rahmen `Bewilligung7.rahmen7` zwischen keiner Verschiebung und § 126 ZPO derselbe wie `ZPO.Bevollmaechtigte34.tagesfristEndeOffen`; damit rechnet `Vollzugsort25b`; die Frist des § 27a Abs 4 ist fest eingeordnet und braucht ihn nicht mehr.
* **Erst nach der Verständigung (`beginn29_grenze`, `militaergebaeude31_grenze`):** Verständigung oder Anzeige am Vortag genügt, am selben Tag `offen`, später oder gar nicht `ausgeschlossen`.
* **Beteiligung (`abwesenheit32_oder_termin`, `anwesenheit32_erst_entfernt`):** Für alle Eingaben nie zugleich Vollzug in Abwesenheit (Satz 2) und weiterer Termin (Satz 4), und kein Vollzug in Abwesenheit nach Satz 2, wenn der Gläubiger gekommen ist; solange niemand entfernt ist, nimmt die Befugnis zur Entfernung das Recht auf Anwesenheit nicht.
* **Vollstreckungsorgan (`alsOrgan27a_nach24`, `vollzugszeitDurch30_beispiele`):** Für alle Eingaben besteht eine Befugnis des Vollstreckungsorgans nur für eine Person, die nach § 24 Abs 1 als Vollstreckungsorgan einschreitet (`Vollstreckungsorgan24.vollstreckungsorgan24`); für einen Gerichtsvollzieher gilt sie unverändert, für eine Person, die kein Gerichtsbediensteter ist, nie.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich ausgeschlossen (‚nur‘, ‚erst … nachdem‘, ‚nur mehr auf neuerlichen Antrag‘, ‚fehlt eine gesetzliche Grundlage‘) = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚kann … wenn‘ (§ 27a Abs 2 Satz 2) ist eine Befugnis, keine notwendige Bedingung. In der Sperrzeit gibt § 30 Abs 1 Satz 1 die Befugnis zur Wahl der Zeit ausdrücklich; ist ein Grund nach Abs 2 erfüllt, ist das Ergebnis deshalb `besteht`.
* Tage als `KalenderTag`; ein ‚früherer‘ Versuch, der nicht vor dem Vollzug liegt, ein Stichtag vor der Aufforderung und ‚nachgeholt‘ vor der Aufforderung sind unmögliche Eingaben (`none`). Die 14 Tage beginnen am Tag der Aufforderung (er zählt nicht mit).
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`): Karfreitag und 24. Dezember sind keine.
* Wer als Vollstreckungsorgan einschreitet, rechnet § 24 Abs 1 (`Vollstreckungsorgan24.vollstreckungsorgan24`); `alsOrgan27a` schließt die Befugnisse daran an (`vollzugszeitDurch30`). Die übrigen Funktionen nehmen an, dass die handelnde Person ein zuständiges Vollstreckungsorgan ist. Gericht, Vollstreckungsorgan und Verwalter nach der Aufzählung `Vollzug16.Organ16` (`ladung32`).
* § 30 Abs 1 Satz 2 (Bedachtnahme auf den wahrscheinlichsten Erfolg) nennt keine Rechtsfolge; das Modell nimmt keine an.

## Mutationstest

Erster Lauf (`tools/mutiere.py`, `-j 1`, vor dem Review): 159 Mutanten, 129 gültig, 116 getötet, 13 überlebt, 30 ungültig; die Überlebenden waren Tausch vertauschbarer Argumente (Kleene-`Wertung.und` und `Wertung.oder`, die symmetrische Zusammenfassung zweier Sichten), die Verneinung der Forderungsfrage in der Wortlautsicht von `unterlagenBeide27a` und zwei später getötete. Ohne gültigen Mutanten des Werkzeugs: `ausAbgEO30`; Handmutanten (unzulässig nach AbgEO `besteht`) brechen den Bau.

Nachlauf nach dem Review (nur die geänderten und neuen Definitionen `alsOrgan27a`, `unterlagenBeide27a`, `nachholfristEnde27a`, `sachverstaendiger27a`, `nachtsNach30`, `sperrzeitNach30`, `sperrzeit30`, `werktagZurTageszeit30`, `zulaessigkeit30`, `vollzugszeitNach30`, `vollzugszeit30`, `vollzugszeitDurch30`, `anwesenheit32`, `ladung32`, `vollzugInAbwesenheit32`, `benachrichtigung32`): 101 Mutanten, 65 gültig, 52 getötet, 13 überlebt, 36 ungültig. Vier Überlebende in `vollzugszeit30` (die strengste oder die mildeste der vier Lesarten durch eine andere ersetzt) sind durch neue Teilsätze in `vollzugszeit30_lesarten` getötet (zweiter Lauf auf `vollzugszeit30`: 15 Mutanten, 9 gültig, 4 getötet, 5 überlebt, 6 ungültig). Die übrigen neun sind gleichwertig: in `vollzugszeit30` vier Ersetzungen der beiden mittleren Lesarten (Samstag kein Werktag mit 6:00 Uhr frei, Samstag Werktag mit 6:00 Uhr gesperrt; sie liegen für alle Eingaben zwischen der strengsten und der mildesten, das Ergebnis hängt nur an diesen beiden) und der Tausch der symmetrischen Zusammenfassung; der Tausch der Argumente von `Zustaendigkeit5b.beide5b` und die Verneinung der Forderungsfrage in der Wortlautsicht (sie liest die Frage nicht) in `unterlagenBeide27a`; in `sperrzeit30` die andere Lesart im Zweig, in dem beide gleich sind; in `vollzugszeitDurch30` der Tausch von besonderem Fall und Eignung (`Vollstreckungsorgan24.vollstreckungsorgan24` verknüpft sie mit `Wertung.und`).

## Nicht modelliert

* @nicht-modelliert p30/abs1/satz2: Die Bedachtnahme darauf, wann der Vollzug am wahrscheinlichsten erfolgreich ist, ist eine Einschätzung des Vollstreckungsorgans ohne Zahl, Frist oder Ausnahme. Der Text nennt keine Rechtsfolge einer Missachtung; das Modell nimmt keine an (Annahme) und rechnet die Zulässigkeit der Zeit nur nach Abs 2 (`vollzugszeit30`).

Ferner nicht abgebildet: die Erzwingung nach §§ 346 ff selbst (Zwangsstrafen, Haftdauer; in `Herausgabe346`, `Handlung353` und `Haft360`, `erzwingung27a` und `haft27a` geben nur die Befugnis), wer nach dem Völkerrecht Immunität genießt (Eingabe), die Beweislast nach RS0128009, die Einstellung nach § 39 Abs 1 Z 2 und RS0000683 und der nicht einschlägige Rechtssatz RS0110840.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27a, 28, 29, 30, 31, 32 EO, OGH RS0135402, RS0135334, RS0128009, RS0053186 | `vollzugszeit30_wie_abgeo9`, `vollzugszeit30_feiertag`, `vollzugszeit30_lesarten`, `vollzugszeit30_ausschluss_nur_in_sperrzeit`, `unterlagen27a_sichten`, `sachverstaendiger27a_feiertag`, `beginn29_grenze`, `alsOrgan27a_nach24`, `abwesenheit32_oder_termin`

namespace AustrianLawLean.EO.Mitwirkung27a

open AustrianLawLean.Grundlagen (Datum Uhrzeit)
open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender kalender2026 anerkannterFeiertag)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24 vollstreckungsorgan24)

/-! ## Bausteine -/

/-- Liegt der Tag `vorher` vor dem Tag `nachher`? Kein Tag (`none`): `nein`; ein früherer Tag: `ja`; derselbe Tag: `offen` (die Reihenfolge innerhalb des Tages ist keine Eingabe); ein späterer: `nein`.
    * Keine Stelle des Gesetzes; Baustein für ‚erst … nachdem‘ (§ 29, § 31 Abs 2) und ‚vor‘ (§ 25b Abs 2a). -/
def zuvor27a (vorher : Option KalenderTag) (nachher : KalenderTag) : Wertung :=
  match vorher with
  | none => .nein
  | some v => if Datum.lt v.val nachher.val then .ja else if v.val = nachher.val then .offen else .nein

/-- ‚nur … wenn‘ unter einem Tatbestand: Ist der Tatbestand nicht erfüllt, sagt die Stelle nichts (‚nicht geregelt‘); ist er erfüllt, ist die Bedingung notwendig (`notwendigeBedingung`); ist er `offen`, bleibt ein erfüllte Bedingung ‚nicht geregelt‘, sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein für §§ 28, 29, 31. -/
def nurWenn27a (tatbestand bedingung : Wertung) : Ausgang :=
  match tatbestand with
  | .nein => .nichtGeregelt
  | .ja => notwendigeBedingung bedingung
  | .offen => if bedingung = .ja then .nichtGeregelt else .offen

/-- Gilt eine Befugnis oder Pflicht des Vollstreckungsorgans (Ausgang `x`) für die handelnde Person `b`? Wer als Vollstreckungsorgan einschreitet, sagt § 24 Abs 1 (`Vollstreckungsorgan24.vollstreckungsorgan24` mit den Wertungen `besondererFall` und `geeignet`): Ist sie eines, gilt `x`; ist das offen, `offen` (außer `x` ist ‚nicht geregelt‘); ist sie keines, sagen die Stellen über das Vollstreckungsorgan nichts über sie (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Baustein, der §§ 25b bis 32 an § 24 anschließt (auch für `Vollzugsort25b`). -/
def alsOrgan27a (b : Bediensteter24) (besondererFall geeignet : Wertung) (x : Ausgang) : Ausgang :=
  match vollstreckungsorgan24 b besondererFall geeignet with
  | .besteht => x
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-! ## Mitwirkungspflicht (§ 27a) -/

/-- Wem der Verpflichtete Unterlagen übergibt und Aufklärungen erteilt (§ 27a Abs 1; OGH RS0135402). -/
inductive Empfaenger27a where
  | vollstreckungsorgan
  | verwalter
  /-- Der betreibende Gläubiger: § 27a nennt ihn nicht; RS0135402 nennt ‚den Verwalter bzw den Betreibenden‘. -/
  | betreibender
  deriving DecidableEq, Repr

/-- **§ 27a Abs 1 Satz 1 (je Sicht):** Hat der Verpflichtete die Unterlage zu übergeben oder die Aufklärung zu erteilen? Nach dem **Wortlaut** dem Vollstreckungsorgan und dem Verwalter alles ‚zur Durchführung des Exekutionsverfahrens‘ Nötige (`folgeWenn` der Wertung `noetig`); dem betreibenden Gläubiger sagt § 27a nichts. Nach der **Rechtsprechung** (OGH RS0135402) sind dem Verwalter und dem Betreibenden ‚sämtliche zur überwiesenen Forderung vorhandenen Urkunden‘ herauszugeben, die Notwendigkeit ist höchstens abstrakt zu prüfen: Für eine Urkunde zur überwiesenen Forderung `besteht` die Pflicht ohne die Wertung; sonst wie der Wortlaut.
    * @key p27a/abs1/satz1 -/
def unterlagen27a (s : Sicht5b) (e : Empfaenger27a) (zurUeberwiesenenForderung : Bool) (noetig : Wertung) : Ausgang :=
  let wortlaut : Ausgang := match e with
    | .betreibender => .nichtGeregelt
    | _ => folgeWenn noetig
  match s with
  | .wortlaut => wortlaut
  | .rechtsprechung => if zurUeberwiesenenForderung && e != .vollstreckungsorgan then .besteht else wortlaut

/-- **§ 27a Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p27a/abs1/satz1 -/
def unterlagenBeide27a (e : Empfaenger27a) (zurUeberwiesenenForderung : Bool) (noetig : Wertung) : Ausgang :=
  beide5b (unterlagen27a .wortlaut e zurUeberwiesenenForderung noetig) (unterlagen27a .rechtsprechung e zurUeberwiesenenForderung noetig)

/-- **§ 27a Abs 1 Satz 2:** Der Verpflichtete hat an der Aufhebung von Sperren mitzuwirken, ‚die den bestimmungsgemäßen Gerbrauch gepfändeter Vermögensobjekte einschränken oder verhindern‘: Pflicht, wenn das Objekt gepfändet ist und die Sperre den Gebrauch einschränkt oder verhindert (Wertung); sonst ‚nicht geregelt‘.
    * @key p27a/abs1/satz2 -/
def sperren27a (gepfaendet : Bool) (schraenktEin : Wertung) : Ausgang :=
  if gepfaendet then folgeWenn schraenktEin else .nichtGeregelt

/-- Was das Exekutionsgericht gegen den Verpflichteten unternimmt (§ 27a Abs 2; OGH RS0135334). -/
inductive Massnahme27a where
  /-- Erzwingung der Ausfolgung oder Mitwirkung nach §§ 346 ff. -/
  | erzwingung
  /-- Eine gerichtliche Aufforderung ohne gleichzeitige exekutive Maßnahme. -/
  | blosseAufforderung
  deriving DecidableEq, Repr

/-- **§ 27a Abs 2 Satz 1 (je Sicht):** Kann das Exekutionsgericht die Ausfolgung der Unterlagen und die Mitwirkung ‚auch nach §§ 346 ff erzwingen‘? Nach dem **Wortlaut** eine Befugnis, soweit die Pflicht nach Abs 1 besteht (`pflicht`, Ergebnis von `unterlagen27a` oder `sperren27a`); eine bloße Aufforderung nennt Abs 2 nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** (OGH RS0135334) erfordert die Hilfsexekution einen Antrag des Betreibenden, der erst gestellt werden kann, wenn der Verpflichtete seine Mitwirkungspflicht verletzt hat (beides notwendig: fehlt eines, `ausgeschlossen`); für eine gerichtliche Aufforderung ohne exekutive Maßnahme fehlt die gesetzliche Grundlage (`ausgeschlossen`).
    * @key p27a/abs2/satz1 -/
def erzwingung27a (s : Sicht5b) (m : Massnahme27a) (pflicht : Ausgang) (antragDesBetreibenden : Bool) (verletzt : Wertung) : Ausgang :=
  let befugnis : Ausgang := match pflicht with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  match s, m with
  | .wortlaut, .erzwingung => befugnis
  | .wortlaut, .blosseAufforderung => .nichtGeregelt
  | .rechtsprechung, .blosseAufforderung => .ausgeschlossen
  | .rechtsprechung, .erzwingung =>
    if !antragDesBetreibenden || verletzt = .nein then .ausgeschlossen
    else if verletzt = .offen && befugnis = .besteht then .offen
    else befugnis

/-- **§ 27a Abs 2 Satz 2:** Das Gericht ‚kann den Verpflichteten in Haft nehmen, wenn er die Verpflichtungen beharrlich und ohne hinreichenden Grund nicht erfüllt‘: Befugnis (‚kann … wenn‘, keine notwendige Bedingung), wenn die Pflicht besteht und beide Merkmale (je eine Wertung) erfüllt sind; eine offene Pflicht macht das Ergebnis `offen`.
    * @key p27a/abs2/satz2 -/
def haft27a (pflicht : Ausgang) (beharrlich ohneHinreichendenGrund : Wertung) : Ausgang :=
  let p : Wertung := match pflicht with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  folgeWenn (Wertung.und p (Wertung.und beharrlich ohneHinreichendenGrund))

/-- **§ 27a Abs 3:** Pflicht des Verpflichteten, im Zuge der Pfändung die auf dem Objekt gespeicherten personenbezogenen Daten (Art 4 Z 1 DSGVO, DSG) zu löschen und Verbindungen zu trennen (Satz 1), und Pflicht, ihm zu ermöglichen, Daten auf dem Objekt anderweitig zu speichern (Satz 2). Wer verpflichtet ist, sagt `Pflichtiger27a`.
    * Keine Stelle des Gesetzes; Einteilung für `daten27a`. -/
inductive Pflichtiger27a where
  /-- Satz 1: Löschen und Trennen durch den Verpflichteten (personenbezogene Daten). -/
  | verpflichteterLoescht
  /-- Satz 2: Ermöglichen der anderweitigen Speicherung (alle Daten auf dem Objekt). -/
  | speicherungErmoeglichen
  deriving DecidableEq, Repr

/-- **§ 27a Abs 3:** Besteht die Pflicht? Satz 1 betrifft ‚personenbezogene Daten im Sinne von Art. 4 Z 1 DSGVO‘ (Wertung, ob solche gespeichert sind), Satz 2 alle ‚Daten, welche sich auf dem zu pfändenden Vermögensobjekt befinden‘ (Tatsache). Beide nur bei einem zu pfändenden Vermögensobjekt; sonst ‚nicht geregelt‘.
    * @key p27a/abs3/satz1
    * @key p27a/abs3/satz2 -/
def daten27a (p : Pflichtiger27a) (zuPfaenden datenAufObjekt : Bool) (personenbezogen : Wertung) : Ausgang :=
  if !zuPfaenden || !datenAufObjekt then .nichtGeregelt
  else match p with
    | .verpflichteterLoescht => folgeWenn personenbezogen
    | .speicherungErmoeglichen => .besteht

/-- **§ 27a Abs 4 Satz 1 (Vermerk und Aufforderung):** Ist ein Vorgehen nach Abs 3 ‚nicht möglich oder tunlich‘, ist es im Pfändungsprotokoll zu vermerken und der Verpflichtete aufzufordern: Pflicht, wenn das Vorgehen nicht möglich oder nicht tunlich ist (`Wertung.oder` der Verneinungen); sonst ‚nicht geregelt‘.
    * @key p27a/abs4/satz1 -/
def vermerk27a (moeglich tunlich : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder (Wertung.nicht moeglich) (Wertung.nicht tunlich))

/-- **§ 27a Abs 4 Satz 1 (Frist):** ‚binnen 14 Tagen‘ ab der Aufforderung, der Tag der Aufforderung zählt nicht mit (§ 125 Abs 1 ZPO über § 78 Abs 1 EO). Frist für eine Vorkehrung des Verpflichteten, keine Prozesshandlung: materielle Frist (`Fristart78.Art78.materiell`; streitig, Gegenlesart § 126 Abs 2 ZPO, siehe Kopf): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p27a/abs4/satz1 -/
def nachholfristEnde27a (k : Fristkalender) (aufforderung : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (aufforderung.val.toTag + 14)

/-- **§ 27a Abs 4 Satz 2:** ‚Kommt der Verpflichtete dieser Aufforderung nicht nach, so ist vor der Verwertung ein Sachverständiger mit der Vornahme der Vorkehrungen zu beauftragen.‘ Am Tag `stichtag` (der Verwertung): Hat er die Vorkehrungen innerhalb der Frist nachgeholt (`nachgeholt`), ‚nicht geregelt‘; hat er sie bis zum Stichtag nicht nachgeholt und ist die Frist abgelaufen, `besteht` die Pflicht; ist die Frist noch nicht abgelaufen, ‚nicht geregelt‘ (er ist der Aufforderung noch nicht ‚nicht nachgekommen‘); nach Fristablauf, aber vor dem Stichtag nachgeholt: `offen` (Wortlautfrage). Bei einem Ende am Karfreitag bis zum nächsten Werktag `offen`. Unmögliche Eingaben (`none`): Stichtag vor der Aufforderung; ‚nachgeholt‘ vor der Aufforderung (nachholen setzt die Aufforderung voraus; am Tag der Aufforderung ist es möglich).
    * @key p27a/abs4/satz2 -/
def sachverstaendiger27a (k : Fristkalender) (aufforderung : KalenderTag) (nachgeholt : Option KalenderTag) (stichtag : KalenderTag) : Option Ausgang :=
  if Datum.lt stichtag.val aufforderung.val then none
  else if (match nachgeholt with
    | some n => Datum.lt n.val aufforderung.val
    | none => false) then none
  else
    let e := nachholfristEnde27a k aufforderung
    let nachgeholtBisStichtag : Option KalenderTag := match nachgeholt with
      | some n => if Datum.le n.val stichtag.val then some n else none
      | none => none
    some (match nachgeholtBisStichtag with
      | some n => match e.rechtzeitig n.val.toTag with
        | .ja => .nichtGeregelt
        | .nein => .offen
        | .offen => .offen
      | none => match e.rechtzeitig stichtag.val.toTag with
        | .ja => .nichtGeregelt
        | .nein => .besteht
        | .offen => .offen)

/-! ## Öffentlicher Verkehr, Bundesheer und Bundespolizei (§§ 28, 29) -/

/-- **§ 28:** Exekutionsakte in das Eigentum einer ‚unter staatlicher Aufsicht stehenden, dem öffentlichen Verkehr dienenden Anstalt‘, die ‚geeignet wären, die Aufrechterhaltung des öffentlichen Verkehrs zu stören‘, ‚nur im Einvernehmen mit der Aufsichtsbehörde und unter den von dieser Behörde … für notwendig befundenen Einschränkungen‘: Ist der Tatbestand erfüllt (alle drei Merkmale, je eine Wertung), sind Einvernehmen und Einhaltung der Einschränkungen notwendige Bedingungen (`nurWenn27a`). Die Verweigerung der Zustimmung bewirkt die Unzulässigkeit (OGH RS0000683, bestätigt den Wortlaut).
    * @key p28/t1 -/
def verkehrsanstalt28 (aufsicht oeffentlicherVerkehr geeignetZuStoeren einvernehmen einschraenkungenEingehalten : Wertung) : Ausgang :=
  nurWenn27a (Wertung.und aufsicht (Wertung.und oeffentlicherVerkehr geeignetZuStoeren))
    (Wertung.und einvernehmen einschraenkungenEingehalten)

/-- **§ 29:** Gegen eine ‚in Ausübung des Dienstes befindliche Person des Bundesheeres oder der Bundespolizei‘ darf ‚erst begonnen werden, nachdem das vorgesetzte Kommando … von der Bewilligung der Exekution verständigt wurde‘: notwendige Bedingung (‚erst … nachdem‘), die Verständigung muss vor dem Tag des Beginns liegen (`zuvor27a`; am selben Tag `offen`, keine Verständigung `ausgeschlossen`). Außerhalb des Tatbestands ‚nicht geregelt‘.
    * @key p29/t1 -/
def beginn29 (bundesheerOderBundespolizei : Bool) (inAusuebungDesDienstes : Wertung) (verstaendigung : Option KalenderTag) (beginn : KalenderTag) : Ausgang :=
  nurWenn27a (Wertung.und (Wertung.ofBool bundesheerOderBundespolizei) inAusuebungDesDienstes) (zuvor27a verstaendigung beginn)

/-! ## Vollzugszeit (§ 30) -/

/-- Ein Zeitpunkt des Vollzugs: Kalendertag und Uhrzeit. -/
structure Zeitpunkt30 where
  tag : KalenderTag
  uhrzeit : Uhrzeit
  deriving DecidableEq

/-- Liegt `a` vor `b` (Tag, dann Uhrzeit)?
    * Keine Stelle des Gesetzes; Baustein. -/
def frueher30 (a b : Zeitpunkt30) : Bool :=
  a.tag.val.toTag < b.tag.val.toTag || (a.tag.val.toTag == b.tag.val.toTag && a.uhrzeit.minute < b.uhrzeit.minute)

/-- **§ 30 Abs 2 Satz 1 (Tag):** Ist der Tag ein Samstag, Sonntag oder gesetzlicher Feiertag? Samstag und Sonntag nach `AVG.Fristen.wtNr`, Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`: Karfreitag und 24. Dezember sind keine gesetzlichen Feiertage).
    * @key p30/abs2/satz1 -/
def ruhetag30 (k : Fristkalender) (t : KalenderTag) : Bool :=
  decide (5 ≤ wtNr t.val.toTag) || anerkannterFeiertag k t.val.toTag

/-- Ob 6:00 Uhr noch zu ‚von 22 bis 6 Uhr‘ gehört (Lesart, keine Voreinstellung). Der Text sagt es nicht; 22:00 Uhr gehört nach ‚von 22‘ dazu.
    * Keine Stelle des Gesetzes; Lesart zu § 30 Abs 2 Satz 1. -/
inductive Sechs30 where
  /-- 6:00 Uhr gehört noch zur Sperrzeit (so rechnet `AbgEO.Vollzug` den gleichlautenden § 9 AbgEO, dort als Modellentscheidung). -/
  | eingeschlossen
  /-- Die Sperrzeit endet vor 6:00 Uhr. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- **§ 30 Abs 2 Satz 1 (Uhrzeit, je Lesart):** ‚von 22 bis 6 Uhr‘: von 22:00 Uhr (eingeschlossen, ‚von 22‘) bis vor 6:00 Uhr; 6:00 Uhr selbst nach der Lesart `s`.
    * @key p30/abs2/satz1 -/
def nachtsNach30 (s : Sechs30) (u : Uhrzeit) : Bool :=
  decide (1320 ≤ u.minute) || decide (u.minute < 360) || (decide (s = .eingeschlossen) && decide (u.minute = 360))

/-- **§ 30 Abs 2 Satz 1 (je Lesart):** die Sperrzeit: ‚An Samstagen, Sonntagen und gesetzlichen Feiertagen sowie von 22 bis 6 Uhr‘.
    * @key p30/abs2/satz1 -/
def sperrzeitNach30 (s : Sechs30) (k : Fristkalender) (z : Zeitpunkt30) : Bool :=
  ruhetag30 k z.tag || nachtsNach30 s z.uhrzeit

/-- **§ 30 Abs 2 Satz 1 (beide Lesarten):** gleich, dann diese Wertung; sonst `offen` (nur um 6:00 Uhr an einem Tag, der kein Ruhetag ist).
    * @key p30/abs2/satz1 -/
def sperrzeit30 (k : Fristkalender) (z : Zeitpunkt30) : Wertung :=
  if sperrzeitNach30 .eingeschlossen k z = sperrzeitNach30 .ausgeschlossen k z then Wertung.ofBool (sperrzeitNach30 .eingeschlossen k z)
  else .offen

/-- Was ‚an Werktagen‘ in § 30 Abs 2 Z 2 meint (Lesart, keine Voreinstellung). -/
inductive Lesart30 where
  /-- Werktag ist jeder Tag außerhalb der Sperrzeit: kein Samstag (so `AbgEO.Vollzug` zur gleichlautenden Bestimmung). -/
  | samstagKeinWerktag
  /-- Werktag ist jeder Tag außer Sonntag und Feiertag: auch der Samstag. -/
  | samstagWerktag
  deriving DecidableEq, Repr

/-- **§ 30 Abs 2 Z 2 (Werktag, je Lesart):** Sonntage und gesetzliche Feiertage sind keine Werktage; der Samstag je nach Lesart.
    * @key p30/abs2/z2 -/
def werktag30 (l : Lesart30) (k : Fristkalender) (t : KalenderTag) : Bool :=
  !decide (wtNr t.val.toTag = 6) && !anerkannterFeiertag k t.val.toTag &&
    (match l with
      | .samstagWerktag => true
      | .samstagKeinWerktag => !decide (wtNr t.val.toTag = 5))

/-- **§ 30 Abs 2 Z 2 (je Lesart):** War der frühere Versuch ‚an Werktagen zur Tageszeit‘? An einem Werktag (`werktag30`) und nicht ‚von 22 bis 6 Uhr‘ (`nachtsNach30`).
    * @key p30/abs2/z2 -/
def werktagZurTageszeit30 (l : Lesart30) (s : Sechs30) (k : Fristkalender) (v : Zeitpunkt30) : Bool :=
  werktag30 l k v.tag && !nachtsNach30 s v.uhrzeit

/-- **§ 30 Abs 1 Satz 1 und Abs 2 (Rechtsfolge):** Das Vollstreckungsorgan ‚hat die Zeit des Vollzugs selbst zu wählen‘ (Befugnis, Abs 1 Satz 1). In der Sperrzeit ‚nur‘ mit einem Grund nach Z 1 oder Z 2 (notwendige Bedingung, Abs 2); ist sie erfüllt, gilt die Befugnis des Abs 1 (`besteht`). Außerhalb der Sperrzeit `besteht`; Sperrzeit ohne Grund `ausgeschlossen`; offener Grund `offen`.
    * @key p30/abs1/satz1
    * @key p30/abs2/s1 -/
def zulaessigkeit30 (sperrzeit : Bool) (grund : Wertung) : Ausgang :=
  if sperrzeit then
    match grund with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .besteht

/-- **§ 30 Abs 1 und 2 (je Lesart):** Darf das Vollstreckungsorgan zum Zeitpunkt `z` vollziehen? Gründe: ‚in dringenden Fällen, insbesondere wenn der Zweck der Exekution nicht anders erreicht werden kann‘ (Z 1, Wertung `dringend`; die Unerreichbarkeit ist ein Fall davon und in der Wertung enthalten) oder ein erfolgloser früherer Versuch an Werktagen zur Tageszeit (Z 2, `werktagZurTageszeit30`). Lesarten: `l` zum Samstag, `s` zu 6:00 Uhr. Ein ‚früherer‘ Versuch, der nicht vor `z` liegt: `none`.
    * @key p30/abs2/z1
    * @key p30/abs2/z2
    * @key p30/abs2/s1 -/
def vollzugszeitNach30 (l : Lesart30) (s : Sechs30) (k : Fristkalender) (z : Zeitpunkt30) (dringend : Wertung) (versuch : Option Zeitpunkt30) : Option Ausgang :=
  match versuch with
  | none => some (zulaessigkeit30 (sperrzeitNach30 s k z) dringend)
  | some v =>
    if frueher30 v z then some (zulaessigkeit30 (sperrzeitNach30 s k z) (Wertung.oder dringend (Wertung.ofBool (werktagZurTageszeit30 l s k v))))
    else none

/-- **§ 30 Abs 1 und 2 (alle vier Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `vollzugszeitNach30`.
    * @key p30/abs2/z2 -/
def vollzugszeit30 (k : Fristkalender) (z : Zeitpunkt30) (dringend : Wertung) (versuch : Option Zeitpunkt30) : Option Ausgang :=
  match vollzugszeitNach30 .samstagKeinWerktag .eingeschlossen k z dringend versuch,
      vollzugszeitNach30 .samstagKeinWerktag .ausgeschlossen k z dringend versuch,
      vollzugszeitNach30 .samstagWerktag .eingeschlossen k z dringend versuch,
      vollzugszeitNach30 .samstagWerktag .ausgeschlossen k z dringend versuch with
  | some a, some b, some c, some d => some (beide5b (beide5b a b) (beide5b c d))
  | _, _, _, _ => none

/-- **§ 30 Abs 1 Satz 1 mit § 24 Abs 1:** Die Wahl der Zeit steht dem Vollstreckungsorgan zu; ob die handelnde Person `b` eines ist, rechnet `alsOrgan27a` (§ 24 Abs 1, `Vollstreckungsorgan24.vollstreckungsorgan24`). `none` wie `vollzugszeit30`.
    * @key p30/abs1/satz1 -/
def vollzugszeitDurch30 (b : Bediensteter24) (besondererFall geeignet : Wertung) (k : Fristkalender) (z : Zeitpunkt30) (dringend : Wertung)
    (versuch : Option Zeitpunkt30) : Option Ausgang :=
  (vollzugszeit30 k z dringend versuch).map (alsOrgan27a b besondererFall geeignet)

/-- Die Ausgänge von `AbgEO.Vollzug.zulaessig` als `Ausgang`: zulässig `besteht`, unzulässig `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Baustein für den Abgleich mit § 9 AbgEO. -/
def ausAbgEO30 : AbgEO.Vollzug.Vollstreckungszeit → Ausgang
  | .unzulaessig => .ausgeschlossen
  | _ => .besteht

/-! ## Immunität und militärische Gebäude (§ 31) -/

/-- **§ 31 Abs 1:** Exekutionshandlungen gegen Personen, ‚die in Österreich auf Grund des Völkerrechts Immunität genießen‘, auf ihre Exekutionsobjekte und in ihren Räumlichkeiten ‚dürfen nur über das Bundesministerium für Justiz im Einvernehmen mit dem Bundesministerium für auswärtige Angelegenheiten vorgenommen werden‘: Ist die Immunität gegeben (Wertung; das Völkerrecht ist nicht modelliert), sind der Weg über das Justizministerium und das Einvernehmen notwendige Bedingungen.
    * @key p31/abs1 -/
def immunitaet31 (immunitaet ueberJustizministerium einvernehmenAeusseres : Wertung) : Ausgang :=
  nurWenn27a immunitaet (Wertung.und ueberJustizministerium einvernehmenAeusseres)

/-- **OGH RS0128009 (zu § 31):** Kunstgegenstände im Eigentum eines fremden Staates sind ‚nicht á priori immun, sondern nur dann, wenn sie einem hoheitlichen Verwendungszweck dienen‘: Immunität eines solchen Gegenstands mit dem hoheitlichen Zweck als notwendiger Bedingung (`ausgeschlossen` ohne ihn, sonst ‚nicht geregelt‘). Für andere Gegenstände sagt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 31 Abs 1. -/
def immunitaetKunstgegenstand31 (kunstgegenstandFremderStaat : Bool) (hoheitlich : Wertung) : Ausgang :=
  if kunstgegenstandFremderStaat then notwendigeBedingung hoheitlich else .nichtGeregelt

/-- Wo die hoheitliche Verwendung geklärt wird (OGH RS0128009). -/
inductive Klaerung31 where
  /-- Im Bewilligungsverfahren, weil sie aus dem Exekutionsantrag abzuleiten ist. -/
  | bewilligung
  /-- Im Exekutionseinstellungsverfahren nach § 39 Abs 1 Z 2. -/
  | einstellung39
  deriving DecidableEq, Repr

/-- **OGH RS0128009:** ‚Ist die Verwendung zu hoheitlichen Zwecken nicht schon aus dem Exekutionsantrag abzuleiten, ist die Klärung dieser Frage dem Exekutionseinstellungsverfahren nach § 39 Abs 1 Z 2 EO vorbehalten.‘
    * Keine Stelle des Gesetzes; Rechtssatz zu § 31 Abs 1. -/
def klaerung31 (ausAntragAbleitbar : Bool) : Klaerung31 :=
  if ausAntragAbleitbar then .bewilligung else .einstellung39

/-- Das Stadium des Verfahrens (OGH RS0053186). -/
inductive Stadium31 where
  | antrag
  | bewilligt
  deriving DecidableEq, Repr

/-- Was ohne inländische Gerichtsbarkeit geschieht (OGH RS0053186). -/
inductive Folge31 where
  | zurueckweisung
  | einstellung
  deriving DecidableEq, Repr

/-- **OGH RS0053186 (zu § 31):** Die inländische Gerichtsbarkeit ist Exekutionsvoraussetzung; fehlt sie, ist ein Antrag zurückzuweisen, eine bewilligte Exekution einzustellen (`besteht`), in jeder Lage von Amts wegen. Steht die Gerichtsbarkeit fest, sagt der Rechtssatz nichts (‚nicht geregelt‘). Das Ergebnis ist das Paar aus der Folge des Stadiums und ihrem Ausgang.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 31. -/
def ohneGerichtsbarkeit31 (st : Stadium31) (gerichtsbarkeit : Wertung) : Folge31 × Ausgang :=
  (match st with
    | .antrag => .zurueckweisung
    | .bewilligt => .einstellung,
   folgeWenn (Wertung.nicht gerichtsbarkeit))

/-- **§ 31 Abs 2:** In militärischen oder vom Militär besetzten Gebäuden ‚kann die Vornahme von Exekutionshandlungen erst nach vorgängiger Anzeige an den Commandanten des Gebäudes und unter Zuziehung einer von diesem beigegebenen Militärperson erfolgen‘: beide notwendig (‚erst nach‘); die Anzeige muss vor dem Tag der Handlung liegen (`zuvor27a`, derselbe Tag `offen`).
    * @key p31/abs2 -/
def militaergebaeude31 (militaerischOderBesetzt : Wertung) (anzeige : Option KalenderTag) (handlung : KalenderTag) (militaerpersonZugezogen : Bool) : Ausgang :=
  nurWenn27a militaerischOderBesetzt (Wertung.und (zuvor27a anzeige handlung) (Wertung.ofBool militaerpersonZugezogen))

/-! ## Beteiligung am Vollzug (§ 32) -/

/-- **§ 32 Abs 1 Satz 1:** ‚Alle an einer Exekutionshandlung Beteiligten können bei deren Vornahme anwesend sein‘: Befugnis für Beteiligte; für andere ‚nicht geregelt‘. Satz 2 gibt dem Vollstreckungsorgan die Befugnis, Störer zu entfernen (`entfernung`, Ergebnis von `entfernung32`); erst die tatsächliche Entfernung (`entfernt`) nimmt das Recht auf Anwesenheit (Folgerung: wer nach Satz 2 entfernt worden ist, kann nicht mehr anwesend sein, `ausgeschlossen`). Solange niemand entfernt ist, gilt Satz 1, auch wenn die Befugnis zur Entfernung besteht. Entfernt ohne Befugnis nach Satz 2: Satz 2 deckt die Entfernung nicht, es bleibt Satz 1; bei offener Befugnis `offen`.
    * @key p32/abs1/satz1 -/
def anwesenheit32 (beteiligter entfernt : Bool) (entfernung : Ausgang) : Ausgang :=
  let satz1 : Ausgang := if beteiligter then .besteht else .nichtGeregelt
  if entfernt then
    match entfernung with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => satz1
  else satz1

/-- **§ 32 Abs 1 Satz 2:** ‚Personen, welche die Exekutionshandlung stören oder sich unangemessen betragen, können vom Vollstreckungsorgan entfernt werden‘ (Befugnis; je eine Wertung).
    * @key p32/abs1/satz2 -/
def entfernung32 (stoert unangemessen : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder stoert unangemessen)

/-- **§ 32 Abs 2:** ‚Die Ladung zu einer vom Vollstreckungsorgan vorzunehmenden Amtshandlung obliegt diesem‘: dem Vollstreckungsorgan `besteht`; dem Gericht und dem Verwalter (`Vollzug16.Organ16`) sagt Abs 2 nichts (kein Umkehrschluss). Für Amtshandlungen anderer ‚nicht geregelt‘.
    * @key p32/abs2 -/
def ladung32 (amtshandlungDesVollstreckungsorgans : Bool) (s : Vollzug16.Organ16) : Ausgang :=
  match amtshandlungDesVollstreckungsorgans, s with
  | true, .vollstreckungsorgan => .besteht
  | _, _ => .nichtGeregelt

/-- **§ 32 Abs 3 Satz 2:** ‚Kommt der betreibende Gläubiger nicht zu diesem Termin, so wird in seiner Abwesenheit vollzogen‘: mit Antrag, Verständigung (‚diesem Termin‘, Satz 1) und Nichterscheinen (`nichtGekommen`) `besteht`. Ist er erschienen, sagt Satz 2 nichts (‚nicht geregelt‘; vollzogen wird unter seiner Beteiligung). Ohne Verständigung trotz Antrags gilt Satz 4 (`weitererTermin32`); ob der Vollzug ohne ihn dann stattfinden durfte, sagt der Text nicht (‚nicht geregelt‘).
    * @key p32/abs3/satz2 -/
def vollzugInAbwesenheit32 (antrag verstaendigt nichtGekommen : Bool) : Ausgang :=
  if antrag && verstaendigt && nichtGekommen then .besteht else .nichtGeregelt

/-- **§ 32 Abs 3 Satz 1 und 3:** Ist der betreibende Gläubiger vom (nächsten) Vollzug zu benachrichtigen? Beantragt er die Beteiligung, ist ihm Zeit und Ort bekannt zu geben (`besteht`). ‚In diesem Fall‘ (Satz 2: verständigt und nicht gekommen, `vollzugInAbwesenheit32`) ist er von weiteren Vollzügen ‚nur mehr auf neuerlichen Antrag‘ zu benachrichtigen: ohne neuerlichen Antrag `ausgeschlossen`, mit ihm `besteht`. Ohne Antrag ‚nicht geregelt‘.
    * @key p32/abs3/satz1
    * @key p32/abs3/satz3 -/
def benachrichtigung32 (antrag verstaendigt nichtGekommen neuerlicherAntrag : Bool) : Ausgang :=
  if !antrag then .nichtGeregelt
  else if vollzugInAbwesenheit32 antrag verstaendigt nichtGekommen = .besteht && !neuerlicherAntrag then .ausgeschlossen
  else .besteht

/-- **§ 32 Abs 3 Satz 4:** ‚Wird der betreibende Gläubiger trotz Antrags nicht vom Termin verständigt, so hat ein weiterer Termin von Amts wegen unter seiner Beteiligung stattzufinden‘ (`besteht`); sonst ‚nicht geregelt‘.
    * @key p32/abs3/satz4 -/
def weitererTermin32 (antrag verstaendigt : Bool) : Ausgang :=
  if antrag && !verstaendigt then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 27a Abs 1 und RS0135402:** Urkunde zur überwiesenen Forderung, deren Notwendigkeit offen ist: für den Verwalter nach dem Wortlaut `offen`, nach der Rechtsprechung `besteht`; beide zusammen `offen`. Dem Betreibenden: Wortlaut ‚nicht geregelt‘, Rechtsprechung `besteht`. Dem Vollstreckungsorgan gleich. Nicht nötige Unterlage ohne Bezug zur Forderung: ‚nicht geregelt‘. -/
theorem unterlagen27a_sichten :
    unterlagen27a .wortlaut .verwalter true .offen = .offen ∧ unterlagen27a .rechtsprechung .verwalter true .offen = .besteht ∧
    unterlagenBeide27a .verwalter true .offen = .offen ∧
    unterlagen27a .wortlaut .betreibender true .ja = .nichtGeregelt ∧ unterlagen27a .rechtsprechung .betreibender true .ja = .besteht ∧
    unterlagenBeide27a .vollstreckungsorgan true .ja = .besteht ∧ unterlagenBeide27a .vollstreckungsorgan true .offen = .offen ∧
    unterlagenBeide27a .verwalter false .nein = .nichtGeregelt ∧ unterlagen27a .rechtsprechung .betreibender false .ja = .nichtGeregelt ∧
    unterlagenBeide27a .betreibender true .ja = .offen := by
  decide

/-- **§ 27a Abs 1 Satz 2 und Abs 2:** Sperre am gepfändeten Objekt: Mitwirkung `besteht`; Erzwingung nach dem Wortlaut `besteht`, nach RS0135334 nur mit Antrag und nach einer Verletzung (sonst `ausgeschlossen`, offene Verletzung `offen`); bloße Aufforderung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. Haft bei beharrlicher Verweigerung ohne Grund. -/
theorem erzwingung27a_beispiele :
    sperren27a true .ja = .besteht ∧ sperren27a false .ja = .nichtGeregelt ∧ sperren27a true .offen = .offen ∧
    erzwingung27a .wortlaut .erzwingung .besteht false .nein = .besteht ∧
    erzwingung27a .rechtsprechung .erzwingung .besteht false .ja = .ausgeschlossen ∧
    erzwingung27a .rechtsprechung .erzwingung .besteht true .nein = .ausgeschlossen ∧
    erzwingung27a .rechtsprechung .erzwingung .besteht true .ja = .besteht ∧
    erzwingung27a .rechtsprechung .erzwingung .besteht true .offen = .offen ∧
    erzwingung27a .rechtsprechung .erzwingung .nichtGeregelt true .ja = .nichtGeregelt ∧
    erzwingung27a .wortlaut .erzwingung .offen true .ja = .offen ∧ erzwingung27a .wortlaut .erzwingung .ausgeschlossen true .ja = .nichtGeregelt ∧
    erzwingung27a .wortlaut .blosseAufforderung .besteht true .ja = .nichtGeregelt ∧
    erzwingung27a .rechtsprechung .blosseAufforderung .besteht true .ja = .ausgeschlossen ∧
    haft27a .besteht .ja .ja = .besteht ∧ haft27a .besteht .ja .nein = .nichtGeregelt ∧ haft27a .besteht .nein .ja = .nichtGeregelt ∧
    haft27a .nichtGeregelt .ja .ja = .nichtGeregelt ∧ haft27a .offen .ja .ja = .offen := by
  decide

/-- **§ 27a Abs 3 und Abs 4 Satz 1:** Personenbezogene Daten auf dem zu pfändenden Objekt: Löschen `besteht`, anderweitige Speicherung zu ermöglichen auch ohne personenbezogene Daten; ohne Daten oder Pfändung ‚nicht geregelt‘. Vermerk, wenn nicht möglich oder nicht tunlich. -/
theorem daten27a_beispiele :
    daten27a .verpflichteterLoescht true true .ja = .besteht ∧ daten27a .verpflichteterLoescht true true .nein = .nichtGeregelt ∧
    daten27a .speicherungErmoeglichen true true .nein = .besteht ∧ daten27a .speicherungErmoeglichen true false .ja = .nichtGeregelt ∧
    daten27a .verpflichteterLoescht false true .ja = .nichtGeregelt ∧
    vermerk27a .nein .ja = .besteht ∧ vermerk27a .ja .nein = .besteht ∧ vermerk27a .ja .ja = .nichtGeregelt ∧
    vermerk27a .ja .offen = .offen := by
  decide

/-- **§ 27a Abs 4, Fristende auf dem Feiertag:** Aufforderung am Dienstag, 24. 11. 2026: das rechnerische Ende ist der Feiertag 8. 12. 2026, die Frist endet am 9. 12. Nicht nachgeholt: Sachverständiger am 8. und 9. 12. noch ‚nicht geregelt‘, ab 10. 12. `besteht`; am Tag der Aufforderung ‚nicht geregelt‘; am 8. oder 9. 12. nachgeholt ‚nicht geregelt‘, am 15. 12. `offen`; am Tag der Aufforderung nachgeholt ‚nicht geregelt‘. Unmöglich (`none`): Stichtag vor der Aufforderung, ‚nachgeholt‘ am Vortag der Aufforderung. -/
theorem sachverstaendiger27a_feiertag :
    nachholfristEnde27a (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 9) ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) none (kt 2026 11 24) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 8) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 9) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 10) = some .besteht ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 8)) (kt 2026 12 20) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 9)) (kt 2026 12 20) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 15)) (kt 2026 12 20) = some .offen ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 15)) (kt 2026 12 14) = some .besteht ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) none (kt 2026 11 23) = none ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 11 24)) (kt 2026 12 20) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 11 23)) (kt 2026 12 20) = none ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 24) (some (kt 2026 11 23)) (kt 2026 11 23) = none := by
  decide +kernel

/-- **§ 27a Abs 4, Werktag:** Aufforderung am Montag, 30. 11. 2026: Ende am Montag, 14. 12. 2026; Sachverständiger am 14. 12. ‚nicht geregelt‘, am 15. 12. `besteht`. -/
theorem sachverstaendiger27a_grenze :
    nachholfristEnde27a (argKalender .offen) (kt 2026 11 30) = .am (tagNr 2026 12 14) ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 30) none (kt 2026 12 14) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 30) none (kt 2026 12 15) = some .besteht ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 11 30) (some (kt 2026 12 20)) (kt 2026 12 20) = some .offen := by
  decide +kernel

/-- **§ 27a Abs 4, Fristende am Karfreitag:** Aufforderung am Freitag, 20. 3. 2026: die 14 Tage enden rechnerisch am Karfreitag, 3. 4. 2026; ob das Ende auf Dienstag, 7. 4. rückt, ist offen. Sachverständiger am 3. 4. ‚nicht geregelt‘, am 7. 4. `offen`, am 8. 4. `besteht`. -/
theorem sachverstaendiger27a_karfreitag :
    nachholfristEnde27a (argKalender .offen) (kt 2026 3 20) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 3 20) none (kt 2026 4 3) = some .nichtGeregelt ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 3 20) none (kt 2026 4 7) = some .offen ∧
    sachverstaendiger27a (argKalender .offen) (kt 2026 3 20) none (kt 2026 4 8) = some .besteht := by
  decide +kernel

/-- **§ 28 und RS0000683:** Eine Exekution, die den Verkehr einer beaufsichtigten Verkehrsanstalt stören könnte: ohne Einvernehmen `ausgeschlossen`, mit Einvernehmen und Einschränkungen ‚nicht geregelt‘ (die Bedingung ist erfüllt), offene Eignung zur Störung ohne Einvernehmen `offen`; nicht geeignet zu stören ‚nicht geregelt‘. -/
theorem verkehrsanstalt28_beispiele :
    verkehrsanstalt28 .ja .ja .ja .nein .ja = .ausgeschlossen ∧ verkehrsanstalt28 .ja .ja .ja .ja .nein = .ausgeschlossen ∧
    verkehrsanstalt28 .ja .ja .ja .ja .ja = .nichtGeregelt ∧ verkehrsanstalt28 .ja .ja .offen .nein .ja = .offen ∧
    verkehrsanstalt28 .ja .ja .offen .ja .ja = .nichtGeregelt ∧ verkehrsanstalt28 .ja .ja .nein .nein .nein = .nichtGeregelt ∧
    verkehrsanstalt28 .ja .ja .ja .offen .ja = .offen := by
  decide

/-- **Grenze (§ 29):** Beginn am 9. 12. 2026 gegen einen Soldaten im Dienst: Verständigung am 7. 12. genügt (‚nicht geregelt‘), am 9. 12. `offen`, am 10. 12. oder gar nicht `ausgeschlossen`; außer Dienst ‚nicht geregelt‘, offener Dienst ohne Verständigung `offen`. -/
theorem beginn29_grenze :
    beginn29 true .ja (some (kt 2026 12 7)) (kt 2026 12 9) = .nichtGeregelt ∧
    beginn29 true .ja (some (kt 2026 12 8)) (kt 2026 12 9) = .nichtGeregelt ∧
    beginn29 true .ja (some (kt 2026 12 9)) (kt 2026 12 9) = .offen ∧
    beginn29 true .ja (some (kt 2026 12 10)) (kt 2026 12 9) = .ausgeschlossen ∧
    beginn29 true .ja none (kt 2026 12 9) = .ausgeschlossen ∧
    beginn29 true .nein none (kt 2026 12 9) = .nichtGeregelt ∧ beginn29 false .ja none (kt 2026 12 9) = .nichtGeregelt ∧
    beginn29 true .offen none (kt 2026 12 9) = .offen ∧ beginn29 true .offen (some (kt 2026 12 8)) (kt 2026 12 9) = .nichtGeregelt := by
  decide

/-- **§ 30, 8. Dezember:** Dienstag, 8. 12. 2026 (Mariä Empfängnis), 10:00 Uhr: ohne Grund `ausgeschlossen`; dringend `besteht`; nach einem erfolglosen Versuch am Montag, 7. 12., 10:00 Uhr `besteht`; nach einem Versuch am 7. 12. um 23:00 Uhr (Nacht) `ausgeschlossen`. Montag, 7. 12., 10:00 Uhr: `besteht` ohne Grund. Der 24. 12. und der Karfreitag (3. 4. 2026) sind keine Ruhetage, der 26. 12. schon. -/
theorem vollzugszeit30_feiertag :
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .ja none = some .besteht ∧
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩) = some .besteht ∧
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 7, Uhrzeit.um 23 0⟩) = some .ausgeschlossen ∧
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩ .nein none = some .besteht ∧
    vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .offen none = some .offen ∧
    ruhetag30 (argKalender .offen) (kt 2026 12 24) = false ∧ ruhetag30 (argKalender .offen) (kt 2026 4 3) = false ∧
    ruhetag30 (argKalender .offen) (kt 2026 12 26) = true ∧ ruhetag30 (argKalender .offen) (kt 2028 12 8) = true := by
  decide +kernel

/-- **Grenzen der Uhrzeit (§ 30 Abs 2):** Montag, 7. 12. 2026: 21:59 Uhr `besteht` ohne Grund, 22:00 Uhr `ausgeschlossen`; 5:59 Uhr `ausgeschlossen`, 6:00 Uhr `offen` (Wortlautfrage: mit 6:00 Uhr in der Sperrzeit `ausgeschlossen`, ohne `besteht`), 6:01 Uhr `besteht`. Ein Versuch am Freitag, 4. 12., um 6:00 Uhr war je nach Lesart zur Tageszeit oder nicht. -/
theorem vollzugszeit30_uhrzeit_grenze :
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 21 59⟩ .nein none = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 22 0⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 5 59⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .offen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 1⟩ .nein none = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .ja none = some .besteht ∧
    vollzugszeitNach30 .samstagKeinWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagKeinWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .besteht ∧
    vollzugszeitNach30 .samstagWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 4, Uhrzeit.um 6 0⟩) = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 4, Uhrzeit.um 6 0⟩) = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 4, Uhrzeit.um 6 0⟩) = some .offen ∧
    sperrzeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ = .offen ∧ sperrzeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 6 0⟩ = .ja := by
  decide +kernel

/-- **§ 30 Abs 2 Z 2, Lesarten (Samstag als Werktag):** Erfolgloser Versuch am Samstag, 5. 12. 2026, 10:00 Uhr; Vollzug am Sonntag, 6. 12., 10:00 Uhr: ohne Samstag als Werktag `ausgeschlossen`, mit ihm `besteht`; beide zusammen `offen`. Ein Versuch am Freitag, 4. 12., 14:00 Uhr öffnet in beiden Lesarten. Ein ‚früherer‘ Versuch nach dem Vollzug: `none`. Zusammen mit 6:00 Uhr: Vollzug am Montag, 7. 12., 6:00 Uhr nach einem Versuch am Samstag, 10:00 Uhr, ist nur in der strengsten Lesart (Samstag kein Werktag, 6:00 Uhr in der Sperrzeit) `ausgeschlossen`; Vollzug am Sonntag nach einem Versuch am Samstag, 6:00 Uhr, nur in der mildesten (Samstag Werktag, 6:00 Uhr frei) `besteht`; beide Male zusammen `offen`. -/
theorem vollzugszeit30_lesarten :
    vollzugszeitNach30 .samstagKeinWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .offen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 4, Uhrzeit.um 14 0⟩) = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩) = none ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 6, Uhrzeit.um 9 59⟩) = some .ausgeschlossen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩) = none ∧
    vollzugszeitNach30 .samstagKeinWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 10 0⟩) = some .offen ∧
    vollzugszeitNach30 .samstagWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 6 0⟩) = some .besteht ∧
    vollzugszeitNach30 .samstagWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 6 0⟩) = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagKeinWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 6 0⟩) = some .ausgeschlossen ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 6, Uhrzeit.um 10 0⟩ .nein (some ⟨kt 2026 12 5, Uhrzeit.um 6 0⟩) = some .offen := by
  decide +kernel

/-- **Satz (§ 30 Abs 1, für alle Eingaben):** Außerhalb der Sperrzeit (in der Lesart `s`) darf das Vollstreckungsorgan vollziehen, wie immer Dringlichkeit und früherer Versuch liegen (der Versuch muss vorher liegen). -/
theorem vollzugszeit30_ausserhalb (l : Lesart30) (s : Sechs30) (k : Fristkalender) (z : Zeitpunkt30) (d : Wertung) (v : Option Zeitpunkt30)
    (h : sperrzeitNach30 s k z = false) (hv : ∀ w, v = some w → frueher30 w z = true) :
    vollzugszeitNach30 l s k z d v = some .besteht := by
  cases v with
  | none => simp [vollzugszeitNach30, zulaessigkeit30, h]
  | some w => simp [vollzugszeitNach30, zulaessigkeit30, h, hv w rfl]

/-- **Satz (§ 30 Abs 2, für alle Eingaben):** Ein `ausgeschlossen` gibt es nur in der Sperrzeit (in derselben Lesart `s`). -/
theorem vollzugszeit30_ausschluss_nur_in_sperrzeit (l : Lesart30) (s : Sechs30) (k : Fristkalender) (z : Zeitpunkt30) (d : Wertung)
    (v : Option Zeitpunkt30) (h : vollzugszeitNach30 l s k z d v = some .ausgeschlossen) : sperrzeitNach30 s k z = true := by
  unfold vollzugszeitNach30 at h
  cases v with
  | none =>
    simp only [Option.some.injEq] at h
    revert h; unfold zulaessigkeit30; cases sperrzeitNach30 s k z <;> cases d <;> simp
  | some w =>
    by_cases hf : frueher30 w z = true
    · simp only [hf, ite_true, Option.some.injEq] at h
      revert h; unfold zulaessigkeit30
      cases sperrzeitNach30 s k z <;> cases Wertung.oder d (Wertung.ofBool (werktagZurTageszeit30 l s k w)) <;> simp
    · simp [hf] at h

/-- Hilfssatz: In der Lesart mit 6:00 Uhr rechnet die Nachtzeit für alle Uhrzeiten wie `AbgEO.Vollzug.nachts`. -/
theorem nachtsNach30_wie_abgeo (u : Uhrzeit) :
    nachtsNach30 .eingeschlossen u = AbgEO.Vollzug.nachts u := by
  have h6 : ∀ p q, (Uhrzeit.um 6 0 p q).minute = 360 := fun _ _ => rfl
  have h22 : ∀ p q, (Uhrzeit.um 22 0 p q).minute = 1320 := fun _ _ => rfl
  simp only [nachtsNach30, AbgEO.Vollzug.nachts, Uhrzeit.zwischen, h6, h22]
  by_cases h1 : 1320 ≤ u.minute <;> by_cases h2 : u.minute < 360 <;> by_cases h3 : u.minute ≤ 360 <;>
    by_cases h4 : u.minute = 360 <;> simp [h1, h2, h3, h4] <;> omega

/-- Hilfssatz: Im Kalender 2026/27 rechnet der Ruhetag wie `AbgEO.Vollzug.ruhetag`. -/
theorem ruhetag30_wie_abgeo (t : KalenderTag) :
    ruhetag30 kalender2026 t = AbgEO.Vollzug.ruhetag AVG.Fristen.kalender2026 t.val.toTag := by
  simp [ruhetag30, AbgEO.Vollzug.ruhetag, anerkannterFeiertag, kalender2026]

/-- **Uneinheitlichkeit der Modelle, eine Lesart wie `AbgEO.Vollzug` (§ 9 AbgEO, für alle Zeitpunkte):** § 9 AbgEO hat denselben Wortlaut (‚von 22 bis 6 Uhr‘); `AbgEO.Vollzug` rechnet 6:00 Uhr als Modellentscheidung zur Sperrzeit und den Samstag nicht als Werktag. In genau diesen Lesarten (6:00 Uhr eingeschlossen, Samstag kein Werktag), im Kalender 2026/27 und bei entschiedener Dringlichkeit rechnet § 30 Abs 2 EO wie § 9 AbgEO: `AbgEO.Vollzug.zulaessig` zulässig heißt `besteht`, unzulässig `ausgeschlossen`, mit und ohne früheren Versuch. Die andere Lesart zu 6:00 Uhr weicht ab (`vollzugszeit30_sechs_uhr_lesarten`); eine Rechtsabweichung ist das nicht. -/
theorem vollzugszeit30_wie_abgeo9 (z : Zeitpunkt30) (v : Option Zeitpunkt30) (d : Bool) (hf : ∀ w, v = some w → frueher30 w z = true) :
    vollzugszeitNach30 .samstagKeinWerktag .eingeschlossen kalender2026 z (Wertung.ofBool d) v =
      some (ausAbgEO30 (AbgEO.Vollzug.zulaessig AVG.Fristen.kalender2026 ⟨z.tag.val.toTag, z.uhrzeit⟩ d
        (v.map fun w => ⟨w.tag.val.toTag, w.uhrzeit⟩))) := by
  have hs : ∀ w : Zeitpunkt30,
      sperrzeitNach30 .eingeschlossen kalender2026 w = AbgEO.Vollzug.sperrzeit AVG.Fristen.kalender2026 ⟨w.tag.val.toTag, w.uhrzeit⟩ := by
    intro w
    simp only [sperrzeitNach30, nachtsNach30_wie_abgeo, ruhetag30_wie_abgeo, AbgEO.Vollzug.sperrzeit]
  have hw : ∀ w : Zeitpunkt30, werktagZurTageszeit30 .samstagKeinWerktag .eingeschlossen kalender2026 w =
      !AbgEO.Vollzug.sperrzeit AVG.Fristen.kalender2026 ⟨w.tag.val.toTag, w.uhrzeit⟩ := by
    intro w
    simp only [werktagZurTageszeit30, werktag30, nachtsNach30_wie_abgeo, AbgEO.Vollzug.sperrzeit, AbgEO.Vollzug.ruhetag]
    have hfei : anerkannterFeiertag kalender2026 w.tag.val.toTag =
        (AVG.Fristen.kalender2026.freieTage.contains w.tag.val.toTag && !AVG.Fristen.kalender2026.keineFeiertage.contains w.tag.val.toTag) := by
      simp [anerkannterFeiertag, kalender2026]
    rw [hfei]
    have hwt : wtNr w.tag.val.toTag < 7 := Nat.mod_lt _ (by decide)
    generalize wtNr w.tag.val.toTag = n at hwt ⊢
    cases (AVG.Fristen.kalender2026.freieTage.contains w.tag.val.toTag && !AVG.Fristen.kalender2026.keineFeiertage.contains w.tag.val.toTag) <;>
      cases AbgEO.Vollzug.nachts w.uhrzeit <;>
      (by_cases h5 : n = 5 <;> by_cases h6 : n = 6 <;> by_cases h56 : 5 ≤ n <;> simp_all <;> omega)
  cases v with
  | none =>
    simp only [vollzugszeitNach30, hs z, AbgEO.Vollzug.zulaessig, Option.map]
    cases AbgEO.Vollzug.sperrzeit AVG.Fristen.kalender2026 ⟨z.tag.val.toTag, z.uhrzeit⟩ <;> cases d <;> rfl
  | some w =>
    simp only [vollzugszeitNach30, hf w rfl, ite_true, hs z, hw w, AbgEO.Vollzug.zulaessig, Option.map]
    cases AbgEO.Vollzug.sperrzeit AVG.Fristen.kalender2026 ⟨z.tag.val.toTag, z.uhrzeit⟩ <;>
      cases d <;> cases AbgEO.Vollzug.sperrzeit AVG.Fristen.kalender2026 ⟨w.tag.val.toTag, w.uhrzeit⟩ <;> rfl

/-- **§ 30 Abs 2, 6:00 Uhr (Lesarten):** Um 6:00 Uhr an einem Montag ohne Grund: in der Lesart ‚6:00 Uhr eingeschlossen‘ `ausgeschlossen`, wie `AbgEO.Vollzug.zulaessig` (unzulässig); in der Lesart ‚ausgeschlossen‘ `besteht`; beide zusammen `offen`. -/
theorem vollzugszeit30_sechs_uhr_lesarten :
    AbgEO.Vollzug.zulaessig AVG.Fristen.kalender2026 ⟨tagNr 2026 12 7, Uhrzeit.um 6 0⟩ false none = .unzulaessig ∧
    vollzugszeitNach30 .samstagKeinWerktag .eingeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeitNach30 .samstagKeinWerktag .ausgeschlossen kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .besteht ∧
    vollzugszeit30 kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩ .nein none = some .offen := by
  decide +kernel

/-- **§ 30 Abs 1 Satz 1 und § 24 Abs 1:** Montag, 7. 12. 2026, 10:00 Uhr: ein Gerichtsvollzieher darf vollziehen (`besteht`); eine Person, die kein Gerichtsbediensteter ist, ist kein Vollstreckungsorgan (‚nicht geregelt‘). Am Feiertag 8. 12. ohne Grund: ein anderer Gerichtsbediensteter in einem besonderen Fall, dessen Eignung offen ist, `offen`; ein Gerichtsvollzieher `ausgeschlossen`. -/
theorem vollzugszeitDurch30_beispiele :
    vollzugszeitDurch30 .gerichtsvollzieher .nein .nein kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩ .nein none = some .besteht ∧
    vollzugszeitDurch30 .keinGerichtsbediensteter .ja .ja kalender2026 ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩ .nein none = some .nichtGeregelt ∧
    vollzugszeitDurch30 .andererGerichtsbediensteter .ja .offen kalender2026 ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein none = some .offen ∧
    vollzugszeitDurch30 .andererGerichtsbediensteter .ja .ja kalender2026 ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein none = some .ausgeschlossen ∧
    vollzugszeitDurch30 .gerichtsvollzieher .nein .nein kalender2026 ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩ .nein none = some .ausgeschlossen := by
  decide +kernel

/-- **Satz (§ 24 Abs 1, Zuständigkeit des Vollstreckungsorgans, für alle Eingaben):** Eine Befugnis oder Pflicht des Vollstreckungsorgans (`alsOrgan27a`) besteht für eine Person nur, wenn sie nach § 24 Abs 1 als Vollstreckungsorgan einschreitet (`Vollstreckungsorgan24.vollstreckungsorgan24`) und die Befugnis selbst besteht; für einen Gerichtsvollzieher (§ 24 Abs 1 Satz 1) gilt der Ausgang unverändert, für eine Person, die kein Gerichtsbediensteter ist, gibt es keinen. -/
theorem alsOrgan27a_nach24 (b : Bediensteter24) (f g : Wertung) (x : Ausgang) :
    (alsOrgan27a b f g x = .besteht → vollstreckungsorgan24 b f g = .besteht ∧ x = .besteht) ∧
    alsOrgan27a .gerichtsvollzieher f g x = x ∧ alsOrgan27a .keinGerichtsbediensteter f g x = .nichtGeregelt := by
  refine ⟨?_, rfl, rfl⟩
  intro h
  unfold alsOrgan27a at h
  cases hv : vollstreckungsorgan24 b f g <;> rw [hv] at h
  · exact ⟨rfl, h⟩
  · cases h
  · cases h
  · by_cases hx : x = .nichtGeregelt <;> simp [hx] at h

/-- **Brücke (für alle Tage):** Der offene Fristrahmen aus `Bewilligung7.rahmen7` zwischen keiner Verschiebung und `Regel.zpo126` ist derselbe wie `ZPO.Bevollmaechtigte34.tagesfristEndeOffen` (rechnerisches Ende bis zum nach § 126 Abs 2 ZPO verschobenen). -/
theorem rahmen7_wie_tagesfrist27a (k : Fristkalender) (e n : Tag) :
    Bewilligung7.rahmen7 .keine .zpo126 k (e + n) = ZPO.Bevollmaechtigte34.tagesfristEndeOffen k e n := by
  have hk : ∀ t, Regel.keine.ende k t = .am t := by
    intro t
    have h0 : ∀ b, Regel.keine.verschiebe k b t = t := by
      intro b; unfold Regel.verschiebe
      cases AVG.Fristen.maxVerschiebung <;> simp [Grundlagen.Fristende.verschiebeP, Regel.frei]
    unfold Regel.ende; cases k.karfreitagNotifiziert <;> simp [h0, Ende.aus]
  have hz := ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k e n
  have hle : e + n ≤ ZPO.Bevollmaechtigte34.tagesfristEnde k e n :=
    Grundlagen.Fristende.verschiebeP_nie_frueher _ _ _
  simp only [Bewilligung7.rahmen7, hk, hz, Ende.frueh, Ende.spaet, ZPO.Bevollmaechtigte34.tagesfristEndeOffen,
    ZPO.Bevollmaechtigte34.tagesfristRechnerisch, Nat.min_eq_left hle, Nat.max_eq_right hle]

/-- **§ 31 und RS0128009, RS0053186:** Immunität: ohne Weg über das Justizministerium oder ohne Einvernehmen `ausgeschlossen`, mit beidem ‚nicht geregelt‘, ohne Immunität ‚nicht geregelt‘, offene Immunität ohne Einvernehmen `offen`. Kunstgegenstand eines fremden Staates ohne hoheitlichen Zweck nicht immun (`ausgeschlossen`); Klärung im Einstellungsverfahren, wenn nicht aus dem Antrag ableitbar. Ohne Gerichtsbarkeit: Antrag zurückweisen, bewilligte Exekution einstellen. -/
theorem immunitaet31_beispiele :
    immunitaet31 .ja .ja .nein = .ausgeschlossen ∧ immunitaet31 .ja .nein .ja = .ausgeschlossen ∧
    immunitaet31 .ja .ja .ja = .nichtGeregelt ∧ immunitaet31 .nein .nein .nein = .nichtGeregelt ∧
    immunitaet31 .offen .ja .nein = .offen ∧
    immunitaetKunstgegenstand31 true .nein = .ausgeschlossen ∧ immunitaetKunstgegenstand31 true .ja = .nichtGeregelt ∧
    immunitaetKunstgegenstand31 false .nein = .nichtGeregelt ∧
    klaerung31 true = .bewilligung ∧ klaerung31 false = .einstellung39 ∧
    ohneGerichtsbarkeit31 .antrag .nein = (.zurueckweisung, .besteht) ∧ ohneGerichtsbarkeit31 .bewilligt .nein = (.einstellung, .besteht) ∧
    ohneGerichtsbarkeit31 .bewilligt .ja = (.einstellung, .nichtGeregelt) ∧ ohneGerichtsbarkeit31 .antrag .offen = (.zurueckweisung, .offen) := by
  decide

/-- **Grenze (§ 31 Abs 2):** Handlung am 9. 12. 2026 im Militärgebäude: Anzeige am 8. 12. und Militärperson zugezogen ‚nicht geregelt‘ (Bedingung erfüllt); Anzeige am 9. 12. `offen`; ohne Militärperson oder ohne Anzeige `ausgeschlossen`; kein Militärgebäude ‚nicht geregelt‘. -/
theorem militaergebaeude31_grenze :
    militaergebaeude31 .ja (some (kt 2026 12 8)) (kt 2026 12 9) true = .nichtGeregelt ∧
    militaergebaeude31 .ja (some (kt 2026 12 9)) (kt 2026 12 9) true = .offen ∧
    militaergebaeude31 .ja (some (kt 2026 12 8)) (kt 2026 12 9) false = .ausgeschlossen ∧
    militaergebaeude31 .ja none (kt 2026 12 9) true = .ausgeschlossen ∧
    militaergebaeude31 .nein none (kt 2026 12 9) false = .nichtGeregelt := by
  decide

/-- **§ 32 Abs 1 und 2:** Ein Beteiligter darf anwesend sein, auch wenn er stört, solange er nicht entfernt ist; ist er wegen Störung entfernt worden, hat er das Recht nicht mehr; offene Störung und Entfernung `offen`; ohne Grund entfernt bleibt das Recht. Ein Nichtbeteiligter: ‚nicht geregelt‘, nach berechtigter Entfernung `ausgeschlossen`. Die Ladung obliegt dem Vollstreckungsorgan, nicht nach Abs 2 dem Gericht oder dem Verwalter. -/
theorem beteiligung32_beispiele :
    anwesenheit32 true false (entfernung32 .nein .nein) = .besteht ∧ anwesenheit32 true false (entfernung32 .ja .nein) = .besteht ∧
    anwesenheit32 true true (entfernung32 .ja .nein) = .ausgeschlossen ∧ anwesenheit32 true true (entfernung32 .nein .ja) = .ausgeschlossen ∧
    anwesenheit32 true true (entfernung32 .offen .nein) = .offen ∧ anwesenheit32 true true (entfernung32 .nein .nein) = .besteht ∧
    anwesenheit32 false false (entfernung32 .nein .nein) = .nichtGeregelt ∧ anwesenheit32 false true (entfernung32 .offen .nein) = .offen ∧
    anwesenheit32 false true (entfernung32 .ja .nein) = .ausgeschlossen ∧ anwesenheit32 false true (entfernung32 .nein .nein) = .nichtGeregelt ∧
    anwesenheit32 false false (entfernung32 .ja .nein) = .nichtGeregelt ∧
    ladung32 true .vollstreckungsorgan = .besteht ∧ ladung32 true .gericht = .nichtGeregelt ∧ ladung32 true .verwalter = .nichtGeregelt ∧
    ladung32 false .vollstreckungsorgan = .nichtGeregelt := by
  decide

/-- **Satz (§ 32 Abs 1, für alle Eingaben):** Die bloße Befugnis zur Entfernung nimmt das Recht auf Anwesenheit nicht: Solange niemand entfernt ist, gibt es kein `ausgeschlossen`, und ein Beteiligter darf anwesend sein. -/
theorem anwesenheit32_erst_entfernt (e : Ausgang) :
    anwesenheit32 true false e = .besteht ∧ ∀ b, anwesenheit32 b false e ≠ .ausgeschlossen := by
  refine ⟨rfl, ?_⟩
  intro b; cases b <;> simp [anwesenheit32]

/-- **§ 32 Abs 3:** Antrag: bekannt zu geben; verständigt und nicht gekommen: Vollzug in Abwesenheit, weitere Benachrichtigung nur auf neuerlichen Antrag; verständigt und gekommen: kein Vollzug in Abwesenheit und Benachrichtigung wie bisher; nicht verständigt: weiterer Termin von Amts wegen, Satz 3 greift nicht. Ohne Antrag ‚nicht geregelt‘. -/
theorem beteiligung32_abs3 :
    benachrichtigung32 true true false false = .besteht ∧ benachrichtigung32 true true true false = .ausgeschlossen ∧
    benachrichtigung32 true true true true = .besteht ∧ benachrichtigung32 true false true false = .besteht ∧
    benachrichtigung32 false true true false = .nichtGeregelt ∧
    vollzugInAbwesenheit32 true true true = .besteht ∧ vollzugInAbwesenheit32 true true false = .nichtGeregelt ∧
    vollzugInAbwesenheit32 true false true = .nichtGeregelt ∧ vollzugInAbwesenheit32 false true true = .nichtGeregelt ∧
    weitererTermin32 true false = .besteht ∧ weitererTermin32 true true = .nichtGeregelt ∧ weitererTermin32 false false = .nichtGeregelt := by
  decide

/-- **Satz (§ 32 Abs 3 Satz 2 und 4, für alle Eingaben):** Nie zugleich ein Vollzug in Abwesenheit nach Satz 2 und ein weiterer Termin nach Satz 4; ist der Gläubiger zum Termin gekommen, wird nicht nach Satz 2 in seiner Abwesenheit vollzogen. -/
theorem abwesenheit32_oder_termin (a v n : Bool) :
    ¬ (vollzugInAbwesenheit32 a v n = .besteht ∧ weitererTermin32 a v = .besteht) ∧ vollzugInAbwesenheit32 a v false ≠ .besteht := by
  cases a <;> cases v <;> cases n <;> decide

end AustrianLawLean.EO.Mitwirkung27a
