# Zweites Review vom 25. Dezember 2026: Grundverkehrsgesetze Burgenland, Kärnten, Niederösterreich, Oberösterreich (Verfahren)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/BglGVG/Verfahren.lean`, `KGVG/Verfahren.lean`, `NoeGVG/Verfahren.lean`, `OoeGVG/Verfahren.lean`,
`Grundlagen/GrundverkehrFrist.lean`, `Fragen/GrundverkehrVerfahren.lean`.

## Prüfumfang

* Gesetzestexte, Fragen und Signaturen gelesen, Grenztage selbst bestimmt, dann mit dem Modell verglichen. Kein Bau; Gegenbeispiele
  von Hand aus den Definitionen.
* COVID-19-VwBG § 2 (`NOR40222503`, Fassung 1. 5. 2020), K-GVG § 25 (Stand 2010 und 2021), § 24 und § 21 (Stand 2010) und Bgld. GVG
  § 18 (Stand 2010, für die modellierte Frist gleich) im RIS nachgelesen.
* Prüfblatt: Bgld § 17, K-GVG § 20 und Oö. § 16 (dort „no effect“) nachgelesen, bestätigt. VwGH-Abfrage: unter „K-GVG“ und „Kärntner
  Grundverkehrsgesetz“ 0 Treffer; unter „Oö. GVG 1994“ 20 Treffer, in den ausgegebenen Rechtssätzen keiner zu den gerechneten Fristen
  oder Strafen (vor allem §§ 10, 12 Abs 5, 15, 19, 31).

**Funde: Klasse 1: 2, Klasse 2: 5, Klasse 3: 3, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

**1.1 Behördenfristen im Frühjahr 2020 ohne die Verlängerung um sechs Wochen**
`KGVG/Verfahren.lean` (`giltAlsGenehmigt`, `giltAlsErteilt`), `OoeGVG/Verfahren.lean` (`giltAlsErteilt`), `NoeGVG/Verfahren.lean`
(`zulassungGiltAlsErteilt`), `BglGVG/Verfahren.lean` (`versagungZulaessig`, `entscheidungRechtzeitig`), dazu `bescheidInDerFrist` (K, NÖ,
Oö.). § 2 Abs 1 Z 2 COVID-19-VwBG: Die Zeit vom 22. März bis 30. April 2020 wird nicht eingerechnet „in Entscheidungsfristen“, und „im
Anwendungsbereich der Z 2 verlängert sich die jeweilige Entscheidungsfrist um sechs Wochen“. Gegenbeispiel: K
`giltAlsGenehmigt ⟨2019,12,2⟩ ⟨2020,6,3⟩` ergibt `some .ja`, also eine Genehmigungsfiktion, die noch nicht eingetreten ist.
Vorschlag: in `Grundlagen/GrundverkehrFrist.lean` eine Behördenfrist, die bei Berührung des Zeitraums statt `nein` (bzw. statt der Fiktion
`ja`) `offen` gibt, und sie in allen genannten Funktionen verwenden. Ob die vier Monate bis zum Einlangen des Bescheids beim Gericht
darunter fallen, ist eigens zu prüfen; bis dahin dort ebenfalls `offen`.

**1.2 K-GVG § 19 Abs 2: Zweijahresfrist ohne Frühjahr 2020**
`KGVG/Verfahren.lean`, `nachholungOffen`, `unwirksamDurchVersaeumnis`. § 2 Abs 1 Z 1 COVID-19-VwBG nimmt den Zeitraum auch aus der „Zeit,
in der ein verfahrenseinleitender Antrag (§ 13 Abs. 8 AVG) zu stellen ist“. Gegenbeispiel:
`unwirksamDurchVersaeumnis ⟨2018,4,1⟩ ⟨2020,5,15⟩ false` ergibt `some .ja` (Geschäft unwirksam); die zwei Jahre enden rechnerisch am
29. April 2020, mitten im ausgenommenen Zeitraum.
Vorschlag: bei Berührung des Zeitraums `offen`.

## Klasse 2: Irreführend oder fehlende Voraussetzung

**2.1 K-GVG, Frage `ktn_preisgrenze`: Verhältnis zum Eigentümer fehlt**
Lit l Z 1: „die Eigentümer oder Pächter dieser Betriebe, sofern es sich hiebei um den Ehegatten oder eingetragenen Partner oder die
Nachkommen oder deren Ehegatten oder eingetragene Partner des Eigentümers handelt“. Der Satz beschränkt jedenfalls, welche Pächter zählen.
Die Frage nennt nur einen „Pächter eines aufstockungsbedürftigen Nachbarbetriebs“; für einen Pächter ohne dieses Verhältnis gilt die
Preisgrenze nach dem Wortlaut nicht.
Vorschlag: Frage mit Eigentümer des Betriebs stellen („als Eigentümer eines aufstockungsbedürftigen Nachbarbetriebs“) und im Docstring von
`anbotPreisCent` die Beschränkung für Pächter nennen.

**2.2 „Gebunden, solange nicht versagt ist“ stimmt nicht**
`BglGVG`, `KGVG`, `OoeGVG/Verfahren.lean`, `gebunden`, `Stand`. Das Geschäft wird auch ohne Versagung unwirksam: Bgld § 16 Abs 2
(„Gleiches gilt, wenn …“ die Vierwochenfrist nach Aufforderung verstreicht), Oö. § 15 Abs 2 ebenso, K § 19 Abs 2 (zwei Jahre; im selben
Modul als `unwirksamDurchVersaeumnis` gerechnet). `gebunden .ausstehend = true` sagt auch nach Fristablauf „gebunden“.
Vorschlag: eigener Stand „durch Fristablauf unwirksam“ oder die Bedingung in Docstring und `schwebezustand` nennen.

**2.3 K-GVG § 19 Abs 2: Beginn der zwei Jahre ist fest verdrahtet, der Text lässt das Ende offen**
`KGVG/Verfahren.lean`, `nachholungOffen`, Satz `nachholfrist_zwei_jahre`. Im Beispiel selbst ist der 29. Juni 2024 ein Samstag; die
Vierwochenfrist läuft mit Verschiebung erst am 1. Juli 2024 ab. „Binnen zweier Jahre nach Ablauf der hiefür bestimmten Frist“ endet dann
am 29. Juni oder am 1. Juli 2026. Das Modell sagt für den 30. Juni 2026 `nein`. Die Lesart steht im Kopf, aber kein Satz zeigt den
Unterschied.
Vorschlag: zwischen den beiden Enden `offen` (Ende als Spanne), Satz anpassen.

**2.4 Bgld, Frage `bgld_versagung_zu_spaet`: Annahme „nach Zuschlag“ fehlt**
Die Sperre des § 21 Abs 3 gehört zum Antrag des Meistbietenden nach der Zuschlagserteilung. Die Frage sagt nur „im
Versteigerungsverfahren“. Für Anträge vor dem neuen Termin (§ 22 Abs 4, acht Wochen) und für den Überbieter (§ 23) steht dort keine solche
Sperre.
Vorschlag: „Ich war Meistbietender, habe den Zuschlag bekommen und den Antrag gestellt …“.

**2.5 NÖ § 11 Abs 7 Z 2: sicheres `nein`, obwohl die Frist noch läuft**
`NoeGVG/Verfahren.lean`, `stellungnahmeNachAnmeldefrist`. Übermittlung am Montag, 5. Oktober 2026: Tag 21 ist der Nationalfeiertag, die
Anmeldefrist läuft nach § 33 Abs 2 AVG erst am 27. Oktober ab, die zwei Wochen danach am 10. November. Die Funktion sagt für den
10. November `nein`. Dass dieser Fall „nicht erfasst“ ist, steht unter „Lesarten“; das Ergebnis ist dennoch nicht `offen`.
Vorschlag: zusätzlich vom verschobenen Ende der Anmeldefrist rechnen und zwischen beiden Ergebnissen `offen` geben.

## Klasse 3: Zu weit gefasst

**3.1 Bgld § 6: `offen`, obwohl die Nichtzulassung feststeht**
`BglGVG/Verfahren.lean`, `zulassung`, `genehmigungWegenUnabwendbarkeit`. Ist der Preis offen, tritt aber eine geeignete Person ein und ist
der Erwerber ungeeignet (`⟨.offen, true, .ja⟩`), ist nach Abs 2 oder nach Abs 4 nicht zuzulassen. `genehmigungWegenUnabwendbarkeit` gibt
`.offen`.
Vorschlag: in diesem Fall `.nein` (mindestens in der Antwortfunktion).

**3.2 NÖ § 19: „darf nur erteilen, wenn“ wird zu `ja`**
`NoeGVG/Verfahren.lean`, `genehmigungErlaubt`. Der Text nennt notwendige Bedingungen; sind sie erfüllt, ist die Genehmigung nicht schon
als zulässig festgestellt (etwa §§ 6, 11 bei land- und forstwirtschaftlichen Grundstücken).
Vorschlag: `.offen` statt `.ja`, oder die Funktion und ihren Docstring auf „kein Hindernis nach § 19“ umstellen.

**3.3 K § 25 Abs 2: ältere Fassung verlangte den vollständigen Antrag**
`KGVG/Verfahren.lean`, `giltAlsErteilt`. In der 2010 geltenden Fassung (`LKT40004084`) lief die Frist „nach dem Einlangen eines
vollständigen Antrages“. Die Funktion gibt für 2004 bis 2013 dennoch ohne diese Voraussetzung `ja`. Auch der fristgerechte Antrag ist,
anders als bei NÖ, keine Eingabe (K und Oö. `giltAlsErteilt`).
Vorschlag: vor der Neufassung `none`; die Voraussetzung im Docstring oder als Eingabe.

## Klasse 4: Kleinere Unschärfen

* 4.1 `OoeGVG/Verfahren.lean`, Kopf: „Nicht modelliert: §§ 18, 19, 23 bis 34“, § 18 Abs 2 ist aber modelliert; die Dokumentnummer
  `LOO12005644` fehlt; „§§ 20 bis 22“, § 22 ist nicht modelliert. `KGVG/Verfahren.lean`: „§§ 13 bis 17“ unter „Nicht modelliert“, § 17 ist
  modelliert.
* 4.2 Frage `ooe_auskunft`: Antwort setzt voraus, dass keine Umgehungsabsicht vorliegt (§ 35 Abs 1 Z 6: „und nicht eine Übertretung nach
  Z 4 vorliegt“; Z 4 bis 36 000 Euro).
* 4.3 Frage `noe_ohne_meldung`: Antwort besteht nur aus „§ 11 Abs 8“ und nennt die Annahme nicht (land- oder forstwirtschaftliches
  Grundstück, Fristen abgelaufen). Frage `bgld_antrag_zu_spaet`: Ein Satz, dass die Verspätung allein den Kauf nicht unwirksam macht (aber
  strafbar ist, § 32 Abs 2), verhindert das Missverständnis.
* 4.4 `terminAbstandGenuegt` (alle vier Module): Ob ein Termin genau sechs Monate nach der Bekanntmachung genügt (Zeitraum „zwischen“),
  ist nicht als Lesart genannt.
* 4.5 `rueckabwicklungVerweigerbar` (Bgld, K, Oö.): Die Voraussetzung „auf Eigentumsübertragung gerichtet, durch Versagung oder
  Fristablauf unwirksam“ steht weder als Eingabe noch als Annahme da.
* 4.6 `NoeGVG/Verfahren.lean`, Modultabelle: `ohne_meldung_genehmigen` entfaltet nur die Definition und steht als Schlüsselsatz da.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1.1 | Behördenfristen laufen über `Grundlagen.GrundverkehrFrist.behoerdenfrist`: berührt die Frist das Frühjahr 2020, wird kein Ablauf und keine Genehmigungsfiktion mehr behauptet (`offen`). |
| 1.2 | `KGVG.Verfahren.nachholungOffen` ist nach dem Ende `offen`, wenn die Frist das Frühjahr 2020 berührt. |
| 2.1 | Frage fragt als Eigentümer; die Einschränkung für Pächter steht bei `anbotPreisCent`. |
| 2.2 | Bei `gebunden` als Voraussetzung genannt: kein Ende durch Fristversäumnis. |
| 2.3 | `nachholungOffen` rechnet beide Enden der vier Wochen; dazwischen `offen`, Satz angepasst. |
| 2.4 | Frage nennt den Antrag nach dem Zuschlag als Meistbietender. |
| 2.5 | `stellungnahmeNachAnmeldefrist` ist zwischen beiden Rechnungen `offen`. |
| 3.1 | `BglGVG.Verfahren.zulassung`: feststehender Ausschluss nach § 6 Abs 4 geht der offenen Preisfrage vor. |
| 3.2 | Umbenannt in `keinHindernisParagraph19`, Bedeutung von `ja` im Kommentar. |
| 3.3 | `giltAlsErteilt` antwortet vor 2014 nicht (`none`); der fristgerechte Antrag steht als Voraussetzung im Kommentar. |
| 4.1 | Kopfangaben berichtigt. |
| 4.2, 4.3 | Antworten ergänzt. |
| 4.4, 4.5 | Lesart und Voraussetzung an den Funktionen genannt. |
| 4.6 | In der Modultabelle durch `strafe_schliesst_aus` ersetzt. |
