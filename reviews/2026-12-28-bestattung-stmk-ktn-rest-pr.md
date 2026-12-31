# Semantische Prüfung: Bestattung Steiermark und Kärnten (Rest), Durchgang vor dem PR (28. 12. 2026)

Inoffiziell, keine Rechtsauskunft.

Geprüft: `AustrianLawLean/StmkLBG/{Anzeige,Friedhof,Ueberfuehrung,Grab,Totenbeschau}.lean`,
`AustrianLawLean/KtnBStG/{Anlagen,Anzeige,Grab,Totenbeschau,Bestimmung}.lean`,
`AustrianLawLean/Fragen/BestattungStmkKtnRest.lean` und die neue Zeile in `site/befunde.md`, gegen die gespeicherten
RIS-Seiten (Gesetzesnummern 20000024 und 10000046, samt den gespeicherten Altfassungen). Kein Build, kein RIS-Abruf. Die
Fragen wurden zuerst allein aus dem Normtext beantwortet. Die Korrekturen aus den beiden früheren Reviews sind im Code
umgesetzt und treffen den Text; neu ist dazu nichts außer den Punkten unten.

## Klasse 1: falsches Ergebnis

### 1. K-BStG: Die Umbettung bei Auflassung ist nicht entfallen

* **Stellen:** `site/befunde.md` (Eintrag „Kärnten verlangt seit August 2019 keine Umbettung mehr“);
  `KtnBStG/Anlagen.lean` Zeile 80 (Befund), 348 bis 363 (`umbettungNachAuflassung`, `umbettungspflicht_entfallen`);
  `Fragen/BestattungStmkKtnRest.lean` Zeile 55 (Antwort von `frage_ktn_umbettung_alt`).
* **Wortlaut, § 20 Abs 8 geltende Fassung:** „Der Rechtsträger einer Bestattungsanlage oder dessen Rechtsnachfolger hat
  im Falle der Auflassung oder Stilllegung der Bestattungsanlage sowie des Erlöschens des Rechts zur Verwendung der
  Bestattungsanlage (§ 21) für eine ordnungsgemäße Bestattung der Leichenreste und eine ordnungsgemäße Beisetzung der
  Aschenreste (Urnen) in einer anderen Bestattungsanlage zu sorgen. Kommt der Rechtsträger oder dessen Rechtsnachfolger
  seiner Verpflichtung nicht nach, hat ihm der Bürgermeister dies mit Bescheid aufzutragen.“
* **Gegenbeispiel:** Ein Friedhof wird am 1. März 2026 aufgelassen, die letzte Erdbestattung war 2020. Die Leichenreste
  sind in eine andere Anlage zu bringen; tut der Rechtsträger nichts, muss der Bürgermeister es ihm auftragen. Die Seite
  sagt dagegen „keine Umbettung mehr“, `umbettungNachAuflassung` gibt `some false`. Das Modul selbst rechnet in
  `sorgeFuerReste` das Gegenteil (`bescheidAnRechtstraeger`, `buergermeister`).
* Entfallen ist nur die alte Gestalt der Pflicht (Anordnung durch den Bürgermeister auf Kosten des Rechtsträgers, nur bei
  Erdbestattungen der letzten 20 Jahre). Die Altfassung Abs 8 betraf nur später freigelegte Reste; die neue Pflicht
  erfasst alle Leichenreste schon bei der Auflassung.
* **Vorschlag:** Befund etwa so: „Kärnten: Bei der Auflassung eines Friedhofs muss seit August 2019 der Rechtsträger die
  Leichenreste und Urnen in eine andere Anlage bringen, ohne Rücksicht auf das Alter der Gräber; sonst trägt es ihm der
  Bürgermeister auf. Bis 31. Juli 2019 hatte der Bürgermeister die Umbettung nur für die Bestattungen der letzten 20 Jahre
  anzuordnen.“ Antwort der Frage und Befund im Modulkopf ebenso; `umbettungspflicht_entfallen` und die Definition auf „die
  Anordnung nach Abs 7 alter Fassung“ benennen oder ab 1. August 2019 `none` geben (dann auf Abs 8 verweisen). Die
  Modultabelle nachziehen.

## Klasse 2: Widerspruch

### 2. § 20 Abs 6 steht als nicht modelliert, ist aber modelliert

* **Stelle:** `KtnBStG/Anlagen.lean` Zeile 108: `@nicht-modelliert 10000046/p20/abs6: … in diesem Paket nicht modelliert`.
* `KtnBStG/Grab.lean` bildet Abs 6 ab (`verweigern` für Satz 1 und 3, `weiterbetriebImRahmen` für Satz 2).
* **Vorschlag:** Die Zeile streichen und die Tags `@key 10000046/p20/abs6` an die beiden Definitionen setzen.

## Klasse 3: fehlender Fall oder zu weit

### 3. § 31 StLBG bei behördlich angeordneter Enterdigung

* **Stelle:** `StmkLBG/Ueberfuehrung.lean` Zeile 236, `enterdigungRegelgerecht`.
* **Wortlaut:** § 29 Abs 1: „ausgenommen hievon sind behördlich angeordnete Enterdigungen“; § 31: „ist zugleich mit der
  Bewilligung zur Enterdigung auch die Bewilligung zur Überführung … zu erteilen“.
* **Gegenbeispiel:** Ein Gericht ordnet die Enterdigung an, die Leiche wird überführt, der Sarg steht bereit und sie wird
  sofort aufgenommen. Eine Enterdigungsbewilligung gibt es nicht, mit `zugleichBewilligt = false` sagt die Funktion
  `some false` (nicht regelgerecht).
* **Vorschlag:** Eingabe `behoerdlichAngeordnet`; dann entfällt die Gleichzeitigkeit oder das Ergebnis ist `offen`.

### 4. Befund zur Wohnungsinhaberin ohne die Ausnahme

* **Stelle:** `StmkLBG/Anzeige.lean` Zeile 70: „Bei einer Haushaltsperson tritt die Anzeigepflicht der Wohnungsinhaberin
  zurück“.
* **Wortlaut, § 4 Abs 3 lit a:** „als eine in der Reihenfolge früher genannte Person nicht vorhanden ist oder zur
  unverzüglichen Anzeigeerstattung nicht in der Lage ist“.
* **Gegenbeispiel:** Der Haushaltsangehörige ist da, aber selbst im Spital: Dann muss die Wohnungsinhaberin anzeigen.
  Definition und Satz (`faehig`) sind richtig.
* **Vorschlag:** „Kann eine Person aus dem Haushalt unverzüglich anzeigen, muss es die Wohnungsinhaberin nicht.“

### 5. „Genügt die Anzeige“ ohne den Vorbehalt

* **Stelle:** `StmkLBG/Friedhof.lean` Zeile 53 (Befund).
* **Wortlaut, § 40 Abs 4:** „ist unbeschadet sonstiger gesetzlicher Erfordernisse der Bezirksverwaltungsbehörde
  anzuzeigen.“
* **Gegenbeispiel:** Eine neue Halle, die nach anderem Recht (etwa Baurecht) eine Bewilligung braucht: Die Anzeige allein
  genügt nicht.
* **Vorschlag:** „Seit 27. Februar 2026 braucht eine neue Aufbahrungshalle nach diesem Gesetz nur noch eine Anzeige;
  andere Erfordernisse bleiben.“

## Klasse 4: kleinere Unschärfen

6. **`frage_ktn_metallsarg`** (Fragen, Zeile 32): Die Antwort beginnt mit „Ja“, der Satz setzt `dicht`,
   `zerfallNichtBehindert` und `gefahrlos = ja` voraus; § 23 Abs 1 verlangt, dass der Sarg den Zerfall nicht behindert.
   Vorschlag: „Ja, wenn er dicht schließt, den Zerfall nicht behindert und ungefährlich ist.“
7. **Antworten ohne Land:** Totgeburt, Urne, Umbettung, Ausschluss und Behandlungsbericht nennen das Land nur in der
   Frage. Vorschlag: je „In der Steiermark …“ bzw. „In Kärnten …“ in der Antwort.
8. **Tags weiter als die Funktion:** `@key 10000046/p5` (`KtnBStG/Anzeige.lean` Zeile 118) deckt den ganzen § 5,
   `berichtRechtzeitig` prüft nur die Frist „vor der Ausstellung“ (nicht Anforderung, Inhalt, „unverzüglich“).
   `@key 10000046/p11/abs3` (Zeile 191) deckt auch Satz 2 und 3, die der Kopf als nicht modelliert nennt. Vorschlag:
   satzgenaue Schlüssel und `@nicht-modelliert` für den Rest. Ebenso ohne Zuordnung: § 17 Abs 5 Satz 1 und 3 K-BStG.
9. **`StmkLBG/Anzeige.lean` Zeile 79:** „§ 5 Abs 1 Satz 1 im Übrigen (Unentgeltlichkeit)“, von Satz 1 ist aber nichts
   modelliert (auch nicht die Pflicht, den Schein unverzüglich zu übermitteln). Vorschlag: „§ 5 Abs 1 Satz 1“.
10. **`KtnBStG.Anlagen.verwendungZulaessig`** gibt `true` allein nach § 21 Abs 3, auch wenn ein Bescheid nach § 24 Abs 2
    die Verwendung untersagt. Vorschlag: im Docstring „Ja heißt nur: § 21 steht nicht entgegen“.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Umbettung | Befund, Frage und Befunde-Seite neu; `umbettungAnordnungAlt` gibt ab August 2019 `none`, Abs 8 ist im Kopf zitiert. |
| 2 § 20 Abs 6 | Zeile gestrichen, Schlüssel an beiden Definitionen in `KtnBStG.Grab`. |
| 3 Angeordnete Enterdigung | Neue Eingabe `behoerdlichAngeordnet`; mit geplanter Überführung `none`. |
| 4, 5 Befunde | Umformuliert. |
| 6, 7 Antworten | Bedingungen und Land ergänzt. |
| 8 Schlüssel | Satzgenau; offene Sätze unter `@nicht-modelliert`. |
| 9, 10 Kopf und Docstring | Berichtigt. |
