# Semantische Gegenprüfung: Bauproduktegesetze der Länder, Verwendung, Bereitstellung, Registrierung und Zulassung

Geprüft am 31. Dezember 2026. Umfang: `AustrianLawLean/BauprodukteLaender/Zulassung.lean`,
`AustrianLawLean/{Bgld,NOe,Stmk,Vbg,Wr}BauprodG/Zulassung.lean`, `AustrianLawLean/Fragen/BauprodukteZulassung.lean`
(Burgenland 20001084, Niederösterreich 20000942, Steiermark 20000036, Vorarlberg 20000747, Wien 20000459).

Klassen: 1 = falsches Rechtsergebnis, 2 = unvollständig oder irreführend, 3 = gering, 4 = Prosa.

## Vorgehen und Grenzen

* Zuerst die Gesetzestexte (RIS-Gesamtfassungen des Themas, Abruf 30. Dezember 2026) und die Signaturen, dann die Modelle.
  Die Trennung war nicht vollständig: Beim Auslesen der Signaturen wurden auch einige Funktionsrümpfe des gemeinsamen
  Moduls und die Antworten der Fragen sichtbar. Die Prüfung ist insoweit nicht blind.
* Die Gegenbeispiele zu Befund 1 und 2 sind mit `#eval` gegen die gebauten Module nachgerechnet.
* Die Fassungsdaten und Dokumentnummern der Köpfe und die Titelsuche nach Rechtsprechung sind nicht nachgeprüft.

## Klasse 1: falsches Rechtsergebnis

### 1. Registrierung ohne die Beschränkung auf Serienprodukte

`registrierungVoraussetzungen` (Burgenland, Steiermark, Vorarlberg, Wien; über `registrierung` im gemeinsamen Modul) und
`BgldBauprodG.Zulassung.registrierungEuWare` lesen `p.serie` nicht.

* Text: Die Registrierung steht in allen Ländern im Abschnitt, der „nur für Bauprodukte, die in Serie oder serienähnlich
  hergestellt werden“, gilt (Bgld § 5, NÖ § 5, Stmk § 4, Vbg § 4, Wr Art. 1 § 1 Abs 2 für den III. Abschnitt).
* Gegenbeispiel: `registrierungVoraussetzungen ⟨2026,3,1⟩ true ⟨false, .ja, false, false⟩` ergibt in allen vier Modulen
  `erfuellt`. Für dasselbe Produkt sagt `verwendungOeA` `nichtGeregelt`.
* Folge: Der Befund in `WrBauprodG/Zulassung.lean` („gilt für den ganzen III. Abschnitt (`wr_nicht_serie`)“) stimmt für
  das Gesetz, nicht für das Modell; `wr_nicht_serie` beweist nur `verwendungOeA`.
* Ebenso zu prüfen: `zeichenAnbringen` und `NOeBauprodG.Zulassung.nachweisDurchRegistrierung` haben keine Eingabe für
  die Serie.

### 2. Einbauzeichen bei der Bereitstellung: die Strafbestimmungen sind nicht berücksichtigt

* Vbg § 36 Abs 1 lit i bestraft ohne Vorbehalt, wer „ein Bauprodukt, das in der Baustoffliste ÖA angeführt ist, ohne das
  Einbauzeichen ÜA auf dem Markt bereitstellt“. `VbgBauprodG.Zulassung.bereitstellungOeA` gibt für ein Produkt ohne
  Zeichen `erfuellt`; weder Kopf noch Docstring nennen lit i.
* Stmk § 23 Abs 1 Z 2 bestraft die Bereitstellung ohne Zeichen, wenn es „als Nachweis der Verwendbarkeit“ erforderlich
  ist (nach § 5 bei Serienprodukten der Baustoffliste ÖA). Der Befund in `StmkBauprodG/Zulassung.lean` („verlangt das
  Einbauzeichen für die Verwendung, nicht für die Bereitstellung“), `stmk_markt_ohne_zeichen` und der Docstring von
  `noe_markt_braucht_mehr` („darf nach dem steirischen Gesetz bereitgestellt werden“) sagen mehr, als § 3 allein hergibt.
* Gleichartige Tatbestände: NÖ § 24 Abs 1 Z 2, Bgld § 26 Abs 1 Z 5, Wien Art. 1 § 24 Abs 1 Z 6 (die letzten zwei auch
  für das Verwenden).
* `erfuellt` meint zwar nur die genannte Bestimmung. Zwischen Bereitstellungsregel und Strafbestimmung besteht aber eine
  Spannung; sie gehört als offene Lesart ins Ergebnis oder mindestens in Kopf, Befunde und „Nicht modelliert“.
* Das Prüfblatt führt alle Strafbestimmungen als „no effect“, gelesen war nur die Überschrift.

## Klasse 2: unvollständig oder irreführend

### 3. Burgenland § 8 Abs 5: „in Verkehr gebracht“ fehlt

`registrierungEuWare` hat die Eingabe `rechtmaessigHergestellt`; der Docstring spricht von rechtmäßig hergestellter Ware.
Der Text erfasst für Mitgliedstaaten und die Türkei Ware, die dort „rechtmäßig hergestellt und/oder in Verkehr gebracht“
wurde (nur beim EFTA-Staat allein „hergestellt“). Wer nach dem Parameternamen für eine anderswo hergestellte, in einem
Mitgliedstaat rechtmäßig in Verkehr gebrachte Ware `false` eingibt, erhält `nichtErfuellt`. Der Docstring von
`bgld_eu_ware` („Ohne EU-Herkunft …“) behauptet entsprechend zu viel.

### 4. Burgenland: `registrierungVoraussetzungen` verneint, wo Abs 5 die Registrierung anordnet

Für ein wesentlich abweichendes Produkt ohne Zulassung ergibt die Funktion `nichtErfuellt`, obwohl § 8 Abs 5 die
Registrierung verlangen kann. Der Docstring verweist nicht auf `registrierungEuWare`; `@key 20001084/p9/abs3` steht an der
Funktion, ohne dass die Ausnahme dort abgebildet ist.

### 5. Wien: Begriff „Vertreter“ (Art. 1 § 2 Abs 7)

Vertreter ist, wer „in der Gemeinschaft niedergelassen“ und vom Hersteller „schriftlich beauftragt worden ist“.
`antragVoraussetzungen` gibt für jede Vertretung mit Sitz im EWR `erfuellt`: Die Schriftlichkeit ist weder Eingabe noch
Annahme, und die Spannung zwischen „Gemeinschaft“ (§ 2 Abs 7) und EWR (§ 14 Abs 1) ist nicht genannt. Das Prüfblatt
führt § 2 als „no effect: Begriffe; keine eigene Rechtsfolge“, gelesen war nur die Überschrift.

### 6. Verlängerungsantrag: Postlauf nicht genannt

`antragRechtzeitig` sagt „muss vor Ablauf bei der Behörde sein“, und `frage_vbg_verlaengerung` antwortet ohne Vorbehalt
„Nein“, wenn der Antrag erst am Samstag bei der Behörde ist. Das Modul wendet § 33 Abs 2 AVG an, erwähnt aber § 33 Abs 3
AVG (Tage des Postlaufs) nicht. Ein am Freitag zur Post gegebener Antrag wäre bei Anwendung des Abs 3 rechtzeitig. NÖ und
Stmk sprechen vom Einbringen bei der Behörde, die anderen vom Stellen. Ob die Frist verfahrens- oder materiellrechtlich
ist, ist als offene Lesart auszuweisen oder die Frage um die Annahme zu ergänzen.

### 7. Niederösterreich: Rechtsprechung falsch gezählt und zu eng eingeordnet

Die Wiederholung der Abfrage (`judikatur "Bauprodukte- und MarktüberwachungG NÖ 2013" --gericht Lvwg --text`) liefert
zwei Treffer: den Text und einen Rechtssatz derselben Entscheidung LVwG-AV-639/001-2016. Der Kopf spricht von „zwei
Entscheidungen“, das Prüfblatt von einer ungelesenen „zweiten“. Die rechtliche Beurteilung derselben Entscheidung äußert
sich außerdem zu § 6 (Verwendung nur bei Übereinstimmung mit der Baustoffliste ÖA und mit Einbauzeichen). Das stützt die
im Modell gewählte Regel `.stets` für NÖ und sollte genannt werden; „betrifft … nicht die hier modellierten
Voraussetzungen“ trifft so nicht zu.

## Klasse 3: gering

8. **`@key` an der falschen Deklaration** (alle fünf Module): Die Schlüssel zu Abs 1 und Abs 3 (NÖ: Abs 1 und Abs 4) der
   Zulassungsbestimmung stehen an `zulassungBefristung`, abgebildet sind sie in `antragVoraussetzungen`, das keine
   Schlüssel trägt.
9. **`Harmonisiert.leistung`**: Der Docstring sagt „entsprechen“. Die Marktregeln in Bgld, NÖ, Stmk und Vbg verlangen
   „nicht widersprechen“ (Wien § 16: „entsprechen“). Dasselbe Feld dient auch der Verwendungsregel, die anders formuliert
   ist. Das Kriterium sollte je Funktion beschrieben sein.
10. **NÖ § 4 Abs 3 und § 13 Abs 2** sind als `@nicht-modelliert` geführt, obwohl sie eigene, mit Eingaben modellierbare
    Rechtsfolgen haben.
11. **Stmk § 8 Abs 4**: Der Schlüssel deckt den ganzen Absatz; „unverzüglich“ ist nicht abgebildet. `some .ja` in
    `registrierungsfristLaeuft` heißt nur, dass die Höchstfrist von zwei Monaten noch läuft.
12. **Bgld § 17 Abs 3 bis 5** wiederholen die Regeln des § 2a (Bereitstellung nach ÖE, ÖA und bei Zulassung). Kopf
    („Nicht modelliert“) und Prüfblatt beschreiben § 17 nur als Gammastrahlung; er war nur „angelesen“. Am Ergebnis ändert
    das nichts, die Stelle sollte aber genannt oder markiert sein.
13. **`zulassungGilt`** wird von keinem Landesmodul verwendet; nur Sätze und Beispiele des gemeinsamen Moduls rufen sie
    auf.

## Klasse 4: Prosa

14. **Kopf NÖ, Abschnitt „Rechtsprechung“**: Der Satz ist verunglückt („liegen zwei Entscheidungen … (eine Fundstelle,
    gelesen): Sie betrifft …“).
15. **Befund Vorarlberg**: Zitiert ist `vbg_stichtag_zulassung`; der Satz zeigt nur den Geltungsbeginn und einen Fall mit
    genau fünf Jahren, nicht die Grenze „höchstens fünf Jahre“ und nicht die Verlängerung vor Ablauf.

## Stichproben zum Prüfblatt

* Als „no effect“ neu gelesen: Vbg § 36 (**Wirkung**, Befund 2), Wr Art. 1 § 2 (**Wirkung**, Befund 5), Vbg §§ 31 und 32,
  NÖ §§ 14 und 17, Stmk § 2 (bestätigt).
* Eine Rechtsprechungsabfrage wiederholt (Befund 7).

## Ohne Beanstandung

Die wörtlichen Zitate der Köpfe zur Verwendung (Bgld § 6 Z 2, Schlusssätze Vbg und Wr § 5), die unterschiedliche
Zeichenregel für die Verwendung je Land (Burgenland offen), die Fünfjahresgrenze mit Schalttag, die Stmk-Entscheidungsfrist
im Beispiel und die übrigen Antworten der Fragen im Rahmen ihrer Annahmen.

## Erledigung

Jeder Fund wurde vor der Änderung gegen Code und Gesetzestext geprüft.

| Nr. | Erledigung |
|---|---|
| 1 | Behoben: Registrierung und Einbauzeichen rechnen nur für Serienprodukte (`serie` in `registrierungVoraussetzungen`, `zeichenAnbringen`, NÖ `nachweisDurchRegistrierung`). |
| 2 | Behoben: `marktOhneZeichen` gibt für Burgenland, Steiermark, Wien (Serie) und Vorarlberg ohne Zeichen `offen`, wo die Marktregel sonst erfüllt wäre; als Wortlautfrage unter `## Spannungen` geführt; Befunde und Sätze angepasst. |
| 3 | Behoben: Eingabe heißt `rechtmaessigAusEuTuerkeiEfta`, Docstring nennt „hergestellt und/oder in Verkehr gebracht“ (EFTA: hergestellt). |
| 4 | Behoben: Burgenland hat nur noch eine Funktion `registrierungVoraussetzungen`. |
| 5 | Behoben: Wien fragt nach schriftlichem Auftrag; Vertretung im EWR außerhalb der Union ist `offen`. § 2 Abs 7 steht im Docstring, ohne Stellen-Tag (§ 2 ist sonst nicht erfasst). |
| 6 | Behoben: `verlaengerungRechtzeitig` hat `postAufgabe`; rechtzeitige Aufgabe bei spätem Einlangen ist `offen`. |
| 7, 14 | Behoben: Absatz zur Rechtsprechung in NÖ neu gefasst, mit der Aussage der Entscheidung zum Einbauzeichen. |
| 8 | Behoben: Tags zu Abs 1 und 3 stehen bei `antragVoraussetzungen`. |
| 9 | Behoben: Docstring von `Harmonisiert.leistung` unterscheidet „nicht widersprechen“ und „entsprechen“. |
| 10 | Behoben: NÖ `bereitstellungAndere` (§ 4 Abs 3) und `verwendungGebraucht` (§ 13 Abs 2). |
| 11 | Im Docstring ausgewiesen: „unverzüglich“ ist nicht modelliert, `some .ja` betrifft nur die Höchstfrist. |
| 12 | Behoben: § 17 Abs 3 bis 5 Bgld. unter „Nicht modelliert“ genannt. |
| 13 | Behoben: `zulassungGilt` und `bp_nach_ablauf` entfernt. |
| 15 | Behoben: Vorarlberger Befund nennt `vbg_zulassung_grenze`. |
