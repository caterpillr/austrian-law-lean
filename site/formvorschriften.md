# Mündlich, schriftlich, beim Notar: Formvorschriften

Manches gilt per Handschlag, anderes braucht Ihre Unterschrift oder den Notar. Hier steht für häufige Geschäfte, welche Form das Gesetz
verlangt und was ohne sie passiert.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 26. Dezember 2026. Verbindlich ist nur der kundgemachte Text.
</div>

**So lesen Sie die Spalten:** ‚Mündlich reicht‘ heißt, das Gesetz verlangt keine Form (beweisen müssen Sie trotzdem). ‚Unterschrift‘ heißt: mit Ihrem Namen unterschrieben; eine gewöhnliche E-Mail ist keine. ‚Text, etwa E-Mail‘ reicht ohne Unterschrift. Eine qualifizierte elektronische Signatur (eine besonders gesicherte elektronische Unterschrift) gilt im Allgemeinen wie die Unterschrift, beim Testament nie, und wo das Gesetz Notar oder Anwalt verlangt, ersetzt sie diese nicht ([§ 4 SVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40184733/NOR40184733.html)). Verträge können immer mehr vereinbaren.

## Kaufen, Leihen, Bürgen

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Sache kaufen (Kaufhaus, Flohmarkt) | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Online bestellen | Zahlungspflicht ausdrücklich bestätigen (Knopf) | Nicht gebunden | [§ 8 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279254/NOR40279254.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Dienstleistung am Telefon (Anruf der Firma) | Firma bestätigt das Angebot, Sie nehmen an (beides als Text, etwa E-Mail) | Nicht gebunden | [§ 9 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192492/NOR40192492.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Von Online- oder Telefonkauf zurücktreten | Mündlich reicht, innerhalb der Rücktrittsfrist | Keine Form vorgeschrieben | [§ 13 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162339/NOR40162339.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Von einem Haustürgeschäft zurücktreten | Mündlich reicht, innerhalb der Rücktrittsfrist | Keine Form vorgeschrieben | [§ 3 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204682/NOR40204682.html) · [Modell](AustrianLawLean/KSchG/Ruecktritt.lean) |
| Etwas schenken, das erst später übergeben wird | Notariatsakt | Gilt, wenn die Sache übergeben wird | [§ 943 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018669/NOR12018669.html), [§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html) · [Modell](AustrianLawLean/ABGB/Schenkung.lean) |
| Geld ohne Zinsen verleihen, Geld kommt später | Unterschrift | Gilt, wenn die Sache übergeben wird | [§ 984 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40117754/NOR40117754.html) · [Modell](AustrianLawLean/ABGB/Darlehen.lean) |
| Bürgen | Unterschrift | Unwirksam, gezahltes Geld bleibt weg | [§ 1346 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019091/NOR12019091.html), [§ 1432](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019178/NOR12019178.html) · [Modell](AustrianLawLean/ABGB/BuergschaftVertrag.lean) |
| Kreditvertrag als Verbraucher | Text, etwa E-Mail | Gilt trotzdem | [§ 20 VKrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278366/NOR40278366.html) · [Modell](AustrianLawLean/VKrG/Vertragsform.lean) |

* **Online und am Telefon:** Die Regeln des FAGG gelten für Verträge zwischen Unternehmen und Verbrauchern, mit Ausnahmen. Ohne den Knopf, mit dem Sie die Zahlungspflicht ausdrücklich bestätigen, sind Sie an die Bestellung nicht gebunden. Schließen Sie nur per E-Mail ab, gilt die Knopf-Regel nicht ([§ 8 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279254/NOR40279254.html)). Verträge aus einem Werbeanruf zu Gewinnzusagen oder zu Wetten und Lotterien sind nichtig, da hilft auch keine E-Mail ([§ 5b KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162134/NOR40162134.html), [Modell](AustrianLawLean/KSchG/Gewinnzusagen.lean)).
* **Rücktritt:** Formlos heißt nicht fristlos. Die Frist ist meist 14 Tage; beweisen Sie, wann Sie zurückgetreten sind.
* **Schenkung:** Ehegatten brauchen auch für Kauf, Tausch, Rente und Darlehen untereinander einen Notariatsakt ([§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html), [Modell](AustrianLawLean/NotariatsaktsG/Pflicht.lean)). Bei blinden Menschen gelten eigene Regeln.
* **Bürgen:** Nur die Erklärung der bürgenden Person braucht die Unterschrift. Eine gewöhnliche E-Mail reicht nicht (OGH RS0126251). Eine qualifizierte elektronische Signatur ersetzt die Unterschrift, bei privaten Bürgschaften aber nur, wenn ein Notar oder Anwalt bestätigt, dass er über die Folgen aufgeklärt hat ([§ 4 SVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40184733/NOR40184733.html), [Modell](AustrianLawLean/SVG/Schriftform.lean)). Zahlen Sie trotz fehlender Unterschrift, bekommen Sie das Geld nicht zurück ([§ 1432 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019178/NOR12019178.html)).
* **Kredit:** Die Bank muss den Vertrag auf Papier oder einem anderen dauerhaften Datenträger erstellen. Das ist eine Pflicht; die Wirksamkeit bleibt davon unberührt.

## Wohnen und Grundstück

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Unbefristet mieten | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Mietvertrag befristen (wenn das Mietrechtsgesetz, kurz MRG, gilt) | Unterschrift beider Seiten | Gilt unbefristet | [§ 29 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273695/NOR40273695.html) · [Modell](AustrianLawLean/MRG/Mietvertrag.lean) |
| Wohnung als Mieterin oder Mieter kündigen (MRG) | Unterschrift; gewöhnliche E-Mail genügt nicht | Unwirksam | [§ 33 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105103/NOR40105103.html) · [Modell](AustrianLawLean/MRG/Kuendigung.lean) |
| Mietvertrag als Vermieterin oder Vermieter kündigen (MRG) | Gerichtlich | Unwirksam | [§ 33 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105103/NOR40105103.html) · [Modell](AustrianLawLean/MRG/Kuendigung.lean) |
| Wohnung oder Grundstück kaufen (Vertrag) | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Ins Grundbuch eingetragen werden | Beglaubigte Unterschrift | Keine Eintragung | [§ 31 GBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204928/NOR40204928.html) · [Modell](AustrianLawLean/GBG/Eintragung.lean) |
| Bauträgervertrag | Unterschrift | Nur der Erwerber kann es geltend machen, bis zum Ende der Sicherungspflicht | [§ 3 BTVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039317/NOR12039317.html) · [Modell](AustrianLawLean/BTVG/Vertrag.lean) |
| Makler allein beauftragen (Verbraucher) | Unterschrift | Unwirksam | [§ 31 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039285/NOR12039285.html) · [Modell](AustrianLawLean/KSchG/Immobiliengeschaefte.lean) |
| Wohnungseigentum vereinbaren | Unterschrift | Kein Wohnungseigentum | [§ 3 WEG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138439/NOR40138439.html) · [Modell](AustrianLawLean/WEG/Begruendung.lean) |

* **Befristung:** Beide Seiten müssen unterschreiben (OGH RS0112243). Eine gewöhnliche E-Mail ist keine Unterschrift. Eine Befristung einer Wohnung unter fünf Jahren (Vermieter ist Unternehmer) oder drei Jahren (sonst) ist unwirksam, für Verträge ab 2026 ([Modell](AustrianLawLean/MRG/Mietvertrag.lean), [§ 29 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273695/NOR40273695.html)).
* **Wann gilt das Mietrechtsgesetz?** §§ 29 bis 36 gelten auch, wo das MRG sonst nur teilweise gilt, etwa in vielen Neubauten. In Häusern mit höchstens zwei Wohnungen oder Geschäftsräumen gilt es nicht ([§ 1 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105099/NOR40105099.html), [Modell](AustrianLawLean/MRG/Anwendungsbereich.lean)); dafür sagt diese Seite nichts.
* **Kündigung durch Mieter:** Ein unterschriebener Brief genügt. Eine gewöhnliche E-Mail genügt nicht; eine qualifiziert signierte E-Mail, ein unterschriebenes Fax oder ein unterschriebener, eingescannter Brief per E-Mail genügen (OGH 8 Ob 74/24a).
* **Grundbuch:** Der Kauf bindet schon mündlich. Eigentum entsteht erst mit der Eintragung, und dafür braucht es eine beglaubigte Unterschrift oder eine öffentliche Urkunde.
* **Makler:** Auch ‚ausdrücklich‘ muss die Vereinbarung sein. Dasselbe gilt für den Ersatz von Aufwendungen für zusätzliche Aufträge und für Vereinbarungen, wenn die Vermittlung nicht gelingt.

## Familie, Erbe, Vorsorge

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Testament selbst schreiben | Ganz eigenhändig; ab 18 | Ungültig | [§ 578 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172855/NOR40172855.html), [§ 569](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279765/NOR40279765.html), [§ 601](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172866/NOR40172866.html) · [Modell](AustrianLawLean/ABGB/TestamentForm.lean) |
| Testament tippen oder schreiben lassen | Unterschrift und eigener Zusatz; drei Zeugen mit Zeugenzusatz (ab 18) | Ungültig | [§ 579 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172856/NOR40172856.html), [§ 569](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279765/NOR40279765.html) · [Modell](AustrianLawLean/ABGB/TestamentForm.lean) |
| Erbvertrag (Ehegatten) | Notariatsakt | Ungültig | [§ 1249 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173053/NOR40173053.html) · [Modell](AustrianLawLean/ABGB/Erbvertrag.lean) |
| Auf Erbe oder Pflichtteil verzichten | Notariatsakt | Ungültig | [§ 551 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172833/NOR40172833.html) · [Modell](AustrianLawLean/ABGB/Erbverzicht.lean) |
| Ehepakt | Notariatsakt | Ungültig | [§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html) · [Modell](AustrianLawLean/NotariatsaktsG/Pflicht.lean) |
| Heiraten, eingetragene Partnerschaft | Persönlich vor der Behörde | Ungültig | [§ 17 EheG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12024727/NOR12024727.html), [§ 6 EPG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112707/NOR40112707.html) · [Modell](AustrianLawLean/EheG/Eheschliessungsform.lean) |
| Einvernehmlich scheiden | Unterschrift | Keine einvernehmliche Scheidung | [§ 55a EheG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40146894/NOR40146894.html) · [Modell](AustrianLawLean/EheG/Scheidung.lean) |
| Vorsorgevollmacht | Vor Notar, Anwalt oder Verein | Ungültig | [§ 262 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193068/NOR40193068.html) · [Modell](AustrianLawLean/ABGB/Erwachsenenschutz.lean) |
| Verbindliche Patientenverfügung | Vor Notar, Anwalt, Verein oder Patientenvertretung; gilt höchstens 8 Jahre | Nur beachtlich | [§ 6 PatVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40211861/NOR40211861.html), [§ 7](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40211862/NOR40211862.html) · [Modell](AustrianLawLean/PatVG/Patientenverfuegung.lean) |
| Vaterschaft anerkennen | Persönlich, in inländischer öffentlicher oder beglaubigter Urkunde | Ungültig | [§ 145 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258356/NOR40258356.html) · [Modell](AustrianLawLean/ABGB/VaterschaftAnerkenntnis.lean) |

**Testament, das Sie nicht selbst mit der Hand schreiben:** Es braucht alles davon:
1. drei Zeugen, die gleichzeitig da sind,
2. Ihre eigene Unterschrift vor ihnen,
3. Ihren eigenhändigen Zusatz, dass die Urkunde Ihren letzten Willen enthält,
4. die Unterschriften der Zeugen mit eigenhändigem Zusatz ‚als Zeuge‘ auf der Urkunde; wer die Zeugen sind, muss aus der Urkunde hervorgehen.

* **Alter:** Von 14 bis 17 geht es nur mündlich vor einem Notar (im echten Notfall anders). Unter 14 gar nicht. Siehe [Altersgrenzen](altersgrenzen.html).
* **Sie können nicht schreiben oder lesen:** Statt Unterschrift und Zusatz setzen Sie ein Handzeichen und erklären, dass es Ihr letzter Wille ist. Wer nicht lesen kann, muss sich die Urkunde von einem Zeugen vor den beiden anderen vorlesen lassen, die den Inhalt eingesehen haben ([§ 580 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172857/NOR40172857.html)).
* **Lose Blätter:** Unterschreiben Sie nicht auf einem losen Blatt, das weder räumlich noch inhaltlich mit dem Text zusammenhängt; das Testament ist dann ungültig (OGH RS0132929).
* **Zeugen:** Sie müssen volljährig sein und die Sprache verstehen. Nicht in Frage kommt, wer wegen einer Beeinträchtigung nicht bezeugen kann, wer bedacht ist, und dessen Angehörige, gesetzliche Vertreter, Organe, Gesellschafter, Machthaber oder Dienstnehmer, etwa Personal eines bedachten Heims ([§ 587](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172861/NOR40172861.html), [§ 588 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204926/NOR40204926.html)).
* **Heirat:** Vor dem Standesamt, persönlich und gleichzeitig. Bei der Ehe führt ein Fehler je nach Art zu keiner Ehe oder zur Nichtigkeit; manches heilt nach fünf Jahren gemeinsamen Lebens.
* **Scheidung:** Die Vereinbarung über die Folgen legen Sie dem Gericht schriftlich vor oder schließen sie vor Gericht.
* **Erbvertrag:** Geht nur zwischen Ehegatten, eingetragenen Partnern oder Verlobten; er braucht auch die Formen des schriftlichen Testaments.
* **Verzicht:** Statt des Notariatsakts reicht ein gerichtliches Protokoll. Den Verzicht aufheben kann man schriftlich.
* **Patientenverfügung:** Sie braucht auch ärztliche Aufklärung und die Belehrung vor der Stelle. Ohne Erneuerung endet die Verbindlichkeit nach acht Jahren (oder einer kürzeren Frist, die Sie bestimmen). Fehlt etwas, ist die Verfügung nicht verbindlich, aber bei der Ermittlung Ihres Willens zu beachten.

### Hat mein Testament die nötige Form?

<!-- SVG:testament-form|Entscheidungsbaum: Hat mein Testament die nötige Form? Zuerst das Alter, dann selbst geschrieben, dann Notar oder Gericht, dann drei Zeugen mit Zusatz. -->

Der Baum prüft nur die Form ([Modell](AustrianLawLean/Formvorschriften/DiagrammTestament.lean)). Er setzt voraus, dass Sie schreiben und lesen können und die Zeugen geeignet sind; den Inhalt prüft er nicht. Dazu:

* **Lose Blätter:** Alles gehört auf dieselbe Urkunde oder sichtbar zusammenhängende Blätter.
* **Sie können nicht schreiben oder lesen:** Dann gelten die Regeln oben (Handzeichen, Vorlesen).

## Arbeit und Lehre

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Arbeitsvertrag schließen | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Dienstzettel bekommen | Papier; elektronisch nur, wenn Sie das wählen | Gilt trotzdem | [§ 2 AVRAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260833/NOR40260833.html) · [Modell](AustrianLawLean/AVRAG/Dienstzettel.lean) |
| Arbeitsverhältnis einvernehmlich lösen (schwanger, nach der Geburt oder in Karenz) | Unterschrift; unter 18 auch Bescheinigung über die Belehrung | Unwirksam | [§ 10 MSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40178133/NOR40178133.html), [§ 15](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40255811/NOR40255811.html), [§ 7 VKG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40052586/NOR40052586.html) · [Modell](AustrianLawLean/MSchG/Aufloesung.lean) |
| Lehrvertrag schließen | Unterschrift | Gilt trotzdem | [§ 12 BAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221623/NOR40221623.html) · [Modell](AustrianLawLean/BAG/Lehrvertrag.lean) |
| Lehre auflösen | Unterschrift; einvernehmlich nach der Probezeit auch Bestätigung (Gericht oder AK) | Unwirksam | [§ 15 BAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221636/NOR40221636.html) · [Modell](AustrianLawLean/BAG/Aufloesung.lean) |

* **Kündigung im Arbeitsverhältnis:** Das Angestelltengesetz nennt in [§ 20](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40198599/NOR40198599.html) keine Form; Kollektivvertrag oder Arbeitsvertrag können eine verlangen. Im öffentlichen Dienst (Vertragsbedienstete) kann der Dienstgeber nach einem Jahr nur schriftlich und mit Angabe des Grundes kündigen ([§ 32 VBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40249705/NOR40249705.html)).
* **Dienstzettel:** Er ist eine Pflicht des Arbeitgebers, keine Form des Vertrags. Ein vollständiger schriftlicher Vertrag ersetzt ihn.
* **Schutzzeit:** Gemeint ist die Schwangerschaft, die Zeit bis vier Monate nach der Geburt und die Karenz bis vier Wochen danach, für Mütter und Väter.
* **Lehre:** Minderjährige brauchen beim Abschluss und beim eigenen Auflösen die Zustimmung ihres gesetzlichen Vertreters. Fehlt beim Vertrag die Schriftform, ist er nicht nichtig; beim Auflösen ist sie Bedingung.

## Verein und Firma

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Neuen Verein anzeigen | Text, etwa E-Mail | Verfahren beginnt nicht sicher | [§ 11 VerG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40239112/NOR40239112.html), [§ 13](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40154778/NOR40154778.html) · [Modell](AustrianLawLean/VerG/Gruendung.lean) |
| GmbH gründen | Notariatsakt | Ungültig | [§ 4 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40208405/NOR40208405.html) · [Modell](AustrianLawLean/GmbHG/Gesellschaftsvertrag4.lean) |
| GmbH-Anteil übertragen | Notariatsakt | Ungültig | [§ 76 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233217/NOR40233217.html) · [Modell](AustrianLawLean/GmbHG/Geschaeftsanteile75.lean) |
| GmbH-Vertrag ändern | Notar beurkundet | Ungültig | [§ 49 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12023048/NOR12023048.html) · [Modell](AustrianLawLean/GmbHG/Vertragsaenderung49.lean) |
| Ins Firmenbuch anmelden | Beglaubigte Unterschrift | Keine Eintragung | [§ 11 UGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40248501/NOR40248501.html) · [Modell](AustrianLawLean/UGB/FirmenbuchFuehrung.lean) |

* **Verein:** Gründen heißt, Statuten zu vereinbaren. Zeigen Sie den Verein schriftlich an; sonst beginnt das Verfahren nicht sicher. Sagt die Behörde binnen vier Wochen ab der Anzeige nichts (bei Verlängerung binnen längstens sechs), dürfen Sie tätig werden ([§ 13 VerG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40154778/NOR40154778.html)).
* **GmbH:** Eine Person kann allein auch ohne Notariatsakt elektronisch vereinfacht gründen, wenn sie einzige Gesellschafterin und Geschäftsführerin ist, ein Kreditinstitut mitwirkt und die weiteren Bedingungen erfüllt sind ([§ 9a GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258369/NOR40258369.html), [Modell](AustrianLawLean/GmbHG/Anmeldung9.lean)). Bei der FlexKapG genügt für die Übertragung eines Anteils statt des Notariatsakts auch eine Urkunde von Notar oder Rechtsanwalt ([§ 12 FlexKapGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258607/NOR40258607.html), [Modell](AustrianLawLean/FlexKapGG/Anteile.lean)).
* **Firmenbuch:** Ohne beglaubigte Unterschrift geht es für unternehmerisch tätige natürliche Personen, wenn sie selbst mit E-ID und dem Justiz-Formular anmelden.

## Behörde und Gericht

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Antrag bei einer Behörde | Mündlich, wenn keine Frist daran hängt (nicht beim Finanzamt) | Keine Form vorgeschrieben | [§ 13 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280794/NOR40280794.html) · [Modell](AustrianLawLean/AVG/Anbringen.lean) |
| Einspruch gegen eine Strafverfügung | Mündlich oder schriftlich, binnen zwei Wochen ab Zustellung | Keine Form vorgeschrieben | [§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Beschwerde gegen einen Bescheid | Schriftlich; E-Mail nur, wenn die Behörde sie zulässt (beim Finanzamt nie) | Unwirksam | [§ 13 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280794/NOR40280794.html) · [Modell](AustrianLawLean/AVG/Anbringen.lean) |
| Eingabe an das Finanzamt | FinanzOnline, oder unterschrieben per Post oder persönlich (ab 2027) | Zählt nicht | [§ 85 BAO (ab 2027)](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274628/NOR40274628.html), [§ 86a](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274630/NOR40274630.html), [§ 2 Telekopie-Verordnung](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40036302/NOR40036302.html) · [Modell](AustrianLawLean/BAO/Anbringenweg.lean) |
| Schriftsatz an das Zivilgericht | Post, Einlaufstelle oder ERV | Ob es zählt, ist offen | [§ 74 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020207/NOR12020207.html) · [Modell](AustrianLawLean/ZPO/SchriftsatzInhalt.lean) |
| Klage beim Bezirks- oder Arbeitsgericht | Ohne Anwalt auch mündlich zu Protokoll (Bezirks- oder Arbeitsgericht) | Berufung und Rekurs: nur schriftlich | [§ 434 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030263/NOR40030263.html), [§ 39 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124905/NOR40124905.html), [§ 465](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124568/NOR40124568.html) · [Modell](AustrianLawLean/Formvorschriften/Protokollanbringen.lean) |

* **Behörde:** Sagt das Verwaltungsrecht nichts anderes, reicht auch das Wort am Schalter oder am Telefon. Beschwerden und Eingaben, an die eine Frist geknüpft ist, müssen schriftlich sein (Ausnahme: Einspruch gegen die Strafverfügung). E-Mail geht nur, wenn die Behörde keine eigene Übermittlung vorschreibt.
* **Finanzamt:** Eine E-Mail zählt nicht als Eingabe (VwGH Ra 2015/15/0007). Bis 31. 12. 2026 geht auch ein Fax, aber nicht für Erklärungen und Rückzahlungsanträge; ob Fax ab 2027 noch zählt, ist offen. Mündlich nimmt das Finanzamt nur in Ausnahmen an.
* **Gericht:** Wir haben nur die Wege bei Zivilgerichten geprüft. Ob eine E-Mail oder ein Fax zählen kann, ist offen; nehmen Sie einen der genannten Wege. Zu Protokoll geht es nur ohne Anwalt, und nicht für Berufung und Rekurs. Bei einem Streitwert über 5 000 Euro brauchen Sie vor dem Bezirksgericht meist einen Anwalt, vor dem Arbeitsgericht in erster Instanz nicht ([§ 27 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40106053/NOR40106053.html), [Modell](AustrianLawLean/ZPO/Anwaltspflicht27.lean); § 39 Abs 3 ASGG).

## Fragen dazu

[Bürgen per E-Mail, mündlich geschenktes Auto, Lehrvertrag und Befristung mit Handschlag](AustrianLawLean/Fragen/Formvorschriften.lean)

Wie die Tabelle aus den Modellen berechnet wird: [Übersicht](AustrianLawLean/Formvorschriften/Uebersicht.lean).
