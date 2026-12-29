# Review: PubFG, PresseFG, PolWerbG und Fragen (2026-12-29)

**Kurzurteil:** Die Zahlen und Strafrahmen stimmen; ein falsches Ergebnis (Volksgruppen-Presse), mehrere fehlende Voraussetzungen und zu starke Befunde.

Geprüft nur gegen die Textdateien des Themas (Stand 29. 12. 2026), ohne Build, RIS oder Rechtsprechung.

## Klasse 1: falsches Ergebnis am Gesetzestext
- **K1** `PresseFG/Foerderung.lean`, `voraussetzungen`, `preisWertung`: § 2 Abs 2 „Die Voraussetzungen des Abs. 1 Z 4 und 5 entfallen“, dazu gehört der Verkaufspreis. Das Modell streicht nur Auflage und Journalisten; eine Volksgruppen-Zeitung mit `preisWertung := nein` ist `ausgeschlossen`, mit `offen` ist sie `offen`.

## Klasse 2: fehlende Voraussetzung oder Grenze
- **K2** `PubFG`, `Druckschrift`/`voraussetzungen`: § 7 Abs 4 „dürfen nur gewährt werden, wenn sich Eigentümer, Herausgeber und Verleger … verpflichten“. Weder Eingabe noch unter „Nicht modelliert“; `erfuellt` ohne Verpflichtung.
- **K2** `PubFG`, `oeffentlichBeteiligt`: § 7 Abs 3 schließt auch aus, „bei denen diese Rechtsträger als Herausgeber oder Verleger fungieren“; das Feld nennt nur die Beteiligung. Der Feldkommentar „(ohne Kirchen)“ widerspricht zudem „Ausnahme … nicht modelliert“.
- **K2** `PubFG`, `ueberBundesland`: § 7 Abs 1 Z 4 verlangt „in einem zur Gesamtauflage angemessenen Umfang verbreitet“; die Wertung fehlt.
- **K2** `PubFG`, `abfertigungsRuecklageHoechstens13`, Befund `ruecklage_*`: 5 vH begrenzen, was „jährlich“ zur Bildung verwendet wird; „Diese Rücklage darf ein Drittel … nicht übersteigen“ liest sich als Grenze des Bestands. Das Modell prüft beide am selben Betrag `rl` (die Drittelgrenze ist dann wirkungslos) und hat keine Eingabe für den Bestand.
- **K2** `PubFG`, `rueckforderungNochMoeglich`, `frage_rueckforderung_2024`: § 4 Abs 3 „ist § 209 BAO sinngemäß anzuwenden“ (Unterbrechung, Hemmung). Es gibt keine Eingabe dafür; ab 2025 kommt trotzdem ein festes `false` („Im Jahr 2025 wäre es nein“).
- **K2** `PubFG`, `darfAnnehmen`: § 5a Abs 1 spricht nur von geförderten Rechtsträgern; für nicht geförderte liefert das Modell `true` („darf“), obwohl der Text schweigt.
- **K2** `PresseFG`, `halbesJahr`: § 2 Abs 1 Z 3 verlangt auch „und in dieser Zeit die Voraussetzungen für die Förderung erfüllt haben“; dieser Teil fehlt.
- **K2** `PresseFG`, `grossteilInOesterreich`: § 2 Abs 1 Z 2 „vorwiegend im freien Verkauf oder im Abonnementbezug, erhältlich“; die Vertriebsart fehlt.
- **K2** `PresseFG`, `besondereTatsachenOk`, „Nicht modelliert“: § 8 Abs 1 („besonderer Bedeutung für die politische Meinungs- und Willensbildung“) fehlt ganz. Der Ausschluss der Marktführer (Abs 3 Satz 1 und 2) ist nicht verknüpft, der regionale gar nicht gerechnet, und nur Satz 3 ist als fehlend ausgewiesen.
- **K2** `gratisVH`, `vereinsVH`, `anzeigenVH`: nur ganze vH, obwohl „nicht mehr als“ Bruchteile unterscheidet (50,4 vH Gratisabgabe wäre abgerundet zulässig); die Rundung ist nicht ausgewiesen.

## Klasse 3: Befund oder Docstring zu stark
- **K3** `PubFG`, Befund `anteile_hoechstens_mittel`: „Die Summe stimmt nur bei Vielfachen von 100 Cent“ ist falsch: bei 50 Cent gilt 23 + 12 + 15 = 50 (jedes Vielfache von 50 geht auf). `anteile_gleich_bei_hundert` beweist nur eine Richtung.
- **K3** `PresseFG`, `kuerzungRest`: „1 = höchste Exemplarzahl“ auch für § 7 Abs 2. Dort zählt „der zweithöchste gemäß Abs. 3 errechnete Förderungsbetrag“, nicht die Exemplarzahl (anders als § 6 Abs 2).
- **K3** Befunde nennen Sätze, die es nicht gibt: `abzugJahr_2014` (PubFG), `kuerzung_*` und `restPunkte_kappe` (PresseFG); dort stehen nur Beispiele. `kuerzung_*` behauptet zudem Verhalten für § 7 Abs 2, der laut „Nicht modelliert“ nicht angewandt wird.
- **K3** `PolWerbG`, Befund `rtr_drittel`, `rtrBeitrag`: § 6 Abs 8 „ein Drittel der Summe“ ist ein fester Anteil, kein „höchstens ein Drittel“. Die Abrundung auf volle Euro hat keinen Anhalt im Text (Rechnung in Cent wäre nötig).
- **K3** `Fragen`, `frage_werbung_stichtag`: § 11 stellt auf „Sachverhalte … die sich nach dem 31. Mai 2026 ereignen“ ab, nicht auf das Erscheinen. Für eine am 31. 5. erschienene Anzeige können spätere Verstöße (Aufbewahrung, Archiv, § 6 Abs 3 Z 5 und 7) erfasst sein; das „Nein“ ist zu weit.
- **K3** `PubFG`, `voraussetzungenAm`: „§ 7 Abs 1 und 2 in der heutigen Fassung gelten seit dem 1. Juli 2024“; § 12 Abs 16 datiert damit nur § 7 Abs 3.

## Klasse 4: Prosa
- **K4** `PubFG`, Beispiel zu 100 000 000 Cent: Der Kommentar nennt 460/240/300 Millionen, richtig sind 46/24/30 Millionen (Faktor 10).
- **K4** `PresseFG`, `verlegerOeffentlich`: Der Kommentar sagt „Verleger ist keine Gebietskörperschaft …“, `true` bedeutet aber das Gegenteil.
- **K4** `PresseFG`, `kuerzungRest`: Kommentar „Kürzung in vH“, zurückgegeben wird der verbleibende Anteil (Rang 1: 100).
- **K4** `PubFG`, `abzugJahr`: § 12 Abs 11 meint die Gesamtsumme aus § 2 Abs 5 letzter Satz „in der Fassung des 1. Stabilitätsgesetzes 2012“; dass `summe` diese nicht vorliegende Altfassung ist, fehlt.
- **K4** `PubFG`, Kopf: „Für die Jahre vor 2026 wird hier nichts gerechnet, außer § 12 Abs 11“ widerspricht `anteilFuer` (ab 2015) und `voraussetzungenAm` (ab Juli 2024).
- **K4** `PolWerbG`: Befund `zeitpunkt_6` heißt im Code `zeitpunkt_6_grenzen`; „eine Entscheidung dazu ist also nicht zu erwarten“ folgt nicht aus dem Inkrafttreten.
- **K4** `Fragen`, `frage_presse_auflage`: Das „Nein“ nennt die Ausnahme des § 2 Abs 2 (Volksgruppensprache) nicht.

## Eigene Antworten (Schritt 1)
1. Volksgruppen-Wochenzeitung mit 800 Stück, einem Journalisten, billigem Preis: Z 5 entfällt ganz; übrige Voraussetzungen gelten.
2. Verurteilung nach § 283 StGB am 31. 12. 2026: PubFG § 7 Abs 5 nimmt die Förderung für 2026, PresseFG § 2 Abs 8b für das Folgejahr 2027.
3. Drei Wochenzeitungen eines Verlegers: gekürzt wird nach der Höhe des Förderbetrags (§ 7 Abs 2), bei Tageszeitungen nach Abonnementzahl (§ 6 Abs 2).
4. PubFG-Förderung 2019 gewährt: Verjährung läuft ab 1. 1. 2020 und endet mit 31. 12. 2024, vorbehaltlich Unterbrechung oder Hemmung (§ 209 BAO).
5. Sachverhalt am 31. 5. 2026: § 6 PolWerbG nicht anwendbar, obwohl seit 15. 5. in Kraft; am 1. 6. anwendbar.
6. Tageszeitung mit genau 100 000 Stück, genau 50 vH Anzeigen, 12 Journalisten: § 8 Abs 2 erfüllt; dennoch ausgeschlossen, wenn national oder regional marktführend (Abs 3).

## Erledigung

| Befund | Erledigung |
|---|---|
| K1 Volksgruppen-Presse, Preis | `voraussetzungen`: bei `volksgruppenSprache` entfällt die Preiswertung (Z 4, 5 gelten nicht) |
| K2 § 7 Abs 4 Verpflichtung | Tatsache `verpflichtung` in `Druckschrift` und `tatsachenOk` |
| K2 § 7 Abs 3 Herausgeber/Verleger | Feldkommentar auf „beteiligt oder fungiert“ umgestellt; Kirchen-Ausnahme bleibt ausgewiesen |
| K2 § 7 Abs 1 Z 4 Umfang | Wertung `verbreitungWertung` in `voraussetzungen` |
| K2 Rücklage Drittel | `abfertigungsRuecklageHoechstens13 zugewendet bestand`: Drittel als Bestand, Lesart im Docstring |
| K2 § 209 BAO | Docstring und Frage nennen die Hemmung als nicht eingegeben; Antwort „ohne Hemmung“ |
| K2 § 5a Abs 1 nicht gefördert | `darfAnnehmen` gibt `Option Bool`; nicht geförderter Rechtsträger: `none` |
| K2 PresseFG Z 3 Zeitraum | Tatsache `sechsMonateErfuellt` |
| K2 PresseFG Z 2 Vertrieb | Tatsache `freierVerkaufOderAbo` |
| K2 § 8 Abs 1 und Abs 3 | `besondereFaehig` verknüpft Marktführer; Bedeutung (Abs 1) als Wertung ausgewiesen |
| K2 Bruchteile vH | in „Nicht modelliert“: Eingaben sind ganze Zahlen |
| K3 Befund Drittel bei 50 Cent | Befund korrigiert (23 + 12 + 15 = 50) |
| K3 § 7 Abs 2 Rang | Docstring: Tabelle gilt bei § 7 Abs 2 nicht; dort nicht gerechnet |
| K3 Befunde ohne Satz | Befundnamen auf existierende Sätze umgestellt (`abzugJahr`, `tagesBetrag`, `restPunkte`) |
| K3 `rtr_drittel` | Befund: fester Anteil, Abrundung ist Lesart |
| K3 Frage § 11 | Frage auf „Ereignis am 31. 5.“ umformuliert; Folgeverstoß offen |
| K3 `voraussetzungenAm` | entfernt: § 12 Abs 16 datiert nur § 7 Abs 3; Abs 1 und 2 ungeprüft (Geltungsbeginn) |
| K4 Beispiel 46/24/30 | Kommentar auf 46 000 000 / 24 000 000 / 30 000 000 Cent korrigiert |
| K4 `verlegerOeffentlich` | Feldkommentar umgekehrt (`true` schließt aus) |
| K4 `kuerzungRest` | Docstring: verbleibender Anteil in vH |
| K4 `abzugJahr` Altfassung | offen gelassen: die Summe ist vom Aufrufer nach der Fassung 2012 zu liefern (Docstring unverändert, Kopf ergänzt) |
| K4 Kopf „nichts gerechnet“ | Satz korrigiert: Stichtage `anteilFuer`, `abzugJahr` |
| K4 Befund `zeitpunkt_6` | Name und Text korrigiert; „keine Entscheidung zu erwarten“ entfernt |
| K4 Frage Presse Auflage | Volksgruppen-Ausnahme in der Antwort genannt |

Nicht erledigt: Der Prüfblatt-Schreibvorgang wurde durch die Berechtigungsprüfung abgelehnt; das Prüfblatt fehlt (siehe PR.md).
