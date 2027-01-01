# Gegenprüfung: Klubfinanzierung Burgenland, Niederösterreich, Oberösterreich (1. 1. 2027)

## Vorgehen und Blindvergleich
Erst eigene Antworten aus den Gesetzestexten und LGBl. OÖ Nr. 122/2026, dann Vergleich mit dem Diff (gleich dem Arbeitsbaum). Kein Build.
Alle neun Fragen stimmen mit meinen Antworten überein: Regierungsmitglied zählt nicht; Termine 1.2./1.5./1.8./1.11.; Wechsel am 15.3. wirkt ab 1.4.;
3 Abgeordnete bilden keinen Klub; Förderung ab 1.4.2027; 282.000 Euro nur als Untergrenze (§ 4); Antrag bis 31.12.2026; 3 von 7 gibt Zuschlag, 2 von 5 nicht;
2026 und 2027 keine Anpassung (LGBl. 122/2026 Art VIII, in Kraft 1.1.2027; im RIS-Text noch nicht eingearbeitet, vom Modell richtig berücksichtigt).
Die Abweichungen liegen in Stichtag, Prosa und Nebenangaben.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)
Keine.

## Klasse 2 (sachlicher Widerspruch)
1. `OoeLKFG/Landesbeitrag.lean:98`, `gesamtbetragAm`: wendet die erst am 1.1.2027 in Kraft tretende Fassung auf frühere Stichtage an.
   LGBl. 122/2026: „Dieses Landesgesetz tritt mit 1. Jänner 2027 in Kraft.“ Am Stichtag 2026 entfiel nur die Anpassung „für das Jahr 2026“ (LGBl. 99/2025).
   Gegenbeispiel: `gesamtbetragAm ⟨2026,6,1⟩ 2027 121090000 110 100 = some 121090000`; nach dem damals geltenden Text wäre 2027 anzupassen (133199000, unter der Index-Lesart).
   Behebung: bei `stichtag.jahr < 2027 ∧ jahr = 2027` die alte Regel rechnen oder `none`.
2. `NOeLKFG/Klubbeitrag.lean:55`, `## Nicht modelliert`: „§ 2 Abs 1 Satz 1 und Abs 3 (Klubanteil nur auf Bitte der Klubs, …)“.
   Eine solche Voraussetzung gibt es nicht. § 2 Abs 1 Satz 1: „Den Landtagsklubs gebührt … jährlich ein Beitrag.“ Weder Antrag noch Bitte, auch nicht in § 2 Abs 3 oder § 3.
   Gegenbeispiel: Ein Klub, der nichts beantragt, hat den Anspruch trotzdem. Auch der Rest des Punktes („kein Antrag und keine Bedingung sind Eingaben“) ist unverständlich.

## Klasse 3 (überzogen, nicht mitbewiesen)
3. `NOeLKFG/Klubbeitrag.lean:48,74`, `klubBildet`: Die Lesart, dass Regierungsmitglieder bei „Mehr als drei Abgeordnete“ (§ 1 Abs 1) mitzählen, ist fest eingebaut.
   § 1 Abs 2 sagt nur, welchem Klub sie angehören. Gegenbeispiel: 3 Abgeordnete und 1 Landesrat: nach Docstring `klubBildet 4 = true`, nach dem engen Wortlaut kein Klub.
   Kein Satz zeigt den Unterschied (AGENTS.md, offene Lesarten). Behebung: zwei Eingaben, bei Abweichung offen.
4. `OoeLKFG/Landesbeitrag.lean:53-54`: „der Anspruchsverlust … ist … als Folge `antragsfrist` gerechnet“. `antragsfrist` gibt nur ein Datum; kein Anspruchsverlust wird gerechnet.

## Klasse 4 (Unschärfen)
5. `OoeLKFG/Landesbeitrag.lean:16`: Die Änderung steht in Artikel VIII, nicht IX (IX ist das Inkrafttreten). Art VIII fasst den ganzen ersten Satz neu.
6. Ebenda `:56`: „oder einzustellen“ steht in § 3 Abs 2 Satz 1, nicht Satz 2 (Satz 2 ist der Stichtag).
7. Ebenda `:194`: „Betrag, der durch 50 geht, geht nicht in ganze Cent auf“ ist falsch: 100 Cent ergeben genau 3 Cent.
8. `NOeLKFG/Klubbeitrag.lean:16`: „für Zeiträume davor rechnet das Modell nichts“. `foerderBeginn`, `aenderungWirksamAb`, `klubAnteilCent?` haben keinen Stichtag (`foerderBeginn ⟨1970,1,15⟩` rechnet).
9. `BgldLKFG/Klubfinanzierung.lean:49`: „rechnet nur die Fassung ab 1. Jänner 2027“, aber `zahlungstermineAm` rechnet ab 2013.
10. `Landtagsklubs/Bausteine.lean:32,81`: „immer der Erste des Monats …, auch wenn die Veränderung selbst am Ersten war“ ist eine Lesart (Bgld/OÖ § 3 Abs 2) und nicht so bezeichnet.
11. `stand/Ooe-LKFG-10000338.json`, § 2: keine `notiz` zu LGBl. 122/2026; Nummer und Hash sind die der alten Fassung.
12. `PRUEFBLATT.md` veraltet: nennt `klubAnteilAm` (gibt es nicht mehr) samt Grenzfällen 2014/2015; zu Oö § 2 Abs 4 nur 2026, ohne LGBl. 122/2026.

## Prüfblatt und Rechtsprechung
Nachgelesen: Bgld § 1, NÖ § 2 Abs 1 Satz 2, Oö § 6: „ohne Einfluss auf die Rechnung“ trifft zu.
Wiederholte Abfrage (ris_gate, VfGH, Norm „Landtagsklub“ sowie „NÖ Landtagsklubs“): 0 Rechtssätze, wie angegeben. Volltexte nicht durchsucht.
Gazette seit 1.11.2026 (Suche nach Landtagsklub, Klubfinanzierung, für Bgld/NÖ auch Landtag, Förderung): nur OÖ LGBl. 122/2026 betroffen.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `gesamtbetragAm` gibt für 2027 an Stichtagen vor 2027 `none`. |
| 2 | Satz „auf Bitte der Klubs“ entfernt. |
| 3 | `klubBildetMitRegierung` mit offenem Ausgang. |
| 4 bis 7, 9 bis 11 | Prosa, Artikelnummer und stand-Notiz berichtigt. |
| 8 | Kopf: nur `klubBildetAm` prüft den Stichtag. |
| 12 | Prüfblatt-Nachtrag. |
