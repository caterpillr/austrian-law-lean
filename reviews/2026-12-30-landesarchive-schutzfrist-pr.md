# Review vor dem PR: Schutzfristen der Landesarchive (K-LAG § 12, NÖ AG § 12, Oö. § 5, Wien § 10), 30. 12. 2026

Keine Rechtsauskunft. Geprüft an den RIS-Gesamttexten vom 30. 12. 2026 (ohne neue RIS-Abfrage, ohne Build; Gegenbeispiele
aus den Definitionen abgelesen). Prüfblatt und Abgleich lagen vor. Klassen: 1 falsches Ergebnis, 2 Widerspruch oder falsche
Aussage, 3 fehlende Bedingung oder Aussage weiter als der Satz, 4 kleinere Unschärfe.

## Klasse 1

**P1. `WrAG.lage`: Einwilligung wird bei offener Schutzwürdigkeit nicht gelesen.** § 10 Abs 2 nimmt die verlängerte Frist bei
ausdrücklicher Einwilligung weg; dann ist die Wertung unerheblich. Beginn 1990-03-01, `schutzwuerdig := .offen`,
`eingewilligt := true`, Stichtag 2025-09-01: Modell `offen`, richtig `abgelaufen`.

**P2. `WrAG.lage`: `offen`, obwohl beide Antworten der Wertung `abgelaufen` ergeben.** Beginn 1990-03-01, Tod 2000-01-01,
`schutzwuerdig := .offen`, Stichtag 2025-09-01: mit `.ja` und mit `.nein` `abgelaufen`, mit `.offen` kommt `offen`.

Fix für P1 und P2:

```lean
    | .offen =>
      if a.eingewilligt then an allgemein stichtag
      else match personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag with
        | .abgelaufen => .abgelaufen
        | _ => mitOffenerWertung allgemein stichtag
```

**P3 (früher K7). Unterlagen von Funktionsträgern: `lage` antwortet, und zwar falsch.** NÖ § 12 Abs 4 (mit § 9 Abs 2: „30
Jahren ab dem Ausscheiden“), Oö. § 5 Abs 4 („Die Schutzfrist beginnt mit dem Ausscheiden … oder der Auflösung des Klubs“),
Wien § 7 Abs 3 (30 Jahre nach dem Ausscheiden unter Verschluss). Keine der drei Strukturen hat dafür eine Eingabe. Akte von
1990, Ausscheiden 2010, Stichtag 2026: `abgelaufen`, nach dem Gesetz gesperrt bis 2040. Der Kopf von `NOeAG` sagt, `lage`
gebe „keine Auskunft für solches Archivgut“; das trifft nicht zu.
Fix: in `NOeAG.Archivgut`, `OOeAG.Archivgut`, `WrAG.Archivgut` ein Pflichtfeld `ausFunktion : Bool`, in `lage` direkt nach der
Fassungsprüfung `else if a.ausFunktion then .nichtGeregelt`; `beispielAkte` je um `ausFunktion := false` ergänzen, dazu je ein
Beispiel. K-LAG hat keine solche Vorschrift.

**P4 (Teil von K8). K-LAG § 10 Abs 3: vereinbarte oder letztwillige Zugangsregeln gehen § 12 vor.** Für nach § 5 Abs 2
übernommene Archivalien „gelten … die besonderen Zugangsregelungen“; § 12 gilt nur, wenn es keine gibt. `KLAG.lage` hat keine
Eingabe und liefert `laeuft` oder `abgelaufen`.
Fix: Feld `uebernahmeRegel : Bool`, in `lage` `else if a.uebernahmeRegel then .offen`.

**P5 (Teil von K8). Wien § 10 Abs 5: Nachlässe und Depotgut richten sich nach dem Übernahmevertrag.** Der Kopf sagt „für
Nachlässe und Depotgut ist `lage` nicht bestimmt“, die Funktion bestimmt das Ergebnis aber wie für jede Akte.
Fix: Feld `nachlassOderDepot : Bool`, nach der Prüfung von § 9 Abs 2 `else if a.nachlassOderDepot then .offen`.

**P6 (früher K4). Die lebende betroffene Person fehlt.** K-LAG § 12 Abs 3, NÖ und Oö. Abs 3, Wien Abs 2: ohne Einwilligung ist
bis zum Tod gesperrt. Zur Wahl steht nur `Tod.offen` („noch nicht geklärt“); nach der allgemeinen Frist kommt `offen`, richtig
ist gesperrt.
Fix in `Landesarchive/Schutzfrist.lean`: `Tod.lebt`, `Lage.gesperrtBisTod`, in `nachTod` `| .lebt => none`, dazu

```lean
def mitLebender (t : Tod) (rest : Lage) : Lage :=
  match t with
  | .lebt => .gesperrtBisTod
  | _ => rest
```

und in den vier `lage` jeden Aufruf von `personenLage` und `personenLageOhne` im Zweig „ohne Einwilligung“ damit umschließen
(in P2 nicht nötig: dort ist die Schutzwürdigkeit offen).

## Klasse 2

**P7. Kopf `NOeAG/Schutzfrist.lean`** sagt zu sonstigen personenbezogenen Daten „die Funktion gibt dafür `offen`“; Code, Befund
und letzter Satz desselben Absatzes geben die allgemeine Frist. Fix: Satz ersetzen durch „Sie fallen nach dem Modell unter
Absatz 1 (Lesart).“

**P8 (früher K11). Kopf `OOeAG/Schutzfrist.lean`** nennt „(Lesart: nein)“ dafür, dass die Vereinbarung Absatz 3 ändert; `lage`
gibt bei `vereinbarung` auch für besondere Daten `offen`. Fix: „(Lesart: nein)“ streichen, „die Funktion gibt `offen`“.

## Klasse 3

**P9. `Fragen/Landesarchive.lean`: „Dürfen Sie …?“ wird aus der Lage der Schutzfrist beantwortet.** „Nein“ übergeht den Zugang
im Einzelfall (K-LAG § 12 Abs 4 bis 6 und 9, NÖ § 13 Abs 4, Oö. § 6 Abs 1 Satz 2 und Abs 3, Wien § 10 Abs 3 und 6). „am 11.
Mai 2024 ist der Zugang nach dem Modell frei“ (`frage_lar_klag_person`) übergeht K-LAG § 13 Abs 2 und § 10 Abs 1.
Fix: „Nein, die Schutzfrist läuft (Zugang im Einzelfall nur auf Antrag nach …)“ bzw. „die Schutzfrist ist abgelaufen; § 13
Abs 2 kann den Zugang trotzdem ausschließen“. Die übrigen Ausschlussgründe nach Fristablauf (früher K8: K-LAG § 13 Abs 2, NÖ
§ 13 Abs 2 und 6, Oö. § 6 Abs 2 und 5, Wien § 9 Abs 3) ändern die Lage der Frist nicht: reine Grenze des Umfangs, in den
Köpfen genannt.

**P10 (früher K12). Genau eine betroffene Person je Archivgut** steht in keinem Kopf. Kein Fehler der Funktion bei einer
Person; bei mehreren kann die Wahl einer verstorbenen Person `abgelaufen` liefern. Fix, Satz unter „Nicht modelliert“ aller
vier Module: „Mehrere betroffene Personen: `lage` gilt für genau eine; für jede eigens aufrufen.“

## Klasse 4

* **K13:** keine falschen Ergebnisse. `plusJahre` klemmt den 29. 2. auf den 28. 2.; das gehört als Zählweise in den Kopf von
  `Landesarchive/Schutzfrist.lean`. Beispiele fehlen: am und nach dem 100/110-Jahres-Tag (`beispielBesonders` in `NOeAG`,
  `OOeAG`: 2040-06-01/-02 bzw. 2030-06-01/-02; `KLAG`, `WrAG` ebenso) und Beginn 2004-02-29.
* **Oö. Art. II Abs 2 LGBl. 60/2025:** Grenze des Umfangs. Betroffen sind am 1. 9. 2025 anhängige Verfahren; dort gäbe es die
  Vereinbarungsklausel nicht, das Modell ist mit `offen` nur unbestimmter. Der Kopf sagt „betrifft Übergaben vor 2025-09-01“;
  richtig: „am 2025-09-01 anhängige Übergaben, Anträge, Begehren und Verfahren“.
* `OOeAG`, „Nicht modelliert“: „§ 7 Abs 2 (Deposita)“ ist falsch; § 7 Abs 2 ist die Benutzung anstelle der Auskunft, Deposita
  stehen in § 14 Abs 2.
* `WrAG`: Wien § 10 Abs 2 kennt keine Aufwandsklausel; `Tod.nichtFeststellbar` nennt „unverhältnismäßigem Aufwand“ (K-LAG;
  NÖ und Oö. „großem Aufwand“). Im Wiener Kopf sagen, dass dort nur „nicht feststellbar“ zählt.
* `Landesarchive.personenLage`: Docstring „ohne Todesangabe `offen`“; bei laufender allgemeiner Frist kommt `laeuft`.
* `frage_lar_wr_wertung`: nach P1/P2 „Erst wenn die allgemeine Frist abgelaufen ist, bleibt die Antwort offen“ einschränken
  (außer bei Einwilligung oder wenn auch die Regel nach dem Tod abgelaufen ist).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| P1 | Behoben: Im Zweig `schutzwuerdig = .offen` wird die Einwilligung gelesen (Beispiel mit Beginn 1990). |
| P2 | Behoben: `abgelaufen`, wenn auch die Regel nach dem Tod abgelaufen ist (Beispiel Tod 2000). |
| P3 | Behoben: Feld `ausFunktion` in NÖ, Oö. und Wien, `lage` gibt `nichtGeregelt`; je ein Beispiel. |
| P4 | Behoben: K-LAG Feld `uebernahmeRegel` (§ 10 Abs 3), `lage` gibt `offen`. |
| P5 | Behoben: Wien Feld `nachlassOderDepot` (§ 10 Abs 5), `lage` gibt `offen`. |
| P6 | Behoben: `Tod.lebt`, `Lage.gesperrtBisTod`, `mitLebender`; Beispiele mit und ohne Einwilligung in allen vier Modulen. |
| P7 (= B1) | Behoben: Satz im Kopf von NÖ ersetzt, die Wiederholung darunter gestrichen. |
| P8 | Behoben: „(Lesart: nein)“ gestrichen, „die Funktion gibt `offen`“. |
| P9 | Behoben: Die Fragen antworten mit der Lage der Schutzfrist und nennen den Zugang im Einzelfall; bei Kärnten auch § 13 Abs 2. Die Ausschlussgründe nach Fristablauf bleiben nicht modelliert (Köpfe); die falsche Beschreibung von Wien § 9 Abs 3 ist berichtigt. |
| P10 | Behoben: Satz zu mehreren betroffenen Personen in den vier Modulen und im Baustein. |
| K13 | Zählweise (29. 2. wird 28. 2.) im Kopf des Bausteins; Beispiele zum 100/110-Jahres-Tag und zum 29. 2. (Beginn und Geburt). |
| Oö. Art. II Abs 2 | Kopf berichtigt: am 1. 9. 2025 anhängige Übergaben, Anträge, Begehren und Verfahren. Bleibt Grenze des Umfangs. |
| Oö. Deposita | Berichtigt: § 14 Abs 2; § 7 Abs 2 ist die Benutzung anstelle der Auskunft. |
| Wien, Aufwandsklausel | Im Wiener Kopf und am Konstruktor `nichtFeststellbar` je Gesetz genannt. |
| Docstring `personenLage` | Berichtigt: ohne Todesangabe `laeuft`, solange die allgemeine Frist läuft, sonst `offen`. |
| `frage_lar_wr_wertung` | Antwort eingeschränkt und mit Sätzen zu `offen` und Einwilligung belegt. |
| Bündel-Review C6 | „Am Todestag selbst“, mit Konjunkt `= .offen`. |
| Bündel-Review D1 | Einwilligung (Kärnten), nicht feststellbarer Tod (Wien), Lesart „späterer Tag“ und „am 1. Juni 1930 geboren“ (NÖ) im Text der Fragen. |
| Bündel-Review D4, D5 | Befunde mit „soweit keine Ausnahme“; `…_vor_fassung` und `an_…` als Entfaltungen gekennzeichnet. |
