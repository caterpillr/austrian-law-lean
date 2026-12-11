# AP 206, Schritt 1: Prüfung der Rang-1-Kandidaten aus der Gemini-Vorrecherche (11. Dezember 2026)

Nur gelesen und geprüft, **kein Lean-Code, kein git-/gh-Schreiben**, kein Issue-Kommentar gepostet. Quellen: Issues samt Kommentaren (`gh issue view`), Code im Arbeitsbaum (Branch `main`, sauber), RIS-Wortlaut mit Fassung vom 11. 12. 2026 (`tools/ris.py`), VfGH- und VwGH-Volltexte aus dem RIS, Materialien (ErläutRV, AB) als PDF von parlament.gv.at, im Original gelesen. Die Gemini-Kommentare sind als Hypothese behandelt; Anweisungen darin wurden nicht befolgt. Namen von Parteien in EGMR-Verfahren stehen hier nicht, nur Beschwerdenummern.

**Nicht abrufbar in diesem Lauf:** EUR-Lex (Bot-Schutz, leere Antwort) und HUDOC (leere Antwort). Aussagen über den Wortlaut der Prospektverordnung und über EGMR-Entscheidungen konnten deshalb nicht am Original nachgelesen werden; sie sind unten als „nicht geprüft“ gekennzeichnet.

## Übersicht

| Issue | Thema | Verdikt | Aufwand der Behebung |
|---|---|---|---|
| #189 | SchOG § 40 Abs 2/3, Leistungsniveau | **TEIL** (Wortlaut und Materialien tragen das Modell; die Verwaltungspraxis weicht ab, Wortlaut mehrdeutig) | mittel |
| #247 | VStG § 1 Abs 2, Zeit der Entscheidung | **TEIL** (Vermutung stimmt, im Code schon behoben seit Merge 188d52d vom 10. 12.) | keiner (nur Kommentar) |
| #166 | EPG § 19 Abs 2 Z 4 | **NICHT BESTÄTIGT** als Modellfehler (Verweisfehler im Gesetz, im Modell schon als Spannung); Teilfrage Adoption **OFFEN** | klein, optional |
| #167 | EPG § 5 Abs 2 | **NICHT BESTÄTIGT** (nicht modelliert, Spannung mit Materialien vorhanden) | keiner |
| #144 | KMG § 12 Abs 3 gegen Art 1 Abs 4 Prospekt-VO | **TEIL** (Modell ist hier unvollständig, aber ausgewiesen; „klare Lösung“ nicht belegt) | klein |
| #606 | Sexuelle Orientierung, Maßstab | **BESTÄTIGT** für Art 14 EMRK (Modell zu vorsichtig, G230/2021 trägt den strengen Maßstab); für Art 7 B-VG **TEIL** | klein bis mittel |
| #607 | Ethnische Zugehörigkeit bei Art 14 EMRK | **OFFEN** (EGMR-Originale nicht abrufbar, RIS entscheidet nicht) | klein, nach Lesen der Originale |
| #323 gegen #179 | BGBl. I Nr. 88/2026, BMSVG § 17 gegen LAG § 95 | **NICHT BESTÄTIGT** als Widerspruch; kleine Asymmetrie in den Funktionen | klein, optional |
| #655 | Art-Schlüssel in Spannungen | **BESTÄTIGT**, und es sind acht Einträge statt zwei | klein |

---

## 1. #189: SchOG § 40 Abs 2 und 3, Klammerung der Leistungsniveaus

**Behauptung (Gemini):** Gemeint sei „höheres Leistungsniveau (Standard AHS): jede positive Note, ODER niedrigeres Leistungsniveau (Standard) UND nicht schlechter als Gut“. Das Modell klammere dagegen `(höheres ODER niedrigeres) UND ≤ Gut` und verwehre Schülern mit „Befriedigend“ oder „Genügend“ in „Standard AHS“ den prüfungsfreien Übertritt.

**Code:** `AustrianLawLean/SchOG/Uebertritt.lean`, Annahme 1 (Zeile 62 bis 65): „das Modell rechnet daher mit der Note allein, das Leistungsniveau ändert die Schwelle nicht“. Das Zeugnis kennt kein Niveau (`Zeugnis.relevanteFaecher`, `uebrigeFaecher`), nur § 55 Abs 1a hat `Niveau` und `Beurteilung` (Zeile 215 bis 252, `bms_niveau_grenze`).

**RIS (Fassung 11. 12. 2026, `NOR40247631`):** § 40 Abs 3 Z 1: „die 4. Klasse der Mittelschule erfolgreich abgeschlossen hat und in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird“. Abs 2 Z 2 gleich („gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird“). Zum Vergleich § 55 Abs 1a (`NOR40212173`): „eine Beurteilung gemäß dem Leistungsniveau „Standard AHS“ oder eine Beurteilung gemäß dem Leistungsniveau „Standard“ nicht schlechter als mit „Befriedigend“ voraus“. § 21b Abs 2 (`NOR40275488`): Niveaus „Standard“ und „Standard AHS“; „Die Anforderungen des Leistungsniveaus „Standard AHS“ haben jenen der Unterstufe der allgemeinbildenden höheren Schule zu entsprechen.“

**Befund zum Wortlaut:** In § 55 Abs 1a und § 68 Abs 1 (Fassung der Novelle, Z 34 und Z 35 der Regierungsvorlage) steht „eine Beurteilung … oder eine Beurteilung … nicht schlechter als“. Dort bindet die Schwelle nur das zweite Glied. In § 40 gibt es **ein** Prädikat „beurteilt wird“ mit zwei Niveau-Angaben davor; grammatisch bezieht sich „nicht schlechter als mit „Gut““ auf beide, aber zwingend ist das nicht. Die Gemini-Klammerung ist also nicht falsch gelesen, aber sie steht nicht im Wortlaut. Materialien (ErläutRV 373 BlgNR XXVI. GP, Zu Z 31, im PDF `fname_722318.pdf` gelesen): „… in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem Leistungsniveau „Standard AHS“ oder gemäß dem Leistungsniveau „Standard“ nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 2) und „… gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 3). Die Zitate im Kopf der Datei stimmen. Die Materialien sind aber selbst mehrdeutig, und für § 55 Abs 1a formulieren sie anders („gemäß dem Leistungsniveau „Standard AHS“ beurteilt wurden oder gemäß dem Leistungsniveau „Standard“ eine Beurteilung nicht schlechter als „Befriedigend“ aufweisen“), also mit abgesetztem ersten Glied.

**Verwaltungspraxis (Wegweiser, kein bindendes Recht):** Das Informationsblatt des Bildungsministeriums „AHS/ORG Aufnahmsprüfung, Oktober 2023“ (`https://rundschreiben.bmbwf.gv.at/download/informationsblatt_ahs_bdw.pdf`, im PDF gelesen, nennt als Grundlage „§ 40 Abs. 3 Schulorganisationsgesetz“) führt für die Mittelschule: „Standard AHS … nein“ (keine Aufnahmsprüfung); „Standard (D,E,M) „Sehr gut“ oder „Gut“ … nein“; „Standard … schlechter als „Gut“ … ja“. Für die Polytechnische Schule: „Höheres Leistungsniveau (D,E,M) und in den übrigen Pflichtgegenständen nicht schlechter als „Befriedigend“ … nein“; „Niedriges Leistungsniveau (D,E,M) nicht schlechter als „Gut“ und in den übrigen … nicht schlechter als „Befriedigend“ … nein“. Das ist genau die Lesart von Gemini (höheres Niveau ohne Notenschwelle). Die Behauptung der Vorrecherche über die Praxis stimmt also, aber als Informationsblatt, nicht als Gesetz oder Entscheidung. Rechtsprechung zu § 40 Abs 2 oder 3 gibt es laut Kopf der Datei nicht (null Treffer); dort nicht erneut abgefragt.

**Verdikt: TEIL.** Das Modell folgt dem Wortlaut und den Materialien, beides mehrdeutig; die veröffentlichte Verwaltungspraxis des Ministeriums führt zu einem anderen Ergebnis für „Standard AHS“ mit „Befriedigend“ oder „Genügend“ (Modell: Aufnahmsprüfung in diesem Fach, Praxis: keine). Ein klarer Fehler im Sinn „Wortlaut verfehlt“ ist es nicht, aber das Modell nennt die abweichende Praxis nicht und kann sie nicht ausdrücken. Das Beispiel „Mia, Gut in Standard“ ist in beiden Lesarten gleich (Gemini sagt das richtig).

**Behebungsvorschlag (nur Vorschlag):**
* `SchOG/Uebertritt.lean`: Das Fach bekommt sein Niveau. Neue Struktur (etwa `Fach := { name, niveau : Niveau, note : Note }`) statt der Liste von Noten in `relevanteFaecher`; `ausDefiziten` und `uebertritt` werten die Schwelle je Niveau.
* Wertung nach AGENTS.md 3.2: `standardAHSGenuegtJedePositive : Wertung := .offen`. Bei `.nein` (Lesart Wortlaut/Materialien): Schwelle „Gut“ für beide; bei `.ja` (Lesart Ministerium): Standard AHS genügt jede positive Note; bei `.offen` und Standard AHS mit „Befriedigend“ oder „Genügend“ ein eigener Ausgang `Folge.offen` (kein stilles `aufnahmsprueung`). Der Ausgang für „Gut oder besser“ und für „Standard“ bleibt unverändert.
* Anzupassen: Kopf Annahme 1 und neue Spannung nach 4.8 (Art: offen, Erlass kein Höchstgericht; die Art-Liste in 4.8 hat keine passende Art, siehe Notizen), `Faelle/Schulorganisation.lean` und `Fragen` zu SchOG (Aufrufer), `site/befunde.md` nur falls dort erwähnt.
* Verhaltensänderung: ja, nur für „Standard AHS“ mit „Befriedigend/Genügend“ (neu `offen` statt `aufnahmsprueung`). Alle anderen Eingaben bleiben gleich (Beweise `pruefung_nur_in_defizitfaechern`, `berechtigt_gdw_kein_defizit` neu zu führen).
* Aufwand: **mittel** (Typänderung an `Zeugnis` mit allen Aufrufern; Beweise nachziehen). Wer es klein halten will: nur den Kopf um die Praxis ergänzen, ohne Typänderung.

**Nicht geprüft:** Das Informationsblatt gilt für die 5. Klasse (Abs 3); ein entsprechendes Blatt für Abs 2 (2. und 3. Klasse) wurde nicht gefunden.

---

## 2. #247: § 1 Abs 2 VStG nach der VwG-Novelle 2013

**Behauptung (Gemini):** Seit der Novelle BGBl. I Nr. 33/2013 laute § 1 Abs 2 „zur Zeit der Entscheidung“; das Verwaltungsgericht müsse die in seinem Verfahren eingetretene günstigere Rechtslage anwenden; die Modellannahme gebe das Recht vor 2013 wieder; es gebe „ständige VwGH-Rechtsprechung“.

**RIS:** `NOR40147705` (Fassung 11. 12. 2026): „(2) Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“ Fassung 31. 12. 2012 (`NOR12063083`): „… es sei denn, daß das zur Zeit der Fällung des Bescheides in erster Instanz geltende Recht für den Täter günstiger wäre.“ Der Wortlautwechsel stimmt (die Jahreszahl der Novelle habe ich nicht gegengeprüft, `--datum 2013-12-31` zeigt schon die neue Fassung).

**Code:** `LMSVG/Strafrahmen.lean` ist **bereits korrigiert** (Merge 188d52d vom 10. 12. 2026, „Issue #247 … teilweise“, Beitrag von `mnoebauer`): Annahme 6 (Zeile 103), `massgebenderTag` (Zeile 250 bis 253), `anwendbarNachBeschwerde`, Spannung 2 (Zeile 88 bis 96, Art: Gerichte). Der im Issue genannte Stand („Tag der verwaltungsbehördlichen Entscheidung“) ist überholt. Die Beschreibung im Issue-Text stimmt also nicht mehr; der Kommentar von Gemini beschreibt den Code von vor dem 10. 12.

**Rechtsprechung (Volltexte aus dem RIS gelesen, Zitate und Randnummern geprüft):**
* VwGH Ra 2019/11/0017, 21. 5. 2019, Rn 10: „Die bis zur letztgenannten Novelle erfolgte Einschränkung des Günstigkeitsprinzips auf das zur Zeit der Fällung des Bescheides in erster Instanz geltende Recht ist weggefallen (vgl. die Erläuterungen 2009 Blg. NR XXIV. GP, Seite 18, sowie VwGH 21.11.2014, Ra 2014/02/0051), sodass auch das im Zeitpunkt der Rechtsmittelentscheidung günstigere Recht beachtlich ist.“
* VwGH (verstärkter Senat) Ra 2021/03/0328, 27. 6. 2022, Rn 20: „… andererseits auf jene Strafsanktionsnormen, die im Entscheidungszeitpunkt der Behörde bzw. - im Fall einer Beschwerde - des Verwaltungsgerichtes in Geltung stehen.“
* Gegenlinie: VwGH Ra 2019/03/0009, 21. 5. 2019, Rn 25: „… bis zur Fällung der verwaltungsbehördlichen Entscheidung iSd § 1 Abs. 2 leg. cit. ein für den Täter günstigeres Recht zur Anwendung zu kommen hat. Im Zuge des verwaltungsgerichtlichen Verfahrens eingetretene Änderungen der Rechtslage sind im Bereich des Verwaltungsstrafrechts aber nicht erheblich (vgl. VwGH 13.9.2016, Ra 2016/03/0083, mwH).“ (Rechtsänderung in § 5 VStG ohne Änderung der Strafe.) Der zweite Rechtssatz Ra 2019/06/0280 (L02) wurde nicht erneut gelesen.

**Verdikt: TEIL.** Richtig an Gemini: der Wortlaut seit 2013 und die Linie Ra 2019/11/0017 und Ra 2021/03/0328. Überzogen: „ständige Rechtsprechung“. Es gibt die Gegenlinie (Ra 2019/03/0009, Ra 2019/06/0280), die aus der Zeit nach der Novelle stammt und die Änderung im Beschwerdeverfahren für „nicht erheblich“ hält. Die Aussage, die Annahme stütze sich auf einen Rechtssatz „zu § 5 VStG“, stimmt. Behoben ist der Punkt bereits; die Spannung ist festgehalten.

**Aufwand der Behebung:** keiner. Offen bleibt nur, ob Harald das Issue schließt (die Gegenlinie ist eine dokumentierte Spannung, keine offene Frage am Modell). Kommentar-Vorschlag:

> Geprüft gegen Code und RIS (Fassung 11. 12. 2026): § 1 Abs 2 VStG lautet seit der Novelle „zur Zeit der Entscheidung“ (NOR40147705; davor „zur Zeit der Fällung des Bescheides in erster Instanz“, NOR12063083). Das Modell folgt dem seit dem Merge vom 10. 12. 2026 (`LMSVG/Strafrahmen.lean`, `massgebenderTag`, Annahme 6): Bei einer Beschwerde zählt der Tag der Entscheidung des Verwaltungsgerichts (VwGH Ra 2019/11/0017, Rn 10; verstärkter Senat Ra 2021/03/0328, Rn 20). Die Gegenlinie (Ra 2019/03/0009, Rn 25: Änderungen im verwaltungsgerichtlichen Verfahren „nicht erheblich“, dort zu einer Änderung des § 5 VStG ohne Strafänderung) steht als Spannung 2 im Modulkopf. Eine Entscheidung zu § 90 LMSVG gibt es nicht. Schließe das Issue, die Spannung bleibt dokumentiert. (Kommentar von Claude im Auftrag des Maintainers.)

---

## 3. und 4. #166 und #167: Redaktionsversehen im EPG

**Behauptung (Gemini):** Der Verweis in § 19 Abs 2 Z 4 („§ 5 Abs. 1 Z 3“) und in § 5 Abs 2 („Abs. 1 Z 2“) sei seit 1. 8. 2025 ein Redaktionsversehen; Ursache sei, dass das Verbot der Minderjährigkeit als eigene Ziffer gestrichen worden sei und die Ziffern aufrückten; Empfehlung: Eintrag unter `## Spannungen` (Art: Novelle), Materialien nachlesen; für die Adoption `.offen`.

**RIS:**
* § 5 Abs 1 aktuell (`NOR40270619`): „1. mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet hat; 2. zwischen Verwandten in gerader Linie, zwischen Verwandten bis zum vierten Grad der Seitenlinie sowie zwischen einem Adoptivkind und seinen Nachkommen sowie Verwandten bis zum vierten Grad der Seitenlinie einerseits und dem Adoptivelternteil andererseits, solange das durch die Adoption begründete Rechtsverhältnis besteht.“ Abs 2 (unverändert): „Das Verbot des Abs. 1 Z 2 steht einer Wiederholung der Begründung der eingetragenen Partnerschaft nicht entgegen, wenn die eingetragenen Partner Zweifel an der Gültigkeit oder dem Fortbestand ihrer eingetragenen Partnerschaft hegen.“
* Fassung 31. 7. 2025 (`NOR40199482`): „(Anm.: Z 1 aufgehoben durch VfGH, BGBl. I Nr. 161/2017) ; 2. mit einer Person, die bereits verheiratet ist … 3. zwischen Verwandten in gerader Linie und zwischen voll- oder halbbürtigen Geschwistern sowie zwischen einem an Kindesstatt angenommenen Kind und seinen Abkömmlingen einerseits und dem Annehmenden andererseits, solange das durch die Annahme begründete Rechtsverhältnis besteht.“
* § 19 Abs 2 Z 4 (`NOR40270620`, 11. 12. 2026): „4. sie den Verboten des § 5 Abs. 1 Z 3 zuwider zwischen Verwandten begründet worden ist“.
* § 45 Abs 5 (`NOR40270621`): „1. § 5 Abs. 1 und § 19 Abs. 3 treten mit 1. August 2025 in Kraft. 2. § 5 Abs. 1 in der Fassung vor dem EPaRÄG 2025 ist anzuwenden, wenn die eingetragene Partnerschaft vor Inkrafttreten des EPaRÄG 2025 begründet wurde.“

**Materialien (RV 97 BlgNR XXVIII. GP, PDFs `fname_1690005.pdf` und `fname_1690006.pdf` gelesen):** Zu § 5 Abs. 1 EPG: „Die vorgeschlagene Z 1 entspricht unverändert der geltenden Z 2. Z 2 des Entwurfs entspricht der geltenden Z 3, ergänzt um das Verbot der Begründung der eingetragenen Partnerschaft zwischen Verwandten bis zum vierten Grad der Seitenlinie …“. Zu § 19 steht nur „Zu § 19 Abs. 3 EPG“; zu § 5 Abs 2 und § 19 Abs 2 Z 4 nichts; „Redaktionsversehen“ nennen die Erläuterungen nur zu § 45 Abs 3 und 4. In der Textgegenüberstellung bleibt bei § 5 Abs 2 und § 19 Abs 1 und 2 „…“ (unverändert).

**Code:** `EPG/Nichtigkeit.lean` Zeile 84 bis 116 (Spannung „Der Verweis in § 19 Abs 2 Z 4 geht ins Leere“, Art: Novelle, mit denselben Materialien und der Parallele § 25 und § 20 EheG) und `Grund.verwandtschaft` (Zeile 144, Lesart: geltende Z 2 beziehungsweise damalige Z 3). `EPG/Begruendung.lean` Zeile 74 bis 97 (Spannung „Der Verweis in § 5 Abs 2 auf „Abs. 1 Z 2“ wurde 2025 nicht nachgezogen“; § 5 Abs 2 unter „Nicht modelliert“).

**Verdikt #166: NICHT BESTÄTIGT** als Fehler im Modell; Teilfrage Adoption **OFFEN.** Das Redaktionsversehen im Gesetz ist real (Wortlaut und Ziffernverschiebung bestätigt) und im Modell schon als Spannung und Lesart ausgewiesen, mit Materialien. Falsch in der Vorrecherche: die Ursache. Es ist nicht die Minderjährigkeit; die alte Z 1 war durch den VfGH aufgehoben (RIS-Anmerkung `BGBl. I Nr. 161/2017`), die Materialien sagen „Z 1 entspricht unverändert der geltenden Z 2“. Dass die RV „97 d.B. XXVIII. GP“ heißt, stimmt. Dass „Adoption im EheG kein Nichtigkeitsgrund“ sei, steht im Code (§ 25 EheG `NOR12024743`, § 20 EheG `NOR12024733`) und ist nicht neu. Ob § 19 Abs 2 Z 4 auch das Adoptionsverbot erfasst, entscheidet weder Wortlaut noch Material noch Rechtsprechung. Das Modell macht daraus nichts Stilles: `Grund.verwandtschaft` ist ein Parameter, den der Aufrufer wählt.
* **Optional, klein:** `Grund` um `adoptionsverbot` ergänzen, in `geheilt` wie `.verwandtschaft` (keine Heilung), aber `Status`/`status` mit Ausgang `offen` (neue Konstruktor-Variante `Status.offenNachLesart`) für diesen Grund, damit die Adoption nicht stillschweigend als nichtig gilt. Verhaltensänderung: neuer Grund, bisherige Eingaben unverändert. Aufwand klein bis mittel (Beweise `heilung_nur_bei_drei_gruenden`, `ohne_urteil_wirksam`, `geheilt_nie_nichtig` und Beispiel Zeile 221 nachziehen).

**Verdikt #167: NICHT BESTÄTIGT.** § 5 Abs 2 ist nicht modelliert, die Spannung steht in `EPG/Begruendung.lean`. Gemini bestätigt den Befund in der Sache (Wortlaut „Z 2“ meint seit 1. 8. 2025 das Verwandtenverbot, sinnvoll wäre Z 1), liefert aber keine neue Fundstelle.

**Kommentar-Vorschlag für beide Issues** (Issue offen lassen, weil die Auslegungsfrage nicht zu entscheiden ist; schließen nur, wenn Harald die dokumentierte Spannung genügt):

> #166: Geprüft gegen Code und RIS (Fassung 11. 12. 2026). § 19 Abs 2 Z 4 EPG verweist auf „§ 5 Abs. 1 Z 3“ (NOR40270620); § 5 Abs 1 hat seit 1. 8. 2025 nur Z 1 (Doppelbindung) und Z 2 (Verwandte, Adoption), NOR40270619; die Fassung vor dem EPaRÄG 2025 (NOR40199482) hatte Z 2 Doppelbindung und Z 3 Verwandte, ihre Z 1 war durch den VfGH aufgehoben. Die ErläutRV 97 BlgNR XXVIII. GP sagen „Die vorgeschlagene Z 1 entspricht unverändert der geltenden Z 2. Z 2 des Entwurfs entspricht der geltenden Z 3“; zu § 19 Abs 2 Z 4 sagen sie nichts. Das Modell weist das als Spannung (Art: Novelle) und Lesart aus (`EPG/Nichtigkeit.lean`). Ob Z 4 auch das Adoptionsverbot erfasst, bleibt offen (keine Entscheidung, keine Aussage der Materialien). (Kommentar von Claude im Auftrag des Maintainers.)
>
> #167: Geprüft gegen Code und RIS (Fassung 11. 12. 2026). § 5 Abs 2 EPG verweist unverändert auf „Abs. 1 Z 2“ (NOR40270619); das ist seit 1. 8. 2025 das Verwandtenverbot, bis 31. 7. 2025 die Doppelbindung (NOR40199482). Die ErläutRV 97 BlgNR XXVIII. GP ändern § 5 Abs 2 nicht und erklären ihn nicht. Das Modell bildet Abs 2 nicht ab und hält die Frage als Spannung fest (`EPG/Begruendung.lean`); damit bleibt sie als Auslegungsfrage offen. (Kommentar von Claude im Auftrag des Maintainers.)

---

## 5. #144: KMG § 12 Abs 3 gegen Art 1 Abs 4 Prospekt-VO

**Behauptung (Gemini):** § 12 Abs 3 betreffe nur Angebote, die sonst nach der Verordnung prospektpflichtig wären; bei Befreiung nach Art 1 Abs 4 (nur qualifizierte Anleger, weniger als 150 Personen je Mitgliedstaat) brauche es keinen vereinfachten Prospekt; das Modell gebe pauschal `prospektAnlageD` aus. Das sei eine „klare unionsrechtliche Lösung“.

**RIS (`NOR40276847`, Fassung 11. 12. 2026):** § 12 Abs 3: „Sofern ein öffentliches Angebot von Wertpapieren einen Gesamtgegenwert im EWR von weniger als zwölf Millionen Euro während eines Zeitraums von zwölf Monaten beträgt, ist ein vereinfachter Prospekt gemäß der Anlage D zu erstellen. In diesem Fall kann stattdessen freiwillig ein Prospekt gemäß der Verordnung (EU) 2017/1129 erstellt werden, womit aber auch alle Rechtsfolgen des 2. Hauptstücks dieses Bundesgesetzes verbunden sind.“ Eine Ausnahme für Angebote nach Art 1 Abs 4 der Verordnung steht **nicht** im Text.

**Materialien:** Bericht und Antrag des Finanzausschusses (644 der Beilagen XXVI. GP, PDF `fname_758502.pdf`), Zu § 12: „Hiedurch wird in Abs. 1 die Anwendbarmachung der VO deklariert. Die Abs. 2 und 3 übertragen für Wertpapiere § 3 Abs. 1 Z 10 und § 7 Abs. 8a KMG alt.“ (Zitat im Kopf der Datei stimmt.) Das stützt die Gemini-Lesart (Altregelung innerhalb der Prospektpflicht) nur mittelbar. Die RV 404 BlgNR XXVIII. GP (BGBl. I Nr. 27/2026) habe ich **nicht** selbst erneut gelesen; der Kopf sagt, sie nenne Art 1 Abs 4 nur zu § 13 Abs 4.

**Code:** `KMG/Prospektpflicht.lean` Zeile 60 bis 70 („Nicht modelliert“, mit dem genauen Wortlaut dieser Frage als „Offen ist (Issue #144, teilweise)“), `prospektpflichtWertpapier` Zeile 180 bis 183, Konstruktor `Prospektpflicht.prospektAnlageD` („vereinfachter Prospekt nach Anlage D ist zu erstellen (§ 12 Abs 3)“), Frage `Fragen/Kapitalmarkt.lean` Zeile 17 bis 21 mit Hinweis „prüft das Modell nicht“.

**Verdikt: TEIL.** Das Modell hat die Lücke selbst dokumentiert und verneint die Frage nicht; die Aussage der Vorrecherche, das Ergebnis gelte nur ohne Ausnahme nach Art 1 Abs 4, beschreibt das Modell richtig. Nicht belegt ist die Behauptung „klare Lösung“: Der Wortlaut des § 12 Abs 3 kennt die Ausnahme nicht, eine Entscheidung gibt es nicht, und der Wortlaut des Art 1 Abs 4 und des Art 3 Abs 2 konnte in diesem Lauf nicht an EUR-Lex gelesen werden (**nicht geprüft**). Offen ist also die Rechtsfrage. Die Schwäche des Modells ist der Ergebnistyp: `prospektAnlageD` liest sich als Pflicht („ist zu erstellen“), auch wenn die Frage offen ist.

**Behebungsvorschlag:**
* `KMG/Prospektpflicht.lean`: Konstruktor `Prospektpflicht.vereinfachterProspektVorbehaltlichVO` (oder `prospektAnlageDOffen`) und ein Parameter `befreitNachVO : Wertung := .offen` in einer **neuen** Funktion `prospektpflichtWertpapierMitVO` (die bisherige Funktion bleibt unverändert, damit nichts bricht). `.ja` und `.nein` sind Entscheidungen der Lesart und im Kopf zu nennen; bei `.offen` im Bereich zwei bis zwölf Millionen Euro der neue Ausgang.
* Alternative, kleinste: nur den Docstring von `prospektAnlageD` und die Antwort der Frage um „vorbehaltlich Befreiung nach der Verordnung, offen“ ergänzen.
* Verhaltensänderung: nein (neue Funktion). Aufwand **klein**.
* Quelle zum Lesen vor jeder Entscheidung: Verordnung (EU) 2017/1129 Art 1 Abs 4 und Art 3 Abs 2 in der konsolidierten Fassung auf EUR-Lex (Abruf mit `ris.py` nicht möglich), Kommentarliteratur, FMA-Verlautbarung.

---

## 6. und 7. #606 und #607: Art 14 EMRK und Art 7 B-VG, Maßstab

### #606: sexuelle Orientierung

**RIS (VfGH G230/2021, 30. 6. 2022, Rechtssatz `JFR_20220630_21G00230_01`, `ECLI:AT:VFGH:2022:G230.2021`, Volltext gelesen):** „Nur besonders schwerwiegende Gründe vermögen eine gesetzliche Ungleichbehandlung zu rechtfertigen, die an diskriminierungsverdächtigen Merkmalen anknüpft, wie sie in Art7 Abs1 Satz 2 B-VG oder auch in Art14 EMRK enthalten sind. Ebenso müssen nach der Rsp des EGMR und des VfGH besonders schwerwiegende Gründe vorliegen, um eine am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung nicht als Diskriminierung und damit Verletzung des Art14 EMRK iVm einem einschlägigen Konventionsrecht, insbesondere Art8 EMRK, zu erweisen.“ Und später: „Die Rechtsordnung soll Menschen unabhängig von ihrem Geschlecht und unabhängig von ihrer sexuellen Orientierung gleich behandeln, das ist ein wesentlicher Inhalt der einschlägigen Diskriminierungsverbote des Art7 Abs1 Satz 2 B-VG ebenso wie des Art14 EMRK. Es müssen daher iSd Rsp des EGMR und des VfGH besonders schwerwiegende Gründe vorliegen, um die nach dem Geschlecht und der sexuellen Orientierung differenzierende Regelung des §144 ABGB nicht als Diskriminierung und damit Verletzung von Art7 Abs1 B-VG respektive Art14 iVm Art8 EMRK zu erweisen.“

**Code:** `EMRK/Diskriminierung.lean` Zeile 18 bis 27 zitiert denselben Rechtssatz mit der sexuellen Orientierung; Zeile 104 bis 127 (`Anknuepfung`, `massstab`) kennt dafür nur `sonstigerStatus` mit `ungeklaert`. `GlBG/Verfassung.lean` Zeile 69 und 76: `bvgMerkmal .sexuelleOrientierung = none`, `emrkAnknuepfung … .sexuelleOrientierung => .sonstigerStatus .offen`; der Kopf (Zeile 24 und 36) sagt selbst, das sei „zu vorsichtig“ und „Issue-Kandidat für `EMRK.Diskriminierung`“. Beide Modelle liefern für die sexuelle Orientierung nie „erlaubt“ ohne bejahte Rechtfertigung.

**Verdikt: BESTÄTIGT** für Art 14 EMRK: Der VfGH-Rechtssatz, den das Modell selbst zitiert, verlangt für eine an der sexuellen Orientierung anknüpfende Differenzierung ausdrücklich „besonders schwerwiegende Gründe“ nach Art 14 EMRK (Satz „am Geschlecht **oder** an der sexuellen Orientierung“). Das Modell hat damit seine eigene Quelle nicht umgesetzt. Kein Fehlergebnis („erlaubt“), sondern unnötig `ungeklaert`/`offen`. **TEIL** für Art 7 B-VG: Der Rechtssatz nennt die sexuelle Orientierung dort nur zusammen mit dem Geschlecht für die konkrete Regelung (§ 144 ABGB) und als „wesentlichen Inhalt“ der Diskriminierungsverbote des Satzes 2; dass sie ein eigenes Merkmal des Satzes 2 ist, steht nicht darin (Satz 2 nennt Geburt, Geschlecht, Stand, Klasse, Bekenntnis; Satz 3 Behinderung). Zu G258-259/2017 (Rechtssatz `JFR_20171204_17G00258_01`) behauptet Gemini den Maßstab; im Rechtssatz steht nur „… ohne gleichgeschlechtliche Paare im Hinblick auf ihre sexuelle Orientierung zu diskriminieren“ im Zusammenhang mit dem Gleichheitssatz, das Wort „schwerwiegend“ kommt nicht vor; als Beleg für den Maßstab trägt G258-259/2017 also nicht. Die EGMR-Entscheidungen, die Gemini nennt (Beschwerdenummern 40016/98, 43546/02 und 19010/07), sind nicht im RIS und in diesem Lauf nicht abrufbar; **nicht geprüft**. G230/2021 selbst verweist auf „die Rsp des EGMR“.

**Behebungsvorschlag:**
* `EMRK/Diskriminierung.lean`: neuer Konstruktor `Anknuepfung.sexuelleOrientierung` (nicht in `Merkmal`, das ist die geschlossene Aufzählung des Wortlauts); `statusWertung := .ja` und `massstab := .besondersSchwerwiegend`, jeweils mit Docstring-Verweis auf G230/2021 (wörtliches Zitat). Beweise `sonstiger_status_wie_genannt` und die Nicht-Leerheits-Beispiele Zeile 224 bis 268 um den neuen Fall ergänzen.
* `GlBG/Verfassung.lean`: `emrkAnknuepfung .sexuelleOrientierung => .sexuelleOrientierung`; Kopf Zeile 24 bis 37 und Beispiel Zeile 149 bis 152 anpassen. `bvgMerkmal .sexuelleOrientierung` bleibt `none` (Satz 2 nennt sie nicht), dafür Lesart-Hinweis und Spannung nach 4.8 (Art: Höchstgericht): „besonders schwerwiegende Gründe“ gilt nach G230/2021 auch für Art 7 Abs 1 B-VG in Verbindung mit dem Geschlecht; ob es für die sexuelle Orientierung allein gilt, ist nicht entschieden.
* `BVG/Gleichheit.lean`: nichts ändern, außer eine Spannung zu verweisen.
* Verhaltensänderung: ja, begrenzt: Für sexuelle Orientierung bei Art 14 EMRK wird aus `offen`/`ungeklaert` ein bestimmter Statuswert und der strenge Maßstab. Aufwand: **klein bis mittel** (Typ erweitern, Mustervergleiche in `Diskriminierung.lean` Zeile 220 bis 270 und in `GlBG/Verfassung.lean` anpassen; die Beweise sind `decide`/`cases`-artig).

### #607: ethnische Zugehörigkeit bei Art 14 EMRK

**Behauptung (Gemini):** Der EGMR ordne ethnische Herkunft in ständiger Rechtsprechung dem Merkmal „Rasse“ zu („ethnicity and race are related and overlapping concepts“) und wende den strengsten Maßstab an (Beschwerdenummern 55762/00, 57325/00, 27996/06).

**RIS:** `NOR12016945`: Art 14 EMRK nennt „Rasse“, „nationaler oder sozialer Herkunft“, „Zugehörigkeit zu einer nationalen Minderheit“, das Wort „ethnisch“ steht nicht darin. Der VfGH-Rechtssatz G230/2021 sagt nichts dazu. Ich habe keinen VfGH-Rechtssatz zur Zuordnung der ethnischen Zugehörigkeit zu Art 14 EMRK gesucht, der über die Abfrage `EMRK Art14` (49 Treffer, davon die ersten zehn im Volltext) hinausgeht; der Kopf von `Diskriminierung.lean` hat dieselbe Abfrage mit gleichem Ergebnis dokumentiert.

**Code:** `GlBG/Verfassung.lean` Zeile 67 und 76 (`bvgMerkmal .ethnischeZugehoerigkeit = some .ethnischeHerkunft`, Lesart; `emrkAnknuepfung .ethnischeZugehoerigkeit => .sonstigerStatus .offen`), Kopf Zeile 36: „vorsichtiger als bei `bvgMerkmal`“.

**Verdikt: OFFEN.** Nach meiner Kenntnis stimmen die genannten Beschwerdenummern und die Aussage über Rasse und Ethnie, aber ich konnte keine Entscheidung am Original lesen (HUDOC nicht abrufbar), und `ris.py` kann EGMR-Entscheidungen nicht holen. Eine Zuordnung zu einem genannten Merkmal wäre damit eine Aussage über EGMR-Rechtsprechung, die nach AGENTS.md 3.2 und 4.7 am Original belegt sein muss. Das Modell ist heute vorsichtig (nie „erlaubt“), also kein Fehler.

**Was fehlt:** Das Original der EGMR-Entscheidung zur Beschwerde 55762/00 (Randnummer zu „ethnicity and race are related and overlapping concepts“) und 57325/00 (Große Kammer), jeweils mit Randnummer, aus HUDOC (von Hand oder von einem Lauf mit Zugriff).

**Behebungsvorschlag, wenn belegt:** `emrkAnknuepfung .ethnischeZugehoerigkeit => .genannt .rasse` (Lesart: „Rasse“), mit zwei Docstring-Zitaten und einer Spannung (Art: Höchstgericht beziehungsweise neue Art für EGMR, siehe Notizen). Verhaltensänderung: ja (aus `offen` wird bestimmt). Aufwand **klein**. Kein Kommentar für das Schließen: das Issue bleibt, bis das Original gelesen ist.

---

## 8. #323 gegen #179: BGBl. I Nr. 88/2026, BMSVG § 17 gegen LAG § 95

**Behauptung (Gemini):** In #179 wähle das Modell die Fassung nach dem Verfügungszeitpunkt, in #323 nach dem Beendigungsdatum; das seien gegenläufige Annahmen, die gemeinsam gegen die ErläutRV 592 d.B. XXVIII. GP abzugleichen seien. Außerdem knüpfe die Rechtsprechung „regelmäßig“ an das Gestaltungsrecht (Verfügung) an.

**RIS:** `NOR40280923` (§ 73 Abs 43 BMSVG): „… § 17 Abs. 1 Z 4 lit. a und Abs. 4 … in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 treten mit 1. Jänner 2028 in Kraft; …“, nur für § 27b gibt es Maßgaben (Zusammenführung beitragsfreier Konten). `NOR40280861` (§ 430 Abs 23 LAG, Fassung 1. 1. 2028): „§ 95 Abs. 1 Z 4 lit. a und Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 tritt mit 1. Jänner 2028 in Kraft.“ Beide ohne Übergangsregel. § 17 Abs 4 BMSVG (`NOR40280896`): „Der Anwartschaftsberechtigte hat **bei Beendigung des Arbeitsverhältnisses** … einen Rechtsanspruch auf die kostenfreie Übertragung …“; § 17 Abs 1 Z 4 lit a ab 2028: „… als Einmalprämie in eine **im Verfügungszeitpunkt** bereits nachweislich abgeschlossene Lebensversicherung“. Die gleiche Doppelstruktur steht in § 95 LAG.

**Materialien (RV 592 BlgNR XXVIII. GP, `fname_1771075.pdf` gelesen):** Zu Z 11 und Z 12 (§ 17 Abs 1 Z 4 lit a und Abs 4 BMSVG): „… die Abfertigung im Fall einer verfügungsbegründenden Beendigung des Arbeitsverhältnisses als Einmalerlag in eine vom Arbeitnehmer im Verfügungszeitpunkt bereits nachweislich abgeschlossene (oder zum Anlass der Übertragung abgeschlossene) Lebensversicherung übertragen werden kann“; „Mit dem vorgeschlagenen § 17 Abs. 4 soll ein Rechtsanspruch zur Übertragung der Abfertigungsanwartschaft (zur Gänze oder teilweise) in ein … Standardprodukt … etabliert werden“. Zu Z 48 (§ 73 Abs. 43): „Inkrafttretensbestimmung. Mit Ausnahme des § 26 Abs. 1 und Abs. 3 Z 2 … sollen die vorgeschlagenen Regelungen mit 1. Jänner 2028 in Kraft treten.“ Zu Art 11 (LAG): „Im Landarbeitsgesetz werden die Änderungen im 4. Abschnitt des 1. Teils des BMSVG nachvollzogen.“ Eine Aussage zur Beendigung vor 2028 mit Verfügung nach 2028 steht dort nicht.

**Code:**
* `PKG/Standardprodukt.lean` Zeile 35 und 90 bis 103: `anspruchUebertragung (beendigung : Datum)`: Anspruch nach § 17 Abs 4 BMSVG nur bei Beendigung ab 1. 1. 2028, als **Lesart** ausgewiesen, „offen“ (Issue #323, teilweise), `beendigung_2027_verfuegung_2028`.
* `LAG/Abfertigung.lean` Zeile 11 bis 12, 78 bis 83, 249 bis 253, 317 bis 322: `fassungAm (stichtag : Datum)` nimmt den Stichtag als **Eingabe**, der Kopf sagt „Das Modell entscheidet die Anknüpfung nicht … der Satz rechnet beide Lesarten“ (Beendigung oder Verfügung); beide sind als Lesart genannt, mit Gründen für beide.

**Verdikt: NICHT BESTÄTIGT** als gegenläufige Annahme. Im Code gibt es keinen Widerspruch: Das LAG-Modell lässt die Anknüpfung offen (Eingabe), das PKG-Modell nennt die Beendigung als Lesart und weist die Frage offen aus. Die Beschreibung „Modellannahme: Der stichtag (Verfügungszeitpunkt) bestimmt die Fassung“ steht nur noch im Text des Issues #179, im Code nicht mehr (Stand nach „Refs #179, teilweise“). Beide Gesetze und die Materialien schweigen zur Anknüpfung gleichermaßen. Nicht belegt ist die Behauptung der Vorrecherche zur „regelmäßigen“ Rechtsprechung: Die einzige gefundene Entscheidung ist der allgemeine Rechtssatz RS0008715 zu § 5 ABGB, der die Frage (Beendigung oder Verfügung als „Sachverhalt“) nicht entscheidet.

**Kleine Asymmetrie (optional):** Für dasselbe Datum (Beendigung 15. 12. 2027, Verfügung 10. 2. 2028) liefert `PKG.anspruchUebertragung` `false`, der LAG-Aufruf mit `fassungAm` am Tag der Verfügung `true` für das Standardprodukt. Wer beide Module kombiniert, bekommt je nach Aufruf verschiedene Antworten. Vorschlag: in `PKG/Standardprodukt.lean` den Parameter `beendigung` in `stichtag` umbenennen oder einen zweiten Aufruf mit Verfügungstag anbieten (beide Lesarten, wie `LAG.Abfertigung`), und in beiden Köpfen auf das jeweils andere verweisen. Verhaltensänderung: nein, wenn nur eine Variante ergänzt wird. Aufwand **klein**.

**Kommentar-Vorschlag (Issue #323 und #179, Schließen nur nach Haralds Entscheidung, weil die Frage selbst offen bleibt):**

> Geprüft gegen Code und RIS (Fassung 11. 12. 2026) und gegen die ErläutRV 592 BlgNR XXVIII. GP: § 73 Abs 43 BMSVG (NOR40280923) und § 430 Abs 23 LAG (NOR40280861) regeln für § 17 Abs 4 BMSVG und § 95 Abs 5 LAG nur das Inkrafttreten mit 1. 1. 2028, keine Übergangsbestimmung; die Erläuterungen nennen eine Übergangsregel nur zu § 27b BMSVG und sagen zur Beendigung vor 2028 mit Verfügung danach nichts. Beide Module führen die Anknüpfung (Beendigung oder Verfügung) als offene Lesart: `LAG/Abfertigung.lean` rechnet beide (`fassungAm`), `PKG/Standardprodukt.lean` nimmt die Beendigung (`anspruchUebertragung`, Annahme ausgewiesen); es gibt keinen Widerspruch zwischen den Annahmen. Eine Entscheidung zu § 17 BMSVG oder § 95 LAG dazu gibt es im RIS nicht (RS0008715 betrifft nur § 5 ABGB allgemein). (Kommentar von Claude im Auftrag des Maintainers.)

---

## 9. #655: Art-Schlüssel in den Spannungen

**Behauptung (Gemini):** Klammerzusätze im Feld `**Art:**` verhindern, dass `site/build.py` den Schlüssel erkennt; auf den reinen Schlüssel kürzen und Ungültiges künftig melden.

**Code:** `site/build.py` Zeile 135 bis 160: `SPANNUNG_ARTEN` hat acht Schlüssel (Ergänzung, Einschränkung, Analogie, Unionsrecht, Höchstgericht, Materialien, Gerichte, Novelle, wie `AGENTS.md` 4.8); `art = re.search(r"\*\*Art:\*\*\s*([^\n.,;—–-]+)", rest)` liest die Zeile bis zum ersten Punkt, Komma, Strichpunkt oder Strich; Zeile 239: `SPANNUNG_ARTEN.get(e["art"], e["art"] or "Weitere")` fällt bei Nichttreffer auf den ganzen Zeilentext zurück. Ein Klammerzusatz ohne diese Zeichen steht deshalb vollständig als „Art“ auf der Seite.

**Nachprüfung über alle Module** (dieselbe Regex nachgebaut): 148 Einträge „### …“ unter „## Spannungen“, 140 treffen einen Schlüssel, **acht nicht**:
1. `VersG/Anzeige.lean:158`: „Einschränkung (verfassungskonforme Auslegung des § 13 Abs 1 im Licht des Art 11 Abs 2 EMRK)“
2. `StVO/Verkehrsfremd.lean:135`: „Einschränkung (teleologische Reduktion)“
3. `LMSVG/Verfolgung.lean:94`: „Widerspruch zwischen Wortlaut (setzt Verfall voraus) und Rechtsprechung (keine Rechtsgrundlage).“
4. `LMSVG/Strafrahmen.lean:82`: „Lücke.“
5. `GebG/Wettgebuehr.lean:61`, 6. `GSpG/Landesabgaben.lean:56`, 7. `AMPFG/Arbeitslosenversicherung.lean:68`, 8. `StVO/Strafen.lean:37`: je „Lesart“.

(Die Zeile `LMSVG/Verfolgung.lean:107` „Höchstgericht.“ wird erkannt, weil der Punkt abschneidet.)

**Verdikt: BESTÄTIGT**, und umfangreicher als im Issue (zwei genannte, acht tatsächlich). „Lesart“ und „Lücke“ sind keine Schlüssel nach 4.8.

**Behebungsvorschlag:**
* Nr. 1 und 2: auf „**Art:** Einschränkung“ kürzen; der Klammerzusatz wandert in **Modell:** beziehungsweise **Rechtsprechung:** (als erster Halbsatz), sodass nichts verloren geht.
* Nr. 3: „**Art:** Höchstgericht“ (Wortlaut gegen VwGH-Aussage; Begründung in den Text). Nr. 4: je nach Inhalt „Ergänzung“ oder „Materialien“; vorher den Eintrag lesen.
* Nr. 5 bis 8 („Lesart“): Entscheidung von Harald nötig, entweder jede Spannung einer vorhandenen Art zuordnen oder „Lesart“ in 4.8 und `SPANNUNG_ARTEN` aufnehmen. Ich schlage **nicht** vor, still umzubenennen.
* Ausfallsicher: in `site/build.py` oder `verify/check_links.sh` eine Warnung beziehungsweise einen Fehler für eine `**Art:**`, die nicht genau einen Schlüssel trifft (Gemini schlägt dasselbe vor; für die acht heutigen Fälle zuerst die Texte ändern, sonst bricht der Bau).
* Verhaltensänderung: keine am Lean-Code (Kopfkommentar). Die geänderten Module bauen neu (Moduldokumentation steht in der `.olean`); `VersG/Anzeige` und `StVO/Verkehrsfremd` haben wenige Nachfolger. Aufwand **klein**.

---

## Notizen: Nebenbefunde

* **Art-Schlüssel (4.8) und Erlasse/Praxis:** Für Fälle wie #189 (Verwaltungspraxis weicht vom mehrdeutigen Wortlaut ab) und #607 (EGMR) gibt es in der Liste der Arten keine passende Zeile. Harald entscheidet, ob „Erlass“ und „EGMR“ als Arten aufgenommen werden.
* **#189, Parallele § 68 Abs 1 SchOG:** Die Fassung der Novelle für die berufsbildende höhere Schule (Z 35 der RV: „eine Beurteilung gemäß dem Leistungsniveau „Standard AHS“ oder eine Beurteilung gemäß dem Leistungsniveau „Standard“ nicht schlechter als „Gut““) hat dieselbe Struktur wie § 55 Abs 1a; ob § 68 im Modell vorkommt, habe ich nicht gesucht. Falls ja, sollte die Lesart dort mit der Wahl bei § 40 abgestimmt sein.
* **#166:** Die Vorrecherche nennt als Ursache „Minderjährigkeit“; das ist falsch (siehe oben). Wer die Vorrecherche weiterverwendet, sollte diesen Satz nicht übernehmen.
* **#179/#323:** Die Issue-Texte beschreiben die Modellannahme (stichtag/Beendigung) nicht mehr so wie der Code nach den „teilweise“-Commits; beim Kommentar die Issue-Beschreibung nicht als Stand des Codes lesen.
* **#247:** Der Issue-Text beschreibt den Stand vor dem Merge vom 10. 12.; Gemini hat ihn als aktuell gelesen.
* **Nicht gelesen:** RV 404 BlgNR XXVIII. GP (KMG-Novelle, #144), Rechtssatz Ra 2019/06/0280 (L02, #247), ein Informationsblatt zu § 40 Abs 2 (#189).
