# Maintainer-Commit zu PR #1258: Grundverkehr Salzburg, Steiermark, Vorarlberg (22. 12. 2026)

Grundlage: `reviews/2026-12-22-grundverkehr-drei-review.md` (13 Befunde). Jeder Befund wurde am Normtext und, wo möglich, an
der Rechtsprechung nachgeprüft. Alle 13 tragen.

## Erledigung

1. **StGVG 3 000 m²:** Zwei Flächen (`flaecheM2`, `weiterePachtFlaecheM2`); die Zusammenrechnung des § 5 Abs 2 zählt nur für
   § 5 Abs 1 Z 4, Z 7 misst das Rechtsgeschäft. Die Aussage ‚kann nie greifen‘ ist aus Modulkopf, Modultabelle und
   `site/befunde.md` entfernt; `beispiel_teilpacht` ist das Gegenbeispiel. Ra 2024/11/0100 im Volltext gelesen. Ob Z 7 bei
   Teilverträgen freistellt, steht als Lesart im Kopf.
2. **VGVG § 6 Abs 1 lit a:** 2005/02/0211 und 2006/02/0060 gelesen, sie tragen (Widerspruchslösung). `litA` rechnet nur noch
   diese Fassung, `beispiel_litA_abhaengig` ist `ja`, `litA_ohne_ausnahme` statt `litA_ohne_ausnahme_einig`, neu
   `litA_widerspruchsloesung`.
3. **StGVG Antragsfrist:** Keine Entscheidung zur Anwendung des § 33 AVG auf § 7 Abs 1 gefunden; der VwGH wendet § 33 Abs 3
   auf materiellrechtliche Fristen nicht an. Verschiebung und Postlauf werden jetzt gleich als Lesart gerechnet (neue Eingabe
   `postlaufTage`). Folgen der Verspätung (§ 54 Abs 1 Z 1, § 29 Abs 2) sind genannt, nicht modelliert.
4. **VGVG lit c:** Neue Pflichteingabe `bodenpolitikBinnen7Jahren`; der Warnsatz entfällt.
5. **VGVG § 15a:** `Grundstueck8` und `Bauland` ohne Voreinstellungen; § 15a Abs 4 (Richtigkeit, fünf ha) und Abs 5 gerechnet.
6. **Rechtsprechung:** Neu abgefragt mit den RIS-Kurztiteln, Ergebnis in den Modulköpfen und in
   `stand/judikatur-allgemein.json`. OGH ohne Treffer nach Normkurztitel; die Volltexttreffer sind nur als Liste gesehen, ein
   Teil der VwGH- und LVwG-Treffer ebenfalls.
7. **Unionsrecht:** Ospelt (C-452/01) im Volltext gelesen; Vorbehalt in allen drei Köpfen und in der Antwort von
   `frage_vbg_nachbar`.
8. **StGVG § 8a Abs 3:** Pflichteingaben `interessentNachgewiesen` und `vereinfachtesVerfahren9`, `versagung8a`,
   `interessent_versagt`; Ausnahme im Pachtfall (Abs 1a) und im Verfahren nach § 9.
9. **Unbefristete Pacht:** Wortlaut der früheren Z 4 (`LST40018866`) im Kopf; Ergebnis bleibt offen.
10. **Stichtage:** Salzburg ab 1. 9. 2025, Steiermark ab 27. 7. 2023, Vorarlberg ab 1. 7. 2022, in Köpfen und Fragen. Eine
    Regime-Eingabe wurde nicht gebaut: sie wäre nicht klein, weil die früheren Fassungen andere Merkmale und Ergebnisarten
    brauchten.
11. **Pachtgrenze:** Annahme ‚keine weiteren zusammenhängenden Pachtverträge‘ in beiden Steiermark-Pachtfragen.
12. **Namen:** `sbg_alle_gruende_vollstaendig`, `vbg_ausschluss_gdw`, `vbg_fuenf_jahre_grenze`, `frage_sbg_bestand_flaeche`.
13. **`einer`:** ersetzt durch `oderListe` und `oderListe_eq_ja` aus der Pflichtschablone.

Zusätzlich: Gesetzesseiten für S.GVG 2023, GVG Stmk 1993 und Vbg GVG; `THEMA_GESETZ` ergänzt; Stand-Einträge für StGVG § 8a,
VGVG § 15a und die frühere Fassung des StGVG § 5.

## Geänderte Signaturen

* `StmkGVG.Genehmigung.Geschaeft`: neues Feld `weiterePachtFlaecheM2`.
* `StmkGVG.Genehmigung.Pruefung`: neue Felder `interessentNachgewiesen`, `vereinfachtesVerfahren9`.
* `StmkGVG.Genehmigung.antragsfrist`: `(vertrag aufgabe : Datum) (postlaufTage : Nat)`.
* `VGVG.Genehmigung.Pruefung`: neues Feld `bodenpolitikBinnen7Jahren`.
* `VGVG.Genehmigung.auslaender8`: `(gleichgestellt staatsvertrag) (grundstueck : Grundstueck8) (bauland : Bauland)
  (vor6 staatspolitischUnbeeintraechtigt interesseAmErwerb)`.
* `SbgGVG.Genehmigung`: `einer` entfällt.

## Geänderte veröffentlichte Antworten

* `frage_stmk_antrag`: Antwort bleibt Ja, jetzt ausdrücklich für die persönliche Einbringung; bei Postaufgabe kann sie offen
  sein.
* `frage_stmk_pacht`, `frage_stmk_pacht_grenze`: Ergebnis unverändert, Annahmen ergänzt (Vertragsdatum, keine weiteren
  Pachtverträge).
* Salzburger und Vorarlberger Fragen: Ergebnis unverändert, Stichtagsannahme ergänzt; `frage_vbg_nachbar` mit
  Unionsrechtshinweis; `frage_sbg_flaeche` heißt `frage_sbg_bestand_flaeche`.
* Modellergebnis außerhalb der Fragen: VGVG lit a ohne Interesse am Bauernstand, aber mit Widerspruchslösung: `ja` statt `offen`.
  StGVG mit nachgewiesenem Interessenten: `nein` statt `none`.

## Mutation (`tools/mutiere.py`, `-j 1`, Sätze der Module und der Fragen)

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| SbgGVG | 50 | 50 | 0 |
| StmkGVG | 95 | 94 | 1 |
| VGVG | 101 | 88 | 13 |

Zwei Überlebende waren echte Lücken und sind durch Sätze gebunden (`beispiel_pachtfall_drittel`: vertauschte Argumente von
`wesentlich` in `pachtfall`; `beispiel_lit_l_auslaender`: § 9 Abs 1 lit l nur beim Eigentum in `auslaenderPflicht`);
Nachlauf der beiden Definitionen ohne Überlebende. Die übrigen 12 Überlebenden in `VGVG` ändern nur Eingabedaten der
Beispiele (`keineAusnahme`, `pfandBank`, `beteiligung4`, `wohnungMiete`, `baulandMuster`) in Feldern, die für das jeweilige
Ergebnis keine Rolle spielen.

## Prüfungen

Gebaut mit `--wfail` (die drei Module und die Fragen). `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py`,
`stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `richtlinien_gate.py`, `test_richtlinien.py`, `test_ris.py`,
`test_gesetze.py` (ohne HINWEIS zu den drei Gesetzen). Kein Gate, kein Vollbau.

## Gate

Volles Gate am 22. 12. 2026 auf d2bf894b (main bis 2816b80f): alle 18 Prüfungen grün, samt Negativkontrollen.
