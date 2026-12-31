# Zweites Review 31. 12. 2026: ARHG Auslieferung, EStA-DG, Fragen Rechtshilfe

Grundlage: lokale RIS-Gesamttexte (10002441, 20011552) und gespeicherte Rechtssätze und Entscheidungen der Justiz. Probeläufe zu Fund 1 bis 3 in Lean.
A = `ARHG/Auslieferung.lean`, E = `EStADG/Durchfuehrung.lean`, F = `Fragen/Rechtshilfe.lean`.

## Befunde

### Klasse 1 (falsches Ergebnis oder falsche Aussage)
1. A `hindernisse`/`abwesenheitHindernis` (§ 19a Abs 1): Die Bestimmung gilt nur für die „Auslieferung zur Vollstreckung“, das Modell prüft `zurVerfolgung` nicht.
   `{musterFall with inAbwesenheitFreiheitsentziehend := true}` (Verfolgung) gibt `unzulaessig`. F `frage_abwesenheit_ja` beruht darauf (Vollstreckungsfrage, gerechnet als Verfolgung).
   Fix: in `hindernisse` `!f.zurVerfolgung && f.inAbwesenheitFreiheitsentziehend` übergeben; in F `zurVerfolgung := false`, `vollstreckung := ⟨true, [24]⟩`; Satz: bei Verfolgung kein Hindernis.
2. A Kopf „Lesarten, § 20 Abs 3“: behauptet, das Modell behandle Art-3-widrige Strafen wie die Todesstrafe. Es gibt dafür weder Feld noch Regel; „Nicht modelliert“ sagt das Gegenteil.
   Fix: den Lesart-Punkt streichen (oder § 20 Abs 3 als Wertung `art3Strafe` führen, mit Ergebnis `offen`, wenn zugesichert; bei Vollstreckung Hindernis).
3. A Befund 4 („Ein Fall, in dem die Alternativen nicht feststellbar sind, ergibt daher `unzulaessig`“): Mit allen drei Alternativen `offen` gibt das Modell `offen`
   (auch `beispiel_abwesenheit_offen`). Fix: „sind alle drei verneint: `unzulaessig`; ist eine offen: `offen`“.

### Klasse 2 (fehlende Bedingung)
4. A § 16 Abs 3 Satz 2 fehlt ganz: Im Fall des Abs 2 Z 2 ist unzulässig, „wenn zu besorgen ist, daß die auszuliefernde Person … erheblich schlechter gestellt wäre“.
   `inlaendischeGerichtsbarkeit := ja, inlaendischeAusnahme := ja` gibt `keinHindernisHier`. Fix: `inlaendischeAusnahme` in Z 1 und Z 2 teilen, Feld `erheblichSchlechterGestellt : Wertung`,
   Hindernis `und gerichtsbarkeit (oder (nicht (oder z1 z2)) (oder rechtskraft (und z2 (und (nicht z1) schlechter))))`. Die erste Erledigung („Abs 1 bis 3 eingebaut“) trifft nicht zu.
5. A `inlaendischRechtskraft` (Docstring, Kopf-Zitat): „außer Verfolgung gesetzt“ ohne die Ausnahme „aus anderen als den im § 9 Abs. 3 angeführten Gründen“. Eine Einstellung nach § 9 Abs 3
   würde als `ja` eingegeben und ergäbe `unzulaessig`. Fix: Ausnahme in Docstring und Kopf; „Nicht modelliert“ zu § 9 nennt die Wirkung auf § 16 Abs 3.
6. A § 19a Abs 2 und F `frage_abwesenheit_ja`: Die Zusicherung wird gerade eingeholt, wenn Abs 1 nicht festgestellt werden kann; ein festes `unzulaessig` lässt Abs 2 leerlaufen.
   Fix: Feld `zusicherungNeudurchfuehrung : Wertung`; Hindernis bei verneinten Alternativen nur, wenn auch die Zusicherung verneint ist, sonst `offen` (Wirkung als Lesart). Frage und Antwort: „ohne Zusicherung“.
7. A `vorrangVertrag` / § 22: OGH 11 Os 139/98 (RS0111531): Dem Europäischen Auslieferungsübereinkommen ist ein dem § 22 entsprechendes Hindernis fremd; die Härteklausel ist dann nicht anzuwenden,
   obwohl der Vertrag dazu schweigt. Wer `false` setzt, weil „nichts anderes bestimmt“ scheint, erhält ein falsches `unzulaessig`. Fix: Docstring und Kopf; `vorrangVertrag` auch für abschließende Vertragskataloge; Rechtsprechungssatz dazu.
8. A `Vollstreckungsfall.restMonate` (§ 11 Abs 2): Jeder Rest wird vor dem Zusammenrechnen auf volle Monate gekürzt. Reste von 3½ und ½ Monat (zusammen 4) ergeben `[3, 0]`, also „nicht festgestellt“.
   Fix: ein Feld `restSummeVolleMonate : Nat` (erst summieren, dann volle Monate), oder Reste in Tagen.

### Klasse 3 (Formulierung, Rechtsprechung)
9. A „Rechtsprechung“: „das ist nicht geschehen“ und „Vorbereitungslaufs“ streichen; kein Rechtssatz steht im Modul. Gelesen: RS0087109 (Entscheidungen nach dem Urteil, auch Widerruf, fallen nicht unter § 19; in den
   Docstring von `verletzungArt3Art6`), RS0087092 (komplexe politische Delikte: Verbot erfasst auch den gemeinrechtlichen Teil; Docstring `politischeHandlung`), RS0118200 (bloße Möglichkeit von Übergriffen genügt nicht),
   RS0111531 (Fund 7), RW0000805 (OLG Wien: unerträglich harte Strafen und Art 3 MRK, auch im Vertragsverkehr; spricht für ein Feld zu § 20 Abs 3). Kein Widerspruch zu §§ 11, 14.
10. A § 11 Abs 3 und § 17a: richtig als nicht modelliert genannt; eine Zusatztat ergibt aber `unzulaessig`, ein § 17a-Fall `keinHindernisHier`. Besser je ein Feld mit Ergebnis `offen`.
11. A Befund 1 „in einem der beiden Rechtsordnungen“: `verfolgung_leichte_strafe_nein` beweist nur die österreichische Seite. Fix: zweiten Satz ergänzen; „in einer der beiden“.
12. A/E: „…“ um eigene Wörter („Mehr als einjährig“, „Jedenfalls“, „ja“, „überwiegen nicht“; im Gesetz „nicht überwiegen“): ‚…‘ verwenden.

### Klasse 4
13. A Kopf: Dokumentnummern für §§ 1, 2, 3, 16 (`NOR12031545`, `NOR12031546`, `NOR12031547`, `NOR12031560`) und 17a (`NOR40270729`) fehlen; deren Zitate sind so nicht prüfbar.
14. F `frage_abwesenheit_ja`: „In Österreich ist eine Person, die … verurteilt wurde“ ist unklar; etwa „Eine Person in Österreich wurde im Ausland in Abwesenheit verurteilt“.

## Geprüft ohne Befund
§ 11 Abs 1 (Grenze 12/13, Vorsatz), § 12 Abs 1, § 14 samt Ausnahme, § 15, § 17, § 18, § 19 Verknüpfung, § 20 Abs 1 und 2, § 21, § 22 Verknüpfung; E §§ 6, 15 Abs 2 Satz 3, 16, 27; Fragen zu Staatsbürgern, Kosten, Zustimmung.
Nochmals gelesen: § 13 und § 24 (ohne Wirkung, richtig), § 9 (Abs 3 wirkt über § 16 Abs 3, Fund 5).

## Offen aus dem ersten Review
Fund 3 (Kopftext, hier 2), 9 (hier 4 und 5) und 13 (hier 3 und 6) sind nicht vollständig erledigt.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | § 19a nur noch bei Vollstreckung; Frage neu gefasst; `beispiel_abwesenheit_verfolgung` |
| 2 | Lesart-Punkt zu § 20 Abs 3 gestrichen; bleibt unter „Nicht modelliert“ |
| 3 | Befund 4 ersetzt |
| 4 | Felder für Z 1, Z 2 und die Schlechterstellung; `beispiel_schlechterstellung` |
| 5 | Ausnahme des § 9 Abs 3 in Docstring, Kopf und „Nicht modelliert“ |
| 6 | Feld `zusicherungNeudurchfuehrung`; ohne Verneinung `offen` (Lesart) |
| 7 | Docstring, Rechtsprechung, `rechtsprechung_haertefall_uebereinkommen` |
| 8 | ein Feld `restSummeVolleMonate` |
| 9 | Abschnitt „Rechtsprechung“ neu, mit den gelesenen Rechtssätzen |
| 10 | § 11 Abs 3 und § 17a als Ermessen mit Ergebnis `offen` |
| 11 | zweiter Satz zur Seite des ersuchenden Staates |
| 12 | eigene Wörter in einfachen Anführungszeichen |
| 13 | Dokumentnummern ergänzt |
| 14 | Frage neu formuliert |

## Nachtrag: Rechtsprechung zu §§ 12 und 14 bis 22 ARHG

Nach den oben genannten Funden wurden die gespeicherten Ergebnisse der Abfragen beim VfGH, VwGH, BVwG und (zu § 12) bei den
ordentlichen Gerichten gelesen. Beim VfGH war nur die Suche auf Ebene des Gesetzes brauchbar (13 Entscheidungen, 10 im Volltext
gelesen, die drei ältesten nicht).

| Befund | Was geschah |
| --- | --- |
| Gegenüber Mitgliedstaaten der Europäischen Union gilt für die Auslieferung das Recht des Europäischen Haftbefehls (vgl. VfGH 15.6.2016, G 25/2016); das Modell beantwortete solche Ersuchen nach dem ARHG | Eingabe `ersuchenEUMitgliedstaat`: dann `nichtGeregelt`, Satz `beispiel_eu_haftbefehl`, Kopf ergänzt |
| §§ 2 und 3 binden den Bundesminister für Justiz und sind nicht Teil der Prüfung | im Kopf vermerkt |
| RS0118200, RS0087109 und RS0111531 | am gespeicherten Text bestätigt |
| RS0087092 | nur der gekürzte Leitsatz gespeichert, nicht weiter geprüft |
| Sonstiger Widerspruch zwischen Modell und gelesener Rechtsprechung | keiner gefunden |

