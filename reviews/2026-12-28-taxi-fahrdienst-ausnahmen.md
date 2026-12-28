# Review: Taxi-Betriebsordnungen Salzburg, Tirol, Oberösterreich, Niederösterreich: Fahrdienst, Bestand, Begutachtung

Geprüft: `AustrianLawLean/{TaxiSbg,TaxiTirol,TaxiOOe,TaxiNOe}/Fahrdienst.lean` und `AustrianLawLean/Fragen/TaxiFahrdienst.lean`, dazu
Überschneidungen mit den Modulen `Taxi*/Betrieb.lean`. Verfahren: zuerst die Gesetzestexte (RIS, Fassung 27. Dezember 2026) und eigene Antworten
zu den Fragen und Grenztagen, dann Vergleich mit dem Code. Keine neuen RIS-Abfragen, keine Judikatursuche, kein Bau.

Ohne Befund: die wörtlichen Zitate der vier Module (mit dem Normtext verglichen), die Jahres- und Vierjahresgrenzen in Sbg § 14 samt
29. Februar (als ausgewiesene Lesarten), Sbg Euro 5/6 einschließlich Bestand, die Stichtage 1. April 2023, 1. März 2022, 15. Mai 2021 und
1. Jänner 2024, die Grenzen 31. Dezember 2023 und 2025, 60/61 Minuten, 3000/3001 Besucher und die Tafelmaße.

## Klasse 1: falsches Ergebnis oder falsche Behauptung

1. **`TaxiSbg.Fahrdienst.klimaanlagePflicht`, `klima_bestand_elektro`, erster Befund: ein Elektrotaxi aus dem Bestand braucht sehr wohl eine
   Klimaanlage.** § 2 Abs 8: „Die Bestimmungen der Abs 5 bis 7 gelten nicht für Elektrofahrzeuge, Hybridfahrzeuge und mit Erdgas betriebene
   Fahrzeuge.“ Abs 6, die Befreiung von der Klimaanlage, liegt selbst in „Abs 5 bis 7“. Für diese Fahrzeuge gilt also die Befreiung nicht, und
   Abs 4 gilt uneingeschränkt. Das Modell schaltet nur die Nachrüstpflicht des Abs 7 ab und lässt die Befreiung des Abs 6 stehen;
   `klimaanlagePflicht ⟨2026, 12, 27⟩ ⟨true, false, true⟩` ergibt `some false`, richtig ist `some true`. Docstring und Befund („Die Ausnahme des
   Abs 6 bleibt nach diesem Wortlaut bestehen“) sagen das Gegenteil des Wortlauts.
2. **`TaxiOOe.Fahrdienst`, zweiter Befund: „reine Schüler-, Behinderten- und Krankentaxis“.** § 8 Abs 2 nannte Fahrten nach § 14 Abs 1a Z 2 bis 4
   GelverkG: Schülerbeförderung (Z 2), Auftragsfahrten für Körperschaften und Verkehrsverbünde samt Ersatzverkehr (Z 3) und Menschen mit
   besonderen Bedürfnissen mit Zuschuss (Z 4), siehe `GelverkG/Tarif.lean`. Krankentransporte auf ärztliche Anweisung sind Z 1 und waren nie
   ausgenommen.

## Klasse 2: fehlende Bedingung, zu sicher oder irreführend

3. **`TaxiOOe.Fahrdienst.tierAufSitzplatz`, `frage_ooe_hund`: Ausnahme ohne „angewiesen“.** § 26 Abs 3 nimmt nur „Assistenzhunde nach Abs. 2
   letzter Satz“ aus, also solche, auf deren Begleitung die Person angewiesen ist. Der Parameter `assistenzhund` und die Antwort „Assistenzhunde
   sind ausgenommen“ erfassen jeden Assistenzhund. `assistenzhundPflicht` im selben Modul unterscheidet richtig.
4. **`TaxiNOe.Fahrdienst.euro6Pflicht`: jedes Fahrzeug ohne Bestandsschutz gilt als „neu zugelassen“.** § 4 Z 4 verlangt Euro 6, Klimaanlage
   und Heizung nur von neu zugelassenen Fahrzeugen. Lesart 2 im Kopf nennt dafür die Zulassung ab 1. März 2022, das Modell hat aber keine Eingabe
   zum Zulassungstag. Ein vor dem 1. März 2022 zugelassenes Fahrzeug, das damals nicht gewerblich eingesetzt war, ergibt `some true`, obwohl es
   nach Lesart 2 nicht neu zugelassen ist und Z 5 es nicht erfasst. Vorschlag: Eingabe `neuZugelassen`; sonst `none`.
5. **`bestand_standortwechsel`, `frage_noe_bestand`, erster Befund NÖ: die Kennzeichen- und Bezirksregel ist nicht bewiesen.** Sie steckt nur im
   Kommentar zur Eingabe `abgemeldet` („nicht wegen Standortverlegung … oder neuen Kennzeichens“). Kein Satz unterscheidet den Abmeldegrund; die
   Frage zum neuen Kennzeichen setzt `abgemeldet := false` und hat die Antwort damit vorweggenommen. Vorschlag: Abmeldegrund als Eingabe.
6. **`TaxiTirol.Fahrdienst.zielAnzufahren`: die Voraussetzung Einzelvergabe fehlt.** § 11 handelt nur von der Einzelvergabe von Sitzplätzen.
   Weder Eingabe noch Docstring nennen das; „Alle verlangten Ziele sind anzufahren“ gilt so für jede Fahrt.
7. **`TaxiTirol.Fahrdienst.auffahrenHerkunft`: Docstring widerspricht dem Code.** „`some true`: nach Abs 2 oder, für die Standortgemeinde, Abs 1“,
   der Code und `grossveranstaltung_3000` geben für die Standortgemeinde `none`.
8. **`TaxiTirol.Fahrdienst.mitfahrtOhneZustimmung`: Name sagt das Gegenteil.** `some true` kommt genau bei `zustimmung = true`. Gemeint ist
   `mitfahrtZulaessig`.
9. **Ergebnisse, die mehr sagen als geprüft ist.** `TaxiSbg.Fahrdienst.verwendbarSbg` gibt `some true` („verwendbar“), geprüft ist nur die Frist
   des § 14 Abs 1; `frage_sbg_begutachtung` antwortet „Ja“, ohne die jährliche Begutachtung bei mehr als vier Jahren (Abs 3) und § 2 zu nennen.
   `TaxiTirol.Fahrdienst.mietfahrzeugZulaessig` gibt `true`, ohne den mitzuführenden Mietvertrag (§ 4 Abs 4). Vorschlag: nur `some false` oder
   `none`, oder Namen wie `…FristGewahrt` und `…InKonzessionszahl`.
10. **`TaxiSbg.Fahrdienst.einschaltenZulaessig`: Vorrang der Tarife fehlt.** Nach § 44 Abs 15 sind Tarifbestimmungen, die § 33 Abs 4
    widersprechen, „bis zu deren Anpassung weiterhin anzuwenden“. `false` kann deshalb falsch sein; weder Docstring noch Kopf sagen es. Dass auch
    bei vereinbarter Bestellzeit der Auftragsort erreicht sein muss, ist eine Lesart, die die Annahme nicht nennt.
11. **`TaxiSbg.Fahrdienst.kofferraumPflicht` und `gepaeckplatzErfuellt`: Ausnahme nach § 42 ohne Eingabe.** Der Landeshauptmann kann von § 15
    Abs 2 befreien, also auch vom Kofferraum; `kofferraumPflicht` sagt trotzdem `true`. § 42 steht unter „Nicht modelliert“, das Ergebnis trägt
    die Annahme aber nicht.
12. **„Keine Entscheidung bekannt“ in allen vier Köpfen ohne Suche.** Für die neuen Bestimmungen ist keine Judikaturabfrage dokumentiert.
    Vorschlag: „Judikatur zu diesen Bestimmungen nicht gesucht“, oder suchen und die Suche nennen.

## Klasse 3: fehlende Prüfung, Lücken, Doppelungen

13. **Neue Module nicht eingetragen.** `AustrianLawLean.lean` und `site/module.md` enthalten weder die vier Fahrdienst-Module noch die
    Fragendatei; `python3 tools/module_erzeugen.py` ist nicht gelaufen, das Gate (`--pruefen`) und der Bau der Bibliothek erfassen sie so nicht.
14. **`Betrieb`-Module widersprechen jetzt den neuen.** Ihre „Nicht modelliert“-Abschnitte nennen weiter § 2, § 15 Abs 4 und § 44 (Sbg), § 1 Abs 2,
    § 8 und § 31 (OÖ), § 4, §§ 8 bis 10 und § 20 (NÖ), § 11, § 12 Abs 1 und 3 und §§ 18 bis 20 (Tirol). Die neuen Köpfe verschweigen umgekehrt, dass
    `Betrieb.auffahrenTirol` § 15 Abs 2 schon abbildet (der Tirol-Befund verweist nur auf `bereithaltenZulaessig`) und `Betrieb.tierAusschliessbar`
    den § 6 Abs 2 NÖ.
15. **Angekündigt, aber nicht modelliert und nicht unter „Nicht modelliert“:** Sbg § 33 Abs 6 (Überschrift „§ 33 Abs 4 und 6“, keine Funktion),
    § 2 Abs 9, § 11 Abs 2, § 13; Tirol § 20 Abs 1 Sätze 2 und 3 und Abs 2; OÖ § 28 Abs 3 und die Tafelregel des § 28 Abs 1, §§ 7 und 21 (in der
    Modultabelle); NÖ § 10 (in der Modultabelle „§§ 8 bis 10“) und § 9 (zitiert, ohne Funktion).
16. **`TaxiSbg.Fahrdienst.aufnehmenAufDerFahrt`: § 36 Abs 1 nur halb.** Das Anwerben an Standplätzen, Haltestellen und vor Lokalen fehlt als
    Eingabe und unter „Nicht modelliert“ (anders als in Tirol und NÖ).
17. **`TaxiNOe.Fahrdienst.tierBefoerderung`: `some false` heißt nur „darf ausgeschlossen werden“.** § 6 Abs 2 gibt eine Befugnis; der Name liest
    sich als „wird nicht befördert“. Der Docstring sollte die Bedeutung von `some false` nennen.

## Klasse 4: Text

18. `TaxiSbg.Fahrdienst.gepaeckplatzErfuellt`: Docstring spricht von `some true`, der Typ ist `Bool`.
19. `masseAusgenommen`: Der Docstring nennt „§ 19 (mit § 16)“ auch für den Mietwagen vor 2021; § 16 nimmt nur § 44 Abs 3 aus.
20. `TaxiSbg.Fahrdienst.belegPflicht`: § 32 Abs 2 nennt auch „vergleichbare Zahlungsformen“; Parameter und Docstring nur Bar- und Kartenzahlung.

## Stichprobe „kein Einfluss“ im Prüfblatt

* **Sbg § 9** (Tiere nicht ohne Zustimmung des Lenkers auf Sitzplätzen): Der Paragraph ändert ein Ergebnis über Tiere; die Zustimmung nach § 30
  allein genügt für den Sitzplatz nicht. Er ist in keinem Modul abgebildet, und die Tabelle beschreibt ihn falsch („Tiere nur mit Zustimmung“).
* **Sbg § 42** (Ausnahmen von § 15 Abs 2): hat Einfluss, siehe 11.
* **Tirol § 18** (§ 3 Abs 1 bis 5 sinngemäß für Gästewagen): hat Einfluss, Euro 6 gilt damit auch für Gästewagen. Steht unter „Nicht modelliert“,
  die Tabelle sollte „Ergebnis: nicht modelliert“ sagen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Am Wortlaut bestätigt. `klimaanlagePflicht` verlangt die Klimaanlage für jeden Bestand (Satz `klima_auch_bestand`, Befund neu); einzige Ausnahme ist § 2 Abs 9 als Eingabe. |
| 2 | Befundtext in `TaxiOOe/Fahrdienst.lean` berichtigt (Schülertaxis und die übrigen Fahrten der Z 2 bis 4, keine Krankentaxis). |
| 3 | `tierAufSitzplatz` verlangt beim Assistenzhund das Angewiesensein. |
| 4, 5 | `TaxiNOe.Fahrdienst.Fahrzeug`: neue Eingaben `neuZugelassen` und Abmeldegrund (`Abmeldung`); der Befund ist jetzt bewiesen. |
| 6 | `zielAnzufahren` mit Voraussetzung Einzelvergabe. |
| 7, 8 | Docstring berichtigt; `mitfahrtZulaessig` umbenannt. |
| 9 | `pruefungAktuellSbg` und `innerhalbKonzessionszahl`; Docstrings nennen die Reichweite. |
| 10 | `einschaltenZulaessig` mit Eingabe für den abweichenden Tarif (§ 44 Abs 15). |
| 11 | `kofferraumPflicht` mit Eingabe `ausnahmeLH` (§ 42). |
| 12 | Die Köpfe sagen jetzt „nicht eigens abgefragt“. |
| 13 | Wird mit der Einbindung der Module erzeugt. |
| 14 | `tierBefoerderung` entfernt (doppelt zu `Betrieb.tierAusschliessbar`). Die Liste „Nicht modelliert“ in `Betrieb.lean` bleibt unverändert: offener Punkt. |
| 15 | Unter „Nicht modelliert“ aufgenommen. |
| 16 | `aufnehmenAufDerFahrt` kennt das Anwerben. |
| 17 | Mit `tierBefoerderung` entfallen. |
| 18 bis 20 | Docstrings berichtigt. |
| Prüfblatt | Sbg § 9 als `tierAufSitzplatzSbg` modelliert; § 42 siehe Fund 11; Tirol § 18 unter „Nicht modelliert“ benannt. |

**Nachtrag (28. Dezember 2026):** Danach wurden die früheren Fassungen (§§ 2, 8, 14, 19 Salzburg; §§ 3, 4, 12, 21 Tirol; § 8 Oberösterreich; §§ 4, 6
Niederösterreich) im RIS gelesen und die Judikatur nach Stichworten gesucht (Fund 12). Die Abschnitte „Geltungsbeginn“ und
„Rechtsprechung“ der vier Module sind entsprechend ergänzt; an keiner Funktion ändert sich etwas.
