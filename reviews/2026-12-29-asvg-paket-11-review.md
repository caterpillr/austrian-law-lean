# Review ASVG, Paket 11 (§§ 292 bis 314a), Branch `asvg-11`, Commit 7782f31c3

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut, keine Mutation, kein Gate.

**Zahl je Klasse: K1 4, K2 4, K3 5, K4 0**

`vorpruefung.py`: 2 Hinweise (`sozialerZuschuss`, `geistlicheZahlungsfrist` ohne Übersicht; beide begründet). `stellen.py --streng` (5 Module) 0 Fehler, 0 Warnungen; `stellen.py` 0 Fehler; `hinweise.py` 0/0; `zitate.py --offline` OK; `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` kein Treffer in den neuen Dateien.

## K1 (falsches Rechtsergebnis)

### K1-1 Bonus ohne „eigene Pension“
`ASVG/Pensionsbonus299a.lean`, `bonus`, `bonusEigen`, `bonusPaar`; `Fragen/Ausgleichszulage.lean` (`frage_bonus_lange_gearbeitet`); `site/beitraege/befunde/ASVG-11.md` und `betraege/ASVG-11.md`.
§ 299a Abs 1, 3, 5: „zur Ausgleichszulage nach § 293 Abs. 1 lit. a sublit. bb [Abs 5: aa] oder zur Pension aus eigener Pensionsversicherung ein Bonus“.
Die Funktion hat dafür keine Eingabe: Wer eine Witwen-, Witwer- oder Waisenpension bezieht und 360 Monate erworben hat, bekommt `hoehe`. Frage („eine kleine Pension“) und die Beträge-Zeile nennen die Bedingung auch nicht.
Vorschlag: Eingabe Pensionsart (ohne Vorgabe), sonst `keiner`; Satz dazu; in Frage, Befund und Beträge-Zeile „eigene Pension“.

### K1-2 „Zahlt er nichts, fließt Ihnen daraus auch kein Einkommen zu“
`Fragen/Ausgleichszulage.lean`, `frage_unterhalt_frueherer_mann`; Docstring von `unterhaltImNettoeinkommen`.
OGH 10 ObS 78/15s (Entscheidungstext geladen): „Die Hinzurechnung erfolgt entweder nach den tatsächlichen (oder rechtsmissbräuchlich nicht realisierten) Unterhaltsflüssen oder … pauschal gemäß § 294 ASVG“.
Das ist eine falsche Entwarnung: Wer etwa auf durchsetzbaren Unterhalt rechtsmissbräuchlich verzichtet, dem wird er angerechnet.
Vorschlag: Satz ersetzen („Verzichten Sie missbräuchlich auf Unterhalt, kann er trotzdem angerechnet werden.“), Rechtsprechung im Kopf, Eingabe „rechtsmissbräuchlich nicht geltend gemacht“.

### K1-3 `anspruch` sagt `ja` aus bloß notwendigen Bedingungen
`ASVG/AusgleichszulageAnspruch.lean`, `anspruch` (@key p292/abs1).
§ 292 Abs 1: „nach Maßgabe der Bestimmungen dieses Abschnittes Anspruch“. Abs 2: „auch das gesamte Nettoeinkommen des (der) im gemeinsamen Haushalt lebenden Ehegatten … zu berücksichtigen“. § 293 Abs 4: bei zwei Pensionen im gemeinsamen Haushalt „besteht der Anspruch auf Ausgleichszulage bei der Pension, bei der er früher entstanden ist“.
`anspruch 90000 0 0 135157 ja = ja` gilt für beide Ehegatten; ein Partnereinkommen kommt in der Signatur nicht vor (nur im Vermerk zu Abs 2, „Eingabe im Nettoeinkommen“), der Richtsatz ist frei.
Vorschlag: nur `nein` oder `offen`; oder Eingaben für Partnereinkommen und § 293 Abs 4 (ohne Vorgabe) und erst dann `ja`.

### K1-4 Angehörige: `gewaehrung` sagt `nein`, § 301 Abs 2 erlaubt
`ASVG/PensionRehabilitation300.lean`, `aufgabenbereich`, `gewaehrung` (@key p301/abs1/satz2), Satz `asvg_reha_nie_anspruch`.
§ 301 Abs 2: Die Träger „können … auch Angehörigen (§ 123) … oder Beziehern von Waisenpensionen …, die an einer … Behinderung leiden, Maßnahmen der Rehabilitation gemäß § 302 Abs. 1 Z. 1 und § 304 gewähren“.
`gewaehrung .angehoerige .klinik ja = nein` ist bewiesen, `angehoerigenReha .klinik ja ja = offen` auch. Zwei Funktionen beantworten dieselbe Frage verschieden, die erste falsch.
Vorschlag: `gewaehrung` für Angehörige aus `angehoerigenReha` definieren (Eingaben durchreichen) oder `.angehoerige` aus `Person` nehmen.

## K2

### K2-1 § 294: Pauschale ohne die Voraussetzung „Unterhaltsanspruch“
`zurechnung`, `anrechnung`, Befund „Elternunterhalt“, `site/beitraege/befunde/ASVG-11.md` Punkt 1.
§ 294 Abs 1: „sind Unterhaltsansprüche des Pensionsberechtigten gegen … die Eltern, sofern …“. „gleichviel ob“ bezieht sich auf die Erbringung, nicht auf den Anspruch. OGH 10 ObS 78/15s Pkt 4.1: „Es muss sich um gesetzliche Unterhaltsansprüche des Pensionsberechtigten handeln“ (auch Naturalunterhalt zählt, Pkt 4.2).
Befund („Leben Sie mit Ihren Eltern zusammen, wird pauschal … angerechnet“) und Funktion kennen die Bedingung nicht.
Vorschlag: Eingabe „gesetzlicher Unterhaltsanspruch besteht“ als `Wertung`; Befund: „Haben Sie gegen Eltern, mit denen Sie leben, einen Unterhaltsanspruch …“.

### K2-2 `unterhaltImNettoeinkommen` trägt `@key p292/abs3/satz1`, rechnet ihn aber nicht
§ 292 Abs 3: „die Summe sämtlicher Einkünfte in Geld oder Geldeswert nach Ausgleich mit Verlusten und vermindert um die gesetzlich geregelten Abzüge“. Die Funktion gibt ihre Eingabe oder 0 zurück. Auch `anrechnung` rechnet das Vierzehntel nicht (gibt den Jahreszufluss zurück, Test mit 140000 ohne Teilung).
Vorschlag: Satz 1 auf `@nicht-modelliert`; in `anrechnung` das Vierzehntel als Zahl ausgeben (etwa `Rat`).

### K2-3 Frage zur Reha: Pensionisten fehlen beim Übergangsgeld
`frage_wovon_waehrend_reha`: „Rehabilitations- oder Umschulungsgeld gehen vor. Steht keines zu, gibt es Übergangsgeld“. Für Pensionisten gibt es keines (RS0116252; die Funktion sagt selbst `nein`). Der Satz ist durch den Theorem nur für `pensionist = false` gedeckt.
Vorschlag: „Beziehen Sie keine Pension und steht keines zu, …“.

### K2-4 `erstattungsPflicht` verallgemeinert den Schlussteil
§ 308 Abs 3: Erstattung auch ohne Überweisungsbetrag, „weil der Dienstgeber keinen Versicherungsmonat anrechnet“. Die Funktion `antrag && (x || !x)` sagt bei jedem Grund des Nichtleistens `true`; der zweite Parameter ist eine Tautologie.
Vorschlag: Eingabe Grund (geleistet / nicht geleistet, weil nichts angerechnet / anderer Grund → offen).

## K3

### K3-1 Rückzahlung des Erstattungsbetrags mit Frist nicht gerechnet
§ 311 Abs 3 Satz 2: Dienstnehmer:innen oder Hinterbliebene „können innerhalb der im § 312 angegebenen Frist einen Erstattungsbetrag (§ 308 Abs. 3) … an den Versicherungsträger zurückzahlen“; § 312 Abs 1: 18 Monate nach dem Ausscheiden, bei Pensionsantrag „unverzüglich“, Abs 2: bis zum 61. Monat. Die Vermerke „p311“, „p312“ („Verrechnung zwischen Dienstgeber und Träger“) tragen dafür nicht: Es ist ein Recht der versicherten Person, das verfallen kann. Gehört ins Modul und auf die Fristen-Seite.

### K3-2 § 298 Abs 2 nirgends gerechnet
„Kommt der Pensionsberechtigte der Aufforderung … innerhalb von zwei Monaten nach ihrer Zustellung nicht nach, so hat der … Träger die Ausgleichszulage … zurückzuhalten.“ `ASVG/Meldungen.lean` vermerkt Abs 2 als nicht modelliert; der Paketbericht sagt „Meldepflicht (§ 298) … stehen schon“ (gilt nur für Abs 1).

### K3-3 `unterbringungsgeld` ohne den Ausschluss des § 307f
`unterbringungsgeld true true _` gibt auch Bezieher:innen einer eigenen Pension Familien- oder Taggeld; der Ausschluss („werden Pensionisten aus eigener Versicherung … nicht gewährt“) steht nur in der getrennten `unterbringungsgeldAusgeschlossen`.
Vorschlag: zusammenführen.

### K3-4 RS0117386 fehlt in Paket 11
`PensionRehabilitation300` nennt RS0084894 („keinen Bescheid“) und RS0108711, aber weder RS0117386 (bei Pflichtleistungen ohne Rechtsanspruch Klage wegen gesetzwidriger Ermessensübung; steht in `RehaKur154a`) noch eine Spannung. Ein Widerspruch liegt nicht vor: RS0108711 betrifft Kuren (keine Pflichtleistung), RS0084894 die Reha als Pflicht mit Ermessen ohne Bescheid; RS0117386 ergänzt den Rechtsschutz dafür. Ohne ihn liest man aus RS0084894, es gebe keinen. Vorschlag: im Kopf mitzitieren und abgrenzen.

### K3-5 „Ja“ der ersten Frage nicht durch den Satz gedeckt
`frage_zuschlag_kleine_pension` belegt nur die Differenz (`hoehe`) und den Antragsbeginn, weder `anspruch` noch dass beim Pensionsantrag von Amts wegen geprüft wird. Ebenso belegt `frage_jahresausgleich` nichts zum Antragsort (unkritisch). Vorschlag: nach K1-3 die Anspruchsfunktion mit allen Eingaben in den Satz nehmen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| anspruch | § 292 Abs 1 | K1-3 |
| aufenthaltsverfahren | § 292 Abs 14 | stimmt |
| unterhaltImNettoeinkommen | § 292 Abs 3, 4 lit e | K1-2, K2-2 |
| hundertsatzPromille, zurechnung | § 294 Abs 1, 2 | Formel stimmt; K2-1 |
| anrechnung | § 294 Abs 3 | Bedingungen stimmen; K2-2 |
| partnerEinkommen | § 294 Abs 4 | stimmt |
| verwaltungshilfeErlaubt | § 297 | stimmt |
| hoehe | § 296 Abs 1 | stimmt |
| beginnBeiAntrag, anspruchsende, herabsetzungWirksam | § 296 Abs 2 | stimmt |
| erhoehungVonAmtsWegen, neufeststellung, aufrechnung | § 296 Abs 2 S 7, 3, 4 | stimmt |
| jahresausgleich* | § 296 Abs 5 bis 7 | stimmt (Lesart zu Z 3 offengelegt) |
| betraege | § 299a Abs 9 | stimmt; 2027 gegen BGBl. II Nr. 386/2026 alle sechs Werte bestätigt, 2026 gegen die RIS-Anmerkung |
| beitragsmonate, gesamteinkommen | § 299a Abs 7, 8 | stimmt (12/60, ohne Überschneidung als Annahme) |
| bonusEigen, bonusPaar, bonus | § 299a Abs 1 bis 6 | Grenzen, ≤, 360/480 stimmen; K1-1 |
| zuPension, steuerbefreit | § 299a Abs 6 S 2, 10 | stimmt |
| aufgabenbereich, gewaehrung | §§ 300, 301 | K1-4 |
| angehoerigenReha, beruflicheMassnahmen | §§ 301 Abs 2, 303 | stimmt |
| zustaendig, anspruchGegenKrankenkasse, zuzahlung*, zuzahlungsTage | § 302 | stimmt |
| sozialerZuschuss, foerderHoechstbetrag | § 304 | stimmt |
| uebergangsgeldDemGrunde, abWoche27 | § 306 Abs 1 | stimmt (Tag 182 offen); K2-3 nur Text |
| berechnungsgrundlage, mindestens, auszahlung, Beiträge | § 306 Abs 2 bis 6 | stimmt |
| aufNotstandshilfe, pensionWaehrendReha, versagung | §§ 306a, 307, 307b | stimmt (§ 306a nicht eigens nachgelesen) |
| gesundheitsvorsorge, kur* | § 307d | stimmt |
| unterbringungsgeld, Ausschluss, Bemessung | §§ 307e, 307f | K3-3 |
| vertrauensperson, gutachtenWochen | §§ 307g, 307h | stimmt |
| ueberweisungsbetrag, nachAbs1a | § 308 Abs 1, 1a | stimmt |
| erstattung* | § 308 Abs 3 | K2-4 |
| hoeherversicherungAn, beurlaubung, grundlageProzent, stichtag, zugeordnet | § 308 Abs 3a bis 8 | stimmt |
| anspruecheAusMonat, leistungswirksamAb | §§ 310, 313 Abs 2 | stimmt |
| Geistliche (Fälligkeit, Betrag, Frist) | § 314 | stimmt |

Fristen-Zeile Jahresausgleich und Beträge-Werte stimmen (Beträge: K1-1 beim Wortlaut). § 296 Abs 5: freier 31. März offen, vertretbar.

## Übersichtsseiten (Vorschläge)
* Fristen: Rückzahlung des Erstattungsbetrags, 18 Monate nach dem Ausscheiden bzw. unverzüglich (§§ 311 Abs 3, 312).
* Fristen oder Meldepflichten: Aufforderung zur Meldung bei Ausgleichszulage, zwei Monate (§ 298 Abs 2).

Zuzahlung bei Reha steht schon auf der Beträge-Seite.

## Stichprobe „behobener“ Funde
Entfällt: Der mitgelieferte Bericht nennt keine früheren Funde. `stand/` ist neu angelegt.

## Nicht geprüft
Kein Bau, keine Mutation, kein Gate, kein Link-Check. VwGH und VfGH nicht abgefragt. Von der Rechtsprechung habe ich nur 10 ObS 78/15s im Text und RS0084870 als Rechtssatz geprüft, die Trefferlisten zu §§ 294, 299a, 306 nur überblickt; die übrigen zitierten Sätze nicht gegen das Dokument verglichen (`zitate.py --offline` ohne Fehler). Vorfassungen, § 726 und § 357 ASVG (Fristenrecht) nicht verglichen.

## Zur PAKET.md
Die Funde gehen nicht auf fehlende Regeln zurück: notwendige Bedingungen, zwei Funktionen zur selben Frage, Eingabe-Rückgabe, Scheinparameter und tragfähige Vermerke stehen alle darin; höchstens „Personenkreis/Leistungsart einer Rechtsfolge als Eingabe“ könnte deutlicher sein.
