import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Mindestsicherung: Zuständigkeit, Antrag, Entscheidung, Mitteilung und Strafen (§§ 27, 29 bis 33, 47 MSG Tir)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 27 `LTI40054556` (ab 1. Juli 2026), § 29 `LTI40039855` (ab 1. Juli 2017), § 29a `LTI40054557` (ab 1. Juli 2026),
§ 30 `LTI40039856` (ab 1. Juli 2017), § 31 `LTI40034960` (ab 1. Jänner 2014), § 32 `LTI40030334` (ab 1. Jänner 2011), § 33
`LTI40053843` (ab 1. Jänner 2026), § 47 `LTI40047023` (ab 1. Jänner 2022).

Zitate (wörtlich, Auszüge):
* **§ 27 Abs 2:** „Die Bezirksverwaltungsbehörden haben im Verwaltungsweg zu entscheiden: a) in den Angelegenheiten nach Abs. 1 lit. a,
  ausgenommen jedoch die Gewährung, Kürzung und Einstellung von Grundleistungen für Fremde nach § 3 Abs. 3, b) in den
  Angelegenheiten nach Abs. 1 lit. b, wenn es sich dabei um Leistungen nach § 10 und Zusatzleistungen nach § 14 Abs. 3 handelt,“
* **§ 27 Abs 3:** „Der Landesregierung obliegt die Entscheidung über die Gewährung von Hilfe zur Überbrückung außergewöhnlicher
  Notstände nach § 14a und der Abschluss von Vereinbarungen nach § 41 Abs. 2.“
* **§ 29 Abs 2:** „Diese Stellen haben bei ihnen einlangende Anträge ohne unnötigen Aufschub an das nach § 27 zuständige Organ
  weiterzuleiten; in diesem Fall gilt der Antrag als ursprünglich richtig eingebracht.“
* **§ 29 Abs 5:** „Mündige Minderjährige, die nicht im gemeinsamen Haushalt mit einem Erziehungsberechtigten leben, können abweichend
  von Abs. 4 zweiter Satz Mindestsicherung im eigenen Namen beantragen, sofern die Obsorge nicht bereits dem Kinder- und
  Jugendhilfeträger übertragen ist.“
* **§ 29a Abs 2:** „Die nach Abs. 1 erforderlichen Angaben, Unterlagen und Nachweise sind nicht beizubringen, soweit die nach § 27
  zuständige Behörde aufgrund einer früheren Antragstellung bereits über die entsprechenden Informationen verfügt.“
* **§ 30 Abs 1:** „Über Anträge auf Gewährung von Mindestsicherung ist schriftlich zu entscheiden. In den Angelegenheiten nach § 27
  Abs. 2 lit. a und b hat die Entscheidung ohne unnötigen Aufschub, längstens jedoch binnen drei Monaten nach Einlangen des Antrages
  zu erfolgen.“
* **§ 30 Abs 2:** „Ist über die Gewährung von Leistungen der Mindestsicherung im Verwaltungsweg zu entscheiden, so ist ein Bescheid
  jedenfalls zu erlassen, wenn a) die Leistung nicht oder nicht vollständig gewährt wird oder b) der Antragsteller dies begehrt.“;
  „In diesem Fall kann die Erlassung eines Bescheides innerhalb eines Jahres vom Tag der Mitteilung der Entscheidung an verlangt
  werden.“
* **§ 30 Abs 5:** „Über die Feststellung des Ruhens von Grundleistungen nach § 19a ist ein Bescheid nur zu erlassen, wenn der
  Mindestsicherungsbezieher dies begehrt. Abs. 2 zweiter, dritter und vierter Satz gilt sinngemäß.“; „Über die Feststellung des
  Erlöschens von Grundleistungen nach § 19a ist ein Bescheid jedenfalls zu erlassen.“ Damit gelten beim Ruhen auch die Jahresfrist für
  das Verlangen und die Schriftform (`verlangenEnde`, `bescheidRuhen`).
* **§ 31:** „In Verfahren über die Gewährung von Leistungen der Mindestsicherung ist ein Beschwerdeverzicht nicht zulässig.“;
  „Auch im Fall der Erhebung einer Beschwerde durch den Antragsteller ist die bescheidmäßig zuerkannte Leistung vorläufig zu
  erbringen.“
* **§ 32:** „Der Mindestsicherungsbezieher hat jede Änderung der für die Gewährung und die Bestimmung des Ausmaßes von Leistungen der
  Mindestsicherung maßgeblichen Voraussetzungen binnen zwei Wochen dem für die Gewährung der betreffenden Leistung zuständigen
  Organ (§ 27) anzuzeigen.“
* **§ 33 Satz 3:** „Nachweise und Unterlagen, die über standardisierte Abfragemöglichkeiten erhoben werden können, sind davon
  ausgenommen.“
* **§ 47 Abs 1:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 500,– Euro
  zu bestrafen.“ (lit a: Anzeigepflicht nach § 19a Abs 2 dritter Satz oder § 32 oder Auskunftspflicht nach § 35 Abs 1 nicht oder nicht
  rechtzeitig; lit b: vorsätzlich durch unwahre Angaben oder Verschweigen wesentlicher Umstände Leistungen zu Unrecht in Anspruch.)
  Abs 2: „Der Versuch ist strafbar.“

## Geltungsbeginn

Jede Funktion hat einen `stichtag` (Tag des Antrags, der Änderung oder der Tat) und sagt vor dem Beginn der modellierten Fassung
`none`. Die früheren Fassungen sind nicht modelliert. Gelesen wurde die Fassung bis 30. Juni 2026 bei §§ 27 und 29a: § 27 Abs 4 nannte
Rehabilitationsmaßnahmen nach dem Rehabilitationsgesetz statt der Teilhabe nach dem Teilhabegesetz, § 29a gliederte die
Unterlagen Fremder anders. Auch der geltende § 27 Abs 4 spricht neben
den „Maßnahmen der Teilhabe“ noch vom „Bezieher von Rehabilitationsmaßnahmen“; das Modell liest darunter die Bezieher der
Maßnahmen der Teilhabe (Lesart). Die Novelle LGBl. Nr. 38/2026 enthält keine Übergangsbestimmung (`TMSG.Bemessung`, Geltungsbeginn).

Lesarten und Annahmen:
* § 30 Abs 1 und 2: Die Fristen laufen nach dem AVG (Verwaltungsweg): Monats- und Jahresfristen enden an dem Tag mit derselben Zahl,
  fehlt er, am Monatsletzten (§ 32 Abs 2 AVG), und ein Ende an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember
  verschiebt sich (§ 33 Abs 2 AVG).
* § 32: Den Beginn der zwei Wochen nennt das Gesetz nicht; das Modell zählt ab dem Tag der Änderung (Lesart; Gegenlesart: ab
  Kenntnis). Die Regel der Verschiebung ist ein Parameter (`Fristende.Regel`): Für die privatrechtlich gewährten Leistungen (§ 4 Abs 4)
  käme die Zivilregel in Betracht, für den Verwaltungsweg § 33 AVG.
* Frühjahr 2020 (§§ 30 Abs 2 und 5, § 32): Die verfahrensrechtlichen COVID-19-Regeln (Verwaltungsrechtliches COVID-19-Begleitgesetz, § 1
  `NOR40222502`: in anhängigen Verwaltungsverfahren werden Fristen bis 30. April 2020 unterbrochen und beginnen am 1. Mai neu; § 2
  Abs 1 Z 1 `NOR40222503`: die Zeit vom 22. März bis 30. April wird in die Frist für verfahrenseinleitende Anträge nicht eingerechnet)
  können diese Fristen erfassen oder auch nicht. Ob das Verlangen nach § 30 Abs 2 ein solcher Antrag oder eine Frist in einem
  anhängigen Verfahren ist und ob die Anzeigepflicht nach § 32 überhaupt darunter fällt, entscheidet das Modell nicht: Endet die
  Frist (mit Verschiebung) am 22. März 2020 oder später und beginnt sie spätestens am 30. April, liegt das Ende zwischen dem
  gewöhnlichen Ende und dem nach § 1 Abs 1 neu gerechneten (Jahresfrist ab 1. Mai 2020, zwei Wochen ab 1. Mai 2020); dazwischen
  ist die Antwort `offen`. Das Ende nach § 2 liegt nie später. Ein Ausspruch der Behörde nach § 1 Abs 2 (keine Unterbrechung) ist
  nicht gerechnet. § 6 erstreckt die Regeln auf Verwaltungsgerichte.
* §§ 30 und 32: Wird nach dem AVG gerechnet, zählt der Postlauf nicht in die Frist (§ 33 Abs 3 AVG). Als Tag einer Anzeige oder eines
  Verlangens ist der Tag der Übergabe an den Zustelldienst bzw. der elektronischen Versendung zu übergeben, bei persönlicher Abgabe
  der Tag der Abgabe, nicht der Tag des Einlangens.
* § 29 Abs 5: ‚Mündig‘ und ‚minderjährig‘ sind nach § 21 ABGB das vollendete 14. und das noch nicht vollendete 18. Lebensjahr; das
  Lebensjahr ist mit Beginn des Geburtstags vollendet (Lesart, `Datum.vollendetAmAnfang`).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (RIS), Norm `MSG Tir` mit §, beim `Vwgh` (nur Rechtssätze) und beim `Lvwg`: § 27 (1 und 11 Treffer), § 29 (0
und 3), § 29a (0 und 0), § 30 (1 und 22), § 31 (0 und 2), § 32 (1 und 27), § 33 (0 und 51), § 47 (0 und 0). Die Treffer beim LVwG sind nicht
gelesen. Gelesen:
* VwGH 25. 4. 2014, 2011/10/0147, ECLI:AT:VWGH:2014:2011100147.X01: Ändert sich eine für das Ausmaß maßgebliche Voraussetzung, ist
  die Leistung neu zu bestimmen (§ 30 Abs 3); eine generelle amtswegige Neubemessung folgt aus der Übergangsbestimmung § 46 Abs 3
  nicht.
* VwGH 29. 9. 2022, Ra 2021/10/0170, ECLI:AT:VWGH:2022:RA2021100170.L02: ergeht zu § 20 Abs 1 (Rückerstattung) und gibt dabei die
  Anzeigepflicht binnen zwei Wochen wieder.
* Zu § 31 findet sich beim LVwG Tirol ein Treffer zur aufschiebenden Wirkung bei Einstellung (LVwG-2026/23/0385-6); er ist nicht
  gelesen.

Entscheidungstexte (26. Dezember 2026), Suchworte ‚Tiroler Mindestsicherungsgesetz‘: Justiz 8, VwGH 54, BVwG 7, LVwG 809 Treffer;
nicht gelesen, ausgenommen die oben genannten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): der Beginn der zwei Wochen des § 32.

## Befunde

* **Die Entscheidungsfrist gilt nur im Verwaltungsweg** (`entscheidungsfrist_nur_verwaltungsweg`): Für die privatrechtlich gewährten
  sonstigen Leistungen (etwa Hilfe zur Arbeit) nennt § 30 Abs 1 keine Frist.

## Nicht modelliert

* § 30 Abs 4 verweist auf den seit 1. Juli 2026 aufgehobenen § 9 Abs 2; ob er jetzt auf § 5a Abs 2 zu lesen ist (mutmaßlicher
  Verweisfehler), ist offen.

* § 27 Abs 5: welcher Ort „Anlass zum Einschreiten“ ist. § 1 (Ziel, Antrag oder von Amts wegen, Subsidiarität, Pfändungsverbot), § 28
  (Information und Beratung), § 29 Abs 1 und 3 (Einbringungsstelle und Stellungnahme der Gemeinde binnen einer Woche), § 29a Abs 1
  lit a (die zwölf Angaben als Liste), § 33 (Mitwirkung, keine eigene Rechtsfolge im Gesetz), § 34 und § 35 (Mitwirkung der Gemeinden,
  Auskünfte, Abfragen), § 47 Abs 2 (Strafbarkeit des Versuchs), § 48 (Abgabenfreiheit, Dolmetschkosten).
* § 47: Verschulden bei lit a (§ 5 VStG: Fahrlässigkeit), Strafbemessung, Verfolgungs- und Vollstreckungsverjährung (§ 31 VStG),
  Doppelbestrafung mit dem StGB (etwa Betrug).
* Die Frage, wann die Behörde von einer früheren Antragstellung „über die entsprechenden Informationen verfügt“, und ob eine
  Änderung maßgeblich ist: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 29 bis 32, 47 MSG Tir (Zuständigkeit, Antrag, Fristen, Strafen) | `entscheidungsfrist_nur_verwaltungsweg`, `anzeige_fristbeginn`, `bescheid_ohne_begehren_gdw`

namespace AustrianLawLean.TMSG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gilt die Fassung, die ab `beginn` in Kraft ist, am `stichtag`? -/
def ab (beginn stichtag : Datum) : Bool := Datum.le beginn stichtag

/-- Beginn der Fassungen ab 1. Juli 2026 (§§ 27, 29a). -/
def juli2026 : Datum := ⟨2026, 7, 1⟩

/-- Beginn der Fassungen der §§ 29 und 30. -/
def juli2017 : Datum := ⟨2017, 7, 1⟩

/-! ## § 27: Zuständigkeit -/

/-- Die Angelegenheiten des § 27 Abs 1 bis 3. -/
inductive Angelegenheit where
  /-- Lit a: Gewährung, Kürzung, Einstellung von Grundleistungen, Ruhen und Erlöschen. -/
  | grundleistung
  /-- Nur Gewährung, Kürzung und Einstellung von Grundleistungen für Fremde nach § 3 Abs 3 (§ 27 Abs 2 lit a nimmt sie aus; Ruhen und
      Erlöschen bleiben `grundleistung`). -/
  | grundleistungFremde33
  /-- Lit b: sonstige Leistung nach § 10 oder Zusatzleistung nach § 14 Abs 3. -/
  | sonstigeErziehungZusatz
  /-- Lit b: andere sonstige Leistung. -/
  | sonstigeAndere
  /-- Lit c und d: Kostenersatz und Rückerstattung; `verwaltungsleistung`: betrifft eine im Verwaltungsweg zu gewährende Leistung. -/
  | ersatzRueckerstattung (verwaltungsleistung : Bool)
  /-- Lit e: Ersatzansprüche Dritter. -/
  | ersatzDritter
  /-- Abs 3: Hilfe nach § 14a. -/
  | notstandshilfe
  /-- Abs 3: Vereinbarungen nach § 41 Abs 2. -/
  | vereinbarung
  deriving DecidableEq, Repr

/-- Das zuständige Organ. -/
inductive Organ where
  /-- Bezirksverwaltungsbehörde (Abs 1). -/
  | bezirksverwaltungsbehoerde
  /-- Landesregierung (Abs 3). -/
  | landesregierung
  /-- Das Organ nach dem Tiroler Teilhabegesetz (Abs 4). -/
  | teilhabeorgan
  deriving DecidableEq, Repr

/-- § 27 Abs 1, 3 und 4. `teilhabeBezug`: Die Entscheidung betrifft Bezieherinnen und Bezieher von Maßnahmen der Teilhabe (für die Dauer
    der Gewährung) oder ihre im Haushalt lebenden unterhaltsberechtigten Angehörigen (der Text sagt hier „Rehabilitationsmaßnahmen“,
    Lesart im Kopf). Abs 4 gilt nur für die Angelegenheiten des Abs 1. -/
def organ (stichtag : Datum) (a : Angelegenheit) (teilhabeBezug : Bool) : Option Organ :=
  if !ab juli2026 stichtag then none
  else some (match a with
    | .notstandshilfe | .vereinbarung => .landesregierung
    | _ => if teilhabeBezug then .teilhabeorgan else .bezirksverwaltungsbehoerde)

/-- § 27 Abs 2: Entscheidet die Bezirksverwaltungsbehörde im Verwaltungsweg? Sonst privatrechtlich (§ 4 Abs 4). Für die Angelegenheiten
    der Landesregierung sagt Abs 2 nichts (`none`). -/
def verwaltungsweg (stichtag : Datum) (a : Angelegenheit) : Option Bool :=
  if !ab juli2026 stichtag then none
  else match a with
    | .grundleistung => some true
    | .grundleistungFremde33 => some false
    | .sonstigeErziehungZusatz => some true
    | .sonstigeAndere => some false
    | .ersatzRueckerstattung v => some v
    | .ersatzDritter => some true
    | .notstandshilfe | .vereinbarung => none

/-- Woran sich die örtliche Zuständigkeit richtet (§ 27 Abs 5). -/
inductive Anknuepfung where
  /-- Ort, an dem die Notwendigkeit zur Hilfeleistung eingetreten ist (lit a, Ersatzansprüche nach § 26). -/
  | ortDerNotwendigkeit
  /-- Hauptwohnsitz. -/
  | hauptwohnsitz
  /-- Aufenthalt in Tirol. -/
  | aufenthalt
  /-- Letzter Hauptwohnsitz oder Aufenthalt in Tirol. -/
  | letzterWohnsitz
  /-- Anlass zum Einschreiten. -/
  | anlass
  deriving DecidableEq, Repr

/-- § 27 Abs 5. Gefahr im Verzug führt nach lit b zum Anlass, auch wenn ein Hauptwohnsitz besteht (der Text reiht ‚oder Gefahr im
    Verzug ist‘ neben ‚keiner dieser Zuständigkeitsgründe‘). -/
def oertlich (stichtag : Datum) (ersatz26 gefahrImVerzug hatHauptwohnsitz hatAufenthalt hatteFrueher : Bool) : Option Anknuepfung :=
  if !ab juli2026 stichtag then none
  else some (if ersatz26 then .ortDerNotwendigkeit
    else if gefahrImVerzug then .anlass
    else if hatHauptwohnsitz then .hauptwohnsitz
    else if hatAufenthalt then .aufenthalt
    else if hatteFrueher then .letzterWohnsitz
    else .anlass)

/-! ## § 29: Anträge -/

/-- § 29 Abs 2: Ist die Gemeinde zuständige Einbringungsstelle? Die Gemeinde des Hauptwohnsitzes, „mangels eines solchen“ die des
    Aufenthalts. -/
def zustaendigeGemeinde (hatHauptwohnsitz istHauptwohnsitzgemeinde istAufenthaltsgemeinde : Bool) : Bool :=
  if hatHauptwohnsitz then istHauptwohnsitzgemeinde else istAufenthaltsgemeinde

/-- § 29 Abs 2: Der Tag, der als Einbringungstag gilt. `beiGemeinde` ist der Tag bei der **zuständigen** Gemeinde
    (`zustaendigeGemeinde`); ein Antrag dort gilt als ursprünglich richtig eingebracht. -/
def einbringungstag (stichtag : Datum) (beiGemeinde : Option Datum) (beimOrgan : Datum) : Option Datum :=
  if !ab juli2017 stichtag then none else some (beiGemeinde.getD beimOrgan)

/-- Ob eine Person selbst im eigenen Namen beantragen kann. -/
inductive Selbstantrag where
  /-- Ja: Volljährige nach Abs 4 (vorbehaltlich der allgemeinen Vertretungsregeln) oder mündige Minderjährige nach Abs 5. -/
  | jaImEigenenNamen
  /-- Für die Person gelten die allgemeinen Vertretungsregeln (Abs 4 zweiter Satz). -/
  | allgemeineVertretung
  deriving DecidableEq, Repr

/-- § 29 Abs 4 und 5: Volljährige beantragen in ihrem Namen; mündige Minderjährige dürfen das abweichend von den Vertretungsregeln, wenn
    sie nicht mit einem Erziehungsberechtigten im Haushalt leben und die Obsorge nicht beim Kinder- und Jugendhilfeträger liegt.
    **Annahme:** Die Person ist entscheidungsfähig; eine Erwachsenenvertretung (Abs 4 Satz 2) ist nicht modelliert. -/
def selbstantrag (stichtag geburtsdatum : Datum) (imHaushaltErziehungsberechtigter obsorgeKJHT : Bool) : Option Selbstantrag :=
  if !ab juli2017 stichtag then none
  else some (if Datum.vollendetAmAnfang geburtsdatum stichtag 18 then .jaImEigenenNamen
    else if Datum.vollendetAmAnfang geburtsdatum stichtag 14 && !imHaushaltErziehungsberechtigter && !obsorgeKJHT
    then .jaImEigenenNamen else .allgemeineVertretung)

/-- § 29a Abs 2 mit § 33 Satz 3: Ist eine Angabe, eine Unterlage oder ein Nachweis (neuerlich) beizubringen? Nein, soweit die Behörde
    die Information aus einer früheren Antragstellung hat; ja, wenn sich die Umstände geändert haben oder die Vorlage ausdrücklich
    aufgetragen ist. Nachweise und Unterlagen (`nachweisOderUnterlage`, nicht bloße Angaben), die über standardisierte Abfragen erhoben
    werden können (`abfragbar`), nimmt § 33 von der Mitwirkung aus; ob das auch einem ausdrücklichen
    Auftrag oder geänderten Umständen vorgeht, ist offen. -/
def beizubringen (stichtag : Datum) (behoerdeHatSie geaendert aufgetragen nachweisOderUnterlage abfragbar : Bool) : Option Wertung :=
  if !ab juli2026 stichtag then none
  else some (if nachweisOderUnterlage && abfragbar then (if geaendert || aufgetragen then offen else nein)
    else ofBool (!behoerdeHatSie || geaendert || aufgetragen))

/-! ## §§ 30 und 31: Entscheidung, Bescheid, Beschwerde -/

/-- § 30 Abs 1 Satz 2 mit §§ 32 Abs 2, 33 Abs 2 AVG: letzter Tag der Entscheidungsfrist in den Angelegenheiten nach § 27 Abs 2 lit a und
    b; `none` für Angelegenheiten ohne diese Frist. -/
def entscheidungEnde (einlangen : Datum) (a : Angelegenheit) : Option Fristende.Ende :=
  if !ab juli2026 einlangen then none
  else match a with
    | .grundleistung | .sonstigeErziehungZusatz =>
      some (Fristende.Regel.avg33.ende Fristende.argKalender (Datum.plusMonate einlangen 3).toTag)
    | _ => none

/-- § 30 Abs 2 und 5: Muss ein Bescheid erlassen werden? -/
inductive Bescheidpflicht where
  /-- Ja, der Bescheid ist jedenfalls zu erlassen. -/
  | zuErlassen
  /-- Die Behörde kann absehen (Abs 2) bzw. erlässt nur auf Begehren (Abs 5 Ruhen). -/
  | nurAufBegehren
  deriving DecidableEq, Repr

/-- § 30 Abs 2: „im Verwaltungsweg“ ist ein Bescheid jedenfalls bei Abweisung oder Teilgewährung oder auf Begehren zu erlassen. Ist
    nicht im Verwaltungsweg zu entscheiden (`verwaltungsweg`, § 27 Abs 2), sagt Abs 2 nichts (`none`). -/
def bescheidAntrag (stichtag : Datum) (imVerwaltungsweg vollGewaehrt begehrt : Bool) : Option Bescheidpflicht :=
  if !ab juli2017 stichtag || !imVerwaltungsweg then none
  else some (if !vollGewaehrt || begehrt then .zuErlassen else .nurAufBegehren)

/-- § 30 Abs 5: Ruhen (`erloschen = false`) nur auf Begehren, Erlöschen jedenfalls. Beim Ruhen gilt Abs 2 zweiter bis vierter Satz
    sinngemäß: Ohne Bescheid kann er innerhalb eines Jahres ab Mitteilung verlangt werden (`verlangenEnde`), Bescheide ergehen
    schriftlich. -/
def bescheidRuhen (stichtag : Datum) (erloschen begehrt : Bool) : Option Bescheidpflicht :=
  if !ab juli2017 stichtag then none
  else some (if erloschen || begehrt then .zuErlassen else .nurAufBegehren)

/-- § 30 Abs 4: Bei Neubemessung nur wegen einer Anpassungsverordnung (§ 9 Abs 2) Bescheid nur auf ausdrückliches Verlangen. § 9 ist
    seit 1. Juli 2026 nicht mehr in Kraft, der Ausgangsbetrag steht jetzt in § 5a Abs 2; ob der Verweis auf ihn zu lesen ist, ist offen,
    daher ab diesem Tag `none`. -/
def bescheidAnpassung (stichtag : Datum) (verlangt : Bool) : Option Bescheidpflicht :=
  if !ab juli2017 stichtag || ab juli2026 stichtag then none else some (if verlangt then .zuErlassen else .nurAufBegehren)

/-- Berührt eine Frist die Zeit der COVID-19-Regeln? `von` ist der Tag des Ereignisses, `ende` das gewöhnliche Fristende: ja, wenn sie
    spätestens am 30. April 2020 beginnt und am 22. März 2020 noch offen ist (bei verschobenem Ende gilt der spätere Tag). -/
def covidBeruehrt (von : Datum) (ende : Fristende.Ende) : Bool :=
  Datum.le von Grundlagen.GrundverkehrFrist.covidEnde && decide (Grundlagen.GrundverkehrFrist.covidBeginn.toTag ≤ ende.spaet)

/-- Die Unsicherheit aus dem Frühjahr 2020 (Kopf): Berührt die Frist diese Zeit, endet sie frühestens wie sonst und spätestens nach dem
    ab 1. Mai 2020 neu gerechneten Ende `neu` (§ 1 Abs 1 COVID-19-VwBG). -/
def mitCovid (von : Datum) (normal neu : Fristende.Ende) : Fristende.Ende :=
  if covidBeruehrt von normal then Fristende.Ende.aus normal.frueh (max normal.spaet neu.spaet) else normal

/-- § 30 Abs 2 Schlussteil Satz 2, für das Ruhen mit Abs 5: Bis wann nach einer Entscheidung ohne Bescheid die Erlassung verlangt werden
    kann (ein Jahr ab Mitteilung). Frühjahr 2020: siehe Kopf. -/
def verlangenEnde (mitteilung : Datum) : Option Fristende.Ende :=
  if !ab juli2017 mitteilung then none
  else some (mitCovid mitteilung (Fristende.Regel.avg33.ende Fristende.argKalender (Datum.plusJahre mitteilung 1).toTag)
    (Fristende.Regel.avg33.ende Fristende.argKalender (Datum.plusJahre Grundlagen.GrundverkehrFrist.covidNeubeginn 1).toTag))

/-- § 31 Abs 1: Ein Beschwerdeverzicht im Verfahren über die Gewährung ist nie zulässig. -/
def verzichtWirksam (stichtag : Datum) : Option Bool :=
  if !ab ⟨2014, 1, 1⟩ stichtag then none else some false

/-- § 31 Abs 2: Trotz Beschwerde der antragstellenden Person ist die zuerkannte Leistung vorläufig zu erbringen; über Beschwerden
    anderer sagt der Text nichts. -/
def vorlaeufigZuErbringen (stichtag : Datum) (beschwerdeDesAntragstellers zuerkannt : Bool) : Option Wertung :=
  if !ab ⟨2014, 1, 1⟩ stichtag then none
  else some (if !zuerkannt then nein else if beschwerdeDesAntragstellers then ja else offen)

/-! ## § 32: Anzeigepflicht -/

/-- § 32: letzter Tag der Anzeige: zwei Wochen nach `aenderung`, verschoben nach der Regel `r`. Den Fristbeginn nennt das Gesetz nicht: Das
    Modell rechnet ab dem übergebenen Tag, nach der Lesart der Änderung; wer die Gegenlesart (ab Kenntnis) vertritt, übergibt den Tag
    der Kenntnis (`anzeige_fristbeginn`). -/
def anzeigeEnde (r : Fristende.Regel) (aenderung : Datum) : Option Fristende.Ende :=
  if !ab ⟨2011, 1, 1⟩ aenderung then none
  else some (mitCovid aenderung (r.ende Fristende.argKalender (aenderung.toTag + 14))
    (r.ende Fristende.argKalender (Grundlagen.GrundverkehrFrist.covidNeubeginn.toTag + 14)))

/-- § 32: Ist die Anzeige rechtzeitig? `tag` ist der Tag der Aufgabe, der elektronischen Versendung oder der persönlichen Abgabe (§ 33
    Abs 3 AVG: der Postlauf zählt nicht), nicht der Tag des Einlangens. -/
def anzeigeRechtzeitig (r : Fristende.Regel) (aenderung tag : Datum) : Option Wertung :=
  (anzeigeEnde r aenderung).map (fun e => e.rechtzeitig tag.toTag)

/-- § 32: Die beiden Lesarten des Fristbeginns gehen auseinander: Änderung am 1. März 2027, Kenntnis am 10. März; am 17. März ist die
    Anzeige nach der ersten verspätet, nach der zweiten rechtzeitig. -/
theorem anzeige_fristbeginn :
    anzeigeRechtzeitig .avg33 ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = some nein ∧ anzeigeRechtzeitig .avg33 ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ = some ja := by
  decide +kernel

/-! ## § 47: Strafbestimmungen -/

/-- Was § 47 Abs 1 erfasst. -/
inductive Tatbild where
  /-- Lit a: Anzeigepflicht (§ 19a Abs 2 dritter Satz oder § 32) oder Auskunftspflicht (§ 35 Abs 1) nicht oder nicht rechtzeitig. -/
  | pflichtVersaeumt
  /-- Lit b: vorsätzlich durch unwahre Angaben oder Verschweigen wesentlicher Umstände zu Unrecht in Anspruch genommen. -/
  | erschlichen (vorsatz : Bool)
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 47 Abs 1: 500 Euro). -/
def strafrahmenCent : Nat := 50000

/-- § 47 Abs 1: Ist der Tatbestand erfüllt? Lit b verlangt Vorsatz. -/
def tatbestandsmaessig (stichtag : Datum) (t : Tatbild) : Option Bool :=
  if !ab ⟨2022, 1, 1⟩ stichtag then none
  else some (match t with
    | .pflichtVersaeumt => true
    | .erschlichen v => v)

/-! ## Sätze -/

/-- § 29 Abs 2 (ausgewiesen, entfaltet die Definition): Ein Antrag bei der zuständigen Gemeinde zählt mit dem Tag bei der Gemeinde. -/
theorem einbringungstag_gemeinde (s g o : Datum) (h : ab juli2017 s = true) : einbringungstag s (some g) o = some g := by
  simp [einbringungstag, h]

example : einbringungstag ⟨2027, 1, 1⟩ (some ⟨2027, 1, 4⟩) ⟨2027, 1, 20⟩ = some ⟨2027, 1, 4⟩ :=
  einbringungstag_gemeinde _ _ _ (by decide)

/-- § 30 Abs 1: Die Dreimonatsfrist gibt es nur für Grundleistungen und die Leistungen nach § 10 und § 14 Abs 3, also im Verwaltungsweg. -/
theorem entscheidungsfrist_nur_verwaltungsweg (e : Datum) (a : Angelegenheit) (x : Fristende.Ende)
    (h : entscheidungEnde e a = some x) : verwaltungsweg e a = some true := by
  unfold entscheidungEnde at h
  unfold verwaltungsweg
  split at h
  · cases h
  · next hab =>
    rw [ite_eq_right hab]
    cases a <;> first | rfl | (cases h)

/-- § 30 Abs 2: Von einem Bescheid kann nur abgesehen werden, wenn voll gewährt wird und niemand ihn begehrt. -/
theorem bescheid_ohne_begehren_gdw (v b : Bool) :
    bescheidAntrag ⟨2027, 1, 1⟩ true v b = some .nurAufBegehren ↔ v = true ∧ b = false := by
  cases v <;> cases b <;> decide

/-- § 27 Abs 4 lässt die Angelegenheiten der Landesregierung unberührt. -/
theorem landesregierung_bleibt (t : Bool) :
    organ ⟨2027, 1, 1⟩ .notstandshilfe t = some .landesregierung ∧ organ ⟨2027, 1, 1⟩ .vereinbarung t = some .landesregierung := by
  cases t <;> decide

/-- § 29 Abs 5: Mündige Minderjährige außerhalb des elterlichen Haushalts beantragen selbst; im Haushalt oder unter Obsorge des
    Kinder- und Jugendhilfeträgers gelten die allgemeinen Regeln (Geburtstag 1. März 2011, Antrag 2027). -/
theorem mündig_selbstantrag :
    selbstantrag ⟨2027, 1, 1⟩ ⟨2011, 3, 1⟩ false false = some .jaImEigenenNamen ∧
    selbstantrag ⟨2027, 1, 1⟩ ⟨2011, 3, 1⟩ true false = some .allgemeineVertretung ∧
    selbstantrag ⟨2027, 1, 1⟩ ⟨2011, 3, 1⟩ false true = some .allgemeineVertretung ∧
    selbstantrag ⟨2027, 1, 1⟩ ⟨2013, 1, 2⟩ false false = some .allgemeineVertretung ∧
    selbstantrag ⟨2027, 1, 1⟩ ⟨2013, 1, 1⟩ false false = some .jaImEigenenNamen ∧
    selbstantrag ⟨2027, 1, 1⟩ ⟨2009, 1, 1⟩ true true = some .jaImEigenenNamen := by
  decide +kernel

/-- § 30 Abs 1 an Randtagen: Einlangen am 30. November 2026, rechnerisches Ende Sonntag 28. Februar 2027, letzter Tag 1. März; Einlangen
    am 24. September 2026 (Ende 24. Dezember) verschiebt sich auf Montag, 28. Dezember. -/
theorem entscheidung_randtage :
    entscheidungEnde ⟨2026, 11, 30⟩ .grundleistung = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    entscheidungEnde ⟨2026, 9, 24⟩ .grundleistung = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    entscheidungEnde ⟨2026, 9, 24⟩ .sonstigeAndere = none ∧ entscheidungEnde ⟨2026, 6, 30⟩ .grundleistung = none := by
  decide +kernel

/-- § 32 an Randtagen: Änderung am 10. Dezember 2026, zwei Wochen enden am 24. Dezember. Nach der Regel des § 33 AVG ist der 28. der
    letzte Tag, nach Art 5 EuFrÜb bleibt es beim 24. (Werktag). -/
theorem anzeige_randtage :
    anzeigeEnde .avg33 ⟨2026, 12, 10⟩ = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    anzeigeEnde .art5 ⟨2026, 12, 10⟩ = some (.am (Datum.toTag ⟨2026, 12, 24⟩)) ∧
    anzeigeRechtzeitig .avg33 ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = some ja ∧
    anzeigeRechtzeitig .avg33 ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = some nein ∧
    anzeigeRechtzeitig .art5 ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = some nein ∧ anzeigeEnde .avg33 ⟨2010, 12, 31⟩ = none ∧
    anzeigeEnde .avg33 ⟨2011, 1, 1⟩ ≠ none := by
  decide +kernel

/-- § 30 Abs 2: ein Jahr ab Mitteilung (10. März 2027 → Freitag, 10. März 2028). Ränder des Frühjahrs 2020: Mitteilung am 20. März
    2019 (Ende Freitag, 20. März 2020) ist unberührt; Mitteilung am 21. März 2019 (Ende Samstag, 21. März, verschoben auf Montag, 23.) und
    am 30. April 2020 sind berührt: offen bis Montag, 3. Mai 2021 (1. Mai 2021 ist Samstag und Feiertag). Mitteilung am 1. Mai 2020 ist
    wieder unberührt. Dasselbe bei der Anzeige: Änderung am 6. März 2020 (Ende 20. März) unberührt, am 7. März (Ende 23. März) offen
    bis Freitag, 15. Mai 2020. -/
theorem verlangen_randtage :
    verlangenEnde ⟨2027, 3, 10⟩ = some (.am (Datum.toTag ⟨2028, 3, 10⟩)) ∧ verlangenEnde ⟨2017, 6, 30⟩ = none ∧
    verlangenEnde ⟨2019, 3, 20⟩ = some (.am (Datum.toTag ⟨2020, 3, 20⟩)) ∧
    verlangenEnde ⟨2019, 3, 21⟩ = some (.offen (Datum.toTag ⟨2020, 3, 23⟩) (Datum.toTag ⟨2021, 5, 3⟩)) ∧
    verlangenEnde ⟨2020, 4, 30⟩ = some (.offen (Datum.toTag ⟨2021, 4, 30⟩) (Datum.toTag ⟨2021, 5, 3⟩)) ∧
    verlangenEnde ⟨2020, 5, 1⟩ = some (.am (Datum.toTag ⟨2021, 5, 3⟩)) ∧
    anzeigeEnde .avg33 ⟨2020, 3, 6⟩ = some (.am (Datum.toTag ⟨2020, 3, 20⟩)) ∧
    anzeigeEnde .avg33 ⟨2020, 3, 7⟩ = some (.offen (Datum.toTag ⟨2020, 3, 23⟩) (Datum.toTag ⟨2020, 5, 15⟩)) ∧
    anzeigeRechtzeitig .avg33 ⟨2020, 3, 7⟩ ⟨2020, 3, 23⟩ = some ja ∧
    anzeigeRechtzeitig .avg33 ⟨2020, 3, 7⟩ ⟨2020, 3, 24⟩ = some offen ∧
    anzeigeRechtzeitig .avg33 ⟨2020, 3, 7⟩ ⟨2020, 5, 16⟩ = some nein := by
  decide +kernel

example : organ ⟨2027, 1, 1⟩ .grundleistung false = some .bezirksverwaltungsbehoerde ∧
    organ ⟨2027, 1, 1⟩ .grundleistung true = some .teilhabeorgan ∧ organ ⟨2026, 6, 30⟩ .grundleistung false = none := by decide
example : verwaltungsweg ⟨2027, 1, 1⟩ .grundleistung = some true ∧ verwaltungsweg ⟨2027, 1, 1⟩ .grundleistungFremde33 = some false ∧
    verwaltungsweg ⟨2027, 1, 1⟩ (.ersatzRueckerstattung false) = some false ∧ verwaltungsweg ⟨2027, 1, 1⟩ .ersatzDritter = some true ∧
    verwaltungsweg ⟨2027, 1, 1⟩ .notstandshilfe = none ∧ verwaltungsweg ⟨2026, 6, 30⟩ .grundleistung = none := by decide
example : oertlich ⟨2027, 1, 1⟩ false false true true true = some .hauptwohnsitz ∧
    oertlich ⟨2027, 1, 1⟩ false false false true true = some .aufenthalt ∧
    oertlich ⟨2027, 1, 1⟩ false false false false true = some .letzterWohnsitz ∧
    oertlich ⟨2027, 1, 1⟩ false false false false false = some .anlass ∧
    oertlich ⟨2027, 1, 1⟩ false true true true true = some .anlass ∧
    oertlich ⟨2027, 1, 1⟩ true true true true true = some .ortDerNotwendigkeit ∧
    oertlich ⟨2026, 6, 30⟩ false false true true true = none := by decide
example : einbringungstag ⟨2027, 1, 1⟩ none ⟨2027, 1, 5⟩ = some ⟨2027, 1, 5⟩ ∧
    einbringungstag ⟨2017, 6, 30⟩ none ⟨2017, 6, 30⟩ = none := by decide
example : beizubringen ⟨2027, 1, 1⟩ true false false true false = some nein ∧
    beizubringen ⟨2027, 1, 1⟩ false false false true false = some ja ∧ beizubringen ⟨2027, 1, 1⟩ true true false true false = some ja ∧
    beizubringen ⟨2027, 1, 1⟩ true false true true false = some ja ∧ beizubringen ⟨2027, 1, 1⟩ false false false true true = some nein ∧
    beizubringen ⟨2027, 1, 1⟩ false false true true true = some offen ∧
    beizubringen ⟨2027, 1, 1⟩ false false false false true = some ja ∧
    beizubringen ⟨2026, 6, 30⟩ true false false true false = none := by decide
example : bescheidAntrag ⟨2027, 1, 1⟩ true false false = some .zuErlassen ∧
    bescheidAntrag ⟨2027, 1, 1⟩ true true false = some .nurAufBegehren ∧ bescheidAntrag ⟨2027, 1, 1⟩ false false false = none ∧
    bescheidRuhen ⟨2027, 1, 1⟩ false false = some .nurAufBegehren ∧ bescheidRuhen ⟨2027, 1, 1⟩ true false = some .zuErlassen ∧
    bescheidRuhen ⟨2027, 1, 1⟩ false true = some .zuErlassen ∧ bescheidAnpassung ⟨2026, 6, 30⟩ false = some .nurAufBegehren ∧
    bescheidAnpassung ⟨2026, 6, 30⟩ true = some .zuErlassen ∧ bescheidAnpassung ⟨2026, 7, 1⟩ true = none ∧
    bescheidAntrag ⟨2017, 6, 30⟩ true true true = none := by decide
example : verzichtWirksam ⟨2027, 1, 1⟩ = some false ∧ verzichtWirksam ⟨2013, 12, 31⟩ = none ∧
    vorlaeufigZuErbringen ⟨2027, 1, 1⟩ true true = some ja ∧ vorlaeufigZuErbringen ⟨2027, 1, 1⟩ false true = some offen ∧
    vorlaeufigZuErbringen ⟨2027, 1, 1⟩ true false = some nein ∧ vorlaeufigZuErbringen ⟨2013, 12, 31⟩ true true = none := by decide
example : tatbestandsmaessig ⟨2027, 1, 1⟩ .pflichtVersaeumt = some true ∧ tatbestandsmaessig ⟨2027, 1, 1⟩ (.erschlichen false) = some false ∧
    tatbestandsmaessig ⟨2027, 1, 1⟩ (.erschlichen true) = some true ∧ tatbestandsmaessig ⟨2021, 12, 31⟩ .pflichtVersaeumt = none ∧
    strafrahmenCent = 50000 := by decide

end AustrianLawLean.TMSG.Verfahren
