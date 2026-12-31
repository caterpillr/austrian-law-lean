# Zweite Durchsicht vor dem PR: Salzburger Landtagswahlordnung 1998, Wahlverfahren (10001107)

Geprüft: `AustrianLawLean/SbgLTWO/{Waehlerverzeichnis,Wahlkarte,Wahlvorschlag,Stimmzettel}.lean`,
`AustrianLawLean/Fragen/LandtagswahlSalzburg.lean`, Prüfblatt und Begleittext. Quellen: die zwischengespeicherten RIS-Texte
(Einzeldokumente und Gesamtfassung am 31. Dezember 2026) und LGBl. Nr. 142/2026. Vorgehen nach `semantische-pruefung`: zuerst
Gesetzestext, eigene Antworten und Grenztage, dann das Modell, erst danach das erste Review. Keine RIS-Abfrage, kein Lake-Bau (die
Ergebnisse sind aus dem Code gelesen). Die Rechtsprechung wurde nicht geprüft. Keine Rechtsauskunft.

## Schritt 1: eigene Antworten und Grenztage

Stichtag 1. März 2027: Einsicht 2. bis 6. April; ein Berichtigungsantrag am 7. April ist nach § 28 verspätet, für den Weg nach § 22a
Abs 6 (zwei Wochen ab Verständigung) ist das offen. Wegzug 1. März 2017: Antrag am 1. März 2027 ja, am 2. März nein. Telefon: nein.
Verlorene Wahlkarte: kein Duplikat. Loser Stimmzettel 2027 bei leerem Kuvert: kein Nichtigkeitsgrund mehr, die Stimme zählt aber als
ungültiger Stimmzettel. Ohne Erklärung: nichtig. 100 Unterstützer in Lungau/Pongau 2027: nein. Ohne Beitrag: nicht eingebracht,
außer der Mangel wird erst nach der Veröffentlichung festgestellt (§ 44 Abs 1). Zwei Parteien: ungültig. Nur Bewerber: gültig. Fremde
Vorzugsstimme: nicht beigesetzt. Beschriftetes Kuvert 2027: ungültig. Einspruch am 20. April nach Verlautbarung am 12. April: zu
spät. Fernbleiben: Verlust erst mit Erkenntnis des VfGH.

Wahltag 11. April 2027: Antrag auf Wahlkarte bis 8. April, Wahlvorschlag bis 17. Februar 13:00, Fristen „am 48., 44., 41. Tag“:
22. Februar, 26. Februar, 1. März. Freie Tage verschieben nichts (§ 110 Abs 1). Diese Tage stimmen mit dem Modell überein.

## Funde

Keine Funde der Klassen 1 und 2.

### Klasse 3

**1. Loser Stimmzettel: Die Antwort verschweigt, dass die Stimme nicht zählt.** `frage_sbg_briefwahl_loser_stimmzettel`, Befund zu
`briefwahl` in `Wahlkarte.lean`.
Die Frage sagt: Der Stimmzettel liegt lose in der Wahlkarte, das Kuvert ist auch drin. Die Antwort „Nein“ trifft nur die
Nichtigkeit nach § 54a Abs 4. Ab 2027 legt die Wahlbehörde nur die Wahlkuverts in die Urne (§ 77 Abs 6: „Die Wahlbehörde legt die
Wahlkuverts der miteinzubeziehenden Wahlkarten in die Wahlurne.“), und § 74 Abs 2 sagt: „Leere oder abgesehen vom Aufdruck gemäß
§ 58 Abs 1 beschriftete Wahlkuverts zählen als ungültige Stimmzettel.“ Ein Leser schließt aus der Antwort, seine Stimme zähle.
Der Befundsatz „Ob ein loser Stimmzettel dann mitgezählt wird, regelt § 54a nicht“ lässt das ebenfalls offen.
Behebung: In Antwort und Befund ergänzen: Ist das Kuvert leer, zählt die Stimme als ungültiger Stimmzettel (§§ 74 Abs 2, 77 Abs 6);
als zweite Aussage `kuvert ⟨2027, 4, 11⟩ false true false = .ungueltigeStimme` in den Satz nehmen.

**2. § 44 Abs 1 Satz 2 fehlt.** `Wahlvorschlag.maengel`, `eingebracht`, `ohne_beitrag_nie_eingebracht`, Befund „Zwei Folgen für
Mängel“, `frage_sbg_ohne_beitrag`.
§ 44 Abs 1: „Nach der Veröffentlichung an Wahlvorschlägen festgestellte Mängel berühren die Gültigkeit dieser Wahlvorschläge
nicht.“ Der Dateikopf zitiert den Satz, aber keine Definition liest ihn, und unter „Nicht modelliert“ steht nur § 44 Abs 2 bis 6.
Ein erst nach der Veröffentlichung bemerkter fehlender Beitrag ergibt im Modell trotzdem `some false`.
Behebung: Eingabe „Mangel erst nach der Veröffentlichung festgestellt“ (dann gültig), oder in Docstring von `eingebracht`, Befund
und Antwort die Voraussetzung „vor der Veröffentlichung geprüft“ nennen und die Ausnahme dazuschreiben.

**3. Amtliches Kuvert und daneben ein fremdes: ab 2027 fest als nichtig entschieden.** `Wahlkarte.nichtigNeu`.
§ 54a Abs 4 (2027) Z 7: „die Wahlkarte nur ein anderes oder mehrere andere als das Wahlkuvert enthält“, Z 8: „die Wahlkarte zwei
oder mehrere Wahlkuverts enthält“. Mit „Wahlkuvert“ meint Z 7 das amtliche; Z 7 greift nur, wenn kein amtliches dabei ist, und ob
Z 8 ein fremdes Kuvert mitzählt, ist offen. `amtlicheKuverts + andereKuverts != 1` entscheidet für `1 + 1` auf nichtig, ohne Lesart
und ohne Beispiel. (Bis 2026 nennt Z 4 ein fremdes Kuvert „ein anderes Wahlkuvert“; dort ist die Lesart des Modells näher am Text.)
Behebung: für diesen Fall ab 2027 einen offenen Ausgang (`none`), oder die Lesart im Kopf nennen und mit einem Satz zeigen.

**4. „Nur vor Wahlbehörden der ausstellenden Gemeinde“ lässt die Ausnahme weg.** Befund „Wahllokal“ in `Wahlkarte.lean`.
§ 64 Abs 1 Satz 3: „Bei Wahlkarten gemäß § 34 Abs 3 ist das Wählen mit Wahlkarte auch vor besonderen Wahlbehörden (§ 67)
außerhalb der Gemeinde, in der der Wähler im Wählerverzeichnis eingetragen ist, möglich.“ `wahlkarte_im_lokal` enthält die Ausnahme,
der Befundtext nicht.
Behebung: „außer mit einer Wahlkarte nach § 34 Abs 3 vor einer besonderen Wahlbehörde“ ergänzen.

**5. „Nein“ zum Berichtigungsantrag trotz offenen Wegs.** `frage_sbg_verzeichnis_nach_einsicht`.
Die Frage lautet allgemein „mit einem Berichtigungsantrag“. § 22a Abs 6: „Dieser Berichtigungsantrag gilt als Berichtigungsantrag
betreffend das Wählerverzeichnis im Sinn des § 28.“ Das Modell lässt selbst offen, ob seine Zwei-Wochen-Frist die Einsicht
überdauert. § 30 Abs 4, den die Antwort daneben nennt, ist kein Berichtigungsantrag.
Behebung: Frage auf eine Person mit Hauptwohnsitz im Inland einschränken („jemand, der in Salzburg wohnt“).

### Klasse 4

**6.** `frage_sbg_vorzug_fremde_partei`: Die Antwort sagt auch „die Stimme für Partei 2 bleibt“; der Satz zeigt nur
`vorzug 2 [⟨7, 3⟩] = none`. Behebung: `bewertung … { musterZettel with parteien := [2] } = .gueltig 2` dazunehmen.

**7.** Befunde, die nur den Wortlaut wiedergeben: „Vorzugsstimme für eine fremde Partei“, „Zwei Stimmzettel für zwei Parteien“
(`Stimmzettel.lean`), „Überzählige Bewerber werden gestrichen“, „Zwei Folgen für Mängel“ (`Wahlvorschlag.lean`). Behebung: streichen;
die Änderungen 2027 und das Rückporto bleiben als echte Befunde.

**8.** Docstring von `Wahlkarte.stimmeImLokal` nennt einen Parameter `ausserhalb`, den es nicht gibt (`besondere`,
`karteNachAbs3`).

**9.** § 34 Abs 4 (ab 2027, Verzicht auf den Besuch der besonderen Wahlbehörde) ist weder modelliert noch unter „Nicht modelliert“
genannt. § 58 Abs 2 (Beschriftungsverbot, Geldstrafe bis 500 Euro) ebenso.

**10.** Prüfblatt, Zeile §§ 56 bis 67: „§ 58 Abs 2 Beschriftungsverbot im Kopf von Stimmzettel.lean“. Dort steht es nicht.
Behebung: Zeile berichtigen oder den Satz in den Kopf setzen.

**11.** Begleittext: „13 Alltagsfragen“; die Datei hat 14.

## Prüfblatt

Drei als ohne Wirkung geführte Abschnitte nachgelesen: §§ 32 und 32a (Abschluss des Verzeichnisses, Zahlenmeldungen): trägt.
§§ 56, 57, 58, 59, 61, 62 und 65 (Leitung, Wahlhandlung, Kuverts, Identität): für die modellierten Ergebnisse ohne Wirkung; zur
Angabe bei § 58 siehe Fund 10. §§ 101, 111 und 111a (Mitteilung, Abgabenfreiheit, Verweisungen): trägt. § 77 (Zeile „75-86“) wirkt
auf die Antwort zum losen Stimmzettel (Fund 1).

## Vergleich mit dem ersten Review

Die im Code nachgesehenen Behebungen (Briefwahl-Kuvert, Wahlausschreibung, erlegter Beitrag, Zurückziehen ohne Unterschrift,
`vorzug`, Eintragungsjahr, Fensterfall in `abschriftenBis`, `auslandNachtrag`) sind umgesetzt. Die Funde 1 bis 5 stehen dort nicht;
Fund 5 betrifft den Rest von dessen Fund 7.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Frage ergänzt (leeres Kuvert), Satz um `kuvert` erweitert |
| 2 | Docstrings, „Nicht modelliert“ und Antwort nennen die Prüfung vor der Veröffentlichung |
| 3 | `briefwahl` ist für ein amtliches plus fremdes Kuvert ab 2027 `none`, mit Beispiel |
| 4 | Ausnahme § 34 Abs 3 im Befund ergänzt |
| 5 | Frage auf Wohnsitz im Land eingeschränkt |
| 6 | `bewertung` in den Satz aufgenommen |
| 7 | Vier Befunde gestrichen |
| 8 | Docstring berichtigt, falls der Name vorkam |
| 9 | Unter „Nicht modelliert“ genannt |
| 10 | Kopf von `Stimmzettel.lean` nennt § 58 Abs 2 |
| 11 | Zahl im PR-Text berichtigt |
