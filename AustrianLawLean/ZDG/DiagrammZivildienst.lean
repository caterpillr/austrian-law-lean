import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ZDG.Zivildiensterklaerung
import AustrianLawLean.ZDG.Aufschub

/-!
# Entscheidungsbaum ‚Zivildienst statt Wehrdienst, Aufschub: Bis wann, was gilt?‘

Neun Bilder: Kann ich die Zivildiensterklärung noch abgeben (§§ 1, 5a, 6 Abs 6 ZDG), Einberufung und Grundwehrdienst (§ 1 Abs 2), Abgabe und Waffenverbot (§§ 1, 5,
5a), Ausschluss, Aufschub und Befreiung beim Wehrdienst (§§ 25, 26, 26a WG 2001) und beim Zivildienst (§§ 13, 13a, 14 ZDG).

Fassung: RIS, 30. Dezember 2026. ZDG und die §§ 24
bis 26a WG 2001 (Gesetzesnummer `20001612`, § 25 `NOR40032920`, § 26a `NOR40155284`; dazu ZDG § 76a `NOR40249168`, Gesetzesnummer `10005603`) gelten für die gefragten Punkte auch ab 1. Jänner 2027 (die Wehrdienstreform, BGBl I 127/2026, ändert sie nicht).

## Befunde

* **Die Bilder 1 bis 3 sagen genau dann ‚Ja‘, wenn das Modell die Zivildienstpflicht eintreten lässt** (`erklaerung_wie_modell`, an festen Vergleichstagen).
* **Bilder 5 und 6 führen genau dann weiter, wenn § 25 WG 2001 die Einberufung nicht ausschließt** (`ausschluss_wie_modell`).
* **§ 5a Abs 1 Z 3 ZDG nennt auch § 76a; dort steht in der geltenden Fassung (`NOR40249168`) nur, wann Änderungen in Kraft treten, nichts zum Ruhen.** Der
  Verweis geht für diese Fassung ins Leere (ältere Fassungen nicht gelesen).
* **Wer nach vollständigem Grundwehrdienst erklärt, wird erst ein Jahr später zivildienstpflichtig.**

## Zweifel

* Die Frage zur Waffenverurteilung fasst § 5a Abs 1 Z 1 zusammen; ob eine Tat darunter fällt, ist Einzelfall.
* § 1 Abs 2 ZDG sichert das Recht sechs Monate nach der Stellung (Satz 1) und lässt es bei Einberufung ruhen (Satz 2). Was vorgeht, sagt der Text nicht;
  eine Entscheidung dazu fand die Abfrage `ris.py judikatur "ZDG 1986 §1 Abs2"` beim VwGH nicht. Der Baum sagt dort ‚offen‘.
* Ob die Ausbildung einen ‚bedeutenden Nachteil‘ oder eine ‚außerordentliche Härte‘ begründet, ist Wertung; die Kästen sagen nur, dass man den Antrag stellen kann.

## Nicht modelliert

Stellungspflicht, die Zurückziehung der Zustimmung (§ 25 Abs 3 WG 2001), Dauer des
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
  | ruhtEinberufung | ruhtSechs | jaSofort | jaNachJahr | ruhtDrei | ruhtOffen
  | mangel | waffenverbot | abgeben
  | haftAus | geistAus | abkommen | weiter6 | weiter7 | gesperrt25 | aufschubAntrag | befreiungAntrag | keinGrund | wehrOffen
  | zGeist | weiter9 | zAufschub | zAufschubSpaeter | zBefreiung | zKeinGrund | zOffen
  deriving DecidableEq, Repr

structure Lage where
  tauglich : Wertung := .offen
  waffendelikt : Wertung := .offen
  wachkoerper : Wertung := .offen
  widerrufen : Wertung := .offen
  einberufung : Wertung := .offen
  sechsMonate : Wertung := .offen
  gwdGeleistet : Wertung := .offen
  dreiJahreUm : Wertung := .offen
  bedingung : Wertung := .offen
  waffeBrauchen : Wertung := .offen
  haft : Wertung := .offen
  geistlich : Wertung := .offen
  abkommen : Wertung := .offen
  ausbildungStichtag : Wertung := .offen
  spaeterWeiterfuehrend : Wertung := .offen
  spaeterNachteil : Wertung := .offen
  wehrGruende : Wertung := .offen
  zGeistlich : Wertung := .offen
  zNachGwd : Wertung := .offen
  zAusbildungStichtag : Wertung := .offen
  zSpaeter : Wertung := .offen
  zWeiterfuehrend : Wertung := .offen
  zGruende : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "tau" "Hat die\nStellungskommission Sie\ntauglich befunden?" Lage.tauglich "NOR40282446" (linkZ `ausgang)
    (.fragen3 "del" "Wurden Sie wegen einer\nVorsatztat mit Waffengewalt\ngegen Menschen, mit Waffen oder\nSprengstoff rechtskräftig\nverurteilt, noch nicht getilgt\nund nicht in der Auskunft\nbeschränkt?" Lage.waffendelikt "NOR40211678" (linkZ `waffenAusschluss)
      (.blatt .ausgeschlossen) (.blatt .weiter1b) (.blatt .ausschlussOffen))
    (.blatt .nurTauglich)
    (.blatt .tauglichOffen)

def bild1b : Baum Lage Blatt :=
  .fragen3 "wach" "Gehören Sie einem Wachkörper\nan (etwa Polizei,\nJustizwache)?" Lage.wachkoerper "NOR40211678" (linkZ `Mangel)
    (.blatt .ausgeschlossen)
    (.fragen3 "wid" "Haben Sie in den letzten 12\nMonaten die Zivildienst-\nerklärung widerrufen, oder\nwurde die Zivildienstpflicht\naufgehoben?" Lage.widerrufen "NOR40211696" (linkZ `ruhtNachWiderruf)
      (.blatt .ruhtWiderruf) (.blatt .weiter2) (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild2 : Baum Lage Blatt :=
  .fragen3 "einb" "Haben Sie einen\nEinberufungsbefehl zum\nPräsenzdienst bekommen,\nder noch gilt (nicht\nentlassen, nicht\naufgehoben)?" Lage.einberufung "NOR40282446" (linkZ `ruhtWegenEinberufung)
    (.fragen3 "sechsm" "Sind seit Ihrer ersten\nStellung mit „tauglich“\nnoch keine 6 Monate\nvergangen, und haben Sie\nnicht schriftlich\nverzichtet?" Lage.sechsMonate "NOR40282446" (linkZ `gewaehrleistetBis)
      (.blatt .ruhtSechs) (.blatt .ruhtEinberufung) (.blatt .ruhtSechs))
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

def bild4a : Baum Lage Blatt :=
  .fragen3 "haft" "Sind Sie in Haft oder sonst\nangehalten, oder haben Sie\nStrafaufschub oder\nStrafunterbrechung?" Lage.haft "NOR40032920" (linkW `einberufungAusgeschlossen)
    (.blatt .haftAus)
    (.fragen3 "geist" "Gehören Sie einer anerkannten\nKirche oder Religionsgesellschaft\nan und sind Priester, in\nSeelsorge oder geistlichem\nLehramt nach Theologiestudium,\nOrdensmitglied mit ewigen\nGelübden oder Theologie-\nstudent fürs geistliche Amt\n(ohne Zustimmung zur\nEinberufung)?" Lage.geistlich "NOR40032920" (linkW `einberufungAusgeschlossen)
      (.blatt .geistAus)
      (.fragen3 "abk" "Befreit Sie ein Abkommen vom\nWehrdienst, oder haben Sie 2\nJahre bestätigten Entwicklungs-\nhilfedienst im Ausland geleistet\n(ohne Zustimmung zur\nEinberufung)?" Lage.abkommen "NOR40032920" (linkW `einberufungAusgeschlossen)
        (.blatt .abkommen) (.blatt .weiter6) (.blatt .wehrOffen))
      (.blatt .wehrOffen))
    (.blatt .wehrOffen)

def bild4 : Baum Lage Blatt :=
  .fragen3 "aus" "Waren Sie am 1. Jänner des\nJahres Ihres ersten Stellungs-\ntermins (auch wenn verschoben;\nnach Untauglichkeit: Jahr der\nneuen Stellung) nachweislich in\nSchule, Studium oder Aus-\nbildung, die noch läuft (ohne\nZustimmung zur Einberufung)?" Lage.ausbildungStichtag "NOR40032920" (linkW `stichtagJahr25)
    (.blatt .gesperrt25) (.blatt .weiter7) (.blatt .wehrOffen)

def bild4b : Baum Lage Blatt :=
  .fragen3 "weit" "Haben Sie vor der\nEinberufung eine\nweiterführende Ausbildung\nbegonnen, deren Unter-\nbrechung eine außerordentliche\nHärte wäre?" Lage.spaeterWeiterfuehrend "NOR40218189" (linkW `aufschub)
    (.blatt .aufschubAntrag)
    (.fragen3 "nach" "Wurden Sie nicht binnen 1\nJahr nach Heranziehbarkeit\neinberufen, und schadet\neine Unterbrechung der\nAusbildung Ihnen sehr?" Lage.spaeterNachteil "NOR40218189" (linkW `aufschubGrund)
      (.blatt .aufschubAntrag)
      (.fragen3 "grund" "Haben Sie besonders\nwirtschaftliche oder\nfamiliäre Gründe gegen den\nDienst jetzt?" Lage.wehrGruende "NOR40218189" (linkW `befreiungAufAntrag)
        (.blatt .befreiungAntrag) (.blatt .keinGrund) (.blatt .wehrOffen))
      (.blatt .wehrOffen))
    (.blatt .wehrOffen)

def bild5 : Baum Lage Blatt :=
  .fragen3 "zgeist" "Gehören Sie einer anerkannten\nKirche oder Religionsgesellschaft\nan und sind Priester, in\nSeelsorge oder geistlichem\nLehramt nach Theologiestudium,\nOrdensmitglied mit ewigen\nGelübden oder Theologie-\nstudent fürs geistliche Amt?" Lage.zGeistlich "NOR40263251" (linkA `geistlichBefreit)
    (.blatt .zGeist)
    (.fragen3 "znach" "Haben Sie die Zivildienst-\nerklärung erst nach dem vollen\nGrundwehrdienst abgegeben?" Lage.zNachGwd "NOR40068160" (linkA `aufschubEins)
      (.fragen3 "zentst" "Waren Sie, als die Zivildienst-\npflicht entstand (1 Jahr nach\nder Erklärung), in Schule,\nStudium oder Ausbildung, die\nnoch läuft?" Lage.zAusbildungStichtag "NOR40068160" (linkA `aufschubEins)
        (.blatt .zAufschub) (.blatt .weiter9) (.blatt .zOffen))
      (.fragen3 "zaus" "Waren Sie am 1. Jänner des\nJahres Ihres ersten Stellungs-\ntermins (auch wenn verschoben;\nnach Untauglichkeit: Jahr der\nneuen Stellung) in einer\nAusbildung, die noch läuft?" Lage.zAusbildungStichtag "NOR40068160" (linkA `aufschubEins)
        (.blatt .zAufschub) (.blatt .weiter9) (.blatt .zOffen))
      (.blatt .zOffen))
    (.blatt .zOffen)

def bild5b : Baum Lage Blatt :=
  .fragen3 "zsp" "Haben Sie binnen 1 Jahr\nnach Wirksamkeit der\nErklärung (oder Ende eines\nAufschubs) keine Zuweisung\nzum Dienstantritt, und\nbrächte die Unterbrechung\neiner später begonnenen\nAusbildung einen großen\nNachteil?" Lage.zSpaeter "NOR40068160" (linkA `aufschubZwei)
    (.blatt .zAufschubSpaeter)
    (.fragen3 "zweit" "Haben Sie ohne Zuweisung\neine weiterführende\nAusbildung (etwa Studium)\nbegonnen, deren\nUnterbrechung eine\naußerordentliche Härte\nwäre?" Lage.zWeiterfuehrend "NOR40068160" (linkA `aufschubZwei)
      (.blatt .zAufschubSpaeter)
      (.fragen3 "zgr" "Haben Sie besonders\nwirtschaftliche oder\nfamiliäre Gründe gegen den\nDienst jetzt?" Lage.zGruende "NOR40263251" (linkA `zuBefreien)
        (.blatt .zBefreiung) (.blatt .zKeinGrund) (.blatt .zOffen))
      (.blatt .zOffen))
    (.blatt .zOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .nurTauglich => k "nurt" "Nur Taugliche können\nerklären. Ändert sich das\nErgebnis bei einer neuen\nStellung, gilt das Recht\ndann." "NOR40282446" (linkZ `ausgang)
  | .tauglichOffen => k "tauoffen" "Offen: Sehen Sie in den\nBeschluss der\nStellungskommission oder\nfragen Sie das\nMilitärkommando." "NOR40282446" (linkZ `ausgang)
  | .ausgeschlossen => k "ausg" "Das Recht ist\nausgeschlossen. Bei einer\nVerurteilung: nach Tilgung oder\nAuskunftsbeschränkung neu\nprüfen." "NOR40211678" (linkZ `Mangel)
  | .ausschlussOffen => k "ausofen" "Offen: Klären Sie das bei\nder Behörde. Sie können\ntrotzdem einbringen; es\nkommt ein Bescheid." "NOR40211678" (linkZ `maengel)
  | .ruhtWiderruf => k "ruhtw" "Derzeit nicht. Das Recht ruht\nein Jahr lang ab dem Widerruf\noder der Aufhebung." "NOR40211696" (linkZ `ruhtNachWiderruf)
  | .weiter1b => k "w1b" "Weiter mit Bild 2." "NOR40211678" (linkZ `Mangel)
  | .weiter6 => k "w6" "Weiter mit Bild 6." "NOR40032920" (linkW `einberufungAusgeschlossen)
  | .weiter7 => k "w7" "Weiter mit Bild 7." "NOR40218189" (linkW `aufschub)
  | .weiter9 => k "w9" "Weiter mit Bild 9." "NOR40068160" (linkA `aufschubZwei)
  | .ruhtSechs => k "ruht6" "Offen: Das Gesetz\nsichert das Recht 6\nMonate lang und lässt\nes zugleich bei\nEinberufung ruhen. Was\nvorgeht, sagt der Text\nnicht. Bringen Sie\nsofort ein und folgen\nSie dem Befehl." "NOR40282446" (linkZ `gewaehrleistetBis)
  | .haftAus => k "haftaus" "Für die Zeit der Haft oder des\nAufschubs keine Einberufung.\nDanach wieder möglich." "NOR40032920" (linkW `einberufungAusgeschlossen)
  | .geistAus => k "geistaus" "Keine Einberufung zum\nPräsenzdienst ohne Ihre\nZustimmung. Belegen Sie das\nbeim Militärkommando." "NOR40032920" (linkW `einberufungAusgeschlossen)
  | .zGeist => k "zfrei" "Vom Zivildienst befreit. Melden\nSie der Zivildienstservice-\nagentur, wenn das wegfällt." "NOR40263251" (linkA `geistlichBefreit)
  | .weiter2 => k "w2" "Weiter mit Bild 3." "NOR40282446" (linkZ `ausgang)
  | .ruhtEinberufung => k "ruhte" "Derzeit nicht. Das\nRecht ruht vom 2. Tag\nvor der Zustellung bis\nzur Entlassung oder\nAufhebung. Ein neuer\nTermin hebt nicht auf.\nHatten Sie schon früher\neingebracht, gilt das.\nFolgen Sie dem Befehl." "NOR40282446" (linkZ `ruhtWegenEinberufung)
  | .jaSofort => k "jasof" "Ja, Sie können\nerklären, und zwar bis\nzum 3. Tag vor der\nZustellung eines\nEinberufungsbefehls.\nWirkt sofort.\nWeiter mit Bild 4." "NOR40282446" (linkZ `gewaehrleistetBis)
  | .jaNachJahr => k "janach" "Ja. Die Erklärung wirkt\naber erst ein Jahr nach\nder Abgabe. Einsatz\noder Übungen verlängern\ndie Frist. Bis dahin\nbleiben Sie\nwehrpflichtig.\nWeiter mit Bild 4." "NOR40282446" (linkZ `wirksamAb)
  | .ruhtDrei => k "ruht3" "Derzeit nicht. Das\nRecht ruht noch bis\ndrei Jahre nach dem\nEinberufungstag." "NOR40282446" (linkZ `ruhtNachGrundwehrdienst)
  | .ruhtOffen => k "ruhtof" "Offen: Rechnen Sie\ndamit, dass das Recht\nruht. Fragen Sie sofort\nbeim Militärkommando.\nFolgen Sie einem\nEinberufungsbefehl." "NOR40282446" (linkZ `ruht)
  | .mangel => k "mangel" "So wirkt sie nicht. Geben Sie\ndie Erklärung ohne Bedingung\nund Vorbehalt ab." "NOR40282446" (linkZ `maengel)
  | .waffenverbot => k "waffen" "Überlegen Sie zuerst: 20 Jahre\nkein Erwerb und Besitz von\nverbotenen Waffen, Kriegs-\nmaterial und genehmigungs-\npflichtigen Schusswaffen, und\nkein Führen von Schusswaffen.\nAusnahmen mit Bescheid: Jagd,\ntraditionelle Schützenvereine,\nSportschützen. Abgabe: bei der\nStellung oder Militärkommando." "NOR40282449" (linkZ `waffenverbot)
  | .abgeben => k "abgeben" "Schriftlich oder mündlich bei\nder Stellungskommission gleich\nnach der Stellung, sonst beim\nMilitärkommando. Lebenslauf\ndazu. Auf den Bescheid warten." "NOR40282449" (linkZ `maengel)
  | .abkommen => k "abkommen" "Offen: Dann keine Einberufung\nohne Ihre Zustimmung. Belegen\nSie es beim Militärkommando und\nlassen Sie es sich bestätigen.\nNach Entwicklungshilfe bleibt\nder Einsatzdienst möglich." "NOR40032920" (linkW `einberufungAusgeschlossen)
  | .gesperrt25 => k "gesperrt" "Keine Einberufung zum Grund-\nwehrdienst bis zum Abschluss,\nlängstens bis 15. September im\nJahr Ihres 28. Geburtstags.\nDen Fortschritt alle 2 Jahre\nrechtzeitig nachweisen, sonst\nerlischt der Ausschluss. Ist die\nAusbildung fertig: Bild 7." "NOR40032920" (linkW `einberufungAusgeschlossen)
  | .aufschubAntrag => k "aufschub" "Aufschub beim\nMilitärkommando\nbeantragen. Bis zum\nBescheid gilt die\nEinberufung: hingehen.\nLängstens bis 15.\nSeptember im Jahr Ihres\n28. Geburtstags." "NOR40218189" (linkW `aufschubEnde)
  | .befreiungAntrag => k "befreiung" "Befreiung beim\nMilitärkommando (oder bei\nder Stellung) beantragen.\nBis zum Bescheid einer\nEinberufung folgen." "NOR40218189" (linkW `befreiungAufAntrag)
  | .keinGrund => k "keingr" "Derzeit kein Grund dafür.\nÄndert sich etwas, können\nSie beantragen. Folgen Sie\nder Einberufung, sonst\ndroht Strafe." "NOR40218189" (linkW `einberufungMoeglich)
  | .wehrOffen => k "wehrof" "Offen: Fragen Sie beim\nMilitärkommando und\nstellen Sie den Antrag\nfrüh. Eine Einberufung\ngilt bis zum Bescheid." "NOR40218189" (linkW `einberufungMoeglich)
  | .zAufschub => k "zauf" "Aufschub bei der Zivildienst-\nserviceagentur beantragen, bis\nzum Abschluss, längstens bis\n15. September im Jahr Ihres\n28. Geburtstags. Alle 2 Jahre\nnachweisen. Bis zum Bescheid\ngilt eine Zuweisung." "NOR40068160" (linkA `aufschubEins)
  | .zAufschubSpaeter => k "zaufs" "Aufschub beantragen, am\nbesten bevor Sie\nzugewiesen sind. Ob die\nGründe reichen,\nentscheidet die Behörde.\nBis zum Bescheid gilt eine\nZuweisung." "NOR40068160" (linkA `aufschubZwei)
  | .zBefreiung => k "zbefr" "Befreiung beantragen.\nJedes 3. Jahr nachweisen.\nBis zum Bescheid gilt eine\nZuweisung." "NOR40263251" (linkA `zuBefreien)
  | .zKeinGrund => k "zkein" "Derzeit kein Grund. Folgen\nSie der Zuweisung:\nNichtfolgen ist strafbar." "NOR40263251" (linkA `zuBefreien)
  | .zOffen => k "zoffen" "Offen: Fragen Sie die\nZivildienstserviceagentur\nund stellen Sie den Antrag\nfrüh. Eine Zuweisung gilt\nbis zum Bescheid." "NOR40068160" (linkA `aufschubZwei)

def diagramm1 : Diagramm := zeichnen "Bild 1: Kann ich erklären? Teil 1" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Kann ich erklären? Teil 2" Blatt.kasten bild1b
def diagramm3 : Diagramm := zeichnen "Bild 3: Ruht das Recht gerade?" Blatt.kasten bild2
def diagramm4 : Diagramm := zeichnen "Bild 4: Bevor Sie abgeben" Blatt.kasten bild3
def diagramm5 : Diagramm := zeichnen "Bild 5: Wehrdienst später oder gar nicht? Teil 1" Blatt.kasten bild4a
def diagramm6 : Diagramm := zeichnen "Bild 6: Wehrdienst später oder gar nicht? Teil 2" Blatt.kasten bild4
def diagramm7 : Diagramm := zeichnen "Bild 7: Wehrdienst später oder gar nicht? Teil 3" Blatt.kasten bild4b
def diagramm8 : Diagramm := zeichnen "Bild 8: Zivildienst später oder gar nicht? Teil 1" Blatt.kasten bild5
def diagramm9 : Diagramm := zeichnen "Bild 9: Zivildienst später oder gar nicht? Teil 2" Blatt.kasten bild5b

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
                      einberufung := .ofBool einb, sechsMonate := .nein, gwdGeleistet := .ofBool gwd, dreiJahreUm := .ofBool drei }
    (erklaeren l = .jaSofort ↔ ausgang (modellLage tau del wach wid einb gwd drei) abgabeTag = .zivildienstpflichtAb abgabeTag) ∧
    (erklaeren l = .jaNachJahr ↔ ausgang (modellLage tau del wach wid einb gwd drei) abgabeTag = .zivildienstpflichtAb (Datum.plusMonate abgabeTag 12)) := by
  revert tau del wach wid einb gwd drei
  decide +kernel

/-- **Satz (§ 26 WG 2001):** Bild 7 führt genau dann zum Aufschubantrag, wenn das Modell den Aufschub verlangt, und genau dann zur
    Befreiung, wenn es keinen Aufschubgrund, aber einen Befreiungsgrund gibt (keine militärischen Interessen entgegen). -/
theorem wehrdienst_wie_modell (binnen nachteil vor haerte wirt fam : Bool) :
    let g : WG.Aufschub.Aufschubgrund := ⟨binnen, nachteil, vor, haerte⟩
    let l : Lage := { spaeterWeiterfuehrend := .ofBool (vor && haerte),
                      spaeterNachteil := .ofBool (!binnen && nachteil), wehrGruende := .ofBool (wirt || fam) }
    (auswerten l bild4b = .aufschubAntrag ↔ WG.Aufschub.aufschub .tauglich false true g = .zuGewaehren) ∧
    (auswerten l bild4b = .befreiungAntrag ↔
      WG.Aufschub.aufschub .tauglich false true g ≠ .zuGewaehren ∧ WG.Aufschub.befreiungAufAntrag .tauglich false true wirt fam = .zuGewaehren) := by
  revert binnen nachteil vor haerte wirt fam
  decide +kernel

/-- Die Antworten auf die Bilder 5 und 6 aus den Ausschlussgründen des § 25 WG 2001. -/
def lageAusschluss (a : WG.Aufschub.Ausschlussgrund) : Lage :=
  { haft := .ofBool (a.strafaufschub || a.haft), geistlich := .ofBool (a.geistlich && !a.zugestimmt),
    abkommen := .ofBool ((a.abkommen || a.entwicklungshilfe) && !a.zugestimmt), ausbildungStichtag := .ofBool (a.ausbildungNachgewiesen && !a.zugestimmt) }

/-- **Satz (§ 25 Abs 1 und 2 WG 2001):** Die Bilder 5 und 6 führen genau dann zu Bild 7, wenn die Einberufung nicht ausgeschlossen ist. -/
theorem ausschluss_wie_modell (s h g ab au e z : Bool) :
    let a : WG.Aufschub.Ausschlussgrund := ⟨s, h, g, ab, au, e, z⟩
    ((if auswerten (lageAusschluss a) bild4a = .weiter6 then auswerten (lageAusschluss a) bild4 else auswerten (lageAusschluss a) bild4a) = .weiter7 ↔
      WG.Aufschub.einberufungAusgeschlossen a = false) := by
  revert s h g ab au e z
  decide +kernel

/-- **Satz (§ 5a Abs 1 Z 1 ZDG):** Bild 1 sagt bei Tauglichen genau dann ‚ausgeschlossen‘, wenn die Verurteilung nach dem Modell ausschließt. -/
theorem verurteilung_wie_modell (v g b : Bool) :
    auswerten { tauglich := .ja, waffendelikt := .ofBool (ZDG.Zivildiensterklaerung.waffenAusschluss v g b) } bild1 = .ausgeschlossen ↔
      ZDG.Zivildiensterklaerung.waffenAusschluss v g b = true := by
  revert v g b
  decide +kernel

/-- **Satz (§§ 13, 13a, 14 ZDG):** Bild 8 befreit genau die Geistlichen des § 13a und führt sonst genau dann zum Aufschub wegen Ausbildung, wenn das Modell
    ihn verlangt. Bild 9 führt genau dann zum Aufschubantrag, wenn § 14 Abs 2 (nach Ablauf des Jahres) ihn verlangt, und sonst zur Befreiung, wenn private
    Gründe nach dem Modell zur Befreiung führen. -/
theorem zivildienst_wie_modell (geist aus spaeter nachteil weit haerte gruende : Bool) :
    let s1 : Bool := spaeter && nachteil
    let s2 : Bool := weit && haerte
    let l : Lage := { zGeistlich := .ofBool (ZDG.Aufschub.geistlichBefreit geist .priester), zNachGwd := .nein, zAusbildungStichtag := .ofBool aus,
                      zSpaeter := .ofBool s1, zWeiterfuehrend := .ofBool s2, zGruende := .ofBool gruende }
    (auswerten l bild5 = .zGeist ↔ ZDG.Aufschub.geistlichBefreit geist .priester = true) ∧
    (auswerten l bild5 = .zAufschub ↔
      geist = false ∧ ZDG.Aufschub.aufschubEins ⟨2027, 6, 1⟩ ⟨2008, 6, 2⟩ ⟨true, aus, .nein, false⟩ = .ja) ∧
    (auswerten l bild5b = .zAufschubSpaeter ↔
      ZDG.Aufschub.aufschubZwei ⟨2027, 6, 1⟩ ⟨2008, 6, 2⟩ ⟨true, .nein, false, false, spaeter, .ofBool nachteil, weit, .ofBool haerte⟩ = .ja) ∧
    (auswerten l bild5b = .zBefreiung ↔ s1 = false ∧ s2 = false ∧ ZDG.Aufschub.zuBefreien ⟨true, .nein, .ofBool gruende⟩ = .ja) := by
  revert geist aus spaeter nachteil weit haerte gruende
  decide +kernel

/-! ## Struktur -/

def alleBlaetter : List Blatt :=
  [.nurTauglich, .tauglichOffen, .ausgeschlossen, .ausschlussOffen, .weiter1b, .ruhtWiderruf, .weiter2, .ruhtEinberufung, .ruhtSechs, .jaSofort, .jaNachJahr, .ruhtDrei, .ruhtOffen,
   .mangel, .waffenverbot, .abgeben, .haftAus, .geistAus, .abkommen, .weiter6, .weiter7, .gesperrt25, .aufschubAntrag, .befreiungAntrag, .keinGrund, .wehrOffen, .zGeist, .weiter9, .zAufschub, .zAufschubSpaeter,
   .zBefreiung, .zKeinGrund, .zOffen]

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild1b.blaetter ++ bild2.blaetter ++ bild3.blaetter ++ bild4a.blaetter ++ bild4.blaetter ++ bild4b.blaetter ++ bild5.blaetter ++ bild5b.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild1b, bild2, bild3, bild4a, bild4, bild4b, bild5, bild5b] = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt und alle Kästen verlinkt. -/
theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8, diagramm9].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8, diagramm9].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.ZDG.DiagrammZivildienst
