import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.BAO.Fristen

/-!
# Wiederaufnahme des Verfahrens (§§ 303, 304 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 303 (`NOR40145134`, unverändert
seit 1. Jänner 2014), § 304 (`NOR40205378`).

Zitate:
* **§ 303 Abs 1 BAO:** „Ein durch Bescheid abgeschlossenes Verfahren kann auf Antrag einer Partei oder von
  Amts wegen wiederaufgenommen werden, wenn a) der Bescheid durch eine gerichtlich strafbare Tat
  herbeigeführt oder sonstwie erschlichen worden ist, oder b) Tatsachen oder Beweismittel im
  abgeschlossenen Verfahren neu hervorgekommen sind, oder c) der Bescheid von Vorfragen (§ 116) abhängig
  war und nachträglich über die Vorfrage von der Verwaltungsbehörde bzw. dem Gericht in wesentlichen
  Punkten anders entschieden worden ist, und die Kenntnis dieser Umstände allein oder in Verbindung mit
  dem sonstigen Ergebnis des Verfahrens einen im Spruch anders lautenden Bescheid herbeigeführt hätte.“
* **§ 303 Abs 2 BAO:** „Der Wiederaufnahmsantrag hat zu enthalten: a) die Bezeichnung des Verfahrens,
  dessen Wiederaufnahme beantragt wird; b) die Bezeichnung der Umstände (Abs. 1), auf die der Antrag
  gestützt wird.“
* **§ 303 Abs 3 BAO:** „Der Bundesminister für Finanzen wird ermächtigt, durch Verordnung die für die
  Ermessensübung bedeutsamem Umstände zu bestimmen.“
* **§ 304 BAO:** „Nach Eintritt der Verjährung ist eine Wiederaufnahme des Verfahrens nur zulässig, wenn
  sie a) vor Eintritt der Verjährungsfrist beantragt wird, oder b) innerhalb von drei Jahren ab Eintritt
  der Rechtskraft des das Verfahren abschließenden Bescheides beantragt oder durchgeführt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §303" --gericht Vwgh` (1 352 Treffer, die ersten zehn gelesen),
`ris.py judikatur "BAO §303 Abs1 litb" --gericht Vwgh --text` (395 Treffer) und
`ris.py judikatur "BAO §303 Abs1 lita" --gericht Vwgh --text` (35 Treffer).
* **VwGH Ra 2024/13/0035** (ECLI:AT:VWGH:2026:RA2024130035.L01, Stammrechtssatz): »Nach ständiger
  Rechtsprechung des Verwaltungsgerichtshofes ist es für die amtswegige Wiederaufnahme unmaßgeblich, ob
  die neuen Tatsachen im Erstverfahren verschuldet oder unverschuldet nicht berücksichtigt worden sind.«
  Das Modell kennt daher bei der amtswegigen Wiederaufnahme kein Verschulden.
* **VwGH 2007/15/0070** (ECLI:AT:VWGH:2009:2007150070.X01) zu lit a: Die gerichtlich strafbaren Handlungen »müssen nicht durch ein strafgerichtliches Urteil festgestellt sein, aber die objektive und
  subjektive Tatseite einer gerichtlich strafbaren Tat erfüllen«; ob ein Grund vorliegt, ist
  Aufrufer-Wahrheitswert (`Grund`).
* **VwGH Ra 2024/13/0123** (ECLI:AT:VWGH:2026:RA2024130123.L05): Im Rechtsmittelverfahren über eine amtswegige Wiederaufnahme sei das BFG »berechtigt (und verpflichtet), selbständig zu prüfen, ob die vom
  Finanzamt behaupteten Tatsachen oder Beweismittel vorliegen und ob diese Tatsachen oder Beweismittel zu
  einem anders lautenden Bescheid geführt hätten« (Kausalität, `anderslautend`). Das Verfahren dort ist
  nicht modelliert.
* **VwGH 96/14/0176** (26. 4. 2000, JWR_1996140176_20000426X01) und **VwGH 2002/15/0017** (2. 3. 2006,
  JWR_2002150017_20060302X02), Issue #40, teilweise: Beide Rechtssätze sprechen allgemein von den Wiederaufnahmsgründen, nicht von einer Litera. 96/14/0176 (`ECLI:AT:VWGH:2000:1996140176.X01`): »Die Wiederaufnahmsgründe müssen geeignet sein, einen im Spruch anders lautenden Bescheid herbeizuführen.« 2002/15/0017 (`ECLI:AT:VWGH:2006:2002150017.X02`): »Nach § 303 Abs. 1 letzter
  Halbsatz BAO führt ein - wenn auch tauglicher - Wiederaufnahmegrund nur dann zur Wiederaufnahme, wenn die
  Kenntnis dieses Umstandes seinerzeit einen im Spruch anders lautenden Bescheid herbeigeführt hätte.«
  Ein weiterer Rechtssatz zu 2002/15/0017 (X03) nennt lit b; ob 96/14/0176 lit a betraf, sagt der Rechtssatz
  nicht. Dass der letzte Halbsatz auch für lit a gilt, folgt daraus nur durch den
  allgemeinen Wortlaut, ausdrücklich ausgesprochen wird es nicht. Zum Verhältnis von Spruch und neuem
  Sachbescheid: VwGH Ra 2024/13/0123 (JWR_2024130123_20261029L08): Die Voraussetzung ist »jedenfalls dann
  nicht erfüllt, wenn der Spruch des neuen Sachbescheides … nicht anders lautet als der Spruch des im
  abgeschlossenen Verfahren ergangenen Bescheides« (Rechtssatz zu „§ 303 Abs. 1 BAO“, ohne Litera).
* **VwGH 85/13/0050** (4. 6. 1986, JWR_1985130050_19860604X01) zu lit a, kein Kausalitätssatz: Das „sonstwie erschlichen“ »setzt nicht die Strafbarkeit des Verhaltens voraus« und kann »nur von der Partei
  oder einem Dritten, nicht aber von dem Behördenorgan verwirklicht werden«.
* Ältere Rechtssätze (etwa VwGH 90/13/0071 von 1994) nennen einen „Abs. 4“ des § 303; die geltende Fassung
  hat nur die Abs 1 bis 3. Die Rechtsprechung zum Ermessen ist daher nicht übernommen.

## Befunde

* **Vor Eintritt der Verjährung gilt keine Zeitgrenze, nach Eintritt nur die des § 304
  (`vor_verjaehrung_keine_frist`, `nach_verjaehrung_nur_304`):** Ein neu hervorgekommener Umstand, der einen
  anders lautenden Spruch herbeigeführt hätte, erlaubt die Wiederaufnahme (im Ermessen), solange das
  Recht auf Festsetzung nicht verjährt ist. Danach nur, wenn der Antrag vor Eintritt der Verjährung
  gestellt wurde oder die Wiederaufnahme binnen drei Jahren ab Rechtskraft des Bescheids beantragt oder
  durchgeführt wird (`wiederaufnahme_beispiele`: Einkommensteuer 2021 im Dezember 2026 noch
  wiederaufnehmbar, im Jänner 2027 nur noch über § 304 lit a oder b).
* **Ohne Kausalität keine Wiederaufnahme (`ohne_kausalitaet_keine_wiederaufnahme`):** Auch ein neu
  hervorgekommener Umstand genügt nicht, wenn der Spruch gleich geblieben wäre.
* **Das Modell sagt höchstens „Ermessen“ (`ermessen_nur_mit_grund_und_kausalitaet`):** Es liefert
  `ermessen` nur bei einem Grund und bei Kausalität, nie „ist wiederaufzunehmen“; das Ermessen (Abs 1
  „kann“, Verordnung nach Abs 3) liegt beim Aufrufer.

**Annahmen:** Der nachgestellte Satz „und die Kenntnis dieser Umstände … einen im Spruch anders lautenden
Bescheid herbeigeführt hätte“ steht im Wortlaut hinter lit c; das Modell verlangt ihn für alle drei
Gründe. Im RIS-Dokument `NOR40145134` steht der Satz nicht als Teil der Aufzählung, sondern als eigener
Schlussteil (HTML-Klasse `SchlussteilE0`) nach der Aufzählung a) bis c); das spricht dafür, dass er für alle
drei Gründe gilt. Eine VwGH-Entscheidung, die das für lit a ausspricht, wurde nicht gefunden (35 Rechtssätze zu
lit a gesichtet: keiner äußert sich zum Spruch; Ra 2021/15/0073 Rn 20 nennt die Kausalität für eine Tatsache nach lit b, zu lit a nicht), das ist also
eine Lesart des Aufbaus der Norm.
Issue #40, teilweise: Die Rechtssätze VwGH 96/14/0176 („Die Wiederaufnahmsgründe müssen geeignet sein, einen
im Spruch anders lautenden Bescheid herbeizuführen“) und 2002/15/0017 (Rechtssatz zu „§ 303 Abs. 1 letzter
Halbsatz BAO“, „ein - wenn auch tauglicher - Wiederaufnahmegrund“) stützen die Lesart durch ihren
allgemeinen Wortlaut, ohne lit a ausdrücklich zu nennen. In der Fassung vor 1. 1. 2014 (NOR40032049,
Stand 31. 12. 2013) stand der Halbsatz am Ende der lit c; für die amtswegige Wiederaufnahme sagte Abs 4
„unter den Voraussetzungen des Abs. 1 lit. a und c“ und „in allen Fällen“ neuer Tatsachen, „und die Kenntnis
dieser Umstände … einen im Spruch anders lautenden Bescheid herbeigeführt hätte“; VwGH 98/13/0096 (28. 6.
2000) las das als „weitere Voraussetzung“. Abgefragt (Stand 9. 12. 2026): VwGH-Rechtssätze mit „erschlichen“,
„Erschleichung“, „Kausalität“, „anders lautenden Bescheid“ (Norm BAO § 303); Entscheidungstexte zu lit a
liegen im RIS nicht vor (Bundesfinanzgericht über die OGD-API nicht abfragbar). Die Verjährung
beurteilt `Verjaehrung.festsetzungsrecht` am Tag der Beantragung bzw. Durchführung. Die Drei-Jahres-Frist
des § 304 lit b rechnet nach § 108 BAO (`BAO.Fristen`, mit Verschieben auf den nächsten freien Tag).

## Nicht modelliert

* Ob Tatsachen oder Beweismittel „neu hervorgekommen“ sind (VwGH: Tatsachen, die zur Zeit des Verfahrens
  schon bestanden, aber nicht bekannt waren; Aufrufer), die Folge eines Mangels des Antrags (Abs 2),
  Ermessensübung und Verordnung nach Abs 3; Zuständigkeit und Verfahren danach (§§ 305, 307) stehen in
  `BAO.Abaenderung300`, die Wirkung der Wiederaufnahme auf das Beschwerdeverfahren, Bescheide
  ohne Verjährung (etwa Nebenansprüche) und § 209a Abs 2 Satz 2 im Zusammenspiel mit der Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- @nicht-modelliert 10003940/p303/abs3: Verordnungsermächtigung zur Ermessensübung

-- Modultabelle: §§ 303, 304 BAO, VwGH Ra 2024/13/0035, Ra 2024/13/0123 | `vor_verjaehrung_keine_frist`, `nach_verjaehrung_nur_304`, `ohne_kausalitaet_keine_wiederaufnahme`

namespace AustrianLawLean.BAO.Wiederaufnahme

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.BAO.Verjaehrung

/-- Die Gründe des § 303 Abs 1 lit a bis c BAO. -/
inductive Grund where
  /-- lit a: Der Bescheid wurde durch eine gerichtlich strafbare Tat herbeigeführt oder sonstwie
      erschlichen. -/
  | erschlichen
  /-- lit b: Tatsachen oder Beweismittel sind im abgeschlossenen Verfahren neu hervorgekommen. -/
  | neuHervorgekommen
  /-- lit c: Der Bescheid hing von einer Vorfrage ab, die nachträglich in wesentlichen Punkten anders
      entschieden wurde. -/
  | vorfrageAnders
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Wiederaufnahme. „Nicht möglich“ hat einen eigenen Grund. -/
inductive Ausgang where
  /-- Kein Wiederaufnahmegrund des Abs 1 liegt vor. -/
  | keinGrund
  /-- Es gibt einen Grund, aber die Kenntnis hätte keinen im Spruch anders lautenden Bescheid
      herbeigeführt (Abs 1 letzter Halbsatz). -/
  | keinAndererSpruch
  /-- Die Verjährung ist eingetreten, und weder lit a noch lit b des § 304 sind erfüllt. -/
  | verjaehrtNichtMehrZulaessig
  /-- Die Voraussetzungen liegen vor; die Behörde entscheidet nach Ermessen („kann“, Abs 1 und 3). -/
  | ermessen
  deriving DecidableEq, Repr

/-- § 304 BAO: Ist die Wiederaufnahme nach Eintritt der Verjährung noch zulässig? Vor Eintritt der
    Verjährung (am `zeitpunkt` der Beantragung oder Durchführung) gilt § 304 nicht; danach nur bei Antrag
    vor Eintritt der Verjährungsfrist (lit a, `antragVorVerjaehrung`) oder binnen drei Jahren ab
    Rechtskraft (lit b, `rechtskraft` ist der Tag, an dem der Bescheid rechtskräftig wurde).
    @key 10003940/p304/t1/satz1
    @key 10003940/p304/lita
    @key 10003940/p304/litb -/
def paragraph304Zulaessig (k : Kalender) (a : Anspruch) (antragVorVerjaehrung : Bool) (rechtskraft : Datum)
    (zeitpunkt : Tag) : Bool :=
  decide (festsetzungsrecht a zeitpunkt = .moeglich) || antragVorVerjaehrung ||
    decide (zeitpunkt ≤ fristEnde k (.jahre 3) rechtskraft)

/-- § 303 Abs 1 und § 304 BAO: Prüfung der Wiederaufnahme. `grund = none` heißt: kein Grund des Abs 1.
    `anderslautend`: Die Kenntnis der Umstände hätte allein oder mit dem sonstigen Ergebnis des
    Verfahrens einen im Spruch anders lautenden Bescheid herbeigeführt.
    @key 10003940/p303/abs1/satz1
    @key 10003940/p303/abs1/lita
    @key 10003940/p303/abs1/litb
    @key 10003940/p303/abs1/litc
    @key 10003940/p303/abs1/s1 -/
def pruefe (k : Kalender) (a : Anspruch) (grund : Option Grund) (anderslautend antragVorVerjaehrung : Bool)
    (rechtskraft : Datum) (zeitpunkt : Tag) : Ausgang :=
  match grund with
  | none => .keinGrund
  | some _ =>
    if !anderslautend then .keinAndererSpruch
    else if paragraph304Zulaessig k a antragVorVerjaehrung rechtskraft zeitpunkt then .ermessen
    else .verjaehrtNichtMehrZulaessig

/-- Fehlende Angaben eines Wiederaufnahmsantrags. -/
inductive Antragsmangel where
  /-- lit a: das Verfahren, dessen Wiederaufnahme beantragt wird. -/
  | verfahren
  /-- lit b: die Umstände, auf die der Antrag gestützt wird. -/
  | umstaende
  deriving DecidableEq, Repr

/-- § 303 Abs 2: Was fehlt dem Antrag? Die Folge eines Mangels regelt Abs 2 nicht.
    @key 10003940/p303/abs2/satz1
    @key 10003940/p303/abs2/lita
    @key 10003940/p303/abs2/litb -/
def fehlendImAntrag (verfahrenBezeichnet umstaendeBezeichnet : Bool) : List Antragsmangel :=
  (if verfahrenBezeichnet then [] else [.verfahren]) ++ (if umstaendeBezeichnet then [] else [.umstaende])

/-- Alle vier Fälle des § 303 Abs 2. -/
theorem antragsinhalt_beispiele :
    fehlendImAntrag true true = [] ∧ fehlendImAntrag false true = [.verfahren] ∧
    fehlendImAntrag true false = [.umstaende] ∧ fehlendImAntrag false false = [.verfahren, .umstaende] := by
  decide

/-- Befund: Ohne Kausalität (der Spruch wäre gleich geblieben) gibt es keine Wiederaufnahme. -/
theorem ohne_kausalitaet_keine_wiederaufnahme (k : Kalender) (a : Anspruch) (g : Grund) (v : Bool)
    (r : Datum) (z : Tag) : pruefe k a (some g) false v r z = .keinAndererSpruch := by
  simp [pruefe]

/-- Issue #40: Lesart des Schlussteils für lit a: Auch eine erschlichene Entscheidung führt ohne anders
    lautenden Spruch nicht zur Wiederaufnahme (`keinAndererSpruch`); mit anders lautendem Spruch liegt sie
    im Ermessen. Beide Seiten für `Grund.erschlichen`. -/
theorem erschlichen_braucht_anderen_spruch :
    let a : Anspruch := { entstehung := ⟨2021, 12, 31⟩ }
    let rk : Datum := ⟨2022, 3, 15⟩
    pruefe kalender2026 a (some .erschlichen) false false rk (tagNr 2026 12 5) = .keinAndererSpruch ∧
    pruefe kalender2026 a (some .erschlichen) true false rk (tagNr 2026 12 5) = .ermessen := by
  decide

/-- Befund: Vor Eintritt der Verjährung gibt es keine Zeitgrenze: Mit einem Grund und Kausalität liegt die
    Wiederaufnahme im Ermessen, gleich wann der Bescheid rechtskräftig wurde. -/
theorem vor_verjaehrung_keine_frist (k : Kalender) (a : Anspruch) (g : Grund) (v : Bool) (r : Datum) (z : Tag)
    (h : festsetzungsrecht a z = .moeglich) : pruefe k a (some g) true v r z = .ermessen := by
  simp [pruefe, paragraph304Zulaessig, h]

/-- Befund: Nach Eintritt der Verjährung bleibt es bei § 304: Weder ein Antrag vor Verjährung noch die
    Drei-Jahres-Frist ab Rechtskraft, so ist die Wiederaufnahme nicht mehr zulässig. -/
theorem nach_verjaehrung_nur_304 (k : Kalender) (a : Anspruch) (g : Grund) (r : Datum) (z : Tag)
    (hv : festsetzungsrecht a z ≠ .moeglich) (hr : fristEnde k (.jahre 3) r < z) :
    pruefe k a (some g) true false r z = .verjaehrtNichtMehrZulaessig := by
  have h3 : ¬ z ≤ fristEnde k (.jahre 3) r := Nat.not_le.mpr hr
  simp [pruefe, paragraph304Zulaessig, hv, h3]

/-- Befund: Das Modell kennt keine Pflicht zur Wiederaufnahme; `ermessen` setzt einen Grund und
    Kausalität voraus. -/
theorem ermessen_nur_mit_grund_und_kausalitaet (k : Kalender) (a : Anspruch) (g : Option Grund) (c v : Bool) (r : Datum)
    (z : Tag) : pruefe k a g c v r z = .ermessen → g ≠ none ∧ c = true := by
  intro h
  cases g with
  | none => simp [pruefe] at h
  | some g =>
    refine ⟨by simp, ?_⟩
    cases c <;> simp_all [pruefe]

/-- Beispiele für alle vier Ausgänge. Einkommensteuer 2021 (Entstehung 31. Dezember 2021, verjährt ohne
    Amtshandlung mit Ablauf 2026); der Bescheid wurde am 15. März 2022 rechtskräftig. Bei einer
    Prüfung wird am 5. Dezember 2026 ein neuer Umstand mit anderem Spruch festgestellt: Ermessen. Am
    15. Jänner 2027 (verjährt, kein Antrag davor, Dreijahresfrist seit 15. März 2025 vorbei):
    nicht mehr zulässig; mit einem Antrag vor dem Fristende (lit a) zulässig; bei Rechtskraft erst am
    20. Mai 2024 ist die Dreijahresfrist am 20. Mai 2027 noch offen (lit b): zulässig. Ohne Grund und ohne
    Kausalität: die beiden Ablehnungsgründe. -/
theorem wiederaufnahme_beispiele :
    let a : Anspruch := { entstehung := ⟨2021, 12, 31⟩ }
    let rk : Datum := ⟨2022, 3, 15⟩
    pruefe kalender2026 a (some .neuHervorgekommen) true false rk (tagNr 2026 12 5) = .ermessen ∧
    pruefe kalender2026 a (some .neuHervorgekommen) true false rk (tagNr 2027 1 15)
      = .verjaehrtNichtMehrZulaessig ∧
    pruefe kalender2026 a (some .neuHervorgekommen) true true rk (tagNr 2027 1 15) = .ermessen ∧
    pruefe kalender2026 a (some .erschlichen) true false ⟨2024, 5, 20⟩ (tagNr 2027 1 15) = .ermessen ∧
    pruefe kalender2026 a none true false rk (tagNr 2026 12 5) = .keinGrund ∧
    pruefe kalender2026 a (some .vorfrageAnders) false false rk (tagNr 2026 12 5) = .keinAndererSpruch := by
  decide

end AustrianLawLean.BAO.Wiederaufnahme
