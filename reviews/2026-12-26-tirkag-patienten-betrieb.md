# Review: Tir KAG, Aufnahme, Gebühren, Betrieb (`TirKAG/{Patient,Betrieb,Gebuehren}.lean`, `Fragen/KrankenanstaltenTirol.lean`)

Unabhängige Gegenprüfung: eigene Antworten aus dem Gesetzestext, danach Vergleich mit dem Modell. Keine Rechtsauskunft.

**Ergebnis:** Die geprüften Grenztage (§ 15, § 5 Abs 4, § 38 Abs 5, § 43 Abs 2 bis 4, § 59 lit f, § 64), die Beträge (§ 6a, § 41 Abs 6 und 7)
und die Fassungsdaten stimmen. Keine verdrehte Ungleichung. Offen sind die folgenden Punkte.

## Sachliche Widersprüche (Klasse 2)

1. **`Betrieb.errichtungZurueckzunehmen`** gibt `.nein`, wenn weder Voraussetzung noch Mangel vorliegt. Nach § 9 Abs 4 **muss** die
   Errichtungsbewilligung einer Fondskrankenanstalt auch bei Widerspruch zum Krankenanstaltenplan oder zur Verordnung nach § 62a Abs 2
   zurückgenommen werden. Abs 4 ist als „nicht modelliert“ geführt, das deckt kein „nein“. Abhilfe: dritte Eingabe (oder `.offen` statt `.nein`).
2. **`Fragen.frage_begleitgebuehr`**, Antwort: „Nein, wenn es kein Fall ist, in dem Säugling und Mutter nur gemeinsam aufgenommen werden
   können“. Die Bedingung ist verkehrt: Im Säuglingsfall ist erst recht keine Begleitgebühr zu verrechnen (§ 40a Abs 1; `begleitgebuehr … true` = `.nein`).
   Außerdem befreit „von der Rezeptgebühr befreit“ nur, wenn die Befreiung **wegen besonderer sozialer Schutzbedürftigkeit** besteht (Abs 2 lit b).
3. **`Betrieb.genehmigungZuErteilen`** hat keinen `Vorgang` und gibt bei ungefährdeter Versorgung `.ja`. § 28 Abs 2 Satz 2 knüpft die
   Pflicht zur Genehmigung an „durch den **Verzicht**“. Für Unterbrechung und Auflassung nennt der Text keinen Maßstab: dort `.offen`.
4. **§ 61b Abs 1 (militärische Anstalten) wurde als wirkungslos eingestuft, wirkt aber:** Hauptstücke A bis C gelten sinngemäß, mit Maßgaben zu
   erster Hilfe (lit a), Anzeige von Unterbrechung und Auflassung (lit g, statt § 28) und zur Strafe (lit i). Das steht weder in „Nicht modelliert“
   noch in den Aussagen zur Anstaltsart. **Mutmaßlicher Fehler im geltenden Text** (AGENTS 8a): lit i verweist für die Verschwiegenheit nach § 14
   auf „§ 64 Abs. 2 lit. f“. Seit dem Entfall der alten lit e steht § 14 in **lit e**, lit f betrifft § 15 (Vergleich mit der Fassung bis 9. Mai 2025).
   Übergangsrecht prüfen, dann Issue und Fehlerseite.

## Fehlende Voraussetzungen und überzogene Aussagen (Klasse 3)

5. **`Betrieb.versicherungGenuegt`** („Ob ein Vertrag genügt“) gibt `some true`, ohne den in Österreich zum Geschäftsbetrieb berechtigten
   Versicherer (§ 6a Abs 1) zu prüfen. Eingabe ergänzen oder Namen und Docstring auf die Anforderungen des Abs 2 beschränken.
6. **`Gebuehren.verpflichtetAusErklaerung .patient`** = `.ja` auch dann, wenn die Person nach § 33 Abs 5 wegen Platzmangels in der Sonderklasse
   liegt (ohne Mehrkosten, ohne Verlangen). Ebenso zählt `anstaltsgebuehrTage` für sie Tage. Weder Eingabe noch Annahme.
7. **`Fragen.frage_unheilbar`:** Die Verständigung des Sozialhilfeträgers steht ohne die Ausnahme des § 35 Abs 5 (Übernahme durch Angehörige
   oder Nahestehende steht schon fest); der Satz zeigt nur den Fall `uebernahmeSteht = false`.
8. **`Gebuehren.aufnahmeBeschraenkt`** = `.nein` bei sichergestellten Gebühren. § 44 Abs 2 erlaubt trotzdem die Ablehnung, wenn der
   Versorgungsauftrag gefährdet wäre. Im Docstring von `.nein` ausdrücklich „nur Abs 1; Abs 2 bleibt“ sagen.
9. **`Gebuehren.rueckstandsausweisZulaessig`** hat keine Eingabe „Schuldner ist der Patient“ und gibt auch für Dritte `.ja`, obwohl § 43 Abs 7
   dort den ordentlichen Rechtsweg vorschreibt (`einbringungsweg` sagt das Gegenteil). `verzugszinsenZulaessig` fragt nicht, ob bezahlt ist.
10. **`Patient.begleitperson`** = `.nichtZulaessig` ohne Interesse oder Platz: § 34 Abs 3 sagt „zulässig …, wenn“, nicht „nur wenn“. Lesart benennen.
11. **Befund „Kein Hausordnungsverstoß als Entlassungsgrund“ / `hausordnung_kein_grund_tir`:** Der Satz kennt keine Hausordnung, er ist ein
    Einzelwert von `entlassung`. § 10 Abs 1 lit h lässt die Anstaltsordnung die „Bedingungen … der Entlassung“ regeln; das gehört in den Befund.

## Kleinere Unschärfen (Klasse 4)

12. `Patient.entlassung` für private Anstalten: ohne Überstellung `.keinGrundInP35` bei `beduerftigNichtMehr = .nein`, aber `.offen` bei `.ja`
    oder Unheilbarkeit, obwohl § 59 lit c in allen drei Fällen aus § 35 keinen Grund übernimmt. Docstring erklärt den Unterschied nicht.
13. `Patient.beginnAusserhalb`: Beginn **vor** dem Einlangen der Anzeige (Einlangen 2. März 2026, Beginn 1. Jänner 2026) gibt `.offen` statt `.nein`.
    `untersagt = true` gibt `.nein` auch bei Untersagung nach den sechs Wochen; diese Lesart ist nicht genannt.
14. `@key p59/lite` steht an `ambulantZuBehandeln`, das die Befugnis privater Anstalten („können … durchgeführt werden“) nicht abbildet.
15. `hausanteilGenuegt` nimmt unmögliche Eingaben an (Sozialbetrag größer als der Hausanteil, aus dem er stammt: `some true`).

## Rechtsprechung und Prüfblatt

- Wiederholt: Volltextsuche VwGH „Tiroler Krankenanstaltengesetz Sondergebühren Sonderklasse“: 1 Treffer, Ra 2018/11/0021; Wiedergabe trifft zu.
- Das RIS führt die Norm als „KAG Tir 1957 § …“. Die Normsuche dazu fehlt. Sie liefert für § 41 (VwGH) zwei Rechtssätze, die weder Modulkopf noch
  Prüfblatt nennen: VwGH 2011/08/0349 (Sozialleistungen nach Abs 6, Betriebsvereinbarung) und 2011/12/0131 (Poolgelder, Abs 5 und 7, Dienstrecht).
  Kein geprüftes Ergebnis ändert sich dadurch. § 43 (VwGH) und § 35 (LVwG): 0 Rechtssätze.
- Nachgelesene „wirkungslose“ Bestimmungen: § 61b **falsch eingestuft** (Punkt 4). § 17: als Eingabe vertretbar, doch Abs 4 (Abs 1 und 2 gelten
  nicht, wenn das Land Tirol Träger ist) sollte bei `wirtschaftsaufsicht` stehen. § 10: siehe Punkt 11.
- Nicht Teil dieser Prüfung: Die drei Module sind noch nicht in `AustrianLawLean.lean`, `stand/` und `site/` integriert.

## Erledigung

| Punkt | Ergebnis |
|---|---|
| 1 | behoben: `errichtungZurueckzunehmen` hat die Eingabe `fondsPlanwidrig` (§ 9 Abs 4) |
| 2 | behoben: Antwort von `frage_begleitgebuehr` neu |
| 3 | behoben: `genehmigungZuErteilen` mit `Vorgang`, ohne Verzicht `offen` |
| 4 | Kopf von `Betrieb.lean` nennt § 61b und den Verweis in lit i; die Fehlerseite braucht ein Issue und bleibt offen |
| 5 | behoben: Eingabe `versichererBerechtigt` |
| 6 | behoben: Eingabe `platzmangel` (§ 33 Abs 5) |
| 7 | behoben: Ausnahme im Antworttext und im Satz |
| 8 | behoben: Docstring von `aufnahmeBeschraenkt` |
| 9 | behoben: `rueckstandsausweisZulaessig` fragt den Schuldner; bei `verzugszinsenZulaessig` ist die Annahme genannt |
| 10 | behoben: ohne Interesse oder Platz `offen`, Lesart genannt |
| 11 | behoben: Befund neu, Satz umbenannt (`anstaltsbeduerftig_kein_grund_in_p35`) |
| 12 | behoben: private Anstalten ohne Überstellung einheitlich `keinGrundInP35` |
| 13 | behoben: Beginn vor der Anzeige `nein`; Lesart zur Untersagung genannt |
| 14 | behoben: Schlüssel entfernt |
| 15 | behoben: unmögliche Beträge `none` |
| Rechtsprechung | VwGH 2011/08/0349 und 2011/12/0131 im Kopf von `Gebuehren.lean` |
| § 17 Abs 4 | im Docstring von `genehmigungNoetig` |
