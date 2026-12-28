# Review Vorarlberger Bestattungsgesetz, Rest (Leiche, Anlagen, Gebühren, Fragen)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (Zweitleser).

## Umfang

`AustrianLawLean/VbgBestG/Leiche.lean`, `Anlagen.lean`, `Gebuehren.lean`, `AustrianLawLean/Fragen/BestattungVbgRest.lean`
und die geänderten ‚Nicht modelliert‘-Abschnitte in `Bestimmung.lean`, `Fristen.lean` und `Grab.lean`.

## Vorgehen

* Zuerst die Fragen und Signaturen ohne Antworten und ohne Code gegen den Gesetzestext (Fassung 27. 12. 2026, frühere
  Fassungen, Rechtssätze) selbst beantwortet, dann mit dem Code verglichen. Bei den neun Fragen stimmen die Antworten überein;
  bei der Aufbahrung fehlt eine Voraussetzung (B4).
* Grenzfälle gerechnet; die Eingaben zu B1, B2, B3, B4, B5 (Urne, Grab), B6 und B9 zusätzlich mit `#eval` bestätigt.
* Wortlautzitate „…“ der drei Module maschinell gegen den Gesetzestext verglichen: keine Abweichung (nur eine Auslassung mit „…“).
* Rechtsprechung: Abfrage Norm ‚LeichenbestattungsG Vlbg‘ beim VwGH wiederholt, sechs Rechtssätze wie im Modul angegeben.
* Als ohne Wirkung geführte Stellen nachgelesen: §§ 8 bis 11, §§ 31 und 33, §§ 63 und 64 (kein Fund); beim Nachlesen der
  §§ 6, 37a und 66 ergaben sich B2 und B4. § 37a ist nicht nur Vertragsinhalt: Abs 6 erklärt die §§ 56 und 57 für sinngemäß
  anwendbar.
* Kein Gesamtbau.

## Befunde

Klasse 1: falsches Ergebnis. Klasse 2: zu fest, zu weit oder ohne Grund offen. Klasse 3: fehlende Prüfung oder Bedingung.
Klasse 4: Text.

| Nr | Kl. | Datei, Deklaration | Gesetz | Eingabe, die scheitert | Vorschlag |
|---|---|---|---|---|---|
| B1 | 1 | `Gebuehren.lean`, `zuweisungAnspruch` | § 38 Abs 1: „Im Antrag ist die gewünschte Grabstättenart (§ 31 Abs. 3) anzugeben.“ Kein Anspruch nur auf eine bestimmte Art. | `zuweisungAnspruch ⟨2026,1,1⟩ true true = some .nein`. Jeder ordentliche Antrag nennt eine Art; dem Antrag ist trotzdem stattzugeben. | Zweiten Parameter streichen (Ergebnis `.ja`) und den fehlenden Anspruch auf die Art als eigene Funktion führen; Fall in `uebertragung_faelle` ändern. |
| B2 | 1 | `Anlagen.lean`, `aufbahrungsraumPflicht` | § 66 Abs 7: ein Raum ist zu errichten, „es sei denn, dass ein solcher Raum“ bei Inkrafttreten von LGBl.Nr. 43/2009 „in unmittelbarer Nähe des Friedhofes bereits vorhanden ist“. | Alter Gemeindefriedhof ohne Halle, Raum 2009 nebenan: `aufbahrungsraumPflicht ⟨2026,1,1⟩ .friedhof false = some true`. | Eingabe `raum2009InDerNaehe` für bestehende Friedhöfe. |
| B3 | 1 | `Leiche.lean`, `ueberfuehrung` | § 20 Abs 8: „Soweit zwischenstaatliche Vereinbarungen über die Überführung von Leichen bestehen, finden die Bestimmungen dieses Gesetzes keine Anwendung.“ | Bregenz nach Dornbirn, Vereinbarung besteht (irgendeine zwischenstaatliche): `ueberfuehrung ⟨2026,1,1⟩ .vorarlberg true false false true = some .gesetzNichtAnwendbar`. | Nur bei `.ausland` und `.nachVorarlbergAusAusland` anwenden, oder die Eingabe als ‚gilt für diese Überführung‘ fassen. |
| B4 | 2 | `Leiche.lean`, `aufbahrungAusserhalb`; Frage `frage_vbg_aufbahrung_zuhause` | § 6 Abs 6: Aufbahrung „vor Durchführung der Totenbeschau“ nur mit Zustimmung des Totenbeschauers oder Arztes (oder wenn unumgänglich nötig). § 16 Abs 3 Satz 3: der Bürgermeister kann die Aufbahrung untersagen. Anhörung und 48 Stunden sind nur notwendig („nur … und höchstens“). | `aufbahrungAusserhalb ⟨2026,1,1⟩ false true 60 = some .zulaessig`, auch ohne Totenbeschau und ohne Zustimmung oder trotz Untersagung. | Eingaben für Totenbeschau bzw. Zustimmung und Untersagung, oder den Ausgang als ‚innerhalb der Grenzen des § 16 Abs 3‘ benennen; Antworttext ergänzen. |
| B5 | 2 | `Leiche.lean`, `urneAusfolgbar`, `verwaltungDarfBestatten`; `Anlagen.lean`, `verwendungZulaessig`, `stilllegungBeschliessbar`; `Gebuehren.lean`, `bestattungInGrabMoeglich` | § 25 Abs 6 „nur ausgefolgt werden, wenn“; § 24 Abs 3 und § 25 Abs 2 „erst nach Vorliegen“; § 30 Abs 2 und § 34 Abs 2 „nur … wenn“; § 41 sagt nur, was ab der Stilllegung gilt. Eine notwendige Bedingung ergibt erfüllt noch kein Ja (so liest das Modul selbst § 24 Abs 2). | `verwendungZulaessig ⟨2026,1,1⟩ true true true = some true` ohne den Beschluss nach § 30 Abs 1 und den Augenschein nach Abs 3. `bestattungInGrabMoeglich ⟨2026,1,1⟩ false = some true` ohne Benützungsrecht und ohne Totenbeschauschein. | Erfüllt: `offen` (dreiwertig), oder Namen auf die geprüfte Bedingung einschränken (‚…Gesperrt‘, ‚Voraussetzung erfüllt‘). |
| B6 | 2 | `Anlagen.lean`, `fristJahre`, `entschaedigungRechtzeitig` | § 4 Abs 5 „innerhalb von zwei Jahren“. Die Unterbrechung 2020 verlängert die Frist nur um wenige Wochen. | `entschaedigungRechtzeitig ⟨2019,1,1⟩ ⟨2019,6,1⟩` und `… ⟨2035,1,1⟩` sind beide `offen`; feststehend `ja` bzw. `nein`. | `offen` nur zwischen dem rechnerischen Ende und einem spätesten verlängerten Ende. |
| B7 | 2 | `Anlagen.lean`, `aufhebung` | § 4 Abs 3 Satz 2 knüpft bei Flächen mit Bestattungen an Umbettung oder Ablauf der Mindestruhezeit an und nennt den Wegfall der Verhältnisse nicht erneut. | `aufhebung ⟨2026,1,1⟩ false true = some .nochNicht`, auch wenn schon umgebettet ist. | Als Lesart nennen (Satz 2 setzt den Wegfall voraus) oder `offen`. |
| B8 | 2 | `Anlagen.lean`, `kostenersatz` | § 37 Abs 6: „voller Kostenersatz, soweit der Enteignungsantrag … in einem nicht nur geringfügigen Umfang zurückgezogen wird, in allen anderen Fällen“ Pauschale. | Die Hälfte des Antrags wird zurückgezogen, über die andere enteignet: `kostenersatz … true e = some .voll` für alles. | Teilfall als eigenen Ausgang (voll, soweit zurückgezogen; im Übrigen offen) oder als Lesart nennen. |
| B9 | 3 | `Gebuehren.lean`, `faellig` | § 50 Abs 1 gerechnet nach § 108 BAO. Die BAO gilt für Gemeindeabgaben erst seit 2010 (hier nicht im RIS nachgeprüft). | `faellig ⟨1990,3,1⟩` liefert ein Ende nach der BAO. | Geltungsbeginn auf den 1. 1. 2010 setzen oder die Lesart begründen. |
| B10 | 3 | `Anlagen.lean`, `enteignungZulaessig` | § 37 Abs 1: „auf Antrag der jeweiligen Gemeinde“. | Kein Antrag der Gemeinde (etwa Antrag eines Pfarrfriedhofs): `enteignungZulaessig ⟨2026,1,1⟩ true .ja .ja = some .ja`. | Eingabe `antragDerGemeinde`. |
| B11 | 3 | `Leiche.lean`, `ascheMischenZulaessig` | § 25 Abs 3: Ausnahme nur für die Asche „eines tot- oder neugeborenen Kindes mit der Asche der Leiche der Mutter“. | Die Funktion gibt ihre Eingabe zurück (Identität, kein Modell). | Eingaben trennen (Kind tot- oder neugeboren; Gefäß der Mutter) oder streichen. |
| B12 | 4 | `Anlagen.lean`, Docstring `aufbahrungsraumPflicht` | § 29 hat keine Z 3; gemeint ist Abs 3, der Friedhof und Feuerbestattungsanlage nennt. | ‚keine Anlage im Sinne der Z 3 des § 29‘ | ‚in § 29 Abs 3 nicht genannt‘. |
| B13 | 4 | `Anlagen.lean`, `Urnenstaettenantrag.laengerfristigGlaubhaft` | § 59 Abs 1 lit c: „längerfristig und zur Beisetzung einer größeren Anzahl von Urnen“. | Feldname nennt nur ‚längerfristig‘; längerfristig, aber für drei Urnen, liest sich als erfüllt. | Docstring am Feld oder zweites Feld. |
| B14 | 4 | `Gebuehren.lean`, ‚Befunde‘ | VwGH 2006/15/0220 (2009) erging zum damaligen § 42 Abs 2 (heute Abs 3) und zur Umsatzsteuer. | ‚handelt nach dem VwGH gegen § 42 Abs 3‘ | ‚verstößt gegen § 42 Abs 3; ebenso zur Vorfassung (Abs 2) VwGH …‘. |
| B15 | 4 | `Leiche.lean`, Kopf ‚Nicht modelliert‘ und ‚Lesarten‘, Docstring `Obduktionslage` | § 25 Abs 2 und 3 sind modelliert (`verwaltungDarfBestatten`, `urneMaterialZulaessig`); § 16 Abs 1 und 2 sowie § 18 Abs 3 und 4 sind es nicht; § 1 Abs 5 nennt § 3 Abs 3 bis 5. | ‚§ 25 Abs 1 bis 5 und 7 … nicht modelliert‘; fehlende Absätze; ‚nach § 3 Abs 3‘; der zweite Satz der Lesart zu § 20 Abs 4 ist unverständlich. | Liste berichtigen, Satz neu fassen. |
| B16 | 4 | `Fristen.lean`, ‚Nicht modelliert‘ | § 20 Abs 3 steht jetzt in `Leiche.lean`. | ‚und die Überführung in ein anderes Bundesland‘ als nicht modelliert | Streichen oder verweisen. |
| B17 | 4 | `Fragen/BestattungVbgRest.lean`, `frage_vbg_enteignung_kosten` | § 37 Abs 6 nennt neben der Abweisung auch Zurückweisung und nicht geringfügige Zurückziehung. | Antwort nennt nur ‚abgewiesen‘. | Ergänzen. |

## Erledigung

| Fund | Was getan wurde |
|---|---|
| B1 | `bestimmteArtVerlangt` aus `zuweisungAnspruch` entfernt, eigene Funktion `bestimmteArtAnspruch`. |
| B2 | `aufbahrungsraumPflicht` hat die Eingabe `raumSeit2009InNaehe` (§ 66 Abs 7), ab 2014. |
| B3 | Die Vereinbarung wirkt nur bei Ziel Ausland oder aus dem Ausland; Satz für Vorarlberg ergänzt. |
| B4 | `aufbahrungAusserhalb` hat `vorBeschauErlaubt` und `untersagt`; Ergebnis heißt `nichtGehindert`; Antwort angepasst. |
| B5 | `urneAusfolgbar`, `verwaltungDarfBestatten`, `verwendungZulaessig`, `stilllegungBeschliessbar`, `bestattungInGrabMoeglich` geben `nein` oder `offen`. |
| B6 | `fristJahre`: die Unterbrechung 2020 kann nur verlängern; `offen` nur im möglichen Verlängerungsfenster. |
| B7 | Bei Bestattungen gilt Satz 2 unabhängig vom Wegfall der Verhältnisse; im Docstring genannt. |
| B8 | `kostenersatz` kennt `erfolg`, `abgewiesen`, `teilweise` (`vollSoweit`) und § 66 Abs 8. |
| B9 | `faellig` erst ab 1. Jänner 2010; § 323a Abs 1 Z 1 BAO im RIS gelesen. |
| B10 | `enteignungZulaessig` verlangt den Antrag der Gemeinde. |
| B11 | `ascheMischenZulaessig` prüft Kind und Asche der Mutter als zwei Eingaben. |
| B12 | Verweis auf eine Ziffer des § 29 entfernt. |
| B13 | Am Feld `laengerfristigGlaubhaft` steht der volle Wortlaut der lit c. |
| B14 | Befund und Frage nennen, dass die Entscheidung zur Umsatzsteuer und zur früheren Fassung erging. |
| B15 | Kopf von `Leiche.lean` berichtigt. |
| B16 | `Fristen.lean`: Verweis auf `Leiche.lean` statt nicht modellierter Überführung. |
| B17 | Antwort nennt Zurückweisung, Zurückziehung und das Übergangsverfahren. |
| Prüfblatt | § 66 Abs 7 und 8 sind modelliert, § 37a Abs 6 ist im Kopf von `Anlagen.lean` als nicht modelliert genannt. |
