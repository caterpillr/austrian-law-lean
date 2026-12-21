# Review (PR): Gemeinde-Vertragsbedienstetengesetze Salzburg, Tirol, Steiermark (Probezeit, Befristung, Kündigung, Kündigungsfristen)

Keine Rechtsauskunft. Siehe README.

Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: die neuen Dateien des Beitrags in `AustrianLawLean/`
(`SbgGVBG/Dienstverhaeltnis.lean`, `TirGVBG/Dienstverhaeltnis.lean`, `StmkGVBG/Dienstverhaeltnis.lean`, `GemVBG/Frist.lean`,
`GemVBG/Vergleich.lean`, `Fragen/GemeindeVertragsbedienstete.lean`). Quelle: RIS-Gesamtfassungen vom 21. 12. 2026 und Einzelparagraphen
in den gespeicherten Seiten des RIS. Kein Netzzugriff; der Build wurde nicht gestartet (kein `lake` im Pfad),
geprüft wurde durch Lesen von Code, Beweisen und Text.

Klassen: 1 Wortlautfehler oder falsche Rechtsaussage, 2 zu starke Aussage, 3 Stil, 4 kein Mangel.

Zahl der Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 8, Klasse 4: 6.

## (1) Wörtliche Zitate

Alle Zitate in „…“ in den drei Köpfen stehen im Quelltext (Auslassungen `…` und `[…]` sind kenntlich): Sbg § 10a (LSB40027299), § 11 Abs 1 und 2
(LSB40026929), § 116 Abs 1 (LSB40031481), § 117 (LSB40026972, vollständig); Tir § 6 Abs 4 bis 6 (Inhalt wie LTI40051640 / Gesamtfassung), § 94 Abs 1
(LTI40049691), § 95 Abs 1 und 2 (LTI40032282); Stmk § 8 Abs 4 (LST40030905), § 35 Abs 1 (LST40027538), § 36 Abs 1 und 2 (LST40027539).
Datum des Inkrafttretens und Dokumentnummern stimmen. Die Satzzählung im Kopf (Tir § 6 Abs 5 Satz 3/4; Stmk § 8 Abs 4 Satz 3, 5, 6) stimmt. Rechtsprechungsabschnitt:
RS0105940 und RS0029652 haben tatsächlich Beisätze zu § 116 Abs 2 Z 1 Gem-VBG (T6 bzw. T33), RS0117960 zu NÖ GVBG 1976, RS0106298 (T25) zum Stmk. GVBG,
RS0125343 zu Tir G-VBG 2012 § 70 Abs 8: richtig beschrieben.

## (2) Gesetz gegen Lean-Bedingung

Staffel (`kuendigungsfrist`, alle drei Gesetze): Schwellen 6/12/24/60/120/180 Monate, `<` gegen „von weniger als 6 Monaten 1 Woche, 6 Monaten 2 Wochen …“: richtig
(`d < 6` Woche 1; `6 ≤ d < 12` 2 Wochen; …). Sbg Begründung `24 ≤ d`; Befristung Sbg/Stmk `≤ 2` Verlängerungen, `≤ 24` Monate; Tir `≤ 1`, `≤ 3`; Tir Form `d < 12`
mündlich ohne Grund; Stmk Schwelle 12 bzw. 24 bei Teilzeit unter der Hälfte: alle richtig gelesen.

## Befunde

### Klasse 2

1. **Tirol: Umkehrschluss „längere Probezeit unzulässig“ als `false`/„Nein“.** `TirGVBG/Dienstverhaeltnis.lean:116-119` (`probezeitEingehalten`, `Bool`),
   `:40-42` (Lesart), `:59-60` (Befund „Probezeit nur ein Monat“), `Fragen/GemeindeVertragsbedienstete.lean:26-30` (Antwort „Nein“),
   `GemVBG/Vergleich.lean:23-25, 66-72`. Wortlaut § 6 Abs 6: „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit vereinbart werden.“
   (Befugnis; kein „nur“). Anders als Sbg § 10a („kann nur für die Höchstdauer von drei Monaten“) und Stmk § 8 Abs 4. Der Kopf nennt den Umkehrschluss als Lesart,
   der Code aber entscheidet ihn fest (`false`), ohne `.offen`/`Option`, und kein Satz zeigt den Unterschied der Lesarten. Befund und Vergleich („Während in Salzburg
   und der Steiermark drei Monate gelten, sind es in Tirol … nur der erste Monat“) behaupten ihn als Rechtslage. Gegenstück im selben Gesetz: § 93 Abs 2 spricht von
   „der Probezeit im Sinn des § 6 Abs. 6“, das stützt die Lesart, entscheidet sie aber nicht. Vorschlag: Ergebnistyp mit Ausgang „nicht geregelt“ oder Eingabe der Lesart (Default `.offen`).

2. **Vergleich: „zulässig“ nach nur geprüfter Höchstdauer.** `GemVBG/Vergleich.lean:23-25` (Befund: „… in Salzburg und der Steiermark zulässig“) und `:66-67`
   (Docstring „… zulässig (drei Monate)“). Der Satz beweist nur `…HoechstdauerEingehalten = true`. In Salzburg verlangt § 10a Satz 2 zusätzlich, dass die Dauer „im Verhältnis zur
   erwarteten Dauer des Vertrags und der Art der Tätigkeit stehen“ muss (Wertung `verhaeltnis`, im Modell offen), in der Steiermark § 8 Abs 4 Satz 5 (nicht modelliert).
   Bessere Wortwahl: „Höchstdauer eingehalten“.

3. **Salzburg: `neueProbezeitMoeglich` gibt für den Fall, den der Text nicht regelt, `true` („möglich“).** `SbgGVBG/Dienstverhaeltnis.lean:153-155` und Beispiel `:219`
   (`neueProbezeitMoeglich true false = true`). § 10a Satz 3 sagt nur, bei Verlängerung für dieselbe Funktion und dieselben Aufgaben gelte „keine neue Probezeit“. Dass bei anderer
   Funktion eine neue Probezeit möglich ist, sagt er nicht (Schweigen ist nicht „ja“; `Bool` gleicht „möglich“ und „nicht ausgeschlossen“ an, Satz 1 und 2 gelten weiter).
   Ehrlicher: `Option Bool` (`some false` / `none`) oder Name `keineNeueProbezeit`. Der Docstring nennt das nicht.

4. **Die sinngemäß angewandten Zurechnungsnormen sind als „Berechnung der Frist“ beschrieben.** `SbgGVBG/…:40-42, 85`, `TirGVBG/…:36-37, 71`, `StmkGVBG/…:34-35, 73`.
   Sbg § 113 Abs 10, Tir § 70 Abs 9, Stmk § 24 Abs 10 lauten (Gesamtfassungen): Dienstzeiten in Dienstverhältnissen zu einer (inländischen) Gebietskörperschaft sind, wenn zwischen
   Beendigung und Aufnahme nicht mehr als sechs Wochen verstrichen sind und das frühere Dienstverhältnis durch Kündigung seitens des Dienstgebers oder durch Zeitablauf endete,
   „der Dauer des Dienstverhältnisses … zuzurechnen“. Das ist keine Rechenregel für das Fristende, sondern ändert die Eingabe `dauerMonate` der Staffel. Die Köpfe nennen die Verweise zwar
   als nicht modelliert, aber falsch umschrieben; der Leser erfährt nicht, dass `dauerMonate` die zugerechneten Vordienstzeiten schon enthalten muss (Frage `frage_sbg_frist_fuenf_jahre` und
   alle Grenzsätze rechnen mit der Dauer beim jeweiligen Dienstgeber). Zusätzlich fehlt der Hinweis, dass Sbg § 116 Abs 1 Satz 2 und Tir/Stmk „ununterbrochen“ sagen (die Zurechnung gilt dort
   nach dem Text von § 117 nur für die Frist; ob sie die Begründungsschwelle berührt, ist nicht gesagt).

5. **Abdeckung: § 114 Abs 2 und 3 Sbg, § 93 Abs 2 und 3 Tir, § 33 Abs 2 und 3 Stmk sind nirgends genannt.** Die Module führen Probezeit und Kündigung, nennen aber weder die
   jederzeitige Lösbarkeit während der Probezeit (Sbg § 114 Abs 2: „Während der Probezeit kann das Dienstverhältnis von jedem Vertragsteil jederzeit gelöst werden.“; Tir § 93 Abs 2 mit
   Verweis auf § 6 Abs 6; Stmk § 33 Abs 2: „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil jederzeit gelöst werden.“) noch die Rechtsunwirksamkeit einer Kündigung, die gegen
   § 116 / § 94 / § 35 verstößt (Sbg § 114 Abs 3, Tir § 93 Abs 3, Stmk § 33 Abs 3). Beide ändern die Bedeutung des Modells: In der Probezeit gelten Kündigungsfrist und
   Begründungspflicht nicht, und die Begründungsfunktionen (`begruendungUnbefristet`, `kuendigungsform`, `begruendungStmk`) sagen nichts über die Wirkung eines Verstoßes.
   Vorschlag: je unter „Nicht modelliert“ aufführen (Sbg `:75-86`, Tir `:67-74`, Stmk `:64-74`).

6. **Probezeit-Ende: Klemmregel entscheidet einen Fall fest, ohne Satz.** `SbgGVBG/…:144-145`, `TirGVBG/…:118-119`, `StmkGVBG/…:113-114`. `Datum.plusMonate` klemmt auf den Monatsletzten
   (`Datum.lean:252-256`). Beispiel: Beginn 30. 11. 2026, drei Monate: `plusMonate = 28. 2. 2027`; `Datum.lt ende …` weist `ende = 28. 2. 2027` zurück, obwohl der 28. 2. bei der
   üblichen Zählung (Frist endet mit dem Monatsletzten, wenn der Tag fehlt) noch in der Frist liegen kann (Tir ebenso: Beginn 31. 1. 2027, Probezeit „für den ersten Monat“: 28. 2. wird abgelehnt).
   Der Kopf nennt „Klemmregel bei Monatsenden“, aber nicht diese Folge, und kein Beispielsatz zeigt den Fall; AGENTS 3.2 (offene Lesarten) verlangt einen Satz oder `.offen`.
   Vorschlag: Beispiel mit Beginn am 30./31. aufnehmen und die Lesart als Annahme ausweisen.

### Klasse 3

7. **Stmk: Modultabelle nennt § 8 Abs 6, der Kopf führt ihn als nicht modelliert.** `StmkGVBG/…:79` (`§§ 8 Abs 4 und 6`) gegen `:71` („§ 8 Abs 6 …: nicht modelliert“); `:41-43`
   („Das Modell folgt dem Inhalt (Abs 4)“). Eins von beiden anpassen.

8. **Staffelgrenzen 60, 120, 180 nicht beidseitig abgesichert.** `SbgGVBG/…:172-178`, `TirGVBG/…:128-134`, `StmkGVBG/…:130-136` prüfen 5/6, 11/12, 23/24; die Schwellen 60, 120 und 180 und
   die Stufen 3, 4, 5 Monate sind nur über `frage_sbg_frist_fuenf_jahre` (62) und die Beispiele 30/62 erreicht. Eine Mutation 120 → 121 oder 180 → 181 bräche keinen Satz
   (`*_frist_monoton` sieht sie nicht). Vorschlag: `kuendigungsfrist 59/60/119/120/179/180`.

9. **Nicht genannt: Begriffssatz der Befristung.** Sbg § 11 Abs 1 Satz 1 und Stmk § 8 Abs 4 Satz 1 („Das Dienstverhältnis gilt nur dann als auf bestimmte Zeit eingegangen, wenn …“) stehen
   weder im modellierten Teil noch unter „Nicht modelliert“ (Tir führt § 6 Abs 3 auf, `:72`).

10. **`befristungVerlaengerung` fängt unmögliche Eingaben nicht ab.** `SbgGVBG/…:160-163`, `Tir:111-114`, `Stmk:118-121`: `befristungVerlaengerung false 0 25` ergibt `.unzulaessig`
    (null Verlängerungen mit 25 Monaten Verlängerungsdauer). Eingaben mit `anzahl = 0 ∧ dauer > 0` sind widersprüchlich; Modell sollte sie als eigenen Ausgang führen oder im Docstring ausweisen.

11. **Befristung: „volle Monate“ bei Obergrenzen.** `Sbg:40-42`, `Tir:43-44`, `Stmk:34-35`: Der Kopf nennt die Lesart, die Grenze „zwei Jahre nicht überschreiten“ in vollen Monaten
    (`≤ 24`) lässt aber 24 Monate und 20 Tage zu, wenn die Dauer abgerundet eingegeben wird. Die Annahme steht dort, aber nicht, dass sie bei Höchstgrenzen in die unstrenge Richtung rechnet.

12. **Name `begruendungUnbefristet`.** `SbgGVBG/…:121-122`: § 116 Abs 1 Satz 2 gilt für jedes Dienstverhältnis („Wenn das Dienstverhältnis ununterbrochen zwei Jahre gedauert hat“), auch
    befristete (dort überlagert von Satz 4, die Grenzen fallen bei 24 Monaten zusammen). Der Name sagt mehr als der Wortlaut; `begruendungNachZweiJahren` o. ä.

13. **Docstring `befristung_gleich_sbg_stmk` nennt die Probezeit.** `GemVBG/Vergleich.lean:53-54` („und dieselbe Probezeitregel“), der Satz beweist nur die Befristung; die Probezeit steht im nächsten Satz.

14. **Fragen.** `Fragen/GemeindeVertragsbedienstete.lean:32-37` („Ja, … darf der Dienstgeber auch mündlich und ohne Angabe des Grundes kündigen“) benennt nicht, dass Kündigungsbeschränkungen
    (z. B. Mutterschutz; die Frage nennt „Vertragsbediensteten“ in weiblicher Form) und § 93 Abs 3 nicht modelliert sind; `:46-49` („zulässig … danach gilt das Dienstverhältnis als unbefristet“) vermischt
    Zulässigkeit der zweiten Verlängerung mit der Rechtsfolge der Fortsetzung (Sbg § 11 Abs 2: nur bei Fortsetzung über die Zeiträume). Der Kopf sagt „im Modell“; der Hinweis „nur Befristungsregel, Ausnahmen offen“ fehlt.

### Klasse 4 (kein Mangel, geprüft)

15. Zitate und Dokumentnummern (siehe oben): richtig.
16. Salzburg `begruendungUnbefristet` vor 24 Monaten und `befristetKuendigungGemeinde` vor 12 Monaten als „nicht geregelt“: ehrlich, mit Lesart (Satz 4: „Dauer seit Beginn“).
17. Tirol `kuendigungsform`: „kann … auch mündlich und ohne Angabe des Grundes“ als Zusatzmöglichkeit, nicht als Pflicht: richtig; Schwelle 12 (`<` / `≥`) richtig.
18. Steiermark: Schwelle nach „ununterbrochen 1 Jahr“ bzw. 2 Jahren (Eingabe `teilzeitUnterHaelfte`, kein Default), Verweis in § 8 Abs 6 („Abs. 2 erster bis dritter Satz“, Befristungssätze stehen in Abs 4) zutreffend beobachtet und ehrlich nicht entschieden.
19. `probezeitWirksam`: feststehende Überschreitung `.nein` vor offener Wertung, mit Satz `probezeit_ueberschritten_nein`; Ergebnisse der Probezeit-Beispiele richtig.
20. Rechtsprechungsabschnitte: keine einschlägigen Rechtssätze zu den modellierten Bestimmungen; Aussage „stützt sich auf den Wortlaut“ trägt (Rechtssätze zu § 116 Abs 2 Z 1 betreffen den nicht modellierten Grund).

## (3) Kopf, Befunde und Fragen gegen Code

Namen in Befunden und Modultabellen existieren alle (`sbg_frist_monoton`, `sbg_begruendung_grenze`, `sbg_probezeit_grenze`, `sbg_befristung_grenze`, `tir_probezeit_grenze`,
`tir_befristung_grenze`, `tir_form_grenze`, `stmk_*`, `frist_gleich_drei`, `probezeit_tirol_kuerzer`, `begruendung_schwelle_verschieden`, `stmk_teilzeit_bei_zwoelf`). `rfl`-Sätze sind als Entfaltung ausgewiesen.
`sbg_frist_monoton` beweist über `Frist.schluessel` auch den Wochen/Monats-Übergang (Wochen 1..2, Monate ab 1001); der Befund sagt „nie kürzer“ ohne Hinweis auf den Schlüssel, im Docstring steht er. Zu starke Stellen: Funde 1, 2.

## (4) Ehrliche Ergebnistypen

Gut: `Begruendung.nichtGeregelt`, `BefristetKuendigung.nichtGeregelt`, `BefristungAusgang.ausnahmeNichtModelliert`, Wertung `verhaeltnis` mit Voreinstellung nicht gesetzt. Probleme: Fund 1 (`Bool`, `false` für Schweigen)
und Fund 3 (`true` für Schweigen).

## (5) Abdeckungslisten

**Salzburg (Gem-VBG 2001, 20000153).** Modelliert: § 10a Satz 1, 2 (Wertung), 3; § 11 Abs 1 Satz 2 und Abs 2 (Grundregel); § 116 Abs 1 Satz 2 und 4; § 117 Staffel.
Unter „Nicht modelliert“: § 10a Satz 2 (nur Wertung), § 11 Abs 1 Satz 3, Abs 1a, 1b, § 116 Abs 1 Satz 1 und 3, Abs 2, Abs 3 bis 6, § 113 Abs 10 (falsch umschrieben, Fund 4), Entlassung, Karenz.
Nicht erwähnt: § 11 Abs 1 Satz 1 (Fund 9), **§ 114 Abs 2 (Probezeit jederzeit lösbar), § 114 Abs 3 (Rechtsunwirksamkeit, gilt für § 116)**, § 114 Abs 1 Z 3/5/6 (Beendigungsarten, Verweis auf § 113 Abs 9), § 118 (Sonderurlaub in der Kündigungsfrist),
§ 117 Satz 2 (Fristende nur in der Zusammenfassung des Kopfes, nicht als nicht modelliert), § 129 Abs 23 (Inkrafttreten § 10a: ohne Wirkung auf den modellierten Inhalt, kein Befund).

**Tirol (G-VBG 2012, 20000488).** Modelliert: § 6 Abs 4 (Grundregel), Abs 6 (mit Fund 1), § 94 Abs 1 Satz 1 und 2, § 95 Abs 1. Unter „Nicht modelliert“: § 94 Abs 1 Satz 3, § 94 Abs 2, § 95 Abs 2, § 6 Abs 3 und Abs 5 Sätze 3, 4, §§ 96, 97.
Nicht erwähnt: **§ 93 Abs 2 (Probezeit jederzeit lösbar) und § 93 Abs 3 (Kündigung entgegen § 94 rechtsunwirksam)**, § 6 Abs 7 (Gleichbehandlung befristeter Dienstverhältnisse), § 6a Abs 1 lit c, f (Informationspflicht zu Probezeit und Kündigung), § 70 Abs 9 (als „Berechnung“ umschrieben, Fund 4).

**Steiermark (GVBG 1962, 20001642).** Modelliert: § 8 Abs 4 Satz 2 und 4 (Probezeit-Höchstdauer), § 35 Abs 1, § 36 Abs 1. Unter „Nicht modelliert“: § 8 Abs 1 bis 3, 5, 6, § 8 Abs 4 Satz 3, 5, 6, § 35 Abs 2, 3, § 36 Abs 2, 3, § 37, § 24 Abs 10 (als Lesart genannt; Fund 4).
Nicht erwähnt: § 8 Abs 4 Satz 1 (Fund 9), **§ 33 Abs 2 (Dienstverhältnis auf Probe jederzeit lösbar), § 33 Abs 3 (Rechtsunwirksamkeit)**, § 33 Abs 1 (Beendigungsarten), § 24 Abs 9 (Kündigung bei einjähriger Dienstverhinderung).

## Vergleich mit dem früheren Bericht

Erst am Schluss gelesen (`reviews/2026-12-21-gemvbg-kuendigung-drei.md`): Der frühere Bericht bezieht sich auf eine ältere Fassung (andere Zeilen, Funktionen `befristungVerlaengerungZulaessig`, `monatsWert`). Die dort gefundene
Umkehrschluss-Frage in Tirol (dort Fund 1) besteht in der heutigen Fassung fort (hier Fund 1); die dort genannte Endtag-Annahme ist inzwischen als Lesart im Kopf ausgewiesen (hier nur der Klemm-Fall, Fund 6); Befristungs-Ausnahmen, `monatsWert`, Kalenderwoche
und Steiermark-Grenzsätze sind behoben. Neu hier: Funde 2 bis 5 (Abdeckung § 114/§ 93/§ 33, Zurechnung statt Berechnung, `neueProbezeitMoeglich`), 8 bis 14.

## Erledigung

* **Klasse 2, Fund 1 (Tirol, Umkehrschluss):** `probezeitEingehalten` (Bool) ersetzt durch `ProbezeitAusgang` (`imErstenMonat`, `nichtGeregelt`); Frage, Vergleichssatz, Kopf und Befund nennen die Probezeit über den ersten Monat hinaus ‚nicht geregelt‘.
* **Fund 2 (Angemessenheit):** Der Vergleichsbefund sagt ausdrücklich, dass nur die Höchstdauer verglichen wird.
* **Fund 3 (`neueProbezeitMoeglich`):** ersetzt durch `keineNeueProbezeit` (`true` heißt: Satz 3 greift); im Kopf unter „Nicht modelliert“ als nicht in `probezeitWirksam` verknüpft genannt.
* **Fund 4 (§ 113 Abs 10, § 70 Abs 9, § 24 Abs 10):** Die drei Verweise regeln die Zurechnung früherer Dienstzeiten, nicht die Fristberechnung; in allen drei Köpfen so benannt (die Dauer ist Eingabe).
* **Fund 5 (Abdeckung):** § 114 Abs 2, 3 Sbg, § 93 Abs 2, 3 Tir und § 33 Abs 2, 3 Stmk stehen unter „Nicht modelliert“.
* **Fund 6 (Klemmregel):** Lesart im Salzburger Kopf genannt, Satz `sbg_probezeit_klemmregel` (30. November 2026).
* **Klasse 3:** Grenzsätze bei 60, 120, 180 Monaten (`frist_hohe_grenzen`), Docstring von `befristung_gleich_sbg_stmk`, Stmk-Modultabelle, § 8 Abs 4 Satz 1 unter „Nicht modelliert“. Offen gelassen: `ende` vor `beginn` und Vergleichssatz der Befristung Tirol gegen Salzburg (kein Fehler des Wortlauts).

## Nachtrag der Endprüfung

* **Fund 6 (Klemmregel), weiter behoben:** Die Lesart allein genügte nicht, weil der Satz `sbg_probezeit_klemmregel` für den geklemmten Tag ein `nein` festlegte, das der Text offen lässt (zählt man die drei Monate vom Vortag des Beginns, endet die Frist erst mit dem geklemmten Tag). `probezeitHoechstdauerEingehalten` (Salzburg) und `probezeitEingehalten` (Steiermark) geben jetzt eine `Wertung`: `ja` vor dem Datum drei Monate nach dem Beginn, `offen` am geklemmten Tag, sonst `nein`; `probezeitWirksam` verknüpft mit `Wertung.und`. Sätze `sbg_probezeit_klemmregel` und `stmk_probezeit_klemmregel` (je `ja`, `offen`, `nein`). In Tirol ist der geklemmte Tag schon ‚nicht geregelt‘, nie ‚unzulässig‘.
* **Prosa:** Kopf von `GemVBG/Vergleich.lean` und `site/befunde.md` sagten, die Probezeit sei in Tirol „ein Monat“; jetzt: der Wortlaut nennt nur den ersten Monat, darüber ‚nicht geregelt‘ (wie das Modell). Doppelte Lesart „Dauer in vollen Monaten“ im Tiroler Kopf gestrichen. Die Tiroler Frage zur mündlichen Kündigung fragt nur noch nach Form und Begründung (§ 94 Abs 1), nicht nach der Zulässigkeit der Kündigung überhaupt.

## Review der Maintainer (21. 12. 2026)

Semantisches Review des PR gegen den RIS-Wortlaut aller zehn Normen. Kein falscher Rechtssatz, Wortlaut und Staffel stimmen; mit Änderungen mergebar. Befunde und Erledigung:

* **K2-1 (Tirol, geklemmter Tag der Probezeit):** Die Prosa sagte, die offene Zählweise ändere den Ausgang nicht; das war falsch, denn am 28. Februar gehen die Zählweisen auseinander. `ProbezeitAusgang` hat jetzt den Ausgang `zaehlweiseOffen` für den geklemmten Tag (wie Salzburg und Steiermark), der Satz `tir_probezeit_klemmregel` (31. 1. 2027: 27. 2. im ersten Monat, 28. 2. offen, 1. 3. nicht geregelt) steht im Modul, die Klemmregel ist als Lesart im Kopf beschrieben und der falsche Prosasatz gestrichen.
* **K2-2 (Höchstgrenzen der Befristung):** „Nicht überschreiten“ ließ 24 Monate (Tirol: 3 Monate) und Resttage als zulässig durch. Neu: `GemVBG.hoechstdauerEingehalten` (Grenze, Dauer in vollen Monaten, Resttage als Eingabe); `befristungVerlaengerung` nimmt in Salzburg, Steiermark und Tirol die Eingabe „Resttage“. Genau die Grenze ist zulässig, die Grenze plus Resttage unzulässig (keine offene Lesart, sondern Wortlaut der Höchstgrenze; offen bleibt nur die Bildung der Eingabe aus Daten). Sätze mit der Grenze beidseitig in den drei `*_befristung_grenze`, Fragen (`frage_sbg_befristung_zwei_jahre_und_tage`), Lesart und Docstrings angepasst, Vergleichssatz `befristung_gleich_sbg_stmk` um die Eingabe erweitert.
* **K3-1 (Fragen):** Die Fragen zu Tirol (mündlich), Steiermark (vor einem Jahr) und Salzburg (fünf Jahre bis unter zehn Jahre) sind ∀-Sätze über die Dauer; „zum Beispiel nach elf Monaten“ steht in der Prosa.
* **K3-2 („Keine Abweichung“ nur für die Staffel):** Kopf von `Vergleich`, Befundtitel („gleiche Staffel“) und `site/befunde.md` sagen jetzt, dass nur die Staffel gleich ist. Unter „Nicht modelliert“ stehen der Endtermin der Wochenfrist (Tirol „Ablauf einer Woche“ gegen „Ablauf einer Kalenderwoche“), die Zurechnungsfristen und Stmk § 36 Abs 3. Die Zitate Tirol § 95 Abs 2 und Stmk § 36 Abs 2 sind jetzt vollständig, ohne Auslassung an dieser Stelle.
* **K3-3 (`keineNeueProbezeit`):** entfernt samt Beispiel; § 10a Satz 3 steht unter „Nicht modelliert“.
* **K3-4 (Befundzeile):** Teilzeit-Ausnahme der Steiermark ergänzt; die Gründe-Pflicht gilt nur bei Kündigung durch den Dienstgeber (Sbg: Gemeinde); Befristung (einmal 3 Monate gegen zweimal 2 Jahre) ergänzt.
* **K3-5 (Code-Schrift):** Parameternamen und Ausgänge (`ende`, `ausnahme`, `offen`, `nein`, `ja`, `verhaeltnis`, `dauerMonate`, `teilzeitUnterHaelfte`, `ausnahmeNichtModelliert` u. a.) stehen in der Prosa ohne Code-Schrift in Salzburg, Tirol, Steiermark und `Frist.lean`.
* **K3-6 (zwei Dauern):** Die Staffel nimmt die zugerechnete Dauer (`zugerechneteMonate`), die Begründungs- und Formschwelle die ununterbrochene Dauer (`ununterbrocheneMonate`); beides ist als Lesart in den drei Köpfen erklärt.
* **K4-1 (beginn ≤ ende):** als Vorbedingung in den Docstrings von Salzburg, Steiermark und Tirol genannt (kein Beweis, das Modell gibt für ein Ende vor dem Beginn ja bzw. „im ersten Monat“ aus).
* **K4-3 (Endtermin):** Die Frage zu den fünf Jahren sagt, dass der Endtermin (Ablauf eines Kalendermonats) nicht modelliert ist; ebenso der Docstring der Staffel.
* **K4-5 (§ 93 Abs 2):** In der Lesart „Nur der erste Monat“ (Tirol) steht, dass § 93 Abs 2 den Umkehrschluss nahelegt, ihn aber nicht erzwingt.
* **K4-6 (Zahlenbeispiel Befristung):** `befristung_unterschied_beispiel` (Verlängerung um sechs Monate: Salzburg und Steiermark zulässig, Tirol unzulässig) im Vergleich, in der Modultabelle und im Befund.
* **Nicht umgesetzt:** K4-2 (Angemessenheit der Probezeit: zwei verschieden gefasste Sätze im Vergleich gleichgesetzt), K4-4 (Konstruktorname `muendlichOhneGrund`), K4-7 (RS-Angaben nicht gegengeprüft), K4-8 (Mutation nicht gefahren; Grenzen von Hand beidseitig geprüft).
