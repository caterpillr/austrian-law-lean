# Semantisches Review vom 26. Dezember 2026: Wiener Fischereigesetz, Fangverbote, Lizenz, Ausschuss, Betreten, Befugnisse (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrFischG/Fangregeln.lean`, `Lizenz.lean`, `Ausschuss.lean`, `Nachbarn.lean`, `Befugnisse.lean`, `AustrianLawLean/Fragen/WienFischfang.lean`.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit dem Modell verglichen.
* Zusätzlich gelesen: §§ 27, 27a, 28, 30, 57 (auch Fassung 2021) Wiener Fischereigesetz, die frühere Fassung des § 61 (`LWI40014708`), § 27 StGB
  (heute und zum 1. 6. 2021, gleicher Wortlaut).
* `tools/zitate.py` für die fünf Module: ohne Fehler. Gegenproben mit `#eval` zu 1.1 bis 1.4, 2.1 und 2.7: bestätigt.
* Die Grenztage (§ 43 Abs 2, § 28b, § 26 Abs 3 und 4, § 61 Abs 6) stimmen mit der eigenen Rechnung überein. Die Fassungsdaten stimmen bis auf § 61 (1.3).

**Funde: Klasse 1: 5, Klasse 2: 11, Klasse 3: 8, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

**1.1 § 26 Abs 1: Beitragspflicht beim Eigenrevier ist vertauscht**
`Ausschuss.lean`, `Stellung`, `beitragspflichtig`, Befund zu `unter_2500_keine_stimme`.
„Jeder Eigentümer eines Fischereieigenrevieres, wenn das Revier verpachtet ist, der Pächter, …“: Zahlen muss der Eigentümer; ist das Revier
verpachtet, zahlt an seiner Stelle der Pächter. Das Modell gibt `eigentuemerVerpachtet = some true` und `eigentuemerSelbst = none` („Abs 1 nennt ihn
nicht“). Beides ist falsch; über `stimmen` trifft es auch das Wahlrecht.
Vorschlag: `eigentuemerSelbst => some true`, `eigentuemerVerpachtet => some false`; Docstring, Beispiele und Befund („auch wenn er als Eigentümer
eines verpachteten Eigenreviers … beitragspflichtig ist“) anpassen.

**1.2 Aufseher und Ausschussmitglieder auf eingefriedeten Grundstücken**
`Nachbarn.lean`, `gestattet`, Lesart „Eingefriedete Grundstücke“.
§ 58 Abs 2 lit a erlaubt dem Fischereiaufseher in seinem Aufsichtsgebiet, eingefriedete Grundstücke (§ 39 Abs 3) zu betreten, ohne Anmeldung.
`gestattet` fragt „ist er gestattet?“ und antwortet `some nein` (`person := .aufseher, zweck := .beaufsichtigen, eingefriedet := true`).
§ 57b Abs 2 wendet § 58 auf Ausschussmitglieder bei den Aufgaben des § 57 Abs 1 sinngemäß an; „sagt der Text nicht“ trifft also nicht zu, das
Ergebnis ist dort `ja`, nicht `nein` oder `offen`.
Vorschlag: Zweig für `.aufseher` (im Aufsichtsgebiet) und `.ausschussmitglied` beim Zweck `beaufsichtigen`; Lesart und Beispiele ändern.

**1.3 § 61: Fassung 2025 wird ab dem 1. Mai 2021 angewandt**
`Befugnisse.lean`, `stand61`, `beteiligt`, `teilnahmeRechtzeitig`, `neueEinwendungZulaessig`, Abschnitt „Geltungsbeginn“.
Die Fassung `LWI40014708` (1. 5. 2021 bis 12. 2. 2025) kennt nur eine Beschwerde gegen Bewilligungen nach § 47 Abs 1: keine Verfahren nach § 49a und
§ 53 Abs 3, keine Teilnahmeerklärung, keine Zwei-Wochen-Frist. `beteiligt ⟨2022,5,1⟩ true true .ausnahme49a = some true` und
`teilnahmeRechtzeitig ⟨2022,5,2⟩ ⟨2022,5,10⟩ = some true` sind falsch.
Vorschlag: `stand61 := ⟨2025, 2, 13⟩` (RIS-Datum der Fassung `LWI40017403`), davor `none`; Kopf und Beispiele anpassen.

**1.4 § 49a: eine verletzte Auflage beseitigt die Bewilligung nicht ohne Weiteres**
`Fangregeln.lean`, `bewilligungDeckt`, `mittelVerboten`, `methodeVerboten`.
§ 49a Abs 2 bindet die Bewilligung an „Befristungen, Bedingungen und Auflagen“. Dass ein Verstoß gegen eine Auflage die Deckung aufhebt, steht dort
nicht; § 64 Abs 1 lit b bestraft die Nichteinhaltung der Auflagen eigens. Im Modell wird mit `bewilligungDeckt true false` aus bewilligtem
Elektrofischen ein verbotener Gebrauch (und damit zwingender Verfall nach § 65 Abs 1).
Vorschlag: Die Deckung hängt an Bewilligung, Bedingungen und Befristung; die Auflage getrennt führen (Übertretung nach § 64 Abs 1 lit b), ihre Wirkung
auf die Deckung höchstens `offen`.

**1.5 § 27a: Angeln mit Assistenz ohne Fischerkarte**
`Lizenz.lean`, `ausweise`, `lizenzNoetig`.
Wer nach § 27a Abs 1 unter Assistenz angelt, ist von der Fischerkartenpflicht befreit. `ausweise` gibt ohne Karte `some nein`; der Fall steht weder
als Eingabe noch unter „Nicht modelliert“ (nur `Fischkarte.lean` nennt ihn als nicht modelliert).
Vorschlag: Eingabe `assistiert27a`; dann keine Karte nötig. Ob eine eigene Lizenz nötig ist, `offen` lassen (§ 27 Abs 4 nennt § 27a Abs 2).

## Klasse 2: Fehlende Voraussetzung oder irreführend

**2.1 Festnahme ja, Anhalten nein** (`Befugnisse.lean`, `anhaltenErlaubt`). Mit `muster`, `frischeTat := false`, `unmittelbarDanachMitHinweis := true`
ist `festnahmeErlaubt = some ja`, `anhaltenErlaubt = some false`. Wer auf glaubwürdige Hinweise unmittelbar nach der Tat betreten wird, darf nach dem
Modell festgenommen, aber nicht angehalten werden. Vorschlag: diesen Fall beim Anhalten als dringenden Verdacht zählen (oder `offen`).

**2.2 § 47 fehlt bei §§ 45 und 46** (`Fangregeln.lean`, `geschuetztVerboten`, `verbleib`; `frage_untermass`). § 47 Abs 1 gestattet Ausnahmen „von den in
den §§ 45 und 46 aufgestellten Verboten“. § 46 enthält kein Fangverbot, nur Besitz, Transport, Handel, Tausch, Angebot; die Lesart „nur der Fang“ ließe
den Verweis auf § 46 leer und ist trotzdem fest verdrahtet. `verbleib` kennt weder die Bewilligung noch die Anordnung nach § 54 Abs 2. Vorschlag:
Eingabe `ausnahme47` (bei § 46 für Besitz und Transport zum bewilligten Zweck mindestens `offen`); in der Frage §§ 47 und 48 als Vorbehalt nennen.

**2.3 § 1 Abs 5 fehlt** (alle fünf Module). Das Gesetz gilt nicht für anerkannte Teichwirtschaften und Fischzuchtanstalten (und für zwei
Entnahmefälle). Alle Verbote und die Lizenzpflicht antworten dort, als gälte es. Vorschlag: Ausnahme als Annahme in jeden Kopf oder als Eingabe.

**2.4 § 39 Abs 1: Art des Grundstücks fehlt** (`Nachbarn.lean`, `Zugang`, `gestattet`, `befestigen`). Die Duldung gilt für „Ufergrundstücke und
wasserführende Grundstücke“. Ohne diese Eingabe gibt `gestattet` `ja` für jedes Grundstück. Vorschlag: Feld `uferOderWasserfuehrend` (oder
ausgewiesene Annahme im Docstring).

**2.5 „Kein Duldungsanspruch“ wird zu „darf nicht“** (`gestattet`, `befahren_nicht_zum_fischen`, Befund „Ein Fischer darf nicht mit dem Auto ans
Wasser“, `frage_auto_ans_ufer`). § 39 begründet nur, was der Eigentümer dulden muss; mit seiner Zustimmung oder auf öffentlichen Wegen darf man
fahren. Vorschlag: „§ 39 gibt zum Fischen kein Recht zu fahren“ in Befund, Docstring und Antwort.

**2.6 § 43 Abs 2** (`trockenlegungRechtzeitig`, `trockenlegungGefahr`). a) Der Text verlangt „zeitgerecht - mindestens jedoch zwei Wochen“: Zwei Wochen
sind notwendig, nicht sicher genug; das Modell antwortet `ja`. Vorschlag: Wertung `zeitgerecht` ergänzen oder umbenennen und im Docstring sagen, dass
`ja` nur die Mindestfrist meint. b) Ohne Gefahr im Verzug gibt `trockenlegungGefahr` `some nein`; die Regel ist dann nicht anwendbar, also `none`.

**2.7 § 50** (`selbstfangImWehrVerboten`). a) Zuchtanlage ohne Genehmigung außerhalb von Wehr und Schleuse gibt `some false`; Satz 2 erlaubt nur mit
Genehmigung, ein „nicht verboten“ ist nicht belegt (`offen`). b) Der Docstring sagt „In Wehrdurchlässen und Schleusen nie“, der Code gibt für
Wehr und genehmigte Zuchtanlage `some false`. Ob Satz 2 das Verbot des Satzes 1 durchbricht, ist eine Lesart (`offen`).

**2.8 § 52 lit a letzter Teil fehlt** (`mitfuehrenVerboten`). Verboten ist auch, das Mitführen oder Halten durch nicht befugte Angehörige oder
Angestellte „zu dulden“. `@key p52` beansprucht den ganzen Paragraphen; der Teil steht auch nicht unter „Nicht modelliert“.

**2.9 § 57a Abs 7 und bedingte Nachsicht** (`erlischt`). Das Gericht kann die Rechtsfolge nach § 44 Abs 2 StGB bedingt nachsehen
(`StGB.Amtsverlust.amtsverlustTritt`). `erlischt` kennt das nicht und gibt `ja`. Ob „verbunden ist“ die Nachsicht einschließt, ist offen: Eingabe
ergänzen, bei Nachsicht `offen`.

**2.10 Befundtitel zu weit** (`Befugnisse.lean`, „Wer sich nicht ausweisen kann, ist nicht sicher festnehmbar“). Bewiesen ist das nur für eine dem
Aufseher bekannte Person (`unbekannt = false`); unbekannt, ohne Ausweis und nicht feststellbar gibt `ja`. Vorschlag: „Wer dem Aufseher bekannt ist und
sich nur nicht ausweist, …“; der Docstring von `nur_ein_umstand_offen` („nur das Sich-nicht-Ausweisen“) lässt `nichtFeststellbar` frei.

**2.11 `frage_hochwasser` ohne Vorbehalt.** „Ja“ gilt nicht für Arten des Anhangs IV (§ 46 verbietet den Besitz); wie sich § 40 zu Schonzeit und
Mindestmaß (§ 45 Abs 3) verhält, ist offen. Vorschlag: „Nach § 40 ja; die Verbote der §§ 45 und 46 prüft diese Antwort nicht.“

## Klasse 3: Kleineres

* `eintreibbar`: § 26 Abs 5 setzt Zahlungsverzug voraus; eine Mahnung vor Ablauf der Frist des Abs 3 führt im Modell trotzdem zu `ja`. Verzug als
  Voraussetzung rechnen oder als Annahme nennen.
* `bestaetigung`: Bei der Bestellung durch den Magistrat nach § 57 Abs 3 gibt es keinen Antrag des Ausübungsberechtigten; das Modell gibt `nein`.
  Annahme nennen.
* Nicht erfasst und nicht als nicht modelliert geführt: § 42 Abs 1 Wasserproben (trotz `@key p42/abs1`), § 61 Abs 8 Satz 1 (Beschwerderecht).
  `neueEinwendungZulaessig` fehlt die Voraussetzung „Teilnahmeerklärung abgegeben“ als Eingabe.
* `untersuchungErlaubt`: Der Docstring nennt auch das Betreten eingefriedeter Grundstücke; das hängt nicht an `fuerFischerei`
  (`false` ergäbe ein Betretungsverbot).
* `aussetzenErlaubt`: `heimisch` gibt `true` („erlaubt“), obwohl Abs 3 darüber nur schweigt.
* `vorrichtungVerboten`: § 51 Abs 1 nennt die Mündung nicht (nur Abs 2); der Docstring sagt „oder an deren Mündung“ auch für das Wehr.
  § 52 lit a „nicht verpackte oder nicht als Reise- oder Frachtgut zu befördernde“ lässt zwei Lesarten zu; das Modell wählt eine, ohne sie zu nennen.
* `frage_stimme`: Setzt voraus, dass es das einzige Revier oder Fischwasser der Person in Wien ist (§ 32 Abs 2 rechnet „seiner“ Flächen zusammen).
* `schonzeit_wie_untermass`: Der Docstring sagt „zurückgesetzt, wenn er weiterleben kann, sonst getötet“; bewiesen ist nur die Gleichheit beider Fälle.

## Klasse 4: Prosa

* `selbstfangImWehrVerboten`: Der Docstring fragt „zulässig?“, die Funktion gibt „verboten“ zurück.
* `selbstaendigerVerfall`: `true` heißt „kann“, nicht „ist“; als einzige Funktion des Abschnitts ohne Fassungsdatum.
* `Ausschuss.lean`, Befund „Die Schwelle für einbezogene Gewässer fehlt“: liest sich wie eine Gesetzeslücke; gemeint ist, dass 2500 m² nur für nicht
  einbezogene Fischwässer gilt.
* `entziehen`, Docstring: „(`nichtGeregelt` wäre hier `none`)“ ist unverständlich.

## Prüfblatt

Drei als „no effect“ geführte Abschnitte nachgelesen:
* §§ 1-7: trifft nicht zu (§ 1 Abs 5 begrenzt den Anwendungsbereich, 2.3; § 1 Abs 4 erstreckt die Fischregeln auf Krusten- und Muscheltiere).
* §§ 57b, 62: § 57b trifft nicht zu (1.2); § 62 trifft zu.
* §§ 41, 44, 48: § 41 und § 44 treffen zu; § 48 kann Schonzeit und Mindestmaß aufheben und wirkt damit auf `verbleib` und `frage_untermass` (2.2).

Rechtsprechung wiederholt (Volltext „Wiener Fischereigesetz“, `--entscheidungstexte`): VwGH 0 wie angegeben; VfGH 2 statt 1 (G181/2014 und G256/98,
dieses zum NÖ Naturschutzgesetz); LVwG 5 statt 1 (KLVwG-965/23/2024, LVwG Tirol 2022/49/0684, LVwG Burgenland E 276/02/2021, LVwG-S-3030/001-2016,
LVwG-AV-555/001-2015). Die weiteren Treffer wurden nicht gelesen. Zahlen im Prüfblatt und in den Modulköpfen nachziehen.

## Außerhalb der Semantik

`python3 tools/module_erzeugen.py --pruefen` schlägt fehl: `AustrianLawLean.lean` und `site/module.md` sind für die neuen Module nicht erzeugt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 § 26 Abs 1 | `beitragspflichtig` berichtigt: bei Verpachtung zahlt der Pächter. |
| 1.2 Aufseher, eingefriedet | `zugangsrecht` (vorher `gestattet`): Aufseher und Ausschussmitglieder bei der Aufsicht im Aufsichtsgebiet. |
| 1.3 § 61 Stichtag | `stand61` ist der 13. Februar 2025; Vorfassung im Kopf genannt. |
| 1.4 Auflagen | `bewilligungDeckt` gibt bei verletzter Auflage `offen`. |
| 1.5 § 27a | Eingabe `assistiert27a`; eigene Lizenz `offen`, Karte nicht nötig. |
| 2.1 Anhalten | `anhaltenErlaubt` ist dreiwertig. |
| 2.2 §§ 47, 54 Abs 2, 48 | Eingaben `ausnahme` und `ausnahme47`; § 48 im Kopf; Frage mit Vorbehalt. |
| 2.3 § 1 Abs 5 | Als Annahme im Kopf von Fangregeln, Lizenz, Nachbarn, Befugnisse. |
| 2.4 Ufergrundstücke | Eingabe `uferOderWasser`. |
| 2.5 Befahren | Befund, Docstring und Frage sagen „§ 39 gibt kein Recht“. |
| 2.6 § 43 | `trockenlegungMindestfrist`; ohne Gefahr im Verzug `none`. |
| 2.7 § 50 | Zuchtanlage ohne Genehmigung und Zucht im Wehr `offen`. |
| 2.8 § 52 lit a | `duldenVerboten` ergänzt. |
| 2.9 Nachsicht | `erlischt` mit Eingabe zur bedingten Nachsicht, sonst `offen`. |
| 2.10 Befundtitel | Auf dem Aufseher bekannte Personen eingeschränkt. |
| 2.11 Hochwasser | Vorbehalt der §§ 45 und 46 in der Antwort. |
| 3 | Zahlungsverzug und Antrag als Annahmen; Teilnahmeerklärung als Eingabe; Betreten getrennt (`betretenErlaubt`); heimische Arten `none`; § 51 und § 52 Lesarten; Fragetext zur Stimme; Docstring Schonzeit; § 61 Abs 8 Satz 1 unter „Nicht modelliert“. § 42 Abs 1 Wasserproben bleiben unmodelliert (Pflicht „nach Möglichkeit“). |
| 4 | Docstrings und Befundtitel berichtigt. |
| Prüfblatt, Rechtsprechung | Zeilen zu § 1, § 48, § 57b und Trefferzahlen nachgezogen. |

Nach dem Review durch das Gate veranlasst und vom Prüfer nicht gelesen: Stichtag in allen Fragenfunktionen, `none` für
Tage vor 2000 bei Tageszahlen, `assistenzZulaessig` (§ 27a Abs 2), `ausweisZurueckstellen` (§ 57a Abs 9) und die Zuordnung
von § 27a Abs 3 und § 61 Abs 1 bis 4 als nicht modelliert.
