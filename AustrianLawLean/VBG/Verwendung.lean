import AustrianLawLean.BDG.Zuteilung
import AustrianLawLean.VBG.Beendigung

/-!
# Vertragsbedienstete des Bundes: Versetzung, Dienstzuteilung, Entsendung, Verwendungsbeschränkungen, Bezüge (§§ 6 bis 6c, 8a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 6 (`NOR12116807`), § 6a (`NOR12116808`), § 6b (`NOR40115536`), § 6c (`NOR40133896`), § 8a (`NOR40206084`). Personenkreis:
Vertragsbedienstete des Bundes; § 6b gilt nach Abs 2 für alle Bundesbediensteten, die nicht Beamte sind. Dienstzuteilung und
Entsendung rechnen mit den Funktionen des BDG-Moduls (`BDG.Zuteilung`).

Zitate:
* **§ 6 Abs 1 VBG:** „Eine Versetzung an einen anderen Dienstort ist ohne Zustimmung des Vertragsbediensteten zulässig, wenn“ „an dieser Versetzung ein dienstliches Interesse besteht und“ „diese Versetzung innerhalb des Versetzungsbereiches der für ihn zuständigen Personalstelle erfolgt.“
* **§ 6 Abs 3 VBG:** „In Dienstbereichen, in denen es nach der Natur des Dienstes notwendig ist, die Vertragsbediensteten nach einiger Zeit zu einer anderen Dienststelle zu versetzen, ist eine Versetzung ohne die Einschränkungen der Abs. 1 und 2 zulässig.“
* **§ 6a Abs 2 VBG:** „Eine Dienstzuteilung ist nur aus dienstlichen Gründen zulässig. Sie darf ohne schriftliche Zustimmung des Vertragsbediensteten höchstens für die Dauer von insgesamt 90 Tagen in einem Kalenderjahr ausgesprochen werden.“
* **§ 6b Abs 1 VBG:** „§ 39a und § 39b BDG 1979 ist auf Vertragsbedienstete anzuwenden.“
* **§ 6c Abs 2 VBG (Auszug):** „Vertragsbedienstete, die miteinander verheiratet sind, die in eingetragener Partnerschaft leben, die zueinander in einem Wahlkindschaftsverhältnis stehen oder die miteinander in auf- oder absteigender Linie oder bis einschließlich zum dritten Grad der Seitenlinie verwandt oder verschwägert sind, dürfen nicht in folgenden Naheverhältnissen verwendet werden:“
* **§ 8a Abs 2 VBG (Auszug):** „gebührt dem Vertragsbediensteten für jedes Kalendervierteljahr eine Sonderzahlung in der Höhe von 50 vH des Monatsentgeltes das ihm für den Monat der Auszahlung zusteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: `ris.py judikatur "VBG §6"` (5 Treffer, gelesen), `"VBG §6a"`, `"VBG §6b"`, `"VBG §6c"` (je 0 Treffer in den Rechtssätzen), `"VBG §8a"` (5 Treffer, gelesen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0119726 (8 ObA 93/04s, 8 ObA 22/26g), zu § 6:** »Der Versetzungsbegriff dieser Bestimmung ist ausschließlich örtlich orientiert.« Nach demselben Rechtssatz ist die mit einer Änderung der Tätigkeit verbundene Versetzung im VBG nicht geregelt. Die Prüfung gilt also nur der Versetzung an einen anderen Dienstort.
* **OGH RS0081473 (9 ObA 1/88), zu § 6:** »Als Ausdruck der Fürsorgepflicht des Dienstgebers ist dem Vertragsbediensteten auch bei Versetzungen, die eine Übersiedlung nicht erfordern, wegen damit verbundener Veränderungen der Lebensumstände eine angemessene Frist zur Durchführung wichtiger familiärer Dispositionen zu gewähren.« Die Frist ist nicht modelliert.
* **OGH RS0081476 (4 Ob 51/61 u. a.):** »Die Vereinbarung eines bestimmten Dienstortes (hier: Prag) schließt nicht aus, daß der Vertragsbedienstete einer Anordnung des Dienstgebers auf Wechsel des Dienstortes Folge leisten muß.«
* **OGH RS0107825 (8 ObA 142/97h), RS0081472 (8 ObA 268/95):** einzelne Versetzungsfälle; keine Regel über den Wortlaut hinaus.
* **OGH RS0081487 (9 ObA 305/89 u. a.), zu § 8a:** »Es wird vielmehr der Hauptbezug (seit der Einführung des § 8a VBG unter Zuzählung bestimmter dazugehörender Zulagen) den übrigen Entlohnungen und Nebengebühren an die Seite gestellt«
* **OGH RS0081491 (9 ObA 305/89 u. a.):** »Die Nebengebühren nach § 22 Abs 1 Satz 1 VBG 1948 gehören nicht zu den in § 8 a Abs 1 VBG 1948 taxativ aufgezählten Zulagen.«
* **OGH RS0081489 (9 ObA 305/89):** Bereitschaftsdienste gehen in die Bemessung der Sonderzahlung nicht ein; RS0116814 (Vertragslehrer, Abfertigung) und RS0037906 (Zulagen an zugeteilte Lehrer) betreffen andere Fragen.

## Spannungen

### § 6a Abs 3: „Verkürzung des Zeitraumes“
**Art:** Wortlaut.
**Wortlaut:** Neben der längeren Dienstzuteilung nennt der Satz die „Verkürzung des Zeitraumes, in dem nach Abs. 2 eine neuerliche Dienstzuteilung zulässig ist“; Abs 2 nennt als Zeitraum nur das Kalenderjahr.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §6a“, 0 Treffer in den Rechtssätzen). **Modell:** rechnet die Verkürzung nicht.

### § 6 Abs 4: dienstliches Interesse
**Art:** Wortlaut.
**Wortlaut:** Abs 4 lässt die Versetzung „auch an einen außerhalb des Versetzungsbereiches“ gelegenen Dienstort zu und wiederholt die Z 1 des Abs 1 (dienstliches Interesse) nicht.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §6“, 5 Treffer). **Modell:** ohne dienstliches Interesse offen.

## Befunde

* Die Teuerungszulagen zählen bei Ansprüchen nach dem Monatsentgelt nicht mit (`vbg_teuerungszulage_nicht_im_monatsentgelt`).

## Annahmen

* § 39b Abs 3 BDG spricht von Dienstzuteilungen nach § 39 Abs 2 BDG; angewendet auf Vertragsbedienstete (§ 6b Abs 1) liest das Modell an dieser Stelle die Dienstzuteilung nach § 6a Abs 2, sodass Entsendungstage auf die 90 Tage zählen.
* Beim Sonderzahlungsteil („entsprechende Teil“) wird das Verhältnis der Zeit mit vollem Monatsentgelt zum Kalendervierteljahr als Bruch übergeben; eine Rundung wird nicht vorgenommen.

## Nicht modelliert

* Die Berücksichtigung der persönlichen, familiären und sozialen Verhältnisse und die Übersiedlungsfrist (§ 6 Abs 1 Schlussteil, § 6a Abs 4): Abwägung ohne Zahl und ohne bestimmte Nichtigkeitsfolge.
* Die Anrechnung der Dienstzuteilungstage nach § 39b BDG ist in `BDG.Zuteilung` beschrieben.

## Mutation

Überlebt ist ein Musterwert ohne Einfluss. Die durchgereichten Funktionen zu Dienstzuteilung und Entsendung und damit der Satz zu den 90 Tagen haben hier keinen eigenen Mutanten; sie prüft die Mutation des Moduls `BDG.Zuteilung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 6c, 8a VBG (Versetzung, Dienstzuteilung, Entsendung, Verwendungsbeschränkungen, Bezüge), OGH RS0119726, RS0081491 | `vbg_versetzung_ohne_interesse_unzulaessig`, `vbg_neunzig_tage_ohne_zustimmung`, `vbg_teuerungszulage_nicht_im_monatsentgelt`

namespace AustrianLawLean.VBG.Verwendung

open AustrianLawLean

/-! ## Versetzung (§ 6)

@nicht-modelliert p6/abs1/s1: Berücksichtigung der Verhältnisse und angemessene Übersiedlungsfrist; Abwägung ohne Zahl und ohne bestimmte Nichtigkeitsfolge
-/

/-- Angaben zur Versetzung an einen anderen Dienstort ohne Zustimmung. -/
structure Versetzung where
  /-- Abs 1 Z 1: dienstliches Interesse. -/
  dienstlichesInteresse : Bool
  /-- Abs 1 Z 2: innerhalb des Versetzungsbereichs der zuständigen Personalstelle. -/
  innerhalbVersetzungsbereich : Bool
  /-- Abs 3: Dienstbereich mit nach der Natur notwendigem Wechsel der Dienststelle. -/
  wechselnderDienstbereich : Bool
  /-- Abs 4: am Ende der Kündigungsfrist das 50. Lebensjahr vollendet. -/
  alter50 : Bool
  /-- Abs 4: zehn Jahre in diesem Dienstverhältnis. -/
  zehnJahre : Bool
  /-- § 32 Abs 5: geschützte Funktion. -/
  geschuetzteFunktion : Bool
  /-- Abs 4: Änderung der Verwaltungsorganisation einschließlich Auflassung des Arbeitsplatzes. -/
  organisationsaenderung : Bool
  /-- Abs 4: Weiterbeschäftigung im Versetzungsbereich in einer der Entlohnungsgruppe entsprechenden Verwendung unmöglich. -/
  weiterbeschaeftigungUnmoeglich : Bool

/-- Ist die Versetzung ohne Zustimmung nach § 6 zulässig? -/
inductive Versetzungsergebnis where
  /-- Ohne Zustimmung zulässig. -/
  | zulaessig
  /-- Nicht ohne Zustimmung zulässig. -/
  | unzulaessig
  /-- Der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1, 3 und 4: Wann darf an einen anderen Dienstort ohne Zustimmung versetzt werden? Bei dienstlichem Interesse innerhalb
    des Versetzungsbereichs; in wechselnden Dienstbereichen ohne diese Einschränkungen; wer nicht mehr wegen Bedarfsmangels
    gekündigt werden darf (`VBG.Beendigung.bedarfskuendigungMoeglich`), auch außerhalb, wenn eine Organisationsänderung eine
    Weiterbeschäftigung im Bereich unmöglich macht. Ob auch dann ein dienstliches Interesse vorliegen muss („auch“ außerhalb des
    Bereichs), sagt Abs 4 nicht: ohne dieses Interesse offen.
    @key p6/abs1/satz1 @key p6/abs1/z1 @key p6/abs1/z2 @key p6/abs3 @key p6/abs4 -/
def versetzungOhneZustimmung (v : Versetzung) : Versetzungsergebnis :=
  let nichtKuendbar := !VBG.Beendigung.bedarfskuendigungMoeglich false v.alter50 v.zehnJahre v.geschuetzteFunktion
  if v.wechselnderDienstbereich then .zulaessig
  else if v.dienstlichesInteresse && v.innerhalbVersetzungsbereich then .zulaessig
  else if nichtKuendbar && v.organisationsaenderung && v.weiterbeschaeftigungUnmoeglich then
    (if v.dienstlichesInteresse then .zulaessig else .offen)
  else .unzulaessig

/-- Muster: dienstliches Interesse, innerhalb des Bereichs. -/
def versetzungMuster : Versetzung :=
  { dienstlichesInteresse := true, innerhalbVersetzungsbereich := true, wechselnderDienstbereich := false, alter50 := false,
    zehnJahre := false, geschuetzteFunktion := false, organisationsaenderung := false, weiterbeschaeftigungUnmoeglich := false }

/-- Befund: Ohne dienstliches Interesse oder außerhalb des Versetzungsbereichs braucht es sonst die Zustimmung. -/
theorem vbg_versetzung_ohne_interesse_unzulaessig :
    versetzungOhneZustimmung { versetzungMuster with dienstlichesInteresse := false } = .unzulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false } = .unzulaessig ∧
    versetzungOhneZustimmung versetzungMuster = .zulaessig := by decide

example :
    versetzungOhneZustimmung { versetzungMuster with dienstlichesInteresse := false, wechselnderDienstbereich := true } = .zulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, alter50 := true, zehnJahre := true, organisationsaenderung := true, weiterbeschaeftigungUnmoeglich := true } = .zulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, geschuetzteFunktion := true, organisationsaenderung := true, weiterbeschaeftigungUnmoeglich := true } = .zulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, dienstlichesInteresse := false, geschuetzteFunktion := true, organisationsaenderung := true, weiterbeschaeftigungUnmoeglich := true } = .offen ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, alter50 := true, organisationsaenderung := true, weiterbeschaeftigungUnmoeglich := true } = .unzulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, alter50 := true, zehnJahre := true, organisationsaenderung := true } = .unzulaessig ∧
    versetzungOhneZustimmung { versetzungMuster with innerhalbVersetzungsbereich := false, alter50 := true, zehnJahre := true, weiterbeschaeftigungUnmoeglich := true } = .unzulaessig := by
  decide

/-- Die Personalstelle, um deren Versetzungsbereich es geht. -/
inductive Bereichstraeger where
  /-- Die beim obersten Organ eingerichtete Personalstelle. -/
  | obersteStelle
  /-- Eine nachgeordnete Personalstelle. -/
  | nachgeordneteStelle
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Gehört das Ziel zum Versetzungsbereich? Oberste Stelle: sie selbst und ihre nachgeordneten Dienststellen, soweit diese
    nicht selbst Personalstelle oder einer solchen nachgeordnet sind. Nachgeordnete Stelle: sie selbst und alle ihr nachgeordneten.
    @key p6/abs2/satz1 @key p6/abs2/satz2 -/
def imVersetzungsbereich (t : Bereichstraeger) (zielIstDieStelleSelbst zielNachgeordnet zielGehoertZuEigenerPersonalstelle : Bool) : Bool :=
  match t with
  | .obersteStelle => zielIstDieStelleSelbst || (zielNachgeordnet && !zielGehoertZuEigenerPersonalstelle)
  | .nachgeordneteStelle => zielIstDieStelleSelbst || zielNachgeordnet

example : imVersetzungsbereich .obersteStelle true false false = true ∧ imVersetzungsbereich .obersteStelle false true false = true ∧
    imVersetzungsbereich .obersteStelle false true true = false ∧ imVersetzungsbereich .obersteStelle false false false = false ∧
    imVersetzungsbereich .nachgeordneteStelle false true true = true ∧ imVersetzungsbereich .nachgeordneteStelle true false false = true ∧
    imVersetzungsbereich .nachgeordneteStelle false false false = false := by decide

/-! ## Dienstzuteilung und Entsendung (§§ 6a, 6b)

@nicht-modelliert p6a/abs4: Bedachtnahme auf Verwendung, Dienstalter und Verhältnisse; Abwägung ohne Zahl
-/

/-- § 6a Abs 1: Dienstzuteilung wie in § 39 Abs 1 BDG. @key p6a/abs1 -/
def istDienstzuteilung (voruebergehend andereDienststelle mitArbeitsplatzBetraut : Bool) : Bool :=
  BDG.Zuteilung.istDienstzuteilung voruebergehend andereDienststelle mitArbeitsplatzBetraut

/-- § 6a Abs 2, 3, 5 und 6: Dienstzuteilung wie nach § 39 Abs 2, 3 und 5 BDG; die wechselnden Dienstbereiche (Abs 6) entsprechen dem
    § 41 BDG, und über § 6b zählen die Entsendungstage nach § 39b BDG mit. Abs 5 (Dienststellenteil außerhalb des Dienstortes) ist
    dieselbe Prüfung.
    @key p6a/abs2/satz1 @key p6a/abs2/satz2 @key p6a/abs3/satz1 @key p6a/abs3/z1 @key p6a/abs3/z2 @key p6a/abs5 @key p6a/abs6 -/
def dienstzuteilungZulaessig (z : BDG.Zuteilung.Zuteilung) : BDG.Zuteilung.Zulaessigkeit := BDG.Zuteilung.pruefeZuteilung z

/-- Befund: Ohne schriftliche Zustimmung und ohne Ausnahme höchstens 90 Tage im Kalenderjahr; mit Zustimmung auch mehr. -/
theorem vbg_neunzig_tage_ohne_zustimmung :
    dienstzuteilungZulaessig { BDG.Zuteilung.zuteilungMuster with bisherigeZuteilungstage := 60 } = .zulaessig ∧
    dienstzuteilungZulaessig { BDG.Zuteilung.zuteilungMuster with bisherigeZuteilungstage := 61 } = .unzulaessig ∧
    dienstzuteilungZulaessig { BDG.Zuteilung.zuteilungMuster with bisherigeZuteilungstage := 61, schriftlicheZustimmung := true } = .zulaessig := by
  decide

example : istDienstzuteilung true true true = true ∧ istDienstzuteilung false true true = false ∧
    istDienstzuteilung true false true = false ∧ istDienstzuteilung true true false = false := by decide

/-- § 6b mit § 39a BDG: Zulässigkeit der Entsendung mit Zustimmung durch die Zentralstelle. @key p6b/abs1 @key p6b/abs2 -/
def entsendungZulaessig (e : BDG.Zuteilung.Entsendung) : BDG.Zuteilung.Zulaessigkeit := BDG.Zuteilung.pruefeEntsendung e

/-- § 6b mit § 39b Abs 1 BDG: Entsendung durch das Verteidigungsministerium. @key p6b/abs1 -/
def entsendungHeerZulaessig (medizinischeFaehigkeiten kooperationsvertrag bundesheerbezug : Bool) : BDG.Zuteilung.Zulaessigkeit :=
  BDG.Zuteilung.entsendungHeer medizinischeFaehigkeiten kooperationsvertrag bundesheerbezug

example : entsendungZulaessig BDG.Zuteilung.entsendungMuster = .zulaessig ∧
    entsendungZulaessig { BDG.Zuteilung.entsendungMuster with zustimmung := false } = .unzulaessig ∧
    entsendungHeerZulaessig true true true = .zulaessig ∧ entsendungHeerZulaessig true false true = .unzulaessig := by decide

/-! ## Verwendungsbeschränkungen (§ 6c)

@nicht-modelliert p6c/abs4/satz1: Veröffentlichung an der Amtstafel, sobald eine Ausnahme genehmigt ist
@nicht-modelliert p6c/abs4/satz2: Einleitung der Angaben der Veröffentlichung
@nicht-modelliert p6c/abs4/z1: Angabe der Veröffentlichung (Namen und Funktionen)
@nicht-modelliert p6c/abs4/z2: Angabe der Veröffentlichung (Verhältnis)
@nicht-modelliert p6c/abs4/z3: Angabe der Veröffentlichung (besondere Gründe)
@nicht-modelliert p6c/abs4/s1: Schlusswort der Aufzählung
-/

/-- § 6c Abs 1: Sind Verwendungen nur Österreicherinnen und Österreichern zuzuweisen? Wenn sie ein Verhältnis besonderer
    Verbundenheit voraussetzen; insbesondere solche, die sowohl hoheitliche Aufgaben als auch allgemeine Belange des Staates
    beinhalten. Liegt beides nicht vor, bleibt die Frage offen („insbesondere“).
    @key p6c/abs1/satz1 @key p6c/abs1/satz2 @key p6c/abs1/z1 @key p6c/abs1/z2 @key p6c/abs1/s1 -/
def nurOesterreicher (besondereVerbundenheit teilnahmeAnHoheitlichenAufgaben wahrnehmungAllgemeinerBelange : Bool) : Option Bool :=
  if besondereVerbundenheit || (teilnahmeAnHoheitlichenAufgaben && wahrnehmungAllgemeinerBelange) then some true else none

example : nurOesterreicher true false false = some true ∧ nurOesterreicher false true true = some true ∧
    nurOesterreicher false true false = none ∧ nurOesterreicher false false true = none := by decide

/-- § 6c Abs 2 und 3: Verwendung in Naheverhältnissen, auch im Verhältnis zu Beamtinnen, Lehrlingen und Verwaltungspraktikanten; die
    Verwandtschaftsgrade und Naheverhältnisse sind dieselben wie in § 42 Abs 2 BDG (`BDG.Zuteilung`). Die Ausnahme genehmigt die
    Zentralstelle.
    @key p6c/abs2/satz1 @key p6c/abs2/z1 @key p6c/abs2/z2 @key p6c/abs2/s1 @key p6c/abs3 -/
def angehoerigenverwendung (v : BDG.Zuteilung.Verhaeltnis) (n : BDG.Zuteilung.Naehe) (ausnahmeGenehmigt : Bool) :
    BDG.Zuteilung.Zulaessigkeit :=
  BDG.Zuteilung.angehoerigenverwendung v n ausnahmeGenehmigt

example : angehoerigenverwendung .verheiratet .weisungKontrolle false = .unzulaessig ∧
    angehoerigenverwendung .eingetragenePartner .verrechnungGebarung false = .unzulaessig ∧
    angehoerigenverwendung (.seitenlinie 3) .weisungKontrolle false = .unzulaessig ∧
    angehoerigenverwendung (.seitenlinie 4) .weisungKontrolle false = .zulaessig ∧
    angehoerigenverwendung .verheiratet .anderes false = .zulaessig ∧
    angehoerigenverwendung .verheiratet .weisungKontrolle true = .zulaessig := by decide

/-! ## Bezüge (§ 8a) -/

/-- Bestandteile der Entlohnung. -/
inductive Bestandteil where
  /-- Dienstzulage. -/
  | dienstzulage
  /-- Funktionszulage. -/
  | funktionszulage
  /-- Exekutivdienstzulage. -/
  | exekutivdienstzulage
  /-- Verwaltungsdienstzulage. -/
  | verwaltungsdienstzulage
  /-- Erzieherzulage. -/
  | erzieherzulage
  /-- Ergänzungszulage. -/
  | ergaenzungszulage
  /-- Pflegedienstzulage. -/
  | pflegedienstzulage
  /-- Pflegedienst-Chargenzulage. -/
  | pflegedienstChargenzulage
  /-- Heeresdienstzulage. -/
  | heeresdienstzulage
  /-- Teuerungszulage. -/
  | teuerungszulage
  /-- Nebengebühr. -/
  | nebengebuehr
  deriving DecidableEq, Repr

/-- § 8a Abs 1 Satz 1: Gebührt der Bestandteil neben dem Monatsentgelt als Zulage? Die Aufzählung nennt alle außer den Nebengebühren
    (RS0081491); sie bestimmt nicht, wann die einzelne Zulage gebührt. @key p8a/abs1/satz1 -/
def zulageNachAbs1 : Bestandteil → Bool
  | .nebengebuehr => false
  | _ => true

/-- § 8a Abs 1 Satz 2: Ist der Bestandteil bei Ansprüchen nach dem Monatsentgelt diesem zuzuzählen? Nicht die Teuerungszulagen.
    @key p8a/abs1/satz2 -/
def zaehltZumMonatsentgelt : Bestandteil → Bool
  | .teuerungszulage | .nebengebuehr => false
  | _ => true

/-- Befund: Die Teuerungszulagen gebühren neben dem Monatsentgelt, zählen ihm aber für Ansprüche danach nicht zu. -/
theorem vbg_teuerungszulage_nicht_im_monatsentgelt :
    zulageNachAbs1 .teuerungszulage = true ∧ zaehltZumMonatsentgelt .teuerungszulage = false ∧
    zulageNachAbs1 .funktionszulage = true ∧ zaehltZumMonatsentgelt .funktionszulage = true := by decide

example : zaehltZumMonatsentgelt .dienstzulage = true ∧ zaehltZumMonatsentgelt .exekutivdienstzulage = true ∧
    zaehltZumMonatsentgelt .verwaltungsdienstzulage = true ∧ zaehltZumMonatsentgelt .erzieherzulage = true ∧
    zaehltZumMonatsentgelt .ergaenzungszulage = true ∧ zaehltZumMonatsentgelt .pflegedienstzulage = true ∧
    zaehltZumMonatsentgelt .pflegedienstChargenzulage = true ∧ zaehltZumMonatsentgelt .heeresdienstzulage = true ∧
    zaehltZumMonatsentgelt .nebengebuehr = false ∧ zulageNachAbs1 .nebengebuehr = false := by decide

/-- § 8a Abs 2: Die Sonderzahlung eines Kalendervierteljahres als Bruch in Cent: Zähler und Nenner. Halbes Monatsentgelt des
    Auszahlungsmonats, beim Ausscheiden das des Monats des Ausscheidens; war das volle Entgelt nicht ununterbrochen gegeben, nur der
    entsprechende Teil (`teil` von `ganz`).
    @key p8a/abs2/satz1 @key p8a/abs2/satz2 @key p8a/abs2/satz3 -/
def sonderzahlung (entgeltAuszahlungsmonat entgeltAusscheidensmonat : Nat) (ausgeschieden vollUndUnunterbrochen : Bool) (teil ganz : Nat) :
    Nat × Nat :=
  let entgelt := if ausgeschieden then entgeltAusscheidensmonat else entgeltAuszahlungsmonat
  if vollUndUnunterbrochen then (entgelt, 2) else (entgelt * teil, 2 * ganz)

/-- Beispiele: volles Entgelt 3 000 Euro ergibt 1 500 Euro; beim Ausscheiden zählt der Monat des Ausscheidens (2 800 Euro);
    mit vollem Entgelt nur in zwei von drei Monaten zwei Drittel. -/
example : sonderzahlung 300000 280000 false true 1 1 = (300000, 2) ∧ sonderzahlung 300000 280000 true true 1 1 = (280000, 2) ∧
    sonderzahlung 300000 280000 false false 2 3 = (600000, 6) ∧ sonderzahlung 300000 280000 true false 1 3 = (280000, 6) := by
  decide

end AustrianLawLean.VBG.Verwendung
