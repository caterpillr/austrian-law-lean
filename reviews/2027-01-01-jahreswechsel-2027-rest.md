# Gesetzesänderungen zum Jahreswechsel 2026/27, Rest

Stand der Prüfung: 1. Jänner 2027. Quellen: RIS (Bundes- und Landesrecht), BGBl und LGBl.

## Je Punkt

1. **BMSVG §§ 17, 26, 72** (BGBl. I Nr. 88/2026 Art. 8, § 73 Abs 43: in Kraft 1. 1. 2028). § 26 rechnet `Kassenkosten26` schon in beiden
   Fassungen, § 17 Abs 4 steht in `PKG.Standardprodukt`, § 72 ist Vollziehungsklausel. Neu: § 17 Abs 1 Z 4 lit a (Lebensversicherung als
   Ziel ab 2028) in `BMSVG.AuszahlungFaellig15`. Die Novelle ändert viele weitere Paragrafen; `Veranlagung28`, `KassenInsolvenz34` und
   `Uebertritt47` antworten ab 2028 schon nicht mehr, `Vorsorgekasse18` und `GeltungBegriffe2` haben einen Hinweis bekommen. Die künftigen
   Dokumente stehen in `stand/` als `bekannt`.
2. **K-KBBG und K-WBFG § 2a:** Kärntner LGBl bis Nr. 97/2026 durchgesehen, keine Verlängerung gefunden. Die Module antworten schon
   entsprechend; nur Vermerke ergänzt.
3. **Salzburger Grundsteuerbefreiung** (LGBl. Nr. 69/2026): Die Rechnung war schon richtig (bis 2026 gewährte Befreiungen bleiben).
   Zeitform in Modul, Frage und Übersichtszeile nachgezogen, Aufhebungsgesetz angeführt.
4. **S.ObjG § 3 ab 1. 7. 2027** (LGBl. Nr. 68/2026, 134/2026): beide Fassungen gerechnet (`SbgObjG.Auswahlrecht`); Abs 8 letzter Satz
   bleibt außer Kraft. `Bewerbungsfrist` hat keine Obergrenze mehr, weil § 3 Abs 7 unverändert ist.
5. **L-VBG/LB-GG ab 1. 7. 2027:** Die meisten Funktionen endeten schon mit 30. 6. 2027; die übrigen datierten Regeln in `Abfertigung`,
   `Aufnahme`, `Auszeiten`, `Dienstpflichten`, `Karenz` und `Teilzeit` geben jetzt `offen` oder `none`. Liste unten.
6. **BGBl. I Nr. 129/2026 Art. 14, 15:** BFGG § 24 (nur ein Verweis) führt kein Modul; beim Krypto-Meldepflichtgesetz ändert sich nichts
   Gerechnetes, Fassungszeile in `EStG.KapitalUndKryptomeldung` nachgezogen.
7. **Zweiter § 828 ASVG** (`NOR40281494`): gelesen. Er steht in `ASVG.Uebergang782bis828` schon mit Grund als nicht modelliert; als eigene
   Stelle lässt er sich nicht führen, weil die Gesetzesseite zwei Paragrafen gleicher Nummer nicht getrennt zählt. Keine Änderung.
8. **Produkthaftung:** im BGBl seit 1. 12. 2026 (nach Titeln) keine Kundmachung. **Tiroler G-VBG §§ 107, 108:** im LGBl bis Nr. 113/2026
   keine Werte für 2027; bleibt `none`. Vermerke ergänzt.
9. **Belarus und Andorra:** Andorra (BGBl. III Nr. 167/2026) ist seit 26. 12. 2026 in Kraft, die Seite sagt das schon; in die Tabelle kommt
   es erst mit einem neuen `site/umfang.json`. Die Suspendierung der Art. 10, 11, 13 des Abkommens mit Belarus (BGBl. III Nr. 100/2024) war
   bis 31. 12. 2026 befristet; keine neue Kundmachung gefunden. Merkmal „suspendiert“ entfernt, Satz `steuer_suspendiert` angepasst.

## Geänderte Ergebnisse und Signaturen

Alle Änderungen folgen einer neuen Fassung, dem Außerkrafttreten oder einem Fristablauf; kein Eintrag in `CORRECTIONS.md`.

* `zielZulaessig` hat den Tag der Verfügung als erstes Argument, `Ziel.lebensversicherung` ist neu.
* `ausschreibungEntfaellt` hat den Tag als Argument; `Verwendungsaenderung.fruehereFunktion` nennt den Grund des Wegfalls;
  `Funktion.fachgruppenleitung` ist neu.
* Hilfsregeln der genannten SbgLVBG-Module: nach dem 30. 6. 2027 `offen`/`none`.
* `steuer_suspendiert`: nur noch Russland.

## Module auf L-VBG, L-BG oder LB-GG

`SbgLVBG`: `Abfertigung`, `Aufnahme`, `Auszeiten`, `Beendigung`, `Dienstpflichten`, `Dienstverhinderung`, `Entgelt`, `Freistellung`,
`Karenz`, `Kuendigung`, `Leistungsfeststellung`, `Teilzeit`, `Urlaub`, `Zulagen`. Dazu die Übersichtsmodule (Beträge, Meldepflichten,
Altersgrenzen, Alltagsfristen) zu `SbgLVBG`, `Fragen.Vertragsbedienstete`, `SbgLandesbedienstete`, `SbgLandesdienstAuszeiten`,
`SbgVertragsbediensteteDienst`, `VertragsbediensteteBeendigung`; Zeilen auf den Seiten Fristen, Altersgrenzen, Meldepflichten.
Das L-BG kommt nur über S.ObjG § 3 Abs 8 Z 1 vor.

Ohne Datumsgrenze bleiben reine Datums- und Rechenhilfen (etwa `terminFuer`, `vollendeteMonate`, `verfallEnde`) und undatierte
Regelfunktionen dieser Module.

## Offen und nicht geprüft

* `BMSVG.Vorsorgekasse18` hat undatierte Funktionen, die den Stand bis Ende 2027 rechnen (etwa zur Rechtsform).
* LAG § 95 zur BMSVG-Novelle; §§ 1, 2, 10 S.ObjG in der Fassung ab Juli 2027 (nicht gerechnet).
* Alte Abfertigung in der Altersgrenzen-Zeile zum L-VBG.
* Ob der Nationalrat ein neues Produkthaftungsgesetz schon beschlossen hat.

## Prüfungen

Bau der geänderten Module und direkten Nutzer mit `--wfail`, `stellen.py --streng`, `zitate.py`, `hinweise.py`, die Prüfskripte in
`verify/`. Mutation der geänderten Funktionen: ein gleichwertiger Überlebender (`zuletztErschienen`, Gleichstand zweier gleicher Tage).
Hinweise der Vorprüfung: doppelte Satznamen und fehlende Übersichtslinks betreffen bestehende Sätze und Funktionen, nicht dieses Paket.
Kein Gate, kein Vollbau, kein Link-Check der Webseite.

## Endkontrolle

**Gelesen:** der ganze Diff und dieser Bericht.

**Am Normtext verglichen:** § 3 S.ObjG in beiden Fassungen (`LSB40032313`, `LSB40031329`), § 6 Abs 4 bis 6 (`LSB40032314`), § 17 Abs 7 und 8 in
LGBl. Nr. 68/2026 und 134/2026, § 87 Abs 34 L-VBG in LGBl. Nr. 68/2026, § 17 Abs 1 BMSVG ab 2028 (`NOR40280896`), BGBl. III Nr. 100/2024 (Belarus).

**Bestätigt:** Fachgruppenleitung ab 1. Juli 2027 öffentlich ausgeschrieben; der neue Wegfallgrund in § 3 Abs 8 Z 2 lit b; der letzte Satz des Abs 8
bleibt außer Kraft; Lebensversicherung als Ziel erst ab 2028; die Suspendierung für Belarus endete mit 31. Dezember 2026.

**Geändert:** nur ein Schreibfehler in `SbgLVBG.Karenz` und eine Leerzeile; kein Ergebnis.

Nach der Vorprüfung ergänzt: § 6 S.ObjG (`LSB40032314`) in `stand/` und als nicht modelliert vermerkt.

**Nicht nachgelesen:** die Novelle BGBl. I Nr. 129/2026, die Suche in den Kärntner und Tiroler Landesgesetzblättern, das Salzburger Aufhebungsgesetz.

Keine Rechtsauskunft.

## Gate

Volles Gate am 1. Jänner 2027 auf `63b50c890`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
