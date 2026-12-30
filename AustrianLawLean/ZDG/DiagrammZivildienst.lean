import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ZDG.Zivildiensterklaerung
import AustrianLawLean.ZDG.Aufschub

/-!
# Entscheidungsbaum ‚Zivildienst statt Wehrdienst, Aufschub: Bis wann, was gilt?‘

Sieben Bilder: Kann ich die Zivildiensterklärung noch abgeben (§§ 1, 5a, 6 Abs 6 ZDG), Einberufung und Grundwehrdienst (§ 1 Abs 2), Abgabe und Waffenverbot (§§ 1, 5,
5a), Aufschub und Befreiung beim Wehrdienst (§§ 25, 26, 26a WG 2001) und beim Zivildienst (§§ 13, 14 ZDG). 

Fassung: RIS, 30. Dezember 2026. ZDG und die §§ 24
bis 26a WG 2001 (Gesetzesnummer `20001612`, § 25 `NOR40032920`, § 26a `NOR40155284`) gelten für die gefragten Punkte auch ab 1. Jänner 2027 (die Wehrdienstreform, BGBl I 127/2026, ändert sie nicht).

## Befunde

* **Die Bilder 1 bis 3 sagen genau dann ‚Ja‘, wenn das Modell die Zivildienstpflicht eintreten lässt** (`erklaerung_wie_modell`, an festen Vergleichstagen).
* **Wer nach vollständigem Grundwehrdienst erklärt, wird erst ein Jahr später zivildienstpflichtig.**

## Zweifel

* Die Frage zur Waffenverurteilung fasst § 5a Abs 1 Z 1 zusammen; ob eine Tat darunter fällt, ist Einzelfall.
* Ob die Ausbildung einen ‚bedeutenden Nachteil‘ oder eine ‚außerordentliche Härte‘ begründet, ist Wertung; die Kästen sagen nur, dass man den Antrag stellen kann.

## Nicht modelliert

Völkerrechtliche Befreiungen (§ 25 Abs 1 Z 3 lit b WG 2001) und der Ausschluss nach § 25 Abs 1 Z 4 WG 2001 (nur Text in den Kästen), Stellungspflicht, Dauer des
Dienstes, Zuweisung, Befreiung nach § 26 Abs 1 Z 1 WG 2001, Ruhen nach § 76a ZDG, Strafen (`ZDG.Strafen`, `MilStG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 5a, 6, 13, 14 ZDG, §§ 25, 26 WG 2001 als Entscheidungsbaum | `erklaerung_wie_modell`, `wehrdienst_wie_modell`, `zivildienst_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ZDG.DiagrammZivildienst

open Grundlagen
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open WG.Stellung (Eignung)
open ZDG.Zivildiensterklaerung (ausgang wirksamAb)

def linkZ (n : Lean.Name) : String := docs `AustrianLawLean.ZDG.Zivildiensterklaerung (`AustrianLawLean.ZDG.Zivildiensterklaerung ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.ZDG.Aufschub (`AustrianLawLean.ZDG.Aufschub ++ n)
def linkW (n : Lean.Name) : String := docs `AustrianLawLean.WG.Aufschub (`AustrianLawLean.WG.Aufschub ++ n)

inductive Blatt where
  | nurTauglich | tauglichOffen | ausgeschlossen | ausschlussOffen | weiter1b | ruhtWiderruf | weiter2
  | ruhtEinberufung | jaSofort | jaNachJahr | ruhtDrei | ruhtOffen
  | mangel | waffenverbot | abgeben
  | abkommen | weiter4b | gesperrt25 | aufschubAntrag | befreiungAntrag | keinGrund | wehrOffen
  | zAufschub | zAufschubSpaeter | zBefreiung | zKeinGrund | zOffen
  deriving DecidableEq, Repr

structure Lage where
  tauglich : Wertung := .offen
  waffendelikt : Wertung := .offen
  wachkoerper : Wertung := .offen
  widerrufen : Wertung := .offen
  einberufung : Wertung := .offen
  gwdGeleistet : Wertung := .offen
  dreiJahreUm : Wertung := .offen
  bedingung : Wertung := .offen
  waffeBrauchen : Wertung := .offen
  abkommen : Wertung := .offen
  ausbildungStichtag : Wertung := .offen
  spaeterWeiterfuehrend : Wertung := .offen
  spaeterNachteil : Wertung := .offen
  wehrGruende : Wertung := .offen
  zAusbildungStichtag : Wertung := .offen
  zSpaeter : Wertung := .offen
  zGruende : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "tau" "Hat die\nStellungskommission Sie\ntauglich befunden?" Lage.tauglich "NOR40282446" (linkZ `ausgang)
    (.fragen3 "del" "Wurden Sie wegen einer\nVorsatztat mit Waffen oder\nSprengstoff (oder\nWaffengewalt) verurteilt,\nnoch nicht getilgt?" Lage.waffendelikt "NOR40211678" (linkZ `Mangel)
      (.blatt .ausgeschlossen) (.blatt .weiter1b) (.blatt .ausschlussOffen))
    (.blatt .nurTauglich)
    (.blatt .tauglichOffen)

def bild1b : Baum Lage Blatt :=
  .fragen3 "wach" "Gehören Sie einem Wachkörper\nan (etwa Polizei,\nJustizwache)?" Lage.wachkoerper "NOR40211678" (linkZ `Mangel)
    (.blatt .ausgeschlossen)
    (.fragen3 "wid" "Haben Sie in den letzten 12\nMonaten den Zivildienst\nwiderrufen, oder wurde er\naufgehoben?" Lage.widerrufen "NOR40211696" (linkZ `ruhtNachWiderruf)
      (.blatt .ruhtWiderruf) (.blatt .weiter2) (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild2 : Baum Lage Blatt :=
  .fragen3 "einb" "Haben Sie einen Einberufungs-\nbefehl zum Präsenzdienst\nbekommen, der noch gilt\n(nicht entlassen, nicht\naufgehoben)?" Lage.einberufung "NOR40282446" (linkZ `ruhtWegenEinberufung)
    (.blatt .ruhtEinberufung)
    (.fragen3 "gwd" "Haben Sie den Grundwehrdienst\nschon vollständig geleistet?" Lage.gwdGeleistet "NOR40282446" (linkZ `ruhtNachGrundwehrdienst)
      (.fragen3 "drei" "Sind seit dem Tag, für den Sie\neinberufen waren, schon drei\nJahre vergangen?" Lage.dreiJahreUm "NOR40282446" (linkZ `ruhtNachGrundwehrdienst)
        (.blatt .jaNachJahr) (.blatt .ruhtDrei) (.blatt .ruhtOffen))
      (.blatt .jaSofort)
      (.blatt .ruhtOffen))
    (.blatt .ruhtOffen)

def bild3 : Baum Lage Blatt :=
  .fragen3 "bed" "Wollen Sie die Erklärung an\neine Bedingung oder einen\nVorbehalt knüpfen?" Lage.bedingung "NOR40282446" (linkZ `maengel)
    (.blatt .mangel)
    (.fragen3 "waf" "Brauchen Sie in den nächsten\n20 Jahren eine Schusswaffe\n(Beruf, Jagd, Sport)?" Lage.waffeBrauchen "NOR40282449" (linkZ `waffenverbot)
      (.blatt .waffenverbot) (.blatt .abgeben) (.blatt .waffenverbot))
    (.blatt .mangel)

def bild4 : Baum Lage Blatt :=
  .fragen3 "abk" "Befreit Sie ein Abkommen mit\neinem anderen Staat vom\nWehrdienst (Doppelstaatsbürger)?" Lage.abkommen "NOR40032920" (linkW `Ergebnis)
    (.blatt .abkommen)
    (.fragen3 "aus" "Waren Sie am 1. Jänner des\nJahres Ihrer Stellung in Schule,\nStudium oder Ausbildung?" Lage.ausbildungStichtag "NOR40032920" (linkW `Ergebnis)
      (.blatt .gesperrt25) (.blatt .weiter4b) (.blatt .wehrOffen))
    (.blatt .wehrOffen)

def bild4b : Baum Lage Blatt :=
  .fragen3 "weit" "Haben Sie vor der\nEinberufung eine\nweiterführende Ausbildung\nbegonnen, deren Abbruch\neine außerordentliche\nHärte wäre?" Lage.spaeterWeiterfuehrend "NOR40218189" (linkW `aufschub)
    (.blatt .aufschubAntrag)
    (.fragen3 "nach" "Wurden Sie nicht binnen 1\nJahr nach Heranziehbarkeit\neinberufen, und schadet\neine Unterbrechung der\nAusbildung Ihnen sehr?" Lage.spaeterNachteil "NOR40218189" (linkW `aufschubGrund)
      (.blatt .aufschubAntrag)
      (.fragen3 "grund" "Haben Sie besonders\nwirtschaftliche oder\nfamiliäre Gründe gegen den\nDienst jetzt?" Lage.wehrGruende "NOR40218189" (linkW `befreiungAufAntrag)
        (.blatt .befreiungAntrag) (.blatt .keinGrund) (.blatt .wehrOffen))
      (.blatt .wehrOffen))
    (.blatt .wehrOffen)

def bild5 : Baum Lage Blatt :=
  .fragen3 "zaus" "Waren Sie am 1. Jänner des\nJahres Ihrer Stellung in einer\nAusbildung, die noch läuft?" Lage.zAusbildungStichtag "NOR40068160" (linkA `aufschubEins)
    (.blatt .zAufschub)
    (.fragen3 "zsp" "Würde der Zivildienst eine\nspäter begonnene Ausbildung\nunterbrechen, mit schwerem\nNachteil für Sie?" Lage.zSpaeter "NOR40068160" (linkA `aufschubZwei)
      (.blatt .zAufschubSpaeter)
      (.fragen3 "zgr" "Haben Sie besonders\nwirtschaftliche oder familiäre\nGründe gegen den Dienst jetzt?" Lage.zGruende "NOR40263251" (linkA `zuBefreien)
        (.blatt .zBefreiung) (.blatt .zKeinGrund) (.blatt .zOffen))
      (.blatt .zOffen))
    (.blatt .zOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .nurTauglich => k "nurt" "Nur Taugliche können\nerklären. Ändert sich das\nErgebnis bei einer neuen\nStellung, gilt das Recht\ndann." "NOR40282446" (linkZ `ausgang)
  | .tauglichOffen => k "tauoffen" "Offen: Sehen Sie in den\nBeschluss der\nStellungskommission oder\nfragen Sie das\nMilitärkommando." "NOR40282446" (linkZ `ausgang)
  | .ausgeschlossen => k "ausg" "Das Recht ist\nausgeschlossen. Bei einer\nVerurteilung: nach der\nTilgung neu prüfen." "NOR40211678" (linkZ `Mangel)
  | .ausschlussOffen => k "ausofen" "Offen: Klären Sie das bei\nder Behörde. Sie können\ntrotzdem einbringen; es\nkommt ein Bescheid." "NOR40211678" (linkZ `maengel)
  | .ruhtWiderruf => k "ruhtw" "Derzeit nicht. Das Recht ruht\nein Jahr lang ab dem Widerruf\noder der Aufhebung." "NOR40211696" (linkZ `ruhtNachWiderruf)
  | .weiter1b => k "w1b" "Weiter mit Bild 2." "NOR40211678" (linkZ `Mangel)
  | .weiter4b => k "w4b" "Weiter mit Bild 6." "NOR40218189" (linkW `aufschub)
  | .weiter2 => k "w2" "Weiter mit Bild 3." "NOR40282446" (linkZ `ausgang)
  | .ruhtEinberufung => k "ruhte" "Derzeit nicht. Das Recht ruht\nvom 2. Tag vor der Zustellung\nbis zur Entlassung oder\nAufhebung. Ein neuer Termin\nhebt nicht auf. Hatten Sie\nschon früher eingebracht,\ngilt das. Folgen Sie dem\nBefehl." "NOR40282446" (linkZ `ruhtWegenEinberufung)
  | .jaSofort => k "jasof" "Ja, Sie können erklären, und\nzwar bis zum 3. Tag vor der\nZustellung eines Einberufungs-\nbefehls. Wirkt sofort.\nWeiter mit Bild 4." "NOR40282446" (linkZ `gewaehrleistetBis)
  | .jaNachJahr => k "janach" "Ja. Die Erklärung wirkt aber\nerst ein Jahr nach der Abgabe.\nBis dahin bleiben Sie\nwehrpflichtig.\nWeiter mit Bild 4." "NOR40282446" (linkZ `wirksamAb)
  | .ruhtDrei => k "ruht3" "Derzeit nicht. Das Recht ruht\nnoch bis drei Jahre nach dem\nEinberufungstag." "NOR40282446" (linkZ `ruhtNachGrundwehrdienst)
  | .ruhtOffen => k "ruhtof" "Offen: Rechnen Sie damit, dass\ndas Recht ruht. Fragen Sie\nsofort beim Militärkommando.\nFolgen Sie einem\nEinberufungsbefehl." "NOR40282446" (linkZ `ruht)
  | .mangel => k "mangel" "So wirkt sie nicht. Geben Sie\ndie Erklärung ohne Bedingung\nund Vorbehalt ab." "NOR40282446" (linkZ `maengel)
  | .waffenverbot => k "waffen" "Überlegen Sie zuerst: 20 Jahre\nab Eintritt kein Erwerb und\nBesitz. Ausnahmen nur für Jagd\nund Sport mit Bescheid, für den\nBeruf keine. Abgabe wie sonst:\nStellung oder Militärkommando." "NOR40282449" (linkZ `waffenverbot)
  | .abgeben => k "abgeben" "Schriftlich oder mündlich bei\nder Stellungskommission gleich\nnach der Stellung, sonst beim\nMilitärkommando. Lebenslauf\ndazu. Auf den Bescheid warten." "NOR40282449" (linkZ `maengel)
  | .abkommen => k "abkommen" "Offen: Dann keine Einberufung\nohne Ihre Zustimmung. Belegen\nSie es beim Militärkommando und\nlassen Sie sich bestätigen,\ndass es für Sie gilt." "NOR40032920" (linkW `Ergebnis)
  | .gesperrt25 => k "gesperrt" "Keine Einberufung zum Grund-\nwehrdienst bis zum Abschluss,\nlängstens bis 15. September im\nJahr Ihres 28. Geburtstags (außer\nmit Zustimmung). Fortschritt alle\n2 Jahre nachweisen. Ist die\nAusbildung fertig: Bild 6." "NOR40155284" (linkW `aufschubGrenze)
  | .aufschubAntrag => k "aufschub" "Aufschub beim\nMilitärkommando\nbeantragen. Bis zum\nBescheid gilt die\nEinberufung: hingehen.\nLängstens bis 15.\nSeptember im Jahr Ihres\n28. Geburtstags." "NOR40218189" (linkW `aufschubEnde)
  | .befreiungAntrag => k "befreiung" "Befreiung beim\nMilitärkommando (oder bei\nder Stellung) beantragen.\nBis zum Bescheid einer\nEinberufung folgen." "NOR40218189" (linkW `befreiungAufAntrag)
  | .keinGrund => k "keingr" "Derzeit kein Grund dafür.\nÄndert sich etwas, können\nSie beantragen. Folgen Sie\nder Einberufung, sonst\ndroht Strafe." "NOR40218189" (linkW `einberufungMoeglich)
  | .wehrOffen => k "wehrof" "Offen: Fragen Sie beim\nMilitärkommando und\nstellen Sie den Antrag\nfrüh. Eine Einberufung\ngilt bis zum Bescheid." "NOR40218189" (linkW `einberufungMoeglich)
  | .zAufschub => k "zauf" "Aufschub bei der Zivildienst-\nserviceagentur beantragen, bis\nzum Abschluss, längstens bis\n15. September im Jahr Ihres\n28. Geburtstags. Alle 2 Jahre\nnachweisen. Bis zum Bescheid\ngilt eine Zuweisung." "NOR40068160" (linkA `aufschubEins)
  | .zAufschubSpaeter => k "zaufs" "Aufschub beantragen, am besten\nbevor Sie zugewiesen sind. Ob\ndie Gründe reichen,\nentscheidet die Behörde. Bis\nzum Bescheid gilt eine\nZuweisung." "NOR40068160" (linkA `aufschubZwei)
  | .zBefreiung => k "zbefr" "Befreiung beantragen. Jedes\n3. Jahr nachweisen. Bis zum\nBescheid gilt eine Zuweisung." "NOR40263251" (linkA `zuBefreien)
  | .zKeinGrund => k "zkein" "Derzeit kein Grund. Folgen Sie\nder Zuweisung: Nichtfolgen ist\nstrafbar." "NOR40263251" (linkA `zuBefreien)
  | .zOffen => k "zoffen" "Offen: Fragen Sie die\nZivildienstserviceagentur und\nstellen Sie den Antrag früh.\nEine Zuweisung gilt bis zum\nBescheid." "NOR40068160" (linkA `aufschubZwei)

def diagramm1 : Diagramm := zeichnen "Bild 1: Kann ich erklären? Teil 1" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Kann ich erklären? Teil 2" Blatt.kasten bild1b
def diagramm3 : Diagramm := zeichnen "Bild 3: Ruht das Recht gerade?" Blatt.kasten bild2
def diagramm4 : Diagramm := zeichnen "Bild 4: Bevor Sie abgeben" Blatt.kasten bild3
def diagramm5 : Diagramm := zeichnen "Bild 5: Wehrdienst später oder gar nicht? Teil 1" Blatt.kasten bild4
def diagramm6 : Diagramm := zeichnen "Bild 6: Wehrdienst später oder gar nicht? Teil 2" Blatt.kasten bild4b
def diagramm7 : Diagramm := zeichnen "Bild 7: Zivildienst später oder gar nicht?" Blatt.kasten bild5

/-! ## Vergleich mit dem Modell -/

/-- Vergleichstag der Abgabe. -/
def abgabeTag : Datum := ⟨2027, 6, 1⟩

/-- Sachlage des Modells zu den Antworten auf die Bilder 1 bis 3, mit festen Daten: Widerruf am 1. Jänner 2027, ein offener Einberufungsbefehl vom 1. Mai 2027, sonst bei
    geleistetem Grundwehrdienst einer vor mehr (`drei`) oder weniger als drei Jahren. -/
def modellLage (tau del wach wid einb gwd drei : Bool) : ZDG.Zivildiensterklaerung.Lage :=
  { eignung := if tau then .tauglich else .untauglich, verurteiltWaffendelikt := del, wachkoerper := wach,
    widerrufAm := if wid then some ⟨2027, 1, 1⟩ else none,
    zustellung := if einb then some ⟨2027, 5, 1⟩ else if gwd then (if drei then some ⟨2019, 12, 1⟩ else some ⟨2025, 12, 1⟩) else none,
    ende := if einb then none else if gwd then (if drei then some ⟨2020, 7, 1⟩ else some ⟨2026, 7, 1⟩) else none,
    gwdEinberufungstag := if einb then none else if gwd then (if drei then some ⟨2020, 1, 1⟩ else some ⟨2026, 1, 1⟩) else none }

/-- Die Bilder 1 bis 3 hintereinander. -/
def erklaeren (l : Lage) : Blatt :=
  if auswerten l bild1 = .weiter1b then
    (if auswerten l bild1b = .weiter2 then auswerten l bild2 else auswerten l bild1b)
  else auswerten l bild1

/-- **Satz (§§ 1, 5a, 6 Abs 6 ZDG):** Die Bilder 1 bis 3 sagen ‚Ja, wirkt sofort‘ genau dann, wenn das Modell die Zivildienstpflicht am Abgabetag eintreten lässt, und
    ‚Ja, wirkt nach einem Jahr‘ genau dann, wenn es sie ein Jahr später eintreten lässt. -/
theorem erklaerung_wie_modell (tau del wach wid einb gwd drei : Bool) :
    let l : Lage := { tauglich := .ofBool tau, waffendelikt := .ofBool del, wachkoerper := .ofBool wach, widerrufen := .ofBool wid,
                      einberufung := .ofBool einb, gwdGeleistet := .ofBool gwd, dreiJahreUm := .ofBool drei }
    (erklaeren l = .jaSofort ↔ ausgang (modellLage tau del wach wid einb gwd drei) abgabeTag = .zivildienstpflichtAb abgabeTag) ∧
    (erklaeren l = .jaNachJahr ↔ ausgang (modellLage tau del wach wid einb gwd drei) abgabeTag = .zivildienstpflichtAb (Datum.plusMonate abgabeTag 12)) := by
  revert tau del wach wid einb gwd drei
  decide +kernel

/-- **Satz (§ 26 WG 2001):** Ohne Abkommen und ohne Ausschluss führt Bild 6 genau dann zum Aufschubantrag, wenn das Modell den Aufschub verlangt, und genau dann zur
    Befreiung, wenn es keinen Aufschubgrund, aber einen Befreiungsgrund gibt (keine militärischen Interessen entgegen). -/
theorem wehrdienst_wie_modell (binnen nachteil vor haerte wirt fam : Bool) :
    let g : WG.Aufschub.Aufschubgrund := ⟨binnen, nachteil, vor, haerte⟩
    let l : Lage := { abkommen := .nein, ausbildungStichtag := .nein, spaeterWeiterfuehrend := .ofBool (vor && haerte),
                      spaeterNachteil := .ofBool (!binnen && nachteil), wehrGruende := .ofBool (wirt || fam) }
    (auswerten l bild4b = .aufschubAntrag ↔ WG.Aufschub.aufschub .tauglich false true g = .zuGewaehren) ∧
    (auswerten l bild4b = .befreiungAntrag ↔
      WG.Aufschub.aufschub .tauglich false true g ≠ .zuGewaehren ∧ WG.Aufschub.befreiungAufAntrag .tauglich false true wirt fam = .zuGewaehren) := by
  revert binnen nachteil vor haerte wirt fam
  decide +kernel

/-- **Satz (§§ 13, 14 ZDG):** Bild 7 führt genau dann zum Aufschub wegen laufender Ausbildung, wenn das Modell ihn verlangt, und ohne Ausbildungsgrund genau dann zur
    Befreiung, wenn private Gründe nach dem Modell zur Befreiung führen. -/
theorem zivildienst_wie_modell (aus spaeter gruende : Bool) :
    let l : Lage := { zAusbildungStichtag := .ofBool aus, zSpaeter := .ofBool spaeter, zGruende := .ofBool gruende }
    (auswerten l bild5 = .zAufschub ↔
      ZDG.Aufschub.aufschubEins ⟨2027, 6, 1⟩ ⟨2008, 6, 2⟩ ⟨true, aus, .nein, false⟩ = .ja) ∧
    (auswerten l bild5 = .zBefreiung ↔
      aus = false ∧ spaeter = false ∧ ZDG.Aufschub.zuBefreien ⟨true, .nein, .ofBool gruende⟩ = .ja) := by
  revert aus spaeter gruende
  decide +kernel

/-! ## Struktur -/

def alleBlaetter : List Blatt :=
  [.nurTauglich, .tauglichOffen, .ausgeschlossen, .ausschlussOffen, .weiter1b, .ruhtWiderruf, .weiter2, .ruhtEinberufung, .jaSofort, .jaNachJahr, .ruhtDrei, .ruhtOffen,
   .mangel, .waffenverbot, .abgeben, .abkommen, .weiter4b, .gesperrt25, .aufschubAntrag, .befreiungAntrag, .keinGrund, .wehrOffen, .zAufschub, .zAufschubSpaeter,
   .zBefreiung, .zKeinGrund, .zOffen]

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild1b.blaetter ++ bild2.blaetter ++ bild3.blaetter ++ bild4.blaetter ++ bild4b.blaetter ++ bild5.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild1b, bild2, bild3, bild4, bild4b, bild5] = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt und alle Kästen verlinkt. -/
theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.ZDG.DiagrammZivildienst
