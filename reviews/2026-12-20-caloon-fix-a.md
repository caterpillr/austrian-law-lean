# Fix-Bericht caloon A: UStG-PRs #1182, #1183, #1199, #1203, #1208, #1210

Zweig `caloon-fix1` (Basis `ea7ae0bf`), Review: `reviews/2026-12-20-caloon-review-a.md`. Ein Commit je PR, nicht gepusht. Gesetzestexte aus dem Zwischenspeicher
(`tools/saetze.py`), der Wortlaut der E-Rechnung-UStV § 1 am 20. Dezember 2026 mit `--holen` abgerufen und gegen die Pfade im Modell abgeglichen.

## Gemeinsam: eine Rundungs-Eingabe

`Steuersatz.Rundung` (`abschneiden` | `kaufmaennisch`) mit `Rundung.quotient` und `Rundung.steuer` ist die einzige Quelle. #1182 (`ratenAnteil`), #1203
(`Tranche.steuerPasst`, `geprueftBeginn`, `geprueftRest`) und #1208 (`gruppe`, `passend`, `abgleich`) nehmen sie als Eingabe ohne Voreinstellung. Die Kopien
`gerundet`, `Centregel` und `steuerbetrag` sind entfallen. Bewiesen: abgeschnitten höchstens gleich kaufmännisch höchstens abgeschnitten plus ein Cent
(`rundung_quotient_ein_cent`), Monotonie, Rest bei vollem Nenner.

## #1183 Rundung je Position oder für die Summe (`Steuersatz.lean`)

- Rundung dreifach kopiert: `Rundung`, `Rundung.quotient`, `Rundung.steuer` eingeführt; `steuerKaufmaennisch` bleibt unverändert (eigene Definition der Lesart).
- `steuer_kaufmaennisch_rest` nur Entfaltung: im Docstring als solche ausgewiesen; die tragenden Aussagen sind die neuen Sätze `rundung_abschneiden_steuer`,
  `rundung_kaufmaennisch_steuer`, `rundung_quotient_ein_cent`, `rundung_quotient_monoton`, `rundung_quotient_voll` (Modultabelle ergänzt).
- Beispiel ohne ausgeschriebene Summen: 2 + 2 gegen 4 und 3 + 3 gegen 6 stehen jetzt in den Beispielen.
- Prosa Zeile 59 („§ 11 Abs 5 und § 20 nicht modelliert“): angepasst, beide sind nach #1208 teilweise modelliert.
- Befund in `site/befunde.md` ergänzt.

## #1182 Vorsteuer bei Ratenzahlung (`Vorsteuer.lean`)

- Fest verdrahtete Abrundung: `ratenAnteil` und `abzugBeiRaten` nehmen `Rundung` als Eingabe ohne Voreinstellung; Docstrings an den `Ratenabzug`-Konstruktoren.
- `ratenAnteil_letzte_rate` (reine Nat-Arithmetik): gelöscht. Neu `ratenAnteil_rundung_ein_cent` und `ratenabzug_hoechstens_voll`; `ratenabzug_voll` trägt jetzt den
  Rundungsparameter.
- Modultabelle: `ratenAnteil_monoton` und `ratenabzug_voll` ergänzt.
- Prosa „Anzahlungen (Abs 1 Z 1 lit b) nicht modelliert“: verweist auf `UStG.Anzahlungsabgleich`.
- Beispiele mit Rundung (1 Cent und 4 Cent Unterschied) alle `decide`.
- Verbindung zu #1203 (Anzahlung läuft nicht über `Vorsteuer.abzug`): nicht umgebaut, im Modulkopf von #1203 als Eingabe ausgewiesen (siehe „Offen“).

## #1203 Anzahlungen und Endrechnungen (`Anzahlungsabgleich.lean`)

- Rundung: `steuerbetrag` und der Bool-Schalter entfallen; `Tranche.steuerPasst` mit `Rundung` als Eingabe; `geprueftBeginn` und `geprueftRest` melden
  `steuerWeichtAb`, statt den Beleg wegen der Rundung abzulehnen (das Gesetz schreibt keine vor).
- Ergebnistypen: `Beginn`, `Endrechnung`, `Steuerschuld` mit je einem Konstruktor je Bedeutung (`keineAnzahlung`, `abfolgeOffen`, `centrestOffen`,
  `verhaeltnisSatz1Offen`, `unmoeglich`, `steuerWeichtAb`) statt `none`. Unmögliche Eingaben (ungültige Daten, Ausstellung nach Eingang, Entgelt null, doppelte
  Kennung, Überzahlung) haben einen eigenen Ausgang; es wird nichts still gekürzt.
- Zitate vollständig (§ 11 Abs 1 Z 4 Satz 2 ohne Abbruch im Satz, § 12 Abs 1 Z 1 lit b, § 19 Abs 2 Z 1 lit a Satz 2) mit `@key` an den Definitionen.
- Sätze: `anzahlung_steuer_erhalten`, `anzahlung_netto_erhalten`, `abzugsbeginn_zwischen` (der Beginn liegt zwischen Rechnung, Zahlung und Leistung),
  `steuerschuld_monat`, `steuerschuld_quartal`; Modultabelle erweitert.
- Beispiel für den Cent-Rest (`centrestOffen`) ergänzt; `Fragen.lean`: `praxis_Anzahlungsabgleich` und `_grenze` auf die neuen Ausgänge umgestellt.
- Mutationslauf: überlebende Grenzwerte (`moeglich`, `s ≤ steuer`, `m ≤ leistung.monat`) durch Beispiele gebunden; Hilfsdaten heißen `beispielRate`.

## #1208 Gemischte Steuersätze und Fremdwährung (`Rechnungsbetraege.lean`)

- Satz 4 (§ 11 Abs 1 Z 3 lit f): `bemessung` rechnet; der angegebene Euro-Betrag zählt (`bemessung_angabe_unabhaengig`), fehlt er, zählt die Methode; ohne
  nachvollziehbare Methode `methodeFehlt`. Der Abgleich mit der Rundungsannahme (`abgleich`) zeigt die Abweichung, ohne den Betrag abzulehnen. `@key litf/satz4` gesetzt,
  aus `@nicht-modelliert` genommen.
- `bezug` angebunden: Bezugstag nach § 20 Abs 6 Satz 1 und § 19 Abs 2 Z 1 lit a/lit b Satz 2 (Istbesteuerung, Reverse Charge) mit eigenen Ausgängen; `umrechnen`
  prüft den Zeitraum des Durchschnittskurses (`bmf_kurs_nur_im_zeitraum`) und den Beleg des Tageskurses (`tageskurs_nur_belegt`). `@key` für lit b Satz 2 ergänzt.
- `passend` liefert `Passung` (`passt`, `weichtAb`, `trennungFehlt`, `keinePosten`) statt Bool; `Ebene` statt Bool-Schalter; `Fragen.lean`/`befunde.md`
  für `praxis_Rechnungsbetraege_grenze` entsprechend formuliert („im Modell“, nicht „zulässig“).
- `einheitenJeHaupt := 100` ohne Voreinstellung (Eingabe); `gerundet`, `Centregel`, `vorKurs`, `euro`, `euroCent`, `waehrungsausweis` entfernt.
- Entfaltungen ersetzt: `gesamt_nur_unter_bedingung`, `summe_einzelsteuern`, `einzelsteuern_hoechstens_gruppe`, `tageskurs_nur_belegt`,
  `bmf_kurs_nur_im_zeitraum`, `bemessung_angabe_unabhaengig`; Docstrings für die neuen Typen.
- Zitat in Zeile 13 vollständig; Leerzeilen vor `## Rechtsprechung` und `## Befunde`; Backticks um Parameternamen entfernt.
- Mutationslauf: Beispiele für die Sätze einzeln (`getrennt`), ungültige Daten bei `bezug` und `umrechnen` ergänzt.

## #1210 Belegformen (`Belegformen.lean`, `Fragen.lean`)

- `elektronisch`: kein Umkehrschluss mehr. Ausgang `ElektronischeRechnung`: `giltAlsRechnung`, `keineElektronischeRechnung`, `zustimmungFehlt` (Satz 3 trägt nicht, ohne dass
  das Gesetz „keine Rechnung“ sagt), `gewaehrleistungFehlt` (Lesbarkeit, verneinte Echtheit), `echtheitOffen`. Die siebenjährige Gewährleistung (Satz 11) ist keine
  Voraussetzung der Rechnungseigenschaft mehr (`@nicht-modelliert abs2/satz11` mit Grund). Die Echtheit außerhalb der Pfade der Verordnung ist die Eingabe `Wertung`.
  Sätze `giltAlsRechnung_notwendig`, `verordnungspfad_genuegt`.
- `ticket`: `Fahrausweis` (`giltAlsRechnung`, `ausgeschlossenNachAbs10`, `nichtGeregelt`) statt Bool; Abs 9 hinreichend, Abs 10 notwendig; Sätze
  `ticket_inland_hinreichend`, `ticket_grenzueberschreitend_braucht_bescheinigung`; Docstring statt „Gesetzesbezug.“
- `selbstabrechnung`: keine stille Festsetzung von `anUnternehmer` und `vorsteuerabzugsrecht` (Umstände als Eingabe); Rückgabe `Abrechnung` mit `nichtAnwendbar` und
  `unplausibel` statt `none`; der UID-Guard entfällt (die Rechnungsprüfung trägt ihn, im Docstring gesagt).
- `abzugstage`: Satz `abzugstage_spannung` (die zwei Lesarten liegen in der Reihenfolge der Zeit) und `uid_empfaenger_bis_grenze_ohne_berichtigung`; `Wirkung` mit `unplausibel`,
  `entgeltAenderung`, `offen`, `dreieckGesondert`, `keinMangel`, `vergleich`; `.erstmalsSteuer` ist `offen` (in beiden Quellen nicht behandelt), nicht `vergleich b b`;
  bis 10 000 Euro `keinMangel`; die Bool-Eingaben sind erklärt.
- Rechtsprechung (VwGH Ro 2015/15/0039, Ro 2015/15/0016, Senatex, Barlis) als „Anwendung, Wortlaut nicht abgefragt“ gekennzeichnet.
- E-Rechnung-UStV § 1: Wortlaut abgerufen, Pfade stimmen (Z 1 bis 4); `stand/E-Rechnung-UStV-20003090.json` mit `verify/check_sources.sh` geprüft.
- `Fragen.lean`: `praxis_Belegformen` auf `elektronisch .anderer true true true true .offen = .echtheitOffen`.
- Mutationslauf: 94 Mutanten, 84 gültig, 83 getötet, 1 überlebt (gleichwertig: Vertauschung der Argumente der symmetrischen Hilfsfunktion `spaeter`); Grenzwerte in `selbstabrechnung` durch Beispiele gebunden.

## #1199 Rechnungsmerkmale und Steuersatzwechsel (`RechnungUndTarif.lean`, `Anlagen.lean`)

- Klasse 2, lit a/lit b: `Fall.einfuhrVersand` getrennt in `einfuhrVersandLitA` und `einfuhrVersandLitB`; die Lesart, ob der Schlussteil „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“
  auch lit a erfasst, ist die Eingabe `Kontext.schlussteilAuchLitA` (Wertung, ohne Voreinstellung); bei `offen` ist der Ausgang `lesartOffen`. Sätze `litA_ohne_lesart_offen`,
  `litA_ja_vollpruefung`, `litA_nein_vereinfacht`.
- Ergebnistyp: `Ausgang` (`geprueft`, `fallGiltNicht`, `kleinunternehmerGesondert`, `lesartOffen`, `unmoeglich`) statt `Option`.
- `schuldnerAusland`: Ausnahmen der Klammer (Bundesstraßen, § 3a Abs 11a, Grundstücksvermietung) und Betriebsstätten-Bedingung (Strich 1) als Eingaben; Ausgang
  `SchuldnerAusgang` (`empfaengerartOffen`); Satz `schuldner_empfaenger_nur_unter_bedingung`.
- Unmögliche Eingaben: beteiligte Betriebsstätte ohne jede Anknüpfung im Inland ergibt `unmoeglich` (`betriebsstaette_ohne_inland_unmoeglich`). Der Fall `inland` mit ausländischem Leistenden
  bleibt zugelassen (ein Ausländer kann im Inland liefern, im Kontext gesagt); „einfuhrVersand mit beliebigem Wert“ ist damit gewollt, nicht abgewiesen (siehe „Offen“).
- Abs 1c: die inländische Erfassung des Empfängers ist `Kontext.empfaengerErfasst` (Pflichtfeld, wie `ausnahmeSatz2`; `verify/kernlogik.py` hat die Voreinstellungen beanstandet); Sätze `satz2_braucht_auslandsunternehmer`, `abs1c_braucht_erfassung`.
- Eine inländische, aber an der Leistung nicht beteiligte Betriebsstätte ist jetzt ein eigener Fall (`leistenderInland` und `inlandBeteiligt` getrennt) und nicht mehr „gesonderte Prüfung“.
- `vorrang`: Ausgang `Vorrang` (`satz`, `wareOffen`, `alternativOffen`, `datumUngueltig`, `zifferUngueltig`) statt `Option`; `tag.jahr < 2026` entfällt, `vorrang ⟨1990,1,1⟩ .keine (some .normal)`
  ist `satz .normal`; Jungholz/Mittelberg (§ 10 Abs 4, Satz 3 gegen Abs 1a) als Alternativsatz; Sätze `vor_stichtag_gilt_alternative`, `nur_ausschliesslich_viereinhalbNeun`,
  `anlage3_ausschliesslich_viereinhalbNeun`. Die Kopfzeile „außerhalb § 26a Abs. 4“ ist als `@nicht-modelliert 10004873/p26a/abs4` (Aufrufer scheidet aus) geführt.
- Modultabelle: nur Sätze (`Fall.auslandErforderlich`, `pruefung`, `widerspruchOhneErgebnis` entfallen). Entfaltungssätze `widerspruchOhneErgebnis`, `keineVereinfachung` durch Sätze mit Grenzfall ersetzt;
  `keinAbzugAusland` bleibt als Satz zum Ausgang.
- `@key` für § 11 Abs 1 Z 2 Strich 1, Z 2a lit a, lit b Schlussteil, Abs 6 Schlussteil Satz 2 und 3, § 19 Abs 1 Satz 2 samt Strich 1 und 2, Abs 1c Satz 1, § 10 Abs 1a Satz 1 und 2, Abs 4 Satz 3;
  die vorab geklärten Stellen (Z 2 Strich 2 bis 4, Z 2a lit b Satz 1 und Strich 1/2) als `@nicht-modelliert` mit Grund.
- `site/befunde.md`: `steuerfrage_vorrang2` ergänzt; `Fragen.lean` (`steuerfrage_vorrang1/2`) auf `.satz …` umgestellt; `PLAN.md`-Eintrag um die Lesart und die neuen Eingaben ergänzt.
- `Anlagen.lean`: Mutationsabsatz mit neuem Lauf (24 Mutanten, 14 gültig, 14 getötet, 0 überlebt) aktualisiert.
- Mutationslauf `RechnungUndTarif.lean`: 61 Mutanten, 59 gültig, 59 getötet, 0 überlebt.

## Offen

- **Aufrufer von `Rechnungsfall.pruefung` und `Anlagen.vorrang`** (Issue #1045) sind nicht umgestellt; es gibt außerhalb von `Fragen.lean` keine.
- **Prosa in Modulen, die ich nicht ändern darf:** `Rechnung.lean` führt Anzahlungen und Endrechnungen weiter als „nicht modelliert“ (jetzt `UStG.Anzahlungsabgleich`); andere Module mit
  Hinweis auf Rundung nach #1183 nicht durchsucht.
- **`Vorsteuer.abzug` und Anzahlungen (#1182/#1203):** Der Abzug einer Anzahlung läuft nicht über `Vorsteuer.abzug` (Pkw, Reverse Charge, Anteil); das Modul sagt es ausdrücklich, eine Verbindung
  wäre ein eigenes Paket.
- **Vorbestehende Fehlzitate** `Vorsteuer.lean` Zeile 74 (VwGH Ra 2023/15/0056, Rechtssätze L02/L03 in „…“ statt »…«): `tools/zitate.py` meldet zwei Fehler; nicht angefasst, weil es nicht zu #1182 gehört.
- **Vorbestehende überlebende Mutanten** (nicht von diesem Fix): `Steuersatz.Leistung.satz` (sechs Konstruktorvertauschungen), `Vorsteuer.steuerschuldner` (eine Verknüpfung). Keine Sätze dafür.
- **Äquivalenter Mutant** in `Belegformen.abzugstage`: Vertauschung der Argumente von `spaeter` (symmetrisch).
- **Rechtsprechung:** Wortlaut von EuGH Senatex C-518/14, Barlis C-516/14, Terra C-152/02, BUPA, Ahold, Wetherspoon und VwGH Ro 2015/15/0039, Ro 2015/15/0016, Ro 2019/13/0030 nicht abgerufen; UStR Rz 1819 und 1828
  nicht gegen Findok geprüft. Die Module führen sie als Anwendung, nicht als Rechtssatz.
- **Anlage 3:** Aufbau der Zuordnung zu Positionen der Kombinierten Nomenklatur nicht geprüft (`Anlagen.lean` Ziffernlisten unverändert).
- **`inland` mit ausländischem Leistenden** und `einfuhrVersandLitA/B` ohne Anforderung an Sitz oder Anknüpfung: bewusst zugelassen, weil es rechtlich möglich ist. Wer das als „unmögliche Eingabe“ will, muss einen
  Grund nennen. Die Review nannte beides unmöglich; ich habe nur die rechtlich unmögliche Kombination abgewiesen.

- **Zusammenführung der PLAN-Abschnitte** „offene Prüfungen der Modellgrenzen“ und „weitere Modellgrenzen“ (Klasse 4): nicht gemacht, gehört in die Integration.

## Nicht geprüft

- **Kein Gate, kein Vollbau** (auftragsgemäß verboten). Gebaut wurden nur die sieben Module einzeln und `AustrianLawLean.Fragen`; Abhängige Module außerhalb meiner Gruppe sind nicht gebaut.
- **`verify/kernlogik.py`:** gelaufen, 0 harte Verstöße, Bestand der Bool-Voreinstellungen unverändert (1457); die einzige Warnung (`KMG/Prospektverfahren.lean:171`) ist nicht von diesem Fix. `verify/option_alle.json` unverändert (keine neuen Option-none-Felder).
- **`verify/check_sources.sh`:** gelaufen, Tests ok; die Prüfung der ZPO-Gesamtfassung wurde übersprungen (nicht im Zwischenspeicher).
- **Mutation** nur für die geänderten Module; Zählsätze zu den Ziffern (`anlage1_vierunddreissig_ziffern` usw.) prüfen die Definitionen von `satzEinfuhr`/`satzLieferung` nicht und haben keinen Killer.
- **Webseite:** `site/` nicht gebaut; nur `site/module.md` neu erzeugt (`tools/module_erzeugen.py`, `--pruefen` ok), `site/befunde.md` von Hand ergänzt.
