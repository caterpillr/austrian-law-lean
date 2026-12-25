import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Jagdgebiete (§§ 4 bis 7, 10, 13, 15, 16, 18)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 25. Dezember 2026. Burgenländisches Jagdgesetz 2017, StF LGBl. Nr. 24/2017,
Gesetzesnummer 20001124. Dokumentnummern: § 4 (`LBG40018892`), § 5 (`LBG40018893`), § 6 (`LBG40018894`), § 7 (`LBG40018895`),
§ 10 (`LBG40023477`, seit 12. 3. 2021), § 13 (`LBG40018901`), § 15 (`LBG40018903`), § 16 (`LBG40018904`), § 18 (`LBG40018906`),
§ 170 (`LBG40026698`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 4 Abs 1 (Auszug):** „Die Befugnis zur Eigenjagd, das ist die grundsätzliche freie Verfügung über die Form der Ausübung eines
  Jagdrechtes, steht der Eigentümerin oder dem Eigentümer einer zusammenhängenden Jagdfläche von mindestens 300 ha zu, welche eine für die
  zweckmäßige Ausübung der Jagd geeignete Gestaltung und insbesondere Breite besitzt (Eigenjagdgebiet).“
* **§ 4 Abs 2 (Auszug):** „[…] vorausgesetzt, dass in der Zwischenzeit nicht wesentliche Teile der Jagdfläche veräußert worden sind und
  die Restfläche samt den etwa in der Zwischenzeit von der Eigentümerin oder dem Eigentümer erworbenen Grundstücken das Mindestausmaß von
  115 ha Jagdfläche erreicht.“
* **§ 5 Abs 1:** „Der jagdrechtliche Zusammenhang von Grundstücken ist gegeben, wenn sie auch nur in einem Punkt zusammenstoßen.“
* **§ 7 Abs 1:** „Entsteht erst im Laufe der Jagdperiode ein neues Eigenjagdgebiet im Sinne des § 4, so tritt die Befugnis zur Eigenjagd
  auf diesem Gebiet erst mit der nächsten Jagdperiode ein, wenn es gemäß § 13 angemeldet und als Eigenjagdgebiet festgestellt wurde.“
* **§ 10 Abs 5 (Satz 1, Auszug):** „Es dürfen jährlich ausschließlich von 1. Oktober bis 31. Jänner, maximal an fünf Tagen und nach
  Bewilligung durch die Bezirksverwaltungsbehörde […] Jagden auf bewegtes Wild in umfriedeten Eigenjagdgebieten abgehalten werden.“
* **§ 13 Abs 2 (Satz 1):** „Grundeigentümerinnen oder Grundeigentümer haben ihren Anspruch auf Anerkennung der Befugnis zur Eigenjagd
  (§§ 4 und 10 Abs. 3) für die kommende Jagdperiode binnen sechs Wochen nach dem 1. Jänner des vorletzten Jagdjahres der laufenden
  Jagdperiode anzumelden.“
* **§ 15 Abs 3 (Auszug):** „[…] doch darf die Fläche keines dieser selbständigen Genossenschaftsjagdgebiete weniger als 500 ha betragen.“
* **§ 16 Abs 4:** „Würde durch die Ausübung des Vorpachtrechtes gemäß Abs. 3 das Genossenschaftsjagdgebiet unter 115 ha Jagdfläche
  sinken, so kann das Vorpachtrecht nicht beansprucht werden.“
* **§ 18 Abs 2 (Satz 3):** „Hiedurch darf das Flächenausmaß keines der betroffenen Jagdgebiete unter 115 ha Jagdfläche sinken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2017 in Kraft (§ 170 Abs 1), § 12 Abs 1 (Jagdperiode von neun Jahren) erst am 1. Februar 2023 (§ 170 Abs 2).
§ 10 steht im RIS in der Fassung seit 12. März 2021, die übrigen Bestimmungen seit 1. Mai 2017. `eigenjagd` und `bewegungsjagdZulaessig`
nehmen den Tag als Eingabe und geben davor `none`. Die Jagdperioden 2032 bis 2040 und 2041 bis 2049 nennt § 166 Abs 3.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Bgld 2017“ insgesamt 24 Treffer, keiner zu §§ 4 bis 7, 10, 13, 15, 16 oder 18;
„JagdG Bgld 2017 §4“ 0 Treffer. „§170“ 4 Treffer:
* **VwGH Ra 2025/03/0050** (25. 6. 2025, ECLI:AT:VWGH:2025:RA2025030050.L02): § 170 Abs 3a ordnet »die Auflassung aller noch bestehenden
  umfriedeten Eigenjagdgebiete zum 1. Februar 2023 ohne jede Bedingung oder Einschränkung an«. § 10 Abs 5 steht dennoch weiter im Gesetz.

## Befunde

* **Die alte Eigenjagd überlebt bis 115 ha (`bestandsschutz_grenze`):** Neu braucht es 300 ha, wer in der abgelaufenen Jagdperiode
  anerkannt war, behält die Befugnis ab 115 ha, wenn keine wesentlichen Teile veräußert wurden.
* **Ein Punkt genügt (`punkt_genuegt`), eine durchschneidende Straße unterbricht nicht; ihr Längenzug durch fremde Gründe
  verbindet dagegen nie (`fremder_strassenzug_verbindet_nicht`).**
* **Die Bewegungsjagd im umfriedeten Gebiet läuft leer (`bewegungsjagd_grenzen`):** § 10 Abs 5 regelt sie, § 170 Abs 3a hat die Gebiete
  seit 1. Februar 2023 aufgelassen.
* **Zählung der sechs Wochen (`anmeldung_grenzen`):** Für die Jagdperiode bis Ende 2031 ist die Anmeldung bis 12. Februar 2030 sicher
  rechtzeitig.

## Nicht modelliert

* § 4 Abs 4 (Gegenseitigkeit mit Niederösterreich und Steiermark, nur als `offen`), § 10 Abs 3, § 13 Abs 5, § 18 Abs 4, § 19, § 4 Abs 1 Satz 4 (ungeteilter Besitz), § 5 Abs 3 letzte Sätze (Inseln,
  Fallwild), § 6 Abs 2 Sätze 1 bis 3 (Antrag des Jagdausschusses, Pachtbetrag), § 7 Abs 3 Satz 2 (Prüfung der Pachtzinsminderung), § 11 Abs 3 (aufgelassenes Wildgehege), § 15 Abs 2 (Pflicht zur
  Vereinigung unter 115 ha).
* § 10 Abs 1, 2, 4 und 6 bis 11 (Wildgehege, Aufzeichnungen, Zugänge, Auflassung), § 13 außer der Anmeldefrist, § 15 Abs 1 (Ermessen),
  § 16 Abs 5 bis 8, § 18 Abs 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 18 Burgenländisches Jagdgesetz 2017: Eigenjagd ab 300 ha mit Bestandsschutz ab 115 ha, Zusammenhang, Anmeldefrist, Bewegungsjagden im Gatter, Grenzen für Zerlegung, Vorpacht und Abrundung | `bestandsschutz_grenze`, `fremder_strassenzug_verbindet_nicht`, `anmeldung_grenzen`

namespace AustrianLawLean.BgldJagdG.Jagdgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 170 Abs 1: Inkrafttreten. -/
def inKraft : Datum := ⟨2017, 5, 1⟩

/-- Ein Eigenjagdanspruch (§ 4 Abs 1 und 2). Die Fläche ist die Jagdfläche, also ohne ruhende Flächen (§ 4 Abs 5), in Quadratmetern,
    wie sie für die Feststellung der laufenden Periode maßgeblich ist; eine Verkleinerung danach behandelt `teilung`. -/
structure Anspruch where
  jagdflaeche : Nat
  zusammenhaengend : Bool
  /-- § 4 Abs 1: für die zweckmäßige Jagdausübung geeignete Gestaltung und Breite (Wertung). -/
  gestaltungGeeignet : Wertung
  /-- § 4 Abs 2: In der abgelaufenen Jagdperiode war das Eigenjagdrecht anerkannt (die Fläche kann damals größer gewesen sein). -/
  warAnerkannt : Bool
  /-- § 4 Abs 2: seither wesentliche Teile veräußert (Wertung; Zusammenlegung und Flurbereinigung zählen nach Abs 3 nicht). -/
  wesentlichVeraeussert : Wertung
  /-- § 13 Abs 4 und § 7 Abs 1: für die laufende Jagdperiode angemeldet und als Eigenjagdgebiet festgestellt. -/
  festgestellt : Bool
  /-- § 4 Abs 4: hängt an der Landesgrenze mit einer eigenen Eigenjagd in Niederösterreich oder der Steiermark zusammen. -/
  anDerLandesgrenze : Bool

/-- § 4 Abs 1, 2 und 4 mit § 7 Abs 1 und § 13 Abs 4: besteht die Befugnis zur Eigenjagd am Tag `am`? Ohne Feststellung für die laufende
    Jagdperiode nicht. Reicht die Fläche nicht, hängt sie aber an der Landesgrenze an einer Eigenjagd, bleibt es `offen` (§ 4 Abs 4
    hängt am Recht des Nachbarlandes, nicht modelliert). Vor dem 1. Februar 2023 bestanden umfriedete Eigenjagdgebiete ohne
    Mindestfläche (§ 10 Abs 3): Dort ist ein Nein wegen der Fläche nur `offen`. `none` vor Inkrafttreten. -/
def eigenjagd (am : Datum) (a : Anspruch) : Option Wertung :=
  if Datum.lt am inKraft then none
  else if !a.zusammenhaengend || !a.festgestellt then some nein
  else if 3000000 ≤ a.jagdflaeche then some a.gestaltungGeeignet
  else
    let alt := if a.warAnerkannt && decide (1150000 ≤ a.jagdflaeche) then
      und (nicht a.wesentlichVeraeussert) a.gestaltungGeeignet else nein
    let ergebnis := if a.anDerLandesgrenze then oder alt offen else alt
    some (if Datum.lt am ⟨2023, 2, 1⟩ then oder ergebnis offen else ergebnis)

/-- § 5: wie zwei Teile einer Fläche verbunden sind. -/
inductive Verbindung where
  /-- Abs 1: Sie stoßen in mindestens einem Punkt zusammen. -/
  | punkt
  /-- Abs 2: nur durch den Längenzug von Grundstücken zwischen fremden Gründen; `ruht`: auf diesen ruht die Jagd. -/
  | laengenzug (ruht : Bool)
  /-- Abs 3: nur durch den durch fremde Grundstücke führenden Längenzug von Weg, Straße, Bahn oder Wasserlauf. -/
  | strasseOderGewaesser
  /-- Abs 3: Weg, Straße, Bahn oder Wasserlauf durchschneidet die Grundfläche. -/
  | durchschnitten
  deriving DecidableEq, Repr

/-- § 5: stellt die Verbindung den Zusammenhang für ein Eigenjagdgebiet her? -/
def stelltZusammenhangHer : Verbindung → Bool
  | .punkt => true
  | .laengenzug ruht => !ruht
  | .strasseOderGewaesser => false
  | .durchschnitten => true

/-- § 6 Abs 1 und 2 Satz 4: Schicksal eines Teils bei Teilung im Lauf der Jagdperiode. -/
inductive Teilschicksal where
  /-- Abs 1: entspricht noch § 4 Abs 1, Eigenjagd bleibt. -/
  | bleibtEigenjagd
  /-- Abs 2: auf Antrag des Jagdausschusses für den Rest der Periode zur Genossenschaftsjagd. -/
  | aufAntrag
  /-- Abs 2 letzter Satz: ohne Antrag, unter 115 ha, fällt mit dem nächsten Jagdjahr zu. -/
  | faelltZu
  /-- Kein Antrag, mindestens 115 ha, aber nicht mehr § 4 Abs 1: der Text sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6: `erfuellt`: der Teil entspricht noch § 4 Abs 1; `antrag`: Antrag des Jagdausschusses mit Zustimmung des Pächters. -/
def teilung (erfuellt antrag : Bool) (flaeche : Nat) : Teilschicksal :=
  if erfuellt then .bleibtEigenjagd
  else if antrag then .aufAntrag
  else if flaeche < 1150000 then .faelltZu
  else .nichtGeregelt

/-- § 7 Abs 2 und 3: Die Erweiterung in der laufenden Periode setzt Antrag und voraus, dass die Genossenschaftsjagd mindestens 115 ha
    behält; die Zustimmungen nach Abs 2 Z 2 ändern nach Abs 3 nichts am Ergebnis, nur am Pachtbetrag. -/
def erweiterung (antrag : Bool) (restGenossenschaft : Nat) : Bool := antrag && decide (1150000 ≤ restGenossenschaft)

/-- § 13 Abs 2: rechtzeitig angemeldet am `tag` für die Jagdperiode, die auf die am 31. Dezember `periodenende` endende folgt? Jagdjahr ist
    das Kalenderjahr (§ 12 Abs 2), das vorletzte ist also `periodenende - 1`. Sechs Wochen ab dem 1. Jänner enden am 12. Februar; ob sich
    ein freier Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb verschiebt, ist offen. Vor dem 1. Jänner sagt der Text nichts (`offen`). -/
def anmeldung (periodenende : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨periodenende - 1, 1, 1⟩ then offen
  else rechtzeitigAvgOderArt5 ⟨periodenende - 1, 2, 12⟩ tag

/-- § 10 Abs 5 Satz 1 mit § 170 Abs 3a: Zulässigkeit einer Jagd auf bewegtes Wild im umfriedeten Eigenjagdgebiet am `tag`, wenn im
    Jagdjahr schon `tage` Jagdtage waren. Ab dem 1. Februar 2023 sind diese Gebiete von Gesetzes wegen aufgelassen (VwGH Ra 2025/03/0050),
    also `false`. `none` vor der Fassung vom 12. März 2021. -/
def bewegungsjagdZulaessig (tag : Datum) (bewilligt : Bool) (tage : Nat) : Option Bool :=
  if Datum.lt tag ⟨2021, 3, 12⟩ then none
  else some (Datum.lt tag ⟨2023, 2, 1⟩ && bewilligt && (decide (10 ≤ tag.monat) || decide (tag.monat = 1)) && decide (tage < 5))

/-- § 15 Abs 3: Bei der Zerlegung eines Genossenschaftsjagdgebietes darf keiner der Teile unter 500 ha haben. -/
def zerlegungFlaechenZulaessig (teile : List Nat) : Bool := teile.all (fun t => decide (5000000 ≤ t))

/-- § 16 Abs 3 und 4: Kann das Vorpachtrecht am Einschluss beansprucht werden? `teil`: Jagdfläche des eingeschlossenen Teils,
    `genossenschaft`: Jagdfläche des Genossenschaftsjagdgebiets samt Teil, `umschlossen`: die Gestaltung der Umschließung nach Abs 3. -/
def vorpacht (teil genossenschaft : Nat) (umschlossen : Wertung) : Wertung :=
  und (ofBool (decide (teil < 1150000) && decide (teil + 1150000 ≤ genossenschaft))) umschlossen

/-- § 18 Abs 2 Satz 3: die Flächengrenze nach einer Abrundung; die übrigen Voraussetzungen des Abs 2 prüft die Funktion nicht. -/
def abrundungFlaechenZulaessig (danach : List Nat) : Bool := danach.all (fun t => decide (1150000 ≤ t))

/-! ## Sätze -/

/-- § 4 Abs 1: Neu genau ab 300 ha. -/
theorem neu_dreihundert :
    eigenjagd ⟨2026, 12, 25⟩ ⟨3000000, true, ja, false, nein, true, false⟩ = some ja ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨2999999, true, ja, false, nein, true, false⟩ = some nein ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨3000000, true, ja, false, nein, false, false⟩ = some nein ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1000000, true, ja, false, nein, true, true⟩ = some offen := by decide

/-- § 4 Abs 2: Mit früherer Anerkennung genügen 115 ha, wenn die Fläche geeignet gestaltet ist und nichts Wesentliches veräußert wurde; ein
    Quadratmeter weniger, eine ungeeignete Gestaltung oder eine wesentliche Veräußerung nimmt die Befugnis. -/
theorem bestandsschutz_grenze :
    eigenjagd ⟨2026, 12, 25⟩ ⟨1150000, true, ja, true, nein, true, false⟩ = some ja ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1149999, true, ja, true, nein, true, false⟩ = some nein ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1150000, true, nein, true, nein, true, false⟩ = some nein ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1150000, true, ja, true, ja, true, false⟩ = some nein := by decide

/-- § 4 Abs 1: Ohne Zusammenhang gibt es nie eine Eigenjagd, gleich wie groß die Fläche ist. -/
theorem ohne_zusammenhang_nie (am : Datum) (a : Anspruch) (h : a.zusammenhaengend = false) (hd : Datum.lt am inKraft = false) :
    eigenjagd am a = some nein := by
  simp [eigenjagd, h, hd]

/-- § 170 Abs 1: Am 30. April 2017 keine Antwort, am 1. Mai schon. -/
theorem bgld_gebiet_vor_inkrafttreten :
    eigenjagd ⟨2017, 4, 30⟩ ⟨3000000, true, ja, false, nein, true, false⟩ = none ∧
    eigenjagd ⟨2017, 5, 1⟩ ⟨3000000, true, offen, false, nein, true, false⟩ = some offen ∧
    eigenjagd ⟨2023, 1, 31⟩ ⟨1000000, true, ja, false, nein, true, false⟩ = some offen ∧
    eigenjagd ⟨2023, 2, 1⟩ ⟨1000000, true, ja, false, nein, true, false⟩ = some nein := by decide

/-- § 5 Abs 1: Ein Punkt stellt den Zusammenhang her; der Längenzug nur, wenn dort die Jagd nicht ruht. -/
theorem punkt_genuegt :
    stelltZusammenhangHer .punkt = true ∧ stelltZusammenhangHer (.laengenzug false) = true ∧
    stelltZusammenhangHer (.laengenzug true) = false ∧ stelltZusammenhangHer .durchschnitten = true := by decide

/-- § 5 Abs 3: Der Längenzug einer Straße oder eines Gewässers stellt den Zusammenhang nicht her (ausgewiesen: entfaltet die Definition). -/
theorem fremder_strassenzug_verbindet_nicht : stelltZusammenhangHer .strasseOderGewaesser = false := rfl

/-- § 6: die vier Fälle; 115 ha ist die Grenze für das Zufallen. -/
theorem bgld_teilung_faelle :
    teilung true false 100 = .bleibtEigenjagd ∧ teilung false true 2000000 = .aufAntrag ∧
    teilung false false 1149999 = .faelltZu ∧ teilung false false 1150000 = .nichtGeregelt := by decide

/-- § 7 Abs 2 Z 1: 115 ha müssen der Genossenschaftsjagd bleiben; ohne Antrag geschieht nichts. -/
theorem erweiterung_grenze :
    erweiterung true 1150000 = true ∧ erweiterung true 1149999 = false ∧ erweiterung false 5000000 = false := by decide

/-- § 13 Abs 2: Für die Jagdperiode bis 31. 12. 2031: 12. Februar 2030 rechtzeitig, 13. Februar 2030 nicht (ein Mittwoch), der 31.
    Dezember 2029 ist nicht geregelt. -/
theorem anmeldung_grenzen :
    anmeldung 2031 ⟨2030, 2, 12⟩ = ja ∧ anmeldung 2031 ⟨2030, 2, 13⟩ = nein ∧ anmeldung 2031 ⟨2029, 12, 31⟩ = offen := by
  decide +kernel

/-- § 10 Abs 5 vor der Auflassung: 1. Oktober und 31. Jänner zulässig, 30. September nicht, höchstens fünf Tage (je Jagdjahr, Lesart zu
    „jährlich“), nie ohne Bewilligung; ab dem 1. Februar 2023 nie (§ 170 Abs 3a). -/
theorem bewegungsjagd_grenzen :
    bewegungsjagdZulaessig ⟨2021, 10, 1⟩ true 0 = some true ∧ bewegungsjagdZulaessig ⟨2023, 1, 31⟩ true 4 = some true ∧
    bewegungsjagdZulaessig ⟨2021, 9, 30⟩ true 0 = some false ∧ bewegungsjagdZulaessig ⟨2023, 2, 1⟩ true 0 = some false ∧
    bewegungsjagdZulaessig ⟨2026, 11, 1⟩ true 0 = some false ∧ bewegungsjagdZulaessig ⟨2021, 11, 1⟩ true 5 = some false ∧
    bewegungsjagdZulaessig ⟨2021, 11, 1⟩ false 0 = some false ∧ bewegungsjagdZulaessig ⟨2021, 3, 11⟩ true 0 = none := by decide

/-- § 15 Abs 3, § 16 Abs 4, § 18 Abs 2: die Flächengrenzen auf beiden Seiten. -/
theorem flaechengrenzen :
    zerlegungFlaechenZulaessig [5000000, 6000000] = true ∧ zerlegungFlaechenZulaessig [5000000, 4999999] = false ∧
    vorpacht 1149999 2299999 ja = ja ∧ vorpacht 1149999 2299998 ja = nein ∧ vorpacht 1150000 9000000 ja = nein ∧
    abrundungFlaechenZulaessig [1150000, 2000000] = true ∧ abrundungFlaechenZulaessig [1149999, 2000000] = false := by decide

end AustrianLawLean.BgldJagdG.Jagdgebiet
