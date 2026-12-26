# Mündlich, schriftlich, beim Notar: Formvorschriften

Manches gilt per Handschlag, anderes braucht Ihre Unterschrift oder den Notar. Hier steht für häufige Geschäfte, welche Form das Gesetz
verlangt und was ohne sie passiert.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 26. Dezember 2026. Verbindlich ist nur der kundgemachte Text.
</div>

**So lesen Sie die Spalten:** ‚Mündlich reicht‘ heißt, das Gesetz verlangt keine Form (Beweisen müssen Sie trotzdem). ‚Unterschrift‘ heißt: mit Ihrem Namen unterschrieben; eine gewöhnliche E-Mail ist keine. ‚Text, etwa E-Mail‘ reicht ohne Unterschrift. Verträge können immer mehr vereinbaren.

## Kaufen, Leihen, Bürgen

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Sache kaufen (Kaufhaus, Flohmarkt) | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Online bestellen | Zahlungspflicht ausdrücklich bestätigen (Knopf) | Nicht gebunden | [§ 8 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279254/NOR40279254.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Dienstleistung am Telefon (Anruf der Firma) | Text, etwa E-Mail | Nicht gebunden | [§ 9 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192492/NOR40192492.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Rücktritt von Online- oder Telefonkauf | Mündlich reicht | Keine Form vorgeschrieben | [§ 13 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162339/NOR40162339.html) · [Modell](AustrianLawLean/FAGG/Formgebote.lean) |
| Etwas schenken, das erst später übergeben wird | Notariatsakt | Gilt, wenn die Sache übergeben wird | [§ 943 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018669/NOR12018669.html), [§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html) · [Modell](AustrianLawLean/ABGB/Schenkung.lean) |
| Geld ohne Zinsen verleihen, Geld kommt später | Unterschrift | Gilt, wenn die Sache übergeben wird | [§ 984 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40117754/NOR40117754.html) · [Modell](AustrianLawLean/ABGB/Darlehen.lean) |
| Bürgen | Unterschrift | Unwirksam, gezahltes Geld bleibt weg | [§ 1346 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019091/NOR12019091.html), [§ 1432](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019178/NOR12019178.html) · [Modell](AustrianLawLean/ABGB/BuergschaftVertrag.lean) |
| Kreditvertrag als Verbraucher | Text, etwa E-Mail | Gilt trotzdem | [§ 20 VKrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278366/NOR40278366.html) · [Modell](AustrianLawLean/VKrG/Vertragsform.lean) |

* **Online und am Telefon:** Die Regeln des FAGG gelten für Verträge zwischen Unternehmen und Verbrauchern, mit Ausnahmen. Beim Online-Knopf heißt ‚gebunden‘ nur: Ohne die Bestätigung sind Sie es nicht. Schließen Sie nur per E-Mail ab, gilt die Knopf-Regel nicht ([§ 8 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279254/NOR40279254.html)).
* **Schenkung:** Ehegatten brauchen auch für Kauf, Tausch, Rente und Darlehen untereinander einen Notariatsakt ([§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html), [Modell](AustrianLawLean/NotariatsaktsG/Pflicht.lean)). Bei blinden Menschen gelten eigene Regeln.
* **Bürgen:** Nur die Erklärung der bürgenden Person braucht die Unterschrift. Eine gewöhnliche E-Mail reicht nicht (OGH RS0126251). Eine qualifizierte elektronische Signatur ersetzt die Unterschrift, bei privaten Bürgschaften aber nur, wenn ein Notar oder Anwalt bestätigt, dass er über die Folgen aufgeklärt hat ([§ 4 SVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40184733/NOR40184733.html), [Modell](AustrianLawLean/SVG/Schriftform.lean)). Zahlen Sie trotz fehlender Unterschrift, bekommen Sie das Geld nicht zurück ([§ 1432 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019178/NOR12019178.html)).
* **Kredit:** Die Bank muss den Vertrag auf Papier oder einem anderen dauerhaften Datenträger erstellen. Das ist eine Pflicht; die Wirksamkeit bleibt davon unberührt.

## Wohnen und Grundstück

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Unbefristet mieten | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Mietvertrag befristen (wenn das MRG gilt) | Unterschrift | Gilt unbefristet | [§ 29 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273695/NOR40273695.html) · [Modell](AustrianLawLean/MRG/Mietvertrag.lean) |
| Wohnung als Mieterin oder Mieter kündigen (MRG) | Unterschrift | Unwirksam | [§ 33 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105103/NOR40105103.html) · [Modell](AustrianLawLean/MRG/Kuendigung.lean) |
| Mietvertrag als Vermieterin oder Vermieter kündigen (MRG) | Gerichtlich | Unwirksam | [§ 33 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105103/NOR40105103.html) · [Modell](AustrianLawLean/MRG/Kuendigung.lean) |
| Wohnung oder Grundstück kaufen (Vertrag) | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Ins Grundbuch eingetragen werden | Beglaubigte Unterschrift | Keine Eintragung | [§ 31 GBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204928/NOR40204928.html) · [Modell](AustrianLawLean/GBG/Eintragung.lean) |
| Bauträgervertrag | Unterschrift | Nur der Erwerber kann es geltend machen | [§ 3 BTVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039317/NOR12039317.html) · [Modell](AustrianLawLean/BTVG/Vertrag.lean) |
| Makler allein beauftragen (Verbraucher) | Unterschrift | Unwirksam | [§ 31 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039285/NOR12039285.html) · [Modell](AustrianLawLean/KSchG/Immobiliengeschaefte.lean) |
| Wohnungseigentum vereinbaren | Unterschrift | Kein Wohnungseigentum | [§ 3 WEG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138439/NOR40138439.html) · [Modell](AustrianLawLean/WEG/Begruendung.lean) |

* **Befristung:** Beide Seiten müssen unterschreiben (OGH RS0112243). Eine gewöhnliche E-Mail ist keine Unterschrift.
* **Kündigung durch Mieter:** Schriftlich heißt nach unserem Modell mit Unterschrift. Ob eine E-Mail bei der Kündigung reicht, ist nicht entschieden; verlassen Sie sich nicht darauf.
* **Grundbuch:** Der Kauf bindet schon mündlich. Eigentum entsteht erst mit der Eintragung, und dafür braucht es eine beglaubigte Unterschrift oder eine öffentliche Urkunde; eine behördliche Genehmigung kann die Beglaubigung ersetzen.
* **Makler:** Auch ‚ausdrücklich‘ muss die Vereinbarung sein. Dasselbe gilt für Aufwandersatz ohne Erfolg und für Vereinbarungen, wenn die Vermittlung nicht gelingt.

## Familie, Erbe, Vorsorge

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Testament selbst schreiben | Ganz eigenhändig | Ungültig | [§ 578 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172855/NOR40172855.html), [§ 601](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172866/NOR40172866.html) · [Modell](AustrianLawLean/ABGB/TestamentForm.lean) |
| Testament tippen oder schreiben lassen | Unterschrift und drei Zeugen | Ungültig | [§ 579 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172856/NOR40172856.html) · [Modell](AustrianLawLean/ABGB/TestamentForm.lean) |
| Erbvertrag (Ehegatten) | Notariatsakt | Ungültig | [§ 1249 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173053/NOR40173053.html) · [Modell](AustrianLawLean/ABGB/Erbvertrag.lean) |
| Auf Erbe oder Pflichtteil verzichten | Notariatsakt | Ungültig | [§ 551 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40172833/NOR40172833.html) · [Modell](AustrianLawLean/ABGB/Erbverzicht.lean) |
| Ehepakt | Notariatsakt | Ungültig | [§ 1 NotAktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108891/NOR40108891.html) · [Modell](AustrianLawLean/NotariatsaktsG/Pflicht.lean) |
| Heiraten, eingetragene Partnerschaft | Persönlich vor der Behörde | Ungültig | [§ 17 EheG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12024727/NOR12024727.html), [§ 6 EPG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112707/NOR40112707.html) · [Modell](AustrianLawLean/EheG/Eheschliessungsform.lean) |
| Vorsorgevollmacht | Vor Notar, Anwalt oder Verein | Ungültig | [§ 262 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193068/NOR40193068.html) · [Modell](AustrianLawLean/ABGB/Erwachsenenschutz.lean) |
| Verbindliche Patientenverfügung | Vor Notar, Anwalt oder Verein | Nur beachtlich | [§ 6 PatVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40211861/NOR40211861.html) · [Modell](AustrianLawLean/PatVG/Patientenverfuegung.lean) |
| Vaterschaft anerkennen | Öffentliche oder beglaubigte Urkunde | Ungültig | [§ 145 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258356/NOR40258356.html) · [Modell](AustrianLawLean/ABGB/VaterschaftAnerkenntnis.lean) |

**Testament, das Sie nicht selbst mit der Hand schreiben:** Es braucht alles davon:
1. drei Zeugen, die gleichzeitig da sind,
2. Ihre eigene Unterschrift vor ihnen,
3. Ihren eigenhändigen Zusatz, dass die Urkunde Ihren letzten Willen enthält,
4. die Unterschriften der Zeugen mit eigenhändigem Zeugenzusatz auf der Urkunde; wer die Zeugen sind, muss aus der Urkunde hervorgehen.

Die Zeugen müssen volljährig sein, die Sprache verstehen und dürfen weder selbst bedacht noch einer bedachten Person nahestehend sein. Wer minderjährig testiert, braucht den Notar oder das Gericht, siehe [Altersgrenzen](altersgrenzen.html).

* **Heirat:** Vor dem Standesamt, persönlich und gleichzeitig. Bei der Ehe führt ein Fehler je nach Art zu keiner Ehe oder zur Nichtigkeit; manches heilt nach fünf Jahren gemeinsamen Lebens.
* **Erbvertrag:** Geht nur zwischen Ehegatten, eingetragenen Partnern oder Verlobten; er braucht auch die Formen des schriftlichen Testaments.
* **Verzicht:** Statt des Notariatsakts reicht ein gerichtliches Protokoll. Den Verzicht aufheben kann man schriftlich.
* **Patientenverfügung:** Sie braucht auch ärztliche Aufklärung und die Belehrung vor der Stelle. Die Stelle kann auch die Patientenvertretung sein. Fehlt etwas, ist die Verfügung nicht verbindlich, aber bei der Ermittlung Ihres Willens zu beachten.

### Hat mein Testament die nötige Form?

<!-- SVG:testament-form|Entscheidungsbaum: Hat mein Testament die nötige Form? Ganz selbst handgeschrieben und unterschrieben, oder beim Notar oder Gericht, oder mit drei Zeugen. -->

Der Baum prüft nur die Form ([Modell](AustrianLawLean/Formvorschriften/DiagrammTestament.lean)). Alter und Inhalt prüft er nicht.

## Arbeit und Lehre

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Arbeitsvertrag schließen | Mündlich reicht | Keine Form vorgeschrieben | [§ 883 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018607/NOR12018607.html) · [Modell](AustrianLawLean/ABGB/Vertragsform.lean) |
| Dienstzettel bekommen | Text, etwa E-Mail | Gilt trotzdem | [§ 2 AVRAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260833/NOR40260833.html) · [Modell](AustrianLawLean/AVRAG/Dienstzettel.lean) |
| Einvernehmlich lösen (schwanger oder bis 4 Monate nach der Geburt) | Unterschrift | Unwirksam | [§ 10 MSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40178133/NOR40178133.html) · [Modell](AustrianLawLean/MSchG/Aufloesung.lean) |
| Lehrvertrag schließen | Unterschrift | Gilt trotzdem | [§ 12 BAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221623/NOR40221623.html) · [Modell](AustrianLawLean/BAG/Lehrvertrag.lean) |
| Lehre auflösen | Unterschrift | Unwirksam | [§ 15 BAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221636/NOR40221636.html) · [Modell](AustrianLawLean/BAG/Aufloesung.lean) |

* **Kündigung im Arbeitsverhältnis:** Das Angestelltengesetz nennt in [§ 20](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40198599/NOR40198599.html) keine Form. Kollektivvertrag oder Arbeitsvertrag können eine verlangen.
* **Dienstzettel:** Er ist eine Pflicht des Arbeitgebers, keine Form des Vertrags. Er kommt auf Papier, oder elektronisch, wenn Sie das wählen. Ein vollständiger schriftlicher Vertrag ersetzt ihn.
* **Schutzzeit:** Bei Minderjährigen braucht die einvernehmliche Lösung zusätzlich eine Bescheinigung über die Belehrung.
* **Lehre:** Minderjährige brauchen beim Abschluss die Zustimmung ihres gesetzlichen Vertreters. Fehlt beim Vertrag die Schriftform, ist er nicht nichtig; beim Auflösen ist sie Bedingung.

## Verein und Firma

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Neuen Verein anzeigen | Text, etwa E-Mail | Ob die Frist läuft, ist offen | [§ 11 VerG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40239112/NOR40239112.html) · [Modell](AustrianLawLean/VerG/Gruendung.lean) |
| GmbH gründen | Notariatsakt | Ungültig | [§ 4 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40208405/NOR40208405.html) · [Modell](AustrianLawLean/GmbHG/Gesellschaftsvertrag4.lean) |
| GmbH-Anteil übertragen | Notariatsakt | Ungültig | [§ 76 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233217/NOR40233217.html) · [Modell](AustrianLawLean/GmbHG/Geschaeftsanteile75.lean) |
| GmbH-Vertrag ändern | Notar beurkundet | Ungültig | [§ 49 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12023048/NOR12023048.html) · [Modell](AustrianLawLean/GmbHG/Vertragsaenderung49.lean) |
| Ins Firmenbuch anmelden | Beglaubigte Unterschrift | Keine Eintragung | [§ 11 UGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40248501/NOR40248501.html) · [Modell](AustrianLawLean/UGB/FirmenbuchFuehrung.lean) |

* **Verein:** Gründen heißt, Statuten zu vereinbaren; die Anzeige an die Vereinsbehörde muss schriftlich sein.
* **GmbH:** Eine Person kann allein auch ohne Notariatsakt elektronisch vereinfacht gründen, wenn sie einzige Gesellschafterin und Geschäftsführerin ist, ein Kreditinstitut mitwirkt und die weiteren Bedingungen erfüllt sind ([§ 9a GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258369/NOR40258369.html), [Modell](AustrianLawLean/GmbHG/Anmeldung9.lean)).
* **Firmenbuch:** Ohne beglaubigte Unterschrift geht es für unternehmerisch tätige natürliche Personen, wenn sie selbst mit E-ID und dem Justiz-Formular anmelden.

## Behörde und Gericht

| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |
|---|---|---|---|
| Antrag bei einer Behörde | Mündlich reicht | Keine Form vorgeschrieben | [§ 13 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280794/NOR40280794.html) · [Modell](AustrianLawLean/AVG/Anbringen.lean) |
| Berufung oder Beschwerde in der Verwaltung | Text, etwa E-Mail | Unwirksam | [§ 13 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280794/NOR40280794.html) · [Modell](AustrianLawLean/AVG/Anbringen.lean) |
| Eingabe an das Finanzamt | Post, persönlich, FinanzOnline oder Fax | Zählt nicht | [§ 85 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40104644/NOR40104644.html), [§ 86a](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254846/NOR40254846.html) · [Modell](AustrianLawLean/BAO/Anbringenweg.lean) |
| Schriftsatz an das Zivilgericht | Post, Einlaufstelle oder ERV | Ob es zählt, ist offen | [§ 74 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020207/NOR12020207.html) · [Modell](AustrianLawLean/ZPO/SchriftsatzInhalt.lean) |

* **Behörde:** Sagt das Verwaltungsrecht nichts anderes, reicht auch das Wort am Schalter oder am Telefon. Berufungen und Eingaben, an die eine Frist geknüpft ist, müssen schriftlich sein. E-Mail geht nur, wenn die Behörde keine eigene Übermittlung vorschreibt.
* **Finanzamt:** Eine E-Mail zählt nicht als Eingabe (VwGH Ra 2015/15/0007).
* **Gericht:** Wir haben nur die Wege bei Zivilgerichten geprüft. Ob eine E-Mail zählen kann, ist offen; nehmen Sie einen der genannten Wege.

## Fragen dazu

[Bürgen per E-Mail, mündlich geschenktes Auto, Lehrvertrag und Befristung mit Handschlag](AustrianLawLean/Fragen/Formvorschriften.lean)

Wie die Tabelle aus den Modellen berechnet wird: [Übersicht](AustrianLawLean/Formvorschriften/Uebersicht.lean).
