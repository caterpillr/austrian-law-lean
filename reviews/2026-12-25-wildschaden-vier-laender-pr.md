# Semantisches Review vom 25. Dezember 2026 (zweite Durchsicht): Jagd- und Wildschaden in Burgenland, Steiermark, Tirol und Vorarlberg

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/BgldJagdG/Wildschaden.lean`, `StmkJagdG/Wildschaden.lean`, `TirJagdG/Wildschaden.lean`, `VbgJagdG/Wildschaden.lean`,
`Fragen/WildschadenWest.lean`, `Faelle/WildschadenVerbiss.lean`.

* Zuerst Gesetzestexte (geltende und frühere Fassungen) und Fragentexte gelesen, Antworten und Grenztage notiert, dann mit dem
  Modell verglichen.
* Grenztage von Hand nachgerechnet; kein neuer Bau, keine neue Abfrage der Rechtsprechung.
* Prüftabelle des Autors, als „ohne Wirkung“ markierte Stellen erneut gelesen: Bgld § 111, Tirol §§ 69 bis 73, Vorarlberg §§ 63,
  69 bis 72. Bgld § 111 und Tirol: kein Einfluss auf den Anspruch gefunden. Vorarlberg § 69 Abs 7: Einfluss, siehe 2.1.
* Die Korrekturen zum ersten Review nachgeprüft.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

Keine.

## Klasse 2: Überzogene Lesart oder fehlende Bedingung

**2.1 Vorarlberg: Die Übergangsbestimmungen enthalten eine Regel zum Wildschaden**
`VbgJagdG/Wildschaden.lean`, Dateikopf, `## Geltungsbeginn`; `ersatz`.
Der Kopf sagt: „Die Übergangsbestimmungen (§§ 69 bis 72) enthalten keine Regel zum Schadenersatz.“ § 69 Abs 7 lautet aber: „Im
Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Übereinkommen zwischen dem Jagdberechtigten und dem Jagdausschuss über eine
Pauschalvergütung für Wildschäden bleiben unberührt. Der § 90 Abs. 2 des bisher geltenden Gesetzes ist auf diese Übereinkommen weiterhin
anzuwenden.“ Besteht ein solches Übereinkommen noch, kann der Anspruch des Einzelnen anders aussehen. Das Feld `vereinbarung` meint die
Vereinbarung nach § 59 Abs 1 („zwischen ihnen“), nicht dieses Übereinkommen. § 90 Abs 2 des alten Gesetzes wurde nicht gelesen.
Vorschlag: den Satz im Kopf berichtigen und unter `## Nicht modelliert` § 69 Abs 7 nennen (Wirkung offen).

## Klasse 3: Kleinere Lücken

**3.1 Steiermark: Der Haftungsausschluss des § 62 Abs 4 ist nicht sichtbar**
`StmkJagdG/Wildschaden.lean`, `haftet`, `## Nicht modelliert`.
§ 62 Abs 4: Die oder der Jagdausübungsberechtigte bleibt für den trotz Vorkehrungen zugefügten Schaden ersatzpflichtig, „wenn nicht von
ihr/ihm dargetan wird, dass der Zweck dieser Vorkehrungen durch ein Verschulden der/des Geschädigten vereitelt worden ist.“ Unter
`## Nicht modelliert` steht nur „Vorkehrungen gegen Wildschäden (§ 62)“; dass darin ein Ausschluss des Ersatzes steckt, erfährt man nicht.
`haftet` gibt auch dann `.nachJagdgesetz`. Tirol (§ 55 Abs 5) und Vorarlberg (§ 59 Abs 4) führen den entsprechenden Ausschluss.
Vorschlag: Feld `vereitelt` in `Schaden`, oder den Ausschluss im Docstring von `haftet` und unter „Nicht modelliert“ nennen.

**3.2 Steiermark: `haftet` prüft die 100-Euro-Grenze nicht und sagt das nicht**
`haftet`, `Haftung.nachJagdgesetz`.
§ 71 Abs 1 Satz 1: „Ein Anspruch auf Schadenersatz besteht nur dann, wenn der Schaden 100 Euro übersteigt.“ `haftet` kennt keinen Betrag
und antwortet auch für 50 Euro „Nach § 64 zu ersetzen“; der Docstring nennt nur § 63 als ungeprüft. Die Grenze steht nur in `gewahrt`.
Vorschlag: im Docstring von `haftet` ergänzen.

**3.3 Steiermark: Schriftform beim „sonstigen Nachweis“ als feste Lesart**
`Form.sonstigerNachweis`, `Form.ohneNachweis`, `formGenuegt`.
§ 71 Abs 1 Satz 2: „schriftlich gegen Empfangsbestätigung oder durch einen sonstigen Nachweis“. Ob „schriftlich“ auch für den sonstigen
Nachweis gilt, lässt der Satzbau offen. Das Modell verlangt Schriftlichkeit („Schriftlich mit einem sonstigen Nachweis“) und wertet jede
mündliche Meldung als `.nein`, ohne das als Lesart zu nennen. Vorschlag: als Lesart mit Gegenlesart nennen oder die mündliche, aber
nachweisbare Meldung als `.offen` führen.

**3.4 Steiermark: „sowie“ als „oder“ gelesen**
`baumschutzGenuegt`.
§ 63 Abs 1 Satz 2 nennt „das Verwenden von Stammschutzhüllen bis zur Höhe von 120 cm sowie das Umkleiden der Stämme bis zur gleichen Höhe
mit Baumkörben“. Der Docstring sagt „mit Stammschutzhüllen oder Baumkörben“; die Funktion lässt eine Höhe ab 120 cm genügen, gleich womit.
Vorschlag: als Lesart kennzeichnen (alternativ oder kumulativ).

## Klasse 4: Stil

**4.1** `StmkJagdG`, `## Nicht modelliert`: „§ 63 Abs 1 Satz 3 erster Halbsatz (Ausschaufeln bei Schnee)“. Das Ausschaufeln steht in Satz 5;
Satz 3 betrifft die Anbringung der Baumkörbe (und ist modelliert).

**4.2** `ausschluss_nach_jagdgesetz` (Steiermark) und `nur_schalenwild_hasen_dachse` (Vorarlberg) entfalten im Wesentlichen die
Definition, sind nicht als „ausgewiesen“ gekennzeichnet und stehen in der Modultabelle (`AGENTS.md` 3.2).

**4.3** `frage_bgld_prozent`: „niemand hat eine Vereinbarung oder Meldepflicht verletzt“ lässt die Kirrung ohne Zustimmung offen (dann zur
Gänze, § 105 Abs 3 Satz 2), und „weit von jedem Haus“ die Lage mit 75 % Umfriedung (§ 105 Abs 2 Satz 5). Vorschlag: beides in die Frage.

**4.4** `site/befunde.md`, Eintrag „Wildschaden“: „ist in Burgenland … zu spät“ ohne den Vorbehalt der unverschuldeten Verhinderung
(§ 112 Abs 3).

**4.5** Burgenland: `schlichterRechtzeitig` und `ernteanzeigeRechtzeitig` sagen nicht, dass nach § 112 Abs 3 Satz 1 auch hier der Anspruch
erlischt und die Entschuldigung gilt. Außerdem sagt der Docstring von `bis`, das Gesetz nenne keine Regel; § 115 Abs 1 verweist für
„Verfahren über Ansprüche“ auf das AVG, soweit nichts anderes bestimmt ist. Ob das die Meldefrist erfasst, ist fraglich (materielle Frist),
sollte aber genannt werden. Unterschied am Beispiel: Kenntnis 10. Dezember 2026, Meldung 28. Dezember: im Modell `.nein`, nach § 33 Abs 2
AVG wäre der 24. Dezember kein letzter Tag.

**4.6** Vorarlberg, § 59 Abs 3: `ersatz` knüpft die Befreiung an `sonstigerBewuchs`; dass der Bewuchs forstlich und besonders gefährdet sein
muss, steht nur im Kommentar zum Feld `schutzmittelNichtAngebracht`. Ein Ziergarten mit gesetztem Feld ergäbe `.nein`.

## Korrekturen aus dem ersten Review

1.1 (100 Euro ab 6. Februar 2024), 1.3 (Rechtsweg und neun Monate), 2.1 (Burgenland ab 1. Jänner 2018), 2.2 (Höchstfristen offen), 2.3
(zwei Empfangstage) und 2.4 (Umbenennung) sind am Gesetzestext und an den Grenztagen nachvollzogen: richtig behoben. 1.2 (§ 59 Abs 3) ist
für Feldfrüchte behoben; Rest siehe 4.6.

## Ohne Befund

Zuerst notierte Antworten zu allen acht Fragen stimmen mit dem Modell überein. Grenztage: Burgenland 15./16. Juni und 29./30. Juni 2026,
sechs Monate; Steiermark 100,00/100,01 Euro, 5./6. Februar 2024, Verjährung 2029; Tirol 31. März/1. April 2022; Vorarlberg 1./2. Juli 2026,
1./2. Juni 2029. Tirol §§ 54, 55; der Fall `WildschadenVerbiss`.


## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | Kopf von `VbgJagdG/Wildschaden.lean` berichtigt, § 69 Abs 7 unter „Nicht modelliert“ (Wirkung offen). |
| 3.1 | § 62 Abs 4 im Docstring von `haftet` und unter „Nicht modelliert“ genannt. |
| 3.2 | Docstring von `haftet` nennt, dass die 100-Euro-Grenze dort nicht geprüft ist. |
| 3.3 | Schriftform beim sonstigen Nachweis als Lesart mit Gegenlesart ausgewiesen (`formGenuegt`). |
| 3.4 | „sowie“ als Lesart mit Gegenlesart ausgewiesen (`baumschutzGenuegt`). |
| 4.1 | Satznummer auf Satz 5 berichtigt. |
| 4.2 | Beide Sätze als ausgewiesen gekennzeichnet, auch in der Modultabelle. |
| 4.3 | Frage um Kirrung und Umfriedung ergänzt. |
| 4.4 | Befund nennt die unverschuldete Verhinderung. |
| 4.5 | Docstrings von `schlichterRechtzeitig`, `ernteanzeigeRechtzeitig` und `bis` ergänzt. |
| 4.6 | Docstring von `ersatz` nennt die Annahme zum forstlichen Bewuchs. |
