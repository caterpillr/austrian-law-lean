# Review EO Paket 12 (PR #1222, Kopf 189bd228 auf main 6bae4de9)

Module: Ansprueche219, Dienstbarkeit224, Verteilungsbeschluss229, Ausfolgung235, Bergwerk241; Nachzüge Zuschlag182/Ueberbot195 (23720aea), Lasten200, Einstellung128, Schaetzung140. Kein Gate, kein Vollbau, nichts geändert.

## Befunde

1. **Klasse 3 (Feststehend schlägt offen).** § 227 Abs 1 Satz 1, `Dienstbarkeit224.aufhebungNach227` (Dienstbarkeit224.lean:299). Ist bei einem Ausgedinge offen, ob es ohne Anrechnung zu übernehmen ist, gibt `aufhebung227` `offen`, weil der `.offen`-Zweig auf `grund ≠ nichtGeregelt` prüft; geprüft mit `#eval` (`aufhebung227 .ausgedinge .offen 800000 0 .nein = offen`). Der Text nimmt Ausgedinge ausdrücklich von der Aufhebung aus. Richtig wäre `ausgeschlossen` bei jedem Wert von `ohneAnrechnung` (Ausnahme feststehend). Das Beispiel `aufhebung227_beispiele` prüft den Fall nur mit `ohneAnrechnung = ausgeschlossen`.
2. **Klasse 3 (Konstante statt Eingabe).** § 232 Abs 2, `Verteilungsbeschluss229.einheitlich232` (Verteilungsbeschluss229.lean:452). Eine Definition ohne Parameter mit festem Ergebnis `ja` (Aufruf von `einheitlicheStreitpartei` mit festen Argumenten); `wirkungAufAnderen232` hängt nur daran. Der Docstring sagt, ob die Beschaffenheit des Rechtsverhältnisses es verlangt, bleibe offen; der Code legt es fest. Der überlebende Mutant (`ja` statt `offen`) ist deshalb gleichwertig. Richtig wäre: die Rechtssatz-Lesart (RS0131159) als Eingabe oder Sicht (Wortlaut: nicht geregelt, Rechtsprechung: ja, beide: offen), oder die Konstante als benannte Zahl/Annahme kennzeichnen. Die Rechtsprechung ist belegt, die Folge klein.
3. **Klasse 3.** § 237 Abs 3, `Ausfolgung235.loeschung237` (Ausfolgung235.lean:327). ‚erst nach Rechtskraft … auf Antrag des Erstehers‘: die Rechtskraft ist notwendige Bedingung (ausgeschlossen), der Antrag nicht; ohne Antrag bei Rechtskraft gibt die Definition `nichtGeregelt`. Beides sind Bedingungen derselben Befugnis; die Behandlung ist ungleich. Richtig: entweder auch der fehlende Antrag `ausgeschlossen` oder im Docstring begründen, warum Amtswegigkeit offen bleibt.
4. **Klasse 3 (Scheinparameter).** § 235 Abs 3, `Ausfolgung235.einleitung235` (Ausfolgung235.lean:231): ruft `einleitung233 eingezahlt eingezahlt` mit demselben Wert für ‚angeordnet‘ und ‚rechtskräftig‘. Die Rechnung hängt faktisch nur an einer Bool-Eingabe. Richtig: direkt `if eingezahlt then besteht else nichtGeregelt` oder das Ergebnis mit § 233 Abs 2 über einen echten Satz verbinden.
5. **Klasse 4 (Stand).** `Ausfolgung235` zitiert § 1000 Abs 1 ABGB (Kopf Zeile 141, `zinsen235_wie_1000`, Docstring Zeile 205), steht aber nicht in `stand/ABGB-10001622.json` bei § 1000 unter `dateien` (dort nur Ansprueche219 neu). Richtig: Ausfolgung235 ergänzen.

Keine Befunde der Klasse 1 und 2.

## Werkzeuge

* stellen `--streng` (alle fünf Module): 67/67 Absätze, 108/108 Sätze; 0 Fehler, 0 Warnungen. Die drei `@nicht-modelliert` (p222/abs4/satz2 Auskunftspflicht der Finanzbehörden; p230/abs2/satz2 Verweis auf die EO; p239/abs2/satz2 Anmerkung zum aufgehobenen Abs 3) tragen: keine Rechenregel, keine Zahl, keine Frist; die Einheitswerte sind Eingabe von `anteil222`.
* hinweise: 0 Fehler, 0 Hinweise; 167 Rechtssatz-Zitate geprüft, 0 nicht prüfbar.
* mutiere: kein MUTBERICHT; selbst nicht wiederholt. Die Modulköpfe nennen je Modul zwei Läufe (Ansprueche219 117/93/89/4; Dienstbarkeit224 65/52/46/6; Verteilungsbeschluss229 97/80/74/6; Ausfolgung235 71/63/59/4; Bergwerk241 128/112/108/4) und begründen jeden Überlebenden (symmetrisches `beide5b`, `Wertung.oder`, Produkt; Sicht liest das Argument nicht; `erforderlich243` gleich für alle Fristen außer `rahmen167`). Definitionen ohne gültigen Werkzeug-Mutanten (`frei219`, `imVoraus219`, `abfindung219`, `anlage220`, `ersatzanspruch222`, `berichtigung224`, `aufhebung227`, `fristEnde228`, `verteilung246`) sind mit Handmutanten behandelt. Unbehandelte Zeilen: keine; nur der Überlebende zu `einheitlich232` ist als „gleichwertig“ begründet, obwohl er auf Befund 2 beruht. Hinweis: `erforderlich243` ignoriert sein Frist-Argument außer bei `rahmen167` (die Mutanten dazu sind gleichwertig); das ist ein Zeichen, dass das Argument bei den übrigen Fristen redundant ist, kein Fehler.
* Hausregeln: kein Parametername in Code-Schrift in Docstrings (automatische Suche über alle `def`/`theorem` der fünf Module, 0 Treffer); Schlusssatz „Keine Rechtsauskunft. Siehe README.“ in allen fünf Modulen; kein `sorry`/`axiom`/`native_decide`; keine Namenskollisionen (alle fünf Dateien neu gegenüber main); Import in `AustrianLawLean.lean` eingetragen.

## Satz für Satz

Alle Paragraphen mit Zahl, Frist, Ausnahme, Bool/Option oder Lesart gelesen (Code, nicht nur Kommentar); Verweisnormen nur Kopf und Zuordnung.

* § 219 (Rente: rückständige Leistungen bar, Kapital angelegt; `deckungskapital219` Einheit Zehntausendstel, Rundung als Eingabe; `behandlung219` nie über `gesamt216`, `behandlung219_hoechstens`/`_unmoeglich`): in Ordnung. Abs 2 (`frei219`, `imVoraus219`): in Ordnung.
* § 220 (auflösend: Barbetrag/Sicherheit; `verweigert220` mit Satz 3, Rechtskraft am selben Tag `offen`, unmögliche Eingabe `none`; Abs 4 Lesarten Anfechtungsklage/Meistbotsrest als Sichten): in Ordnung.
* § 221, § 223 (aufschiebend, Zinsen an Gläubiger oder Nachstehende; Übernahme nur Rückstände/Nebengebühren bar; `uebernahme223_wie_201`; `zinsen223` 365-Tage-Fall nachgerechnet 39 890/40 000): in Ordnung.
* § 222 (`beitrag222` anteilig und nie über Rest; `anteil222` nach Einheitswerten, Summe ≤ Forderung bzw. = bei `restAnErsten`; `ersatz222` Mehrbelastung mit Deckel Ausfall; Ersatzanspruch und Rang je Sicht): in Ordnung. Die Lesart des Ersatzes in Abs 3 (Mehrbelastung `t - v` der einzelnen Massen) ist eine Auslegung des schwer lesbaren Satzes; sie ist im Kopf beschrieben und beweist `ersatz222_gedeckt`, aber nicht als Lesart ausgewiesen (Anmerkung, kein Befund).
* § 224 (Höchstbetrag, Posten bis letzte Tagsatzung inklusive, Deckel Höchstbetrag): in Ordnung. Rechtssätze zur früheren Fassung (Abs 2 bis 30. 9. 2000) sind als solche gekennzeichnet.
* § 225, § 226 (`betrag225`, `last225`, Zinsen je Sicht, `ergaenzung226` mit Deckel und Nat-Schutz, `kasse226`: Zustimmung notwendige Bedingung): in Ordnung.
* § 227: Befund 1. Abs 2 `bestand227` mit `Teildeckung200`: in Ordnung (`bestand200_und_227` echt, nicht Kopie: Beweis über beide Definitionen, alle Eingaben und Lesarten).
* § 228 (`beruecksichtigungNach228` ‚nur dann‘ als notwendige Bedingung, Fristende als offener Rahmen, Abgabenpfandrecht nach RS0119796 als Sicht): in Ordnung.
* § 229 (Angaben je Sicht, `beschluss229_hoechstens`): in Ordnung. § 230 (`kurator230` mit Lesart, `nachtrag230` fünf Jahre über offenen Rahmen, Löschung/Kosten): in Ordnung. § 231 (`verweisung231`, `rechtswegNach128`, Monatsfrist, `verwirkung231`): in Ordnung. § 232: Befund 2. § 233 (`bestimmung233` beide Richtungen, `zuweisung233_hoechstens`, Beiziehung): in Ordnung. § 234 (`rekursNach234` Lesarten recht/erhoben, `recht213` nichtGeregelt ⇒ ausgeschlossen vertretbar wegen ‚nur im Umfange‘): in Ordnung.
* § 235 (Meistbotsrest `forderung - anrechenbar`, Zinsen 4 % ab Zuschlag, 14-Tage-Frist über offenen Rahmen, Antragsrecht): in Ordnung; Abs 3: Befund 4. § 236 (Rechtskraft je Sicht, Verwahrung RS0013499, Anlage § 77): in Ordnung.
* § 237: Abs 1 und 2 in Ordnung; Abs 3: Befund 3. § 239 (Z 1–8, Z 3 Ausnahme RS0002693 als Sicht, Abs 2 abgesondert): in Ordnung; `rekurs239_wie_132` echt (beide Seiten gerechnet).
* § 241 (`unmittelbar241`, ein Jahr, Grenzfall `offen`; `unmittelbar241_wie_120` nur durch Festlegung des Postens ‚Lohn‘ echt, für alle Sichten und Beträge bewiesen): in Ordnung. § 242 (Ordnungsvorschrift ohne Rechtsfolge, `fehlend242`): in Ordnung.
* § 243: Lesart ‚Zwischenfristen‘ plausibel gewählt (Satz 2 des § 167 Abs 2 ausdrücklich, Satz 1 offen); `erforderlich243` gibt für Bergwerk `ausgeschlossen`, sonst `nichtGeregelt`; `rahmen243` `offen` statt `nein` bei Bergwerk; in Ordnung. § 244 (`wert ≤ 3 * betrag` Richtung richtig, Rundung als Eingabe, `geringstes244_unter_85` echt: aus § 85 folgt § 244 durch Hälfte ≥ Drittel). § 245 (Ausrufspreis notwendig = Forderung; Lesart `Lesart245` offen): in Ordnung. § 246 (Z 1–3 mit `rueckstand216`/`aelter217` ein Jahr, `Stellung246` zwei Lesarten, `Lesart246` für Z 2 Satz 2, Z 2 Satz 2 am Ende; `verteilung246_ohne_bergwerk`, `_hoechstens`): in Ordnung. § 247 (`bevollmaechtigter247`: Ausnahme Bewilligung gibt `nichtGeregelt`, `zustellung247_bewilligung` zeigt, dass nie der angeordnete Bevollmächtigte gewählt wird): in Ordnung.

Nachzüge:
* Zuschlag182/Ueberbot195 (23720aea): `unterDreiViertel195` (4·Meistbot < 3·Schätzwert) steht in Zuschlag182, `schritt183 g erteilt meistbot schaetzwert` rechnet `.ueberbot` damit; `zulaessig195_wie_183` und `schritt199_wie_183` sind echte Sätze für alle Eingaben (Beweis entfaltet beide Definitionen, keine Kopie, nicht fester Wert). Der Docstring in Ueberbot195 verweist auf `Zuschlag182.unterDreiViertel195`. Kein Import-Zyklus mehr. In Ordnung.
* Lasten200: `Teildeckung200`, `gedeckt200` (`gedeckt200_lesarten`: Unterschied genau bei 0 < d < w oder w = 0), `bestand200 t …`; `Dienstbarkeit224.bestand227` nimmt dieselbe Lesart; `bestand200_und_227` ist für alle Eingaben bewiesen und echt. In Ordnung. Die Lesart hat keine Voreinstellung (richtig); der Kommentar weist das frühere Verhalten (`jedeDeckung`) aus.
* Einstellung128 / `Verteilungsbeschluss229.rechtswegNach128`: `rechtsweg128` unverändert (notwendige Bedingung); `verweisung231_wie_128` echt (rechnet Ausschluss, nichtGeregelt für `.anderes`, sonst `verweisung231`). Nur Docstring in Einstellung128 geändert. In Ordnung.
* Schaetzung140 RS0002693: nur Einordnungstext, verweist auf `Ausfolgung235.rekursNach239`, wo `.z3 v` die Sicht der Rechtsprechung trägt. In Ordnung.

Besondere Prüfpunkte aus dem Auftrag:
* § 238: `Versteigerung133.liegenschaft238` (Verweisfunktion über `Zwangsverwaltung97.liegenschaft131` mit Wertung `.offen`) trägt selbst keinen `@key`; die Schlüssel `p238/t1` stehen auf `einverleibungNach237` und `loeschung237` (Ausfolgung235.lean:288, 326), die die Verweisfunktion verwenden. Das ist vertretbar (die Stelle ist zugeordnet, die Anwendung auf Anteil/Superädifikat/Baurecht wird dort gerechnet und von `einverleibung237_wie_207` für alle Eingaben gezeigt), aber nicht die Definition des Verweises selbst; sauberer wäre der Schlüssel an `liegenschaft238` (Versteigerung133.lean:284, derzeit ‚Keine Stelle der §§ 133 bis 139‘).
* Bergwerk: Verweise auf § 146 MinroG, § 120, § 140/148/167/188, § 85, § 216/217, § 13 ZustG stimmen mit den Texten überein; Lesarten zu § 243 und § 246 sind als Eingabe geführt, `offen` bei Divergenz.
* Ansprüche und Rang: Zuweisungen nie über den Betrag (`behandlung219_hoechstens`, `beschluss229_hoechstens`, `zuweisung233_hoechstens`, `verteilung246_hoechstens`, `frei219_hoechstens`, `beitrag222_hoechstens`); Rangfolge über `Rang215.stufen216`; Zinsen und Kosten wie § 216 Abs 2 nicht neu gerechnet, sondern über `gesamt216`.
* Dienstbarkeiten: Richtung der Vergleiche (`wert ≤ deckung` gedeckt; Entschädigung bis zur Masse) richtig.
* stand/: `MinroG-10008040.json` mit § 146 (`NOR12091460`, `norm-text-v1`, Stand 2026-12-21, Datei Bergwerk241) plausibel; Ergänzung § 13 ZustG (Bergwerk241) plausibel; § 1000 ABGB: Ansprueche219 ergänzt, aber nicht Ausfolgung235 (Befund 5). Hashes selbst nicht neu berechnet (Automatik).

## Eigene Mutanten

* `#eval aufhebung227 .ausgedinge .offen 800000 0 .nein` (Kopie `/home/hsy/scratch/mut-review-p1222/T.lean`, nur Aufruf, keine Änderung am Code): Ergebnis `offen`, bestätigt Befund 1.
* Kein zweiter Mutant (die Werkzeug- und Handmutanten des Agenten decken die übrigen Definitionen ab).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Kein eigener Mutationslauf; Hash- und Zitatprüfung (Automatik); nur die ersten zehn Rechtssätze je Paragraph des Zwischenspeichers (so im Modul vermerkt), die Rechtssätze zu § 224 Abs 2 früherer Fassung nur als Kennzeichnung; Rekurs65/Saeumnis55a/Kosten74/Verteilung122/Rang215 als Bausteine nicht neu geprüft; ob 3Ob23/18f noch den alten § 224 Abs 2 anwandte (vom Agenten offen gelassen); Tests mit Fristen (`rekursfrist234_feiertag`: 10. 12. + 14 Tage = 24. 12. bleibt ohne Verschiebung, folgt aus `Rekurs65`, nicht aus Paket 12); Ablauf `lake build` und Linkprüfung (laut Bericht des Agenten gelaufen).
