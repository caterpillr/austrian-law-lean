# Review: Befristungen im Verkehrsrecht, Rechtsprechungsabschnitte und Nachträge (SeilbG, GütbefG, SchFG)

Geprüft: die Abschnitte „## Rechtsprechung“ der Module `SeilbG/Konzession`, `GuetbefG/Gueltigkeitsdauer` und
`SchFG/Befaehigung` gegen die gespeicherten RIS-Trefferlisten und Dokumente; die Nachträge zum Übergang (§§ 120, 121
SeilbG, §§ 44, 156 SchFG, § 26 GütbefG), `einstellungsFolge` und die Befundtexte gegen den Gesetzeswortlaut. Nur gelesen,
nicht gebaut, keine neue Abfrage. Quelle: gespeicherte RIS-Seiten, abgerufen am 22. 12. 2026 (die Gesetzestexte und die
Liste zur Norm ‚SeilbG‘ aus dem Abruf vom 21. 12. 2026).

## Klasse 1 (Ungleichungen, Rundung)

Keine Funde. In `einstellungsFolge` ist `n < ende` die richtige Seite; bei `ende ≤ n` stimmen die Ergebnisse unter beiden
Lesarten (auch für `n` zwischen `ende` und `ende + 3`). `einstellung_lesarten_offen` hat die nötige Hypothese `ende ≤ n`;
die Beispiele `(.gewaehrt 9)` und `(.gewaehrt 10)` liegen auf beiden Seiten der Grenze.

## Klasse 2 (Widerspruch zum Beleg)

1. `GuetbefG/Gueltigkeitsdauer.lean`, Z. 23–24: „§ 5 (65 Treffer, gelesen die der zehn neuesten Entscheidungen)“.
   Gelesen wurde je Entscheidung nur **ein** Rechtssatz. Laut Trefferliste haben fünf der zehn mehr: Ra 2023/03/0150
   elf, Ro 2023/11/0011 sieben, Ra 2022/03/0038 fünf, Ra 2015/03/0018 und Ro 2015/03/0017 je zwei; die übrigen fünf haben
   einen. Von 32 Rechtssätzen dieser zehn Entscheidungen sind also 10 gelesen, 22 nicht. Die Trefferliste enthält keinen
   Rechtssatztext. Vorschlag: „65 Treffer; von den zehn neuesten Entscheidungen je ein Rechtssatz gelesen“ (oder die
   übrigen 22 nachlesen).

## Klasse 3 (überzogen)

2. `SeilbG/Konzession.lean`, Z. 34: „Zum Verlängerungsverfahren nach § 28 gibt es eine Entscheidung …“. Gesucht wurde nur
   in den VwGH-Rechtssätzen zur Norm; Entscheidungstexte wurden nicht durchsucht, andere Gerichte nicht abgefragt (steht
   zwei Sätze davor). „Es gibt eine“ behauptet den Bestand. Vorschlag: „Unter diesen Rechtssätzen betrifft eine
   Entscheidung das Verlängerungsverfahren nach § 28: die Parteistellung, keine Frist …“.

## Klasse 4 (Unschärfen)

3. `GuetbefG/Gueltigkeitsdauer.lean`, Z. 27 und 57: Der gelesene Entscheidungstext Ro 2023/11/0011 (14. 2. 2024) gibt
   § 5 Abs 1a in einer früheren Fassung wieder: „alle fünf Jahre ab Erteilung der Konzession“. „Nichts zum Nachweis alle
   zehn Jahre“ stimmt, aber „frühere Fassungen … (nicht geprüft)“ könnte diesen Fund nennen: Für ältere Konzessionen galt
   demnach zeitweise ein Fünfjahresabstand (ab wann und bis wann, ist nicht geprüft).
4. `SchFG/Befaehigung.lean`, Z. 17–18: „zu den Wörtern ‚Schifffahrtsgesetz‘ und ‚Befähigungszeugnis‘ (keine Treffer)“ war
   eine gemeinsame Suche (UND). Vorschlag: „zu beiden Wörtern gemeinsam“.
5. `SeilbG/Konzession.lean`, Z. 30: „Abgefragt am 22. Dezember 2026 … (zwanzig Treffer)“: Die Liste wurde am
   21. 12. 2026 abgefragt, die zwanzig Rechtssätze am 22. 12. 2026 gelesen.
6. `SeilbG/Konzession.lean`, Z. 79–81: § 121 Abs 1 hemmt „bis zum 30. April 2020“; Abs 3 erlaubt, diesen Zeitpunkt durch
   Verordnung bis längstens 31. Dezember 2021 zu verlängern. Beides fehlt; ob eine solche Verordnung erging, ist nicht
   geprüft. Der Vorbehalt („gelten nicht für Fristen, die davon betroffen sind“) ist sonst richtig.

## Ohne Befund

* **Ra 2018/03/0118:** Das Zitat »…« stimmt wörtlich mit dem Rechtssatz L02 überein; ECLI, Datum (21. 1. 2019) und die
  Einordnung (Parteistellung im Verlängerungsverfahren, keine Frist; der Volltext enthält keine Aussage zu einer Frist des
  Moduls) passen.
* **SeilbG, zwanzig Rechtssätze:** Alle liegen gespeichert vor; keiner betrifft die modellierten Fristen der §§ 27 Z 2,
  28 Abs 1, 3, 4 oder 49a.
* **SchFG:** keine Treffer zu § 125 (beide Schreibweisen, Rechtssätze und Texte); 16 Rechtssätze, keiner nennt § 10 oder
  § 125; 10 Entscheidungstexte, alle zu Entscheidungen aus diesen Rechtssätzen.
* **GütbefG:** Trefferzahlen 65, 0 (§ 7a), 1 (§ 7b), 4 (§ 26), 95 und 41 stimmen; die Aussage zu den Texten sagt, dass
  nur ein Teil angesehen wurde; die Justiz-Suche steht mit ihrem Vorbehalt da.
* **Übergang:** § 120 Abs 1 SeilbG, § 44 SchFG, § 156 (Abs 1, 3, 6, 7) SchFG und § 26 (Abs 1, 3, 5, 10, 11) GütbefG sind
  dem Wortlaut entsprechend genannt.
* **Befundtexte und Modultabellen:** Die Hinweise „entfaltet nur die Definition“ treffen zu; die genannten Sätze gibt es.

Nicht geprüft: Kompilieren, `stand/`, unveränderte Teile der Module außerhalb dieses Auftrags.

Inoffiziell, keine Rechtsauskunft.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2: Umfang der gelesenen Rechtssätze zu § 5 GütbefG | Kopf geändert: je ein Rechtssatz der zehn neuesten Entscheidungen, die weiteren nicht gelesen. |
| Klasse 3: ‚gibt es eine Entscheidung‘ | Auf die gelesenen Rechtssätze eingeschränkt. |
| Klasse 4: frühere Fassung von § 5 Abs 1a | Unter ‚Nicht modelliert‘ genannt. |
| Klasse 4: Wortsuche zum SchFG | ‚gemeinsam‘ ergänzt. |
| Klasse 4: Abfrage- und Lesedatum SeilbG | Beide Daten genannt. |
| Klasse 4: § 121 SeilbG | Ende der Hemmung und Verordnungsermächtigung ergänzt. |

Nachgetragen: Auch die Entscheidungstexte zum SeilbG wurden durchsucht (Umfang im Kopf von `SeilbG/Konzession`), ohne Fund zu den
modellierten Fristen. In der Schlussdurchsicht ergänzt: ‚auf ein Jahr verlängert‘ (§ 28 Abs 3 SeilbG) als Lesart gekennzeichnet;
zu § 125 Abs 2 SchFG angegeben, dass Anlässe verschiedener Ziffern zusammenzählen und alle nach dem 17. Jänner 2022 liegen.
