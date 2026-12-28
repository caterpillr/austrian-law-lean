# Review Salzburger Leichen- und Bestattungsgesetz 1986: Totenbeschau, Überführung, Friedhöfe (unabhängige Durchsicht)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: `AustrianLawLean/SbgLBG/{Totenbeschau,Ueberfuehrung,Anlagen}.lean`, `AustrianLawLean/Fragen/BestattungSalzburgRest.lean` und die
Änderungen der Abschnitte „Nicht modelliert“ in `Bestimmung.lean`, `Fristen.lean`, `Grab.lean`. Stand 28. Dezember 2026. Zuerst wurden die
Fragen und Grenztage nur aus dem Normtext beantwortet, dann die Modelle gelesen. Die vier neuen Module bauen; der Zitatabgleich der drei
Fachmodule ist fehlerfrei. Stichprobe Rechtsprechung: VwGH-Rechtssätze und LVwG-Entscheidungstexte zum Gesetz je 0 Treffer.

**Ergebnis:** 1 Fund der Klasse 1, 4 Funde Klasse 2, 5 Funde Klasse 3, 4 Funde Klasse 4. Die Geltungstage der Funktionen sind gegen §§ 48
und 49 nirgends zu früh angesetzt, die Faktoren des § 11 (3,5-fach ab 1. Juni 2018, 2-fach ab 1. April 2023), der Gebührendeckel des
§ 36 Abs 2 und die Grenztage zu § 25 Abs 3a stimmen.

## Klasse 1: falsches Ergebnis

**1.1 Monatsfrist zum behandelnden Arzt am Monatsende.** `Totenbeschau.lean`, `behandelnderArzt`.
§ 4 Abs 1: „den Arzt, der den Verstorbenen innerhalb eines Monats vor Eintritt des Todes behandelt hat“.
Die Funktion zählt vom Behandlungstag vorwärts, die Lesart im Kopf vom Todestag zurück („ab dem Tag einen Kalendermonat vor dem Todestag
einschließlich“). Mit der Klemmregel fallen beide auseinander: `behandelnderArzt ⟨2026,3,31⟩ ⟨2026,2,28⟩ ⟨2026,3,31⟩ = some false` und
`behandelnderArzt ⟨2026,5,31⟩ ⟨2026,4,30⟩ ⟨2026,5,31⟩ = some false` (mit Lean ausgewertet). Nach der eigenen Lesart ist beides `true`.
Vorschlag: den Tag einen Monat vor dem Todestag (mit Klemmung) bilden und `Datum.le` davon zum Behandlungstag prüfen; die beiden
Grenzfälle als Beispiele ergänzen.

## Klasse 2: Bedingung fehlt oder Aussage irreführend

**2.1 Transport trotz plötzlichen Todes.** `Totenbeschau.lean`, `transportVorBeschau`; Frage `frage_transport_vor_beschau`.
§ 5 Abs 2: „Bei plötzlichen Todesfällen, im Fall eines gewaltsam herbeigeführten Todes oder bei Verdacht fremden Verschuldens ist der
Verstorbene in unveränderter Lage zu belassen, sofern nicht die Vornahme von Wiederbelebungsversuchen notwendig oder die Veränderung der
Lage des Verstorbenen aus sonstigen wichtigen Gründen … geboten erscheint.“
`transportVorBeschau` hat dafür keine Eingabe und gibt mit vollständiger Bestätigung `some true`, auch bei einem plötzlichen natürlichen
Tod zu Hause. Die Frage antwortet ohne Vorbehalt „Mit vollständiger Bestätigung geht es“. Vorschlag: das Ergebnis von `lageBelassen` (oder
eine Eingabe „Fall des Abs 2“ samt wichtigem Grund) in `transportVorBeschau` einbeziehen; in der Antwort den Fall des plötzlichen Todes
nennen. Ob Abs 2 den Transport nach Abs 1 sperrt, ist notfalls als Lesart mit `offen` zu führen. Dazu heißt die Eingabe in `lageBelassen`
nur `verdaechtig`, obwohl sie auch den plötzlichen und den gewaltsamen Tod meint.

**2.2 Aufhebungsbegehren bei nur halb vollzogener Enteignung.** `Anlagen.lean`, `aufhebungsbegehren`.
§ 27 lit e: „Solange und insoweit die Enteigung nicht vollzogen und die Entschädigung nicht ausbezahlt oder gerichtlich hinterlegt ist …“
Die eine Eingabe `vollzogenUndGezahlt` ist auch dann `false`, wenn nur eines der beiden geschehen ist (bezahlt, aber nicht vollzogen, oder
umgekehrt); das Modell nennt dann die Rechtsperson oder den Enteigneten als berechtigt. Nach dem Wortlaut („nicht vollzogen und … nicht
ausbezahlt“) spricht viel dafür, dass beides fehlen muss; jedenfalls entscheidet der Text den gemischten Fall nicht zugunsten eines
Begehrens. Vorschlag: zwei Eingaben (`vollzogen`, `gezahltOderHinterlegt`), im gemischten Fall `offen`.

**2.3 Öffentliche Krankenanstalt als „niemand vorhanden“.** `Totenbeschau.lean`, `anzeigepflichtig`.
Der Docstring sagt: „`none` im Ergebnis innen heißt: keine der Gruppen ist vorhanden, darüber sagt der Text nichts.“ Dasselbe `some none`
kommt aber für jeden Todesfall in einer öffentlichen Krankenanstalt (§ 3 Abs 1: „Jeder außerhalb einer öffentlichen Krankenanstalt
eingetretene Todesfall ist unverzüglich … anzuzeigen“), auch wenn alle Gruppen vorhanden sind (so im Satz `anzeige_faelle`). Vorschlag:
eigener Ausgang für „§ 3 Abs 1 gilt nicht“, oder den Docstring um diesen Fall ergänzen.

**2.4 Dritte Ausfertigung ohne Anzeige.** `Totenbeschau.lean`, `befundEmpfaenger`.
§ 9 Abs 1 Z 3: „bei Leichenöffnungen für den Totenbeschauer, der die Anzeige nach § 7 Abs 1 erstattet hat.“
Jede Obduktion ergibt `.anzeigenderTotenbeschauer`, auch eine private nach § 13 oder der Fall, dass der Totenbeschauer selbst Amtsarzt ist
und nach § 7 Abs 1 nicht anzeigt (`Schritt.selbstAmtsarzt`). Vorschlag: Eingabe `anzeigeErstattet`.

## Klasse 3

**3.1 Entkleidete Beschau als „ohne Wirkung“.** § 6 Abs 2: „Die Totenbeschau hat am entkleideten Verstorbenen zu erfolgen. Hievon kann nur
dann abgesehen werden, wenn keinerlei Zweifel am Eintritt des Todes und an der Todesursache bestehen.“ Das ist eine Pflicht mit einer
notwendigen Bedingung für die Ausnahme und wäre wie § 8 modellierbar; `Totenbeschau.lean` führt sie nur unter Verfahren. Vorschlag:
kleine Funktion (Zweifel: `nein`, keine Zweifel: `offen`, „kann“) oder die Begründung schärfen. Die Stichproben § 12 (Aufsicht), § 14
(Grundsatz) und § 47 (Wirkungsbereich) sind nachvollziehbar.

**3.2 Sätze mit Rechtsfolge weder modelliert noch genannt.** `Anlagen.lean`, „Nicht modelliert“: § 26 Abs 1 (Voraussetzung der
behördlichen Schließung oder Auflassung: „Wenn es sanitätspolizeiliche Rücksichten … erfordern, kann die zuständige Behörde …“) und § 28
Abs 2 („ab der Schließung dürfen Benutzungsrechte nicht mehr verliehen werden“) fehlen in Modell und Liste, obwohl der Kopf §§ 24 bis 28
beansprucht. Ebenso bei § 13 Abs 1 die Verständigung des Amtsarztes. Vorschlag: modellieren oder mit Grund aufnehmen.

**3.3 Identitäten als Modell und Schlüsselsatz.** `Ueberfuehrung.lean`, `versagungZulaessig`, `aufbahrungAusserhalb`, `darfUeberfuehren`
geben ihre Eingabe zurück; `zustimmung_nur_bei_bedenken` entfaltet nur diese Definitionen, steht aber in der Modultabelle.
`aufbahrungAusserhalb` sagt bei Zustimmung `true`, ohne die durchgeführte Totenbeschau zu verlangen (§ 18 Satz 1: „Nach durchgeführter
Totenbeschau …“; § 5 Abs 1: bis dahin am Sterbe- oder Fundort). Vorschlag: Eingabe für die Totenbeschau, im Docstring die Sätze als
ausgewiesen kennzeichnen, in der Modultabelle einen anderen Satz nennen.

**3.4 § 23 Abs 3: Geltungstag und zweite Lesart.** `Ueberfuehrung.lean`. Der Kopf sagt „§§ 18 und 23 seit 1. Oktober 1986“,
`bewilligungNachEnterdigung` beginnt aber wie § 22 am 1. Jänner 2004; der Grund (Zusammenspiel mit § 22) sollte dort stehen. Das `offen`
außerhalb des Nahbereichs ist vertretbar; die Lesarten sollten aber den Größenschluss nennen („auch in jenen Fällen erforderlich“: wenn
schon im Nahbereich, dann erst recht darüber hinaus).

**3.5 Entscheidungsfrist setzt den vollständigen Antrag voraus.** `Anlagen.lean`, `fristTag`, `fiktion`; Frage `frage_fiktion`. Ob die
Frist des § 25 Abs 3a schon mit einem unvollständigen Antrag läuft, sagt der Text nicht. Die Annahme (Antrag vollständig, `eingang` ist der
Fristbeginn) steht nirgends. Vorschlag: unter „Lesarten“ und in der Frage nennen.

## Klasse 4

**4.1** `urneAufGeschlossenem` beginnt am 1. September 2009 (`inKraft21`), auch der Kopf sagt „§ 21 … ab 1. September 2009“. Nach § 48
Abs 2 und 7 wurde 2009 nur § 21 Abs 1 geändert; Abs 4 gilt seit 1. Jänner 1994. Die Funktion schweigt für 1994 bis 2009 unnötig.

**4.2** `Totenbeschau.lean`, „Nicht modelliert“: „Die Höhe der Gebührensätze … für gerichtliche Obduktionen (Eingaben)“. Für § 11 lit b
gibt es keine Funktion und keine Eingabe.

**4.3** `Ueberfuehrung.lean`, „Nicht modelliert“, verweist für die Bewilligung der Leichenhalle auf `SbgLBG.Anlagen`. Dort gibt es keine
Halle; `behoerde` folgt § 25 Abs 2, für die Halle nennt § 17 Abs 4 aber stets die Bezirksverwaltungsbehörde (§ 25 Abs 2 ist nicht
verwiesen).

**4.4** `Grab.lean`, „Nicht modelliert“: „§§ 45a, 47 bis 49 sind nicht modelliert“, obwohl § 49 Abs 1, 6 und 9 in `Anlagen.lean` und
`Totenbeschau.lean` verwendet werden.

## Erledigung

| Befund | Erledigt durch |
|---|---|
| 1.1 | `behandelnderArzt` rechnet mit `monatVorher` vom Todestag zurück; Beispiele zum Monatsletzten und Jahreswechsel; Lesart im Kopf angepasst. |
| 2.1 | `transportVorBeschau` nimmt § 5 Abs 2 auf (plötzlicher, gewaltsamer, verdächtiger Tod; wichtiger Grund als Wertung); Frage angepasst. |
| 2.2 | `aufhebungsbegehren` mit zwei Eingaben (vollzogen, gezahlt); gemischter Fall `offen`. |
| 2.3 | Eigener Ergebnistyp `Anzeigepflicht` mit `niemandGenannt` und `nichtNachAbs1`. |
| 2.4 | `befundEmpfaenger` mit Eingabe `anzeigeErstattet`. |
| 3.1 | `entkleidenEntbehrlich` (§ 6 Abs 2). |
| 3.2 | `schliessungZulaessig`, `verleihungZulaessig`, `bestattungZulaessig` (mit Eingabe statt Konstante); § 13 Abs 1 Sätze 2 bis 4 unter „Nicht modelliert“. |
| 3.3 | § 18 verlangt die durchgeführte Totenbeschau; `versagungZulaessig` und `darfUeberfuehren` behandeln „nur“ als notwendige Bedingung; neuer Satz `aufbahrung_erst_nach_beschau`, Modultabelle angepasst. |
| 3.4 | Grund für den Beginn 2004 und zweite Lesart im Kopf. |
| 3.5 | Annahme des vollständigen Antrags in Lesarten und Frage. |
| 4.1 | `urneAufGeschlossenem` ab 1. Jänner 1994. |
| 4.2 bis 4.4 | Köpfe berichtigt. |
