# Semantische Prüfung: ZTG 2019, Ausübung, Erlöschen, Gesellschaften, Disziplinarrecht, Kammer

Geprüft: `AustrianLawLean/ZTG/{Ausuebung,Erloeschen,Gesellschaft,Disziplinar,Kammer}.lean`, `AustrianLawLean/Fragen/ZiviltechnikerAusuebung.lean`
gegen die RIS-Gesamtfassung vom 17. 12. 2026 (kein RIS-Abruf, Rechtsprechung nicht geprüft). `@@FASSUNG@@` und `@@JUDIKATUR@@` sind
absichtlich offen. Die Module bauen; die unten genannten Ausgaben sind mit `#eval` nachgerechnet. Die wörtlichen Zitate in „…“ der fünf
Modulköpfe stehen im Text (Auslassungen […] beachtet).

## Klasse 1: inhaltlich falsch

### 1.1 `Kammer.beitrag`, `frage_pensionssicherung`: Der ASVG-Anteil fehlt
§ 117 Abs 13: Beitrag nur „für jene Anteile, welche den aus dem ASVG stammenden Teil übersteigen“. Das Modell rechnet auf den ganzen
Genuss über der Höchstbeitragsgrundlage. Bei Genuss 9 000, Grundlage 6 000 und einem ASVG-Anteil von 7 000 ist der Beitrag nicht 150 Euro
(höchstens auf die 2 000 über dem ASVG-Teil). Weder Annahme noch „Nicht modelliert“ nennen das. Die Frage erfasst außerdem nicht, dass nur
Zuwendungen „aus direkten Leistungszusagen“ gemeint sind.
Vorschlag: Eingabe `asvgTeilCent`, Beitrag je Stufe nur auf den Teil darüber (Lesart zum Zusammenspiel mit den Stufen ausweisen); Frage auf
direkte Leistungszusage ohne ASVG-Teil einschränken.

### 1.2 `Gesellschaft.gesellschafterZulaessig`, `treuhand_nie`: § 28 gilt interdisziplinär nur für befugte Gesellschafter
§ 37f wendet § 28 nur „hinsichtlich der Gesellschafter mit aufrechter Ziviltechnikerbefugnis“ an. Das Modell gibt für
`.interdisziplinaer .andereBerufsgesellschaft` mit `eigenName = false` `.nein`; `treuhand_nie` behauptet „Treuhand ist immer unzulässig“.
Vorschlag: Eingabe `aufrechteBefugnis`; `eigenName` sperrt interdisziplinär nur dann (sonst vom ZTG nicht verboten), Satz und Docstring
entsprechend einschränken.

### 1.3 `Ausuebung.darfAusueben`, `darfAusueben_gdw`: „vollständig“ ist falsch
Die „vier Hindernisse, vollständig“ lassen zwei weg: die Disziplinarstrafe der Untersagung der Befugnisausübung (§ 95 Abs 1 Z 4) und die
vor Ausübung nötige Genehmigung der Siegelform (§ 18 Abs 2: „Vor Ausübung der Befugnis ist die Genehmigung der Form des Siegels zu
erwirken.“). Wem die Ausübung für drei Jahre untersagt ist, dem gibt das Modell `true`. Keines steht unter „Nicht modelliert“ als Hindernis
(§§ 18 bis 20 nur als „Siegel, Ausweis“). PRUEFBLATT „§§ 18-20: keine Rechtsfolge“ ist damit unrichtig.
Vorschlag: Felder `ausuebungUntersagt`, `siegelGenehmigt`; „vollständig“ und „vier Wege“ streichen oder anpassen.

## Klasse 2: Lesart oder Übergeneralisierung

### 2.1 `Gesellschaft.erlischtMangelsErsatz`, `ersatzfrist_grenzen`: freier Tag am Fristende
Wegfall 31. 8. 2026: Der 28. 2. 2027 ist ein Sonntag. Ersatz am Montag, 1. 3., ergibt `some true`. An der Frist hängt eine Handlung
(Ersetzung), also nach AGENTS.md `offen`. PRUEFBLATT („Fristenden an freien Tagen überall als offen“) stimmt hier nicht (auch § 16 Z 4,
§ 21 Abs 4 rechnen ohne Verschiebung und ohne ausgewiesene Gegenlesart).
Vorschlag: `rechtzeitigMitOderOhneVerschiebung`, Ergebnis `Option Wertung`; Grenzbeispiel anpassen.

### 2.2 `Gesellschaft.zugelassen`: § 37a Abs 1 fehlt
`.interdisziplinaer .andereBerufsgesellschaft` (auch `.natuerlichePerson` mit anderem Beruf) ist glatt `.ja`, obwohl solche Gesellschaften
nur gebildet werden dürfen, „wenn und insoweit dies nach den einschlägigen inländischen berufsrechtlichen Vorschriften zulässig ist“.
Weder modelliert noch unter „Nicht modelliert“. Vorschlag: Wertung `berufsrechtZulaessig` (Voreinstellung `.offen`).

### 2.3 `Gesellschaft.satzungZulaessig`, `satzung_beide`: § 29 Abs 5 hat drei Vorgaben
Satz 3 fehlt (Hauptversammlung ist zu verpflichten, der Übertragung nur unter Beachtung des ZTG und der Standesregeln zuzustimmen).
`satzungZulaessig true true = true`, „Beide Vorgaben sind nötig“. Vorschlag: dritter Parameter.

### 2.4 `Ausuebung.dienstHindert`: Zivilingenieur 1957 und Gewerbe
§ 117 Abs 2 erlaubt ihnen die Ausübung im privaten Dienst „und zu ausführenden Tätigkeiten“. `darfAusueben` sagt bei
`ueberschneidendesGewerbe` trotzdem sicher `false` (§ 12 Abs 7); ob Abs 2 das verdrängt, ist mindestens offen.
Vorschlag: Ergebnis dort `offen` oder Lesart mit Gegenlesart und Beispiel nennen.

### 2.5 `Ausuebung.dienstHindert`, `lehrer_dienst_unschaedlich`: Lehrer mit zweitem Dienstverhältnis
`lehrer = true` befreit auch ein privates Dienstverhältnis bei einem Baukonzern (`.privat true false`). Das folgt dem Wortlaut „Personen
..., die als Lehrer ... tätig sind“, ist aber nicht die einzige Lesart (Ausnahme nur für das Lehrverhältnis) und nicht als Lesart genannt;
`Lage` kennt nur ein Dienstverhältnis. Vorschlag: in den Annahmen nennen, besser `offen` für das zweite Verhältnis.

### 2.6 `Ausuebung.vernichtbar`: `.ja` aus Schweigen
§ 15 Abs 1 nennt nur eine Mindestdauer. „Darf vernichtet werden? `.ja`“ geht darüber hinaus (andere Aufbewahrungsgründe, etwa die als
Beweismittel aufzubewahrenden Verzeichnisse, Abs 2). Vorschlag: als „Mindestfrist abgelaufen“ benennen (`mindestfristAbgelaufen`).

## Klasse 3: kleinere

* `Disziplinar.covidOffen`, `covid_frist_offen`: `offen` ohne Zeitgrenze. `erkenntnisMoeglich ⟨2019,8,1⟩ ⟨2026,12,1⟩` ist `offen`,
  obwohl jede Verlängerung aus der Unterbrechung von rund sechs Wochen längst abgelaufen ist. Vorschlag: `offen` nur bis rechnerisches
  Ende plus Höchstverlängerung (mit Fundstelle) oder als Annahme begründen.
* `Disziplinar.nachsichtZulaessig`: „zulässig“, ohne die Kriterien des § 43 Abs 1 StGB (§ 95 Abs 2); „Nicht modelliert“ nennt nur § 95
  Abs 3 bis 5. Auch `probezeit_grenze` nimmt eine Probezeit von 0 Monaten an. Vorschlag: Wertung für § 43 Abs 1 StGB oder umbenennen und
  ausweisen.
* `Gesellschaft.prokuraWirksam`: Konstante mit ungelesenem Parameter (AGENTS.md: keine Scheinparameter). Vorschlag: etwa Eingabe
  „erteilt“ und Satz, dass sie für beide Arten nie wirkt.
* `erlischtDurchKonkurs`, `genehmigungNoetig`, `erlischtMangelsErsatz`, Annahme (5) in `Ausuebung`: § 117 Abs 11 betrifft nur am
  1. 7. 2019 anhängige Verfahren, nicht Sachverhalte vor diesem Tag. Eine 2019 begonnene und noch laufende Vertretung überschreitet sicher
  ein Jahr. Vorschlag: Begründung als eigene Lesart formulieren statt auf Abs 11 stützen.

## Klasse 4: Prosa

* `Ausuebung.anzeige_grenzen`, Docstring: „ist der Montag offen“, der Satz beweist für den 16. 11. 2026 `some .ja` (beide Regeln
  verschieben den Sonntag). Vorschlag: „rechtzeitig“.
* `Disziplinar`, Befunde „Zwei Fristen“: „Verfolgbar ist nur, wer ... ein eingeleitetes Verfahren hat“. Innerhalb des Jahres ohne
  Einleitung gibt `rechtzeitigEingeleitet` `.ja`. Der Docstring von `einleitung_grenzen` sagt dafür „offen verfolgbar“ (klingt wie
  `.offen`). Vorschlag: „Frist gewahrt oder noch offen laufend“ klar formulieren.
* `Ausuebung`, Befunde „Vier Wege“: nennt die Ausnahmen Lehrer und Zivilingenieur 1957 nicht; „Ausüben darf nur, wer ... weder ...“ ist so
  zu weit.
* `Ausuebung`, Annahmen in der Reihenfolge (1), (2), (3), (5), (4).
* `Erloeschen`, Annahme (4): „Die Handlung des Abs 2 Z 1 und 2“ ist unverständlich (gemeint: die Feststellungen).
* `Kammer`: Docstring `beitrag` und Annahme (1) sagen „Hundertstel-Cent“, richtig ist Zweihundertstel-Cent; Docstring `teil` („Hundertstel
  der Höchstbeitragsgrundlage mal Cent“) passt nicht.
* `Gesellschaft`, „Nicht modelliert“: § 24 Abs 2 (Verleihungsvoraussetzungen) und § 29 Abs 1 Satz 3 (gemeinsames Handeln) fehlen.

## PRUEFBLATT

Nachgelesen: §§ 18 bis 20 (nicht wirkungslos, siehe 1.3), § 14 (keine Rechnung; Abs 2 ist eine Regel, nur nicht modelliert), §§ 112 bis
116 (stimmt für das Modell).

## Erledigung

| Befund | Was geschehen ist |
|---|---|
| K1.1 Pensionssicherungsbeitrag | `Kammer.beitrag` nimmt die direkte Leistungszusage und den ASVG-Teil als Eingaben; Zitat ergänzt; die Zählung des ASVG-Teils von unten ist als Lesart genannt. |
| K1.2 Treuhand | `Gesellschaft.gesellschafterZulaessig`: in der interdisziplinären Gesellschaft nur für Ziviltechniker mit aufrechter Befugnis (§ 37f). |
| K1.3 Untersagung, Siegel | `Ausuebung.Lage` hat `siegelGenehmigt` und `untersagt`; `darfAusueben` ist eine Wertung. |
| K2.1 Ersatzfrist am Sonntag | `erlischtMangelsErsatz` lässt die Verschiebung offen; Beispiele zu beiden Seiten. |
| K2.2 § 37a Abs 1 | Eingabe `berufsrechtlich`. |
| K2.3 § 29 Abs 5 Satz 3 | Dritte Vorgabe in `satzungZulaessig`. |
| K2.4 Zivilingenieur 1957 und Gewerbe | `offen`. |
| K2.5 Lehrer mit privatem Dienstverhältnis | Als Lesart genannt. |
| K2.6 Aufbewahrung | Umbenannt in `pflichtAbgelaufen` (nur die Pflicht nach § 15). |
| K3 COVID | `offen` nur bis 40 Tage nach dem rechnerischen Ende. |
| K3 Nachsicht | `nachsicht`: höchstens `offen` (§ 43 Abs 1 StGB nicht geprüft), Probezeit 0 `nein`. |
| K3 Prokura | `vertretungsmacht` mit `prokura_ohne_wirkung`. |
| K3 § 117 Abs 11 | Stichtag nur noch auf § 115 Abs 1 gestützt. |
| K4 Prosa | Docstrings, Befunde, Annahmen und „Nicht modelliert“ berichtigt. |

## Zweite Prüfung: Fassungen und Geltungsbeginn

Ein zweiter, unabhängiger Prüfer verglich §§ 16, 27, 29, 37a bis 37f, 91, 94, 95, 110 und 117 in den RIS-Fassungen vom 1. Juli 2019, vom
27. Juli 2021 und in der geltenden und prüfte die datierten Funktionen. Die Angaben „gleich“ und „geändert“ treffen zu.

| Befund | Was geschehen ist |
|---|---|
| Verfahrensfristen nach dem auslösenden Tag statt nach der Anhängigkeit (§ 117 Abs 12), Ladung ohne Datum | `ablehnungRechtzeitigAm`, `ladungRechtzeitigAm`, `ausfertigungRechtzeitigAm` fragen nach dem Tag der Einleitung. |
| Aberkennung in am 1. Juli 2019 anhängigen Verfahren (§ 117 Abs 11) | `abzuerkennenAm` fragt nach dem Beginn des Verfahrens; im Modulkopf genannt. |
| Kammerumlage vor Konstituierung der neuen Organe (§ 117 Abs 9) | `anteilAm` hat die Tatsache `konstituiert`. |
| Undatierte Regeln in `Gesellschaft.lean` ohne Hinweis | Satz im Modulkopf. |
