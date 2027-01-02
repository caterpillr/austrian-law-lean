# Semantische Gegenprüfung: Pflegekindergeld, Jugendhilferat und Übertragung (Vorarlberg), Beiratsvergütung (Tirol), 2. Jänner 2027

Geprüft: `VbgPflegekindergeldV/Pflegekindergeld.lean`, `VbgKJHRGO/Sitzungen.lean`, `VbgKJHUebertragung/Zustaendigkeit.lean`, `TirKJHBeirat/Verguetung.lean`, `Fragen/KinderJugendhilfeGremien.lean` gegen die Verordnungstexte (`20000418`, `20000420`, `20000421`, `20000720`), Vlbg KJHG (`20000417`), § 10 TKJHG und § 29 KJHG zu früheren Stichtagen. Nicht gebaut; vier `#eval` gegen den vorhandenen Build. Keine Rechtsauskunft.

## Unabhängig beantwortet (vor dem Öffnen der Module)

März-Geburtstag: ja, ganzer März. Kinderbetreuungsgeld: nein (442, im Jänner 2026 noch 435). Beginn am 16.: nein, 450 von 900 Euro. Nachzahlung im Folgemonat: ja. Unterstützung nach § 27 Abs 3 im Jahr 2027 und Tageseltern Ende 2026: Bezirkshauptmannschaft. 7 von 15: nicht beschlussfähig. Antrag 12 Tage vorher: muss nicht aufgenommen werden. Kraft Funktion bestellt: keine Entschädigung. Tiroler Anwältin (lit k): keine Vergütung. Drei Stunden: offen. Dabei als Prüfstellen notiert: § 29 Abs 7 gibt es im geltenden KJHG nicht, die „Abschnitte 4 bis 6“ ebenso wenig; Ersatzmitglieder in Tirol; höchstens 15 Mitglieder. Alle Antworten stimmen mit den Fragen überein.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (sachlicher Widerspruch)

**1. Die Ausnahme „§ 29 mit Ausnahme des Abs. 7“ läuft ins Leere, das Modell überträgt die ausgenommene Materie.** `uebertragen`, `zustaendigkeit`, Satz `ueb_adoption_ausnahme`. § 29 KJHG hat seit LGBl. Nr. 44/2025 nur Abs 1 bis 6 (`LVB40045235`); der frühere Abs 7 (grenzüberschreitende Adoption, `LVB40005946`) ist wortgleich Abs 6. Gegenbeispiel: `zustaendigkeit ⟨2027,1,2⟩ 29 6 = .bezirkshauptmannschaft`, während der Satz für den nicht vorhandenen Abs 7 „bleibt bei der Landesregierung“ beweist. Vorschlag: ab der neuen Fassung von § 29 für Abs 6 ein offener Ausgang (Wortlaut: übertragen; erkennbar gemeint: ausgenommen), Abs 7 „gibt es nicht“; Spannung bzw. Eintrag unter `site/fehler/` mit Issue. Dasselbe prüfen für § 1 Abs 2 „Abschnitten 4 bis 6“: das KJHG hat fünf Abschnitte, § 33 Abs 5 sagt „3 bis 5“.

**2. COVID-Regel macht jedes späte „nein“ zu „offen“, ohne Ende.** `mitFruehjahr2020`, `einberufungBinnenDrei`, `niederschriftFrist`. Docstring: „offen (bis zum verlängerten Ende)“; der Code kennt kein verlängertes Ende. Gegenbeispiel: `einberufungBinnenDrei ⟨2020,4,1⟩ ⟨2025,1,1⟩ = .offen`, `niederschriftFrist ⟨2020,3,10⟩ ⟨2026,1,1⟩ = .offen`. Vorschlag: spätestes Ende unter Hemmung oder Unterbrechung rechnen, danach `nein`.

**3. Unmögliche Mitgliederzahlen gehen durch; § 2 GO ist nicht „keine Rechenregel“.** `beschlussfaehigAm`, `einberufungspflicht`; PRUEFBLATT Zeile § 2. § 2 Abs 1 (und § 8 Abs 4 KJHG) ergibt höchstens 15 Mitglieder. Gegenbeispiel: `beschlussfaehigAm ⟨2027,1,2⟩ 40 20 true false = some true`. Vorschlag: `none` bei `15 < mitglieder`, Grenzsatz 15/16.

**4. Tirol: Ersatzmitglieder nur bei Vertretung.** `verguetung`. § 10 Abs 9 TKJHG: Der Anspruch gilt für Ersatzmitglieder nur, „wenn sie in Vertretung von Mitgliedern tätig werden“. Gegenbeispiel: Ersatzmitglied der lit e sitzt neben dem Mitglied, `verguetung .e false true 90 = .betrag 2800`. Vorschlag: Eingabe Mitglied / vertretendes / nicht vertretendes Ersatzmitglied.

## Klasse 3 (überzogen, fehlende Fälle)

**5. Erster Monat meist ohne Antwort.** `ersterMonat`. Bei 802, 902 und 1142 Euro geht der Anteil nur auf, wenn `31 − t` durch 3 teilbar ist: `ersterMonat 80200 15 = none`, obwohl der Anspruch (16/30) feststeht; `none` heißt hier zugleich „Tag 31“ und „kein Tag“. Vorschlag: Anteil als `Rat` ausgeben, nur die Rundung offen lassen.

**6. Antwortzeilen ohne Satz.** `gremien_frage_antrag_vorlauf`: „In der Sitzung selbst kann der Punkt noch mit zwei Dritteln aufgenommen werden“ beweist der Satz nicht, und die Bedingung „am Beginn der Sitzung beantragt“ (§ 5 Abs 2) fehlt. `jugendhilfe_frage_unterstuetzung`: „nur die Festlegung der Höhe … bleibt“ zeigt nur `ueb_pflegekindergeld_absatz2`, der Satz der Frage prüft allein Abs 3. Vorschlag: Konjunktionen ergänzen, Wortlaut nachziehen.

**7. Nicht genannt.** Ersatz der Barauslagen und Reisekosten (§ 10 Abs 8 Satz 1 TKJHG) und § 4 KJHG (Aufenthalt in Vorarlberg als Voraussetzung jeder Leistung, von `monatsbetrag` nicht gefragt) fehlen unter „Nicht modelliert“ bzw. als Annahme. Der Befund „auch wenn der Geburtstag am Monatsletzten liegt“ steht auf einem Zahlenbeispiel (`hoeherer_betrag_ganzer_monat`).

## Klasse 4 (Unschärfen)

**8.** `niederschriftGenehmigt`: Docstring „§ 6 Abs 4 Satz 2“, richtig Satz 1. `genugAnwesend` trägt `@key …/p2…/abs1`, bildet die Zusammensetzung aber nicht ab. Lesart „Fristen in Tagen“: „Samstag … nicht entschieden“, `vorlaufEnde` entscheidet den Samstag (keine Verschiebung). Tiroler Kopf: die Vergütung steht heute in § 10 Abs 8 (nicht Abs 6, „Abs 3 bis 6“ ist veraltet). Köpfe nennen interne Dateien (`state/topics/…`, Cache-Datei). `nachzahlungRechtzeitig` nimmt Monat 0 und 13 an.

## PRUEFBLATT und Judikatur

§ 1 GO (Aufgabe): zu Recht ohne Rechenregel. § 2 GO: nein, siehe Fund 3. § 2 Tirol: „am Ende eines jeden Jahres“ ist eine Fälligkeit wie die modellierte in § 2 der Pflegekindergeldverordnung; vertretbar, aber uneinheitlich. Wiederholt: Suchworte „Pflegekindergeld UND Vorarlberg“, LVwG 1 Treffer (LVwG-371-1/2021-R20), VwGH 0; stimmt mit dem Kopf überein. `ABGLEICH.md` zu § 29 übernimmt „Abs 7“ ohne Blick ins Gesetz (Fund 1).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `zustaendigkeit`: § 29 Abs 6 seit 5. 9. 2025 `verweisOffen`, Abs 7 `nichtGeregelt`, davor wie bisher; `ueb_adoption_ausnahme` neu. Im Kopf beschrieben. Der Verweis auf „Abschnitte 4 bis 6“ steht unter „Nicht modelliert“. Ein Eintrag unter `site/fehler/` braucht ein Issue und ist offen. |
| 2 | `mitFruehjahr2020` begrenzt auf eine ab 1. 5. 2020 neu laufende Frist; `kjhr_fruehjahr_2020`. |
| 3 | `hoechstMitglieder`, `none` über 15; `kjhr_hoechstens_fuenfzehn`; Prüfblatt berichtigt. |
| 4 | `verguetung` hat die Eingabe `mitgliedOderVertretung`; `tirol_ersatz_ohne_vertretung`. |
| 5 | `dreissigstel` gibt den gezählten Anteil auch ohne ganze Cent; `ersterMonat` rundet weiterhin nicht. |
| 6 | Beide Fragen beweisen jetzt, was die Antwort sagt; „am Beginn der Sitzung“ ergänzt. |
| 7 | Barauslagen und § 4 KJHG genannt; `stufe_tag_egal` allgemein bewiesen. |
| 8 | Satznummer, `@key`, Samstag, Ermächtigung in Tirol und interne Pfade berichtigt; `nachzahlungRechtzeitig` weist Monat 0 und 13 ab. § 2 Tirol bleibt ohne Rechenregel: „am Ende eines jeden Jahres“ nennt keinen Tag. |
