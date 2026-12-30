# Review vor dem PR: Tiroler Bergsportführergesetz, Fortbildung, Befugnisumfang, Ausflugsverkehr, Strafen (30. 12. 2026)

Keine Rechtsauskunft. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus Gesetzestext und
Funktionssignaturen, dann die Modelle, der Diff, die früheren Fassungen und die Rechtssätze. Geprüft durch Lesen; Gate und Build nicht
ausgeführt, RIS nicht abgerufen.

## Ergebnis

Ein Fund der Klasse 1, drei der Klasse 2, sechs der Klasse 3. Die Grenztage und Beträge stimmen mit den eigenen Antworten überein:
Alter 65 am Geburtstag (nur Berg- und Schiführer und Sportkletterlehrer), vier Jahre am Jahrestag noch erfüllt, drei Jahre Anwärter
und Disziplinar, Fassungsgrenzen 3. 7. 2021 (bzw. 30. 7. 2020 für § 25), 3 000 Euro und 1 000 Euro, Entzug ab dem dritten Versäumnis.
§ 35 Abs 6 und 9 lauten vor und ab 3. 1. 2026 gleich, das Modell braucht dort keine Grenze. In `Befugnis.lean` ist keine Definition
geändert, nur der Kopf.

## Funde

### Klasse 1

1. **`TirBSFG/Strafen.lean`, `tatbestandA`: § 25a Abs 5 fehlt.** „Einer Befugnis als Sportkletterlehrer bedarf es nicht“ für das Führen
   und Begleiten auf künstlichen Boulderwänden und auf künstlichen Kletterwänden mit Sicherungsautomaten. `tatbestandA` liest nur
   `Befugnis.ausuebung`, und dort gibt es keine Eingabe für diesen Fall. Für eine Person ohne Befugnis, die gegen Entgelt an einer
   künstlichen Boulderwand führt, ist `ausuebung .gilt false ⟨false, false, false, false, .nein⟩ = .ausgeschlossen`, also
   `tatbestandA … true false = .erfuellt` (Verwaltungsübertretung mit bis zu 3 000 Euro). Richtig: nicht erfüllt. Das widerspricht
   `befugnisNachAbs5Noetig` und `frage_sicherungsautomat`.
   **Behebung:** `tatbestandA` bekommt eine Pflichteingabe `befugnisNoetig : Bool` (aus `befugnisNachAbs5Noetig`; `false` ergibt
   `nichtErfuellt`), dazu ein Satz für die Boulderwand (Führen: nicht erfüllt; Unterweisen: erfüllt). Im Kopf von `Befugnis.lean`
   vermerken, dass `ausuebung` die Ausnahme nicht kennt.

### Klasse 2

2. **`TirBSFG/Befugnisse.lean`, `sportkletterAnwaerter` und `sportkletterlehrerAb65`: Tätigkeit nicht geprüft.** § 25d Abs 1 erlaubt nur
   „Tätigkeiten nach § 25a Abs. 1 erster Satz“. Keine der beiden Funktionen hat dafür eine Eingabe, und der Kopf führt es nicht unter
   „Nicht modelliert“. Ein beaufsichtigter Anwärter auf einer nicht vollständig gebohrten Route, oder ein 66-jähriger Lehrer ohne
   Fortbildung in einem Gebiet, das nur nach Satz 2 offensteht, bekommt `nichtAusgeschlossen`.
   **Behebung:** Pflichteingabe `inSatz1 : Bool` (etwa `sportklettern s o kurzerWeg false false = .erfasst`); bei `false`
   `ausgeschlossen`.
3. **Ebenda, `bergfuehrerAnwaerter` und `bergfuehrerAb65`: Bezug auf § 3 Abs 1 und 2 fehlt.** § 14 Abs 3 und § 13 Abs 4 Satz 2 handeln
   nur von „Tätigkeiten im Sinne des § 3 Abs. 1 und 2“. Ohne Eingabe liefert etwa eine Schluchtentour unter Aufsicht
   `nichtAusgeschlossen`. Das `PRUEFBLATT` führt § 3 als ohne Wirkung; hier hat er eine.
   **Behebung:** Pflichteingabe `inParagraph3 : Bool` (bei `false` `ausgeschlossen`), oder mindestens in beiden Doc-Kommentaren und im
   Kopf als Voraussetzung nennen („gilt nur für Tätigkeiten nach § 3 Abs 1 und 2“).
4. **`site/beitraege/befunde/APneu.md`, Tiroler Zeile.** „sind ab 65 nicht mehr fortbildungspflichtig“ ohne die Folge: Wer dann nicht
   mehr teilnimmt, ist nur noch eingeschränkt befugt (§ 13 Abs 4 Satz 2, § 25j Abs 4 Satz 2). So liest man eine Befreiung ohne Preis.
   **Behebung:** Satz ergänzen: „Wer dann nicht mehr teilnimmt, darf Teile seiner Tätigkeit nur noch unter Aufsicht ausüben.“

### Klasse 3

5. **Modultabellen von `Fortbildung.lean`, `Befugnisse.lean`, `Strafen.lean`.** `entzug_bergwanderfuehrer_nie` und
   `bergfuehrer_darf_bergwandern` sind `rfl` (der zweite ist nur `true || w = true`), `tirbsfg_anbieten_gleich_ausueben` entfaltet nur
   `ausgeuebt || angeboten`. Sie stehen als Schlüsselsätze da und sind nicht als ausgewiesen gekennzeichnet (AGENTS.md 3.2).
   **Behebung:** Im Doc-Kommentar ausweisen und in der Tabelle durch `entzug_ab_dem_dritten`, `ab65_grenze`,
   `disziplin_grenzen` ersetzen; danach `tools/module_erzeugen.py`.
6. **`Strafen.lean`, `disziplinarZulaessig`.** Laut Annahme 3 gilt die Funktion auch für das Vollstrecken, verlangt aber immer
   `mitglied` und `verstoss`; § 35 Abs 9 knüpft das Vollstrecken nur an die Frist (ein inzwischen ausgetretenes Mitglied gäbe
   `some false`). **Behebung:** Doc-Kommentar auf das Verhängen beschränken und für das Vollstrecken auf `nichtVerjaehrt` verweisen.
7. **`Befugnis.lean`, Kopf „Nicht modelliert“.** §§ 38 und 39 stehen einmal als „mit den Fassungsgrenzen berücksichtigt“ und gleich
   darauf als „nicht modelliert“; § 22 steht in „18 bis 24“, wird aber in `Fortbildung` verwendet. **Behebung:** 38, 39 aus der zweiten
   Liste streichen, „18 bis 21, 23, 24“ schreiben.
8. **`Befugnisse.lean`, `natur_fels_bedingungen`.** Der Docstring sagt „beides ist nötig“, geprüft ist nur `vomWandfuss = false`.
   **Behebung:** Beispiel `.naturFels false true` ergibt `nichtErfasst` ergänzen.
9. **Ebenda, „Nicht modelliert“.** § 15 Abs 1 letzter Satz (Unterweisen durch Bergwanderführer) fehlt; `bergwandern` prüft nur Führen
   und Begleiten. **Behebung:** dort nennen.
10. **Übersichtsseiten (AGENTS.md 3c).** Die neuen Altersgrenzen (65; 18 für Sportkletterlehreranwärter) und Höchststrafen stehen weder
    unter `site/beitraege/` noch in `site/`. **Behebung:** Zeilen mit Test ergänzen oder im PR sagen, warum nicht.

## Geprüft ohne Fund

* §§ 13, 25, 25j (Vierjahrespflicht, Verhinderung, Altersbefreiung, ersetzende Veranstaltungen), § 9 Abs 2 lit b mit §§ 17, 22, 25c.
* § 15 Abs 1 (Sommer, Winter, Gletscher unter den genannten Lesarten), § 25a Abs 1 und 5, § 14 Abs 2, § 2a Abs 1 und 3.
* Rechtssätze Ra 2016/10/0061 L02 bis L04: Zitate stimmen mit den gespeicherten Texten. L01 wird nicht verwendet.
* Übergang: § 38 Abs 1 bis 4 berührt die neuen Funktionen nicht; Abs 3 ist als nicht modelliert genannt.
* `PRUEFBLATT`, „keine Wirkung“, Stichprobe §§ 3, 8, 25k: §§ 8 und 25k tragen (Pflichten ohne Einfluss auf Umfang und lit a),
  § 3 nicht ganz (Fund 3).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `tatbestandA` hat die Pflichteingabe `befugnisNoetig` (§ 25a Abs 5); Satz `ohne_befugnispflicht`. |
| 2, 3 | Anwärter und Sportkletterlehrer ab 65: Eingabe `inSatz1`; für Berg- und Schiführer steht die Voraussetzung (§ 3) im Docstring. |
| 4 bis 9 | Befundzeile, ausgewiesene Sätze, Modultabellen, Docstrings, „Nicht modelliert“ und ein Beispiel ergänzt. |
| 10 | Eine Zeile auf der Seite Altersgrenzen. |

## Nachprüfung der Korrekturen

Ein weiterer unabhängiger Durchgang über die Korrekturen fand nur Lücken in Voraussetzungen, Docstrings und Übersichtstexten (ein Fall in Tirol: die Sportkletter-Funktionen setzen nun ausdrücklich eine befugnispflichtige Tätigkeit voraus). Sie sind nachgezogen.
