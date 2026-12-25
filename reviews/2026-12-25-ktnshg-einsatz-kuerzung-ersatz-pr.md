# Review vor dem PR: K-SHG 2021, Einsatz, Arbeitskraft, Kürzung, Zuschläge, Verfahren, Ersatz (25. 12. 2026)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden der Gesetzestext (samt den früheren
Fassungen), die Fragen ohne Antworten und die Funktionsköpfe gelesen und die Fragen selbst beantwortet, danach das Modell
und erst dann das frühere Review. Keine Rechtsauskunft. Siehe README.

Klassen: 1 = das Modell gibt ein falsches Rechtsergebnis; 2 = überzogene Behauptung oder nicht gekennzeichnete Lesart;
3 = kleinere sachliche Lücke; 4 = Prosa.

## Befunde

### 1. Klasse 1: § 6 von 2025 wird auf Tage ab 2021 angewandt

`KtnSHG.Verfahren.anspruchAm` (ruft `KtnSHG.Anspruch.anspruch`).
§ 6 Abs 5 hatte bis 31. 12. 2024 nur die Z 1 bis 5 (`LKT40015145`, Stichtag 1. 6. 2021; `LKT40018058`, Stichtag
1. 6. 2024). Die Ausschlüsse der Z 6 und Z 7 gab es nicht. `anspruchAm ⟨2021, 3, 1⟩ { musterStaatsbuerger with
stationaer := true } false` ergibt `some nein`; dasselbe gilt für `anderweitigVersorgt`. Der Docstring sagt zudem,
die „Ausschlüsse der Z 3, 4, 6, 7“ blieben auch in der Übergangszeit.
**Vorschlag:** In `anspruchAm` für Stichtage vor dem 1. 1. 2025 `stationaer` und `anderweitigVersorgt` nicht anwenden
(etwa `anspruch` und `ausgeschlossen` auf `{ p with stationaer := false, anderweitigVersorgt := false }`), mit Grenzsatz
31. 12. 2024 und 1. 1. 2025, Docstring und „Geltungsbeginn“ anpassen; oder vor 2025 bei diesen Merkmalen `none` geben.
Die alten Dokumentnummern in `stand/` als `historisch` führen.

### 2. Klasse 1: Partnereinkommen der Stammfassung ohne die Voraussetzung der fehlenden Selbsterhaltungsfähigkeit

`KtnSHG.Einsatz.partnerAnteilStamm`.
§ 8 Abs 3 Z 2 (`LKT40015147`) erfasst das Einkommen der unterhaltspflichtigen Ehegatten oder eingetragenen Partner, der
Lebensgefährten „oder unterhaltspflichtigen Elternteilen von nicht im Sinne des § 24 Abs. 2 Z 4 lit. b
selbsterhaltungsfähigen Hilfe Suchenden“. Die Funktion hat dafür keine Eingabe, und der Docstring nennt die
Einschränkung nicht. Beispiel: 30-jährige Person, selbsterhaltungsfähig, wohnt beim Vater: Das Modell rechnet den
Überhang des Vaters an, nach dem Wortlaut zählt er nicht.
**Vorschlag:** Eingaben zum Verhältnis (Partner oder Elternteil) und, beim Elternteil, `selbsterhaltungsfaehig : Wertung`
(offen durchreichen); Einschränkung in den Docstring.

### 3. Klasse 2: Antwort zur ersten Kürzung schließt die Ausnahme aus

`Fragen.SozialhilfeKaernten.frage_erste_kuerzung`.
„erst danach sind höchstens 50 v. H. möglich“. § 11 Abs 3 lässt in Ausnahmefällen eine weitergehende Kürzung zu, und
`rahmen ⟨2026, 1, 1⟩ false ja` ergibt selbst `ueberFuenfzig`.
**Vorschlag:** „danach in der Regel höchstens 50 v. H., in Ausnahmefällen auch mehr“.

### 4. Klasse 2: Rückwirkung in die Zeit vor der Novelle 2023

`KtnSHG.Verfahren.abWannZulaessig`.
`abWannZulaessig ⟨2023, 5, 2⟩ ⟨2021, 1, 1⟩ ⟨2022, 12, 1⟩ ja` ergibt `some ja`, obwohl es die Befugnis zur Rückwirkung
erst seit 1. 5. 2023 gibt. Art. IV LGBl. Nr. 29/2023 sagt dazu nichts. Die Wahl ist nicht gekennzeichnet.
**Vorschlag:** Bei Anknüpfung ab und `beginn` vor dem 1. 5. 2023 `offen`, mit Grenzsatz.

### 5. Klasse 3: Freibetrag-Antwort ohne die entscheidende Annahme (Zusage des früheren Reviews nicht erfüllt)

`Fragen.SozialhilfeKaernten.frage_freibetrag`.
Die Erledigung zu Befund 12 des früheren Reviews nennt die 24-Monate-Bedingung als ergänzt; in Frage und Antwort steht
sie nicht. Wer vor einem Jahr schon einen Freibetrag hatte, bekommt keinen.
**Vorschlag:** „Ja, wenn in den letzten 24 Monaten kein Freibetrag gewährt wurde: …“.

### 6. Klasse 3: Verjährung nach Schenkung vor 2021

`KtnSHG.Ersatz.rechtzeitigSchenkung`.
Die Fassung wird nach dem Schenkungstag gewählt. § 24 Abs 7 erfasst aber Schenkungen bis drei Jahre vor Beginn:
`beschenktePflichtig ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ ⟨2020, 6, 1⟩ true nein = some ja`, während
`rechtzeitigSchenkung ⟨2020, 6, 1⟩ ⟨2022, 1, 1⟩ = none`.
**Vorschlag:** Den Tag der Leistung (oder Beginn des Bezugs) als Parameter für die Fassung nehmen; die Frist läuft ab der
Schenkung.

### 7. Klasse 3: Ersatz durch Beschenkte ohne die Voraussetzungen des § 23

`KtnSHG.Ersatz.beschenktePflichtig`.
§ 24 Abs 7 verpflichtet zum Ersatz der Kosten „nach § 23“: Dauerleistung oder drei aufeinanderfolgende Leistungen, Kosten
der letzten 36 Monate. Die Funktion gibt `ja` ohne diese Prüfung, und weder Docstring noch „Nicht modelliert“ sagt es.
**Vorschlag:** `ersatzfaehigerBezug` als Eingabe verlangen oder im Docstring nennen.

### 8. Klasse 3: Erbenhaftung ohne Stichtag, Stammfassung anders

`KtnSHG.Ersatz.haftungErben`.
§ 23 Abs 2 der Stammfassung (`LKT40015162`) begrenzt auch auf den Wert des **nicht sichergestellten** Vermögens. Die
Funktion nimmt keinen Tag und gibt für alte Fälle die heutige Regel. Der Modulkopf sagt „§ 23 nur seit 1. Mai 2023“,
`ersatzBezieher` setzt das durch, `haftungErben` nicht.
**Vorschlag:** Stichtag wie bei `ersatzBezieher`, vorher `none`.

### 9. Klasse 3: Versuch nach § 41 Abs 2 fehlt

`KtnSHG.Verfahren.Tat`, `uebertretung`.
Der Docstring sagt „§ 41 Abs 1 und 2: die Taten“, der Versuch (Abs 2) lässt sich aber nicht ausdrücken und steht nicht
unter „Nicht modelliert“.
**Vorschlag:** Eingabe `versucht` oder Eintrag unter „Nicht modelliert“ und Docstring auf Abs 1 beschränken.

### 10. Klasse 3: Weitere nicht genannte Voraussetzungen

* `KtnSHG.Verfahren.ueberbrueckung`: § 16a Abs 1 verlangt, dass die Umstände „vor Abschluss der Ermittlungen“ bekannt
  werden. **Vorschlag:** Eingabe oder Nennung im Docstring.
* `KtnSHG.Einsatz.Drittanspruch.fallDes24Abs2 : Bool`: § 24 Abs 2 Z 1 und 2 sind Wertungen (`keinErsatz` gibt selbst
  `Wertung`). **Vorschlag:** `Wertung`, offen durchreichen.

### 11. Klasse 4: Prosa

* Antworten mit „im Modell“, „Lesart“, „Modelllesart“: `frage_drei_erwachsene_je_person`,
  `frage_alleinerziehend_acht_kinder`, `frage_rundung_voller_euro`, `frage_sparbuch` (neu). In Alltagssprache fassen;
  auch „der geltenden Zählung“ in `frage_erbschaft_verjaehrung`.
* `frage_alleinerziehend_acht_kinder`: „Die Deckelung … kann das Ergebnis ändern“ trifft nicht zu. § 13 zählt nur die
  Geldleistungen Volljähriger: 142 v. H. bzw. 140 v. H., beides unter 175 v. H.
* `frage_eltern_25`: „die ich mit 25 Jahren ab Vollendung des 25. Lebensjahres bezogen habe“ ist doppelt; „die ich nach
  meinem 25. Geburtstag bezogen habe“.
* `KtnSHG.Kuerzung.dauerZulaessig`: prüft nur die Mindestdauer des Abs 3 Satz 2, der Name sagt „zulässig“; im Docstring
  so nennen.
* `KtnSHG.Zuschlaege.minderjaehrigeZaehlt`: Der Docstring verlangt die Haushaltsgemeinschaft, eine Eingabe dafür fehlt.
* Zu § 25 Abs 1 („Z 2 und 3“, eine Z 3 gibt es nicht): Kandidat für die Seite „Fehler“ (AGENTS.md 8a; braucht ein Issue,
  also den Auftraggeber).

## Geprüft und in Ordnung

* Grenztage: 30. 4./1. 5. 2023, 31. 12. 2024/1. 1. 2025, Minderung ab 21. 8. 2023, Beschwerde 14. 2. bis 30. 3. 2026,
  § 25 bis 31. 12. 2026 bei Leistung 2023, § 26 Abs 2, § 24 Abs 6 und 7.
* § 8 Abs 4 bis 6 je Fassung, § 10 Abs 5, § 11 Abs 2, 4 und 5, § 12 Abs 2 Z 5 bis 7 und Abs 5, § 13 (beide Lesarten),
  § 21 Abs 3 bis 5, § 24 Abs 2 (samt Art. IV Abs 6 LGBl. Nr. 29/2023), § 31 Abs 2 und 5, § 44 Abs 7 im Übrigen.
* Die Befunde in `site/befunde.md` zum K-SHG decken sich mit den Sätzen.
* Die Behebungen der Befunde 1 bis 11 des früheren Reviews halten; bei Befund 11 bleibt der Satz zur Deckelung (oben 11),
  bei Befund 12 fehlt die 24-Monate-Bedingung (oben 5).
* Als „ohne Wirkung“ eingestuft und nachgelesen: §§ 7, 22, 32. Bei § 7 Abs 1 Satz 2 ist die Lücke nun genannt; § 28
  Abs 3 (keine Nachzahlung) hat eine Rechtsfolge und gehört in „Nicht modelliert“ von `KtnSHG.Verfahren`.
* Rechtsprechung wiederholt: `judikatur "K-SHG 2021"` beim `Lvwg`, 0 Treffer; `"Kärntner Mindestsicherungsgesetz"` beim
  `Vwgh` (Rechtssätze) und beim `Lvwg` (Entscheidungstexte), je 0 Treffer.

## Erledigung

Jeder Befund wurde gegen den Gesetzestext geprüft (frühere Fassungen des § 6 im RIS nachgelesen).

| Nr. | Was geschah |
|---|---|
| 1 | `anspruchAm` wendet § 6 in der Fassung des Stichtags an (`personFuer`): Abs 5 Z 6 und 7 erst seit 1. Jänner 2025. Zusätzlich beim Nachlesen gefunden: die Stammfassung hatte keinen Abs 7, die Härteausnahme zählt erst seit 1. Mai 2023. Satz `paragraph6_fassungen`; alte Nummern als `historisch`. |
| 2 | `partnerAnteilStamm` nimmt `Angehoerig` (Partner oder Elternteil mit Selbsterhaltungsfähigkeit) und gibt bei offener Wertung `some none`. |
| 3 | Antwort nennt die Ausnahme des § 11 Abs 3. |
| 4 | `abWannZulaessig`: Zeiträume vor dem 1. Mai 2023 bei Anknüpfung danach sind `offen`, mit Grenzbeispielen. |
| 5 | Antwort nennt die 24-Monate-Bedingung. |
| 6 | `rechtzeitigSchenkung` bestimmt die Fassung nach dem Tag der Leistung. |
| 7 | `beschenktePflichtig` verlangt den ersatzfähigen Bezug; die Höhe ist im Docstring als nicht gerechnet genannt. |
| 8 | `haftungErben` hat einen Stichtag; vor dem 1. Mai 2023 `none`. |
| 9 | Docstring auf § 41 Abs 1 beschränkt, Versuch unter „Nicht modelliert“. |
| 10 | `ueberbrueckung` verlangt das Bekanntwerden vor Abschluss der Ermittlungen; `fallDes24Abs2` ist eine `Wertung`. |
| 11 | Antworten in Alltagssprache, Satz zur Deckelung berichtigt, Docstrings zu `dauerZulaessig` und `minderjaehrigeZaehlt`, § 28 Abs 3 unter „Nicht modelliert“. Die Seite „Fehler“ zu § 25 Abs 1 braucht ein Issue und bleibt dem Auftraggeber. |
