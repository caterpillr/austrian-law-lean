# Semantische Gegenprüfung: Landesjagdgesetze (Jagdkarte)

Geprüfte Dateien:
* `AustrianLawLean/TirJagdG/Jagdkarte.lean`
* `AustrianLawLean/StmkJagdG/Jagdkarte.lean`
* `AustrianLawLean/VbgJagdG/Jagdkarte.lean`
* `AustrianLawLean/BgldJagdG/Jagdkarte.lean`
* `AustrianLawLean/Fragen/JagdLaender.lean`

## Kurzbewertung der Prüfpunkte

1. **Wortlaut ↔ Lean-Bedingungen und Lesart § 41 lit a Stmk:** Alle Alters- und Dauergrenzen (`≤` bei „vollendet“, `<` bei „noch nicht vollendet“) sind richtungsmäßig korrekt. Die Lesart von § 41 Abs 1 lit a Stmk JagdG („bis zum vollendeten 16. Lebensjahr“ als `lebensjahre < 16`, also vor Vollendung) ist **plausibel**, weil lit b unmittelbar mit „zwischen dem vollendeten 16. Lebensjahr und dem vollendeten 18. Lebensjahr“ anschließt und sonst bei genau 16 Jahren ein Widerspruch entstünde; sie ist im Modul unter **Annahmen** (Z. 73–74) ehrlich als Lesart gekennzeichnet. Dagegen enthalten `StmkJagdG` (§ 41 lit b), `TirJagdG` (§ 29 Abs 2), `BgldJagdG` (§ 61 Abs 7 und § 64 Abs 1 Z 8) sowie `VbgJagdG` (§ 26 Abs 3) sachliche Widersprüche zum Gesetzestext (Klasse 2).
2. **Trennung Tat-/Rechtsfrage und Kleene-Logik:** Alle vier Module trennen unbestimmte Rechtsbegriffe (`Wertung`) und feststehende Tatsachen (`Bool`) und verknüpfen sie mit Kleene-`und`/`oder`, sodass feststehende Gründe offene Wertungen schlagen. Unschärfe besteht im Tiroler Befund zu `geringfuegig = offen` (Klasse 3) und bei der stillschweigenden Vorbelegung durch `beispiel` in den Fragen (Klasse 3).
3. **Befunde ↔ Theoreme:** Mehrere Befunde und ein Docstring behaupten mehr als die zitierten Sätze beweisen (Klasse 3).
4. **Fragen (`JagdLaender.lean`):** `frage_stmk_sechzehn_zustimmung` beantwortet die Frage aufgrund des §-41-lit-b-Fehlers fälschlich mit „Ja“ ohne waffenrechtliche Ausnahmegenehmigung (Klasse 2); drei positive Fragen setzen über `beispiel` alle Verlässlichkeitswertungen stillschweigend auf `nein` (Klasse 3).
5. **Platzhalter / Voreinstellungen:** Keine `structure` in den vier Modulen besitzt Default-Werte (alle Felder sind Pflicht). In `Fragen/JagdLaender.lean` ersetzt jedoch `beispiel` bei positiven Fragen fehlende Sachverhaltsangaben zu Verweigerungsgründen durch `nein`/`false` (Klasse 3).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`) bei Alters- und Dauergrenzen stimmen mit der Richtung der zitierten Normen überein.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/StmkJagdG/Jagdkarte.lean` — `altersgrund` (Z. 139–143), `waffenausnahme_ersetzt_zustimmung` (Z. 199–202), `grenze_sechzehn` (Z. 193–197), Befund (Z. 63–64)
* **Wortlaut (§ 41 Abs 1 lit b Stmk JagdG, zitiert Z. 23–25):** Die Jagdkarte ist zu verweigern für „Personen zwischen dem vollendeten 16. Lebensjahr und dem vollendeten 18. Lebensjahr, insofern nicht für sie von ihren gesetzlichen Vertretern […] darum angesucht wird **und sofern nicht** die Ausnahmegenehmigung für den Besitz von Waffen nach dem Waffengesetz vorliegt“.
* **Lean-Code und Behauptung:** `altersgrund` prüft `!(b.zustimmungVertreter || b.waffenAusnahme)`. Damit genügt bereits *eine* der beiden Voraussetzungen, um die Verweigerung abzuwenden; `waffenausnahme_ersetzt_zustimmung` behauptet ausdrücklich: „Die Ausnahmegenehmigung nach dem Waffengesetz ersetzt die Zustimmung“. Nach dem Normzweck und der Systematik des § 41 lit b sind das Ansuchen der gesetzlichen Vertretung (bzw. Schulleitung/Lehrherr) **und** die waffenrechtliche Ausnahmegenehmigung jedoch kumulative Voraussetzungen (`!(b.zustimmungVertreter && b.waffenAusnahme)`). Die gewählte Disjunktion ist zudem nicht als Lesart ausgewiesen.
* **Gegenbeispiel:** `{ beispiel 16 with zustimmungVertreter := true }` (mit `waffenAusnahme := false`) ergibt `ausstellbar = ja`, obwohl keine waffenrechtliche Ausnahmegenehmigung vorliegt; `{ beispiel 17 with waffenAusnahme := true }` (mit `zustimmungVertreter := false`) ergibt `ausstellbar = ja`, obwohl kein Ansuchen der gesetzlichen Vertretung vorliegt.

### 2.2 `AustrianLawLean/Fragen/JagdLaender.lean` — `frage_stmk_sechzehn_zustimmung` (Z. 41–49)
* **Behauptung in Frage/Antwort:** Ein 16-Jähriger mit Jägerprüfung und Zustimmung des gesetzlichen Vertreters (ohne waffenrechtliche Ausnahmegenehmigung) bekomme die steirische Jagdkarte („Ja“).
* **Tatsächliche Rechtslage / Lean-Code:** Als direkte Folge von Fund 2.1 prüft `ausstellbar { beispiel 16 with zustimmungVertreter := true } = ja` den Fall mit `waffenAusnahme := false` und beantwortet die Frage fälschlich mit „Ja“, obwohl nach § 41 Abs 1 lit b Stmk JagdG die waffenrechtliche Ausnahmegenehmigung fehlt.

### 2.3 `AustrianLawLean/TirJagdG/Jagdkarte.lean` — `einzuziehen` (Z. 184–185), `einziehen_wie_verweigern` (Z. 258–259), Annahmen (Z. 74–75)
* **Wortlaut (§ 29 Abs 2 TJG 2004, zitiert Z. 45–47):** „Wenn der **Mangel auch nur einer der Voraussetzungen nach § 28** oder eine der im Abs. 1 angeführten Tatsachen erst nach Ausstellung der Tiroler Jagdkarte eingetreten ist, hat die Bezirksverwaltungsbehörde die Tiroler Jagdkarte für ungültig zu erklären und einzuziehen.“
* **Lean-Code und Behauptung:** `def einzuziehen (b : Bewerber) : Wertung := verweigert b`. `verweigert` prüft jedoch ausschließlich § 29 Abs 1 (`grundA`, `grundC`, `grundBDEF`) und lässt `voraussetzungen b` (§ 28: Alter, Beitrag, jagdliche Eignung, Erste Hilfe) außer Acht. Das widerspricht dem unmittelbar im Kopf zitierten Wortlaut des § 29 Abs 2 (richtig wäre `oder (ofBool (!voraussetzungen b)) (verweigert b)`).
* **Gegenbeispiel:** `{ beispiel 30 with beitragEingezahlt := false }` (oder `jagdlicheEignung := false`) hat `voraussetzungen = false` und `ausstellbar = nein`, aber `einzuziehen = nein` statt `ja`.

### 2.4 `AustrianLawLean/BgldJagdG/Jagdkarte.lean` — `ausstellbar` (Z. 155–157), `Bewerber` (Z. 107–138)
* **Wortlaut (§ 61 Abs 7 Bgld JagdG 2017, zitiert Z. 21–23, i. V. m. § 64 Abs 1 Z 1):** Die Jagdkarte ist auszustellen, wenn die Voraussetzungen des Abs 3 vorliegen „**und die Jagdkartenwerberin oder der Jagdkartenwerber die Entrichtung der Jagdkartenabgabe und den Bestand einer Jagdhaftpflichtversicherung nachweist**“.
* **Lean-Code und Behauptung:** Der Docstring von `ausstellbar` beruft sich auf „§ 61 Abs 3 **und 7**“, die Definition prüft aber nur `b.jagdlicheEignung && b.waffenAusnahmeOk` und `verweigert b`. Das bereits in `Bewerber` definierte Feld `haftpflichtNachgewiesen` (Z. 137) bleibt in `ausstellbar` ungenutzt, und die Jagdkartenabgabe fehlt vollständig (obwohl § 61 Abs 7 nicht unter `## Nicht modelliert` ausgenommen ist).
* **Gegenbeispiel:** `{ beispiel 30 with haftpflichtNachgewiesen := false }` ergibt `ausstellbar = ja`, obwohl der gesetzlich geforderte Nachweis der Jagdhaftpflichtversicherung fehlt.

### 2.5 `AustrianLawLean/BgldJagdG/Jagdkarte.lean` — `Bewerber.tilgungsfristZ8Laeuft` (Z. 126–127), `festerGrund` (Z. 146–148), Befund (Z. 68–69), `verurteilung_schlaegt_offen` (Z. 211–214), `tilgung_vorbei_ja` (Z. 216–219)
* **Wortlaut (§ 64 Abs 1 Z 8 Bgld JagdG 2017, zitiert Z. 35–38):** Verweigerung „**für längstens drei Jahre, gerechnet von dem Tag, an dem die Tilgungsfrist beginnt**“.
* **Lean-Code und Behauptung:** Das Modell knüpft die Verweigerung an `tilgungsfristZ8Laeuft` („die Tilgungsfrist läuft noch“; `tilgung_vorbei_ja`: „Ist die Tilgungsfrist vorbei, verweigert die Verurteilung nicht mehr“). Es setzt damit die höchstens dreijährige Verweigerungsfrist mit der gesamten strafrechtlichen Tilgungsfrist gleich, obwohl § 64 Abs 1 Z 8 den Beginn der Tilgungsfrist nur als Fristauslöser für die 3-Jahres-Höchstdauer verwendet.
* **Gegenbeispiel:** Bei einer Verurteilung wegen eines Verbrechens mit 10-jähriger Tilgungsfrist läuft im 4. Jahr ab Beginn der Tilgungsfrist die Tilgungsfrist noch (`tilgungsfristZ8Laeuft = true`), sodass das Modell `ausstellbar = nein` liefert, obwohl die gesetzliche Höchstdauer von 3 Jahren bereits abgelaufen ist.

### 2.6 `AustrianLawLean/VbgJagdG/Jagdkarte.lean` — `## Nicht modelliert` (Z. 67), `## Rechtsprechung` (Z. 45)
* **Wortlaut (§ 26 Abs 3 Vbg JagdG):** „Umstände gemäß Abs. 1 lit. c schließen die jagdliche Verlässlichkeit für **höchstens zehn Jahre**, Umstände gemäß Abs. 1 lit. e für **höchstens fünf Jahre** ab Rechtskraft des Urteils oder des Straferkenntnisses aus. Die Behörde hat im Bescheid über die Versagung oder Entziehung der Jagdkarte wegen eines solchen Umstandes den Zeitpunkt festzusetzen, bis zu welchem die jagdliche Verlässlichkeit ausgeschlossen ist.“
* **Behauptung in der Prosa:** Zeile 67 behauptet ausdrücklich, die Dauer einer Entziehung sei „**gesetzlich nicht festgelegt**“; Zeile 45 folgert pauschal, „Fristen wie für Strafen (Bestrafung) gelten nicht“. Beides widerspricht § 26 Abs 3 Vbg JagdG direkt.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/TirJagdG/Jagdkarte.lean` — Befund 1 (Z. 61–63), `waffenverbot_schlaegt_offen` (Z. 223–225), `wiederholt_schlaegt_offen` (Z. 228–230)
* **Behauptung im Befund:** „Liegt eine Tatsache der lit b, c, d, e oder f fest (**und ist die Geringfügigkeit nicht festgestellt**), ist die Jagdkarte `nein`, auch wenn die Verlässlichkeit nach lit a offen ist.“
* **Tatsächliche Aussage im Lean-Code:** Ist `geringfuegig` bloß „nicht festgestellt“, also `offen`, liefert `grundBDEF = und ja (nicht offen) = offen` und damit `ausstellbar = offen`, nicht `nein`. Nur wenn die Geringfügigkeit ausdrücklich verneint ist (`geringfuegig = nein`), folgt `nein`. Zudem beweisen die beiden zitierten Sätze nur Einzelbeispiele für lit a und lit b, nicht allgemein für lit b–f.
* **Gegenbeispiel:** `{ beispiel 30 with wiederholtJagdUebertretung := true, geringfuegig := offen, unzuverlaessigWaffG := offen }` ergibt `ausstellbar = offen`.

### 3.2 `AustrianLawLean/TirJagdG/Jagdkarte.lean` — Befund 2 (Z. 64–65), `grenze_18` (Z. 213–214), `grenze_16_berufsjaeger` (Z. 217–220)
* **Behauptung im Befund:** „Ohne Ausbildung zum Berufsjäger gilt 18, mit ihr 16 Jahre. **Unter 16 scheidet beides aus.**“
* **Tatsächliche Aussage im Lean-Code:** Ein Allsatz `∀ b, b.lebensjahre < 16 → ausstellbar b = nein` existiert nicht; `unter_18_nein` verlangt `hb : b.berufsjaegerAusbildung = false`, und für `berufsjaegerAusbildung = true` wird nur der Einzelwert `beispiel 15` geprüft.

### 3.3 `AustrianLawLean/TirJagdG/Jagdkarte.lean` — Befund 3 (Z. 66–67), `geringfuegig_keine_versagung` (Z. 233–235)
* **Behauptung im Befund:** „Die Geringfügigkeit macht die Versagung nach lit b, d, e, f unwirksam (`geringfuegig_keine_versagung`): Steht sie fest, wird die Karte nicht versagt; **nach lit a und c gilt das nicht**.“
* **Tatsächliche Aussage im Lean-Code:** `geringfuegig_keine_versagung` prüft nur ein einzelnes Beispiel für lit d (`eingriffFremdesJagdrecht := true`). Der zweite Teil („nach lit a und c gilt das nicht“) ist durch keinen Satz im Modul bewiesen (kein Theorem kombiniert `geringfuegig := ja` mit `waffenverbot := true` oder `faehigkeitAbgesprochen := true`).

### 3.4 `AustrianLawLean/VbgJagdG/Jagdkarte.lean` — Befund 3 (Z. 54–55), `verurteilt_schlaegt_offen` (Z. 171–173), `waffenverbot_nein` (Z. 176–179)
* **Behauptung im Befund:** „Eine rechtskräftige Verurteilung nach lit c **oder ein Waffenverbot nach lit d** verweigert, auch wenn die Gesundheit offen ist.“
* **Tatsächliche Aussage im Lean-Code:** `verurteilt_schlaegt_offen` beweist nur lit c (`schwerVerurteilt := true, gesundheitMangel := offen`). `waffenverbot_nein` prüft `waffenverbotRechtskraeftig := true` nur auf `beispiel 30` (mit `gesundheitMangel := nein`), nicht bei offener Gesundheit.

### 3.5 `AustrianLawLean/BgldJagdG/Jagdkarte.lean` — `entzogen_verweigert` (Z. 233–235)
* **Behauptung im Docstring:** „§ 65: Die Entziehung folgt denselben Gründen wie die Verweigerung (Z 11 ist selbst ein Grund).“
* **Tatsächliche Aussage im Lean-Code:** Das Modul definiert keine Entziehungsfunktion nach § 65. `entzogen_verweigert` beweist ausschließlich `ausstellbar { beispiel 30 with entzogen := true } = nein`, also nur den Verweigerungsgrund nach § 64 Abs 1 Z 11, nicht den Gleichlauf von Entziehung (§ 65) und Verweigerung (§ 64).

### 3.6 `AustrianLawLean/Fragen/JagdLaender.lean` — `frage_tirol_berufsjaeger_siebzehn` (Z. 20–27), `frage_stmk_sechzehn_zustimmung` (Z. 42–49), `frage_vbg_gast_ohne_pruefung` (Z. 73–79)
* **Behauptung in den Fragen/Antworten:** Alle drei Fragen antworten uneingeschränkt „Ja“, obwohl die Fragetexte keinerlei Angaben zur jagdlichen Verlässlichkeit bzw. zum Nichtvorliegen von Verweigerungsgründen enthalten (anders als `frage_stmk_verbrechen_frist`, das ausdrücklich „und sonst nichts vorliegt“ angibt).
* **Tatsächliche Aussage im Lean-Code:** Durch Verwendung von `beispiel` werden alle offenen Wertungen (`unzuverlaessigWaffG`, `gefahrVerhalten`, `gesundheitMangel`, `sachwalterBedeutsam`, `gesundheitGefaehrdet`, `verhaltenGefahr`, `ermessen`) stillschweigend auf `nein` vorbelegt. Bleibt eine Wertung offen, liefert das Modell `offen` statt `ja` (Gegenbeispiel: `TirJagdG.Jagdkarte.ausstellbar { beispiel 17 with berufsjaegerAusbildung := true, unzuverlaessigWaffG := offen } = offen`). Bei `frage_vbg_gast_ohne_pruefung` werden außerdem „höchstens eine Woche und höchstens dreimal im Jagdjahr“ in Frage/Antwort behauptet, aber im Theorem nicht mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/StmkJagdG/Jagdkarte.lean` — Befund 1 und 2 (Z. 61–64), `fristlaeuft_nein` (Z. 214–218)
* Die Überschrift von Befund 1 lautet „Ein Verweigerungsgrund **ohne Frist** schließt die Karte bis zum Wegfall aus (`fristlaeuft_nein`)“, doch sowohl der Folgesatz (lit f, g, h) als auch `fristlaeuft_nein` behandeln einen Verweigerungsgrund **mit Frist** (§ 41 lit f).
* Befund 2 sagt „Die Grenzen 15/16 und 17/18 sind je ein Satz“, nennt in der Klammer aber `grenze_achtzehn` (Z. 205) nicht.

### 4.2 `AustrianLawLean/StmkJagdG/Jagdkarte.lean` — `grenzeUnter` (Z. 94), `altersgrund` (Z. 139), Befund 4 (Z. 67), `ermessen_offen` (Z. 220)
* In Z. 94 und Z. 139 heißt es „Unter 16 **ohne Zustimmung** nie“; tatsächlich schließt § 41 lit a unter 16 auch *mit* Zustimmung aus (korrekt in `unter_sechzehn_nein`, Z. 183).
* In Z. 67 und Z. 220 steht „Ermessen ist kein Grund“; treffender wäre „kein zwingender Grund“, da `ermessen := ja` im Modell durchaus `verweigert = ja` und `ausstellbar = nein` bewirkt.

### 4.3 `AustrianLawLean/VbgJagdG/Jagdkarte.lean` — Befund 1 (Z. 50–51), `gaestejagdkarte` (Z. 127–129)
* Befund 1 behauptet „weder Jagdkarte noch Gästejagdkarte (`unter_18_nein`)“, verweist aber nur auf `unter_18_nein` (nur `jagdkarte`) und lässt `gast_unter_18_nein` (Z. 158) unerwähnt. Für `gaestejagdkarte` fehlt zudem ein Randfall-Satz direkt bei Alter 18 (belegt sind nur `< 18` und Alter 30).
* Der Docstring von `gaestejagdkarte` (Z. 127) nennt „nur Verlässlichkeit und Haftpflicht“, der Code (Z. 129) verlangt zusätzlich `b.beitragEntrichtet` (§ 24 Abs 5).

### 4.4 `AustrianLawLean/BgldJagdG/Jagdkarte.lean` — `unter_sechzehn_nein` (Z. 185–196), `dauerObergrenze` (Z. 100), `dauer_grenzen` (Z. 229–231), `gast_mit_karte_ja` (Z. 241–243)
* `unter_sechzehn_nein` fixiert im Ziel `{ b with zustimmungVertretung := true }` statt allgemein `∀ b, b.lebensjahre < 16 → ausstellbar b = nein` zu beweisen.
* `dauerObergrenze` (Z. 100) nennt nur Z 8 und Z 9, obwohl auch § 64 Abs 1 Z 10 die Höchstdauer von drei Jahren vorsieht. `dauer_grenzen` (Z. 229) ordnet „Höchstdauer drei Jahre“ dem „§ 64 Schlusssatz“ (§ 64 Abs 2) zu, obwohl dieser nur die Mindestdauer (1 Jahr) regelt; zudem entfaltet der Satz nur Konstanten ohne entsprechenden Hinweis im Docstring.
* Für `gastkarte` fehlt ein negativer Randfall-Satz bei fehlender Haftpflichtversicherung (`haftpflichtNachgewiesen := false`).

### 4.5 `AustrianLawLean/TirJagdG/Jagdkarte.lean` — `dauern_ordnung` (Z. 251–256), `dauerLitF` (Z. 124), `auslandsEntzug` (Z. 153)
* `dauern_ordnung` behauptet „Die Dauern sind Spannen mit Untergrenze ein Jahr“, prüft `untergrenze = 1` aber nur für `dauerLitB` (nicht für `dauerLitD`, `dauerLitE`, `dauerLitF`) und die Obergrenze nur für `dauerLitB` und `dauerLitD` (nicht für `dauerLitE` und `dauerLitF`).
* `dauerLitF` (Z. 124) und `auslandsEntzug` (Z. 153) sprechen im Docstring nur von „im Ausland“, während § 29 Abs 1 lit f auch „in einem anderen Land“ (anderes österreichisches Bundesland) erfasst.

---

Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 6, Klasse 4: 5

## Erledigung

Jeder Fund wurde gegen Code und Wortlaut (RIS-Text der Gesamtfassung vom 15. 12. 2026) geprüft. Verworfene Funde stehen mit
Begründung drin.

| Fund | Erledigung |
| --- | --- |
| 2.1 Stmk § 41 lit b (Zustimmung und Waffen-Ausnahme) | Verworfen. Der Wortlaut verweigert nur, „insofern nicht“ Zustimmung angesucht wird „und sofern nicht“ die Ausnahme vorliegt: Verweigerung nur, wenn beides fehlt. Die Konjunktion im Gesetz ist also eine Verneinung, keine kumulative Voraussetzung. Die Lesart steht jetzt im Docstring von `altersgrund`. |
| 2.2 Fragen Stmk 16 Jahre | Folgt aus 2.1 und ist verworfen; die Antwort nennt jetzt die Lesart und die Annahmen. |
| 2.3 Tirol § 29 Abs 2 Einziehung | Angenommen. `einzuziehen` ist jetzt `oder (ofBool (!voraussetzungen b)) (verweigert b)`; neuer Satz `einziehen_bei_mangel`. |
| 2.4 Burgenland § 61 Abs 7 (Abgabe, Haftpflicht) | Angenommen. Feld `abgabeEntrichtet`; `ausstellbar` prüft Eignung, Waffen-Ausnahme, Haftpflicht und Abgabe; `ohne_haftpflicht_nein`. |
| 2.5 Burgenland § 64 Abs 1 Z 8 (Tilgungsfrist) | Angenommen. Der Gesetzestext nennt eine Verweigerung „für längstens drei Jahre, gerechnet von dem Tag, an dem die Tilgungsfrist beginnt“. Das Feld ist jetzt `verweigerungsfristZ8Laeuft`; `verweigerung_vorbei_ja`. |
| 2.6 Vorarlberg § 26 Abs 3 (Fristen 10 und 5 Jahre) | Angenommen. Der Abs 3 steht im Volltext und war beim Lesen nicht bis zum Ende gesehen. Felder `schwerFristLaeuft` (lit c, zehn Jahre) und `vorsatzFristLaeuft` (lit e, fünf Jahre); Zitat in den Kopf; Theoreme `frist_abgelaufen_ja`, `verurteilt_schlaegt_offen`. |
| 3.1 Tirol Befund zur Geringfügigkeit | Angenommen. Befund neu gefasst: nur `nein` bei der Geringfügigkeit ergibt `nein`; lit c ohne Klausel. |
| 3.2 Tirol „unter 16 scheidet beides aus“ | Angenommen. `unter_sechzehn_nein_immer` für alle Personen unter 16. |
| 3.3 Tirol „nach lit a und c gilt das nicht“ | Angenommen. `geringfuegig_nur_bdef`. |
| 3.4 Vorarlberg Befund Waffenverbot | Angenommen. Neuer Satz `waffenverbot_schlaegt_offen` (Waffenverbot bei offener Gesundheit verweigert); der Befund nennt ihn. |
| 3.5 Burgenland Entziehung (§ 65) | Angenommen. `entziehen` und `entziehen_wie_verweigern` (rfl). |
| 3.6 Fragen mit stillen Annahmen | Angenommen. Die positiven Fragen nennen jetzt ihre Annahmen (keine Verurteilung, kein Waffenverbot, keine gesundheitlichen Einschränkungen); die Vorarlberg-Frage zählt die dreimal im Jagdjahr nicht als Modell. |
| 4.1 Stmk Befund-Überschrift „ohne Frist“ | Angenommen. Überschrift und Verweis korrigiert. |
| 4.2 Stmk „unter 16 ohne Zustimmung“ und „Ermessen ist kein Grund“ | Angenommen. Formulierungen korrigiert („auch mit Zustimmung“, „kein zwingender Grund“). |
| 4.3 Vorarlberg `gaestejagdkarte` Docstring und Befund | Angenommen. Der Docstring nennt den Beitrag (§ 24 Abs 5); `gast_grenze_achtzehn` ergänzt. |
| 4.4 Burgenland Höchstdauer (Z 10) und Schlusssatz | Angenommen. Z 10 zweiter Fall (drei Jahre) als eigene Felder; der Schlusssatz ist § 64 Abs 2 (Mindestdauer); `unter_sechzehn_nein` gilt für jede Person; `gast_ohne_haftpflicht_nein`. |
| 4.5 Tirol `dauern_ordnung` nur teilweise | Angenommen. Alle vier Dauern (Unter- und Obergrenze) beweisen; „im Ausland“ durch „in einem anderen Land oder Staat“ ersetzt. |

Nach den Korrekturen laufen Build und Gate erneut.
