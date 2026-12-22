# Review: Grundverkehr Salzburg, Steiermark, Vorarlberg (S.GVG 2023, Stmk. GVG, VGVG)

Keine Rechtsauskunft. Siehe README. Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.2.

## Umfang

Gelesen und gegen den Zwischenspeicher `.ris-cache/` (Normtexte, keine Abfrage beim RIS) geprüft:

* `AustrianLawLean/SbgGVG/Genehmigung.lean` gegen `LSB40029593` (§ 7), `LSB40029594` (§ 8), `LSB40029595` (§ 9), `LSB40029596` (§ 10): alle Zitate, `Art`, `Geschaeft`, `zustimmungspflichtTatbestand`, `zustimmungspflicht`, `Pruefung`, `ueberwindbar`, `nichtUeberwindbar`, `versagt`, `zustimmung`, `wirksam`, alle Sätze und Beispiele.
* `AustrianLawLean/StmkGVG/Genehmigung.lean` gegen `LST40031121` bis `LST40031124` (§§ 5 bis 8): alle Zitate, Definitionen, Sätze, Beispiele, `antragsfrist` gegen `Grundlagen/Fristende.lean` und `Grundlagen/Datum.lean`.
* `AustrianLawLean/VGVG/Genehmigung.lean` gegen `LVB40037547`, `LVB40037549`, `LVB40037550`, `LVB40037551` (§§ 4, 6, 7, 8) und § 2 Abs 7 (`LVB40037546`, nur der Begriff „Ausländer“).
* `AustrianLawLean/Fragen/GrundverkehrDrei.lean`: alle neun Fragen mit Antworten.

Nicht verifiziert: Es wurde weder gebaut noch `lake` ausgeführt; die Kleene-Auswertungen der `decide`-Beispiele sind von Hand nachgerechnet, ob ein Beweis im Kernel durchgeht, ist nicht geprüft. Nicht gelesen: § 1 Abs 2, § 6 S.GVG, § 7 Abs 2 Z 2 bis 15 S.GVG, § 8a, § 6 Abs 2 und Abs 3 sowie § 8 Abs 2 und 3 Stmk., § 5 und § 15a VGVG, Rechtsprechung (die Behauptung „0 Treffer“ wurde nicht nachgeprüft). Alle wörtlichen Zitate der Modulköpfe stehen im Normtext (Stichprobe über jede Fundstelle; Auslassungen sind mit „(Auszug)“ oder […] gekennzeichnet).

## Befunde

### Klasse 1: falsches Recht oder falsches Ergebnis

**1.1 `VGVG/Genehmigung.lean`, `auslaenderPflicht`, Fall `.gebrauchWohnungBestand`: Wohnbedarf-Ausnahme zu weit.** § 7 Abs 1 lit c VGVG: „das Gebrauchsrecht, Fruchtnießungsrecht, Wohnungsrecht und Bestandrecht an Grundstücken, ausgenommen das Bestandrecht an Räumlichkeiten, die ständig zur Deckung eines ganzjährig gegebenen Wohnungsbedarfs des Rechtserwerbers und seiner Familienangehörigen dienen“. Die Ausnahme steht nur beim Bestandrecht. Das Modell fasst vier Rechte in einem Konstruktor zusammen und liefert `!a.wohnbedarf`; ein Ausländer, der ein Wohnungsrecht oder Fruchtgenussrecht für den eigenen Wohnbedarf erwirbt, erscheint damit als genehmigungsfrei, nach dem Wortlaut braucht er die Genehmigung. Der Docstring „Lit c und d entfallen beim Wohnbedarf“ gibt lit c falsch wieder (bei lit d, „sonstige Rechte“, gilt die Ausnahme dagegen für alle).

**1.2 `VGVG/Genehmigung.lean`, `ferienZulaessig`, `beispiel_ferien`: Abs 3 an die falsche Größe geknüpft.** § 6 Abs 3: „Erfolgt ein Rechtserwerb nach § 4 Abs. 1 zu Ferienzwecken, darf er überdies nur genehmigt werden, wenn …“. Maßgeblich ist der Zweck (Ferienzwecke), nicht das Recht aus lit e. Das Modell prüft nur bei `Recht4.ferien`; `ferienZulaessig .eigentum nein = ja` (Beispiel `beispiel_ferien`, Docstring „andere Rechte nicht“) behauptet, dass ein Eigentumserwerb zu Ferienzwecken keine raumplanungsrechtliche Zulässigkeit braucht. Das widerspricht dem Wortlaut, und `ja` für den Fall, den der Text erfasst, ist zugleich der Umkehrschluss aus Schweigen des Modells. Nötig: Eingabe „zu Ferienzwecken“, nicht `Recht4`.

**1.3 `Fragen/GrundverkehrDrei.lean`, `frage_vbg_pfand`: Antwort „Offen“ trägt den Fall der Frage nicht.** Frage: das Pfandrecht wird zugunsten einer Bank „nur vorgemerkt“ (Kreditinstitut, nur Vormerkung). Dafür liefern Lesart A (`!(ki && nurVormerkung)`) und Lesart B (`!(ki || nurVormerkung)`) beide `false` (keine Genehmigungspflicht); die Lesarten unterscheiden sich erst bei Kreditinstitut ohne bloße Vormerkung. Der Satz `frage_vbg_pfand` beweist deshalb auch einen anderen Sachverhalt (`pfandBeispiel`: `nurVormerkung := false`) als die Frage stellt. Die Antwort „Offen“ ist für den gefragten Fall falsch, im Modell lautet sie „nein“ nach beiden Lesarten. Außerdem betrifft § 7 nur den Erwerb durch Ausländer; die Frage nennt das nicht.

**1.4 `Fragen/GrundverkehrDrei.lean`, `frage_sbg_offen`, mit `SbgGVG/Genehmigung.lean`, `wirksam`: Wirksamkeit ist nicht Zustimmungsfähigkeit.** § 7 Abs 1: Rechtsgeschäfte „bedürfen zu ihrer vollen Wirksamkeit der Zustimmung der Grundverkehrsbehörde“. Hat die Behörde noch nicht entschieden, ist die Zustimmung (noch) nicht erteilt; die Antwort „weder wirksam noch unwirksam“ gibt das nicht wieder. Das Modell fragt nur, ob die Voraussetzungen des § 8 erfüllt wären, und nennt das „wirksam“ (`wirksam = zustimmung p`, kein Feld „Zustimmung erteilt“). Außerdem ist die Fundstelle „(§ 9 Abs 2)“ falsch: im Beispiel `beispielOffen` sind alle Versagungsgründe `nein`, die Offenheit kommt aus § 8 Abs 1 lit a und lit b (Ziel und öffentliches Interesse offen), nicht aus § 9 Abs 2.

**1.5 `Fragen/GrundverkehrDrei.lean`, `frage_vbg_wohnbedarf`: falsche Litera.** Die Frage betrifft das Mieten einer Wohnung, also ein Bestandrecht an Räumlichkeiten (§ 7 Abs 1 lit c). Die Antwort zitiert lit d („sonstige Rechte“) und das Modell nimmt den Konstruktor `.nutzungRaeume` (lit d). Das Ergebnis „nein“ stimmt, die Fundstelle nicht.

### Klasse 2: Prosa oder Satz behauptet mehr, als das Modell zeigt, oder eine Lesart steht als Recht da

**2.1 `SbgGVG/Genehmigung.lean`, `zustimmung`, `wirksam`: „nur … wenn“ als Erteilung gelesen.** § 8 Abs 1: „darf nur erteilt werden, wenn …“. Das nennt notwendige Bedingungen; sind sie erfüllt, ist die Zustimmung nicht schon erteilt. Der Docstring von `zustimmung` („Die Zustimmung wird erteilt“) und `beispiel_erteilt` sagen mehr. Name und Docstring sollten „Voraussetzungen erfüllt“ lauten (vgl. `voraussetzung6` in VGVG, das es richtig benennt).

**2.2 `StmkGVG/Genehmigung.lean`, Befund `familienausnahme_nur_eigentum` und `beispiel_verpachtung_familie`: Lesart als Ergebnis.** § 6 Abs 1 Z 5: Genehmigung nicht erforderlich, wenn die Grundstücke „übertragen werden: a) zwischen Ehegatten …“. Ob „übertragen“ die Einräumung von Fruchtnießung, die Verpachtung (Z 4) oder sonstige Überlassungen (Z 5) einschließt, sagt der Text nicht. Das Modul nennt das im Kopf „Lesart“, der Befund formuliert aber als Rechtsfolge „eine Verpachtung unter Verwandten bleibt genehmigungspflichtig“, und `familienausnahme` schließt auch `fruchtnuss` und `sonstige` aus (im Kopf nicht genannt). Die Regel zu offenen Lesarten verlangt `.offen` oder eine Eingabe mit Voreinstellung `.offen`; ein Satz, der den Unterschied zeigt, ist nicht vorhanden. Zugleich gilt Z 7 (Kleinfläche) für alle Arten, Z 5 nur für `eigentum`: innerhalb derselben Aufzählung wird die Reichweite ungleich gelesen.

**2.3 `StmkGVG/Genehmigung.lean`, `verpachtung_braucht_beides`, `ausnahme_schliesst_pflicht_aus`: Namen und Docstrings halten nicht, was bewiesen ist.** `verpachtung_braucht_beides` („verlangt beides: mehr als 2 ha und mehr als 20 Jahre“) beweist nur den Flächenteil (`flaecheM2 ≤ 20000`); die Dauer wird nur im Beispiel `beispiel_pacht_grenzen` geprüft. `ausnahme_schliesst_pflicht_aus` („Die Ausnahmen nach § 6 …“) beweist nur für `familienausnahme`, nicht für die Kleinflächenausnahme.

**2.4 `StmkGVG/Genehmigung.lean`, `beispiel_geeigneter_landwirt`, `abs1Z1`: Beispiel erreicht die Klausel nicht.** Beispiel (`landwirt := nein`) scheitert, weil Z 1 die Eigenschaft Landwirt verlangt (`und p.landwirt …` ergibt `nein`), nicht wegen des „jedenfalls“-Satzes des zweiten Halbsatzes. Der Teilausdruck `und (nicht p.landwirt) p.geeigneterLandwirtAufgetreten` ist in `abs1Z1` wirkungslos (bei `landwirt = ja` ist er `nein`, bei `landwirt = nein` ist `abs1Z1` ohnehin `nein`). Der Docstring „Widerspruch, Abs 1 Z 1 scheitert“ behauptet eine Wirkung, die das Modell nicht hat; ein Satz mit `f … true = f … false` für `geeigneterLandwirtAufgetreten` wäre die Gegenprobe.

**2.5 `StmkGVG/Genehmigung.lean`, `wesentlich`, `beispiel_wesentlich_drittel`: Scheinfunktion.** § 8 Abs 5 wird als `wesentlich` modelliert und im Kopf und Befund angeführt, aber weder `abs4` noch `genehmigung` rufen sie auf; § 8 Abs 4 (wesentliche Bedeutung für den Betrieb des Pächters) steckt vollständig in der Eingabe `pachtZusicherung`. Der Befund `beispiel_wesentlich_drittel` zeigt eine Rechnung, die im Ergebnis der Genehmigung nichts bewirkt.

**2.6 `VGVG/Genehmigung.lean`, Befund `ausschluss_macht_nein`: allgemeiner formuliert als bewiesen.** Der Befund nennt „etwa Großgrundbesitz, Umgehung“; der Satz beweist nur `grossgrundOderJagd = ja`. Für die anderen Felder (`entzug`, `ueberhoehterPreis`, `bewirtschaftungNichtGesichert`, `agrarverfahren`, `umgehung`, `landwirtVorrang`) steht kein Beweis; eine Mutation, die `umgehung` aus `ausschluss` entfernt, bricht keinen Satz und kein Beispiel. Ebenso steht im Befund `ohne_ausschluss_nicht_ja` die Hypothese `weitereGruende = offen` nicht im Text.

**2.7 `VGVG/Genehmigung.lean`, `genehmigungspflichtLandwirt`, `Recht4`, `frage_vbg_nachbar`: Identität als Modell.** `genehmigungspflichtLandwirt landForstlich := landForstlich` liest `Recht4` nicht; `frage_vbg_nachbar : genehmigungspflichtLandwirt true = true` beweist nur `true = true`. § 4 Abs 1 lit d („das Pachtrecht an landwirtschaftlichen Betrieben“) und § 4 Abs 2 (Pacht von Grundstücken nur nach Verordnung) werden dadurch nicht unterschieden; der Docstring „jeder der Erwerbe lit a bis e braucht die Genehmigung“ stimmt für das Verzeichnis, ist aber der Text, kein Modell. `Recht4` wird nur in `ferienZulaessig` gelesen.

**2.8 `SbgGVG/Genehmigung.lean`, Befund `oi_hebt_ueberwindbar` und `oi_offen_laesst_offen`: „nur“ ohne Beweis.** Der Befund sagt, ein überwindbarer Grund werde „nur durch ein festgestelltes öffentliches Interesse aufgehoben“. Bewiesen ist die Richtung „öffentliches Interesse `ja` und nichts Nicht-Überwindbares ⇒ nicht versagt“; die Rückrichtung („nur“) steht in keinem Satz (der Grund ist auch dann `nein`, wenn er selbst `nein` ist).

### Klasse 3: fest verdrahtete Lesart, fehlende Grenze, nicht gekennzeichnete Vereinfachung

**3.1 `SbgGVG/Genehmigung.lean`, `Pruefung`, `ueberwindbar`: Z 3 fehlt, Z 2 ist Sammelwertung.** § 9 Abs 1 Z 3 („die im Zuge einer Zusammenlegung oder Flurbereinigung erzielte günstige Flurverfassung ohne stichhaltigen Grund wieder zerstört wird“) hat kein Feld und steht auch unter „Nicht modelliert“ nicht (dort „Z 2 bis 5“, `Pruefung` kennt aber nur Z 2, 4, 5); ohne Eingabe gilt der Grund still als nicht gegeben (`muster` liefert `ja`). § 9 Abs 2 nennt Z 3 ausdrücklich als überwindbar. `restteile` (Z 2) fasst zwei Merkmale zusammen („nicht mehr ausreichen“ und Erhaltung „im Interesse der Land- und Forstwirtschaft … vorteilhaft“); die Regel verlangt eine Wertung je Merkmal.

**3.2 `SbgGVG/Genehmigung.lean`, `zustimmungspflichtTatbestand`, `Art.bestandOderNutzung`: Ausnahmen der Z 4 nicht abgebildet.** § 7 Abs 1 Z 4: „mit Ausnahme von Geh-, Fahr-, Bringungs-, Seil- und Leitungsrechten und der Dienstbarkeit der Schiabfahrt“ steht im Kopf zitiert, wird im Modell aber nicht unterschieden und fehlt unter „Nicht modelliert“. Ebenso ist „Fläche“ die Grundstücksfläche (`flaecheM2`), der Text meint die Fläche, an der das Recht besteht (nicht geprüft, ob das gleich ist).

**3.3 `SbgGVG/Genehmigung.lean`, `zustimmung`: Reichweite von „und kein Versagungsgrund“.** § 8 Abs 1 lit b endet mit „und kein Versagungsgrund gemäß § 9 vorliegt“; ob das auch lit a erfasst, sagt der Satzbau nicht. Das Modell nimmt `nicht (versagt p)` für beide (wegen § 9 Abs 1 „ist … zu versagen“ nachvollziehbar), nennt das aber nicht als Lesart; die Lesarten im Kopf behandeln nur § 9 Abs 2 und das öffentliche Interesse. Außerdem verbindet `oeffentlichesInteresse` zwei Merkmale (Bestehen und Überwiegen, „und wird als überwiegend beurteilt“).

**3.4 `StmkGVG/Genehmigung.lean`, `Geschaeft.pachtdauerMonate`, `genehmigungspflichtTatbestand`: Dauer in Monaten.** „Mehr als 20 Jahre“ ist erfüllt bei 20 Jahren und einem Tag; Monate unterscheiden das nicht (240 Monate plus einen Tag gelten als nicht genehmigungspflichtig). Die Regel verlangt die kleinste Einheit, die der Text unterscheidet (Tage), oder die ausdrückliche Annahme im Kopf (steht dort nicht).

**3.5 `StmkGVG/Genehmigung.lean`, `abs1` und `keinWiderspruch`: Alternative ohne Satz, Sammelwertung.** Die Lesart „Z 1 oder Z 2“ ist im Kopf genannt, aber kein Satz zeigt den Unterschied zur Lesart „Z 1 und Z 2“. `keinWiderspruch` fasst das Interesse am Bauernstand und das am gesunden Grundbesitz zusammen; Z 1 nennt beide mit „oder“, Z 2 nur das zweite.

**3.6 `StmkGVG/Genehmigung.lean`, `pachtZusicherung`, `abs4`: Sammelwertung.** § 8 Abs 4 nennt vier Voraussetzungen (zehn Jahre Pacht im selben Betrieb, wesentliche Bedeutung, schriftliche Zusicherung von zehn Jahren, Erklärung des Pächters) und das Nichtvorliegen von Abs 1 bis 3. Das Modell trägt alles in einer Wertung und prüft von Abs 1 bis 3 nur Abs 1 (Abs 2 und 3 sind „jedenfalls“-Sätze innerhalb Abs 1, das ist vertretbar, aber nicht begründet).

**3.7 `VGVG/Genehmigung.lean`, `grundVoraussetzung`, `wohnsitzInFrage`: zweiter Zweig verdrahtet, Rechtsfrage als `Bool`.** § 6 Abs 1 lit a: „… oder, soweit ein solches nicht in Frage kommt, er der Erhaltung … nicht widerspricht“. Ob im zweiten Zweig die Bewirtschaftung im Betrieb (`selbstBewirtschaftet`) wegfällt und das Bauernstandsinteresse bleibt, ist offen; das Modell liest `bauernstandInteresse ∧ nichtWiderspruchGesund` ohne Kennzeichnung. „soweit ein solches nicht in Frage kommt“ ist eine Wertung, das Modell macht daraus ein `Bool`-Argument.

**3.8 `VGVG/Genehmigung.lean`, `grundVoraussetzung`: lit c als Alternative.** § 6 Abs 1 nennt lit a bis c ohne „oder“ oder „und“. Der Kopf begründet die Lesart („Die Gliederung ‚im Falle …‘ trägt das“) nur für lit a gegenüber lit b; dass lit c an die Stelle von lit a oder lit b treten kann, folgt daraus nicht. Kein Satz zeigt den Unterschied.

**3.9 `VGVG/Genehmigung.lean`, `Pruefung.weitereGruende`, `voraussetzung6`: erfundene Voraussetzung.** § 6 Abs 2 zählt Beispiele auf, in denen die Voraussetzungen des Abs 1 nicht erfüllt sind. Ein weiterer Grund wäre Nichterfüllung von Abs 1 selbst, die `grundVoraussetzung` schon misst. `voraussetzung6 = ja` verlangt dennoch `weitereGruende = nein`; das ist eine zusätzliche Voraussetzung, die der Text nicht nennt (als Lesart ausgewiesen, aber nicht begründet).

**3.10 `VGVG/Genehmigung.lean`, `auslaenderPflicht`, `.beteiligung`: Grundvermögen in Vorarlberg fehlt, Jahre als Monate.** § 7 Abs 1 lit e: „dies gilt nur für Gesellschaften mit Grundvermögen in Vorarlberg, dessen überwiegender Teil … vor weniger als fünf Jahren erworben wurde“. Es gibt kein Feld für „Grundvermögen in Vorarlberg“; `monateSeitErwerb := 0` ergibt `true` auch ohne Grundvermögen. Fünf Jahre als 60 Monate verschiebt die Grenze um Tage (vgl. 3.4). Das Wort „sofern dies dazu führt“ (Beteiligung führt zu überwiegender Beteiligung von Ausländern) ist als Zustand `ueberwiegendAuslaender` statt als Veränderung gelesen; im Kopf steht nichts davon.

**3.11 `VGVG/Genehmigung.lean`, `auslaender8`, Parameter `staatsvertrag`: Wertung als `Bool`, „soweit“ als alles oder nichts.** § 8 Abs 2: „Der Abs. 1 ist nicht anzuwenden, soweit staatsvertragliche Verpflichtungen entgegenstehen.“ „Entgegenstehen“ ist eine Wertung und „soweit“ bedeutet teilweise Anwendung; das Modell hat ein `Bool` und gibt bei `true` für ganz Abs 1 `none`.

### Klasse 4: Wortlaut und Kleinigkeiten

**4.1 `SbgGVG/Genehmigung.lean`, Modultabelle:** „(Zustimmung, Versagung, Bewirtschaftung)“ und Titel „§§ 7 bis 10“: § 10 ist nur zitiert, die Bewirtschaftungsverpflichtung ist unter „Nicht modelliert“ ausgeschlossen. Titel und Tabelle sollten „§§ 7 bis 9“ lauten.

**4.2 `StmkGVG/Genehmigung.lean`, `muster`:** Der Docstring „Eine Vorlage mit allen Wertungen `nein`, außer der Landwirtin oder dem Landwirt (ja)“ stimmt nicht: `ordnungsgemaess` und `keinWiderspruch` sind ebenfalls `ja`.

**4.3 `StmkGVG/Genehmigung.lean`, `familienausnahme_nur_eigentum`:** Der Docstring „Eine Übertragung zwischen Ehegatten ist nie Verpachtung und kann nur über die Familienausnahme frei sein“ ist unklar und im zweiten Teil falsch (die Kleinflächenausnahme befreit ebenfalls).

**4.4 `StmkGVG/Genehmigung.lean`, „Nicht modelliert“ und Abkürzung:** „§ 5 Abs 1 Z 1 bis 3 und Z 5 … nicht modelliert“ widerspricht dem Code (Z 1, 2, 5 sind als `Art` modelliert, nur Z 3 nicht). „StGVG“ ist keine amtliche Kurzbezeichnung (RIS-Kurztitel „GVG Stmk 1993“, so auch die Lvwg-Fundstelle im Kopf).

**4.5 `StmkGVG/Genehmigung.lean`, `wesentlich`:** Die untere Grenze „mindestens 2 Hektar“ hat kein Beispiel auf der Seite 19 999 m²; es fehlt der erste Wert, der nicht mehr passt.

**4.6 `VGVG/Genehmigung.lean`, `auslaender8`:** Die Parameternamen `staatspolitisch` und `kulturell` sagen nicht, was `ja` bedeutet (richtig: staatspolitische Interessen nicht beeinträchtigt, Interesse besteht).

**4.7 `Fragen/GrundverkehrDrei.lean`, `frage_vbg_nachbar`:** „landwirtschaftlich gewidmeten Acker“: Maßgeblich ist, ob das Grundstück land- oder forstwirtschaftlich im Sinn des § 2 VGVG ist, nicht die Widmung.

## Was geprüft und in Ordnung war

* Schwellen und Richtung: S.GVG 5 000 m² „mehr als 0,5 ha“ (`>`), Stmk 20 000 m² „übersteigt“ (`>`), 240 Monate „mehr als“ (`>`), 3 000 m² „nicht überschreiten“ (`≤`), „mindestens 2 Hektar“ (`≥`), „mehr als 1/3“ (`3 * g > b`), „vor weniger als fünf Jahren“ (`< 60`); die Grenzbeispiele treffen beide Seiten (außer 4.5).
* Frist § 7 Abs 1 Stmk: Baustein `rechtzeitigMitOderOhneVerschiebung` und `Datum.plusMonate` (Klemmregel) sind der vorgesehene Weg; 10. 4. 2027 ist ein Samstag, 11. 4. ein Sonntag, 12. 4. ein Montag (kein Feiertag); `ja`, `offen`, `nein` der drei Beispiele stimmen mit dem Baustein überein. Kein eigener `Tag + n`.
* Kleene-Logik von `versagt`, `zustimmung`, `abs1`, `abs4`, `voraussetzung6` und der Beispiele `beispiel_offen_wirksam`, `beispiel_landwirt_offen`, `beispiel_pachtausnahme`, `beispiel_weitere_offen` von Hand nachgerechnet: stimmt; feststehend schlägt offen (`ausschluss_macht_nein`).
* Strukturfelder `Pruefung` haben nur die Voreinstellung `.offen`, `Geschaeft`/`Auslaender` haben keine Tatsachen-Defaults.
* Pfandrecht lit f: Lesart A und B sind richtig aus dem Satzbau abgeleitet und als Lesarten gekennzeichnet; `pfand_lesarten_verschieden` zeigt den Unterschied an einem Fall.
* § 9 Abs 2 S.GVG: Z 1 lit d und e sowie Z 7 sind im Wortlaut nicht genannt, das Modell führt sie richtig als nicht überwindbar.

Schlussurteil: 5 Klasse 1, 8 Klasse 2, 11 Klasse 3, 7 Klasse 4.

## Erledigung

Stand nach der Überarbeitung (Dateien und Deklarationen wie im Review). Die Zahlen sind die des Schlussurteils
(5 Klasse 1, 8 Klasse 2, 11 Klasse 3, 7 Klasse 4). Nicht beantwortete Punkte stehen in `PR.md` unter „Offene Punkte“.

| Fund | Erledigung |
|---|---|
| VGVG `auslaenderPflicht`, lit c: Wohnbedarf nur beim Bestandrecht | behoben: Typ `Recht7.bestand` eingeführt, `gebrauchWohnungBestand` ohne Ausnahme; Satz `bestand_wohnbedarf_frei` |
| VGVG `ferienZulaessig`: Zweck statt Art des Rechts | behoben: Eingabe `zuFerienzwecken : Bool`; `beispiel_ferien` angepasst |
| Fragen `frage_vbg_pfand` falsches Beispiel | behoben: Frage beschreibt jetzt die Bank, die das Pfandrecht einverleibt; Lesart A verlangt die Genehmigung, Lesart B nicht (Antwort Offen) |
| `wirksam` verwechselt Voraussetzungen mit Erteilung | behoben: `wirksam g erteilt`, `erteilt` ist die Entscheidung der Behörde (Eingabe); Frage angepasst, Offen aus fehlender Erteilung (§ 7 Abs 1) |
| Frage `frage_vbg_wohnbedarf`: Miete ist Bestandrecht | behoben: Frage nutzt `wohnungMiete` (lit c) |
| S.GVG § 9 Abs 1 Z 3 fehlte | behoben: Feld `flurverfassung`, überwindbar nach § 9 Abs 2 |
| Stmk `abs4` ruft `wesentlich` nicht auf | offen: Zusicherung bleibt Eingabe; `wesentlich` ist als Satzfunktion geführt, nicht verdrahtet (Dateikopf sagt es) |
| `genehmigungspflichtLandwirt` als Identität | Dokumentiert als ausgewiesen; Liste der Rechte im Typ `Recht4` |
| Stmk Pachtdauer in Monaten | nicht geändert: Monate sind die kleinste Einheit des Textes („mehr als 20 Jahre“); Grenze beidseitig belegt |
| VGVG Lesarten (lit a zweiter Zweig, lit c als Alternative, `weitereGruende`, Staatsvertrag als Bool) | als Lesart im Dateikopf geführt; nicht weiter zerlegt |
| Nicht geprüfte Behauptungen (Vwgh-Trefferzahl, S.GVG § 7 Abs 2 Z 2–15, Stmk § 8a und § 6 Abs 2) | offen; in Dateikopf und `PR.md` als nicht gelesen markiert |
| Kleene-Ergebnisse und `decide`-Beispiele nur von Hand gerechnet | erledigt: alle Beispiele von Lean geprüft (Modul baut mit `--wfail`) |
