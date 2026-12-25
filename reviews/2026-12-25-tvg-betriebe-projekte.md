# Semantisches Review vom 25. Dezember 2026: TVG 2012 Tierversuch, Betriebe, Projekt, Übergang (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/TVG/Tierversuch.lean`, `Betriebe.lean`, `Projekt.lean`, `Uebergang.lean`, `AustrianLawLean/Fragen/Tierversuche.lean`,
die Änderungen an `AustrianLawLean/TVG/Genehmigung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (TVG 2012, Fassung 25. 12. 2026), Signaturen und Fragen gelesen, Antworten und Grenztage notiert, dann verglichen.
* Die Gegenbeispiele zu 2.1, 2.2, 2.3, 2.5, 2.6, zur Projektleitung, zum Widerruf und zu § 9 Abs 2 mit `#eval` nachgerechnet.
* Rechtsprechung: `ris.py judikatur "TierversuchsG 2012" --gericht Vwgh --text` wiederholt (5 Rechtssätze).
* Nicht geprüft: frühere Fassungen im RIS, Gate und Zitate-Werkzeug.

**Funde: Klasse 1: 0, Klasse 2: 7, Klasse 3: 4, Klasse 4: 9.**

## Klasse 2: Widerspruch zum Gesetzestext oder zur Quelle

### 2.1 `Projekt.durchfuehrungGedeckt`: abgelaufene Genehmigung deckt, Übergangsfall nicht

Geprüft wird nur, ob irgendeine Genehmigung vor dem Versuchstag erteilt wurde. `durchfuehrungGedeckt (some ⟨2015,1,1⟩) ⟨2026,1,1⟩ = true`,
obwohl § 26 Abs 7 höchstens fünf Jahre zulässt; ein Widerruf nach § 28 Abs 2 kommt auch nicht vor. Umgekehrt gibt
`durchfuehrungGedeckt none ⟨2014,1,1⟩ = false`, obwohl § 42 Abs 3, 4 und 6 die Fortführung erlauben. Vorschlag: Ende der Geltung und
Widerruf als Eingaben; Übergangsfälle ausdrücklich ausnehmen (Name oder Ergebnistyp).

### 2.2 `Tierversuch.z8`: Ausnahme trotz Primaten

`mitPrimaten` ist von `menschenaffe`, `weissohrseidenaffe` und `andererPrimat` unabhängig. `verbotsgrundNach4` mit
`weissohrseidenaffe, nachkommeGefangenschaft := true`, `schwerNichtLinderbar, wissenschaftlichErforderlich := .ja` (Vorgabe
`mitPrimaten := false`) ergibt `.nein`. § 4 Z 8 lit b schließt die Ausnahme für jeden nichtmenschlichen Primaten nach § 13 aus, also auch hier.
Vorschlag: in `z8` `mitPrimaten || andererPrimat || weissohrseidenaffe || menschenaffe`.

### 2.3 `Betriebe.taetigkeitZulaessig .gestaltung`: zulässig ohne § 27

`taetigkeitZulaessig .gestaltung true false false false = true`. Wer Versuche und Projekte gestaltet, ist nach § 27 Abs 1 Projektleitung und
braucht deren Qualifikation und nach Abs 2 eine Genehmigung. Der Docstring verweist auf `Projekt.lean`, das Ergebnis heißt trotzdem
„zulässig“. Vorschlag: Eingabe für die Genehmigung nach § 27 Abs 2.

### 2.4 § 26 Abs 3 fehlt bei `antragVollstaendig`, `antrag_braucht_alle` und `frage_antrag_ohne_zusammenfassung`

Im vereinfachten Fall ist „der Umfang von Anträgen“ auf das in der Verordnung vorgesehene Ausmaß reduziert. Modell, Befund („Fehlt eine der
Angaben Z 1 bis 7 …“) und Antwort („Nein“) verlangen Z 1 bis 7 immer. Gegenbeispiel: nur „geringe“ Versuche ohne Primaten, regulatorisch
vorgeschrieben; ob die Zusammenfassung dann nötig ist, sagt das Gesetz nicht selbst (Verordnung). Vorschlag: `vereinfachtAbs3` als Eingabe,
bei `.ja`/`.offen` für fehlende Angaben `offen`; Frage und Befund einschränken. „Nicht modelliert“ in `Projekt.lean` nennt Abs 3 nicht.

### 2.5 `Betriebe.kennzeichnungsStand`: `.verletzt` trotz § 24 Abs 2 und 3

Ein nicht gekennzeichnetes Tier, das nach dem Absetzen aufgenommen wird, ist „so bald als möglich“ zu kennzeichnen (Abs 3); bei Verbringung
vor dem Absetzen genügen unter den Voraussetzungen des Abs 2 Aufzeichnungen, „bis die Tiere gekennzeichnet sind“.
`kennzeichnungsStand ⟨2026,5,4⟩ ⟨2026,5,10⟩ none = .verletzt` gilt auch für den Empfänger. Abs 2 bis 4 stehen auch nicht unter „Nicht
modelliert“. Vorschlag: Eingabe zum Verbringen oder Aufnehmen, sonst die Annahme „im eigenen Betrieb abgesetzt“ in Docstring und Kopf.

### 2.6 `Uebergang.fortfuehrungBisEntscheidung`: „korrekt und vollständig“ fehlt

§ 42 Abs 1 und 6 verlangen den korrekt und vollständig ausgefüllten Antrag bis 30. Juni 2013. `fortfuehrungBisEntscheidung ⟨2013,6,1⟩ false
= .ja` ohne diese Angabe. Auch die übrigen Voraussetzungen (alte Genehmigung nach §§ 6, 15a Abs 2 bzw. früher genehmigungsfrei) sind weder
Eingabe noch im Docstring als Annahme genannt. Dasselbe gilt für den Namen `uebergangsantragRechtzeitig` nur insoweit, als er bloß den Tag
prüft (in Ordnung). `altesProjektFortfuehrbar` nennt seine Annahme im Docstring.

### 2.7 `Betriebe.lean`, Rechtsprechung: Aussage über die Rechtssätze ist falsch

„keiner der fünf Rechtssätze betrifft die §§ 16 bis 24 oder 32“. VwGH Ra 2020/10/0124 (L02) führt §§ 16 und 18 in den Normen und wendet sie
samt § 39 Abs 1 Z 10 und 11 auf Übergangsfälle an; `Uebergang.lean` und `Genehmigung.lean` sagen das selbst.

## Klasse 3: überzogene Behauptungen

* **3.1 `Projekt.antrag_braucht_alle`:** Docstring und Befund sagen „eine der Angaben Z 1 bis 7“; die Hypothese deckt nur Zusammenfassung,
  Erklärung und Projektleitung. Die anderen vier sind nicht bewiesen.
* **3.2 `Tierversuch.erneuteVerwendungAbs2_ohne_erholung`:** Docstring (und Befund „setzt Z 2 bis 4 voraus“) nennt fehlende Erholung,
  fehlende Empfehlung und schweren neuen Versuch; bewiesen ist nur `wiederhergestellt = false`.
* **3.3 `Tierversuch.grundlagenforschung_gefaehrdete_primaten`:** „bei anderen Primaten kann sie es“ ist im Satz nicht enthalten.
* **3.4 `Projekt.lean`, Kopf:** § 31 Abs 1a steht unter „Modellierte Bestimmungen“, keine Deklaration bildet ihn ab, und „Nicht modelliert“
  nennt ihn nicht.

## Klasse 4: kleinere Unschärfen

* `projektleitungQualifiziert`: `ausbildungNachVerordnung` trennt das Gebiet nach Z 1 nicht von dem nach Z 2 lit b (sonstige
  Naturwissenschaft, BOKU). Ein Gebiet nur nach Z 2 lit b gäbe bei `operativ = true` fälschlich `.ja`.
* `widerrufBefugnis`: Ob eine Frist gesetzt und abgelaufen ist, fehlt; `widerrufBefugnis true false` gibt `darfWiderrufen` auch bei laufender
  Frist.
* `neuerAntragNoetig`, `betriebZulaessig`, `alteProjektleitergenehmigungGilt`, `begruendungNachAbs3` sind Identitäten (AGENTS.md: kein Modell).
* `erneuteVerwendungAbs2` kennt `andere` nicht: Kommen keine anderen Tiere in Betracht, beschränkt Abs 1 nichts, die Funktion gibt für einen
  schweren neuen Versuch trotzdem `.nein`. Annahme im Docstring nennen.
* `Verbotsfall.primatenFristAbgelaufen`: „und dort keine längere Frist empfohlen“ liest sich, als gelte Z 7 bei empfohlener längerer Frist nie;
  nach dem Text gilt dann die längere Frist.
* `Delikt.stelle`: Docstring „Ziffer und Absatz“, das Paar ist (Absatz, Ziffer). Im Befund von `Uebergang.lean` heißt Z 7 „die Ausnahme vom
  Primatenverbot“; gemeint ist der Verstoß gegen § 13.
* Rechtsprechung: `Tierversuch.lean` sagt, keiner der Sätze betreffe §§ 1, 2; Ro 2019/10/0019 (J03) führt beide in den Normen. `Projekt.lean`
  nennt Ra 2020/10/0124 (L02) nicht, nach dem für Übergangsfälle §§ 26 und 28 bis 31 durch das alte Recht ersetzt sind.
* „Nicht modelliert“ unvollständig: § 10 Abs 2 Satz 2 (Auswilderungsprogramm), § 20 Abs 2, § 21 Abs 2, § 23 Abs 3 Satz 2. § 25 Abs 2
  (Abweichung aus wissenschaftlichen Gründen) ist eine Regel des Gesetzes, nicht nur der Verordnung.
* `frage_strafe_ohne_genehmigung`: „höchstens 10 000“ gilt je Übertretung; mehrere Übertretungen (etwa Z 15 und Z 17) können nach § 22 VStG
  nebeneinander bestraft werden. Ein Halbsatz oder ein Eintrag unter „Nicht modelliert“ fehlt.

## Ohne Befund

Die Und/Oder-Struktur von § 1, § 4 Z 3, 9 und 11, § 7, § 11 Abs 2, §§ 12 bis 14, die Liste und Höchstbeträge des § 39, die Ziffern des
§ 42 Abs 5, § 40, die Schwellen des § 21 und die Grenztage (10./11. 7. 2013, 24./25. 7. 2020, 1. bis 3. 3. 2026, fünf Jahre,
30. 6. bis 2. 7. 2013, 31. 12. 2017 und 1. 1. 2018) stimmen mit der Blindlösung überein.

## Erledigung

| Befund | Erledigt durch |
|---|---|
| Klasse 2: Genehmigung deckt ohne Ablauf und Widerruf | `genehmigungDeckt` mit Ende, Widerruf, Fünfjahresgrenze; Übergangszeit bis 2017 `offen` |
| Klasse 2: Weißohrseidenäffchen bei § 4 Z 8 | `z8` zählt sie und andere Primaten immer als Primaten |
| Klasse 2: Gestaltung ohne Genehmigung der Projektleitung | `taetigkeitZulaessig` verlangt sie (§ 27 Abs 2) |
| Klasse 2: § 26 Abs 3 ignoriert | `antragVollstaendig` mit Parameter `vereinfacht`; Befundsatz und Frage auf den Normalfall beschränkt |
| Klasse 2: § 24 Abs 2 und 3 | `Uebergabe` mit eigenen Ausgängen |
| Klasse 2: vollständiger und korrekter Antrag (§ 42 Abs 1, 6) | eigene Eingabe in `fortfuehrungBisEntscheidung` |
| Klasse 2: Rechtsprechung in `TVG/Betriebe.lean` | Ra 2020/10/0124 zu §§ 16, 18 genannt |
| Klasse 3: Sätze schwächer als die Docstrings | `antrag_braucht_alle` über alle sieben Angaben, `erneuteVerwendungAbs2_ohne_z2_bis_z4`, `grundlagenforschung_gefaehrdete_primaten` um die zweite Hälfte; § 31 Abs 1a nicht mehr als modelliert geführt |
| Klasse 4: § 27 Gebiete der Verordnung | zwei Konstruktoren, nach Z 2 lit b nicht operativ |
| Klasse 4: `widerrufBefugnis` ohne Frist | Frist gesetzt und abgelaufen als Eingabe |
| Klasse 4: Identitätsfunktionen | entfernt, Frage zu § 28 auf den Widerruf umgestellt |
| Klasse 4: Docstrings, Rechtsprechungsabschnitte, „Nicht modelliert“ | berichtigt und ergänzt; § 9 Abs 2 nennt die Voraussetzung, dass Abs 1 greift |
| Klasse 4: Strafen-Frage | Hinweis, dass mehrere Verstöße nicht geprüft sind |
