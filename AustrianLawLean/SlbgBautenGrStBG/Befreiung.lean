import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Bauten-Grundsteuerbefreiungsgesetz 1998 (§§ 1 bis 5)

Gesetzesnummer `10001073`. Keine Rechtsauskunft. Siehe README.

Fassung: § 0 (`LSB11001105`), § 1 (`LSB12013014`), § 2 (`LSB12013015`), § 3 (`LSB12013016`), § 4 (`LSB12013017`), § 5 (`LSB12013018`),
§ 6 (`LSB12013019`), § 7 (`LSB12013020`); geltende Fassungen am 31. Dezember 2026 (RIS). Das Gesetz gilt seit 1. Juli 1998 (§ 7 Abs 1).
Keine früheren Fassungen im Bestand.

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

Das Gesetz gilt seit 1. Juli 1998 (§ 7 Abs 1); die Fassung im RIS ist seit diesem Tag unverändert. **Aufgehoben:** Das Gesetz
wird mit Wirkung ab 1. Jänner 2027 aufgehoben (Gesetz vom 29. April 2026, LGBl. Nr. 69/2026, kundgemacht 16. Juli 2026, § 1).
Grundsteuerbefreiungen, die bis 31. Dezember 2026 gewährt wurden, bleiben unberührt (§ 2 des Aufhebungsgesetzes). Das Modell
gibt für Jahre ab 2027 `offen` aus (`aufhebungJahr`): eine Nachfolgeregelung und die Weitergeltung neuer Befreiungen sind nicht geprüft.
Der Fassungsstand 2027 war im RIS nicht abrufbar (Fassung vom 1. Jänner 2027 nicht vorhanden). Für Bauführungen, die vor dem 1. Juli 1998 beendet wurden, gibt das Modell `offen` aus: § 7 Abs 2 erhält nur die Befreiungen nach dem Bautenbegünstigungsgesetz 1953 und dem Wohnbauförderungs-Grundsteuerbefreiungsgesetz 1987; für andere Bauführungen regelt der Text das nicht. Das Modell gibt für sie
`offen` aus (`geltungsbeginn`). Die Übergangsregel des § 7 Abs 2 (weitergeltende Befreiungen nach 1953 und 1987) ist nicht gerechnet.

## Befunde

* § 4 Abs 3 Z 1 verlangt die Anzeige „vor dem 1. Oktober dieses Jahres“. Das Modell liest „dieses Jahres“ als das Jahr der Anzeige (Annahme). Liest man es als das Beendigungsjahr, wirkt die Regel nur für Anzeigen im Beendigungsjahr; dort gelten Z 2 und Z 3 ebenso.
* § 3 (Ausmaß der Befreiung) ist nicht gerechnet: Der Text nennt das Verhältnis, „in dem der Steuermeßbetrag nach der begünstigten
  Bauführung (neuer Meßbetrag) zu dem Steuermeßbetrag vor dieser Bauführung (früherer Meßbetrag) steht“, und sagt: „In diesem Verhältnis
  ist der Jahresbetrag der Steuer zu kürzen.“ Ob damit der Anteil der Befreiung oder der verbleibende Anteil gemeint ist, ergibt
  sich nicht eindeutig; Abs 2 (Untergrenze: Grund allein) ist davon getrennt.

## Annahmen

* Wohnzweck und Beherbergung werden in § 2 Abs 2 Z 1 nicht zusammengerechnet (Lesart: jeder Zweck für sich mindestens zur Hälfte). Zwei Anteile von je 30 Prozent genügen danach nicht.
* Der Befreiungszeitraum von zwölf Jahren sind zwölf Kalenderjahre, die auf das Jahr der Beendigung folgen (§ 1 mit § 4 Abs 4). Lesart.
* „dieses Jahres“ in § 4 Abs 3 Z 1 ist das Jahr der Anzeige (Lesart; siehe Befunde). Die Anzeige gilt nach § 4 Abs 1 als Antrag.
* Die Anzeige liegt nach der Beendigung der Bauführung (§ 4 Abs 5). Liegt sie davor, gibt das Modell `offen` aus.
* Die Zweckbestimmung nach § 5 Abs 1 zählt bis zum Ende des Kalenderjahres der Entziehung als befreit (Lesart, wie beim Burgenland).
* Die Voraussetzungen nach § 4 Abs 3 Z 2 und Z 3 sind Tatsachen beziehungsweise eine Wertung, die die Eingabe liefert; das Modell
  entscheidet sie nicht.

## Nicht modelliert

* § 2 Abs 1 Z 1 lit c mit Dachgeschoß und Geschoßflächen: nur die Flächen als Zahlen (`flaecheAlt`, `flaecheNeu`, ohne Dachgeschoß);
  die Berechnung der Fläche selbst ist Eingabe.
* § 2 Abs 1 Z 2 bis 6 (Zubau, Aufbau, Umbau, Einbau): nur als Tatsache `Bauart.sonstige`, die Definition wird nicht nachgerechnet.
* § 3 (Ausmaß): siehe Befunde.
* § 4 Abs 2: die Unterlagen, die vorzulegen sind; § 4 Abs 1 Satz 2 (Amtsbestätigung der Baubehörde).
* § 5 Abs 2: die vierwöchige Anzeigepflicht. § 5 Abs 3: die Wiederherstellung auf Antrag für die Restdauer; nach einem Entzug gibt das Modell keine Wiederherstellung wieder.
* § 6 (Zuständigkeit der Gemeinde im eigenen Wirkungsbereich) und § 7 (Außerkrafttreten des Bautenbegünstigungsgesetzes 1953 und
  des Wohnbauförderungs-Grundsteuerbefreiungsgesetzes 1987; die alten Befreiungen laufen weiter, Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 5 Sbg. BauGStBefG 1998 (Salzburg) | `befreitImJahr`, `begunstigt`, `wirkt`

namespace AustrianLawLean.SlbgBautenGrStBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Bauführung: ein Neubau (§ 2 Abs 1 Z 1, dessen Voraussetzungen zu prüfen sind) oder eine andere Bauführung nach Z 2 bis 6. -/
inductive Bauart where
  | neubau
  | sonstige
  deriving DecidableEq, Repr

/-- Entzug der Zweckbestimmung nach § 5 Abs 1. `keiner` heißt: geprüft, die Zweckbestimmung ist nicht entzogen. -/
inductive Entzug where
  | keiner
  | wirksamIm (jahr : Nat)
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
  /-- § 5 Abs 1: Entzug der Zweckbestimmung. -/
  entzug : Entzug

/-- § 2 Abs 1 Z 1: Ein Neubau liegt vor, wenn der Grund unverbaut war, oder einer der drei Fälle lit a bis c zutrifft. -/
def neubauGilt (f : Fall) : Bool :=
  !f.verbaut || f.dreiJahreNachAbbruch || f.abbruchGeboten || decide (3 * f.flaecheAlt ≤ 2 * f.flaecheNeu)

/-- § 2 Abs 2 mit Abs 3: die neu geschaffene Fläche dient mindestens zur Hälfte Wohnzwecken (als Hauptwohnsitz) oder der
    Beherbergung, oder ausschließlich sonstigen gewerblichen Zwecken bis 120 m². -/
def nutzungGenuegt (f : Fall) : Bool :=
  f.wohnzweckHalb || f.beherbergungHalb || (f.nurGewerblich && decide (f.flaecheGewerblich ≤ 120))

/-- § 2 Abs 1 Z 1 und § 2 Abs 2: Die Bauführung ist begünstigt (Bauart und Nutzung). -/
def begunstigt (f : Fall) : Bool :=
  (match f.bauart with
    | .neubau => neubauGilt f
    | .sonstige => true) && nutzungGenuegt f

/-- § 1, § 4 Abs 3 und 4: Wirkt die Befreiung im Jahr `j`? Der Gesamtzeitraum beginnt mit dem Jahr nach der Beendigung und
    umfasst zwölf Kalenderjahre (§ 1, § 4 Abs 4). Ab dem Jahr nach der Anzeige wirkt sie in jedem Fall (§ 4 Abs 4). Früher nur, wenn
    die Anzeige im Jahr nach der Beendigung vor dem 1. Oktober erstattet wird (§ 4 Abs 3 Z 1, Lesart) und die Bedingungen Z 2 und Z 3
    gelten; ist eine davon `offen`, ist es das Jahr auch. -/
def wirkt (f : Fall) (j : Nat) : Wertung :=
  let y := f.bezugsfertig.jahr
  if j < y + 1 ∨ y + 12 < j then .nein
  else if f.anzeige.jahr + 1 ≤ j then
    (match f.baubehoerde with
      | .nein => .nein
      | x => x)
  else if f.anzeige.jahr = y + 1 ∧ j = y + 1 ∧ f.anzeige.monat < 10 then
    und (ofBool f.nutzungBisOkt) f.baubehoerde
  else .nein

/-- Das Gesetz gilt seit dem 1. Juli 1998 (§ 7 Abs 1). Für Bauführungen, die davor beendet wurden, ist nichts geregelt: `offen`. -/
def geltungsbeginn : Datum := ⟨1998, 7, 1⟩

/-- Mit Wirkung ab 1. Jänner 2027 aufgehoben (LGBl. Nr. 69/2026). Ab diesem Jahr gibt das Modell `offen` aus. -/
def aufhebungJahr : Nat := 2027

/-- § 1 bis § 5: Die Befreiung gilt im Jahr `j`, wenn die Bauführung begünstigt ist, die Befreiung wirkt und die Zweckbestimmung
    nicht entzogen ist (das Jahr des Entzugs zählt noch, Lesart). -/
def befreitImJahr (f : Fall) (j : Nat) : Wertung :=
  let entzogen : Bool := match f.entzug with
    | .keiner => false
    | .wirksamIm e => decide (e < j)
  let r := und (ofBool (begunstigt f && !entzogen)) (wirkt f j)
  match r with
  | .nein => .nein
  | _ =>
    if Datum.lt f.bezugsfertig geltungsbeginn || Datum.lt f.anzeige f.bezugsfertig || decide (aufhebungJahr ≤ j) then .offen
    else r

/-! ## Sätze und Beispiele -/

/-- Beispiel: Neubau auf früher verbautem Grund; die Fläche wächst auf das Eineinhalbfache (lit c). -/
def beispielNeubau : Fall :=
  { bauart := .neubau, verbaut := true, dreiJahreNachAbbruch := false, abbruchGeboten := false,
    flaecheAlt := 100, flaecheNeu := 150, wohnzweckHalb := true, beherbergungHalb := false,
    nurGewerblich := false, flaecheGewerblich := 0, bezugsfertig := ⟨2010, 11, 15⟩,
    anzeige := ⟨2011, 9, 30⟩, nutzungBisOkt := true, baubehoerde := .ja, entzug := .keiner }

/-- Die Fläche wächst auf genau das Eineinhalbfache: 150 zu 100 ist ein Neubau, 149 zu 100 nicht (`mindestens eineinhalbmal`). -/
theorem neubau_grenze_eineinhalb :
    neubauGilt { beispielNeubau with flaecheNeu := 150 } = true ∧ neubauGilt { beispielNeubau with flaecheNeu := 149 } = false := by
  decide

/-- Unverbauter Grund ist immer ein Neubau; die Fläche spielt dann keine Rolle. -/
theorem neubau_unverbaut : neubauGilt { beispielNeubau with verbaut := false, flaecheNeu := 10 } = true := by decide

/-- Nutzung: 120 m² sonstige gewerbliche Fläche genügen, 121 m² nicht (ohne Wohn- oder Beherbergungsanteil). -/
theorem nutzung_grenze_120 :
    nutzungGenuegt { beispielNeubau with wohnzweckHalb := false, nurGewerblich := true, flaecheGewerblich := 120 } = true ∧
    nutzungGenuegt { beispielNeubau with wohnzweckHalb := false, nurGewerblich := true, flaecheGewerblich := 121 } = false := by
  decide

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

/-- Die Anzeige vor dem 1. Oktober, die baubehördliche Feststellung aber noch offen: die Lage ist `offen`. -/
def beispielOffen : Fall := { beispielSpaet with anzeige := ⟨2011, 9, 30⟩, baubehoerde := .offen }

theorem frueh_offen : befreitImJahr beispielOffen 2011 = .offen := by
  decide +kernel

/-- Eine Bauführung, die vor dem Inkrafttreten am 1. Juli 1998 beendet wurde: nicht geregelt, daher `offen`, nicht `nein`. -/
theorem sbg_vor_inkrafttreten_offen :
    befreitImJahr { beispielNeubau with bezugsfertig := ⟨1997, 11, 15⟩, anzeige := ⟨1997, 12, 1⟩ } 1998 = .offen := by
  decide +kernel

/-- Hat die Baubehörde die Übereinstimmung verneint, ist die Befreiung auch bei später Anzeige ausgeschlossen (`nein`). -/
theorem baubehoerde_nein : befreitImJahr { beispielNeubau with baubehoerde := .nein } 2012 = .nein := by
  decide +kernel

/-- Ab 2027 ist das Gesetz aufgehoben; das Modell gibt dafür `offen`, nicht `nein`. -/
def beispielJung : Fall := { beispielNeubau with bezugsfertig := ⟨2020, 11, 15⟩, anzeige := ⟨2021, 9, 30⟩ }

theorem nach_aufhebung_offen : befreitImJahr beispielJung 2027 = .offen := by
  decide +kernel

end AustrianLawLean.SlbgBautenGrStBG
