import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.VOG.Leistungen
import AustrianLawLean.VOG.Ausschluss
import AustrianLawLean.VOG.Antrag
import AustrianLawLean.StPO.OpferSchutzInformation
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Mandatsverfahren
import AustrianLawLean.StPO.VorschussBundOpfer
import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.EO.Gewaltschutz

/-!
# Entscheidungsbaum: Opfer einer Straftat, welche Hilfe bekomme ich?

Fassung: RIS, geltende Fassung am 30. Dezember 2026, verglichen mit dem 1. Jänner 2027 (die verwendeten Paragraphen gleich),
CC BY 4.0. StPO §§ 66 (`NOR40267162`), 66a (`NOR40250148`), 66b (`NOR40267163`), 67 (`NOR40229378`), 68 (`NOR40217875`),
172 (`NOR40181047`), 87 (`NOR40050546`), 88 (`NOR40124599`), 194 (`NOR40164027`), 195 (`NOR40267189`), 196
(`NOR40181051`), 366 (`NOR40093422`), 373a (`NOR40093435`), 491 (`NOR40164043`); VOG §§ 1 (`NOR40218026`), 2, 6a (`NOR40149735`), 7 (`NOR40149736`), 16, 8
(`NOR40218027`), 9 (`NOR40278484`), 10 (`NOR40218028`); SPG § 38a (`NOR40235793`); EO §§ 382b (`NOR40233896`), 382c
(`NOR40233899`), 382d (`NOR40233901`), 382e (`NOR40233916`), 387 (`NOR40233907`); ABGB § 211 (`NOR40233200`).

Zwölf Bilder: was jetzt, Schutz, Prozessbegleitung, Privatbeteiligung, Vorschuss, Freilassung, Akte, Kinder, und vier zum
Verbrechensopfergesetz.

## Befunde

* **Gefahr zuerst (`notruf_zuerst`):** Wer die Gefahr nicht verneint, landet beim Notruf.
* **Vergleiche mit den Modellen:** `kreis_wie_modell`, `ausschluss_wie_modell`, `begleitung_wie_modell`, `beweisverfahren_wie_modell`,
  `kurator_wie_modell`, `einspruch_wie_modell`, `pauschale_wie_modell`, `zahlen_wie_modell`.

## Lesarten und Vorbehalte

* Dass die Prozessbegleitung für Anspruchsberechtigte kostenlos ist, sagt der gelesene Wortlaut (§ 66b, § 381 Abs 1 Z 9 StPO)
  nicht ausdrücklich; die Kästen nennen es als Auskunft des Bundeskanzleramts (Webseite zur Prozessbegleitung).
* § 65 Z 1 lit b lässt offen, ob ‚andere Angehörige, die Zeugen der Tat waren‘ Angehörige der getöteten Person sind; wer ohne
  Todesfall miterlebt hat, landet bei ‚Offen, trotzdem verlangen‘.
* § 7 VOG sagt nichts über Staatsangehörigkeit oder Aufenthalt der Person, die das Begräbnis bezahlt hat: ‚Antrag stellen‘.
* Die Pauschale nach verspätetem Antrag: § 10 Abs 1 Satz 2 nennt § 2 Z 10 nicht (BVwG W261 2343459-1, nur ‚der Vollständigkeit
  halber‘ zur alten Fassung).
* ‚Erforderlich‘ (§ 66b) ist eine Wertung und im Bild nicht gefragt; der Kasten nennt die Bedingung.
* Ob eine Vereitelung nach § 373a „offenbar“ ist und ob sie zumutbar hinzunehmen wäre, entscheidet das Gericht.

## Nicht modelliert

Anzeige, Verfahren bei Privatanklage, Schadenersatz im Zivilverfahren, die Pauschale vor dem 1. April 2013 (§ 16 Abs 10 und
13 VOG), Bestattungskosten und Krisenintervention für Taten vor dem 1. April 2013, Leistungen nach §§ 3 bis 5 VOG (Verdienstentgang,
Heilfürsorge, mit einkommensabhängigen Grenzen), Hilfe für Hinterbliebene nach § 8 Abs 2 VOG, Verfahren beim
Sozialministeriumservice, Ansprüche nach dem Amtshaftungsgesetz. Die Fragen zur Einstellung (Bild 7) und zur
Zeugenschaft haben kein Modell.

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
  gefahr : Wertung := .offen
  brauchtSchutz : Wertung := .offen
  verfahren : Wertung := .offen
  verbot : Wertung := .offen
  unzumutbar : Wertung := .offen
  verfolgt : Wertung := .offen
  wohnung : Wertung := .offen
  unter14Sexuell : Wertung := .offen
  gruppe : Wertung := .offen
  zeuge : Wertung := .offen
  ersatz : Wertung := .offen
  beweisGeschlossen : Wertung := .offen
  vorherErklaert : Wertung := .offen
  zuerkannt : Wertung := .offen
  vog : Wertung := .offen
  wegenStrafe : Wertung := .offen
  besonders : Wertung := .offen
  strafverfuegung : Wertung := .offen
  einstellung : Wertung := .offen
  staatsanwalt : Wertung := .offen
  konflikt : Wertung := .offen
  begraebnis : Wertung := .offen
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
  tatAb2013 : Wertung := .offen

inductive Blatt where
  | notruf
  | zuSchutz
  | zuRechte
  | zuGeld
  | verbotLaeuft
  | evWohnung
  | evAllgemein
  | evPrivat
  | unklarSchutz
  | pbJedenfalls
  | pbVerlangen
  | pbNein
  | pbUnklar
  | pvErklaert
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
  | einspruch
  | fortAntrag
  | fortGericht
  | fortUnklar
  | kurator
  | vertretung
  | kindUnklar
  | bestattung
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
  | fristUnklar
  | p12
  | p8k
  | p4
  | p2
  | pKeine
  | pUnklar
  | pAlt
  deriving DecidableEq, Repr

/-- Eine Frage mit ‚ja‘ und ‚nein oder unsicher‘: Unsicher geht den vorsichtigen Weg. -/
def jaSonst (id text : String) (wert : Lage → Wertung) (nor url : String) (ja sonst : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nunsicher", wert := fun l => if wert l = .ja then 0 else 1 }
    fun i => if i = 0 then ja else sonst

/-- Wie `jaSonst`, nur umgekehrt: Allein ein ‚nein‘ geht weiter, ‚ja‘ oder ‚unsicher‘ den vorsichtigen Weg. -/
def neinSonst (id text : String) (wert : Lage → Wertung) (nor url : String) (nein sonst : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 2, antwort := fun i => if i = 0 then "ja oder\nunsicher" else "nein", wert := fun l => if wert l = .nein then 1 else 0 }
    fun i => if i = 0 then sonst else nein

def linkSpg (n : Lean.Name) : String := docs `AustrianLawLean.SPG.Betretungsverbot (`AustrianLawLean.SPG.Betretungsverbot ++ n)
def linkEo (n : Lean.Name) : String := docs `AustrianLawLean.EO.Gewaltschutz (`AustrianLawLean.EO.Gewaltschutz ++ n)
def linkOs (n : Lean.Name) : String := docs `AustrianLawLean.StPO.OpferSchutzInformation (`AustrianLawLean.StPO.OpferSchutzInformation ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.StPO.Rechte (`AustrianLawLean.StPO.Rechte ++ n)
def linkM (n : Lean.Name) : String := docs `AustrianLawLean.StPO.Mandatsverfahren (`AustrianLawLean.StPO.Mandatsverfahren ++ n)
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
def p87 : String := "NOR40050546"
def p195 : String := "NOR40267189"
def p491 : String := "NOR40164043"
def p366 : String := "NOR40093422"
def p373a : String := "NOR40093435"
def v1 : String := "NOR40218026"
def v7 : String := "NOR40149736"
def v6a : String := "NOR40149735"
def v8 : String := "NOR40218027"
def v9 : String := "NOR40278484"
def v10 : String := "NOR40218028"
def e382b : String := "NOR40233896"
def e382c : String := "NOR40233899"
def e382d : String := "NOR40233901"
def a211 : String := "NOR40233200"

/-! ## Die Bäume -/

def jetztBaum : Baum Lage Blatt :=
  neinSonst "gefahr" "Ist jemand in Gefahr?" Lage.gefahr spg (linkSpg `darfAnordnen)
 (neinSonst "schutz" "Brauchen Sie Schutz vor\neiner Person?" Lage.brauchtSchutz spg (linkSpg `darfAnordnen)
 (jaSonst "verfahren" "Geht es um Ihre Rechte im\nStrafverfahren (Anzeige,\nAkte, Haft, Ersatz)?" Lage.verfahren p66 (linkOs `gehoertZurGruppe)
 (.blatt .zuRechte)
 (.blatt .zuGeld))
 (.blatt .zuSchutz))
 (.blatt .notruf)

def schutzBaum : Baum Lage Blatt :=
  jaSonst "verbot" "Hat die Polizei ein\nBetretungsverbot\nausgesprochen?" Lage.verbot spg (linkSpg `ende)
 (.blatt .verbotLaeuft)
 (Baum.fragen3 "unzumutbar" "Macht Ihnen die Person\ndurch körperlichen Angriff,\nDrohung damit oder ein\nVerhalten, das die\npsychische Gesundheit\nerheblich beeinträchtigt,\nZusammenleben oder Treffen\nunzumutbar?" Lage.unzumutbar e382c (linkEo `hoechstdauerMonate)
 (Baum.fragen3 "wohnt" "Wohnen Sie mit der Person\nin einer Wohnung, die Sie\ndringend brauchen?" Lage.wohnung e382b (linkEo `hoechstdauerMonate)
 (.blatt .evWohnung) (.blatt .evAllgemein) (.blatt .unklarSchutz))
 (Baum.fragen3 "verfolgt" "Werden Sie verfolgt oder\nbloßgestellt (auch im\nNetz)?" Lage.verfolgt e382d (linkEo `hoechstdauerMonate)
 (.blatt .evPrivat) (.blatt .unklarSchutz) (.blatt .unklarSchutz))
 (.blatt .unklarSchutz))

def begleitungBaum : Baum Lage Blatt :=
  jaSonst "u14" "Unter 14 und\nmöglicherweise in der\nsexuellen Selbstbestimmung\nverletzt?" Lage.unter14Sexuell p66b (linkOs `psychosozialJedenfalls)
 (.blatt .pbJedenfalls)
 (Baum.fragen3 "gruppe" "Gewalt, gefährliche\nDrohung, sexuelle Tat,\nausgenützte Abhängigkeit,\nStalking, Verhetzung oder\nTerror? Im Netz oder per\nTelefon: Cybermobbing,\nBeleidigung, üble Nachrede,\nVerleumdung, Vorwurf einer\nerledigten Straftat?\nAngehörige eines\nTodesopfers? Als Kind\nZeugin oder Zeuge von\nGewalt?" Lage.gruppe p66b (linkOs `gehoertZurGruppe)
 (.blatt .pbVerlangen)
 (neinSonst "zeuge" "Haben Sie als Angehörige\ndie Tat miterlebt, ohne\ndass jemand gestorben ist?" Lage.zeuge p66b (linkOs `gehoertZurGruppe)
 (.blatt .pbNein) (.blatt .pbUnklar))
 (.blatt .pbUnklar))

def privatBaum : Baum Lage Blatt :=
  Baum.fragen3 "ersatz" "Wollen Sie Schadenersatz\noder Schmerzengeld im\nStrafverfahren?" Lage.ersatz p67 (linkR `zurueckweisung)
 (Baum.fragen3 "schluss" "Ist das Beweisverfahren in\nder Hauptverhandlung schon\ngeschlossen?" Lage.beweisGeschlossen p67 (linkR `zurueckweisung)
 (Baum.fragen3 "erklaert" "Haben Sie sich schon vorher\nals Privatbeteiligte\nerklärt und die Höhe\ngenannt?" Lage.vorherErklaert p67 (linkR `zurueckweisung)
 (.blatt .pvErklaert) (.blatt .pvSpaet) (.blatt .pvSofort)) (.blatt .pvJetzt) (.blatt .pvSofort)) (.blatt .pvNein) (.blatt .pvSofort)

def vorschussBaum : Baum Lage Blatt :=
  Baum.fragen3 "zuerkannt" "Wurde Ihnen Ersatz wegen\nTod, Verletzung, Krankheit\noder Vermögensschaden\nrechtskräftig zugesprochen\n(Urteil oder anderer\nExekutionstitel)?" Lage.zuerkannt p373a (linkVs `vorschussGewaehrbar)
 (Baum.fragen3 "vogda" "Steht Ihnen Hilfe nach dem\nVerbrechensopfergesetz für\ndenselben Schaden zu?" Lage.vog p373a (linkVs `vorschussGewaehrbar)
 (.blatt .vsVog) (Baum.fragen3 "strafe" "Zahlt die Person nicht,\nvor allem weil sie ihre Haft\nverbüßt oder die Geldstrafe\nzahlt?" Lage.wegenStrafe p373a (linkVs `vorschussGewaehrbar)
 (.blatt .vsAntrag) (.blatt .vsZivil) (.blatt .vsUnklar)) (.blatt .vsUnklar)) (.blatt .vsZivil) (.blatt .vsUnklar)

def haftBaum : Baum Lage Blatt :=
  jaSonst "besonders" "Wurden Sie möglicherweise\ndurch Gewalt, Drohung oder\nsexuelle Tat verletzt,\nwäre ein Betretungsverbot\nmöglich, oder sind Sie\nunter 18?" Lage.besonders p172 (linkOs `besondersSchutzbeduerftig)
 (.blatt .freiAmts)
 (.blatt .freiAntrag)

def akteBaum : Baum Lage Blatt :=
  neinSonst "strafverf" "Haben Sie eine Strafverfügung\n(Strafe ohne Verhandlung)\nbekommen und sind damit\nnicht einverstanden?" Lage.strafverfuegung p491 (linkM `einspruchKommtZu)
 (Baum.fragen3 "einstellung" "Wurde das Verfahren\neingestellt und wollen\nSie, dass es weitergeht?" Lage.einstellung p195 (linkR `hatRecht)
 (Baum.fragen3 "sta" "Hat die Staatsanwaltschaft\neingestellt (nicht das\nGericht, keine Diversion)?" Lage.staatsanwalt p195 (linkR `hatRecht)
 (.blatt .fortAntrag) (.blatt .fortGericht) (.blatt .fortUnklar))
 (.blatt .akte) (.blatt .fortUnklar))
 (.blatt .einspruch)

def kinderBaum : Baum Lage Blatt :=
  Baum.fragen3 "vertreter" "Ist die Person, die das\nKind vertritt, selbst\nverdächtig, in einem\nInteressenkonflikt oder\nnicht verfügbar?" Lage.konflikt p66a (linkOs `kuratorAnzuregen)
 (.blatt .kurator) (.blatt .vertretung) (.blatt .kindUnklar)

def tatBaum : Baum Lage Blatt :=
  neinSonst "begraebnis" "Ist jemand durch eine\nGewalttat gestorben, und\nhaben Sie das Begräbnis\nbezahlt?" Lage.begraebnis v7 (linkVl `Leistung)
 (Baum.fragen3 "tat" "Durch eine vorsätzliche Tat\n(mehr als 6 Monate Strafe):\nverletzt oder krank (auch\nals Unbeteiligte), Schock\nmit Krankheitswert (auch\nTat an anderen), Brille oder\nZahnersatz beschädigt, oder\nunterhaltspflichtige Person\ngestorben? (Auch Täter\nunbekannt oder schuldlos.)" Lage.tat v1 (linkVa `Handlung.istVogTat)
 (Baum.fragen3 "inland" "Wurde die Tat in\nÖsterreich begangen (auch\nösterreichisches Schiff\noder Flugzeug)?" Lage.inland v1 (linkVa `Person.imKreis)
 (Baum.fragen3 "kreisin" "Österreicher oder\nEU-/EWR-Bürger, oder damals\nrechtmäßig in Österreich\n(Taten ab Juli 2005)?" Lage.kreisInland v1 (linkVa `Person.imKreis)
 (.blatt .vogWeiter) (.blatt .vogNichtKreis) (.blatt .vogUnklar)) (Baum.fragen3 "kreisaus" "Österreicher (schon bei\nder Tat) oder\nEU-/EWR-Bürger, der schon\nvorher rechtmäßig in\nÖsterreich wohnte?" Lage.kreisAusland v1 (linkVa `Person.imKreis)
 (.blatt .vogWeiter) (.blatt .vogNichtKreis) (.blatt .vogUnklar)) (.blatt .vogUnklar)) (.blatt .vogNichtTat) (.blatt .vogUnklar))
 (.blatt .bestattung)

def ausschlussBaum : Baum Lage Blatt :=
  jaSonst "beteiligt" "Sicher weder an der Tat\nbeteiligt noch den Täter\nabsichtlich dazu\nveranlasst?" Lage.nichtBeteiligt v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "rauf" "Sicher nicht bei einer\nRauferei verletzt, an der\nSie teilgenommen haben?" Lage.nichtRauferei v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "mitw" "Haben Sie bei der\nAufklärung mitgeholfen\n(oder nichts schuldhaft\nunterlassen)?" Lage.mitgewirkt v8 (linkVs8 `opferAusgeschlossenW)
 (jaSonst "verzicht" "Weder auf Schadenersatz\nverzichtet noch gleiche\nLeistungen eines anderen\nStaates möglich?" Lage.keinVerzicht v8 (linkVs8 `opferAusgeschlossenW)
 (Baum.fragen3 "grob" "Haben Sie sich ohne guten\nGrund grob fahrlässig in\nGefahr begeben?" Lage.grob v8 (linkVs8 `opferAusgeschlossenW)
 (.blatt .ausGrob) (.blatt .ausKeiner) (.blatt .ausOffen))
 (.blatt .ausSonst))
 (.blatt .ausMitw))
 (.blatt .ausRauf))
 (.blatt .ausBeteiligt)

def fristBaum : Baum Lage Blatt :=
  neinSonst "kind" "War das Opfer bei der Tat\nminderjährig, geht es um\nSchmerzengeld, und läuft\ndas Strafverfahren noch\noder endete es vor weniger\nals 3 Jahren?" Lage.kindSonder v10 (linkVt `beginn)
 (Baum.fragen3 "drei" "Liegt die Verletzung oder\nder Todesfall weniger als\n3 Jahre zurück?" Lage.unterDrei v10 (linkVt `beginn)
 (.blatt .fristGut)
 (.blatt .fristSpaet)
 (.blatt .fristUnklar))
 (.blatt .fristKind)

def pauschaleBaum : Baum Lage Blatt :=
  jaSonst "ab2013" "Wurde die Tat ab dem\n1. April 2013 begangen?" Lage.tatAb2013 v6a (linkVl `pauschaleCent)
 (Baum.fragen3 "dauer" "Für immer oder lange Zeit:\nSehen, Hören, Sprache oder\nFortpflanzung verloren oder\nschwer geschädigt, erhebliche\nVerstümmelung, auffallende\nVerunstaltung, Verletzung der\nGenitalien mit bleibenden\nFolgen, schweres Leiden,\nSiechtum oder\nBerufsunfähigkeit?" Lage.dauerfolgen v6a (linkVl `pauschaleCent)
 (Baum.fragen3 "pflege" "Pflegegeld ab Stufe 5\ndeswegen?" Lage.pflege5 v6a (linkVl `pauschaleCent)
 (.blatt .p12) (.blatt .p8k) (.blatt .pUnklar)) (Baum.fragen3 "schwer" "Schwere Verletzung, oder\nlänger als 24 Tage krank\n(auch seelisch) oder\narbeitsunfähig?" Lage.schwer v6a (linkVl `pauschaleCent)
 (Baum.fragen3 "lang" "Dauert die Folge länger\nals 3 Monate?" Lage.laenger3 v6a (linkVl `pauschaleCent)
 (.blatt .p4) (.blatt .p2) (.blatt .pUnklar)) (.blatt .pKeine) (.blatt .pUnklar)) (.blatt .pUnklar))
 (.blatt .pAlt)

/-! ## Die Texte -/

def Blatt.kasten : Blatt → Kasten
  | .notruf => ⟨"k-notruf", "Rufen Sie jetzt die\nPolizei: 133 oder den\nNotruf 112. Bringen Sie\nsich in Sicherheit.", .ende, spg, linkSpg `darfAnordnen⟩
  | .zuSchutz => ⟨"k-zu2", "Weiter mit Bild 2: Schutz\nvor der Person. Danach\nauch Bild 9 ansehen\n(Frist 3 Jahre).", .ende, spg, linkSpg `darfAnordnen⟩
  | .zuRechte => ⟨"k-zu3", "Weiter mit den Bildern 3\nbis 8: Ihre Rechte im\nStrafverfahren. Danach auch\nBild 9 ansehen\n(Frist 3 Jahre).", .ende, p66, linkOs `gehoertZurGruppe⟩
  | .zuGeld => ⟨"k-zu8", "Weiter mit den Bildern 9\nbis 12: Geld und\nLeistungen. Ihre Rechte im\nVerfahren: Bilder 3 bis 8.", .ende, v1, linkVa `Person.imKreis⟩
  | .verbotLaeuft => ⟨"k-verbot", "Das Verbot gilt 2 Wochen.\nBeantragen Sie sofort, in\nden ersten Tagen, beim\nBezirksgericht an Ihrem\nWohnort eine einstweilige\nVerfügung (§ 382b oder\n§ 382c EO). Nur wenn die\nPolizei binnen der 2 Wochen\nvom Gericht davon erfährt,\ngilt das Verbot weiter\n(höchstens 4 Wochen).\nLäuft schon ein Zivil-\nverfahren (etwa Scheidung):\nbei diesem Gericht.\nHolen Sie sich Hilfe.", .ende, spg, linkSpg `ende⟩
  | .evWohnung => ⟨"k-ev-w", "Beantragen Sie beim\nBezirksgericht an Ihrem\nWohnort eine einstweilige\nVerfügung: Die Person muss\ndie Wohnung verlassen (bis\n6 Monate; bei Scheidung\nauch bis zu deren Ende).\nKontakt- und Näheverbot bis\n1 Jahr. Bei Gefahr rufen\nSie die Polizei.", .ende, e382b, linkEo `hoechstdauerMonate⟩
  | .evAllgemein => ⟨"k-ev-a", "Beantragen Sie beim\nBezirksgericht an Ihrem\nWohnort ein Kontakt- und\nNäheverbot (bis 1 Jahr).\nBei Verfolgung oder\nBloßstellen auch nach\n§ 382d EO. Bei Gefahr\nrufen Sie die Polizei.", .ende, e382c, linkEo `hoechstdauerMonate⟩
  | .unklarSchutz => ⟨"k-unklar-schutz", "Offen. Sprechen Sie mit der\nPolizei oder einer\nOpferschutzeinrichtung, ob\nein Verbot oder eine\neinstweilige Verfügung\npasst.", .ende, e382c, linkEo `hoechstdauerMonate⟩
  | .pbJedenfalls => ⟨"k-pb-u14", "Sie haben jedenfalls\nAnspruch auf psychosoziale\nProzessbegleitung.\nVerlangen Sie auch die\njuristische, soweit nötig.\nEine Opferschutzeinrichtung\nhilft. Für Anspruchs-\nberechtigte kostenlos\n(Auskunft des\nBundeskanzleramts).", .ende, p66b, linkOs `psychosozialJedenfalls⟩
  | .pbVerlangen => ⟨"k-pb", "Verlangen Sie psychosoziale\nund juristische\nProzessbegleitung, am\nbesten schon vor der ersten\nEinvernahme. Sie wird\ngewährt, soweit sie zur\nWahrung Ihrer Rechte nötig\nist. Für Anspruchs-\nberechtigte kostenlos\n(Auskunft des\nBundeskanzleramts).", .ende, p66b, linkOs `prozessbegleitungZuGewaehren⟩
  | .pbNein => ⟨"k-pb-nein", "Keine Prozessbegleitung\nnach diesen Fragen. Im\nZweifel trotzdem fragen.\nAls Privatbeteiligte kann\nVerfahrenshilfe möglich\nsein (Bild 4).", .ende, p66b, linkOs `gehoertZurGruppe⟩
  | .pbUnklar => ⟨"k-pb-unklar", "Offen. Fragen Sie bei einer\nOpferschutzeinrichtung und\nverlangen Sie die\nProzessbegleitung trotzdem.", .ende, p66b, linkOs `gehoertZurGruppe⟩
  | .pvErklaert => ⟨"k-pv-erklaert", "Rechtzeitig. Das\nGericht entscheidet\nmit dem Urteil. Bei\nFreispruch, oder\nwenn es Sie auf den\nZivilweg verweist:\nsofort beraten\nlassen und rasch\nklagen.", .ende, p366, linkR `zurueckweisung⟩
  | .pvSpaet => ⟨"k-pv-spaet", "Im Strafverfahren\nzu spät. Ansprüche\nnur noch mit Klage\nbeim Zivilgericht.\nSofort beraten\nlassen und rasch\nklagen: Verjährung\nbeachten.", .ende, p67, linkR `zurueckweisung⟩
  | .pvJetzt => ⟨"k-pv-jetzt", "Erklären Sie sich jetzt als\nPrivatbeteiligte: bei\nPolizei oder\nStaatsanwaltschaft, nach\nder Anklage beim Gericht.\nHöhe spätestens bis zum\nSchluss des Beweis-\nverfahrens nennen.\nJederzeit zurückziehbar.\nOhne juristische Prozess-\nbegleitung: Verfahrenshilfe\n(Anwalt ohne Kosten), wenn\nnötig und Sie ihn nicht\nbezahlen können. Verweist\ndas Gericht Sie auf den\nZivilweg: rasch klagen.", .ende, p67, linkR `zurueckweisung⟩
  | .pvSofort => ⟨"k-pv-sofort", "Offen, ob noch Zeit\nist: Erklären Sie\nsich sofort als\nPrivatbeteiligte und\nnennen Sie die Höhe.\nFragen Sie beim\nGericht nach.", .ende, p67, linkR `zurueckweisung⟩
  | .pvNein => ⟨"k-pv-nein", "Ohne Erklärung\nbekommen Sie im\nStrafverfahren keinen\nErsatz. Nicht warten:\nDas Verfahren kann\nohne Verhandlung enden\n(Diversion,\nEinstellung,\nStrafverfügung).", .ende, p67, linkR `zurueckweisung⟩
  | .vsVog => ⟨"k-vs-vog", "Kein Vorschuss, soweit\nIhnen Hilfe nach dem\nVerbrechensopfergesetz\nzusteht (Bilder 9 bis 12).", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsAntrag => ⟨"k-vs-antrag", "Beantragen Sie beim\nVorsitzenden des\nStrafgerichts einen\nVorschuss des Bundes. Er\nist möglich, wenn die\nZahlung offenbar an der\nStrafe scheitert. Kein\nVorschuss, wenn Ihnen das\nHinnehmen offenbar zumutbar\nist, bei Gründen wie in\nBild 10 oder soweit ein\nDritter zahlen muss (außer\ndas durchzusetzen ist\nunzumutbar oder offenbar\naussichtslos). Höchstens,\nwas ohne Strafvollzug in\n1 Jahr gezahlt worden wäre.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsZivil => ⟨"k-vs-exek", "Derzeit kein Vorschuss. Ist\ndas Urteil noch nicht\nrechtskräftig: danach noch\neinmal prüfen. Ist es\nrechtskräftig, treiben Sie\ndas Geld damit ein\n(Exekution). Sonst lassen\nSie prüfen, wie Sie Ersatz\nbekommen.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .vsUnklar => ⟨"k-vs-unklar", "Offen. Stellen Sie den\nAntrag, wenn die Strafe das\nZahlen verhindern könnte,\nund lassen Sie sich\nberaten.", .ende, p373a, linkVs `vorschussGewaehrbar⟩
  | .freiAmts => ⟨"k-frei-amts", "Sie werden von selbst\nverständigt, wenn der\nBeschuldigte aus der\nUntersuchungshaft\nfreikommt. Verlangen Sie\ndazu die Verständigung über\nFlucht und Entlassung aus\nder Strafhaft.", .ende, p172, linkOs `besondersSchutzbeduerftig⟩
  | .freiAntrag => ⟨"k-frei-antrag", "Beantragen Sie die\nVerständigung über die\nFreilassung, Flucht und\nEntlassung. Sonst erfahren\nSie davon vielleicht\nnichts.", .ende, p172, linkOs `besondersSchutzbeduerftig⟩
  | .akte => ⟨"k-akte", "Sie dürfen Akteneinsicht\nnehmen, soweit Ihre\nInteressen betroffen sind,\nauch ohne\nPrivatbeteiligung.", .ende, p68, linkOs `beurteilungDerSchutzbeduerftigkeit⟩
  | .einspruch => ⟨"k-einspruch", "Sie können binnen 4 Wochen ab\nZustellung schriftlich\nEinspruch erheben, beim\nGericht, das die Strafverfügung\nerlassen hat. Dann gibt es eine\nVerhandlung. Ohne Einspruch\nwirkt sie wie ein Urteil.\nSofort beraten lassen.", .ende, p491, linkM `einspruchErhoben⟩
  | .fortAntrag => ⟨"k-fort", "Fortführung verlangen bei\nder Staatsanwaltschaft:\nbinnen 14 Tagen ab der\nVerständigung; wer binnen\n14 Tagen eine Begründung\nverlangt hat, 14 Tage ab\nderen Zustellung. Nur wenn\nSie nicht verständigt\nwurden: 3 Monate ab\nEinstellung. Gründe genau\nnennen. Abgewiesen: 90 Euro\n(Minderjährige nichts).", .ende, p195, linkR `hatRecht⟩
  | .kurator => ⟨"k-kurator", "Regen Sie beim\nPflegschaftsgericht einen\nKurator an und verständigen\nSie die Kinder- und\nJugendhilfe.", .ende, p66a, linkOs `kuratorAnzuregen⟩
  | .vertretung => ⟨"k-vertr", "Die gesetzliche Vertretung\nstellt die Anträge. Stellt\nsie eine nötige\neinstweilige Verfügung\nnicht unverzüglich, kann\ndie Kinder- und Jugendhilfe\nsie beantragen.", .ende, a211, linkOs `kuratorAnzuregen⟩
  | .kindUnklar => ⟨"k-kind-unklar", "Offen. Holen Sie die\nKinder- und Jugendhilfe\noder eine\nOpferschutzeinrichtung dazu\nund regen Sie\nvorsichtshalber einen\nKurator an.", .ende, p66a, linkOs `kuratorAnzuregen⟩
  | .vogNichtTat => ⟨"k-vog-tat", "Keine Hilfe nach dem\nVerbrechensopfergesetz\nnach diesen Fragen.\nAusnahme: Nach einem\nEinbruch in die selbst\nbewohnte Wohnung gibt es\nKrisenintervention. Im\nZweifel trotzdem\nbeantragen.", .ende, v1, linkVa `Handlung.istVogTat⟩
  | .vogWeiter => ⟨"k-vog-weiter", "Grundsätzlich im Kreis.\nWeiter mit Bild 10.", .ende, v1, linkVa `Person.imKreis⟩
  | .vogNichtKreis => ⟨"k-vog-kreis", "Keine Hilfe nach diesem\nGesetz. Wurde die Tat in\neinem anderen EU-Staat\nbegangen und wohnen Sie in\nÖsterreich: Antrag auf\nEntschädigung dieses\nStaates beim\nSozialministeriumservice.\nNach Menschenhandel\ngesondert prüfen lassen.", .ende, v1, linkVa `Person.imKreis⟩
  | .vogUnklar => ⟨"k-vog-unklar", "Offen. Stellen Sie den\nAntrag beim\nSozialministeriumservice\nund lassen Sie es prüfen.", .ende, v9, linkVa `Person.imKreis⟩
  | .ausBeteiligt => ⟨"k-aus-bet", "Ausgeschlossen, wenn\nSie an der Tat\nbeteiligt waren oder\nden Täter ohne\nanerkannten Grund\nabsichtlich dazu\nveranlasst haben. Im\nZweifel trotzdem\nbeantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausRauf => ⟨"k-aus-rauf", "Ausgeschlossen, wenn\nSie an einer Rauferei\nteilgenommen und dabei\nverletzt wurden. Im\nZweifel beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausMitw => ⟨"k-aus-mitw", "Ausgeschlossen, wenn\nSie schuldhaft nicht\nzur Aufklärung\nbeigetragen haben. Im\nZweifel beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausSonst => ⟨"k-aus-sonst", "Ausgeschlossen, wenn Sie\nauf Ersatz verzichtet\nhaben. Ausgeschlossen auch,\nsoweit ein anderer Staat\nleisten kann (nicht für\nUnionsbürger bei Taten in\nÖsterreich). Im Zweifel\nbeantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausOffen => ⟨"k-aus-offen", "Offen: Ob Sie sich\ngrob fahrlässig einer\nGefahr ausgesetzt\nhaben, wird im\nEinzelfall beurteilt.\nTrotzdem beantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausGrob => ⟨"k-aus-grob", "Ausgeschlossen, wenn sich\ndas bestätigt. Die Behörde\nprüft das. Im Zweifel\nbeantragen.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .ausKeiner => ⟨"k-aus-nein", "Kein Ausschluss nach\ndiesen Fragen. Weiter\nmit Bild 11.", .ende, v8, linkVs8 `opferAusgeschlossenW⟩
  | .fristGut => ⟨"k-frist-gut", "Antrag beim\nSozialministeriumservice\nstellen, spätestens 3 Jahre\nnach Verletzung oder Tod.\nLeistungen dann ab dem\nMonat, in dem die\nVoraussetzungen erfüllt\nsind.", .ende, v10, linkVt `beginn⟩
  | .fristSpaet => ⟨"k-frist-spaet", "Trotzdem beantragen: Die\nmeisten Leistungen gibt es\ndann erst ab dem Monat nach\ndem Antrag. Die Pauschale\nund die Bestattungskosten\nsind dann in der Regel\nverloren. Die Kosten für\nPsychotherapie sind ohne\nFrist.", .ende, v10, linkVt `beginn⟩
  | .fristKind => ⟨"k-frist-kind", "War das Opfer bei der Tat\nminderjährig: Die Pauschale\ngeht noch bis 3 Jahre nach\nEnde des Strafverfahrens,\nwenn die schwere Verletzung\nbestätigt ist. Andere\nLeistungen: 3 Jahre ab\nVerletzung oder Tod.\nSofort beantragen.", .ende, v10, linkVt `beginn⟩
  | .p12 => ⟨"k-p12", "Einmalig\n12 000 Euro,\nwenn auch die\nBilder 9 bis 11\npassen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p8k => ⟨"k-p8", "Einmalig\n8 000 Euro,\nwenn auch die\nBilder 9 bis 11\npassen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p4 => ⟨"k-p4", "Einmalig\n4 000 Euro,\nwenn auch die\nBilder 9 bis 11\npassen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .p2 => ⟨"k-p2", "Einmalig\n2 000 Euro,\nwenn auch die\nBilder 9 bis 11\npassen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .pKeine => ⟨"k-p0", "Keine Pauschale nach\ndiesen Fragen. Heil-\nbehandlung kann\nzustehen. Im Zweifel\ntrotzdem beantragen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .pUnklar => ⟨"k-p-unklar", "Offen. Antrag\nstellen, Befunde\nbeilegen.", .ende, v6a, linkVl `pauschaleCent⟩
  | .evPrivat => ⟨"k-ev-p", "Beantragen Sie beim\nBezirksgericht an Ihrem\nWohnort eine Verfügung zum\nSchutz der Privatsphäre\n(§ 382d EO): etwa Kontakt-,\nVerfolgungs- oder\nVeröffentlichungsverbot,\nbis 1 Jahr. Voraussetzung\nist ein Anspruch auf\nUnterlassung.", .ende, e382d, linkEo `hoechstdauerMonate⟩
  | .fortGericht => ⟨"k-fort-ger", "Hat das Gericht eingestellt\noder gab es eine Diversion:\nKeine Fortführung nach\n§ 195. Gegen den gericht-\nlichen Einstellungsbeschluss\nhaben Privatbeteiligte eine\nBeschwerde binnen 14 Tagen.\nDiversion: beraten lassen.", .ende, p87, linkR `hatRecht⟩
  | .fortUnklar => ⟨"k-fort-unklar", "Offen. Sehen Sie sofort die\nVerständigung an und lassen\nSie sich beraten: Die\nFristen sind 14 Tage.", .ende, p195, linkR `hatRecht⟩
  | .bestattung => ⟨"k-bestattung", "Antrag beim Sozial-\nministeriumservice: Ersatz\nder Bestattungskosten bis\n3 300 Euro (jährlich\nangepasst) für die, die\nbezahlt haben. Binnen 3\nJahren ab dem Tod, sonst in\nder Regel verloren. Taten\nvor April 2013: andere\nRegeln. Auch Schock oder\nUnterhaltsentgang\nbeantragen.", .ende, v7, linkVl `Leistung⟩
  | .fristUnklar => ⟨"k-frist-unklar", "Offen. Sofort beantragen:\nDie Frist ist in der Regel\n3 Jahre ab Verletzung oder\nTod.", .ende, v10, linkVt `beginn⟩
  | .pAlt => ⟨"k-p-alt", "Offen: Für Taten ab\n1. Juni 2009 gelten\nandere Beträge, davor\nkeine Pauschale.\nBeantragen oder\nberaten lassen.", .ende, v6a, linkVl `pauschaleCent⟩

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
  zeichnen "Strafverfügung, Einstellung, Akte\nBild 7 von 12" Blatt.kasten akteBaum
def kinderDiagramm : Diagramm :=
  zeichnen "Kinder im Verfahren\nBild 8 von 12" Blatt.kasten kinderBaum
def tatDiagramm : Diagramm :=
  zeichnen "Verbrechensopfergesetz: Wer?\nBei Todesfällen zählt, wer\nHilfe verlangt. Bild 9 von 12" Blatt.kasten tatBaum
def ausschlussDiagramm : Diagramm :=
  zeichnen "Ausschlussgründe (nur für die\nverletzte Person)\nBild 10 von 12" Blatt.kasten ausschlussBaum
def fristDiagramm : Diagramm :=
  zeichnen "Antrag und Fristen\nBild 11 von 12" Blatt.kasten fristBaum
def pauschaleDiagramm : Diagramm :=
  zeichnen "Pauschale: vorsätzliche Verletzung\nBild 12 von 12" Blatt.kasten pauschaleBaum

def diagramme : List Diagramm :=
  [jetztDiagramm, schutzDiagramm, begleitungDiagramm, privatDiagramm, vorschussDiagramm, haftDiagramm, akteDiagramm, kinderDiagramm, tatDiagramm, ausschlussDiagramm, fristDiagramm, pauschaleDiagramm]

def baeume : List (Baum Lage Blatt) :=
  [jetztBaum, schutzBaum, begleitungBaum, privatBaum, vorschussBaum, haftBaum, akteBaum, kinderBaum, tatBaum, ausschlussBaum, fristBaum, pauschaleBaum]

/-! ## Vergleich mit den Modellen -/

/-- **Satz:** Wer die Gefahr nicht verneint (‚ja‘ oder ‚unsicher‘), landet beim Notruf. -/
theorem notruf_zuerst (l : Lage) (h : l.gefahr ≠ .nein) : auswerten l jetztBaum = .notruf := by
  simp [jetztBaum, neinSonst, auswerten, h]

/-- Antworten von Bild 9 für eine Person des Modells, die eine Tat im Sinn des § 1 erlitten hat. -/
def lagePerson (p : Person) : Lage :=
  { begraebnis := .nein, tat := .ja, inland := .ofBool (decide (p.tatort = .inland)),
    kreisInland := .ofBool (decide (p.staat ≠ .drittstaat) || p.rechtmaessigImInlandNach2005),
    kreisAusland := .ofBool (match p.staat with | .oesterreich nach => !nach | .unionOderEwr => p.aufenthaltVorTat | .drittstaat => false) }

/-- **Satz (§ 1 Abs 1, 6 und 7 VOG):** Bild 9 führt genau dann weiter, wenn die Person im Modell zum Kreis gehört. -/
theorem kreis_wie_modell (p : Person) : auswerten (lagePerson p) tatBaum = .vogWeiter ↔ p.imKreis = true := by
  unfold lagePerson VOG.Anspruch.Person.imKreis
  cases hs : p.staat with
  | oesterreich nach =>
    cases nach <;> cases p.tatort <;>
      simp [tatBaum, neinSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]
  | unionOderEwr =>
    cases p.tatort <;> cases p.aufenthaltVorTat <;>
      simp [tatBaum, neinSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]
  | drittstaat =>
    cases p.tatort <;> cases p.rechtmaessigImInlandNach2005 <;>
      simp [tatBaum, neinSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]

/-- Antworten von Bild 10 für das Verhalten eines Opfers im Modell. -/
def lageVerhalten (v : Verhalten) : Lage :=
  { nichtBeteiligt := .ofBool (!(v.beteiligt || v.veranlasst)), nichtRauferei := .ofBool (!v.raufhandel),
    mitgewirkt := .ofBool (!v.unterlassenMitzuwirken),
    keinVerzicht := .ofBool (!(v.verzichtet || (v.auslandsleistungMoeglich && !v.unionsbuergerInlandstat))), grob := v.grobAusgesetzt }

/-- Sagt der Kasten ‚ausgeschlossen‘? -/
def Blatt.ausschluss : Blatt → Wertung
  | .ausBeteiligt | .ausRauf | .ausMitw | .ausSonst | .ausGrob => .ja
  | .ausOffen => .offen
  | _ => .nein

/-- **Satz (§ 8 Abs 1 und 3 VOG):** Für die Pauschale sagt Bild 10 genau das, was das Modell sagt: ausgeschlossen, offen oder nicht. -/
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
    simp [begleitungBaum, jaSonst, neinSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle, ha,
      Grundlagen.Wertung.Wertung.und, StPO.Verfahrensstellen.vonWertungHinreichend]

/-- **Satz (§ 67 Abs 3 und 4 StPO):** Nach dem Schluss des Beweisverfahrens weist das Modell die Erklärung als verspätet zurück, und Bild 4 sagt ‚zu spät‘, außer sie war schon vorher da. -/
theorem beweisverfahren_wie_modell :
    zurueckweisung false false .beweisverfahrenGeschlossen true = some .verspaetet ∧
    zurueckweisung false true .beweisverfahren true = none ∧
    auswerten { ersatz := .ja, beweisGeschlossen := .ja, vorherErklaert := .nein } privatBaum = .pvSpaet ∧
    auswerten { ersatz := .ja, beweisGeschlossen := .ja, vorherErklaert := .ja } privatBaum = .pvErklaert ∧
    auswerten { ersatz := .ja, beweisGeschlossen := .nein } privatBaum = .pvJetzt := by
  decide

/-- **Satz (§ 66a Abs 3 StPO):** Bild 8 sagt ‚Kurator‘ genau dann, wenn das Modell für ein Kind den Kurator anzuregen verlangt. -/
theorem kurator_wie_modell (verdaechtig widerstreit keiner : Bool) :
    kuratorAnzuregen true (.ofBool verdaechtig) (.ofBool widerstreit) (.ofBool keiner) = .besteht ↔
      auswerten { konflikt := .ofBool (verdaechtig || widerstreit || keiner) } kinderBaum = .kurator := by
  cases verdaechtig <;> cases widerstreit <;> cases keiner <;> decide

/-- **Satz (§ 491 Abs 6 StPO):** Dem Opfer kommt im Modell der Einspruch gegen die Strafverfügung zu, und Bild 7 nennt ihn jedem, der die erste Frage nicht verneint. -/
theorem einspruch_wie_modell (l : Lage) (h : l.strafverfuegung ≠ .nein) :
    StPO.Mandatsverfahren.einspruchKommtZu .opfer = true ∧ auswerten l akteBaum = .einspruch := by
  refine ⟨rfl, ?_⟩
  simp [akteBaum, neinSonst, auswerten, h]

/-- Antworten von Bild 12 für Taten ab dem 1. April 2013. -/
def lagePauschale (schwer laenger dauer : Bool) (pflege : Nat) : Lage :=
  { tatAb2013 := .ja, dauerfolgen := .ofBool dauer, pflege5 := .ofBool (decide (5 ≤ pflege)), schwer := .ofBool schwer, laenger3 := .ofBool laenger }

/-- Der Betrag eines Kastens in Cent. -/
def Blatt.cent : Blatt → Option Nat
  | .p12 => some 1200000
  | .p8k => some 800000
  | .p4 => some 400000
  | .p2 => some 200000
  | _ => none

/-- **Satz (§ 6a VOG):** Für eine vorsätzliche Körperverletzung nennt Bild 12 bei Taten ab dem 1. April 2013 den Betrag des Modells. -/
theorem pauschale_wie_modell (k : StGB.Delikte.Koerperverletzung) (laenger dauer : Bool) (pflege : Nat)
    (ht : (VOG.Anspruch.handlungKv k).istVogTat = true) :
    (auswerten (lagePauschale (StGB.Delikte.istSchwereKv k) laenger dauer pflege) pauschaleBaum).cent = pauschaleCent k laenger dauer pflege := by
  unfold lagePauschale VOG.Leistungen.pauschaleCent
  rw [ite_eq_left ht]
  cases dauer <;> cases laenger <;> cases StGB.Delikte.istSchwereKv k <;> by_cases h : 5 ≤ pflege <;>
    simp [pauschaleBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle, Blatt.cent, h,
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
theorem jedes_blatt : (baeume.flatMap Baum.blaetter).eraseDups.length = 55 := by
  decide +kernel

/-- **Satz:** Alle zwölf Bilder sind wohlgeformt, verlinkt, und kein ‚Offen‘-Kasten liegt nur hinter einem nicht gezeichneten Pfeil. -/
theorem bilder_in_ordnung :
    diagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧ offeneGezeichnet Blatt.kasten baeume = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei ihren ersten Fragen. -/
theorem bilder_anfang :
    diagramme.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["gefahr"], ["verbot"], ["u14"], ["ersatz"], ["zuerkannt"], ["besonders"], ["strafverf"], ["vertreter"], ["begraebnis"], ["beteiligt"], ["kind"], ["ab2013"]] := by
  decide +kernel

end AustrianLawLean.StPO.DiagrammOpfer
