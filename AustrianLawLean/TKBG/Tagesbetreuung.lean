import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TKBG.Errichtung

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Tagesbetreuung (§§ 43, 44, 49 Abs 5 und 19)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), CC BY 4.0.

**Fassung:** § 43 (`LTI40049366`, ab 1. September 2023; davor `LTI40042458`, ohne Risikoanalyse); § 44 (`LTI40029312`, ab
1. September 2010, die einzige Fassung; Abs 4 nach § 51 Abs 2 ab 1. Jänner 2011); § 49 (`LTI40053196`). Die Funktionen mit
`stichtag` oder `jahr` geben vorher `none`. Die Fassungslisten des RIS
(gespeichert am 28. Dezember 2026) nennen zu §§ 43, 44 und 49 keine spätere Fassung.

§ 43 Abs 1: „Die Tagesbetreuung von Kindern bedarf einer Genehmigung der Bezirksverwaltungsbehörde. Die Genehmigung ist zu
erteilen, wenn aufgrund der Eignung der betreuenden Personen und der Beschaffenheit der für die Unterbringung der Kinder
bestimmten Räume eine ordnungsgemäße Betreuung gewährleistet ist und eine Risikoanalyse, die den Vorgaben einer Verordnung
nach Abs. 2 entspricht, vorgelegt wird.“ „Sie ist unter Bedingungen und/oder mit Auflagen zu erteilen, soweit dies zur
Erfüllung dieser Erfordernisse notwendig ist.“ Abs 2: „Auf Antrag kann die Landesregierung mit Bescheid eine Nachsicht von
diesen Anforderungen erteilen, wenn deren Erfüllung den Tagesmüttern, Tagesvätern bzw. dem Erhalter wirtschaftlich nicht
zumutbar ist und das Kindeswohl dadurch nicht gefährdet wird.“ Abs 3: „§ 41 Abs. 4 und § 42 Abs. 1, 2 und 3 lit. a Z 1,
b, c und d gelten sinngemäß.“

§ 44 Abs 2: „Die Förderung darf nur gewährt werden, wenn von den Eltern der betreuten Kinder ein finanzieller Beitrag für
die Betreuung (Elternbeitrag) eingehoben wird.“ Abs 4: „Die Gemeinden haben dem Land Tirol jährlich einen Beitrag zum
diesem entstehenden Aufwand für die Förderung der Tagesbetreuung von Kindern nach Abs. 1 in der Höhe von 35 v. H. zu
leisten.“ „Hierzu ist zunächst der von allen Gemeinden zu leistende Gesamtbetrag in der Höhe von 35 v. H. des dem Land
Tirol im betreffenden Kalenderjahr entstandenen Aufwands durch die Gesamtanzahl der Stunden, in denen Kinder im
betreffenden Kalenderjahr in Tirol im Rahmen der Tagesbetreuung betreut wurden, zu dividieren. Der von der einzelnen
Gemeinde zu leistende Beitrag ergibt sich durch Multiplikation des so errechneten Betrages mit der Anzahl der Stunden, die
Kinder mit Hauptwohnsitz in der Gemeinde im betreffenden Kalenderjahr im Rahmen der Tagesbetreuung betreut wurden.“

§ 49 Abs 5: „Die bis zum 1. September 2010 nach dem Tiroler Jugendwohlfahrtsgesetz 2002, LGBl. Nr. 51, in der Fassung des
Gesetzes LGBl. Nr. 27/2010, erteilten Bewilligungen für die Tagesbetreuung gelten als Genehmigung nach § 43.“ Abs 19:
„Die Risikoanalyse nach § 43 Abs. 1 in der Fassung des Gesetzes LGBl. Nr. 58/2023 ist der Bezirksverwaltungsbehörde von
Inhabern einer vor dem 1. September 2023 ausgestellten und aufrechten Genehmigung nach § 43 Abs. 1 bis zum 1. September
2024 vorzulegen.“

## Geltungsbeginn

§ 43 ab 1. September 2023 (Risikoanalyse; § 49 Abs 19 für ältere Genehmigungen, Abs 5 für Bewilligungen nach dem
Jugendwohlfahrtsgesetz), § 44 Abs 4 ab 1. Jänner 2011 (§ 51 Abs 2). Gelesen sind § 49 (Übergang) und § 51 (In- und Außerkrafttreten) des Gesetzes und die Inkrafttretensdaten der einzelnen
Fassungen im RIS; die Übergangs- und Inkrafttretensbestimmungen der Novellen selbst sind nicht gelesen.

## Rechtsprechung

Entscheidungen zu §§ 43 und 44 wurden nicht gefunden. Stand der Suche (28. Dezember 2026): LVwG mit ‚Kinderbildungs- und
Kinderbetreuungsgesetz‘ (20 Treffer, davon 16 aus Tirol, nach Titel und Stichwort gesichtet, sechs Volltexte gelesen) und mit
‚Stützstunden‘ (ein Treffer, zu einer Strafsache); VwGH mit dem Gesetzestitel (drei Treffer, keiner zum TKBG in diesen
Bestimmungen) und mit ‚Stützstunden‘ (keiner); VfGH mit dem Gesetzestitel (keiner). Nach der Norm wurde nur zu § 18 und nur mit dem
Langtitel und mit ‚TKBG‘ gefragt (keine Treffer), mit der Kurzbezeichnung der
Rechtsdatenbank (‚KinderbetreuungsG Tir‘, LVwG, 28. Dezember 2026) kamen 10 Treffer, nach den Normangaben keiner zu den hier behandelten
Paragraphen (Volltexte nicht gelesen).

## Befunde

* **Bei der Tagesbetreuung genügt der Wegfall einer Voraussetzung für den Entzug.** Bei Einrichtungen verlangt § 42 Abs 3
  lit a zusätzlich, dass die Stilllegung nicht unverzüglich erfolgt; § 43 Abs 3 übernimmt nur dessen Z 1
  (`entzug_ohne_stilllegung`).
* **Nach der Rechenregel tragen die Gemeinden zum Beispiel weniger als 35 v. H., wenn auch Kinder ohne Hauptwohnsitz in
  einer Gemeinde betreut werden.** Der Stundensatz teilt durch alle in Tirol geleisteten Stunden, verteilt wird nach
  Hauptwohnsitz in einer Gemeinde (`anteil_ohne_tiroler_wohnsitz`). Das setzt die Lesart voraus, dass auch die
  Gemeindestunden des vierten Satzes solche der Betreuung in Tirol sind; siehe ‚Spannungen‘.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 44 Abs 4 nennt für alle Gemeinden zusammen einen Gesamtbetrag von 35 v. H. des Aufwands. Die Rechenregel der beiden
  letzten Sätze (Stundensatz über alle in Tirol geleisteten Stunden, Verteilung nach Hauptwohnsitz) erreicht ihn nicht,
  wenn auch Kinder ohne Hauptwohnsitz in einer Gemeinde betreut werden. Das Modell rechnet die Rechenregel wörtlich
  (Lesart).

## Nicht modelliert

* Die Verordnung nach § 43 Abs 2 (Anforderungen an Räume und Personen, Inhalt der Risikoanalyse); § 43 Abs 4 (Erlöschen)
  steht in `TKBG.Errichtung`.
* § 42 Abs 1 und 2 (Mängelbehebung, Untersagung) und § 41 Abs 4 (Zutritt), beide sinngemäß über § 43 Abs 3; § 44 Abs 1 und 3 (Förderrichtlinien, Höhe des Elternbeitrags).
* §§ 45 bis 45b (Kann-Förderungen nach Richtlinien).
* Die Rundung der Gemeindebeiträge: Das Gesetz sagt nichts, gerechnet wird in Brüchen (`Rat`).
* Ob die Fristen des § 49 Abs 19 sich an einem freien Tag verschieben (offen gelassen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 44, 49 Abs 5 und 19 TKBG (Tirol): Genehmigung und Aufsicht der Tagesbetreuung, Förderung, Gemeindebeitrag | `genehmigungZuErteilen`, `gemeindeBeitrag`, `tagesbetreuung_entzug_grenzen`

namespace AustrianLawLean.TKBG.Tagesbetreuung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 43 in der gelesenen Fassung (Risikoanalyse) gilt ab diesem Tag. -/
def beginn43 : Datum := ⟨2023, 9, 1⟩

/-- § 43 Abs 1 Satz 2 und 3: Ist die Genehmigung (allenfalls mit Bedingungen oder Auflagen) zu erteilen?
`betreuungGewaehrleistet`: aufgrund Personen und Räumen ist eine ordnungsgemäße Betreuung gewährleistet; `risikoanalyse`:
eine verordnungsgemäße Risikoanalyse ist vorgelegt; `auflageGenuegt`: eine Bedingung oder Auflage kann die Erfüllung
dieser Erfordernisse sicherstellen. Eine Nachsicht nach Abs 2 ist in diesen Eingaben zu berücksichtigen. Ohne vorgelegte Analyse ist auch bei abhelfender
Auflage nur `offen`: Satz 2 verlangt, dass die Analyse ‚vorgelegt wird‘, und ob eine Auflage das ersetzt, sagt der Text
nicht.
**Lesart:** `nein` heißt, dass keine Pflicht zur Erteilung besteht (die Voraussetzungen werden auch als notwendig
gelesen). -/
def genehmigungZuErteilen (betreuungGewaehrleistet : Wertung) (risikoanalyse : Bool) (auflageGenuegt : Wertung) :
    Wertung :=
  Wertung.oder (Wertung.und betreuungGewaehrleistet (Wertung.ofBool risikoanalyse))
    (Wertung.und auflageGenuegt (if risikoanalyse then .ja else .offen))

/-- § 43 Abs 2 letzter Satz: Voraussetzungen der Nachsicht von den Anforderungen der Verordnung. `ja` heißt nur, dass die
Landesregierung sie erteilen **kann** (Ermessen); `antrag` ist Voraussetzung. -/
def nachsichtMoeglich (antrag : Bool) (wirtschaftlichUnzumutbar kindeswohlUngefaehrdet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) (Wertung.und wirtschaftlichUnzumutbar kindeswohlUngefaehrdet)

/-- Tatsachen und Wertungen zum Entzug bei der Tagesbetreuung (§ 43 Abs 3 mit § 42 Abs 3 lit a Z 1, b, c, d). -/
structure Lage where
  /-- lit a Z 1: eine Voraussetzung für die Genehmigung ist nachträglich weggefallen. -/
  voraussetzungWeg : Bool
  /-- lit b: Aufsicht wiederholt nicht ermöglicht. -/
  aufsichtWiederholtVereitelt : Bool
  /-- lit c: Mängelbehebungsauftrag nicht fristgerecht erfüllt. -/
  auftragNichtErfuellt : Bool
  /-- lit c: die Mängel sind so erheblich. -/
  soErheblich : Wertung
  /-- lit d: unbehebbare Mängel festgestellt. -/
  unbehebbar : Wertung
  /-- lit d: Kindeswohl erheblich und unmittelbar gefährdet. -/
  erheblichUnmittelbar : Wertung

/-- § 43 Abs 3: Ist die Genehmigung zu entziehen? -/
def entzug (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (l.voraussetzungWeg || l.aufsichtWiederholtVereitelt))
    (Wertung.oder (Wertung.und (Wertung.ofBool l.auftragNichtErfuellt) l.soErheblich)
      (Wertung.und l.unbehebbar l.erheblichUnmittelbar))

/-- § 44 Abs 2: Darf die Förderung der Tagesbetreuung gewährt werden? Ohne Elternbeitrag nie; mit ihm sagt der Satz noch
nicht, dass sie gewährt wird (Richtlinien, Abs 3): `offen`. -/
def foerderungGewaehrbar (elternbeitragEingehoben : Bool) : Wertung :=
  if elternbeitragEingehoben then .offen else .nein

/-- § 44 Abs 4 Satz 3 und 4: Beitrag einer Gemeinde in Cent. `aufwandCent`: Aufwand des Landes im Kalenderjahr;
`stundenGesamt`: alle in Tirol geleisteten Betreuungsstunden; `stundenGemeinde`: Stunden der Kinder mit Hauptwohnsitz in
der Gemeinde. `none`, wenn keine Stunde geleistet wurde oder die Gemeindestunden die Gesamtstunden übersteigen.
**Lesart:** Die Gemeindestunden sind ein Teil der in Tirol geleisteten (Satz 4 sagt ‚in Tirol‘ nicht). -/
def gemeindeBeitrag (aufwandCent : Nat) (stundenGesamt stundenGemeinde : Nat) : Option Rat :=
  if stundenGesamt = 0 || stundenGesamt < stundenGemeinde then none
  else some ((35 * (aufwandCent : Rat) / 100) / (stundenGesamt : Rat) * (stundenGemeinde : Rat))

/-- § 44 Abs 4 Satz 1 und 3: der dort genannte Gesamtbetrag aller Gemeinden, 35 v. H. des Aufwands. -/
def gesamtbetrag (aufwandCent : Nat) : Rat := 35 * (aufwandCent : Rat) / 100

/-- § 49 Abs 5: gilt eine Bewilligung als Genehmigung nach § 43? `nachJwg2002`: nach dem JWG 2002 in der Fassung LGBl.
Nr. 27/2010 erteilt. Sonst und nach dem 1. September 2010 sagt Abs 5 nichts (`offen`). -/
def altbewilligungGilt (nachJwg2002 : Bool) (erteilt : Datum) : Wertung :=
  if nachJwg2002 && Datum.le erteilt ⟨2010, 9, 1⟩ then .ja else .offen

/-- § 49 Abs 19: Ist die Risikoanalyse rechtzeitig vorgelegt? `genehmigt`: Ausstellung der Genehmigung; `aufrecht`: sie
besteht noch. `none`, wenn die Pflicht nicht trifft. Der 1. September 2024 war ein Sonntag. -/
def altanalyseRechtzeitig (genehmigt vorlage : Datum) (aufrecht : Bool) : Option Wertung :=
  if Datum.le ⟨2023, 9, 1⟩ genehmigt || !aufrecht then none
  else some (AustrianLawLean.TKBG.Errichtung.konzeptAltbestandRechtzeitig vorlage)

/-- § 43 Abs 1 am Stichtag; `none` vor `beginn43` (die frühere Fassung verlangte keine Risikoanalyse). -/
def genehmigungAm (stichtag : Datum) (betreuungGewaehrleistet : Wertung) (risikoanalyse : Bool)
    (auflageGenuegt : Wertung) : Option Wertung :=
  if Datum.lt stichtag beginn43 then none
  else some (genehmigungZuErteilen betreuungGewaehrleistet risikoanalyse auflageGenuegt)

/-- § 44 Abs 4 für das Kalenderjahr `jahr`; `none` vor 2011 (§ 51 Abs 2). -/
def gemeindeBeitragImJahr (jahr aufwandCent stundenGesamt stundenGemeinde : Nat) : Option Rat :=
  if jahr < 2011 then none else gemeindeBeitrag aufwandCent stundenGesamt stundenGemeinde

/-! ## Sätze -/

/-- Grenztage: § 43 in dieser Fassung ab 1. September 2023, der Gemeindebeitrag ab 2011. -/
theorem stichtage_43_44 :
    genehmigungAm ⟨2023, 8, 31⟩ .ja true .nein = none ∧ genehmigungAm ⟨2023, 9, 1⟩ .ja true .nein = some .ja ∧
      gemeindeBeitragImJahr 2010 100000000 100000 2000 = none ∧
      gemeindeBeitragImJahr 2011 100000000 100000 2000 = some 700000 := by
  decide +kernel

/-- Ohne Risikoanalyse und ohne abhelfende Bedingung oder Auflage besteht keine Pflicht zur Erteilung. -/
theorem ohne_risikoanalyse_nein (w : Wertung) : genehmigungZuErteilen w false .nein = .nein := by cases w <;> rfl

example : genehmigungZuErteilen .ja false .nein = .nein := ohne_risikoanalyse_nein .ja

/-- Mit Risikoanalyse entscheidet die Wertung über die Betreuung; kann eine Auflage abhelfen, ist zu erteilen. Ohne
Analyse bleibt es auch bei abhelfender Auflage `offen`. -/
theorem mit_analyse :
    genehmigungZuErteilen .ja true .nein = .ja ∧ genehmigungZuErteilen .nein true .nein = .nein ∧
      genehmigungZuErteilen .offen true .nein = .offen ∧ genehmigungZuErteilen .nein true .ja = .ja ∧
      genehmigungZuErteilen .ja false .offen = .offen ∧
      genehmigungZuErteilen .ja false .ja = .offen := by
  decide

/-- Nachsicht: Antrag, Unzumutbarkeit und keine Gefahr für das Kindeswohl, jedes ist nötig. -/
theorem nachsicht_bedingungen :
    nachsichtMoeglich true .ja .ja = .ja ∧ nachsichtMoeglich false .ja .ja = .nein ∧
      nachsichtMoeglich true .nein .ja = .nein ∧ nachsichtMoeglich true .ja .nein = .nein := by
  decide

/-- **Entzug ohne Stilllegungspflicht** (entfaltet die Definition von `entzug`): Fällt eine Voraussetzung weg, ist die Genehmigung der Tagesbetreuung zu
entziehen. Die Gegenlage bei Einrichtungen (`TKBG.Errichtung.Lage.voraussetzungWeg`) setzt zusätzlich voraus, dass die
Stilllegung nach § 14 Abs 2 nicht unverzüglich erfolgt ist. -/
theorem entzug_ohne_stilllegung (l : Lage) (h : l.voraussetzungWeg = true) : entzug l = .ja := by
  obtain ⟨weg, verei, auftrag, so, unbeh, erh⟩ := l
  subst h
  unfold entzug
  cases verei <;> cases auftrag <;> cases so <;> cases unbeh <;> cases erh <;> decide

example : entzug
    { voraussetzungWeg := true, aufsichtWiederholtVereitelt := false, auftragNichtErfuellt := false,
      soErheblich := .offen, unbehebbar := .offen, erheblichUnmittelbar := .offen } = .ja :=
  entzug_ohne_stilllegung _ rfl

/-- Ohne Tatbestand keine Entziehung; ein nicht erfüllter Auftrag braucht erhebliche Mängel. -/
theorem tagesbetreuung_entzug_grenzen :
    entzug { voraussetzungWeg := false, aufsichtWiederholtVereitelt := false, auftragNichtErfuellt := false,
             soErheblich := .ja, unbehebbar := .nein, erheblichUnmittelbar := .ja } = .nein ∧
    entzug { voraussetzungWeg := false, aufsichtWiederholtVereitelt := false, auftragNichtErfuellt := true,
             soErheblich := .nein, unbehebbar := .nein, erheblichUnmittelbar := .nein } = .nein ∧
    entzug { voraussetzungWeg := false, aufsichtWiederholtVereitelt := false, auftragNichtErfuellt := true,
             soErheblich := .ja, unbehebbar := .nein, erheblichUnmittelbar := .nein } = .ja ∧
    entzug { voraussetzungWeg := false, aufsichtWiederholtVereitelt := true, auftragNichtErfuellt := false,
             soErheblich := .nein, unbehebbar := .nein, erheblichUnmittelbar := .nein } = .ja ∧
    entzug { voraussetzungWeg := false, aufsichtWiederholtVereitelt := false, auftragNichtErfuellt := false,
             soErheblich := .nein, unbehebbar := .ja, erheblichUnmittelbar := .ja } = .ja := by
  decide

/-- Ohne Elternbeitrag keine Förderung. -/
theorem foerderung_nur_mit_beitrag : foerderungGewaehrbar false = .nein ∧ foerderungGewaehrbar true = .offen := by
  decide

/-- Beispiel: Aufwand 1 000 000 €, 100 000 Stunden, 2 000 davon von Kindern einer Gemeinde: 7 000 €. -/
theorem gemeindebeitrag_beispiel : gemeindeBeitrag 100000000 100000 2000 = some 700000 := by decide +kernel

/-- Zum Beispiel: Werden alle 100 000 Stunden von Kindern mit Hauptwohnsitz in zwei Gemeinden geleistet (30 000 und
70 000), ergeben die Beiträge zusammen den Gesamtbetrag. -/
theorem zwei_gemeinden_voll :
    (gemeindeBeitrag 100000000 100000 30000).bind (fun a =>
      (gemeindeBeitrag 100000000 100000 70000).map (fun b => a + b)) = some (gesamtbetrag 100000000) := by
  decide +kernel

/-- **Fremde Stunden bleiben beim Land:** Sind von 100 000 Stunden 10 000 von Kindern ohne Tiroler Hauptwohnsitz,
tragen die Gemeinden zusammen weniger als 35 v. H. (31,5 v. H.). -/
theorem anteil_ohne_tiroler_wohnsitz :
    (gemeindeBeitrag 100000000 100000 90000) = some 31500000 ∧ (31500000 : Rat) < gesamtbetrag 100000000 := by
  decide +kernel

/-- Keine Stunden, kein Stundensatz; mehr Gemeindestunden als gesamt ist unmöglich. -/
theorem beitrag_unmoeglich : gemeindeBeitrag 100 0 0 = none ∧ gemeindeBeitrag 100 10 11 = none := by decide +kernel

/-- § 49 Abs 5: Grenze 1. September 2010. -/
theorem altbewilligung_tagesbetreuung_grenze :
    altbewilligungGilt true ⟨2010, 9, 1⟩ = .ja ∧ altbewilligungGilt true ⟨2010, 9, 2⟩ = .offen ∧
      altbewilligungGilt false ⟨1995, 1, 1⟩ = .offen := by
  decide

/-- § 49 Abs 19: Genehmigungen ab dem 1. September 2023 und erloschene sind nicht erfasst; der Sonntag am Fristende lässt
den Montag offen. -/
theorem altanalyse_grenzen :
    altanalyseRechtzeitig ⟨2023, 8, 31⟩ ⟨2024, 9, 1⟩ true = some .ja ∧
      altanalyseRechtzeitig ⟨2023, 8, 31⟩ ⟨2024, 9, 2⟩ true = some .offen ∧
      altanalyseRechtzeitig ⟨2023, 8, 31⟩ ⟨2024, 9, 3⟩ true = some .nein ∧
      altanalyseRechtzeitig ⟨2023, 9, 1⟩ ⟨2024, 9, 1⟩ true = none ∧
      altanalyseRechtzeitig ⟨2023, 8, 31⟩ ⟨2024, 9, 1⟩ false = none := by
  decide

end AustrianLawLean.TKBG.Tagesbetreuung
