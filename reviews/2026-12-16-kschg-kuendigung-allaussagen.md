Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: § 15 KSchG, Allaussagen zur Kündigung wiederkehrender Leistungen

Geprüft: `AustrianLawLean/KSchG/WiederkehrendAllaussagen.lean`, `AustrianLawLean/Fragen/KuendigungDauerschuld.lean`
gegen § 15 Abs 1 und 4, § 2 Abs 2 KSchG (Wortlaut im Kopf von `AustrianLawLean/KSchG/Wiederkehrend.lean`, mit dem
RIS-Volltext `L1-kschg-ganz.html.txt` verglichen: § 15 Abs 1 bis 4 wortgleich) und das Modul `Wiederkehrend`.
Beide neuen Module bauen mit `--wfail` fehlerfrei. Alle Beispielrechnungen von Hand nachgerechnet
(`wirksamZum r e = T` falls `e+f ≤ T`, sonst `T + ⌈(e+f-T)/6⌉·6`).

## Gesamturteil

Kein Fund der Klasse 1. Alle Sätze beweisen, was ihre Docstrings sagen; die Ungleichungsrichtungen stimmen, die Allaussagen
sind durch `∀` gedeckt, und alle Zahlen der Beispiele und Fragen stimmen. Es gibt zwei Funde der Klasse 2 (Frage 3, Einordnung
der Lesarten) und mehrere der Klasse 3 und 4.

## Zu den fünf Schwerpunkten

1. **Docstrings und Fragen gegen die Sätze.**
   * `wirksamZum_ist_frueheste`: Aussage `wirksamZum r e ≤ t` für jeden Termin `t ≥ e + frist`. Der Docstring („jeder
     solche Termin ist nicht früher als der Wirksamkeitszeitpunkt“) trifft das. Richtung stimmt.
   * `rechtzeitig_gdw`: stimmt (`e + frist ≤ T` genau dann, wenn das Ergebnis `T` ist; sonst mindestens `T + 6`).
   * `verspaetung_hoechstens_fuenf`: `≤ e + frist + 5` stimmt (Nat: `< +6` gleich `≤ +5`). Schärfe
     `verspaetung_fuenf_erreicht` stimmt: mit `e = T + 1 - frist` ist `e + frist = T + 1` und das Ergebnis `T + 6`.
     Die Bedingung `frist ≤ T + 1` ist hinreichend, nicht notwendig (der Docstring sagt nur „für jede Regel, deren …“,
     das ist korrekt). Die Beispiele (Abs 1: Monat 11, Fristablauf 13, Wirkung 18; `hoechstAbs2`: Monat 19, Fristablauf 25,
     Wirkung 30) stimmen.
   * `wirksamZum_mono_frist`, `abs1_rechtzeitig_bis_monat_10`: stimmen. Hinweis: Der Beweis von
     `abs1_raster_nicht_schlechter` ist richtig (der gesetzliche Termin `S` liegt auf dem Raster von `r`, weil
     `(12 - T) % 6 = 0`, und `e + frist ≤ e + 2 ≤ S`).
   * Frage 1: `(∀ e ≤ 10, … = 12) ∧ wirksamZum regelAbs1 11 = 18` deckt die Antwort. Frage 2: `∀ e, 12 ≤ e + 2 → … ≤ e + 2 + 5`
     deckt „höchstens fünf Monate“; „Nein“ auf „mehr als ein halbes Jahr länger“ ist richtig (5 < 6).

2. **Lesarten.** Siehe Fund 2 unten: Die Lesart „nach Ablauf = nicht vor Ablauf (`≤`)“ steht nur im Docstring von
   `wirksamZum_ist_frueheste`, im Kopf wird `wirksamZum_ist_frueheste` aber unter „Gesetzessätze“ geführt. Die
   Rasterlesart (erster Termin + 6 k) ist im Kopf ausdrücklich als Lesart gekennzeichnet.

3. **`vereinbarung_raster_verschoben`** ist im Satz selbst, im Docstring und im Kopf ehrlich als Grenze des Modells formuliert
   („Das ist keine Aussage darüber, ob … zum Nachteil … abweicht“). Der Satz selbst enthält keine Rechtsaussage zu § 2 Abs 2.
   Die Rechnung stimmt (`T = 11, f = 2, e = 10`: Fristablauf 12 > 11, also 17; gesetzlich 12). Einschränkung: Fund 1.

4. **Antwort „Offen“ in Frage 3:** passt nur zum Teil, Fund 1.

5. **Allaussagen:** `abs1_rechtzeitig_bis_monat_10` (∀ e ≤ 10), `verspaetung_hoechstens_fuenf` (∀ r e), `verspaetung_fuenf_erreicht`
   (∀ r mit Bedingung, ∃ e), `wirksamZum_mono_frist` (∀ t f f' e), `abs1_raster_nicht_schlechter` (∀ e, für r mit Bedingungen)
   sind durch `∀` gedeckt. Die Aussage „für jede Regel“ in `abs1_raster_nicht_schlechter` ist durch die Hypothesen auf
   `ersterTermin ∈ {0, 6, 12}` verengt, der Docstring nennt die Hypothesen vollständig (siehe Fund 7).

## Funde

### Fund 1 (Klasse 2, irreführend): Frage 3 beantwortet die gestellte Vergleichsfrage nicht, und „Das Modell hält die Klausel für wirksam“ widerspricht dem Schlusssatz

* **Beleg:** `Fragen/KuendigungDauerschuld.lean`, `frage_elf_monate_klausel`. Gefragt wird: „Das ist doch kürzer als das Gesetz,
  also günstig für mich?“ Der bewiesene Satz beantwortet das im Modell eindeutig: Nein, nicht in jedem Fall (Kündigung im
  Monat 10: 17 statt 12, also 5 Monate schlechter; Kündigung im Monat 9 dagegen 11 statt 12, also besser). „Offen“ ist nur die
  Rechtsfrage nach § 2 Abs 2 KSchG. Außerdem sagt die Antwort „Das Modell hält die Klausel für wirksam“ und gleich darauf,
  ob ein Nachteil vorliege, sage das Modell nicht. Wer „wirksam“ liest, versteht „kein Nachteil“; `vereinbarungWirksam`
  vergleicht aber nur Termin und Frist einzeln (Grenze des Modells) und `= true` ist hier kein Ergebnis zu § 2 Abs 2.
* **Vorschlag:** Antwort umstellen: „Nicht in jedem Fall. Im Modell ist die Klausel für Kündigungen bis Monat 9 günstiger,
  für Monat 10 ungünstiger (Wirkung zu Monat 17 statt 12). Ob sie deshalb nach § 2 Abs 2 KSchG unwirksam ist, bleibt offen;
  die Funktion `vereinbarungWirksam` prüft nur Termin und Frist je für sich und ist dafür keine Antwort.“ Den Satz „Das Modell hält
  die Klausel für wirksam“ streichen oder ausdrücklich als Ausgabe des Einzelvergleichs kennzeichnen. Wer die Aussage
  „günstig für einzelne Monate (Monat 9)“ nennt, sollte sie mit einem Satz oder `example` belegen
  (`wirksamZum {ersterTermin := 11, frist := 2} 9 = 11`); bisher beweist kein Satz diese Seite.

### Fund 2 (Klasse 2, irreführend): Einordnung „Gesetzessätze“ gegen „Lesart“ im Dateikopf ist unvollständig

* **Beleg:** Kopf von `WiederkehrendAllaussagen.lean`: `wirksamZum_ist_frueheste`, `rechtzeitig_gdw` und
  `verspaetung_hoechstens_fuenf` stehen unter „Gesetzessätze (aus dem Wortlaut gerechnet)“; als Lesart wird nur das Raster
  genannt, auf dem `wirksamZum_mono_frist` und `abs1_raster_nicht_schlechter` „aufbauen“. Tatsächlich hängen alle drei
  „Gesetzessätze“ an beiden Lesarten: (a) Das Raster 6 k steckt in `wirksamZum` selbst, `verspaetung_hoechstens_fuenf`
  („fünf Monate“) folgt aus ihm. (b) „Nach Ablauf“ als `≤` ist nur im Docstring von `wirksamZum_ist_frueheste` als Lesart
  genannt. Bei strengem „nach“ (Fristablauf genau auf einem Termin schiebt auf den nächsten) wäre die Höchstverspätung sechs
  Monate, nicht fünf, und `rechtzeitig_gdw` hätte `<` statt `≤`. Dasselbe gilt für `site/befunde.md` (neuer Eintrag
  „… nie später als fünf Monate nach Fristablauf (scharf)“): keine Lesart genannt, obwohl AGENTS.md (Befunde) die Annahmen
  verlangt.
* **Vorschlag:** Im Kopf beide Lesarten ausdrücklich nennen und festhalten, dass die Sätze `wirksamZum_ist_frueheste`,
  `rechtzeitig_gdw`, `verspaetung_hoechstens_fuenf`, `verspaetung_fuenf_erreicht` unter ihnen gelten („Gesetzessätze“ nur
  für die Rechnungsrichtung, nicht für das Ergebnis). Im Befund `site/befunde.md` den Zusatz „(Lesart: Fristablauf genau
  auf einem Termin genügt; Raster erster Termin + 6 k)“ ergänzen. Auch Frage 2 sollte „im Modell, bei Fristablauf genau
  auf einem Termin gilt dieser Termin“ erwähnen; das steht bereits („wirkt sie dort“), aber ohne den Hinweis, dass das
  eine Lesart ist.

### Fund 3 (Klasse 3, Lücke): kein Satz zur Eindeutigkeit/Minimalität von Monat 11

* **Beleg:** Frage 1 behauptet „Bis einschließlich Monat 10“ als spätesten Zeitpunkt. Der Satz `frage_abo_monat_10_und_11`
  beweist `∀ e ≤ 10` und `wirksamZum regelAbs1 11 = 18`; dass jede spätere Kündigung (e ≥ 11) nicht zu Monat 12 wirkt, folgt
  erst aus `rechtzeitig_gdw` oder `spaetere_kuendigung_nie_frueher`, steht aber nicht in der Frage. `wirksamZum_ist_frueheste`
  hat außerdem kein Beispiel für die Minimalität: Das erste `example` zeigt nur, dass 18 ein Termin ≥ 13 ist, nicht dass
  12 nicht genügt, obwohl der Docstring „der Termin 18 ist der früheste“ sagt.
* **Vorschlag:** In `frage_abo_monat_10_und_11` statt der Einzelaussage `wirksamZum regelAbs1 11 = 18` die Aussage
  `∀ e, wirksamZum regelAbs1 e = 12 ↔ e ≤ 10` (aus `rechtzeitig_gdw`) beweisen; im Beispiel zu `wirksamZum_ist_frueheste` den
  Termin 12 ausschließen (`istTermin regelAbs1 12 = true ∧ ¬ 13 ≤ 12`).

### Fund 4 (Klasse 4, Prosa): „Verspätet (Fristablauf nach dem ersten Termin)“ im Docstring von `verspaetung_hoechstens_fuenf`

* **Beleg:** Die Hypothese ist `r.ersterTermin ≤ e + r.frist`, also Fristablauf nicht vor dem ersten Termin, der Fall
  Gleichheit (Kündigung im Monat 10) ist eingeschlossen und dort gerade nicht verspätet. Außerdem heißt im Modell jede
  Kündigung mit Fristablauf nach dem ersten Termin „verspätet“, auch eine im Monat 14 (Wirkung zu Monat 18, nur zwei
  Monate nach Fristablauf): Das ist „verspätet gegenüber dem ersten Termin“, nicht gegenüber dem tatsächlich wirkenden.
* **Vorschlag:** „Fristablauf nicht vor dem ersten Termin (bei Gleichheit rechtzeitig, sonst verspätet gegenüber dem ersten
  Termin)“. Der Kopf formuliert „eine fristgerechte Kündigung wirkt zum ersten Termin“ ebenfalls knapp: Fristgerecht
  gegenüber einem späteren Termin (Kündigung im Monat 14 zum Termin 18) wirkt zu einem späteren Termin.

### Fund 5 (Klasse 4, Prosa): Zeitpunkt „Monat n“ in den Fragen nicht erklärt

* **Beleg:** „Monat 10 / Monat 11“ in Frage 1 und 3 sind im Modell Zeitpunkte (nach n ganzen Monaten ab Vertragsbeginn), nicht
  „im 10. Kalendermonat“. Ein Laie liest „Kündige ich im Monat 11“ als den 11. Monat; dort endet die Frist nach dem
  Modell gerade nicht mehr zum Termin 12, die Antwort stimmt zufällig auch dort. „Gerechnet wird in ganzen Monaten“ erklärt das nicht.
* **Vorschlag:** In Frage 1 ergänzen: „‚Monat n‘ meint den Zeitpunkt n Monate nach Vertragsbeginn.“

### Fund 6 (Klasse 4, Prosa): Frage 2 nennt nicht, dass der Satz für die gesetzliche Regel instanziiert ist

* **Beleg:** `frage_hoechstens_fuenf_monate` instanziiert `verspaetung_hoechstens_fuenf` nur mit `regelAbs1`; die Frage
  heißt allgemein „mein Abo“. Der allgemeine Satz gilt für jede `Regel`, die Antwort sagt aber nicht, dass sie mit
  Abs-1-Termin (12) und Frist 2 rechnet. Kleiner Punkt: `verspaetung_hoechstens_fuenf` ist inhaltlich dasselbe wie das
  bestehende `hoechstens_halbes_jahr_nach_fristablauf` (`< +6`), nur in der anderen Form (`≤ +5`); als eigener Satz vertretbar,
  der Docstring könnte darauf verweisen.
* **Vorschlag:** In Antwort 2 „(gesetzliche Regel: erster Termin Monat 12, Frist zwei Monate)“; Docstring von
  `verspaetung_hoechstens_fuenf` um „entspricht `hoechstens_halbes_jahr_nach_fristablauf`, als Fünf-Monate-Schranke“ ergänzen.

### Fund 7 (Klasse 4, Prosa): Reichweite von `abs1_raster_nicht_schlechter`

* **Beleg:** Aus `r.ersterTermin ≤ 12` und `(12 - r.ersterTermin) % 6 = 0` folgt `ersterTermin ∈ {0, 6, 12}`; der
  Docstring nennt das nicht. Praktisch gemeint sind nur 6 und 12 (0 ist kein sinnvoller erster Termin; § 15 verlangt erst
  einen Termin zum Ablauf des ersten Jahres). Der Satz ist als Gegenstück zu `vereinbarung_raster_verschoben` (dort Termin 11)
  nützlich; seine Stärke (nur für Termine 6 und 12, mit Frist ≤ 2) wird im Kopf („Das Raster von Abs 1 liegt in dem
  der Vereinbarung“) nicht eingeschränkt.
* **Vorschlag:** Im Docstring ergänzen: „d. h. für erste Termine 0, 6 und 12 und Fristen bis zwei Monate“.

### Fund 8 (Klasse 4, Prosa): Beispiel-Docstring zu `wirksamZum_ist_frueheste`

* **Beleg:** Siehe Fund 3 (Beispiel zeigt „früheste“ nicht, nur „Termin ≥ Fristablauf“).
* **Vorschlag:** wie dort.

## Kein Handlungsbedarf

* `Wiederkehrend.lean` unverändert; Wortlaut der fünf Zitate im Kopf stimmt mit dem RIS-Volltext überein (Abs 1 bis 4 geprüft;
  § 2 Abs 2 wurde im Auszug des Volltextes nicht gesondert nachgelesen, steht aber nicht in den neuen Dateien als Zitat).
* Keine `sorry`, `axiom`, `native_decide`; Beweise gehen durch `omega`/`decide`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Antwort zu `frage_elf_monate_klausel` umgestellt („Nicht in jedem Fall“, Monat 9 günstiger, Monat 10 ungünstiger, `vereinbarungWirksam` keine Antwort); Satz um Monat 9 erweitert. |
| 2 | Dateikopf nennt beide Lesarten und dass alle Sätze unter ihnen gelten; Befund in `site/befunde.md` um die Lesart ergänzt; Frage 2 nennt sie. |
| 3 | Frage 1 beweist `wirksamZum regelAbs1 e = 12 ↔ e ≤ 10`; Beispiel zu `wirksamZum_ist_frueheste` schließt Termin 12 aus. |
| 4 | Docstring von `verspaetung_hoechstens_fuenf` korrigiert, Verweis auf `hoechstens_halbes_jahr_nach_fristablauf`. |
| 5 | „Monat n“ in Frage 1 erklärt. |
| 6 | Frage 2 nennt die gesetzliche Regel. |
| 7 | Docstring von `abs1_raster_nicht_schlechter` nennt erste Termine 0, 6, 12. |
| 8 | wie Fund 3. |
