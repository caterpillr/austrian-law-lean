import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.VOG.Leistungen
import AustrianLawLean.VOG.Ausschluss
import AustrianLawLean.VOG.Antrag
import AustrianLawLean.StPO.OpferSchutzInformation
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.VorschussBundOpfer
import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.EO.Gewaltschutz

/-!
# Entscheidungsbaum: Opfer einer Straftat, welche Hilfe bekomme ich?

Fassung: RIS, geltende Fassung am 30. Dezember 2026, verglichen mit dem 1. Jänner 2027 (die verwendeten Paragraphen gleich),
CC BY 4.0. StPO §§ 66 (`NOR40267162`), 66a (`NOR40250148`), 66b (`NOR40267163`), 67 (`NOR40229378`), 68 (`NOR40217875`),
172 (`NOR40181047`), 195 (`NOR40267189`), 373a (`NOR40093435`); VOG §§ 1 (`NOR40218026`), 6a (`NOR40149735`), 8
(`NOR40218027`), 9 (`NOR40278484`), 10 (`NOR40218028`); SPG § 38a (`NOR40235793`); EO §§ 382b (`NOR40233896`), 382c
(`NOR40233899`); ABGB § 211 (`NOR40233200`).

Zwölf Bilder: was jetzt, Schutz, Prozessbegleitung, Privatbeteiligung, Vorschuss, Freilassung, Akte, Kinder, und vier zum
Verbrechensopfergesetz.

## Befunde

* **Gefahr zuerst (`notruf_zuerst`):** Wer nicht sicher ist, keiner akuten Gefahr ausgesetzt zu sein, landet beim Notruf.
* **Vergleiche mit den Modellen:** `kreis_wie_modell`, `ausschluss_wie_modell`, `begleitung_wie_modell`, `beweisverfahren_wie_modell`,
  `kurator_wie_modell`, `pauschale_wie_modell`, `zahlen_wie_modell`.

## Lesarten und Vorbehalte

* Ob die Prozessbegleitung für das Opfer unentgeltlich ist, sagt der gelesene Wortlaut nicht ausdrücklich; die Kästen sagen darum
  nichts zu Kosten.
* ‚Erforderlich‘ (§ 66b) ist eine Wertung und im Bild nicht gefragt; der Kasten nennt die Bedingung.
* Ob eine Vereitelung nach § 373a „offenbar“ ist und ob sie zumutbar hinzunehmen wäre, entscheidet das Gericht.

## Nicht modelliert

Anzeige, Verfahren bei Privatanklage, Schadenersatz im Zivilverfahren, Leistungen nach §§ 3 bis 5 VOG (Verdienstentgang,
Heilfürsorge, mit einkommensabhängigen Grenzen), Hilfe für Hinterbliebene nach § 8 Abs 2 VOG, Verfahren beim
Sozialministeriumservice, Schutz der Privatsphäre (§ 382d EO), Ansprüche nach dem Amtshaftungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Opferrechte (StPO), Verbrechensopfergesetz, Schutz vor Gewalt als Entscheidungsbäume (zwölf Bilder) | `kreis_wie_modell`, `ausschluss_wie_modell`, `begleitung_wie_modell`, `pauschale_wie_modell`, `notruf_zuerst`

set_option autoImplicit false

namespace AustrianLawLean.StPO.DiagrammOpfer

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open VOG.Anspruch (Person Staatsangehoerigkeit Tatort Handlung)
open VOG.Ausschluss (Verhalten opferAusgeschlossenW)
open VOG.Leistungen (pauschaleCent Leistung)
open StPO.OpferSchutzInformation (Prozessbegleitungsgruppe gehoertZurGruppe psychosozialJedenfalls kuratorAnzuregen besondersSchutzbeduerftig)
open StPO.Rechte (zurueckweisung)
open EO.Gewaltschutz (hoechstdauerMonate)
open ZPO.Prozessfaehigkeit (Ausgang)

/-- Was man über den eigenen Fall weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  sicher : Wertung := .offen
  keinSchutz : Wertung := .offen
  verfahren : Wertung := .offen
  verbot : Wertung := .offen
  unzumutbar : Wertung := .offen
  wohnung : Wertung := .offen
  unter14Sexuell : Wertung := .offen
  gruppe : Wertung := .offen
  ersatz : Wertung := .offen
  beweisGeschlossen : Wertung := .offen
  zuerkannt : Wertung := .offen
  vog : Wertung := .offen
  wegenStrafe : Wertung := .offen
  besonders : Wertung := .offen
  einstellung : Wertung := .offen
  konflikt : Wertung := .offen
  tat : Wertung := .offen
  inland : Wertung := .offen
  kreisInland : Wertung := .offen
  kreisAusland : Wertung := .offen
  nichtBeteiligt : Wertung := .offen
  nichtRauferei : Wertung := .offen
  mitgewirkt : Wertung := .offen
  keinVerzicht : Wertung := .offen
  grob : Wertung := .offen
  kindSonder : Wertung := .offen
  unterDrei : Wertung := .offen
  dauerfolgen : Wertung := .offen
  pflege5 : Wertung := .offen
  schwer : Wertung := .offen
  laenger3 : Wertung := .offen

inductive Blatt where
  | notruf
  | zuSchutz
  | zuRechte
  | zuGeld
  | verbotLaeuft
  | evWohnung
  | evAllgemein
  | unklarSchutz
  | pbJedenfalls
  | pbVerlangen
  | pbNein
  | pbUnklar
  | pvSpaet
  | pvJetzt
  | pvSofort
  | pvNein
  | vsVog
  | vsAntrag
  | vsZivil
  | vsUnklar
  | freiAmts
  | freiAntrag
  | akte
  | fortAntrag
  | kurator
  | vertretung
  | kindUnklar
  | vogNichtTat
  | vogWeiter
  | vogNichtKreis
  | vogUnklar
  | ausBeteiligt
  | ausRauf
  | ausMitw
  | ausSonst
  | ausOffen
  | ausGrob
  | ausKeiner
  | fristGut
  | fristSpaet
  | fristKind
  | p12
  | p8k
  | p4
  | p2
  | pKeine
  | pUnklar
  deriving DecidableEq, Repr

/-- Eine Frage mit ‚ja‘ und ‚nein oder unsicher‘: Unsicher geht den vorsichtigen Weg. -/
def jaSonst (id text : String) (wert : Lage → Wertung) (nor url : String) (ja sonst : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nunsicher", wert := fun l => if wert l = .ja then 0 else 1 }
    fun i => if i = 0 then ja else sonst

def linkSpg (n : Lean.Name) : String := docs `AustrianLawLean.SPG.Betretungsverbot (`AustrianLawLean.SPG.Betretungsverbot ++ n)
def linkEo (n : Lean.Name) : String := docs `AustrianLawLean.EO.Gewaltschutz (`AustrianLawLean.EO.Gewaltschutz ++ n)
def linkOs (n : Lean.Name) : String := docs `AustrianLawLean.StPO.OpferSchutzInformation (`AustrianLawLean.StPO.OpferSchutzInformation ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.StPO.Rechte (`AustrianLawLean.StPO.Rechte ++ n)
def linkVs (n : Lean.Name) : String := docs `AustrianLawLean.StPO.VorschussBundOpfer (`AustrianLawLean.StPO.VorschussBundOpfer ++ n)
def linkVa (n : Lean.Name) : String := docs `AustrianLawLean.VOG.Anspruch (`AustrianLawLean.VOG.Anspruch ++ n)
def linkVs8 (n : Lean.Name) : String := docs `AustrianLawLean.VOG.Ausschluss (`AustrianLawLean.VOG.Ausschluss ++ n)
def linkVt (n : Lean.Name) : String := docs `AustrianLawLean.VOG.Antrag (`AustrianLawLean.VOG.Antrag ++ n)
def linkVl (n : Lean.Name) : String := docs `AustrianLawLean.VOG.Leistungen (`AustrianLawLean.VOG.Leistungen ++ n)

def spg : String := "NOR40235793"
def p66 : String := "NOR40267162"
def p66a : String := "NOR40250148"
def p66b : String := "NOR40267163"
def p67 : String := "NOR40229378"
def p68 : String := "NOR40217875"
def p172 : String := "NOR40181047"
def p195 : String := "NOR40267189"
def p373a : String := "NOR40093435"
def v1 : String := "NOR40218026"
def v6a : String := "NOR40149735"
def v8 : String := "NOR40218027"
def v9 : String := "NOR40278484"
def v10 : String := "NOR40218028"
def e382b : String := "NOR40233896"
def e382c : String := "NOR40233899"
def a211 : String := "NOR40233200"

/-! ## Die Bäume -/

def jetztBaum : Baum Lage Blatt :=
  jaSonst "sicher" "Sind Sie und andere sicher\nNICHT in akuter Gefahr?" Lage.sicher spg (linkSpg `darfAnordnen)
 (jaSonst "ohneschutz" "Brauchen Sie sicher keinen\nSchutz vor einer Person?" Lage.keinSchutz spg (linkSpg `darfAnordnen)
 (jaSonst "verfahren" "Geht es um Ihre Rechte im\nStrafverfahren (Anzeige,\nAkte, Haft, Ersatz)?" Lage.verfahren p66 (linkOs `gehoertZurGruppe)
 (.blatt .zuRechte)
 (.blatt .zuGeld))
 (.blatt .zuSchutz))
 (.blatt .notruf)

def schutzBaum : Baum Lage Blatt :=
  jaSonst "verbot" "Hat die Polizei ein\nBetretungsverbot\nausgesprochen?" Lage.verbot spg (linkSpg `ende)
 (.blatt .verbotLaeuft)
 (Baum.fragen3 "unzumutbar" "Macht Ihnen die Person\ndurch Angriff, Drohung\noder seelisch schwer\nbelastendes Verhalten das\nZusammenleben oder Treffen\nunzumutbar?" Lage.unzumutbar e382c (linkEo `hoechstdauerMonate)
 (Baum.fragen3 "wohnt" "Wohnen Sie dort und\nbrauchen die Wohnung\ndringend?" Lage.wohnung e382b (linkEo `hoechstdauerMonate)
 (.blatt .evWohnung) (.blatt .evAllgemein) (.blatt .unklarSchutz)) (.blatt .unklarSchutz) (.blatt .unklarSchutz))

def begleitungBaum : Baum Lage Blatt :=
  jaSonst "u14" "Unter 14 und\nmöglicherweise in der\nsexuellen Selbstbestimmung\nverletzt?" Lage.unter14Sexuell p66b (linkOs `psychosozialJedenfalls)
 (.blatt .pbJedenfalls)
 (Baum.fragen3 "gruppe" "Gewalt, gefährliche\nDrohung, sexuelle Tat,\nStalking, Hass oder\nBeleidigung im Netz,\nTerror, Tod eines\nAngehörigen, oder als Kind\nZeugin oder Zeuge von\nGewalt?" Lage.gruppe p66b (linkOs `gehoertZurGruppe)
 (.blatt .pbVerlangen) (.blatt .pbNein) (.blatt .pbUnklar))

def privatBaum : Baum Lage Blatt :=
  Baum.fragen3 "ersatz" "Wollen Sie Schadenersatz\noder Schmerzengeld im\nStrafverfahren?" Lage.ersatz p67 (linkR `zurueckweisung)
 (Baum.fragen3 "schluss" "Ist das Beweisverfahren in\nder Hauptverhandlung schon\ngeschlossen?" Lage.beweisGeschlossen p67 (linkR `zurueckweisung)
 (.blatt .pvSpaet) (.blatt .pvJetzt) (.blatt .pvSofort)) (.blatt .pvNein) (.blatt .pvSofort)

def vorschussBaum : Baum Lage Blatt :=
  Baum.fragen3 "zuerkannt" "Wurde Ihnen Ersatz\nrechtskräftig zugesprochen\n(Urteil oder anderer\nExekutionstitel gegen die\nverurteilte Person)?" Lage.zuerkannt p373a (linkVs `vorschussGewaehrbar)
 (Baum.fragen3 "vogda" "Steht Ihnen Hilfe nach dem\nVerbrechensopfergesetz für\ndenselben Schaden zu?" Lage.vog p373a (linkVs `vorschussGewaehrbar)
 (.blatt .vsVog) (Baum.fragen3 "strafe" "Zahlt die Person nicht,\nweil sie ihre Haft verbüßt\noder die Geldstrafe zahlt?" Lage.wegenStrafe p373a (linkVs `vorschussGewaehrbar)
 (.blatt .vsAntrag) (.blatt .vsZivil) (.blatt .vsUnklar)) (.blatt .vsUnklar)) (.blatt .vsZivil) (.blatt .vsUnklar)

def haftBaum : Baum Lage Blatt :=
  jaSonst "besonders" "Wurden Sie möglicherweise\ndurch Gewalt, Drohung oder\nsexuelle Tat verletzt,\nwäre ein Betretungsverbot\nmöglich, oder sind Sie\nunter 18?" Lage.besonders p172 (linkOs `besondersSchutzbeduerftig)
 (.blatt .freiAmts)
 (.blatt .freiAntrag)

def akteBaum : Baum Lage Blatt :=
  jaSonst "einstellung" "Wurde das Verfahren\neingestellt und wollen\nSie, dass es weitergeht?" Lage.einstellung p195 (linkR `hatRecht)
 (.blatt .fortAntrag)
 (.blatt .akte)

def kinderBaum : Baum Lage Blatt :=
  Baum.fragen3 "vertreter" "Ist die Person, die das\nKind vertritt, selbst\nverdächtig, in einem\nInteressenkonflikt oder\nnicht verfügbar?" Lage.konflikt p66a (linkOs `kuratorAnzuregen)
 (.blatt .kurator) (.blatt .vertretung) (.blatt .kindUnklar)

def tatBaum : Baum Lage Blatt :=
  Baum.fragen3 "tat" "Verletzung, Krankheit oder\nSchock durch eine\nvorsätzliche Straftat mit\nmehr als 6 Monaten\nHöchststrafe, oder ist\njemand gestorben, der für\nSie sorgen musste?" Lage.tat v1 (linkVa `Handlung.istVogTat)
 (Baum.fragen3 "inland" "Wurde die Tat in\nÖsterreich begangen (auch\nösterreichisches Schiff\noder Flugzeug)?" Lage.inland v1 (linkVa `Person.imKreis)
 (Baum.fragen3 "kreisin" "Österreicher oder\nEU-/EWR-Bürger, oder sonst\ndamals rechtmäßig in\nÖsterreich?" Lage.kreisInland v1 (linkVa `Person.imKreis)
 (.blatt .vogWeiter) (.blatt .vogNichtKreis) (.blatt .vogUnklar)) (Baum.fragen3 "kreisaus" "Österreicher (schon bei\nder Tat) oder\nEU-/EWR-Bürger, der schon\nvorher rechtmäßig in\nÖsterreich wohnte?" Lage.kreisAusland v1 (linkVa `Person.imKreis)
 (.blatt .vogWeiter) (.blatt .vogNichtKreis) (.blatt .vogUnklar)) (.blatt .vogUnklar)) (.blatt .vogNichtTat) (.blatt .vogUnklar)

def ausschlussBaum : Baum Lage Blatt :=
  jaSonst "beteiligt" "Sicher weder an der Tat\nbeteiligt noch den Täter\nabsichtlich dazu\nveranlasst?" Lage.nichtBeteiligt v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "rauf" "Sicher nicht bei einer\nRauferei verletzt, an der\nSie teilgenommen haben?" Lage.nichtRauferei v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "mitw" "Haben Sie bei der\nAufklärung mitgeholfen\n(oder nichts schuldhaft\nunterlassen)?" Lage.mitgewirkt v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "verzicht" "Weder auf Schadenersatz\nverzichtet noch gleiche\nLeistungen eines anderen\nStaates möglich?" Lage.keinVerzicht v8 (linkVs8 `opferAusgeschlossenW)
 (Baum.fragen3 "grob" "Haben Sie sich grob\nfahrlässig in Gefahr\nbegeben?" Lage.grob v8 (linkVs8 `opferAusgeschlossenW)
 (.blatt .ausGrob) (.blatt .ausKeiner) (.blatt .ausOffen))
 (.blatt .ausSonst))
 (.blatt .ausMitw))
 (.blatt .ausRauf))
 (.blatt .ausBeteiligt)

def fristBaum : Baum Lage Blatt :=
  jaSonst "kind" "War das Opfer bei der Tat\nminderjährig und das\nStrafverfahren endete vor\nweniger als 3 Jahren, und\nes geht um Schmerzengeld?" Lage.kindSonder v10 (linkVt `beginn)
 (.blatt .fristKind)
 (jaSonst "drei" "Liegt die Verletzung oder\nder Todesfall weniger als\n3 Jahre zurück?" Lage.unterDrei v10 (linkVt `beginn)
 (.blatt .fristGut)
 (.blatt .fristSpaet))

def pauschaleBaum : Baum Lage Blatt :=
  Baum.fragen3 "dauer" "Schwere Dauerfolgen (etwa\nSehen, Hören, Sprache,\nEntstellung, Siechtum)?" Lage.dauerfolgen v6a (linkVl `pauschaleCent)
 (Baum.fragen3 "pflege" "Pflegegeld ab Stufe 5\ndeswegen?" Lage.pflege5 v6a (linkVl `pauschaleCent)
 (.blatt .p12) (.blatt .p8k) (.blatt .pUnklar)) (Baum.fragen3 "schwer" "Schwere Verletzung (mehr\nals 24 Tage oder an sich\nschwer)?" Lage.schwer v6a (linkVl `pauschaleCent)
 (Baum.fragen3 "lang" "Dauert die Folge länger\nals 3 Monate?" Lage.laenger3 v6a (linkVl `pauschaleCent)
 (.blatt .p4) (.blatt .p2) (.blatt .pUnklar)) (.blatt .pKeine) (.blatt .pUnklar)) (.blatt .pUnklar)

/-! ## Die Texte -/

def Blatt.kasten : Blatt → Kasten
  | .notruf => ⟨"k-notruf", "Rufen Sie jetzt die\nPolizei: 133 oder den\nNotruf 112. Bringen Sie\nsich in Sicherheit.", .ende, spg, linkSpg `darfAnordnen⟩
  | .zuSchutz => ⟨"k-zu2", "Weiter mit Bild 2: Schutz\nvor der Person.", .ende, spg, linkSpg `darfAnordnen⟩
  | .zuRechte => ⟨"k-zu3", "Weiter mit den Bildern 3\nbis 8: Ihre Rechte im\nStrafverfahren.", .ende, p66, linkOs `gehoertZurGruppe⟩
  | .zuGeld => ⟨"k-zu8", "Weiter mit den Bildern 9\nbis 12: Geld und\nLeistungen.", .ende, v1, linkVa `Person.imKreis⟩
  | .verbotLaeuft => ⟨"k-verbot", "Das Verbot gilt 2 Wochen.\nBeantragen Sie bald beim\nBezirksgericht eine\neinstweilige Verfügung:\nDann gilt es bis zur\nEntscheidung, höchstens 4\nWochen, wenn das Gericht\ndie Polizei rechtzeitig\ninformiert. Lassen Sie sich\nvon einer\nOpferschutzeinrichtung\nhelfen.", .ende, spg, linkSpg `ende⟩
  | .evWohnung => ⟨"k-ev-w", "Beantragen Sie beim\nBezirksgericht eine\neinstweilige Verfügung: Die\nPerson muss die Wohnung\nverlassen (bis 6 Monate),\nwenn Sie dort dringend\nwohnen. Kontakt- und\nNäheverbot bis 1 Jahr.\nRufen Sie bei Gefahr die\nPolizei.", .ende, e382b, linkEo `hoechstdauerMonate⟩
  | .evAllgemein => ⟨"k-ev-a", "Beantragen Sie beim\nBezirksgericht ein Kontakt-\nund Näheverbot (bis 1\nJahr). Die Polizei kann bei\nGefahr ein Betretungsverbot\naussprechen.", .ende, e382c, linkEo `hoechstdauerMonate⟩
  | .unklarSchutz => ⟨"k-unklar-schutz", "Offen. Sprechen Sie mit der\nPolizei oder einer\nOpferschutzeinrichtung, ob\nein Verbot oder eine\neinstweilige Verfügung\npasst.", .ende, e382c, linkEo `hoechstdauerMonate⟩
  | .pbJedenfalls => ⟨"k-pb-u14", "Sie haben jedenfalls\nAnspruch auf psychosoziale\nProzessbegleitung.\nVerlangen Sie auch die\njuristische, soweit nötig.\nEine Opferschutzeinrichtung\nhilft.", .ende, p66b, linkOs `psychosozialJedenfalls⟩
  | .pbVerlangen => ⟨"k-pb", "Verlangen Sie psychosoziale\nund juristische\nProzessbegleitung, am\nbesten schon vor der ersten\nEinvernahme. Sie wird\ngewährt, soweit sie zur\nWahrung Ihrer Rechte nötig\nist.", .ende, p66b, linkOs `prozessbegleitungZuGewaehren⟩
  | .pbNein => ⟨"k-pb-nein", "Keine Prozessbegleitung\nnach diesem Gesetz. Als\nPrivatbeteiligte können\nSie, wenn Sie sich keinen\nAnwalt leisten können,\nVerfahrenshilfe beantragen\n(Bild 4).", .ende, p67, linkOs `gehoertZurGruppe⟩
  | .pbUnklar => ⟨"k-pb-unklar", "Offen. Fragen Sie bei einer\nOpferschutzeinrichtung und\nverlangen Sie die\nProzessbegleitung trotzdem.", .ende, p66b, linkOs `gehoertZurGruppe⟩
  | .pvSpaet => ⟨"k-pv-spaet", "Im Strafverfahren zu spät.\nAnsprüche können Sie noch\nmit einer Klage beim\nZivilgericht verfolgen.\nVerjährung beachten: rasch\nberaten lassen.", .ende, p67, linkR `zurueckweisung⟩
  | .pvJetzt => ⟨"k-pv-jetzt", "Erklären Sie sich jetzt als\nPrivatbeteiligte: bei\nPolizei oder\nStaatsanwaltschaft, nach\nder Anklage beim Gericht.\nDie Höhe spätestens bis zum\nSchluss des\nBeweisverfahrens nennen.\nJederzeit zurückziehbar.", .ende, p67, linkR `zurueckweisung⟩
  | .pvSofort => ⟨"k-pv-sofort", "Offen, ob noch Zeit ist:\nErklären Sie sich sofort\nals Privatbeteiligte und\nnennen Sie die Höhe. Fragen\nSie beim Gericht nach.", .ende, p67, linkR `zurueckweisung⟩
  | .pvNein => ⟨"k-pv-nein", "Ohne Erklärung bekommen Sie\nim Strafverfahren keinen\nErsatz zugesprochen. Sie\nkönnen es sich bis zum\nSchluss des\nBeweisverfahrens anders\nüberlegen.", .ende, p67, linkR `zurueckweisung⟩
  | .vsVog => ⟨"k-vs-vog", "Kein Vorschuss, soweit\nIhnen Hilfe nach dem\nVerbrechensopfergesetz\nzusteht (Bilder 9 bis 12).", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsAntrag => ⟨"k-vs-antrag", "Beantragen Sie beim\nVorsitzenden des\nStrafgerichts einen\nVorschuss des Bundes. Er\nist möglich, wenn die\nZahlung offenbar an der\nStrafe scheitert. Lassen\nSie sich helfen.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsZivil => ⟨"k-vs-exek", "Kein Vorschuss. Haben Sie\nein Urteil, treiben Sie das\nGeld damit ein (Exekution).\nSonst lassen Sie prüfen,\nwie Sie Ersatz bekommen.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsUnklar => ⟨"k-vs-unklar", "Offen. Stellen Sie den\nAntrag, wenn die Strafe das\nZahlen verhindern könnte,\nund lassen Sie sich\nberaten.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .freiAmts => ⟨"k-frei-amts", "Sie werden von selbst\nverständigt, wenn der\nBeschuldigte aus der\nUntersuchungshaft\nfreikommt. Verlangen Sie\ndazu die Verständigung über\nFlucht und Entlassung aus\nder Strafhaft.", .ende, p172, linkOs `besondersSchutzbeduerftig⟩
  | .freiAntrag => ⟨"k-frei-antrag", "Beantragen Sie die\nVerständigung über die\nFreilassung, Flucht und\nEntlassung. Sonst erfahren\nSie davon vielleicht\nnichts.", .ende, p172, linkOs `besondersSchutzbeduerftig⟩
  | .akte => ⟨"k-akte", "Sie dürfen Akteneinsicht\nnehmen, soweit Ihre\nInteressen betroffen sind,\nauch ohne\nPrivatbeteiligung.", .ende, p68, linkOs `beurteilungDerSchutzbeduerftigkeit⟩
  | .fortAntrag => ⟨"k-fort", "Fortführung verlangen: bei\nder Staatsanwaltschaft\nbinnen 14 Tagen ab der\nVerständigung (oder\nZustellung der Begründung),\nsonst binnen 3 Monaten ab\nEinstellung. Gründe genau\nnennen; Beratung holen.", .ende, p195, linkR `hatRecht⟩
  | .kurator => ⟨"k-kurator", "Regen Sie beim\nPflegschaftsgericht einen\nKurator an und verständigen\nSie die Kinder- und\nJugendhilfe.", .ende, p66a, linkOs `kuratorAnzuregen⟩
  | .vertretung => ⟨"k-vertr", "Die gesetzliche Vertretung\nstellt die Anträge. Bei\nGewalt in der Familie kann\nfür Minderjährige auch die\nKinder- und Jugendhilfe die\neinstweilige Verfügung\nbeantragen.", .ende, a211, linkOs `kuratorAnzuregen⟩
  | .kindUnklar => ⟨"k-kind-unklar", "Offen. Holen Sie die\nKinder- und Jugendhilfe\noder eine\nOpferschutzeinrichtung dazu\nund regen Sie\nvorsichtshalber einen\nKurator an.", .ende, p66a, linkOs `kuratorAnzuregen⟩
  | .vogNichtTat => ⟨"k-vog-tat", "Keine Hilfe nach dem\nVerbrechensopfergesetz.\nAusnahme: Nach einem\nEinbruch in die selbst\nbewohnte Wohnung gibt es\nKrisenintervention.\nSchadenersatz bleibt\nmöglich.", .ende, v1, linkVa `Handlung.istVogTat⟩
  | .vogWeiter => ⟨"k-vog-weiter", "Grundsätzlich im Kreis.\nWeiter mit Bild 10.", .ende, v1, linkVa `Person.imKreis⟩
  | .vogNichtKreis => ⟨"k-vog-kreis", "Keine Hilfe nach diesem\nGesetz. Wurde die Tat in\neinem anderen EU-Staat\nbegangen und wohnen Sie in\nÖsterreich: Antrag auf\nEntschädigung dieses\nStaates beim\nSozialministeriumservice.\nNach Menschenhandel\ngesondert prüfen lassen.", .ende, v1, linkVa `Person.imKreis⟩
  | .vogUnklar => ⟨"k-vog-unklar", "Offen. Stellen Sie den\nAntrag beim\nSozialministeriumservice\nund lassen Sie es prüfen.", .ende, v9, linkVa `Person.imKreis⟩
  | .ausBeteiligt => ⟨"k-aus-bet", "Ausgeschlossen, wenn\nSie an der Tat\nbeteiligt waren oder\nden Täter ohne\nanerkannten Grund\nabsichtlich dazu\nveranlasst haben. Im\nZweifel trotzdem\nbeantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausRauf => ⟨"k-aus-rauf", "Ausgeschlossen, wenn\nSie an einer Rauferei\nteilgenommen und dabei\nverletzt wurden. Im\nZweifel beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausMitw => ⟨"k-aus-mitw", "Ausgeschlossen, wenn\nSie schuldhaft nicht\nzur Aufklärung\nbeigetragen haben. Im\nZweifel beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausSonst => ⟨"k-aus-sonst", "Ausgeschlossen, wenn\nSie auf Ersatz\nverzichtet haben oder\nein anderer Staat\ngleich leisten kann\n(nicht für EU-Bürger\nbei Tat in\nÖsterreich). Im\nZweifel beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausOffen => ⟨"k-aus-offen", "Offen: Ob Sie sich\ngrob fahrlässig einer\nGefahr ausgesetzt\nhaben, wird im\nEinzelfall beurteilt.\nTrotzdem beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausGrob => ⟨"k-aus-grob", "Ausgeschlossen, wenn\nsich ergibt, dass Sie\nsich ohne\nanerkennenswerten\nGrund grob fahrlässig\nder Gefahr ausgesetzt\nhaben.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausKeiner => ⟨"k-aus-nein", "Kein Ausschluss nach\ndiesen Fragen. Weiter\nmit Bild 11.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .fristGut => ⟨"k-frist-gut", "Antrag beim\nSozialministeriumservice\nstellen. Dann gibt es\nLeistungen ab dem Monat, in\ndem die Voraussetzungen\nerfüllt sind.", .ende, v10, linkVt `beginn⟩
  | .fristSpaet => ⟨"k-frist-spaet", "Trotzdem beantragen: Die\nmeisten Leistungen gibt es\ndann erst ab dem Monat nach\ndem Antrag. Für die\nPauschale ist das nicht\ngeregelt. Die Kosten für\nPsychotherapie sind ohne\nFrist.", .ende, v10, linkVt `beginn⟩
  | .fristKind => ⟨"k-frist-kind", "War das Opfer bei der Tat\nminderjährig: Die Pauschale\ngeht noch bis 3 Jahre nach\nEnde des Strafverfahrens,\nwenn die schwere Verletzung\nbestätigt ist. Andere\nLeistungen: 3 Jahre ab Tat.\nSofort beantragen.", .ende, v10, linkVt `beginn⟩
  | .p12 => ⟨"k-p12", "Einmalig 12 000\nEuro.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p8k => ⟨"k-p8", "Einmalig 8 000\nEuro.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p4 => ⟨"k-p4", "Einmalig 4 000\nEuro.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p2 => ⟨"k-p2", "Einmalig 2 000\nEuro.", .ende, v6a, linkVl `pauschaleCent⟩
  | .pKeine => ⟨"k-p0", "Keine Pauschale.\nHeilbehandlung\nkann zustehen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .pUnklar => ⟨"k-p-unklar", "Offen. Antrag\nstellen, Befunde\nbeilegen.", .ende, v6a, linkVl `pauschaleCent⟩

/-! ## Die Bilder -/

def jetztDiagramm : Diagramm :=
  zeichnen "Was brauche ich jetzt?\nBild 1 von 12" Blatt.kasten jetztBaum
def schutzDiagramm : Diagramm :=
  zeichnen "Schutz vor einer Person\nBild 2 von 12" Blatt.kasten schutzBaum
def begleitungDiagramm : Diagramm :=
  zeichnen "Prozessbegleitung\nBild 3 von 12" Blatt.kasten begleitungBaum
def privatDiagramm : Diagramm :=
  zeichnen "Ersatz im Strafverfahren\nBild 4 von 12" Blatt.kasten privatBaum
def vorschussDiagramm : Diagramm :=
  zeichnen "Zugesprochen, aber nicht bezahlt\nBild 5 von 12" Blatt.kasten vorschussBaum
def haftDiagramm : Diagramm :=
  zeichnen "Freilassung\nBild 6 von 12" Blatt.kasten haftBaum
def akteDiagramm : Diagramm :=
  zeichnen "Akte und Einstellung\nBild 7 von 12" Blatt.kasten akteBaum
def kinderDiagramm : Diagramm :=
  zeichnen "Kinder im Verfahren\nBild 8 von 12" Blatt.kasten kinderBaum
def tatDiagramm : Diagramm :=
  zeichnen "Verbrechensopfergesetz: Wer?\nBild 9 von 12" Blatt.kasten tatBaum
def ausschlussDiagramm : Diagramm :=
  zeichnen "Ausschlussgründe für Opfer\nBild 10 von 12" Blatt.kasten ausschlussBaum
def fristDiagramm : Diagramm :=
  zeichnen "Antrag und Fristen\nBild 11 von 12" Blatt.kasten fristBaum
def pauschaleDiagramm : Diagramm :=
  zeichnen "Pauschale: vorsätzliche Verletzung\nBild 12 von 12" Blatt.kasten pauschaleBaum

def diagramme : List Diagramm :=
  [jetztDiagramm, schutzDiagramm, begleitungDiagramm, privatDiagramm, vorschussDiagramm, haftDiagramm, akteDiagramm, kinderDiagramm, tatDiagramm, ausschlussDiagramm, fristDiagramm, pauschaleDiagramm]

def baeume : List (Baum Lage Blatt) :=
  [jetztBaum, schutzBaum, begleitungBaum, privatBaum, vorschussBaum, haftBaum, akteBaum, kinderBaum, tatBaum, ausschlussBaum, fristBaum, pauschaleBaum]

/-! ## Vergleich mit den Modellen -/

/-- **Satz:** Wer nicht sicher ist, nicht in akuter Gefahr zu sein, landet beim Notruf. -/
theorem notruf_zuerst (l : Lage) (h : l.sicher ≠ .ja) : auswerten l jetztBaum = .notruf := by
  simp [jetztBaum, jaSonst, auswerten, h]

/-- Antworten von Bild 8 für eine Person des Modells, die eine Tat im Sinn des § 1 erlitten hat. -/
def lagePerson (p : Person) : Lage :=
  { tat := .ja, inland := .ofBool (decide (p.tatort = .inland)),
    kreisInland := .ofBool (decide (p.staat ≠ .drittstaat) || p.rechtmaessigImInlandNach2005),
    kreisAusland := .ofBool (match p.staat with | .oesterreich nach => !nach | .unionOderEwr => p.aufenthaltVorTat | .drittstaat => false) }

/-- **Satz (§ 1 Abs 1, 6 und 7 VOG):** Bild 8 führt genau dann weiter, wenn die Person im Modell zum Kreis gehört. -/
theorem kreis_wie_modell (p : Person) : auswerten (lagePerson p) tatBaum = .vogWeiter ↔ p.imKreis = true := by
  unfold lagePerson VOG.Anspruch.Person.imKreis
  cases hs : p.staat with
  | oesterreich nach =>
    cases nach <;> cases p.tatort <;>
      simp [tatBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]
  | unionOderEwr =>
    cases p.tatort <;> cases p.aufenthaltVorTat <;>
      simp [tatBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]
  | drittstaat =>
    cases p.tatort <;> cases p.rechtmaessigImInlandNach2005 <;>
      simp [tatBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]

/-- Antworten von Bild 9 für das Verhalten eines Opfers im Modell. -/
def lageVerhalten (v : Verhalten) : Lage :=
  { nichtBeteiligt := .ofBool (!(v.beteiligt || v.veranlasst)), nichtRauferei := .ofBool (!v.raufhandel),
    mitgewirkt := .ofBool (!v.unterlassenMitzuwirken),
    keinVerzicht := .ofBool (!(v.verzichtet || (v.auslandsleistungMoeglich && !v.unionsbuergerInlandstat))), grob := v.grobAusgesetzt }

/-- Sagt der Kasten ‚ausgeschlossen‘? -/
def Blatt.ausschluss : Blatt → Wertung
  | .ausBeteiligt | .ausRauf | .ausMitw | .ausSonst | .ausGrob => .ja
  | .ausOffen => .offen
  | _ => .nein

/-- **Satz (§ 8 Abs 1 und 3 VOG):** Für die Pauschale sagt Bild 9 genau das, was das Modell sagt: ausgeschlossen, offen oder nicht. -/
theorem ausschluss_wie_modell (v : Verhalten) :
    (auswerten (lageVerhalten v) ausschlussBaum).ausschluss = opferAusgeschlossenW v .pauschalentschaedigung := by
  cases v with
  | mk beteiligt veranlasst grob raufhandel unterl verz ausl uni heil gleich =>
    cases beteiligt <;> cases veranlasst <;> cases grob <;> cases raufhandel <;> cases unterl <;> cases verz <;> cases ausl <;> cases uni <;>
      cases heil <;> cases gleich <;> decide

/-- Antworten von Bild 3 für eine Person des Modells. -/
def lageBegleitung (g : Prozessbegleitungsgruppe) (sexuell : Bool) (alter : Nat) : Lage :=
  { unter14Sexuell := .ofBool (sexuell && decide (alter < 14)), gruppe := gehoertZurGruppe g }

/-- **Satz (§ 66b Abs 1 StPO):** Bild 3 sagt ‚jedenfalls‘ genau wie das Modell und nennt sonst die Gruppe wie das Modell. -/
theorem begleitung_wie_modell (g : Prozessbegleitungsgruppe) (sexuell : Bool) (alter : Nat) :
    (auswerten (lageBegleitung g sexuell alter) begleitungBaum = .pbJedenfalls ↔
      psychosozialJedenfalls (.ofBool sexuell) alter = .besteht) ∧
    (¬(sexuell = true ∧ alter < 14) → (auswerten (lageBegleitung g sexuell alter) begleitungBaum = .pbVerlangen ↔ gehoertZurGruppe g = .ja)) := by
  unfold lageBegleitung StPO.OpferSchutzInformation.psychosozialJedenfalls
  cases sexuell <;> by_cases ha : alter < 14 <;> cases hg : gehoertZurGruppe g <;>
    simp [begleitungBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle, ha,
      Grundlagen.Wertung.Wertung.und, StPO.Verfahrensstellen.vonWertungHinreichend]

/-- **Satz (§ 67 Abs 3 und 4 StPO):** Nach dem Schluss des Beweisverfahrens weist das Modell die Erklärung als verspätet zurück, und Bild 4 sagt ‚zu spät‘. -/
theorem beweisverfahren_wie_modell :
    zurueckweisung false false .beweisverfahrenGeschlossen true = some .verspaetet ∧
    zurueckweisung false true .beweisverfahren true = none ∧
    auswerten { ersatz := .ja, beweisGeschlossen := .ja } privatBaum = .pvSpaet ∧
    auswerten { ersatz := .ja, beweisGeschlossen := .nein } privatBaum = .pvJetzt := by
  decide

/-- **Satz (§ 66a Abs 3 StPO):** Bild 7 sagt ‚Kurator‘ genau dann, wenn das Modell für ein Kind den Kurator anzuregen verlangt. -/
theorem kurator_wie_modell (verdaechtig widerstreit keiner : Bool) :
    kuratorAnzuregen true (.ofBool verdaechtig) (.ofBool widerstreit) (.ofBool keiner) = .besteht ↔
      auswerten { konflikt := .ofBool (verdaechtig || widerstreit || keiner) } kinderBaum = .kurator := by
  cases verdaechtig <;> cases widerstreit <;> cases keiner <;> decide

/-- Antworten von Bild 11. -/
def lagePauschale (schwer laenger dauer : Bool) (pflege : Nat) : Lage :=
  { dauerfolgen := .ofBool dauer, pflege5 := .ofBool (decide (5 ≤ pflege)), schwer := .ofBool schwer, laenger3 := .ofBool laenger }

/-- Der Betrag eines Kastens in Cent. -/
def Blatt.cent : Blatt → Option Nat
  | .p12 => some 1200000
  | .p8k => some 800000
  | .p4 => some 400000
  | .p2 => some 200000
  | _ => none

/-- **Satz (§ 6a VOG):** Für eine vorsätzliche Körperverletzung nennt Bild 11 den Betrag des Modells. -/
theorem pauschale_wie_modell (k : StGB.Delikte.Koerperverletzung) (laenger dauer : Bool) (pflege : Nat)
    (ht : (VOG.Anspruch.handlungKv k).istVogTat = true) :
    (auswerten (lagePauschale (StGB.Delikte.istSchwereKv k) laenger dauer pflege) pauschaleBaum).cent = pauschaleCent k laenger dauer pflege := by
  unfold lagePauschale VOG.Leistungen.pauschaleCent
  rw [ite_eq_left ht]
  cases dauer <;> cases laenger <;> cases StGB.Delikte.istSchwereKv k <;> by_cases h : 5 ≤ pflege <;>
    simp [pauschaleBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle, Blatt.cent, h,
      VOG.Leistungen.betrag2000, VOG.Leistungen.betrag4000, VOG.Leistungen.betrag8000, VOG.Leistungen.betrag12000]

/-- **Satz:** Die Zahlen in den Bildern: Betretungsverbot 2 Wochen, mit Antrag höchstens 4; Verfügung 6 und 12 Monate; die Dreijahresfrist nach § 10 VOG. -/
theorem zahlen_wie_modell :
    SPG.Betretungsverbot.ende 0 .keinAntrag = 14 ∧ SPG.Betretungsverbot.ende 0 (.antrag 5 100) = 28 ∧
    hoechstdauerMonate .wohnung = 6 ∧ hoechstdauerMonate .allgemein = 12 ∧
    VOG.Antrag.fristwahrung 0 35 = .ja ∧ VOG.Antrag.fristwahrung 0 36 = .offen ∧ VOG.Antrag.fristwahrung 0 38 = .nein ∧
    VOG.Antrag.beiVerspaetungZuErbringen .pauschalentschaedigung = false := by
  decide

/-! ## Erreichbarkeit und Zeichnung -/

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : (baeume.flatMap Baum.blaetter).eraseDups.length = 47 := by
  decide +kernel

/-- **Satz:** Alle zwölf Bilder sind wohlgeformt, verlinkt, und kein ‚Offen‘-Kasten liegt nur hinter einem nicht gezeichneten Pfeil. -/
theorem bilder_in_ordnung :
    diagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧ offeneGezeichnet Blatt.kasten baeume = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei ihren ersten Fragen. -/
theorem bilder_anfang :
    diagramme.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["sicher"], ["verbot"], ["u14"], ["ersatz"], ["zuerkannt"], ["besonders"], ["einstellung"], ["vertreter"], ["tat"], ["beteiligt"], ["kind"], ["dauer"]] := by
  decide +kernel

end AustrianLawLean.StPO.DiagrammOpfer
