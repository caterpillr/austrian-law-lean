import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Versetzung, Verwendungsänderung und Überstellung (§§ 38, 40, 41 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 38 (`NOR40145312`), § 40 (`NOR12107856`), § 41 (`NOR40139286`). Alle drei lauten in der Fassung vom 2. Jänner 2027 gleich;
eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 38 Abs 1 und 2 BDG:** „Eine Versetzung liegt vor, wenn der Beamte einer anderen Dienststelle zur dauernden Dienstleistung
  zugewiesen wird. (2) Die Versetzung ist von Amts wegen zulässig, wenn ein wichtiges dienstliches Interesse daran besteht.
  Während des provisorischen Dienstverhältnisses ist eine Versetzung auch ohne wichtiges dienstliches Interesse zulässig.“
* **§ 38 Abs 3 BDG:** „Ein wichtiges dienstliches Interesse liegt insbesondere vor 1. bei Änderungen der Verwaltungsorganisation,
  2. bei der Auflassung von Arbeitsplätzen, 3. bei Besetzung eines freien Arbeitsplatzes einer anderen Dienststelle, für den keine
  geeigneten Bewerberinnen oder Bewerber vorhanden sind, 4. wenn die Beamtin oder der Beamte nach § 81 Abs. 1 Z 3 den zu
  erwartenden Arbeitserfolg nicht aufgewiesen hat oder 5. wenn über die Beamtin oder den Beamten eine Disziplinarstrafe
  rechtskräftig verhängt wurde und wegen der Art und Schwere der von ihr oder ihm begangenen Dienstpflichtverletzung die
  Belassung der Beamtin oder des Beamten in der Dienststelle nicht vertretbar erscheint.“
* **§ 38 Abs 4 BDG:** „Bei einer Versetzung an einen anderen Dienstort von Amts wegen sind die persönlichen, familiären und
  sozialen Verhältnisse des Beamten zu berücksichtigen. Eine solche Versetzung ist – ausgenommen in den Fällen des Abs. 3 Z 4 und
  5 sowie in jenen Fällen, in denen abweichend vom Abs. 3 Z 5 noch keine rechtskräftige Disziplinarstrafe verhängt worden ist –
  unzulässig, wenn sie 1. für die Beamtin oder den Beamten einen wesentlichen wirtschaftlichen Nachteil bedeuten würde und
  2. eine andere geeignete Beamtin oder ein anderer geeigneter Beamter derselben Dienststelle und derselben Verwendungsgruppe zur
  Verfügung steht, bei der oder dem dies nicht der Fall ist.“
* **§ 38 Abs 5 BDG:** „Eine Versetzung der Beamtin oder des Beamten in ein anderes Ressort bedarf bei sonstiger Nichtigkeit des
  Bescheids der Zustimmung der Leiterin oder des Leiters des anderen Ressorts.“
* **§ 38 Abs 6 BDG:** „Ist die Versetzung des Beamten von Amts wegen in Aussicht genommen, so ist er hievon schriftlich unter
  Bekanntgabe seiner neuen Dienststelle und seiner neuen Verwendung mit dem Beifügen zu verständigen, daß es ihm freisteht, gegen
  die beabsichtigte Maßnahme binnen zwei Wochen nach Zustellung Einwendungen vorzubringen. Werden innerhalb der angegebenen Frist
  solche Einwendungen nicht vorgebracht, so gilt dies als Zustimmung zur Versetzung.“
* **§ 38 Abs 7 Satz 2 BDG:** „Eine Beschwerde gegen diesen Bescheid hat keine aufschiebende Wirkung.“
* **§ 38 Abs 10 BDG:** „[…] Eine Überstellung kann von Amts wegen entweder in eine Verwendungsgruppe, die der gleichen Ziffer wie
  die aktuelle Verwendungsgruppe der Beamtin oder des Beamten zuzuordnen ist, oder in eine Verwendungsgruppe, die einer der
  Bezeichnung nach niedrigeren Ziffer als die aktuelle Verwendungsgruppe der Beamtin oder des Beamten zuzuordnen ist,
  erfolgen.“ (Die Ziffern: 1. Höherer Dienst, 2. Gehobener Dienst, 3. Fachdienst, 4. Qualifizierter mittlerer Dienst, 5. Mittlerer
  Dienst, 6. Qualifizierter Hilfsdienst und Hilfsdienst, jeweils „und vergleichbare Verwendungen“.)
* **§ 40 Abs 1 BDG:** „Wird der Beamte von seiner bisherigen unbefristeten oder befristeten Verwendung abberufen, so ist ihm
  gleichzeitig, wenn dies jedoch aus Rücksichten des Dienstes nicht möglich ist, spätestens zwei Monate nach der Abberufung eine
  neue Verwendung in seiner Dienststelle zuzuweisen.“
* **§ 40 Abs 2 BDG:** „Die Abberufung des Beamten von seiner bisherigen Verwendung ist einer Versetzung gleichzuhalten, wenn
  1. die neue Verwendung der bisherigen Verwendung des Beamten nicht mindestens gleichwertig ist oder 2. durch die neue Verwendung
  eine Verschlechterung für die Beförderung des Beamten in eine höhere Dienstklasse oder Dienststufe zu erwarten ist oder 3. dem
  Beamten keine neue Verwendung zugewiesen wird.“
* **§ 40 Abs 3 BDG:** „Die neue Verwendung ist der bisherigen Verwendung gleichwertig, wenn sie innerhalb derselben
  Verwendungsgruppe derselben Funktions- oder Dienstzulagengruppe zugeordnet ist.“
* **§ 40 Abs 4 BDG:** „Abs. 2 gilt nicht 1. für die Zuweisung einer drei Monate nicht übersteigenden vorübergehenden Verwendung,
  wenn dem Beamten daran anschließend eine der bisherigen Verwendung zumindest gleichwertige Verwendung zugewiesen wird, 2. für
  die Beendigung der vorläufigen Ausübung einer höheren Verwendung zur Vertretung eines an der Dienstausübung verhinderten oder
  zur provisorischen Führung der Funktion an Stelle des aus dieser Funktion ausgeschiedenen Beamten und 3. für das Enden des
  Zeitraums einer befristeten Ernennung des Beamten, ohne daß dieser weiterbestellt wird.“
* **§ 41 Abs 1 BDG:** „§ 38 Abs. 2 bis 4, 6 und 7, § 39 Abs. 2 bis 4 und § 40 Abs. 2 sind auf Dienstbereiche nicht anzuwenden,
  bei denen es nach der Natur des Dienstes notwendig ist, die Beamten nach einiger Zeit zu einer anderen Dienststelle zu
  versetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §38" --gericht Vwgh --text` (676 Treffer) und `… §40` (456 Treffer), je die ersten zehn gelesen.
* **VwGH Ra 2022/12/0158 (ECLI:AT:VWGH:2025:RA2022120158.L07):** »Auch eine länger zurückliegende Organisationsänderung kann ein
  wichtiges dienstliches Interesse begründen, wenn dem Beamten nach wie vor dienstrechtlich wirksam ein Arbeitsplatz zugewiesen
  ist, der organisationsrechtlich (lediglich) bis zum Inkrafttreten dieser Organisationsänderung existent war«. Das Modell lässt
  für Abs 3 Z 1 keine zeitliche Grenze zu (Anlass `aenderungVerwaltungsorganisation`).
* **VwGH Ra 2022/12/0158 (ECLI:AT:VWGH:2025:RA2022120158.L06, Stammrechtssatz GRS wie 2012/12/0116):** Bei einer anderen qualifizierten Verwendungsänderung als jener nach § 40 Abs 2 Z 3 ist die Dienstbehörde im Rahmen ihrer Fürsorgepflicht verpflichtet, von mehreren Möglichkeiten die für den Beamten schonendste zu wählen; er soll eine gleichwertige oder, wenn das nicht möglich ist, eine möglichst adäquate Verwendung erhalten. Das Modell bildet nur die gesetzliche Gleichwertigkeit des Abs 3 ab, nicht die Auswahl des »schonendsten Mittels«.
* **VwGH Ra 2023/12/0097 (ECLI:AT:VWGH:2026:RA2023120097.L02, GRS wie Ra 2023/12/0006):** § 8 Abs 2 BDG (schriftliche Zustimmung
  bei Überstellung in eine niedrigere Verwendungsgruppe) gilt auch in den Fällen des § 38 Abs 10; das Gesetz lasse nicht erkennen,
  dass er dort nicht anzuwenden wäre. Das Modell lässt deshalb eine Überstellung in eine niedrigere Gruppe von Amts wegen nicht zu
  (`ueberstellung_abwaerts_nur_mit_zustimmung`).
* **VwGH Ra 2023/12/0082 (ECLI:AT:VWGH:2026:RA2023120082.L01, GRS wie Ra 2019/12/0020):** Eine tatsächlich erfolgte Versetzung wird
  mit Beschwerde gegen den Versetzungsbescheid bekämpft, eine durch Weisung erfolgte Dienstzuteilung mit einem zulässigen
  Feststellungsbegehren. Das Modell prüft nur die Voraussetzungen der Versetzung, nicht den Rechtsschutz.
* **VwGH Ra 2023/12/0087 (ECLI:AT:VWGH:2026:RA2023120087.L02, GRS wie 2013/12/0196):** Dem Beamten kommt kein subjektives Recht auf
  tatsächliche Erbringung der ihm zugewiesenen Aufgaben zu. Kein Modellbaustein.

## Befunde

* **Provisorisch ohne Interesse (`provisorisch_ohne_interesse_zulaessig`):** Im provisorischen Dienstverhältnis genügt jede Versetzung
  innerhalb des Ressorts, auch ohne wichtiges dienstliches Interesse. Das Ortsverbot des Abs 4 bleibt aber daneben.
* **Nichtigkeit (`ressortwechsel_ohne_zustimmung_nichtig`):** Fehlt die Zustimmung der Leiterin oder des Leiters des anderen Ressorts, ist der
  Bescheid nichtig, gleichgültig, wie gut die Gründe sind und auch bei einem Dienstbereich nach § 41.
* **Ortsverbot nur ohne Z 4 und Z 5 (`ortsverbot_nicht_bei_z4_z5`):** Das Verbot einer Versetzung an einen anderen Dienstort mit wesentlichem
  wirtschaftlichem Nachteil (bei verfügbarer anderer geeigneter Beamter) gilt nicht bei mangelndem Arbeitserfolg und nicht bei einer
  Disziplinarstrafe, auch nicht, wenn sie (abweichend von Z 5) noch nicht rechtskräftig ist.
* **Dienstbereiche (`dienstbereich_ohne_interessenpruefung`):** Bei Dienstbereichen, in denen turnusmäßig versetzt wird (§ 41 Abs 1), fällt die
  Prüfung des Interesses und des Ortsverbots weg.
* **Überstellung (`ueberstellung_von_amts_wegen_nur_gleich_oder_hoeher`):** Von Amts wegen darf nur in die gleiche oder eine höhere Gruppe (kleinere
  Ziffer) überstellt werden (Schranke des § 38 Abs 10; Abs 9 verlangt von Amts wegen zusätzlich ein wichtiges dienstliches
  Interesse, das das Modell nicht prüft). Der Satz entfaltet nur die Definition `ueberstellung`: **ausgewiesen.**
* **Verwendungsänderung (`abberufung_gleichwertig_keine_versetzung`, `abberufung_ohne_zuweisung_ist_versetzung`):** Eine Abberufung ist einer
  Versetzung gleichzuhalten, wenn die neue Verwendung nicht gleichwertig ist, die Beförderungsaussichten verschlechtert oder keine
  neue Verwendung (rechtzeitig) zugewiesen wird. Die Ausnahmen des Abs 4 gelten nur in ihrem engen Rahmen.

**Annahmen und Lesarten:**
* Ein „wichtiges dienstliches Interesse“ ist ein Wertungsbegriff. Das Modell kennt die fünf Beispiele des Abs 3 und `sonstiges`, weil
  die Aufzählung („insbesondere“) nicht abschließend ist; ob ein sonstiges Interesse „wichtig“ ist, bleibt Wertung des Aufrufers.
* „Keine neue Verwendung zugewiesen“ (Abs 2 Z 3) wird als ‚nicht spätestens zwei Monate nach der Abberufung zugewiesen‘ gelesen
  (Verbindung mit Abs 1); die Frist wird mit `Datum.plusMonate` gerechnet (Klemmregel am Monatsende). **Issue-Kandidat.**
* Die Frist zur Einwendung (zwei Wochen nach Zustellung) wird als 14 Tage nach dem Zustelltag gerechnet. Nach § 1 Abs 1 DVG ist auf Verfahren in
  Dienstrechtsangelegenheiten das AVG anzuwenden; das Ende wird deshalb nach § 33 Abs 2 AVG verschoben (Samstag, Sonntag, Feiertag,
  Karfreitag, 24. Dezember). Der Postlauf (§ 33 Abs 3 AVG) ist nicht modelliert: Das Einwendungsdatum ist der Tag der Aufgabe oder
  Einbringung.
* ‚Abs 3 Z 5 ohne Rechtskraft‘ wird als eigener Fall `disziplinarOhneRechtskraft` geführt; ob dafür ein Disziplinarverfahren anhängig sein muss,
  sagt der Text nicht.

## Nicht modelliert

* § 39 (Dienstzuteilung, Modul `Zuteilung`), § 8 Abs 2 (Zustimmung) und die Mitwirkung der Personalvertretung.
* Die Feststellung nach § 38 Abs 7 Satz 1, ob die Gründe zu vertreten sind (§§ 141a, 145b, 152c BDG).

@nicht-modelliert p38/abs7/satz1: Form: Versetzung mit Bescheid, der feststellt, ob die Gründe zu vertreten sind; die Feststellung nach §§ 141a, 145b, 152c ist nicht modelliert
@nicht-modelliert p38/abs7/satz2: die Beschwerde hat keine aufschiebende Wirkung; Folge ohne Voraussetzung
@nicht-modelliert p38/abs7/satz3: keine dauernde Nachbesetzung vor Rechtskraft; keine Rechnung
@nicht-modelliert p38/abs8: angemessene Übersiedlungsfrist bei anderem Dienstort; der Wortlaut nennt keine Dauer
@nicht-modelliert p40/abs1/satz2: § 112 (Suspendierung) bleibt unberührt
@nicht-modelliert p38/abs4/satz1: Berücksichtigungsgebot für die Verhältnisse bei anderem Dienstort; Abwägung ohne bestimmte Folge, das Verbot steht in Satz 2
@nicht-modelliert p38/abs10/satz1: Einleitung der Zusammenfassung der Verwendungsgruppen
* Gehaltsrechtliche Folgen von Versetzung und Verwendungsänderung (Verwendungszulage, Abzug nach § 40 GehG, AP 133).
* Die Auswahl des „schonendsten Mittels“ (siehe oben) und der Rechtsschutz (Beschwerde, Feststellungsantrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 40, 41 BDG (Versetzung, Verwendungsänderung, Überstellung), VwGH Ra 2022/12/0158, Ra 2023/12/0097, Ra 2023/12/0082 | `ressortwechsel_ohne_zustimmung_nichtig`, `provisorisch_ohne_interesse_zulaessig`, `ortsverbot_nicht_bei_z4_z5`, `dienstbereich_ohne_interessenpruefung`, `ueberstellung_von_amts_wegen_nur_gleich_oder_hoeher`, `ueberstellung_abwaerts_nur_mit_zustimmung`, `abberufung_gleichwertig_keine_versetzung`, `abberufung_ohne_zuweisung_ist_versetzung`, `keine_zuweisung_nicht_rechtzeitig`

namespace AustrianLawLean.BDG.Verwendung

open AustrianLawLean.Grundlagen

/-! ## Versetzung (§ 38 BDG) -/

/-- Anlässe, die das „wichtiges dienstliches Interesse“ des § 38 Abs 3 BDG begründen, und der Auffangfall `sonstiges`
    (die Aufzählung ist nicht abschließend: „insbesondere“). -/
inductive Versetzungsanlass where
  /-- Z 1: Änderungen der Verwaltungsorganisation (auch länger zurückliegende, VwGH Ra 2022/12/0158). -/
  | aenderungVerwaltungsorganisation
  /-- Z 2: Auflassung von Arbeitsplätzen. -/
  | auflassungArbeitsplatz
  /-- Z 3: Besetzung eines freien Arbeitsplatzes einer anderen Dienststelle ohne geeignete Bewerber. -/
  | besetzungFreierArbeitsplatz
  /-- Z 4: Der zu erwartende Arbeitserfolg (§ 81 Abs 1 Z 3) wurde nicht aufgewiesen. -/
  | arbeitserfolgNichtAufgewiesen
  /-- Z 5: Disziplinarstrafe rechtskräftig, Belassung in der Dienststelle wegen Art und Schwere nicht vertretbar. -/
  | disziplinarstrafeRechtskraeftig
  /-- Sonstiges wichtiges dienstliches Interesse (Wertung des Aufrufers). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Sachverhalt einer beabsichtigten Versetzung von Amts wegen (§ 38 BDG). -/
structure Versetzung where
  /-- Der Beamte steht im provisorischen Dienstverhältnis (Abs 2 Satz 2). -/
  provisorisch : Bool
  /-- Die vorliegenden Anlässe des wichtigen dienstlichen Interesses (Abs 3). -/
  anlaesse : List Versetzungsanlass
  /-- Versetzung an einen anderen Dienstort (Abs 4). -/
  andererDienstort : Bool
  /-- Wesentlicher wirtschaftlicher Nachteil für den Beamten (Abs 4 Z 1, Wertung). -/
  wesentlicherNachteil : Bool
  /-- Ein anderer geeigneter Beamter derselben Dienststelle und Verwendungsgruppe steht zur Verfügung, bei dem dies nicht der
      Fall ist (Abs 4 Z 2). -/
  andererGeeigneterOhneNachteil : Bool
  /-- Abweichend von Abs 3 Z 5 noch keine rechtskräftige Disziplinarstrafe (Abs 4 Ausnahme). -/
  disziplinarOhneRechtskraft : Bool
  /-- Versetzung in ein anderes Ressort (Abs 5). -/
  anderesRessort : Bool
  /-- Zustimmung der Leiterin oder des Leiters des anderen Ressorts liegt vor. -/
  zustimmungAnderesRessort : Bool
  /-- Dienstbereich nach § 41 Abs 1 (turnusmäßige Versetzung nach der Natur des Dienstes). -/
  dienstbereichNachParagraph41 : Bool

/-- Ergebnis der Prüfung einer Versetzung von Amts wegen. -/
inductive Versetzungspruefung where
  /-- Zulässig. -/
  | zulaessig
  /-- Kein wichtiges dienstliches Interesse (und kein provisorisches Dienstverhältnis): unzulässig (Abs 2). -/
  | unzulaessigKeinInteresse
  /-- Ortsverbot des Abs 4: wesentlicher wirtschaftlicher Nachteil bei verfügbarem anderen geeigneten Beamten. -/
  | unzulaessigWirtschaftlicherNachteil
  /-- Bescheid nichtig, weil die Zustimmung des anderen Ressorts fehlt (Abs 5). -/
  | nichtigOhneZustimmungRessort
  deriving DecidableEq, Repr

/-- Liegt ein Anlass nach Abs 3 Z 4 oder Z 5 vor? -/
def z4OderZ5 (as : List Versetzungsanlass) : Bool :=
  as.contains .arbeitserfolgNichtAufgewiesen || as.contains .disziplinarstrafeRechtskraeftig

/-- § 38 Abs 2, 4, 5 BDG und § 41 Abs 1 BDG: Prüfung in der Reihenfolge Abs 5 (Nichtigkeit), § 41 (Entfall der Abs 2 bis 4),
    Abs 2 (Interesse), Abs 4 (Ortsverbot).
    @key p38/abs2/satz1 @key p38/abs2/satz2 @key p38/abs3/satz1 @key p38/abs3/z1 @key p38/abs3/z2 @key p38/abs3/z3 @key p38/abs3/z4
    @key p38/abs3/z5 @key p38/abs4/satz2 @key p38/abs4/z1 @key p38/abs4/z2 @key p38/abs5 -/
def pruefeVersetzung (v : Versetzung) : Versetzungspruefung :=
  if v.anderesRessort && !v.zustimmungAnderesRessort then .nichtigOhneZustimmungRessort
  else if v.dienstbereichNachParagraph41 then .zulaessig
  else if !v.provisorisch && v.anlaesse.isEmpty then .unzulaessigKeinInteresse
  else if v.andererDienstort && v.wesentlicherNachteil && v.andererGeeigneterOhneNachteil && !z4OderZ5 v.anlaesse
      && !v.disziplinarOhneRechtskraft then .unzulaessigWirtschaftlicherNachteil
  else .zulaessig

/-- Befund: Fehlt bei einem Ressortwechsel die Zustimmung des anderen Ressorts, ist der Bescheid nichtig; nichts anderes
    rettet ihn (§ 38 Abs 5, auch bei einem Dienstbereich nach § 41). -/
theorem ressortwechsel_ohne_zustimmung_nichtig (v : Versetzung) (h1 : v.anderesRessort = true)
    (h2 : v.zustimmungAnderesRessort = false) :
    pruefeVersetzung v = .nichtigOhneZustimmungRessort := by
  simp [pruefeVersetzung, h1, h2]

/-- Befund: Im provisorischen Dienstverhältnis genügt eine Versetzung ohne wichtiges dienstliches Interesse, wenn weder ein
    Ressortwechsel ohne Zustimmung noch das Ortsverbot greift. -/
theorem provisorisch_ohne_interesse_zulaessig (v : Versetzung) (hp : v.provisorisch = true) (hl : v.anlaesse = [])
    (hr : v.anderesRessort = false) (ho : v.andererDienstort = false) :
    pruefeVersetzung v = .zulaessig := by
  simp [pruefeVersetzung, hp, hl, hr, ho]

/-- Befund: Das Ortsverbot gilt nicht, wenn ein Anlass nach Abs 3 Z 4 oder Z 5 vorliegt. -/
theorem ortsverbot_nicht_bei_z4_z5 (v : Versetzung) (hr : v.anderesRessort = false) (hd : v.dienstbereichNachParagraph41 = false)
    (hz : z4OderZ5 v.anlaesse = true) :
    pruefeVersetzung v ≠ .unzulaessigWirtschaftlicherNachteil := by
  simp [pruefeVersetzung, hr, hd, hz]
  intro h
  split at h <;> simp at h

/-- Befund: Bei einem Dienstbereich nach § 41 Abs 1 ist ohne Ressortwechsel immer zulässig. -/
theorem dienstbereich_ohne_interessenpruefung (v : Versetzung) (hr : v.anderesRessort = false)
    (hd : v.dienstbereichNachParagraph41 = true) : pruefeVersetzung v = .zulaessig := by
  simp [pruefeVersetzung, hr, hd]

/-- Beispiele (alle Ausgänge). Felder: provisorisch, Anlässe, anderer Dienstort, Nachteil, anderer Geeigneter,
    Disziplinar ohne Rechtskraft, anderes Ressort, Zustimmung, Dienstbereich. -/
example :
    pruefeVersetzung ⟨false, [.auflassungArbeitsplatz], false, false, false, false, false, false, false⟩ = .zulaessig ∧
    pruefeVersetzung ⟨false, [], false, false, false, false, false, false, false⟩ = .unzulaessigKeinInteresse ∧
    pruefeVersetzung ⟨false, [.auflassungArbeitsplatz], true, true, true, false, false, false, false⟩ =
      .unzulaessigWirtschaftlicherNachteil ∧
    pruefeVersetzung ⟨false, [.arbeitserfolgNichtAufgewiesen], true, true, true, false, false, false, false⟩ = .zulaessig ∧
    pruefeVersetzung ⟨false, [.sonstiges], true, true, true, true, false, false, false⟩ = .zulaessig ∧
    pruefeVersetzung ⟨false, [.auflassungArbeitsplatz], false, false, false, false, true, false, false⟩ =
      .nichtigOhneZustimmungRessort := by
  decide

/-- § 38 Abs 1: Eine Versetzung ist die Zuweisung zur dauernden Dienstleistung bei einer anderen Dienststelle. @key p38/abs1 -/
def istVersetzung (andereDienststelle dauernd : Bool) : Bool := andereDienststelle && dauernd

/-- § 38 Abs 9 und § 41 Abs 2: Überstellung in eine andere Besoldungs- oder Verwendungsgruppe auf Antrag oder von Amts wegen aus wichtigem
    dienstlichem Interesse (Satz 2: Abs 2 letzter Satz und Abs 3 bis 8 sinngemäß). Ohne Antrag und Interesse nicht nach Abs 9.
    @key p38/abs9/satz1 @key p38/abs9/satz2 -/
def ueberstellungGrundlage (antrag wichtigesInteresse : Bool) : Bool := antrag || wichtigesInteresse

/-- § 41 Abs 2: Aus einem Dienstbereich nach Abs 1 in ein anderes Ressort ist mit Bescheid zu versetzen. @key p41/abs2 -/
def bescheidBeiRessortwechselAusDienstbereich (dienstbereich anderesRessort : Bool) : Bool := dienstbereich && anderesRessort

/-- § 41 Abs 3 und 4: Welche Bereiche unter Abs 1 fallen, abgesehen von der Natur des Dienstes: Bundesheer-Einheiten mit hohem
    Bereitschaftsgrad für Auslandseinsätze, und Beamte der Verwendungsgruppe E 2b in den ersten zwei Jahren ab der Ernennung im Bereich einer
    Landespolizeidirektion.
    @key p41/abs1 @key p41/abs3 @key p41/abs4/satz1 @key p41/abs4/z1 @key p41/abs4/z2 @key p41/abs4/s1 -/
def dienstbereichParagraph41 (naturDesDienstes bereitschaftseinheitHeer verwendungsgruppeE2bInLpd : Bool)
    (ernennungE2b : Datum) (versetzung : Datum) : Bool :=
  naturDesDienstes || bereitschaftseinheitHeer || (verwendungsgruppeE2bInLpd && versetzung.lt (ernennungE2b.plusJahre 2))

example : istVersetzung true true = true ∧ istVersetzung true false = false ∧ istVersetzung false true = false ∧
    ueberstellungGrundlage true false = true ∧
    ueberstellungGrundlage false true = true ∧ ueberstellungGrundlage false false = false ∧
    bescheidBeiRessortwechselAusDienstbereich true true = true ∧ bescheidBeiRessortwechselAusDienstbereich true false = false ∧
    bescheidBeiRessortwechselAusDienstbereich false true = false := by
  decide

example : dienstbereichParagraph41 true false false ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = true ∧
    dienstbereichParagraph41 false true false ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = true ∧
    dienstbereichParagraph41 false false true ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = true ∧
    dienstbereichParagraph41 false false true ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = false ∧
    dienstbereichParagraph41 false false false ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ = false := by
  decide +kernel

/-- Ergebnis der Einwendung nach § 38 Abs 6 BDG. -/
inductive Einwendungsfolge where
  /-- Rechtzeitig eingewendet: Es gilt keine Zustimmung. -/
  | rechtzeitigEingewendet
  /-- Keine (rechtzeitige) Einwendung: gilt als Zustimmung. -/
  | zustimmungFingiert
  deriving DecidableEq, Repr

/-- Letzter Tag der Einwendungsfrist: zwei Wochen nach Zustellung, nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (siehe oben). -/
def einwendungsfristEnde (zustellung : Datum) : Datum := Fristende.fristendeAvg33 (zustellung.plusTage 14)

/-- § 38 Abs 6 BDG: Einwendung am Tag `einwendung` (falls vorhanden) gegen die in Aussicht genommene Versetzung. Nicht bei Dienstbereichen
    nach § 41 Abs 1, für die Abs 6 nicht gilt.
    @key p38/abs6/satz1 @key p38/abs6/satz2 -/
def einwendungsfolge (zustellung : Datum) (einwendung : Option Datum) : Einwendungsfolge :=
  match einwendung with
  | none => .zustimmungFingiert
  | some d => if d.le (einwendungsfristEnde zustellung) then .rechtzeitigEingewendet else .zustimmungFingiert

/-- Beispiele: Zustellung am 1. Dezember 2026, Frist bis zum 15. Dezember 2026. -/
example :
    einwendungsfolge ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) = .rechtzeitigEingewendet ∧
    einwendungsfolge ⟨2026, 12, 1⟩ (some ⟨2026, 12, 16⟩) = .zustimmungFingiert ∧
    einwendungsfolge ⟨2026, 12, 1⟩ none = .zustimmungFingiert := by
  decide +kernel

/-- Das Ende fällt auf Samstag, 12. Dezember 2026, und verschiebt sich auf Montag, 14. Dezember. -/
example : einwendungsfristEnde ⟨2026, 11, 28⟩ = ⟨2026, 12, 14⟩ ∧
    einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 14⟩) = .rechtzeitigEingewendet ∧
    einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 15⟩) = .zustimmungFingiert := by
  decide +kernel

/-! ## Überstellung (§ 38 Abs 10 BDG) -/

/-- Die sechs zusammengefassten Gruppen des § 38 Abs 10 BDG (jeweils „und vergleichbare Verwendungen“). -/
inductive Verwendungsgruppe where
  /-- Höherer Dienst. -/
  | hoeherer
  /-- Gehobener Dienst. -/
  | gehobener
  /-- Fachdienst. -/
  | fachdienst
  /-- Qualifizierter mittlerer Dienst. -/
  | qualifiziertMittlerer
  /-- Mittlerer Dienst. -/
  | mittlerer
  /-- Qualifizierter Hilfsdienst und Hilfsdienst. -/
  | hilfsdienst
  deriving DecidableEq, Repr

/-- Die Ziffer der Gruppe nach § 38 Abs 10 (1 bis 6).
    @key p38/abs10/z1 @key p38/abs10/z2 @key p38/abs10/z3 @key p38/abs10/z4 @key p38/abs10/z5 @key p38/abs10/z6 -/
def Verwendungsgruppe.ziffer : Verwendungsgruppe → Nat
  | .hoeherer => 1
  | .gehobener => 2
  | .fachdienst => 3
  | .qualifiziertMittlerer => 4
  | .mittlerer => 5
  | .hilfsdienst => 6

/-- Ergebnis der Prüfung einer Überstellung. -/
inductive Ueberstellung where
  /-- Die Gruppenschranke des Abs 10 ist eingehalten: in die gleiche oder eine höhere Gruppe (kleinere oder gleiche Ziffer).
      Das ist nur die Schranke; von Amts wegen verlangt Abs 9 außerdem ein wichtiges dienstliches Interesse (nicht modelliert). -/
  | gruppenschrankeEingehalten
  /-- Nicht von Amts wegen: nur mit Zustimmung (§ 8 Abs 2 BDG, VwGH Ra 2023/12/0097) oder auf Antrag. -/
  | nurMitZustimmungOderAntrag
  deriving DecidableEq, Repr

/-- § 38 Abs 10 BDG: Gruppenschranke der Überstellung von Amts wegen von der Gruppe `aktuell` in die Gruppe `neu`
    (Abs 9 verlangt zusätzlich ein wichtiges dienstliches Interesse, das hier nicht geprüft wird).
    @key p38/abs10/s1 -/
def ueberstellung (aktuell neu : Verwendungsgruppe) : Ueberstellung :=
  if neu.ziffer ≤ aktuell.ziffer then .gruppenschrankeEingehalten else .nurMitZustimmungOderAntrag

/-- Befund: Von Amts wegen darf nur in die gleiche oder eine höhere Gruppe überstellt werden (Schranke des Abs 10; ausgewiesen:
    entfaltet `ueberstellung`). -/
theorem ueberstellung_von_amts_wegen_nur_gleich_oder_hoeher (a n : Verwendungsgruppe) :
    ueberstellung a n = .gruppenschrankeEingehalten ↔ n.ziffer ≤ a.ziffer := by
  unfold ueberstellung
  split <;> simp_all

/-- Befund: In eine niedrigere Gruppe (größere Ziffer) nur mit Zustimmung oder auf Antrag (VwGH Ra 2023/12/0097). -/
theorem ueberstellung_abwaerts_nur_mit_zustimmung (a n : Verwendungsgruppe) (h : a.ziffer < n.ziffer) :
    ueberstellung a n = .nurMitZustimmungOderAntrag := by
  unfold ueberstellung
  split <;> first | rfl | (exfalso; omega)

example :
    ueberstellung .gehobener .hoeherer = .gruppenschrankeEingehalten ∧ ueberstellung .gehobener .gehobener = .gruppenschrankeEingehalten ∧
    ueberstellung .gehobener .fachdienst = .nurMitZustimmungOderAntrag := by
  decide

/-! ## Verwendungsänderung (§ 40 BDG) -/

/-- Sachverhalt einer Abberufung von der bisherigen Verwendung (§ 40 BDG). -/
structure Abberufung where
  /-- Tag der Abberufung. -/
  abberufung : Datum
  /-- Tag, an dem eine neue Verwendung zugewiesen wurde (`none`: auch bis zum Ablauf der zwei Monate des Abs 1 keine; vorher steht das
      Ergebnis nicht fest). -/
  zuweisung : Option Datum
  /-- Gleiche Verwendungsgruppe (Abs 3). -/
  gleicheVerwendungsgruppe : Bool
  /-- Gleiche Funktions- oder Dienstzulagengruppe (Abs 3). -/
  gleicheZulagengruppe : Bool
  /-- Durch die neue Verwendung ist eine Verschlechterung für die Beförderung zu erwarten (Abs 2 Z 2, Wertung). -/
  verschlechterungBefoerderung : Bool
  /-- Dauer der vorübergehenden Verwendung in Monaten (Abs 4 Z 1), falls es eine ist. -/
  voruebergehendMonate : Option Nat
  /-- Danach wird eine zumindest gleichwertige Verwendung zugewiesen (Abs 4 Z 1). -/
  anschliessendGleichwertig : Bool
  /-- Beendigung der vorläufigen Ausübung einer höheren Verwendung (Vertretung oder provisorische Führung, Abs 4 Z 2). -/
  endeVorlaeufigeHoehere : Bool
  /-- Ende des Zeitraums einer befristeten Ernennung ohne Weiterbestellung (Abs 4 Z 3). -/
  endeBefristeteErnennung : Bool
  /-- Dienstbereich nach § 41 Abs 1, für den § 40 Abs 2 nicht anzuwenden ist. -/
  dienstbereichNachParagraph41 : Bool

/-- Ergebnis der Prüfung einer Abberufung. -/
inductive Abberufungsfolge where
  /-- Keine Versetzung; die Abberufung ist als Verwendungsänderung zu beurteilen. -/
  | keineVersetzung
  /-- Der Versetzung gleichzuhalten (Abs 2): Die Voraussetzungen des § 38 sind zu prüfen. -/
  | einerVersetzungGleichgehalten
  deriving DecidableEq, Repr

/-- Abs 3: Gleichwertig bei gleicher Verwendungsgruppe und gleicher Funktions- oder Dienstzulagengruppe.
    @key p40/abs3 -/
def gleichwertig (a : Abberufung) : Bool := a.gleicheVerwendungsgruppe && a.gleicheZulagengruppe

/-- Die neue Verwendung wurde spätestens zwei Monate nach der Abberufung zugewiesen (Abs 1 und Abs 2 Z 3, Lesart).
    @key p40/abs1/satz1 -/
def rechtzeitigZugewiesen (a : Abberufung) : Bool :=
  match a.zuweisung with
  | none => false
  | some d => d.le (a.abberufung.plusMonate 2)

/-- Abs 4: Ausnahmen von Abs 2. @key p40/abs4/satz1 @key p40/abs4/z1 @key p40/abs4/z2 @key p40/abs4/z3 -/
def ausnahmeAbs4 (a : Abberufung) : Bool :=
  (match a.voruebergehendMonate with
    | some m => decide (m ≤ 3) && a.anschliessendGleichwertig
    | none => false)
  || a.endeVorlaeufigeHoehere || a.endeBefristeteErnennung

/-- § 40 Abs 2 bis 4 BDG und § 41 Abs 1: Ist die Abberufung einer Versetzung gleichzuhalten?
    @key p40/abs2/satz1 @key p40/abs2/z1 @key p40/abs2/z2 @key p40/abs2/z3 -/
def pruefeAbberufung (a : Abberufung) : Abberufungsfolge :=
  if a.dienstbereichNachParagraph41 || ausnahmeAbs4 a then .keineVersetzung
  else if !gleichwertig a || a.verschlechterungBefoerderung || !rechtzeitigZugewiesen a then .einerVersetzungGleichgehalten
  else .keineVersetzung

/-- Befund: Ist die neue Verwendung gleichwertig, keine Verschlechterung der Beförderung zu erwarten und sie rechtzeitig
    zugewiesen, ist die Abberufung keine Versetzung. -/
theorem abberufung_gleichwertig_keine_versetzung (a : Abberufung) (h1 : a.gleicheVerwendungsgruppe = true)
    (h2 : a.gleicheZulagengruppe = true) (h3 : a.verschlechterungBefoerderung = false) (h4 : rechtzeitigZugewiesen a = true) :
    pruefeAbberufung a = .keineVersetzung := by
  simp [pruefeAbberufung, gleichwertig, h1, h2, h3, h4]

/-- Befund: Ohne (rechtzeitige) Zuweisung einer neuen Verwendung ist die Abberufung einer Versetzung gleichzuhalten,
    sofern keine Ausnahme des Abs 4 vorliegt und kein Dienstbereich nach § 41 Abs 1 betroffen ist (Abs 2 Z 3). -/
theorem abberufung_ohne_zuweisung_ist_versetzung (a : Abberufung) (h : rechtzeitigZugewiesen a = false)
    (he : ausnahmeAbs4 a = false) (hd : a.dienstbereichNachParagraph41 = false) :
    pruefeAbberufung a = .einerVersetzungGleichgehalten := by
  simp [pruefeAbberufung, h, he, hd]

/-- Befund: Ohne jede Zuweisung gilt keine Zuweisung als rechtzeitig. -/
theorem keine_zuweisung_nicht_rechtzeitig (a : Abberufung) (h : a.zuweisung = none) : rechtzeitigZugewiesen a = false := by
  simp [rechtzeitigZugewiesen, h]

/-- Beispiele (alle Ausgänge). Felder: Abberufung, Zuweisung, gleiche Gruppe, gleiche Zulagengruppe, Verschlechterung,
    vorübergehend (Monate), anschließend gleichwertig, Ende vorläufig, Ende befristet, Dienstbereich § 41. -/
example :
    -- gleichwertig, gleichzeitig zugewiesen
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 1⟩, true, true, false, none, false, false, false, false⟩ = .keineVersetzung ∧
    -- niedrigere Zulagengruppe
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 1⟩, true, false, false, none, false, false, false, false⟩ =
      .einerVersetzungGleichgehalten ∧
    -- erst nach zweieinhalb Monaten zugewiesen
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2027, 2, 16⟩, true, true, false, none, false, false, false, false⟩ =
      .einerVersetzungGleichgehalten ∧
    -- nach genau zwei Monaten zugewiesen
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2027, 2, 1⟩, true, true, false, none, false, false, false, false⟩ = .keineVersetzung ∧
    -- nie zugewiesen
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, none, true, true, false, none, false, false, false, false⟩ = .einerVersetzungGleichgehalten ∧
    -- vorübergehend drei Monate, danach gleichwertig (Ausnahme)
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 1⟩, false, false, false, some 3, true, false, false, false⟩ = .keineVersetzung ∧
    -- vorübergehend vier Monate (keine Ausnahme)
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 1⟩, false, false, false, some 4, true, false, false, false⟩ =
      .einerVersetzungGleichgehalten ∧
    -- Dienstbereich nach § 41 Abs 1
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, none, false, false, true, none, false, false, false, true⟩ = .keineVersetzung ∧
    -- Ende der befristeten Ernennung
    pruefeAbberufung ⟨⟨2026, 12, 1⟩, none, false, false, false, none, false, false, true, false⟩ = .keineVersetzung := by
  decide

/-- Alle Ziffern der Verwendungsgruppen und die zweite Ausnahme vom Ortsverbot. -/
example : Verwendungsgruppe.hoeherer.ziffer = 1 ∧ Verwendungsgruppe.gehobener.ziffer = 2 ∧ Verwendungsgruppe.fachdienst.ziffer = 3 ∧
    Verwendungsgruppe.qualifiziertMittlerer.ziffer = 4 ∧ Verwendungsgruppe.mittlerer.ziffer = 5 ∧ Verwendungsgruppe.hilfsdienst.ziffer = 6 ∧
    z4OderZ5 [.disziplinarstrafeRechtskraeftig] = true := by
  decide

end AustrianLawLean.BDG.Verwendung
