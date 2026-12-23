# Review: §§ 68, 69 AbgEO (Jahresfrist, Schweigen, Rundung) und § 299 Abs 1 EO

Gegenprüfung der Änderungen in `AbgEO/Forderungen.lean`, `EO/Umfang299.lean`, `Fragen/Abgabenexekution.lean`, `Faelle/Abgabenexekution.lean`,
`site/befunde.md`, `site/module.md` und `CORRECTIONS.md` gegen die geltende Fassung der AbgEO und der §§ 299, 300 EO, RS0003941 und OGH
9 Ob 9/18s. Die Beispiele zur Jahresfrist sind nachgerechnet, ein Build ist nicht Teil der Prüfung.

## Funde

### Klasse 2

**F1. `EO/Umfang299.lean`: der Satz `aenderung299_beispiele` ist gelöscht.** Er hat mit der Änderung der Jahresfrist nichts zu tun und hielt die
Beispiele zu § 299 Abs 2 bis 4 (`aenderung299`, `begruendung299` an den Grenzen des unpfändbaren Betrags, `bestand299`, `weiterleitung299`,
`verstaendigung299`, `beachtung299`). Der Abschnitt zum Mutationstest im Modulkopf nennt ihn weiter als den Satz, der diese Mutanten tötet; der
Name löst dort ins Leere auf. Vorschlag: den Satz unverändert wiederherstellen.

**F2. `site/befunde.md`, Eintrag zur Abgabenexekution: falsche Aussage zum Schalttagsfall.** „ein Ende am 28. Februar 2027 und ein Wiederbeginn am
1. März 2028 liegen genau ein Jahr auseinander“. Sie liegen ein Jahr und zwei Tage (nach Kalendertagen 367) auseinander; genau ein Jahr
(1. März 2027 bis 29. Februar 2028) liegt **zwischen** ihnen. So steht es richtig bei `unterbrechung_schalttag`, in `frage_unterbrechung` und in
`CORRECTIONS.md`.

### Klasse 3

**F3. `erstreckungNachRsp`: `erlischt` reicht weiter als die beiden Entscheidungen.** Die Funktion macht aus jedem `nichtGeregelt` ein `erlischt`,
also auch aus einer Unterbrechung von mehr als einem Jahr beim selben Drittschuldner, gleich aus welchem Grund (`unterbrechung_grenze`, letzte
Zeile). 9 Ob 9/18s trägt das Erfordernis desselben Drittschuldners. RS0003941 spricht von der Auflösung durch den Verpflichteten und vom neuen
Vertrag mit demselben Dienstgeber, erging zur früheren Rechtslage und ist in 9 ObA 107/01b als gegenteilig vermerkt; eine Aussage über die Dauer
der Unterbrechung enthält er nicht. Die Übertragung auf die überlange Unterbrechung ist eine eigene Folgerung und nicht als solche
gekennzeichnet (Kopf „Für die Zeit danach führt das Modell ihn als Lesart“, Befund „Darüber hinaus … nach der Rechtsprechung … erlischt“,
Docstring). Vorschlag: als Folgerung (Umkehrschluss zu § 299 Abs 1 Satz 2 EO, gestützt nur mittelbar) ausweisen oder `erlischt` auf den anderen
Drittschuldner beschränken.

**F4. Kopf, Eintrag RS0003941: die Einschränkung von 9 ObA 107/01b fehlt.** Der Beisatz lautet auf die damalige Sechsmonatsfrist und gilt nur,
wenn sich altes und neues Arbeitsverhältnis im Wesenskern nicht unterscheiden. „innerhalb der Frist“ liest sich wie die heutige Jahresfrist ohne
Bedingung. Vorschlag: „innerhalb der damaligen Sechsmonatsfrist und bei gleichem Wesenskern“.

**F5. § 90a Abs 5 ist nur zur Hälfte umgesetzt.** Die Bestimmung stellt auf das Ende des Rechtsverhältnisses **oder den Beginn der Karenz** nach dem
Inkrafttreten ab. Der Kopf nennt beides, `erstreckung` antwortet bei `.karenz` (ebenso bei `.neuerlichGeltend true`) aber ohne jedes Datum mit
`besteht`, auch für eine vor 2006 begonnene Karenz. „Für ein früheres Ende antwortet das Modell nicht“ sollte um „der Beginn einer Karenz wird
nicht geprüft“ ergänzt werden, oder `.karenz` trägt den Beginn.

### Klasse 4

* Kopf, „Ein Jahr“: „Zwei Zählweisen (…) und ‚ein Tag nach dem Jahrestag‘; wo sie auseinandergehen“ ist nicht verständlich. Besser: bis zum
  Jahrestag `ja`; bis zum späteren von ‚Tag nach dem Jahrestag‘ und ‚Jahrestag des ersten Tages der Unterbrechung‘ `offen`; danach `nein`.
* `aufrunden_uebersteigt`: „nicht für alle zugleich“ ist durch ein Beispiel belegt, also „nicht immer“.
* `bis_jahrestag_besteht`: Der erste Satz des Docstrings (Frist nur beim selben Drittschuldner bedeutsam) wird von diesem Satz nicht bewiesen.
* `anderer_drittschuldner_nie_besteht` deckt nur `.unterbrochen`, nicht `.neuerlichGeltend false`, das nach Satz 3 ebenfalls eine Unterbrechung ist.
* Kopf: Die Suchbegriffe „AbgEO §68“ und „AbgEO §69“ stehen in „…“, das dem Normwortlaut vorbehalten ist; ‚…‘ verwenden.
* § 90a wird als Quelle genannt, ohne Dokumentnummer und ohne Eintrag im Stand.

## Ohne Befund

* **Jahresfrist:** `hoechstensEinJahr` nachgerechnet. Ende 31. 12. 2026: 31. 12. 2027 `ja`, 1. 1. 2028 `offen`, 2. 1. 2028 `nein`. Ende 28. 2. 2027:
  bis 28. 2. 2028 `ja`, bis 1. 3. 2028 `offen`, 2. 3. 2028 `nein`. Ende 29. 2. 2028 (Jahrestag geklemmt auf 28. 2. 2029): 1. 3. 2029 `offen`.
  Die gemeinsame Lesart in `hoechstensJahr299` und `unterbrechung299_abgeo` passen dazu.
* **RS0003941 und 9 Ob 9/18s:** Wortlaut des Rechtssatzes und die Wiedergabe zur Identität des Drittschuldners stimmen; 9 Ob 9/18s ist richtig als
  Fall einer vertraglichen Verpfändung eingeordnet.
* **Übergang beim Ende:** Inkrafttreten 31. 12. 2005, „nach“ also ab 1. 1. 2006 (`unterbrechung_ohne_antwort`).
* **Rundung:** § 69 Abs 3 nennt keine; ab- und aufgerundet unterscheiden sich um höchstens einen Cent (`rundungsfenster`), `zuteilungW` ist genau
  dann `none`, wenn das Verhältnis keinen ganzen Cent ergibt. `frage_rang` und der Fall sagen nicht mehr als die Sätze.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| F1 | `aenderung299_beispiele` in `EO/Umfang299.lean` unverändert wiederhergestellt. |
| F2 | Satz in `site/befunde.md` berichtigt: zwischen den Tagen liegt genau ein Jahr. |
| F3 | `erstreckungNachRsp`, Kopf: Erlöschen beim anderen Drittschuldner als Analogie zu 9 Ob 9/18s, nach mehr als einem Jahr als eigene Folgerung gekennzeichnet. |
| F4 | Kopf: damalige Sechsmonatsfrist und Wesenskern genannt. |
| F5 | Kopf: Karenzbeginn wird nicht geprüft. |
| Klasse 4 | Satz zur Zählweise neu; Docstrings zu `aufrunden_uebersteigt` und `bis_jahrestag_besteht`; `anderer_drittschuldner_nie_besteht` deckt auch `.neuerlichGeltend false`; Suchbegriffe in ‚…‘. § 90a: ohne Zitat und ohne Stand-Eintrag belassen, gelesen in der Gesamtfassung. |
