# Review-Commit: Allaussagen KlGG, BPGG, K-SHG 2021 § 12 (PR #1244)

## Kurzfassung

Die neuen Sätze bauten mit `--wfail`; die Funde betrafen zwei Ergebnisse der Ausgangsmodule, die neue Sätze und Fragen
festschrieben (§ 43 Abs 2 und § 19 BPGG), dazu Text. Jeden Befund am Normtext nachgeprüft (§§ 19, 38, 43, 14a, 18a BPGG;
§ 13 K-SHG 2021 vom RIS geholt). Alle tragen. Drei veröffentlichte Ergebnisse geändert, siehe `CORRECTIONS.md`.

## Befunde und Erledigung

1. **Überleitung bei später Rechtskraft (mit 4d):** `ueberleitung` hat die Eingabe `anhaengigAm1Juli`. Anhängig am 1. Juli
   1993, Rechtskraft danach, Personenkreis bejaht: Stufe 2 ab 1. Juli 1993 (Lesart ‚sinngemäß‘); Rechtskraft am 1. Juli oder
   Anhängigkeit unbekannt: offen (bei verneintem Personenkreis nicht erfasst); nicht anhängig: nicht erfasst. Sätze, Frage und
   Befund angepasst; ‚Feststehendes schlägt Offenes‘ steht nur noch beim Landesrecht. § 38 Abs 2 sinngemäß bleibt nicht modelliert.
2. **§ 19 (mit 4c):** Antrag nur eines bloß Beteiligten bei vorliegendem Überwiegen: Nachlass. Der Antrag der Person nach Z 2
   neben einer Person nach Z 1 ohne Antrag bleibt offen, ebenso der Antrag einer als pflegend bezeichneten natürlichen Person, wenn
   das Überwiegen nach den Eingaben nicht geklärt ist. Allsätze, Beispiele und Frage angepasst.
3. **Satzname doppelt:** `nach_anrechnung_null_gdw_bpgg`.
4. **Modultabellen:** Entfaltungen durch Sätze mit Gehalt ersetzt (`bpgg_verfahren_nicht_vor_stichtag`,
   `antrag_bis_ende_rechtzeitig`, `rechtzeitig_binnen_28_tagen`, `pro_kopf_ab_zwei_streng`).
5. **§ 14a:** `uebergang14a_laesst_dem_bezieher` samt Halbsatz in der Antwort gestrichen, Klammer gerichtet.
6. **§ 18a:** Befund wie vorgeschlagen, Satz ‚Ohne Abzug …‘ aus der Frage gestrichen.
7. **Ablöse:** Die Frage nennt den Generalpächter und den Abschluss des Unterpachtvertrags.
8. **4a, 4b:** Ergebnisse unverändert, die Lesarten stehen in den Docstrings (`vorausschauRechtzeitig`,
   `rueckstandUeberFrist`, `verhaltenVerfristet`).
9. **§ 13 K-SHG 2021** (`LKT40018062`, neu in `stand/`): Die Deckelung (175 v. H., Geldleistungen der Volljährigen) trifft die
   Antworten zu drei Erwachsenen. `frage_ktn_haushalt` rechnet sie (1 960 statt 2 060 Euro), die beiden Fragen in
   `Fragen/SozialhilfeKaernten` nennen sie mit Ergebnis. Die Deckelung ist weiterhin keine Definition des Modells.

## Prüfungen

Geänderte Module samt Aufrufern mit `--wfail` gebaut; `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py
--nur-fehler`, `stellen.py --streng`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` ohne Fehler. Mutation der geänderten
Definitionen: `Uebergang1993BPGG` 12 von 12 gültigen getötet, `berechtigte` 5 von 5. Kein Gate, kein Vollbau, keine
Rechtsprechung neu abgefragt.

## Gate

Volles Gate am 22. 12. 2026 auf 26f123c5 (main bis f21d9306): alle 18 Prüfungen grün, darunter 31 Negativkontrollen; 491 s.
