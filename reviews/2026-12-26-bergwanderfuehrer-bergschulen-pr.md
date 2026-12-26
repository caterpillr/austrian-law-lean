# Review: Wanderführer, Schluchtenführer und Bergschulen (Kärnten, Vorarlberg)

26. Dezember 2026, unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand:
`KtnBSFG/Wanderfuehrer.lean`, `KtnBSFG/Schulen.lean`, `VbgBergfG/Wanderfuehrer.lean`, `VbgBergfG/Schulen.lean`,
`Fragen/BergwanderSchulen.lean` und die Randänderungen in den beiden `Befugnis.lean` und in `KtnBSFG/Bergfuehrer.lean`.
Zuerst wurden aus Normtext, Fragen und Signaturen eigene Antworten und Grenztage gebildet, dann mit dem Modell verglichen.
Die mit „ausgeführt“ bezeichneten Ergebnisse sind mit `#eval` nachgerechnet.

Klassen: 1 falsches Ergebnis, 2 irreführend oder fehlende Bedingung, 3 fehlende Prüfung, 4 Text.

Ein Fund der Klasse 1 wurde nicht festgestellt. Die Grenzen 30 Grad und 25 % samt Wechseltag, die fünf Jahre Praxis,
die Mindestzahlen der Kommissionen, die 14 Tage, die zwei Monate und zwei Jahre sowie die Unterscheidung Ruhen/Ende
stimmen mit dem Text überein.

## Klasse 2

1. **`KtnBSFG.Wanderfuehrer.abs3`: § 27 Abs 2 und § 1 Abs 3 (Gelände mit Händen oder Sicherung) fehlen.** Der Gletscher
   führt über § 1 Abs 3 zu `nein`, der zweite Fall desselben Absatzes (Gelände, wo man sich nur mit Sicherung oder unter
   Mitverwendung der Hände sicher bewegen kann) kommt nicht vor. Eine Tour ohne Gletscher, bei der auch bergerfahrene
   Wanderer Steigeisen oder Seil brauchen, ist keine Bergwanderung (`istBergwanderung ⟨true, true, .ja⟩ = some .nein`),
   `abs3` gibt für sie mit `sicherungNoetig := .ja` aber `offen`. Vorschlag: `abs3` nimmt den `Weg` (oder eine Wertung
   „ist Bergwanderung“) mit; steht diese auf `nein`, ist das Ergebnis `nein`. Ein `ja` nur, wenn sie `ja` ist.

2. **`VbgBergfG.Schulen.Inhaber.praxisJahre`, `praxisReicht`: offene Lesart entschieden.** § 27 Abs 2 lit b nennt „den
   Beruf des Bergführers, Canyoning-Führers, Sportkletterlehrers oder Wanderführers“ und der Einleitungssatz „abhängig
   vom Berechtigungsumfang“. Das Modell zählt Jahre in jedem der vier Berufe: Fünf Jahre als Wanderführer und seit
   gestern Bergführer ergäben `ja` für eine Schule für Bergsteigen. Vorschlag: Jahre je Beruf (oder ein zweites Feld);
   reicht nur die Summe mit fremden Berufen, `offen`.

3. **`KtnBSFG.Wanderfuehrer.querungAusnahme`: „geringfügig“ für die Wegquerung fest verdrahtet.** Ob „geringfügige“ auch
   die Wegquerung mit vorhandener Seilsicherung erfasst, sagt der Satzbau nicht sicher. Die Lesart ist genannt, aber kein
   Satz zeigt den Unterschied, und `.weg` mit Seil und `geringfuegig = .nein` ist sicher `nein`. Vorschlag: dort `offen`,
   oder ein Satz mit der Gegenlesart.

4. **`KtnBSFG.Wanderfuehrer.dreiJahreImFenster`, `schluchtKraftPraxis`, `wanderKraftPraxis`.** (a) „Drei aufeinander
   folgende Jahre“ werden als ununterbrochene 36 Monate verlangt; eine saisonale Tätigkeit in drei Jahren hintereinander
   fällt sicher heraus. Die Lesart steht im Kommentar, ohne Satz zur Gegenlesart. (b) `true` bzw. `ja` heißt laut
   Docstring „gilt als …führer“, obwohl Art II Abs 4 den Nachweis durch Bescheinigungen und (2001) die Anhörung des
   Verbandes verlangt. Vorschlag: Eingaben oder „nach diesen beiden Merkmalen nicht ausgeschlossen“; unterbrochene
   Tätigkeit `offen`.

5. **`VbgBergfG.Wanderfuehrer.schneeZulaessig`: spätere Winterausbildung.** § 28 Abs 3 alt, auf den § 47 Abs 4 verweist,
   enthielt selbst die Ausnahme für Wanderführer mit Winterwanderführerausbildung (unter der Waldgrenze, Lage geprüft).
   Wer am Stichtag der Novelle ohne Ausbildung war und sie nachgeholt hat, bekommt mit `altOhneWinterausbildung` sicher
   `false`. Vorschlag: Feld für die nachgeholte Ausbildung mit `offen`, mindestens eine Annahme im Docstring.

6. **`VbgBergfG.Wanderfuehrer.ausflugZulaessig`: zweijährige Meldung fehlt.** `gemeldet` erfasst nur die erstmalige
   Meldung (§ 23 Abs 5 Satz 1, Abs 7). Wer sie vor fünf Jahren erstattet und nie erneuert hat, bekommt `ja`, obwohl
   `meldungErneuernNoetig` `true` sagt. Vorschlag: das Feld als „aktuelle Meldung nach Abs 5 oder 7 liegt vor“ fassen.

7. **`VbgBergfG.Schulen.erloschen`: zwei stille Annahmen.** (a) Bei gemeinsamer Bewilligung geht sie nach § 33 Abs 4 auf
   die übrigen über; `erloschen … .beendet = some true` gilt nur für einen alleinigen Inhaber. (b) `.ruht` ab 1. März
   2020 gibt `false`, auch wenn die Konzession schon vorher ruhte; dann war die Bewilligung nach der alten Fassung bereits
   erloschen. Vorschlag: beides im Docstring als Annahme nennen oder als Eingabe führen.

8. **Vorarlberg: Ausnahmen des § 1 Abs 2 fehlen auch unter „Nicht modelliert“.** Etwa lit j (leicht begehbare Spazier- und
   Wanderwege) und lit a (Familien- und Freundeskreis ohne Entgelt): Das Gesetz gilt dort nicht, `verbotenAbs2` und
   `schneeZulaessig` setzen seine Geltung voraus. Für Kärnten ist die Entsprechung genannt. Vorschlag: eine Zeile.

9. **`gefaelle_neu_weiter_als_alt` beweist nicht, was Name und Befund sagen.** Der Befund „Die Gefällegrenze wurde
   angehoben“ nennt diesen Satz; er zeigt nur, dass bis 14 Grad nichts strenger wurde (`p` ist dabei beliebig), nicht,
   dass neu mehr zulässig ist. Vorschlag: zweiter Teil `∃`: derselbe Hang (28 Grad, 53 %) alt `false`, neu `true`; im
   Befund beide Aussagen trennen.

## Klasse 3

10. **Unmögliche Eingaben liefern ein Ergebnis** (ausgeführt):
    * `fortfuehrung ⟨2026,3,10⟩ ⟨2026,4,1⟩ ⟨2026,1,1⟩ .ja = some .ja` (Fortführung vor dem Tod). Vorschlag: `tag < tod`
      ergibt `none`. Die Zeit zwischen Tod und Bestellung ist dabei ebenfalls `ja`; ob das genügt, sagt der Text nicht.
    * `widerrufen ⟨2026,6,1⟩ ⟨false, ⟨2030,1,1⟩, .nein⟩ = some .nein` (`seit` in der Zukunft). Vorschlag: `none`.
    * `schneeZulaessig ⟨2026,1,1⟩ ⟨true, false, true, false⟩ = some true` (nur auf Winterwanderwegen und zugleich abseits
      gebahnter Wege). Vorschlag: `none`.
11. **`stellvertreterRechtzeitig` hat keinen Grenzsatz.** Weder das Ende der zwei Monate noch die Verschiebung ist geprüft.
    Vorschlag: für den Tod am 10. März 2026 (rechnerisches Ende Sonntag, 10. Mai) Bestellung am 11. Mai `ja`, am
    12. Mai `nein`.

## Klasse 4

12. **`frage_ktn_seil`:** Die Begründung „§ 27 Abs 5 erlaubt nur Querungen mit vorhandener Seilsicherung“ ist falsch;
    geringfügige Schneefeldquerungen brauchen keine. Richtig: Abs 5 Satz 2 verbietet, die Seilsicherung selbst anzubringen.
13. **Fragen ohne Land.** Die meisten Fragen nennen weder Kärnten noch Vorarlberg (Seil, Kommission, beide Namensfragen,
    Lehrkraft, alle Vorarlberger Fragen); die Zwischenüberschriften der Datei ersetzen das nicht. „Galt dasselbe …“ und
    „Und eine leichte Tour …“, „Dieselbe Tour …“ sind nur mit der vorigen Frage verständlich. „nach § 22 Abs 3“ ist für
    Laien entbehrlich.
14. **`frage_ktn_kommission`:** „Ja.“ ohne Einschränkung. Vorschlag: „Ja, was Zahl und Voraussetzungen betrifft; Bestellung
    und Ausschlussgründe (§ 23 Abs 2 und 5) sind nicht geprüft.“
15. **`lehrkraft`:** Für den Wanderkurs ist der Berg- und Schiführer `nein`, der Schluchtenführer aber `none`, obwohl der
    Vorbehalt des § 27 Abs 1 für beide gleich gilt (ebenso umgekehrt beim Schluchtenkurs).
16. **§ 38 Abs 2 K-BSFG („§ 20 Abs. 1a“)** ist ein mutmaßlicher Verweisfehler im Gesetzestext, keine Wortlautfrage. Nach
    AGENTS.md Punkt 8a gehört er auf eine Seite unter `site/fehler/` mit Issue; bis dahin im Modul so benennen.

## Rechtsprechung

Die Volltextsuche nach „Wanderführer“ bei LVwG (4 Treffer) und VwGH (1 Treffer) wurde wiederholt. Keiner der Treffer
betrifft die hier modellierten Paragraphen (nach den Normenangaben; die Volltexte wurden nicht gelesen). Das passt zu den
Angaben in den Modulköpfen.

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `KtnBSFG.Wanderfuehrer.Merkmale` hat `hilfsmittelNoetig` (§ 27 Abs 2): `ja` ergibt `nein`, `offen` kein `ja`. |
| 2 | `VbgBergfG.Schulen.Inhaber` führt eigene und andere Jahre getrennt; reichen erst beide zusammen, `offen`. |
| 3 | `querungAusnahme`: gesicherte Wegquerung ohne feststehende Geringfügigkeit ist `offen`. |
| 4 | Doc-Kommentare: nur Ansuchen und Praxis geprüft, Bescheinigungen und Anhörung nicht; Annahme zur saisonalen Tätigkeit genannt. |
| 5 | Annahme am Feld `altOhneWinterausbildung` und in der Frage: die Ausbildung wurde nicht nachgeholt. |
| 6 | Feld `gemeldet`: aktuelle Meldung. |
| 7 | Annahmen zu gemeinsamer Bewilligung und früherem Ruhen am Doc-Kommentar von `erloschen`. |
| 8 | § 1 Abs 2 unter „Nicht modelliert“. |
| 9 | `gefaelle_angehoben` zeigt den Unterschied an einem Hang; der Befund nennt beide Sätze. |
| 10 | Unmögliche Eingaben ergeben `none`. |
| 11 | `stellvertreter_grenzen`. |
| 12 bis 14 | Fragen nennen das Land, stehen für sich; Begründung zum Seil und Einschränkung zur Kommission berichtigt. |
| 15 | `lehrkraft`: die Führer der jeweils anderen Sparte `nein`. |
| 16 | Im Kopf als mutmaßlicher Verweisfehler benannt; keine Fehlerseite, weil sie ein Issue voraussetzt. |
