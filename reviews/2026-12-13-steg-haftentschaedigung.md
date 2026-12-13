# Semantische Prüfung: Strafrechtliches Entschädigungsgesetz 2005 (StEG)

Geprüfte Dateien:
* `AustrianLawLean/StEG/Anspruch.lean`
* `AustrianLawLean/StEG/Hoehe.lean`
* `AustrianLawLean/StEG/Verfahren.lean`
* `AustrianLawLean/Faelle/Haftentschaedigung.lean`
* `AustrianLawLean/Fragen/Haftentschaedigung.lean`

Gesamtüberblick: Die Grundstruktur des Pakets ist sorgfältig gearbeitet — die Grenzwerte des § 5 Abs 2 (20/50 Euro inklusive), die Zuordnung der Ausschlüsse des § 3 Abs 1 Z 2 bis 5 im Lean-Code von `StEG/Anspruch.lean`, die Ermessens- und Mitverschuldensschranken (§ 3 Abs 2, § 4 Abs 2), die ehrlichen Ergebnistypen (`ArtErgebnis`, `KostenErgebnis` mit `Verfeinerbar`/`Monoton`/`Exakt`) sowie sämtliche Zahlen-, Cent- und Datumsberechnungen sind stimmig. Gefunden wurden jedoch ein Modellfehler beim Zusammenspiel der Hemmungsgründe des § 8 Abs 2, zwei direkte sachliche Widersprüche in der Prosa (darunter eine falsche Aussage zum Anwendungsbereich des § 3 Abs 1 Z 3 und eine ins Gegenteil verkehrte Satzüberschrift), fünf Lücken bzw. unausgewiesene Lesarten sowie sechs kleinere Unschärfen.

---

## Klasse 1 — Fehler im Modell

### 1.1 `AustrianLawLean/StEG/Verfahren.lean` — `aufforderungHemmung` (Z. 96–99)
* **Gesetzestext (§ 8 Abs 2 StEG):** Die Verjährung wird sowohl durch eine Aufforderung gemäß § 9 (Satz 1) als auch bei Wiederaufnahme eines Strafverfahrens zum Nachteil der geschädigten Person (§ 11) bis zur Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren (Satz 2) gehemmt.
* **Modell:** `aufforderungHemmung` prüft `if a.toTag ≤ fristEndeOhneHemmung v then hemmungTage a v.antwort else 0`. Die Hemmung durch Wiederaufnahme (`v.wiederaufnahmeTage`) wird dabei nicht berücksichtigt.
* **Problem & Gegenbeispiel:** Verlängert eine vorhergehende Wiederaufnahme zum Nachteil die noch offene Verjährungsfrist über `fristEndeOhneHemmung v` hinaus, ist eine danach, aber noch vor dem verlängerten Fristende erhobene Aufforderung rechtzeitig — dennoch liefert `aufforderungHemmung` den Wert `0`.
  * *Gegenbeispiel:* Ausgehend von `beispielVerjaehrung` (`kenntnis = 10.01.2026`, `fristEndeOhneHemmung = 10.01.2029`) mit `wiederaufnahmeTage := 100` (Fristende ohne Aufforderung: `20.04.2029`) und `aufforderung := some ⟨2029, 2, 1⟩` (noch 78 Tage vor Ablauf der Frist) ergibt `aufforderungHemmung` wegen `2029-02-01 > 2029-01-10` fehlerhaft `0` statt der dreimonatigen Hemmung.

---

## Klasse 2 — Falsche Behauptung in Prosa

### 2.1 `AustrianLawLean/StEG/Verfahren.lean` — `aufforderung_verlaengert` (Docstring Z. 113)
* **Behauptung in Prosa:** Die Überschrift des Docstrings lautet `**Satz (Aufforderung verlängert nie):**`, unmittelbar gefolgt von „Eine Aufforderung verkürzt die Klagefrist nie.“
* **Tatsächliche Aussage im Lean-Code:** `klagefristEnde { v with aufforderung := none } ≤ klagefristEnde { v with aufforderung := some a }` beweist, dass die Klagefrist *mit* Aufforderung nie kürzer ist als *ohne* Aufforderung (sie verlängert sich oder bleibt gleich).
* **Widerspruch:** Die Überschrift „Aufforderung verlängert nie“ behauptet exakt das Gegenteil des bewiesenen Satzes und des eigenen Folgesatzes (es müsste „Aufforderung verkürzt nie“ heißen).

### 2.2 `AustrianLawLean/Faelle/Haftentschaedigung.lean` — `## Was der Fall zeigt`, Punkt „Die Variante“ (Z. 23)
* **Behauptung in Prosa:** Zum Ausschluss wegen Zurechnungsunfähigkeit (§ 3 Abs 1 Z 3 StEG) heißt es: „Der Ausschluss ist nur bei ungerechtfertigter Haft **und Wiederaufnahme** vorgesehen: Eine gesetzwidrige Haft schließt er nicht aus (`StEG.Anspruch.gesetzwidrig_nie_ausgeschlossen`).“
* **Gesetzestext (§ 3 Abs 1 Z 3 StEG):** „Eine Haftung des Bundes ist ausgeschlossen, soweit […] 3. **im Fall der ungerechtfertigten Haft** die geschädigte Person nur deshalb nicht verfolgt wurde, weil sie die Tat im Zustand der Zurechnungsunfähigkeit begangen hatte;“ — die Wiederaufnahme ist in Z 3 gerade *nicht* genannt (anders als in Z 5).
* **Tatsächliche Aussage im Lean-Code:** Auch `StEG.Anspruch.ausschluss` (`AustrianLawLean/StEG/Anspruch.lean`, Z. 200–203) prüft im Zweig `.wiederaufnahme` nur `gesetzesaenderung` (Z 4) und `diversion` (Z 5), nicht `zurechnungsunfaehig`.
* **Gegenbeispiel:** `Anspruch.pruefeArt { lageA with neuentscheidung := .freispruchOderAusserVerfolgung, zurechnungsunfaehig := true } .wiederaufnahme` ergibt `.anspruch ⟨true, false, true⟩` und nicht `.ausgeschlossen .zurechnungsunfaehig`.

---

## Klasse 3 — Lücke

### 3.1 `AustrianLawLean/StEG/Verfahren.lean` — `rueckforderbar` und `rueckforderung_grenzen` (Z. 306–312)
* **Gesetzestext (§ 11 Abs 2 StEG):** „Nach Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren sind die nach Abs. 1 aufgeschobenen Rechtshandlungen nachzuholen, das unterbrochene Gerichtsverfahren fortzusetzen **oder** bereits geleistete Entschädigungen zurückzufordern, **sofern** die geschädigte Person diese Beträge nicht gutgläubig verbraucht hat.“
* **Problem:** `rueckforderbar (bereitsGeleistet gutglaeubigVerbraucht : Bool) : Bool := bereitsGeleistet && !gutglaeubigVerbraucht` blendet alle übrigen Tatbestandsmerkmale des § 11 Abs 2 aus: Weder wird geprüft, ob überhaupt eine Wiederaufnahme zum Nachteil stattfand, noch ob diese rechtskräftig beendet ist, noch ob ihr Ausgang die Grundlage des Ersatzanspruchs beseitigt hat (endet das wiederaufgenommene Verfahren erneut mit Freispruch, ist nichts zurückzufordern). Diese fehlenden Merkmale sind unter `## Nicht modelliert` nicht ausgewiesen; der Satz `rueckforderung_grenzen` behauptet pauschal: „Zurückzufordern ist nur, was geleistet und nicht gutgläubig verbraucht wurde.“ Zudem weicht der Docstring in Z. 306 vom Gesetzeswortlaut ab („soweit“ statt „sofern“).

### 3.2 `AustrianLawLean/StEG/Verfahren.lean` — `fristEndeOhneHemmung` (Z. 87–93) und `## Lesarten` (Z. 29)
* **Gesetzestext (§ 8 Abs 1 Satz 2 StEG):** „Sind der geschädigten Person diese Voraussetzungen nicht bekannt geworden oder ist der Schaden aus einer gerichtlich strafbaren Handlung entstanden, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist, so verjährt ein solcher Ersatzanspruch **erst** in zehn Jahren nach der Festnahme oder der Anhaltung.“
* **Problem:** Im `if v.zehnJahre`-Zweig ersetzt `(plusJahre v.festnahme 10).toTag` den gesamten `else`-Zweig — nicht nur das Mindestjahr nach Rechtskraft (was in `## Lesarten` Z. 29 offen ausgewiesen ist), sondern auch die dreijährige Kenntnisfrist aus Satz 1. Im zweiten Fall des Satzes 2 (qualifizierte Vorsatztat mit später Kenntnis) kann `zehnJahre = true` die Verjährungsfrist dadurch gegenüber `zehnJahre = false` *verkürzen*, obwohl Satz 2 mit „erst in zehn Jahren“ eine Verlängerung anordnet.
* **Gegenbeispiel:** `festnahme = 01.01.2020`, `kenntnis = 01.01.2028`, `rechtskraft = none`: Mit `zehnJahre = false` endet die Frist am `01.01.2031`, mit `zehnJahre = true` bereits am `01.01.2030` (ein Jahr früher). Diese Auswirkung auf die Kenntnisfrist ist unter `## Lesarten` nicht dokumentiert.

### 3.3 `AustrianLawLean/StEG/Verfahren.lean` — `klagefristEnde` (Z. 102–103)
* **Problem:** `klagefristEnde v := fristEndeOhneHemmung v + aufforderungHemmung v + v.wiederaufnahmeTage` addiert beide Hemmungszeiträume stets ungekürzt auf. Fallen Aufforderungsfrist (§ 9 Abs 1) und Wiederaufnahme zum Nachteil (§ 11 Abs 1 Satz 1: Aufschub der Erklärung nach § 9 Abs 1 bis zur Rechtskraft) zeitlich zusammen, werden überlappende Tage doppelt als Hemmung gezählt. Dass Überlappungen nicht behandelt werden, ist weder unter `## Lesarten` noch unter `## Nicht modelliert` vermerkt.

### 3.4 `AustrianLawLean/StEG/Verfahren.lean` — `Verjaehrung.festnahme` (Z. 72–73)
* **Gesetzestext (§ 8 Abs 1 Satz 2 StEG):** „erst in zehn Jahren nach der Festnahme oder der Anhaltung.“
* **Problem:** Der Docstring zu `Verjaehrung.festnahme` legt dies stillschweigend fest als „Tag der Festnahme oder des **Beginns** der Anhaltung (Abs 1 Satz 2)“. Ob die Zehnjahresfrist bei einer länger dauernden Anhaltung ab deren Beginn oder erst nach Beendigung der Anhaltung läuft, steht so nicht im Gesetzestext; diese Festlegung ist eine nicht als solche gekennzeichnete Lesart.

### 3.5 `AustrianLawLean/Fragen/Haftentschaedigung.lean` — `frage_diversion` (Z. 33–36)
* **Frage und Antwort:** Die Frage lautet allgemein „Habe ich einen Anspruch nach dem StEG?“; die Antwort beginnt mit einem uneingeschränkten „Nein, die Haftung des Bundes ist bei ungerechtfertigter Haft nach einem Rücktritt von der Verfolgung ausgeschlossen (§ 3 Abs 1 Z 5 StEG).“
* **Tatsächliche Aussage im Lean-Code:** Der Satz `frage_diversion` prüft ausschließlich `Anspruch.pruefeArt … .ungerechtfertigt = .ausgeschlossen .diversion`.
* **Problem:** Nach § 3 Abs 1 Z 5 StEG (und nach `StEG.Anspruch.gesetzwidrig_nie_ausgeschlossen`) schließt ein Rücktritt von der Verfolgung (Diversion) einen Anspruch wegen **gesetzwidriger Haft** (§ 2 Abs 1 Z 1) *nicht* aus. Im Modell bleibt `Anspruch.pruefeArt { Anspruch.muster with ausgang := .ausserVerfolgung, diversion := true } .gesetzwidrig` folgerichtig `.offen`. Die Antwort dürfte daher entweder nur für die ungerechtfertigte Haft „Nein“ sagen (oder müsste bei offener Rechtmäßigkeit der Haft auf den möglichen Anspruch nach § 2 Abs 1 Z 1 hinweisen).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/StEG/Verfahren.lean` — `rechtskraft_haelt_offen` (Z. 129–140) und `## Befunde` (Z. 42)
* **Befund:** `## Befunde` (Z. 42) behauptet allgemein: „und ein Jahr nach Rechtskraft gilt der Anspruch jedenfalls als nicht verjährt, solange keine Zehnjahresfrist gilt (`rechtskraft_haelt_offen`)“.
* **Tatsächliche Aussage im Lean-Code:** `rechtskraft_haelt_offen` trägt zusätzlich die Hypothese `(ha : v.aufforderung = none)` (im Satz-Docstring Z. 129 als „ohne Hemmung“ erwähnt). Diese Hypothese wird im Beweis (`hh` in Z. 135) gar nicht benötigt und schränkt den Satz unnötig ein; `ha` kann gestrichen werden, sodass der Satz exakt dem Befund entspricht.

### 4.2 `AustrianLawLean/StEG/Verfahren.lean` — Modulkopf zu § 12 StEG (Z. 5, 8, 18, 51–53)
* **Problem:** Der Modultitel nennt `§ 12 StEG` und Z. 18 zitiert § 12 Abs 2 wörtlich („Die geschädigte Person kann einen Ersatzanspruch nach § 1 Abs. 1 gegen das Organ […] im ordentlichen Rechtsweg nicht geltend machen“), im Modul existiert jedoch keine einzige Definition und kein Satz zu § 12 Abs 2 (unter `## Nicht modelliert` Z. 53 wird nur das Verhältnis zum AHG genannt, nicht dass § 12 Abs 2 selbst unmodelliert ist).

### 4.3 `AustrianLawLean/StEG/Anspruch.lean` — `## Befunde` (Z. 46)
* **Problem:** Der Punkt nennt nur `anspruch_ohne_ausschluss` für die Aussage zu ungerechtfertigter Haft *und* Wiederaufnahme; der Satz `anspruch_ohne_ausschluss` (Z. 319) beweist jedoch nur die ungerechtfertigte Haft, während der Wiederaufnahme-Teil im eigenen Satz `wiederaufnahme_anspruch_ohne_ausschluss` (Z. 330) steht.

### 4.4 `AustrianLawLean/StEG/Hoehe.lean` — `## Befunde` (Z. 29)
* **Problem:** `## Befunde` formuliert die Additivität (`rahmen_additiv`) allgemein („Der Mindestbetrag für zwei Zeiträume ist die Summe der Mindestbeträge; ebenso der Höchstbetrag“), ohne die Einschränkung „ohne Anrechnung“ (`angerechnet = 0`), die im Satz-Docstring (Z. 69) korrekt angegeben ist.

### 4.5 `AustrianLawLean/Faelle/Haftentschaedigung.lean` — `## Verwendete Normen` (Z. 30)
* **Problem:** Die Judikaturzeile führt `OGH RS0131058, RS0123973 (Verdachtslage nach Freispruch gemäß § 259 Z 3 StPO)` und `RS0126596 (Beginn der Verjährung)` an. Tatsächlich betreffen RS0131058 die Abweisung eines Unterbringungsantrags nach § 21 Abs 1 StGB, RS0123973 die analoge Anwendung auf § 336 StPO und RS0126596 den Verjährungsbeginn bei Wiederaufnahme nach einem EGMR-Urteil (§ 2 Abs 1 Z 3). Fall 6.24 behandelt dagegen einen unmittelbaren Freispruch nach § 259 Z 3 StPO bei ungerechtfertigter Haft (§ 2 Abs 1 Z 2), wo das Verbot der Verdachtslage direkt aus dem Gesetzeswortlaut (§ 3 Abs 2 Satz 2 StEG) folgt.

### 4.6 `AustrianLawLean/Fragen/Haftentschaedigung.lean` — `frage_aufforderung` (Z. 46–50)
* **Problem:** Die Frage („Ich habe den Bund am 1. Dezember 2028 schriftlich aufgefordert […]. Wird meine Frist länger?“) nennt weder das Kenntnisdatum noch das ursprüngliche Fristende, setzt im Beweis aber stillschweigend `Verfahren.beispielVerjaehrung` (Kenntnis 10. Jänner 2026, Fristende 10. Jänner 2029) aus `frage_frist_drei_jahre` voraus. Lägen Kenntnis und Fristende vor dem 1. Dezember 2028, wäre die Antwort im Modell „Nein“ (`beispiel_aufforderung_zu_spaet`).

---

Funde: Klasse 1: 1, Klasse 2: 2, Klasse 3: 5, Klasse 4: 6

## Erledigung

Prüfer: Gemini 4 Neon (medium). Jeder Fund wurde gegen den Gesetzestext (RIS, 13. Dezember 2026) und den Code geprüft.

| Fund | Entscheidung | Was geschehen ist |
|---|---|---|
| 1.1 `aufforderungHemmung` ignoriert die Wiederaufnahme | richtig, behoben | Die Hemmung wirkt, wenn die Aufforderung spätestens am letzten Tag der durch die Wiederaufnahme verlängerten Frist ergeht (`StEG/Verfahren.lean`: `aufforderungHemmung`); Beispiel `beispiel_aufforderung_in_wiederaufnahme` (Aufforderung am 1. Februar 2029, Fristende 18. Juli 2029); `wiederaufnahme_hemmt` ist jetzt „mindestens ein Tag je Tag“ (vorher Gleichheit, die mit der Änderung nicht mehr gilt, `aufforderungHemmung_mono`). |
| 2.1 Überschrift „Aufforderung verlängert nie“ | richtig, behoben | Überschrift lautet „Aufforderung verkürzt nie“. |
| 2.2 Fall: Z 3 gelte auch bei der Wiederaufnahme | richtig, behoben | Der Satz im Fall nennt jetzt nur die ungerechtfertigte Haft; für die Wiederaufnahme gelten Z 4 und 5. |
| 3.1 `rueckforderbar` blendet Merkmale aus | teilweise richtig, behoben | Die Verfahrenslage (zum Nachteil wiederaufgenommen, rechtskräftig beendet) ist jetzt Parameter; der Ausgang des Verfahrens bleibt „Nicht modelliert“ (Kopf, Docstring, Satzdocstring); „sofern“ statt „soweit“. |
| 3.2 Zehnjahresfrist kann kürzen | richtig, behoben (Lesart geändert) | Die Zehnjahresfrist ist jetzt die Untergrenze (`max` mit dem Ende nach Satz 1), Satz `zehn_jahre_nie_kuerzer`; Lesart im Kopf neu formuliert, mit Beispiel `beispiel_zehn_jahre_lesart` (Rechtskraft mehr als neun Jahre nach der Festnahme). Ist die Kenntnis nie eingetreten, setzt der Aufrufer sie auf den Tag der Festnahme. |
| 3.3 Hemmungen können sich überschneiden | richtig, als Lesart gekennzeichnet | Neuer Punkt „Zusammentreffen beider Hemmungen (Lesart)“ im Kopf; das Modell addiert (eher zu spät als zu früh). |
| 3.4 Beginn der Zehnjahresfrist | richtig, als Lesart gekennzeichnet | Neuer Punkt „Beginn der Zehnjahresfrist (Lesart)“ im Kopf, Docstring von `Verjaehrung.festnahme`. |
| 3.5 `frage_diversion` zu allgemein | richtig, behoben | Frage und Antwort beschränkt auf die ungerechtfertigte Haft; der Satz zeigt zusätzlich, dass die gesetzwidrige Haft `offen` bleibt. |
| 4.1 `ha` im Satz `rechtskraft_haelt_offen` überflüssig | richtig, behoben | Der Satz gilt jetzt ohne die Annahmen „keine Aufforderung“ und „keine Zehnjahresfrist“ (stärker); Befund angepasst. |
| 4.2 § 12 Abs 2 im Kopf zitiert, nicht modelliert | richtig, behoben | Unter „Nicht modelliert“ ausdrücklich genannt (auch § 2 Abs 2). |
| 4.3 Befund nennt nur einen der zwei Sätze | richtig, behoben | Beide Sätze genannt. |
| 4.4 Befund `rahmen_additiv` ohne „ohne Anrechnung“ | richtig, behoben | Ergänzt. |
| 4.5 Judikaturzeile des Falls | richtig, behoben | Zeile nennt RS0126070 und RS0124097, die der Fall verwendet; die Rechtssätze zur Ausdehnung verweisen auf `StEG/Anspruch.lean`. |
| 4.6 `frage_aufforderung` setzt das Kenntnisdatum voraus | richtig, behoben | Das Datum der Kenntnis und das Fristende stehen jetzt in der Frage. |
