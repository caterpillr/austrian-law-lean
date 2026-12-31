# Review MarkSchG Paket 1 (§§ 1 bis 28a), Branch `mschg-marken-1`, Commit `cd0152c2d`

**K1: 2 · K2: 6 · K3: 4 · K4: 6.** Vor dem PR zu beheben: K1-1, K1-2, alle K2, K3-1. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

### K1-1 `altesEnde` endet bei Registrierungen vor September 1988 zehn oder zwanzig Jahre zu früh
`MarkSchG/Schutzdauer.lean`, `altesEnde`. Die Funktion kennt nur 10, 20 oder 30 Jahre nach dem Registrierungsmonat.

| Registrierung | `altesEnde` | richtig (erstes Zehnjahresende ab 1. 9. 2018) |
|---|---|---|
| Juni 1975 | 30. 6. 2005 | 30. 6. 2025 |
| Februar 1978 | 29. 2. 2008 | 29. 2. 2028 |
| März 1987 | 31. 3. 2017 | **31. 3. 2027** (steht bevor) |
| Mai 1988 | 31. 5. 2018 | 31. 5. 2028 |
| 1995, 2009, 2016, Juli/August 2018 | wie rechts | stimmt |

Normtext (§ 19 alt mit § 77d Abs 1): „Die Schutzdauer endet zehn Jahre nach dem Ende des Monates, in dem die Marke registriert worden ist. Sie kann … immer wieder um zehn Jahre verlängert werden.“ Der Modulkopf beschreibt es richtig („der erste Zehnjahrestag … der nicht vor dem 1. September 2018 liegt“), der Code rechnet anders. Auch `naechstesNeuesEnde` und die Ermäßigung bauen dann auf einem falschen Datum auf.
**Vorschlag:** kleinstes k mit Monatsende(Registrierung + 10k Jahre) ≥ 1. 9. 2018; Beispiele 1975, 1987, 1988 ergänzen. Außerdem Registrierungen ab 1. 9. 2018 abfangen (§ 77d gilt für sie nicht).

### K1-2 „Zehn Jahre ab dem Anmeldetag“ gilt für Altmarken noch nicht
`Fragen/Marke.lean`, `frage_marke_nach_ablauf_erneuern`; `site/beitraege/fristen/MarkSchG.md` (Spalte Beginn); `schutzendeDatum` ohne Grenze.
Antwort: „Die Schutzdauer läuft zehn Jahre ab dem Anmeldetag, nicht ab der Eintragung.“ Für vor dem 1. 9. 2018 registrierte Marken endet die laufende Periode aber bis zur nächsten Fälligkeit (längstens August 2028) am Ende des Registrierungsmonats (§ 77d Abs 1).
Beispiel: angemeldet 10. 2. 2017, registriert 20. 7. 2017. Richtig: Ende 31. 7. 2027, Nachfrist bis Ende Jänner 2028. Nach Antwort und Fristenzeile: Ende 10. 2. 2027, Nachfrist bis 10. 8. 2027; wer danach fragt, hält die Marke für verloren.
**Vorschlag:** In Frage und Fristenzeile den Altfall nennen („Vor September 2018 eingetragene Marken laufen bis zur nächsten Erneuerung noch bis zum Ende des Monats der Eintragung.“). `schutzendeDatum`/`zahlung` mit Registrierungstag als Weiche oder klar als Recht für Registrierungen ab 1. 9. 2018 bzw. für die Zeit nach der Umstellung benennen.

## K2: unehrliche Ergebnisse

1. **Ähnliche Wappen fehlen in Z 1.** `Eintragung.lean`, `Hoheit.ausschlussW`/`sonstigerAusschlussW`: § 7 Satz 1 „§ 4 Abs. 1 Z 1 und die §§ 5 und 6 gelten auch für Darstellungen, die der amtlichen Ausführungsform … ähnlich sind.“ Z 1 hat keine Eingabe dafür (der Schlüssel `p7/t1/satz1` steht nur bei `paragraf5Sperrt`). Ein bloß ähnliches Staatswappen ergibt mit ehrlichem „nein“ bei wappenOderFahne den Wert .nein, also „eintragbar“. Vorschlag: Eingabe oder Feldbeschreibung „oder ähnlich (§ 7)“ samt Beispiel. Zudem fließt § 5 nicht in `registrierung` ein: eine Marke mit Wappen als Bestandteil ohne Nachweis ist dort „eintragbar“; mindestens im Docstring und Satz sagen.
2. **`erstereHatVorrang`** (`Anmeldung.lean`): § 27 Abs 2 verlangt „gleiche oder ähnliche Waren, die mit gleichen oder ähnlichen Marken gekennzeichnet sind, gleichzeitig in den Ausstellungsraum eingebracht“. Keines davon ist Eingabe; ja/nein folgt allein aus zwei Daten.
3. **`teilungEintragbar`**: `true` („kann eingetragen und wirksam werden“) aus bloß notwendigen Bedingungen (Widerspruchsfrist, Streit); Gebühr (Abs 2) und Überschneidungsfreiheit (Abs 1) fehlen. Außerdem ist vor Fristablauf schon die *Erklärung* „nicht zulässig“ (Abs 5 Satz 1), nicht nur die Eintragung. Vorschlag: nur Hindernisse verneinen (sonst offen) oder die Voraussetzungen aufnehmen.
4. **`umschreibung .offen true = .mitEinschraenkung`**: Ist offen, ob die Täuschungsgefahr offensichtlich ist, verlangt § 11 Abs 2 keine Einschränkung; die Zustimmung des Erwerbers ändert das nicht. Richtig: offen.
5. **Prioritätstage** (`prioritaetstag`, `ausstellungsPrioritaetstag`): (a) eine „frühere“ Anmeldung nach der inländischen oder eine Einbringung nach der Anmeldung ergibt einen Prioritätstag *nach* dem Anmeldetag; unmögliche Eingaben abfangen. (b) § 24 Abs 2 verlangt „für eine dieselbe Marke betreffende spätere Anmeldung“; das ist keine Eingabe, `some frueher` folgt ohne diese Voraussetzung.
6. **`beitrittZurKlageDesInhabers`** mit lizenznehmer = false ergibt „nein“. § 14 Abs 4 schweigt zu anderen (allgemeine Nebenintervention, § 17 ZPO): offen.

## K3: fehlende Prüfung oder Lücke

1. **Zuschlag auf die ermäßigte Gebühr fehlt.** § 24 Abs 2 PAG: „außer der Erneuerungsgebühr ein Zuschlag von 20 vH dieser Gebühr“; bei Altmarken ist „diese Gebühr“ die nach § 77d Abs 2 ermäßigte. `faelligerBetragCent` rechnet immer 700 bzw. 1 300 Euro; `uebergangsgebuehrCent` kennt keinen Zuschlag. Auch die Antwort „840 statt 700 Euro“ und der Beträge-Eintrag gelten dann nicht. Vorschlag: Betrag aus Grundgebühr samt Ermäßigung und Zuschlag, ein Beispiel (90 %: 70 bzw. 84 Euro).
2. **Lizenzvertrag beim Klagerecht.** RL 2015/2436 Art 25 Abs 3 (gelesen): „Unbeschadet der Bestimmungen des Lizenzvertrags kann der Lizenznehmer …“. § 14 Abs 3 MSchG nennt den Vorbehalt nicht; ob richtlinienkonform der Vertrag auch den Weg des ausschließlichen Lizenznehmers ausschließen kann, ist offen (nicht entschieden gefunden, nicht gesucht). Gehört als Spannung in den Kopf; Frage: „wenn der Vertrag nichts anderes vorsieht, ist zu prüfen“.
3. **Fragen für kleine Betriebe:** Es fehlt der Verkauf der Marke (§ 11, § 28: Umschreibung, was bis dahin nicht geht, 85 Euro) und der Hinweis, dass die Eintragung nicht vor älteren Rechten schützt (vor der Anmeldung nach ähnlichen Marken suchen, § 22). Widerspruch erst Paket 2.
4. **Beträge-Seite:** Zeile „Umschreibung oder Lizenz im Markenregister eintragen: 85 Euro je Marke“ (§ 28 Abs 1 Z 4 PAG) fehlt, obwohl gerechnet.

## K4: Text

1. `Schutz.lean`, Feld `verkehrsdurchgesetzt` (neu mit `@key p4/abs2`): „vor der Anmeldung“ und „innerhalb der beteiligten Verkehrskreise“ fehlen; RS0066690 (Voraussetzungen im ganzen Bundesgebiet, wenn die Leistung nicht örtlich beschränkt ist) wäre zu nennen.
2. `wirktGegenSpaeteren`: Docstring fragt nach „Eintragung beantragt“, dann „eingetragen wurde“; § 45 Abs 2 PatG: „erst nach dem Zeitpunkt des Einlangens … Eintragungen … erwirkt haben“. Gewählte Lesart benennen.
3. Frage 1 beginnt mit „Offen.“ statt „Das ist offen.“ und nennt nur Waren, nicht Dienstleistungen.
4. Frage 2: der Satz beweist nur `markenrechtBesteht false = false`, die Eingabe selbst.
5. `anmeldungEntspricht` verlangt eine „erforderliche“ Beschreibung auch bei reinen Wortmarken; § 16 Abs 2 Satz 2 nennt sie nur im Fall der Wiedergabepflicht.
6. `istBenutzung` (Bestand, neu mit Schlüsseln): § 10a in dieser Fassung erst seit 14. 1. 2019 (§ 81c Abs 1), ohne Datumsgrenze; im Kopf vermerken.

## Wortvergleich (Funktionen mit `@key`)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `schutzendeDatum` | § 19 Abs 1 | stimmt ab neuem Recht; Grenze fehlt (K1-2) |
| `informationSpaetestens` | § 19a Abs 1 | stimmt |
| `zahlung`, `erneuerungsgebuehrCent` | § 24 PAG | stimmt; Zuschlag auf Ermäßigung fehlt (K3-1) |
| `ermaessigungProzent` | § 77d Abs 2 | alle neun Stufen und „weniger als“ stimmen |
| `anmeldegebuehrCent`, `rueckzahlungCent`, `klassengebuehrFolge`, `teilungsgebuehrCent` | § 22 PAG | Beträge stimmen |
| `registerGebuehr…` | § 28 PAG | Beträge und Abs 2 stimmen |
| `Hoheit`, `Form`, `Sorte`, `sonstigerAusschlussW` | § 4 Abs 1 | stimmt außer § 7 (K2-1) |
| `eintragungsfaehigW`, `nichtHeilbarW`, `heilbarW`, `registrierung` | §§ 1, 4 | stimmt: Heilung nur Z 3 bis 5 (K4-1) |
| `paragraf5Sperrt`, `benutzungUntersagt`, `strafrahmenEingehalten`, `inverkehrsetzenNachParagraf9` | §§ 5 bis 7, 9 | stimmt |
| `bekanntAmMassgeblichenTag`, `transitVerbot`, `kennzeichnungsmittelVerbot` | § 10 Abs 2 bis 2b | stimmt, Beweislast beim Anmelder oder Besitzer |
| `schranke` | § 10 Abs 3 | stimmt (anständige Gepflogenheiten überall; eigener Name nur natürliche Person) |
| `fremdeBezeichnungNachParagraf12`, `hinweispflicht` | §§ 12, 13 | stimmt |
| `auswahlAusVerzeichnis`, `gehtMitUnternehmenUeber`, `vorUmschreibung` | § 11 | stimmt |
| `umschreibung` | § 11 Abs 2 | K2-4 |
| `markenrechtGegenLizenznehmer`, `lizenznehmerDarfKlagen` | § 14 Abs 2, 3, 5 | Wortlaut stimmt, Liste vollständig (K3-2) |
| `beitrittZurKlageDesInhabers` | § 14 Abs 4 | K2-6 |
| `eintragungEingeleitet`, `unterlagenGenuegen`, `streitanmerkung`, `rangordnung` | §§ 28, 28a | stimmt |
| `anmeldungEntspricht`, `anmeldetagImRegister`, `pruefstand`, `feststellungsbeschlussNoetig` | §§ 16, 17, 20, 23 | stimmt (K4-5) |
| `rechercheUmfasst`, `registernummerGenuegt` | § 22 | stimmt; die Recherche ist nirgends Hindernis |
| `teilungUeberschneidungsfrei`, `teilungEingebracht` | § 23a | stimmt |
| `teilungEintragbar` | § 23a Abs 4, 5 | K2-3 |
| `prioritaetstag`, `berichtigungMoeglich`, `zuerkennungGeboten`, `ausstellungsPrioritaetstag` | §§ 24 bis 27 | Fristen 6, 2, 3 Monate stimmen; K2-5 |
| `erstereHatVorrang` | § 27 Abs 2 | K2-2 |

`markenrechtBesteht` und `loeschbarWegenBoesglaeubigkeit` geben nur die Eingabe zurück (Bestand, neu mit `@key`); vertretbar wäre auch `@nicht-modelliert`. Gründe der `@nicht-modelliert`: stichprobenweise tragfähig (Registerinhalt, Verordnungsermächtigungen, Formvorschriften).

## Bestätigt

* Fassung zum 1. 1. 2027: §§ 1 bis 28a und 77d MSchG mit denselben Dokumentnummern wie im Modul; PAG §§ 22, 24, 28 ebenfalls.
* Frist §§ 19, 77d in Kraft seit 1. 9. 2018; § 14 Abs 3 bis 5, § 28 Abs 1, § 28a seit 14. 1. 2019.
* `stellen.py --streng`: 0 Fehler, 0 Warnungen; `hinweise.py`: 0/0; `kernlogik.py`: keine harten Verstöße; `zitate.py --offline`: nur zwei schon vorhandene Stellen in `Verletzung.lean`.
* RS0066651 im Wortlaut richtig zitiert; der Vorbehalt zu Lizenznehmern (seit 2019 Zustimmung) ist richtig. Kein gesichteter Rechtssatz widerspricht einer neuen Funktion.
* `stand/`: nur Ergänzungen.

## Nicht geprüft

* Bau, Mutation, `alle.sh` (laut Auftrag nicht wiederholt).
* Entscheidungsvolltexte nicht neu gelesen (4Ob3/95, 4Ob199/24d nur Stichstellen); keine eigene Suche bei OLG Wien, OPM, VwGH, nur die vorhandene Rechtssatzsammlung in Auszügen.
* Verordnungen: nur die Titelsuche wiederholt (kein Treffer zu Anmeldung oder Gebühren); Verordnungen im Patentblatt, nach § 9 MSchG und Gebührengesetz (Schriftengebühren 44 Euro) nicht geprüft.
* EU-Recht: nur Art 14 und 25 RL 2015/2436 gelesen; Transit und Fristen nicht gegen die Richtlinie.
* §§ 43, 45 PatG und Art 4 PVÜ nur nach den Zitaten im Modul.
