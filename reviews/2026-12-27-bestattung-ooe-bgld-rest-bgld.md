# Review: Bgld. LBwG 2019 (Totenbeschau, Überführung, Anlagen, Fragen), 27. 12. 2026

Semantische Prüfung in zwei Schritten (zuerst nur Gesetzestext und Fragen, dann Modell). Ohne Lean-Bau. Dateien unter `AustrianLawLean/BgldLBG/`. Keine Rechtsauskunft.

**Schritt 1, eigene Antworten:** Thanatopraxie: keine Bewilligung (§ 16 Abs 3 Satz 1). Überführung vor Befund: nein (§ 24 Abs 1), Abtransport nach § 5 Abs 2 bleibt möglich. Totgeborenes Kind im Sarg der Mutter: ja. Wohnsitz Wien: § 19 Abs 5 nennt keine Gemeinde. Freigabe nach 20 Jahren: nein (30). Familiengrab: Friedhofsordnung muss zulassen. Steinmetz: § 33 Abs 5 Z 4 trifft den Ausführenden, aber § 7 VStG trifft den vorsätzlichen Anstifter. Die Fragen 2 bis 6 decken sich mit dem Modell, zu 1 und 7 siehe K3.1 und K1.4. Randtage (48. Stunde, nächster Werktag, 30. Jahrestag, Tag vor Inkrafttreten) decken sich bis auf K2.5.

## Klasse 1: falsche Antwort

* **K1.1** `Totenbeschau.abtransportZulaessig`: Bei `verdacht` zählt nur `zwingend`. § 5 Abs 3 betrifft die „unveränderter Lage“, nicht die Ausnahme vom Belassen am Sterbeort (Abs 1: „Bis zur Durchführung der Totenbeschau ist die Leiche am Sterbeort zu belassen.“; Abs 2: „wenn der Tod durch eine Ärztin oder einen Arzt […] festgestellt wurde“). Eingabe `true true false false` gibt `some true` (auch als Satz in `beschau_faelle_bgld`): Abtransport ohne Todesfeststellung. Umgekehrt gibt `true false true true` immer `false`, obwohl die Sperre nur „bis zur Durchführung behördlicher Erhebungen“ gilt; dafür fehlt eine Eingabe.
* **K1.2** `Ueberfuehrung.transportZulaessig`: § 26 Abs 3 fehlt. Satz 1 erlaubt bei Bergungen „mittels eines Sanitätssarges oder einer entsprechenden Bergetransporttrage in einem anderen Transportmittel“, Satz 2 den Transport im Rettungsfahrzeug. Eingabe `false false false true` (Bergetrage im Hubschrauber) gibt `some false`. Der Kopf nennt nur „§ 26 Abs 3 Satz 2“ als nicht modelliert, das Prüfblatt den ganzen Abs 3.
* **K1.3** `Anlagen.halleVerpflichtet`: § 34 Abs 2 befreit Kirchen und juristische Personen nur, „auf ihren im Gemeindegebiet gelegenen Friedhöfen“ Hallen zu errichten. Die Pflicht trifft auch den Betreiber einer Feuerbestattungsanlage. Eingabe `.juristischePerson true` für ein Krematorium gibt `some (some false)`. Es fehlt die Anlagenart.
* **K1.4** `Anlagen.grabarbeitVerbotTrifft`, `frage_bgld_steinmetz` („Machen Sie sich dadurch selbst strafbar?“ – „Nein“): § 7 VStG (`NOR12063089`): „Wer vorsätzlich veranlaßt, daß ein anderer eine Verwaltungsübertretung begeht […] unterliegt der auf diese Übertretung gesetzten Strafe“. Wer den Steinmetz bewusst anweist, sich nicht anzumelden, ist strafbar. Das LVwG-Erkenntnis behandelt nur das Tatbild des § 33 Abs 5 Z 4 und den Vorwurf des Beauftragens, nicht § 7 VStG. Antwort und Docstring („auch wenn nicht angemeldet wurde“) brauchen den Vorbehalt (ohne Vorsatz nein).
* **K1.5** `Totenbeschau.obduktionZulaessig`: § 11 Abs 1 nimmt Obduktionen in öffentlichen Heil- und Pflegeanstalten und bundesgesetzlich vorbehaltene aus. Eine Anstaltsobduktion (`true true false .keiner .nein`) oder eine gerichtlich angeordnete wird trotzdem mit `.nein` beurteilt. Es braucht einen Ausgang „nicht nach diesem Gesetz“.

## Klasse 2: fehlende Bedingung oder zu viel behauptet

* **K2.1** `obduktionZulaessig`: `.ja` auch für die behandelnde Ärztin (§ 11 Abs 4: „darf die Obduktion nicht durchführen“; nur getrennt in `obduzentNichtAusgeschlossen`) und ohne geeigneten Raum (§ 12 Abs 1: „nur in einem hierzu geeigneten Raum“; nirgends Eingabe, auch nicht unter „Nicht modelliert“).
* **K2.2** `Ueberfuehrung.erdbestattungZulaessig`: § 21 Abs 2: bewilligte Begräbnisstätten „bleiben davon unberührt“, also auch von der Befundpflicht gegenüber der Friedhofsverwaltung (Abs 1 Satz 2). `false true false` gibt `some false`; richtig wäre `none`/offen.
* **K2.3** `Anlagen.enteignungMoeglich`: Docstring „nur auf Antrag des Betreibers“. § 31 Abs 3 sagt „kann […] enteignen, wenn […] unbedingt erforderlich ist“ und „ist berechtigt, einen Antrag […] zu stellen“. Ein „nur“ steht nicht da. `false true` sollte offen sein oder die Lesart nennen.
* **K2.4** `sargZulaessig`: Erdsarg ohne die Bedingung „die den Zerfall der Leiche nicht behindern“; § 25 Abs 1 (Festigkeit, keine Gefahr) fehlt ganz, obwohl der Kopf „Eingaben“ sagt. `.erde true _ true _` gibt `true` auch für einen zerfallshemmenden Sarg; `gruft_nur_metall` („entscheidet allein“) ebenso.
* **K2.5** `beschauRechtzeitig`: Zählt stets ab dem Todestag. § 6 Abs 1 sagt für Fälle des § 5 Abs 2 „nach Erhalt der Todesfallsanzeige […] spätestens am nächsten Werktag“. Tod Freitag, Anzeige Dienstag, Beschau Mittwoch: Modell `false`, nach dieser Lesart rechtzeitig. Lesart weder genannt noch offen; „ehestmöglich“ fehlt.
* **K2.6** `einaescherungZulaessig` („§ 22 Abs 1 und 2“): § 22 Abs 2 Satz 2 „Die Bestattungsfristen gemäß § 19 gelten sinngemäß.“ fehlt. Einäscherung eine Stunde nach der Totenbeschau gibt `true`.
* **K2.7** `anzeigepflichtig`, `Sterbeort.anstalt`: § 3 Abs 1 Z 2 gilt nur für eine „aufgenommenen oder eingewiesenen Person“. Ein Besucher, der im Spital stirbt, fällt unter Z 3; die Eingabe sagt das nicht.
* **K2.8** `gemeindeTraegtUeberfuehrung`: § 12 Abs 2 regelt nur behördlich angeordnete Obduktion ohne eigenen Raum. `false false` und `true true` geben `some false`, wo der Text schweigt (`none`).
* **K2.9** `ueberfuehrungZulaessig`, `keine_ueberfuehrung_vor_befund`, `sargZulaessig`, `transportZulaessig`: § 29 erlaubt Ausnahmen „von den Bestimmungen der §§ 24 bis 27“ (Kriegsgräberfürsorge). `Ueberfuehrung` nennt das nicht (nur `Grab`).

## Klasse 3/4

* **K3.1** `frage_bgld_thanatopraxie`: Der Satz beweist nur die Zulässigkeit, nicht „keine Bewilligung“ (§ 16 Abs 3 Satz 1); der Satz ist nirgends modelliert.
* **K3.2** `Grab.lean`, `## Rechtsprechung`: „§ 33 ist nicht modelliert.“ widerspricht jetzt `Anlagen`.
* **K3.3** `Anlagen`: „Nicht modelliert“ nennt § 32, `enteignungMoeglich` beansprucht § 32 Abs 2.
* **K4.1** `Anlagen`, „Mutmaßlicher Verweisfehler“ (§ 33 Abs 3 Z 2 auf § 30 Abs 3 statt 4, am Text bestätigt): keine Datei in `site/fehler/` (AGENTS 8a).
* **K4.2** `beschaukosten`, `unterbrechenPflicht`, `leichenpassNoetig`, `mehrkostenTraegtGemeinde` sind Identitäten.
* **K4.3** Unter „Nicht modelliert“ fehlen § 2 Abs 4, § 13 sinngemäß für §§ 15, 16, Sanitätssarg (§ 15 Abs 3, § 16 Abs 4), Vermerk und Meldung (§ 15 Abs 1, § 16 Abs 3). Docstring von `Bestattungsrecht` schreibt `nein` statt `keine`. `frage_bgld_ueberfuehrung` könnte den Abtransport nach § 5 Abs 2 erwähnen.

## Prüfblatt (Bgld) und Rechtsprechung

* § 12 „Raum […] no effect“ ist falsch (K2.1). § 29 „no effect“ ist falsch (K2.9). § 43 „no effect“: kein Gegenbefund.
* Zeile „VStG §§ 22, 31 nicht“ übersieht § 7 VStG (K1.4).
* Abfrage „Bgld LBwG §33“ (Lvwg) wiederholt: ein Treffer, E 202/15/2026.001/008. Das Zitat »Daraus ergibt sich, …« steht wörtlich im Text. Kein Widerspruch zu `Strafen`, `Aussen`, `Fristen`.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| K1.1 | `abtransportZulaessig` verlangt immer die Voraussetzungen des § 5 Abs 2, neue Eingabe `erhebungenBeendet`; nur zwingende Gründe: `offen`. |
| K1.2 | `transportZulaessig` kennt § 26 Abs 3 (Bergung, Rettungsfahrzeug) und den Sanitätssarg nach § 15 Abs 3, § 16 Abs 4. |
| K1.3 | `halleVerpflichtet` mit Eingabe `krematorium`; befreit nur für Friedhöfe. |
| K1.4 | `grabarbeitStrafbar` mit Anstiftung und Beihilfe nach § 7 VStG; Satz und Frage mit Vorbehalt. |
| K1.5, K2.1 | `obduktionZulaessig`: Ausgang „nicht nach diesem Gesetz“, behandelnde Person und Raum als Eingaben. |
| K2.2 | `erdbestattungZulaessig`: bewilligte Stätte ohne Befund `offen`. |
| K2.3 | `enteignungMoeglich`: ohne Antrag `offen`. |
| K2.4 | `sargZulaessig` mit § 25 Abs 1 und der Zerfallsbedingung. |
| K2.5 | `beschauRechtzeitig`: Fälle des § 5 Abs 2 mit beiden Zählweisen, dazwischen `offen`; ‚ehestmöglich‘ als nicht modelliert genannt. |
| K2.6 | `einaescherungZulaessig` mit den Fristen des § 19 als Wertung. |
| K2.7 | `Sterbeort.anstalt` beschreibt die aufgenommene oder eingewiesene Person. |
| K2.8 | `gemeindeTraegtUeberfuehrung`: wo der Text schweigt, keine Antwort. |
| K2.9 | § 29 in Kopf und Doc-Kommentaren von `Ueberfuehrung` genannt. |
| K3.1 bis K3.3 | Frage umformuliert, `Grab` und `Anlagen` (§ 32) berichtigt. |
| K4.1 | Ein Issue für den Verweisfehler wird nicht angelegt (nichts geht an das Hauptprojekt); der Hinweis steht im Kopf und im Entwurf des PR-Textes. |
| K4.2 | Belassen: Die Funktionen tragen den Stichtag und halten die Rechtsfolge fest. |
| K4.3 | „Nicht modelliert“ ergänzt, Frage zur Überführung nennt den Abtransport. |
| Prüfblatt | §§ 12, 26, 29, 32 und VStG § 7 berichtigt. |
