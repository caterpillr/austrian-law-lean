import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.GGG.TarifBetraege

/-!
# Eintragungsgebühr im Grundbuch (GGG Tarifpost 9 lit b, §§ 26, 26a)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Gerichtsgebührengesetz (Gesetzesnummer
10002667). § 26 Art 1 (`NOR40232522`), § 26a Art 1 (`NOR40243698`); die Tarifposten stehen im RIS im
Dokument zu Art 1 § 32 (`NOR40280379`, gültig ab 1. Oktober 2026 bis 31. Dezember 2033).

Zitate:
* **Tarifpost 9 lit b GGG:** „b) Eintragungen in das Grundbuch (Landtafel, Eisenbahnbuch, Bergbuch),
  und zwar: 1. Eintragungen (Einverleibungen) zum Erwerb des Eigentums und des Baurechtes, vom Wert
  des Rechtes 1,1 vH“; „4. Eintragungen zum Erwerb des Pfandrechtes (Ausnahme Z 6), vom Wert des
  Rechtes 1,2 vH 5. Anmerkungen der Rangordnung der beabsichtigten Verpfändung, vom Wert des Rechtes
  6 vT“.
* **§ 26 Abs 1 GGG:** „Die Eintragungsgebühr ist bei der Eintragung des Eigentumsrechts und des
  Baurechts – ausgenommen in den Fällen der Vormerkung – sowie bei der Anmerkung der Rechtfertigung
  der Vormerkung zum Erwerb des Eigentums und des Baurechts vom Wert des jeweils einzutragenden
  Rechts zu berechnen. Der Wert wird durch den Preis bestimmt, der im gewöhnlichen Geschäftsverkehr
  bei einer Veräußerung üblicherweise zu erzielen wäre.“
* **§ 26 Abs 3 Z 1 GGG:** „Soweit keine außergewöhnlichen Verhältnisse vorliegen, die offensichtlich
  Einfluss auf die Gegenleistung gehabt haben, ist bei den nachstehend angeführten Erwerbsvorgängen
  der Wert der Gegenleistung als Bemessungsgrundlage heranzuziehen, 1. bei einem Kauf der Kaufpreis
  zuzüglich der vom Käufer übernommenen sonstigen Leistungen und der dem Verkäufer vorbehaltenen
  Nutzungen,“
* **§ 26 Abs 5 GGG:** „Bei der Eintragung zum Erwerb eines Pfandrechtes und bei der Anmerkung der
  Rangordnung für eine beabsichtigte Verpfändung bestimmt sich der Wert nach dem Nennbetrag
  (Höchstbetrag, § 14 Abs. 2 GBG 1955) der Forderung einschließlich der Nebengebührensicherstellung.“
* **§ 26a Abs 1 Z 1 GGG:** „Abweichend von § 26 ist für die Bemessung der Eintragungsgebühr bei den
  nachstehend angeführten begünstigten Erwerbsvorgängen der dreifache Einheitswert, maximal jedoch
  30% des Werts des einzutragenden Rechts (§ 26 Abs. 1), heranzuziehen: 1. bei Übertragung einer
  Liegenschaft an den Ehegatten oder eingetragenen Partner während aufrechter Ehe (Partnerschaft)
  oder im Zusammenhang mit der Auflösung der Ehe (Partnerschaft), an den Lebensgefährten, sofern die
  Lebensgefährten einen gemeinsamen Hauptwohnsitz haben oder hatten, an einen Verwandten oder
  Verschwägerten in gerader Linie, an ein Stief-, Wahl- oder Pflegekind oder deren Kinder, Ehegatten
  oder eingetragenen Partner, oder an Geschwister, Nichten oder Neffen des Überträgers;“

* **§ 6 Abs 2 GGG:** „Nicht in vollen Euro bestehende Bemessungsgrundlagen sowie die Hundertsatz- und Tausendsatzgebühren sind
  auf den nächsthöheren Eurobetrag aufzurunden.“ (`NOR40177049`)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Erwerb durch Einantwortung (VwGH 28. 9. 2016, Ro 2015/16/0036; VwGH 11. 9. 2018, Ro 2018/16/0019):**
  Der Erwerb des Eigentums durch eine nach § 26a Abs 1 Z 1 begünstigte Person durch Einantwortung, „ohne
  Dazwischentreten der Verlassenschaft“, ist ein begünstigter Erwerbsvorgang; „mit der Einantwortung tritt
  der Erbe eo ipso die Universalsukzession nach dem Erblasser (Verstorbenen) und nicht nach der
  Verlassenschaft an“ (Ro 2018/16/0019, Rz 15). Überträgt dagegen die Verlassenschaft vor der Einantwortung
  selbst (etwa in eine von den Erben gegründete Gesellschaft), ist schon der erste Schritt vom Verstorbenen
  auf die Verlassenschaft nicht begünstigt und mit ihm die ganze Kette nicht (Rz 16; ebenso die
  GGG-Richtlinie TP 9 des BMJ, GZ 2024-0.840.936, Rz 54). In einer Kette muss jeder Erwerbsvorgang für sich
  begünstigt sein (VwGH Ro 2015/16/0036, Rechtssatz).
* **Erwerb unmittelbar durch den Tod (GGG-Richtlinie TP 9, Rz 30 und 31, Erlass, keine Rechtsprechung):**
  „Liegenschaftsübertragungen, die unmittelbar durch den Tod des Stiefelternteils bewirkt werden (Erbschaft,
  Vermächtnis und Schenkung auf den Todesfall), erfolgen noch im Familienverband des § 26a GGG.“ Erwirbt das
  Stiefkind dagegen ein Grundstück aus der Verlassenschaft (Rz 31), war das Verhältnis schon aufgelöst. Für
  den überlebenden Ehegatten („während aufrechter Ehe“) sagt die Richtlinie das nicht ausdrücklich; das
  Modell überträgt die Überlegung (Ehe und Schwägerschaft enden beide mit dem Tod) und nimmt ihn beim Erbfall
  als begünstigt an. Die Annahme für das Stiefkind ist **gestützt nur auf eine Auslegungsquelle** (Richtlinie ohne Rang,
  `Grundlagen.Auslegungsquellen`), die für den überlebenden Ehegatten nur auf deren Übertragung.

## Befunde

* **1,1 Prozent für das Eigentum, 1,2 Prozent für die Hypothek (`pfandrecht_teurer_als_eigentum`):**
  Bei gleichem Wert kostet die Eintragung des Pfandrechts nie weniger als die des Eigentums, ab einem
  Wert von 916,01 Euro immer mehr. Darunter sind die auf volle Euro aufgerundeten Gebühren oft gleich (zuletzt bei
  916 Euro, je 11 Euro), manchmal schon mehr (bei 900 Euro: 10 gegen 11 Euro). Der Wert des
  Pfandrechts ist der Nennbetrag samt Nebengebührensicherstellung (§ 26 Abs 5), also oft mehr als der
  Kredit selbst.
* **Familie zahlt nach dem dreifachen Einheitswert (`beguenstigt_nie_teurer`):** Bei begünstigten
  Erwerben nach § 26a Abs 1 Z 1 ist die Bemessungsgrundlage nie höher als im Normalfall; sie ist
  höchstens 30 Prozent des Werts (im Modell auf ganze Cent abgerundet, die Gebühr rundet danach nach § 6 Abs 2 auf).
* **Monotonie (`eigentumsgebuehr_monoton`):** Ohne Begünstigung macht ein höherer Wert die Gebühr nie
  kleiner.

**Rundung:** Bemessungsgrundlage und Hundertsatzgebühr werden nach § 6 Abs 2 auf volle Euro aufgerundet
(`TarifBetraege.anteil`). Die Gebühr nach Z 1 ist die einzige Eintragungsgebühr, die der Käufer für das Eigentum
zahlt; Eingabengebühr (lit a) und Abfragegebühren (lit d, e) sind nicht modelliert.

## Nicht modelliert

Vormerkung des Eigentums (Z 2, fester Betrag), Rechtfertigung (Z 3 ist wie Z 1 zu berechnen, aber
hier nicht eigens aufgeführt), Eingabengebühr (lit a), Abfragen (lit d, e), Ermäßigung bei
Abbuchung und Einziehung (Anm 6), Simultanhypothek (Anm 7), Gebührenbefreiungen (Anm 12), die
Begünstigung für Umgründungen (§ 26a Abs 1 Z 2), Wertbegründung durch die Partei und Ordnungsstrafe
(§ 26 Abs 2 und 4), mehrere Berechtigte (§ 26 Abs 6 und 7), Baurecht. Die Geltendmachung der Ermäßigung
(§ 26a Abs 2: rechtzeitige Erklärung, Vorstellung als spätester Zeitpunkt ab 1. 5. 2022) und die Kette über die
Verlassenschaft beim Erwerb von Todes wegen stehen in `GGG/ErwerbVonTodesWegen`; hier gilt die Ermäßigung als
verlangt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: TP 9 lit b, §§ 26, 26a GGG | `pfandrecht_teurer_als_eigentum`, `beguenstigt_nie_teurer`, `eigentumsgebuehr_monoton`

namespace AustrianLawLean.GGG.Eintragungsgebuehr

/-- Das Verhältnis zwischen dem Vorberechtigten und dem Erwerber nach § 26a Abs 1 Z 1 (der
    „Personenkreis“, auf den auch das GrEStG verweist). -/
inductive Verhaeltnis where
  /-- Ehegatte oder eingetragener Partner; `true`: während aufrechter Ehe (Partnerschaft) oder
      im Zusammenhang mit deren Auflösung. -/
  | ehegatte (aufrechtOderAufloesung : Bool)
  /-- Lebensgefährte; `true`: sie haben oder hatten einen gemeinsamen Hauptwohnsitz. -/
  | lebensgefaehrte (gemeinsamerHauptwohnsitz : Bool)
  /-- Verwandter oder Verschwägerter in gerader Linie (Eltern, Kinder, Enkel, Schwiegerkinder u. a.). -/
  | geradeLinie
  /-- Stief-, Wahl- oder Pflegekind oder deren Kinder, Ehegatten oder eingetragene Partner. -/
  | stiefWahlPflegekind
  /-- Geschwister, Nichten oder Neffen des Überträgers. -/
  | geschwisterNichteNeffe
  /-- Alle anderen Personen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 26a Abs 1 Z 1: Gehört der Erwerber zum begünstigten Personenkreis? -/
def beguenstigt : Verhaeltnis → Bool
  | .ehegatte b => b
  | .lebensgefaehrte b => b
  | .geradeLinie => true
  | .stiefWahlPflegekind => true
  | .geschwisterNichteNeffe => true
  | .sonstige => false

/-- § 26 Abs 3 Z 1: Wert bei einem Kauf (in Cent): Kaufpreis zuzüglich der vom Käufer übernommenen
    sonstigen Leistungen und der dem Verkäufer vorbehaltenen Nutzungen. -/
def wertKauf (kaufpreis uebernommeneLeistungen vorbehalteneNutzungen : Nat) : Nat :=
  kaufpreis + uebernommeneLeistungen + vorbehalteneNutzungen

/-- § 26 Abs 5: Wert beim Pfandrecht: Nennbetrag der Forderung einschließlich der
    Nebengebührensicherstellung (Cent). -/
def wertPfandrecht (nennbetrag nebengebuehrensicherstellung : Nat) : Nat :=
  nennbetrag + nebengebuehrensicherstellung

/-- Bemessungsgrundlage (Cent) für das Eigentum: der Wert des Rechts (§ 26 Abs 1); bei begünstigtem
    Erwerb der dreifache Einheitswert, höchstens aber 30 Prozent des Werts (§ 26a Abs 1). -/
def bemessung (wert dreifacherEinheitswert : Nat) (beguenstigt : Bool) : Nat :=
  if beguenstigt then min dreifacherEinheitswert (wert * 30 / 100) else wert

/-- Tarifpost 9 lit b Z 1: Einverleibung des Eigentums, 1,1 vH der Bemessungsgrundlage (Cent). -/
def eigentum (bemessungsgrundlage : Nat) : Nat := TarifBetraege.anteil bemessungsgrundlage 11 1000

/-- Tarifpost 9 lit b Z 4: Einverleibung eines Pfandrechts, 1,2 vH des Werts (Cent). -/
def pfandrecht (wert : Nat) : Nat := TarifBetraege.anteil wert 12 1000

/-- Tarifpost 9 lit b Z 5: Anmerkung der Rangordnung der beabsichtigten Verpfändung, 6 vT des Werts
    (Cent). -/
def rangordnungVerpfaendung (wert : Nat) : Nat := TarifBetraege.anteil wert 6 1000

/-- Befund (§ 26a Abs 1): Die Bemessungsgrundlage ist nie höher als der Wert, und bei begünstigtem
    Erwerb höchstens 30 Prozent des Werts (im Modell auf ganze Cent abgerundet). -/
theorem beguenstigt_nie_teurer (wert ew : Nat) (b : Bool) :
    bemessung wert ew b ≤ wert ∧ bemessung wert ew true ≤ wert * 30 / 100 := by
  refine ⟨?_, Nat.min_le_right _ _⟩
  unfold bemessung
  split
  · have : wert * 30 / 100 ≤ wert := by omega
    exact Nat.le_trans (Nat.min_le_right _ _) this
  · exact Nat.le_refl _

/-- Befund: Ein höherer Wert macht die Eigentumsgebühr nie kleiner (ohne Begünstigung). -/
theorem eigentumsgebuehr_monoton (w1 w2 : Nat) (h : w1 ≤ w2) :
    eigentum (bemessung w1 0 false) ≤ eigentum (bemessung w2 0 false) := by
  simp only [bemessung, Bool.false_eq_true, ite_false, eigentum, TarifBetraege.anteil]
  omega

/-- Befund (Tarifpost 9 lit b Z 1 gegen Z 4): Bei gleichem Wert kostet die Eintragung des
    Pfandrechts nie weniger als die des Eigentums, ab einem Wert von 91 601 Cent (916,01 Euro) echt
    mehr. Bei 916 Euro sind beide 11 Euro, bei 900 Euro 10 gegen 11 Euro. -/
theorem pfandrecht_teurer_als_eigentum (w : Nat) :
    eigentum w ≤ pfandrecht w ∧ (91601 ≤ w → eigentum w < pfandrecht w) := by
  simp only [eigentum, pfandrecht, TarifBetraege.anteil]
  omega

/-- Grenzfälle zu `pfandrecht_teurer_als_eigentum`: bei 916 Euro gleich, bei 916,01 Euro erstmals
    dauerhaft teurer; bei 900 Euro schon 10 gegen 11 Euro. -/
theorem pfandrecht_grenzfaelle :
    eigentum 91600 = pfandrecht 91600 ∧ eigentum 91601 < pfandrecht 91601 ∧
    eigentum 90000 = 1000 ∧ pfandrecht 90000 = 1100 := by
  decide

/-- Nicht-Leerheit: Kauf um 300 000 Euro: 1,1 vH sind 3 300 Euro; Pfandrecht über 240 000 Euro
    plus 60 000 Euro Nebengebührensicherstellung: 1,2 vH sind 3 600 Euro; Anmerkung der
    Rangordnung für dieselbe Pfandsumme: 6 vT sind 1 800 Euro. Schenkung eines Hauses im Wert
    von 400 000 Euro an die Tochter (Einheitswert 30 000 Euro): Bemessung 90 000 Euro statt
    400 000 Euro (30 vH wären 120 000), Gebühr 990 Euro. Der Käufer als Fremder zahlt 1,1 vH
    des vollen Werts. -/
theorem beispiel_gebuehren :
    eigentum (bemessung (wertKauf 30000000 0 0) 0 false) = 330000 ∧
    pfandrecht (wertPfandrecht 24000000 6000000) = 360000 ∧
    rangordnungVerpfaendung (wertPfandrecht 24000000 6000000) = 180000 ∧
    beguenstigt .geradeLinie = true ∧ beguenstigt .sonstige = false ∧
    bemessung 40000000 9000000 (beguenstigt .geradeLinie) = 9000000 ∧
    eigentum (bemessung 40000000 9000000 (beguenstigt .geradeLinie)) = 99000 ∧
    eigentum (bemessung 40000000 9000000 (beguenstigt .sonstige)) = 440000 := by
  decide

/-- Beispiele zum Personenkreis: Ehegatten nur während aufrechter Ehe oder bei Auflösung, Lebensgefährten
    nur mit gemeinsamem Hauptwohnsitz; die Wertgrenze von 30 vH greift bei kleinem Wert. -/
example : beguenstigt (.ehegatte true) = true ∧ beguenstigt (.ehegatte false) = false ∧
    beguenstigt (.lebensgefaehrte true) = true ∧ beguenstigt (.lebensgefaehrte false) = false ∧
    beguenstigt .stiefWahlPflegekind = true ∧ beguenstigt .geschwisterNichteNeffe = true ∧
    bemessung 10000000 9000000 true = 3000000 := by
  decide

example : wertKauf 30000000 2000000 1000000 = 33000000 := by decide

end AustrianLawLean.GGG.Eintragungsgebuehr
