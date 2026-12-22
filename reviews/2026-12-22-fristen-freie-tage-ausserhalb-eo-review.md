# Review PR #1260: Fristen außerhalb der EO an freien Tagen

Stand: Branch `pr-1260` (main enthalten), 22. 12. 2026. Nur gelesen. Kein Build, kein Gate, keine Mutation.
Pfade relativ zum Repository.

**Ergebnis:** K1: 0, K2: 4 (davon 1 schon vorher vorhanden), K3: 2, K4: 3.
Die Rechnungen der Fristenden stimmen, die Richtung stimmt, nirgends wird doppelt verschoben. Vor dem Merge zu ändern: K2.1 bis K2.3.

## Befunde

### K1 (falsches Rechtsergebnis)
Keine gefunden.

### K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2.1: 5 Ob 147/98y wird als Entscheidung für die Verschiebung ausgegeben.**
Stellen: `AustrianLawLean/MRG/VeraenderungErsatz.lean:178` und `:781`; `reviews/2026-12-22-fristen-freie-tage-ausserhalb-eo.md:31` und `:38`; `CORRECTIONS.md:23` (letzter Satz, im Zusammenhang der Verschiebung).
- `:781`: ‚am Karfreitag ist das `offen`; für die drei Jahre des § 16 Abs 8 stützt der OGH das auf das EuFrÜb (5 Ob 147/98y)‘.
- Bericht `:38`: ‚Dass jede dieser Fristen materiell ist und rückt, … Entschieden ist es nur für § 16 Abs 8 MRG.‘
- Entscheidungstext: »endet eine in Jahren ausgedrückte Frist an jenem Tag des letzten Jahres, der nach seiner Zahl dem Tag entspricht, an dem die Frist zu laufen beginnt (Art 4 Abs 2). Die Gesamtfrist ist dabei so zu berechnen, daß sie von Mitternacht des "dies a quo" bis Mitternacht des "dies ad quem" läuft (Art 3 Abs 1).«
- Art 5 kommt nicht vor. Der 1. 3. 1997 war ein Samstag, das Gericht verschiebt nicht. Entschieden sind Art 1, 3 und 4. Das sagt `AustrianLawLean/Grundlagen/Fristende.lean:110-113` selbst: ‚zu Art 3 und 4, nicht zu Art 5‘.

Vorschlag: überall ‚5 Ob 147/98y wendet das EuFrÜb (Art 3 und 4) auf die Dreijahresfrist an; zu einem freien Endtag entscheidet es nichts. Die Verschiebung ist auch hier eine Folgerung (1 Ob 55/13i, 7 Ob 157/07z).‘ PR-Text (‚Rechtslage‘) ebenso.

**K2.2: § 10 Abs 4 Z 3 MRG: behauptete Hemmung nach der Zurückstellung ergibt `nein`.**
`AustrianLawLean/MRG/VeraenderungErsatz.lean:450-456`, Beispiel `:465`.
- Docstring `:448`: ‚Ist eine Hemmung oder Unterbrechung behauptet, ist nach der Frist `offen`, was sonst `nein` wäre‘.
- Code: `(inFristMitHemmung …).und (.ofBool (Datum.le anzeige z))`. Nach `z` ist das immer `nein`; `:465` beweist es mit `true`.
- `CORRECTIONS.md:23` nennt als Ausnahmen nur §§ 9 Abs 1 und 12a Abs 8.
- Normtext § 10 Abs 4 Z 3: „binnen einer Frist von zwei Monaten ab Eintritt der Rechtskraft des Räumungstitels, bei früherer Zurückstellung des Mietgegenstandes jedoch spätestens mit der Zurückstellung.“ Auch die Zurückstellung ist der Endpunkt derselben Ausschlussfrist. Nichts trägt, dass ein Anerkenntnis (§ 1497 analog) sie nicht erfasst.

Vorschlag: Hemmung auf das Ganze anwenden (nach `z` mit Behauptung `offen`). Die Nicht-Verschiebung von `z` kann bleiben. Sonst die Ausnahme in Docstring und CORRECTIONS nennen und begründen.

**K2.3: § 14 Abs 4 EPG hat nicht den Wortlaut des § 57 EheG.**
`AustrianLawLean/EPG/Aufloesung.lean:99-101`: ‚Das Modell überträgt darum die Rechtsprechung zu § 57 EheG … wegen des gleichen Wortlauts auf § 16 Abs 2 und auf die Klagefrist des § 14 Abs 4‘.
- § 14 Abs 4 EPG: „Die Auflösungsklage nach Abs. 1 kann nur binnen eines Jahres erhoben werden.“
- § 57 Abs 1 EheG: „Das Recht auf Scheidung wegen Verschuldens erlischt, wenn der Ehegatte nicht binnen sechs Monaten die Klage erhebt.“
- § 14 Abs 4 entspricht § 40 Abs 1 und 2 EheG (Aufhebung: „Die Aufhebungsklage kann nur binnen eines Jahres erhoben werden.“).

Vorschlag: Der gleiche Wortlaut gilt nur für § 16 Abs 2. Für § 14 Abs 4 eine eigene Folgerung nennen (materiellrechtliche Klagefrist, Parallele § 40 EheG; Entscheidung weder zu § 14 EPG noch, per Volltextsuche ‚§ 40 EheG‘ mit Werktag/Sonntag, zu § 40 gefunden).

**K2.4 (schon vorher so, Funktion vom PR geändert): § 12a Abs 2 Satz 3 MRG sagt bei Befristung `nein`.**
`unwirksamkeitRechtzeitig`, `VeraenderungErsatz.lean:784`. Die Funktion kennt die Befristung nicht und antwortet nach drei Jahren `nein`.
- § 16 Abs 8 Satz 3: „Bei befristeten Hauptmietverhältnissen (§ 29 Abs. 1 Z 3) endet diese Frist frühestens sechs Monate nach Auflösung des Mietverhältnisses oder nach seiner Umwandlung in ein unbefristetes Mietverhältnis“.
- Der Docstring sagt ‚nicht berechnet‘; nicht berechnet darf nicht `nein` sein.

Vorschlag: Eingabe `befristet` (dann nach drei Jahren mindestens `offen`), oder eigene Aufgabe zusammen mit § 16 Abs 8 (Liste unten).

### K3 (fehlende Prüfung)

**K3.1: Hemmung nach Art 4 § 11 Z 2 Satz 3 an den verschobenen Tagen.**
`AustrianLawLean/ABGB/UebergangAbstammung2005.lean:255` (`inLetztenSechsMonaten` endet am rechnerischen Tag).
- „gehemmt, solange der zur Bestreitung Berechtigte innerhalb der letzten sechs Monate der Frist … gehindert ist“.
- Beginn 18. 9. 2004, rechnerisches Ende Sonntag 18. 9. 2005, Frist bis Montag 19. 9. Ein Hindernis am Montag ergibt `gehemmtAm = nein`, die Klage am Dienstag `nein`.

Vorschlag: diese Tage `offen`, mit Beispiel.

**K3.2: gehörige Fortsetzung (§ 1497 ABGB) fehlt ohne Hinweis.**
`klageStand`/`klageStand1111` (`ABGB/BestandGebrauch.lean:115`, `:305`), `recht936`, `rechtzeitigGeltendGemacht` (`KMG/Prospektverfahren.lean:211`), `unwirksamkeitRechtzeitig`: Die rechtzeitig eingelangte Klage ergibt `gewahrt`/`ja`.
- § 1497: „oder wenn er von dem Berechtigten belangt, und die Klage gehörig fortgesetzt wird.“
- Die Module wenden § 1497 jetzt analog an (Hemmung, Unterbrechung), nennen diese Voraussetzung aber weder als Annahme noch unter ‚Nicht modelliert‘.

Vorschlag: je Modul eine Zeile ‚Nicht modelliert‘.

### K4 (Text)

**K4.1:** `UebergangAbstammung2005.lean:249`: ‚(`plusJahre`, ohne § 902 ABGB, …)‘ widerspricht den geänderten Annahmen (‚§ 902 Abs 2 ABGB‘).

**K4.2:** `EheG/Scheidung.lean` Kopf (Rechtsprechung): ‚Darum gelten für ihr Ende § 903 …‘. RS0057228 ordnet nach dem Wort »materiellrechtliche Ausschlussfristen« an, dass »§ 1 des G vom 02.07.1947, BGBl 1947/193« anzuwenden ist (Nachfrist für nach Kriegsende abgelaufene Fristen). Nur das Wort ‚materiellrechtlich‘ trägt die Folgerung. Vorschlag: ein Halbsatz dazu.

**K4.3 (schon vorher):** `EPG/Aufloesung.lean:76-83` und `:112`: drei Materialien-Zitate stehen in „…“. Diese Form ist dem Normwortlaut vorbehalten, `zitate.py` sucht sie darum im RIS; die ErläutRV liegen auf parlament.gv.at. Ursache ist die Zitatform (CONTRIBUTING: Materialien in ‚…‘). Die Texte selbst habe ich nicht gegen parlament.gv.at geprüft.

## 1. Umgestellte Fristen

Alle sind materiellrechtlich; §§ 125, 126 ZPO und § 33 AVG sind nirgends einschlägig. 24. und 31. 12. sind nach ABGB/EuFrÜb keine freien Tage. Karfreitag ergibt `offen` (Verhalten des Bausteins, unverändert).

| Norm | Modul/Funktion | Art | Handlung, Adressat | Beginn | Länge | Von Hand geprüfter letzter Tag | Rückt | Beleg | Urteil |
|---|---|---|---|---|---|---|---|---|---|
| § 57 Abs 1 EheG | `verschuldensklageZulaessig` | Ausschlussfrist | Klage, Gericht | Kenntnis, Aufforderung | 6 M + Stillstand | Sa 10. 7. 2027 → Mo 12. 7.; Karfreitag 26. 3. 2027 | ja | RS0057228, 7 Ob 21/19t; Folgerung | richtig |
| § 57 Abs 2 EheG | ebenda | Höchstfrist | Klage | Eintritt | 10 J | Mi 5. 5. 2027; So 9. 5. 2027 → Mo | ja | Folgerung | richtig |
| § 14 Abs 4 EPG | `willensmangel` | Klagefrist | Klage | Entdeckung usw. | 1 J | Sa 18. 3. 2028 → Mo 20. 3.; 29. 2. → 28. 2. | ja | Folgerung | richtig, Begründung K2.3 |
| § 16 Abs 2 EPG | `verschuldensklageRechtzeitig` | wie § 57 | Klage | wie § 57 | 6 M, 10 J | Sa 10. 7. 2027 → Mo | ja | Folgerung | richtig |
| § 412 ABGB | `folge412` | Jahresfrist | Ausübung | Anlandung | 1 J | So 9. 5. 2027 → Mo | ja | Folgerung | richtig (vertretbar) |
| § 936 ABGB | `recht936` | Präklusivfrist | Klage auf Abschluss | bedungener Zeitpunkt | 1 J | Sa 18. 3. 2028 → Mo; Karfreitag 14. 4. 2028 | ja | 3 Ob 17/19z, RS0018817 | richtig |
| § 1097 ABGB | `klageStand`, `fristende1097` | Präklusivfrist | Klage | Zurückstellung | 6 M | 31. 8. 2027 → Di 29. 2. 2028; So 9. 5. 2027 → Mo | ja | 8 Ob 129/08s | richtig |
| § 1111 ABGB | `klageStand1111` | Präklusivfrist | Klage | Zurückstellung | 1 J | So 9. 5. 2027 → Mo | ja | RS0020483; Folgerung | richtig |
| § 1111, Vergleich | `inFrist1111` | Grenze der Rsp | Klage | Scheitern | 3 M | So 9. 5. 2027, Mo `offen` | offen | RS0020748 | richtig |
| Art 4 § 11 Z 1 BGBl I 58/2004 | `rechtzeitig` | Jahresfrist | Klage | Kenntnis usw. | 1 J | So 18. 9. 2005 → Mo; Karfreitag 14. 4. 2006 | ja | Folgerung | richtig, K3.1 |
| § 9 Abs 1 MRG | `zustimmungFingiert` | Erklärungsfrist | Ablehnung, Zugang beim Hauptmieter | Zugang der Anzeige | 2 M | So 9. 5. 2027 → Mo | ja | § 903; Folgerung | richtig |
| § 10 Abs 4 Z 1, 2 MRG | `anzeigeRechtzeitig` | Ausschlussfrist | Anzeige, Vermieter | Vereinbarung, Zustellung | 14 T | So 15. 3. 2026 → Mo; Karfreitag 26. 3. 2027 | ja | Folgerung | richtig |
| § 10 Abs 4 Z 3 MRG | ebenda | Ausschlussfrist | Anzeige | Rechtskraft | 2 M, längstens Zurückstellung | Fr 1. 5. 2026 → Mo 4. 5. | 2 M ja, Zurückstellung nein | Folgerung | richtig, Hemmung K2.2 |
| § 10 Abs 5 Z 1 MRG | `gerichtlichGeltendMachbar` | Bedingung mit Handlung | Namhaftmachung, Vermieter | Zurückstellung | 6 M | So 9. 5. 2027 → Mo | ja | Folgerung | richtig |
| § 12a Abs 2 S 1 MRG | `anhebungsbegehrenRechtzeitig` | Präklusivfrist | Begehren, Mieter | Anzeige | 6 M | So 9. 5. 2027 → Mo | ja | 5 Ob 79/02g (nur Unterbrechung) | richtig |
| § 12a Abs 2 S 3 MRG | `unwirksamkeitRechtzeitig` | Präklusivfrist | Antrag, Gericht/Gemeinde | Begehren | 3 J | Do 1. 3. 2029; So 9. 5. 2027 → Mo | ja | Folgerung (nicht 5 Ob 147/98y) | richtig, K2.1, K2.4 |
| § 12a Abs 8 MRG | `entscheidungGegenVermieterWirksam` | Bedingung | Veräußerung/Verpachtung | Rechtskraft | 1 J | So 9. 5. 2027, Mo `offen` | offen | nicht entschieden | vertretbar |
| § 22 Abs 7 KMG 2019 | `rechtzeitigGeltendGemacht` | Präklusivfrist | Klage | Angebotsende | 10 J | Sa 9. 5. 2037 → Mo; Karfreitag 3. 4. 2037 | ja | 8 Ob 14/19w, 8 Ob 26/16f | richtig |
| § 38 Abs 1 S 2 VersVG | `ruecktrittFiktion` | Klagefrist (Fiktion) | Klage auf Prämie | Fälligkeit | 3 M | So 9. 5. 2027 → Mo; Karfreitag 26. 3. 2027 | ja | RS0017550; Folgerung | richtig |
| § 95 EheG | `inJahresfrist95` | unverändert (nur Baustein) | Antrag/Anerkenntnis | Rechtskraft | 1 J | Verhalten gleich | ja | 2 Ob 636/90 | richtig |
| § 7 Abs 6 KMG | `gueltigBis` (nicht geändert) | Zeitablauf | keine | Billigung | 12 M | rechnerisch | nein | Lesart mit Gegenlesart | richtig |

## Antworten

**2. Richtung und Doppelanwendung.** Überall zugunsten dessen, der handeln muss (Kläger, Ablehnender, Anzeigender, Vermieter beim Begehren, Versicherer bei der Prämienklage). Aufrufer geben rechnerische Enden an den Baustein; keine zweite Verschiebung.

**3. Hemmung.** § 57: nur Abs 4 mit § 40 Abs 3 und 4, nicht § 1497 (7 Ob 21/19t, Wortlaut geprüft), nicht für die zehn Jahre: richtig. EPG über § 14 Abs 5: richtig. §§ 936, 1097, 1111, 412, § 12a Abs 2, KMG: Behauptung, nach Ende `offen` (8 Ob 129/08s, 5 Ob 79/02g): richtig. § 9 Abs 1 (Fiktion) und § 12a Abs 8 ohne Hemmung: vertretbar. § 38 VersVG ohne Hemmung: vertretbar, weil unter ‚Nicht modelliert‘ offen benannt; es bleibt aber eine Voreinstellung mit Ergebnis `ja` (Rücktritt), eine Eingabe wie in den anderen Modulen wäre gleichförmiger. Offen: K2.2, K3.2.

**4. Rechtsprechung.**
- 6 Ob 575/94: entschieden für § 569 ZPO iVm § 1114 ABGB, Ende Sonntag, § 903 Satz 3 auch auf gesetzliche Fristen. Trägt nicht Samstag, Art 5 oder Karfreitag. Der Diff zitiert es nicht.
- 2 Ob 636/90: entschieden, § 95 EheG, Sonntag, § 903 analog.
- 5 Ob 147/98y: EuFrÜb Art 1, 3, 4; kein freier Endtag (K2.1).
- 5 Ob 79/02g: entschieden, § 1497 analog für § 12a Abs 2 (Anerkenntnis). Zu § 16 Abs 8 Verweis auf frühere Rechtsprechung. Zitat stimmt.
- 8 Ob 129/08s: § 1097 Präklusivfrist, Hemmung/Unterbrechung analog; Zitat stimmt.
- 7 Ob 21/19t: entschieden, kein § 1497 bei § 57; Zitat stimmt.
- 3 Ob 17/19z (Zurückweisung): Dringen durch Klage auf Abschluss; Zitat stimmt.
- 8 Ob 14/19w, 8 Ob 26/16f: § 22 Abs 7 (§ 11 Abs 7 aF) als Präklusivfrist; nichts zum freien Tag.
- 1 Ob 55/13i, 7 Ob 157/07z: allgemeiner Grundsatz für materiellrechtliche Fristen (Fälle mit Sonntag; Samstag nur im Grundsatz). Darauf ruhen die Folgerungen, nicht auf 6 Ob 575/94.
- 5 Ob 147/98y ausgenommen: eigene Volltextsuche (Justiz; Norm mit Werktag, teils Sonntag, Karfreitag, Vergleichsverhandlungen, Hemmung) zu §§ 57, 40 EheG, 936, 1097, 1111 ABGB, 9, 10, 12a MRG, 38 VersVG, 22 KMG: keine Entscheidung zu einem freien Endtag, keine Gegenstimme. Ein Treffer (OLG Wien 7 Ra 57/04k, § 1111 und ‚Sonntag‘) betrifft die Frage nicht. Alte Gegenansicht RS0017546 bleibt, im Diff benannt.

**5. Übergangsrecht.** Vor 2000 sind die vier Tage nach dem Ende `offen`; das deckt auch die Zeit vor dem EuFrÜb (28. 4. 1983) und vor der Samstagsregel 1961 vorsichtig ab (dort eher `offen` als nötig, nie falsch `ja`). Die Beispiele vor 2000 passen. §§ 10, 12a MRG, KMG 2019, Art 4 BGBl I 58/2004: keine Fälle, für die die Verschiebung nicht gälte. Die 5-Jahres-Frist alter KMG-Ansprüche steht unter ‚Nicht modelliert‘. `GmbHG.Uebergang1980` ist nicht berührt.

**6. MRG.** §§ 9 Abs 1, 10 Abs 4: Tatbestand richtig erfasst. § 12a Abs 8 ‚bis zum nächsten Werktag offen‘: begründet (Bedingung der Bindung, keine Erklärungsfrist; EuFrÜb Art 5 spricht von Fristen, vor deren Ablauf eine Handlung vorzunehmen ist, die Veräußerung ist eine, entschieden ist nichts).

**7. Aufrufer.** Signaturen nachgezogen, soweit per Suche feststellbar (`EPG`, `Faelle/EingetragenePartnerschaft`, `EO/Ehewohnung382j` über `inJahresfrist95`). `Fragen`, `Faelle`, `Pruefungen` und `site` verwenden die übrigen geänderten Definitionen nicht; kein Fristtag der Webseite ändert sich. Faelle Frage 2: Ende Mo 10. 7. 2028, Ergebnisse gleich.

**8. CORRECTIONS.md.** Neun Zeilen, alle geänderten veröffentlichten Ergebnisse erfasst, §§ 9 und 10 MRG inbegriffen. Zu korrigieren: MRG-Zeile (K2.1, K2.2). Modultabelle richtig, keine lokalen Pfade im Bericht.

**9. Umkehrschlüsse, Voreinstellungen.** Neue Eingaben `hemmungBehauptet` ohne Voreinstellung. `nein` statt offen: K2.2, K2.4. Gleichnamiger Satz `verschuldensklage_nach_zehn_jahren_nie` in zwei Namensräumen (schon vorher). Sätze ohne Rechtsgehalt: keine neuen Befunde. Materialien-Zitate: K4.3.

**10. Werkzeuge.** `stellen.py --streng` (geänderte Module): 50/50 Absätze, 124/124 Sätze, 0 Fehler. `hinweise.py`: 0 Fehler, 3 Hinweise zu unverändertem Text. `zitate.py --offline`: 3 Zitate nicht gefunden (K4.3), 145 Dokumente ohne Text im Zwischenspeicher, diese Teile also ungeprüft. `check_sources.sh --ohne-tests`: in Ordnung. `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (eine in `KMG/Prospektverfahren`, `ruecktrittRechtzeitig`, nicht Teil des PR).

## 6. Liste: nicht Teil dieses PR

| Stelle | Urteil | Grund |
|---|---|---|
| § 16 Abs 8 MRG, `MRG/Mietzins.ueberpruefungRechtzeitig` (`:364`) und `BestimmungenBestehendeMietvertraege.ueberpruefungNachAnhebung` (`:292`) | **falsch** (main rechnet sicher falsch) | `≤ 36` vollendete Monate (`monateZwischen`): Begehren 15. 1. 2020, Antrag 14. 2. 2023 ergibt 36, also `true`; die Frist endete am 16. 1. 2023 (15. 1. war Sonntag). Ebenso `≤ 6` nach Auflösung. §§ 45, 46, 46a sind betroffen, und `unwirksamkeitRechtzeitig` sagt für dieselbe Regel nun etwas anderes. |
| § 13 PHG, `PHG/Haftung.erloschen` | **falsch** (bis knapp einen Monat) | Monatsnummern: Klage nach dem Jahrestag im selben Monat gilt als rechtzeitig. Als Annahme (2) ausgewiesen; hängt an `Fragen/Produkthaftung`. |
| § 25 Abs 3 GSpG, `GSpG/Spielbank.klagefristGewahrt` | **falsch** bei vollendeten Monaten | `≤ 36` lässt bis zu einem Monat zu viel zu; „innerhalb von drei Jahren nach dem jeweiligen Verlust“. |
| §§ 200 Abs 1 Z 5, 201 Abs 1 Z 1 ABGB, `ABGB/AdoptionEnde` | **falsch** an den Grenzen (ausgewiesene Vereinfachung) | `≤ 60` und `≤ 12` ganze Monate lassen bis zu einem Monat zu viel zu. |

## Nicht geprüft

- Kein Build, kein Gate, keine Mutation; die Mutationszahlen und `--wfail` des Autors sind nicht nachgeprüft.
- `zitate.py` nur offline.
- Kommentarliteratur; VwGH, VfGH; 2 Ob 15/65, RS0017546, RS0017550, RS0020748 und RS0018817 nicht erneut im Volltext bzw. Wortlaut.
- Art 4 § 11 BGBl I 58/2004 nur am Wortlaut im Modulkopf, nicht neu vom RIS geholt.
- Die Fristtabellen rechnen auf den Beispielen der Module und Stichproben, nicht auf allen Kalendertagen.
