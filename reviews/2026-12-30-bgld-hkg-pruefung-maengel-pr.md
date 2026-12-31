# Zweitprüfung: Bgld. HKG, Überprüfung, Mängelbehebung und Strafen (30. 12. 2026)

Gegenstand: `AustrianLawLean/BgldHKG/Ueberpruefung.lean`, `Maengel.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/HeizungBurgenland.lean` gegen §§ 23, 25 bis 28, 30, 32, 35, 47, 51, 54, 56 in der geltenden Fassung.

Vorgehen: zuerst eigene Antworten aus Gesetzestext und Fragen, dann Vergleich mit den Definitionen. Die Beispiele unten sind aus den Definitionen abgelesen, nicht ausgeführt; der Build wurde nicht geprüft.

**Ergebnis: kein Fund der Klasse 1 oder 2.** Die Antworten der sieben Fragen, die Abstände, Schwellen, Fensterbreiten und Fristenden stimmen mit dem Text überein.

## Funde

### 1 (Klasse 3): Höchstfrist für andere Mängel zählt ab Feststellung, § 32 Abs 2 nennt keinen Beginn
`Maengel.sanierungsfrist` (Zweig `.sonstiger`), `gesetzteFristZulaessig`. Wortlaut Abs 2: „innerhalb einer acht Wochen nicht überschreitenden Frist zu beheben“. „ab dem Zeitpunkt der Feststellung“ steht nur in Abs 1.
Eingabe: `gesetzteFristZulaessig (sanierungsfrist .sonstiger 20000 false ⟨2027,1,4⟩) ⟨2027,3,2⟩ = some .nein`. Wird die Frist erst nach dem 4. Jänner gesetzt, kann sie dem Wortlaut nach später enden.
Kleinste Änderung: die Lesart (Beginn mit der Feststellung) unter den Wortlautfragen und im Docstring nennen.

### 2 (Klasse 3): Verspätet veranlasste Überprüfung ist sicher straffrei
`Strafen.pruefungUebertretung`. § 51 Abs 1 Z 20: „… nicht veranlasst“; Z 30 sagt dagegen „nicht oder nicht rechtzeitig veranlasst“.
Eingabe: `pruefungUebertretung .einfach true ⟨2027,1,1⟩ = .nein`, auch wenn erst ein Jahr nach Fristablauf veranlasst wurde. Ob `veranlasst` „überhaupt“ oder „rechtzeitig“ heißt, steht nirgends.
Kleinste Änderung: Docstring („überhaupt veranlasst“) und eine Wortlautfrage zum verspäteten Veranlassen; oder dafür `.offen`.

### 3 (Klasse 3): Welche „festgesetzte Frist“ Z 27 meint, ist eine ungenannte Lesart
`Strafen.mangelUebertretung`. Eine Frist setzen die Prüfberechtigten (§ 32 Abs 1), dazu kommen Nachfrist (Abs 4 Z 2) und Bescheidfrist (Abs 5a).
Eingabe: Frist im Prüfbericht 1. März, Nachfrist bis 29. März, saniert am 20. März: mit `frist = some ⟨2027,3,1⟩` kommt `.ja`.
Kleinste Änderung: im Docstring sagen, dass `frist` die erste Frist nach Abs 1 oder 2 ist, und die Frage zu Nachfrist und Bescheid unter den Wortlautfragen nennen.

### 4 (Klasse 3): Einzelraumheizgerät mit umfassender Erstprüfung
`Ueberpruefung.erstUmfassend`: `erstUmfassend .einzelraum 8000 true ⟨2027,1,1⟩ = some true`. § 26 Abs 1 und 2 regeln die Erstprüfung dieser Geräte eigens, ausdrücklich ohne Prüfung der Emissionsgrenzwerte; §§ 28 und 29 gelten nach § 26 Abs 3 sinngemäß nur für Geräte, die mehrere Aufstellungsräume beheizen.
Kleinste Änderung: für `.einzelraum` `none`.

### 5 (Klasse 3): `strafrahmenCent` sagt für „keine Strafe“ und „unbekannt“ dasselbe
`strafrahmenCent .nein false = none` und `strafrahmenCent .offen true = none`. Der Fund F11 der ersten Prüfung nannte das; geändert wurden nur Parametername und Docstring.
Kleinste Änderung: eigener Ergebnistyp (`keine`, `bis 720000`, `offen`) oder `Option (Option Nat)`.

### 6 (Klasse 4): Antwort zu `erneuern` kürzt die Voraussetzungen der drei Jahre
`Fragen.HeizungBurgenland.erneuern`: „wenn … die Werte nur mäßig überschritten sind“. Lit a erlaubt bis 100% bei den Emissionen (das Doppelte des Grenzwerts) und 20% bei den Abgasverlusten; lit b (besonders berücksichtigungswürdige persönliche Gründe) fehlt, ebenso „kein Rechtsanspruch“.
Kleinste Änderung: „wenn … die Grenzwerte für Emissionen um höchstens 100% und für Abgasverluste um höchstens 20% überschritten sind oder besondere persönliche Gründe nachgewiesen werden; einen Anspruch darauf gibt es nicht“.

## Erste Prüfung (`reviews/2026-12-30-bgld-hkg-pruefung-maengel.md`)

Die angegebenen Änderungen zu F1 bis F10 und F12 bis F14 stehen im Code. F11 ist nur zum Teil erledigt (Fund 5 oben).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Zählung ab Feststellung bei § 32 Abs 2 als Lesart im Docstring und unter den Wortlautfragen genannt, mit Beispiel. |
| 2 | `pruefungUebertretung` hat die Eingabe `verspaetet`; verspätet veranlasst ist `offen`. Wortlautfrage ergänzt. |
| 3 | `mangelUebertretung` hat die Eingabe `spaetereFrist`; nach der ersten, aber innerhalb der späteren Frist saniert ist `offen`. Wortlautfrage ergänzt. |
| 4 | `erstUmfassend` gibt für Einzelraumheizgeräte `none`, mit Begründung und Beispiel. |
| 5 | Eigener Ergebnistyp `Strafrahmen` (`bis`, `keine`, `offen`). |
| 6 | Antwort zu `erneuern` nennt beide Grenzen, lit b und das Fehlen eines Anspruchs. |
