# Review der Lean-Aussagen zu Geschworenen und Schöffen (GSchG)

Reviewer: ein zweites, unabhängiges Modell, nur die Lean-Aussagen (keine Rechtsprüfung gegen RIS, Materialien oder Urteile).
Stand 11. 12. 2026.

Geprüft: `AustrianLawLean/GSchG/Berufung.lean` (25 Theoreme und Beispiele), `AustrianLawLean/GSchG/Listen.lean` (25),
`AustrianLawLean/Fragen/Schoeffen.lean` (7), `AustrianLawLean/Faelle/Schoeffenbrief.lean` (6). Gelesen wurden Dateiköpfe,
Docstrings, Definitionen und die Statements; Beweise nur, soweit sie Hinweise auf die Aussage geben.

Methode: Prüfpunkte 1 bis 6 aus dem Auftrag. Die Gegenbeispiele und Pins wurden in einer Testdatei außerhalb des
Repositorys (Verzeichnis `paket/tmp-review-gschg-lean/`, nach dem Review gelöscht) mit `lean -M 2048` gegen die
bereits gebauten Module geprüft: sechs Mutanten kompiliert, dreizehn Beispiele (Pins) kompiliert, drei `#eval`-Werte
abgelesen. Keine Datei im Repository wurde geändert.

## Vorab: Prüfpunkte 1, 5 und Nicht-Leerheit

* **Prüfpunkt 1 (leere Hypothesen):** Keine Hypothese ist unerfüllbar. Auffällig ist eine ungenutzte Hypothese:
  `kurze_strafe_schliesst_nicht_aus` (Fund 4.1). Ohne benannte Instanz bleiben `alter_waehrend_der_dienstzeit`,
  `hoechstens_fuenf_verhandlungen` und `verworfen_keine_belastung` (Fund 4.5); `kurze_strafe_schliesst_nicht_aus` hat
  gar keine Instanz (Fund 3.7). Bei den übrigen tragen Beispiele die Hypothesen implizit (`ergebnis_beispiele`,
  `befreiung_beispiele`, `lesarten_beispiel`, `fall_*`).
* **Prüfpunkt 5 (Entscheidungsfunktionen):** `Ergebnis` (berufbar, nichtBerufbar, offen) und `Befreiung` (keinAntrag,
  befreit, nichtBefreit, offen) sind vollständig erreicht. `Gericht`, `WeiteresViertel`, `Rolle` und `Ruege` sind
  erreicht, bei `Ruege.abweichung` aber nur mit `.ja` (Fund 3.6). Nicht erreicht sind die Hindernis-Konstruktoren
  `keinStaatsbuerger`, `zuJung`, `zuAlt`, `verurteilung` (Fund 3.1), fünf von sechs `Stellung`-Konstruktoren (3.4),
  `Vorbringen.sonstiges` sowie `Uneinbringlich.ersatzfreiheitsstrafe` (4.7).

## Funde

### Klasse 1: Aussage falsch oder über das Gesetz irreführend

**1.1 `GSchG/Berufung.lean`, Dateikopf „## Befunde“, erster Punkt („Die Altersgrenzen gelten nur am 1. Jänner …“).**
Der Satz „wer am 2. Jänner 2002 geboren ist, kann ab 2027 Laienrichter sein, wer am 2. Jänner 2002 geboren ist, nicht“
liest sich als Aussage über alle Jahreslisten. `alter_grenzen` und `alter_grenzen_scharf` prüfen nur das erste Jahr 2027.
Für die Listen mit dem ersten Jahr 2029 erfüllt dieselbe Person § 1 Abs 2 (sie ist am 1. Jänner 2029 26 Jahre alt; das
Modell gibt dafür `alterPasst ⟨2002, 1, 2⟩ 2029 = true`, die Auswertung wurde nicht eigens gemessen, folgt aber aus der
Definition). Der Befund ist also für 2027 richtig und sonst falsch.
Fix: „… für das erste Jahr 2027 nicht“ schreiben und den Gegenfall für die Liste 2029 als eigenes Beispiel in
`alter_grenzen` aufnehmen.

**1.2 `GSchG/Berufung.lean`, `verurteilungSchliesstAus` (Wirkung auf `kurze_strafe_schliesst_nicht_aus`).**
Die Funktion liefert für eine lebenslange Verurteilung mit null Tagen `false`, also „nicht ausgeschlossen“. Gemessen:
`verurteilungSchliesstAus 0 [{ rechtskraft := 0, lebenslang := true }] = false`. Nach dem Modul `TilgG/Tilgungsfrist.lean`
(§ 5 Abs 1 TilgG: lebenslange Freiheitsstrafe wird nie getilgt) ist die Auskunft dann nicht beschränkt, und § 2 Z 3 schließt
aus. Der Satz `kurze_strafe_schliesst_nicht_aus` verhindert den Fehler nur durch die Hypothese `_hl : v.lebenslang = false`.
Die Funktion selbst, die im Docstring als Umsetzung von § 2 Z 3 mit § 6 TilgG beschrieben ist, dokumentiert den Fehler
nicht. Die Hypothese stützt sich außerdem auf eine offene Stelle des TilgG-Moduls (dort „offener Punkt“).
Fix: In `verurteilungSchliesstAus` den Fall `v.lebenslang = true` ausdrücklich behandeln (ausschließen) und im Docstring
nennen. Dann die Hypothese `_hl` streichen und `verurteilungSchliesstAus 12 [{ rechtskraft := 0, lebenslang := true }] = true`
als Beispiel aufnehmen. Bis dahin muss der Docstring der Funktion die Einschränkung nennen.

### Klasse 2: Prosa stärker als Statement, Definition als Befund verkauft, verdeckte Annahme

**2.1 `Berufung.lean`, `verdaechtiger_nie_ausgeschlossen`, Befund „Verdächtige sind nach § 2 Z 4 nie ausgeschlossen“.**
Das Statement folgt aus `Strafverfahren.schliesstAus` allein (`simp`), und der Docstring sagt das auch („ausgewiesen“).
Der Dateikopf führt es aber als Befund. Fix: im Befund „(ausgewiesen: Definition)“ ergänzen oder den Punkt aus den Befunden
streichen. Die Lesart, dass Verdächtige nach § 2 Z 4 nicht erfasst sind, ist eine Auslegung von § 48 Abs 1 StPO und gehört
dann in die Annahmen.

**2.2 `Berufung.lean`, `feststehend_schlaegt_offen` und `berufbar_iff`, Befund „Feststehend schlägt offen“.**
Beide folgen aus `bewerte` durch Fallunterscheidung über `mangel`; der Docstring ist nicht als „ausgewiesen“ markiert.
„Feststehend schlägt offen“ ist eine Designentscheidung des Modells (Kernlogik-Regel), keine Rechtsaussage. Fix: Markierung
„ausgewiesen (Designentscheidung)“ und der Befund stützt sich auf das Beispiel `ergebnis_beispiele`.

**2.3 `Berufung.lean`, `bewerte_monoton_exakt` und `befreiung_monoton_exakt`, Befund „monoton und exakt“.**
Das sind Eigenschaften der Auswertungsfunktion für die Schnittstelle `Verfeinerbar`, keine Rechtsaussagen. Fix: als
„Schnittstellensatz (ausgewiesen)“ kennzeichnen und aus den Befunden nehmen.

**2.4 `Berufung.lean`, `enthebungsantrag_frist` („Grenze (§ 15 Abs 2)“).**
Das Statement ist ein `if`-Ausdruck, der ausgerechnet wird. Außerdem ist „feststehend schlägt offen“ im Docstring
falsch angewandt: Die Frist ist eine Tatsache (`vorBeginnDerVernehmung : Bool`), keine Wertung. Fix: Satz als
ausgewiesen markieren und den Docstring auf „Tatsache vor Wertung“ umstellen.

**2.5 `Berufung.lean`, `rs0119077_ruege`, Befund „Zweifel tragen den Enthebungsantrag, nicht die Nichtigkeit“.**
Die fünf Konjunkte sind Zeilen der Funktionen `enthebungsantrag` und `ruegeTraegt` (per `decide`). Der Docstring nennt
den Satz „Rechtsprechungssatz“ und zugleich „ausgewiesen“; im Befund steht er als Befund. Zudem verspricht der Docstring
„Auch das feststehende Fehlen einer persönlichen Voraussetzung trägt ihn nicht“. Das Statement verbindet das nicht:
`ruegeTraegt .zuUnrechtInDerListe = .nein` ist eine Konstruktorzeile, und `ergebnis richterin 2027 = .nichtBerufbar` steht
daneben, ohne dass ein Modell-Schritt vom einen zum anderen führt.
Fix: Entweder eine Funktion einführen, die aus einem feststehenden Hindernis den Rügegrund ableitet, und darauf beweisen,
oder den Docstring auf die beiden Einzelaussagen beschränken.

**2.6 `Berufung.lean`, `befreiungsdauer_grenze` („Grenze beidseitig (§ 4 Einleitung)“).**
`befreiungsdauerZulaessig` wird von keiner Entscheidung verwendet. `befreiung` gibt `.befreit` ohne Dauer zurück, obwohl
der Docstring von `Befreiung.befreit` „höchstens … zwei Jahre“ nennt. Der Satz prüft also eine Hilfsfunktion, während das
Modell die Begrenzung nicht durchsetzt. Fix: Befreiung um die Dauer erweitern (Ergebnis mit Zeitraum) oder den Satz als
„Hilfsfunktion ohne Wirkung auf `befreiung`“ kennzeichnen und die Grenze aus dem Befund streichen.

**2.7 `Berufung.lean`, `verworfen_keine_belastung` („Rechtsprechungssatz“).**
Der Satz verallgemeinert den VwGH-Befund „für sich allein“ (Docstring von `Vorbringen.verworfen`) auf beliebige Listen
(„gleich wie viele es sind“). Das ist ein Kombinationsschluss, den der VwGH nicht ausspricht. Nach der Wortlautregel des
Projekts ist er als Analogie oder Lehrmeinung zu kennzeichnen. Fix: Label auf „Modellannahme (Analogie)“ ändern und im
Befund „für sich allein verworfen; zusammen nicht geprüft“ schreiben, bis ein Beleg vorliegt.

**2.8 `Berufung.lean`, `vwgh_99_10_0048_alleinerziehend` („Rechtsprechungssatz“), Befund zu allein Erziehenden.**
Der Satz ist eine Anwendung, und der Dateikopf sagt das. Der Wortlaut des VwGH (über die Materialien) lautet nur, dass
allein Erziehende sich „berufen können“. Die Aussage „ist auf Antrag zu befreien“ und die Grenze am 14. Geburtstag des
Kindes (aus § 21 Abs 2 ABGB) sind Schlüsse des Modells. Das Label „Rechtsprechungssatz“ passt nicht, weil der Satz nicht
über das Hinausgehen der Quelle belegt ist. Fix: Label „Anwendung“, Docstring „können sich berufen; das Modell wertet
das als Belastung“. Dasselbe gilt für Fund 2.9.

**2.9 `Fragen/Schoeffen.lean`, `frage_alleinerziehend`, Antwort „Ja, auf Antrag“.**
Die Antwort gibt die Anwendung aus 2.8 als Rechtsauskunft aus, ohne dass im Antworttext steht, dass die Aussage vom Modell
abhängt. Der Dateikopf nennt die Annahmen, die Antwort selbst nicht vollständig. Fix: „Nach dem Modell (Anwendung von VwGH
99/10/0048, Annahme: keine Unterstützung) wäre das ein Befreiungsgrund; die Behörde und das Gericht entscheiden im Einzelfall.“

**2.10 `Berufung.lean`, `lageAus` und `richterin`; Kernlogik-Regel aus AGENTS 3.2.**
`lageAus` setzt `vorigeListenGedient := false` und `gefaehrdung := .nein` in einer Definition, die nicht `muster` oder
`beispiel` heißt. `richterin` setzt `zustandHindert := .nein` und `spracheHindert := .nein` ebenso. Die Regel verbietet
`.nein` als Voreinstellung außerhalb von `muster`/`beispiel`; die Annahmen stehen nur im Docstring. Fix: `lageAus` in
`belastungsLage` oder `beispielLage` umbenennen, die Gefährdung als Parameter führen (oder mit `.offen` beginnen), und bei
`richterin` den Namen `beispielRichterin` verwenden.

**2.11 `Listen.lean`, `geschworene_viermal`, Befund „Beim Geschworenengericht genügt das Vierfache“.**
Der Satz folgt aus den Konstanten `laienrichter` (8 und 2) durch `omega`; das Vierfache ist 8 : 2. Der eigentliche Befund
liegt im Gegenbeispiel `viermal_nicht_minimal`. Fix: `geschworene_viermal` als ausgewiesen markieren; im Befund das
Gegenbeispiel vorne nennen.

**2.12 `Listen.lean`, `fortsetzung_ohne_obergrenze`, Befund „Fünf Tage begrenzen die Heranziehung“.**
Der Docstring markiert den Satz selbst als „ausgewiesen: folgt aus der Definition“, der Dateikopf führt ihn als Befund.
Die beiden Parameter `_listeAbgelaufen` und `_tageBisher` werden von `mussFortsetzen` ignoriert, der Satz quantifiziert also
über Argumente, die keine Wirkung haben. Fix: im Befund den Hinweis „ausgewiesen“ und „Parameter wirkungslos“ aufnehmen.

**2.13 `Listen.lean`, `jahreswechsel`, Prosa „Die Fortsetzung zählt nicht zu den fünf geplanten Tagen (Lesart, `fuenf_tage_grenzen`)“.**
Der Satz prüft `heranziehungZulaessig false [⟨3, 8⟩] = true` und `mussFortsetzen true false true 3 = true` getrennt. Die
Aussage, dass die Fortsetzung nicht in die Fünf-Tage-Grenze eingeht, steht nirgends als Satz; `⟨3, 8⟩` ist eine eigene
Heranziehung, keine Fortsetzung. Fix: entweder eine Funktion, die Fortsetzungstage aus der Zählung ausnimmt, und ein Satz
dazu, oder die Prosa auf „Ergebnis: Heranziehung zu drei Tagen zulässig, Fortsetzung verpflichtend“ kürzen.

**2.14 `Listen.lean`, `rs0122934_beginn_entscheidet`, drittes Konjunkt `∀ a1 a2 b, massgeblicheDienstliste a1 b = … a2 b`.**
Das ist `rfl` auf die Definition, die `_anfall` nicht verwendet; der Docstring sagt das („ausgewiesen“). Der Satz steht aber
unter „Rechtsprechungssatz“, und der RS-Wortlaut „stets jene Dienstliste … die für den Zeitpunkt des Beginns … gilt“ ist
nur mit dem Fall (Dezember 2006, April 2007, zweites Viertel 2007) belegt. Fix: Drittes Konjunkt aus dem RS-Satz nehmen,
als ausgewiesen gesondert führen.

**2.15 `Listen.lean`, Befund „Die Entscheidungsfrist rückt vor, nie nach hinten“ (`entscheidungsfrist_werktag`, `entscheidungsfrist_lage`).**
Beide folgen durch Auspacken von `entscheidungsfristEnde` (Wochentagsfallunterscheidung). Der Befund wird nur durch die
Beispiele `entscheidungsfrist_beispiele` (2024 bis 2026) und `entscheidungsfrist_vs_avg` zu einem Befund. Fix: die
Ausweisung kennzeichnen; im Befund die Beispiele und den Vergleich mit § 33 Abs 2 AVG voranstellen.

### Klasse 3: fehlende Seite einer Grenze, unerreichtes Ergebnis, überlebende wichtige Mutante

**3.1 `Berufung.lean`, `hindernisse` und `ergebnis`: Hindernis-Konstruktoren `keinStaatsbuerger`, `zuJung`, `zuAlt`, `verurteilung` werden von keinem Statement erreicht.**
Die Altersgrenzen werden nur über `alterPasst` geprüft, nicht über `ergebnis`. Mutante: Die Klausel
`(if hoechstalterErreicht … then [.zuAlt] else []) ++` durch `[] ++` ersetzt, kompiliert nicht; die Fehlermeldung
zeigt einen Beweis mit dem Fall „Höchstalter erreicht“ (vermutlich `berufbar_dann_in_auslosung`). Ein Beispiel über
`hindernisse` hätte den Fehler ohne Beweisbruch erkannt. Fix: in `ergebnis_beispiele` ergänzen (alle
Beispiele geprüft, siehe Pins): `hindernisse { muster with geburt := ⟨2002, 1, 2⟩ } 2027 = [.zuJung]`,
`hindernisse { muster with geburt := ⟨1961, 12, 31⟩ } 2027 = [.zuAlt]`, `hindernisse { muster with staatsbuerger := false } 2027 = [.keinStaatsbuerger]`,
`hindernisse { muster with unbeschraenkteVerurteilung := true } 2027 = [.verurteilung]`.

**3.2 `Berufung.lean`, `bewerte`, Zweig `| .ja, _ => .nichtBerufbar` (§ 2 Z 1).**
Kein Beispiel setzt `zustandHindert := .ja`. Mutante `| .ja, _ => .offen` kompiliert nicht, sondern bricht den Beweis
von `bewerte_monoton_exakt`. Fix: `ergebnis { muster with zustandHindert := .ja, spracheHindert := .nein } 2027 = .nichtBerufbar`
(geprüft) in `ergebnis_beispiele` aufnehmen.

**3.3 `Berufung.lean`, `inAuslosung`: kein Statement mit Ergebnis `false`.**
Nur `= true` steht in `berufbar_dann_in_auslosung` und `auslosung_nicht_hinreichend`. Der Ausschluss wegen Hauptwohnsitz,
Staatsbürgerschaft oder Alter ist ungeprüft. Gemessen (geprüft): `inAuslosung { muster with hauptwohnsitzInland := false } 2027 = false`
und `inAuslosung { muster with geburt := ⟨2002, 1, 2⟩ } 2027 = false`. Eine Mutante, die den Hauptwohnsitz streicht, wurde nicht
kompiliert; sie würde den Beweis von `berufbar_dann_in_auslosung` brechen, nicht ein Beispiel. Fix: beide Beispiele aufnehmen.

**3.4 `Berufung.lean`, `Stellung`: fünf von sechs Konstruktoren (`bundespraesident`, `regierungOderGesetzgebung`,
`rechnungshofOderVolksanwalt`, `geistlich`, `innenOderJustiz`) kommen in keinem Statement vor.**
Der Docstring von `innenOderJustiz` sagt, eine Bezirkshauptmannschaft sei keine nachgeordnete Bundesdienststelle und
ihre Bediensteten fielen nicht unter Z 6. Diese Abgrenzung wird nirgends geprüft, weil es keinen Konstruktor für die
Bezirkshauptmannschaft gibt. Fix: einen Konstruktor `bezirksbehoerde` einführen mit dem Satz „kein Hindernis“, oder
die Abgrenzung unter „Nicht modelliert“ führen.

**3.5 `Berufung.lean`, `Vorbringen.beitrag` für `.unverzichtbar`: nur `.offen` ist geprüft.**
Mutante `| .unverzichtbar _ => .offen` kompiliert (überlebt). Fix: `befreiung (lageAus [.unverzichtbar .ja]) = .befreit` und
`befreiung (lageAus [.unverzichtbar .nein]) = .nichtBefreit` (beide geprüft) aufnehmen. `Vorbringen.sonstiges` wird in
keinem Statement verwendet; ebenfalls aufnehmen oder aus dem Typ streichen.

**3.6 `Berufung.lean`, `ruegeTraegt (.abweichung w)`: nur `w = .ja` ist geprüft.**
Mutante `| .abweichung _ => .ja` kompiliert (überlebt). Fix: `ruegeTraegt (.abweichung .nein) = .nein` (geprüft) in
`rs0119077_ruege` aufnehmen.

**3.7 `Berufung.lean`, `kurze_strafe_schliesst_nicht_aus` und die Grenze bei 90 Tagen.**
Der Satz hat keine Instanz (Nicht-Leerheit), und die Gegenseite der Grenze fehlt in den Theoremen: Eine unbedingte
Freiheitsstrafe von 120 Tagen schließt aus (`verurteilungSchliesstAus 0 [{ rechtskraft := 0, freiheitTage := 120, unbedingt := true }] = true`,
per `#eval` geprüft; die Grenze bei 90 ist damit nur im Satz, nicht im Beispiel beidseitig). `bedingte_strafe_grenze` prüft eine
andere Verurteilung. Fix: das Beispiel für die Gegenseite aufnehmen und ein konkretes Beispiel für `kurze_strafe_schliesst_nicht_aus`
bilden (etwa eine Verurteilung mit Rechtskraft 0 und 30 unbedingten Tagen, Auskunft beschränkt, Ergebnis `false`).

**3.8 `Berufung.lean`, Verbindung von `Person.unbeschraenkteVerurteilung` zu `verurteilungSchliesstAus`.**
Der Befund „kurze Strafen schließen nicht aus“ gilt nur für die Hilfsfunktion. `hindernisse` nimmt das Tatsachenfeld
`unbeschraenkteVerurteilung`, das frei gesetzt werden kann; eine Person mit einer kurzen Strafe und `unbeschraenkteVerurteilung := true`
ist nichtBerufbar. Kein Satz verbindet beides. Fix: das Feld durch eine Liste von Verurteilungen ersetzen, die über
`verurteilungSchliesstAus` ausgewertet wird, oder den Befund auf die Funktion beschränken.

**3.9 `Listen.lean`, `vorlageRechtzeitig`: die Vorlage in einem früheren Jahr ist nicht geprüft.**
Mutante `decide (d.jahr < jahrDerAuslosung) || …` durch `false || …` ersetzt kompiliert (überlebt). Fix:
`vorlageRechtzeitig 2026 ⟨2025, 12, 1⟩ = true` und `vorlageRechtzeitig 2026 ⟨2027, 1, 1⟩ = false` (beide geprüft) in `vorlage_grenze`.

**3.10 `Listen.lean`, `einspruchRechtzeitig`: der erste Tag der Auflage wird als Einspruchstag nie geprüft.**
Mutante `decide (beginn + 1 ≤ einspruch)` kompiliert (überlebt). Fix: `einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 1) = true`
(geprüft) in `auflage_grenzen`.

**3.11 Mutanten mit Ergebnis nur über Beweisbruch oder Rechnung.**
Gefangen, aber nur durch Beweisbruch und ohne Beispiel: `bewerte` (`.ja`-Zweig), Hindernis `zuAlt`. Gefangen durch Rechnung
(nicht kompiliert, Beispiele vorhanden): Wien-Quote vertauscht (`wien_doppelt_beispiel`), Befreiungsdauer `< 24` statt
`≤ 24` (`befreiungsdauer_grenze`), Ordnungsstrafe `< 100000` (`ordnungsstrafe_grenze`), Geschworene mit sieben statt acht
(`hauptdienstliste_grenzen`), Auflage `+ 6` statt `+ 7` (`auflage_grenzen`), `mussFortsetzen` ohne `!urteilGefaellt`
(`fortsetzung_ohne_obergrenze`). Keine dieser Mutanten überlebt.

### Klasse 4: geringfügig

**4.1 `Berufung.lean`, `kurze_strafe_schliesst_nicht_aus`, Docstring „Die Annahme … ist nötig, weil …“ und „Der Beweis braucht sie nicht“.**
Die Hypothese `_hl` wird nicht benutzt. Richtig ist: Sie ist eine Einschränkung auf den Rechtsstand (siehe 1.2), keine
Beweisvoraussetzung. Fix: Wortlaut so ändern („Die Annahme ist eine Rechtsstandsbeschränkung, keine Beweisvoraussetzung“),
oder die Hypothese nach Fund 1.2 streichen.

**4.2 `Berufung.lean`, `alter_waehrend_der_dienstzeit`, Befund „jede berufbare Person ist mindestens 25 und höchstens 66“.**
Das Statement spricht von `alterPasst`, nicht von `ergebnis = .berufbar`. Die Brücke (berufbar → alterPasst) liegt in
`berufbar_iff` und `hindernisse`, ist aber nicht als Satz formuliert. Fix: Satz mit `ergebnis p jahr = .berufbar → …` ergänzen.

**4.3 `Listen.lean`, `entscheidungsfrist_werktag`: quantifiziert über alle Jahre, der Docstring sagt „für Jahre ab 2000“.**
Der Beweis gilt für alle Jahre des Modells, die Wochentagsberechnung (`toTag`) ist aber nur ab 2000 kalendarisch belegt.
Fix: Docstring so fassen, dass die Aussage über das Modell gilt; oder `2000 ≤ jahr` als Hypothese aufnehmen.

**4.4 `Listen.lean`, `wien_doppelt`: die untere Schranke „mindestens das Doppelte“ ist nicht als Gleichheit belegt.**
Fix: `auszulosen false 200 = 1 ∧ auszulosen true 200 = 2` als Beispiel aufnehmen (beide Seiten der Schranke erreicht).

**4.5 Nicht-Leerheit nur implizit: `alter_waehrend_der_dienstzeit`, `hoechstens_fuenf_verhandlungen`, `verworfen_keine_belastung`.**
Keine benannte Instanz. Fix: je ein Beispiel (etwa `hoechstens_fuenf_verhandlungen` mit fünf Heranziehungen zu je einem Tag).

**4.6 `Listen.lean`, `einspruchsfrist_mindestens` und Befund „Fristen beidseitig“.**
Der Satz gibt nur die untere Grenze (mindestens 14 Tage). Die obere Grenze steht nur im Beispiel mit Wochenende.
Fix: den Befund „beidseitig“ für den Einspruch auf „Beispiele“ umstellen oder eine Gegenseite (Einspruch am 15. Tag
ohne Verschiebung ist nicht rechtzeitig) aufnehmen.

**4.7 `Listen.lean`, `Uneinbringlich.ersatzfreiheitsstrafe` und `beiUneinbringlichkeit`.**
Der Konstruktor wird nie erreicht; `beiUneinbringlichkeit` ist eine Konstante. Fix: Konstruktor streichen oder als
Gegenbeispiel-Typ führen. `Fragen/Schoeffen.lean`, `frage_ordnungsstrafe`, stützt die Antwort auf diese Konstante; besser
auf den Wortlaut des § 16 Abs 1 Satz 3 als Annahme.

**4.8 `Fragen/Schoeffen.lean`, `frage_vierundsechzig`, Antwort „am 1. Jänner 2027 ist die Person noch 64“.**
Das Statement prüft nur `alterPasst`. Fix: `Grundlagen.Datum.lebensalter ⟨1962, 3, 10⟩ ⟨2027, 1, 1⟩ = 64` ergänzen.

**4.9 `Listen.lean`, `mussFortsetzen`, `fortsetzung_ohne_obergrenze`: Parameter mit Unterstrich.**
Die Argumente werden nicht gelesen, das Statement ist für sie trivial. Kosmetisch; siehe auch 2.12.

## Erledigung

Jeder Fund wurde zuerst gegen Code und Quelle geprüft.

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben (Klarstellung): Der Befund sagte „ab 2027 … nicht“, gemeint war die Liste 2027/2028; jetzt „erst für die Listen ab 2029“, und `alter_grenzen` beweist `alterPasst ⟨2002, 1, 2⟩ 2029 = true`. |
| 1.2 | Behoben: `verurteilungSchliesstAus` schließt bei lebenslanger Strafe aus; `lebenslang_schliesst_aus` mit Beispiel; die Annahme in `kurze_strafe_schliesst_nicht_aus` wird im Beweis gebraucht. |
| 2.1 | Behoben: Befund mit „ausgewiesen: folgt aus der Definition“. |
| 2.2 | Behoben: `feststehend_schlaegt_offen` und `berufbar_iff` „ausgewiesen: folgt aus `bewerte`“; Befund als Aufbau des Modells gekennzeichnet. |
| 2.3 | Behoben: Befund nennt die Monotonie- und Exaktheitssätze Sätze der Schnittstelle `Verfeinerbar`, keine Aussage über das Gesetz. Die Sätze bleiben (AGENTS 3.2 verlangt sie). |
| 2.4 | Behoben: `enthebungsantrag_frist` ausgewiesen, Docstring „Tatsache vor Wertung“. |
| 2.5 | Behoben: Docstring von `rs0119077_ruege` stellt die beiden Aussagen nebeneinander statt einer Ableitung; Befund ausgewiesen. |
| 2.6 | Behoben: `befreiungsdauer_grenze` ausgewiesen als Hilfsfunktion ohne Wirkung auf `befreiung`. |
| 2.7 | Behoben: `verworfen_keine_belastung` als Lesart gekennzeichnet (Häufung), mit Beispiel. |
| 2.8 | Behoben: `vwgh_99_10_0048_alleinerziehend` als Anwendung (kein Rechtsprechungssatz), „können sich berufen“. |
| 2.9 | Behoben: Antwort „Ja, im Modell auf Antrag … ob die Unterstützung ausreicht, ist im Einzelfall zu werten“. |
| 2.10 | Behoben: `lageAus` heißt `beispielLage`, `richterin` heißt `beispielRichterin`; die Annahmen stehen im Docstring und bei jedem Satz. Es sind keine Voreinstellungen eines Eingabetyps. |
| 2.11 | Behoben: `geschworene_viermal` ausgewiesen (folgt aus 8 gegen 2), auch im Befund. |
| 2.12 | Behoben: Befund nennt `fortsetzung_ohne_obergrenze` ausgewiesen; die wirkungslosen Parameter sind Absicht (der Satz zeigt, dass sie nichts ändern) und im Docstring von `mussFortsetzen` genannt. |
| 2.13 | Behoben: Docstring von `jahreswechsel` sagt, dass die Zählung eine Lesart in `heranziehungZulaessig` ist; der Satz ist ausgewiesen. |
| 2.14 | Behoben: Das dritte Glied von `rs0122934_beginn_entscheidet` ist im Docstring gesondert als ausgewiesen genannt. |
| 2.15 | Nicht geändert: `entscheidungsfrist_werktag` gilt für alle Jahre (∀), über die Wochentagsrechnung; das ist mehr als das Auspacken eines Beispiels. Der Docstring sagt jetzt genau, wofür die Tageszählung belegt ist (4.3). |
| 3.1 | Behoben: `ergebnis_beispiele` mit `zuJung`, `zuAlt`, `keinStaatsbuerger`, `verurteilung`. |
| 3.2 | Behoben: Beispiel mit `zustandHindert := .ja`. |
| 3.3 | Behoben: zwei Beispiele `inAuslosung … = false`. |
| 3.4 | Nicht geändert: Die `Stellung` gibt der Aufrufer an; die Bezirkshauptmannschaft ist keine Stellung, ihr Docstring nennt den Schluss jetzt als Schluss. Die übrigen Konstruktoren entsprechen je einer Ziffer des § 3 und werden über `hindernisse` gleich behandelt (`auslosung_nicht_hinreichend` zeigt Z 5). |
| 3.5 | Behoben: neuer Satz `vorbringen_wertungen` (unverzichtbar `ja`/`nein`/`offen`, sonstiges). |
| 3.6 | Behoben: `ruegeTraegt (.abweichung .nein) = .nein` in `rs0119077_ruege`. |
| 3.7 | Behoben: `kurze_strafe_beispiele` (30 Tage unbedingt: nicht ausgeschlossen; 120 Tage unbedingt: ausgeschlossen). |
| 3.8 | Nicht geändert, offengelegt: Befund nennt, dass „kurze Strafen“ für die Funktion gilt und die `Person` die Verurteilung als Tatsache führt (Annahme 3). |
| 3.9 | Behoben: `vorlage_grenze` mit Vorjahr und Folgejahr. |
| 3.10 | Behoben: `auflage_grenzen` mit Einspruch am ersten Tag. |
| 3.11 | Keine Änderung nötig (gefangene Mutanten). |
| 4.1 | Behoben mit 1.2. |
| 4.2 | Nicht geändert: Die Brücke berufbar → `alterPasst` liegt in `berufbar_dann_in_auslosung`; der Befund spricht jetzt von „wer die Altersgrenzen erfüllt“ (`site/befunde.md`). |
| 4.3 | Behoben: Docstring von `entscheidungsfrist_werktag`. |
| 4.4 | Behoben: `wien_doppelt_beispiel` mit 200 Personen (1 gegen 2). |
| 4.5 | Teilweise: Beispiele zu `verworfen_keine_belastung` und `kurze_strafe_schliesst_nicht_aus` ergänzt; `alter_waehrend_der_dienstzeit` hat `alter_grenzen_scharf`, `hoechstens_fuenf_verhandlungen` hat `fuenf_tage_grenzen` als Beispiele. |
| 4.6 | Behoben: Befund „der Einspruch … endet nie früher als am 14. Tag, das Ende zeigen Beispiele“. |
| 4.7 | Nicht geändert: Der Konstruktor `ersatzfreiheitsstrafe` benennt, was § 16 Abs 1 Satz 3 ausschließt; die Antwort der Frage zitiert jetzt den Wortlaut. |
| 4.8 | Behoben: `frage_vierundsechzig` mit 64 am 1. 1. 2027. |
| 4.9 | Siehe 2.12. |

## Empfehlung

Die Klasse-1-Funde (1.1, 1.2) betreffen die Aussage über das Gesetz und sollten vor dem nächsten Befund-Update korrigiert
werden. Klasse 2 betrifft vor allem die Kennzeichnung „ausgewiesen“ und die Labels „Rechtsprechungssatz“; das ist ohne
Änderung am Beweis machbar. Klasse 3 ist mit den geprüften Beispielen aus den Funden 3.1 bis 3.10 vollständig zu schließen.

Keine Rechtsauskunft. Siehe README.
