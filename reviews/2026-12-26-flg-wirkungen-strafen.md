# Review Flurverfassung K, OÖ, Bgld: Wirkungen, Agrargemeinschaften, Teilung, Fristen, Strafen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Unabhängiger zweiter Leser. Geprüft: `Flurverfassung/Belastungen.lean`, `KtnFLG/Wirkungen.lean`, `OoeFLG/Wirkungen.lean`,
`BgldFLG/Wirkungen.lean`, `Fragen/FlurverfassungWirkungen.lean`. Zuerst Gesetzestext, Fragen und Signaturen gelesen, dann die Modelle. Nichts
gebaut; die Beispiele sind am Code von Hand nachgerechnet. Stand: 26. 12. 2026.

## K1: falsches Rechtsergebnis

### K1-1 Burgenland: Subsidiarität fehlt bei § 106 Abs 2
`AustrianLawLean/BgldFLG/Wirkungen.lean` `strafrahmen`, `bgld_gericht_bleibt_uebertretung`, Lesart ‚Gerichtliche Ahndung‘ und Befund ‚Keine Subsidiarität‘.
„unbeschadet einer allfälligen strafgerichtlichen Ahndung“ steht nur im Strafsatz des § 106 Abs 1. Abs 2 ist ein eigener Tatbestand mit eigener
Strafdrohung („… wird mit einer Geldstrafe bis zu 73 Euro oder Arrest bis zu zwei Wochen bestraft“) und sagt dazu nichts. Dort gilt also
§ 22 Abs 1 VStG, wie es das OÖ-Modul selbst anwendet.
Fall: `strafrahmen ⟨2026,12,26⟩ .stoerung true` gibt `some ⟨7300, 14⟩` (etwa eine Sitzungsstörung, die zugleich gerichtlich strafbar ist).
Richtig wäre: keine Verwaltungsübertretung. Der Satz „für jeden Tatbestand“ beweist damit das Falsche; der Beweis ist `rfl`, weil der Parameter
nicht gelesen wird.
Vorschlag: eigener Ausgang `gerichtlich` für `.stoerung` und `.pflichtverletzung`; Satz, Befund, Lesart und Prüfblatt (Zeile VStG § 22) auf Abs 1 beschränken.

### K1-2 Kärnten: Wiederherstellung auch bei Pachtvertrag oder dinglichem Recht
`AustrianLawLean/KtnFLG/Wirkungen.lean` `folge`.
§ 6 Abs 3 Satz 1 nennt Änderungen, Anlagen, Pachtverträge und dingliche Rechte (alle unberücksichtigt). Satz 2: „Hindern solche **Änderungen oder
Anlagen** die Zusammenlegung, so hat die Agrarbehörde die Herstellung des früheren Zustandes … zu verfügen.“ Verträge und Rechte fehlen dort.
Fall: entgegen lit c geschlossener Pachtvertrag, der die Zusammenlegung hindert: `folge ⟨2026,12,26⟩ true .ja = some (some .wiederherstellen)`;
richtig ist nur `unberuecksichtigt`. Die Funktion hat keine Eingabe für das Vorhaben und kann beides nicht trennen.
Vorschlag: `Vorhaben` als Eingabe.

### K1-3 Burgenland: die „Verlängerung“ kann die Sechswochenfrist verkürzen
`AustrianLawLean/BgldFLG/Wirkungen.lean` `vorkaufRechtzeitig` (und damit `vorkaufAusgeuebt`).
§ 57 Abs 1: „Die Frist von sechs Wochen kann auf Antrag von der Agrarbehörde aus wichtigem Grund in angemessener Weise **verlängert** werden.“
`verlaengertBis` ersetzt das Ende ungeprüft.
Fall: Anzeige 13. 11. 2026, Erklärung 20. 12. 2026, `verlaengertBis = some ⟨2026,12,1⟩`: Ergebnis `some .nein`, ohne Verlängerung `some .ja`.
AGENTS.md: Sagt der Text „verlängert sich“, darf keine Lesart die Frist verkürzen.
Vorschlag: Ende = späterer Tag von `anzeige + 42` und `d` (oder `none` bei `d` davor); Grenzbeispiel.

## K2: Umkehrschluss, unehrlicher Typ, Widerspruch

### K2-1 `erlischt_gdw` widerspricht der im Modul zitierten Rechtsprechung
`AustrianLawLean/Flurverfassung/Belastungen.lean` `schicksal`, `erlischt_gdw` („erlischt genau dann, wenn … nicht notwendig ist“).
VwGH 89/07/0072: »Eine ersessene, aber im Zusammenlegungsplan nicht ausdrücklich aufrechterhaltene Dienstbarkeit erlischt mit der Rechtskraft
des Zusammenlegungsplanes.« VwGH 98/07/0047 (X01): erlöschen, »wenn sie nicht ausdrücklich aufrecht erhalten oder neu begründet werden«.
Fall: notwendige Wegedienstbarkeit, im rechtskräftigen Plan nicht genannt: sie erlischt; `schicksal … true .ja` gibt `aufrechtZuhalten`, und der
Satz sagt, sie erlösche nicht. `aufrechtZuhalten` ist nur die Pflicht der Behörde, nicht der Rechtszustand nach Rechtskraft.
Vorschlag: Eingabe ‚im Plan ausdrücklich aufrechterhalten oder neu begründet‘, mindestens aber Satz und Docstring auf die Pflicht der Behörde
umformulieren und den Punkt in den Befunden nennen.

### K2-2 Titel außerhalb des § 480 ABGB: der Text schweigt nicht
Ebenda, `schicksal` (`.ungeregelt`) und Lesart ‚Titel des § 480 ABGB‘.
Abs 1 erfasst nur Dienstbarkeiten und Reallasten auf einem § 480-Titel; Abs 2: „**Andere** Belastungen und Eigentumsbeschränkungen bleiben
aufrecht.“ Eine Dienstbarkeit auf anderem Titel (etwa durch Bescheid begründet) ist eine andere Belastung.
Fall: `schicksal .dienstbarkeitOderReallast false .nein = .ungeregelt`; nach dem Wortlaut `bleibt`. Die Lesart zitiert nur Abs 1.
Vorschlag: `bleibt`, oder in der Lesart begründen, warum Abs 2 nicht greift.

### K2-3 OÖ § 37 Abs 2: Schweigen wird zu `nein`
`AustrianLawLean/OoeFLG/Wirkungen.lean` `absonderungZuErteilen`.
„Die Bewilligung ist … zu erteilen, wenn …“ ordnet nichts für den Fall an, dass die Bedingung fehlt. `absonderungZuErteilen false .ja .nein = .nein`.
Beim gleich gebauten § 38 gibt `walzendeZuErteilen .nein = none`, beim Bgld. § 56 Abs 2 `zuGenehmigen` ebenfalls `none`.
Vorschlag: wie § 38 (`Option`), oder im Docstring klar „`nein` heißt nur: keine Pflicht aus Abs 2“.

### K2-4 Kostenantrag vor der Zustellung gilt als rechtzeitig
`KtnFLG.Wirkungen.kostenantragRechtzeitig`, `BgldFLG.Wirkungen.kostenantragRechtzeitig`.
„binnen zwei Wochen **nach** Zustellung der Zahlungsaufforderung“. `kostenantragRechtzeitig ⟨2026,12,11⟩ ⟨2026,12,1⟩ = some true`.
Die Rücktritts- und Vorkaufsfunktionen derselben Module geben für diesen Fall `offen`.
Vorschlag: `none` (oder `Wertung`) für `antrag < zustellung`, mit Beispiel.

### K2-5 Kärnten § 6 Abs 3: offene Frage verschluckt die feststehende Folge
`KtnFLG.Wirkungen.folge`: bei `hindert = .offen` kommt `some none`. Satz 1 (unberücksichtigt) steht aber unabhängig davon fest; offen ist nur die
Wiederherstellung. AGENTS.md: Feststehend schlägt offen. Vorschlag: eigener Ausgang ‚unberücksichtigt, Wiederherstellung offen‘ (zusammen mit K1-2).

## K3: überzogene Behauptungen, nicht Erklärtes

### K3-1 Prüfblatt: zwei als „no effect“ geführte Bestimmungen wirken auf modellierte Funktionen
Prüfblatt (Arbeitsstand, nicht Teil des Repos), nachgelesen: Oö § 90, Oö §§ 29 und 30, Bgld § 45.
* **Bgld § 45 Abs 3:** „Die Flurbereinigungsübereinkommen bedürfen keiner auf Landesgesetzen beruhenden Genehmigungen.“ Anders als K § 46 Abs 4
  („auf **anderen** Landesgesetzen“) nimmt der Wortlaut das FLG nicht aus. Fall: Verkauf von 5 000 m² Gemeinschaftsgrund in einem beurkundeten
  Übereinkommen: `BgldFLG.Wirkungen.genehmigungNoetig … .veraeusserung 5000 = some true`. Mindestens als Annahme oder unter ‚Nicht modelliert‘
  nennen (ob § 55 erfasst ist, ist Auslegung).
* **Oö § 90 Abs 4:** verlangt für Parteienübereinkommen über agrargemeinschaftliche Grundstücke eine eigene Genehmigung mit eigenen
  Versagungsgründen; das ist mehr als „Bindung von Erklärungen“ und berührt die Aussagen zu § 36 (`versagenErlaubt`). In den Modulkopf aufnehmen.
* Oö §§ 29 und 30: Einstufung ‚nicht modelliert‘ ist vertretbar; der Modulkopf sollte die Flurbereinigung nennen.

### K3-2 Notwendige Bedingung als „zulässig“ oder „trägt“
`BgldFLG.sonderteilungZulaessig` (§ 62 Abs 2: „darf nur eingeleitet werden, wenn“) gibt `ja`, ohne Antrag (Abs 2 Satz 1) und wirtschaftliche
Voraussetzungen (§ 61); `KtnFLG.einzelteilungZulaessig` prüft nur die Mehrheit, nicht § 65; `BgldFLG.versagungWegenErwerbTraegt` gibt `true` bei
„kann … nur dann versagt werden, wenn“. Vorschlag: Namen auf die geprüfte Voraussetzung stellen (etwa `…MehrheitErreicht`,
`preisbedingungErfuellt`).

### K3-3 Ausgelassenes steht nicht unter ‚Nicht modelliert‘
* K § 4 Abs 1 lit b (Ausscheidung samt Antragsgrenze nach Abs 2); der Kopf nennt § 4 ganz.
* K § 5 Abs 2 (Abschluss begonnener Maßnahmen und Kostenumlage, Pflicht).
* K § 66 Abs 1 Satz 2 und 3 (Sonderteilung: Antrag der Ausscheidenden genügt).
* Bgld § 6 Abs 1, Versagungsmaßstab („zu versagen, wenn … beeinträchtigen könnte“); K und OÖ haben dafür `versagen`, Bgld nicht.
* Bgld § 57 Abs 1: VwGH 2002/07/0005 (X06) verlangt für die Erklärung nach außen Obmann und Stellvertreter gemeinsam; `vorkaufAusgeuebt` setzt
  eine wirksame Erklärung voraus, ohne das zu sagen.

### K3-4 Befunde und Allaussagen
* OÖ-Befund ‚Strafe in drei Ländern verschieden‘: Der Rahmen ist in Kärnten und Burgenland (Abs 1) gleich (2 200 Euro, sechs Wochen);
  `ooe_strafrahmen` beweist nur Oberösterreich.
* OÖ: „die Belastung braucht die Genehmigung in jeder Größe“ (Befund) und `frage_ooe_belastung` („immer“) haben keinen Allsatz, nur 1 und 50 m².
  Kärnten hat dafür `belastung_immer_genehmigung`.

## K4: kleinere Unschärfen

* `OoeFLG.Lage.angeordnet` ist ein Bool für alle vier Ziffern; § 6 Abs 1 lässt anordnen, „soweit … erforderlich“. Ordnet die Verordnung nur Z 1
  an, sagt das Modell auch für Z 2 bis 4 `true`. K und Bgld führen die Buchstaben getrennt.
* Kärnten-Kopf, VwGH 82/07/0179: Der Rechtssatz betrifft Jagdpachtverträge. „Verpachtungen sind im Modell kein Geschäft nach § 50“ geht weiter;
  als Analogie oder Lesart kennzeichnen.
* `KtnFLG.genehmigungNoetig` fragt nicht, ob das Grundstück einbezogen ist (§ 6 Abs 1 lit a), auch nicht als Annahme im Kopf; OÖ hat die Eingabe.
* `frage_bgld_vorkauf`: „Nein“ gilt nur ohne Verlängerung durch die Agrarbehörde (§ 57 Abs 1); die Annahme fehlt in der Antwort.

## Ohne Befund

Flächenschwellen (2 000 und 1 000 m²), Mehrheiten (mehr als die Hälfte, mehr als zwei Drittel, mindestens zwei Drittel, mindestens ein Viertel),
Strafbeträge und Tage. Grenztage nachgerechnet: 1. 1. 2026 + 30 = Sa 31. 1., Ende Mo 2. 2.; 11. 12. 2026 + 14 = 25. 12., Ende Mo 28. 12.;
13. 11. 2026 + 42 = 25. 12., Ende Mo 28. 12.; 2020: 6. 3. + 14 = Fr 20. 3., 7. 3. + 14 = Sa 21. 3. Die wörtlichen Rechtssätze in »…«
(89/07/0072, 2009/07/0200, 2009/07/0040, 82/07/0179) stimmen mit den gespeicherten Ausgaben überein. Zwei Abfragen wiederholt (OÖ § 36: 0
Treffer; K § 50: 2 Treffer), Ergebnis wie angegeben.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft und trifft zu.

| Fund | Was geschehen ist |
|---|---|
| 1 | `BgldFLG.Wirkungen.strafe` (statt `strafrahmen`): Abs 2 tritt nach § 22 Abs 1 VStG hinter das Gericht zurück; Befund und Lesart auf Abs 1 beschränkt. |
| 2, 8 | `KtnFLG.Wirkungen.folge` nimmt das Vorhaben; Verträge und dingliche Rechte bleiben nur unberücksichtigt; neuer Ausgang `wiederherstellungOffen`. |
| 3 | `vorkaufRechtzeitig`: Eine Verlängerung verkürzt die Frist nie. |
| 4 | Neu `bestehtNachPlan` mit Rechtsprechungssatz (VwGH 89/07/0072). |
| 5 | Last ohne Titel des § 480 bleibt aufrecht (Abs 2), als Lesart benannt. |
| 6 | `absonderungZuErteilen` gibt `none`, wo § 37 Abs 2 schweigt. |
| 7 | Antrag vor der Zustellung: `none`. |
| 9 | § 45 Abs 3 Bgld. FLG als Lesart im Kopf, § 90 Abs 4 Oö. FLG unter ‚Nicht modelliert‘; Prüfblatt berichtigt. |
| 10 | Umbenannt: `einzelteilungMehrheit`, `sonderteilungZustimmung`, `versagungWegenErwerbPreis`. |
| 11 | ‚Nicht modelliert‘ ergänzt; Versagung nach § 6 Bgld. FLG als `versagen` modelliert. |
| 12 | Befund zur Strafe in Oö. umformuliert; Allsatz `belastung_jede_groesse`. |
| 13, 14, 15, 16 | Feldbeschreibung `angeordnet`, Analogie gekennzeichnet, Annahme „einbezogen“, Frage nennt „nicht verlängert“. |
