# Review Entscheidungsbäume Thema A (29. 12. 2026)

Unabhängiges Review von `baum-a` (Stand 1ae98346b) gegen `origin/main`. Geändert wurde nur diese Datei. Nichts gebaut.
RIS-Texte (Fassung 29. 12. 2026) liegen unter `~/scratch/austrian-law-lean-btcat/baum/review/`, die B-VG-Artikel unter `…/baum/a/`.

**Zahlen:** K1: 8, K2: 11, K3: 8, K4: 4. **Vor dem PR sollten mindestens alle K1 behoben sein.**

## K1: falsche Aussage oder falscher Schluss

### K1-1 Säumnis, „ein Gericht“: Zivil- und Strafgerichte landen beim Fristsetzungsantrag an den VwGH
`AustrianLawLean/VwGVG/DiagrammSaeumnis.lean:140,145,160`; `site/saeumnis-diagramm.md:5`.
Die erste Frage bietet „ein Gericht“ an, das Bild 3 führt jedes Gericht (außer Straferkenntnis) zu „Fristsetzungsantrag beim säumigen Gericht, durch Anwalt oder Steuerberater, Gebühr 340 € … VwGH“.
§ 38 Abs 1 VwGG (NOR40231907) gilt nur für „das Verwaltungsgericht“. Für ordentliche Gerichte gilt § 91 Abs 1 GOG (NOR12012887): „so kann eine Partei stets bei diesem Gericht den an den übergeordneten Gerichtshof gerichteten Antrag stellen“, ohne die Sechsmonatsfrist.
**Vorschlag:** Antwort „ein Verwaltungsgericht“ (auch BVwG, BFG) und eine eigene Antwort „Zivil- oder Strafgericht“ mit Blatt „Anderer Weg: Fristsetzungsantrag nach § 91 GOG beim säumigen Gericht“. Einleitung: „Behörden und Verwaltungsgerichte“.

### K1-2 Bescheid: Mandatsbescheid (Vorstellung binnen zwei Wochen) fehlt
`AustrianLawLean/AVG/DiagrammBescheid.lean:75-101`; `site/bescheid-diagramm.md`.
Ein Mandatsbescheid (z. B. Entzug der Lenkberechtigung) führt über „Gemeinde nein“ zu „Beschwerde ans Verwaltungsgericht, binnen vier Wochen“.
§ 57 Abs 2 AVG (NOR40280800): „Gegen einen nach Abs. 1 erlassenen Bescheid kann bei der Behörde, die den Bescheid erlassen hat, binnen zwei Wochen Vorstellung erhoben werden, soweit es sich nicht um einen Bescheid gemäß § 18a handelt.“ Wer dem Bild folgt, versäumt die Vorstellung. `site/fristen.md` führt die Frist selbst.
**Vorschlag:** Erste Frage: „Steht am Ende: Vorstellung?“ mit eigenem Blatt (zwei Wochen, bei derselben Behörde; `AVG.Erlassung`).

### K1-3 Bescheid: Bescheide der Sozialversicherung führen zum Verwaltungsgericht
Dieselben Stellen. „Gemeinde nein“ endet bei Beschwerde und vier Wochen. Gegen Bescheide in Leistungssachen (Pension, Pflegegeld, Krankengeld) ist die Klage beim Arbeits- und Sozialgericht der Weg, § 67 Abs 2 ASGG (NOR40150743): „innerhalb der unerstreckbaren Frist von vier Wochen – handelt es sich um Leistungen der Pensionsversicherung oder nach dem Bundespflegegeldgesetz von drei Monaten – ab Zustellung des Bescheides“.
„Nicht im Baum“ nennt das nicht.
**Vorschlag:** Vorfrage „Steht am Ende: Klage beim Arbeits- und Sozialgericht?“ mit Verweis auf die Sozialversicherungsbäume, und Punkt unter „Nicht im Baum“. Allgemein: zuerst fragen, was die Belehrung nennt (siehe K2-3), dann erst nach der Gemeinde.

### K1-4 Finanzamt: Nachfrist nach abgewiesener Aussetzung ohne ihre Bedingung
`AustrianLawLean/BAO/DiagrammFinanzamt.lean:128-129`; `site/finanzamt-diagramm.md:23`; `site/beitraege/fristen/BAO.md:2`.
„Lehnt das Amt ab, haben Sie noch einen Monat zum Zahlen.“ § 212a Abs 7 Satz 2 BAO (NOR40246309): „Soweit einem **vor Ablauf der für die Entrichtung einer Abgabe zur Verfügung stehenden Frist oder während der Dauer eines … Zahlungsaufschubes** … eingebrachten Antrag auf Aussetzung der Einhebung nicht stattgegeben wird“. Ein Antrag nach Fälligkeit (möglich bis zur Entscheidung, Abs 3) gibt keine Nachfrist. Das Modell weiß es (`nachfristNachAbweisungEnde`, erster Parameter); der Vergleichssatz setzt ihn fest auf `true`.
**Vorschlag:** Kasten: „Stellen Sie den Antrag vor dem Fälligkeitstag. Dann haben Sie nach einer Ablehnung noch einen Monat.“ Seite und Fristenzeile ebenso („… wenn Sie die Aussetzung vor Fälligkeit beantragt haben“).

### K1-5 Strafe: „Einspruch kann nicht schaden“
`site/strafzettel-diagramm.md:23`. Die Strafe darf nicht höher werden (§ 49 Abs 2 VStG), aber es kommen Kosten dazu: § 64 Abs 1 und 2 VStG (NOR40205672): „In jedem Straferkenntnis ist auszusprechen, daß der Bestrafte einen Beitrag zu den Kosten des Strafverfahrens zu leisten hat“, „mit 10% der verhängten Strafe, mindestens jedoch mit 10 Euro“.
**Vorschlag:** „**Die Strafe wird nicht höher.** Bleibt es bei einer Strafe, kommen aber Verfahrenskosten dazu: 10 Prozent, mindestens 10 Euro.“ Im Kasten `svGanz` ebenso.

### K1-6 Strafzettel: „Höchstens 90 €“
`AustrianLawLean/VStG/DiagrammStrafzettel.lean:128`. Die 90 Euro des § 50 Abs 1 Satz 2 VStG begrenzen nur die Verordnung des obersten Organs, „soweit die Verwaltungsvorschriften nicht anderes bestimmen“. § 134 Abs 3c KFG (NOR40279612) bestimmt für das Handy am Steuer eine Organstrafverfügung „mit einer Geldstrafe von 100 Euro“.
**Vorschlag:** „Meist höchstens 90 €, manche Gesetze sehen mehr vor (Handy am Steuer: 100 €).“ Dasselbe bei `hoechstbetrag` im Modulkopf vermerken (älteres Modul).

### K1-7 Hinterlegung: „erfuhren zu spät davon“ führt Kurzabwesende zum späteren Tag
`AustrianLawLean/ZustG/DiagrammHinterlegung.lean:111` (ebenso `:127` und das Bild „ohne Unterschrift“); `site/hinterlegung-diagramm.md`.
Wer drei Tage weg war, sagt „ja, ich habe es zu spät erfahren“ und liest: „Zugestellt am ersten Werktag nach Ihrer Rückkehr“. Nach dem VwGH ist das meist falsch: VwGH 30. 9. 2026, Ro 2026/15/0002 (ECLI:AT:VWGH:2026:RO2026150002.J02, Hinweis auf Ra 2016/16/0094): »so erlangt der Empfänger noch "rechtzeitig" vom Zustellvorgang Kenntnis, wenn ihm ein für die Einbringung des Rechtsmittels angemessener Zeitraum verbleibt.« Dann gilt der erste Abholtag, die Frist endet früher.
Für die Ersatzzustellung ist der VwGH strenger (Ra 2020/01/0144, L02 ff.: Frist „nahezu ungekürzt“; beim Übernehmen in den Kopf am Dokument prüfen).
**Vorschlag:** Frage: „Waren Sie so lange weg, dass Ihnen von der Frist viel fehlt?“, Antwort „unklar“ sichtbar mit Blatt „Offen: Rechnen Sie ab dem ersten Tag der Abholfrist“. Ein Punkt auf der Seite: ein paar Tage weg ändert meist nichts.

### K1-8 Höchstgerichte: „nicht zuständig“ bei Zivil- und Strafurteilen
`AustrianLawLean/VwGG/DiagrammHoechstgericht.lean:95`. „Diese zwei Höchstgerichte sind dann nicht zuständig.“ Der VfGH ist es auf Parteiantrag: Art 140 Abs 1 Z 1 lit d B-VG (NOR40152548): „auf Antrag einer Person, die als Partei einer von einem ordentlichen Gericht in erster Instanz entschiedenen Rechtssache wegen Anwendung eines verfassungswidrigen Gesetzes in ihren Rechten verletzt zu sein behauptet, aus Anlass eines gegen diese Entscheidung erhobenen Rechtsmittels“ (ebenso Art 139 für Verordnungen). Der Antrag geht nur zusammen mit dem Rechtsmittel; wer „nicht zuständig“ liest, verliert ihn.
**Vorschlag:** „Gegen Urteile gibt es Berufung. Halten Sie ein Gesetz für verfassungswidrig, kann zugleich mit der Berufung ein Antrag an den Verfassungsgerichtshof gehen. Sofort zum Anwalt.“

## K2: zu weit oder ungedeckt

### K2-1 Aussetzung: Maßstab und der Fall „Gefährdung offen, klar aussichtslos“
`DiagrammFinanzamt.lean:111-113,158`. § 212a Abs 2 BAO: „Die Aussetzung der Einhebung ist nicht zu bewilligen, a) soweit die Beschwerde nach Lage des Falles **wenig erfolgversprechend** erscheint, oder b) … oder c) … Gefährdung“.
(1) Das Bild fragt „klar aussichtslos“; das ist eine höhere Schwelle. (2) lit a und c sind durch „oder“ verbunden: Bei fehlender Erfolgsaussicht ist die Gefährdung gleichgültig. Das Modell hat recht, der Baum bleibt zu Unrecht offen und rät zum Antrag (kostet Aussetzungszinsen, Abs 9).
**Vorschlag:** Erst die Aussicht fragen („Hat Ihre Beschwerde nur wenig Aussicht?“: ja → `keineAussetzung`), dann die Gefährdung; die Ausnahme `h` im Satz `finanzamt_zahlen_wie_modell` entfällt.

### K2-2 „Zu spät“ ohne fehlende oder falsche Belehrung
`DiagrammFinanzamt.lean:119`. Der Kasten nennt nur Verlängerung und Zustellung. § 93 Abs 4 BAO (NOR12043866): „Enthält der Bescheid keine Rechtsmittelbelehrung oder keine Angabe über die Rechtsmittelfrist oder erklärt er zu Unrecht ein Rechtsmittel für unzulässig, so wird die Rechtsmittelfrist nicht in Lauf gesetzt.“ Außerdem § 245 Abs 1 Satz 2 und Abs 2 (angekündigte oder beantragte Begründung).
**Vorschlag:** „Meist zu spät. Fehlt die Rechtsmittelbelehrung, war eine Begründung noch offen oder die Zustellung falsch: sofort nachfragen.“

### K2-3 Bescheid: Aus dem Schweigen des Bescheides wird „keine Berufung“
`DiagrammBescheid.lean:81-95,122`. „Steht am Ende, dass Sie Berufung erheben können?“: nein → Beschwerde binnen vier Wochen, auch wenn die Belehrung ganz fehlt oder falsch ist. Ob Berufung offensteht, richtet sich nach den Verwaltungsvorschriften (§ 63 Abs 1 AVG), nicht nach dem Bescheid; die Berufungsfrist sind zwei Wochen. § 61 Abs 2 AVG (NOR40148226) hilft nur, wenn „innerhalb der gesetzlichen Frist“ eingebracht wurde.
**Vorschlag:** Dritte sichtbare Antwort „dort steht nichts dazu“ → Blatt „Offen: handeln Sie binnen zwei Wochen und fragen Sie nach“. Zum Zweifel (a): Die Seite sagt nicht klar, dass andere Instanzenzüge (Selbstverwaltung, Kammern, Sozialversicherung) nicht erfasst sind („vor allem in der Gemeinde“ reicht nicht). Unter „Nicht im Baum“ ergänzen.

### K2-4 Bescheid: aufschiebende Wirkung aus dem Schweigen
`DiagrammBescheid.lean:98,101`. „Der Bescheid wird vorerst nicht wirksam“ bzw. „Meist wirkt der Bescheid … nicht“, sobald der Bescheid nichts ausschließt. Sondergesetze schließen die Wirkung auch ohne Ausspruch aus (der Modulkopf nennt sie „nicht modelliert“, die Seite nicht). § 13 Abs 1 VwGVG setzt zudem eine rechtzeitige und zulässige Beschwerde voraus.
**Vorschlag:** „Meist muss man ihn dann vorerst nicht befolgen. Manche Gesetze sehen das anders: Belehrung lesen.“ Punkt unter „Nicht im Baum“.

### K2-5 Sätze sagen nicht, was Namen und Docstrings behaupten
* `DiagrammBescheid.lean:128` `bescheid_fristen_wie_modell`: Der Docstring („Für jede Zustellung und Übergabe führt das Überschreiten der Frist zum Blatt ‚zu spät‘“) ist nicht bewiesen. Die Modellgleichungen und die Baumauswertungen stehen unverbunden nebeneinander.
* `DiagrammStrafzettel.lean:167,177`: Die Baumauswertungen sind `rfl` auf festen Lagen und hängen weder an `gutschrift` noch an `uebergabe`.
* `DiagrammFinanzamt.lean:138` und der Vorlagesatz: Die Bedingung wird als Antwort eingesetzt und wieder abgelesen (trivial), „ein Monat“ im Kasten prüft nur `finanzamt_zahlen` am Beispiel.
* `DiagrammHoechstgericht.lean:114` `hoechstgericht_wie_modell`: deckt nur die Ausfertigung. Die Blätter `vfgh`, `ordentlicheRevision`, `ausserordentliche`, `ordentliches`, `erstBeschwerde` und deren Weichen deckt kein Modellvergleich.
* `DiagrammHinterlegung.lean:206`: Die zwei Modellaussagen zu `pruefe` sind nicht mit dem Baum verbunden; die Weiche „innerhalb“ gegen „Randlage“ ist nicht an die Bedingung im `if` gebunden.
* Säumnis: „15 Monate“ (`ausserKraft`) vergleicht nur die Zahl, nicht den Ausgang mit dem Modell.
**Vorschlag:** Wie in `strafzettel_strafverfuegung_wie_modell` oder `saeumnis_frist_wie_modell` die Antwort aus der Modellfunktion bilden und eine Gleichung beweisen; sonst Docstrings auf den Beweis kürzen und die ungedeckten Weichen im Modulkopf nennen.

### K2-6 Finanzamt untätig: „noch bis zu drei Monate“ ist keine Obergrenze
`DiagrammSaeumnis.lean:154`; `site/saeumnis-diagramm.md:26`. § 284 Abs 2 BAO (NOR40166805): „Die Frist kann einmal verlängert werden, wenn die Abgabenbehörde … in der Sache gelegene[…] Gründe[…] nachzuweisen vermag“.
**Vorschlag:** „bis zu drei Monate, einmal verlängerbar“; den Seitenpunkt „höchstens drei Monate“ auf Verwaltungsbehörden beschränken.

### K2-7 15 Monate: feste Aussage trotz nicht eingerechneter Zeiten
`DiagrammSaeumnis.lean:157`. „Das Straferkenntnis ist außer Kraft“ folgt allein aus 15 Kalendermonaten; § 43 Abs 2 VwGVG (NOR40147956): „In die Frist … werden die Zeiten gemäß § 34 Abs. 2 und § 51 nicht eingerechnet.“ Außerdem setzt Abs 1 eine rechtzeitige und zulässige Beschwerde voraus.
**Vorschlag:** „Wahrscheinlich außer Kraft, wenn die Beschwerde rechtzeitig war und keine Zeiten abzuziehen sind: nachrechnen lassen.“

### K2-8 Mündliche Verkündung: „Ohne sie kein Weg“
`DiagrammHoechstgericht.lean:97`; `site/hoechstgericht-diagramm.md:14`. Es genügt der Antrag irgendeines Berechtigten, § 25a Abs 4a VwGG (NOR40254651): „durch mindestens einen der hiezu Berechtigten“ (ebenso § 82 Abs 3b VfGG). Die zwei Wochen laufen „nach Ausfolgung bzw. Zustellung der Niederschrift“ (§ 29 Abs 2a VwGVG, NOR40189041); der Beginn fehlt in beiden Texten.
**Vorschlag:** „Verlangen Sie binnen zwei Wochen ab Erhalt der Niederschrift die Ausfertigung. Verlangt sie niemand, gibt es keinen Weg zu den Höchstgerichten.“

### K2-9 `devolutionAusgang`: unbestimmter Begriff als `Bool`
`AustrianLawLean/AVG/Entscheidungsfrist.lean:197`. „überwiegendes Verschulden“ (§ 73 Abs 2 Satz 3 AVG) ist eine Wertung; `PAKET.md` Abschnitt 3 verlangt `Wertung` mit `offen`, nie `Bool`. Das Bild endet bei Unklarheit richtig offen, ohne dass das Modell das deckt.
**Vorschlag:** `Wertung`-Parameter und Ausgang `offen`, wie `BAO.Saeumnisbeschwerde283.saeumnisAbweisen`.

### K2-10 Verjährung: „höchstens drei Jahre“
`site/strafzettel-diagramm.md:24`. § 31 Abs 2 VStG (NOR40205633): „In die Verjährungsfrist werden nicht eingerechnet“ u. a. Verfahren vor Gerichten, Staatsanwaltschaft und Höchstgerichten.
**Vorschlag:** „meist höchstens drei Jahre; manche Verfahrenszeiten zählen nicht mit.“

### K2-11 Gemeindeabgaben gehen im Finanzamtbaum falsch
`site/bescheid-diagramm.md` („Steuern und Abgaben (siehe Bescheid vom Finanzamt)“), `DiagrammSaeumnis.lean` („Finanzamt, Abgabenbehörde“). Der Modulkopf von `DiagrammBescheid` sagt „auch Gemeindeabgaben … eigener Baum“. Bei zweistufigem Instanzenzug in der Gemeinde ist aber zuerst Berufung zu erheben, § 288 Abs 1 und 3 BAO (NOR40161293): „sind die §§ 262 bis 264 (Beschwerdevorentscheidung, Vorlageantrag) weder im Berufungsverfahren noch im Beschwerdeverfahren anzuwenden“. Ob die Säumnisweiche dort ebenfalls anders liegt, habe ich nicht geprüft (**unsicher**).
**Vorschlag:** Verweis auf „Abgaben des Finanzamts“ einschränken; Gemeindeabgaben unter „Nicht im Baum“ auf beiden Seiten.

## K3: Lücke

1. **Einbringungsstelle fehlt:** Straferkenntnis (`DiagrammStrafzettel.lean:139`; bei der Behörde, § 12 VwGVG), VfGH-Beschwerde (`DiagrammHoechstgericht.lean:99`; beim VfGH), außerordentliche Revision (`:102`; beim Verwaltungsgericht, § 25a Abs 5 VwGG), Vorlageantrag BAO (`DiagrammFinanzamt.lean:124`; beim Finanzamt, § 264 Abs 4 lit b mit § 249 Abs 1). Verfahrenshilfe (`site/hoechstgericht-diagramm.md:16`): bei außerordentlicher Revision unmittelbar beim VwGH (§ 24 Abs 1 Z 2 VwGG), sonst je nach Weg VfGH oder Verwaltungsgericht (letzteres nicht gesondert geprüft).
2. **Aussetzung endet mit der Beschwerdevorentscheidung** (§ 212a Abs 5 BAO); beim Vorlageantrag neu beantragen. Fehlt in Bild und Seite.
3. **„Haben Sie … Beschwerde erhoben?“** (`DiagrammFinanzamt.lean:109`): Wer beides gemeinsam einbringen will, liest „keine Aussetzung“. Frage: „Haben Sie Beschwerde erhoben oder tun Sie das gleich mit?“
4. **Vier Offen-Kästen stehen in keinem Bild:** `schuldOffen`, `berufungUnklar`, `abgabenSchuldOffen`, `antragOffen` hängen an ausgeblendeten „unklar“-Pfeilen (`fragen2`). Ihr Rat („trotzdem beantragen“) ist unsichtbar; in den `.dot` kommt der Text nicht vor. Die Überschrift sagt nur „Unklar? Dann nachfragen.“ **Vorschlag:** für diese vier `fragen3`.
5. **Mündlich verkündeter Bescheid oder Straferkenntnis:** Alle Fristfragen nennen nur die Zustellung (§ 63 Abs 5 AVG, § 7 Abs 4 VwGVG: ab Verkündung).
6. **Höchstgerichte, Frage „Grundrecht“:** gesetzwidrige Verordnung fehlt (Art 144 Abs 1 B-VG, § 82 VfGG).
7. **Amtswegige Bescheide des Finanzamts:** „Sind seit Ihrem Antrag …“; § 284 Abs 1 BAO zählt auch ab „Eintritt zur Verpflichtung zu ihrer amtswegigen Erlassung“. Der Seitenkopf sagt das nicht.
8. **Zustellung:** § 17 Abs 4 ZustG (entfernter Zettel schadet nicht) fehlt beim Kasten „Ohne Verständigung“; der Postbevollmächtigte (§ 13 Abs 2) fällt im zweiten Bild unter „jemand anderer“ und bekommt „wirkt nicht“.

## K4: Text

1. `DiagrammBescheid.lean:82` „in ihrer eigenen Sache“ heißt im Alltag „in eigener Sache“ (befangen). Besser: „Hat die Gemeinde selbst entschieden, etwa Baurecht?“
2. `DiagrammHinterlegung.lean:152` „Offen: Diese Übernahme wirkt nicht.“ widerspricht sich; „Offen:“ streichen oder „Zunächst wirkt …“.
3. `AustrianLawLean/BVG/Beschwerde.lean:215` „(Tag 6 der Woche ist kein freier Tag)“ ist unverständlich; streichen.
4. `site/fristen.md:279` (Zweifel c): „Revision und Beschwerden an den Verfassungsgerichtshof … sind hier nicht erfasst“ ist jetzt irreführend, weil beide oben auf derselben Seite stehen. **Vorschlag:** „Die Fristen für Revision und Beschwerde an den Verfassungsgerichtshof gegen Entscheidungen der Verwaltungsgerichte stehen oben unter ‚Bescheide und Strafen‘.“

## Zu den Zweifeln des Autors

* **(a) Andere Instanzenzüge:** Die Seite sagt es nicht klar, und es geht über Berufungen hinaus (K1-2, K1-3, K2-3).
* **(b) Gefährdung offen, klar aussichtslos:** Das Modell hat recht, § 212a Abs 2 lit a BAO reicht allein. Der Baum ist zu ändern (K2-1).
* **(c) Satz auf der Fristenseite:** irreführend (K4-4).

## Geprüft

* Alle Weichen und Kästen der sechs Seiten gegen: §§ 31, 47, 49, 49a, 50, 64 VStG; § 134 KFG (Organbeträge); §§ 32, 33, 57, 61, 63, 64, 73 AVG; §§ 7, 8, 12, 13, 14, 15, 16, 22, 29, 34, 37, 43 VwGVG; §§ 13, 16, 17, 26 ZustG; §§ 24, 25a, 26, 30, 38 VwGG; §§ 17, 82, 88 VfGG; Art 118, 130, 132, 133, 140 (nur lit d), 144 B-VG; §§ 93, 212a, 217, 230, 243, 245, 249, 254, 262, 264, 284, 288 BAO; § 67 ASGG; § 91 GOG.
* VwGH-Rechtssätze zu § 17 Abs 3 ZustG (Norm „ZustG §17 Abs3“, 459 Treffer, 100 geholt, gezielt nach „rechtzeitig“ gelesen).
* Neue Definitionen `erstesRechtsmittel`, § 82 VfGG (Wortlaut in Ordnung, Randtage 16./17. 3. 2026 richtig), `devolutionAusgang`; die vier Fristenzeilen mit Lean und JSON (Berufung, VfGH, Revision in Ordnung; BAO siehe K1-4).

## Nicht geprüft

* Kein Bau, kein Gate; ob Sätze und `decide` durchgehen, nehme ich aus dem Bericht.
* Die Bilder nicht angesehen (nur `.dot`-Text durchsucht); Seiten nicht im Browser.
* `Grundlagen/Entscheidungsbaum.lean` nur bis zu den Zeichentypen gelesen, als übernommenen Baustein nicht auf Beweise geprüft.
* § 21 ZustG nicht neu geholt; die Werktagsfrage am Samstag bei § 17 Abs 3 und § 26 (offene Lesarten) nicht neu untersucht.
* Höhe der 340 € Gebühren und die 50 € Aussetzungszinsen-Grenze nur gegen Modell bzw. § 212a Abs 9, § 17a VfGG nicht geholt.
* §§ 52, 64a-Verweise, BAO § 250, § 264 Abs 6 nicht gezielt geprüft; Judikatur zu anderen Weichen nicht abgefragt.
