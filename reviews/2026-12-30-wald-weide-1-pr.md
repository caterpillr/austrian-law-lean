# Review 30. 12. 2026 (zweites Review vor dem PR): Wald- und Weidenutzungsrechte (Vorarlberg, Tirol)

Geprüft: `VlbgSAG/Ablosung.lean`, `TirWWSG/Ablosung.lean`, `Fragen/WaldWeide.lean` gegen die gespeicherten Volltexte und die
gespeicherten RIS-Seiten der zitierten Entscheidungen. Kein Netz, nicht gebaut, keine `.lean`-Datei geändert.

Eigene Antworten vorab (ohne die Lösungen): Vlbg Gefährdung: nein; 1 000 Euro im Jahr: 25 000 Euro; Entschädigung über 1 000 Euro
ohne Zustimmung: soll nicht; Erbabfindung bei § 5 Punkt 1: nein; Tirol Elementarereignis: nein, **soweit die Ablösung auf lit a gestützt
wird, lit b und c bleiben möglich**; Wert: 20 000 Euro bei 4 %. Abweichung nur beim Elementarereignis (Fund 1 und 9).

## Klasse 1
Keine.

## Klasse 2 (Widerspruch zu Text oder Entscheidung)

1. **§ 26 Abs 2 sperrt auch lit b und c** (`TirWWSG` Z. 121 bis 126). `zulaessig .nein .ja ⟨.ja, .ja, .ja⟩ = .nein`, und
   `ausschluss_26_2` sagt ‚gleich welche Fälle b und c stehen‘. VwGH Ro 2022/07/0012 Rz 36 bis 39: Die Fälle des § 26 Abs 1 sind
   »alternative Tatbestände« mit verschiedenen Folgen; § 26 Abs 2 gehört zur Prüfung der lit a. Der Docstring (‚greift nur bei lit a‘)
   und Befund 1 widersprechen dem Code, sobald lit a und lit b zugleich vorliegen.
   Fix: `und (nicht sperre) (notwendig { f with a := und f.a (nicht s) })`; `ausschluss_26_2` auf `⟨.ja, .nein, .nein⟩`
   beschränken; neuer Satz `zulaessig .nein .ja ⟨.ja, .ja, .nein⟩ = .offen`.
2. **Ro 2022/07/0012 falsch wiedergegeben** (`TirWWSG` Z. 38 bis 41). Die wiedergegebene Auffassung (lit b erfüllt, § 26 Abs 2
   scheidet aus) stammt vom Verwaltungsgericht (Rz 18), nicht von der Behörde. Der VwGH sagt zu den Alternativen ausdrücklich etwas
   (Rz 36 bis 39). Tragende Gründe fehlen: Nichtausübung begründet keine Entbehrlichkeit (§ 2 Abs 2, Rz 31 bis 33), lit a und b
   dürfen nicht vermengt werden. Fix: Absatz danach neu fassen.
3. **Ra 2026/07/0127 dem VwGH zugeschrieben, was das LVwG sagte** (`TirWWSG` Z. 42 bis 44). Jahreswert statt Verkehrswert und
   ‚keine Umwidmung‘ sind die wiedergegebene Begründung des Verwaltungsgerichts (Rz 13 und 14). Der VwGH weist zurück, weil die
   Revision dem nicht entgegentritt und VfSlg. 17.503/2005 eine andere Konstellation betraf (Rz 26 bis 28). Es ging um das
   Erlöschen nach § 4 Abs 4 (Verweis auf § 27 Abs 2), nicht um eine Ablösung. Fix: so sagen. Ein Widerspruch zu `wert` folgt nicht.
4. **5 Ob 81/25k falsch beschrieben** (`TirWWSG` Z. 45 f.). Entschieden wurde eine Grundbuchssache (Löschung von
   Weidedienstbarkeiten aufgrund eines Feststellungsbescheids der Agrarbehörde abgewiesen); die Abgrenzung nach § 1 WWSG ließ der
   OGH offen (‚kommt es hier aber letztlich nicht an‘), § 38 Abs 2 kommt nicht vor.
5. **4 Ob 528/78 falsch beschrieben** (`TirWWSG` Z. 47). Es ging um die Ersitzung einer Holzbringungsdienstbarkeit (ausgeschlossen
   nach § 2 Abs 1), nicht von Waldgrund. Nur 4 Ob 609/75 betraf die Ersitzung des Eigentums an Waldgrund.
6. **Suche überzeichnet** (`TirWWSG` Z. 35 f.). Zu den §§ 27 und 29 wurde nur bei Justiz und VwGH gesucht, zu § 26 gar nicht
   eigens; VfGH und LVwG nur nach dem Gesetzesnamen, LVwG erst ab 2014. Fix: so angeben.
7. **§ 15 Abs 2 Z 1: `nein` für erlaubte Zwecke** (`VlbgSAG` Z. 237 und 238). Ein Zukauf von Grundstücken, der demselben Zweck
   dient, ist ein Zukauf für das berechtigte Gut (Z 1 lit a); eine Melioration ist eine Verbesserung (lit b). ‚Ausschließlich nur‘
   steht allein in Z 2. Fix: beide `.ja`; `sonstigerErsatz` (Z. 239) `.offen`.
8. **Falsches Datum** (`Fragen` Z. 9): ‚ab 1. April 2017 (Vorarlberg)‘, das Modul antwortet ab 1. Jänner 2014. Fix: Datum ändern.

## Klasse 3 (überzogen oder unvollständig)

9. `Fragen` Z. 51: ‚Nein‘ ohne Einschränkung. `frage_tirol_elementar` setzt b und c auf `nein`. Fix: ‚Nicht wegen der Unfähigkeit
   des Grundes (lit a). Dauernde Entbehrlichkeit oder dauernder Ersatz (lit b, c) bleiben davon unberührt.‘
10. `VlbgSAG` Z. 235 bis 244: `.ja` liest sich als ‚erlaubt‘. Nach § 15 Abs 2 ‚kann‘ die Behörde bewilligen, Abs 3 verlangt das
    Realgericht; lit c gilt nur für Geschwister des Übernehmers, lit d nur für beim Anfall bereits lastende Hypotheken. Fix: im
    Docstring ‚zulässiger Zweck, Bewilligung nicht geprüft‘ und die zwei Bedingungen an den Konstruktoren nennen.
11. `VlbgSAG` Z. 43: ‚gibt es keine Entscheidung im RIS‘. Fix: ‚die Suche ergab keine‘ (LVwG nur ab 2014).
12. `VlbgSAG` Z. 128, 139 f.: Ohne Mehrnutzung gewährt § 8 Abs 3 gar keine Entschädigung; `.keinDeckel` und ‚gibt es keinen
    Deckel‘ klingen nach unbegrenzt. Fix: in `.keineEntschaedigungGeregelt` umbenennen, Docstring und Z. 53 anpassen.
13. `TirWWSG` Z. 62 bis 64: ‚schlägt alles‘ ist nur an einem Fall bewiesen. Fix: `∀ s f, zulaessig .ja s f = .nein`.
    ‚die drei Fälle sind notwendig‘ folgt nicht aus `tirwwsg_zulaessig_nie_ja`. Fix: Satz
    `zulaessig sp s ⟨.nein, .nein, .nein⟩ = .nein` beweisen und nennen.
14. `TirWWSG` Z. 77: § 30 Abs 2 gibt beim Gewerbeholz freies Ermessen, ob und wie abgelöst wird; `zulaessig` antwortet dort trotzdem.
    § 26 Abs 2 sperrt nach dem Wortlaut nur das Begehren, die Ablösung von Amts wegen (§ 8 Abs 6) ist nicht erwähnt. Fix: beides
    als Annahme nennen (‚gilt für die begehrte Ablösung, nicht für Gewerbeholz‘).
15. `VlbgSAG` Z. 190: `zulaessig` sagt `nein`, obwohl § 4 Abs 2 eine vereinbarte Ablösung in Geld für den Teil über dem Gutsbedarf
    erlaubt. Das steht unter ‚Nicht modelliert‘ (Z. 68). Fix: auch im Docstring ‚ohne § 4 Abs 2‘.
16. Beide Köpfe: ‚antwortet ab … (`none` davor)‘ gilt nur für `zulaessigAm`; `wert`, `deckel`, `verwendung`,
    `kapitalAusJahreswert` haben keinen Stichtag. Fix: so sagen.

## Klasse 4

17. `VlbgSAG` Z. 63 f.: ‚ist die halbe Zahl ungerade‘ muss ‚ist der Wert in Cent ungerade‘ heißen; `halb_groesste` spricht nicht von
    `deckel`.
18. `VlbgSAG` Z. 60: ‚bei mit dem Gutsbesitz verbundenen Rechten‘ fehlt. Z. 5: § 14 im Titel, obwohl nicht modelliert.
19. `VlbgSAG` Z. 40 f.: § 28 Abs 1 spricht von Einverleibung (nicht Ersichtlichmachung), und die Stelle in 5 Ob 192/01y steht in
    wiedergegebenem Vorbringen, nicht in der Begründung des OGH.
20. Z. 32 (`VlbgSAG`) und Z. 30 (`TirWWSG`) ‚nicht verglichen‘: Die alten Fassungen sind inzwischen gespeichert (§ 8 Abs 3 und 6
    gleich; § 27 ohne den heutigen Abs 2 Satz 2).
21. `TirWWSG` Z. 22: Das Referat von § 29 lässt ‚Geldentwertung seit 1914‘ weg.
22. `Fragen` Z. 29 und 58: ‚Ja,‘ auf Wie-viel-Fragen; Z. 58 bis 60 sind ein verschachtelter Satz. Fix: als ‚Sind das …?‘ fragen und
    die Vorbehalte hinter die Rechnung stellen.

## Ohne Befund

Beträge und Rechnungen (25-fach, 101 Cent, 20 000 Euro), Sperre nach § 2, ‚oder‘ in § 5 und § 26 Abs 1 als nur notwendige
Bedingung, Zuordnung der Gruppen Punkt 2/3 und 1/4, Ausschluss der Erbabfindung, Tagesgrenzen der `zulaessigAm`-Beispiele.

## Erledigung

Alle Funde der Klasse 2 sind behoben: § 26 Abs 2 nimmt nur den Fall der lit a weg (Fälle b und c bleiben); die Entscheidungen Ro 2022/07/0012,
Ra 2026/07/0127, 5 Ob 81/25k und 4 Ob 528/78 sind neu beschrieben, der Umfang der Suche genau angegeben; die Zwecke der Gruppe 23 nach § 15
Abs 2 (gleichartiger Zukauf, Melioration: ja; sonstiger Ersatz: offen); das Datum in den Fragen. Klasse 3 und 4: die genannten Stellen sind
angepasst (Antworten der Fragen, `abs3GreiftNicht` statt `keinDeckel`, Allsätze `sperre_schlaegt_durch`, `ohne_fall_nein`,
`wert_none_bei_aufwand`, Geltung des Datums nur für `zulaessigAm`, ausgewiesene Entfaltungen). Aus der Prüfung der Aussagen: dieselben Punkte;
`halb_groesste` spricht jetzt über `deckel`.
