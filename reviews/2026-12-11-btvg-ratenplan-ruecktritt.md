# Semantisches Review vom 11. Dezember 2026: BTVG, Ratenplan und Rücktritt (Fall 3.11, Fragen „Bautraeger“)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md` („Was du lieferst“,
„Häufige Fehler“). Gegenstand: das **nicht committete Paket** auf dem Zweig `fleet/btvg-ratenplan-ruecktritt`, also die vier neuen
Dateien `AustrianLawLean/BTVG/Ratenplan.lean`, `AustrianLawLean/BTVG/Ruecktritt.lean`, `AustrianLawLean/Fragen/Bautraeger.lean`,
`AustrianLawLean/Faelle/Neubauwohnung.lean` und die Integration im `git diff` (`AustrianLawLean.lean`, `stand.json`,
`site/module.md`, `site/befunde.md`, `site/build.py`). Ein reines Review: Ich habe keine Datei des Pakets geändert. Angelegt
habe ich nur diesen Bericht und Hilfsdateien unter `paket/tmp-review/`.

## Gesamturteil: übernehmen nach Korrekturen

Der **Code hält die Regeln ein**. Es gibt kein `sorry`, `axiom`, `native_decide`, `#exit` oder `debug.*`. Die vier Module bauen
mit `--wfail`. Wertungen sind `Wertung` ohne Voreinstellung (`zusatzsicherheit`, `pruefenFoerderung`) oder mit `.offen`
(`Stand.hoherWertReicht`). Die Ergebnistypen haben eigene Offen-Ausgänge (`Ergebnis.offen`, `Verlangbar.offen`, `Zusatz.offen`,
`Ruecktritt.Ergebnis.offen`). Kein „nicht geregelt“ wird zu „eingehalten“ oder „rechtzeitig“. **Alle Wortlaute stimmen** mit den
gespeicherten RIS-Texten. Ebenso stimmen alle Rechtssätze mit RS-Nummer, Geschäftszahl und ECLI, die Prozentsätze beider Ratenpläne,
die Tabelle der Summen und alle Zahlen in Fall und Fragen.

Korrekturen braucht vor allem die **Prosa an drei Stellen**: ein Off-by-one im Befund zur Sechs-Wochen-Kappe (Fund 1), ein
Befund, der „Frist“ sagt und das Fristende meint (Fund 4), und eine Lesart zu § 10 Abs 2 lit g, die der Code anders umsetzt
als der Kopf beschreibt (Fund 2). Dazu kommen **zwei stille Annahmen** in `pruefen`: Bei Plan A fehlt die Zusatzsicherheit
(Fund 3), und die Bauabschnitte gelten als der Reihe nach erreicht (Fund 5). Außerdem fehlt eine Voraussetzung des
§ 5 Abs 3 (Fund 6).

Funde: **Klasse 1: 0. Klasse 2: 1** (Fund 1). **Klasse 3: 5** (Funde 2 bis 6). **Klasse 4: 10** (Funde 7 bis 16).

## Werkzeuge und Quellen

* **Normtexte:** Die RIS-API war für automatische Abfragen gesperrt. Als Quelle dienten die vorher gespeicherten Ausgaben von
  `tools/ris.py` in `paket/tmp-btvg/` (`p1`, `p2`, `p3`, `p4`, `p5`, `p6`, `p7`, `p9`, `p10`, `p14`: BTVG §§ 1 bis 7, 9, 10, 14,
  Fassung 11. 12. 2026). § 902 Abs 1 und 2 ABGB stammt aus `AustrianLawLean/DHG/Fristen.lean`.
* **Rechtsprechung:** `j1`, `j4`, `j5`/`j5t`, `j10`/`j10t`, `j14`/`j14t` (OGH, `Justiz`; Rechtssätze mit Wortlaut).
* **Zitatprüfung:** Das Skript `paket/tmp-review/zitate_btvg.py` vergleicht jedes „…“ der vier Dateien mit diesen Quellen
  (Leerraum normalisiert, `[…]` als Bruchstelle). **Alle Normzitate und alle Rechtssatz-Zitate gefunden.** Die drei Meldungen
  sind Begriffe in Anführungszeichen („eingehalten“, „überschritten“, „für alle Abschnitte“), kein Gesetzestext. Eine
  Kleinigkeit steht in Fund 16.
* **Lean:** `lake build AustrianLawLean.BTVG.Ratenplan AustrianLawLean.BTVG.Ruecktritt AustrianLawLean.Fragen.Bautraeger
  AustrianLawLean.Faelle.Neubauwohnung --wfail`: grün. Die Testdatei `paket/tmp-review/Test.lean` (`#eval`) belegt die Funde 1, 2,
  3 und 14.
* **Web:** Eine Suche nach den Materialien zu lit g fand die RV zur BTVG-Novelle 2008 (432 BlgNR 23. GP,
  parlament.gv.at, `XXIII/I/432`), aber keine Stelle dazu. Nicht gelesen; Wegweiser für Fund 2.
* **Nicht nachprüfbar** ohne RIS: die Fassungsdaten „ab 1. 7. 2008“ und „ab 1. 8. 2010“ in den Köpfen. Die Dateien in
  `paket/tmp-btvg/` nennen sie nicht.
* **Integration:** Fall 3.11 ist frei (zuletzt 3.10). `THEMA_GESETZ[3]` enthält `BTVG`, und `FRAGEN_GRUPPE["Bautraeger"] = 3`.
  `stand.json` hat für jede `NOR…` der Köpfe einen Eintrag (BTVG §§ 1, 2, 4, 5, 7, 9, 10, 14; ABGB § 902 um `Ruecktritt.lean`
  ergänzt), dazu die Judikatur-Einträge zu §§ 5, 10, 14 (`gesichtet: []` wie bei fast allen Einträgen). `verify/check_links.sh`
  konnte ich nicht laufen lassen, weil er die ganze Bibliothek braucht. Mehrdeutige Kurznamen wie `Ergebnis.offen` im Kopf von
  `Ratenplan` löst `site/build.py` über das eigene Modul auf.

## Geprüfte Punkte ohne Fund

* **§ 1 Abs 1:** `anwendbar` ist `zahlungen > 150 · Fläche` mit 150 Cent je Hundertstel m² (= 150 €/m²) und „mehr als“ als `>`.
  Die Grenzen 12 000 € / 12 000,01 € (80 m²), 10 500 € / 10 500,01 € (70 m²) und 12 810 € (85,40 m²) habe ich nachgerechnet.
  Die Monotonie stimmt in der Richtung.
* **§ 10 Abs 2:** A ist 15/35/20/12/12/4 (Summe 98), B ist 10/30/20/12/17/9 (Summe 98). Die Summen A sind 15, 50, 70, 82, 94, 98,
  100, die Summen B 10, 40, 60, 72, 89, 98, 100. Der Vorsprung von A beträgt 5, 10, 10, 10, 5, 0, 0. `b_nie_mehr_als_a`
  (B ≤ A) und `vorsprung_a_hoechstens_zehn` (A ≤ B + 10) sagen in Worten dasselbe wie im Docstring.
* **§ 10 Abs 3 mit RS0134751 und RS0119704:** Vor Baubeginn gilt bei `ja` höchstens die erste Rate, bei `nein` null, bei `offen`
  unterhalb der ersten Rate `offen` und darüber „überschritten“. Das ist richtig und ehrlich.
* **§ 7 Abs 4 mit RS0132450:** Ohne Sicherung ist jeder Betrag über null „überschritten“.
* **RS0129938 / RS0134756:** Die Zurückbehaltung gilt nur für die Rate nach lit f, nur für Verbraucher und nur bei unbehobenen
  Mängeln. Frühere Raten und Unternehmer bleiben `offen`. Das trifft den Wortlaut („jedenfalls ein Verbraucher“, „kann sich auch …
  erstrecken“).
* **RS0129152:** Nach der Fälligkeit gibt es kein Kapital mehr, aber Zinsen bis zur Fälligkeit. `zinsen_enden_mit_faelligkeit`
  hat die richtige Richtung.
* **§ 5 Abs 1 und 2:** „spätestens eine Woche vor“ heißt sieben Tage Vorlauf reichen, sechs nicht. Die Lesart ist markiert, die
  Grenze beidseitig abgesichert. Die Frist beginnt „frühestens“ mit Vertragsschluss (`max infoTag 0`). Die Kappe bei Tag 42
  (§ 902 Abs 2: gleicher Wochentag) ist für alle Eingaben bewiesen. `vor_zustandekommen_rechtzeitig` gilt für alle Tage ≤ 0.
* **§ 5 Abs 3:** Die Frist läuft ab der Belehrung („gleichzeitig oder nachher“) und ist auf Tag 42 nach der Information gekappt.
  `Wertung.und` lässt `nein` vor `offen` gehen, also gibt es bei feststehendem „nicht beim Erwerber“ = `nein` kein Recht.
* **Fragen:** Es sind vier Fragen (Rahmen 3 bis 6). Jede Antwort beginnt mit „Nein“. Zwischen den Fragen steht genau eine
  Leerzeile. Die Zahlen stimmen: 40 % von 300 000 € = 120 000 €, 98 % = 294 000 €, 72 % = 216 000 €, Tag 30 + 14 = 44 > 42.
* **Fall 3.11:** 40 % von 420 000 € = 168 000 €, 60 % = 252 000 €, 98 % = 411 600 €. Belehrung an Tag 20 ergibt Fristende an
  Tag 34; Tag 30 ist rechtzeitig, Tag 35 verspätet. Fälligkeit an Tag 50 vor Tag 120 heißt kein Kapital und 50 Zinstage. Der
  Fall enthält keine Namen.

## Funde

Schwere: **Klasse 1** (verdrehte Richtung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (stille
Festlegung, übersehene Voraussetzung, Prosa ohne Annahme), **Klasse 4** (Kennzeichnung, Form, Kleinigkeiten).

### Klasse 1

Keine.

### Klasse 2

1. **„Ab Tag 28 werden die 14 Tage gekürzt“ stimmt an Tag 28 nicht.**
   * **Ort:** `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf `## Befunde`, dritter Punkt (Z. 56 f.), Docstring von `kappe_ab_tag_28`
     (Z. 157 f.).
   * **Befund:** Der Kopf sagt: „Wer die Information an Tag 28 oder später erhält, hat nur bis Tag 42, also weniger als 14 Tage“.
     Der Docstring sagt: „Ab einer Information an Tag 28 … werden die 14 Tage gekürzt“. Rechnung: 28 + 14 = 42, an Tag 28 bleiben
     also volle 14 Tage. `kappe_grenze` sagt das selbst: Tag 27 endet an Tag 41, Tag 28 an Tag 42. Gekürzt wird erst ab einer
     Information an **Tag 29** (13 Tage). Mit `#eval` bestätigt: `letzterTag (some 28) - 28 = 14`, `letzterTag (some 29) - 29 = 13`.
     Der Lean-Satz `kappe_ab_tag_28` (Ende = Tag 42 für alle `i ≥ 28`) ist richtig; falsch ist nur die Deutung.
   * **Vorschlag:** Den Kopf ändern in „An Tag 28 endet die Frist genau an Tag 42; wer die Information ab Tag 29 erhält, hat weniger
     als 14 Tage“. Den Docstring entsprechend anpassen. Zur beidseitigen Absicherung einen Satz für die Dauer:
     `letzterTag (some 28) - 28 = 14 ∧ letzterTag (some 29) - 29 = 13`.

### Klasse 3

2. **Garantie: Das Offen-Band des Rests greift im Code in jedem Abschnitt, der Kopf beschreibt es nur für lit f.**
   * **Ort:** `AustrianLawLean/BTVG/Ratenplan.lean`, `pruefen` (Z. 360 bis 365), Kopf `## Lesarten`, erster Punkt (Z. 101 bis 104),
     `garantie_rest_offen`.
   * **Befund:** Die Lesart im Kopf lautet „bis zur Summe der lit a bis f ‚eingehalten‘, über dieser Summe plus Rest ‚überschritten‘,
     dazwischen `Ergebnis.offen`“. Der Code legt das 2-%-Band aber auf den kumulierten Satz **jedes** Abschnitts `k ≠ lit g`.
     Gegenbeispiele (`#eval`, Preis 400 000 €, Plan B, Garantie): nach Baubeginn ergeben 40 000,01 € und 48 000 € (12 %) `offen`
     statt „überschritten“; nach Rohbau und Dach ergeben 164 000 € (41 %) `offen`. Nach § 10 Abs 1 werden Raten „jeweils erst nach
     Abschluß der in Abs. 2 festgelegten Bauabschnitte fällig“, und der Rest steht in Abs 2 nach lit f. Dass bei einer Garantie
     2 % schon bei Baubeginn fällig sein könnten, trägt keine der Lesarten, die der Kopf selbst nennt („bindet lit g den Rest nicht
     an die drei Jahre“). Der Fehler wirkt nie zugunsten des Bauträgers (`offen`, nicht „eingehalten“). Er widerspricht aber dem Kopf
     und macht das Modell ohne Grund unentschieden. `garantie_rest_offen` prüft nur `gesamtanlage` und zeigt das deshalb nicht.
   * **Vorschlag:** Das Band nur für `k.rang ≥ Abschnitt.gesamtanlage.rang` öffnen, sonst „überschritten“. Einen Satz für Rohbau mit
     Garantie (41 % „überschritten“) ergänzen, die obere Kante dazu (Fund 14). Den Termin des Rests bei Garantie in den Materialien
     nachlesen (RV 432 BlgNR 23. GP, Erläuterungen zu § 10). Ist er dort nicht entschieden, wird daraus ein Issue nach AGENTS.md 4.6.

3. **Plan A: `pruefen` sieht die Zusatzsicherheit des § 9 Abs 4 nicht.**
   * **Ort:** `AustrianLawLean/BTVG/Ratenplan.lean`, `Stand.sicherungLiegtVor`, `pruefen`, `ratenplan_grenze`,
     `konform_b_dann_konform_a`, Kopf `## Befunde` („Wer Plan B einhält, hält Plan A ein“).
   * **Befund:** § 9 Abs 4 Satz 2 verlangt bei Plan A und dringendem Wohnbedürfnis „eine zusätzliche Garantie oder Versicherung“.
     Das ist eine der „in diesem Bundesgesetz vorgesehenen Sicherungen“, ohne die nach § 7 Abs 4 nichts fällig wird. `zusatzsicherheit`
     ist definiert, aber nicht mit `pruefen` verbunden. Der Docstring von `sicherungLiegtVor` sagt nicht, dass das Feld die
     Zusatzsicherheit einschließt. Gegenbeispiel (`#eval`): `zusatzsicherheit .a .ja = .erforderlich`, aber `pruefen (muster .a
     20000000) = .eingehalten`, ohne dass das Modell nach der Zusatzsicherheit fragt. Der Befund „hält Plan A ein“ gilt deshalb nur
     unter der stillen Annahme, dass sie vorliegt oder nicht nötig ist.
   * **Vorschlag:** Mindestens im Docstring von `sicherungLiegtVor` und in `## Befunde` sagen: „einschließlich der Zusatzsicherheit
     nach § 9 Abs 4, wo sie erforderlich ist“. Besser ist ein Feld für die Zusatzsicherheit samt `Wertung` des dringenden
     Wohnbedürfnisses, dessen Ausgang `Zusatz.offen` in `pruefen` zu `Ergebnis.offen` führt.

4. **„Eine spätere Information verkürzt die Frist nie“: Der Satz handelt vom Fristende, nicht von der Dauer.**
   * **Ort:** `AustrianLawLean/BTVG/Ruecktritt.lean`, `spaetere_info_nie_kuerzer` (Docstring Z. 169) und Kopf `## Befunde`, dritter
     Punkt.
   * **Befund:** Lean beweist `i ≤ i' → letzterTag (some i) ≤ letzterTag (some i')`: Das Ende rückt nie nach vorn. Die Prosa sagt
     „verkürzt die Frist nie“, und das direkt nach dem Satz, dass späte Information „weniger als 14 Tage“ lässt. Liest man „Frist“
     als Dauer, ist die Aussage falsch: Information an Tag 20 ergibt 14 Tage, an Tag 35 nur 7 Tage (`#eval`).
   * **Vorschlag:** „Eine spätere Information verschiebt das Fristende nie nach vorn“ (Docstring und Kopf).

5. **Die Abschnitte gelten stillschweigend als der Reihe nach erreicht.**
   * **Ort:** `AustrianLawLean/BTVG/Ratenplan.lean`, `Stand.erreicht` („Zuletzt abgeschlossener Bauabschnitt“), `kumuliert`.
   * **Befund:** `kumuliert p k` zählt die Raten **aller** Abschnitte mit Rang ≤ k. Die Abschnitte müssen aber nicht in dieser
     Reihenfolge fertig werden. Lit e nennt ausdrücklich die „vereinbarte[] vorzeitige[] Übergabe“; Fassade und Fenster können vor
     den Rohinstallationen fertig sein. Wer dann `erreicht := some .fassadeFenster` eingibt, bekommt die Rate nach lit c als fällig
     angerechnet, obwohl § 10 Abs 1 sie erst „nach Abschluß“ dieses Abschnitts fällig stellt. Das Modell sagt dann „eingehalten“, wo
     das Gesetz „verfrüht“ sagt. Die Annahme steht weder im Docstring noch unter `## Nicht modelliert`.
   * **Vorschlag:** Im Docstring von `erreicht` festhalten: „der letzte Abschnitt, bis zu dem **alle** früheren fertig sind“. Unter
     `## Nicht modelliert` ergänzen: Abschnitte außer der Reihe und vorzeitige Übergabe vor früheren Abschnitten. Alternativ die
     fertigen Abschnitte als Menge eingeben lassen.

6. **§ 5 Abs 3: Die Voraussetzung „von den Parteien dem Vertrag zugrunde gelegte Wohnbauförderung“ fehlt.**
   * **Ort:** `AustrianLawLean/BTVG/Ruecktritt.lean`, `pruefenFoerderung`, `## Nicht modelliert`.
   * **Befund:** Abs 3 Satz 1 gibt das Recht nur, „wenn eine von den Parteien dem Vertrag zugrunde gelegte Wohnbauförderung … nicht
     gewährt wird“. `pruefenFoerderung` fragt nur `erheblich` und `nichtBeimErwerber` ab. Eine Förderung, die die Parteien nicht
     zugrunde gelegt haben, führt im Modell bei `ja`/`ja` zu „rechtzeitig“. Die Voraussetzung steht auch nicht unter
     „Nicht modelliert“.
   * **Vorschlag:** Einen dritten Parameter (Tatsache oder `Wertung`) „zugrunde gelegt“ in die `und`-Kette aufnehmen, oder den
     Docstring sagen lassen, dass das Modell ihn voraussetzt, und ihn in `## Nicht modelliert` aufführen.

### Klasse 4

7. **`foerderung_grenze` belegt nicht, wofür der Kopf ihn nennt.** Der Kopf (`Ruecktritt.lean`, Befund 4) sagt: „eine Belehrung vor
   dieser Information zählt nach dem Wortlaut … nicht (`foerderung_grenze`)“. Der Typ `Option Nat` kann eine frühere Belehrung gar
   nicht darstellen, und der Satz zeigt nur die Grenzen 14/15 und 42/43. *Vorschlag:* Sagen, dass eine frühere Belehrung als `none`
   einzugeben ist (dann gilt nur Tag 42). Den Verweis auf `ohne_info`-artige Beispiele setzen, etwa
   `pruefenFoerderung .ja .ja none 42 = .rechtzeitig ∧ … none 43 = .verspaetet`.

8. **`konform_b_dann_konform_a`: Im Kopf fehlen die Annahmen, und der Satz ist enger als nötig.** Der Docstring nennt „bei
   Sicherung, ohne Garantie“, der Kopf sagt nur „für jeden Preis, jeden Betrag und jeden Bauabschnitt“. Der Satz gilt außerdem nur
   nach Baubeginn (`erreicht = some k`). Nach Fallunterscheidung von Hand (nicht in Lean geprüft) gilt die Aussage für jeden `Stand`:
   ohne Sicherung, vor Baubeginn (10 ≤ 15) und mit Garantie (gleiches Band). *Vorschlag:* Den Satz auf `pruefen { s with plan := .b }
   = .eingehalten → pruefen { s with plan := .a } = .eingehalten` verallgemeinern oder die Annahmen in den Kopf schreiben. Dazu
   Fund 3 beachten.

9. **`rechtsprechung_nach_faelligkeit_nur_zinsen` entfaltet nur die Definition** (`simp [rueckforderung, hf]`). Nach
   PAKET.md („Häufige Fehler“) heißt so ein Satz im Docstring *ausgewiesen*. Er bleibt der Rechtsprechungssatz zu RS0129152.
   *Vorschlag:* „(ausgewiesen: entfaltet `rueckforderung`)“ ergänzen. Ein nicht-trivialer Satz dazu ist schon
   `zinsen_enden_mit_faelligkeit`.

10. **Einordnung zweier Rechtssätze im Kopf von `Ratenplan`.** (i) RS0119704 („Für die Fälligkeit im Sinne des § 10 Abs 3 BTVG ist
    das Vorliegen einer Baubewilligung nicht erforderlich“) steht unter „ohne über den Wortlaut hinauszugehen“. § 10 Abs 3 schweigt
    zur Baubewilligung, während Abs 2 lit a sie verlangt. Der Rechtssatz entscheidet also eine Frage, die der Wortlaut offen lässt,
    und geht damit über ihn hinaus. Den Rechtssatz besser als Auslegung kennzeichnen (das Modell folgt ihm schon). (ii) RS0134751
    schreibt „Abs 2 Z 1 bzw 3 lit a“; gemeint ist Z 2. Den Wortlaut belassen und „(so im Rechtssatz; gemeint Z 2)“ ergänzen.

11. **Fachbegriff „letzte Rate“.** Frage `frage_letzte_rate_maengel` („die letzte Rate nach Ratenplan B ist fällig“) und Fall 3.11,
    Frage 3 („die letzte Rate“) meinen die Rate nach lit f. Nach § 10 Abs 2 ist die letzte Rate ohne Garantie aber der Rest nach
    lit g. Die Sachverhaltsangabe des Falls sagt ausdrücklich „nicht durch Garantie … gesichert“. *Vorschlag:* „die bei
    Fertigstellung der Gesamtanlage fällige Rate (lit f)“, wie im Wortlaut von RS0129938 („der letzten, bei Fertigstellung der
    Gesamtanlage fälligen, Kaufpreisrate“).

12. **Startseite und Kopf übertreiben leicht.** (i) `site/befunde.md`: „Plan B nie teurer als Plan A“. Der Preis ist gleich, nur
    ist zu jedem Termin höchstens ein kleinerer Teil fällig. Besser: „Plan B verlangt zu keinem Termin mehr als Plan A“. (ii) Ebd.
    „beide Pläne lassen genau 2 % Rest für die Zeit nach drei Jahren“: ohne die Bedingung „sofern keine Garantie oder Versicherung“
    (lit g). (iii) Ebd. „so viel wie die Mindest-Zusatzsicherheit des § 9 Abs 4“: ohne „bei Plan A und dringendem
    Wohnbedürfnis“. (iv) Kopf `Ratenplan`, Befund 1: „für die Zeit nach der Gewährleistung“. Das Gesetz sagt „nach Ablauf von drei
    Jahren ab der Übergabe“, und die Gewährleistungsfrist ist ein anderer Begriff.

13. **Fall und Frage 1: Eingabe für § 1 Abs 1.** `kaeuferin_btvg` setzt den ganzen Preis (420 000 €) als „vor der Fertigstellung
    vereinbarte Zahlungen“ ein, und der Text sagt „420 000 Euro liegen weit über …“. Maßgeblich sind die Zahlungen vor der
    Fertigstellung. Das Ergebnis stimmt trotzdem, schon die 168 000 € nach lit a und b liegen darüber. Den Fall mit diesem Betrag
    rechnen. In `frage_anzahlung_unter_schwelle` sollte es „insgesamt vor der Fertigstellung nur 10 000 Euro“ heißen. „Reserviere“
    deutet auf eine Reservierungs- oder Optionsvereinbarung; RS0134870 (in `j14t`: „Das Optionsentgelt ist nach § 7 Abs 1 BTVG zu
    sichern“) ist dabei unerwähnt. Besser „kaufe“, oder RS0134870 im Kopf als gesichtet nennen.

14. **Fehlende Kanten und Bezugsgrößen.** (i) Garantie-Band: Die obere Kante (100 % `offen`, 100 % + 1 Cent „überschritten“) fehlt;
    `#eval` bestätigt das Verhalten. (ii) `rueckforderung`: Die Grenze `f = heute` fehlt (Tag 60 bei Fälligkeit 60 ergibt `#eval`
    kein Kapital und 60 Zinstage); die Beispiele haben nur 59 und 200. (iii) Rückforderung und Zinsen betreffen nur den verfrühten
    Teil: im Fall 12 000 € (180 000 − 168 000), in `frage_ratenplan_b_rohbau` 30 000 €. Beides sagen die Texte nicht. Die Antwort
    der Frage („zurückfordern kann“) übergeht außerdem RS0129152 (nach Fälligkeit nur Zinsen).

15. **Kleine Lücken unter „Nicht modelliert“ und in Lesarten.** (i) § 7 Abs 4 „wenn **und soweit**“: Die teilweise Sicherung ist als
    `Bool` ganz oder gar nicht abgebildet. (ii) § 14 Abs 1 „den **jeweiligen** Basiszinssatz“: Er kann sich im Zinslauf ändern, das
    Modell hat einen Wert. (iii) Lit a „auf Grund einer rechtskräftigen Baubewilligung“ ist Eingabe (`erreicht`), nicht gesagt.
    (iv) Der Docstring von `hoherWertReicht` mischt die Tatsache „Fälligkeit vor Baubeginn vereinbart“ in die Wertung. Besser ein
    eigenes Feld oder ein Satz im Docstring, dass die Vereinbarung vorausgesetzt ist. (v) Lesart Fristberechnung (`Ruecktritt`):
    § 5 Abs 2 sagt „beginnt **mit dem Tag**, an dem …“. Das könnte man als „andere Festsetzung“ im Sinn des § 902 Abs 1 lesen (der
    Tag zählt mit, Ende an `Beginn + 13`). Die Lesart sollte diese Gegenlesart nennen und sagen, dass das Modell die für den
    Erwerber günstigere wählt. Rechtsprechung fand die Abfrage `BTVG §5` nicht; daher ein Issue-Kandidat.

16. **Form.** Im Docstring von `zusatzsicherheit` (Z. 287) steht „„bei Zahlung nach Ratenplan A […]““, im RIS „Bei“ am Satzanfang.
    Kleinschreibung in einem Zitat besser mit „[b]ei“ kennzeichnen. In `AustrianLawLean.lean` stehen die neuen Importe mitten im
    WEG/MRG-Block. Das ist unschädlich, wenn die Datei nicht sortiert sein muss.

## Issue-Kandidaten (AGENTS.md 4.6)

* **Wann ist der Rest nach § 10 Abs 2 lit g fällig, wenn der Bauträger die Gewährleistung durch Garantie oder Versicherung
  gesichert hat?** Das Modell lässt das Band zwischen 98 und 100 % offen (`Ratenplan.pruefen`, `garantie_rest_offen`). Wegweiser:
  RV 432 BlgNR 23. GP; Judikaturabfrage `BTVG §10` ohne Treffer zu lit g.
* **Zählt bei § 5 Abs 2 BTVG („beginnt mit dem Tag, an dem …“) der Tag des Erhalts mit?** Ende an Tag 13 oder 14 nach Erhalt
  (`Ruecktritt.letzterTag`).

## Quellen der Websuche

* [RV 432 BlgNR 23. GP (parlament.gv.at)](https://www.parlament.gv.at/dokument/XXIII/I/432/fname_098861.pdf) (nur als Fundstelle
  gefunden, nicht gelesen)

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Nr. | Was getan wurde |
|-----|-----------------|
| 1 | Befund und Docstring zu `kappe_ab_tag_28` berichtigt: an Tag 28 noch genau 14 Tage, gekürzt ab Tag 29 (`kappe_grenze` zeigt Tag 27, 28, 29). |
| 2 | `pruefen` öffnet das Band bei Garantie nur noch nach der Gesamtanlage; davor gilt der Höchstsatz (§ 10 Abs 1). Lesart im Kopf neu gefasst, Beispiel nach Bezugsfertigstellung in `garantie_rest_offen`. |
| 3 | Die Zusatzsicherheit des § 9 Abs 4 gehört ausdrücklich zur Eingabe `sicherungLiegtVor` (Docstring des Felds, Lesart „Zusatzsicherheit in der Sicherung“); die Annahmen von `konform_b_dann_konform_a` stehen im Befund. |
| 4 | Text zu `spaetere_info_nie_kuerzer` lautet jetzt: das Fristende rückt nie nach vorn, die verbleibende Dauer kann schrumpfen (Tag 20: 14, Tag 35: 7). |
| 5 | Feld `erreicht` als geschlossener Anfang der Abschnitte definiert; Lesart „Reihenfolge der Abschnitte“ nennt den Fall außer der Reihe (Modell dann strenger als das Gesetz, nicht gerechnet). |
| 6 | Neue Eingabe `zugrundeGelegt` in `pruefenFoerderung` (`false` ergibt `keinRecht`, Beispiel in `foerderung_grenze`); unter „Nicht modelliert“ vermerkt. |
| 7 | Verweis berichtigt: die Regel „gleichzeitig oder nachher“ steckt ausgewiesen im Eingabetyp, nicht in `foerderung_grenze`. |
| 8 | Annahmen im Kopf genannt (siehe 3). Eine Verallgemeinerung auf Garantie und Abschnitte vor Baubeginn unterbleibt. |
| 9 | `rechtsprechung_nach_faelligkeit_nur_zinsen` als ausgewiesen markiert. |
| 10 | RS0119704 als eigener Rechtsprechungspunkt (geht über den Wortlaut hinaus); zu RS0134751 vermerkt „so im Rechtssatz; § 10 Abs 3 nennt Abs. 2 Z 1 lit. a und Z 2 lit. a“. |
| 11 | Fall, Frage und Docstring sprechen von der bei Fertigstellung der Gesamtanlage fälligen Rate (lit f). |
| 12 | `site/befunde.md` und Übergabe neu formuliert (nie früher mehr; 2 % nur ohne Garantie, bis drei Jahre nach Übergabe); Kopf berichtigt. |
| 13 | Fall rechnet § 1 mit den Zahlungen vor der Bezugsfertigstellung (373 800 €, Grenze 12 810 € beidseitig); Frage sagt „kaufe … insgesamt nur 10 000 Euro“; RS0134870 im Kopf als gesichtet. |
| 14 | Obere Kante des Garantie-Bands und Fälligkeit genau am Tag `heute` als Beispiele ergänzt; Fall und Frage nennen den verfrühten Teil (12 000 € bzw. 30 000 €) und RS0129152; unter „Nicht modelliert“ die Höhe des rückforderbaren Betrags. |
| 15 | Ergänzt: „soweit“ in § 7 Abs 4, „jeweilige“ Basiszinssatz, Baubewilligung bei lit a, Docstring von `hoherWertReicht` (Vereinbarung vorausgesetzt), Gegenlesart zu „beginnt mit dem Tag“. |
| 16 | „[b]ei“ im Zitat. Die Lage der Importe bleibt (die Integration wird beim Öffnen des PR neu erzeugt). |

Die beiden Issue-Kandidaten (Termin des Rests bei Garantie; Zählung des Erhaltstags in § 5 Abs 2) sind im Code als `offen` bzw. Lesart vermerkt und stehen im PR-Text als offene Punkte; ein Issue legt der Beitragende nicht selbst an.
