# Review: Oö. Sozialhilfegesetz 1998, Ersatz, Rückerstattung, Verjährung, Kostenbeitrag, Heimanspruch, Kosten Dritter

Geprüft: §§ 9, 17 Abs 5, 27, 28, 45 bis 49, 51, 52, 61 und der Geltungsbeginn von § 6 Abs 4 (`OoeSHG/Ersatz.lean`,
`Verjaehrung.lean`, `Rueckerstattung.lean`, `Leistung.lean`, Ergänzung in `Anspruch.lean`,
`Fragen/SozialhilfeOberoesterreich.lean`). Vorgehen: zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann Vergleich
mit dem Code. Keine Rechtsauskunft.

## Eigene Antworten (vor dem Lesen des Modells)

* Kind, Mutter im Pflegeheim: kein Ersatz nach § 47 (Abs 2 Z 3); vertragliche Ansprüche nach § 45 Z 3 und § 49 bleiben möglich, ein
  Vermögenszugriff nicht (§ 330a ASVG).
* Großmutter: kein Ersatz nach § 47 (Abs 2 Z 1), § 49 bleibt.
* Ehemann: ja im Rahmen des Unterhalts, aber nur bei Leistungen mit Rechtsanspruch und soweit kein Kostenbeitrag (§ 45), nicht bei
  § 47 Abs 1 Satz 2 oder Existenzgefährdung; Nachsicht nach § 52 Abs 5.
* Hilfe 2026, Forderung 2030 ohne Schreiben: verjährt (nur §§ 46 bis 48).
* Einkommen seit zwei Wochen, nicht gemeldet: Die Frist läuft gerade erst ab; zurückzuzahlen ist nur, was wegen der Verletzung (oder
  bewusster Verschweigung) zu Unrecht zukam; Nachsicht möglich.
* Umzug: Heim nach § 17 Abs 5 wird nicht eingestellt. Beratung: kein Beitrag. Heim ohne Zusicherung: kein Rechtsanspruch.
* Vater 2015, Erben: nach heutigem Modellstand offen (alte §§ 45, 46: Erben hafteten; heute nicht mehr in § 45; § 330a; Verjährung).
* § 48: geboren 15. 3. 2008: ab April 2026; geboren 1. 3. 2008: März offen, April erfasst.
* § 51: Hilfe 2026 bis 31. 12. 2029; Hilfe 2030 bis 31. 12. 2033 (Samstag, Verschiebung offen).
* § 28, Kenntnis Samstag 7. 3. 2026: 21. 3. rechtzeitig, 23. 3. offen, 24. 3. zu spät. § 61, Beginn 2. 3. 2026: bis 2. 7.
* Entscheidung 31. 12. 2017: alte Fassung; 1. 1. 2018: neue Fassung (Übergangsrecht nicht gelesen).

Die Grenztage rechnet das Modell wie oben.

## Klasse 1 (falsches Ergebnis)

1. **§ 17 Abs 5 Z 1, `Leistung.rechtsanspruchHeim`:** Gerechnet wird `oder altersbedingtUnselbststaendig besonderePflege`. Die
   Einschränkung „vorwiegend auf Grund ihrer altersbedingten Betreuungs- und Hilfebedürftigkeit“ steht vor beiden Satzteilen („nicht
   imstande ist … oder besonderer Pflege bedarf“). Im Modell gibt `altersbedingtUnselbststaendig = .nein`, `besonderePflege = .ja`,
   Zusicherung vorhanden, `some .ja`: etwa ein junger Mensch mit Pflegebedarf, der nicht vom Alter kommt, bekommt einen
   Rechtsanspruch. Das Beispiel unter `heim_ohne_zusicherung` hält genau das fest. Vorschlag: Altersbedingtheit als eigene
   Voraussetzung für beide Zweige. Wer die andere Lesart für vertretbar hält, muss sie als offen führen (`.offen`), nicht als `.ja`.

## Klasse 2 (übersehene Voraussetzung, wesentlich falsche Aussage)

2. **§ 45 fehlt in den Ersatzpflichten:** `empfaengerPflicht`, `angehoerigePflicht`, `elternersatzCent` und `gehtUeber` fragen weder
   den Rechtsanspruch noch den Kostenbeitrag ab. § 45 gilt für alle („auf die ein Rechtsanspruch besteht“); nach § 2 Abs 6 gibt es
   den nur, wo das Gesetz ihn ausdrücklich nennt. `ersatzfaehigCent` kennt die Bedingung, ist aber mit keiner der Funktionen
   verbunden. Beispiel: `angehoerigePflicht` liefert für den Ehegatten `some .ja`, auch wenn die Hilfe eine Ermessensleistung war.
   Folge in der Frage `ehegatte_oberoesterreich`: Die Antwort „Ja, wenn …“ zählt die Bedingungen scheinbar vollständig auf und lässt
   Rechtsanspruch, Kostenbeitrag und die zwingende Nachsicht bei besonderer Härte (§ 52 Abs 5) weg.

## Klasse 3 (unmarkierte Lesart, Lücke, überzogene Prosa)

3. **COVID-19-Fristenhemmung (§ 51):** § 2 Abs 1 Z 3 Verwaltungsrechtliches COVID-19-Begleitgesetz (`NOR40222503`) rechnet die
   Zeit vom 22. März bis 30. April 2020 in Verjährungsfristen nicht ein. Gilt das für § 51, verschiebt sich das Ende für Hilfe der
   Jahre 2017 bis 2019 um 40 Tage; `verjaehrt 2017 ⟨2021, 1, 15⟩ none` sagt aber `some .ja`. Ob die Bestimmung diese
   materiellrechtliche Landesfrist erfasst, habe ich nicht entschieden. Der Kopf schweigt dazu (das Prüfblatt führt den Punkt als
   offen). Mindestens nennen, besser für diese Tage `offen`.
4. **Frage `vor_2018_nicht_modelliert`:** Gefragt wird nach den Erben, der Satz prüft `empfaengerPflicht` (Empfänger) an einem
   Entscheidungstag. Er belegt die Antwort nicht. „Heute entschiedene Ersatzansprüche richten sich nach der geltenden Fassung“ ist
   durch keinen Satz gedeckt und steht unter dem Vorbehalt des nicht gelesenen Übergangsrechts.
5. **Fassung nach Entscheidungstag:** Der Kopf von `Ersatz.lean` stützt das auf Ra 2018/10/0100. Der Rechtssatz steht zu § 46 Abs 1
   Z 3, den es in der geltenden Fassung nicht mehr gibt, und die Übergangsbestimmungen der Novelle 39/2018 sind nicht gelesen. Das ist
   eine Lesart und sollte so heißen.
6. **„Zahlen nie“:** `grosseltern_enkel_nie`, `kinder_nie_fuer_heim` und der Befund sprechen allgemein. § 47 Abs 2 schließt nur den
   Ersatz „nach Abs. 1“ aus. Derselbe Personenkreis kann nach § 45 Z 3 und § 49 aus einem vertraglich festgesetzten Anspruch haften
   (`gehtUeber … .festgesetzt` gibt `.ja`). Die Frage `kind_heimkosten_oberoesterreich` sollte das in einem Halbsatz sagen.
7. **`elternersatzCent` sagt „0“, wo § 48 schweigt:** `heim = false` und Monate vor dem Stichmonat ergeben `some 0`. Für diese Fälle
   regelt § 48 nichts; § 47 Abs 1 kann greifen. Als „nach § 48 nichts“ benennen oder einen eigenen Ausgang geben. Ebenso ist offen
   und nicht als Lesart genannt, ob § 47 Abs 1 neben § 48 für Eltern volljähriger Kinder im Heim gilt
   (`angehoerigePflicht … .elternteil true` gibt `.ja`).
8. **`beitragspflichtig … .sonstige = some false`:** § 9 Abs 2 spricht nur von persönlicher Hilfe. Ein „nein“ für Geld-, Sach- und
   Heimleistungen ist ein Umkehrschluss; dort wird Einkommen nach § 9 Abs 1 eingesetzt. Doc-Kommentar auf „nach § 9 Abs 2“
   begrenzen.
9. **Befunde über die Sätze hinaus:** „Beratung kostet weder Beitrag noch Ersatz (`ohne_beitrag_kein_ersatz`)“: Der Satz kennt keine
   Beratung, er nimmt `beitragAusgeschlossen` als Eingabe. Sein Name und „Ohne Beitrag kein Ersatz“ sagen zudem etwas Falsches (ohne
   geleisteten Beitrag ist gerade alles zu ersetzen; gemeint ist „ausgeschlossener Beitrag“). `nachsicht_nur_ermessen` zeigt nur eine
   Oder-Tabelle, nicht, dass es Ermessen ist.
10. **Frage `einkommen_nicht_gemeldet`:** „Seit zwei Wochen“ ist genau die Anzeigefrist; verletzt ist sie erst danach, und Zahlungen
    innerhalb der Frist kamen nicht wegen der Verletzung zu. Die Antwort sollte das sagen (auch: bewusste Verschweigung reicht
    unabhängig von der Frist; Nachsicht nach Abs 6). Der Satz setzt `anzeigeVerletzt = .ja` einfach voraus.
11. **§ 52 Abs 4 (Teilbeträge beim Kostenersatz)** ist weder modelliert noch unter „Nicht modelliert“ genannt. Ebenso § 27 Abs 1
    Satz 3 (endgültig nicht mehr in Anspruch genommene Leistung gilt als eingestellt).

## Klasse 4 (kosmetisch)

12. `Verjaehrung.lean`, „Geltungsbeginn“: „antworten davor mit `none`“ nennt kein Datum.
13. `ausgenommen`: Der Doc-Kommentar erklärt einen Parameter `hilfeAnElternteil`, den es nicht gibt.
14. `vor_2018_none` deckt nur zwei der vier Funktionen mit Entscheidungstag, der Doc-Kommentar spricht von allen.
15. Prüfblatt: „§ 11 ohne Wirkung“ stimmt nicht ganz; § 11 Abs 2 hat eine eigene Regel (Bestattungskosten). Sie gehört nicht zum
    Paket, sollte aber als „nicht modelliert“ geführt sein. §§ 3, 26, 50 nachgelesen: die Einstufung trägt.

## Außerhalb der Klassen: vor dem Abschluss

Die vier neuen Module und die Fragen stehen nicht in `AustrianLawLean.lean` und `site/module.md`, und `stand/Ooe-SHG-10000617.json`
nennt nur `Anspruch.lean`. `tools/module_erzeugen.py` und die Stand-Einträge fehlen noch.

## Geprüft ohne Befund

* Wortlautzitate der neuen Dateien stimmen mit dem Gesetzestext überein, die Rechtsprechungszitate mit den Rechtssätzen
  (Ra 2018/10/0100, 2013/10/0148, 2006/10/0026, Ro 2014/10/0045). Die Abfragen zu § 45 (3 Treffer), § 49 (2) und § 61 (2) wiederholt:
  Trefferzahlen wie angegeben.
* Frühere Fassungen: § 6 bis 31. 12. 2019 (`LOO12009139`) ohne Abs 4; § 9 ohne Abs 2a; § 17 Abs 5 bis 2024 ohne Satz 2; § 28 alt mit
  Vermögensverhältnissen; §§ 45 bis 48 alt mit Erben, Beschenkten, Vermögen und 19 Jahren; § 51 alt mit Schenkung auf den Todesfall und
  sichergestellten Ansprüchen. Alle Angaben treffen zu. Die Stichtage für § 6 Abs 4, § 27 und § 61 am RIS bestätigt.
* Grenztage zu §§ 28, 48, 51 und 61 wie erwartet. `Rueckerstattung`, `Leistung`, `Anspruch` und die Fragen bauen mit `--wfail`;
  `tools/zitate.py` meldet für die vier neuen Module keine Fehler. Nicht gelaufen: das volle Gate.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (§ 17 Abs 5 Z 1) | `rechtsanspruchHeim`: besondere Pflege allein ergibt `offen`, Lesart im Kopf, Beispiel geändert. |
| 2 (§ 45 nicht verbunden) | neu `angehoerigeSchuldet` (§§ 45, 47, 52 Abs 1); Frage zum Ehegatten nennt Rechtsanspruch, Kostenbeitrag und Nachsicht. |
| 3 (COVID-19) | `verjaehrt`: für Hilfe 2017 bis 2019 bis zum um 40 Tage verlängerten Ende `offen`, mit Beispiel und Kopf. |
| 4 (Frage vor 2018) | Frage und Satz betreffen jetzt beide den Empfänger; die unbewiesene Aussage ist gestrichen. |
| 5 (Entscheidungstag) | im Kopf als Lesart mit Herkunft des Rechtssatzes gekennzeichnet. |
| 6 (Großeltern, Kinder) | Befund und Fragen auf § 47 Abs 1 beschränkt, § 49 genannt. |
| 7 (§ 48) | Doc-Kommentar: Betrag nach § 48 allein, Verhältnis zu § 47 offen. |
| 8 (`sonstige`) | `beitragspflichtig` gibt `none`. |
| 9 (Befunde) | Satz als ausgewiesen gekennzeichnet und Befund umformuliert; Satz heißt jetzt `nachsicht_drei_gruende`. |
| 10 (Frage) | drei Monate. |
| 11 (Nicht modelliert) | § 52 Abs 4 und § 27 Abs 1 letzter Satz ergänzt. |
| Klasse 4 | Datum in Verjährung, Doc-Kommentar `ausgenommen`, `vor_2018_none` auf vier Funktionen erweitert. |
| Integration | im letzten Commit (Stand, Importe, Modultabelle, Fragenliste). |
