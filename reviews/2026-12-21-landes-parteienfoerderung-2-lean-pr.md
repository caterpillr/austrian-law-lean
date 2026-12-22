# Review der Lean-Aussagen: Landes-Parteienförderung (Vbg, Sbg, Ktn), zweiter Durchgang

Gegenstand: `VbgPFG/Foerderung`, `SbgPFG/Foerderung`, `KtnPFG/Foerderung`, `Fragen/LandesParteienfoerderung`. Geprüft wurden nur die
Lean-Aussagen gegen Namen, Docstrings, Befunde und Fragen, nicht das Recht. Nicht gebaut. Zahlen und Wochentage wurden nachgerechnet und stimmen.

## Klasse 1: falsche Aussage

1. `VbgPFG/Foerderung`, Befunde, dritter Punkt: „Zurückgezahlt wird genau dann etwas, wenn die Höchstsumme überschritten ist“.
   `rueckzahlung_null_gdw` betrifft nur § 12 Abs 1 lit a. Lit b (im selben Punkt genannt) und lit c bis g führen ebenfalls zu
   Rückzahlungen. Vorschlag: „Nach § 12 Abs 1 lit a ist genau dann etwas zurückzuzahlen, …“.

## Klasse 2: leer, überzogen, stille Annahme

2. `KtnPFG` Befund „Die Rechenschaftsfrist endet am 15. Juni des Folgejahres“ und `VbgPFG` Befund „Die Antragsfrist endet am
   30. September des Förderjahres“: Beides gilt nicht allgemein. Nach `frist_wochenende` ist an einem freien Stichtag das Ende offen.
   `frist_grenze` zeigt nur 2027 bzw. 2026. Der Vorbehalt gehört in den Befund.
3. `VbgPFG` Befund „Der Sockel hängt an drei Abgeordneten, nicht am Stimmenanteil (`sockel_grenze`)“: Der Satz setzt `stimmen := 0` fest.
   Die Unabhängigkeit von den Stimmen ist damit nicht bewiesen. Vorschlag: `∀ n` in den Satz.
4. `SbgPFG` Befund „Die Steigerung je Mitglied ist das 1,11-Fache des Sockels (`jahresbetrag_grundsockel`)“: Der Satz ist ein
   Zahlenbeispiel mit zwei Mitgliedern, steht aber auch als Schlüsselsatz in der Modultabelle. Er trägt weder die allgemeine Regel noch
   den Einzelwert 125 374,50. Nötig ist ein Satz `∀ s m`, oder der Befund sagt „zum Beispiel“.
5. `VbgPFG` Modultabelle: `sockel_ohne_wahlvorschlag` entfaltet nur `anspruch` und `sockelberechtigt`. Er ist nicht als ausgewiesen
   gekennzeichnet und soll nicht Schlüsselsatz sein.
6. `VbgPFG` Befund „lit b deckelt die Rückzahlung bei 10 % (`litB_grenze`)“: Belegt ist nur ein Zahlenfall (1000/100/101).
   `litBZulaessig` heißt „zulässig“, prüft aber die Schwere des Verstoßes nicht. Besser `litBUnterDeckel`.
7. `Fragen`, `ktn_bericht_16_juni_verspaetet`: Die Antwort sagt, der Anspruch erlösche noch nicht (§ 4 Abs 5). Abs 5 ist nicht
   modelliert, und der Satz sagt darüber nichts. Entweder streichen oder als nicht modellierten Gesetzestext kennzeichnen.

## Klasse 3: kleiner

8. `jahresbetrag_keine_landtagspartei` (Ktn) und `jahresbetrag_nicht_vertreten` (Sbg) sind `rfl`, `frist_erstantrag` (Vbg) entfaltet
   nur den Zweig. Alle drei sind nicht als ausgewiesen gekennzeichnet.
9. `frist_neu_vertreten` (Sbg): Der Docstring sagt allgemein „nach dem 1. September bleibt es … offen“, bewiesen ist nur der 2. 9. 2026.
10. `Fragen`, `vbg_zwei_abgeordnete_kein_sockel`: „hängt nicht von seiner Höhe ab“, der Satz setzt aber 13 000 000 fest (allgemein nur
    in `sockel_grenze`, dort mit `stimmen := 0`).
11. `SbgPFG` Befund zur Antragsfrist: „am 2. September 2026 nicht mehr“ gilt nur für nicht neu vertretene Parteien
    (`frist_neu_vertreten`). Der Vorbehalt fehlt. `VbgPFG` hat ihn.
12. `KtnPFG` Befund zu `jahresbetrag_nie_sinkend`: „außerhalb eines Wahljahres“ und „Landtagspartei“ fehlen. Der erste Befund (7-fach,
    40-fach) nennt keinen Satz und gibt nur die Definitionen wieder.
13. `VbgPFG` Befund „Ein Antrag im Vorjahr ist nicht verspätet“: Belegt ist nur der 1. 12. 2025.
14. `anteilZaehler` (Vbg) liefert auch für Parteien ohne `anspruch` einen Zähler. Der Docstring nennt diese Voraussetzung nicht.
15. `frist_grenze`, `frist_wochenende` und `jahresbetrag_nie_sinkend` sind nicht projektweit eindeutig. In den Befunden und
    Modultabellen stehen sie unqualifiziert (AGENTS.md: eindeutige Namen, sonst mit Modul davor).

## Klasse 4: Prosa

16. `SbgPFG` Befund „wertgesichert, außer im Jahr 2026“: Kein Satz trägt das, und das Modell rechnet die Wertsicherung nicht. Als reine
    Wiedergabe des Gesetzes kenntlich machen.

Ohne Befund: keine stillen `Bool`/`Option`-Voreinstellungen, keine unerfüllbaren Hypothesen, allgemeine Monotoniesätze haben Beispiele,
`sbg_zwei_mitglieder_2026` und `ktn_ein_mitglied_695000` nennen ihre Annahmen.

## Erledigung

Alle Funde bearbeitet:
- Klasse 1: Rückzahlungs-Befund auf lit a eingeschränkt.
- Klasse 2: Fristbefunde nennen den offenen Ausgang an freien Tagen; `vbgSockel_grenze` gilt für jede Stimmenzahl; statt des Zahlenbeispiels steht der Allsatz `jahresbetrag_je_mitglied` im Befund und in der Modultabelle; die Modultabelle für Vorarlberg nennt `vbgSofort_plus_rest`; `litBInnerhalbDeckel` sagt nur den Deckel; die Kärntner Frage nennt § 2 Abs 4 und § 4 Abs 5 als nicht modelliert.
- Klasse 3 und 4: entfaltende Sätze als ausgewiesen gekennzeichnet; `sbgAntragsfrist_neu_vertreten` für alle Jahre und Tage; `vbg_zwei_abgeordnete_kein_sockel` für jeden Sockelbetrag; Vorbehalte in den Befunden; Satznamen eindeutig.

Nachtrag (Schlussprüfung, 22. Dezember 2026):
- `wahlwerbungZulaessig` heißt jetzt `wahlwerbungInnerhalbGrenze`: Geprüft wird nur die Höchstsumme des § 1a Abs 1, nicht die §§ 1b und 1c.
- `vbg_zwei_abgeordnete_kein_sockel` gilt für jede Stimmenzahl.
- Salzburg: Ob frühere Anpassungen in Jahren ohne Wertsicherung fortwirken (§ 16 Abs 7 und 10), steht nicht mehr als Tatsache im Kopf, sondern als offen. F1 des Rechtsreviews ging hier weiter, als der Text trägt.
- Rechtsprechung: Die erste Suche mit den vollen Titeln der Gesetze fand die Entscheidungen des VfGH und des VwGH nicht, weil das RIS den Titel zu
  ‚ParteienförderungsG‘ kürzt. Nachgetragen sind für Salzburg E 1406/2016 und G 62/2017 (zu § 4 Abs 3 in früheren Fassungen), für Kärnten Ra 2019/03/0003,
  2009/04/0034, B 1302/2013 und G 255/07. An den Definitionen ändert das nichts: Der geltende Wortlaut des § 4 Abs 3 ist modelliert.
