# Review K-LWKWO 1991 (Kärnten, 10000145): `KtnLWKWO`, Fragen `WahlkammernKaernten`

Nur gelesen (kein lake, kein RIS). Eigene Antworten und Grenztage aus dem Text zuerst; die Fragen-Datei zeigte beim Auszug auch Antworten, Funktionsrümpfe danach.
`Suche nach Nachbarnormen KtnLWKWO` findet den Ordner upstream nicht, `Suche nach Nachbarnormen Krnt 10000145`: „not in the list of norms in force“. Das K-LWKG liegt in keinem Zwischenspeicher: Muttergesetz (Mitgliederzahl, Kammerzugehörigkeit nach § 17 Abs 1 Z 1 lit e und g) NICHT verglichen.

## Klasse 1 (falsches Rechtsergebnis)

Keine sicheren.

## Klasse 2 (nicht gedeckt / Fehlzitat)

1. `KtnLWKWO/Wahlrecht.lean`, Docstring `waehlbar`: `wahlberechtigtAmStichtag` wird als „Landtagswahlrecht und Grundlage am Stichtag erfüllt“ beschrieben. § 17 Abs 1 Z 1 verlangt kein Landtagswahlrecht („ohne Unterschied der Staatsbürgerschaft“, nur „nicht ausgeschlossen“). Wer danach für eine Nichtösterreicherin `false` eingibt, erhält `.nein`. Der frühere Fund ist nur bei `wahlberechtigtNatuerlich` behoben. Vorschlag: „nicht vom Landtagswahlrecht ausgeschlossen und Grundlage am Stichtag“.
2. `Wahlrecht.ergaenzungRechtzeitig` (§ 38) sowie `Fristen.vierzehnTageNachStichtag` (§§ 11, 12): § 10 Abs 5 erlaubt der Landeswahlbehörde, eine Überschreitung der Termine der §§ 11, 12, 38, 42, 47 und 71 Abs 2 bei Verkehrsstörungen oder sonst unabweislichen Gründen für zulässig zu erklären. `some false` gilt also nicht ausnahmslos; weder Docstring noch „Nicht modelliert“ nennen § 10 Abs 5 (nur pauschal „Wahlbehörden §§ 4 bis 10“). Das Arbeitsblatt der Autoren führt § 10 als „ohne Wirkung auf die Fristen“: falsch. Vorschlag: Vorbehalt in beide Docstrings und Köpfe.
3. `Wahlrecht.lean`, Docstring `grundlageAmStichtag`: `eigentumM2` = „Betrieb oder Grundstück“ mit bloßer 1-ha-Schwelle (lit a). Grundstücke fallen unter lit b, die zusätzlich nachhaltige Nutzung, Abgabepflicht und Wirtschaften auf eigene Rechnung verlangt. Ein verpachtetes Grundstück von 2 ha, so eingegeben, ergäbe „wahlberechtigt“. Zugleich sagt der Kopf, lit b stecke in `sonstigeGrundlage`. Vorschlag: „Betrieb (lit a)“, Grundstücke nur über `sonstigeGrundlage`.
4. `Wahlrecht.lean`, Kopf „Annahmen der Wahlberechtigung“: beschreibt einen Parameter `paechter`, den es nicht mehr gibt („`paechter` heißt: … sonst gilt die Fläche nach lit a“). Das widerspricht `grundlageAmStichtag`, wo lit a und lit c nebeneinander stehen (`eigentumM2`, `pachtM2`).
5. `Fragen/WahlkammernKaernten.lean`, `frage_ktn_paechter_zwei_hektar`: Die Frage schließt Hauptberuf aus, die Antwort nennt als offenen anderen Grund gerade „hauptberuflich … (lit d)“. Wirklich offen bleiben lit e (Angehörige in Hofgemeinschaft), lit f (leitende Angestellte) und lit g (Übergeber); daher ist auch das einleitende „Nein.“ nicht gedeckt. Vorschlag: „Aus der Pacht allein nicht. Als Angehöriger, leitender Angestellter oder Übergeber (lit e bis g) kann es anders sein.“

## Klasse 3

- `Fristen.vierzehnTageNachStichtag`: „Die Wahlleiter (§ 11)“: § 11 Abs 1 erfasst nur die nach §§ 7 bis 9 bestellten (nicht den Landeswahlleiter).
- `Wahlrecht.lean`, „Nicht modelliert“: § 2 Abs 3 (Neuwahl binnen vier Wochen ausschreiben) fehlt.
- `Fristen.anfechtungRechtzeitig`: Einspruchsrecht hat nur der zustellungsbevollmächtigte Vertreter einer Partei mit rechtzeitigem Wahlvorschlag (§ 67); im Docstring nicht genannt.

## Geprüft ohne Befund

- Vier Fragen selbst gerechnet: 19. 3. 14 Uhr zu spät; 1. 4. rechtzeitig; 20. 2. rechtzeitig (Lesart „erster Tag zählt“, ausgewiesen); genau 2 ha Pacht reicht nach lit c nicht.
- Grenztage (Wahltag 25. 4. 2027, Stichtag 10. 1.): 37. Tag 19. 3., 24. Tag 1. 4., § 40 2. bis 4. 4., § 57a 16. 4., § 31 22. 4., 14/28/32 Tage 24. 1./7. 2./11. 2., Einsicht bis 20. 2., § 27 26. 2., § 67 +7. Alle wie im Modell.
- § 3 (36), 50 Unterschriften, 72 Bewerber (§ 40 streicht), 240 Euro, Flächengrenzen, Alter 16/18 samt `offen`, `wahltagZulaessig`, `mandateAm` mit `Wahlzahl.mandate` (Gleichstand `none`).
- `wahlvorschlagEingebracht` gegen § 34 Abs 6 und § 37 Abs 2; § 35 Abs 3 ist als nicht modelliert genannt.
- Arbeitsblatt der Autoren nachgelesen: § 22 (nur Frist der Kammer, ohne Wirkung vertretbar), § 39 (enthält eine Acht-Tage-Frist des Bewerbers, als nicht modelliert genannt), § 10 (siehe Klasse 2 Nr. 2).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2, 1 | Behoben: Docstring von `waehlbar`. |
| Klasse 2, 2 | Behoben: § 10 Abs 5 als Vorbehalt in den Docstrings und unter „Nicht modelliert“. |
| Klasse 2, 3 und 4 | Behoben: Flächeneingabe und Kopf beschreiben die heutigen Parameter. |
| Klasse 2, 5 | Behoben: Antwort der Pächterfrage. |
| Klasse 3 | Behoben: Wahlleiter, § 2 Abs 3, Einspruchsberechtigte ergänzt. |

## Nachtrag nach der Durchsicht

Beim Lesen der acht Entscheidungen des LVwG Kärnten zeigte KLVwG-2091/4/2016: Ein Berichtigungsantrag, der am letzten Tag nach dem Ende
der kundgemachten Einsichtszeit einlangt, ist verspätet. `berichtigungRechtzeitig` antwortete für den ganzen letzten Tag mit `ja`.
Geändert: Am letzten Tag entscheidet die neue Eingabe `inEinsichtszeit`; Frage, Grenzfälle und die Abschnitte Rechtsprechung sind
angepasst. Diese Änderung hat kein zweiter Reviewer gesehen.
