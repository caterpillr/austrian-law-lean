# Review: Bgld. Jagdgesetz 2017, Jagdausschuss, Versteigerung, Pachtbetrag, Jagdschutz

Unabhängige semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die RIS-Texte (Gesetzesnummer 20001124).
Geprüft: `AustrianLawLean/BgldJagdG/{Jagdausschuss,Jagdschutz,Pachtbetrag,Versteigerung}.lean` und
`AustrianLawLean/Fragen/JagdBurgenlandOrganisation.lean`. Kein Gesamtbau; einzelne Gegenbeispiele wurden mit `#eval` nachgerechnet.
Inoffiziell, keine Rechtsauskunft.

## Klasse 1: falsches Ergebnis

**1.1 `Jagdschutz.scheinErforderlich`: Ausnahme des § 71 Abs 2 fehlt.**
Wortlaut: „Nach Absprache mit der oder dem Jagdausübungsberechtigten dürfen sie im Jagdgebiet, für welches sie als Jagdschutzorgan tätig
sind, ohne Jagderlaubnis gemäß § 66 die Jagd ausüben.“ Das Modell liefert für das Jagdschutzorgan, das allein in seinem Gebiet jagt,
`scheinErforderlich false false false = true`.
Behebung: Parameter `jagdschutzorganImEigenenGebietNachAbsprache : Bool` (dann `false`), Satz dazu, Zitat im Dateikopf.

**1.2 `Jagdschutz.waffengebrauch` / `waffenAnlass`: bewaffnete Person ohne Angriff ergibt `ja`.**
Wortlaut § 77 Abs 2: „Der Gebrauch der Waffe ist jedoch nur insoweit zulässig, als er zur Abwehr des unternommenen oder drohenden
Angriffes notwendig ist.“ `waffengebrauch true (waffenAnlass false true true false) ja true = ja`, obwohl kein Angriff unternommen wird oder
droht. Abs 1 nennt den Fall als Anlass, Abs 2 erlaubt den Gebrauch aber nur zur Abwehr eines Angriffs.
Behebung: `waffengebrauch` erhält `angriff` getrennt; ohne Angriff höchstens `offen` (Spannung Abs 1 gegen Abs 2 im Kopf benennen),
Satz und Beispiel in `waffe_faelle` anpassen.

**1.3 `Pachtbetrag.reinbetrag` / `anteile`: die 10 % des § 50 Abs 2 werden mitverteilt.**
Wortlaut: „10% des jährlichen Jagdpachtbetrages sind für wildschadensverhütende Maßnahmen oder, wenn ein derartiger Bedarf nicht besteht,
für lebensraumverbessernde Maßnahmen im jeweiligen Jagdjahr, spätestens allerdings bis zum Ende der Jagdperiode, zu verwenden“. Der
Docstring nennt `reinbetrag` den zu verteilenden Betrag; im Beispiel werden bei 1 000 Euro Pacht, 200 Euro Entgelt und 300 Euro Kosten
die vollen 900 Euro verteilt.
Behebung: Den Abzug nach Abs 2 (seit 2018, Rundung offen) als Eingabe führen und abziehen, oder `reinbetrag`/`anteile` ausdrücklich als
Betrag vor Abs 2 benennen und in Docstring, Befund `verteilt_nie_mehr` und Kopf sagen, dass höchstens der um Abs 2 verminderte Betrag
verteilt wird.

**1.4 `Jagdausschuss.waehlbar`: Vertreterinnen und Vertreter erhalten `false`.**
Wortlaut § 23 Abs 3 Satz 2: „Dies gilt auch bei nichteigenberechtigten Personen für deren gesetzliche Vertreterinnen oder Vertreter, bei
juristischen Personen, Personengesellschaften des Handelsrechtes sowie bei Miteigentümerinnen oder Miteigentümern für deren
bevollmächtigte Vertreterinnen oder Vertreter.“ `waehlbar false … = some false`, auch für diese Personen; „Nicht modelliert“ nennt sie nicht.
Behebung: Parameter `vertritt : Bool` (`mitglied || vertritt`, Alter und Ausschlussgrund wie bisher) und den Satz zitieren.

## Klasse 2: zu fest oder Bedingung fehlt

**2.1 `Pachtbetrag.kautionRechtzeitig`: Anzeige und Rechtswirksamkeit vermengt.**
§ 47 Abs 1: „wenn aber die Anzeige der Verpachtung später erfolgt, innerhalb von zwei Wochen nach Rechtswirksamkeit der Anzeige“. Das
Modell verzweigt nach dem Tag der Wirksamkeit. Anzeige im Oktober, wirksam am 26. 11. 2031: Erlag am 5. 12. ergibt `ja`, nach dem
Wortlaut („Anzeige … später erfolgt“) galt der Termin zwei Monate vor Beginn. Behebung: Eingabe `angezeigt`; liegt sie nicht nach dem
Termin, `wirksam` aber schon, zwischen beiden Fristen `offen`.

**2.2 `Pachtbetrag.ersterPachtbetragRechtzeitig`: festes `nein`, wo der Text schweigt.**
§ 48 Abs 1 kennt anders als § 47 keine Regel für eine Verpachtung, die erst nach dem Termin zustande kommt (§ 43 Abs 2, § 57 Abs 1).
`ersterPachtbetragRechtzeitig 2030-01-01 2030-04-01 = nein`. Behebung: Eingabe für den Tag der Verpachtung; liegt er nach dem Termin,
`offen`; oder die Annahme (Vertrag bestand vorher) in Signatur und Docstring.

**2.3 `Jagdschutz.toetenDurchBerechtigte`: Lesart fest verdrahtet.**
§ 70 Abs 4: „Jagdausübungsberechtigte sind ebenso wie Jagdschutzorgane zum Abschuss von Raubzeug berechtigt.“ Raubzeug nach Abs 1 sind
„insbesondere wildernde Hunde und umherstreifende Katzen“, ohne 200 m. Für die Katze in 100 m antwortet das Modell fest `nein`; der
Satz `berechtigte_wie_organe` zeigt den Unterschied der Lesarten nicht (er ist `rfl`). Behebung: wildert das Tier, ist der Hund nicht
geschützt und greift Abs 3 nicht, für Berechtigte `offen`.

**2.4 `Jagdausschuss.ersteSitzungRechtzeitig`: Verschiebung des ersten Fristendes fehlt in der zweiten Lesart.**
Ablauf der Anfechtungsfrist Samstag 23. 3. 2030: die ersten acht Tage enden am Sonntag 31. 3., also am 1. 4.; die weiteren acht Tage
laufen dann bis 9. 4. Einberufen am 25. 3., Sitzung am 9. 4. ergibt `nein`. `auflageRechtzeitig` behandelt denselben Fall als `offen`.
Behebung: `schub` wie in `auflageRechtzeitig` (`ab.plusTage (16 + schub)`), Grenzsatz. Betrifft auch `verlangteSitzungRechtzeitig`.

**2.5 `Jagdschutz.bestaetigungsfaehig`: „nur“ ist eine notwendige Bedingung.**
§ 72 Abs 1: „Als Jagdschutzorgan ist nur zu bestätigen, wer“. Der Docstring fragt „Ist die Person zu bestätigen?“; § 73 Abs 2 verlangt
zusätzlich die Gewähr für ausreichenden Jagdschutz und den Aufenthalt im Bezirk oder daneben. Behebung: Docstring „erfüllt die
Voraussetzungen des § 72; § 73 Abs 2 ist zusätzlich zu prüfen“.

**2.6 `Jagdschutz.zusaetzlicheZulaessig`: „die doppelte Anzahl“ ist zweideutig.**
§ 73 Abs 2: „können zusätzliche Jagdschutzorgane, höchstens jedoch die doppelte Anzahl, bestellt und bestätigt werden“. Gemeint sein kann
zusätzlich das Doppelte oder insgesamt das Doppelte. Behebung: `Wertung`; bis `erforderlich` `ja`, bis `2 * erforderlich` `offen`, darüber `nein`.

**2.7 `Jagdschutz.organeGenuegen`, `mindestens_zwei`: Ausnahmen fehlen im Docstring.**
„Unter beiden Lesarten braucht jede Fläche mindestens zwei Organe“ widerspricht § 71 Abs 5 (ein hauptberufliches Organ je begonnene
2 500 ha, `hauptberuflicheGenuegen 2500 1 = true`) und § 44 Abs 3 („kann von der Bestellung eines Jagdschutzorganes gemäß § 71 abgesehen
werden“ oder Anrechnung der Jagdverwalterin). Behebung: „nach § 71 Abs 2 allein“, § 44 Abs 3 unter „Nicht modelliert“ nennen.

**2.8 `Pachtbetrag.andereVerwendung`: Beschlussfähigkeit nicht geprüft.**
`dafuer = abgegeben = 1` von 7 Mitgliedern ergibt `ja`; § 30 Abs 5 verlangt Ladung und Teilnahme der Hälfte, und der Zweck nach § 50
Abs 6 Satz 1 wird nicht geprüft, das Ergebnis heißt dennoch „wirksam beschlossen“. Behebung: Eingabe `beschlussfaehig : Wertung` und
`zweckZulaessig : Wertung`, oder Docstring auf „Mehrheit, Tag und Widerspruch reichen“ beschränken.

**2.9 `Pachtbetrag.alleErbenTreten`: „Ein einzelner Erbe darf immer.“**
§ 55 Abs 1 verlangt die Voraussetzungen des § 34 und dass sich der Jagdausschuss nicht rechtzeitig dagegen ausspricht. Behebung:
Docstring auf die Höchstzahl des Abs 2 beschränken („an der Höchstzahl scheitert es nicht“).

**2.10 `Versteigerung.nachErfolglos`: Verpachtung im freien Übereinkommen fehlt.**
§ 43 Abs 1 bestellt nur, wenn die Jagd „weder durch öffentliche Versteigerung (§§ 38 ff), noch im Wege des freien Übereinkommens (§ 36 f)
verpachtet“ wird. Behebung: Parameter `freihaendigVerpachtet` oder Annahme im Docstring.

**2.11 `Jagdausschuss.giltAlsWeigerung`: schriftliche Aufforderung fehlt.**
§ 31 Abs 2 Z 1 Satz 1: „trotz schriftlicher Aufforderung weigert“; Satz 2 spricht von „eine solche Weigerung“. Behebung: Parameter
`aufgefordert` (ohne ihn höchstens `offen`) oder Docstring mit der Lesart.

## Klasse 3: fehlende Prüfung

**3.1 Ereignis vor dem Auslöser gilt als rechtzeitig.**
`auflageRechtzeitig 2030-03-04 2030-03-01 = ja` (Auflage vor der Feststellung), obwohl § 25 Abs 4 „binnen einer Woche nach Ablauf der in
Abs. 1 bestimmten Frist“ sagt. Ebenso `listeRechtzeitig`, `meldungRechtzeitig` (Meldung vor dem Abschuss), `anfechtungRechtzeitig`.
Behebung: mindestens bei der Auflage vor Ablauf der vier Wochen `offen`, vor dem Auslöser `none`.

## Klasse 4: Text

* **Fragen ohne Land:** Außer `frage_stimmen_zwoelf_hektar` nennt keine Frage und keine Antwort das Burgenland. „Im Burgenland“ ergänzen.
* **`beschlossen`:** § 30 Abs 10 nimmt „die Beschlüsse nach Abs. 3, § 36 Abs. 2 und § 50 Abs. 6“ von der einfachen Mehrheit aus; der
  Docstring nennt das nicht.
* **`ausfall_freihaendig`** ist `rfl`, steht aber als Schlüsselsatz in Befunden und Modultabelle, ohne als ausgewiesen gekennzeichnet zu sein.
* **`wildschadenVerzug`:** § 56 und seine Dokumentnummer (`LBG40018944`) fehlen im Kopf; `gemahnt` meint die schriftliche Mahnung durch die
  geschädigte Person, `faellig` die Fälligkeit des rechtskräftig festgestellten Wildschadens.
* **`stimmberechtigt`/`waehlbar`:** Die Zählweise (vollendet mit Ablauf des Vortags des Geburtstags) als Lesart im Kopf nennen.
* **§ 21 ist nicht ohne Wirkung:** Mitglied ist nur, auf dessen Grund die Jagd nicht ruht. Bei `stimmen` und der Frage zu 12 Hektar
  die Annahme „auf der Fläche ruht die Jagd nicht“ nennen.
* **„Nicht modelliert“ ergänzen:** § 25 Abs 4 (Dauer der Auflage, Einspruch), § 26 Abs 1 Satz 1 (Ausschreibung binnen einer Woche),
  § 74 Abs 1 Satz 1.
* **`bestellungsdauerZulaessig`:** 108 Monate gelten nach § 170 Abs 2 erst ab 1. Februar 2023; ohne Datum das im Docstring sagen.

## Ohne Befund

Stimmenstaffel und Deckel (§ 23 Abs 2), 30-Prozent-Schwelle, Zweidrittel- und Drittelschwellen, Befangenheit, Dreijahresgrenze, Zuschlag
samt beiden Sätzen, zwei Aufhebungen nach § 37, Kursfrist, Wiederholungen, 200-m-Grenze für Organe. Die Abfragen VwGH-Rechtssätze
„JagdG Bgld 2017“ §50 und §70 wurden wiederholt: je 0 Treffer. §§ 29 und 39 wurden nachgelesen; keine Wirkung auf die Rechnungen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `scheinErforderlich` um `organNachAbsprache` ergänzt, § 71 Abs 2 letzter Satz zitiert |
| 1.2 | `waffengebrauch` führt `angriff` getrennt; ohne Angriff höchstens `offen` |
| 1.3 | `reinbetrag` zieht den nach § 50 Abs 2 gewidmeten Betrag ab (Eingabe, Rundung offen) |
| 1.4 | `waehlbar` mit `vertritt`, § 23 Abs 3 Satz 2 zitiert |
| 2.1 | `kautionRechtzeitig` mit `angezeigt`; dazwischen `offen` |
| 2.2 | `ersterPachtbetragRechtzeitig` mit `verpachtet`; spätere Verpachtung `offen` |
| 2.3 | `toetenDurchBerechtigte` antwortet `offen`, wo nur die Entfernungsgrenze entgegenstünde (`berechtigte_katze_nahe_offen`) |
| 2.4 | Verschiebung des ersten Fristendes auch in der zweiten Lesart, Grenzfall als Satz |
| 2.5 bis 2.7 | Docstrings; `zusaetzlicheZulaessig` ist eine `Wertung`; § 44 Abs 3 unter „Nicht modelliert“ |
| 2.8, 2.9 | Docstrings auf das Geprüfte beschränkt |
| 2.10, 2.11 | Eingaben `freihaendigVerpachtet` und `aufgefordert` |
| 3.1 | Ereignisse vor dem Auslöser: `none`; Auflage vor Ablauf der vier Wochen `offen` |
| 4 | Fragen nennen das Burgenland; Docstrings, Kopfangaben und „Nicht modelliert“ ergänzt; `ausfall_freihaendig` als ausgewiesen gekennzeichnet und aus Befund und Modultabelle genommen |

Die Änderungen nach diesem Review sind durch Bau, Zitat- und Stellenprüfung geprüft, nicht durch eine weitere Gegenlesung.
