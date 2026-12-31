# Review (zweite Runde): Bgld. Rettungsgesetz 2024, Organisation und Hilfeleistung

Keine Rechtsauskunft.

Geprüft: `AustrianLawLean/BgldRDG/{Anerkennung,Besonderer,Vertraege,Beitrag,Beirat,Pflichten}.lean`,
`AustrianLawLean/Fragen/RettungsdienstBurgenland.lean` und die Änderungen in `Kosten.lean` und `Strafen.lean` gegen den
gespeicherten Wortlaut (Gesetzesnummer 20001447). Zuerst wurden eigene Antworten aus Text, Fragen und Signaturen gebildet, dann
der Code verglichen, zuletzt das frühere Review mit seiner Erledigung gelesen. Nicht gebaut, keine RIS- oder Webabfrage. Die
Gegenbeispiele sind durch Lesen der Definitionen ermittelt.

Klassen: 1 falsches Ergebnis; 2 Überbehauptung, ungekennzeichnete Lesart, fehlende Voraussetzung; 3 klein.

## Klasse 1

### 1. Frage zum 31. März 2026: „Nein“, wo der Text zweimal schweigt
`Pflichten.anspruchGewahrt` und die Frage in `Fragen/RettungsdienstBurgenland.lean`. § 16 Abs 5: „Der Anspruch auf
Entschädigung oder allfälligen Schadenersatz ist - bei sonstigem Verlust binnen vier Wochen - … schriftlich geltend zu machen.“
Der Beginn ist nicht genannt. Außerdem rechnet das Modul mit dem Einlangen, obwohl es selbst offenhält, ob § 33 AVG oder
Art 5 EuFrÜb gilt: Nach § 33 Abs 3 AVG zählt der Postlauf nicht mit, ein am 30. März aufgegebenes und am 31. März
eingelangtes Schreiben wäre dann rechtzeitig. Der Kopf sagt dazu „nicht geregelt“, die Funktion gibt trotzdem `nein`. Wer die
Antwort liest, kann einen bestehenden Anspruch aufgeben.
**Korrektur:** Antwort „Offen“: Nach dem 30. März ist es nur dann sicher zu spät, wenn die Frist am Einsatztag begann und das
Absenden nicht genügt; raten, bis 30. März einlangen zu lassen. In `anspruchGewahrt` nach dem Ende `offen`, solange das
Aufgabedatum unbekannt ist (oder `aufgegeben` als Eingabe), Beispiele anpassen.

## Klasse 2

### 2. Jahresfrist bei Anerkennung vor dem 1. Juli 2024
`Anerkennung.Stand.widerruf`: `⟨false, ⟨2020, 1, 1⟩, none, .nein, .nein⟩` ergibt für 2025 `zuWiderrufen`. § 5 Abs 6 verlangt
einen „Vertrag gemäß § 6“ binnen eines Jahres „ab ihrer Anerkennung“; einen solchen konnte es in diesem Jahr nicht geben.
§ 21 enthält dazu keine Übergangsregel, und ob eine alte Anerkennung weitergilt, lässt der Modulkopf selbst offen.
**Korrektur:** Liegt `anerkanntAm` vor dem Inkrafttreten, ist der Fristgrund `offen`; Beispiel ergänzen.

### 3. „abgeschlossen“ ohne Genehmigung
`Stand.ersterGemeindevertrag` ist der Tag des Abschlusses. § 6 Abs 3: „Verträge gemäß Abs. 1 bedürfen zu ihrer
Rechtswirksamkeit der Genehmigung durch die Landesregierung.“ Ein rechtzeitig unterschriebener, nie genehmigter oder
versagter Vertrag ergibt `keinGrund`.
**Korrektur:** Als Lesart nennen und bei fehlender Genehmigung `offen` geben, oder das Feld ausdrücklich als genehmigten
Vertrag beschreiben.

### 4. Genehmigter Vertrag ohne Schriftform oder ohne anerkannte Partnerin
`Vertraege.Gemeindevertrag.wirksamkeit` gibt `unwirksam`, auch wenn `genehmigt = true`. § 6 ordnet die Unwirksamkeit nur für
die fehlende Genehmigung an. Für den ebenso fehlerhaft genehmigten Vertrag mit fehlendem Pflichtinhalt gibt dieselbe Funktion
`offen`.
**Korrektur:** Ohne Genehmigung `unwirksam`; genehmigt, aber nicht schriftlich oder nicht mit anerkannter Organisation:
`offen`, oder die Lesart mit Gegenlesart nennen.

### 5. Prüfung auf Antrag der Gemeinde ohne den Vertrag
`Beirat.pruefungAufAntrag true .ja = .ja`. § 14 Abs 4 verlangt eine Prüfung „im Hinblick auf die mit dieser Gemeinde
vereinbarte Übertragung der Erfüllung der Aufgaben des örtlichen Rettungsdienstes gemäß § 6“. Ohne Vertrag nach § 6 besteht
diese Pflicht nicht.
**Korrektur:** Eingabe `vertragMitDieserGemeinde` (und die anerkannte Organisation) ergänzen.

### 6. Hilfe und Sachen auf Aufforderung des Einsatzleiters
`Pflichten.hilfepflichtAufAufforderung true false .ja = .nein` und `beistellpflicht` ebenso, obwohl nach § 17 Abs 2 der
Einsatzleiter „namens der Behörde“ auffordern kann (`Beirat.einsatzleiterDarf .hilfeleistung … = .ja`). Die Erledigung des
früheren Fundes hat nur den Docstring von `duldungspflicht` ergänzt.
**Korrektur:** Bei beiden Funktionen festlegen, dass `aufforderungBehoerde` die wirksame Aufforderung nach § 17 Abs 2
einschließt (bei Hilfe und Sachen ist das unstrittig), und bei `duldungspflicht` den Unterschied belassen.

## Klasse 3

7. `Gemeindevertrag.genehmigt`: § 6 Abs 3 verweist auf § 87 Abs 4 Bgld. GemO; danach wird ein schriftlich abzuschließendes
   Rechtsgeschäft Dritten gegenüber erst durch die Beurkundung der Genehmigung auf dem Schriftstück rechtswirksam. Im
   Docstring oder unter „Nicht modelliert“ nennen.
8. `Vertraege.gemeindeDarfInanspruchnehmen`: `vertragMitDieser` meint einen genehmigten Vertrag (§ 6 Abs 3), das steht nirgends.
9. `Anerkennung.zusatzstandortZulaessig`: „in ihrem Geltungsbereich“ (§ 5 Abs 10) fehlt als Eingabe oder Annahme.
10. Kopf von `BgldRDG/Anerkennung`: „Die Funktionen mit `stichtag` geben davor `nichtGeregelt`“ trifft auf
    `abschlusspflicht` nicht zu (`offen`).
11. Frage zum Betreten des Grundes: Die Antwort nennt die Entschädigung, aber nicht, dass der Anspruch binnen vier Wochen
    schriftlich geltend zu machen ist und sonst verloren geht (§ 16 Abs 5).
12. Diese Vier-Wochen-Frist mit Anspruchsverlust fehlt in `site/fristen.md` (AGENTS.md, „Übersichtsseiten mitziehen“).
13. Zitatform: „Offen“ (Kopf der Fragen) und „Schriftlich“ (Kopf von `Pflichten`) sind eigene Wörter in „…“; „jährlich
    indexiert“ (`Beitrag`) ist nicht wörtlich (früherer Text: „jährlich indexierter Fixbetrag“).

## Ohne Befund

Die übrigen Fragen (Zumutbarkeit, Anerkennung allgemein und besonders, Genehmigung, 2. September 2025, Indexierung,
Rückwirkung für 2026 und 2025) stimmen mit der eigenen Lösung überein. Ebenso die Fassungsgrenzen des § 12 (24./25. Oktober
2025, 22./23. Dezember 2026), die Sitzzahl des Beirats und die Grenztage der Fristen. Von den Korrekturen des früheren Reviews
greifen die zum künftigen Vertrag, zur Anerkennung kraft Gesetzes, zu § 5 Abs 4 und zu den verschobenen Fristenden; offen
blieben Reste (Funde 6 und 13). Prüfblatt, stichprobenweise: § 1, § 8 und § 18 zu Recht ohne Wirkung auf die modellierten
Ergebnisse.

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `anspruchGewahrt` mit Eingabe `bisEndeAufgegeben`; spätes Einlangen ist nur bei feststehend späterer Aufgabe `nein`, sonst `offen`. Frage zum 31. März auf ‚Offen‘ geändert. |
| 2 | `Stand.widerruf`: bei Anerkennung vor dem 1. Juli 2024 ist die Jahresfrist `offen` (Beispiel 2020). |
| 3 | Neues Feld `vertragGenehmigt`; rechtzeitig geschlossen, aber nicht genehmigt: `offen`. |
| 4 | `Gemeindevertrag.wirksamkeit`: nur die fehlende Genehmigung ergibt `unwirksam`; genehmigt ohne Schriftform oder anerkannte Partnerin ist `offen`. |
| 5 | `pruefungAufAntrag` mit Eingabe `vertragNachParagraf6`. |
| 6 | Doc-Kommentare: die Aufforderung der Behörde schließt die nach § 17 Abs 2 ein. |
| 7 | Unter „Nicht modelliert“ in `Vertraege` genannt. |
| 8, 10 | Doc-Kommentar und Kopf angepasst. |
| 9 | `zusatzstandortZulaessig` mit Eingabe `imGeltungsbereich`. |
| 11 | Antwort nennt die Vier-Wochen-Frist. |
| 12 | Keine Zeile auf der Fristenseite: Das Gesetz nennt keinen Beginn der vier Wochen, ein Fristende lässt sich nicht angeben. |
| 13 | Eigene Wörter in ‚…‘ gesetzt. |

## Nachtrag aus der Schlussdurchsicht

* `Stand.vertragVersaeumt`: Ein geschlossener, noch nicht genehmigter Vertrag ergab `offen`, auch solange die Jahresfrist noch
  lief. Vor ihrem Ablauf ist nichts versäumt; jetzt `keinGrund` (Beispiel 1. Juli 2025), danach weiterhin `offen`.
* Frage zur Eigengefährdung: Hinweis ergänzt, dass die Pflicht zum Verständigen (§ 15 Abs 2) dann offen ist.
