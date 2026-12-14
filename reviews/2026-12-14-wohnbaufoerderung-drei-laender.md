# Semantische Prüfung: Wohnbauförderung Steiermark, Oberösterreich, Burgenland

Geprüfte Dateien:
* `AustrianLawLean/StmkWFG/Foerderungswerber.lean`
* `AustrianLawLean/OoeWBFG/Foerderungswerber.lean`
* `AustrianLawLean/BgldWFG/Grundsaetze.lean`
* `AustrianLawLean/Fragen/WohnbaufoerderungLaender.lean`

Hinweis zu `ABGLEICH.md`: Die im Prüfauftrag genannte Datei `ABGLEICH.md` liegt im Prüfpaket nicht vor (`files.txt` enthält ausschließlich die vier oben genannten `.lean`-Dateien). Eine Gegenprüfung von `ABGLEICH.md` konnte daher nicht durchgeführt werden.

## Kurzantworten zu den Prüffragen

1. **Steiermark (`StmkWFG/Foerderungswerber.lean`):**
   * Die Aufzählung der vier Vorhaben stimmt; bei den Werbern werden jedoch **Gemeinden und Gemeindeverbände** in `.gemeinde` zusammengelegt, obwohl § 7 Abs 1 Z 1 lit a nur Gemeinden nennt (Klasse 2), und die Voraussetzung **„zur eigenen Wohnversorgung“** (§ 7 Abs 1 Z 3) fehlt im Modell wie unter `## Nicht modelliert` (Klasse 2).
   * Die Grenze **„mindestens 3 Wohnungen“** ist mit `decide (3 ≤ n)` korrekt übertragen und in `eigentumswohnungen_grenze` beidseitig abgesichert (`2` → `false`/`nein`, `3` → `true`/`ja`).
   * Die Deutung „Ausnahme nach Abs 2 Satz 2 („kann“) führt zu `Wertung.offen`“ ist als Ermessenslesart vertretbar, aber **im Dateikopf und im gesamten Modul nicht als Lesart gekennzeichnet** (Klasse 3).
2. **Oberösterreich (`OoeWBFG/Foerderungswerber.lean`):**
   * Die Lesart „Überlassung nur an förderbare Personen als Förderungsvoraussetzung“ (`ergebnis`) ist im Dateikopf (`## Befunde`), im Docstring von `ergebnis`, im Beispiel und im Theorem `ueberlassung_nein_bei_verstoss` ausdrücklich als **Lesart** markiert.
   * Für Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser ist sie als Lesart vertretbar. Für **Wohnheime** trägt der Wortlaut von § 7 Abs 1 Z 2 sie jedoch **nicht**, weil der `wobei`-Satz Wohnheime ausdrücklich ausnimmt; `ergebnis` wendet die Bedingung dennoch pauschal auf `.wohnheime` an (Klasse 2).
3. **Burgenland (`BgldWFG/Grundsaetze.lean`):**
   * Die Ungleichungsrichtung bei „zumindest 10%“ (`gesamtbaukostenCent ≤ 10 * eigenmittelCent`) ist korrekt, exakt ohne Rundungsfehler und in `eigenmittel_grenze` beidseitig abgesichert (`100 000` vs. `99 999` Cent bei `1 000 000` Cent). Auch `eigenmittel_monoton` hat die richtige Richtung.
   * Die Zählung der Darlehen in `darlehenZulaessig` (`bestehend + 1 ≤ 2`, neues Darlehen wird mitgezählt) ist als Lesart sauber markiert und in `darlehen_grenze` beidseitig abgesichert (`1` vs. `2` bestehende Darlehen).
   * Zwei Befunde behaupten jedoch mehr, als Code und Sätze hergeben (übersehene Barrierefreiheits-Ausnahme bei `darlehen_grenze` und fehlende Hypothese `barrierefrei = false` bei `darlehen_offen_bei_offen`, jeweils Klasse 3).
4. **Fragen (`Fragen/WohnbaufoerderungLaender.lean`):**
   * Alle sechs Hauptantworten (`nein`, `offen`, `false`, `offen`, `ja`, `offen`) und die Cent-Umrechnung in `frage_bgld_zehn_prozent` stimmen mit den Theoremen darunter überein. Kleinere Unschärfen bestehen beim Zusatzsatz „nicht für Miete“ in `frage_ooe_eltern_eigentum` und bei der Formulierung der Barrierefreiheits-Ausnahme in `frage_bgld_drittes_darlehen` (Klasse 4).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche (Modellfehler gegen den Gesetzestext)

#### 2.1 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` — `ergebnis` (Z. 124–129) und `ueberlassung_nein_bei_verstoss` (Z. 194–198)
* **Klasse:** 2 (Modellfehler)
* **Satz des Gesetzes (§ 7 Abs 1 Z 2 Oö. WBFG 1993):** „gemeinnützigen Bauvereinigungen, Gemeinden oder privaten Bauträgern für die Errichtung von Wohnungen, Wohnhäusern, Eigenheimen, Reihenhäusern **und Wohnheimen**, wobei geförderte **Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser** nur an förderbare Personen überlassen werden dürfen […]“
* **Was das Modell daraus macht:** `ergebnis` prüft im Zweig für Z 2 (`| _ => if f.ueberlassungAnFoerderbare then .offen else .nein`) die Überlassungspflicht pauschal für alle Vorhaben, also auch für `.wohnheime`. Der Wortlaut von Z 2 nimmt Wohnheime im `wobei`-Satz jedoch ausdrücklich aus. Auch `beispielBauvereinigungWohnheim` (Z. 150–153) und `ueberlassung_nein_bei_verstoss` (Z. 196–197) verwenden ein Wohnheim als Beispiel für die Überlassungsregel.
* **Gegenbeispiel:** Für `f = { werber := .gemeinnuetzigeBauvereinigung, vorhaben := .wohnheime, foerderbar := false, ueberlassungAnFoerderbare := false, erwerbsart := .miete, verwandterInGeraderLinie := false }` liefert `ergebnis f = .nein`, obwohl § 7 Abs 1 Z 2 für Wohnheime keine Überlassungspflicht an förderbare Personen vorschreibt.

#### 2.2 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `Werber.gemeinde` (Z. 78–79) und `inAbs1` (Z. 126–135)
* **Klasse:** 2 (Modellfehler)
* **Satz des Gesetzes (§ 7 Abs 1 Z 1 lit a vs. Z 2 lit a und Z 4 lit a Stmk. WFG 1993):** Z 1 (Eigentumswohnungen) nennt unter lit a nur **„Gemeinden“**, während Z 2 (Mietwohnungen) und Z 4 (Wohnheime) unter lit a **„Gemeinden und Gemeindeverbänden“** nennen.
* **Was das Modell daraus macht:** `Werber` fasst Gemeinden und Gemeindeverbände in einem einzigen Konstruktor `.gemeinde` zusammen (Docstring Z. 78: `§ 7 Abs 1 Z 1 lit a, Z 2 lit a, Z 4 lit a: Gemeinden und Gemeindeverbände`), und `inAbs1 .gemeinde .eigentumswohnungen n` erlaubt Eigentumswohnungen ab 3 Wohnungen. Gemeindeverbände sind im Modell nicht von Gemeinden trennbar und werden entgegen Z 1 lit a auch für Eigentumswohnungen zugelassen (weder als eigener Konstruktor modelliert noch unter `## Nicht modelliert` ausgenommen). Zudem lässt `## Befunde` (Z. 54–55) die Gemeindeverbände bei Z 2 unerwähnt.
* **Gegenbeispiel:** Ein Gemeindeverband für ein Eigentumswohnungs-Bauvorhaben mit 3 Wohnungen fällt nicht unter § 7 Abs 1 Z 1 lit a, ergibt über `.gemeinde` aber `inAbs1 .gemeinde .eigentumswohnungen 3 = true`.

#### 2.3 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `Fall` (Z. 114–122) und `inAbs1` (Z. 131)
* **Klasse:** 2 (Modellfehler)
* **Satz des Gesetzes (§ 7 Abs 1 Z 3 Stmk. WFG 1993):** „für die Errichtung von Eigenheimen: natürlichen Personen **zur eigenen Wohnversorgung**“.
* **Was das Modell daraus macht:** `inAbs1 .natuerlichePerson .eigenheim _ => true`. Die Voraussetzung „zur eigenen Wohnversorgung“ fehlt als Feld in `Fall` und als Bedingung in `inAbs1` und ist auch nicht unter `## Nicht modelliert` (Z. 57–66) ausgewiesen; sie steht nur unverbindlich im Docstring von `Werber.natuerlichePerson` (Z. 82).
* **Gegenbeispiel:** Eine natürliche Person, die ein Eigenheim nicht zur eigenen Wohnversorgung (etwa zur Vermietung oder Veräußerung) errichtet, erfüllt § 7 Abs 1 Z 3 nicht, erhält im Modell aber `inAbs1 = true` (und bei Vorliegen der übrigen Felder `ergebnis = .ja`).

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / unmarkierte Lesarten

#### 3.1 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — Dateikopf / `## Befunde` (Z. 50–51) und `ergebnis` (Z. 150–159)
* **Klasse:** 3 (unmarkierte Lesart und Prosa-Überhöhung)
* **Satz des Gesetzes (§ 7 Abs 1, Abs 2 Satz 1 und 2, Abs 3 Stmk. WFG 1993):** Abs 2 Satz 2 verwendet „kann […] gewährt werden“; Abs 1, Abs 2 Satz 1 und Abs 3 verwenden „dürfen nur gewährt werden“.
* **Was das Modell daraus macht:**
  1. Die Umsetzung der Ausnahme nach Abs 2 Satz 2 als `Wertung.offen` ist als Ermessenslesart zwar vertretbar, aber **im Dateikopf und in der gesamten Datei nirgends als Lesart gekennzeichnet** (anders als in `OoeWBFG` und `BgldWFG`).
  2. Für den Regelfall liefert `ergebnis` `.ja`, und die Prosa schreibt „Die Gewährung nach Abs 1 ist, wenn die Voraussetzungen erfüllt sind, `ja`“ (Z. 152) bzw. „gefördert“ (Z. 163), obwohl § 7 Abs 1–3 nur notwendige Voraussetzungen („dürfen nur gewährt werden“) formuliert und weitere Förderbedingungen laut `## Nicht modelliert` nicht geprüft werden.

#### 3.2 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `## Befunde` (Z. 47–49), `nahestehend_nur_eigenheim` (Z. 218–224) und `ohne_eigentum_keine_ausnahme_ausser_eigenheim` (Z. 230–233)
* **Klasse:** 3 (Prosa-Überhöhung / nicht mitbewiesene Teile)
* **Behauptung in `## Befunde`:** „Bei Mietwohnungen, Eigentumswohnungen und Wohnheimen ohne Eigentumsnachweis gibt es keine Ausnahme (`ohne_eigentum_keine_ausnahme_ausser_eigenheim`).“
* **Was der Lean-Satz tatsächlich beweist:** `ohne_eigentum_keine_ausnahme_ausser_eigenheim` beweist lediglich einen einzigen Mietwohnungs-Beispielsfall (`beispielGemeindeMiete`). Eigentumswohnungen und Wohnheime werden darin überhaupt nicht bewiesen. Auch `nahestehend_nur_eigenheim` beweist nur drei Einzelpaare statt einer All-Aussage über alle `(w, v) ≠ (.natuerlichePerson, .eigenheim)`.

#### 3.3 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `## Befunde` (Z. 50–51) und `nahestehend_ist_offen` (Z. 226–228)
* **Klasse:** 3 (Prosa-Überhöhung / nicht mitbewiesener All-Anspruch)
* **Behauptung:** `## Befunde` (Z. 51) behauptet „`ergebnis` liefert dann `Wertung.offen`, nie `ja`“ und der Docstring (Z. 226) „sie ergibt `offen`, nie `ja`“.
* **Was der Lean-Satz tatsächlich beweist:** `theorem nahestehend_ist_offen : ergebnis beispielEigenheimNahestehend = .offen` beweist nur einen einzelnen Beispielsfall, keine All-Aussage (`∀ f, … → ergebnis f ≠ .ja`).

#### 3.4 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `## Befunde` (Z. 43–46) und `eigenheim_ohne_staatsbuerger` (Z. 207–212)
* **Klasse:** 3 (nicht mitbewiesener Teil einer Doppelbehauptung)
* **Behauptung in `## Befunde`:** „Eigenheime für natürliche Personen brauchen Staatsbürgerschaft **und Begünstigung** (`eigenheim_ohne_staatsbuerger`)“.
* **Was der Lean-Satz tatsächlich beweist:** `eigenheim_ohne_staatsbuerger` beweist nur den Fall `f.staatsbuergerOderGleichgestellt = false`. Der Fall `f.beguenstigt = false` ist in der gesamten Datei weder durch einen Satz noch durch ein Beispiel abgedeckt.

#### 3.5 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` — `ueberlassung_nein_bei_verstoss` (Z. 194–198)
* **Klasse:** 3 (Prosa-Überhöhung / nicht mitbewiesene Teile)
* **Behauptung im Docstring:** „ohne Überlassung an förderbare Personen keine Förderung für eine Bauvereinigung, Gemeinde oder einen privaten Bauträger.“
* **Was der Lean-Satz tatsächlich beweist:** Bewiesen wird nur ein einzelner Beispielsfall für einen privaten Bauträger (`beispielPrivatOhneUeberlassung = .nein`); Bauvereinigungen und Gemeinden mit `ueberlassungAnFoerderbare = false` werden nicht bewiesen (und das zweite Konjunkt prüft ein Wohnheim mit `ueberlassungAnFoerderbare = true`).

#### 3.6 `AustrianLawLean/BgldWFG/Grundsaetze.lean` — `## Befunde` (Z. 35–38) zu `darlehen_grenze`
* **Klasse:** 3 (Prosa-Überhöhung / übersehene Ausnahme)
* **Behauptung in `## Befunde`:** „Mit zwei bestehenden ist es **nur** zulässig, wenn die Ausnahme (berücksichtigungswürdige Gründe) bejaht wird.“
* **Was das Modell tatsächlich macht (`darlehenZulaessig`, Z. 69–72):** Bei `barrierefrei = true` ist ein drittes Darlehen auch ohne berücksichtigungswürdige Gründe zulässig (vgl. `beispiele_erreichen_alle_ausgaenge`, Z. 154).
* **Gegenbeispiel:** `darlehenZulaessig 2 true .nein = .ja`.

#### 3.7 `AustrianLawLean/BgldWFG/Grundsaetze.lean` — `## Befunde` (Z. 39–40) und `darlehen_offen_bei_offen` (Z. 140–142)
* **Klasse:** 3 (Prosa-Überhöhung / fehlende Hypothese)
* **Behauptung in `## Befunde`:** „Sind die berücksichtigungswürdigen Gründe nicht entschieden, bleibt das Darlehen über der Grenze `offen`, nie `ja`.“
* **Was der Lean-Satz tatsächlich beweist:** `darlehenZulaessig 2 false .offen = .offen`. Zum einen wird nur der Einzelwert `bestehend = 2` (nicht allgemein `2 ≤ bestehend`) bewiesen; zum anderen verschweigt die Prosa die wesentliche Bedingung `barrierefrei = false`.
* **Gegenbeispiel:** `darlehenZulaessig 2 true .offen = .ja`.

---

### Klasse 4 — Kleinere Unschärfen

#### 4.1 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `Werber.kirchlicheOderMildtaetigeKoerperschaft` (Z. 84–86)
* **Klasse:** 4 (Unschärfe in Aufzählung/Docstring)
* **Satz des Gesetzes (§ 7 Abs 1 Z 4 lit c Stmk. WFG 1993):** „Körperschaften, **Personenvereinigungen oder Vermögensmassen**, die […] kirchlichen, gemeinnützigen oder mildtätigen Zwecken dienen.“
* **Befund:** Konstruktorname und Docstring nennen nur „Körperschaften“ und lassen Personenvereinigungen und Vermögensmassen weg.

#### 4.2 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `mietwohnung_keine_natuerliche_person` (Z. 241–243) und `## Befunde` (Z. 54–55)
* **Klasse:** 4 (nicht ausgewiesene Definitionsentfaltung / abgeschwächte Aussage)
* **Befund:** Der Beweis ist eine reine Definitionsentfaltung (`:= rfl`), ohne dass der Docstring dies ausweist. Zudem beweist der Satz nur `inAbs1 .natuerlichePerson .mietwohnungen n = false`, nicht `ergebnis f = .nein`, obwohl der Befund die Unabhängigkeit von Abs 2 und Abs 3 hervorhebt.

#### 4.3 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` — `natuerlich_kein_wohnheim` (Z. 179–181) und `verwandter_miete_mit_grenze` (Z. 189–192)
* **Klasse:** 4 (abgeschwächte Teil-/Einzelbeispiel-Beweise)
* **Befund:** `natuerlich_kein_wohnheim` prüft aus Z 2 nur `.gemeinde` (nicht gemeinnützige Bauvereinigungen oder private Bauträger) und nicht die zulässigen Vorhaben für natürliche Personen; `verwandter_miete_mit_grenze` beweist die Anwendbarkeit bei Miete nur für ein einzelnes Beispiel statt allgemein für `f.erwerbsart = .miete`.

#### 4.4 `AustrianLawLean/BgldWFG/Grundsaetze.lean` — `## Befunde` (Z. 37–38)
* **Klasse:** 4 (widersprüchliche Erläuterung der alternativen Lesart)
* **Befund:** Der Satz „Der Wortlaut ‚bestehen‘ lässt auch die Auslegung zu, dass nur der Bestand nach der Förderung zählt; das Modell folgt der hier genannten Lesart.“ widerspricht sich selbst: „Das neue Darlehen wird zu den bestehenden gezählt“ (`bestehend + 1`) *ist* der Bestand nach der Förderung; die abweichende Gegenlesart wäre der Bestand *vor* der Förderung.

#### 4.5 `AustrianLawLean/Fragen/WohnbaufoerderungLaender.lean` — `frage_ooe_eltern_eigentum` (Z. 56–70)
* **Klasse:** 4 (Zusatzsatz nicht im Frage-Theorem mitbewiesen)
* **Befund:** Die Antwort enthält den Zusatz „Das gilt nur für den Eigentumserwerb, nicht für Miete.“, während `frage_ooe_eltern_eigentum` nur den Eigentumserwerb (`= false`) beweist (der Mietfall ist lediglich im Hauptmodul in `verwandter_miete_mit_grenze` bewiesen).

#### 4.6 `AustrianLawLean/Fragen/WohnbaufoerderungLaender.lean` — `frage_bgld_drittes_darlehen` (Z. 107–114)
* **Klasse:** 4 (ungenaue Frageformulierung gegen den Gesetzeswortlaut)
* **Satz des Gesetzes (§ 4 Abs 1 Z 6 Bgld. WFG 2018):** Ausgenommen sind „Darlehen **für Maßnahmen zur Schaffung von Barrierefreiheit**“.
* **Befund:** Die Frage formuliert „die Wohnung ist nicht barrierefrei umgebaut“, was eher den Ausgangszustand der Wohnung beschreibt als den Zweck des neuen Darlehens (`barrierefrei := false` bedeutet, dass das dritte Darlehen nicht der Schaffung von Barrierefreiheit dient).

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 7, Klasse 4: 6

---

## Erledigung

Gemini hat zwei Antworten geliefert, die ich am Wortlaut nachgeprüft habe. Alle Befunde wurden gegen Code und RIS
geprüft; keiner wurde übernommen, ohne dass der Wortlaut es trägt.

| Fund | Erledigung |
|---|---|
| 2.1 OÖ Überlassung bei Wohnheimen | Behoben. `AustrianLawLean/OoeWBFG/Foerderungswerber.lean`, `ueberlassungOk`: Wohnheime sind vom `wobei`-Satz ausgenommen (Wortlaut Z 2 nennt Wohnungen, Wohnhäuser, Eigenheime, Reihenhäuser). Beispiel `beispielWohnheimOhneUeberlassung` bleibt `offen`. |
| 2.2 Stmk Gemeindeverbände bei Eigentumswohnungen | Behoben. `Werber.gemeindeverband` als eigener Konstruktor, `inAbs1` lässt ihn nicht für Eigentumswohnungen zu (`gemeindeverband_keine_eigentumswohnung`). |
| 2.3 Stmk „zur eigenen Wohnversorgung“ fehlt | Behoben. Tatsachenfeld `zurEigenenWohnversorgung` im `Fall`, `wohnversorgungVerstoss` in `ergebnis`, Sätze `eigenheim_ohne_wohnversorgung`. |
| 3.1 Stmk Ermessen nicht als Lesart markiert, Prosa „ja“ | Behoben. Befund als „Lesart“ gekennzeichnet; Docstring von `ergebnis` nennt die nicht geprüften Förderbedingungen. |
| 3.2 Stmk „keine Ausnahme“ nur für Beispiel | Behoben. `keine_ausnahme_ausser_eigenheim` gilt für jede Kombination (Beweis über alle Fälle). |
| 3.3 Stmk `nahestehend_ist_offen` nur Beispiel | Behoben. `ergebnis_nahestehend_offen` für alle Fälle mit den Voraussetzungen. |
| 3.4 Stmk Begünstigung nicht bewiesen | Behoben. `eigenheim_ohne_begueunstigung` ergänzt; Befund nennt beide Fälle. |
| 3.5 OÖ „keine Förderung für Bauvereinigung/Gemeinde/Bauträger“ | Behoben durch Einschränkung der Aussage: Der Satz nennt jetzt nur die Beispiele (privater Bauträger, Wohnheim); ein allgemeiner Satz wird nicht behauptet. |
| 3.6 Bgld „nur zulässig, wenn die Ausnahme bejaht wird“ übersieht Barrierefreiheit | Behoben. Befund nennt Barrierefreiheit (Tatsache) und berücksichtigungswürdige Gründe (Wertung). |
| 3.7 Bgld `darlehen_offen_bei_offen` nur n = 2, ohne Barrierefreiheit | Behoben. Allgemein für `n ≥ 2` mit `barrierefrei = false`. |
| 4.1 Stmk Personenvereinigungen fehlen | Behoben. Docstring nennt Körperschaften, Personenvereinigungen und Vermögensmassen. |
| 4.2 Stmk Definitionsentfaltung nicht ausgewiesen | Behoben. `mietwohnung_keine_natuerliche_person` als „ausgewiesen“ markiert. |
| 4.3 OÖ `natuerlich_kein_wohnheim` | Nicht geändert. Der Satz beweist genau das, was sein Name sagt (natürliche Person und Wohnheim); Z 2 ist in `ergebnis` getrennt geprüft. |
| 4.4 Bgld „Der Wortlaut lässt auch…“ widersprüchlich | Behoben. Gegenlesart korrigiert: zählt nur die Darlehen vor der Förderung. |
| 4.5 Frage Eltern: Miete nicht bewiesen | Behoben. Das Theorem `frage_ooe_eltern_eigentum` beweist beide Erwerbsarten. |
| 4.6 Frage Bgld „nicht barrierefrei umgebaut“ | Behoben. Formulierung: das dritte Darlehen dient nicht der Barrierefreiheit. |

Gate: siehe `PR.md` und Commit-Nachricht; die Integration (Modultabelle, Importe, `stand.json`) folgt im letzten Commit.
