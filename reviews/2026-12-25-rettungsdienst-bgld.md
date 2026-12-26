# Review: Bgld. RettungsG 2024, `BgldRDG/Strafen`, `BgldRDG/Kosten`, Fragen (25. 12. 2026)

Gelesen: RIS-Volltext (§§ 1, 2, 9, 12, 13, 15 bis 18, 20, 21), `Strafen.lean`, `Kosten.lean`, `Rettungsdienst4.lean`, Skill
`semantische-pruefung` (Gliederung). Kein `lake`, kein Netz. Zeilen nach den Dateien unter `review-input/`.

Eigene Antworten aus dem Text (vor den Definitionen; die Signaturzeilen zeigten einzelne Beispielergebnisse bereits):
(a) ohne besondere Regelung oder Vereinbarung zahlt der Begünstigte, sonst gilt diese; (b) nicht geregelt; (c) ab 1. 7. 2024
Verwaltungsübertretung, BVB, bis 2 200 Euro, davor nach diesem Gesetz nichts; (d) keine Bestrafung durch die BVB;
(e) 30. 6. 2024 nicht, 1. 7. 2024 ja. (a) bis (e) stimmen mit dem Modell überein, Ausnahme ist der Versuch (Befund 1).

## Befunde

1. **Klasse 1**, `Strafen.lean` 119, 139-142, Befund 43-44; § 20 Abs 3. Beim bloßen Versuch ist das Merkmal gerade nicht erfüllt
   (versuchte, nicht gelungene Behinderung). `erfuellt := .nein, versuch := true` ergibt `keinTatbestand`, weil `versuch` nie
   gelesen wird. Nach dem Text ist der Versuch strafbar (bis 2 200 Euro, wenn nicht gerichtlich strafbar). Der Satz
   `versuch_ohne_wirkung` und der Befund „ändert nichts am Ergebnis“ schreiben den Fehler fest. Abhilfe: Vollendung und Versuch
   getrennt auswerten, dazu ein Beispiel.
2. **Klasse 1**, `Kosten.lean` 45; § 12. § 12 regelt keine Transporttarife, sondern den jährlichen Rettungsbeitrag, den Gemeinden
   und Land an die Rettungsorganisationen leisten (Fixbetrag je Einwohner).
3. **Klasse 1**, `Kosten.lean` 44; § 16 Abs 1, 3 bis 5. „§§ 15, 16; dort steht nichts über Kosten“ ist so falsch: § 16 nennt
   unentgeltliche Hilfe, angemessene Entschädigung und deren Geltendmachung.
4. **Klasse 1**, `Strafen.lean` 49-50; § 17 Abs 1, § 20 Abs 2. Der Kopf stellt BVB und Bürgermeister nebeneinander und lässt offen,
   wer straft. § 17 gilt nur, „soweit nichts anderes bestimmt ist“; § 20 Abs 2 bestimmt die Bezirksverwaltungsbehörde.
5. **Klasse 2**, `Kosten.lean` (ganz); § 13 Satz 1. Das Recht der anerkannten Rettungsorganisationen, Ersatz für Transport und
   sonstige Leistungen zu verlangen, unberührt von der Hilfeleistungspflicht, hat weder Ausgang noch Eintrag unter „Nicht
   modelliert“. Es wird nur zitiert.
6. **Klasse 2**, beide Module; § 16 Abs 5 (mit Abs 3 und 4). Anspruch auf Entschädigung oder Schadenersatz: bei sonstigem Verlust
   binnen vier Wochen schriftlich, örtlich gegenüber der Gemeinde, überörtlich gegenüber dem Land. Fehlt und ist nicht
   ausgewiesen (auch `Strafen.lean` 52 nennt nur §§ 15 und 16 als Tatbestandsmerkmal).
7. **Klasse 2**, `Strafen.lean` 101, 121; § 20 Abs 2 und 4. Zuständige Behörde (BVB) und Erlös an die Gemeinde des Tatorts sind
   nicht dargestellt. Abs 4 ist unter „Nicht modelliert“ ausgewiesen, die BVB nur missverständlich (Befund 4).
8. **Klasse 2**, `Kosten.lean` 25-26, 59; § 13 Satz 2. Die Lesart nennt „begünstigt“ eine Wertung, das Feld ist aber `Bool`; ein
   offener Fall (Einsatz für Einzelne und Allgemeinheit) lässt sich nicht ausdrücken. Abhilfe: `Wertung` mit Offen-Ausgang.
9. **Klasse 3**, `Kosten.lean` 34, 58-59, 87. `zuGunsten = false` heißt laut Feld „diese Person ist nicht begünstigt“, Befund und
   Satz sagen „ohne Begünstigten“. Das sind zwei Fälle (Anrufer für einen Dritten gegenüber Einsatz ohne Begünstigten).
10. **Klasse 3**, `Strafen.lean` 40-41, 107, 129; § 20 Abs 1 und 2. „nie eine Verwaltungsübertretung“: Das „sofern“ steht bei der
    Bestrafung (Abs 2). Richtig: keine Bestrafung nach diesem Gesetz.
11. **Klasse 3**, `Strafen.lean` 119-120. `erfuellt = .offen` mit gerichtlich `.ja` gibt `gerichtlichStrafbar`; wird `erfuellt`
    dann `.nein`, wechselt das entschiedene Ergebnis zu `keinTatbestand`. Nicht monoton; `Verfeinerbar`/`Monoton` fehlen
    (AGENTS.md, Offen-Ausgänge). Die Antwort „keine Verwaltungsstrafe“ bleibt richtig.
12. **Klasse 3**, `Strafen.lean` 42, 57, 125-127; `Kosten.lean` 50. `strafrahmen` ist eine Konstante mit ungelesenem Parameter
    (Scheinparameter), der `rfl`-Satz steht als Befund. `versuch_ohne_wirkung` (rfl) steht in der Modultabelle; `ergebnisAm` steht
    dort als Satz, ist aber eine Definition.
13. **Klasse 3**, `Strafen.lean` 87-89; § 20 Abs 1 Z 3 und 5. Eine Sammelwertung `erfuellt` für alle Merkmale, bei Z 5 „unbefugt
    ausgibt“ und Vorteilsvorsatz, bei Z 3 Pflicht und Zumutbarkeit (§ 15 Abs 1). AGENTS.md verlangt eine Wertung je Merkmal.
14. **Klasse 3**, `Strafen.lean` 52. „Sie stehen im Modul `BgldRDG/Kosten` nicht, sondern nur als Tatbestandsmerkmal“ ist
    unverständlich.
15. **Klasse 3**, `Strafen.lean` 36, `Kosten.lean` 30. Suche nur „Rettungsgesetz“ bei VwGH und LVwG; der Kostenersatz kann vor
    den ordentlichen Gerichten strittig sein, OGH wurde laut Kopf nicht abgefragt. „VwGH 2005/15/0109 Vorarlberg, 1979“ wirkt
    widersprüchlich (nicht geprüft, ebenso die Vergleiche Salzburg § 4a und Vorarlberg § 8 in `Kosten.lean` 38-39).
16. **Klasse 3**, `Rettungsdienst4.lean` 27-28. „Höchstbetrag für § 20 Abs 1“: Er steht in Abs 2; „Behörde“ ist die BVB.
17. **Klasse 3**, alle drei Dateien. Eigene Wörter in „…“ („nicht geregelt“, „straflos“, „nein“, „Offen“, „kostenfrei“); Hausstil
    verlangt ‚…‘. Die Gesetzeszitate stimmen wörtlich mit dem Volltext überein.

Ohne Befund: Geltungsbeginn (§ 21 Abs 1) samt Grenzfällen; keine Wertung mit Voreinstellung; Schweigen wird nicht zu „nein“;
jeder Ausgang hat ein Beispiel.

Ergebnis: 4 Befunde der Klasse 1, 4 der Klasse 2, 9 der Klasse 3.

## Erledigung

| Nr | Befund | Erledigung |
|---|---|---|
| 1 | Versuch ohne Wirkung (Klasse 1) | Bestätigt. Das Feld `versuch` ist entfernt; das Merkmal `erfuellt` umfasst Vollendung und strafbaren Versuch (§ 20 Abs 3). Die getrennte Auswertung steht als Befund unter „Nicht modelliert“. |
| 2 | § 12 als Transporttarif (Klasse 1) | Bestätigt und korrigiert: § 12 ist der Rettungsbeitrag der Gemeinden und des Landes an die Organisationen. |
| 3 | §§ 15, 16 „nichts über Kosten“ (Klasse 1) | Bestätigt: § 16 Abs 3 bis 5 regelt Entschädigung und Frist; steht unter „Nicht modelliert“. |
| 4 | BVB und Bürgermeister (Klasse 1) | Bestätigt: § 20 Abs 2 bestimmt die Bezirksverwaltungsbehörde, § 17 Abs 1 nur „soweit nichts anderes bestimmt ist“. Befund korrigiert. |
| 5 | § 13 Satz 1 Recht auf Ersatz (Klasse 2) | Unter „Nicht modelliert“ ausgewiesen. |
| 6 | § 16 Abs 5, vier Wochen (Klasse 2) | Bestätigt; unter „Nicht modelliert“ ausgewiesen, nicht modelliert. |
| 7 | § 20 Abs 2 und 4, Zuständigkeit und Erlös (Klasse 2) | Abs 2 als Befund benannt; Abs 4 unter „Nicht modelliert“. |
| 8 | „begünstigt“ als Bool statt Wertung (Klasse 2) | Bestätigt: `zuGunsten` ist jetzt `Wertung`; `Ergebnis.offen` ergänzt. |
| 9 | Vermischung „nicht begünstigt“ / „ohne Begünstigten“ (Klasse 3) | Mit der Wertung `.nein`/`.offen` getrennt. |
| 10 | „nie eine Verwaltungsübertretung“ (Klasse 3) | Formuliert als Aussage über das Ergebnis nach dem Inkrafttreten. |
| 11 | Monotonie und Verfeinerbar (Klasse 3) | **Offen.** Die Schnittstelle `Grundlagen.WertungSchnittstelle` ist nicht angebunden; im PR-Text als offener Punkt. |
| 12 | Scheinparameter `strafrahmen` und `rfl`-Satz (Klasse 3) | Entfernt; die Modultabelle nennt nur Sätze mit Befund. |
| 13 | Sammelwertung (Klasse 3) | Jedes Merkmal ist eine Wertung je Tat; kein Sammelwert. |
| 14 | Unverständlicher Satz (Klasse 3) | Umformuliert. |
| 15 | Judikatursuche eng, Vergleiche (Klasse 3) | Die Justiz ist nicht abgefragt, mit Begründung (§ 20 Abs 2). Die Vergleiche mit anderen Ländern stehen nur als Hinweis. Offen: OGH-Abfrage. |
| 16 | Höchstbetrag in Abs 1 statt Abs 2 (Klasse 3) | Korrigiert in `Fragen/Rettungsdienst4.lean`. |
| 17 | Eigene Wörter in „…“ (Klasse 3) | Korrigiert: ‚…‘ für eigene Wörter. |

Ergebnis nach der Überarbeitung: Befunde 11 und 15 offen, alle übrigen erledigt.
