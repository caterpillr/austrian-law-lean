import AustrianLawLean.URG.Reorganisation
import AustrianLawLean.IO.Insolvenzgericht
import AustrianLawLean.IO.InsolvenzVerfahrensregeln
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.EO.Rechtshandlung438
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Reorganisationsverfahren: Antrag, Plan, Prüfer, Ende und Kosten (§§ 1 bis 17 URG)

Fassung: RIS, Unternehmensreorganisationsgesetz (Gesetzesnummer `10003479`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 1 (`NOR12039428`), § 2 (`NOR40119976`), § 3 (`NOR12039430`), § 4 (`NOR12039431`), § 5 (`NOR12039432`), § 6 (`NOR12039433`), § 7 (`NOR12039434`), § 8 (`NOR40118799`), § 9 (`NOR12039436`), § 10 (`NOR12039437`), § 11 (`NOR12039438`), § 12 (`NOR12039439`), § 13 (`NOR40119977`), § 14 (`NOR12039441`), § 15 (`NOR12039442`), § 16 (`NOR12039443`), § 17 (`NOR40119978`).

* **Für wen:** für Unternehmen, die in Gefahr, aber noch nicht insolvent sind. Den Antrag stellt nur der Unternehmer selbst.
* **Der Plan:** Er muss mit dem Antrag kommen oder binnen 60 Tagen, höchstens 30 Tage später.
* **Der Prüfer:** Das Gericht bestellt ihn. Er prüft binnen 30 Tagen, ob die Firma insolvent ist, und binnen 30 Tagen nach Erhalt des Plans, ob dieser etwas taugt.
* **Das Ende:** Ist sein Gutachten gut, hebt das Gericht das Verfahren auf, und der Plan gilt. Sonst stellt es das Verfahren ein.
* **Es bleibt leise:** Die Einleitung wird nicht öffentlich bekannt gemacht.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 31 URG (Justiz, VwGH, VfGH): 4 Rechtssätze der Justiz, keiner zu §§ 2 bis 17. Im Volltext gelesen: 6 Ob 269/05k.

* **OGH 6 Ob 269/05k** (ECLI:AT:OGH0002:2005:0060OB00269.05K.1201.000), 1. Dezember 2005: Das Verfahren ist freiwillig: »Der Unternehmer kann die Einleitung des gerichtlichen Reorganisationsverfahrens beantragen, er muss dies aber nicht tun.« Wer es unterlässt, kann aber haften (`URG.Haftung`).

**Materialien** (734 BlgNR XX. GP, Erläuterungen zu §§ 1 bis 17; Bericht des Justizausschusses, 813 BlgNR XX. GP): Gläubiger können den Antrag nicht stellen. Das Gericht prüft nicht von sich aus, ob die Firma insolvent ist; es weist nur ab, wenn das offenkundig ist. Das Verfahren wirkt ab der Zustellung des Beschlusses an den Unternehmer. Für den Reorganisationsbedarf genügt die Vermutung nach den Kennzahlen. Enthebung beantragen können der Unternehmer und der Prüfer selbst, nicht die in den Plan einbezogenen Personen. Eine längere Dauer als zwei Jahre ist nur in besonders berücksichtigungswürdigen Fällen zulässig. Der Unternehmer bleibt während des Verfahrens voll handlungsfähig.

## Befunde

* **Keiner kann den Unternehmer ins Verfahren zwingen** (`urg_einleitung`), auch kein Gläubiger.
* **Wer dem Plan zustimmt, ist im Zweifel erst gebunden, wenn das Gericht das Verfahren aufhebt** (`urg_zustimmung`).
* **Insolvenz schlägt das gute Gutachten** (`urg_ende`): Auch wenn der Plan gut ist, muss das Gericht einstellen, wenn die Firma insolvent ist.
* **Der Prüfer kann sich kein höheres Honorar ausmachen** (`urg_pruefer_kosten`). Über seine Entlohnung entscheidet das Gericht.
* **Gläubigerschutzverbände sehen den Akt nicht einfach ein** (`urg_akteneinsicht`), anders als im Insolvenzverfahren.

## Auslegung

* **§ 2, Betriebliche Vorsorgekassen:** Sie stehen erst ab 1. Jänner 2028 in der Liste (`NOR40280792`). Ob sie davor als Kreditinstitute ausgenommen sind, sagt das URG nicht. Das Modell sagt `offen`.
* **§ 2, Finanzinstitute:** Bis 31. Juli 2010 standen sie nicht in der Liste (`NOR12039429`).
* **§ 4 Abs 1:** Fehlt im Antrag eine der beiden Erklärungen, muss das Gericht ihn wohl zuerst verbessern lassen (§ 17 URG, § 84 ZPO).
* **§ 5 Abs 2:** Die 60 Tage laufen ab der Zustellung des Auftrags. Fällt ihr Ende auf einen freien Tag, rückt es auf den nächsten Werktag. Ob die 30 Tage der Verlängerung dann vom verschobenen Ende zählen, ist nicht geklärt: Was über 90 Tage hinausgeht, ist bis dorthin `offen`.
* **§ 10:** Die Fristen des Prüfers und die vier Monate des § 16 sind Fristen im Verfahren und werden ebenso verschoben.
* **§§ 12, 13:** Beide sagen, das Gericht „hat“ zu entscheiden. Treffen gutes Gutachten und Insolvenz zusammen, geht im Modell die Insolvenz vor: § 1 Abs 1 gibt das Verfahren nur für Unternehmer, die nicht insolvent sind, und nach den Erläuterungen ist es bei Insolvenz einzustellen.
* **§ 15 Abs 4:** Beim Gutachten verlangt der Text ein Verschulden des Prüfers. Bei der unterlassenen Warnung steht es nur als Maßstab für die Kürzung. Traf ihn dort kein Verschulden, sagt das Modell `offen`.

## Zeitlicher Bereich

`ausgenommen` gilt ab 1. Oktober 1997. Die Tagesfristen rechnen für das Frühjahr 2020 mit der Unterbrechung nach § 1 1. COVID-19-JuBG; die Ausnahme für Insolvenzverfahren trifft das Reorganisationsverfahren nach dem Wortlaut nicht. Die übrigen Funktionen haben kein Datum. Für sie gab es seit 1997 nur sprachliche Anpassungen, bis 31. Juli 2010 belehrte das Gericht nach § 13 Abs 3 statt über das Sanierungsverfahren über den Ausgleich.

## Nicht modelliert

* @nicht-modelliert p1/t1/satz1: Fußnote zur Kundmachung im BGBl.
* @nicht-modelliert p1/abs2: Was Reorganisation ist, eine Umschreibung.
* @nicht-modelliert p4/abs2: Mit welchen Urkunden der Unternehmer den Bedarf glaubhaft macht.
* @nicht-modelliert p10/abs1/satz1: Der Prüfer hat sich unverzüglich über die Lage des Unternehmens zu informieren.
* @nicht-modelliert p11/t1: Welche Auskünfte und Unterlagen der Unternehmer schuldet. Verweigert er sie, ist das ein Grund, das Verfahren einzustellen (`Stand.mitwirkungVerletzt`).
* @nicht-modelliert p15/abs1/satz1: Wie hoch die Entlohnung ist.
* Rekurs und Verfahrensregeln der IO und der ZPO (`IO.InsolvenzRekurs`, `IO.InsolvenzVerfahrensregeln`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 17 URG, OGH 6 Ob 269/05k (Reorganisationsverfahren: Ausnahmen, Gericht, Einleitung, Frist für den Plan, Inhalt, Zustimmung, Prüfer, Beendigung, Verständigung, Berichte, Kosten, Akteneinsicht) | `urg_ausnahmen`, `urg_gericht`, `urg_einleitung`, `urg_planfrist`, `urg_verlaengerung`, `urg_plan_inhalt`, `urg_zustimmung`, `urg_pruefer`, `urg_pruefer_enthebung`, `urg_pruefer_fristen`, `urg_ende`, `urg_verstaendigung`, `urg_berichte`, `urg_pruefer_kosten`, `urg_honorar_kuerzen`, `urg_verband`, `urg_akteneinsicht`

namespace AustrianLawLean.URG.Verfahren

open AustrianLawLean.EO.Rechtshandlung438 (Naehe32 angehoeriger32)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Insolvenzgericht (Gericht)
open AustrianLawLean.URG.Reorganisation (Kennzahlen vermutungReorganisationsbedarf krise gesund)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Für wen das Gesetz gilt (§ 2) und welches Gericht (§ 3) -/

/-- Die Unternehmen, die § 2 nennt. -/
inductive Unternehmensart where
  /-- Kreditinstitut. -/
  | kreditinstitut
  /-- Pensionskasse. -/
  | pensionskasse
  /-- Betriebliche Vorsorgekasse. -/
  | vorsorgekasse
  /-- Versicherungsunternehmen. -/
  | versicherung
  /-- Wertpapierunternehmen. -/
  | wertpapierunternehmen
  /-- Finanzinstitut, etwa eine Leasinggesellschaft. -/
  | finanzinstitut
  /-- Jedes andere Unternehmen. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 2:** Ist das Unternehmen vom URG ausgenommen? Finanzinstitute seit 1. August 2010, Vorsorgekassen ausdrücklich ab 1. Jänner 2028. Vor dem 1. Oktober 1997 gab es das Gesetz nicht (`none`).
    * @key p2/t1 -/
def ausgenommen (a : Unternehmensart) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨1997, 10, 1⟩ then none
  else some (match a with
    | .kreditinstitut | .pensionskasse | .versicherung | .wertpapierunternehmen => .ja
    | .finanzinstitut => Wertung.ofBool (Datum.le ⟨2010, 8, 1⟩ tag)
    | .vorsorgekasse => if Datum.le ⟨2028, 1, 1⟩ tag then .ja else .offen
    | .anderes => .nein)

/-- **§ 3:** Welches Gericht? Das Landesgericht, in dessen Sprengel das Unternehmen betrieben wird. Im Sprengel des Landesgerichts für Zivilrechtssachen Wien (`wien`) ist es das Handelsgericht Wien.
    * @key p3/t1 -/
def gericht (wien : Bool) : Gericht := if wien then .handelsgerichtWien else .landesgericht

/-! ## Antrag und Einleitung (§§ 1, 4, 5 Abs 1) -/

/-- Was das Gericht mit dem Antrag macht. -/
inductive Erledigung where
  /-- Es leitet das Verfahren ein und bestellt zugleich den Prüfer. -/
  | einleiten
  /-- Es weist den Antrag ab. -/
  | abweisen
  /-- Es lässt den Antrag zuerst verbessern. -/
  | verbessern
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Antrag auf Einleitung. -/
structure Antrag where
  /-- Der Unternehmer selbst stellt ihn. -/
  vomUnternehmer : Bool
  /-- Er erklärt, nicht insolvent zu sein. -/
  erklaertSolvenz : Bool
  /-- Er erklärt, dass das Unternehmen der Reorganisation bedarf. -/
  erklaertBedarf : Bool
  /-- Der Bedarf ist durch Urkunden glaubhaft gemacht. -/
  bedarfGlaubhaft : Wertung
  /-- Der Unternehmer ist offenkundig insolvent. -/
  offenkundigInsolvent : Wertung
  deriving DecidableEq, Repr

/-- **§§ 1 Abs 3, 4 Abs 2, 22 Abs 1 Z 1 mit den Erläuterungen:** Ist der Bedarf schon durch die Kennzahlen glaubhaft? Sind beide schlecht (`URG.Reorganisation`), ja. Sonst kann er sich aus anderen Unterlagen ergeben (`offen`).
    * @key p1/abs3 -/
def bedarfNachKennzahlen (k : Kennzahlen) : Wertung := if vermutungReorganisationsbedarf k then .ja else .offen

/-- **§§ 1 Abs 1, 4 Abs 1, 5 Abs 1 Satz 1:** Was geschieht mit dem Antrag?
    * @key p1/abs1
    * @key p4/abs1
    * @key p5/abs1/satz1 -/
def erledigung (a : Antrag) : Erledigung :=
  if !a.vomUnternehmer then .abweisen
  else match a.bedarfGlaubhaft.und a.offenkundigInsolvent.nicht with
    | .nein => .abweisen
    | w => if !(a.erklaertSolvenz && a.erklaertBedarf) then .verbessern else if w = .ja then .einleiten else .offen

/-! ## Frist für den Plan (§ 5 Abs 2) -/

/-- Letzter Tag einer Frist von `n` Tagen in diesem Verfahren. Endet sie an einem freien Tag, rückt sie auf den nächsten Werktag (§ 17 URG, § 126 Abs 2 ZPO). -/
def fristEnde (ab : Datum) (n : Nat) : Datum := Datum.ofTag (letzterTag (fun a => tagesfristEnde (argKalender .offen) a n) ab.toTag)

/-- **§ 5 Abs 2 Satz 2:** Darf das Gericht die Frist bis zu diesem Tag verlängern, wenn der Unternehmer das begründet beantragt? Höchstens 30 Tage. Ein Tag, der noch in der alten Frist liegt, ist keine Verlängerung.
    * @key p5/abs2/satz2 -/
def verlaengerbarBis (zustellung bis : Datum) : Wertung :=
  let ende := fristEnde zustellung 60
  if Datum.le bis ende then .nein
  else if Datum.le bis (zustellung.plusTage 90) then .ja
  else if Datum.le bis (ende.plusTage 30) then .offen else .nein

/-- **§ 5 Abs 2:** Kam der Plan rechtzeitig? Mit dem Antrag, binnen 60 Tagen ab der Zustellung des Auftrags oder bis zu dem Tag, den das Gericht bei einer Verlängerung bestimmt hat (`verlaengertBis`). `vorgelegt = none`: Er ist noch nicht da; dann zählt der Tag `heute`.
    * @key p5/abs2/satz1
    * @key p4/abs3 -/
def planRechtzeitig (mitAntrag : Bool) (zustellung : Datum) (verlaengertBis vorgelegt : Option Datum) (heute : Datum) : Bool :=
  mitAntrag || Datum.le (vorgelegt.getD heute) (verlaengertBis.getD (fristEnde zustellung 60))

/-! ## Inhalt des Plans und Zustimmung (§§ 6, 7) -/

/-- Was im Plan stehen muss (§ 6). -/
inductive Planinhalt where
  /-- Warum das Unternehmen Reorganisation braucht. -/
  | ursachen
  /-- Was geplant ist. -/
  | massnahmen
  /-- Wie die Aussichten sind. -/
  | erfolgsaussichten
  /-- Der Reorganisationskredit. -/
  | kredit
  /-- Was es für die Arbeitnehmer bedeutet. -/
  | arbeitnehmer
  /-- Wie lange es dauern soll. -/
  | zeitraum
  deriving DecidableEq, Repr

/-- **§ 6:** Was fehlt im Plan? Der Kredit muss nur vorkommen, wenn er erforderlich ist.
    * @key p6/t1/satz1
    * @key p6/t1/satz2 -/
def fehltImPlan (kreditNoetig : Bool) (enthalten : List Planinhalt) : List Planinhalt :=
  let noetig : List Planinhalt := [.ursachen, .massnahmen, .erfolgsaussichten, .kredit, .arbeitnehmer, .zeitraum]
  noetig.filter fun p => !enthalten.contains p && (kreditNoetig || p ≠ .kredit)

/-- **§ 6 Satz 2:** Ist die geplante Dauer in Ordnung? Bis zwei Jahre ja. Mehr soll es „tunlichst“ nicht sein, verboten ist es nicht (`offen`). -/
def dauerInOrdnung (monate : Nat) : Wertung := if monate ≤ 24 then .ja else .offen

/-- **§ 7 Satz 3:** Gilt die Zustimmung einer einbezogenen Person, etwa der Verzicht auf einen Teil der Forderung? Im Zweifel nur, wenn das Verfahren aufgehoben wird. Anders ist es, wenn feststeht, dass sie ohne diese Bedingung zugestimmt hat (`unbedingt = ja`).
    * @key p7/t1/satz3 -/
def zustimmungGilt (unbedingt : Wertung) (aufgehoben : Bool) : Bool := unbedingt = .ja || aufgehoben

/-- **§ 7 Satz 1 und 2:** Ist der Plan richtig vorgelegt? Rechtzeitig, dem Gericht und dem Prüfer, mit dem Nachweis, dass jede einbezogene Person zugestimmt hat. Bezieht er niemanden ein, ist nichts nachzuweisen.
    * @key p7/t1/satz1
    * @key p7/t1/satz2 -/
def richtigVorgelegt (rechtzeitig demGericht demPruefer : Bool) (nachgewiesen : List Bool) : Bool := rechtzeitig && demGericht && demPruefer && nachgewiesen.all id

/-! ## Der Reorganisationsprüfer (§§ 8, 9, 10) -/

/-- Eine Person, die Prüfer werden soll. -/
structure Pruefer where
  /-- Unbescholten, verlässlich und geschäftskundig. -/
  verlaesslich : Wertung
  /-- Ausreichende Fachkenntnisse des Wirtschaftsrechts oder der Betriebswirtschaft. -/
  fachkenntnisse : Wertung
  /-- Erfahrene Persönlichkeit des Wirtschaftslebens. -/
  erfahren : Wertung
  /-- Verhältnis zum Unternehmer nach § 32 IO. -/
  naehe : Naehe32
  /-- Unabhängig vom Unternehmer. -/
  unabhaengigVomUnternehmer : Wertung
  /-- Unabhängig von den Gläubigern. -/
  unabhaengigVonGlaeubigern : Wertung
  /-- Konkurrent des Unternehmers. -/
  konkurrent : Wertung
  deriving DecidableEq, Repr

/-- **§ 8 Abs 1 und 2:** Darf das Gericht diese Person bestellen? An Vorschläge des Unternehmers ist es nicht gebunden (§ 5 Abs 1 Satz 2). `none`: ein Verwandtschaftsgrad, den es nicht gibt.
    * @key p5/abs1/satz2
    * @key p8/abs1/satz1
    * @key p8/abs1/satz2
    * @key p8/abs2/satz1
    * @key p8/abs2/satz2 -/
def bestellbar (p : Pruefer) : Option Wertung :=
  (angehoeriger32 p.naehe).map fun nah =>
    p.verlaesslich.und ((p.fachkenntnisse.oder p.erfahren).und (nah.nicht.und (p.unabhaengigVomUnternehmer.und (p.unabhaengigVonGlaeubigern.und p.konkurrent.nicht))))

/-- **§ 8 Abs 3:** Darf der Prüfer tätig werden? Auch eine juristische Person kann es sein. Sie muss dem Gericht sagen, wer für sie handelt.
    * @key p8/abs3/satz1
    * @key p8/abs3/satz2 -/
def vertretungGeklaert (juristischePerson vertreterGenannt : Bool) : Bool := !juristischePerson || vertreterGenannt

/-- Wer die Enthebung des Prüfers will. -/
inductive EnthebungDurch where
  /-- Das Gericht selbst. -/
  | gericht
  /-- Der Unternehmer. -/
  | unternehmer
  /-- Der Prüfer. -/
  | pruefer
  /-- Jemand, den der Plan einbezieht. -/
  | einbezogener
  deriving DecidableEq, Repr

/-- **§ 9:** Kann das Gericht den Prüfer auf diese Weise entheben? Nur aus wichtigen Gründen. Einbezogene Personen haben nach den Erläuterungen kein Antragsrecht; das Gericht kann ihren Hinweis aber von sich aus aufgreifen.
    * @key p9/t1 -/
def enthebung (durch : EnthebungDurch) (wichtigerGrund : Wertung) : Ausgang :=
  match durch, wichtigerGrund with
  | .einbezogener, _ | _, .nein => .ausgeschlossen
  | _, .ja => .besteht
  | _, .offen => .offen

/-- **§ 10 Abs 1 Satz 2, Abs 3 Satz 1:** Bis wann muss der Prüfer berichten? 30 Tage ab seiner Bestellung, ob der Unternehmer insolvent ist. 30 Tage ab Erhalt des Plans das Gutachten.
    * @key p10/abs1/satz2
    * @key p10/abs3/satz1 -/
def berichtBis (bestellungOderErhalt : Datum) : Datum := fristEnde bestellungOderErhalt 30

/-! ## Ende des Verfahrens (§§ 12, 13) -/

/-- Das Gutachten über den Plan. -/
inductive Gutachten where
  /-- Es liegt noch nicht vor. -/
  | fehlt
  /-- Der Plan ist zweckmäßig und hat gute Aussichten. -/
  | gut
  /-- Der Prüfer kommt nicht zu diesem Ergebnis. -/
  | nichtGut
  deriving DecidableEq, Repr

/-- Wie das Verfahren steht. -/
structure Stand where
  /-- Der Unternehmer ist insolvent. -/
  insolvent : Wertung
  /-- Der Plan kam rechtzeitig, oder die Frist läuft noch (`planRechtzeitig`). -/
  planRechtzeitig : Bool
  /-- Der Kostenvorschuss kam rechtzeitig, oder die Frist läuft noch. -/
  vorschussRechtzeitig : Bool
  /-- Der Unternehmer hat seine Mitwirkungspflichten verletzt, etwa Auskünfte verweigert (§ 11). -/
  mitwirkungVerletzt : Wertung
  /-- Das Gutachten. -/
  gutachten : Gutachten
  deriving DecidableEq, Repr

/-- Was das Gericht nun beschließt. -/
inductive Beschluss where
  /-- Aufhebung (§ 12): Der Plan kann umgesetzt werden. -/
  | aufheben
  /-- Einstellung (§ 13). -/
  | einstellen
  /-- Noch nichts, das Verfahren läuft weiter. -/
  | laeuftWeiter
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 13 Abs 1:** Gibt es einen Grund, das Verfahren einzustellen?
    * @key p13/abs1/satz1
    * @key p13/abs1/z1
    * @key p13/abs1/z2
    * @key p13/abs1/z3
    * @key p13/abs1/z4
    * @key p13/abs1/z5 -/
def einstellungsgrund (s : Stand) : Wertung :=
  s.insolvent.oder (s.mitwirkungVerletzt.oder (Wertung.ofBool (!s.planRechtzeitig || !s.vorschussRechtzeitig || s.gutachten = .nichtGut)))

/-- **§§ 12 Abs 1, 13 Abs 1:** Wie geht es weiter? Ein Grund zur Einstellung geht vor.
    * @key p12/abs1 -/
def beschluss (s : Stand) : Beschluss :=
  match einstellungsgrund s with
  | .ja => .einstellen
  | .offen => .offen
  | .nein => if s.gutachten = .gut then .aufheben else .laeuftWeiter

/-! ## Wer was erfährt (§§ 5 Abs 3, 10, 12, 13, 14) -/

/-- Wer verständigt wird. -/
inductive Empfaenger where
  /-- Das Gericht. -/
  | gericht
  /-- Der Unternehmer. -/
  | unternehmer
  /-- Der Prüfer. -/
  | pruefer
  /-- Wen der Plan einbezieht. -/
  | einbezogene
  /-- Partner von Überbrückungsmaßnahmen, die der Prüfer kennt, etwa die Bank mit dem Zwischenkredit. -/
  | ueberbrueckungspartner
  /-- Die bevorrechteten Gläubigerschutzverbände. -/
  | verbaende
  /-- Die Öffentlichkeit. -/
  | oeffentlichkeit
  deriving DecidableEq, Repr

/-- Was mitzuteilen ist. -/
inductive Nachricht where
  /-- Das Gericht leitet das Verfahren ein. -/
  | einleitung
  /-- Der Prüfer bemerkt im Verfahren, dass der Unternehmer insolvent ist. -/
  | insolvenzImVerfahren
  /-- Der Prüfer hat das Gutachten fertig. -/
  | gutachten
  /-- Das Gericht hebt auf. -/
  | aufhebung
  /-- Das Gericht stellt ein, weil der Unternehmer insolvent ist. -/
  | einstellungInsolvenz
  /-- Das Gericht stellt aus einem anderen Grund ein. -/
  | einstellungSonst
  /-- Der Prüfer überwacht die Durchführung und bemerkt die Insolvenz. -/
  | insolvenzBeiUeberwachung
  deriving DecidableEq, Repr

/-- **§§ 5 Abs 3, 10 Abs 2 und 3, 12 Abs 2, 13 Abs 2 und 3, 14 Abs 2:** Wer muss die Nachricht bekommen? Die Öffentlichkeit nie.
    * @key p5/abs3/satz1
    * @key p5/abs3/satz2
    * @key p10/abs2/satz1
    * @key p10/abs2/satz2
    * @key p10/abs3/satz2
    * @key p12/abs2/satz1
    * @key p12/abs2/satz2
    * @key p13/abs2/satz1
    * @key p13/abs2/satz2
    * @key p13/abs3/satz3
    * @key p14/abs2/satz2 -/
def werErfaehrt : Nachricht → List Empfaenger
  | .einleitung => [.unternehmer, .pruefer]
  | .insolvenzImVerfahren => [.gericht, .unternehmer, .ueberbrueckungspartner, .einbezogene]
  | .gutachten => [.gericht, .unternehmer, .einbezogene]
  | .aufhebung | .einstellungSonst => [.unternehmer, .einbezogene]
  | .einstellungInsolvenz => [.unternehmer, .einbezogene, .verbaende]
  | .insolvenzBeiUeberwachung => [.unternehmer, .ueberbrueckungspartner, .einbezogene, .verbaende]

/-- **§ 13 Abs 3 Satz 1 und 2:** Muss das Gericht den Unternehmer vorher anhören und im Beschluss über den Insolvenzantrag und das Sanierungsverfahren belehren? Nur wenn es wegen Insolvenz einstellt.
    * @key p13/abs3/satz1
    * @key p13/abs3/satz2 -/
def anhoerenUndBelehren (n : Nachricht) : Bool := n = .einstellungInsolvenz

/-! ## Berichte während der Durchführung (§ 14) -/

/-- **§ 14:** Wer berichtet den einbezogenen Personen? Der Unternehmer. Sieht der Plan vor, dass der Prüfer die Durchführung überwacht, ist es der Prüfer.
    * @key p14/abs2/satz1 -/
def berichtet (prueferUeberwacht : Bool) : Empfaenger := if prueferUeberwacht then .pruefer else .unternehmer

/-- **§ 14 Abs 1:** Ist heute ein Bericht fällig? Halbjährlich, und sofort, wenn sich wichtige Umstände ändern. Nach dem Ende des Reorganisationszeitraums nicht mehr.
    * @key p14/abs1 -/
def berichtFaellig (letzter zeitraumEnde heute : Datum) (wichtigeAenderung : Wertung) : Wertung :=
  if Datum.lt zeitraumEnde heute then .nein
  else (Wertung.ofBool (Datum.le (letzter.plusMonate 6) heute)).oder wichtigeAenderung

/-! ## Kosten (§§ 15, 16) -/

/-- **§ 15 Abs 3 Satz 2:** Wie viel muss der Unternehmer dem Prüfer noch zahlen? Was der Vorschuss nicht deckt.
    * @key p15/abs3/satz1
    * @key p15/abs3/satz2 -/
def restzahlung (zugesprochen vorschuss : Nat) : Nat := zugesprochen - vorschuss

/-- **§ 15 Abs 3 Satz 3:** Gilt eine Vereinbarung über das Honorar des Prüfers? Mit dem Unternehmer oder den einbezogenen Personen nicht. Über andere sagt das Gesetz nichts.
    * @key p15/abs3/satz3 -/
def honorarvereinbarung (mitUnternehmerOderEinbezogenen : Bool) : Ausgang := if mitUnternehmerOderEinbezogenen then .ausgeschlossen else .nichtGeregelt

/-- **§ 15 Abs 2:** Muss der Prüfer das Gericht warnen, damit es einen weiteren Vorschuss aufträgt? Nur wenn seine Ansprüche den erlegten Vorschuss voraussichtlich erheblich übersteigen. Reicht der Vorschuss, sicher nicht.
    * @key p15/abs2/satz1
    * @key p15/abs2/satz2 -/
def mussWarnen (voraussichtlich vorschuss : Nat) (erheblich : Wertung) : Wertung := (Wertung.ofBool (decide (vorschuss < voraussichtlich))).und erheblich

/-- Was der Prüfer falsch gemacht hat. -/
inductive Fehler where
  /-- Das Gutachten kam zu spät. -/
  | zuSpaet
  /-- Das Gutachten war so mangelhaft, dass es ergänzt werden muss. -/
  | mangelhaft
  /-- Er hat nicht gewarnt, dass der Vorschuss nicht reicht. -/
  | nichtGewarnt
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4:** Kann das Gericht seine Entlohnung mindern?
    * @key p15/abs4 -/
def honorarMindern (f : Fehler) (verschulden : Wertung) : Ausgang :=
  match f, verschulden with
  | .keiner, _ => .nichtGeregelt
  | _, .ja => .besteht
  | .nichtGewarnt, _ | _, .offen => .offen
  | _, .nein => .nichtGeregelt

/-- **§ 15 Abs 1 Satz 2:** Wann muss der Prüfer, der die Durchführung überwacht, seine Ansprüche zum `n`-ten Mal anmelden? Nach jeweils drei Monaten. Für das Gutachten meldet er sie zugleich mit diesem an.
    * @key p15/abs1/satz2 -/
def anmeldungUeberwachung (beginn : Datum) (n : Nat) : Datum := beginn.plusMonate (3 * n)

/-- **§ 16 Satz 2:** Letzter Tag für die Anmeldung eines Gläubigerschutzverbands: vier Monate nach der Einleitung. -/
def verbandAnmeldungBis (einleitung : Datum) : Datum :=
  Datum.ofTag (letzterTag (fun a => Regel.zpo126.verschiebe (argKalender .offen) false ((Datum.ofTag a).plusMonate 4).toTag) einleitung.toTag)

/-- **§ 16:** Bekommt ein Gläubigerschutzverband seine Auslagen für die Vorbereitung des Plans vom Unternehmer ersetzt? Er muss bevorrechtet sein, der Unternehmer muss ihn dazu beigezogen haben, und die Auslagen müssen allen Gläubigern nützen.
    * @key p16/t1/satz1
    * @key p16/t1/satz2
    * @key p16/t1/satz3
    * @key p16/t1/satz4 -/
def verbandErsatz (bevorrechtet vomUnternehmerBeigezogen : Bool) (nuetztAllen : Wertung) (einleitung anmeldung : Datum) : Wertung :=
  (Wertung.ofBool (bevorrechtet && vomUnternehmerBeigezogen && Datum.le anmeldung (verbandAnmeldungBis einleitung))).und nuetztAllen

/-! ## Akteneinsicht (§ 17) -/

/-- Wer in den Akt sehen will. -/
inductive Einsichtswerber where
  /-- Der Unternehmer als Partei. -/
  | unternehmer
  /-- Ein bevorrechteter Gläubigerschutzverband ohne Vollmacht. -/
  | verband
  /-- Jemand anderer, etwa ein Gläubiger. -/
  | dritter
  deriving DecidableEq, Repr

/-- **§ 17:** Darf er den Akt einsehen? Die Verbände haben hier nicht das Vorrecht aus dem Insolvenzverfahren (`IO.InsolvenzVerfahrensregeln.Unterlage.verbandDarfEinsehen`). Sie brauchen wie jeder Dritte ein glaubhaftes rechtliches Interesse oder die Zustimmung des Unternehmers (§ 219 Abs 2 ZPO).
    * @key p17/t1 -/
def akteneinsicht (w : Einsichtswerber) (unternehmerStimmtZu : Bool) (rechtlichesInteresse : Wertung) : Wertung :=
  match w with
  | .unternehmer => .ja
  | .verband | .dritter => (Wertung.ofBool unternehmerStimmtZu).oder rechtlichesInteresse

/-! ## Beispiele und Sätze -/

/-- **§ 2:** Eine Bank ist ausgenommen, ein Handwerksbetrieb nicht. Leasingfirmen seit 1. August 2010, Vorsorgekassen sicher ab 1. Jänner 2028. -/
theorem urg_ausnahmen :
    ausgenommen .kreditinstitut ⟨1997, 10, 1⟩ = some .ja ∧ ausgenommen .kreditinstitut ⟨1997, 9, 30⟩ = none ∧ ausgenommen .pensionskasse ⟨2026, 12, 26⟩ = some .ja ∧ ausgenommen .versicherung ⟨2026, 12, 26⟩ = some .ja ∧
    ausgenommen .wertpapierunternehmen ⟨2026, 12, 26⟩ = some .ja ∧ ausgenommen .anderes ⟨2026, 12, 26⟩ = some .nein ∧ ausgenommen .finanzinstitut ⟨2010, 7, 31⟩ = some .nein ∧ ausgenommen .finanzinstitut ⟨2010, 8, 1⟩ = some .ja ∧
    ausgenommen .vorsorgekasse ⟨2027, 12, 31⟩ = some .offen ∧ ausgenommen .vorsorgekasse ⟨2028, 1, 1⟩ = some .ja := by
  decide

/-- **§ 3:** In Wien das Handelsgericht, sonst das Landesgericht. -/
theorem urg_gericht : gericht true = .handelsgerichtWien ∧ gericht false = .landesgericht := by
  decide

/-- **§§ 1, 4, 5:** Stellt der Unternehmer den Antrag und passt alles, muss das Gericht einleiten. Der Antrag eines Gläubigers scheitert immer. Ohne die Erklärungen muss der Unternehmer verbessern, außer der Antrag scheitert ohnehin. -/
theorem urg_einleitung :
    let a : Antrag := ⟨true, true, true, .ja, .nein⟩
    erledigung a = .einleiten ∧ (∀ s b g o, erledigung ⟨false, s, b, g, o⟩ = .abweisen) ∧ erledigung { a with erklaertSolvenz := false } = .verbessern ∧ erledigung { a with erklaertBedarf := false } = .verbessern ∧
    erledigung { a with bedarfGlaubhaft := .nein } = .abweisen ∧ erledigung { a with offenkundigInsolvent := .ja } = .abweisen ∧ erledigung { a with bedarfGlaubhaft := .offen } = .offen ∧
    erledigung { a with erklaertSolvenz := false, offenkundigInsolvent := .ja } = .abweisen ∧ bedarfNachKennzahlen krise = .ja ∧ bedarfNachKennzahlen gesund = .offen := by
  refine ⟨by decide, fun _ _ _ _ => rfl, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- **§ 5 Abs 2:** Der Auftrag wird am 1. September 2026 zugestellt. Der 60. Tag ist Samstag, der 31. Oktober. Der Plan kann also bis Montag, 2. November kommen. Bei Zustellung am 4. September geht es bis Dienstag, 3. November. -/
theorem urg_planfrist :
    let p := fun v t => planRechtzeitig false ⟨2026, 9, 1⟩ v t ⟨2026, 11, 3⟩
    fristEnde ⟨2026, 9, 1⟩ 60 = ⟨2026, 11, 2⟩ ∧ p none (some ⟨2026, 11, 2⟩) = true ∧ p none (some ⟨2026, 11, 3⟩) = false ∧ p none none = false ∧ p (some ⟨2026, 11, 20⟩) none = true ∧ p (some ⟨2026, 11, 20⟩) (some ⟨2026, 11, 21⟩) = false ∧
    planRechtzeitig false ⟨2026, 9, 4⟩ none (some ⟨2026, 11, 3⟩) ⟨2026, 11, 3⟩ = true ∧ planRechtzeitig false ⟨2026, 9, 4⟩ none (some ⟨2026, 11, 4⟩) ⟨2026, 11, 4⟩ = false ∧ planRechtzeitig true ⟨2026, 9, 1⟩ none none ⟨2027, 1, 1⟩ = true := by
  decide +kernel

/-- **§ 5 Abs 2 Satz 2:** Zustellung am 1. September 2026: Der 90. Tag ist der 30. November. Bis dahin darf das Gericht verlängern. Der 1. und 2. Dezember sind offen, danach geht es nicht. Eine Frist, die im März 2020 lief, begann am 1. Mai 2020 neu. -/
theorem urg_verlaengerung :
    let v := verlaengerbarBis ⟨2026, 9, 1⟩
    v ⟨2026, 11, 2⟩ = .nein ∧ v ⟨2026, 11, 3⟩ = .ja ∧ v ⟨2026, 11, 30⟩ = .ja ∧ v ⟨2026, 12, 1⟩ = .offen ∧ v ⟨2026, 12, 2⟩ = .offen ∧ v ⟨2026, 12, 3⟩ = .nein ∧ verlaengerbarBis ⟨2026, 9, 4⟩ ⟨2026, 11, 3⟩ = .nein ∧ verlaengerbarBis ⟨2026, 9, 4⟩ ⟨2026, 11, 4⟩ = .ja ∧ fristEnde ⟨2020, 2, 3⟩ 60 = ⟨2020, 6, 30⟩ := by
  decide +kernel

/-- **§ 6:** Über einen Kredit muss der Plan nur reden, wenn einer nötig ist. Zwei Jahre sind in Ordnung, 25 Monate sind offen. -/
theorem urg_plan_inhalt :
    fehltImPlan true [] = [.ursachen, .massnahmen, .erfolgsaussichten, .kredit, .arbeitnehmer, .zeitraum] ∧ fehltImPlan false [.ursachen, .massnahmen, .erfolgsaussichten, .arbeitnehmer, .zeitraum] = [] ∧
    fehltImPlan true [.ursachen, .massnahmen, .erfolgsaussichten, .arbeitnehmer, .zeitraum] = [.kredit] ∧ fehltImPlan false [.ursachen, .massnahmen, .kredit] = [.erfolgsaussichten, .arbeitnehmer, .zeitraum] ∧
    dauerInOrdnung 24 = .ja ∧ dauerInOrdnung 25 = .offen := by
  decide

/-- **§ 7:** Eine Lieferantin verzichtet auf ein Drittel ihrer Forderung. Stellt das Gericht ein, gilt der Verzicht im Zweifel nicht. -/
theorem urg_zustimmung :
    zustimmungGilt .offen false = false ∧ zustimmungGilt .offen true = true ∧ zustimmungGilt .nein false = false ∧ zustimmungGilt .nein true = true ∧ zustimmungGilt .ja false = true ∧
    richtigVorgelegt true true true [true, true] = true ∧ richtigVorgelegt true true true [true, false] = false ∧ richtigVorgelegt true true true [] = true ∧
    richtigVorgelegt false true true [] = false ∧ richtigVorgelegt true false true [] = false ∧ richtigVorgelegt true true false [] = false := by
  decide

/-- **§ 8:** Fachkenntnisse oder Erfahrung genügen. Der Bruder des Unternehmers, ein Konkurrent oder ein Abhängiger scheidet aus. -/
theorem urg_pruefer :
    let p : Pruefer := ⟨.ja, .ja, .nein, .keine, .ja, .ja, .nein⟩
    bestellbar p = some .ja ∧ bestellbar { p with fachkenntnisse := .nein, erfahren := .ja } = some .ja ∧ bestellbar { p with fachkenntnisse := .nein } = some .nein ∧ bestellbar { p with verlaesslich := .nein } = some .nein ∧
    bestellbar { p with naehe := .verwandt .seitenlinie 2 } = some .nein ∧ bestellbar { p with naehe := .verwandt .seitenlinie 1 } = none ∧ bestellbar { p with unabhaengigVomUnternehmer := .nein } = some .nein ∧
    bestellbar { p with unabhaengigVonGlaeubigern := .nein } = some .nein ∧ bestellbar { p with konkurrent := .ja } = some .nein ∧ bestellbar { p with konkurrent := .offen } = some .offen ∧
    vertretungGeklaert true false = false ∧ vertretungGeklaert true true = true ∧ vertretungGeklaert false false = true := by
  decide

/-- **§ 9:** Ohne wichtigen Grund bleibt der Prüfer. Wer in den Plan einbezogen ist, kann seine Enthebung nicht beantragen. -/
theorem urg_pruefer_enthebung :
    enthebung .unternehmer .ja = .besteht ∧ enthebung .pruefer .ja = .besteht ∧ enthebung .gericht .ja = .besteht ∧ enthebung .einbezogener .ja = .ausgeschlossen ∧ enthebung .unternehmer .nein = .ausgeschlossen ∧ enthebung .gericht .offen = .offen := by
  decide

/-- **§ 10:** Bestellt am 1. September 2026: Bericht bis 1. Oktober. Plan erhalten am 25. September: Der 30. Tag ist Sonntag, der 25. Oktober, und Montag ist Nationalfeiertag. Das Gutachten ist bis 27. Oktober fällig. -/
theorem urg_pruefer_fristen : berichtBis ⟨2026, 9, 1⟩ = ⟨2026, 10, 1⟩ ∧ berichtBis ⟨2026, 9, 25⟩ = ⟨2026, 10, 27⟩ := by
  decide +kernel

/-- **§§ 12, 13:** Gutes Gutachten: aufheben. Ist die Firma insolvent, muss das Gericht trotzdem einstellen. -/
theorem urg_ende :
    let s : Stand := ⟨.nein, true, true, .nein, .gut⟩
    beschluss s = .aufheben ∧ beschluss { s with insolvent := .ja } = .einstellen ∧ beschluss { s with insolvent := .offen } = .offen ∧ beschluss { s with planRechtzeitig := false } = .einstellen ∧ beschluss { s with vorschussRechtzeitig := false } = .einstellen ∧
    beschluss { s with mitwirkungVerletzt := .ja } = .einstellen ∧ beschluss { s with gutachten := .nichtGut } = .einstellen ∧ beschluss { s with gutachten := .fehlt } = .laeuftWeiter := by
  decide

/-- **§§ 5, 10, 12 bis 14:** Die Öffentlichkeit erfährt nie etwas. Die Gläubigerschutzverbände erfahren es nur, wenn die Firma insolvent ist und das Gericht deshalb einstellt oder der Prüfer die Durchführung überwacht. -/
theorem urg_verstaendigung (n : Nachricht) :
    (werErfaehrt n).contains .oeffentlichkeit = false ∧ ((werErfaehrt n).contains .verbaende = true ↔ n = .einstellungInsolvenz ∨ n = .insolvenzBeiUeberwachung) ∧ (werErfaehrt n).contains .unternehmer = true ∧
    ((werErfaehrt n).contains .einbezogene = false ↔ n = .einleitung) ∧ ((werErfaehrt n).contains .ueberbrueckungspartner = true ↔ n = .insolvenzImVerfahren ∨ n = .insolvenzBeiUeberwachung) ∧
    ((werErfaehrt n).contains .gericht = true ↔ n = .insolvenzImVerfahren ∨ n = .gutachten) ∧ ((werErfaehrt n).contains .pruefer = true ↔ n = .einleitung) ∧ (anhoerenUndBelehren n = true ↔ n = .einstellungInsolvenz) := by
  cases n <;> decide

/-- **§ 14:** Letzter Bericht am 15. Jänner 2026, der Zeitraum endet am 31. Dezember 2026: Der nächste ist am 15. Juli fällig, bei wichtigen Änderungen früher. -/
theorem urg_berichte :
    let f := berichtFaellig ⟨2026, 1, 15⟩ ⟨2026, 12, 31⟩
    f ⟨2026, 7, 14⟩ .nein = .nein ∧ f ⟨2026, 7, 15⟩ .nein = .ja ∧ f ⟨2026, 3, 1⟩ .ja = .ja ∧ f ⟨2026, 3, 1⟩ .offen = .offen ∧ f ⟨2026, 12, 31⟩ .nein = .ja ∧ f ⟨2027, 1, 1⟩ .ja = .nein ∧ berichtet false = .unternehmer ∧ berichtet true = .pruefer := by
  decide

/-- **§ 15:** Das Gericht spricht 12.000 Euro zu, 8.000 waren vorgestreckt: 4.000 sind noch zu zahlen. Ein vereinbartes Honorar gilt nicht. -/
theorem urg_pruefer_kosten :
    restzahlung 12000 8000 = 4000 ∧ restzahlung 8000 12000 = 0 ∧ honorarvereinbarung true = .ausgeschlossen ∧ honorarvereinbarung false = .nichtGeregelt ∧
    mussWarnen 12000 8000 .ja = .ja ∧ mussWarnen 8000 8000 .ja = .nein ∧ mussWarnen 8100 8000 .nein = .nein ∧ mussWarnen 8100 8000 .offen = .offen ∧
    anmeldungUeberwachung ⟨2026, 1, 15⟩ 1 = ⟨2026, 4, 15⟩ ∧ anmeldungUeberwachung ⟨2026, 1, 15⟩ 2 = ⟨2026, 7, 15⟩ := by
  decide

/-- **§ 15 Abs 4:** Das Gutachten kam durch Schuld des Prüfers zu spät: Das Gericht kann kürzen. Hatte er keine Schuld, nicht. -/
theorem urg_honorar_kuerzen :
    honorarMindern .zuSpaet .ja = .besteht ∧ honorarMindern .zuSpaet .nein = .nichtGeregelt ∧ honorarMindern .mangelhaft .ja = .besteht ∧ honorarMindern .mangelhaft .nein = .nichtGeregelt ∧ honorarMindern .mangelhaft .offen = .offen ∧
    honorarMindern .nichtGewarnt .ja = .besteht ∧ honorarMindern .nichtGewarnt .nein = .offen ∧ honorarMindern .keiner .ja = .nichtGeregelt := by
  decide

/-- **§ 16:** Einleitung am 17. August 2026: Anmelden kann der Verband bis 17. Dezember. Hat ihn der Unternehmer nicht beigezogen, bekommt er nichts. Endet die Frist an einem Samstag, geht es bis Montag. -/
theorem urg_verband :
    let v := fun b u n => verbandErsatz b u n ⟨2026, 8, 17⟩
    v true true .ja ⟨2026, 12, 17⟩ = .ja ∧ v true true .ja ⟨2026, 12, 18⟩ = .nein ∧ v true false .ja ⟨2026, 9, 1⟩ = .nein ∧ v false true .ja ⟨2026, 9, 1⟩ = .nein ∧ v true true .nein ⟨2026, 9, 1⟩ = .nein ∧ v true true .offen ⟨2026, 9, 1⟩ = .offen ∧
    verbandAnmeldungBis ⟨2026, 8, 19⟩ = ⟨2026, 12, 21⟩ := by
  decide +kernel

/-- **§ 17:** Im Insolvenzverfahren darf der Verband den Akt einsehen, hier nicht ohne Weiteres. -/
theorem urg_akteneinsicht :
    IO.InsolvenzVerfahrensregeln.Unterlage.insolvenzakt.verbandDarfEinsehen = .besteht ∧ akteneinsicht .verband false .nein = .nein ∧ akteneinsicht .verband false .ja = .ja ∧ akteneinsicht .verband true .nein = .ja ∧
    akteneinsicht .dritter false .offen = .offen ∧ akteneinsicht .dritter true .nein = .ja ∧ akteneinsicht .unternehmer false .nein = .ja := by
  decide

end AustrianLawLean.URG.Verfahren
