# Hunde: Was gilt in welchem Bundesland?

Wer einen Hund hält, kauft, damit umzieht oder verreist, trifft auf neun verschiedene Landesrechte. Die Tabellen zeigen, was das
jeweilige Landesgesetz für einen gewöhnlichen Hund verlangt; Listenhunde und auffällige Hunde, Gemeindezonen und Ausnahmen stehen
darunter. Der Bund verlangt überall zusätzlich Chip, Registrierung und seit 1. Juli 2026 einen Kurs, von dem manche befreit sind.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 25. Dezember 2026. Verbindlich ist nur der kundgemachte Text. Gemeinden können mehr
vorschreiben; fragen Sie in Ihrer Gemeinde nach.
</div>

## Ich will einen Hund anschaffen: Was brauche ich?

Zwei kurze Wege: zuerst der Kurs des Bundes, dann die Regeln Ihres Landes.

<!-- SVG:hund-bundeskurs|Entscheidungsbaum zum Kurs des Bundes: Unter 16 braucht es die Einwilligung der Erziehungsberechtigten. Wer schon einen gemeldeten Hund hält, wer kürzlich mindestens zwei Jahre einen hatte oder wer vom Fach ist, braucht keinen Kurs, alle anderen machen ihn vor der Anschaffung; nach einer behördlichen Abnahme gilt keine Ausnahme. -->

<!-- SVG:hund-land|Entscheidungsbaum je Bundesland: In Wien, Niederösterreich, Oberösterreich und Vorarlberg zählt, ob der Hund auf der Rassenliste steht (in Oberösterreich auch, ob er groß ist). Salzburg, Steiermark und Tirol verlangen Landeskurs, Versicherung und Meldung; Kärnten und Burgenland keinen Kurs für gewöhnliche Hunde. -->

Für alle gilt: Der Hund braucht einen Chip und wird in der Heimtierdatenbank gemeldet. Ein bis 30. Juni 2027 nach Landesrecht erworbener
Sachkundenachweis ersetzt den passenden Teil des Bundeskurses. Gemeinden können mehr vorschreiben, und einzelne Länder befreien vom
Landeskurs, etwa wenn Sie vor Kurzem schon einen Hund hatten. Die Bäume stehen auch in Lean ([Modell](AustrianLawLean/Hundehaltung/DiagrammAnschaffung.lean)).

## Die neun Länder im Vergleich

| Land | Leine oder Maulkorb im Ort | Rassenliste | Sachkunde | Haftpflicht | Meldung |
|---|---|---|---|---|---|
| **Wien**<br>[§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016667/LWI40016667.html) · [§ 5a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016668/LWI40016668.html) · [Modell](AustrianLawLean/WrTHG/Leinenpflicht.lean) · [Sachkunde](AustrianLawLean/WrTHG/Sachkunde.lean) · [Meldung](https://www.ris.bka.gv.at/Dokumente/Gemeinderecht/GEMRE_WI_90101_F060_020_2024/GEMRE_WI_90101_F060_020_2024.pdf) | Leine oder Maulkorb; in Parks Leine; bei Menschenansammlungen Maulkorb | 12 Rassen (Verordnung): Hundeführschein | Nachweis vor der Anschaffung | 725.000 € | 14 Tage ab 3 Monaten |
| **Niederösterreich**<br>[§ 8](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40043939/LNO40043939.html) · [§ 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40062823/LNO40062823.html) · [Modell](AustrianLawLean/NOeHHG/Fuehren.lean) | Leine oder Maulkorb (im Ortsbereich) | 8 Rassen (Gesetz) | 3 Stunden | 725.000 € | sofort (unverzüglich) |
| **Oberösterreich**<br>[§ 9](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025298/LOO40025298.html) · [§ 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025291/LOO40025291.html) · [§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025294/LOO40025294.html) · [Modell](AustrianLawLean/OoeHHG/Hundehaltung.lean) | Leine oder Maulkorb (im Ortsgebiet); großer Hund ohne Prüfung: beides | 6 Rassen (Gesetz) | 6 Stunden mit Prüfung | 725.000 € | 5 Werktage, Hunde über 12 Wochen |
| **Salzburg**<br>[§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014147/LSB40014147.html) · [§ 26](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014151/LSB40014151.html) · [§ 16a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014154/LSB40014154.html) · [Modell](AustrianLawLean/SbgLSG/Hundehaltung.lean) | Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen | keine Liste | 2 Stunden | 725.000 € | 1 Woche, Hunde über 12 Wochen |
| **Steiermark**<br>[§ 3b](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40033360/LST40033360.html) · [§ 11 Abgabe](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000153/LST40000153.html) · [Modell](AustrianLawLean/StLSG/Tierhaltung.lean) · [Kurs](AustrianLawLean/StLSG/Hundekunde.lean) | Leine oder Maulkorb; in Parks Leine | keine Liste | 4 Stunden | 725.000 € | 4 Wochen, Hunde über 3 Monate |
| **Tirol**<br>[§ 6a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40052150/LTI40052150.html) · [Sachkunde](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40043782/LTI40043782.html) · [Modell](AustrianLawLean/TirLPG/Hundehaltung.lean) | Leine oder Maulkorb (in Ortschaften) | keine Liste | 3 Einheiten zu 50 Minuten | Pflicht, keine Mindestsumme | 1 Woche, Hunde über 3 Monate |
| **Kärnten**<br>[§ 8](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40004491/LKT40004491.html) · [§ 9 Abgabe](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT12000236/LKT12000236.html) · [Modell](AustrianLawLean/KtnLSiG/Hundehaltung.lean) | Leine oder Maulkorb an belebten Orten; sonst eines davon mitführen | keine Liste | nicht geregelt | nicht geregelt | 1 Monat (zur Abgabe), Hunde über 3 Monate |
| **Burgenland**<br>[§ 16](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020807/LBG40020807.html) · [§ 26](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020817/LBG40020817.html) · [§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020810/LBG40020810.html) · [§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020813/LBG40020813.html) · [Modell](AustrianLawLean/BgldLSG/Hundehaltung.lean) | Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen | keine Liste | nur für auffällige Hunde | nur auffällige: 750.000 € | 2 Wochen, Hunde über 12 Wochen |
| **Vorarlberg**<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40003452/LVB40003452.html) · [§ 6](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40003455/LVB40003455.html) · [Kampfhunde](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40003467/LVB40003467.html) · [Modell](AustrianLawLean/VbgLSG/Hundehaltung.lean) | Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen (Spielplatz: beides) | 15 Rassen und Kreuzungen (Bewilligung) | nicht geregelt | nicht geregelt | nicht geregelt |

‚Im Ort‘ heißt: öffentlicher Ort, ohne Park, Verkehrsmittel und Menschenansammlung. ‚Keine Liste‘ heißt, dass die gelesenen Gesetze und
Verordnungen keine Rassenliste enthalten; auch ohne Liste kann ein Hund als auffällig oder gefährlich eingestuft werden. ‚Nicht
geregelt‘ heißt: im gelesenen Landesgesetz steht dazu nichts.

## Wann braucht es Leine und Maulkorb?

In Nationalparks und Naturschutzgebieten gelten dazu eigene Regeln ([Schutzgebiete](schutzgebiete.html)).

- **Wien:** Alle Hunde brauchen in Lokalen, Öffis, Geschäften und bei Veranstaltungen einen Maulkorb, bissige Hunde an allen öffentlichen Orten.
  Listenhunde ab 6 Monaten brauchen den Hundeführschein (binnen 3 Monaten) und an öffentlichen Orten Leine und Maulkorb ([§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016667/LWI40016667.html), [§ 5a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016668/LWI40016668.html)).
- **Niederösterreich:** Listenhunde und auffällige Hunde im Ortsbereich beides; alle Hunde etwa in Verkehrsmitteln, Schulen, auf
  Spielplätzen, bei Menschenansammlungen und in Aufzügen beides.
- **Oberösterreich:** Etwa in Verkehrsmitteln, Schulen, auf gekennzeichneten Spielplätzen, in Gaststätten und bei Menschenansammlungen
  beides; spezielle Rassen ab 12 Monaten (ohne Befreiung) und auffällige Hunde an öffentlichen Orten beides. Hunde spezieller Rassen,
  die am 1. Dezember 2024 schon acht Jahre alt waren, sind davon ausgenommen.
- **Große Hunde in Oberösterreich** (ab 40 cm oder 20 kg, spezielle Rassen immer): Sie brauchen eine Tierarztbestätigung und eine
  Alltagstauglichkeitsprüfung (Welpen bis zum 18. Monat, sonst 6 Monate nach der Meldung), ohne fristgerechten Nachweis Leine und
  Maulkorb ([§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025294/LOO40025294.html)). Schon am 1. Dezember 2024 gemeldete Hunde sind ausgenommen, außer spezielle Rassen oder nach Halterwechsel ([§ 23](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025312/LOO40025312.html)).
- **Tirol:** Bei Menschenansammlungen, in Verkehrsmitteln, Kinderbetreuung, Schulen, Spielanlagen und Einkaufszentren beides oder
  eine geschlossene Box.
- **Kärnten:** Bissige Hunde an öffentlichen Orten beides. Sonst Leine oder Maulkorb mitführen und bei unerwarteten Begegnungen sofort
  verwenden; Hunde gehören nicht in Sandkästen oder auf Kinderspielplätze, und am Gartentor braucht es ein Warnsymbol ([§ 8](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40004491/LKT40004491.html), [§ 11](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40004494/LKT40004494.html)).
- **Salzburg:** Gefährliche Hunde brauchen eine Bewilligung der Gemeinde, und während des Verfahrens beides ([§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014148/LSB40014148.html)).
- **Burgenland:** Auffällige Hunde brauchen eine Bewilligung, beides und eine Person mit Sachkunde (während des Antrags auch ohne)
  ([§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020813/LBG40020813.html), [§ 25](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020816/LBG40020816.html)).
- **Vorarlberg:** Auf Kinderspielplätzen beides, sonst sind Hunde dort fernzuhalten.

Viele Gesetze nehmen Assistenz-, Dienst-, Rettungs- und Jagdhunde im Einsatz aus. In ausgewiesenen Freilaufzonen kann Leine oder
Maulkorb wegfallen; in Wien brauchen Listenhunde außerhalb umzäunter Hundezonen trotzdem beides.

Beim Urlaub oder Besuch gelten die Regeln des Ortes, auch für Gäste; in Salzburg brauchen Gäste, die höchstens zwei Monate bleiben,
für gefährliche Hunde keine Bewilligung ([§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014148/LSB40014148.html)).

## Brauche ich einen Kurs?

Ja, seit 1. Juli 2026 vor der Anschaffung: mindestens vier Unterrichtseinheiten zu je 60 Minuten, bei Hunden ab sechs Monaten binnen
eines Jahres dazu zwei Stunden Praxis mit dem Hund ([§ 13 Abs 4 Tierschutzgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263309/NOR40263309.html), [Modell](AustrianLawLean/TSchG/Hundehaltung.lean)).

Ohne Kurs geht es unter anderem, wenn ([§ 2a Abs 5 der 2. Tierhaltungsverordnung](https://ris.bka.gv.at/eli/bgbl/ii/2004/486/P2a/NOR40278569))

- Sie schon einen in der Heimtierdatenbank gemeldeten Hund halten,
- Sie in den letzten zwei Jahren einen gemeldeten Hund hatten, und zwar mindestens zwei Jahre lang,
- Sie Tierärztin, anerkannter Hundetrainer oder Diensthundeführerin sind (und einige weitere Berufe),
- Sie bis 30. Juni 2027 einen Sachkundenachweis nach Landesrecht erworben haben (er ersetzt den passenden Teil).

Nach einer behördlichen Abnahme eines Hundes gilt keine dieser Ausnahmen. Die Kurse der Länder in der Tabelle gelten daneben; ob der
Bundeskurs einen Landeskurs ersetzt, steht in den gelesenen Landesregeln nicht (Salzburg erkennt gleichwertige Ausbildungen an), also bei der Gemeinde fragen.

## Sachkunde, Fristen und Kot

In Niederösterreich kann die allgemeine Sachkunde binnen sechs Monaten nachgereicht werden. In der Steiermark gilt die Pflicht nur, wenn
Sie in den letzten fünf Jahren keinen Hund gehalten haben (binnen eines Jahres ab Anschaffung). In Wien entfällt sie, wenn Sie in den letzten
zwei Jahren einen Hund gehalten haben. In Tirol gilt sie nur, wenn Sie erstmals einen Hund anmelden.

Kot an öffentlichen Orten regeln etwa [Oberösterreich § 9 Abs 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025298/LOO40025298.html),
[Niederösterreich § 8 Abs 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40043939/LNO40043939.html), die [Steiermark § 3b Abs 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40033360/LST40033360.html) und das
[Burgenland § 16 Abs 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020807/LBG40020807.html). Für die übrigen Länder ist das hier nicht erfasst.

## Was überall gilt (Bund)

- Hunde müssen bis zum dritten Lebensmonat, jedenfalls vor der ersten Weitergabe, gechippt sein
  ([§ 24a Tierschutzgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263317/NOR40263317.html)); Meldung in der Heimtierdatenbank binnen eines Monats.
- An Personen unter 16 Jahren dürfen Tiere nur mit Einwilligung der Erziehungsberechtigten abgegeben werden ([§ 12 Abs 3](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245985/NOR40245985.html)).
- Verursacht der Hund einen Schaden, haftet die Halterin oder der Halter, wenn nicht bewiesen wird, dass für die erforderliche
  Verwahrung oder Beaufsichtigung gesorgt war ([§ 1320 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40216683/NOR40216683.html), [Modell](AustrianLawLean/ABGB/HaftungDritte.lean)).

## Abgabe, Anzahl und Mindestalter

| Land | Hundeabgabe ab Alter | befreit | Höchstzahl Hunde | Mindestalter |
|---|---|---|---|---|
| **Wien** | über 3 Monate<br>[§ 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40015639/LWI40015639.html) · [Verordnung](https://www.ris.bka.gv.at/Dokumente/Gemeinderecht/GEMRE_WI_90101_F060_020_2024/GEMRE_WI_90101_F060_020_2024.pdf) · [Modell](AustrianLawLean/HAG/Hundeabgabe.lean) | Blindenführ-, Hilfs- und Therapiehunde, Rettungshunde, Tierheimhunde (3 Jahre), Tierschutzvereine, Tierhändler, Behörden<br>[§ 5 Verordnung](https://www.ris.bka.gv.at/Dokumente/Gemeinderecht/GEMRE_WI_90101_F060_020_2024/GEMRE_WI_90101_F060_020_2024.pdf) · [Modell](AustrianLawLean/HAG/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/WrTHG/Leinenpflicht.lean) | Führschein ab 16 (Listenhund)<br>[§ 5a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016668/LWI40016668.html) · [Modell](AustrianLawLean/WrTHG/Hundefuehrschein.lean) |
| **Niederösterreich** | über 3 Monate<br>[§ 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40004078/LNO40004078.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Blindenführ- und Hilfshunde, Diensthunde, geprüfte Nutzhunde, Tierheim; sonstige Nutzhunde zahlen weniger<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40004077/LNO40004077.html) · [§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40004079/LNO40004079.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | 5 je Haushalt, davon 2 Listen- oder auffällige<br>[§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40062824/LNO40062824.html) · [Modell](AustrianLawLean/NOeHHG/Gefaehrlichkeit.lean) | kein Alter genannt<br>[Modell](AustrianLawLean/NOeHHG/Fuehren.lean) |
| **Oberösterreich** | kein Alter genannt<br>[§ 15](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025304/LOO40025304.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Dienst- und Assistenzhunde, Hunde von Bewachungsunternehmen, Tierheim<br>[§ 15](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025304/LOO40025304.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | 2 große Hunde gleichzeitig führen<br>[§ 9](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025298/LOO40025298.html) · [Modell](AustrianLawLean/OoeHHG/Hundehaltung.lean) | 16 (Halten)<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40025292/LOO40025292.html) · [Modell](AustrianLawLean/OoeHHG/Hundehaltung.lean) |
| **Salzburg** | kein Landesgesetz gefunden<br>[Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | –<br>[Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/SbgLSG/Hundehaltung.lean) | volljährig (gefährliche)<br>[§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40014148/LSB40014148.html) · [Modell](AustrianLawLean/SbgLSG/Hundehaltung.lean) |
| **Steiermark** | über 3 Monate<br>[§ 8](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000150/LST40000150.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Dienst- und Forstschutzhunde, Blinden-, Hilfs-, Assistenz- und Therapiehunde, Hunde von Bewachungsunternehmen, Tierheim<br>[§ 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000146/LST40000146.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/StLSG/Hundekunde.lean) | kein Alter genannt<br>[Modell](AustrianLawLean/StLSG/Hundekunde.lean) |
| **Tirol** | über 3 Monate<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051382/LTI40051382.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Assistenzhunde<br>[§ 17 FAG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258545/NOR40258545.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/TirLPG/Hundehaltung.lean) | kein Alter genannt<br>[Modell](AustrianLawLean/TirLPG/Hundehaltung.lean) |
| **Kärnten** | über 3 Monate<br>[§ 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT12000231/LKT12000231.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Assistenz- und Diensthunde<br>[§ 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40020049/LKT40020049.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/KtnLSiG/Hundehaltung.lean) | kein Alter genannt<br>[Modell](AustrianLawLean/KtnLSiG/Hundehaltung.lean) |
| **Burgenland** | ab 6 Wochen<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40009913/LBG40009913.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | Blinden- und Hilfshunde, Diensthunde, Therapiehunde<br>[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40009913/LBG40009913.html) · [Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | mehr als 4 nur mit Bewilligung<br>[§ 16](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020807/LBG40020807.html) · [Modell](AustrianLawLean/BgldLSG/Hundehaltung.lean) | 18 (auffällige)<br>[§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020813/LBG40020813.html) · [Modell](AustrianLawLean/BgldLSG/Hundehaltung.lean) |
| **Vorarlberg** | kein Landesgesetz gefunden<br>[Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | –<br>[Modell](AustrianLawLean/GemeindeAbg/Hundeabgabe.lean) | keine Höchstzahl<br>[Modell](AustrianLawLean/VbgLSG/Hundehaltung.lean) | kein Alter genannt<br>[Modell](AustrianLawLean/VbgLSG/Hundehaltung.lean) |

Die Höhe der Abgabe legt die Gemeinde fest; Beträge stehen nicht in dieser Übersicht. Für Haushunde legt die Gemeinde die Abgabe in
Tirol selbst fest, denn das Landesgesetz regelt dort nur Wach- und Berufshunde. In Salzburg und Vorarlberg wurde kein Landesgesetz
gefunden, die Gemeinden können dennoch eine Abgabe erheben. In Wien ist ein Hund nach freiwillig bestandenem Hundeführschein ein Jahr
abgabefrei.

## Fragen und Fälle

[Fragen zu Hunden in den Ländern](AustrianLawLean/Fragen/HundeLaender.lean) · [Fragen: Hunde und Tierhaltung](AustrianLawLean/Fragen/Hunde.lean) ·
[Hund führen in Niederösterreich](AustrianLawLean/Fragen/HundefuehrenNoe.lean) ·
[Fall: Rottweiler im Ortsbereich](AustrianLawLean/Faelle/RottweilerImOrtsbereich.lean) ·
[Fall: Hund und Fahrrad](AustrianLawLean/Faelle/HundUndFahrrad.lean) · [Ländervergleich Wien, Niederösterreich und mehr](AustrianLawLean/Hundehaltung.lean) ·
[Die Tabellen im Modell](AustrianLawLean/Hundehaltung/Uebersicht.lean)
