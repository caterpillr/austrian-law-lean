# Review: GOG-NR Fristen, Allaussagen (§§ 24, 26, 33, 46, 107 GOG-NR)

Datum: 12. 12. 2026. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom Autor.

Geprüft: `AustrianLawLean/GOGNR/FristenAllaussagen.lean` (neu, nur Sätze) und die vier neuen Fragen im Abschnitt „Fristen im
Nationalrat“ am Ende von `AustrianLawLean/Fragen/Nationalrat.lean` (`frage_berichtsverlangen_schalttag`,
`frage_pause_verkuerzt_nie`, `frage_volksbegehren_zwei_tage`, `frage_untersuchungsausschuss_wochentag`), gegen die Definitionen
und den Kopf von `AustrianLawLean/GOGNR/Fristen.lean`. Mitgelesen: die noch nicht committete Integration (`site/befunde.md`,
`site/module.md`, `AustrianLawLean.lean`).

Quellen: Zitate im Kopf von `GOGNR/Fristen.lean` (§§ 24, 26, 33, 44, 46, 107). Über das Gate selbst nachgelesen: § 46 GOG-NR
(`NOR12015924`, Fassung vom 12. 12. 2026). Weitere RIS-Abfragen waren nicht nötig; die Sätze sind Aussagen über das Modell.

Bau: `lake build AustrianLawLean.GOGNR.FristenAllaussagen AustrianLawLean.Fragen.Nationalrat --wfail` grün;
`verify/check_links.sh` grün (siehe aber 4.1). Gegenbeispiele mit `#eval` in einer Testdatei unter `/tmp` (sie stehen bei den
Funden).

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): **keine**. Alle Ungleichungen habe ich Wort für Wort übersetzt und
  an Daten in beide Richtungen nachgerechnet: `endeMitHemmung_nicht_frueher` (rechnerisches Ende ≤ gehemmtes Ende, „nicht vor“),
  `verlangbar_mit_hemmung_ohne_hemmung` (mit Hemmung verlangbar ⇒ ohne Hemmung verlangbar, „nie nach vorn“),
  `berichtsverlangen_frueher` (zulässig an `u`, `u' ≤ u` ⇒ zulässig an `u'`), `zweistufig_hoechstens_zwei_tage`
  (zweistufig ≤ fünf Monate ≤ zweistufig + 2, „nie später, höchstens zwei Tage früher“). Die Rechenbeispiele (31. 8. 2027 →
  29. 2. 2028; 31. 1. 2027 → 28. 6. gegen 30. 6.; 29. 1. 2028 → 29. 6. 2028; 7. 10. 2027 Donnerstag, Wochentag 3) stimmen.
* Klasse 2: **ein** Fund (Befund zur Zählgrenze von 800 Tagen widerspricht dem eigenen Modell bei 61 Tagen Sommerpause).
* Klasse 3: **zwei** Funde (Volksbegehren „für jedes Datum, nie später“ nur ohne § 107; Wochenfristen „derselbe Wochentag“ für
  § 26 Abs 7, obwohl das Modell die acht Wochen hemmt).
* Klasse 4: **acht** Funde.

Die Lesarten sind im Großen und Ganzen ehrlich ausgewiesen: Hemmung als „Tage der tagungsfreien Zeit zählen nicht mit“
(Kopf, `endeMitHemmung_nicht_frueher`, `frage_pause_verkuerzt_nie`), Fristende gehört noch zur Frist (`vorberatung_erster_tag`,
`berichtsverlangen_letzter_tag`, `frage_berichtsverlangen_schalttag`), zweistufige Vier-Monats-Rechnung
(`zweistufig_hoechstens_zwei_tage`, `frage_volksbegehren_zwei_tage`), Wochen als Vielfache von sieben Tagen
(`wochenfrist_wochentag`). Die Lücken stehen unten.

---

## Klasse 2: direkte sachliche Widersprüche

### 2.1 Zählgrenze 800: „Bei einer tagungsfreien Zeit von mehr als 800 Tagen … kommt das nicht vor“ stimmt für die Allaussagen bis 25 Monate nicht

* **Datei:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, `## Befunde` zweiter Punkt (Z. 44 bis 47); Docstring von
  `deckel_beispiel` (Z. 258 bis 260: „Die Sommerpause des Beispiels in `Fristen` (61 Tage) liegt weit darunter“).
* **Behauptung:** „Bei einer tagungsfreien Zeit von mehr als 800 Tagen liefert `endeMitHemmung` einen Tag mitten in der
  tagungsfreien Zeit (`deckel_beispiel`); in der Wirklichkeit des GOG-NR (Tagung bis höchstens 15. Juli, § 46 Abs 1) kommt das
  nicht vor.“
* **Tatsächlich:** `zaehleBis` bricht nach 800 Schritten ab, gleich ob ein Schritt ein gezählter oder ein tagungsfreier Tag ist.
  Die Grenze greift also, sobald **Fristtage plus tagungsfreie Tage bis zum Ende** mehr als 800 sind, nicht erst bei einer Pause
  von mehr als 800 Tagen. Die Sätze des Moduls gelten aber ausdrücklich für Fristen bis 25 Monate (bis 763 Tage, `monate_tage_bis_25`);
  dort reichen schon die jährlichen Sommerpausen des Beispiels.
* **Gegenbeispiel (`#eval`):** `endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25` ergibt den **20. August 2029**, genau 800 Tage nach
  dem Anfang, und `sommerpause` dieses Tages ist `true` (das rechnerische Ende ohne Hemmung ist der 12. Juli 2029, 761 Tage;
  mit drei Sommerpausen zu 61 Tagen müsste das Ende im Herbst 2029 liegen). Ab Anfang 12. Juni 2027 greift die Grenze schon bei
  22, 23, 24 und 25 Monaten. Das Ergebnis ist also mit einer realistischen Pause von 61 Tagen ein tagungsfreier Tag und zugleich
  zu früh.
* **Was die Sätze trotzdem tragen:** `endeMitHemmung_nicht_frueher` bleibt richtig (761 ≤ 800). `ende_nie_in_der_pause` und
  `ende_monate_nie_in_der_pause` sind richtig und im Kopf (Z. 18 bis 19) ehrlich mit „solange die Zählgrenze nicht erreicht ist“
  formuliert. Falsch ist nur die Einordnung im Befund, die Grenze sei erst bei über 800 Tagen Pause erreicht und in der
  Wirklichkeit ausgeschlossen. Für die im Modul `Fristen` tatsächlich gehemmten Fristen (ein, vier, sechs Monate, 56 Tage) wäre
  der Befund mit der richtigen Bedingung haltbar: Bei sechs Monaten (höchstens 184 Tage) bräuchte es über 616 tagungsfreie Tage.
* **Nebenbei:** § 46 Abs 1 sagt, die Tagung „soll“ nicht länger „als bis zum 15. Juli des folgenden Jahres währen“
  (`NOR12015924`) und kann nach Abs 3 früher beendet werden. „Tagung bis höchstens 15. Juli“ ist für eine Sollvorschrift zu
  fest; eine Untergrenze für die Länge der tagungsfreien Zeit ergibt sich daraus, keine Obergrenze.
* **Vorschlag:** Befund und `deckel_beispiel` auf die richtige Bedingung umstellen („wenn die Frist samt den tagungsfreien Tagen
  bis zu ihrem Ende mehr als 800 Tage umfasst“), das Gegenbeispiel (25 Monate ab 12. 6. 2027) als `example` aufnehmen und die
  Allaussagen entweder auf die gehemmten Fristen des Moduls beschränken oder die Grenze in Worten bei 25 Monaten nennen.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 Volksbegehren: „für jedes Datum“, „nie später“ gilt nur für die Rechnung ohne § 107

* **Datei:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, Kopf Z. 30 bis 32, `## Befunde` dritter Punkt (Z. 48: „Die
  ‚höchstens zwei Tage‘ des Volksbegehrens stimmen für jedes Datum“), Docstring `zweistufig_hoechstens_zwei_tage` (Z. 406 bis 409);
  `AustrianLawLean/Fragen/Nationalrat.lean`, `frage_volksbegehren_zwei_tage` (Z. 102 bis 106: „Nein, der Unterschied beträgt für
  jedes Zuweisungsdatum höchstens zwei Tage, und die zweistufige Rechnung endet nie später“); ebenso `site/befunde.md` (neue
  letzte Zeile).
* **Satz:** `zweistufig_hoechstens_zwei_tage` vergleicht `volksbegehrenBerichtSpaetestens` (ohne Hemmung) mit
  `Datum.plusMonate zuweisung 5`. § 24 Abs 2 steht aber in der Aufzählung des § 107, und das Modul `Fristen` hemmt nach seiner
  Lesart beide Stufen (`volksbegehrenBerichtGehemmt`). Die Prosa sagt nirgends „ohne tagungsfreie Zeit“; Frage und Befund lesen
  sich als Aussage über die Frist des § 24 Abs 2.
* **Gegenbeispiel (`#eval`):** Mit `sommerpause` und Zuweisung am 10. Juli 2027 endet die zweistufige gehemmte Rechnung
  (`volksbegehrenBerichtGehemmt`) am **10. Februar 2028**, die gehemmte Gesamtfrist von fünf Monaten (`endeMitHemmung sommerpause
  ⟨2027, 7, 10⟩ 5`) am **9. Februar 2028**: Die zweistufige Rechnung endet einen Tag **später**. Über alle Zuweisungstage 2027 und
  2028 ist das bei 122 Tagen so (etwa 1. bis 15. Juli 2027); der Abstand reichte dort von zwei Tagen früher bis einen Tag später.
  Der Grund: Die zweite Stufe rechnet die vier Monate ab dem gehemmten Ende der ersten, also über andere Monatslängen.
* **Vorschlag:** In Kopf, Befund, Docstring und Frage „ohne tagungsfreie Zeit (Rechnung ohne § 107)“ ergänzen und festhalten,
  dass mit Hemmung die zweistufige Rechnung auch später enden kann (das Beispiel 10. 7. 2027 als `example`); die Frage nach dem
  31. Jänner 2027 bleibt richtig, wenn bis Ende Juni keine tagungsfreie Zeit liegt, das sollte sie aber sagen.

### 3.2 Wochenfristen: „enden auf denselben Wochentag“ für § 26 Abs 7, obwohl das Modell diese acht Wochen hemmt

* **Datei:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, Kopf Z. 28 bis 29 („vier, acht und zwei Wochen enden auf denselben
  Wochentag wie der Anfangstag“), Docstring `wochenfrist_wochentag` (Z. 370 bis 375: „Wochenfristen (§ 26 Abs 7, § 33 Abs 6, § 46
  Abs 2): Für jedes Datum …“).
* **Satz:** `wochenfrist_wochentag` spricht über `vorberatungSpaetestens`, die Rechnung **ohne** § 107. Das Modul `Fristen` liest
  § 107 so, dass auch die acht Wochen des § 26 Abs 7 gehemmt sind (`vorberatungSpaetestensGehemmt`, Kopf von `Fristen`, Annahme 2).
  Für die gehemmte Frist gilt die Wochentagsaussage nicht.
* **Gegenbeispiel (`#eval`):** Übergabe am Samstag, 10. Juli 2027 (Wochentag 5), mit `sommerpause`:
  `vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 10⟩` ist Donnerstag, der 4. November 2027 (Wochentag 3). Das letzte
  `example` des Moduls (20. 7. 2027 → 9. 11. 2027, beides Dienstag) trifft den Wochentag nur zufällig, weil die Übergabe in der
  Pause liegt und die Zählung am 15. September beginnt, 56 Tage nach dem 20. Juli.
* Für § 33 Abs 6 und § 46 Abs 2 stimmt die Aussage: Beide stehen nicht in § 107; `frage_untersuchungsausschuss_wochentag` ist
  davon nicht betroffen.
* **Vorschlag:** Im Kopf und im Docstring „ohne Hemmung nach § 107 (bei § 26 Abs 7 nur ohne tagungsfreie Zeit)“ ergänzen und das
  Gegenbeispiel als `example` aufnehmen.

## Klasse 4: kleinere Unschärfen

### 4.1 `ua_fristen_laenge` gibt es nicht

`FristenAllaussagen.lean` Z. 28 bis 29: „ihre Länge in Tagen steht fest (`ua_fristen_laenge`)“. Eine Deklaration dieses Namens
gibt es in der Bibliothek nicht (`grep` über `AustrianLawLean/` und `site/`); die Längen stehen in `wochenfrist_wochentag`.
`verify/check_links.sh` meldet es nicht, weil der Bau die Köpfe gewöhnlicher Module nicht gegen die API auflöst (nur Fragen,
Fälle, Prüfungen und `site/*.md`). Vorschlag: Namen durch `wochenfrist_wochentag` ersetzen.

### 4.2 Befund über die Hemmung im Kopf zitiert den Satz über Tagesfristen für `endeMitHemmung`

Kopf Z. 17 bis 19: „`endeMitHemmung` … fällt nie in die tagungsfreie Zeit, solange die Zählgrenze von 800 Tagen nicht erreicht ist
(`ende_nie_in_der_pause`)“. `ende_nie_in_der_pause` spricht über `endeTageMitHemmung`; der Satz für Monatsfristen ist
`ende_monate_nie_in_der_pause` (Z. 250 bis 256) und wird im Kopf nicht genannt. Ebenso fehlen im Kopf `berichtsverlangen_frueher`
und `endeTageMitHemmung_nicht_frueher`. Im ersten Befund (Z. 41 bis 42) heißt es „jedes gültige Anfangsdatum“ ohne „ab 2000“
(`Brauchbar`), der Kopf sagt es nur in der Einleitung (Z. 8).

### 4.3 „Erster Tag“ und „letzter Tag“ sind nur an zwei Tagen bewiesen

`vorberatung_erster_tag` zeigt `false` am Ende der Frist und `true` am Folgetag, nicht `false` für alle früheren Tage. Der
Docstring sagt genau das („Am Fristende selbst noch nicht, am Folgetag schon“), Name und Kopf („der erste Tag … ist …“) behaupten
mehr. Für § 26 Abs 8 schließt `berichtsverlangen_frueher` zusammen mit `berichtsverlangen_letzter_tag` die Lücke; für Abs 7 fehlt
das Gegenstück. Vorschlag: ein Satz `∀ heute, Brauchbar heute → (vorberatungVerlangbar frei zuweisung heute none = true ↔
Datum.toTag (endeMitHemmung frei zuweisung 6) < Datum.toTag heute)`; er folgt aus `lt_iff_toTag`.

### 4.4 `berichtsverlangen_gdw` entfaltet nur die Definition

Der Satz ist ein `simp` über `berichtsverlangenZulaessig` ohne Annahmen. Der Kopf führt ihn unter „Was bewiesen ist (alle Aussagen
mit `∀`)“ wie die übrigen Allaussagen; nach dem Skill müssen Sätze, die nur eine Definition entfalten, als solche ausgewiesen sein
(etwa „Wahrheitstafel, entfaltet die Definition“). Kein `example` erreicht die Annahme von `verlangbar_mit_hemmung_ohne_hemmung` mit
einer echten tagungsfreien Zeit; `ende_monate_nie_in_der_pause` und `berichtsverlangen_frueher` haben kein `example`. Der Kopf sagt
aber „jede mit einem `example` an Daten“ (Z. 15).

### 4.5 `frage_berichtsverlangen_schalttag`: „keiner schon zwei“ gegen `hoechstBisher = 0`

Die Antwort sagt, für jede Zuweisung gelte dasselbe, „immer mit fünf Unterstützern, von denen keiner schon zwei solche Verlangen
im Jahr unterstützt hat (`berichtsverlangen_letzter_tag`)“. Der zitierte Satz setzt genau fünf Unterstützer und `hoechstBisher =
0` (keiner hat schon eines unterstützt), nicht `hoechstBisher < 2`. Die Aussage folgt mit `berichtsverlangen_gdw`, ist aber so
nicht bewiesen. Vorschlag: `berichtsverlangen_letzter_tag` für `5 ≤ n` und `h < 2` allgemein fassen oder die Antwort an den Satz
angleichen. Daneben: `berichtsverlangen_frueher` („an jedem früheren Tag“) schließt auch Tage vor der Zuweisung ein, weil
`berichtsverlangenZulaessig` keine untere Grenze hat; das sollte im Docstring stehen (Grenze des Modells, kein Gesetzesinhalt).

### 4.6 Zwei Antworten beginnen nicht mit „Ja“ oder „Nein“

`PAKET.md` (Fragen): „eine Antwort beginnt mit ‚Ja‘ oder ‚Nein‘, sonst ist sie ‚offen‘“. `frage_volksbegehren_zwei_tage` beginnt mit
„Nach der zweistufigen Rechnung …“, `frage_untersuchungsausschuss_wochentag` mit „Beide auf einen Donnerstag …“; beide sind
Doppelfragen (Datum bzw. Wochentag und eine Ja/Nein-Frage). Vorschlag: auf die Ja/Nein-Frage zuspitzen („Nein, …“ bzw. „Ja, im
Modell …“) und Datum bzw. Wochentag in die Begründung. In der Frage zum Untersuchungsausschuss heißt es „erhält … einen Antrag“;
§ 33 Abs 6 spricht von der „Zuweisung eines Antrags bzw. eines Verlangens“ (die Antwort sagt dann „Zuweisungstag“).

### 4.7 Lesarten in den Fragen: falsch zugeordnet oder nicht genannt

* `frage_pause_verkuerzt_nie` (Z. 90 bis 95): „Ob die tagungsfreie Zeit auch diese Frist hemmt, ist eine Lesart“. Die Frage
  handelt von der Sechsmonatsfrist; § 107 nennt § 26 Abs 7 ausdrücklich („In den Fällen der §§ … 26 Abs. 7 … wird der Lauf der
  jeweiligen Frist durch die tagungsfreie Zeit gehemmt“). Lesart ist, **wie** gehemmt wird (die Tage zählen nicht mit) und ob auch
  die acht Wochen erfasst sind, nicht, ob die sechs Monate gehemmt sind. So formuliert macht die Antwort den Wortlaut unsicherer, als
  er ist.
* `frage_untersuchungsausschuss_wochentag`: Dass die „weiteren vier Wochen“ ab dem Ende der ersten Frist laufen, ist nach dem
  Docstring von `berichtUASpaetestens` eine Lesart. Die Antwort nennt nur „vier Wochen als 28 Tage“. Läuft die zweite Frist ab dem
  tatsächlichen Beginn der Beratung, hängt ihr Wochentag von diesem Tag ab.
* `frage_volksbegehren_zwei_tage` nennt als Lesarten nur „zweistufig“ und „fünf Monate auf einmal“. Der Kopf von `Fristen`
  (Annahme 2 und 3) erwähnt eine dritte Lesart (die Parlamentsdirektion: „Spätestens vier Monate nach Beginn der Beratungen“), bei
  der der Unterschied bis zu einem Monat betragen kann. Die Frage fragt zwar nur nach den beiden Rechnungen, ein Hinweis „die Frist
  kann nach einer anderen Lesart auch ab dem Beginn der Beratung laufen“ würde verhindern, dass „höchstens zwei Tage“ als Spielraum
  des Gesetzes gelesen wird.

### 4.8 „Es gibt keine Rechtsprechung“ statt „nicht gefunden“

`frage_berichtsverlangen_schalttag` („es gibt keine Rechtsprechung dazu“) und `frage_pause_verkuerzt_nie` („eine Entscheidung dazu
gibt es nicht“). Abgefragt ist nach dem Kopf von `Fristen` nur der VfGH (je 0 Treffer) samt Materialien. Vorschlag: „im RIS beim
VfGH keine Entscheidung gefunden (Kopf von `GOGNR/Fristen.lean`)“. Ebenso `wochenfrist_wochentag` („Für jedes Datum“, ohne
`Brauchbar`): Der Satz gilt formal für jedes `Datum`, kalendarisch bedeutet er nur für gültige Daten ab 2000 etwas (`toTag`,
`Datum.wochentag`); ein Halbsatz im Docstring genügt.

---

## Geprüft und in Ordnung

* Die Hilfssätze `zaehleBis_ohne_pause`, `zaehleBis_mindestens`, `zaehleBis_frei_nur_am_deckel` sagen in ihren Docstrings genau,
  was sie beweisen (einschließlich `min rest f` und der Bedingung `0 < rest`).
* `monate_tage_bis_25`: `monateObergrenze 25` ist 763 (zwei Jahre zu 366 Tagen und 31), also unter 800; `monateUntergrenze` ab einem
  Monat mindestens 28. Die Grenze 25 ist richtig (26 ginge auch noch, 794).
* `tage_vier_monate_spaeter`: Februar gegen Juni (+2, im Schaltjahr +1), April/Juni/September/November gegen den Monat vier später
  (+1), alle anderen 0 oder weniger; stimmt mit dem Docstring.
* § 26 Abs 8, § 33 Abs 6 und § 46 Abs 2 sind in § 107 nicht genannt; das Modul behandelt sie ohne Hemmung, die Fragen ebenso.
* Die Wortlautstellen im Kopf (Z. 10 bis 13) sind wörtliche Teile der Zitate im Kopf von `Fristen`.
* `frage_berichtsverlangen_schalttag` beginnt mit „Ja … Nein …“, nennt die Klemmregel und die Lesart „Fristende gehört noch zur
  Frist“ und verwendet die Begriffe des Gesetzes („Verlangen“, „überreicht“, „Selbständiger Antrag“).



## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Befund zur Zählgrenze von 800 | Befund, Kopf und Docstrings berichtigt (800 Schritte, gezählte und tagungsfreie Tage zusammen); neuer Satz `deckel_mit_sommerpause` (20. August 2029); „Tagung bis höchstens 15. Juli“ gestrichen. |
| Klasse 3: Volksbegehren nur ohne Hemmung | Kopf, Docstring, Frage und `site/befunde.md` sagen „ohne Hemmung“; neuer Satz `zweistufig_gehemmt_spaeter`. |
| Klasse 3: Wochentag nur ohne Hemmung | Docstring und Kopf berichtigt; neuer Satz `hemmung_wochentag_beispiel`. |
| 4.1 `ua_fristen_laenge` | Verweis entfernt. |
| 4.2 Monatsversion nicht genannt | `ende_monate_nie_in_der_pause` im Kopf genannt. |
| 4.3 Allaussage für alle Tage des Verlangens nach Abs 7 | Nicht gemacht (nur zwei Tage bewiesen); der Kopf behauptet nicht mehr. Offener Punkt im PR-Text. |
| 4.4 `berichtsverlangen_gdw`, Beispiele | Als reine Auflösung der Definition gekennzeichnet; Kopfzeile „jede mit `example`“ gestrichen. |
| 4.5 Frage zu `hoechstBisher` | Antwort an `hoechstBisher = 0` angeglichen; Docstring von `berichtsverlangen_frueher` nennt die fehlende untere Grenze. |
| 4.6 Ja/Nein, „Zuweisung“ | Antworten beginnen mit Ja/Nein; „Zuweisung“ statt „erhält“. |
| 4.7 Lesarten in den Fragen | Berichtigt: Hemmung der sechs Monate ist Wortlaut, nur die Zählweise Lesart; zweite Vierwochenfrist und dritte Lesart beim Volksbegehren genannt. |
| 4.8 „keine Rechtsprechung“ | „im RIS beim VfGH keine Entscheidung gefunden“; Hinweis zu `Brauchbar` im Docstring von `wochenfrist_wochentag`. |

Keine Rechtsauskunft. Siehe README.
