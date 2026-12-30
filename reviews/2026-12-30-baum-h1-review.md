# Review baum-h, Teil 1: Trennung und Obsorge (30. Dezember 2026)

Stand: Commit `b15e15395` gegen `origin/main`. 11 Bilder (`trennung-*`, `obsorge-*`), die Seiten `scheidung-diagramm.md`, `obsorge-diagramm.md`, `trennung-diagramme.md`, die Module `EheG/DiagrammTrennung.lean` und `ABGB/DiagrammObsorge.lean`, die tragenden Stellen der Modelle `EheG/Scheidung.lean`, `EheG/Aufteilung.lean`, `EheG/UnterhaltGrundsatz.lean`, `ABGB/Obsorge.lean`, `ABGB/ObsorgeInhalt.lean`. Geprüft gegen Normtext aus dem RIS-Zwischenspeicher und eigene Judikaturabfragen vom 30. Dezember 2026. Am Code, an den Seiten und an den Bildern nichts geändert. Kein Bau, kein Gate.

**Ergebnis: 8 × K1, 13 × K2, 7 × K3. So sollte der Teil nicht veröffentlicht werden.** Die schweren Fehler liegen in Weichen und Kästen, die die Vergleichssätze nicht prüfen.

Abkürzungen: DT = `EheG/DiagrammTrennung.lean`, DO = `ABGB/DiagrammObsorge.lean`; Bilder unter `site/dot/`.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Jahresfrist versäumt, Bild sagt „Der Anspruch bleibt“
`trennung-frist`, Frage „gelt“, Kasten „f-gelt“.
**Dort:** Mehr als ein Jahr seit Rechtskraft → „Ist der Anspruch schon anerkannt oder beim Gericht beantragt?“ ja → „Der Anspruch bleibt.“
**Norm:** § 95 EheG: „Der Anspruch … erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft … durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht wird.“ (NOR12024836). Die Frage sagt nicht „innerhalb des Jahres“. Das Modell `anspruchBleibt` verlangt es.
**Schaden:** Ein Mann hat den Antrag nach 18 Monaten gestellt. Er liest „Der Anspruch bleibt“ und sucht keine Hilfe wegen Hemmung oder eines Anwaltsfehlers.
**Vorschlag:** „Wurde er innerhalb dieses Jahres anerkannt oder beim Gericht beantragt?“

### K1-2 Umzug: Wer das Kind tatsächlich betreut, liest „Sie bestimmen“
`obsorge-umzug`, Frage „fest“, Kasten „u-ich“.
**Dort:** „Steht fest, wer das Kind hauptsächlich betreut?“ ja → „Sind Sie das?“ ja → „Sie bestimmen.“
**Norm:** § 162 Abs 2 ABGB: „Haben die Eltern vereinbart oder das Gericht bestimmt, welcher der obsorgeberechtigten Elternteile das Kind hauptsächlich in seinem Haushalt betreuen soll, so hat dieser Elternteil das alleinige Recht, den Wohnort des Kindes zu bestimmen.“ Sonst Abs 3: ins Ausland nur mit Zustimmung beider oder Genehmigung (NOR40146757).
**Schaden:** Nach der Trennung lebt das Kind seit Monaten bei der Mutter. Vereinbart ist nichts. Sie antwortet zweimal „ja“ und zieht ins Ausland. Das ist widerrechtlich und kann zur Rückführung führen.
**Vorschlag:** „Ist vereinbart oder vom Gericht bestimmt, bei wem das Kind hauptsächlich lebt? (Dass es so ist, genügt nicht.)“

### K1-3 Ehewohnung: beim Kind genügt weniger als „dringend“
`trennung-teilung`, Frage „wb“, Kasten „g-nein“.
**Dort:** „Vereinbart, oder brauchen Sie oder ein Kind die Wohnung dringend?“ nein → „Wird nicht geteilt.“
**Norm:** § 82 Abs 2 Satz 1 EheG: „… wenn der andere Ehegatte auf ihre Weiterbenützung zur Sicherung seiner Lebensbedürfnisse angewiesen ist oder wenn ein gemeinsames Kind an ihrer Weiterbenützung einen berücksichtigungswürdigen Bedarf hat.“ (NOR40108870). Für das Kind ist die Schwelle niedriger. Das Modell hat dafür ein eigenes Feld (`kindBedarf`), das Bild wirft es mit dem Angewiesensein zusammen.
**Schaden:** Die Wohnung gehört dem Mann aus einer Erbschaft. Die Kinder gehen dort zur Schule, „dringend“ ist es nicht. Die Frau antwortet „nein“ und verzichtet.
**Vorschlag:** „Vereinbart, sind Sie darauf angewiesen, oder hat ein Kind einen guten Grund, dort zu bleiben?“

### K1-4 „Wird nicht geteilt“ trotz Wertsteigerung und Geld im Unternehmen
`trennung-teilung`, Kasten „g-nein“, Fragen „aus“ und „wb“, „art“.
**Dort:** Eingebracht, geerbt oder geschenkt und keine Ausnahme → „Wird nicht geteilt.“ Zu einem Unternehmen gehörend → ebenso.
**Recht:** OGH RS0130671 (nur Rechtssatz gelesen): Eine eingebrachte, fremdfinanzierte Liegenschaft erfährt eine „in die Aufteilung miteinzubeziehende Wertsteigerung“, soweit der Kredit während der Ehe aus gemeinsam erwirtschafteten Mitteln getilgt wird. § 91 Abs 2 EheG: Wurde eheliches Vermögen in ein Unternehmen eingebracht, „so ist der Wert des Eingebrachten oder Verwendeten in die Aufteilung einzubeziehen“.
**Schaden:** Er brachte das Haus mit, beide zahlten 15 Jahre den Kredit ab. Sie liest „Wird nicht geteilt“ und verlangt nichts. Ebenso, wenn die Ersparnisse in seiner Firma stecken.
**Vorschlag:** Kasten: „Die Sache selbst nicht. Aber: Wurde in der Ehe ein Kredit dafür bezahlt, umgebaut oder Geld in eine Firma gesteckt, kann dieser Wert zählen. Beraten.“

### K1-5 Wer geklagt wird, erfährt nichts vom Antrag auf Verschuldensausspruch
`trennung-strittig`, Kästen „t-sechs“, „t-drei“; `trennung-schuld`; Seite `scheidung-diagramm.md`.
**Dort:** „Zerrüttung: Nach 6 Jahren wird geschieden.“ Kein Bild und kein Punkt der Seite kennt die beklagte Person.
**Norm:** § 61 Abs 3 EheG: „Wird die Ehe nach § 55 geschieden und hat der Kläger die Zerrüttung allein oder überwiegend verschuldet, so ist dies auf Antrag des Beklagten im Urteil auszusprechen.“ (NOR40192570). § 69 Abs 2: Mit diesem Ausspruch „gilt für den Unterhaltsanspruch des beklagten Ehegatten auch nach der Scheidung der § 94 ABGB“, samt Beiträgen zur Krankenversicherung (NOR40192571). § 60 Abs 3: ebenso der Antrag auf Mitschuld bei einer Verschuldensklage.
**Schaden:** Die Frau wird nach sechs Jahren geklagt, liest „wird geschieden“ und tut nichts. Ohne Antrag im Verfahren verliert sie den starken Unterhalt für immer.
**Dazu:** Wer den Ausspruch nach § 61 Abs 3 hat, antwortet in `trennung-schuld` mit „den anderen (mehr)“ und liest „Angemessener Unterhalt …“ nach § 66. Es gilt aber § 69 Abs 2 mit § 94 ABGB.
**Vorschlag:** Kasten in Bild 1 oder 3: „Sind Sie beklagt? Sofort beraten: Antrag, dass die Schuld des anderen im Urteil steht.“ In Bild 7 eigene Antwort „nach 3 Jahren Trennung, mit Ausspruch gegen den anderen“.

### K1-6 Wer schuldlos ist und ein Kind betreut, landet beim kleineren Unterhalt
`trennung-unterhalt`, Fragen „kind“, „haus“, Kästen „u-kind“, „u-haus“.
**Dort:** Die Kinderfrage kommt vor der Schuldfrage. „ja“ endet bei „Unterhalt auch ohne Blick auf die Schuld“, ohne Verweis auf Bild 7.
**Recht:** § 66 EheG gibt dem schuldlosen Teil den „nach den Lebensverhältnissen der Ehegatten angemessenen Unterhalt“, unbefristet. § 68a gibt nur den „Lebensbedarf“ und ist zu befristen (NOR12041168). OGH RS0118836: Der Betrag nach § 68a liegt zwischen dem nach § 68 und dem nach § 66.
**Schaden:** Er ist allein schuld, sie betreut das dreijährige Kind. Sie liest „u-kind“, verlangt nur den Betreuungsunterhalt und lässt sich befristen.
**Vorschlag:** Zuerst die Schuldfrage. § 68a erst dort, wo § 66 nichts oder weniger gibt. Mindestens in „u-kind“ und „u-haus“: „Ist der andere schuld, gibt es meist mehr: Bild 7.“

### K1-7 „ruht bei Trennung“ gilt nicht nach einer Aufforderung
`trennung-strittig`, Kasten „t-klage“.
**Dort:** „Verschuldensklage möglich. 6 Monate ab Kenntnis, ruht bei Trennung.“
**Norm:** § 57 Abs 1 Satz 4 EheG: „Fordert der schuldige Ehegatte den anderen auf, die Gemeinschaft herzustellen oder die Klage auf Scheidung zu erheben, so läuft die Frist vom Empfang der Aufforderung an.“ (NOR40013413). Das Modell hat dafür den Parameter `aufforderung`.
**Schaden:** Getrennt lebend bekommt sie den Brief „Komm zurück oder klag“. Sie glaubt, die Frist ruht, und verliert nach sechs Monaten die Klage.
**Vorschlag:** „… ruht bei Trennung, aber nicht mehr nach der Aufforderung, zurückzukommen oder zu klagen.“

### K1-8 Lebensgemeinschaft: nicht „nur aus Vertrag, Miteigentum“
`trennung-start`, Kasten „s-ohne“.
**Dort:** „Keine Aufteilung wie in der Ehe. Nur aus Vertrag, Miteigentum.“
**Recht:** OGH RS0033921 (nur Rechtssatz gelesen): „Außergewöhnliche Zuwendungen, zum Beispiel für den Erwerb einer Wohnung, die erkennbar in der Erwartung des Fortbestandes der Lebensgemeinschaft gemacht werden, sind bei Zweckverfehlung rückforderbar.“
**Schaden:** Sie hat 60.000 Euro in sein Haus gesteckt, ohne Vertrag. Sie liest „nur aus Vertrag, Miteigentum“ und gibt das Geld auf.
**Vorschlag:** „Keine Aufteilung wie in der Ehe. Große Zahlungen oder Arbeit (Haus, Wohnung) kann man manchmal zurückverlangen: beraten.“

## K2: zu weit, ungedeckt oder irreführend

**K2-1 Gewalt** (`trennung-start` „gew“, „s-gewalt“). Gefragt wird „bedroht oder verletzt“. §§ 382b und 382c EO erfassen auch „ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten“, § 382d EO schützt vor Verfolgung (Stalking). Außerdem endet der Baum dort: Wer Gewalt erlebt und schon ein Urteil hat, sieht die Berufungsfrist nie. Vorschlag: „Bedroht, verletzt, verfolgt oder seelisch gequält?“ und im Kasten „Haben Sie schon ein Urteil oder einen Beschluss: Die Frist läuft trotzdem.“

**K2-2 „Frist läuft“ für jede alte Scheidung** („besch“, „s-frist“). „Schon Urteil oder Beschluss?“ trifft auch eine Scheidung vor drei Jahren. Es fehlt „ab Zustellung“. Vorschlag: zuerst „Ist die Scheidung schon rechtskräftig?“ → Bild 4, sonst „Rekurs 14 Tage oder Berufung 4 Wochen ab Zustellung“.

**K2-3 Rechtskraft trotz offener Berufung** (`trennung-frist` „rk“, „f-noch“). Wird nur das Verschulden angefochten, ist die Scheidung selbst schon rechtskräftig und das Jahr läuft (OGH 1 Ob 536/92, Volltext gelesen: Rechtskraft mit Ablauf der Berufungsfrist, obwohl die Berufung über das Verschulden lief). Wer „es läuft noch eine Berufung, also nein“ antwortet, liest „beginnt erst mit der Rechtskraft“. Vorschlag: „Auch wenn nur noch über die Schuld gestritten wird, kann das Jahr schon laufen.“

**K2-4 Kein „weiß nicht“** (beide Themen). „gew“, „besch“, „halb“, „ver“, „verf“, „verz“, „rk“, „gelt“, „aus“, „eigen“, „ver“ (Unterhalt), „kind“, „haus“; Obsorge „gef“, „ger“, „verh“, „beide“, „will“, „fest“, „aus“, „gew“, „einig“. Das sind `fragen2`: „unklar“ hat keinen Pfeil, und weder Überschrift noch Seite sagen, was dann gilt. Die Regel des Auftrags verlangt das. Besonders bei „rk“ und „fest“ entscheidet die Unsicherheit über alles. Vorschlag: je Seite ein Satz unter jedem Bild oder `fragen3`.

**K2-5 Eingetragene Partnerschaft** („s-part“, Einleitung: „gilt Ähnliches“). Unterschiede mit Folgen: nach drei Jahren Trennung ist dem Begehren jedenfalls stattzugeben (§ 15 Abs 3 EPG, keine Härteklausel, keine sechs Jahre); die einvernehmliche Vereinbarung regelt nur Unterhalt und Vermögen (§ 15 Abs 5); § 20 Abs 4 kennt keinen Betreuungsunterhalt für ein Kind. Der Kasten nennt auch die Rechtsmittelfrist nicht. Vorschlag: „Eigene Regeln, oft ähnlich. Urteil oder Beschluss bekommen: Frist läuft. Teilen: 1 Jahr ab Rechtskraft.“

**K2-6 Mitversicherung** (Seite „Versicherung und Pension“). „Nach der Scheidung endet die Mitversicherung“ ohne Frist. § 16 Abs 3 Z 1 ASVG: Die Selbstversicherung schließt nur an, „wenn der Antrag binnen sechs Wochen nach dem Ende der Versicherung oder Anspruchsberechtigung gestellt wird“. Sonst entsteht eine Lücke. Vorschlag: „Melden Sie sich binnen sechs Wochen bei der Krankenkasse, wenn Sie nicht selbst versichert sind.“

**K2-7 Unterhalt während der Trennung und für früher fehlt** (Seite, Bilder 6 und 7). Kein Wort zum Unterhalt in aufrechter Ehe (§ 94 Abs 2 ABGB), zum vorläufigen Unterhalt (§ 382 Z 8 lit a EO) und zu § 72 EheG: Für die Vergangenheit „erst von der Zeit an …, in der der Unterhaltspflichtige in Verzug gekommen oder der Unterhaltsanspruch rechthängig geworden ist“ (NOR40052439). Jeder Monat ohne Mahnung nach der Scheidung ist verloren. Vorschlag: ein Punkt „Unterhalt sofort schriftlich verlangen“.

**K2-8 „Es gilt die Vereinbarung“ und einvernehmlich ohne Vereinbarung** („u-ver“, „u-69“). „gilt“ ohne Bedingung: nur eine wirksame (§ 80 EheG nennt die Sittenwidrigkeit). Nach einvernehmlicher Scheidung gibt es kein Urteil und niemanden, der „die Scheidung wollte“: Dort gilt § 69a Abs 2 und über § 69b der § 68a. Die Person antwortet „niemanden“ und liest „Nach Billigkeit zahlt, wer die Scheidung wollte.“ Vorschlag: eigene Antwort „einvernehmlich geschieden“.

**K2-9 Obsorge: „Will der andere Elternteil Obsorge?“** (`obsorge-trennung` „will“). Liest der Vater ohne Obsorge das, ist „der andere“ die Mutter. Er sagt „nein“ (sie hat sie ja) und liest „Es bleibt so“, obwohl er nach § 180 Abs 1 Z 2 die Beteiligung beantragen kann. Ist die Obsorge gerichtlich geregelt, braucht ein neuer Antrag zudem eine maßgebliche Änderung (§ 180 Abs 3), der Kasten „t-ant“ sagt das nicht. Haben beide die Obsorge, kommt der Antrag auf Alleinobsorge nirgends vor. Vorschlag: „Will der Elternteil ohne Obsorge sie bekommen?“

**K2-10 Kontakt: Kein Beschluss-Weg** (`obsorge-kontakt`). Bild 4 fragt nie, ob es schon einen Beschluss gibt. Wer gerade einen bekommen hat, liest „Antrag beim Gericht“ und kann die 14 Tage Rekurs versäumen (§ 46 AußStrG). Wem der Kontakt trotz Beschluss verweigert wird, erfährt nichts von der Durchsetzung (§ 110 AußStrG). „Gemeinsam regeln. Das genügt.“ stimmt nicht: Zwangsweise durchsetzbar ist nur eine Entscheidung oder eine Vereinbarung vor Gericht (§ 110 Abs 1). „Gericht schränkt ein oder verbietet“ klingt von selbst; ein bestehender Beschluss gilt bis zur Änderung, und es braucht einen Antrag (auch vorläufig, § 107 Abs 2). Vorschlag: Eingangsfrage „Gibt es schon einen Beschluss?“ und im Gewaltkasten „Beantragen Sie die Einschränkung beim Gericht. Bis dahin beraten.“

**K2-11 Kind schon weg oder abgenommen.** `obsorge-umzug` und Seite helfen nicht, wenn das Kind schon im Ausland ist; „Nicht im Baum“ nennt es nur. Beim Haager Übereinkommen zählt ein Jahr (Art 12 HKÜ, Text hier nicht geprüft). `obsorge-wer` „w-gef“ nennt die vier Wochen nach der Abnahme durch die Jugendhilfe (§ 107a Abs 1 AußStrG) nicht, nur die Seite; wer „in Gefahr?“ verneint, weil die Jugendhilfe das Kind schon hat, landet bei „Die Mutter allein“ oder „Beide“. Vorschlag: ein Kasten „Kind weg? Ins Ausland: sofort Gericht oder Justizministerium. Von der Jugendhilfe: Antrag binnen 4 Wochen.“

**K2-12 Umzug ohne Blick auf die Obsorge** (`obsorge-umzug`). Das Bild fragt nie, wer die Obsorge hat. Eine allein obsorgeberechtigte Mutter mit Umzug im Inland liest „Einigen, sonst Gericht“. Sie bestimmt aber den Aufenthalt (§ 162 Abs 1; der andere ist zu verständigen, § 189 Abs 1 Z 1). Für den Auslandsumzug bei Alleinobsorge ist die Lage nach dem Wortlaut des Abs 3 nicht eindeutig; das sollte der Kasten sagen. Vorschlag: erste Frage „Haben beide die Obsorge?“.

**K2-13 „Was bewiesen ist“ zur Jahresfrist stimmt nicht** (Seite Scheidung). `trennung_frist_wie_modell` wertet den Baum nicht aus: Er sagt nur `anspruchBleibt … false = .nein` und `jahresEnde95 r = r.plusJahre 1`, beides per `rfl`. Deshalb blieb K1-1 unbemerkt. `trennung_zerr_wie_modell` und `trennung_schuld_wie_modell` stellen Modellaussagen und Baumbeispiele nur nebeneinander. Vorschlag: Jahresfrist aus dem Satz streichen oder den Satz über `auswerten` führen.

## K3: klein

**K3-1** „t-drei“: Härte kann nur eingewendet werden, wenn die klagende Person die Zerrüttung allein oder überwiegend verschuldet hat (§ 55 Abs 2).

**K3-2** Bild 2: „Noch zu früh“ ohne nächsten Schritt; bei gemeinsamem Haushalt kann die Frist des § 57 laufen. „Lebensgemeinschaft“ kann auch in derselben Wohnung aufgehoben sein. Die Vereinbarung kann auch erst in der Verhandlung geschlossen werden. Die Zurücknahme des Antrags bis zur Rechtskraft (§ 94 Abs 3 AußStrG) fehlt.

**K3-3** „u-kind“: „Bis das Kind 5 wird, wird das vermutet“ ohne § 68a Abs 3 (Kürzung bei schweren eigenen Verfehlungen).

**K3-4** Seite Scheidung: „bestimmter Form“ heißt bei Ersparnissen und Wohnung Notariatsakt (§ 97 Abs 1). Der Unterhalt endet auch bei neuer eingetragener Partnerschaft (§ 75). Ausfallsbürge wird nur, wer im Innenverhältnis nicht zahlen muss (§ 98 Abs 1).

**K3-5** Seite Obsorge: acht Wochen „ab Wirksamkeit“; vier Wochen „ab Beginn der Maßnahme“, nach ihrem Ende drei Monate; Rekurs „ab Zustellung“; 5 Ob 52/26x verlangt für das Ausreiseverbot auch objektive Anhaltspunkte und Verhältnismäßigkeit (Rz 9).

**K3-6** `obsorge-kontakt`: Das Kind selbst kommt bei „Wer möchte Kontakt?“ nicht vor (§ 187 Abs 1; ab 14 selbst handlungsfähig, § 104 AußStrG). Großeltern ohne nächsten Schritt. Kind ab 14 lehnt ab, Eltern sind einig: „Das genügt“. Besuchsbegleitung (§ 111 AußStrG) fehlt.

**K3-7** `obsorge-wer`: „Der Vater kann … beantragen“ setzt die festgestellte Vaterschaft voraus. „Ändern bei maßgeblicher Änderung“: Einvernehmlich können die Eltern dem Gericht jederzeit eine neue Vereinbarung vorlegen (§ 177 Abs 3).

## Fragen des Auftrags und Zweifel des Autors

* **Gewalt endet bei Polizei:** bestätigt (K2-1). **Alte Urteile:** bestätigt (K2-2). **Beklagte Person:** bestätigt (K1-5). **Rekurs/Berufung:** die Zahlen stimmen.
* **EPG „ähnlich“:** genügt nicht (K2-5).
* **§ 55a in Bild 2:** Zerrüttung und Einvernehmen fragt Bild 1 nur als „einig in allem“, das ist vertretbar. Elternberatung nach § 95 Abs 1a AußStrG ist Pflicht („haben … zu bescheinigen“), nicht bloß vorsorglich, wie der Modulkopf sagt; das Bild selbst ist richtig. Die allgemeine Beratung (Abs 1) ist keine Voraussetzung, der Rat ist vorsichtig.
* **§§ 50 bis 52:** als „Nicht im Baum“ vertretbar. **§ 59:** eine verfristete Verfehlung kann eine andere Klage noch stützen; fehlt, ohne Schaden durch eine falsche Aussage.
* **Jahresfrist:** Einlangen belegt, Hemmung belegt (1 Ob 536/92). Anerkennung ohne Frist: K1-1.
* **§ 82 und § 91:** K1-3, K1-4.
* **Umzug:** K1-2, K2-12. **Kinder, Standesamt, acht Wochen:** richtig. **Vor dem 1. 2. 2013:** nicht geprüft.
* **Umzug im Inland (Zweifel des Autors):** § 162 Abs 3 regelt nur das Ausland; K2-12.

## Geprüft und richtig

§ 46 AußStrG (14 Tage), § 464 ZPO (vier Wochen), § 95 EheG und § 38 EPG (ein Jahr), § 98 Abs 1 Satz 2 EheG (dieselbe Frist), § 55 Abs 1 und 3 (drei und sechs Jahre), § 56, § 57 (sechs Monate, zehn Jahre, Ruhen bei Trennung im Grundsatz), § 55a Abs 1 bis 3, § 66, § 68, § 68a Abs 1 Satz 2, §§ 177, 179, 180 Abs 1 (sechs Monate) ABGB, § 188, § 108 AußStrG, § 109 JN, § 105 AußStrG (Anhörung), § 382f EO (Vertretung durch Opferschutzeinrichtung), § 38a SPG. 1 Ob 536/92 und 5 Ob 52/26x tragen die Aussagen der Seiten (Volltexte gelesen). Alle elf SVG sind unter 800 pt breit.

## Ungeprüft

Die Bilder habe ich nicht als PNG angesehen, nur die DOT-Texte und die Breiten. HKÜ-Text, Übergangsrecht für Kinder vor dem 1. Februar 2013, die Seiten zur Witwenpension und Mitversicherung, Verjährung der Ansprüche aus der Lebensgemeinschaft. RS0130671, RS0033921 und RS0118836 nur als Rechtssatz. Kein Lean-Lauf, keine Sichtprüfung der gebauten Seiten.
