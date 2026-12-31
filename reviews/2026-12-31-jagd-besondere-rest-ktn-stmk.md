# Review: K-WSFG, Disziplinarordnung der Steirischen Landesjägerschaft, Stmk. Berufsjägerprüfungsgesetz, Fragen
Methode: drei Schritte (blind, Modell, Prüfblatt); gelesen: die drei Normtexte, die Rechtssatzdatei, dem Index, die Module, das Prüfblatt. Kein Lean-, RIS- oder Webaufruf. § 33 Abs 2 AVG aus allgemeiner Kenntnis (nicht in den Quellen). Module: `KrntWSFG/Fonds.lean` (W), `StmkLJDisziplinar/Disziplin.lean` (D), `StmkBJPG/Zulassung.lean` (B), `Fragen/BerufsjaegerWildschaden.lean` (F).

## Funde
| Nr | Datei, Deklaration | Kl. | Stelle | Modell | Gesetz |
|---|---|---|---|---|---|
| 1 | D `strafeZulaessig`, `disz_bestrafung_nach_fuenf_jahren_nein` | 1 | § 4 Abs 2 „verstrichen“ | Erkenntnis am 1.3.2025 (Ende 1.3.2020): sicher `.nein`; der Kopf sagt, der gleichnamige Tag sei „innerhalb“ (`ja`), auch für Abs 2 | Am letzten Tag sind die fünf Jahre noch nicht verstrichen: `ja`, höchstens `offen`; bei § 4 Abs 1 rechnet das Modell auch so |
| 2 | W `unterstuetzung`, `Fall` | 1 | § 4 Abs 1, § 3 | keine Eingabe zum Schadensobjekt: Biber beschädigt Zaun, Gebäude oder eingebrachte Ernte, Ergebnis `hoechstens`; auch nicht unter „Nicht modelliert“ | nur Grund und Boden, nicht eingebrachte Erzeugnisse, Haus- und Nutztiere, Fische; „unmittelbar“ erlitten |
| 3 | D `zahlungInFrist`, `ausfertigungInFrist` | 1 | § 10 (AVG, §§ 32, 33 nicht ausgenommen) | Rechtskraft 2.5.2026, Zahlung Montag 1.6.: `.nein`; kein Vorbehalt zum Wochenende | Fristende Samstag 30.5. rückt nach § 33 Abs 2 AVG auf den Montag; mindestens `offen` |
| 4 | D `verfolgung` | 2 | § 4 Abs 1, § 10 | Ende der Frist am Samstag 4.3.2023, Ladung 6.3.: sicher `.nein`; Wochenende im Kopf nicht genannt | Verschiebung offen (materielle Frist): `offen` oder Lesart nennen |
| 5 | D `zahlungInFrist` | 2 | § 19 Abs 6 | Zahlung nach 28 Tagen immer `.nein` | bewilligte Monatsraten (Geldbuße) verlängern; Eingabe oder Annahme fehlt |
| 6 | D `verfolgung`, `strafeZulaessig` (`ausgeschieden`) | 2 | § 4 Abs 3 „während der Verjährungsfristen“ | jedes Ausscheiden ergibt `offen`, auch eines nach Ablauf; `strafeZulaessig` auch innerhalb von fünf Jahren | Austritt nach Ablauf ändert nichts (`nein` bleibt); Unterbrechung kann nur verlängern (vor Ablauf `ja`) |
| 7 | D `verhandlungFrueh` | 2 | § 12 Abs 1 „zwischen … liegt“ | Zustellung 1.3., Verhandlung 15.3.: sicher `.ja` | nur 13 volle Tage liegen dazwischen; der 15.3. ist strittig (`offen`), sicher ab 16.3. |
| 8 | W `unterstuetzung`, `wsfg_vorsatz_schliesst_aus` („jede“) | 2 | § 4 Abs 3 „Abweichend von Abs. 1 und 2“ | `andereGeschonteArt` ohne Schriftform oder mit Vorsatz: sicher `keineUnterstuetzung` | die Richtlinien dürfen auch von Abs 2 abweichen; Lesart nicht markiert |
| 9 | F `frage_ktn_fuchs` | 2 | § 4 Abs 3 | „Nein“, obwohl die Antwort selbst sagt, die ganzjährige Schonung sei nicht geprüft; `.sonstige` setzt sie voraus | „Nein“ nur, wenn der Fuchs nicht ganzjährig geschont ist |
| 10 | W `unterstuetzung`, Kopf „Überschuss“ | 2 | § 4 Abs 2 Z 6, § 1 | Drittleistung gleich Schaden: `hoechstens 0`; darüber: `offen` | nach Abzug bleibt nichts; ein Überschuss-Ausgleich ist eine andere Frage |
| 11 | W `fristgerecht` | 2 | § 4 Abs 2 Z 2 | `.ja` allein nach Tagen | zusätzlich „innerhalb dessen eine taugliche Feststellung … möglich ist“; fehlt als Eingabe und Vorbehalt |
| 12 | W `fristgerecht` | 2 | § 4 Abs 2 Z 2 | Kenntnis 30.5., 7 Tage, Eingang Montag 8.6.: sicher `.nein`; der Kopf sagt, das Wochenende werde nicht gerechnet | dann `offen` (§ 903 ABGB möglich); Zählweise gehört zu den Richtlinien |
| 13 | F `frage_stmk_zulassung` | 2 | § 2 „nur Personen …, die“ | „Dürfen Sie zur Prüfung? Ja“, danach „entscheidet die Behörde; das Gesetz sagt dazu nichts“ | notwendige Bedingungen: nur „keine Voraussetzung fehlt“; eine Behörde für die Zulassung nennt das Gesetz nicht |
| 14 | B Kopf „§ 2 Schlussteil“, Befunde | 2 | § 2 | ‚gilt zu allen Punkten davor‘ als Gesetzesinhalt, Befund „(Schlussteil)“ | der Schlussteil ist nur der RIS-Vermerk „Anm.: in der Fassung …“; die Häufung folgt aus „folgende Voraussetzungen … und“ |
| 15 | B `achtzehnVollendet`, Kopf | 2 | § 2 Z 1 | 29.2.2008 Geborene: am 28.2.2026 sicher `ja`, „keine Frage des Wortlauts“ | 28.2. oder 1.3. ist eine Auslegung; als Lesart oder `offen` |
| 16 | W Befunde, 1. Punkt | 2 | § 4 Abs 2 Z 2, § 5 Abs 1 | die Richtlinienfrist sei „kein Recht, das der Geschädigte allein aus dem Gesetz herleitet“ (unklar, lädt zum Ignorieren ein) | das Gesetz macht die Einhaltung der Richtlinienfrist selbst zur Bedingung |
| 17 | W `Fall.schadensTag` | 3 | Fassung 2025 | Doc „Tag der Schadensfeststellung“, Kopf und Beispiele meinen den Schadenstag | welcher Tag die Fassung bestimmt, regelt der Text nicht: als Lesart nennen |
| 18 | F `frage_ktn_wolf_meldung` | 3 | § 4 Abs 2 Z 1, 4, 5, Abs 4 | „Die Meldung ist schriftlich“ (Frage sagt es nicht); „gibt es höchstens“ | schriftlicher Antrag; Finanzierung, kein Vorsatz; kein Rechtsanspruch („darf“) |
| 19 | F `frage_stmk_drei_jahre`; D `verfolgung` Doc | 3 | § 4 Abs 1, 3 | Frage nennt „kein Austritt“ nicht; Doc zu `handlung` ohne „des Disziplinarrates“ | beides ist Bedingung |
| 20 | D `verhandlungFrueh` | 3 | § 12 Abs 1 | Name „Früh“, `ja` heißt aber: Abstand reicht | Name soll die Bedeutung von `ja` sagen |
| 21 | B `voraussetzungen` (`ausbildung`), Nicht modelliert | 3 | § 5a Abs 2, 3 | fehlende Ausbildung ergibt `nein`; § 5a nur als „ausländisch“ beschrieben | Anerkennung, auch für Ausbildungen anderer Bundesländer, kann Z 4 berühren: nennen |
| 22 | W `beschluss` | 3 | § 8 Abs 5, 6 | `beschluss true 2 0 0 true = .ja`, mehr Stimmen als Anwesende möglich; Umlaufbeschluss nicht erwähnt | der Vorsitzende stimmt mit; Abs 6 unter „Nicht modelliert“ führen |
| 23 | B Titel „und Berufsbezeichnung“ | 3 | § 1 Abs 1 | kein Def, kein Satz dazu | modellieren oder aus dem Titel nehmen |
| 24 | D `Strafe.zeitlicherAusschluss` | 3 | § 2 lit c | nur ganze Jahre | Dauern in Monaten (etwa 66) nicht prüfbar |
| 25 | D Befunde, 1. Punkt | 4 | § 4 | „Vor der Frist eingeleitet“ | gemeint: innerhalb der Frist; nur § 4 Abs 1 |
| 26 | B Kopf, Nicht modelliert | 4 | § 2 Z 4 | „Ausbildungszeit ist eine Eingabe“; Z 4 „nur offen oder ja“ | Eingabe ist der Abschluss; `nein` ist möglich und im Beispiel benutzt |

## Schritt 1 neben dem Modell
| Frage / Grenzfall | eigene Antwort | Modell | |
|---|---|---|---|
| Wolf; 2:1 dauernd; 20 € | offen; nein; nein | ebenso | gleich |
| Fuchs | nein nur, wenn nicht ganzjährig geschont | nein | verschieden (9) |
| 17./18.3.2025 | aus dem Normtext nicht ableitbar; laut INDEX neue Fassung | offen / Betrag | gleich |
| 7 Tage ab 1.6.; Drittleistung > Schaden | 8.6.; nichts | 8.6.; offen | gleich; verschieden (10) |
| 3 Jahre am Tag / Tag danach; 3 von 3 | ja / nein; ja | ebenso | gleich |
| 5 Jahre am Jahrestag | noch zulässig | nein | verschieden (1) |
| 2 Wochen: 15. Tag | strittig | ja | verschieden (7) |
| 4 Wochen Ausfertigung (Beginn) | nicht genannt | Lesart ab Verkündung | gleich |
| 4 Wochen Zahlung; 12 / 13 Raten | Wochenende, Raten beachten; ja / nein | starr 28 Tage; ja / nein | verschieden (3, 5); gleich |
| 18. Geburtstag / Vortag; 1500 / 1501 ct | ja / nein; ja / nein | ebenso | gleich |
| Antrag vor 25.7.2008 | diese Fassung gilt nicht | offen | gleich |
| Frage Zulassung 31.12.2026 | Voraussetzungen erfüllt, keine Zusage | „Ja“ | verschieden (13) |

## Schritt 3: Prüfblatt
* K-WSFG § 3 „ohne Wirkung“: nicht einverstanden; er nennt Voraussetzungen (natürliche oder juristische Personen, „unmittelbar“ erlittene Schäden), siehe Fund 2.
* Disziplinarordnung § 9 „ohne Wirkung für die Berechnung“: teilweise nicht einverstanden; die Zustellung (eigene Hände, bei Vertretung auch an den Beschuldigten) bestimmt die Eingabe `zugestellt` der Zwei-Wochen-Frist.
* Disziplinarordnung § 11 „keine feste Frist“: nicht einverstanden; Abs 2 (Einstellung zwingend, lit a bis e) und Abs 3 (Absehen bei drei Voraussetzungen) sind Regeln mit eigener Rechtsfolge und modellierbar.
* Rechtsprechung Disziplinarordnung (Vwgh, 1 Treffer), aus Gesetz und Rechtssatzdatei nachvollzogen: einverstanden; aufschiebende Wirkung, keine Regel zu Fristen oder Strafrahmen. Die 0 Treffer anderer Gerichte sind ohne Abfrage nicht prüfbar.
* Abschnitte 2 und 4: „Lesart ist in den Dateien genannt“ deckt das Wochenende bei D nicht (3, 4); die Zeile `strafeZulaessig` bestätigt Fund 1 statt ihn zu prüfen.

## Erledigung
Das Paket wurde nach dem Review verkleinert: die Disziplinarordnung der Landesjägerschaft (Funde 1, 3 bis 7, 19, 20, 24, 25) ist nicht mehr im Paket (Modul entfernt; Begründung: zu viele Funde der Klassen 1 und 2 für ein Paket, Runbook Abschnitt 2). Die übrigen Funde:

| Nr | Erledigung |
|---|---|
| 2 | `Fall.objekt` als Eingabe (`bodenTierFisch`, `anderesVermoegen`); `anderesVermoegen` führt zu `keineUnterstuetzung`; Befund ergänzt |
| 8 | `andereGeschonteArt` steht vor den Ausschlüssen und gibt `offen`; die beiden Theoreme haben die Voraussetzung `ursache ≠ andereGeschonteArt` |
| 9 | Frage zum Fuchs mit Vorbehalt „nicht ganzjährig geschont“; Theorem heißt `frage_ktn_fuchs_nicht_geschont` |
| 10 | Lesart im Dateikopf (Drittleistung über dem Schaden: `offen`; gleich: `hoechstens 0`) |
| 11 | `Fall.feststellbar` als eigene Wertung; `nein` schließt aus |
| 12 | `fristgerecht`: Eingang nach dem Fristende ergibt `offen`, nicht `nein` (Werktagsregel offen) |
| 13 | Frageantwort: „Nach § 2 fehlt keine Voraussetzung“; keine Zusage |
| 14 | Schlussteil-Satz ohne Zitat der RIS-Markierung |
| 15 | 29. Februar als Lesart im Dateikopf markiert |
| 16 | Befund zur Richtlinienfrist umformuliert (das Gesetz macht die Frist selbst zur Voraussetzung) |
| 17 | Lesart für `schadensTag` im Dateikopf und im Feld |
| 18 | Frage nennt die schriftliche Meldung; die Ablehnung wegen fehlendem Rechtsanspruch steht im Befund (teilweise erledigt, siehe PR-Text) |
| 21 | § 5a Abs 2 und 3 unter „Nicht modelliert“ mit Wirkung auf Z 4 |
| 22 | Umlaufbeschluss (§ 8 Abs 6) unter „Nicht modelliert“ und in der Beschreibung von `beschluss`; die Stimmenzahl über den Anwesenden ist offen (PR-Text) |
| 23 | Titel ohne „Berufsbezeichnung“ |
| 26 | Satz zur Ausbildung ohne Irreführung („nein“ ist möglich) |

Prüfblatt: die Zeile zu K-WSFG § 3 ist jetzt „modelliert“ (Geschädigte und Objekt). Die Zeilen zur Disziplinarordnung sind gegenstandslos.
