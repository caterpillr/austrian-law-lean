import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Jagderlaubnis, Beizjagd und Jagdschutzorgane (§§ 66, 67, 70 bis 77)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 28. Dezember 2026. Burgenländisches Jagdgesetz 2017, StF LGBl. Nr. 24/2017,
Gesetzesnummer 20001124. Dokumentnummern: § 66 (`LBG40018954`), § 67 (`LBG40024662`, seit 1. 10. 2022), § 70 (`LBG40026687`, seit
4. 7. 2024), § 71 (`LBG40018959`), § 72 (`LBG40018960`), § 73 (`LBG40024664`, seit 1. 10. 2022), § 74 (`LBG40024665`, seit 1. 10. 2022;
Abs 1 gleich in `LBG40023396`, seit 27. 2. 2021), § 75 (`LBG40026688`, seit 4. 7. 2024), § 76 (`LBG40018964`), § 77 (`LBG40018965`),
§ 170 (`LBG40026698`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 66 Abs 2 Satz 1:** „Die Ausgabe von Jagderlaubnisscheinen mit einer Gültigkeitsdauer bis zu einer Woche ist an keine Genehmigung
  gebunden.“
* **§ 66 Abs 2 Satz 2:** „Der Name und der ordentliche Hauptwohnsitz der Empfängerin oder des Empfängers sind unverzüglich bei der Abgabe
  an die Empfängerin oder den Empfänger in die Abschussliste einzutragen.“
* **§ 66 Abs 4 Satz 3:** „Die Ausstellung eines Jagderlaubnisscheines bzw. Änderungen desselben sind der Bezirksverwaltungsbehörde spätestens
  vor Ausübung der Jagd bekannt zu geben.“
* **§ 66 Abs 3 (Auszug):** „Als angemessen ist anzusehen, wenn auf je 115 ha Jagdfläche zusätzlich zur Zahl der Jagdpächterinnen und
  Jagdpächter (Jagdgesellschafterinnen und Jagdgesellschafter) ein Jagderlaubnisschein ausgegeben wird.“
* **§ 67 Abs 4:** „Die Wiederholung der Prüfung ist frühestens nach drei Monaten und zwar nur dreimal zulässig.“
* **§ 71 Abs 2 letzter Satz:** „Nach Absprache mit der oder dem Jagdausübungsberechtigten dürfen sie im Jagdgebiet, für welches sie als
  Jagdschutzorgan tätig sind, ohne Jagderlaubnis gemäß § 66 die Jagd ausüben.“
* **§ 70 Abs 3 (Auszug):** „Jagdschutzorgane sind ermächtigt, wildernde Hunde sowie Katzen, welche in einer Entfernung von mehr als 200 m
  von Wohn- und Wirtschaftsgebäuden in Feld oder Wald umherstreunen, zu töten.“
* **§ 70 Abs 5 Satz 1:** „Den Eigentümerinnen und Eigentümern der gemäß Abs. 3 getöteten Hunde und Katzen gebührt kein Schadenersatz.“
* **§ 76 Abs 2 Z 1:** „dem anhaltenden Organ unbekannt ist, sich nicht ausweist und die Identität auch sonst nicht sofort feststellbar ist“
* **§ 70 Abs 4:** „Jagdausübungsberechtigte sind ebenso wie Jagdschutzorgane zum Abschuss von Raubzeug berechtigt.“
* **§ 70 Abs 5 (Auszug):** „Jeder Abschuss eines Hundes ist der Besitzerin oder dem Besitzer, oder wenn diese oder dieser nicht bekannt
  ist, dem Gemeindeamt, in dessen Gemeindebereich der Hund abgeschossen wurde, innerhalb einer Woche zu melden.“
* **§ 71 Abs 2 (Auszug):** „[…] für eine Jagdfläche bis zu 1 000 ha zwei, je weitere 500 ha jeweils ein Jagdschutzorgan zu bestellen […]“
* **§ 71 Abs 5 (Auszug):** „[…] kann je 2 500 ha begonnener Jagdfläche anstelle der Bestellung von Jagdschutzorganen ein hauptberufliches
  Jagdschutzorgan im Ausmaß einer Vollzeitbeschäftigung bestellt werden.“
* **§ 72 Abs 1 Z 2:** „das 19. Lebensjahr vollendet hat;“
* **§ 72 Abs 2 Z 2:** „denen wegen einer anderen strafbaren Handlung die Jagdkarte verweigert oder entzogen wurde, für die Dauer von drei
  Jahren nach Erlangen oder Wiedererlangen der Voraussetzungen für die Ausstellung einer Jagdkarte.“
* **§ 73 Abs 2 (Auszug):** „[…] kann längstens für die Dauer einer Jagdperiode erfolgen.“ […] „[…] zusätzliche Jagdschutzorgane, höchstens
  jedoch die doppelte Anzahl, bestellt und bestätigt werden […]“
* **§ 74 Abs 1 (Auszug):** „[…] Teilnahme an einem Weiterbildungskurs im Ausmaß von vier Stunden innerhalb der ersten drei Kalenderjahre
  nach ihrer oder seiner Bestellung nachweisen kann.“
* **§ 75 Abs 2 Z 3 (Auszug):** „in den vergangenen zehn Jagdjahren mindestens drei Jahre im Besitz einer burgenländischen Jagdkarte […]
  waren.“
* **§ 75 Abs 7:** „Die Wiederholung der Prüfung ist frühestens nach drei Monaten und nur zweimal zulässig.“
* **§ 77 Abs 2 Satz 1:** „Der Gebrauch der Waffe ist jedoch nur insoweit zulässig, als er zur Abwehr des unternommenen oder drohenden
  Angriffes notwendig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2017 in Kraft (§ 170 Abs 1); davor geben die Funktionen mit einem Tag `none`. § 74 Abs 1 verlangte bis 26.
Februar 2021 den Kurs ‚innerhalb der ersten drei Jagdjahre der jeweils laufenden Jagdperiode‘ (RIS, Fassung zum 26. Februar 2021,
gelesen); diese alte Zählung ist nicht gerechnet (`none`). Die Änderungen der §§ 67, 73 und 74 Abs 4 zum 1. Oktober 2022 betreffen
Zuständigkeiten, Ausweis und Vermerk; in § 70 Abs 3 heißt es seit 4. Juli 2024 ‚Assistenz-‘ statt ‚Blindenhunde‘.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: „JagdG Bgld 2017“ mit §§ 70, 72 und 74 (VwGH, Rechtssätze): je 0 Treffer. Volltextsuche beim LVwG
(‚Jagdschutzorgan Hund 200 m‘) und bei der Justiz (‚wildernde Hunde Katzen Jagdschutzorgan töten‘): 0 Treffer. Das belegt nicht, dass es
keine Entscheidung gibt.

## Befunde

* **Ob die 200 m auch für Hunde gelten, lässt der Satzbau offen (`hund_nahe_offen`).** ‚wildernde Hunde sowie Katzen, welche in einer
  Entfernung von mehr als 200 m […] umherstreunen‘ kann nur die Katzen oder beide meinen. Ein wildernder Hund in 150 m Entfernung ist
  darum weder sicher erlaubt noch sicher verboten. Dasselbe gilt für ‚in Feld oder Wald‘.
* **Ab wann ein weiteres Organ nötig ist, lässt „je weitere 500 ha“ offen (`organe_offen`):** Bei 1 001 ha genügen zwei sicher dann
  nicht, wenn die angefangene Stufe zählt.
* **Der Weiterbildungskurs hat zwei Lesarten (`kurs_grenzen`):** Ob das Jahr der Bestellung als erstes Kalenderjahr zählt.
* **Die Beizjagdprüfung darf dreimal, die Prüfung zum Jagdschutzorgan zweimal wiederholt werden (`wiederholungen`).**

## Nicht modelliert

* § 66 Abs 1 Satz 3, Abs 2 Satz 2 (Eintrag in die Abschussliste), Abs 4 außer Meldepflicht und Frist, Abs 5 und 6, § 67 Abs 1 bis 3, 5 und 6, § 68, § 69.
* § 44 Abs 3 (Jagdverwalterin oder Jagdverwalter anstelle eines Organs), § 74 Abs 1 Satz 1.
* § 70 Abs 1, 2 und 6, Abs 5 Satz 1 (kein Schadenersatz für die nach Abs 3 getöteten Hunde und Katzen), § 71 Abs 1, 3 und 4, § 72 Abs 1 Z 4 (Eignung und Vertrauenswürdigkeit nur als Eingabe),
  § 73 Abs 1, 3 bis 7, § 74 Abs 2 bis 4, § 75 Abs 1 und 3 bis 6.
* § 76 Abs 1 und 3 bis 6 (Stellung, Verfolgung, Durchsuchung, Beschlagnahme), § 37a VStG, die §§ 137 bis 139 StGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 77 Burgenländisches Jagdgesetz 2017: Erlaubnisschein, Abschuss von Hunden und Katzen (200 m), Zahl und Alter der Jagdschutzorgane, Weiterbildung, Festnahme und Waffengebrauch | `hund_nahe_offen`, `organe_offen`, `wiederholungen`

namespace AustrianLawLean.BgldJagdG.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 170 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2017, 5, 1⟩

/-- § 74 Abs 1 in der Fassung mit den Kalenderjahren. -/
def kursRegelAb : Datum := ⟨2021, 2, 27⟩

/-! ## Jagderlaubnis (§ 66) -/

/-- § 66 Abs 1 und § 71 Abs 2: Braucht die Person neben der Jagdkarte einen Jagderlaubnisschein? Nicht in Begleitung der oder des
    Jagdausübungsberechtigten oder des Jagdschutzorganes, nicht bei Gesellschaftsjagden, nicht die berechtigte Person selbst und nicht das
    Jagdschutzorgan, das nach Absprache in seinem eigenen Jagdgebiet jagt (`organNachAbsprache`). -/
def scheinErforderlich (selbstBerechtigt begleitet gesellschaftsjagd organNachAbsprache : Bool) : Bool :=
  !selbstBerechtigt && !begleitet && !gesellschaftsjagd && !organNachAbsprache

/-- § 66 Abs 2 und 3: Ausstellung ohne Genehmigung (Gültigkeit bis sieben Tage) oder nur im angemessenen Rahmen. -/
def langfristig (gueltigTage : Nat) : Bool := decide (7 < gueltigTage)

/-- § 66 Abs 3: Sind `scheine` mit mehr als einer Woche auf `flaecheHa` angemessen? Ein Schein je volle 115 ha ist als angemessen anzusehen;
    darüber entscheiden Größe und Wildstand (`offen`). Die Scheine kommen „zusätzlich“ zu den Pächterinnen und Pächtern; gezählt werden hier nur
    die Scheine. -/
def scheineAngemessen (flaecheHa scheine : Nat) : Wertung := if scheine ≤ flaecheHa / 115 then ja else offen

/-- § 66 Abs 4: Ist ein Schein der Bezirksverwaltungsbehörde zu melden? Auf Genossenschaftsjagden alle (Satz 1), in Eigenjagden die mit mehr
    als einer Woche (Satz 2). Für kürzere in Eigenjagden ist offen, ob Satz 3 eine eigene Bekanntgabepflicht für jeden Schein ist. -/
def meldepflichtig (eigenjagd : Bool) (gueltigTage : Nat) : Wertung := if !eigenjagd || langfristig gueltigTage then ja else offen

/-- § 66 Abs 4 Satz 3: Bekanntgabe der Ausstellung oder Änderung „spätestens vor Ausübung der Jagd“: am Tag davor oder früher `ja`, am Tag
    der Jagd `offen` (die Uhrzeit ist nicht erfasst), danach `nein`. `none` vor dem 1. Mai 2017. -/
def bekanntgabeRechtzeitig (jagdTag bekanntgabe : Datum) : Option Wertung :=
  if Datum.lt jagdTag giltAb then none
  else some (if Datum.lt bekanntgabe jagdTag then ja else if Datum.lt jagdTag bekanntgabe then nein else offen)

/-! ## Prüfungen (§§ 67, 75) -/

/-- § 67 Abs 4 und § 75 Abs 7: Ein weiterer Antritt nach `antritte` erfolglosen Antritten, `letzter` am letzten Prüfungstag. `wiederholungen`
    ist 3 (Beizjagd) oder 2 (Jagdschutzorgan). Frühestens nach drei Monaten: am letzten Tag der drei Monate offen. -/
def antrittZulaessig (wiederholungen antritte : Nat) (letzter heute : Datum) : Option Wertung :=
  if Datum.lt letzter giltAb || decide (antritte = 0) then none
  else some (und (ofBool (decide (antritte ≤ wiederholungen)))
    (if Datum.lt (letzter.plusMonate 3) heute then ja else if Datum.lt heute (letzter.plusMonate 3) then nein else offen))

/-- § 75 Abs 2 Z 1 bis 3: Zulassung zur Prüfung zum Jagdschutzorgan. `voraussetzungen`: § 72 Abs 1 Z 1 bis 4; `ausgeschlossen`: § 72 Abs 2;
    `kartenjahre`: Jahre mit passender Jagdkarte in den letzten zehn Jagdjahren. -/
def zulassungPruefung (voraussetzungen ausgeschlossen : Bool) (kartenjahre : Nat) : Bool :=
  voraussetzungen && !ausgeschlossen && decide (3 ≤ kartenjahre)

/-! ## Abschuss von Raubzeug (§ 70) -/

/-- Das Tier, das getötet werden soll. -/
structure Tier where
  /-- Hund (sonst Katze). -/
  hund : Bool
  /-- Wildernder Hund beziehungsweise umherstreunende Katze. -/
  wildert : Bool
  /-- Entfernung von Wohn- und Wirtschaftsgebäuden in Metern. -/
  meterVomHaus : Nat
  /-- Streunt das Tier in Feld oder Wald umher? -/
  inFeldOderWald : Bool
  /-- Jagd-, Assistenz-, Polizei- oder Hirtenhund, als solcher erkennbar, in seiner Aufgabe verwendet und nur vorübergehend entlaufen. -/
  geschuetzterHund : Bool
  deriving DecidableEq, Repr

/-- § 70 Abs 3: Tötung durch ein Jagdschutzorgan. Bei Katzen verlangt der Text mehr als 200 m und Feld oder Wald. Ob dieser Relativsatz auch für
    wildernde Hunde gilt, lässt der Satzbau offen. -/
def toetenDurchOrgan (t : Tier) : Wertung :=
  if !t.wildert || (t.hund && t.geschuetzterHund) then nein
  else if decide (200 < t.meterVomHaus) && t.inFeldOderWald then ja
  else if t.hund then offen
  else nein

/-- § 70 Abs 4: Jagdausübungsberechtigte sind „ebenso wie Jagdschutzorgane“ zum Abschuss von Raubzeug berechtigt. Ob die Entfernungsgrenze des
    Abs 3 auch für sie gilt, ist offen: Wo sie das Jagdschutzorgan bei einem wildernden, nicht geschützten Tier ausschlösse, ist das Ergebnis
    `offen`. -/
def toetenDurchBerechtigte (t : Tier) : Wertung :=
  if t.wildert && !(t.hund && t.geschuetzterHund) && decide (toetenDurchOrgan t = nein) then offen else toetenDurchOrgan t

/-- § 70 Abs 5: Meldung des Hundeabschusses binnen einer Woche. `none` für eine Meldung vor dem Abschuss. -/
def meldungRechtzeitig (abschuss meldung : Datum) : Option Wertung :=
  if Datum.lt abschuss giltAb || Datum.lt meldung abschuss then none else some (rechtzeitigAvgOderArt5 (abschuss.plusTage 7) meldung)

/-! ## Jagdschutzorgane: Zahl, Bestätigung, Weiterbildung (§§ 71 bis 74) -/

/-- § 71 Abs 2: Zahl der Organe, wenn nur volle weitere 500 ha zählen. -/
def organeVolle (flaecheHa : Nat) : Nat := 2 + (flaecheHa - 1000) / 500

/-- § 71 Abs 2: Zahl der Organe, wenn jede angefangene weitere Stufe zählt. -/
def organeAngefangen (flaecheHa : Nat) : Nat := 2 + (flaecheHa - 1000 + 499) / 500

/-- § 71 Abs 2: Genügen `anzahl` Organe? Zwischen den beiden Lesarten `offen`. -/
def organeGenuegen (flaecheHa anzahl : Nat) : Wertung :=
  if organeAngefangen flaecheHa ≤ anzahl then ja else if anzahl < organeVolle flaecheHa then nein else offen

/-- § 71 Abs 5: Genügen `anzahl` hauptberufliche Organe in Vollzeit statt der Organe nach Abs 2? Je 2 500 ha begonnener Fläche eines. -/
def hauptberuflicheGenuegen (flaecheHa anzahl : Nat) : Bool := decide ((flaecheHa + 2499) / 2500 ≤ anzahl)

/-- § 73 Abs 2: Zusätzliche Organe, „höchstens jedoch die doppelte Anzahl“. Ob damit zusätzlich oder insgesamt das Doppelte gemeint ist, ist
    offen. -/
def zusaetzlicheZulaessig (erforderlich zusaetzlich : Nat) : Wertung :=
  if zusaetzlich ≤ erforderlich then ja else if zusaetzlich ≤ 2 * erforderlich then offen else nein

/-- § 72: die Angaben über die Person. -/
structure Bewerber where
  staatsbuergerschaft : Bool
  geburt : Datum
  burgenlaendischeKarte : Bool
  geeignetUndVertrauenswuerdig : Bool
  pruefungBestanden : Bool
  /-- § 72 Abs 2 Z 1: nicht getilgte Verurteilung wegen Verbrechens oder eines Vergehens nach § 64 Abs 1 Z 8 oder 10. -/
  verurteilt : Bool
  /-- § 72 Abs 2 Z 2: Tag, an dem die Voraussetzungen für die Jagdkarte nach einer Verweigerung oder Entziehung wegen einer anderen Tat
      (wieder) erlangt wurden; `none`, wenn es keine Verweigerung oder Entziehung gab. -/
  karteWiedererlangt : Option Datum
  deriving DecidableEq, Repr

/-- § 72 Abs 1 und 2: Erfüllt die Person die Voraussetzungen des § 72 („ist nur zu bestätigen, wer“)? Die Gewähr und der Aufenthalt nach § 73
    Abs 2 sind zusätzlich zu prüfen. Alter am Tag `am` (19. Lebensjahr, mit Beginn des 19. Geburtstags). Die Sperre nach Abs 2
    Z 2 dauert drei Jahre; der dritte Jahrestag zählt noch zur Sperre (§ 902 Abs 2 ABGB, **Lesart**). -/
def bestaetigungsfaehig (am : Datum) (b : Bewerber) : Option Bool :=
  if Datum.lt am giltAb then none
  else
    some (b.staatsbuergerschaft && vollendetAmAnfang b.geburt am 19 && b.burgenlaendischeKarte && b.geeignetUndVertrauenswuerdig &&
      b.pruefungBestanden && !b.verurteilt &&
      (match b.karteWiedererlangt with
       | none => true
       | some d => Datum.lt (d.plusJahre 3) am))

/-- § 73 Abs 2: Wohnt das Organ so, dass es bestellt werden kann: im Jagdbezirk des Jagdgebiets oder einem angrenzenden. -/
def wohnsitzZulaessig (imBezirk imAngrenzendenBezirk : Bool) : Bool := imBezirk || imAngrenzendenBezirk

/-- § 73 Abs 2: höchstens für die Dauer einer Jagdperiode, neun Jahre (§ 12 Abs 1, nach § 170 Abs 2 seit 1. Februar 2023; frühere Perioden
    sind nicht gerechnet). -/
def bestellungsdauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 108)

/-- § 74 Abs 1: Ist der Kurs mit `stunden` Dauer, absolviert im Kalenderjahr `kursjahr`, rechtzeitig? `none` für Bestellungen vor dem 27. Februar
    2021. Ob das Jahr der Bestellung als erstes Kalenderjahr zählt, ist offen: Ein Kurs im Bestellungsjahr (auch vor der Bestellung, die Funktion
    kennt nur das Jahr) oder im dritten Jahr danach ist `offen`. -/
def kursErfuellt (bestellung : Datum) (kursjahr stunden : Nat) : Option Wertung :=
  if Datum.lt bestellung kursRegelAb || decide (kursjahr < bestellung.jahr) then none
  else some (und (ofBool (decide (4 ≤ stunden)))
    (if kursjahr = bestellung.jahr then offen else if kursjahr ≤ bestellung.jahr + 2 then ja
     else if kursjahr = bestellung.jahr + 3 then offen else nein))

/-! ## Befugnisse (§§ 76, 77) -/

/-- § 76 Abs 2: Festnahme zum Zwecke der Vorführung vor die Behörde. `imDienst`, `abzeichen` (sichtbar getragen), `betreten` (bei einem Eingriff
    in fremdes Jagdrecht oder einer Übertretung nach Jagd-, Naturschutz- oder Tierschutzrecht), `zurVorfuehrung` (der Zweck) und die drei Gründe.
    `unbekanntNichtFeststellbar` meint Z 1 ganz: unbekannt, weist sich nicht aus und die Identität ist auch sonst nicht sofort feststellbar. Abs 2 verlangt nur die Ausübung des Dienstes; das sichtbare
    Abzeichen nennt Abs 1 für die Stellung als Organ der öffentlichen Aufsicht, darum ohne Abzeichen `offen`. -/
def festnahmeZulaessig (imDienst abzeichen betreten zurVorfuehrung unbekanntNichtFeststellbar fluchtverdacht verharrt : Bool) : Wertung :=
  und (ofBool (imDienst && betreten && zurVorfuehrung && (unbekanntNichtFeststellbar || fluchtverdacht || verharrt)))
    (if abzeichen then ja else offen)

/-- § 77 Abs 1: Anlass für den Waffengebrauch: rechtswidriger Angriff auf Leib und Leben, oder eine bewaffnete Person, die beim verbotenen
    Durchstreifen betreten wird und die Waffe nicht ablegt oder wieder aufnimmt. -/
def waffenAnlass (angriff bewaffnetBetreten waffeNichtAbgelegt waffeWiederAufgenommen : Bool) : Bool :=
  angriff || (bewaffnetBetreten && (waffeNichtAbgelegt || waffeWiederAufgenommen))

/-- § 77 Abs 2: Der Gebrauch ist nur so weit zulässig, wie er zur Abwehr des unternommenen oder drohenden Angriffs notwendig ist, und mit der am
    wenigsten gefährlichen geeigneten Waffe. `angriff`: ein Angriff wird unternommen oder droht. Ohne ihn gibt es nichts abzuwehren (`nein`),
    auch wenn Abs 1 den Anlass der bewaffneten Person nennt. Berechtigt sind die Organe nur „in Ausübung ihres Dienstes“ (Abs 1). -/
def waffengebrauch (imDienst anlass angriff : Bool) (notwendig : Wertung) (gelindesteWaffe : Bool) : Wertung :=
  und (ofBool (imDienst && anlass && angriff)) (und notwendig (ofBool gelindesteWaffe))

/-! ## Sätze -/

/-- § 66 Abs 1, § 71 Abs 2: Wer in Begleitung jagt, an einer Gesellschaftsjagd teilnimmt oder als Jagdschutzorgan nach Absprache im eigenen
    Gebiet jagt, braucht keinen Schein. -/
theorem schein_faelle :
    scheinErforderlich false false false false = true ∧ scheinErforderlich false true false false = false ∧
    scheinErforderlich false false true false = false ∧ scheinErforderlich true false false false = false ∧
    scheinErforderlich false false false true = false := by decide

/-- § 66 Abs 2 bis 4: sieben Tage ohne Genehmigung, acht nicht; in Eigenjagden sind die langen zu melden, bei den kurzen ist es offen. -/
theorem schein_dauer :
    langfristig 7 = false ∧ langfristig 8 = true ∧ meldepflichtig true 7 = offen ∧ meldepflichtig true 8 = ja ∧
    meldepflichtig false 1 = ja := by decide

/-- § 66 Abs 4 Satz 3: Jagd am 4. März 2030: am 3. März bekannt gegeben rechtzeitig, am 4. offen, am 5. zu spät. -/
theorem bekanntgabe_vor_jagd :
    bekanntgabeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 3⟩ = some ja ∧ bekanntgabeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 4⟩ = some offen ∧
    bekanntgabeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ = some nein ∧ bekanntgabeRechtzeitig ⟨2016, 3, 4⟩ ⟨2016, 3, 3⟩ = none := by
  decide +kernel

/-- § 66 Abs 3: Bei 230 ha sind zwei Scheine angemessen, der dritte ist offen. -/
theorem scheine_je_115 : scheineAngemessen 230 2 = ja ∧ scheineAngemessen 230 3 = offen ∧ scheineAngemessen 114 1 = offen := by decide

/-- § 67 Abs 4 und § 75 Abs 7: drei Monate Abstand; die Beizjagdprüfung lässt vier Antritte zu, die Organprüfung drei. -/
theorem wiederholungen :
    antrittZulaessig 3 3 ⟨2030, 3, 4⟩ ⟨2030, 6, 5⟩ = some ja ∧ antrittZulaessig 3 3 ⟨2030, 3, 4⟩ ⟨2030, 6, 4⟩ = some offen ∧
    antrittZulaessig 3 3 ⟨2030, 3, 4⟩ ⟨2030, 6, 3⟩ = some nein ∧ antrittZulaessig 3 4 ⟨2030, 3, 4⟩ ⟨2031, 1, 1⟩ = some nein ∧
    antrittZulaessig 2 2 ⟨2030, 3, 4⟩ ⟨2030, 6, 5⟩ = some ja ∧ antrittZulaessig 2 3 ⟨2030, 3, 4⟩ ⟨2031, 1, 1⟩ = some nein := by
  decide +kernel

/-- § 75 Abs 2: drei Jagdkartenjahre genügen, zwei nicht; ein Ausschlussgrund hindert. -/
theorem pruefung_zulassung :
    zulassungPruefung true false 3 = true ∧ zulassungPruefung true false 2 = false ∧ zulassungPruefung true true 9 = false ∧
    zulassungPruefung false false 9 = false := by decide

/-- § 70 Abs 3: Über 200 m darf ein wildernder Hund oder eine streunende Katze getötet werden, bis 200 m eine Katze nicht; bei Hunden ist es offen.
    Erkennbare Diensthunde in ihrer Aufgabe dürfen nicht getötet werden. -/
theorem hund_nahe_offen :
    toetenDurchOrgan ⟨true, true, 201, true, false⟩ = ja ∧ toetenDurchOrgan ⟨true, true, 200, true, false⟩ = offen ∧
    toetenDurchOrgan ⟨true, true, 201, false, false⟩ = offen ∧ toetenDurchOrgan ⟨false, true, 201, true, false⟩ = ja ∧
    toetenDurchOrgan ⟨false, true, 200, true, false⟩ = nein ∧ toetenDurchOrgan ⟨false, true, 300, false, false⟩ = nein ∧
    toetenDurchOrgan ⟨true, true, 500, true, true⟩ = nein ∧ toetenDurchOrgan ⟨true, false, 500, true, false⟩ = nein := by decide

/-- § 70 Abs 3 und 4: Die Katze in 100 m darf das Jagdschutzorgan nicht töten; für Jagdausübungsberechtigte ist es offen. Geschützte Diensthunde
    bleiben geschützt. -/
theorem berechtigte_katze_nahe_offen :
    toetenDurchOrgan ⟨false, true, 100, true, false⟩ = nein ∧ toetenDurchBerechtigte ⟨false, true, 100, true, false⟩ = offen ∧
    toetenDurchBerechtigte ⟨true, true, 500, true, true⟩ = nein ∧ toetenDurchBerechtigte ⟨true, false, 500, true, false⟩ = nein := by decide

/-- § 70 Abs 5: Abschuss am 4. März 2030: bis 11. März zu melden. -/
theorem meldung_woche :
    meldungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 11⟩ = some ja ∧ meldungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 12⟩ = some nein ∧
    meldungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 3⟩ = none := by
  decide +kernel

/-- § 71 Abs 2: Bis 1 000 ha genügen zwei; bei 1 001 ha ist offen, ob ein drittes nötig ist; bei 1 500 ha sicher drei; eines nie. -/
theorem organe_offen :
    organeGenuegen 1000 2 = ja ∧ organeGenuegen 1001 2 = offen ∧ organeGenuegen 1001 3 = ja ∧ organeGenuegen 1500 2 = nein ∧
    organeGenuegen 1500 3 = ja ∧ organeGenuegen 100 1 = nein := by decide

/-- § 71 Abs 2 allein: Unter beiden Lesarten genügt ein Organ für keine Fläche (§ 71 Abs 5 und § 44 Abs 3 sehen Ausnahmen vor). -/
theorem mindestens_zwei (ha : Nat) : organeGenuegen ha 1 = nein := by
  have h1 : ¬ organeAngefangen ha ≤ 1 := by unfold organeAngefangen; omega
  have h2 : 1 < organeVolle ha := by unfold organeVolle; omega
  simp [organeGenuegen, h1, h2]

example : organeGenuegen 7000 1 = nein := mindestens_zwei 7000

/-- § 71 Abs 5: 2 501 ha verlangen zwei hauptberufliche Organe. -/
theorem hauptberuflich_grenzen :
    hauptberuflicheGenuegen 2500 1 = true ∧ hauptberuflicheGenuegen 2501 1 = false ∧ hauptberuflicheGenuegen 2501 2 = true := by decide

/-- § 73 Abs 2: höchstens die doppelte Zahl zusätzlich, höchstens neun Jahre, Wohnsitz im Bezirk oder daneben. -/
theorem bestellung_grenzen :
    zusaetzlicheZulaessig 2 2 = ja ∧ zusaetzlicheZulaessig 2 4 = offen ∧ zusaetzlicheZulaessig 2 5 = nein ∧ bestellungsdauerZulaessig 108 = true ∧
    bestellungsdauerZulaessig 109 = false ∧ wohnsitzZulaessig false true = true ∧ wohnsitzZulaessig false false = false := by decide

/-- § 72: Am 19. Geburtstag ist das Alter erreicht, am Tag davor nicht; nach Entziehung drei Jahre Sperre. -/
theorem bestaetigung_grenzen_bgld_jagd :
    bestaetigungsfaehig ⟨2030, 3, 4⟩ ⟨true, ⟨2011, 3, 4⟩, true, true, true, false, none⟩ = some true ∧
    bestaetigungsfaehig ⟨2030, 3, 3⟩ ⟨true, ⟨2011, 3, 4⟩, true, true, true, false, none⟩ = some false ∧
    bestaetigungsfaehig ⟨2030, 3, 4⟩ ⟨true, ⟨1980, 1, 1⟩, true, true, true, false, some ⟨2027, 3, 3⟩⟩ = some true ∧
    bestaetigungsfaehig ⟨2030, 3, 4⟩ ⟨true, ⟨1980, 1, 1⟩, true, true, true, false, some ⟨2027, 3, 4⟩⟩ = some false ∧
    bestaetigungsfaehig ⟨2030, 3, 4⟩ ⟨true, ⟨1980, 1, 1⟩, true, true, true, true, none⟩ = some false ∧
    bestaetigungsfaehig ⟨2016, 3, 4⟩ ⟨true, ⟨1980, 1, 1⟩, true, true, true, false, none⟩ = none := by decide +kernel

/-- § 74 Abs 1: Bestellt 2030: 2031 und 2032 sicher rechtzeitig, 2030 und 2033 offen, 2034 zu spät; drei Stunden reichen nie; vor 2021 nicht
    gerechnet. -/
theorem kurs_grenzen :
    kursErfuellt ⟨2030, 3, 4⟩ 2030 4 = some offen ∧ kursErfuellt ⟨2030, 3, 4⟩ 2032 4 = some ja ∧ kursErfuellt ⟨2030, 3, 4⟩ 2033 4 = some offen ∧
    kursErfuellt ⟨2030, 3, 4⟩ 2034 4 = some nein ∧ kursErfuellt ⟨2030, 3, 4⟩ 2031 3 = some nein ∧
    kursErfuellt ⟨2020, 3, 4⟩ 2021 4 = none := by decide +kernel

/-- § 76 Abs 2: außer Dienst nie; im Dienst ohne sichtbares Abzeichen offen; ein Grund genügt; ohne den Zweck der Vorführung nie. -/
theorem festnahme_faelle :
    festnahmeZulaessig true true true true true false false = ja ∧ festnahmeZulaessig true true true true false false true = ja ∧
    festnahmeZulaessig true true true true false false false = nein ∧ festnahmeZulaessig true false true true true true true = offen ∧
    festnahmeZulaessig false true true true true true true = nein ∧ festnahmeZulaessig true true false true true true true = nein ∧
    festnahmeZulaessig true true true false true true true = nein := by decide

/-- § 77 Abs 1 und 2: Ohne Anlass nie; mit Anlass hängt es an der Notwendigkeit und am gelindesten Mittel. -/
theorem waffe_faelle :
    waffenAnlass false true true false = true ∧ waffenAnlass false true false false = false ∧ waffenAnlass true false false false = true ∧
    waffengebrauch true true true offen true = offen ∧ waffengebrauch true true true ja false = nein ∧
    waffengebrauch true false false ja true = nein ∧ waffengebrauch false true true ja true = nein ∧
    waffengebrauch true true true ja true = ja ∧ waffengebrauch true true false ja true = nein := by decide

end AustrianLawLean.BgldJagdG.Jagdschutz
