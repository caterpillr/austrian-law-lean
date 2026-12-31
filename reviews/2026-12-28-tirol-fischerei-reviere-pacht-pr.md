# Review: Tiroler Fischereigesetz 2020 (Reviere, Pacht, Schutz, Aufsicht, Verband)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten (semantische Gegenprüfung).

Gegenstand: `TirFischG/{Revier,Pacht,Karte,Lizenz,Schutz,Anlagen,Aufsicht,Verband}.lean` und `Fragen/FischereiTirol.lean`.
Stand der Prüfung 28. Dezember 2026. Zuerst Normtext gelesen und Fragen und Grenztage selbst beantwortet, dann die Modelle.
Nur gelesen, nichts gebaut und nichts vom RIS abgerufen; Ergebnisse sind aus den Definitionen abgelesen.

**Ergebnis:** 3 Funde Klasse 1, 3 Funde Klasse 2, 5 Funde Klasse 3, 6 Funde Klasse 4. Die Antworten der neun Fragen und die
Grenztage (10. 4., 3. 10. und 4. 7. 2026, 28. 2. 2027, 15. 1. und 30. 4. 2028, 30. 3. 2026) stimmen mit meinen überein.

## Klasse 1: inhaltlich falsch

**1.1 Anzeigepflicht nach § 3 Abs 5 ohne ihre Voraussetzung.** `TirFischG/Revier.lean`, `erwerbAnzeige`, Kopfzitat § 3 Abs 5.
§ 3 Abs 5 erfasst nur „Eine Änderung von Fischereirechten durch eine Veräußerung von Anteilen oder eine Realteilung“.
Das Zitat im Kopf beginnt erst danach. `erwerbAnzeige` gibt für jeden Erwerb (etwa des ganzen Rechts) nach einem Monat `nein`,
also eine versäumte Pflicht, die der Absatz nicht nennt.
Vorschlag: Pflichtfeld `anteilsveraeusserungOderRealteilung : Bool`, sonst `none`; Zitat vervollständigen; Docstring anpassen.

**1.2 Verordnung nach § 33 Abs 4 trotz Abs 8 angewandt.** `TirFischG/Schutz.lean`, `Fang.verordnungVerbietet`, `weidgerecht`.
Abs 8: „Die Abs. 1 bis 6 gelten nicht“ für die Untersuchungen. Dazu gehört Abs 4. Das Feld umfasst laut Docstring Abs 9
„(oder Abs 4)“ und wird vor `wasserrahmenUntersuchung` geprüft: Ein Verbot nach Abs 4 ergibt bei einer Bestandsuntersuchung
`verboten` statt `nichtErfasst`.
Vorschlag: zwei Felder (Abs 4, Abs 9); nur Abs 9 vor Abs 8 prüfen; Beispiel für beide.

**1.3 Kein Bewirtschafter bei jeder Verpachtung.** `TirFischG/Pacht.lean`, `Revierlage`, `bewirtschafterNoetig`.
§ 13 Abs 2 Satz 2: Bei Verpachtung an eine juristische Person oder Personenmehrheit „gilt § 10 Abs. 1 lit. c und Abs. 3 bis 7
sinngemäß“. `bewirtschafterNoetig` gibt für jedes verpachtete Revier `false`. Dass § 13 Abs 2 unter „Nicht modelliert“ steht,
deckt kein sicheres Nein; § 13 Abs 3 lit b und § 14 Abs 1 lit c setzen die Pflicht voraus.
Vorschlag: Eingabe `paechterMehrheitOderJuristisch` und Zweig bei `verpachtet`.

## Klasse 2: Widerspruch zu Text oder Projektregel

**2.1 `ja` aus bloß notwendigen Voraussetzungen.** `TirFischG/Revier.lean`, `darfAusueben`.
§ 9 Abs 2 und 3: „darf … nur von Personen ausgeübt werden, die …“. Abs 1 (nur in Revier oder zugewiesenem Wasser) und die
Befugnis selbst (§ 2 Abs 12) sind nicht geprüft. Eine volljährige Person mit Karte erhält `some ja`, auch ohne jedes
Fischereirecht. Nach AGENTS.md ist eine erfüllte Nur-wenn-Bedingung noch kein Ja.
Vorschlag: `offen` statt `ja`, oder Umbenennung in `persoenlicheVoraussetzungen` mit entsprechendem Docstring. Ebenso
`Pacht.lean`, `pachtbeschlussWirksam`: § 12 Abs 6 verlangt die 75 v. H.; „wirksam“ folgt daraus nicht (§ 13 Abs 3).

**2.2 Sitzung „nach Bedarf“ fehlt.** `TirFischG/Verband.lean`, `sitzungZwingend`.
§ 48 Abs 3 und § 52 Abs 3: einzuberufen „nach Bedarf und überdies dann“, wenn verlangt wird. Ohne Verlangen gibt die Funktion
`false`, obwohl bei Bedarf einzuberufen ist.
Vorschlag: Eingabe `bedarf : Wertung`, Ergebnis `Wertung`; oder Umbenennung in `sitzungVerlangt`.

**2.3 Einbeziehung ohne benachbartes Gemeinschaftsrevier.** `TirFischG/Revier.lean`, `einbeziehungPflicht`.
§ 6 Abs 2 verlangt die Einbeziehung „in ein benachbartes Gemeinschaftsrevier“. Ob es eines gibt, ist keine Eingabe; gibt es
keines, bleibt die Zuweisung nach § 7. Die Funktion behauptet trotzdem die Pflicht.
Vorschlag: Eingabe `benachbartesRevier : Bool`; im Befund zudem „wenn das Wasser tauglich ist“ ergänzen.

## Klasse 3: überzogen oder unvollständig

**3.1 Befund zur Tageslizenz nicht bewiesen.** `TirFischG/Lizenz.lean`, `## Befunde`, `tageslizenz_zaehlt_doppelt`.
Behauptet: höchstens vier Tageslizenzen, „dann passt noch eine Jahreslizenz“. Bewiesen ist `erteilbar .jahr 10 1 3 true`
(eine Jahres-, drei Tageslizenzen). Es fehlen `erteilbar .jahr 10 0 4 true = true` und `erteilbar .tag 10 0 4 true = false`.

**3.2 „Ganzer Katalog“ an einem Beispiel.** `TirFischG/Schutz.lean`, `untersuchung_nicht_erfasst`.
Der Satz prüft nur Sprengstoff. Vorschlag: Satz über alle `f` mit `wasserrahmenUntersuchung = true` und ohne Verbot nach
Abs 9 (nach 1.2).

**3.3 Prüfblatt: „ohne Wirkung“ trifft für §§ 23 und 24 nicht zu.** `PRUEFBLATT.md`, Abschnitt 1; Modulköpfe.
Nachgelesen (§§ 8, 24, 57; dazu § 23) in der zwischengespeicherten Gesamtfassung: § 8 (Kataster) und § 57 (Geschäftsstelle)
ohne Wirkung auf die Modelle. § 24 ist kein Organisationsrecht: Betretungsrecht der Fischenden an fremden Grundstücken
(Abs 3) samt Duldungspflicht. § 23 verpflichtet zu Bewirtschaftungsbeschränkungen für Hochgebirgsseen (etwa Besatzverbot,
weniger Lizenzen) und wirkt damit neben `aussetzenErlaubt` und `erteilbar`; `hochgebirgssee` wird sonst nirgends verwendet.
Vorschlag: §§ 23 und 24 in „Nicht modelliert“ nennen (mit Hinweis auf den Vorbehalt bei Besatz und Lizenz), Prüfblatt ändern.

**3.4 Antrag fehlt als Voraussetzung.** `TirFischG/Schutz.lean`, `ausnahmeZuBewilligen`.
§ 33 Abs 6 bewilligt „auf Antrag des Fischereiausübungsberechtigten“; ohne Antrag liefert die Funktion dennoch `ja`.
Vorschlag: Eingabe `antrag : Bool`.

**3.5 Frist vor 2021 wird beurteilt.** `TirFischG/Verband.lean`, `dreiJahresFristOffen`.
Die Grenze Jahr 2000 hat keine Grundlage; für eine Tat 2019 gibt die Funktion `some` aus dem Gesetz 2020, das erst seit
1. Jänner 2021 gilt (§ 66 Abs 1). Vorschlag: `none` bei `vorInkrafttreten`, oder die Lesart zum Übergang nennen.

## Klasse 4: kleinere Unschärfen

**4.1 Fragen ohne Land.** `Fragen/FischereiTirol.lean`: Lizenzeinheiten, Besatz, Elektrofischen, Forellenzucht und
Bezirksversammlung nennen Tirol nicht. Bei Landesrecht gehört das Land in die Frage. Die Quorumfrage setzt zudem ordnungsgemäße
Bekanntmachung voraus (§ 51 Abs 5), ohne es zu sagen.

**4.2 Entfaltende Sätze als Schlüsselsätze.** `verweisung_nur_schwerwiegend`, `hundert_kg_nur_anzeige`,
`gast_nie_jahreslizenz`, `ohne_staatsbuergerschaft_nicht`, `invasiv_nie`, `einbeziehung_ohne_antrag` u. a. entfalten nur ihre
Definition. Nach AGENTS.md im Docstring ausweisen und nicht in Modultabelle und Befunde stellen.

**4.3 „Nicht modelliert“ unvollständig.** `Pacht.lean`: § 12 Abs 4 (Statutänderung) fehlt; „§ 12 Abs 3 … (nur die
75-%-Klausel)“ stimmt nicht, `statutGemaess` ist eine einzige Wertung. `Schutz.lean`: Meldung der Tageslizenz-Inhaber (§ 20
Abs 4 Satz 2) und Bewilligungsvoraussetzungen des § 22 Abs 1 fehlen. `Verband.lean`: mehrere Absätze der §§ 44, 47, 54, 55
und 59 fehlen (bei § 59 Abs 3 auch Erweislichkeit und Einfluss auf das Ergebnis).

**4.4 Lesart beim Schweigen nicht genannt.** `Pacht.lean`, `selbstbewirtschaftung_durch_schweigen`: Der Befund setzt voraus,
dass auch eine Anzeige mit 10 v. H. „vollständig“ im Sinn des § 12 Abs 2 ist und die zwei Monate auslöst. Das ist vertretbar,
gehört aber unter „Annahmen und Lesarten“.

**4.5 Überschrift.** `Revier.lean`, `## Befunde`: „Am Monatsende ohne Werktag offen“ meint ein Fristende am Wochenende. Unter
`## Rechtsprechung` steht „keine Entscheidung gefunden“ unmittelbar vor der einen Entscheidung zu § 7 Abs 3.

**4.6 Nicht nachprüfbare Angaben** (nichts davon liegt lokal; vor dem PR gegen das RIS prüfen):
* VwGH Ro 2016/03/0019, samt ECLI-Endung `J03` und dem Inhalt (Antragserfordernis, Rechtsanspruch).
* LVwG Tirol LVwG-2020/46/2445-6 (Inhalt, Abweisung; Grundlage für `offen` beim strittigen Widerruf).
* LVwG Tirol LVwG-2024/44/2680-23 (Behebung wegen Antragsrückziehung).
* Die Aussagen „keine Entscheidung gefunden“ und die Trefferzahlen.
* Die früheren Fassungen der §§ 4, 10, 15, 30, 34, 39, 48, 52 und 55. Besonders `umlaufZulaessig`: Vor 2024 ergibt es allein
  aus der Satzung `some true`, ohne Dringlichkeit; dafür liegt kein Text vor.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | `erwerbAnzeige` hat die Eingabe `anteileOderRealteilung` (sonst `none`); Zitat § 3 Abs 5 vollständig; Beispiel. |
| 1.2 | Zwei Felder `verordnungAbs4Verbietet` und `verordnungAbs9Verbietet`; nur Abs 9 geht Abs 8 vor; Beispiele für beide. |
| 1.3 | Eingabe `paechterMehrheitOderJuristisch`; bei Verpachtung entscheidet sie (§ 13 Abs 2 Satz 2); Beispiele. |
| 2.1 | Umbenannt in `persoenlichGeeignet` und `pachtbeschlussMehrheit`; Docstrings sagen, was `ja` und `true` nicht heißen. |
| 2.2 | Umbenannt in `sitzungVerlangt`; Docstring nennt die Einberufung nach Bedarf. |
| 2.3 | Eingabe `benachbartesRevier`; Befund ergänzt. |
| 3.1 | `tageslizenz_zaehlt_doppelt` um beide fehlenden Aussagen ergänzt. |
| 3.2 | `untersuchung_nicht_erfasst` ist ein Satz über alle Fänge ohne Verbot nach Abs 9. |
| 3.3 | §§ 23 und 24 unter „Nicht modelliert“ in `TirFischG/Schutz.lean` mit Vorbehalt für Besatz und Lizenzen. |
| 3.4 | `ausnahmeZuBewilligen` verlangt den Antrag. |
| 3.5 | `dreiJahresFristOffen` gibt `none`, wenn die Frist vor dem Inkrafttreten begonnen hat. |
| 4.1 | Die fünf Fragen nennen Tirol; die Quorumfrage nennt die ordnungsgemäße Bekanntmachung. |
| 4.2 | Entfaltende Sätze als ausgewiesen gekennzeichnet und aus Modultabelle bzw. Befunden genommen, wo sie Schlüsselsätze waren. |
| 4.3 | „Nicht modelliert“ in Pacht, Schutz und Verband ergänzt. |
| 4.4 | Lesart zur vollständigen Anzeige unter „Annahmen und Lesarten“. |
| 4.5 | Überschrift und Satzbau berichtigt. |
| 4.6 | Offen: Die Entscheidungen, Suchen und früheren Fassungen sind lokal nicht gespeichert und vor der Einreichung im RIS zu prüfen. |
