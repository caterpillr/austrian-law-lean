# Semantische Gegenprüfung: Wr. LAOG, Beschlussfähigkeit, Mehrheit und Fristen

Geprüft: `WrLAOG/Geschaeftsfuehrung.lean` und `Fragen/WrLandarbeitsOrganisation.lean` gegen den Gesamttext
(Gesetzesnummer 20000667, Fassung am 31. 12. 2026). Die Fragen wurden vor dem Lesen des Modells selbst beantwortet.
Rechtsprechung, Dokumentnummern und Inkrafttretensdaten wurden nicht neu abgefragt. Keine Rechtsauskunft.

## Ergebnis

Ein Befund der Klasse 1, einer der Klasse 2, drei der Klasse 3. Beschlussfähigkeit aller drei Organe, die Ausnahme beim
wiederholten Fernbleiben, Stichentscheid (§ 16 Abs 3), Drittel-Schwelle (§ 16 Abs 1) und die nachgerechneten Fristenden
(2.3. und 20.3.2026; zwei Monate ab 2.3., 31.8. und 31.12.2026) stimmen mit der eigenen Lösung überein.

## Befunde

### 1 (Klasse 1): `frage_wrlaog_gleichstand` antwortet „Nein“, obwohl der Vorsitz noch zu stimmen haben kann

Die Frage sagt nur „drei Stimmen für Ihren Antrag und drei dagegen“. Nach § 4 Abs 2 stimmen die Mitglieder beider Gruppen
in gleicher Zahl (Überzählige enthalten sich), und „die oder der Vorsitzende gibt die Stimme zuletzt ab“. Ein 3:3 ist
daher im Regelfall der Stand der sechs Mitglieder vor der Stimme des Vorsitzes: Dann ist noch nichts entschieden, und der
Vorsitz gibt den Ausschlag. „Nein“ stimmt nur, wenn der Vorsitz schon mitgezählt ist. Bei gleich starken Gruppen setzt das
voraus, dass sich jemand enthalten hat.

Vorschlag: Die Frage sagt ausdrücklich, dass alle Stimmen samt der des Vorsitzes abgegeben sind (und jemand sich enthalten
hat), oder sie stellt den Regelfall (3:3 der Mitglieder, Vorsitz entscheidet). Der Docstring von `mehrheitObereinigung`
sagt, dass `ja` und `nein` die Stimme des Vorsitzes einschließen.

### 2 (Klasse 2): Befund „Gleichstand“ und Lesart „Gleichstand“ legen ein Patt ohne Ausweg nahe

„In der Obereinigungskommission kommt bei Stimmengleichheit kein Beschluss zustande“ steht gegenüber dem Stichentscheid
des § 16 Abs 3, ohne zu sagen, dass der Vorsitz zuletzt stimmt und damit ein Patt der Mitglieder auflöst. Gemeint sein
kann nur Gleichstand nach allen abgegebenen Stimmen, einschließlich der des Vorsitzes. Das gehört in beide Sätze.

### 3 (Klasse 3): Satzzählung in „Nicht modelliert“

„§ 9 Abs 1 Satz 3 bis 6“: Abs 1 hat fünf Sätze. Richtig ist „Satz 3 bis 5“.

### 4 (Klasse 3): Anführungszeichen ohne Wortlaut

Lesart „Gleichstand“ setzt „einfache Mehrheit“ in „…“. § 4 Abs 2 sagt „mit einfacher Mehrheit“. Entweder diesen Wortlaut
zitieren oder ‚einfache Mehrheit‘ schreiben.

### 5 (Klasse 3): Auffälligkeiten im Gesetzestext nicht festgehalten

* § 3 zählt zwei Absätze als „(2)“ (Bestellung des Vorsitzes, Berufung der Mitglieder). Die Angabe „§ 3 Abs 2“ für die vier
  Sitze je Gruppe (`obereinigungBeschlussfaehig`) meint den zweiten davon und sollte das sagen.
* § 18 Abs 1 nennt für die Vertretungen der Kollektivvertragsparteien und die Fachleute „§§ 12 Abs. 2 und 16 Abs. 4“.
  Die Kollektivvertragsparteien kommen in § 13 Abs 2 vor, nicht in § 12 Abs 2. Möglicher Verweisfehler außerhalb der
  modellierten Stellen; vor einer Fehlerseite wären die Fassungen zu prüfen.

## Stichproben zum Prüfblatt

§§ 12, 17 und 18 erneut gelesen: Keine dieser Bestimmungen ändert ein Ergebnis des Moduls. § 17 Abs 3 wendet § 16 auf
Ausschüsse sinngemäß an (andere Mitgliederzahl als elf); die Funktionen gelten nur für die Kommission selbst, § 17 steht
unter „Nicht modelliert“. § 12 Abs 5 (Befassung spätestens binnen eines Monats) widerspricht `einberufungPflicht` nicht,
weil diese ohne Verlangen `offen` und nicht `nein` ausgibt.

## Zitate

Die längeren Wortlaut-Zitate im Modulkopf stehen wörtlich im Gesamttext (Ausnahme: Befund 4).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | Frage `frage_wrlaog_gleichstand` setzt jetzt die Stimme des Vorsitzes als abgegeben voraus; Docstring von `mehrheitObereinigung` sagt, dass sie mitgezählt ist. |
| 2 | Lesart und Befund „Gleichstand“ entsprechend gefasst. |
| 3 | Auf „Satz 3 bis 5“ berichtigt. |
| 4 | Umschreibung ohne eigenes Zitat. |
| 5 | Absatz in § 3 benannt. Der Verweis in § 18 Abs 1 betrifft keine modellierte Stelle und bleibt als offener Punkt vermerkt. |

