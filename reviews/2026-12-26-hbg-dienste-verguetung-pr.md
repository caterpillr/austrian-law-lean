# Zweites Review: HbG, Dienste und Vergütung (§§ 3 bis 5, 7, 8, 10 bis 13, 29, 31), 26. 12. 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Geprüft: `AustrianLawLean/HbG/Dienste.lean`, `AustrianLawLean/HbG/Verguetung.lean`, die Änderungen in `HbG/Pflichten.lean`,
`HbG/Entgelt.lean` und `Fragen/Hausbesorger.lean`, dazu die Stellen, die das erste Review geändert hat. Zuerst wurden eigene
Antworten und Grenzfälle aus Gesetzestext (samt früheren Fassungen) und Signaturen gebildet, dann verglichen (bei den Fragen
standen die ersten Antwortzeilen dabei sichtbar). Nichts gebaut, keine Mutation, kein RIS-Abruf; die Gegenbeispiele sind von
Hand ausgewertet.

Befunde: **K1: 0, K2: 3, K3: 3, K4: 5.**

## K1 (falsches Rechtsergebnis)

Keine.

## K2 (zu sicher, zu weit, fehlende Prüfung)

**K2-1. `Verguetung.verzicht` beachtet den Stichtag des § 31 Abs 5 nicht, obwohl es das Datum der Begründung kennt.**
§ 31 Abs 5: Das Gesetz ist auf Dienstverhältnisse, „die nach dem 30. Juni 2000 abgeschlossen werden, nicht mehr anzuwenden“.
`verzicht ⟨2005, 1, 1⟩ .ja true = .ja` und `verzicht ⟨2005, 1, 1⟩ .nein false = .nein`; `kein_verzicht_ohne_schrift` gilt für jedes
Datum ab dem 1. Juli 1970, und `ersatzentgelt` macht daraus `monatlich` oder `keines`. Die Frage zur Dienstwohnung
(`frage_dienstwohnung_ohne_verzicht`) sagt „für ab dem 1. Juli 1970 begründete Dienstverhältnisse“ und als einzige neben der
Sperrgeld-Frage nicht, dass sie nur für Verträge vor dem 1. Juli 2000 gilt. Ein Laie mit einem Vertrag von 2005 liest, sein
Anspruch auf die Dienstwohnung sei nicht weg.
Vorschlag: ab dem 1. Juli 2000 ein eigener Ausgang (`Option Wertung` mit `none`, oder `.offen`) mit Grenzbeispielen 30. 6. und
1. 7. 2000; in der Frage „Das gilt für Dienstverträge vor dem 1. Juli 2000“ ergänzen und „so gerechnet“ streichen.

**K2-2. `Dienste.wartungspflicht .dienstgang`: Die Bedingung „notwendig“ fehlt.**
§ 4 Abs 1 Z 2: „die Verrichtung der für das Haus notwendigen Dienstgänge“. `wartungspflicht .dienstgang w o true = .ja` für jeden
verlangten Gang, auch wenn er für das Haus nicht notwendig ist. Weder Parameter noch Doc-Kommentar noch Konstruktor nennen die
Bedingung. Vorschlag: Eingabe `notwendig : Wertung`, oder mindestens den Konstruktor ausdrücklich als „für das Haus notwendiger
Dienstgang“ ausweisen.

**K2-3. `Dienste.gehsteigpflicht`: `vereinbart : Bool` übergeht „ausdrücklich“.**
§ 4 Abs 3: „müssen ausdrücklich vereinbart werden“; RS0062910 verweist für Innenflächen auf genau diese Vereinbarung.
`leistungspflicht` unterscheidet seit dem ersten Review die Art der Vereinbarung und gibt bei schlüssiger `.offen`;
`gehsteigpflicht .winterdienstInnenwege true true` gibt auch bei bloß schlüssiger `nurVereinbarung` (also Pflicht).
Vorschlag: `Pflichten.Vereinbarung` übernehmen (schlüssig: offen), oder den Parameter `ausdruecklichVereinbart` nennen.

## K3 (Prosa sagt mehr als belegt, Lesart nicht gekennzeichnet)

* **K3-1. Dachlawine mit Vereinbarung: zwei Antworten.** `gehsteigpflicht .pflicht93Abs2 e true = .nurVereinbarung` (bindet),
  `leistungspflicht .dachlawineFachkraefte .ausdruecklich = .offen`, obwohl die Dachlawine nach dem Doc-Kommentar des
  Konstruktors unter § 93 Abs 2 StVO fällt und RS0062995 sagt, dass der Hausbesorger durch Rechtsgeschäft an die Stelle des
  Eigentümers tritt. Vorschlag: im Doc-Kommentar sagen, dass `gehsteigpflicht .pflicht93Abs2` die Arbeit ohne Fachkräfte meint,
  oder beide angleichen.
* **K3-2. RS0062902 gilt nur für lit a.** Der Rechtssatz nennt „die in § 4 Abs 1 Z 1 lit a HbG angeführten zeitlichen
  Mindestabstände“. Der Doc-Kommentar von `reinigungsmangel` sagt „RS0062902 mit § 4 Abs 1 Z 1“ und „Die Takte der lit a“; dass
  die Funktion für lit b bis d nur als Analogie gelten kann, steht nicht da. Vorschlag: „lit a“ und ein Satz zur Analogie.
* **K3-3. Lesart zu § 31 Abs 8 nur im Doc-Kommentar.** Die Ablösung je Gegenstand steht bei `festsetzung` als Lesart, nicht aber
  im Befund „Alte Verordnungen wirken noch“, im Geltungsbeginn und in der Antwort zu `frage_sperrgeld_quelle`, die sie als
  feststehend gibt. Vorschlag: je ein Halbsatz („so gelesen: je Gegenstand“).

## K4 (klein)

* `HbG/Pflichten.lean`, Geltungsbeginn: verstümmelter Satz „haben im RIS nur eine Fassung; Eine frühere Fassung führt das RIS
  nicht.“ Die zweite Hälfte streichen.
* `Dienste.lean`, „Nicht modelliert“: „die Pflicht zum Öffnen bei Rufanlage“ steht als nicht modelliert, `wartungspflicht
  .haustorAufVerlangen` (`oeffnungGesichert`) modelliert sie.
* `frage_heizung`: „muss vereinbart werden“; § 4 Abs 3 sagt „ausdrücklich“.
* `frage_innenwege`: Die Antwort zu Gängen, Laubengängen und Höfen ist im Satz nicht enthalten.
* `frage_sperrgeld_quelle`: Der Hinweis auf Dienstverträge vor dem 1. Juli 2000 fehlt.

## Nachprüfung der Korrekturen aus dem ersten Review

K1-1, K1-2, K1-3, K2-1, K2-2, K2-3, K2-5, K2-6, K3-1, K3-2, K3-3 und K4-1 sind im Code umgesetzt. Offen geblieben oder neu:
K2-4 (verstümmelter Satz, K4 oben), K3-4 (nur im Doc-Kommentar, K3-3 oben), K3-5 (nur `leistungspflicht`, K2-3 oben).
Importe, Modultabelle und `stand/` sind inzwischen nachgezogen.

## Zitate und Rechtssätze

Die „…“-Zitate der beiden Dateiköpfe wurden maschinell gegen die Gesetzestexte verglichen; keine Abweichung. Die Rechtssätze
des OGH wurden gegen den gespeicherten Abruf vom 26. 12. 2026 gelesen (nicht in `.ris-cache/`, sondern im Arbeitsordner des
Pakets): RS0062905, RS0062910, RS0062995, RS0062947, RS0115558, RS0111510, RS0062975, RS0062902, RS0063002, RS0063029,
RS0063018, RS0063007, RS0105947, RS0063266, RS0063068; Wortlaut und Wiedergabe stimmen. **Nicht überprüfbar:** die vier
VwGH-Entscheidungen (2004/08/0149, 97/08/0594, 83/13/0201, 2003/08/0234) samt den beiden wörtlichen Zitaten der Spannung zum
Materialkostenersatz; ihr Text liegt nicht gespeichert vor. Das erste Review gibt an, sie neu abgefragt zu haben.

## Prüfblatt

„no effect“ steht nur noch bei § 30a (Verweise in der jeweils geltenden Fassung); der Text gelesen, die Einstufung trifft zu.
§ 2 Z 2 und § 14a sind inzwischen als nicht modelliert geführt. § 14b ist in `HbG.Dienstverhinderung` geführt.

## Erledigung

| Fund | Behandlung |
|---|---|
| K2-1 | Behoben: `verzicht` gibt ab dem 1. Juli 2000 `offen`, Grenzbeispiele ergänzt, Frage nennt die Grenze. |
| K2-2 | Konstruktor und Docstring nennen die Notwendigkeit für das Haus. |
| K2-3 | Parameter heißt `ausdruecklichVereinbart`. |
| K3-1 | Docstring von `gehsteigpflicht` grenzt gegen die Fachkräftearbeit ab. |
| K3-2 | Rechtssatz auf lit a beschränkt, lit b bis d als Analogie. |
| K3-3 | Lesart im Modulkopf und in der Frage genannt. |
| K4 | Satz in `Pflichten` berichtigt, Rufanlage aus „Nicht modelliert“ genommen, Fragen ergänzt bzw. gekürzt. |

Nicht geprüft bleibt: die Entscheidungstexte des VwGH (nicht zwischengespeichert). Die Korrekturen hat kein zweiter Prüfer gelesen.
