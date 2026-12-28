# Semantische Prüfung (vor dem PR): Wiener Kindergarten, Bewilligung, Aufsicht, Verordnung, Räume

Geprüfte Dateien:
- `AustrianLawLean/WrKGG/Bewilligung.lean`
- `AustrianLawLean/WrKGG/Aufsicht.lean`
- `AustrianLawLean/WrKGG/Verordnung.lean`
- `AustrianLawLean/WrKGG/Raeume.lean`
- `AustrianLawLean/Fragen/WienKindergartenBetrieb.lean`

Geprüft gegen die gespeicherten Texte von WKGG (Gesetzesnummer `20000263`), WKGVO (`20000264`) und die gespeicherten
Entscheidungen. Es wurde nichts gebaut und nichts neu abgefragt. Die älteren Module in `WrKGG/` wurden nicht geprüft.

Zum Ablauf: Antworten und Grenztage wurden zuerst aus Wortlaut, Fragen und Signaturen notiert, dann mit dem Modell verglichen.
Die Fragen selbst gehen im Ergebnis gleich aus; die Abweichungen liegen bei den Annahmen und Funktionen unten. Verdrehte
Ungleichungen wurden nicht gefunden. Die Zahlen der §§ 2 und 3 Abs 1 WKGVO und die Posten je Gruppe stimmen. Die Normzitate
in „…“ stehen in den gespeicherten Texten.

## Klasse 2: Widerspruch zur Rechtsprechung

### 2.1 `Aufsicht.Behebung`: verspätete Behebung zählt nicht sicher als unterblieben
- `Behebung.behoben` sagt: „verspätete Behebung zählt als `unterblieben` (**Lesart**, gestützt auf VGW-122/008/403/2020)“. Damit
  gibt `widerruf (.voraussetzungen .unterblieben)` bzw. `(.paedagogik .unterblieben)` sicher `.widerruf`.
- Das im Kopf selbst angeführte LVwG Wien 11. 2. 2020, VGW-122/043/11295/2018, entscheidet zu Z 3 das Gegenteil: »Zwar wurde
  damit der von der Behörde festgestellte Mangel erst nach Ablauf der eingeräumten Frist behoben. Da aber entscheidungswesentlicher
  Zeitpunkt die Sach- und Rechtslage der Entscheidung der Behörde ist«, lag der Widerrufsgrund bei Erlassung des Bescheides
  nicht (mehr) vor.
- In VGW-122/008/403/2020 bestand der Mangel auch noch bei der Entscheidung des Gerichts. Die Aussage, es komme nur auf die
  Erfüllung innerhalb der Frist an, steht dort zur Abgrenzung gegen die Gründe des Versäumnisses.
- **Korrektur:** eigener Konstruktor `verspaetetBehoben` (nach Fristablauf, vor dem Bescheid) mit offenem Ausgang (`Folge.offen`;
  `zuWiderrufen` dann dreiwertig oder mit `…W`-Sicht). Eintrag unter `## Spannungen` (Art: Gerichte) und Docstring anpassen.

## Klasse 3: zu sicheres Ergebnis oder fehlende Bedingung

### 3.1 `Verordnung.uebernachtungZulaessig`: „darf nur“ wird zum sicheren Ja
- § 9 Abs 1 WKGVO: „darf nur für jene Kinder vorgesehen werden“. Das ist eine notwendige Bedingung. Die Funktion gibt `true`
  („zulässig“), und `uebernachtung_gdw` sagt „Eines von beiden genügt“. Betten, Dusche, Personal und Höchstdauer (Abs 2 bis 5)
  sind keine Eingaben.
- **Korrektur:** `Wertung` (`nein`, wenn keines von beiden; sonst `offen`) oder Name und Docstring auf „nach Abs 1 nicht
  ausgeschlossen“ (`uebernachtungNichtAusgeschlossen`).

### 3.2 `Bewilligung.betriebslage`: `.zulaessig` aus der notwendigen Bedingung
- § 5 Abs 1: „nur mit Bewilligung“. Mit Bewilligung ist nur die Schließung nach Abs 4 ausgeschlossen. Außerdem liefert
  `betriebslage false true` auch dann `.zulaessig`, wenn die Altbewilligung widerrufen wurde.
- **Korrektur:** Konstruktor `.keineSchliessungNachAbs4`; Eingaben als „aufrechte Bewilligung“ beschreiben.

### 3.3 `Bewilligung.kinderschutzkonzeptFristgerecht`: Fristende am Sonntag und Adressatenkreis
- Der 31. Dezember 2023 war ein Sonntag. Die Funktion gibt für den 1. und 2. Jänner 2024 sicher `false`. Ob sich die Frist
  verschiebt (etwa nach § 903 ABGB), sagt § 16 Abs 7 nicht.
- Die Frist gilt nur „für jene Standorte, die bereits über eine Bewilligung gemäß § 5 verfügen“. Das ist keine Eingabe; für
  später bewilligte Standorte antwortet die Funktion trotzdem.
- **Korrektur:** Eingabe `bereitsBewilligt` (sonst `none`); bis 31. 12. 2023 `ja`, 1. und 2. 1. 2024 `offen`, danach `nein`
  (Lesarten nennen, `kinderschutz_grenze` anpassen).

### 3.4 `frage_kuechenzelle`: zwei Merkmale der Küchenzelle fehlen
- § 4 Abs 6 Z 1 WKGVO verlangt eine „fest montierte und geschlossene Abtrennung“. Die Frage nennt nur die Höhe und antwortet,
  die Zelle genüge als Küche. `Kueche.zelle` führt die zwei Merkmale nur im Docstring.
- **Korrektur:** die Merkmale als Eingaben führen, mindestens aber die Frage auf „fest montierte, geschlossene Abtrennung“
  ergänzen.

## Klasse 4: kleinere Unschärfen

- `Bewilligung`, „Nicht modelliert“: § 5 Abs 1 Satz 2 (Anspruch auf Bewilligung), § 5 Abs 2 (Auflagen bei Erteilung) und § 8 Abs 4
  (Meldung der Förderstelle) fehlen weiterhin, ebenso § 16 Abs 5. Die Zwischenüberschrift „Kinderschutzkonzept und
  Managementausbildung“ verspricht die nicht modellierte Managementausbildung. **Korrektur:** nennen, Überschrift kürzen.
- `frage_familiengruppe`: Nach einem Widerruf erlaubt § 11 Abs 3 WKGG eine vorübergehende Überschreitung in einem anderen
  Kindergarten. **Korrektur:** Annahme „kein Fall des § 11 Abs 3 WKGG, kein Projekt nach § 3 Abs 1b“.
- `Raeume.kochenGestattet .keine = false`: § 8 Abs 5 verbietet das Kochen nur in Küchenzellen. **Korrektur:** im Docstring sagen,
  dass ohne Küche oder Zelle § 4 Abs 6 Z 1 verletzt ist und das `false` nicht aus § 8 Abs 5 folgt.
- `Verordnung.aufenthaltZulaessig`: `true` heißt nur „innerhalb der 32 Stunden“, nicht zulässig nach § 9 im Ganzen.
  **Korrektur:** im Docstring sagen oder umbenennen.
- Satznamen, die es im Projekt schon gibt: `antrag_vollstaendig_gdw`, `widerruf_monoton`, `verstaendigung_gdw`,
  `ausschluss_geht_vor`, `fortbildung_grenzen`, `flaeche_grenze`, `frage_beschwerde`. Sie liegen in eigenen Namensräumen;
  AGENTS.md verlangt projektweit eindeutige Namen.

## Stichprobe zum Prüfblatt

- § 9 WKGG (Verordnungsermächtigung, keine Folge): passt.
- §§ 10a, 12a WKGG (nicht modelliert, Datenverarbeitung): passt.
- § 9a WKGVO (nicht modelliert): Einordnung passt; Abs 2 enthält eine Pflicht der Behörde und ist als nicht modelliert genannt.
- Nebenbei: Das Prüfblatt führt § 6 WKGG unter „modelliert“, das Modul führt ihn unter „Nicht modelliert“.
- § 16 Abs 7 („Modell rechnet den genannten Tag“): siehe 3.3.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 2.1 verspätete Behebung | `Behebung.verspaetetBehoben` mit `Folge.strittig`, `zuWiderrufen` dreiwertig, Eintrag „Spannungen“ |
| 3.1 Übernachtung | `uebernachtungNachAbs1`: `nein` oder `offen` |
| 3.2 `betriebslage` | `keineSchliessungNachAbs4`, Eingaben als aufrechte Bewilligung beschrieben |
| 3.3 Kinderschutzkonzept | Eingabe `bereitsBewilligt`; 1. und 2. Jänner 2024 offen |
| 3.4 Küchenzelle | Frage nennt die fest montierte, geschlossene Abtrennung |
| Klasse 4 | „Nicht modelliert“ ergänzt, Annahme zur Familiengruppe, Docstrings, doppelte Satznamen umbenannt (`frage_beschwerde` steht in eigenem Namensraum und bleibt) |

## Nachtrag (Schlussdurchsicht)

| Fund | Was geschehen ist |
| --- | --- |
| `eingehalten`, `flaecheReicht`: sicheres „nein“ von 2003 bis 2006 auch für Altbewilligungen, die nach § 16 Abs 3 WKGG drei Jahre Zeit hatten | Antwort erst ab 2. März 2006, davor `none`; Grenztage im Satz und im Beispiel |
| `frage_flaeche`, `flaecheReicht`: Nachsicht von der Bodenfläche (§ 16 Abs 3a WKGG) nicht genannt | als Annahme genannt |
| VGW-122/043/11295/2018 äußert sich zum Behebungsauftrag bei Z 4 an zwei Stellen verschieden | im Abschnitt „Rechtsprechung“ genannt |
