# Review PR #1245: Landes-Heimrecht (K-HG, THPG, WWPG)

Stand: Head 6df6a0c5, Worktree `~/p/austrian-law-lean-p1245`, nur gelesen. Normtext selbst aus dem RIS geholt (Fassung 22. 12. 2026).
Die zitierten §§ sind aktuell (K-HG §§ 1/16 ab 1. 5. 2024, THPG §§ 2/4/14/49 ab 1. 9. 2024, WWPG laut Liste unverändert).
CI „build“ grün, Module und Fragen mit `--wfail` gebaut.

Zahl je Klasse: **K1: 1, K2: 1, K3: 2, K4: 4**

## Befunde

### 1 (K1) THPG: Übergangsrecht § 53 fehlt, Bestandsheime gelten als strafbar
`AustrianLawLean/TirHPG/Anzeige.lean:108-111` (`strafbarOhneMeldung`), Modulkopf; `ohne_meldung_offen`.

Norm: § 53 Abs 2: „Der Träger eines im Zeitpunkt des Inkrafttretens dieses Gesetzes bestehenden Heimes hat der Bezirksverwaltungsbehörde innerhalb
von sechs Monaten … schriftlich zu melden, in welchem Umfang die Einrichtung … genutzt wurde …“. Abs 3: „Ein im Zeitpunkt des Inkrafttretens
dieses Gesetzes bestehendes Heim darf in dem Umfang, der nach Abs. 2 gemeldet wurde, weiterhin … genutzt werden.“ § 4 trifft nur, „wer beabsichtigt,
den Betrieb eines Heimes aufzunehmen“.

Folge: Ein Heim von vor dem 1. 7. 2005, das nach § 53 Abs 2 bei der BVB gemeldet hat, hat nie „nach § 4 der Landesregierung“ gemeldet.
`strafbarOhneMeldung true .nein = .ja`. Die Funktion hat die Voraussetzung „§ 4 war anwendbar (Betriebsaufnahme ab 1. 7. 2005)“ nicht. Keines der
Module nennt § 53, auch Abs 10 (Betriebsleitbild bis 31. 12. 2025) nicht.

Vorschlag: Eingabe `aufgenommenVor2005` bzw. das Datum der Betriebsaufnahme. Für Bestandsheime `.nein` nach § 49 Abs 1 lit a (bei unterbliebener
Meldung nach § 53 Abs 2 höchstens `offen`, das Gesetz droht dafür nichts ausdrücklich an). § 53 Abs 1–3 zitieren, Test am Stichtag.

### 2 (K2) WWPG: `betriebDarf` erlaubt auch Trägerwechsel und Einstellung
`AustrianLawLean/WrWWPG/Anzeige.lean:114-140` (Typ `Betrieb`, `betriebDarf`).

Norm: § 22 Abs 7 nennt nur „die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung“.
§ 23 (Trägerwechsel) hat keine Erlaubnisfiktion.

Die Funktion hat keinen Parameter für die Art der Maßnahme und gibt nach Fristablauf immer `erlaubt`. Der Docstring von `untersagt` nennt selbst
„§ 22 Abs 6, § 23 Abs 2“ und lädt damit zur Anwendung auf den Trägerwechsel ein. Annahme 4 sagt das Richtige, der Code prüft es nicht.

Vorschlag: `inductive Massnahme`; für Einstellung und Trägerwechsel ohne Untersagung `nichtGeregelt`. Mindestens „§ 23 Abs 2“ aus dem Docstring
nehmen und die Beschränkung an der Funktion nennen.

### 3 (K3) K-HG: Übergangsrecht weder modelliert noch unter „Nicht modelliert“ genannt
`AustrianLawLean/KtnHG/Bewilligung.lean:50` und `KtnHG/Anwendungsbereich.lean` („Nicht modelliert“).

- § 22 Abs 2: Einrichtungen mit Bewilligung nach dem Sozialhilfegesetz 1981 „gelten als bewilligte Einrichtungen“, wenn binnen einem Jahr die
  Verpflichtungserklärung abgegeben wird; sonst „erlischt die Bewilligung“.
- § 22 Abs 3: ohne solche Bewilligung Antrag binnen sechs Monaten, bis dahin Weiterführung zulässig.
- Anlage 1 (Übergangsartikel): frühere § 18a lit a „gelten als bewilligte Einrichtungen im Sinne des § 16 Abs. 2a“, lit b „noch längstens fünf
  Jahre“; Sicherheitskonzept bis 1. 7. 2023; Qualitätsmaßnahmen bis 31. 12. 2024.

Kein falsches Ergebnis (die Module rechnen keine Bewilligungspflicht des Betriebs). Vorschlag: in beiden Modulköpfen nennen.

### 4 (K3) Drei Grenzen und Werte ohne bindenden Satz (Mutation)
- `KtnHG/Bewilligung.lean:80`: `2 < verpflichtungVerletzt` → `1 <` oder `2 ≤` überlebt. Es fehlt `verlaesslichkeit ⟨0, 2, .nein⟩ = .offen`.
- `KtnHG/Bewilligung.lean:118-119` (`mitAbs10`): `und` → `oder` bei `traegerVerlaesslich` (lit e) überlebt. Alle Sätze prüfen nur lit c.
- `WrWWPG/Anzeige.lean:236-239`: `heimTrotzUntersagung` und `mangelNichtBehoben` 20000 → 19999 überlebt.

Kleiner: `verlaengerungZulaessig` mit `neu = alt` ist nicht gebunden (`KtnHG/Bewilligung.lean:235`).

### 5 (K4) Einordnung auf der Webseite unvollständig
- `site/build.py:309` (`THEMA_GESETZ`): `KtnHG`, `TirHPG`, `WrWWPG`, `Heimrecht` fehlen. Laut Kommentar dort stehen Module und Fälle dann unter
  „Weitere“. Vorschlag: Thema 2 (wie die Fragen), alternativ 1 wie `HeimAufG`.
- `stand/{KtnHG-10000206,THPG-20000318,WrWWPG-20000277}.json`: Kopffeld `indizes` fehlt (nur diese drei Gesetzesdateien), also „Ohne Zuordnung“.
  `python3 tools/ris.py indizes --speichern`.
- Gesetzesseiten fehlen: `gesetze_gliederung.py pruefen` gibt drei HINWEISe. `liste-land` und `abholen --land … --fehlende` für Kärnten, Tirol, Wien.
  Vorher die Kürzel entscheiden (`kurz` in `stand/` wird Seitenname): amtlich „K-HG“, „THPG“, „WWPG“, jetzt `KtnHG`, `THPG`, `WrWWPG`.

### 6 (K4) `monateZurueck` doppelt
`Heimrecht/Rueckfrist.lean:28` ist wörtlich `ZPO/Aufkuendigung560.lean:215`; dieselbe Rechnung heißt in `UGB/RechnungslegungFristen.lean:108`
`monateFrueher`. Vorschlag: nach `Grundlagen/Datum.lean` ziehen und überall verwenden (mindestens in der neuen Datei nicht neu schreiben).

### 7 (K4) Befund-Satz missverständlich
`site/befunde.md:400`: „Wer in Wien ein Heim zum 4. März 2026 anzeigt“. Der 4. März ist der Tag der Anzeige (mit vollständigen Unterlagen), nicht der
Tag, „zum“ dem aufgenommen wird. Es fehlt auch „ohne Untersagung und ohne Erklärung“. Vorschlag: „Wer am 4. März 2026 vollständig anzeigt und weder
Untersagung noch Erklärung bekommt, weiß …“.

### 8 (K4) Was `anzeige` für ein Tag ist, und zwei verkürzte Angaben
- `Heimrecht/Rueckfrist.lean` (Annahmen): nicht gesagt, ob der Tag des Einlangens oder der Aufgabe gemeint ist (§ 33 Abs 3 AVG rechnet den
  Postlauf nicht ein). Als Annahme „Einlangen“ festhalten.
- `KtnHG/Bewilligung.lean:102`: lit c verlangt Leiter **und** eine für die Leitung des Pflegedienstes geeignete Person; der Docstring nennt nur „Leitung“.
- `Fragen/Heime.lean` (`frage_thpg_anzeige`): „Ja“ gilt nur der Frist; § 4 Satz 2 verlangt Baubewilligungsnachweis und Betriebsleitbild als Beilagen.

## Modul × Ergebnis

| Modul | Ergebnis |
|---|---|
| `KtnHG/Anwendungsbereich` | Sätze treu; Übergangsrecht nicht genannt (3) |
| `KtnHG/Bewilligung` | treu; Befunde 3, 4, 8 |
| `KtnHG/Aenderungen` | keine Befunde |
| `TirHPG/Anwendungsbereich` | keine Befunde |
| `TirHPG/Anzeige` | **K1** (1) |
| `WrWWPG/Anwendungsbereich` | keine Befunde |
| `WrWWPG/Anzeige` | **K2** (2), 4 |
| `Heimrecht/Rueckfrist` | rechnerisch in Ordnung; 6, 8 |
| `Fragen/Heime` | Antworten nachgerechnet, stimmen; 8 |
| `site/`, `stand/` | 5, 7 |

## Antworten zu den Punkten

**2 Übergangsrecht.** THPG § 53: fehlt und wirkt (1). K-HG § 22 und Anlage 1: fehlt, ohne falsches Ergebnis (3). WWPG §§ 32, 33: § 32 als nicht
gerechnet ausgewiesen; die Fristen sind abgelaufen (spätestens 2019). § 32 Abs 9 (Untersagung jederzeit bei unterbliebener Weiterbetriebsanzeige)
könnte man ausdrücklich nennen. Zeitliche Geltung der Kleinheim-Schwelle: ohne Datumseingabe gilt neun Personen; die ältere Fassung (sechs) ist im
Kopf genannt.

**3 K-HG §§ 16, 18.** Abs 2a: beide Zählweisen offen, vertretbar, Grenze 9/10 gebunden. Abs 6, 7, 7a, 8, 10 entsprechen dem Text. § 18 Abs 2a, 3a, 4
ebenso. `nichtGeregelt` nach Fristablauf ist vorsichtig; aus Satz 3 („Vor Ablauf … unzulässig“) und der vorausgesetzten Bewilligung nach Abs 2 liegt
„danach zulässig“ nahe. Keine Beanstandung, eine zweite benannte Lesart wäre denkbar.

**4 THPG.** § 2, § 4, § 14 Abs 4 und 6, § 49: Wortlaut und Strafrahmen stimmen. Eine Subsidiaritätsklausel hat § 49 nicht (nur Abs 1–3). Fehler nur
beim Übergangsrecht (1).

**5 WWPG.** § 1, § 2, § 22 Abs 1, 4, 6, 7, § 23, § 31 entsprechen dem Text, bis auf Befund 2. § 23 Abs 2: der RIS-Text hat wirklich kein Bindewort;
„offen“ ist ehrlich, „oder“ liegt deutlich näher (bei „und“ wäre ein unzuverlässiger Träger mit Eigentum nicht zu untersagen). § 31 Abs 3
(Subsidiarität) ist als nicht modelliert ausgewiesen.

**6 Rückfrist.** `Grundlagen/Fristende` (`Fristfunktion.rueckwaerts`) wird richtig wiederverwendet; einen Baustein für die ganze Mindestfrist gibt es
dort nicht, nur `monateZurueck` in anderen Fachmodulen (6). Zählweise vorwärts und rückwärts mit „offen“ ist schlüssig; die Lesart „Monatsende“ aus
ZPO ist durch die Vorwärtsrechnung mit abgedeckt. Samstag folgt Annahme 8 des Grundlagenmoduls, Feiertage ARG mit Karfreitag offen. Das AVG gilt für
das Verfahren vor Landesregierung und Magistrat; ob § 33 Abs 2 auf eine zurückgerechnete, materielle Anzeigefrist wirkt, regelt der Text nicht.

**9 Einordnung.** Namensräume folgen der Praxis (`Ktn…`, `Tir…`, `Wr…`). `test_gesetze.py` (58), `test_ris.py` (87), `hash_gate.py`,
`gesetze_gliederung.py pruefen` laufen grün; es fehlen Thema, Indizes und Seiten (5).

## Werkzeuge
- `stellen.py --streng`: keine Module mit Stellen-Tags (Opt-in, also nichts geprüft).
- `hinweise.py`: 0 Fehler, 0 Hinweise. `zitate.py --offline`: OK; je ein Dokument bei vier Dateien mangels Text nicht geprüft.
- `kernlogik.py`: 0 harte Verstöße, die 2 Warnungen nennen keine neuen Module.
- Mutation (-j 2): Bewilligung 66/70, WWPG-Anzeige 35/44, K-HG-Aenderungen 26/28. Die übrigen Überlebenden sind gleichwertig (Vertauschungen
  symmetrischer Argumente) oder betreffen nur den Karfreitag-Schalter. Verzeichnis gelöscht.

## Nicht geprüft
Die zitierte Rechtsprechung (KLVwG-2363/14/2018, LVwG-2019/41/1610-20, VwGH Ra 2020/10/0038) und die Aussagen „keine Entscheidung gefunden“.
Die vier mitgelieferten Reviewberichte. Verordnungen zu den drei Gesetzen. Bau der Webseite, Gate, Vollbau.
