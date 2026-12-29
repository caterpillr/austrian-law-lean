# Review: Sanitätsberufe, Berechtigung und Ausbildung (MMHmG, MABG, MusThG)

Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, 29. 12. 2026. Erst eigene Antworten aus dem
Gesetzestext, dann Vergleich mit dem Modell. Kein `lake`-Lauf, keine RIS-Abfragen, Rechtsprechungsangaben nicht nachgeprüft.

## Ergebnis

Klasse 1: keine. Klasse 2: ein Fund. Klasse 3: vier. Klasse 4: fünf.

Die acht eigenen Antworten stimmen mit `Fragen/Sanitaetsberufe.lean` überein (16 Jahre: nein; 12. 1. 2030 als Samstag: offen;
Verurteilung allein nach § 8 Abs 5: kein Ausschluss; 433 von 1 300 Theoriestunden: zu wenig; Pflegehilfe plus eine Assistenz:
nur mit 2 500 Stunden; Verurteilung mit Befürchtung: nein; ohne Eintragung: nein; Ruhen: nein).

## Klasse 2

1. `MABG/Berechtigung.lean`, `ordinationInAusbildungW`: § 25 Abs 4 lässt die Berechtigung nur erlöschen, wenn der erfolgreiche
   Abschluss nach drei Jahren nicht nachgewiesen werden kann. Der Nachweis ist keine Eingabe und keine genannte Annahme; nach
   dem Fristende kommt immer `nein`, auch für jemanden, der rechtzeitig abgeschlossen und nachgewiesen hat. Vorschlag: Eingabe
   `abschlussNachgewiesen` (dann Ausgang „nicht mehr in Ausbildung“ bzw. `offen`) oder die Annahme „ohne Abschluss“ im
   Docstring und im Kopf nennen.

## Klasse 3

1. `MABG/Berechtigung.lean`, `Weg.fachdienstNach37`, und `MMHmG/Berechtigung.lean`, `Weg.uebergang`, `Weg.fachdienstNach39`:
   Die Voraussetzungen (Berechtigung beim Inkrafttreten; oder Ausbildung bis 31. 12. 2012 begonnen **und erfolgreich
   absolviert**, § 37 Abs 3, § 39 Abs 4 MABG) sind keine Eingaben, sondern stecken in der Wahl des Weges. Der Docstring von
   `fachdienstNach37` sagt das nicht; bei begonnener, nicht abgeschlossener Ausbildung darf der Weg nicht gewählt werden.
2. `MusThG/Berechtigung.lean`, `fortbildungVersaeumt`: § 36 Abs 5 gilt nur für Abs 1 Z 7. `eingetragenNach36` unterscheidet
   Z 6 und Z 7 nicht; die Einschränkung steht nur im Doc-Kommentar, für Z 6 gesetzt ergibt sich `nein`.
3. `MusThG/Berechtigung.lean`, `ausuebungW`, `voraussetzungenW`: Ist eine Voraussetzung nach der Eintragung weggefallen, ist
   die Berechtigung nach § 17 Abs 1 (bei Eignung und Vertrauenswürdigkeit erst nach Abs 4 und 8) bescheidmäßig zu entziehen.
   Das Modell sagt schon vorher `nein`. Das ist eine vertretbare Lesart, steht aber nicht unter „Lesarten“.
4. `MABG/Ausbildung.lean`, `umfangAm`: Nicht gesagt ist, dass `stichtag` der Beginn der Ausbildung sein muss. Eine nach
   § 35 Abs 5 bis 31. 12. 2013 begonnene Sanitätshilfsdienstausbildung nach altem Recht fällt nicht unter § 20.

## Klasse 4

1. Befunde und Modultabellen führen Sätze als Ergebnisse, die nur eine Definition entfalten
   (`umfang_drei_bedingungen`, `drittel_grenze_laborassistenz`, `verurteilung_*`, `befuerchtung_ohne_verurteilung_unerheblich`,
   `fehlend_schlaegt_offen`, `fehlend_schlaegt_offen_mt`, `ruhen_schliesst_aus`). AGENTS.md verlangt dafür die Kennzeichnung
   „ausgewiesen“ und keinen Platz als Schlüsselsatz; gekennzeichnet ist nur `stunden_summe`.
2. `python3 tools/stellen.py` meldet Sätze ohne Zuordnung. Sie sind modelliert, es fehlen nur die `@key`: § 18 Abs 1 Z 4 MMHmG
   (`schulbildungW`); § 12 Abs 2 Z 1, Z 2 lit b, Z 3 und Abs 3 Z 1, Z 2 lit a und c MusThG (Felder von `Person`,
   `voraussetzungenW`, `besondere`; lit a bis c als eine Eingabe `gleichgehalten`). Die Einleitungssätze sind ohne Inhalt.
3. `@nicht-modelliert` für `p18/abs1/z2`, `z3` (MMHmG), `p14/abs1/z1`, `z4` (MABG) und `p12/abs3/z2/litb` (MusThG)
   widerspricht den Eingaben, die das Ergebnis bestimmen; gemeint ist „nur als Eingabe“.
4. `MMHmG/Berechtigung.lean`, „Verweis im Gesetz“: Auf den aufgehobenen § 8 Abs 3 verweist auch § 51 Abs 1 Z 2, nicht nur
   § 19 Abs 1 Z 2. Nach AGENTS.md 8a gehört das als Datei nach `site/fehler/` (keine vorhanden; ein Issue braucht den Eigentümer).
5. `MABG/Berechtigung.lean`, „Berechtigt ist nicht überall tätig“: § 18 Abs 2 erlaubt daneben die Arbeitskräfteüberlassung.

## Abdeckung der Prüfpunkte

* MMHmG: §§ 8, 17, 18, 26, 80, 85, 89 und § 39 MABG verglichen. Fristende (§ 17 Abs 3), 17. Geburtstag samt 29. Februar,
  § 89 Abs 7 (1. 3. 2015), § 18 Abs 2 als bloßes „kann“: in Ordnung. Ältere Fassungen §§ 8, 18 stimmen mit dem Kopf.
* MABG: §§ 14, 18, 20, 21, 25, 35 bis 37, 42. Grenzen Hälfte und Drittel, 2 500 Stunden als Schlussteil (Lesart genannt),
  § 35 Abs 6 mit `offen`, „jedenfalls“, „und“ in § 14 Abs 2: in Ordnung.
* MusThG: §§ 12, 15, 15a, 16a, 17, 34, 36, 39. Eintragung nur notwendig, Sprache bei § 36 `offen`, Ruhen ab 1. 1. 2025,
  vorübergehend `offen`: in Ordnung. § 34 (Haftpflicht) ist Pflicht, keine Voraussetzung des § 12.

## Erledigung

| Fund | Was getan |
| --- | --- |
| K2 § 25 Abs 4 Nachweis | `ordinationInAusbildungW` hat die Eingabe `abschlussNachgewiesen`; mit Nachweis `offen` (dann § 14), Beispiel ergänzt. |
| K3.1 Voraussetzungen im Weg | Bei `fachdienstNach37`, `fachdienstNach39`, `uebergang` als durch die Wahl des Weges vorausgesetzt genannt, samt „erfolgreich absolviert“. |
| K3.2 § 36 Abs 5 nur Z 7 | Neues Feld `nachZ7`; Beispiel für beide Fälle. |
| K3.3 Entziehung § 17 | Lesart im Kopf genannt. |
| K3.4 `stichtag` in `umfangAm` | Als Beginn der Ausbildung genannt, § 35 Abs 5 ausgenommen. |
| K4.1 Entfaltungssätze | In den Docstrings als ausgewiesen gekennzeichnet; die Modultabellen nennen sie weiter als Fundstellen. |
| K4.2 fehlende `@key` | Ergänzt; offen bleiben nur Einleitungssätze ohne Inhalt. |
| K4.3 `@nicht-modelliert` | Begründungen auf „nur als Eingabe“ geändert. |
| K4.4 § 51 Abs 1 Z 2 | Im Kopf genannt; keine Fehlerseite (braucht ein Issue). |
| K4.5 § 18 Abs 2 | Arbeitskräfteüberlassung im Kopf genannt. |
