# Semantisches Review: TWFG 1991, §§ 19 bis 21, 27 und 28

Stand 29. 12. 2026. Unabhängige Gegenprüfung des aktuellen Codes (die Korrekturen der früheren Runde waren nicht nachgeprüft).
Keine Rechtsauskunft.

Geprüft: `AustrianLawLean/TirWFG/Ansuchen.lean`, `Mietzins.lean`, `Sanierungsmiete.lean`, `AustrianLawLean/Fragen/TirWFGMiete.lean`,
dazu `TirWFG/Altfoerderungen.lean` (§ 45), soweit benutzt. Zuerst wurden Gesetzestext, Fragen und Signaturen gelesen und die
Antworten notiert, erst danach die Definitionen. Gebaut wurde nicht; die Gegenbeispiele sind aus den Definitionen abgelesen.

Die Grenztage (Errichtung, Erwerb 3. 4. 2026, § 15 ab 1. 2. 2027, Grundkosten 3/4/4/6 %, 6 und 5 von 8) stimmen mit der eigenen
Rechnung überein. Zu §§ 13, 30 und 43a („ohne Wirkung auf die neuen Funktionen“) kein Widerspruch.

Rechtsprechung nachgefragt (Justiz): `TWFG §20`, `§21` ohne Treffer, `TWFG §28` **ein Treffer** (RS0133478, 5 Ob 10/20m).

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine.

## Klasse 2 (sachlicher Widerspruch)

### 2.1 § 28 Abs 2: Die Prüfung durch das Land fehlt (`Sanierungsmiete.alleGebunden`)

RS0133478 (OGH 5 Ob 10/20m, 14. 1. 2021, ECLI:AT:OGH0002:2021:RS0133478): »Eine wirksame Vereinbarung nach § 28 Abs 2 TWFG ist
erst nach Prüfung des Förderungsbegehrens durch das Land möglich.« Im Anlassfall waren drei Viertel erreicht (76,34 %), die
Zustimmungen aber vor der Förderungszusage eingeholt; die Vereinbarung war gegenüber den Antragstellerinnen unwirksam.

Im Modell hat `Vereinbarung` dafür kein Feld: `alleGebunden musterVereinbarung = some true`, gleich wann zugestimmt wurde. Die Frage
`frage_drei_viertel` antwortet „Ja“ ohne diese Voraussetzung, der Befund „Drei Viertel … genügen“ ist zu weit, und der Modulkopf
sagt „Für § 28 wurde keine eigene Abfrage gemacht“.

**Vorschlag:** Pflichtfeld `nachPruefungDurchDasLand : Bool` (die Zustimmungen wurden nach der Prüfung des Förderungsbegehrens
abgegeben), `false` ergibt `some false`; ein Rechtssatzsatz mit ECLI und ein Beispiel; Abschnitte `## Rechtsprechung` und
`## Spannungen` (Art Ergänzung: Der Wortlaut nennt die Voraussetzung nicht); Frage und Befund ergänzen; Prüfblatt Teil 3 berichtigen.
Der Entscheidungstext hält außerdem fest, dass § 28 TWFG auch für Objekte gilt, die dem WGG unterliegen (Rz 19, 23); das kann in die
Annahmen.

### 2.2 § 28 Abs 2: „nicht alle gebunden“, obwohl alle zugestimmt haben (`alleGebunden`)

`alleGebunden { musterVereinbarung with zustimmend := 8, vorhabenLitAbisE := false } = some false`, ebenso mit
`belastungNachAufteilung := false`. Der Docstring fragt „Sind alle Mieter gebunden?“. Haben alle zugestimmt, sind sie aus der
eigenen Vereinbarung gebunden (Abs 1 lässt sie zu); Abs 2 regelt nur die Bindung auch ohne Zustimmung aller.

**Vorschlag:** Bei `zustimmend = vermietet` und nicht erfüllten Bedingungen des Abs 2 `none` (Einzelvereinbarungen, Abs 1 nicht
modelliert). Die bestehenden Sätze bleiben gültig. Zusammen mit 2.1 im Docstring sagen, worauf sich `some false` bezieht.

### 2.3 § 45 Abs 9: Altförderung der Sanierung fällt aus § 27 Abs 3 heraus (`Mietzins.hauptmietzins`)

§ 45 Abs 9 wendet § 27 Abs 3, 5, 6 und 7 ausdrücklich auch auf Vorhaben mit Förderung nach dem **Wohnhaussanierungsgesetz** an.
Der Zweig `!l.errichtungOderErwerb → .keinErrichtungsfall` steht aber vor der Neuvermietung und gilt auch für Altförderungen:
`hauptmietzins { musterLage with altesGesetz := some .wohnhaussanierung, errichtungOderErwerb := false,
neuvermietungOderEintritt := true } = .keinErrichtungsfall`. Nach Abs 9 mit § 27 Abs 3 Satz 2 gilt § 46 MRG. Eine Förderung nach
dem Wohnhaussanierungsgesetz ist typischerweise gerade keine Errichtungs- oder Erwerbsförderung.

**Vorschlag:** `.keinErrichtungsfall` nur für `altesGesetz = none`. Für Gesetze des Abs 9 kommt nach `.wgg` die Neuvermietung
(`.mrg46`), sonst `.altesRecht`. Ein Beispiel dazu; die Annahme „eine bloße Sanierungsförderung genügt nicht“ auf Förderungen
nach dem Gesetz von 1991 beschränken.

## Klasse 3 (überzogene Behauptungen)

Keine über 2.1 hinaus.

## Klasse 4 (kleinere Unschärfen)

1. `Mietzins.Lage` unterscheidet Wohnung und Geschäftsraum nicht. § 27 Abs 3 Satz 2 und Abs 6 sprechen nur von Wohnungen (Abs 1 und 7
   auch von Geschäftsräumen); für einen Geschäftsraum wäre `.mrg46` falsch. Vorschlag: unter „Annahmen“ sagen, dass `Lage` eine
   Wohnung beschreibt, und Geschäftsräume unter „Nicht modelliert“ führen.
2. Docstrings in `Mietzins`: `nicht_mehr_gefoerdert` sagt „gleich was sonst vorliegt“, setzt aber Stichtag und Abs 9 voraus;
   `neuvermietung_mrg` nennt die Voraussetzungen „Errichtung oder Erwerb“ und „Gesetz von 1991 oder Abs 9“ nicht. Auch die Antwort zu
   `frage_neuvermietung` gilt nur für Errichtungs- und Erwerbsförderung.
3. `Ansuchen.zeitraumZulaessig .letzteDreiJahre false false true = some true`: Abs 5 nennt die drei Jahre für Fälle nach Abs 4
   lit a und b, nicht für Land- und Forstwirte (lit c). Vorschlag: wie bei den drei Monaten `none`, oder die Lesart („insbesondere“)
   im Docstring nennen.
4. `Ansuchen.zusatzRueckzahlungHoechstens`: Nicht gesagt ist, welcher Tag `stichtag` ist (Zusicherung oder Kündigung). Die Bedingung
   steht in der Zusicherung (§ 20 Abs 3), also sollte es deren Tag sein.
5. `Sanierungsmiete.erhoehungHoechstens` hat keine Eingaben für geförderte Sanierung und Altförderung und antwortet auch dort,
   wo `alleGebunden` `none` sagt. Unter „Annahmen“ nennen, dass es eine Vereinbarung nach Abs 1 oder 2 voraussetzt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Pflichtfeld `nachPruefungDurchDasLand`, Satz `vor_pruefung_keine_bindung`, Abschnitte Rechtsprechung und Spannungen, Frage, Befund, Prüfblatt angepasst |
| 2.2 | Haben alle zugestimmt und fehlen Voraussetzungen des Abs 2, ist das Ergebnis `none`; Bedeutung von `some false` genannt |
| 2.3 | `keinErrichtungsfall` nur beim Gesetz von 1991; Beispiel zur Wohnhaussanierung ergänzt |
| 4.1 bis 4.5 | Geschäftsräume unter „Nicht modelliert“; Docstrings, Zählung zu Abs 5, Stichtag zu § 20 Abs 3 und Voraussetzung der Obergrenze genannt |
