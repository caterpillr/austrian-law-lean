import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Nicht autorisierte Zahlungen: Zustimmung, Erstattung und Haftung des Zahlers (§§ 55, 58, 63, 65 bis 68 ZaDiG 2018)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Gesetzesnummer `20010182`, Kurzbezeichnung
ZaDiG 2018). § 4 (`NOR40201147`), § 55 (`NOR40201198`), § 58 (`NOR40201201`), § 63
(`NOR40201206`), § 64 (`NOR40201207`), § 65 (`NOR40201208`), § 66 (`NOR40201209`), § 67
(`NOR40201210`), § 68 (`NOR40201211`). Eine künftige Fassung gibt es nicht (Abfrage mit
`--datum 2028-01-01` liefert für §§ 58, 63, 65, 66, 67, 68 dieselben Dokumentnummern).

Zitate:
* **§ 4 Z 28 ZaDiG 2018:** „starke Kundenauthentifizierung: eine Authentifizierung unter Heranziehung
  von mindestens zwei Elementen der Kategorien Wissen (etwas, das nur der Nutzer weiß), Besitz (etwas,
  das nur der Nutzer besitzt) oder Inhärenz (etwas, das nur der Nutzer ist), die insofern voneinander
  unabhängig sind, als die Nichterfüllung eines Kriteriums die Zuverlässigkeit der anderen nicht in
  Frage stellt, und die so konzipiert ist, dass die Vertraulichkeit der Authentifizierungsdaten
  geschützt ist;“
* **§ 4 Z 20 ZaDiG 2018:** „Verbraucher: eine natürliche Person, die bei den von diesem Bundesgesetz
  erfassten Zahlungsdienstverträgen zu Zwecken handelt, die nicht ihrer gewerblichen oder beruflichen
  Tätigkeit zugerechnet werden können;“
* **§ 55 Abs 1 Satz 1 ZaDiG 2018:** „Handelt es sich bei dem Zahlungsdienstnutzer nicht um einen
  Verbraucher, können der Zahlungsdienstnutzer und der Zahlungsdienstleister vereinbaren, dass § 56
  Abs. 1, § 58 Abs. 3 sowie die §§ 66, 68, 70, 71, 74 und 80 ganz oder teilweise abbedungen werden.“
* **§ 55 Abs 1 Satz 2 ZaDiG 2018:** „Der Zahlungsdienstnutzer und der Zahlungsdienstleister können
  auch andere als die in § 65 vorgesehenen Fristen vereinbaren (Rügeobliegenheit).“
* **§ 55 Abs 2 ZaDiG 2018:** „Soweit in Vereinbarungen zum Nachteil eines Verbrauchers von den Rechten
  und Pflichten bei der Erbringung und Nutzung von Zahlungsdiensten gemäß diesem Hauptstücks
  abgewichen wird, sind diese abweichenden Bestimmungen unwirksam.“
* **§ 58 Abs 1 Satz 1 und 2 ZaDiG 2018:** „Ein Zahlungsvorgang gilt nur dann als autorisiert, wenn
  der Zahler der Ausführung des Zahlungsvorgangs zugestimmt hat. Die Zustimmung hat vor der
  Ausführung zu erfolgen.“
* **§ 58 Abs 1 Satz 4 ZaDiG 2018:** „Gerichtliche oder verwaltungsbehördliche Aufträge ersetzen die
  Zustimmung des Zahlers.“
* **§ 58 Abs 2 Satz 3 ZaDiG 2018:** „Fehlt die Zustimmung zur Ausführung eines Zahlungsvorgangs, gilt
  er nicht als autorisiert.“
* **§ 63 Abs 1 Satz 1 ZaDiG 2018:** „Der berechtigte Zahlungsdienstnutzer hat bei der Nutzung eines
  Zahlungsinstruments die Bedingungen für dessen Ausgabe und Nutzung einzuhalten.“
* **§ 63 Abs 2 ZaDiG 2018:** „Den Verlust, Diebstahl, die missbräuchliche Verwendung oder die
  sonstige nicht autorisierte Nutzung des Zahlungsinstruments hat der Zahlungsdienstnutzer
  unverzüglich, sobald er davon Kenntnis hat, dem Zahlungsdienstleister oder der von diesem benannten
  Stelle anzuzeigen.“
* **§ 63 Abs 3 ZaDiG 2018:** „Unmittelbar nachdem der berechtigte Zahlungsdienstnutzer das
  Zahlungsinstrument erhält, hat er alle zumutbaren Vorkehrungen zu treffen, um die personalisierten
  Sicherheitsmerkmale vor unbefugtem Zugriff zu schützen.“
* **§ 64 Abs 1 Z 2 und 3 ZaDiG 2018:** „Der Zahlungsdienstleister, der ein Zahlungsinstrument
  ausgibt, hat unbeschadet der Sorgfaltspflichten des Zahlungsdienstnutzers (§ 63) sicherzustellen,
  dass […] 2. der Zahlungsdienstnutzer durch geeignete Mittel jederzeit die Möglichkeit hat, die
  Anzeige gemäß § 63 Abs. 2 kostenfrei vorzunehmen oder die Aufhebung der Sperrung gemäß § 62 Abs. 4
  zu beantragen; 3. jedwede Nutzung des Zahlungsinstruments ausgeschlossen ist, sobald eine Anzeige
  gemäß § 63 Abs. 2 erfolgt ist […]“
* **§ 65 Abs 1 Satz 1 und 2 ZaDiG 2018:** „Zur Erwirkung einer Berichtigung durch den
  Zahlungsdienstleister hat der Zahlungsdienstnutzer den Zahlungsdienstleister unverzüglich nach
  Feststellung eines nicht autorisierten oder fehlerhaft ausgeführten Zahlungsvorgangs, der zur
  Entstehung eines Anspruches einschließlich eines solchen nach § 80 geführt hat, zu unterrichten
  (Rügeobliegenheit). Hat der Zahlungsdienstleister die Angaben gemäß dem 3. Hauptstück mitgeteilt
  oder zugänglich gemacht, endet die Frist für den Zahlungsdienstnutzer, um beim
  Zahlungsdienstleister eine Berichtigung zu erwirken, spätestens 13 Monate nach dem Tag der
  Belastung oder Gutschrift.“
* **§ 66 Abs 1 ZaDiG 2018:** „Wenn ein Zahlungsdienstnutzer bestreitet, einen ausgeführten
  Zahlungsvorgang autorisiert zu haben, oder geltend macht, dass der Zahlungsvorgang nicht
  ordnungsgemäß ausgeführt wurde, hat dessen Zahlungsdienstleister nachzuweisen, dass 1. der
  Zahlungsvorgang authentifiziert war, 2. ordnungsgemäß aufgezeichnet und verbucht wurde und 3. nicht
  durch einen technischen Fehler oder eine andere Störung des von dem Zahlungsdienstleister
  erbrachten Dienstes beeinträchtigt wurde.“
* **§ 66 Abs 3 ZaDiG 2018:** „Der Nachweis der Nutzung eines Zahlungsinstrumentes reicht für sich
  allein genommen für den Nachweis der Autorisierung des Zahlungsvorgangs durch den Zahler, einer
  vorsätzlichen oder grob fahrlässigen Verletzung der Sorgfaltspflichten gemäß § 63 oder eines
  Handelns des Zahlers in betrügerischer Absicht nicht notwendigerweise aus. Der
  Zahlungsdienstleister, gegebenenfalls einschließlich des Zahlungsauslösedienstleisters, muss
  unterstützende Beweismittel vorlegen, um Betrug oder grobe Fahrlässigkeit des Zahlungsdienstnutzers
  nachzuweisen.“
* **§ 67 Abs 1 Satz 1 ZaDiG 2018:** „Im Fall eines nicht autorisierten Zahlungsvorgangs hat der
  Zahlungsdienstleister des Zahlers unbeschadet des § 65 diesem den Betrag des nicht autorisierten
  Zahlungsvorgangs unverzüglich, auf jeden Fall spätestens bis zum Ende des folgenden Geschäftstags
  zu erstatten, nachdem er von dem Zahlungsvorgang Kenntnis erhalten hat oder dieser ihm angezeigt
  wurde.“
* **§ 67 Abs 2 ZaDiG 2018:** „Der Zahlungsdienstleister muss nicht gemäß Abs. 1 erstatten, wenn
  berechtigte Gründe einen Betrugsverdacht stützen. In diesem Fall hat der Zahlungsdienstleister der
  FMA unverzüglich eine schriftliche Meldung über den Betrugsverdacht zu erstatten.“
* **§ 68 Abs 1 ZaDiG 2018:** „Beruhen nicht autorisierte Zahlungsvorgänge auf der Nutzung eines
  verlorenen oder gestohlenen Zahlungsinstruments oder auf der missbräuchlichen Verwendung eines
  Zahlungsinstruments, so kann der Zahlungsdienstleister des Zahlers von diesem den Ersatz des
  hierdurch entstandenen Schadens bis zu einem Betrag von 50 Euro verlangen, wenn der Zahler den
  Schaden durch leicht fahrlässige Verletzung einer Pflicht gemäß § 63 herbeigeführt hat.“
* **§ 68 Abs 2 ZaDiG 2018:** „Der Zahler haftet jedenfalls dann nicht nach Abs. 1, wenn 1. der
  Verlust, der Diebstahl oder die missbräuchliche Verwendung des Zahlungsinstruments für den Zahler
  vor einer Zahlung nicht bemerkbar war oder 2. der Verlust durch Handlungen oder Unterlassungen
  eines Angestellten oder eines Agenten, einer Zweigstelle des Zahlungsdienstleisters oder einer
  Stelle, an die Tätigkeiten ausgelagert werden, verursacht wurde.“
* **§ 68 Abs 3 ZaDiG 2018:** „Abweichend von Abs. 1 und 2 ist der Zahler seinem Zahlungsdienstleister
  zum Ersatz des gesamten Schadens verpflichtet, der infolge eines nicht autorisierten
  Zahlungsvorgangs entstanden ist, wenn der Zahler den Schaden in betrügerischer Absicht oder durch
  vorsätzliche oder grob fahrlässige Verletzung einer Pflicht gemäß § 63 herbeigeführt hat.“
* **§ 68 Abs 4 ZaDiG 2018:** „Wenn der Zahler den Schaden weder in betrügerischer Absicht noch durch
  vorsätzliche Verletzung einer Pflicht gemäß § 63 herbeigeführt hat, sind bei einer allfälligen
  Schadensteilung insbesondere die Art der personalisierten Sicherheitsmerkmale sowie die besonderen
  Umstände, unter denen der Verlust, der Diebstahl oder die missbräuchliche Verwendung des
  Zahlungsinstruments stattgefunden hat, zu berücksichtigen.“
* **§ 68 Abs 5 Satz 1 ZaDiG 2018:** „Abweichend von Abs. 1 und 3 ist der Zahler seinem
  Zahlungsdienstleister nicht zum Schadenersatz verpflichtet, wenn der Zahlungsdienstleister des
  Zahlers keine starke Kundenauthentifizierung verlangt, es sei denn, der Zahler hat in
  betrügerischer Absicht gehandelt.“
* **§ 68 Abs 6 ZaDiG 2018:** „Abweichend von Abs. 1 und 3 ist der Zahler nicht zum Ersatz von
  Schäden verpflichtet, die aus der Nutzung eines nach der Anzeige gemäß § 63 Abs. 2 (Verlust,
  Diebstahl, Missbrauch) verwendeten Zahlungsinstruments entstanden sind, es sei denn, der Zahler hat
  in betrügerischer Absicht gehandelt. Außer im Fall einer solchen betrügerischen Absicht ist der
  Zahler ist auch nicht zum Ersatz von Schäden verpflichtet, wenn der Zahlungsdienstleister seinen
  Pflichten gemäß § 64 Abs. 1 Z 2 oder Z 3 nicht nachgekommen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (Justiz): `ZaDiG 2018 §68` und `ZaDiG §68`: keine Treffer; `ZaDiG 2018 §63`: ein Rechtssatz;
`ZaDiG 2018` insgesamt (16 Treffer, davon die Rechtssätze zu §§ 55 bis 66 gesichtet); `ZaDiG §44` (die
Vorgängerbestimmung zu § 68 im ZaDiG 2009). **Zur groben Fahrlässigkeit beim Phishing steht im RIS
unter diesen Normen kein Rechtssatz**; sie bleibt deshalb Parameter (`Verschuldensgrad`). Volltextsuche
(Entscheidungstexte, Suchworte ZaDiG, Phishing, grob fahrlässig) fand Einzelentscheidungen, im
Wortlaut gelesen:
* **OGH 8 Ob 108/21x (22.10.2021, Verbandsverfahren, Klauselkontrolle):** Der OGH hielt die Klausel einer
  Bank zu einer Zusatzversicherung für intransparent. Zum Beispielssatz der Klausel („die vollständige
  Weitergabe von PIN und TAN am Telefon oder die Eingabe von Verfügernummer und persönlichen Daten auf
  einer Phising Website“ sei grob fahrlässig) sagt Rz 25 nur: „ist missverständlich, weil darin nicht
  unbedingt eine grob fahrlässige Verletzung einer Pflicht nach § 63 ZaDiG 2018 zu erblicken sein muss.“
  Das ist eine Begründung der Intransparenz, kein Spruch zur Haftung eines Zahlers; ein Prüfmaßstab für die
  grobe Fahrlässigkeit steht dort nicht. Rz 15 gibt § 68 inhaltlich wieder (Abs 3 gesamter Schaden bei
  Vorsatz oder grober Fahrlässigkeit, Abs 1 höchstens 50 Euro bei leichter).
* **OGH 8 Ob 115/25g (19.08.2026, ECLI:AT:OGH0002:2026:0080OB00115.25G.0819.000, JJT_20260819_OGH0002_0080OB00115_25G0000_000):** Beschluss, mit dem das Verfahren bis zur Entscheidung des EuGH in C-70/25 unterbrochen wird (Rz 24 bis 26; Satz im Spruch: »Nach Vorliegen der Vorabentscheidung wird das Verfahren von Amts wegen fortgesetzt.«). Zur groben Fahrlässigkeit enthält er keine Entscheidung, nennt aber den Sachverhalt eines Phishing-Falls (Rz 5 und 6): Ein Kontoinhaber gab einem Unbekannten, der sich als Kaufinteressent einer Kleinanzeige ausgab, seine Verfügernummer und dreimal einen QR-Code zur Verbindung eines neuen Geräts weiter, worauf in einer Nacht 57 Überweisungen von zusammen 135.298,72 EUR erfolgten. Die Vorinstanzen nahmen grobes Verschulden an: Das Erstgericht (Rz 13) »Der Kläger habe einem Unbekannten vollen Zugang zu seinem Konto ermöglicht, was eine grob fahrlässige Verletzung seiner Sorgfaltspflichten darstelle.«, das Berufungsgericht (Rz 14): »Den Kläger treffe an den unautorisierten Zahlungen ein grobes Verschulden.« Das Berufungsgericht hatte die Revision zugelassen, um (unter anderem) zu klären, ob die Bank dem Anspruch nach § 67 Abs 1 einen eigenen Anspruch nach § 68 entgegenhalten kann, »in
  welcher zeitlichen Abfolge (Zweistufigkeit oder materielle Gleichwertigkeit)« (Rz 15). Das sind
  Wiedergaben der Vorinstanzen, keine Aussage des OGH zum Maßstab. Eine Entscheidung nach dem Urteil in
  C-70/25 (Fortsetzung) fand sich im RIS bei der Abfrage vom 9. 12. 2026 noch nicht.
* **OGH 5 Ob 54/24p (03.06.2025, Verbandsverfahren, JJT_20250603_OGH0002_0050OB00054_24P0000_000):** ebenfalls ein Unterbrechungsbeschluss bis zur Entscheidung in C-70/25. Rz 13 beschreibt die beanstandete Praxis einer Bank, die »eine Rückbuchung der Zahlung verweigert, wenn sie der Meinung ist, gegen den Kunden Schadenersatzansprüche wegen eines (grob) sorgfaltswidrigen Verhaltens oder sonstige Einwendungen zu haben«. Rz 15: Der 8. Senat sei in 8 Ob 106/20a von der zu 10 Ob 102/15w vertretenen Aufrechnungsansicht »für die Rechtslage nach dem ZaDiG 2018« abgegangen; ein acte clair liege wegen des
  deutschen Schrifttums trotzdem nicht vor. Ein Maßstab der groben Fahrlässigkeit steht nicht darin.
* **OGH 7 Ob 95/24g (28.08.2024, JJT_20240828_OGH0002_0070OB00095_24G0000_000):** Revision wegen fehlender erheblicher Rechtsfrage zurückgewiesen. Im Sachverhalt (Rz 2) klickte der Kläger auf einen Link in einer als Paketzusteller-Nachricht getarnten SMS, gab seine Verfügernummer an und bestätigte später nach Anleitung eines unbekannten Anrufers Überweisungen selbst in der App (27.650 EUR). Das Berufungsgericht hatte das Verhalten als grob fahrlässig eingestuft (Rz 6). Der OGH (Rz 10): »Der Kläger
  geht im Rahmen seines Rechtsmittels nunmehr selbst davon aus, dass es sich bei den Zahlungsaufträgen um von
  ihm autorisierte gehandelt hat. Eine Haftung gemäß §§ 67, 68 ZaDiG 2018 kommt damit keinesfalls in
  Betracht.« Zur groben Fahrlässigkeit des Klägers sagt der OGH nichts; die Frage der Schutz- und
  Sorgfaltspflichten der Bank nennt er eine Frage des Einzelfalls (Rz 12, RS0106373). Das zeigt für das
  Modell, dass beim Phishing mit eigener Freigabe schon die Zustimmung (§ 58, Feld zustimmung)
  entscheidend sein kann und § 68 dann nicht erreicht wird.
* **OLG Innsbruck 5 R 32/26h (27.05.2026, Berufungsentscheidung, nicht bindend, kein Phishing: ein
  Pfleger spähte den PIN aus; JJT_20260527_OLG0819_00500R00032_26H0000_000):** Das Gericht fasst § 68
  zusammen („Hat der Zahler in betrügerischer Absicht gehandelt oder die Pflicht vorsätzlich oder grob
  fahrlässig verletzt, haftet er gemäß § 68 Abs 3 ZaDiG grundsätzlich für den gesamten Schaden. Ist dem
  Zahler nur eine leichte Fahrlässigkeit vorzuwerfen, ist seine Haftung mit maximal EUR 50,-- begrenzt“)
  und verweist die Frage, ob ein Schadenersatzanspruch den Erstattungsanspruch aufheben kann, auf C-70/25
  („stellt sich hier nicht“). Grobe Fahrlässigkeit musste es nicht entscheiden. Es zeigt nur, wie ein
  Berufungsgericht § 67 und § 68 trennt, so wie das Modell.
* **EuGH C-70/25 (Urteil vom 15.10.2026, Erste Kammer, CELEX 62025CJ0070):** Tenor: Art. 73 Abs. 1 und Art. 74
  Abs. 1 der RL (EU) 2015/2366 sind dahin auszulegen, dass ein Zahlungsdienstleister „die unverzügliche
  Erstattung des Betrags eines nicht autorisierten Zahlungsvorgangs an einen Zahler nicht mit der Begründung
  verweigern darf, dass dieser Zahler diesen Zahlungsvorgang durch eine grob fahrlässige Verletzung seiner
  Pflichten aus Art. 69 der Richtlinie 2015/2366 ermöglicht habe“. Rn 38: Der Zahlungsdienstleister erstattet
  „in einem ersten Schritt“ und kann „gegebenenfalls in einem zweiten Schritt“ vom Zahler Erstattung der
  Verluste verlangen. Rn 40: „Art. 72 Abs. 2 der Richtlinie 2015/2366 [erlegt] im Rahmen der Beweislastverteilung
  dem Zahlungsdienstleister die Beweislast für die grobe Fahrlässigkeit des Zahlers“ auf. Das bestätigt die
  Trennung von § 67 und § 68 im Modell. Einen Maßstab, wann Phishing grob fahrlässig ist, gibt auch das
  nicht.
Für Phishing ist die Frage damit nicht entschieden und bleibt Parameter (`Verschuldensgrad`).

**Issue #58, teilweise:** Abgefragt (Stand 9. 12. 2026, Justiz, Entscheidungstexte): Suchworte ‚ZaDiG‘,
‚Phishing‘, ‚ZaDiG grob fahrlässig‘, ‚C-70/25‘ mit Entscheidungsdatum ab 2024-01-01, ab
2025-06-01 und ab 2026-10-01; Geschäftszahl 8 Ob 115/25g. Ab 1. 10. 2026 gibt es zu ZaDiG keinen
Entscheidungstext (keine Fortsetzungsentscheidung zu 8 Ob 115/25g und keine Folgeentscheidung zu 5 Ob 54/24p). Ein
Prüfmaßstab für die grobe Fahrlässigkeit beim Phishing steht in keiner gelesenen Entscheidung; die
Vorinstanzen in 8 Ob 115/25g und 7 Ob 95/24g beurteilten sie im Einzelfall. Gelesen und für nicht
einschlägig befunden: OGH 10 Ob 56/25w (13.01.2026, Zahlungen autorisiert, Schutzpflichten der Bank im Einzelfall).
* **RS0133685** (OGH 8 Ob 106/20a): »Die Bestimmungen des 4. Hauptstücks sind einseitig zwingendes
  Recht, das den typischerweise wirtschaftlich unterlegenen und schlechter informierten Verbraucher
  davor schützt, Zahlungsdienste nur zu Vertragsbedingungen in Anspruch nehmen zu können, die für ihn
  gegenüber dem Gesetz nachteilig sind.« (Normen: §§ 55, 63 Abs 1 bis 3, 67.) Das stützt `abdingbar`.
* **RS0128543** (OGH 1 Ob 244/11f u. a.), zu § 36 Abs 3 ZaDiG 2009 und § 65 Abs 1 ZaDiG 2018: »§ 36 Abs 3 ZaDiG sieht nur eine Rügeobliegenheit, nicht jedoch eine Prüfpflicht vor.« Der Zahlungsdienstnutzer ist »nur zur unverzüglichen Rüge nach Feststellung der Fehlerhaftigkeit verpflichtet«.
* **RS0132540** (OGH 8 Ob 24/18i): Der Zahlungsdienstleister hat nach der Anzeige »eine
  Erfolgsverbindlichkeit«: Er muss dafür sorgen, dass eine Nutzung im selben Moment ausgeschlossen
  ist, in dem die Anzeige erfolgt (§ 64 Abs 1 Z 3).
* **RS0128542** (OGH 1 Ob 244/11f u. a., zuletzt 5 Ob 191/24k), zu § 44 Abs 2 ZaDiG 2009, der Vorgängerbestimmung des § 68: Die Haftung des Verbrauchers gegenüber der Bank ist »zwingend und
  abschließend geregelt«; eine Haftung wegen Verletzung einer vertraglich auferlegten Prüfpflicht ist
  darin nicht vorgesehen. **Analogie** auf § 68 ZaDiG 2018 (Lehre: gleicher Regelungsgehalt; der
  Rechtssatz nennt § 68 nicht).
* **RS0131357** (OGH 9 Ob 46/16d), ebenfalls zu § 44 Abs 2 ZaDiG 2009: »Aus § 44 Abs 2 ZaDiG geht
  keine gegenüber § 1304 ABGB vorrangige Regelung zu einem möglichen Mitverschulden der Beklagten
  hervor.« **Analogie** auf § 68 Abs 4; die Schadensteilung kann sich daher auch nach § 1304 ABGB
  (siehe `ABGB/Schadenersatz`) richten. Das Modell lässt sie offen (`mitTeilung`).

## Befunde

* **Erstattung vor Haftung (`erstattung_unabhaengig_von_verschulden`):** Die Pflicht des
  Zahlungsdienstleisters nach § 67 Abs 1, binnen eines Geschäftstags zu erstatten, hängt im Modell
  nicht vom Grad des Verschuldens des Zahlers ab; der Zahler haftet danach (§ 68) auf Rückzahlung, wenn
  dessen Voraussetzungen vorliegen. Ausgenommen ist nur der Fall des § 67 Abs 2 (Betrugsverdacht).
* **Ohne starke Kundenauthentifizierung nie Haftung (`ohne_ska_keine_haftung`):** Verlangt der
  Zahlungsdienstleister des Zahlers keine starke Kundenauthentifizierung, haftet der Zahler nach dem
  Modell auch bei grober Fahrlässigkeit oder Vorsatz nicht (`.keine`); nur bei betrügerischer Absicht
  bleibt es bei der Haftung (§ 68 Abs 5), und auch das nur, wenn der Zahlungsdienstleister Betrug
  nachweist. Ebenso nach der Anzeige (`nach_anzeige_keine_haftung`).
* **Leichte Fahrlässigkeit kostet höchstens 50 Euro (`leicht_hoechstens_50_euro`):** Ohne Betrug,
  mit leichter Fahrlässigkeit und bei nicht ausgeschlossener Haftung ist die Obergrenze 50 Euro
  (5000 Cent), und nie mehr als der Schaden (`haftung_nie_ueber_schaden`).
* **Beweislast (`ohne_unterstuetzende_beweismittel_keine_schwere_haftung`):** Ohne unterstützende
  Beweismittel (§ 66 Abs 3) kann dem Zahler grobe Fahrlässigkeit oder Betrug nicht angelastet werden
  (`.nachweisFehlt`); der bloße Nachweis der Nutzung des Zahlungsinstruments genügt nicht.
* **Verbraucher können nichts abbedingen (`verbraucher_nicht_abdingbar`):** Nur Nichtverbraucher
  dürfen die Haftungsregeln des § 68 und die Rügefrist abändern (§ 55 Abs 1); für Verbraucher bleibt
  die Frist 13 Monate (`verbraucher_ruegefrist_13_monate`).

**Annahmen:** (1) Der Grad der Verletzung einer Pflicht nach § 63 (leicht, grob, Vorsatz) ist ein
Parameter des Aufrufers; ob etwa die Preisgabe von PIN und TAN auf einer gefälschten Bankseite grob
fahrlässig ist, ist Beurteilung des Einzelfalls und nicht modelliert. (2) Die Rügefrist wird aus
Daten gerechnet, Geschäftstage sind ganze Zahlen; „13 Monate nach dem Tag der Belastung“ endet am Tag, der der
Belastung 13 Monate später entspricht, ein freier letzter Tag rückt ihn (materielle Frist, `inFrist`). (3) Die Wirkung eines Verschuldens, das bei der Verletzung keiner Pflicht nach § 63
vorliegt, ist `.keines`. (4) Der Selbstbehalt von 50 Euro gilt nur, wenn die nicht autorisierten
Zahlungsvorgänge auf einem verlorenen, gestohlenen oder missbräuchlich verwendeten Zahlungsinstrument
beruhen (Parameter `instrumentMissbraucht`).

## Wertung Zahlungsinstrument missbraucht (AP 177)

Ob die Vorgänge auf einem verlorenen, gestohlenen oder missbräuchlich verwendeten Zahlungsinstrument beruhen
(§ 68 Abs 1), ist eine Wertung und seit AP 177 eine `Grundlagen.Wertung.Wertung` (`instrumentMissbraucht`,
Voreinstellung `offen`, nicht `ja`). Sie wirkt nur beim Selbstbehalt nach § 68 Abs 1 (leichte Fahrlässigkeit):
Bei `ja` bleibt es bei `Haftung.bis 5000`, bei `nein` bei `Haftung.keine`, bei `offen` ist das Ergebnis
`Haftung.selbstbehaltOffen` (entweder nichts oder höchstens 50 Euro; die Wertung steht nicht fest). Alle anderen
Ausgänge hängen nicht an der Wertung; `haftung_offen_bleibt` hält fest: Ist das Ergebnis bei offener Wertung nicht
`selbstbehaltOffen`, bleibt es bei jeder Entscheidung der Wertung gleich.

## Nicht modelliert

* Die Beurteilung der groben Fahrlässigkeit im Einzelfall (kein Rechtssatz unter den abgefragten Normen,
  nur Einzelentscheidungen, siehe Rechtsprechung) und die Höhe der Schadensteilung nach § 68 Abs 4 und § 1304 ABGB (Ermessen).
* Die Unabhängigkeit der Elemente der starken Kundenauthentifizierung und ihre Ausnahmen (§ 4 Z 28),
  Zahlungsauslösedienste (§ 65 Abs 2, § 67 Abs 3, § 66 Abs 2), Kleinbetragszahlungsinstrumente
  (§ 57, andere Beträge), die Pflichten nach § 63 Abs 1 (Bedingungen) und § 64 im Einzelnen, die
  Verjährung der Ansprüche (§ 65 Abs 1 Satz 3), weitergehende Ansprüche (§ 67 Abs 4), der Widerruf der
  Zustimmung (§ 58 Abs 3), die Zustimmung nach der Ausführung (§ 58 Abs 1 Satz 3), fehlerhaft
  ausgeführte Zahlungen (§§ 79, 80), Ansprüche gegen den Zahlungsempfänger (§ 68 Abs 5 Satz 2).
* Die Einordnung des Phishings im Strafrecht (siehe Fall 4.11).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 55, 58, 63 bis 68 ZaDiG 2018, OGH RS0133685, RS0128543, RS0132540; Analogie RS0128542, RS0131357 | `ohne_ska_keine_haftung`, `leicht_hoechstens_50_euro`, `ohne_unterstuetzende_beweismittel_keine_schwere_haftung`, `erstattung_unabhaengig_von_verschulden`

namespace AustrianLawLean.ZaDiG.NichtAutorisiert

open ABGB.Schadenersatz
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-! ## Starke Kundenauthentifizierung und Zustimmung -/

/-- § 4 Z 28: starke Kundenauthentifizierung heißt mindestens zwei Elemente aus Wissen, Besitz und
    Inhärenz (Unabhängigkeit der Elemente ist nicht modelliert). -/
def starkeKundenauthentifizierung (wissen besitz inhaerenz : Bool) : Bool :=
  decide (2 ≤ ([wissen, besitz, inhaerenz].filter id).length)

/-- § 55 Abs 1 Satz 1 und Abs 2: Die in Abs 1 genannten Bestimmungen (darunter die Haftung nach § 68,
    nicht aber die Erstattung nach § 67) sind nur abdingbar, wenn der Zahlungsdienstnutzer kein
    Verbraucher ist (§ 4 Z 20). -/
def abdingbar (verbraucher : Bool) : Bool := !verbraucher

/-- Nachweise des Zahlungsdienstleisters (§ 66). -/
structure Nachweis where
  /-- § 66 Abs 1 Z 1: Der Zahlungsvorgang war authentifiziert. -/
  authentifiziert : Bool := true
  /-- § 66 Abs 1 Z 2: ordnungsgemäß aufgezeichnet und verbucht. -/
  aufgezeichnet : Bool := true
  /-- § 66 Abs 1 Z 3: nicht durch technischen Fehler oder Störung beeinträchtigt. -/
  ohneStoerung : Bool := true
  /-- § 66 Abs 3 Satz 2: unterstützende Beweismittel für Betrug oder grobe Fahrlässigkeit
      (über die bloße Nutzung des Zahlungsinstruments hinaus). -/
  unterstuetzendeBeweismittel : Bool := false
  deriving DecidableEq, Repr

/-- Ein nicht autorisierter oder strittiger Zahlungsvorgang, soweit § 68 ihn abfragt. -/
structure Sachverhalt where
  /-- § 58 Abs 1 Satz 1: Der Zahler hat der Ausführung zugestimmt. -/
  zustimmung : Bool := false
  /-- § 58 Abs 1 Satz 4: Ein gerichtlicher oder verwaltungsbehördlicher Auftrag liegt vor. -/
  behoerdlicherAuftrag : Bool := false
  /-- Schaden aus dem Zahlungsvorgang in Cent. -/
  schadenCent : Nat := 0
  /-- Grad der Verletzung einer Pflicht nach § 63 durch den Zahler (`.keines`: keine Verletzung;
      ob grob, ist Parameter, siehe Dateikopf). -/
  verletzung63 : Verschuldensgrad := .keines
  /-- § 68 Abs 3, 5, 6: Der Zahler hat in betrügerischer Absicht gehandelt. -/
  betruegerischeAbsicht : Bool := false
  /-- § 68 Abs 1: Die Vorgänge beruhen auf einem verlorenen, gestohlenen oder missbräuchlich
      verwendeten Zahlungsinstrument. -/
  instrumentMissbraucht : Grundlagen.Wertung.Wertung := .offen
  /-- § 68 Abs 2 Z 1: Verlust, Diebstahl oder Missbrauch war für den Zahler vor der Zahlung nicht
      bemerkbar. -/
  nichtBemerkbar : Bool := false
  /-- § 68 Abs 2 Z 2: Verursacht durch Angestellte, Agenten, Zweigstelle oder ausgelagerte Stelle
      des Zahlungsdienstleisters. -/
  vomZahlungsdienstleisterVerursacht : Bool := false
  /-- § 68 Abs 5 Satz 1: Der Zahlungsdienstleister des Zahlers verlangte eine starke
      Kundenauthentifizierung. -/
  starkeKundenauthentifizierungVerlangt : Bool := true
  /-- § 68 Abs 6 Satz 1: Der Schaden entstand aus einer Nutzung nach der Anzeige nach § 63 Abs 2. -/
  nachAnzeige : Bool := false
  /-- § 68 Abs 6 Satz 2: Der Zahlungsdienstleister hat § 64 Abs 1 Z 2 oder Z 3 nicht erfüllt. -/
  pdlPflichtNach64Verletzt : Bool := false
  /-- Die Nachweise des Zahlungsdienstleisters (§ 66). -/
  nachweis : Nachweis := {}
  deriving DecidableEq, Repr

/-- § 58 Abs 1 und Abs 2 Satz 3: Der Zahlungsvorgang ist autorisiert, wenn der Zahler zugestimmt hat
    oder ein gerichtlicher oder verwaltungsbehördlicher Auftrag die Zustimmung ersetzt. -/
def autorisiert (s : Sachverhalt) : Bool := s.zustimmung || s.behoerdlicherAuftrag

/-- § 66 Abs 1 und 3: Der Zahlungsdienstleister hat Authentifizierung, Aufzeichnung und Störungsfreiheit
    nachgewiesen; wird dem Zahler Betrug oder mindestens grobe Fahrlässigkeit vorgeworfen, auch
    unterstützende Beweismittel. -/
def beweisErbracht (s : Sachverhalt) : Bool :=
  s.nachweis.authentifiziert && s.nachweis.aufgezeichnet && s.nachweis.ohneStoerung &&
    (!(s.betruegerischeAbsicht || s.verletzung63.mindestensGrob) || s.nachweis.unterstuetzendeBeweismittel)

/-! ## Erstattung (§ 67) -/

/-- Pflicht des Zahlungsdienstleisters des Zahlers zur Erstattung. -/
inductive Erstattung where
  /-- Der Vorgang ist autorisiert: § 67 Abs 1 greift nicht. -/
  | autorisiert
  /-- § 67 Abs 1: erstatten bis zum Ende dieses Geschäftstags (Zählung der Geschäftstage). -/
  | erstattenBis (geschaeftstag : Nat)
  /-- § 67 Abs 2: berechtigte Gründe stützen einen Betrugsverdacht; keine Erstattung, aber
      unverzügliche schriftliche Meldung an die FMA. -/
  | ausgesetztBetrugsverdacht
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 1 und Abs 2: Wer zum Vorgang nicht zugestimmt hat, bekommt den Betrag bis zum Ende
    des folgenden Geschäftstags erstattet, gezählt ab dem Geschäftstag, an dem der Zahlungsdienstleister
    Kenntnis erhielt oder die Anzeige einging; bei berechtigtem Betrugsverdacht entfällt die Pflicht. -/
def erstattung (autorisiert betrugsverdacht : Bool) (kenntnisGeschaeftstag : Nat) : Erstattung :=
  if autorisiert then .autorisiert
  else if betrugsverdacht then .ausgesetztBetrugsverdacht
  else .erstattenBis (kenntnisGeschaeftstag + 1)

/-- § 67 für einen Sachverhalt: Der Grad des Verschuldens des Zahlers kommt nicht vor. -/
def erstattungFuer (s : Sachverhalt) (betrugsverdacht : Bool) (kenntnisGeschaeftstag : Nat) :
    Erstattung :=
  erstattung (autorisiert s) betrugsverdacht kenntnisGeschaeftstag

/-! ## Haftung des Zahlers (§ 68) -/

/-- Ergebnis der Haftungsprüfung nach § 68, aus der Sicht des Zahlers. -/
inductive Haftung where
  /-- Der Zahlungsvorgang ist autorisiert; § 68 ist nicht einschlägig (der Zahler trägt ihn). -/
  | autorisiert
  /-- Keine Haftung des Zahlers gegenüber dem Zahlungsdienstleister. -/
  | keine
  /-- § 68 Abs 1: Ersatz des Schadens bis zu diesem Betrag (Cent). -/
  | bis (cent : Nat)
  /-- § 68 Abs 3: Ersatz des gesamten Schadens (Betrug oder Vorsatz; keine Schadensteilung nach
      Abs 4, weil dort „weder in betrügerischer Absicht noch durch vorsätzliche“ Verletzung steht). -/
  | gesamterSchaden
  /-- § 68 Abs 3 und 4: gesamter Schaden bei grober Fahrlässigkeit; eine Schadensteilung nach den
      Umständen des Abs 4 (Art der Sicherheitsmerkmale, besondere Umstände) ist möglich (Ermessen,
      nicht modelliert). -/
  | mitTeilung
  /-- § 66 Abs 1 und 3: Der Zahlungsdienstleister hat den nötigen Nachweis nicht erbracht; im Modell
      kann dem Zahler die Haftung nicht angelastet werden. -/
  | nachweisFehlt
  /-- § 68 Abs 1 bei leichter Fahrlässigkeit: Ob die Vorgänge auf einem missbrauchten
      Zahlungsinstrument beruhen, ist offen (Wertung `offen`); die Haftung ist entweder ausgeschlossen
      (`keine`) oder auf 50 Euro begrenzt (`bis 5000`). Eine Entscheidung steht aus (AP 177). -/
  | selbstbehaltOffen
  deriving DecidableEq, Repr

/-- Gründe, die die Haftung nach Abs 1 und 3 ausschließen, außer bei betrügerischer Absicht:
    § 68 Abs 5 Satz 1 (keine starke Kundenauthentifizierung), Abs 6 Satz 1 (nach der Anzeige) und
    Abs 6 Satz 2 (Pflichtverletzung nach § 64 Abs 1 Z 2 oder Z 3). -/
def ausschlussAbs56 (s : Sachverhalt) : Bool :=
  !s.starkeKundenauthentifizierungVerlangt || s.nachAnzeige || s.pdlPflichtNach64Verletzt

/-- § 68 Abs 2: Haftung nach Abs 1 entfällt jedenfalls bei Unbemerkbarkeit (Z 1) oder Verursachung
    durch den Zahlungsdienstleister (Z 2). -/
def ausschlussAbs2 (s : Sachverhalt) : Bool :=
  s.nichtBemerkbar || s.vomZahlungsdienstleisterVerursacht

/-- Haftung des Zahlers nach § 68 ZaDiG 2018 (mit § 58 Abs 1, § 66). Reihenfolge: Autorisierte
    Vorgänge scheiden aus; die Ausschlüsse nach Abs 5 und 6 gelten außer bei betrügerischer Absicht;
    dann Beweislast (§ 66); dann Abs 3 (Betrug, Vorsatz: gesamter Schaden; grobe Fahrlässigkeit:
    gesamter Schaden, Schadensteilung nach Abs 4 möglich); bei leichter Fahrlässigkeit höchstens
    50 Euro (Abs 1), außer nach Abs 2 oder wenn kein missbrauchtes Zahlungsinstrument vorliegt;
    ist das (Wertung `instrumentMissbraucht`) offen, ist das Ergebnis `.selbstbehaltOffen`. -/
def haftung (s : Sachverhalt) : Haftung :=
  if autorisiert s then .autorisiert
  else if ausschlussAbs56 s && !s.betruegerischeAbsicht then .keine
  else if !beweisErbracht s then .nachweisFehlt
  else if ausschlussAbs56 s then .gesamterSchaden
  else if s.betruegerischeAbsicht || s.verletzung63 == .vorsatz then .gesamterSchaden
  else if s.verletzung63 == .grob then .mitTeilung
  else if s.verletzung63 == .leicht then
    (if ausschlussAbs2 s then .keine
     else match s.instrumentMissbraucht with
       | .nein => .keine
       | .ja => .bis 5000
       | .offen => .selbstbehaltOffen)
  else .keine

/-- Obergrenze des Ersatzes in Cent bei Schaden `schaden` (bei `.mitTeilung` ist die Teilung
    offen; die Obergrenze ist der gesamte Schaden). Bei `.selbstbehaltOffen` (Wertung `instrumentMissbraucht` offen) ist es die
    Obergrenze des ungünstigsten Falls (`ja`: bis 5000 Cent); bei `nein` wäre die Haftung `.keine`, also 0. -/
def Haftung.obergrenze (schaden : Nat) : Haftung → Nat
  | .autorisiert => 0
  | .keine => 0
  | .bis c => min c schaden
  | .gesamterSchaden => schaden
  | .mitTeilung => schaden
  | .nachweisFehlt => 0
  | .selbstbehaltOffen => min 5000 schaden

/-! ## Anzeige und Berichtigung (§ 65) -/

/-- § 65 Abs 1 Satz 2 mit § 55 Abs 1 Satz 2 und Abs 2: Frist zur Rüge in Monaten. Für Verbraucher
    13 Monate (kürzere Abreden sind unwirksam, längere sind nicht modelliert); Nichtverbraucher
    können eine andere Frist vereinbaren. -/
def ruegefristMonate (verbraucher : Bool) (vereinbart : Option Nat) : Nat :=
  if verbraucher then 13 else vereinbart.getD 13

/-- § 65 Abs 1 Satz 2: Hat der Zahlungsdienstleister die Angaben nach dem 3. Hauptstück mitgeteilt
    oder zugänglich gemacht, ist die Berichtigung versäumt, wenn die Rüge (`ruege`) nach dem Ende von `fristMonate`
    Monaten ab dem Tag der Belastung (`belastung`) erfolgt; ein freier letzter Tag rückt. Ohne Mitteilung der Angaben
    gibt es diese Frist nicht. Die Unverzüglichkeit der Rüge (Satz 1) ist nicht modelliert. -/
def ruegeVersaeumt (angabenMitgeteilt : Bool) (fristMonate : Nat) (belastung ruege : Datum)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  if !angabenMitgeteilt then .nein else (inFrist k (belastung.plusMonate fristMonate) ruege).nicht

/-! ## Beispiele -/

/-- Beispiele: ein starker Zugang (PIN und TAN-App, Wissen und Besitz) ist eine starke
    Kundenauthentifizierung, ein einziges Element nicht; bei Zustimmung oder behördlichem Auftrag ist
    der Vorgang autorisiert, sonst nicht. -/
example :
    starkeKundenauthentifizierung true true false = true ∧
    starkeKundenauthentifizierung true false false = false ∧
    starkeKundenauthentifizierung false true true = true ∧
    starkeKundenauthentifizierung false false false = false ∧
    autorisiert { zustimmung := true } = true ∧
    autorisiert { behoerdlicherAuftrag := true } = true ∧
    autorisiert {} = false := by
  decide

/-- Beispiele für jeden Ausgang von `haftung`: autorisiert; keine (leichte Fahrlässigkeit mit
    Unbemerkbarkeit; ohne Fahrlässigkeit); bis 50 Euro; gesamter Schaden (Vorsatz); mit Teilung (grobe
    Fahrlässigkeit mit Beweismitteln); Nachweis fehlt (grobe Fahrlässigkeit ohne Beweismittel). -/
example :
    haftung { zustimmung := true, schadenCent := 1000 } = .autorisiert ∧
    haftung { schadenCent := 1000, verletzung63 := .leicht, nichtBemerkbar := true } = .keine ∧
    haftung { schadenCent := 1000 } = .keine ∧
    haftung { schadenCent := 100000, verletzung63 := .leicht, instrumentMissbraucht := .ja } = .bis 5000 ∧
    haftung { schadenCent := 100000, verletzung63 := .vorsatz,
              nachweis := { unterstuetzendeBeweismittel := true } } = .gesamterSchaden ∧
    haftung { schadenCent := 100000, verletzung63 := .grob,
              nachweis := { unterstuetzendeBeweismittel := true } } = .mitTeilung ∧
    haftung { schadenCent := 100000, verletzung63 := .grob } = .nachweisFehlt := by
  decide

/-- Beispiel (Issue #58, Sachverhalt aus OGH 8 Ob 115/25g Rz 5 und 6, Wertung der Vorinstanzen nach
    Rz 13 und 14): Ein Kontoinhaber gibt Verfügernummer und QR-Code an einen Unbekannten weiter, der
    daraufhin 135.298,72 EUR überweist (13 529 872 Cent; ohne die zurückgebuchten 3.635,25 EUR 13 166 347 Cent, so im Beispiel). Die Vorinstanzen
    nahmen grobes Verschulden an; ob das stimmt, entscheidet das Modell nicht (Parameter). Gezeigt wird
    beidseitig: Die Erstattung nach § 67 ist in beiden Lesarten gleich (`.erstattenBis`); die Haftung
    unterscheidet sich (grob mit Beweismitteln: `.mitTeilung`; grob ohne Beweismittel: `.nachweisFehlt`;
    nur leicht und Zahlungsinstrument missbraucht: `.bis 5000`); hat der Kontoinhaber dem Vorgang zugestimmt (so ging der Kläger in
    OGH 7 Ob 95/24g Rz 10 selbst vor), ist der Vorgang autorisiert und § 68 greift nicht. -/
example :
    let phishing : Sachverhalt :=
      { schadenCent := 13529872 - 363525, verletzung63 := .grob,
        nachweis := { unterstuetzendeBeweismittel := true } }
    erstattungFuer phishing false 10 = .erstattenBis 11 ∧
    erstattungFuer { phishing with verletzung63 := .leicht } false 10 = .erstattenBis 11 ∧
    haftung phishing = .mitTeilung ∧
    haftung { phishing with nachweis := {} } = .nachweisFehlt ∧
    haftung { phishing with verletzung63 := .leicht, instrumentMissbraucht := .ja } = .bis 5000 ∧
    haftung { phishing with zustimmung := true } = .autorisiert := by
  decide

/-- Beispiele (AP 177, offene Wertung `instrumentMissbraucht`): Bei leichter Fahrlässigkeit ist die Haftung
    offen (`.selbstbehaltOffen`; Obergrenze 50 Euro, bei kleinerem Schaden der Schaden); bei `.ja` ist es
    `.bis 5000`, bei `.nein` `.keine`. Was nicht an der Wertung hängt, steht auch bei offener Wertung fest:
    grobe Fahrlässigkeit mit Beweismitteln `.mitTeilung`, Unbemerkbarkeit `.keine`, ein autorisierter Vorgang
    `.autorisiert`. -/
example :
    haftung { schadenCent := 100000, verletzung63 := .leicht } = .selbstbehaltOffen ∧
    (haftung { schadenCent := 100000, verletzung63 := .leicht }).obergrenze 100000 = 5000 ∧
    (haftung { schadenCent := 3000, verletzung63 := .leicht }).obergrenze 3000 = 3000 ∧
    haftung { schadenCent := 100000, verletzung63 := .leicht, instrumentMissbraucht := .ja } = .bis 5000 ∧
    haftung { schadenCent := 100000, verletzung63 := .leicht, instrumentMissbraucht := .nein } = .keine ∧
    haftung { schadenCent := 100000, verletzung63 := .leicht, nichtBemerkbar := true } = .keine ∧
    haftung { schadenCent := 100000, verletzung63 := .grob,
              nachweis := { unterstuetzendeBeweismittel := true } } = .mitTeilung ∧
    haftung { zustimmung := true, schadenCent := 1000, verletzung63 := .leicht } = .autorisiert := by
  decide

/-- Beispiele für `erstattung`: autorisiert, Erstattung bis zum folgenden Geschäftstag,
    Betrugsverdacht. -/
example :
    erstattung true false 10 = .autorisiert ∧
    erstattung false false 10 = .erstattenBis 11 ∧
    erstattung false true 10 = .ausgesetztBetrugsverdacht := by
  decide

/-- Beispiele für die Rügefrist: Belastung am 1. Jänner 2027, die Frist läuft bis 1. Februar 2028; am 1. Februar noch
    nicht versäumt, am 2. schon, wenn die Angaben mitgeteilt wurden; ohne Mitteilung nie versäumt; Nichtverbraucher können
    eine andere Frist vereinbaren. -/
example :
    ruegeVersaeumt true 13 ⟨2027, 1, 1⟩ ⟨2028, 2, 1⟩ = .nein ∧
    ruegeVersaeumt true 13 ⟨2027, 1, 1⟩ ⟨2028, 2, 2⟩ = .ja ∧
    ruegeVersaeumt true 13 ⟨2027, 1, 1⟩ ⟨2028, 2, 28⟩ = .ja ∧
    ruegeVersaeumt false 13 ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = .nein ∧
    ruegefristMonate true (some 3) = 13 ∧
    ruegefristMonate false (some 3) = 3 ∧
    ruegefristMonate false none = 13 := by
  decide +kernel

/-! ## Sätze -/

/-- Befund (§ 67): Die Erstattung hängt nicht vom Verschulden des Zahlers ab. -/
theorem erstattung_unabhaengig_von_verschulden (s : Sachverhalt) (v w : Verschuldensgrad)
    (b : Bool) (n : Nat) :
    erstattungFuer { s with verletzung63 := v } b n = erstattungFuer { s with verletzung63 := w } b n :=
  rfl

/-- Befund: Wer nicht zugestimmt hat und keinen Betrugsverdacht gegen sich hat, bekommt bis zum Ende
    des folgenden Geschäftstags den Betrag erstattet. -/
theorem erstattung_folgender_geschaeftstag (s : Sachverhalt) (h : autorisiert s = false) (n : Nat) :
    erstattungFuer s false n = .erstattenBis (n + 1) := by
  simp [erstattungFuer, erstattung, h]

/-- Befund (§ 68 Abs 5 Satz 1): Verlangt der Zahlungsdienstleister keine starke
    Kundenauthentifizierung, haftet der Zahler nicht, auch nicht bei Vorsatz oder grober
    Fahrlässigkeit, außer er handelte in betrügerischer Absicht. -/
theorem ohne_ska_keine_haftung (s : Sachverhalt) (ha : autorisiert s = false)
    (hs : s.starkeKundenauthentifizierungVerlangt = false) (hb : s.betruegerischeAbsicht = false) :
    haftung s = .keine := by
  simp [haftung, ausschlussAbs56, ha, hs, hb]

/-- Befund (§ 68 Abs 6 Satz 1): Für Schäden aus einer Nutzung nach der Anzeige haftet der Zahler
    nicht, außer er handelte in betrügerischer Absicht. -/
theorem nach_anzeige_keine_haftung (s : Sachverhalt) (ha : autorisiert s = false)
    (hs : s.nachAnzeige = true) (hb : s.betruegerischeAbsicht = false) :
    haftung s = .keine := by
  simp [haftung, ausschlussAbs56, ha, hs, hb]

/-- Befund (§ 68 Abs 6 Satz 2): Erfüllt der Zahlungsdienstleister seine Pflichten nach § 64 Abs 1
    Z 2 oder 3 nicht (etwa die Sperre nach der Anzeige), haftet der Zahler nicht, außer er handelte
    in betrügerischer Absicht. -/
theorem pdl_pflichtverletzung_keine_haftung (s : Sachverhalt) (ha : autorisiert s = false)
    (hs : s.pdlPflichtNach64Verletzt = true) (hb : s.betruegerischeAbsicht = false) :
    haftung s = .keine := by
  simp [haftung, ausschlussAbs56, ha, hs, hb]

/-- Befund (§ 66 Abs 3 mit § 68 Abs 3): Ohne unterstützende Beweismittel des
    Zahlungsdienstleisters kann dem Zahler, wenn kein Ausschluss nach Abs 5 oder 6 vorliegt,
    grobe Fahrlässigkeit, Vorsatz oder Betrug nicht angelastet werden: Ergebnis ist `.nachweisFehlt`. -/
theorem ohne_unterstuetzende_beweismittel_keine_schwere_haftung (s : Sachverhalt)
    (ha : autorisiert s = false) (hx : ausschlussAbs56 s = false)
    (hg : s.betruegerischeAbsicht = true ∨ s.verletzung63.mindestensGrob = true)
    (hu : s.nachweis.unterstuetzendeBeweismittel = false) :
    haftung s = .nachweisFehlt := by
  have hb : beweisErbracht s = false := by
    simp [beweisErbracht, hu]
    rcases hg with h | h <;> simp [h]
  simp [haftung, ha, hx, hb]

/-- Befund (§ 68 Abs 1): Ohne betrügerische Absicht, bei höchstens leichter Fahrlässigkeit ist die
    Haftung höchstens 50 Euro (5000 Cent). -/
theorem leicht_hoechstens_50_euro (s : Sachverhalt) (hv : s.verletzung63 = .leicht ∨ s.verletzung63 = .keines)
    (hb : s.betruegerischeAbsicht = false) :
    (haftung s).obergrenze s.schadenCent ≤ 5000 := by
  by_cases ha : autorisiert s = true
  · simp [haftung, ha, Haftung.obergrenze]
  by_cases hx : ausschlussAbs56 s = true
  · simp [haftung, ha, hx, hb, Haftung.obergrenze]
  by_cases hw : beweisErbracht s = true
  · rcases hv with h | h <;>
    · cases hi : s.instrumentMissbraucht <;> by_cases hm : ausschlussAbs2 s = true <;>
      simp [haftung, ha, hx, hb, hw, h, hm, hi, Haftung.obergrenze, Nat.min_le_left]
  · simp [haftung, ha, hx, hb, hw, Haftung.obergrenze]

/-- **Satz (offene Wertung, AP 177):** Ist die Wertung `instrumentMissbraucht` offen und das Ergebnis von
    `haftung` nicht `.selbstbehaltOffen`, bleibt es bei jeder Entscheidung der Wertung (`ja`, `nein`, `offen`)
    dasselbe. Nur der Selbstbehalt nach § 68 Abs 1 hängt an der Wertung; alle anderen Ausgänge (autorisiert,
    Nachweis fehlt, gesamter Schaden, mit Teilung, keine) stehen bei offener Wertung schon fest. -/
theorem haftung_offen_bleibt (s : Sachverhalt) (w : Grundlagen.Wertung.Wertung)
    (hs : s.instrumentMissbraucht = .offen) (h : haftung s ≠ .selbstbehaltOffen) :
    haftung { s with instrumentMissbraucht := w } = haftung s := by
  have e1 : autorisiert { s with instrumentMissbraucht := w } = autorisiert s := rfl
  have e2 : ausschlussAbs56 { s with instrumentMissbraucht := w } = ausschlussAbs56 s := rfl
  have e3 : beweisErbracht { s with instrumentMissbraucht := w } = beweisErbracht s := rfl
  have e4 : ausschlussAbs2 { s with instrumentMissbraucht := w } = ausschlussAbs2 s := rfl
  have e5 : ({ s with instrumentMissbraucht := w }).betruegerischeAbsicht = s.betruegerischeAbsicht := rfl
  have e6 : ({ s with instrumentMissbraucht := w }).verletzung63 = s.verletzung63 := rfl
  have e7 : ({ s with instrumentMissbraucht := w }).instrumentMissbraucht = w := rfl
  unfold haftung at h ⊢
  rw [e1, e2, e3, e4, e5, e6, e7]
  rw [hs] at h
  cases w
  all_goals
    repeat' split
    all_goals first | rfl | simp_all

/-- Befund: Der Zahler haftet nie auf mehr als den Schaden. -/
theorem haftung_nie_ueber_schaden (s : Sachverhalt) :
    (haftung s).obergrenze s.schadenCent ≤ s.schadenCent := by
  unfold haftung
  repeat' split
  all_goals simp [Haftung.obergrenze]
  all_goals omega

/-- Befund (§ 55 Abs 1 und 2): Für Verbraucher ist nichts abdingbar. -/
theorem verbraucher_nicht_abdingbar : abdingbar true = false := rfl

/-- Befund (§ 65 Abs 1 Satz 2, § 55 Abs 2): Für Verbraucher beträgt die Rügefrist 13 Monate, was
    immer vereinbart wird. -/
theorem verbraucher_ruegefrist_13_monate (v : Option Nat) : ruegefristMonate true v = 13 := rfl

end AustrianLawLean.ZaDiG.NichtAutorisiert
