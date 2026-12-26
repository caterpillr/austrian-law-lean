# Review ArbVG Paket 1 (§§ 0 bis 42), Branch arbvg-1

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

26. Dezember 2026, nur gelesen, nichts gebaut. Pfade relativ zum Repo; Kurzformen ohne `AustrianLawLean/`.
Ergebnis: **K1 6, K2 9, K3 8, K4 6.** Nicht mergen, bevor die K1 behoben sind.

## K1: falsches Rechtsergebnis

### K1-1 Kündigungsfrist rückt auf den Werktag (§ 17 Abs 1 und § 32 Abs 1)
`ArbVG/Betriebsvereinbarung.lean:224` (veröffentlicht), verwendet in `ArbVG/KollektivvertragKundmachung14.lean:165`; Frage `Fragen/KollektivvertragUndBetrieb.lean` (`frage_kv_kuendigen`), `Fragen/Betriebsvereinbarung.lean:42-43`.
Norm: „unter Einhaltung einer Frist von mindestens drei Monaten zum Letzten eines Kalendermonats gekündigt werden“.
Zugang 30. 11. 2026: Dezember bis 28. Februar sind volle drei Monate (auch nach § 32 Abs 2 AVG endet die Frist am 28. 2.). Das Modell verschiebt auf 1. 3. und gibt den 31. 3. 2027 aus; ebenso bei Zugang 27. und 28. 11.
In der Frist ist nichts vorzunehmen, sie ist eine Mindestfrist. OGH 22. 4. 1975, 4 Ob 18/75 (RS0028167, RS0028862, RS0028133; zum AngG) lehnt es ab, eine Mindestkündigungsfrist über § 903 Satz 3 ABGB zu verändern, und rechnet den letzten Tag der Erklärung vom Termin zurück. Das ist eine **Analogie**: Zu § 33 Abs 2 AVG auf §§ 17, 32 ArbVG habe ich keine Entscheidung gefunden (mehrere Abfragen Rechtssätze und Entscheidungstexte, u. a. Norm ArbVG § 169 und § 17; 8 ObA 12/04d ist nicht einschlägig). Schrifttum nur, soweit 4 Ob 18/75 es nennt. Die dortige Verschiebung nach § 903 ginge außerdem in die Gegenrichtung (Erklärungstag), nicht zulasten der Kündigenden.
Vorschlag: keine Verschiebung (28. 2. 2027); wer das nicht entscheiden will, gibt in diesen Fällen `offen`. In beiden Modulen samt Sätzen und Fragen, mit Eintrag in CORRECTIONS.md für die Betriebsvereinbarung.

### K1-2 Außenseiterwirkung außerhalb des Geltungsbereichs (§ 12 Abs 1)
`ArbVG/Kollektivvertragsangehoerigkeit8.lean:200`; `frage_aussenseiter`; `site/befunde.md` (erster neuer Punkt).
`arbeitnehmerAngehoerig` ist auch dann `nein`, wenn die Person außerhalb des räumlichen, fachlichen oder persönlichen Geltungsbereichs steht. `aussenseiterWirkung ja nein = ja`: Eine Angestellte beim Arbeiter-Kollektivvertrag wird „erfasst“. § 11 Abs 1 bindet nur „innerhalb seines fachlichen, räumlichen und persönlichen Geltungsbereiches“.
Vorschlag: Parameter `Bereich` der Person (`und b.erfasst (und arbeitgeber (nicht mitglied))`), Grenztest; Frage und Befund um „wenn Sie in seinen Geltungsbereich fallen“ ergänzen.

### K1-3 Satzung verdrängt Lehrlingseinkommen nicht (§ 28 Abs 3)
`ArbVG/SatzungMindestlohntarif18.lean:362`.
Norm: „… Satzungen nur dann, wenn sie das Lehrlingseinkommen regeln. Ausgenommen von dieser Rechtswirkung sind Kollektivverträge im Sinne des § 18 Abs. 4.“
`.satzung true, true` ergibt `false`. Die Ausnahme nennt nur Kollektivverträge; § 24 Abs 3 Satz 2 nennt dagegen ausdrücklich auch „Satzungen auf Grund solcher Kollektivverträge“.
Vorschlag: `.satzung _ => regeltLehrlingseinkommen` (oder `offen` bei Abs-4-Grundlage als genannte Lesart).

### K1-4 Beschränkungsverbot fehlt (§ 37 Abs 1)
`ArbVG/Belegschaft37.lean:104`, Satz `arbvg_benachteiligung`, Befund im Kopf.
Norm: „… nicht beschränkt **und** aus diesem Grunde nicht benachteiligt werden.“ Das Modell kennt nur die Benachteiligung; „Ohne Nachteil oder ohne dieses Motiv kein Verstoß“ ist falsch (eine Beschränkung braucht beides nicht so). Der selbst zitierte RS0051049 nennt zwei Verbote.
Vorschlag: eigener Parameter `beschraenkung`, Verstoß = `oder beschraenkung (und nachteil motiv)`; Texte berichtigen.

### K1-5 Landesschulen mit Landes-Personalvertretung (§ 33 Abs 2 Z 4)
`ArbVG/Betriebsbegriff33.lean:97`.
`teil2Gilt (.unterrichtsanstalt false) = true` mit `pvgGilt` = Bundes-PVG. OGH RS0110827: Unterrichtsanstalten der Länder und Gemeinden „fallen nicht mehr in den Geltungsbereich des ArbVG, wenn das Land entsprechende Personalvertretungsvorschriften erlassen hat“; RS0051030 ebenso für Landes-PVG. Der Kopf sagt „§ 33 nicht abgefragt“; die Abfrage liefert 16 Treffer.
Vorschlag: zweiter Parameter (Landes-PVG anwendbar: `nein`), Rechtssätze zitieren; prüfen auch RS0125258 und RS0051009.

### K1-6 Frage zum Mischbetrieb verallgemeinert falsch
`Fragen/KollektivvertragUndBetrieb.lean` (`frage_mischbetrieb`).
„Einer für alle“. Der im Paket selbst zitierte RS0050890: Bei je einem Vertrag für Arbeiter und Angestellte gibt es keine Kollision, beide gelten. Außerdem braucht § 9 eine mehrfache Angehörigkeit des Arbeitgebers (RS0050897).
Vorschlag: „Meist einer …“ mit Sachverhalt „beide Verträge erfassen dieselben Arbeitnehmergruppen, der Arbeitgeber gehört beiden an“; den Arbeiter/Angestellten-Fall nennen.

## K2: unehrlich, Umkehrschluss, Widerspruch

1. **Kundmachungsort überholt.** `KollektivvertragKundmachung14.lean` (Kopf „nicht geprüft“), auch bei §§ 5, 11, 17. § 6 Abs 1 WZEVI-Gesetz (BGBl. I Nr. 46/2023): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen“; § 12 Abs 2: ab 1. Juli 2023. Vorschlag: in allen drei Köpfen nennen, „ob ersetzt“ streichen.
2. **§ 39 Abs 5 nicht angewendet.** `Betriebsbegriff33.lean:136` und `:173`: jede „Berufsvereinigung“ ist klageberechtigt. Norm: Befugnisse „kommen nur jenen freiwilligen Berufsvereinigungen zu, denen gemäß § 5 Kollektivvertragsfähigkeit zuerkannt wurde“. Das Paket rechnet das in `befugnisseFreiwilliger`, verwendet es aber nicht (auch nicht beim Zutritt).
3. **Docstring widerspricht dem Satz.** `Betriebsbegriff33.lean:237`: „20 Wahlberechtigte: zwei Betriebsratsmitglieder wären zu wählen, also reichen zwei Arbeitnehmer, einer nicht.“ § 50 Abs 1: ab zwanzig drei Mitglieder; der Satz beweist für 2 `nein`. Richtig: drei reichen, zwei nicht.
4. **Einzelvereinbarung vor dem Erlöschen beendet die Nachwirkung.** `Kollektivvertragsangehoerigkeit8.lean:229`: `einzelvereinbarungAm` vor `erloschenAb` ergibt `nein`. § 13: die Wirkungen „bleiben nach seinem Erlöschen … aufrecht, als … nicht … eine neue Einzelvereinbarung abgeschlossen wird“. Ob eine frühere Abrede „neu“ ist, sagt der Text nicht: `offen` oder unbeachtlich, mit Grenztest.
5. **Befund zur Nachwirkung zu weit.** `site/befunde.md`: „gelten seine Regeln ohne zeitliche Grenze weiter“ ohne „für Arbeitsverhältnisse, die unmittelbar vorher erfasst waren“ (neu Eingestellte sind nicht erfasst).
6. **Mindestlohntarif: neuere Entscheidung fehlt.** `SatzungMindestlohntarif18.lean` Kopf und Spannung: RS0122368 als „Zur Fassung vor 2011“. 8 ObA 86/20k (2020, Volltext 3.2.2) wendet den Satz auf § 22 Abs 3 Z 1 an: „Bereits der Bestand einer kollektivvertragsfähigen Körperschaft der Arbeitgeber allein ist ausschlaggebend …“ (dort zur Kammer, mit Prüfung ihrer Zuständigkeit). `site/befunde.md` nennt nur RS0117523. Vorschlag: Vermerk berichtigen, 8 ObA 86/20k nennen, Befund beide Seiten; `offen` nur für die freiwillige Vereinigung ohne Mitgliedschaft mit dieser Begründung.
7. **Frage zur Kündigung: „seit 2025“ reicht nicht.** Der Satz rechnet mit Beginn 1. 1. 2025. Bei Beginn 31. 12. 2025 ist der Zugang 26. 11. 2026 vor dem Jahrestag (Ergebnis `offen`). Vorschlag: „seit 1. Jänner 2025“.
8. **Frage freie Dienstnehmer: falsche Entwarnung.** „Ja“ gilt nur für freie Dienstverhältnisse nach § 4 Abs 4 ASVG und nicht in Land- und Forstwirtschaft, wo Abschnitt 13 LAG 2021 gilt (§ 1 Abs 2 Z 1).
9. **`ja` aus bloß notwendiger Bedingung.** `satzbarFuerFreie` (`SatzungMindestlohntarif18.lean:206`, „darf … nur hinsichtlich“) gibt `ja`, obwohl § 18 Abs 3 noch erfüllt sein muss; `klauselTrotzZwingendemRecht nein false = ja` (`KollektivvertragBegriff1.lean:195`) sagt „wirksam“, ohne § 2 Abs 2 zu prüfen. Name/Doc enger fassen oder `offen`.

## K3: fehlende Prüfung

1. **Identität oder Konstante mit `@key`:** `durchSpaeterenAufgehoben` (§ 12 Abs 2), `anzeigePflicht` (§ 17 Abs 2 Satz 2; die Berechtigung der anderen Partei fehlt), `erlischtAm` (§ 17 Abs 3; „nur für Mitglieder“ nur im Doc), `unverzueglicheAnzeigeFristInTagen` (§ 17 Abs 2 Satz 3, Abs 3 Satz 3; Wer und Was fehlen), `lehrlingsVereinbarungGueltig` (§ 28 Abs 2).
2. **`@key`, die nicht gerechnet werden:** § 19 Abs 1 Satz 2 an `satzungWirkt`, § 24 Abs 2 Satz 3 an `mltSondervereinbarungGueltig` (Günstigkeitszusammenhang, Wirkungsbeginn), § 18 Abs 1 Satz 2 an `satzungsfaehig`. In § 18 Abs 2 fehlt die Voraussetzung, dass nur rechtsverbindliche (normative) Bestimmungen gesatzt werden.
3. **Voraussetzungen fehlen:** `personKv` (§ 10: mehrere Betriebe/Abteilungen mit verschiedenen Verträgen); `gleichstellung` (§ 35 Abs 1: Klage, obwohl `gleichstellungBeenden` sie führt); `istBetrieb` (§ 34: Arbeitsstätte, Rechtsträger, bestimmte Arbeitsergebnisse); `lehrlingseinkommenVerdraengt` (§ 28 Abs 3: „für ihren Geltungsbereich“).
4. **Unmögliche Eingaben:** `raumZulaessig (.laender 10) = true`; `arbeitnehmerZahlReicht 30 20 = ja`.
5. **Feststehend schlägt offen:** `arbeitgeberAngehoerig`/`arbeitnehmerAngehoerig` geben bei `kvBestimmtAnderes` auch außerhalb des Geltungsbereichs `offen` (vertretbar, dann begründen); `aberkennungsPflicht ja .sonstige = offen`, obwohl mit gegebenen Voraussetzungen keine Pflicht besteht.
6. **`@nicht-modelliert` trägt nicht:** p27/abs1/satz3 (§ 25 Abs 4 sinngemäß: Inhalt der Festsetzung) und p27/abs3 sind Verweise, die man rechnen kann. p25/abs6, p27/abs4 ebenfalls Verweise (dort Verwaltungshandlung, vertretbar). Alle übrigen Vermerke tragen.
7. **§ 17 Abs 6:** Die Lesart „Frist auch für das Ministerium“ ist vertretbar („diese Mitteilung“), aber fest verdrahtet ohne Satz, der den Unterschied zeigt. `mitteilungBis` einen Parameter geben.
8. **Fehlende Grenztests:** § 12 mit Person außerhalb des Bereichs; § 13 Vereinbarung vor dem Erlöschen; § 17 Kündigung mit Beginn am Jahresende; § 28 Satzung auf Abs-4-Grundlage; § 33 Landesschule.

## K4: Text

1. Fragen in Fachsprache: „erste bis dritte Hauptstück“, „nach der Lesart der Module“, „nach dem Modell“, „Teil des Sachverhalts“, „im Sinne dieses Teiles“. Die Mindestlohntarif-Antwort nennt eine „Vereinigung, der Ihr Arbeitgeber nicht angehört“, obwohl die Frage sagt, es gebe keine Körperschaft, die abschließen kann.
2. Satznamen doppelt: `frage_aussenseiter`, `frage_nachwirkung` auch in `Fragen/JournalistenVertraege.lean`.
3. `KollektivvertragKundmachung14.lean:245`: Docstring „15. 11. 2026“, der Satz rechnet den 16. 11.
4. `Kollektivvertragsangehoerigkeit8`: Doc zu `nachwirktAm` fragt „Gelten die Rechtswirkungen noch?“, vor dem Erlöschen kommt `nein`. Besser „Wirkt er nach?“.
5. RS0121025: Zitat beginnt mitten im Satz; die Umschreibung lässt „dauernd“ und die Ausgliederung weg.
6. Zitate in den Köpfen an „1. bis 3.“ und „II.“ zerrissen (§ 1 Abs 1 und 2, § 33, § 36).

## Antworten zu den Fragen

- **0:** `stand/` verliert nichts (34 auf 71 Einträge; §§ 33, 36 nur um eine Datei ergänzt), alle Dokumentnummern der Köpfe stehen darin. `@key` an Funktionen ohne Rechnung: K3-1, K3-2.
- **1, 2:** § 1 Ausnahmen und Abs 3 stimmen; § 2 Abs 2 Z 1 bis 7 stimmt (Z 2 mit RS0050949; zu „keine Politik“ keine Rechtssätze mit meinen Suchworten gefunden); § 3 stimmt, Ausschluss samt `offen` bei Ungeregeltem in Ordnung.
- **3:** §§ 4, 5, 7 stimmen; § 6 Außenseiter mit RS0051146 gedeckt. § 272 Abs 40 Satz 2 bis 5 passt zu `erstrecktAufFreie`.
- **4:** §§ 8, 9, 11 stimmen; § 10 siehe K3-3; § 12 K1-2; § 13 K2-4.
- **5:** K1-1. „Nach Ablauf eines Jahres“ als `offen` ist in Ordnung; Abs 2 Tagesfrist mit Verschiebung richtig; eingeschriebener Brief als Wirksamkeitserfordernis ist eine Lesart (die Rechtswirksamkeit knüpft der Satz ausdrücklich an die Schriftform; „hat … zu erfolgen“ nennt keine Folge) und sollte so heißen oder `offen` sein; Rechtsprechung dazu nicht gefunden.
- **6:** Fristen stimmen; Ort ersetzt (K2-1).
- **7:** § 18 Abs 3 kumulativ, Abs 5, 6 richtig; Vorrang Kollektivvertrag vor Satzung vor Mindestlohntarif mit den Abs-4-Ausnahmen richtig, außer K1-3. § 22: K2-6.
- **8:** K1-4, K1-5, K2-2, K2-3. § 36 Abs 2 Z 1 bis 7, §§ 41, 42 stimmen. Paket 2 (Stand in Arbeit): keine Doppelung gesehen, es verweist für §§ 41, 42 auf Paket 1; nur Importe und Stichworte geprüft.
- **9:** K2-9, K3. COVID-19: § 17 ist eine materielle Frist, § 170 nennt sie nicht; andere COVID-Gesetze nicht geprüft.
- **10:** K1-1, K1-2, K1-6, K2-5, K2-7, K2-8. `site/befunde.md` Punkt 2 (Auflage) ist gedeckt.
- **11:** `zitate.py` mit Laden für alle 8 Dateien ohne Befund; alle 80 ECLI in den RIS-Trefferlisten. Die „nicht abgefragt“-Vermerke sind ehrlich; §33 und VwGH/VfGH liefern Treffer (K1-5; ergänzenswert VfGH V70/2016, VwGH 2011/08/0230, Ro 2022/12/0013: sie widersprechen dem Modell nach den gelesenen Rechtssätzen nicht).
- **12:** eigene Suche siehe K1-1, K1-5, K2-6. Zu § 13 „Einzelvereinbarung vor Erlöschen“ nichts Einschlägiges gefunden (Entscheidungstexte nur stichprobenweise).
- **Übergangsrecht:** Vor 2026 antwortet `teil1Gilt` nur für freie Dienstverträge richtig (so ausgewiesen); §§ 26 bis 28 ohne Stichtag (vor 2021 Antwort nach heutigem Recht, im Kopf genannt, in den Funktionen nicht).

## Grenzfälle von Hand

§ 3 günstiger/ungeregelt; § 5 Zuerkennung ohne Voraussetzungen; § 10 20:19 Stunden; § 14 Abs 3 Hinterlegung 17. 12. 2026 → 28. 12.; § 15 Kundmachung 5. 3. 2026 → 9. 3.; § 17 Zugang 26. 11. → 28. 2. 2027 (stimmt), 30. 11. → 28. 2. 2027 (Modell: 31. 3.); § 17 Abs 2 28. 2. 2027 → 3. 3.; § 35 50/51; § 50 bei 20: drei; § 41 Abs 3 widerrufliches Angestelltenrecht → Arbeiter (stimmt).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| teil1Gilt, altKvUnberuehrt, istKollektivvertrag, regelbar | §§ 1, 2, 272 Abs 40 | stimmt |
| klauselTrotzZwingendemRecht | RS0050828 | K2-9 |
| gemeinsamZuVergleichen, sondervereinbarungGueltig | § 3 | stimmt |
| gesetzlicheFaehig, voraussetzungen42/43, status, zuerkennungsPflicht | §§ 4, 5 | stimmt |
| aberkennungsPflicht | § 5 Abs 3 | K3-5 |
| vorrangVerdraengt, juristischePersonFaehig, erstrecktAufFreie | §§ 6, 7, 272 | stimmt |
| arbeitgeber-/arbeitnehmerAngehoerig | § 8 | stimmt (K3-5) |
| kollision, nachArbeitnehmerzahl | § 9 | stimmt |
| personKv | § 10 | K3-3 |
| unmittelbarVerbindlich, wirksamAb | § 11 | stimmt (Ort: K2-1) |
| aussenseiterWirkung | § 12 Abs 1 | K1-2 |
| durchSpaeterenAufgehoben | § 12 Abs 2 | K3-1 |
| nachwirktAm | § 13 | K2-4 |
| ausfertigungen, mussHinterlegen, kundmachungVeranlassenBis, uebermittlungBis, auflageBis, kvWirksam | §§ 14 bis 16 | stimmt |
| kuendigung | § 17 Abs 1 | K1-1 |
| anzeigeBis, erloeschenKundmachenBis, mitteiltWer | § 17 | stimmt |
| anzeigePflicht, erlischtAm, unverzueglicheAnzeigeFristInTagen | § 17 | K3-1 |
| mitteilungBis | § 17 Abs 6 | K3-7 |
| istAbs4Vertrag, satzungVerdraengt, verfahrenEingehalten, erklaerungVollstaendig, entgeltFreie | §§ 18 bis 20 | stimmt (entgeltFreie setzt einen Stundensatz voraus) |
| satzungsfaehig, satzungWirkt | §§ 18, 19 | K3-2 |
| satzbarFuerFreie | § 18 Abs 3a | K2-9 |
| mindestlohntarifZulaessig | § 22 | stimmt (Belege: K2-6) |
| niveauZusaetzlichZuBedenken, mltVerdraengt, tarifNachwirkt, antragOrdnungsgemaess, festsetzungVollstaendig | §§ 23 bis 25 | stimmt |
| mltSondervereinbarungGueltig | § 24 Abs 2 | K3-2 |
| raumZulaessig | § 25 Abs 1 | K3-4 |
| lehrlingseinkommenFestzusetzen, hoehenMassstab, lehrlingseinkommenWirkt | §§ 26, 28 | stimmt |
| lehrlingsVereinbarungGueltig | § 28 Abs 2 | K3-1 |
| lehrlingseinkommenVerdraengt | § 28 Abs 3 | K1-3 |
| teil2Gilt | § 33 | K1-5 |
| istBetrieb, gleichstellung | §§ 34, 35 | K3-3 |
| urteilBindet, gleichstellungBeenden | §§ 34, 35 | stimmt |
| klageFeststellung, klage35, arbeitnehmerZahlReicht | §§ 34, 35 | K2-2, K3-4 |
| arbeitnehmerImTeil2 | § 36 | stimmt |
| benachteiligungVerboten | § 37 Abs 1 | K1-4 |
| vorbringenMoeglich, organDarf, zutrittZuGewaehren, befugnisseFreiwilliger | §§ 37, 39 | stimmt (Zutritt: K2-2) |
| gruppe, obliegt | §§ 41, 42 | stimmt |

## Werkzeuge

`stellen.py --streng` 0 Fehler; `hinweise.py` 0 Fehler (keine Hinweise in den letzten Zeilen zu ArbVG gesehen, Liste nicht vollständig gelesen); `zitate_gate.py` unter dem Bestand; `kernlogik.py` 0 harte Verstöße; `check_sources.sh --ohne-tests` OK; `doppelte-saetze.py`: die zwei Namen oben.

## Nicht geprüft

Bau, Gate, Mutation; `site/build.py` nur im Diff (eine neue Zeile in `FRAGEN_GRUPPE`, keine entfernt); Volltexte der meisten zitierten Entscheidungen (Rechtssätze nur maschinell im Wortlaut, Einordnungen von Hand nur bei einem Teil, nämlich §§ 8 bis 13, 22, 33, 36); EuGH C-328/13 Rn 31; Entscheidungen des Bundeseinigungsamts; OLG-Rechtsprechung; ältere Fassungen (§§ 1, 18, 26 bis 28); Aussagen zu BGBl. I Nr. 75/2025 über den Text von § 272 hinaus.

## Erledigung

26. Dezember 2026, Branch `arbvg-1`. Jeder Befund wurde am Normtext geprüft; alle tragen, keiner wurde verworfen.

| Befund | Erledigung |
| --- | --- |
| K1-1 | Beide Lesarten gerechnet (mit und ohne Verschiebung nach § 33 Abs 2 AVG). Ein Termin nur, wenn beide dasselbe Monatsende ergeben, sonst `offen`; Spannung mit RS0028167 und RS0028862 (zum AngG, Analogie) in `ArbVG.Betriebsvereinbarung` und `ArbVG.KollektivvertragKundmachung14`. Fragen, `site/befunde.md` und CORRECTIONS.md nachgezogen. |
| K1-2 | `aussenseiterWirkung` verlangt den Geltungsbereich der Person; Grenztest, Frage und Befund ergänzt. |
| K1-3 | Die Satzung verdrängt, soweit sie das Lehrlingseinkommen regelt; beruht sie auf einem Vertrag nach § 18 Abs 4, ist das Ergebnis `offen` (§ 24 Abs 3 nennt solche Satzungen, § 28 Abs 3 nicht; keine Rechtsprechung dazu gefunden). |
| K1-4 | Beschränkung und Benachteiligung getrennt (`verstossPara37`). |
| K1-5 | Unterrichtsanstalten mit Landes-Personalvertretungsgesetz sind ausgenommen; Spannung mit RS0110827 und RS0051030, dazu RS0125258 und RS0051009. |
| K1-6 | `kollision` fragt, ob beide Verträge dieselben Arbeitnehmergruppen erfassen (RS0050890); Frage zum Mischbetrieb neu gefasst. |
| K2-1 | § 6 Abs 1 und § 12 Abs 2 WZEVI-Gesetz gelesen, mit Stand-Eintrag zitiert; „ob ersetzt“ gestrichen. |
| K2-2 | Berufsvereinigungen sind nur mit zuerkannter Kollektivvertragsfähigkeit befugt (§ 39 Abs 5), auch beim Zutritt. |
| K2-3 | Docstring berichtigt: drei reichen, zwei nicht. |
| K2-4 | Einzelvereinbarung vor dem Erlöschen ergibt `offen`, mit Grenztest. |
| K2-5 | Befund nennt nur die unmittelbar vorher erfassten Arbeitsverhältnisse. |
| K2-6 | Volltext 8 ObA 86/20k (Punkt 3.2.2) gelesen und zitiert, Vermerk zu RS0122368 berichtigt, Befund zeigt beide Seiten. |
| K2-7 | Frage: „seit 1. Jänner 2025“. |
| K2-8 | Antwort zu freien Dienstnehmern: „Nicht unbedingt“, mit Sozialversicherung und Land- und Forstwirtschaft. |
| K2-9 | Umbenannt in `abs3aSchliesstInhaltNichtAus` und `zwingendesRechtSchliesstNichtAus`, Docstrings auf die notwendige Bedingung beschränkt. |
| K3-1 | `durchSpaeterenAufgehoben`, `anzeigeRolle`, `erlischtAm`, `unverzueglichAnzuzeigen`, `lehrlingseinkommenNachVereinbarung` rechnen jetzt. |
| K3-2 | `satzungWirktAm`, `satzungSondervereinbarungGueltig`, `mltWirktAm`, `mltVergleichsgruppe` rechnen die Stellen; `Satzungsantrag` verlangt normative Bestimmungen. |
| K3-3 | `personKv`, `gleichstellung`, `istBetrieb`, `lehrlingseinkommenVerdraengt` um die fehlenden Voraussetzungen ergänzt. |
| K3-4 | Mehr als neun Länder unzulässig; mehr Arbeitnehmer als Wahlberechtigte ergibt `offen`. |
| K3-5 | `offen` bei abweichendem Kollektivvertrag im Docstring begründet; `aberkennungsPflicht` sagt bei gegebenen Voraussetzungen und sonstigem Anlass `nein`. |
| K3-6 | § 27 Abs 1 Satz 3 und Abs 3 gerechnet (`lehrlingAntragOrdnungsgemaess`, `lehrlingFestsetzungVollstaendig`); § 25 Abs 6 und § 27 Abs 4 bleiben nicht modelliert. |
| K3-7 | `mitteilungBis` nimmt die mitteilende Stelle und die Lesart für das Ministerium. |
| K3-8 | Grenztests für die fünf genannten Fälle ergänzt. |
| K4-1 | Fragen neu geschrieben, ohne Fachsprache und Paragrafen. |
| K4-2 | Satznamen mit Präfix `frage_arbvg_`. |
| K4-3 | Docstring nennt den 16. 11. |
| K4-4 | Docstring zu `nachwirktAm` berichtigt. |
| K4-5 | RS0121025 vollständig zitiert. |
| K4-6 | Zitate so gesetzt, dass Sätze ganz bleiben. |

Zum eingeschriebenen Brief (§ 17 Abs 1): Fehlt nur die Einschreibung, ergibt ein sonst wirksamer Termin `offen`; die Lesart ist genannt.

**Offen.** Folgende Module nennen das „Amtsblatt zur Wiener Zeitung“ und erwähnen EVI nicht; sie sind nicht geändert: `GmbHG/Uebergang1991`,
`GmbHG/AuslaendischeGesellschaften107`, `GmbHG/Vertragsaenderung49`, `GmbHG/Anmeldung9`, `Gruppen/VfghKundmachungenDaten`, `JournG/FreieMitarbeiter`,
`JournG/Gesamtvertraege`, `AVG/Grossverfahren`, `UGB/FirmenbuchFuehrung`, `EStG/Bausparpraemie`, `Fragen/InsolvenzAlteVerfahren`, `IO/KonkursordnungUebergang`.
Zu §§ 17 und 32 ArbVG wurde keine Entscheidung zur Verschiebung gefunden; VwGH, VfGH und Bundeseinigungsamt wurden bei der Behebung nicht neu abgefragt.
RIS: 17 Abrufe, davon 6 Entscheidungen. Gate und Vollbau sind nicht gelaufen.

**Mutation** (`-j 1`, nur die geänderten und neuen Definitionen): 232 Mutanten, 204 gültig, 198 getötet, 6 überlebt. Fünf Überlebende zeigten fehlende
Grenzfälle (`arbeitnehmerZahlReicht`, `bvKuendigung`, `lehrlingAntragOrdnungsgemaess`); nach ergänzten Sätzen sind sie getötet. Übrig bleibt das Vertauschen
der Argumente in `mltVergleichsgruppe` (gleichwertig). `mltWirktAm` hat keinen gültigen Mutanten.
