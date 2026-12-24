# Seite „Körperschaften und Gesellschaften, die das Gesetz schafft“

Neu: `koerperschaften.html` mit `site/koerperschaften.md`, `site/koerperschaften.json`, `tools/koerperschaften.py`, Prüfung
`verify/koerperschaften_gate.py` samt Selbsttest (in `verify/check_sources.sh`), Menü, Inhaltsverzeichnis und Verweis in
„Über das Projekt“.

## Summen (aus den Daten gerechnet)

| Gruppe | Arten | gezählte Einrichtungen | Arten ohne Zahl |
|---|---|---|---|
| Körperschaften öffentlichen Rechts | 63 | 2 280 (davon 2 092 Gemeinden) | 18 |
| Anstalten und andere juristische Personen öffentlichen Rechts | 32 | 59 | 0 |
| Stiftungen und Fonds | 39 | 70 | 2 |
| Gesellschaften, die das Gesetz errichtet | 26 | 26 | 0 |
| Gesellschaften, zu deren Gründung das Gesetz ermächtigt | 16 | 16 | 0 |
| zusammen | 176 | 2 451 | 20 |

## Suchwege und Trefferzahlen

Volltextsuche im RIS, geltendes Recht am 24. 12. 2026, alle Ergebnisseiten; Treffer als Bund/Land:

- Körperschaft öffentlichen Rechts 84/90; des öffentlichen Rechts 85/52; Körperschaften öffentlichen Rechts 99/96; des
  öffentlichen Rechts 144/22; öffentlichen Rechtes 8/26; des öffentlichen Rechtes 17/25; öffentlich-rechtliche
  Körperschaft 6/4; Körperschaft eigener Art 0/0
- Anstalt öffentlichen Rechts 25/18; des öffentlichen Rechts 4/0; öffentlich-rechtliche Anstalt 0/0; Anstalt mit eigener
  Rechtspersönlichkeit 0/0
- Stiftung öffentlichen Rechts 1/0; des öffentlichen Rechts 3/0; Fonds und „eigene Rechtspersönlichkeit“ 26/18; Fonds mit
  eigener Rechtspersönlichkeit 6/58; Fonds öffentlichen Rechts 4/3
- eigene Rechtspersönlichkeit 95/85; juristische Person öffentlichen Rechts 7/1; des öffentlichen Rechts 25/8;
  Dienstleistungsunternehmen des öffentlichen Rechts 1/0; Rechtspersönlichkeit 673/466
- „Gesellschaft mit beschränkter Haftung“ und „errichtet“ 37/2; „ermächtigt“, „Gesellschaft“, „zu gründen“ 32/3; „zu
  errichten“ und GmbH 20/1; Gesellschaft „wird gegründet“ 0/0; Aktiengesellschaft „wird errichtet“ 0/0; Errichtungsgesetz
  55/2; sui generis 10/0; GmbH und „wird ermächtigt“ 24 (ohne Trennung)
- Gesellschaft öffentlichen Rechts 1/0 (Spanische Hofreitschule); des öffentlichen Rechts, öffentlichen Rechtes und
  öffentlich-rechtliche Gesellschaft 0/0

Die Treffer wurden nach Stellen mit Rechtsform, Errichtung oder Gründung ausgezogen und diese gelesen, **nicht jeder
Volltext ganz**. Jedes wörtliche Zitat in den Daten wird beim Erzeugen gegen den Text der Bestimmung geprüft; die
Prüfung im Repo prüft die Zitate nicht gegen das RIS.

## Grenzfälle und Entscheidung

1. Universitäten: juristische Personen öffentlichen Rechts, nicht „Körperschaft“ (§ 4 UG) → zweite Gruppe.
2. Spanische Hofreitschule: „Gesellschaft öffentlichen Rechts“ → bei den errichteten Gesellschaften, als Ausnahme benannt.
3. Ermächtigung statt Anordnung (etwa Austro Control, Bundesbeschaffung, Nationalparkgesellschaften) → eigene Gruppe.
4. ÖBAG und ABBAG (Umwandlung angeordnet), Austria Wirtschaftsservice (Verschmelzung zur Neugründung) → errichtet.
5. ÖBB-Infrastruktur: angeordnet war die „ÖBB-Infrastruktur Betrieb AG“; heutiger Name mit Hinweis. ÖBB-Traktion nicht
   aufgenommen (Bestand unbestätigt).
6. Rotes Kreuz (Gesetz nennt keine Körperschaft) und Akademie der Wissenschaften (keine Grundlage gefunden) fehlen.
7. Wiener Zeitung, ORF-Beitrags Service, Oesterreichische Nationalbank: Das geltende Gesetz gründet sie nicht → fehlen.
8. Post und Telekom Austria, Postsparkasse, Brenner-Gesellschaften, Arsenal, BIG, Versöhnungs- und Entschädigungsfonds,
   Agrarkontroll-GmbH, COFAG: Bestand, Rechtsform oder geltende Grundlage unbestätigt → fehlen.
9. Kirchen: Zahl 16 und Körperschaftsstatus aus der Liste des Bundeskanzleramts; wörtlich belegt ist der Status nur für die
   im Islamgesetz und im Israelitengesetz genannten.
10. Wiener Tourismusverband (Rechtspersönlichkeit ohne Bezeichnung der Rechtsform), OÖ-Gesellschaft der Sozialhilfeverbände
    (§ 54 Oö. SHG), Dachverbands-IT (§ 31b ASVG): nicht gezählt.

## Zahlen und Adressen

- Gemeinden 2 092: Statistik Austria, „Regionale Gliederungen“, erstellt am 29. 6. 2026, abgerufen am 24. 12. 2026.
- Kirchen und Religionsgesellschaften 16: Bundeskanzleramt, Kultusamt, abgerufen am 24. 12. 2026.
- Webadressen wurden einmal abgerufen. Ohne Adresse, wo die Seite nicht erreichbar war, eine Wartungsseite zeigte oder die
  Zugehörigkeit nicht klar war (etwa BUAK, Diplomatische Akademie, Mobilitätsgesellschaft Burgenland, mehrere Fonds).

## Nicht geprüft

- Kein Lean-Bau, daher kein Bau der Webseite mit Astro, keine Link- und Seitengrößenprüfung und keine Sichtprüfung im
  Browser. Geprüft: Erzeugen der Seitendaten (`site/build.py --daten`), `verify/check_sources.sh --ohne-tests`, die
  Selbsttests zu Körperschaften, Gesetzesseiten, Verweisen und Rechtsprechung.
- Landesrecht ist sicher unvollständig; nennt eine Zeile nur einige Länder, ist das der Fundstand, keine Aussage über die
  anderen.
- Bestand einzelner Einrichtungen wurde am geltenden Gesetzestext geprüft, nicht im Firmenbuch.
