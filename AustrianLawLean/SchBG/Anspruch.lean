import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SchBG.Hoehe

/-!
# Schülerbeihilfe: Anspruch dem Grunde nach (§§ 1, 1a, 2, 3, 9, 11, 11a, 14 SchBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`). Art. II § 1 (`NOR12128485`), § 1a (`NOR40202727`), § 1b (`NOR40197035`), § 2 (`NOR40153546`), § 3
(`NOR40173383`), § 9 (`NOR40247490`), § 11 (`NOR40247492`), § 11a (`NOR40247493`), § 14 (`NOR40153551`).
Historisch zum Vergleich: § 3 in der Fassung BGBl. Nr. 640/1994 (`NOR12125568`, Fassung vom 1. Juni 1998).

Zitate:
* **§ 1 Abs 1 SchBG:** „Schülerbeihilfen im Sinne dieses Bundesgesetzes sind: 1. die Schulbeihilfe (§ 9), 2. die
  besondere Schulbeihilfe (§ 10), 3. die Heimbeihilfe (§ 11), 4. die Fahrtkostenbeihilfe (§ 11a) und 5. die
  außerordentliche Unterstützung (§ 20a).“
* **§ 1a SchBG:** „Zur Gewährung von Schülerbeihilfen sind nach Maßgabe dieses Bundesgesetzes anspruchsberechtigt:
  1. österreichische Staatsbürger, 2. Staatsbürger von Vertragsparteien des Übereinkommens zur Schaffung des
  Europäischen Wirtschaftsraumes (EWR) und von Vertragsparteien des Vertrages zur Gründung der Europäischen
  Gemeinschaft sowie Drittstaatsangehörige, soweit es sich aus diesen Übereinkommen ergibt, 3. nicht vom
  Anwendungsbereich der Z 1 und 2 erfasste Schüler, wenn zumindest ein Elternteil in Österreich durch wenigstens
  fünf Jahre einkommensteuerpflichtig war und in Österreich den Mittelpunkt seiner Lebensbeziehungen hatte, und 4.
  Flüchtlinge im Sinne des Artikels 1 des Abkommens über die Rechtsstellung der Flüchtlinge“ […]
* **§ 1b Abs 4 SchBG:** „Schüler, die nur wegen mangelnder Kenntnis der Unterrichtssprache (§ 3 Abs. 1 lit. b
  des Schulunterrichtsgesetzes, BGBl. Nr. 472/1986, oder gleichartige Bestimmung) oder wegen Zulassung zur
  Ablegung einer Einstufungsprüfung (§ 3 Abs. 6 des Schulunterrichtsgesetzes oder gleichartige Bestimmung) oder
  wegen der Zulassung zur Ablegung einer Aufnahmsprüfung (§ 29 Abs. 5 des Schulunterrichtsgesetzes oder
  gleichartige Bestimmung) als außerordentliche Schüler aufgenommen wurden, sind ordentlichen Schülern
  gleichgestellt.“
* **§ 2 SchBG:** „Voraussetzung für die Gewährung von Schulbeihilfen und Heimbeihilfen (einschließlich
  Fahrtkostenbeihilfen) ist außer den in §§ 1a, 9, 11 und 11a genannten Bedingungen, dass der Schüler 1. bedürftig
  ist und 2. den Schulbesuch, für den Schülerbeihilfe beantragt wird, vor Vollendung des 35. Lebensjahres begonnen
  hat; diese Altersgrenze erhöht sich für Selbsterhalter im Sinne des § 12 Abs. 2 Z 2 und 3 a) um ein weiteres Jahr
  für jedes volle Jahr, in dem sie sich länger als vier Jahre zur Gänze selbst erhalten haben, sowie b) um die
  Hälfte der Zeit, die sie Kinder auf Grund einer gesetzlichen Verpflichtung bis zum vollendeten zweiten Lebensjahr
  gepflegt und erzogen haben, höchstens jedoch um insgesamt fünf Jahre.“
* **§ 3 Abs 1 SchBG:** „Maßgebend für die Bedürftigkeit im Sinne dieses Bundesgesetzes sind 1. Einkommen 2.
  Familienstand und 3. Familiengröße des Schülers, seiner Eltern und seines Ehegatten oder eingetragenen Partners.“
* **§ 3 Abs 6 Satz 1 SchBG:** „Einkünfte aus Erwerbstätigkeit eines Schülers sowie seines Ehegatten oder
  eingetragenen Partners sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten
  Zuerkennung von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe) die Berufstätigkeit zur Aufnahme
  oder Intensivierung des Schulbesuches für mindestens ein Jahr aufgegeben wurde.“
* **§ 3 Abs 6 Satz 1 SchBG, Fassung BGBl. Nr. 640/1994 (historisch):** „Einkünfte aus Erwerbstätigkeit eines
  Schülers sowie seines Ehegatten sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten
  Zuerkennung von Schulbeihilfe die Berufstätigkeit zur Aufnahme oder Intensivierung des Schulbesuches für
  mindestens ein Jahr aufgegeben wurde.“
* **§ 9 Abs 1 SchBG:** „Schulbeihilfe gebührt nach Maßgabe dieses Bundesgesetzes für den Besuch einer mittleren
  oder höheren Schule ab der 10. Schulstufe oder von in Semester gegliederten Sonderformen als ordentlicher Schüler
  oder einer Schule für medizinische Assistenzberufe im Rahmen einer Ausbildung in der medizinischen
  Fachassistenz.“
* **§ 11 Abs 1 SchBG (Auszug):** „Heimbeihilfe gebührt nach Maßgabe dieses Bundesgesetzes für den Besuch einer
  Polytechnischen Schule, einer Sonderschule oder einer mittleren oder höheren Schule ab der 9. Schulstufe als
  ordentlicher Schüler sowie für den Besuch einer in § 9 Abs. 1 genannten Schule als ordentlicher Schüler, wenn der
  Schulbesuch außerhalb des Wohnortes der Eltern erfolgt, weil 1. dieser Wohnort vom Schulort soweit entfernt ist,
  daß der tägliche Hin- und Rückweg nicht zumutbar ist und die Aufnahme in eine gleichartige öffentliche Schule,
  bei der der Hin- und Rückweg zumutbar wäre, nicht möglich war, oder“ […]
* **§ 11a Abs 1 SchBG:** „Bezieher von Heimbeihilfen haben Anspruch auf eine Fahrtkostenbeihilfe von 142 Euro
  (Anm. 1) .“ (ab 1. September 2026: 178 Euro, siehe `SchBG/Hoehe.lean`)
* **§ 14 Abs 1 und 4 SchBG:** „Anträge auf Gewährung von Beihilfen können jederzeit eingebracht werden. Die
  Fahrtkostenbeihilfe gemäß § 11a bedarf keines besonderen Antrages.“ […] „(4) Unvollständige Anträge sind zur
  Ergänzung zurückzustellen; bis zum Ablauf des Unterrichtsjahres nicht ergänzte Anträge gelten als
  zurückgezogen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

* **2411 d.B. XXIV. GP** (Regierungsvorlage zu BGBl. I Nr. 154/2013, die § 2 neu fasste), Erläuterungen „Zu Z 3
  (§ 2)“: „Hinaufsetzen der Altersgrenze von 30 bzw. max. 35 auf 35 bzw. max. 40 Jahre.“ Im Gesetzestext der
  Vorlage steht „höchstens jedoch um insgesamt fünf Jahre“ nach lit. b auf der Ebene der Z 2, nicht in lit. b. Beides
  trägt die Lesart, dass die fünf Jahre für lit. a und b zusammen gelten (`erhoehungHalbmonate`,
  `altersgrenze_hoechstens_vierzig`). Quelle: parlament.gv.at.

## Rechtsprechung

* **VwGH 18. 1. 1999, 98/10/0380** (ECLI:AT:VWGH:1999:1998100380.X01), zur Fassung BGBl. Nr. 640/1994: „Das
  Erfordernis der Aufgabe der Berufstätigkeit als Voraussetzung für die Nichtheranziehung von Einkünften eines
  Schülers sowie seines Ehegatten gemäß § 3 Abs 6 Schülerbeihilfengesetz idF der Nov BGBl 1994/640 ist nicht auf
  eine Aufgabe der Berufstätigkeit des Schülers allein beschränkt. Vielmehr sind die Einkünfte aus der
  Erwerbstätigkeit des Ehegatten nur dann nicht zur Beurteilung der Bedürftigkeit heranzuziehen, wenn (auch) der
  Ehegatte die Berufstätigkeit aufgegeben hat“. Dazu X02: Ein Schüler, „der selbst nie über eigenes Einkommen
  verfügt hat, dessen Ehegatte aber Einkünfte bezieht“, muss sich „diese Einkünfte des Ehegatten bei der Berechnung
  des Anspruches auf Schülerbeihilfe anrechnen lassen“. Das geht über den Wortlaut hinaus, der offen lässt, wessen
  Berufstätigkeit aufgegeben sein muss: **Rechtsprechungssatz** `vwgh_ehegatte_muss_selbst_aufgeben`. Der erste Satz
  von § 3 Abs 6 ist seither nur um den eingetragenen Partner und die Heimbeihilfe ergänzt; dass der Rechtssatz für
  die geltende Fassung weiter gilt, ist eine **Anwendung**.
* **VwGH 18. 4. 1994, 92/10/0434** (ECLI:AT:VWGH:1994:1992100434.X02): „Es entspricht dem Konzept des SchBeihG -
  insbesondere § 12 Abs 5 Z 1 SchBeihG -, als eines der Kriterien der Bedürftigkeit des Schülers - im Wege der
  Berücksichtigung des zumutbaren Unterhaltes - das Einkommen der Eltern heranzuziehen.“ Quelle für die Lesart,
  dass die Bedürftigkeit nach § 2 Z 1 an der Rechnung des § 12 hängt (siehe `SchBG/Hoehe.lean`).
* **BVwG 24. 3. 2026, W277 2316443-1** (ECLI:AT:BVWG:2026:W277.2316443.1.00, Verwaltungsgericht): „Entscheidendes
  Element hierbei ist, dass die Erwerbstätigkeit zur Aufnahme (oder Intensivierung) des Schulbesuchs aufgegeben
  werden muss.“ Wer aus gesundheitlichen Gründen schon über ein Jahr vor dem Schulbesuch aufgehört hat, fällt nicht
  unter § 3 Abs 6. Im Modell ist der Zweck der Aufgabe deshalb ein eigenes Merkmal (`zurAufnahmeDesSchulbesuchs`).
* **BVwG 14. 10. 2025, W203 2309164-1** (ECLI:AT:BVWG:2025:W203.2309164.1.00, Verwaltungsgericht) zu § 11 Abs 1:
  Seit BGBl. I 54/1999 gebührt Heimbeihilfe, „wenn der Schulbesuch außerhalb des Wohnortes der Eltern erfolgt“;
  früher musste die Schülerin außerhalb des Wohnortes der Eltern wohnen. „Damit wurde der Normtext nach Ansicht
  des Bundesverwaltungsgerichts inhaltlich (und nicht nur sprachlich) verändert.“ Das Gericht ließ die Revision
  zu, weil Rechtsprechung des VwGH zur geltenden Fassung fehlt. Im fortgesetzten Verfahren (**BVwG 21. 5. 2026,
  W203 2309164-2**, ECLI:AT:BVWG:2026:W203.2309164.2.00) war der Weg zumutbar; abgestellt wurde auf die
  öffentlichen Verkehrsmittel; nach den Durchführungsrichtlinien des Ministeriums von 2014 (S. 15, so zitiert in
  der Entscheidung; ein Erlass, der Gerichte nicht bindet) gilt eine Dauer von „durchschnittlich mehr als zwei
  Stunden“ als nicht zumutbar, und „für die Zumutbarkeitsprüfung“ sei „ausschließlich die reine Fahrtzeit
  maßgeblich“. Dafür zieht das Gericht, weil höchstgerichtliche Entscheidungen fehlen, „als Auslegungshilfe die
  Judikatur zur Frage der Auswärtigkeit von Studierenden nach dem Studienförderungsgesetz“ heran (eine Analogie
  des Gerichts). Das Modell fragt ebenfalls nicht danach, wo die Schülerin wohnt: Der auswärtige Schulbesuch ist
  eine `Wertung` (Feld `auswaerts`), für Z 1 gebildet mit `auswaertsNachZ1` aus der Wertung, ob der Weg
  unzumutbar ist, und der Tatsache, ob eine nähere Schule möglich war; Zwei-Stunden-Grenze und reine Fahrtzeit sind nicht
  modelliert. Zur Frage, ob „ab der 9. Schulstufe“ auch für die Sonderschule gilt (Annahme 3), sagt keine der
  sechs Entscheidungen des BVwG, die die Abfrage nach der Norm § 11 liefert, etwas (die vier hier nicht
  zitierten gelesen auf der RIS-Webseite am 11. 12. 2026; W277 2316443-1 oben, W128 2235160-2 in
  `SchBG/Hoehe.lean`).
* Abfragen: `ris.py judikatur "SchBeihG 1983 §2" --gericht Vwgh` (11 Treffer zu älteren Fassungen, zehn zur
  Bedürftigkeit nach § 2 Abs 1 Z 1, einer, 96/10/0108, zu § 2 Abs 1 Z 3 alter Fassung), `"SchBeihG 1983 §9"` und `"SchBeihG 1983 §11"` beim VwGH (0 Treffer), Volltext
  „Schülerbeihilfengesetz“ beim VwGH (2 Treffer, 98/10/0380).

## Befunde

* **Schulbeihilfe erst ab der 10. Schulstufe, Heimbeihilfe schon ab der 9. (`schulstufe_grenzen`):** Wer in der
  9. Schulstufe (etwa im ersten Jahr einer HAK) auswärts wohnt, kann Heimbeihilfe, aber keine Schulbeihilfe
  bekommen; in der Polytechnischen Schule gibt es nie Schulbeihilfe (`poly_nur_heim`).
* **Altersgrenze 35, höchstens 40 (`altersgrenze_beidseitig`, `altersgrenze_hoechstens_vierzig`):** Für jeden
  Selbsterhalter liegt die Grenze bei höchstens 40 Jahren, gleich wie lange er sich selbst erhalten und Kinder
  betreut hat. Ohne Selbsterhalt bleibt sie bei 35 Jahren, auch mit Kindern (`kinder_ohne_selbsterhalt`).
* **Der Ehegatte muss selbst aufgeben (`vwgh_ehegatte_muss_selbst_aufgeben`):** Gibt nur die Schülerin ihren Beruf
  auf, zählen die Einkünfte ihres Ehemanns weiter (VwGH 98/10/0380 zur Fassung 1994, Rechtsprechungssatz; für die
  geltende Fassung Anwendung). Der Lean-Satz entfaltet nur die Umsetzung in `einkuenfteZaehlen` (ausgewiesen).
* **Fahrtkostenbeihilfe nur mit Heimbeihilfe (`fahrtkosten_nur_mit_heim`, ausgewiesen):** ohne Heimbeihilfe
  keine Fahrtkostenbeihilfe; sie braucht keinen eigenen Antrag (§ 14 Abs 1 Satz 2).
* **Ein feststehender Mangel schlägt jede offene Wertung (`grund_feststehender_mangel`,
  `grund_heim_ohne_schule`):** Für jeden Antrag gilt: Ist der Schüler weder ordentlicher Schüler noch nach § 1b
  Abs 4 gleichgestellt oder hat er den Schulbesuch nach der Altersgrenze begonnen, steht keine Beihilfe zu, auch
  wenn Anspruchsberechtigung, auswärtiger Schulbesuch und Bedürftigkeit offen sind; berechtigt die Schule nicht zur
  Heimbeihilfe, gibt es weder Heim- noch Fahrtkostenbeihilfe.
* **§ 1a Z 3 fängt auf (`z3_faengt_auf`):** Wer nach Z 2 nicht berechtigt ist, kann es über einen Elternteil sein,
  der fünf Jahre in Österreich einkommensteuerpflichtig war.

**Annahmen (Lesarten):** (1) Alter und Zeiten in ganzen Monaten; die Altersgrenze gilt als eingehalten, wenn das
Alter bei Beginn des Schulbesuchs in vollendeten Monaten unter der Grenze liegt. Die Hälfte der Pflegezeit nach
§ 2 Z 2 lit. b wird in halben Monaten exakt gerechnet (Vergleich verdoppelt). Die fünf Jahre gelten für lit. a und
b zusammen (Materialien oben). (2) „Bedürftig“ (§ 2 Z 1) ist eine `Wertung`; aus der Rechnung in
`SchBG/Hoehe.lean` folgt sie mit `beduerftigNachRechnung`. Die Zumutbarkeit des Schulwegs (§ 11 Abs 1 Z 1) und der
Zweck der Berufsaufgabe (§ 3 Abs 6) sind `Wertung`en. (3) § 11 Abs 1: „ab der 9. Schulstufe“ gilt für alle drei
Schularten des ersten Satzteils (auch die Sonderschule), und die Bedingung „wenn der Schulbesuch außerhalb des
Wohnortes der Eltern erfolgt“ gilt für beide Satzteile. Der Satzbau lässt auch zu, sie nur auf die Schulen nach § 9
Abs 1 zu beziehen; das Modell folgt (eigene Lesart; Materialien zur Novelle BGBl. I 54/1999 gibt es nach BVwG
W203 2309164-1 nicht) dem Zweck der Heimbeihilfe und § 12 Abs 9 Z 4 („wenn die Voraussetzungen des
§ 11 Abs. 1 zutreffen“ meint dort den auswärtigen Schulbesuch). (4) § 1a Z 2: Der Vorbehalt „soweit es sich aus
diesen Übereinkommen ergibt“ gilt im Modell auch für EWR- und EU-Staatsbürger (eine `Wertung`); der Satzbau lässt
auch zu, ihn nur auf Drittstaatsangehörige zu beziehen. § 24a nennt als durch § 1a Z 2 umgesetzt auch die
Richtlinie 2004/38/EG über das Recht der Unionsbürger, sich im Hoheitsgebiet der Mitgliedstaaten frei zu bewegen und
aufzuhalten; was daraus für die Frage folgt, ist nicht geprüft (Wertung `offen`, wo nicht entschieden). (5) Der
Besuch „als ordentlicher Schüler“ (oder nach § 1b Abs 4 gleichgestellt) ist für jede Schulart verlangt, auch für die
Schule für medizinische Assistenzberufe, bei der § 9 Abs 1 die Worte nach dem Satzbau nicht ausdrücklich wiederholt;
§ 11 Abs 1 sagt „für den Besuch einer in § 9 Abs. 1 genannten Schule als ordentlicher Schüler“
(`grund_feststehender_mangel`).

## Nicht modelliert

* § 1b (welche Schulen als mittlere und höhere Schulen gelten, Mindeststundenzahl, Privatschulen, Semester und
  Module); die Gleichstellung außerordentlicher Schüler nach § 1b Abs 4 ist kein eigenes Merkmal (das Feld
  `ordentlicherSchueler` ist für sie mit `true` zu belegen), § 11 Abs 1 Z 3 und 4 (Forstfachschule, Pflicht zum Schülerheim),
  Halb- und Vollwaisen beim Wohnort (§ 11 Abs 1 letzter Satz).
* Was „zur Gänze selbst erhalten“ heißt (§ 12 Abs 2 Z 2 und 3) und die Anrechnung von Präsenz-, Ausbildungs- und
  Zivildienst: Eingaben.
* § 1a Z 2 („soweit es sich aus diesen Übereinkommen ergibt“): Eingabe als `Wertung`; Z 3 als Tatsache.
* Verfahren (§§ 13 bis 16), Meldungen (§ 19), Minderung nach Schätzung (§ 20), Rückzahlung (§ 21), Gebührenfreiheit
  (§ 22), Strafbestimmung (§ 23), Schulversuche zur neuen Oberstufe (§ 23b), Schlussbestimmungen (§§ 24 bis 26),
  außerordentliche Unterstützung (§ 20a, Privatwirtschaftsverwaltung, kein Anspruch).
* § 1 Abs 2 (die Beihilfe berührt den Unterhaltsanspruch nicht), § 3 Abs 2 (maßgeblich ist der Zeitpunkt der
  Antragstellung: die Eingaben gelten für diesen Zeitpunkt), § 3 Abs 6 Satz 2 (steuerfreie Bezüge nach § 5 Z 1
  und 3), § 12 Abs 2 letzter Satz (Präsenz-, Ausbildungs- und Zivildienst zählen zum Selbsterhalt: Eingabe).

## Spannungen

### Einkünfte des Ehegatten zählen, solange nur die Schülerin den Beruf aufgibt
**Art:** Höchstgericht

**Wortlaut:** § 3 Abs 6 Satz 1 SchBG „Einkünfte aus Erwerbstätigkeit eines Schülers sowie seines Ehegatten oder
eingetragenen Partners sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten Zuerkennung
von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe) die Berufstätigkeit zur Aufnahme oder
Intensivierung des Schulbesuches für mindestens ein Jahr aufgegeben wurde.“ (`NOR40173383`); der Satz sagt nicht,
wessen Berufstätigkeit aufgegeben sein muss.

**Rechtsprechung:** VwGH 18. 1. 1999, 98/10/0380 (zur Fassung BGBl. Nr. 640/1994, die in der Frage, wessen
Berufstätigkeit aufgegeben sein muss, gleich lautet; seither kamen der eingetragene Partner und die Heimbeihilfe
dazu): „Vielmehr sind
die Einkünfte aus der Erwerbstätigkeit des Ehegatten nur dann nicht zur Beurteilung der Bedürftigkeit
heranzuziehen, wenn (auch) der Ehegatte die Berufstätigkeit aufgegeben hat“.

**Modell:** folgt dem VwGH (`einkuenfteZaehlen`). Die Lesart, nach der die Aufgabe durch die Schülerin beide
Einkünfte ausnimmt (`einkuenfteNachSchuelerAufgabe`), gibt im Beispiel ein anderes Ergebnis:
`andere_lesart_und_vwgh_verschieden`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchBG.Anspruch

open AustrianLawLean.Grundlagen.Wertung

/-! ## Anspruchsberechtigte (§ 1a) -/

/-- § 1a Z 1 bis 4: Staatsbürgerschaft und Stellung des Schülers. Lesart (Kopf, Annahme 4): der Vorbehalt der Z 2
    gilt auch für EWR- und EU-Staatsbürger. -/
inductive Stellung where
  /-- Z 1 -/
  | oesterreicher
  /-- Z 2: EWR- oder EU-Staatsbürger; ob „es sich aus diesen Übereinkommen ergibt“, ist eine Wertung. -/
  | ewrOderEu (ergibtSichAusUebereinkommen : Wertung)
  /-- Z 2: Drittstaatsangehöriger, soweit es sich aus den Übereinkommen ergibt (Wertung). -/
  | drittstaatUebereinkommen (ergibtSich : Wertung)
  /-- weder Z 1 noch Z 2 noch Z 4 (für Z 3 siehe `anspruchsberechtigt`) -/
  | sonst
  /-- Z 4: Flüchtling im Sinne der Genfer Flüchtlingskonvention. -/
  | fluechtling
  deriving DecidableEq, Repr

/-- Wahr wird `ja`, falsch `nein`. -/
def ausBool (b : Bool) : Wertung := if b then .ja else .nein

/-- § 1a: anspruchsberechtigt (`ja`, `nein` oder `offen`, wo die Übereinkommen entscheiden). Z 3 gilt für jeden,
    den Z 1 und 2 nicht erfassen: Ergibt sich nach Z 2 nichts, entscheidet elternteilFuenfJahre (ein Elternteil
    mindestens fünf Jahre in Österreich einkommensteuerpflichtig, mit Mittelpunkt der Lebensbeziehungen hier;
    Tatsache). Lesart: Flüchtlinge (Z 4) brauchen Z 3 nicht. -/
def anspruchsberechtigt (s : Stellung) (elternteilFuenfJahre : Bool) : Wertung :=
  match s with
  | .oesterreicher => .ja
  | .ewrOderEu w => Wertung.oder w (ausBool elternteilFuenfJahre)
  | .drittstaatUebereinkommen w => Wertung.oder w (ausBool elternteilFuenfJahre)
  | .sonst => ausBool elternteilFuenfJahre
  | .fluechtling => .ja

/-- Jeder Ausgang von `anspruchsberechtigt`. -/
theorem anspruchsberechtigt_ausgaenge :
    anspruchsberechtigt .oesterreicher false = .ja ∧ anspruchsberechtigt .sonst false = .nein ∧
    anspruchsberechtigt (.ewrOderEu .offen) false = .offen ∧ anspruchsberechtigt .fluechtling false = .ja := by
  decide

/-- § 1a Z 3 fängt auf, was Z 2 nicht trägt: Ein Drittstaatsangehöriger, für den sich aus den Übereinkommen nichts
    ergibt, ist anspruchsberechtigt, wenn ein Elternteil fünf Jahre hier einkommensteuerpflichtig war; sonst nicht.
    Bleibt Z 2 offen, entscheidet Z 3 mit `ja` schon allein. -/
theorem z3_faengt_auf :
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) true = .ja ∧
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) false = .nein ∧
    anspruchsberechtigt (.ewrOderEu .offen) true = .ja := by decide

/-! ## Schulart und Schulstufe (§ 9 Abs 1, § 11 Abs 1) -/

/-- Schulart nach §§ 9 und 11 (vereinfacht). -/
inductive Schulart where
  /-- Polytechnische Schule (9. Schulstufe) -/
  | polytechnisch
  /-- Sonderschule -/
  | sonderschule
  /-- mittlere oder höhere Schule (etwa AHS-Oberstufe, BHS, BMS) -/
  | mittlereOderHoehere
  /-- Schule für medizinische Assistenzberufe, Ausbildung in der medizinischen Fachassistenz (§ 9 Abs 1) -/
  | medizinischeFachassistenz
  /-- andere Schule (etwa Volksschule, Mittelschule) -/
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Die Schule berechtigt dem Grunde nach zur Schulbeihilfe (ordentlicher Schüler vorausgesetzt;
    Semester-Sonderformen nicht modelliert). -/
def schuleFuerSchulbeihilfe (s : Schulart) (schulstufe : Nat) : Bool :=
  match s with
  | .mittlereOderHoehere => 10 ≤ schulstufe
  | .medizinischeFachassistenz => true
  | _ => false

/-- § 11 Abs 1 Satz 1, erster Teil: Die Schule berechtigt dem Grunde nach zur Heimbeihilfe. Lesart (Kopf,
    Annahme 3): „ab der 9. Schulstufe“ gilt auch für Polytechnische Schule und Sonderschule. -/
def schuleFuerHeimbeihilfe (s : Schulart) (schulstufe : Nat) : Bool :=
  match s with
  | .polytechnisch | .sonderschule | .mittlereOderHoehere => 9 ≤ schulstufe
  | .medizinischeFachassistenz => true
  | .andere => false

/-- **Grenzen, beidseitig (ausgewiesen: Auswertung der Definitionen):** In der 9. Schulstufe einer mittleren oder
    höheren Schule gibt es dem Grunde nach Heimbeihilfe, aber keine Schulbeihilfe; ab der 10. Schulstufe beides; in
    der 8. keines. -/
theorem schulstufe_grenzen :
    schuleFuerSchulbeihilfe .mittlereOderHoehere 8 = false ∧
    schuleFuerSchulbeihilfe .mittlereOderHoehere 9 = false ∧
    schuleFuerSchulbeihilfe .mittlereOderHoehere 10 = true ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 8 = false ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 9 = true ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 10 = true := by decide

/-- **Satz:** In der Polytechnischen Schule gibt es für jede Schulstufe keine Schulbeihilfe; Heimbeihilfe ist
    möglich (9. Schulstufe). -/
theorem poly_nur_heim (n : Nat) :
    schuleFuerSchulbeihilfe .polytechnisch n = false ∧ schuleFuerHeimbeihilfe .polytechnisch 9 = true := by
  simp [schuleFuerSchulbeihilfe, schuleFuerHeimbeihilfe]

/-- **Satz:** Wer dem Grunde nach Schulbeihilfe bekommen kann, kann es auch bei der Heimbeihilfe (die Schule und
    Schulstufe hindern nicht; auswärtiger Schulbesuch kommt hinzu). -/
theorem schul_dann_heim (s : Schulart) (n : Nat) (h : schuleFuerSchulbeihilfe s n = true) :
    schuleFuerHeimbeihilfe s n = true := by
  cases s <;> simp_all [schuleFuerSchulbeihilfe, schuleFuerHeimbeihilfe] <;> omega

/-- § 11 Abs 1 Z 1: auswärtiger Schulbesuch, weil der tägliche Weg nicht zumutbar ist (Wertung) und die Aufnahme
    in eine gleichartige öffentliche Schule mit zumutbarem Weg nicht möglich war (Tatsache). -/
def auswaertsNachZ1 (wegNichtZumutbar : Wertung) (naehereSchuleMoeglich : Bool) : Wertung :=
  Wertung.und wegNichtZumutbar (if naehereSchuleMoeglich then .nein else .ja)

/-- Jeder Ausgang von `auswaertsNachZ1`. -/
theorem auswaerts_ausgaenge :
    auswaertsNachZ1 .ja false = .ja ∧ auswaertsNachZ1 .ja true = .nein ∧
    auswaertsNachZ1 .offen false = .offen ∧ auswaertsNachZ1 .offen true = .nein := by decide

/-! ## Altersgrenze (§ 2 Z 2) -/

/-- Angaben für die Altersgrenze, in vollendeten Monaten. -/
structure Alter where
  /-- Alter bei Beginn des Schulbesuchs, für den Beihilfe beantragt wird. -/
  alterBeginnMonate : Nat
  /-- Selbsterhalter im Sinne des § 12 Abs 2 Z 2 oder 3 (Tatsache). -/
  selbsterhalter : Bool
  /-- Volle Jahre, in denen sich der Schüler zur Gänze selbst erhalten hat. -/
  jahreSelbsterhalt : Nat
  /-- Monate, in denen er Kinder bis zum vollendeten zweiten Lebensjahr gepflegt und erzogen hat. -/
  pflegeMonate : Nat
  deriving Repr

/-- § 2 Z 2: Erhöhung der Altersgrenze in **halben** Monaten: lit. a 12 Monate je volles Jahr über vier Jahre,
    lit. b die Hälfte der Pflegezeit, zusammen höchstens fünf Jahre (120 halbe Monate); nur für Selbsterhalter. -/
def erhoehungHalbmonate (a : Alter) : Nat :=
  if a.selbsterhalter then min 120 (24 * (a.jahreSelbsterhalt - 4) + a.pflegeMonate) else 0

/-- § 2 Z 2: Schulbesuch vor Vollendung des 35. Lebensjahres (plus Erhöhung) begonnen. -/
def altersgrenzeEingehalten (a : Alter) : Bool :=
  2 * a.alterBeginnMonate < 2 * (35 * 12) + erhoehungHalbmonate a

/-- **Grenze, beidseitig:** Ohne Erhöhung: Beginn mit 34 Jahren und 11 Monaten noch, mit 35 Jahren nicht mehr. -/
theorem altersgrenze_beidseitig :
    altersgrenzeEingehalten ⟨35 * 12 - 1, false, 0, 0⟩ = true ∧
    altersgrenzeEingehalten ⟨35 * 12, false, 0, 0⟩ = false := by decide

/-- § 2 Z 2 lit. a, beidseitig: Sechs volle Jahre Selbsterhalt heben die Grenze um zwei Jahre (auf 37): Beginn mit
    36 Jahren und 11 Monaten noch, mit 37 nicht mehr. Vier Jahre Selbsterhalt heben nichts. -/
theorem altersgrenze_selbsterhalt :
    altersgrenzeEingehalten ⟨37 * 12 - 1, true, 6, 0⟩ = true ∧
    altersgrenzeEingehalten ⟨37 * 12, true, 6, 0⟩ = false ∧
    altersgrenzeEingehalten ⟨35 * 12, true, 4, 0⟩ = false := by decide

/-- § 2 Z 2 lit. b: 24 Monate Pflege eines Kleinkinds zählen zur Hälfte, ein Jahr mehr. -/
theorem altersgrenze_pflege :
    altersgrenzeEingehalten ⟨36 * 12 - 1, true, 4, 24⟩ = true ∧
    altersgrenzeEingehalten ⟨36 * 12, true, 4, 24⟩ = false := by decide

/-- **Satz:** Für jeden Schüler gilt: Wer mit 40 Jahren oder später beginnt, hält die Altersgrenze nie ein, gleich
    wie lange er sich selbst erhalten und Kinder gepflegt hat (Höchstgrenze „insgesamt fünf Jahre“). -/
theorem altersgrenze_hoechstens_vierzig (a : Alter) (h : 40 * 12 ≤ a.alterBeginnMonate) :
    altersgrenzeEingehalten a = false := by
  simp only [altersgrenzeEingehalten, erhoehungHalbmonate]
  split <;> simp <;> omega

/-- Nicht-Leerheit und Grenze zur Höchstgrenze: Mit zehn Jahren Selbsterhalt geht es bis 39 Jahre und 11 Monate. -/
theorem altersgrenze_vierzig_knapp : altersgrenzeEingehalten ⟨40 * 12 - 1, true, 10, 0⟩ = true := by decide

/-- **Satz:** Für jeden, der kein Selbsterhalter ist, bleibt die Grenze bei 35 Jahren, auch mit Kindern. -/
theorem kinder_ohne_selbsterhalt (a : Alter) (h : a.selbsterhalter = false) :
    altersgrenzeEingehalten a = decide (a.alterBeginnMonate < 35 * 12) := by
  simp only [altersgrenzeEingehalten, erhoehungHalbmonate, h]
  by_cases hl : a.alterBeginnMonate < 35 * 12 <;> simp [hl] <;> omega

/-! ## Welche Einkünfte zählen (§ 3 Abs 6) -/

/-- Berufsaufgabe einer Person (Schüler oder Ehegatte) im Sinne des § 3 Abs 6 Satz 1. -/
structure Aufgabe where
  /-- Die Berufstätigkeit wurde vor der ersten Zuerkennung aufgegeben. -/
  aufgegeben : Bool
  /-- … zur Aufnahme oder Intensivierung des Schulbesuchs (BVwG W277 2316443-1: Zweck entscheidet; Wertung). -/
  zurAufnahmeDesSchulbesuchs : Wertung
  /-- … für mindestens ein Jahr (Prognose; Tatsache). -/
  mindestensEinJahr : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 6 Satz 1 für eine Person: Ihre Erwerbseinkünfte bleiben außer Betracht (`offen`, solange der Zweck
    nicht gewertet ist). -/
def ausserBetracht (a : Aufgabe) : Wertung :=
  Wertung.und (ausBool a.aufgegeben) (Wertung.und a.zurAufnahmeDesSchulbesuchs (ausBool a.mindestensEinJahr))

/-- § 3 Abs 6 Satz 1: Ergebnis (Einkünfte des Schülers zählen, Einkünfte des Ehegatten zählen). Für den Ehegatten
    folgt das Modell VwGH 98/10/0380: seine Einkünfte bleiben „nur dann“ außer Betracht, wenn „(auch) der Ehegatte“
    aufgegeben hat. Dass dafür seine eigene Aufgabe auch genügt und dass beim Schüler nur seine eigene Aufgabe
    zählt (je für sich), ist eine **Lesart**; der Rechtssatz nennt nur die notwendige Bedingung. -/
def einkuenfteZaehlen (schueler ehegatte : Aufgabe) : Wertung × Wertung :=
  (Wertung.nicht (ausserBetracht schueler), Wertung.nicht (ausserBetracht ehegatte))

/-- **Rechtsprechungssatz (VwGH 18. 1. 1999, 98/10/0380, ECLI:AT:VWGH:1999:1998100380.X01):** Für jede Aufgabe
    durch die Schülerin gilt: Hat der Ehegatte seine Berufstätigkeit nicht aufgegeben, zählen seine Einkünfte. Der
    Beweis entfaltet nur `einkuenfteZaehlen` (*ausgewiesen*); die Aussage selbst stammt aus dem Rechtssatz. -/
theorem vwgh_ehegatte_muss_selbst_aufgeben (schueler ehegatte : Aufgabe) (h : ehegatte.aufgegeben = false) :
    (einkuenfteZaehlen schueler ehegatte).2 = .ja := by
  simp [einkuenfteZaehlen, ausserBetracht, ausBool, h, Wertung.und, Wertung.nicht]

/-- Nicht-Leerheit: Die Schülerin gibt ihren Beruf für die Schule auf, ihre Einkünfte zählen nicht, die ihres
    Ehemanns zählen. Geben beide auf, zählt keines. Ist der Zweck nicht gewertet, bleibt es offen. -/
theorem ehegatte_beispiel :
    einkuenfteZaehlen ⟨true, .ja, true⟩ ⟨false, .nein, false⟩ = (.nein, .ja) ∧
    einkuenfteZaehlen ⟨true, .ja, true⟩ ⟨true, .ja, true⟩ = (.nein, .nein) ∧
    einkuenfteZaehlen ⟨true, .offen, true⟩ ⟨false, .nein, false⟩ = (.offen, .ja) := by decide

/-- BVwG W277 2316443-1 (Anwendung): Aufgabe aus gesundheitlichen Gründen, nicht zur Aufnahme des Schulbesuchs
    (Wertung `nein`): Die eigenen Einkünfte zählen. -/
theorem aufgabe_ohne_schulzweck :
    einkuenfteZaehlen ⟨true, .nein, true⟩ ⟨false, .nein, false⟩ = (.ja, .ja) := by
  decide

/-- Die vom VwGH verworfene Lesart des § 3 Abs 6 Satz 1 (der Wortlaut sagt nicht, wessen Berufstätigkeit aufgegeben
    sein muss): Die Aufgabe durch den Schüler nimmt die Erwerbseinkünfte beider aus. -/
def einkuenfteNachSchuelerAufgabe (schueler : Aufgabe) : Wertung × Wertung :=
  (Wertung.nicht (ausserBetracht schueler), Wertung.nicht (ausserBetracht schueler))

/-- Spannung: Gibt nur die Schülerin auf, zählt der Ehemann nach dem VwGH, nach der anderen Lesart nicht. -/
theorem andere_lesart_und_vwgh_verschieden :
    einkuenfteZaehlen ⟨true, .ja, true⟩ ⟨false, .nein, false⟩ ≠
      einkuenfteNachSchuelerAufgabe ⟨true, .ja, true⟩ := by decide

/-! ## Gesamtprüfung dem Grunde nach -/

/-- Angaben für den Anspruch dem Grunde nach. -/
structure Antrag where
  stellung : Stellung
  /-- § 1a Z 3: ein Elternteil fünf Jahre in Österreich einkommensteuerpflichtig (Tatsache). -/
  elternteilFuenfJahre : Bool
  schulart : Schulart
  schulstufe : Nat
  /-- § 9 Abs 1, § 11 Abs 1: Besuch „als ordentlicher Schüler“ (Tatsache); `true` auch für außerordentliche
      Schüler, die nach § 1b Abs 4 ordentlichen gleichgestellt sind. -/
  ordentlicherSchueler : Bool
  /-- § 11 Abs 1: auswärtiger Schulbesuch aus einem der Gründe der Z 1, 3 oder 4 (Wertung, siehe
      `auswaertsNachZ1`). -/
  auswaerts : Wertung
  alter : Alter
  /-- § 2 Z 1: bedürftig (Wertung; aus der Rechnung in `SchBG/Hoehe.lean` mit `beduerftigNachRechnung`). -/
  beduerftig : Wertung
  deriving Repr

/-- Ergebnis dem Grunde nach (Wertungen können offen bleiben). -/
structure Grund where
  schulbeihilfe : Wertung
  heimbeihilfe : Wertung
  /-- § 11a: folgt der Heimbeihilfe. -/
  fahrtkostenbeihilfe : Wertung
  deriving DecidableEq, Repr

/-- § 2 Z 1 (Lesart, `SchBG/Hoehe.lean` Annahme 2): bedürftig, wenn die Rechnung des § 12 eine Beihilfe ergibt. -/
def beduerftigNachRechnung (e : Hoehe.Ergebnis) : Wertung := ausBool e.beduerftig

/-- Beide Ausgänge von `beduerftigNachRechnung` (Schulbeihilfe allein, Eltern zusammen, 2026/27). -/
theorem beduerftig_ausgaenge :
    beduerftigNachRechnung (Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .schul 2000000)) = .ja ∧
    beduerftigNachRechnung (Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .schul 3000000)) = .nein := by
  decide +kernel

/-- §§ 1a, 2, 9 Abs 1, 11 Abs 1, 11a Abs 1: Anspruch dem Grunde nach. -/
def grund (a : Antrag) : Grund :=
  let gemeinsam := Wertung.und (anspruchsberechtigt a.stellung a.elternteilFuenfJahre)
    (Wertung.und (ausBool (a.ordentlicherSchueler && altersgrenzeEingehalten a.alter)) a.beduerftig)
  let heim := Wertung.und gemeinsam (Wertung.und (ausBool (schuleFuerHeimbeihilfe a.schulart a.schulstufe)) a.auswaerts)
  { schulbeihilfe := Wertung.und gemeinsam (ausBool (schuleFuerSchulbeihilfe a.schulart a.schulstufe))
    heimbeihilfe := heim
    fahrtkostenbeihilfe := heim }

/-- **Satz (ausgewiesen, entfaltet `grund`):** Für jeden Antrag gilt: Die Fahrtkostenbeihilfe steht dem Grunde
    nach genau dann zu, wenn die Heimbeihilfe zusteht (§ 11a Abs 1 „Bezieher von Heimbeihilfen“). -/
theorem fahrtkosten_nur_mit_heim (a : Antrag) : (grund a).fahrtkostenbeihilfe = (grund a).heimbeihilfe := rfl

/-- Beispiel: Schülerin, 15 Jahre, 9. Schulstufe einer HAK, auswärts, bedürftig: Heimbeihilfe ja, Schulbeihilfe
    nein. In der 10. Schulstufe beides. -/
def hakSchuelerin (stufe : Nat) : Antrag :=
  { stellung := .oesterreicher, elternteilFuenfJahre := false, schulart := .mittlereOderHoehere, schulstufe := stufe,
    ordentlicherSchueler := true, auswaerts := .ja, alter := ⟨15 * 12, false, 0, 0⟩, beduerftig := .ja }

theorem hak_neunte_und_zehnte :
    grund (hakSchuelerin 9) = ⟨.nein, .ja, .ja⟩ ∧ grund (hakSchuelerin 10) = ⟨.ja, .ja, .ja⟩ := by decide

/-- Offene Wertung bleibt offen: Ist die Zumutbarkeit des Schulwegs nicht entschieden, ist die Heimbeihilfe
    offen, die Schulbeihilfe nicht. -/
theorem weg_offen :
    grund { hakSchuelerin 10 with auswaerts := .offen } = ⟨.ja, .offen, .offen⟩ := by decide

/-- Nicht bedürftig: nichts. -/
theorem nicht_beduerftig :
    grund { hakSchuelerin 10 with beduerftig := .nein } = ⟨.nein, .nein, .nein⟩ := by decide

/-- Offene Anspruchsberechtigung (§ 1a Z 2 nicht gewertet, kein Elternteil nach Z 3): alles offen, auch die
    Schulbeihilfe. -/
theorem stellung_offen :
    grund { hakSchuelerin 10 with stellung := .ewrOderEu .offen } = ⟨.offen, .offen, .offen⟩ := by decide

/-! ## Einzelwerte von `grund` und Grenzfälle (Issue #791)

Die Teile von `grund` sind oben einzeln bewiesen; die folgenden Sätze prüfen `grund` selbst mit abweichenden
Einzelwerten und zeigen, dass ein feststehender Mangel jede offene Wertung schlägt (AGENTS.md 3.2). -/

/-- **Satz:** Für jeden Antrag gilt: Ist der Schüler kein ordentlicher Schüler (und ihnen nicht nach § 1b Abs 4
    gleichgestellt) oder hat er den Schulbesuch nach der Altersgrenze des § 2 Z 2 begonnen, steht keine der drei Beihilfen zu, gleich wie Anspruchsberechtigung (§ 1a),
    auswärtiger Schulbesuch und Bedürftigkeit gewertet sind, auch wenn sie offen sind. Das Modell verlangt den
    ordentlichen Schüler für jede Schulart, auch für die Schule für medizinische Assistenzberufe, bei der § 9 Abs 1
    „als ordentlicher Schüler“ nach dem Satzbau nicht ausdrücklich wiederholt (Lesart; § 11 Abs 1 sagt „für den
    Besuch einer in § 9 Abs. 1 genannten Schule als ordentlicher Schüler“). -/
theorem grund_feststehender_mangel (a : Antrag)
    (h : a.ordentlicherSchueler = false ∨ altersgrenzeEingehalten a.alter = false) :
    grund a = ⟨.nein, .nein, .nein⟩ := by
  have hb : (a.ordentlicherSchueler && altersgrenzeEingehalten a.alter) = false := by
    rcases h with h | h <;> simp [h]
  have hu : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  have hn : ∀ w : Wertung, Wertung.und .nein w = .nein := by intro w; cases w <;> rfl
  simp only [grund, hb, ausBool, Bool.false_eq_true, ite_false, hu, hn]

/-- **Satz:** Für jeden Antrag gilt: Berechtigt Schulart und Schulstufe nicht zur Heimbeihilfe (§ 11 Abs 1), steht
    weder Heim- noch Fahrtkostenbeihilfe zu, auch wenn der auswärtige Schulbesuch bejaht oder offen ist. -/
theorem grund_heim_ohne_schule (a : Antrag) (h : schuleFuerHeimbeihilfe a.schulart a.schulstufe = false) :
    (grund a).heimbeihilfe = .nein ∧ (grund a).fahrtkostenbeihilfe = .nein := by
  have hu : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  have hn : ∀ w : Wertung, Wertung.und .nein w = .nein := by intro w; cases w <;> rfl
  simp only [grund, h, ausBool, Bool.false_eq_true, ite_false, hu, hn, and_self]

/-- Nicht-Leerheit zu `grund_feststehender_mangel` und `grund_heim_ohne_schule`, jeweils von `hakSchuelerin 10`
    aus, bei der sonst alles zusteht: Beginn mit 35 Jahren (ohne Selbsterhalt) bei offener Bedürftigkeit: nichts;
    außerordentliche Schülerin: nichts; Mittelschule (Schulart `andere`, 8. Schulstufe) trotz auswärtigen
    Schulbesuchs: nichts; Beginn mit 34 Jahren und 11 Monaten: alles. -/
theorem grund_einzelwerte :
    grund { hakSchuelerin 10 with alter := ⟨35 * 12, false, 0, 0⟩, beduerftig := .offen } =
      ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with ordentlicherSchueler := false } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with schulart := .andere, schulstufe := 8 } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with alter := ⟨35 * 12 - 1, false, 0, 0⟩ } = ⟨.ja, .ja, .ja⟩ := by decide

/-- § 1a Z 3 für einen Schüler, den weder Z 1 noch Z 2 noch Z 4 erfasst (`Stellung.sonst`): mit einem Elternteil,
    der fünf Jahre in Österreich einkommensteuerpflichtig war und hier den Mittelpunkt seiner Lebensbeziehungen
    hatte, anspruchsberechtigt; sonst nicht. In `grund` reicht das bis zur Schulbeihilfe durch. -/
theorem sonst_mit_elternteil :
    anspruchsberechtigt .sonst true = .ja ∧ anspruchsberechtigt .sonst false = .nein ∧
    grund { hakSchuelerin 10 with stellung := .sonst, elternteilFuenfJahre := true } = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSchuelerin 10 with stellung := .sonst } = ⟨.nein, .nein, .nein⟩ := by decide

/-- **Satz (ausgewiesen, entfaltet die Definitionen):** § 9 Abs 1 nennt für die Schule für medizinische
    Assistenzberufe (Ausbildung in der medizinischen
    Fachassistenz) keine Schulstufe: Für jede Schulstufe berechtigt sie dem Grunde nach zur Schul- und zur
    Heimbeihilfe. -/
theorem fachassistenz_jede_stufe (n : Nat) :
    schuleFuerSchulbeihilfe .medizinischeFachassistenz n = true ∧
    schuleFuerHeimbeihilfe .medizinischeFachassistenz n = true := ⟨rfl, rfl⟩

/-- § 3 Abs 6 Satz 1 „für mindestens ein Jahr“: Wer den Beruf zur Aufnahme des Schulbesuchs aufgibt, aber nicht
    für mindestens ein Jahr, dessen Erwerbseinkünfte zählen. -/
theorem aufgabe_kuerzer_als_ein_jahr :
    einkuenfteZaehlen ⟨true, .ja, false⟩ ⟨false, .nein, false⟩ = (.ja, .ja) := by decide

/-- Die Höchstgrenze „insgesamt fünf Jahre“ (§ 2 Z 2) in halben Monaten, beidseitig: Zehn Jahre Selbsterhalt, oder
    neun Jahre Selbsterhalt und ein Monat Pflege, erreichen den Deckel von 120 halben Monaten; acht Jahre
    Selbsterhalt und 23 Monate Pflege bleiben mit 119 halben Monaten darunter. Weil das Alter in ganzen Monaten
    verglichen wird, gibt `altersgrenzeEingehalten` mit 119 und 120 halben Monaten dasselbe Ergebnis (Beginn
    spätestens mit 39 Jahren und 11 Monaten); der Unterschied zwischen 119 und 120 ist deshalb nur hier beobachtbar
    (ein Deckel von 121 fiele schon bei `altersgrenze_hoechstens_vierzig` auf). -/
theorem erhoehung_deckel :
    erhoehungHalbmonate ⟨0, true, 10, 0⟩ = 120 ∧ erhoehungHalbmonate ⟨0, true, 9, 1⟩ = 120 ∧
    erhoehungHalbmonate ⟨0, true, 8, 23⟩ = 119 ∧
    altersgrenzeEingehalten ⟨40 * 12 - 1, true, 8, 23⟩ = true ∧
    altersgrenzeEingehalten ⟨40 * 12, true, 10, 0⟩ = false := by decide

end AustrianLawLean.SchBG.Anspruch
