import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Bauten-Grundsteuerbefreiungsgesetz 1998 (§§ 1 bis 5)

Gesetzesnummer `10001073`. Keine Rechtsauskunft. Siehe README.

Fassung: § 0 (`LSB11001105`), § 1 (`LSB12013014`), § 2 (`LSB12013015`), § 3 (`LSB12013016`), § 4 (`LSB12013017`), § 5 (`LSB12013018`),
§ 6 (`LSB12013019`), § 7 (`LSB12013020`); geltende Fassungen am 31. Dezember 2026 (RIS). Das Gesetz gilt seit 1. Juli 1998 (§ 7 Abs 1).
Keine früheren Fassungen dieses Gesetzes im Bestand.

Für Bauführungen vor dem 1. Juli 1998 gelesen (RIS, Abfrage am 31. Dezember 2026), außer Kraft seit 30. Juni 1998: Bautenbegünstigungsgesetz
1953 (§ 1 `LSB12000566`: zwölf Jahre, sonstige gewerbliche zehn; § 4 `LSB12000569`: ab dem Jahr nach der Beendigung, bei später
Antragstellung später, aber vom selben Jahr an gerechnet) und Wohnbauförderungs-Grundsteuerbefreiungsgesetz 1987 (§ 1 `LSB12006130`:
20 Jahre; § 3 Abs 3 und 4 `LSB12006132`: ebenso).

Zitate (wörtlich, RIS, Landesnormen):

§ 1 Sbg. BauGStBefG 1998: „Neu-, Zu-, Auf-, Um- und Einbauten sind auf die Dauer von zwölf Jahren von der Grundsteuer befreit.“

§ 2 Abs 2 Sbg. BauGStBefG 1998: „Die Steuerbefreiung hat zur Voraussetzung, daß die durch die Bauführung neu geschaffene Fläche
1. mindestens zur Hälfte ständigen Wohnzwecken oder der gewerblichen Fremdenbeherbergung dient; oder
2. ausschließlich sonstigen gewerblichen Zwecken dient und im Sinn der abgabenrechtlichen Bewertungsvorschriften nicht mehr als 120 m2 beträgt.“

§ 2 Abs 3 Sbg. BauGStBefG 1998: „Ständigen Wohnzwecken im Sinn des Abs. 2 Z 1 dient eine Wohnung nur, wenn sie als Hauptwohnsitz verwendet wird.“

§ 4 Abs 3 Sbg. BauGStBefG 1998 (Auszug): „Die Steuerbefreiung wird mit dem Beginn des Kalenderjahres wirksam, das auf die Beendigung
der Bauführung (Abs. 5) folgt, wenn 1. die Benützungs- oder Vollendungsanzeige vor dem 1. Oktober dieses Jahres erstattet wird;“

§ 4 Abs 4 Sbg. BauGStBefG 1998: „Bei späterer Antragstellung wird die Steuerbefreiung erst mit dem Beginn des auf die Antragstellung
folgenden Kalenderjahres wirksam, wobei jedoch der im § 1 genannte Gesamtzeitraum bereits vom Beginn des der Beendigung der Bauführung
(Abs. 5) folgenden Kalenderjahres an zu rechnen ist.“

§ 5 Abs 1 Sbg. BauGStBefG 1998: „erlischt die Steuerbefreiung mit Ablauf des Kalenderjahres der Entziehung.“

## Rechtsprechung

Abfrage am 31. Dezember 2026 (Leser, RIS-Website): VwGH und VfGH mit den Suchwörtern „Bautenbegünstigung“ und
„Bauten-Grundsteuerbefreiungsgesetz“ ohne Treffer. VwGH und VfGH „Grundsteuerbefreiung“: nur Entscheidungen vor 1998 zu Salzburg
(Vorgängerrecht, nicht geholt). LVwG Salzburg: Suchformular nicht abfragbar. Kein Rechtssatz zu diesem Gesetz in diesem Modul.

## Spannungen

Keine erfasst.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juli 1998 (§ 7 Abs 1); die Fassung im RIS blieb bis zur Aufhebung unverändert. **Aufgehoben:** Das Gesetz
ist mit Wirkung ab 1. Jänner 2027 aufgehoben (Gesetz vom 29. April 2026, LGBl. Nr. 69/2026, kundgemacht 16. Juli 2026, § 1).
Grundsteuerbefreiungen, die bis 31. Dezember 2026 gewährt wurden, bleiben unberührt (§ 2 des Aufhebungsgesetzes). Ab 2027 rechnet das
Modell deshalb nur mit der Eingabe `gewaehrtBis2026`; eine Nachfolgeregelung ist nicht geprüft. Im RIS steht seit 1. Jänner 2027 das
Aufhebungsgesetz (Gesetzesnummer `20001609`, §§ 1 und 2, gelesen am 1. Jänner 2027). Ob § 5 (Entzug, Anzeige, Wiedergewährung) für die bis 2026 gewährten Befreiungen weiter gilt, sagt § 2 LGBl. Nr. 69/2026
(*Bis zum 31. Dezember 2026 auf Grund des im § 1 genannten Gesetzes gewährte Grundsteuerbefreiungen bleiben unberührt.*) nicht.
Lesart: § 5 gilt für sie weiter; Gegenlesart: er ist mit dem Gesetz aufgehoben. Ein Entzug ab 2027 ist deshalb `offen`
(`befreitImJahr`, `zweckAenderungAnzeige`).

Bauführungen, die vor dem 1. Juli 1998 beendet wurden (`geltungsbeginn`): § 7 Abs 2 erhält nur die Befreiungen nach den beiden alten
Gesetzen; sie laufen höchstens 20 Jahre ab dem Jahr nach der Beendigung. Danach `nein`, davor `offen` (Lesart: die Übergangsregel rechnet
das Modell nicht).

## Befunde

* § 3 (Ausmaß der Befreiung) ist nicht gerechnet: Der Text nennt das Verhältnis, „in dem der Steuermeßbetrag nach der begünstigten
  Bauführung (neuer Meßbetrag) zu dem Steuermeßbetrag vor dieser Bauführung (früherer Meßbetrag) steht“, und sagt: „In diesem Verhältnis
  ist der Jahresbetrag der Steuer zu kürzen.“ Ob damit der Anteil der Befreiung oder der verbleibende Anteil gemeint ist, ergibt
  sich nicht eindeutig; Abs 2 (Untergrenze: Grund allein) ist davon getrennt.

## Annahmen

* Ob Wohnzweck und Beherbergung in § 2 Abs 2 Z 1 zusammengerechnet werden, ist offen (`zusammenHalb`).
* Der Befreiungszeitraum von zwölf Jahren sind zwölf Kalenderjahre, die auf das Jahr der Beendigung folgen (§ 1 mit § 4 Abs 4). Lesart.
* „dieses Jahres“ in § 4 Abs 3 Z 1 ist das Jahr, das auf die Beendigung folgt (Lesart). Die Anzeige gilt nach § 4 Abs 1 als Antrag.
  Fällt der 30. September auf einen freien Tag, ist ein Eingang bis zum nächsten Werktag `offen` (§ 108 Abs 3 BAO als Lesart).
* § 4 Abs 3 Z 3 wird auch bei späterer Antragstellung verlangt (Lesart). Er verlangt die Feststellung nur, „soweit dies nach dem
  Baupolizeigesetz vorgesehen ist“ (`feststellungVorgesehen`; das Baupolizeigesetz ist nicht gelesen).
* `anzeige` ist bei Postsendung der Tag der Aufgabe (§ 33 Abs 3 AVG, Lesart für die Anzeige an die Baubehörde).
* § 4 Abs 4 regelt nur die spätere Antragstellung. Wird bei rechtzeitiger Anzeige die Nutzung (Z 2) erst nach dem 1. Oktober erfüllt,
  sind die Jahre nach dem ersten `offen`.
* Die Anzeige liegt nach der Beendigung der Bauführung (§ 4 Abs 5). Liegt sie davor, gibt das Modell `offen` aus.
* Die Zweckbestimmung nach § 5 Abs 1 zählt bis zum Ende des Kalenderjahres der Entziehung als befreit (Lesart, wie beim Burgenland).
* Die Voraussetzungen nach § 4 Abs 3 Z 2 und Z 3 sind Tatsachen beziehungsweise eine Wertung, die die Eingabe liefert; das Modell
  entscheidet sie nicht.

## Nicht modelliert

* § 2 Abs 1 Z 1 lit c mit Dachgeschoß und Geschoßflächen: nur die Flächen als Zahlen (`flaecheAlt`, `flaecheNeu`, ohne Dachgeschoß);
  die Berechnung der Fläche selbst ist Eingabe.
* § 2 Abs 1 Z 2 bis 6 (Zubau, Aufbau, Umbau, Einbau): nur als Tatsache `Bauart.sonstige`, die Definition wird nicht nachgerechnet.
* § 3 (Ausmaß): siehe Befunde.
* § 4 Abs 2: die Unterlagen, die vorzulegen sind; § 4 Abs 1 Satz 3 (Amtsbestätigung der Baubehörde an die Gemeinde).
* § 5 Abs 3 ist modelliert (`Entzug.wiederBeantragt`); ob der vorherige Zustand hergestellt ist, liefert die Eingabe.
* § 6 (Zuständigkeit der Gemeinde im eigenen Wirkungsbereich) und § 7 (Außerkrafttreten des Bautenbegünstigungsgesetzes 1953 und
  des Wohnbauförderungs-Grundsteuerbefreiungsgesetzes 1987; die alten Befreiungen laufen weiter, Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 5 Sbg. BauGStBefG 1998 (Salzburg) | `befreitImJahr`, `begunstigt`, `wirkt`, `zweckAenderungAnzeige`

namespace AustrianLawLean.SlbgBautenGrStBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die Bauführung: ein Neubau (§ 2 Abs 1 Z 1, dessen Voraussetzungen zu prüfen sind) oder eine andere Bauführung nach Z 2 bis 6. -/
inductive Bauart where
  | neubau
  | sonstige
  deriving DecidableEq, Repr

/-- Entzug der Zweckbestimmung nach § 5 Abs 1. `keiner` heißt: geprüft, die Zweckbestimmung ist nicht entzogen. -/
inductive Entzug where
  | keiner
  /-- Entzogen; eine Wiedergewährung nach § 5 Abs 3 ist nicht beantragt. -/
  | wirksamIm (jahr : Nat)
  /-- § 5 Abs 3: entzogen, der vorherige Zustand ist wiederhergestellt und die Wiedergewährung im Jahr `antrag` beantragt. -/
  | wiederBeantragt (jahr antrag : Nat)
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Falls. -/
structure Fall where
  /-- § 2 Abs 1: Art der Bauführung (Tatsache). -/
  bauart : Bauart
  /-- § 2 Abs 1 Z 1 Satz 1: der Grund war vorher verbaut. -/
  verbaut : Bool
  /-- § 2 Abs 1 Z 1 lit a: der Neubau beginnt frühestens drei Jahre nach Beendigung des Abbruchs. -/
  dreiJahreNachAbbruch : Bool
  /-- § 2 Abs 1 Z 1 lit b: der Abbruch war aus bau- oder sanitätspolizeilichen Gründen geboten. -/
  abbruchGeboten : Bool
  /-- § 2 Abs 1 Z 1 lit c: Fläche der oberirdischen Geschoße ohne Dachgeschoß im alten Bau (m²). -/
  flaecheAlt : Nat
  /-- § 2 Abs 1 Z 1 lit c: dieselbe Fläche im neuen Bau (m²). -/
  flaecheNeu : Nat
  /-- § 2 Abs 2 Z 1 und Abs 3: mindestens die Hälfte der neuen Fläche dient als Hauptwohnsitz-Wohnung. -/
  wohnzweckHalb : Bool
  /-- § 2 Abs 2 Z 1: mindestens die Hälfte der neuen Fläche dient der gewerblichen Fremdenbeherbergung. -/
  beherbergungHalb : Bool
  /-- § 2 Abs 2 Z 1: Wohnen und Beherbergung erreichen nur zusammen die Hälfte, keiner der Zwecke für sich. -/
  zusammenHalb : Bool
  /-- § 2 Abs 2 Z 2: die neue Fläche dient ausschließlich sonstigen gewerblichen Zwecken. -/
  nurGewerblich : Bool
  /-- § 2 Abs 2 Z 2: Fläche nach den Bewertungsvorschriften in m². -/
  flaecheGewerblich : Nat
  /-- § 4 Abs 5: Tag, an dem der begünstigte Bau bezugsfertig ist (Beendigung der Bauführung). -/
  bezugsfertig : Datum
  /-- § 4 Abs 1: Benützungs- oder Vollendungsanzeige (gilt als Antrag). -/
  anzeige : Datum
  /-- § 4 Abs 3 Z 2: die Voraussetzung des § 2 Abs 2 ist zum Stichtag der Frist erfüllt (Tatsache). -/
  nutzungBisOkt : Bool
  /-- § 4 Abs 3 Z 3: Übereinstimmung mit der Bewilligung baubehördlich festgestellt (in der Folge; Wertung). -/
  baubehoerde : Wertung := .offen
  /-- § 4 Abs 3 Z 3: ob das Baupolizeigesetz diese Feststellung überhaupt vorsieht (Wertung). -/
  feststellungVorgesehen : Wertung := .offen
  /-- § 5 Abs 1: Entzug der Zweckbestimmung. -/
  entzug : Entzug
  /-- § 2 des Aufhebungsgesetzes LGBl. Nr. 69/2026: Die Befreiung ist bis 31. Dezember 2026 gewährt worden. -/
  gewaehrtBis2026 : Wertung := .offen

/-- § 2 Abs 1 Z 1: Ein Neubau liegt vor, wenn der Grund unverbaut war, oder einer der drei Fälle lit a bis c zutrifft. -/
def neubauGilt (f : Fall) : Bool :=
  !f.verbaut || f.dreiJahreNachAbbruch || f.abbruchGeboten || decide (3 * f.flaecheAlt ≤ 2 * f.flaecheNeu)

/-- § 2 Abs 2 mit Abs 3: die neu geschaffene Fläche dient mindestens zur Hälfte Wohnzwecken (als Hauptwohnsitz) oder der
    Beherbergung, oder ausschließlich sonstigen gewerblichen Zwecken bis 120 m². Erreichen Wohnen und Beherbergung nur zusammen die
    Hälfte, ist es `offen` (der Wortlaut lässt beide Lesarten zu). -/
def nutzungGenuegt (f : Fall) : Wertung :=
  if f.wohnzweckHalb || f.beherbergungHalb || (f.nurGewerblich && decide (f.flaecheGewerblich ≤ 120)) then .ja
  else if f.zusammenHalb then .offen else .nein

/-- § 2 Abs 1 Z 1 und § 2 Abs 2: Die Bauführung ist begünstigt (Bauart und Nutzung). -/
def begunstigt (f : Fall) : Wertung :=
  und (ofBool (match f.bauart with
    | .neubau => neubauGilt f
    | .sonstige => true)) (nutzungGenuegt f)

/-- § 4 Abs 3 Z 1: Ist die Anzeige „vor dem 1. Oktober“ des Jahres nach der Beendigung `y` erstattet (Lesart: „dieses Jahres“ ist
    dieses Folgejahr)? Fällt der 30. September auf einen freien Tag, ist ein Eingang bis zum nächsten Werktag `offen`
    (Verschiebung nach § 108 Abs 3 BAO als Lesart). -/
def anzeigeRechtzeitig (y : Nat) (anzeige : Datum) : Wertung :=
  if anzeige.jahr ≤ y ∨ (anzeige.jahr = y + 1 ∧ anzeige.monat < 10) then .ja
  else if Datum.le anzeige (fristendeBao108 ⟨y + 1, 9, 30⟩) then .offen
  else .nein

/-- § 4 Abs 3 Z 3: Die Voraussetzung ist erfüllt, wenn die Feststellung getroffen ist oder das Baupolizeigesetz keine vorsieht. -/
def feststellungErfuellt (f : Fall) : Wertung := Wertung.oder (Wertung.nicht f.feststellungVorgesehen) f.baubehoerde

/-- § 1, § 4 Abs 3 und 4: Wirkt die Befreiung im Jahr `j`? Der Gesamtzeitraum beginnt mit dem Jahr nach der Beendigung und
    umfasst zwölf Kalenderjahre (§ 1, § 4 Abs 4). Im ersten dieser Jahre wirkt sie nur, wenn die Anzeige rechtzeitig ist (Z 1), die
    Nutzung bis dahin erfüllt ist (Z 2) und die Baubehörde die Übereinstimmung festgestellt hat, soweit das vorgesehen ist (Z 3). In späteren Jahren wirkt sie
    ab dem Jahr nach der Anzeige, soweit die Feststellung nicht fehlt (§ 4 Abs 4; Lesart: Z 3 gilt auch bei später Antragstellung).
    War die Anzeige rechtzeitig, die Nutzung aber nicht bis zum 1. Oktober erfüllt, sagt der Text nicht, ab wann die Befreiung wirkt:
    `offen`. -/
def wirkt (f : Fall) (j : Nat) : Wertung :=
  let y := f.bezugsfertig.jahr
  if j < y + 1 ∨ y + 12 < j then .nein
  else if j = y + 1 then
    und (anzeigeRechtzeitig y f.anzeige) (und (ofBool f.nutzungBisOkt) (feststellungErfuellt f))
  else if f.anzeige.jahr + 1 ≤ j then
    if !f.nutzungBisOkt && decide (anzeigeRechtzeitig y f.anzeige ≠ .nein) then und (feststellungErfuellt f) .offen
    else feststellungErfuellt f
  else .nein

/-- Das Gesetz gilt seit dem 1. Juli 1998 (§ 7 Abs 1). Für Bauführungen, die davor beendet wurden, gelten die alten Befreiungen weiter
    (§ 7 Abs 2). -/
def geltungsbeginn : Datum := ⟨1998, 7, 1⟩

/-- Mit Wirkung ab 1. Jänner 2027 aufgehoben (LGBl. Nr. 69/2026). Ab diesem Jahr bleiben nur bis Ende 2026 gewährte
    Befreiungen (§ 2 des Aufhebungsgesetzes, `gewaehrtBis2026`). -/
def aufhebungJahr : Nat := 2027

/-- § 1 bis § 5: Die Befreiung gilt im Jahr `j`, wenn die Bauführung begünstigt ist, die Befreiung wirkt und die Zweckbestimmung
    nicht entzogen ist (das Jahr des Entzugs zählt noch, Lesart; Wiedergewährung nach § 5 Abs 3 ab dem Jahr nach dem Antrag).
    Ab 2027 zählt nur eine bis Ende 2026 gewährte Befreiung. Ein Entzug ab 2027 ist `offen` (§ 5 nach der Aufhebung nicht entschieden),
    ebenso eine ab 2027 wirkende Wiedergewährung, die 2026 oder später beantragt wurde. Ein Antrag vor dem Entzugsjahr ist unmöglich:
    `offen`. Bauführungen, die vor dem 1. Juli 1998 beendet wurden: nach 20 Jahren `nein`, sonst `offen`. -/
def befreitImJahr (f : Fall) (j : Nat) : Wertung :=
  let y := f.bezugsfertig.jahr
  if Datum.lt f.bezugsfertig geltungsbeginn then
    if j < y + 1 ∨ y + 20 < j then .nein else .offen
  else
  let unmoeglich : Bool := match f.entzug with
    | .wiederBeantragt e a => decide (a < e)
    | _ => false
  let entzogen : Bool := match f.entzug with
    | .keiner => false
    | .wirksamIm e => decide (e < j ∧ e < aufhebungJahr)
    | .wiederBeantragt e a => decide (e < j ∧ j ≤ a ∧ e < aufhebungJahr)
  let entzogenSpaet : Bool := match f.entzug with
    | .keiner => false
    | .wirksamIm e => decide (e < j ∧ aufhebungJahr ≤ e)
    | .wiederBeantragt e a => decide (e < j ∧ j ≤ a ∧ aufhebungJahr ≤ e)
  let spaetWieder : Bool := match f.entzug with
    | .wiederBeantragt _ a => decide (2026 ≤ a ∧ a < j)
    | _ => false
  let r := und (und (begunstigt f) (ofBool (!entzogen))) (und (wirkt f j) (if entzogenSpaet then .offen else .ja))
  let s := if aufhebungJahr ≤ j then und r (if spaetWieder then und f.gewaehrtBis2026 .offen else f.gewaehrtBis2026) else r
  match s with
  | .nein => .nein
  | _ => if unmoeglich || Datum.lt f.anzeige f.bezugsfertig then .offen else s

/-- § 5 Abs 2 und § 108 Abs 3 BAO (Lesart): Ist die Änderung der Zweckbestimmung binnen vier Wochen der Gemeinde angezeigt? Eine Anzeige
    vor der Änderung ist unmöglich; für Änderungen ab 2027 (Aufhebung) und vor dem 1. Juli 1998 ist nichts entschieden: `offen`. -/
def zweckAenderungAnzeige (aenderung anzeige : Datum) : Wertung :=
  if Datum.lt anzeige aenderung || decide (aufhebungJahr ≤ aenderung.jahr) || Datum.lt aenderung geltungsbeginn then .offen
  else rechtzeitigMitOderOhneVerschiebungBao (aenderung.plusTage 28) anzeige

/-! ## Sätze und Beispiele -/

/-- Beispiel: Neubau auf früher verbautem Grund; die Fläche wächst auf das Eineinhalbfache (lit c). -/
def beispielNeubau : Fall :=
  { bauart := .neubau, verbaut := true, dreiJahreNachAbbruch := false, abbruchGeboten := false,
    flaecheAlt := 100, flaecheNeu := 150, wohnzweckHalb := true, beherbergungHalb := false, zusammenHalb := false,
    nurGewerblich := false, flaecheGewerblich := 0, bezugsfertig := ⟨2010, 11, 15⟩,
    anzeige := ⟨2011, 9, 30⟩, nutzungBisOkt := true, baubehoerde := .ja, feststellungVorgesehen := .ja, entzug := .keiner }

/-- Die Fläche wächst auf genau das Eineinhalbfache: 150 zu 100 ist ein Neubau, 149 zu 100 nicht (`mindestens eineinhalbmal`). -/
theorem neubau_grenze_eineinhalb :
    neubauGilt { beispielNeubau with flaecheNeu := 150 } = true ∧ neubauGilt { beispielNeubau with flaecheNeu := 149 } = false := by
  decide

/-- Unverbauter Grund ist immer ein Neubau; die Fläche spielt dann keine Rolle. -/
theorem neubau_unverbaut (f : Fall) (h : f.verbaut = false) : neubauGilt f = true := by
  simp [neubauGilt, h]

example : neubauGilt { beispielNeubau with verbaut := false, flaecheNeu := 10 } = true :=
  neubau_unverbaut _ rfl

/-- Nutzung: 120 m² sonstige gewerbliche Fläche genügen, 121 m² nicht (ohne Wohn- oder Beherbergungsanteil). -/
theorem nutzung_grenze_120 :
    nutzungGenuegt { beispielNeubau with wohnzweckHalb := false, nurGewerblich := true, flaecheGewerblich := 120 } = .ja ∧
    nutzungGenuegt { beispielNeubau with wohnzweckHalb := false, nurGewerblich := true, flaecheGewerblich := 121 } = .nein := by
  decide

/-- Wohnen und Beherbergung nur zusammen zur Hälfte: `offen`. -/
theorem nutzung_zusammen_offen :
    nutzungGenuegt { beispielNeubau with wohnzweckHalb := false, zusammenHalb := true } = .offen := by
  decide

/-- Der 30. September 2012 ist ein Sonntag: eine Anzeige am Montag, 1. Oktober 2012, ist für das Jahr 2012 `offen`, ab 2013 wirkt
    die Befreiung. -/
theorem anzeige_wochenende_offen :
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨2011, 11, 15⟩, anzeige := ⟨2012, 10, 1⟩ } 2012 = .offen ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨2011, 11, 15⟩, anzeige := ⟨2012, 10, 1⟩ } 2013 = .ja := by
  decide +kernel

/-- Auch bei einer Anzeige schon im Jahr der Beendigung verlangt das erste Jahr die Nutzung (§ 4 Abs 3 Z 2). -/
theorem anzeige_im_beendigungsjahr_ohne_nutzung :
    befreitImJahr { beispielNeubau with anzeige := ⟨2010, 12, 1⟩, nutzungBisOkt := false } 2011 = .nein := by
  decide +kernel

/-- Rechtzeitige Anzeige, aber die Nutzung erst nach dem 1. Oktober erfüllt: Der Text regelt das nicht, ab dem Folgejahr `offen`. Bei
    später Anzeige gilt § 4 Abs 4: ab dem Folgejahr befreit. -/
theorem nutzung_erst_nach_oktober :
    befreitImJahr { beispielNeubau with nutzungBisOkt := false } 2012 = .offen ∧
    befreitImJahr { beispielNeubau with anzeige := ⟨2011, 11, 2⟩, nutzungBisOkt := false } 2012 = .ja := by
  decide +kernel

/-- Die Anzeige am 30. September 2011 (vor dem 1. Oktober) bewirkt die Befreiung schon ab 2011. -/
theorem anzeige_30_september : befreitImJahr beispielNeubau 2011 = .ja ∧ befreitImJahr beispielNeubau 2012 = .ja := by
  decide +kernel

/-- Die Anzeige am 1. Oktober 2011 ist zu spät: die Befreiung beginnt erst 2012. -/
def beispielSpaet : Fall := { beispielNeubau with anzeige := ⟨2011, 10, 1⟩ }

theorem anzeige_1_oktober : befreitImJahr beispielSpaet 2011 = .nein ∧ befreitImJahr beispielSpaet 2012 = .ja := by
  decide +kernel

/-- Der Gesamtzeitraum: zwölf Kalenderjahre ab dem Jahr nach der Beendigung (2011 bis 2022). -/
theorem zwoelf_jahre : befreitImJahr beispielSpaet 2022 = .ja ∧ befreitImJahr beispielSpaet 2023 = .nein := by
  decide +kernel

/-- Nach dem letzten Jahr des Gesamtzeitraums ist die Befreiung ausgeschlossen (für jeden Fall). -/
theorem nach_gesamtzeitraum_nein (f : Fall) (j : Nat) (h : f.bezugsfertig.jahr + 12 < j) :
    wirkt f j = .nein := by
  unfold wirkt
  simp [h]

/-- Der Entzug im Jahr 2015: das Jahr 2015 zählt noch, danach nicht mehr (Lesart). -/
def beispielEntzug : Fall := { beispielNeubau with entzug := .wirksamIm 2015 }

theorem entzug_2015 : befreitImJahr beispielEntzug 2015 = .ja ∧ befreitImJahr beispielEntzug 2016 = .nein := by
  decide +kernel

/-- Wiederherstellung (§ 5 Abs 3), beantragt 2017: 2017 noch nicht befreit, ab 2018 wieder. -/
theorem wiedergewaehrung_2018 :
    befreitImJahr { beispielNeubau with entzug := .wiederBeantragt 2015 2017 } 2017 = .nein ∧
    befreitImJahr { beispielNeubau with entzug := .wiederBeantragt 2015 2017 } 2018 = .ja := by
  decide +kernel

/-- Die Anzeige vor dem 1. Oktober, die baubehördliche Feststellung aber noch offen: die Lage ist `offen`. -/
def beispielOffen : Fall := { beispielSpaet with anzeige := ⟨2011, 9, 30⟩, baubehoerde := .offen }

theorem frueh_offen : befreitImJahr beispielOffen 2011 = .offen := by
  decide +kernel

/-- Bauführung vor dem 1. Juli 1998: im Höchstzeitraum (20 Jahre) `offen`, danach `nein`. -/
theorem sbg_vor_inkrafttreten :
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1997, 11, 15⟩, anzeige := ⟨1997, 12, 1⟩ } 2017 = .offen ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1997, 11, 15⟩, anzeige := ⟨1997, 12, 1⟩ } 2018 = .nein := by
  decide +kernel

/-- Die Feststellung: verneint und vorgesehen `nein`; nicht vorgesehen oder unbekannt, ob vorgesehen, `ja` bzw. `offen`. -/
theorem feststellung_richtungen :
    befreitImJahr { beispielSpaet with baubehoerde := .nein } 2013 = .nein ∧
    befreitImJahr { beispielSpaet with baubehoerde := .nein, feststellungVorgesehen := .nein } 2013 = .ja ∧
    befreitImJahr { beispielSpaet with baubehoerde := .offen, feststellungVorgesehen := .nein } 2013 = .ja ∧
    befreitImJahr { beispielSpaet with baubehoerde := .nein, feststellungVorgesehen := .offen } 2013 = .offen ∧
    befreitImJahr { beispielSpaet with baubehoerde := .ja, feststellungVorgesehen := .offen } 2013 = .ja := by
  decide +kernel

/-- Unmögliche Eingabe: Wiedergewährung vor dem Entzug beantragt: `offen`. -/
theorem wiederbeantragt_vor_entzug_offen :
    befreitImJahr { beispielNeubau with entzug := .wiederBeantragt 2017 2015 } 2014 = .offen := by
  decide +kernel

/-- Eine junge Befreiung, die 2027 noch läuft. -/
def beispielJung : Fall := { beispielNeubau with bezugsfertig := ⟨2020, 11, 15⟩, anzeige := ⟨2021, 9, 30⟩ }

/-- Nach der Aufhebung: bis Ende 2026 gewährt bleibt, nicht gewährt endet, unbekannt ist `offen`. -/
theorem nach_aufhebung :
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja } 2027 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .nein } 2027 = .nein ∧
    befreitImJahr beispielJung 2027 = .offen := by
  decide +kernel

/-- Wiedergewährung erst 2026 beantragt: ab 2027 `offen`; war die Befreiung bis Ende 2026 gar nicht gewährt, `nein`. -/
theorem wiedergewaehrung_nach_aufhebung :
    befreitImJahr { beispielJung with entzug := .wiederBeantragt 2024 2026, gewaehrtBis2026 := .ja } 2027 = .offen ∧
    befreitImJahr { beispielJung with entzug := .wiederBeantragt 2024 2026, gewaehrtBis2026 := .nein } 2027 = .nein := by
  decide +kernel

/-- Ein Entzug erst 2027 ist nicht entschieden (`offen`, nicht `nein`); einer im Jahr 2026 beendet die Befreiung ab 2027. -/
theorem entzug_nach_aufhebung :
    befreitImJahr { beispielJung with entzug := .wirksamIm 2027, gewaehrtBis2026 := .ja } 2028 = .offen ∧
    befreitImJahr { beispielJung with entzug := .wirksamIm 2026, gewaehrtBis2026 := .ja } 2027 = .nein := by
  decide +kernel

/-- Vier Wochen: Änderung am 1. März 2026 (Ende 29. März, Sonntag, verschoben auf Montag, 30.); am 31. zu spät. Änderung ab 2027 oder
    Anzeige vor der Änderung: `offen`. -/
theorem zweckaenderung_frist :
    zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .offen ∧
    zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = .ja ∧
    zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧
    zweckAenderungAnzeige ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .offen := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Ränder: Anzeige nach dem Beginnjahr, Bauten um den 1. Juli 1998, Entzug und Wiedergewährung im selben Jahr und um 2027,
    Anzeige der Zweckänderung am Tag der Änderung. -/
theorem sbg_raender :
    wirkt { beispielNeubau with anzeige := ⟨2013, 3, 1⟩ } 2013 = .nein ∧
    wirkt { beispielNeubau with anzeige := ⟨2013, 3, 1⟩ } 2014 = .ja ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1998, 7, 1⟩, anzeige := ⟨1999, 9, 30⟩ } 1999 = .ja ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1995, 7, 1⟩ } 1995 = .nein ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1995, 7, 1⟩ } 1996 = .offen ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1995, 7, 1⟩ } 2015 = .offen ∧
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1995, 7, 1⟩ } 2016 = .nein ∧
    befreitImJahr { beispielNeubau with entzug := .wiederBeantragt 2015 2015 } 2015 = .ja ∧
    befreitImJahr { beispielNeubau with wohnzweckHalb := false } 2012 = .nein ∧
    befreitImJahr { beispielNeubau with anzeige := ⟨2010, 11, 15⟩ } 2011 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja, entzug := .wirksamIm 2027 } 2027 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja, entzug := .wiederBeantragt 2027 2028 } 2027 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja, entzug := .wiederBeantragt 2027 2028 } 2028 = .offen ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja, entzug := .wiederBeantragt 2027 2027 } 2027 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja, entzug := .wiederBeantragt 2024 2025 } 2027 = .ja ∧
    zweckAenderungAnzeige ⟨2015, 3, 2⟩ ⟨2015, 3, 2⟩ = .ja ∧
    zweckAenderungAnzeige ⟨1998, 7, 1⟩ ⟨1998, 7, 1⟩ = .ja := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Ohne die Feststellung der Baubehörde bleibt es auch in späteren Jahren beim Nein, selbst wenn die Nutzung erst spät erfüllt war. -/
theorem sbg_feststellung_fehlt_spaeter :
    wirkt { beispielNeubau with nutzungBisOkt := false, baubehoerde := .nein } 2013 = .nein := by
  decide +kernel

end AustrianLawLean.SlbgBautenGrStBG
