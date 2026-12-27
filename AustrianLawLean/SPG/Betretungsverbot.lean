import AustrianLawLean.AVG.Fristen

/-!
# Betretungs- und Annäherungsverbot zum Schutz vor Gewalt (§ 38a SPG, § 25 Abs 4 SPG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), § 38a (`NOR40235793`), § 25
(`NOR40229126`).

Zitate:
* **§ 38a Abs 1 SPG:** „Die Organe des öffentlichen Sicherheitsdienstes sind ermächtigt, einem
  Menschen, von dem auf Grund bestimmter Tatsachen, insbesondere wegen eines vorangegangenen
  gefährlichen Angriffs, anzunehmen ist, dass er einen gefährlichen Angriff auf Leben, Gesundheit oder
  Freiheit, insbesondere in einer Wohnung, in der ein Gefährdeter wohnt, begehen werde (Gefährder),
  das Betreten einer Wohnung, in der ein Gefährdeter wohnt, samt einem Bereich im Umkreis von hundert
  Metern zu untersagen (Betretungsverbot). Mit dem Betretungsverbot verbunden ist das Verbot der
  Annäherung an den Gefährdeten im Umkreis von hundert Metern (Annäherungsverbot).“
* **§ 38a Abs 2 Z 6 SPG:** Bei Anordnung haben die Organe „den Gefährder bei Aufenthalt in einem
  Verbotsbereich nach Abs. 1 wegzuweisen.“
* **§ 38a Abs 3 Satz 2 SPG:** „Sofern keine Ausnahme gemäß Abs. 9 vorliegt, darf der Gefährder den
  Verbotsbereich gemäß Abs. 1 nur in Gegenwart eines Organs des öffentlichen Sicherheitsdienstes
  aufsuchen.“
* **§ 38a Abs 5 SPG:** „Die Organe des öffentlichen Sicherheitsdienstes sind ermächtigt, den Gefährder
  bei Verstoß gegen das Betretungs- und Annäherungsverbot wegzuweisen. Die Einhaltung eines
  Betretungsverbots ist zumindest einmal während der ersten drei Tage seiner Geltung durch Organe des
  öffentlichen Sicherheitsdienstes zu kontrollieren.“
* **§ 38a Abs 7 Satz 1 SPG:** „Die Anordnung eines Betretungs- und Annäherungsverbots ist der
  Sicherheitsbehörde unverzüglich bekanntzugeben und von dieser binnen drei Tagen zu überprüfen.“
* **§ 38a Abs 8 SPG:** „Der Gefährder hat binnen fünf Tagen ab Anordnung des Betretungs- und
  Annäherungsverbots eine Beratungsstelle für Gewaltprävention zur Vereinbarung einer
  Gewaltpräventionsberatung (§ 25 Abs. 4) zu kontaktieren und an der Beratung aktiv teilzunehmen,
  sofern das Betretungs- und Annäherungsverbot nicht gemäß Abs. 7 aufgehoben wird. Die Beratung hat
  längstens binnen 14 Tagen ab Kontaktaufnahme erstmals stattzufinden. Nimmt der Gefährder keinen
  Kontakt auf oder nicht (aktiv) an einer Gewaltpräventionsberatung teil, ist er zur
  Sicherheitsbehörde zum Zweck der Ermöglichung der Durchführung der Gewaltpräventionsberatung durch
  die Beratungsstelle für Gewaltprävention zu laden“
* **§ 38a Abs 9 SPG:** „Die Sicherheitsbehörde ist ermächtigt, bei Vorliegen zwingender Notwendigkeit
  auf begründeten Antrag des Gefährders mit Bescheid örtliche oder zeitliche Ausnahmen von dem
  Betretungs- und Annäherungsverbot festzulegen, sofern schutzwürdige Interessen des Gefährdeten dem
  nicht entgegenstehen; zu diesem Zweck ist dem Gefährdeten Gelegenheit zur Äußerung zu geben.
  Ausnahmen für die Wohnung, die vom Betretungsverbot betroffen ist, sind nicht zulässig.“
* **§ 38a Abs 10 SPG:** „Das Betretungs- und Annäherungsverbot endet zwei Wochen nach seiner
  Anordnung oder, wenn die Sicherheitsbehörde binnen dieser Frist vom ordentlichen Gericht über die
  Einbringung eines Antrags auf Erlassung einer einstweiligen Verfügung nach §§ 382b und 382c EO
  informiert wird, mit dem Zeitpunkt der Zustellung der Entscheidung des ordentlichen Gerichts an den
  Antragsgegner, längstens jedoch vier Wochen nach seiner Anordnung. Im Falle einer Zurückziehung des
  Antrags endet das Betretungs- und Annäherungsverbot sobald die Sicherheitsbehörde von der
  Zurückziehung durch Mitteilung des ordentlichen Gerichts Kenntnis erlangt, frühestens jedoch zwei
  Wochen nach seiner Anordnung.“
* **§ 38a Abs 11 SPG:** „Die nach Abs. 2 abgenommenen Schlüssel sind mit Aufhebung oder Beendigung des
  Betretungsverbots zur Abholung durch den Gefährder bereit zu halten und diesem auszufolgen. Werden
  die Schlüssel trotz nachweislicher Information des Gefährders über die Abholungsmöglichkeit nicht
  binnen einer Frist von zwei Wochen abgeholt, können die Schlüssel auch einem sonstigen
  Verfügungsberechtigten ausgefolgt werden. Sechs Wochen nach Aufhebung oder Beendigung des
  Betretungsverbots gelten diese als verfallen“
* **§ 38a Abs 12 SPG:** „Die Berechnung von Fristen nach dieser Bestimmung richtet sich nach §§ 32 und
  33 Abs. 1 AVG.“
* **§ 25 Abs 4 SPG:** „Die Beratung dient der Hinwirkung auf die Abstandnahme von Gewaltanwendung im
  Umgang mit Menschen und soll mindestens sechs Beratungsstunden umfassen (Gewaltpräventionsberatung).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "SPG §38a" --gericht Vwgh` (86 Treffer, die ersten zehn gesichtet; gelesen
wurden die Rechtssätze zu Ro 2024/01/0008 und Ro 2023/01/0009).
* **VwGH Ro 2024/01/0008** (ECLI:AT:VWGH:2025:RO2024010008.J02): »Ein Annäherungsverbot ist mit einem
  Betretungsverbot untrennbar verbunden. Es ist daher weder möglich, ein für sich alleinstehendes
  Betretungsverbot, noch ein Annäherungsverbot ohne Betretungsverbot zu erlassen.« Das Modell kennt
  deshalb nur ein gemeinsames Verbot (`Verbot`).
* **VwGH Ro 2023/01/0009** (ECLI:AT:VWGH:2024:RO2023010009.J07): Die Wirksamkeit des Betretungs- und Annäherungsverbots »ist nicht von der Zurechnungsfähigkeit des Adressaten im Zeitpunkt der
  Anordnung« abhängig. Das Modell fragt deshalb nicht nach der Zurechnungsfähigkeit.

## Spannungen

### § 38a SPG: Abs 10 entspreche laut Materialien dem alten Abs 8 „ohne inhaltliche Änderungen“, enthält aber „frühestens jedoch zwei Wochen“ und kennt die alte Bindung an die Verlängerung nicht mehr
**Art:** Materialien

**Wortlaut:** § 38a Abs 10 Satz 2 SPG (geltende Fassung): „Im Falle einer Zurückziehung des Antrags endet das Betretungs- und Annäherungsverbot sobald die Sicherheitsbehörde von der Zurückziehung durch Mitteilung des ordentlichen Gerichts Kenntnis erlangt, frühestens jedoch zwei Wochen nach seiner Anordnung.“ (`NOR40235793`). § 38a Abs 8 SPG in der Fassung vom 1. 6. 2019, vor BGBl. I Nr. 105/2019 (RIS, Abfrage mit `--datum 2019-06-01`): „Wird die Sicherheitsbehörde binnen dieser Frist vom ordentlichen Gericht über die Einbringung eines Antrages auf Erlassung einer einstweiligen Verfügung nach §§ 382b und 382e EO informiert, so verlängert sich das Betretungsverbot bis zum Zeitpunkt der Zustellung der Entscheidung des ordentlichen Gerichts an den Antragsgegner, längstens jedoch auf vier Wochen ab Anordnung. Im Falle einer Zurückziehung des Antrages endet das Betretungsverbot zwei Wochen nach seiner Anordnung, bei Zurückziehung des Antrags nach Eintritt der Verlängerung des Betretungsverbotes, sobald die Sicherheitsbehörde von der Zurückziehung durch Mitteilung des ordentlichen Gerichts Kenntnis erlangt.“

**Materialien:** Initiativantrag 970/A XXVI. GP, eingebracht am 3. 7. 2019, Erläuterungen (https://www.parlament.gv.at/dokument/XXVI/A/970/fname_760876.pdf): „Abs. 10 entspricht grundsätzlich dem geltenden Abs. 8 zweiter bis letzter Satz, wobei lediglich sprachliche Überarbeitungen ohne inhaltliche Änderungen vorgenommen wurden.“ Der vorgeschlagene Gesetzestext (https://www.parlament.gv.at/dokument/XXVI/A/970/fname_761093.pdf) enthält schon „frühestens jedoch zwei Wochen nach seiner Anordnung“. Im Wortlaut des alten Abs 8 steht diese Wendung nicht; dort knüpft die Beendigung „sobald“ an die Kenntnis von der Zurückziehung „nach Eintritt der Verlängerung“ an, und die Verlängerung war „längstens“ auf vier Wochen begrenzt. Im neuen Satz 2 fehlt die Wendung „nach Eintritt der Verlängerung“, eine Höchstgrenze nennt er nicht. Eine Entscheidung oder Äußerung zur Höchstdauer bei Zurückziehung wurde nicht gefunden (RIS und Parlament, 5. 12. 2026). Nachgelesen am 9. 12. 2026 (Issue #17): Das auf parlament.gv.at unter 970/A XXVI. GP als „Ausschussbericht - Gesetzestext“ abgelegte Dokument (https://www.parlament.gv.at/dokument/XXVI/A/970/fnameorig_761118.html) ist eine „Textgegenüberstellung zum Initiativantrag“; sein Abs 10 ist wortgleich mit dem beschlossenen Text, eine eigene Begründung zu Satz 2 gibt es dort nicht, ebenso wenig der Abänderungsantrag AA 150 (https://www.parlament.gv.at/dokument/XXVI/AA/150/imfname_768041.pdf), der Abs 10 nur in einer Verweisung nennt. Eine Äußerung über die Höchstdauer bei Zurückziehung steht in keiner Materialie. Das LVwG Niederösterreich, 25. 11. 2024, LVwG-M-11/002-2024 (RIS-Dokument LVWGT_NI_20241125_LVwG_M_11_002_2024_00), nennt das Betretungs- und Annäherungsverbot beiläufig eine „vorläufige (maximal vier Wochen wirksame) Maßnahme“; das ist ein Landesverwaltungsgericht (nicht bindend), der Satz ist nicht tragend (Frage war die Rechtmäßigkeit der Anordnung) und sagt nichts zur Zurückziehung. VwGH: keine Entscheidung zu Ende oder Dauer nach Zurückziehung gefunden.

**Modell:** `ende` folgt dem geltenden Wortlaut: Bei Zurückziehung endet das Verbot mit der Kenntnis, frühestens nach zwei Wochen, ohne Höchstgrenze. `endeAltLesart` zeigt die Lesart, dass auch bei Zurückziehung die Vierwochengrenze des alten Abs 8 weitergilt (Lesart des alten Texts, keine Quelle sagt es ausdrücklich). Der Unterschied am Beispiel: `ende_ne_endeAltLesart` (Information am 10. Tag, Kenntnis von der Zurückziehung am 40. Tag: Ende am 40. Tag nach `ende`, am 28. Tag nach `endeAltLesart`).

## Befunde

* **Kein Wochenendaufschub (`ende_gleicher_wochentag`, `samstag_endet_samstag`):** Nach § 38a Abs 12
  gelten nur §§ 32 und 33 Abs 1 AVG, nicht § 33 Abs 2. Ein am Samstag angeordnetes Verbot endet daher
  nach zwei Wochen mit Ablauf eines Samstags, nicht erst am Montag (anders als eine Frist, die dem
  vollen AVG folgt; siehe `AVG.Fristen.fristEndeWochen`).
* **Höchstens vier Wochen mit Antrag (`ende_hoechstens_vier_wochen`):** Wird das Gericht binnen zwei
  Wochen mit einem Antrag auf einstweilige Verfügung befasst und der Antrag nicht zurückgezogen, endet
  das Verbot spätestens nach vier Wochen. Eine zu späte Information des Gerichts verlängert es nicht
  (`verspaetete_information_zaehlt_nicht`).
* **Ohne Antrag zwei Wochen (`ohne_antrag_zwei_wochen`).**
* **Ausnahmen nie für die Wohnung (`keine_ausnahme_fuer_die_wohnung`).**
* **Beratung (`beratung_ladung_nur_bei_fehlendem_kontakt_oder_teilnahme`):** Die Ladung nach Abs 8
  trifft, wer keinen Kontakt aufnimmt oder nicht aktiv teilnimmt. Ein Kontakt erst nach fünf Tagen
  ist im Wortlaut nicht ausdrücklich geregelt (`.verspaetet`, kein „erfüllt“).

**Annahmen:** Zeiten sind ganze Tage (`AVG.Fristen.Tag`); eine Frist von `n` Tagen endet am Tag
`Anordnung + n` (§ 32 Abs 1 AVG: der Tag der Anordnung zählt nicht), eine Frist von zwei oder vier
Wochen am Tag `Anordnung + 14` bzw. `+ 28` (§ 32 Abs 2 AVG). Das Verbot gilt vom Tag der Anordnung bis
einschließlich dem Endtag.

## Nicht modelliert

* Die Voraussetzungen im Einzelnen: Was „bestimmte Tatsachen“ und ein „gefährlicher Angriff“ sind
  (§ 16 SPG), ist ein Parameter (`Lage.angriffAnzunehmen`); siehe `SPG.GefaehrlicherAngriff`. Verhältnismäßigkeit (Abs 3 Satz 1): siehe
  `SPG.Verhaeltnismaessigkeit`.
* Die weiteren Pflichten bei der Anordnung (Abs 2, 3 Satz 1 und 4), die Aufhebung durch die Sicherheitsbehörde (Abs 7 Satz 2 und 3): siehe `SPG.BetretungsverbotAblauf`. Das Verfahren zur Ladung.
* @nicht-modelliert p25/abs1/satz1, p25/abs1/satz2, p25/abs2: Vorbeugende Beratung der Bevölkerung, Sicherheitsforen und Förderung von Vorhaben.
* @nicht-modelliert p25/abs3/satz1, p25/abs3/satz2, p25/abs4/satz1: Verträge mit Opferschutzeinrichtungen und Beratungsstellen.
* @nicht-modelliert p38a/abs9/satz3: Mitteilung der Entscheidung über Ausnahmen an den Gefährdeten.
* @nicht-modelliert p38a/abs11/satz1, p38a/abs11/satz4: Bereithalten der Schlüssel und Erlag beim Gericht.
* Die Obergrenze bei Zurückziehung: der Wortlaut des Abs 10 Satz 2 nennt keine (`ende` nimmt den
  Wortlaut, das Modell gibt für diesen Fall keine Höchstgrenze). Das Verbot kann im Modell dann länger
  dauern als vier Wochen (`ende 0 (.zurueckgezogen 10 40) = 40`) und damit länger als das vorläufige
  Waffenverbot (28 Tage, `WaffG.Vorlaeufig`). Die Entstehung stützt den Wortlaut, entscheidet die
  Frage aber nicht (Issue #17, teilweise beantwortet): Vor BGBl. I Nr. 105/2019 (RIS, Fassung vom
  1. Juni 2019, § 38a Abs 8) stand die Vierwochengrenze nur beim Satz über die Verlängerung („so
  verlängert sich das Betretungsverbot bis zum Zeitpunkt der Zustellung der Entscheidung des
  ordentlichen Gerichts an den Antragsgegner, längstens jedoch auf vier Wochen ab Anordnung“); für die
  Zurückziehung hieß es: „bei Zurückziehung des Antrags nach Eintritt der Verlängerung des
  Betretungsverbotes, sobald die Sicherheitsbehörde von der Zurückziehung durch Mitteilung des
  ordentlichen Gerichts Kenntnis erlangt“. Weil dort schon die Verlängerung selbst auf vier Wochen
  begrenzt war, konnte die Kenntnis von der Zurückziehung das Verbot nur verkürzen, nicht über vier
  Wochen hinaus verlängern; das spricht für die Vierwochengrenze auch bei Zurückziehung. Die Erläuterungen zum
  Initiativantrag 970/A XXVI. GP (Besonderer Teil zu Abs 10) sagen, Abs 10 entspreche „grundsätzlich
  dem geltenden Abs. 8 zweiter bis letzter Satz, wobei lediglich sprachliche Überarbeitungen ohne
  inhaltliche Änderungen vorgenommen wurden“; allerdings ist „frühestens jedoch zwei Wochen“ in Satz 2
  neu, die Fassung ist also nicht ganz unverändert. Eine Entscheidung oder Äußerung zur Höchstdauer bei
  Zurückziehung wurde nicht gefunden.
  Abgefragt (Issue #17, Stand 9. 12. 2026): Textgegenüberstellung und Abänderungsantrag AA 150 zu 970/A
  (keine Begründung zu Satz 2), RIS Vwgh (Suchworte Betretungsverbot, Zurückziehung, einstweilige
  Verfügung: keine Treffer), RIS Lvwg (46 Treffer, die 12 neuesten ab 2022 im Volltext gelesen: nur
  Wiedergabe des Wortlauts; das LVwG Niederösterreich nennt das Verbot beiläufig eine „vorläufige (maximal vier Wochen
  wirksame) Maßnahme“, nicht bindend und ohne Bezug zur Zurückziehung). Die Frage bleibt offen.
* Rechtsschutz (Maßnahmenbeschwerde, § 88 SPG; siehe `SPG.Beschwerde`) und Zuständigkeit.
* Die Zählung „während der ersten drei Tage seiner Geltung“ (Abs 5 Satz 2) ist im Modell der Zeitraum
  vom Tag der Anordnung bis einschließlich drei Tage danach (großzügig; die genaue Zählung ist nicht
  durch Rechtsprechung belegt).
* Die Beratung selbst (mindestens sechs Beratungsstunden, § 25 Abs 4: „soll“) wird nur als Konstante
  geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38a, § 25 Abs 4 SPG, VwGH Ro 2024/01/0008, Ro 2023/01/0009 | `ende_hoechstens_vier_wochen`, `verspaetete_information_zaehlt_nicht`, `ende_gleicher_wochentag`, `samstag_endet_samstag`, `keine_ausnahme_fuer_die_wohnung`, `beratung_ladung_nur_bei_fehlendem_kontakt_oder_teilnahme`

namespace AustrianLawLean.SPG.Betretungsverbot

open AVG.Fristen

/-- Radius des Verbotsbereichs in Metern (§ 38a Abs 1 SPG: Umkreis von hundert Metern). -/
def radiusMeter : Nat := 100

/-- § 38a Abs 1 SPG: Die Voraussetzungen der Ermächtigung. Unbestimmte Begriffe sind Parameter. -/
structure Lage where
  /-- Es ist auf Grund bestimmter Tatsachen anzunehmen, dass der Mensch einen gefährlichen Angriff auf
      Leben, Gesundheit oder Freiheit begehen werde (Parameter; zum gefährlichen Angriff siehe `SPG.GefaehrlicherAngriff`). -/
  angriffAnzunehmen : Bool
  /-- Ein Gefährdeter wohnt in der Wohnung. -/
  gefaehrdeterWohnt : Bool
  deriving DecidableEq, Repr

/-- § 38a Abs 1 SPG: Das Verbot darf angeordnet werden, wenn ein Angriff anzunehmen ist und ein
    Gefährdeter in der Wohnung wohnt.
    * @key p38a/abs1/satz1 -/
def darfAnordnen (l : Lage) : Bool := l.angriffAnzunehmen && l.gefaehrdeterWohnt

/-- § 38a Abs 1 SPG: Liegt ein Ort im Verbotsbereich (Umkreis von hundert Metern)? Das Modell nimmt
    die Entfernung (in Metern) als gegeben; „im Umkreis von hundert Metern“ heißt hier höchstens 100.
    Dasselbe Maß gilt für die Annäherung an den Gefährdeten.
    * @key p38a/abs1/satz2 -/
def imVerbotsbereich (entfernung : Nat) : Bool := decide (entfernung ≤ radiusMeter)

/-- § 38a Abs 2 Z 6, Abs 5 Satz 1 SPG: Wer sich bei aufrechtem Verbot im Verbotsbereich aufhält, ist
    wegzuweisen (Abs 2 Z 6) bzw. wegzuweisen ermächtigt (Abs 5 Satz 1). Das Modell sagt nur, ob die
    Wegweisung offensteht.
    * @key p38a/abs5/satz1 -/
def wegweisungMoeglich (verbotAufrecht : Bool) (entfernung : Nat) : Bool :=
  verbotAufrecht && imVerbotsbereich entfernung

/-- § 38a Abs 9 SPG: Die Sicherheitsbehörde darf auf Antrag eine örtliche oder zeitliche Ausnahme
    festlegen bei zwingender Notwendigkeit, wenn keine schutzwürdigen Interessen des Gefährdeten
    entgegenstehen; für die Wohnung nie.
    * @key p38a/abs9/satz1
    * @key p38a/abs9/satz2 -/
def ausnahmeZulaessig (zwingendNotwendig begruendeterAntrag schutzwuerdigeInteressen betrifftWohnung :
    Bool) : Bool :=
  zwingendNotwendig && begruendeterAntrag && !schutzwuerdigeInteressen && !betrifftWohnung

/-- § 38a Abs 3 Satz 2 SPG: Der Gefährder darf den Verbotsbereich nur in Gegenwart eines Organs
    aufsuchen, sofern keine Ausnahme nach Abs 9 vorliegt. `ausnahme` heißt: eine Ausnahme nach
    Abs 9 deckt den Besuch.
    * @key p38a/abs3/satz2 -/
def darfBereichAufsuchen (ausnahme organAnwesend : Bool) : Bool := ausnahme || organAnwesend

/-- Das Verhältnis zum Gericht für die Dauer nach § 38a Abs 10 SPG. -/
inductive Gericht where
  /-- Die Sicherheitsbehörde wird nicht über einen Antrag auf einstweilige Verfügung informiert. -/
  | keinAntrag
  /-- Information über den Antrag am Tag `info`; Zustellung der Entscheidung an den Antragsgegner am
      Tag `zustellung`. -/
  | antrag (info zustellung : Tag)
  /-- Information über den Antrag am Tag `info`; die Sicherheitsbehörde erfährt am Tag `kenntnis` von
      der Zurückziehung. -/
  | zurueckgezogen (info kenntnis : Tag)
  deriving DecidableEq, Repr

/-- § 38a Abs 10 SPG: Letzter Tag des Verbots, angeordnet am Tag `a`. Zwei Wochen (14 Tage); mit
    rechtzeitiger Information des Gerichts bis zur Zustellung der Entscheidung, höchstens vier
    Wochen; bei Zurückziehung mit der Kenntnis, frühestens nach zwei Wochen. Nach Abs 12 ohne
    Verschiebung nach § 33 Abs 2 AVG.
    * @key p38a/abs10/satz1
    * @key p38a/abs10/satz2
    * @key p38a/abs12 -/
def ende (a : Tag) : Gericht → Nat
  | .keinAntrag => a + 14
  | .antrag info z => if info ≤ a + 14 then min z (a + 28) else a + 14
  | .zurueckgezogen info k => if info ≤ a + 14 then max (a + 14) k else a + 14

/-- Lesart des alten § 38a Abs 8 SPG (Fassung vor BGBl. I Nr. 105/2019), siehe `## Spannungen`: wie
    `ende`, aber die Vierwochengrenze der Verlängerung gilt auch bei Zurückziehung. Das Modell verwendet
    `ende`. -/
def endeAltLesart (a : Tag) : Gericht → Nat
  | .zurueckgezogen info k => if info ≤ a + 14 then min (max (a + 14) k) (a + 28) else a + 14
  | g => ende a g

/-- Spannung (Erläuterungen zu IA 970/A XXVI. GP gegen den Wortlaut des Abs 10): Erfährt die
    Sicherheitsbehörde erst am 40. Tag von der Zurückziehung (Information des Gerichts am 10. Tag), endet
    das Verbot nach dem Wortlaut (`ende`) am 40. Tag, nach der Lesart des alten Abs 8 (`endeAltLesart`)
    am 28. Tag. -/
theorem ende_ne_endeAltLesart :
    ende 0 (.zurueckgezogen 10 40) = 40 ∧ endeAltLesart 0 (.zurueckgezogen 10 40) = 28 := by
  decide

/-- Das Verbot ist am Tag `heute` in Kraft: ab dem Tag der Anordnung bis einschließlich dem Endtag. -/
def aufrecht (a : Tag) (g : Gericht) (heute : Tag) : Bool := decide (a ≤ heute ∧ heute ≤ ende a g)

/-- § 38a Abs 8 Satz 1 SPG: Die Frist zur Kontaktaufnahme mit der Beratungsstelle endet fünf Tage nach
    der Anordnung (§ 32 Abs 1 AVG: der Tag der Anordnung zählt nicht). -/
def kontaktfristEnde (a : Tag) : Tag := a + 5

/-- § 25 Abs 4 SPG: Die Beratung soll mindestens sechs Beratungsstunden umfassen.
    * @key p25/abs4/satz2 -/
def mindestBeratungsstunden : Nat := 6

/-- Was der Gefährder bei der Gewaltpräventionsberatung getan hat. -/
structure Beratung where
  /-- Tag der Kontaktaufnahme mit der Beratungsstelle, falls geschehen. -/
  kontakt : Option Tag
  /-- Nimmt er aktiv an der Beratung teil? -/
  aktiv : Bool
  deriving DecidableEq, Repr

/-- Folge nach § 38a Abs 8 SPG. -/
inductive BeratungsFolge where
  /-- Das Verbot wurde nach Abs 7 aufgehoben: die Pflicht entfällt. -/
  | entfaellt
  /-- Kontakt binnen fünf Tagen und aktive Teilnahme. -/
  | erfuellt
  /-- Kein Kontakt oder keine aktive Teilnahme: Ladung zur Sicherheitsbehörde (Abs 8 Satz 3). -/
  | ladung
  /-- Kontakt erst nach Ablauf der Fünftagefrist: der Wortlaut des Abs 8 regelt die Folge nicht
      ausdrücklich (weder erfüllt noch ausdrücklich Ladung). -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 38a Abs 8 SPG.
    * @key p38a/abs8/satz1
    * @key p38a/abs8/satz3 -/
def beratungsFolge (a : Tag) (aufgehoben : Bool) (b : Beratung) : BeratungsFolge :=
  if aufgehoben then .entfaellt
  else match b.kontakt with
    | none => .ladung
    | some k =>
      if !b.aktiv then .ladung
      else if k ≤ kontaktfristEnde a then .erfuellt else .verspaetet

/-- § 38a Abs 8 Satz 2 SPG: Die erste Beratung findet längstens binnen 14 Tagen ab Kontaktaufnahme
    statt.
    * @key p38a/abs8/satz2 -/
def beratungRechtzeitig (kontakt ersteBeratung : Tag) : Bool := decide (ersteBeratung ≤ kontakt + 14)

/-- § 38a Abs 7 Satz 1 SPG: Die Überprüfung durch die Sicherheitsbehörde binnen drei Tagen.
    * @key p38a/abs7/satz1 -/
def ueberpruefungRechtzeitig (a pruefung : Tag) : Bool := decide (pruefung ≤ a + 3)

/-- § 38a Abs 5 Satz 2 SPG: Genügt die Liste der Kontrolltage der Pflicht, das Verbot zumindest einmal
    in den ersten drei Tagen der Geltung zu kontrollieren? (Zählung siehe „Nicht modelliert“.)
    * @key p38a/abs5/satz2 -/
def kontrolleGenuegt (a : Tag) (kontrollen : List Tag) : Bool :=
  kontrollen.any fun t => decide (a ≤ t ∧ t ≤ a + 3)

/-- § 38a Abs 11 Satz 2 SPG: Die Schlüssel können einem sonstigen Verfügungsberechtigten ausgefolgt
    werden, wenn sie zwei Wochen nach der nachweislichen Information nicht abgeholt wurden.
    * @key p38a/abs11/satz2 -/
def anAndereAusfolgbar (info heute : Tag) : Bool := decide (info + 14 < heute)

/-- § 38a Abs 11 Satz 3 SPG: Die Schlüssel gelten sechs Wochen nach Aufhebung oder Beendigung als
    verfallen.
    * @key p38a/abs11/satz3 -/
def schluesselVerfallen (beendigung heute : Tag) : Bool := decide (beendigung + 42 < heute)

/-! ## Beispiele -/

/-- Nicht-Leerheit der Voraussetzungen und der Folgen: jeder Ausgang kommt vor. -/
example :
    darfAnordnen ⟨true, true⟩ = true ∧ darfAnordnen ⟨false, true⟩ = false ∧
    darfAnordnen ⟨true, false⟩ = false ∧
    imVerbotsbereich 100 = true ∧ imVerbotsbereich 101 = false ∧
    wegweisungMoeglich true 40 = true ∧ wegweisungMoeglich true 400 = false ∧
    wegweisungMoeglich false 40 = false := by
  decide

/-- Ausnahmen: nur bei zwingender Notwendigkeit, nie für die Wohnung. -/
example :
    ausnahmeZulaessig true true false false = true ∧
    ausnahmeZulaessig true true false true = false ∧
    ausnahmeZulaessig false true false false = false ∧
    ausnahmeZulaessig true true true false = false ∧
    darfBereichAufsuchen false true = true ∧ darfBereichAufsuchen false false = false := by
  decide

/-- Die Beratung: jeder Ausgang kommt vor. -/
example :
    beratungsFolge 100 false ⟨some 104, true⟩ = .erfuellt ∧
    beratungsFolge 100 false ⟨none, false⟩ = .ladung ∧
    beratungsFolge 100 false ⟨some 102, false⟩ = .ladung ∧
    beratungsFolge 100 false ⟨some 106, true⟩ = .verspaetet ∧
    beratungsFolge 100 true ⟨none, false⟩ = .entfaellt := by
  decide

/-- Die Dauer: ohne Antrag zwei Wochen; mit Antrag bis zur Zustellung; mit verspäteter Information
    zwei Wochen; mit Zustellung nach mehr als vier Wochen höchstens vier Wochen; Zurückziehung. -/
example :
    ende 0 .keinAntrag = 14 ∧ ende 0 (.antrag 10 20) = 20 ∧ ende 0 (.antrag 15 20) = 14 ∧
    ende 0 (.antrag 10 40) = 28 ∧ ende 0 (.zurueckgezogen 10 8) = 14 ∧
    ende 0 (.zurueckgezogen 10 20) = 20 := by
  decide

/-- Kontrolle, Überprüfung, Schlüssel. -/
example :
    kontrolleGenuegt 0 [2] = true ∧ kontrolleGenuegt 0 [5, 9] = false ∧
    ueberpruefungRechtzeitig 0 3 = true ∧ ueberpruefungRechtzeitig 0 4 = false ∧
    anAndereAusfolgbar 20 35 = true ∧ anAndereAusfolgbar 20 34 = false ∧
    schluesselVerfallen 20 63 = true ∧ schluesselVerfallen 20 62 = false := by
  decide

/-! ## Sätze -/

/-- Befund: Ohne Antrag endet das Verbot zwei Wochen nach der Anordnung. -/
theorem ohne_antrag_zwei_wochen (a : Nat) : ende a .keinAntrag = a + 14 := rfl

/-- Befund: Mit rechtzeitiger Information des Gerichts und ohne Zurückziehung dauert das Verbot
    höchstens vier Wochen. -/
theorem ende_hoechstens_vier_wochen (a info z : Nat) : ende a (.antrag info z) ≤ a + 28 := by
  by_cases h : info ≤ a + 14
  · have e : ende a (.antrag info z) = min z (a + 28) := by simp [ende, h]
    rw [e]; omega
  · have e : ende a (.antrag info z) = a + 14 := by simp [ende, h]
    rw [e]; omega

/-- Befund: Wird das Gericht erst nach Ablauf der zwei Wochen befasst, bleibt es bei zwei Wochen. -/
theorem verspaetete_information_zaehlt_nicht (a info z : Nat) (h : a + 14 < info) :
    ende a (.antrag info z) = a + 14 := by
  have h' : ¬ info ≤ a + 14 := by omega
  simp [ende, h']

/-- Befund: Die Zurückziehung beendet das Verbot nie vor Ablauf von zwei Wochen. -/
theorem zurueckziehung_nie_vor_zwei_wochen (a info k : Nat) :
    a + 14 ≤ ende a (.zurueckgezogen info k) := by
  by_cases h : info ≤ a + 14
  · have e : ende a (.zurueckgezogen info k) = max (a + 14) k := by simp [ende, h]
    rw [e]; omega
  · have e : ende a (.zurueckgezogen info k) = a + 14 := by simp [ende, h]
    rw [e]; omega

/-- Befund (§ 38a Abs 12): Das Ende ohne Antrag liegt auf demselben Wochentag wie die Anordnung; es
    gibt keine Verschiebung auf einen Werktag (§ 33 Abs 2 AVG gilt hier nicht). -/
theorem ende_gleicher_wochentag (a : Nat) : wtNr (ende a .keinAntrag) = wtNr a := by
  simp only [ende, wtNr]
  omega

/-- Befund: Ein am Samstag, dem 5. Dezember 2026, angeordnetes Verbot endet am Samstag, dem
    19. Dezember 2026; eine Frist nach vollem AVG (§ 33 Abs 2) hätte erst am Montag, dem
    21. Dezember 2026, geendet. Ein am Freitag, dem 4. Dezember 2026, angeordnetes Verbot endet nach
    zwei Wochen am Freitag, dem 18. Dezember 2026. -/
theorem samstag_endet_samstag :
    ende (tagNr 2026 12 5) .keinAntrag = tagNr 2026 12 19 ∧
    wtNr (tagNr 2026 12 19) = 5 ∧
    fristEndeWochen kalender2026 (tagNr 2026 12 5) 2 = tagNr 2026 12 21 ∧
    ende (tagNr 2026 12 4) .keinAntrag = tagNr 2026 12 18 := by
  decide

/-- Befund: Für die Wohnung selbst gibt es nie eine Ausnahme. -/
theorem keine_ausnahme_fuer_die_wohnung (a b c : Bool) : ausnahmeZulaessig a b c true = false := by
  simp [ausnahmeZulaessig]

/-- Befund: Eine Ausnahme setzt zwingende Notwendigkeit voraus. -/
theorem ausnahme_braucht_notwendigkeit (b c d : Bool) : ausnahmeZulaessig false b c d = false := by
  simp [ausnahmeZulaessig]

/-- Befund: Die Ladung nach Abs 8 trifft genau dann, wenn nicht aufgehoben wurde und der Gefährder
    keinen Kontakt aufnimmt oder nicht aktiv teilnimmt. -/
theorem beratung_ladung_nur_bei_fehlendem_kontakt_oder_teilnahme (a : Nat) (b : Beratung) :
    beratungsFolge a false b = .ladung ↔ (b.kontakt = none ∨ b.aktiv = false) := by
  obtain ⟨kontakt, aktiv⟩ := b
  cases kontakt with
  | none => simp [beratungsFolge]
  | some k =>
    cases aktiv <;> by_cases h : k ≤ kontaktfristEnde a <;> simp [beratungsFolge, h]

/-- Befund: Wer rechtzeitig Kontakt aufnimmt und aktiv teilnimmt, erfüllt die Pflicht. -/
theorem rechtzeitiger_kontakt_erfuellt (a k : Nat) (h : k ≤ a + 5) :
    beratungsFolge a false ⟨some k, true⟩ = .erfuellt := by
  simp [beratungsFolge, kontaktfristEnde, h]

end AustrianLawLean.SPG.Betretungsverbot
