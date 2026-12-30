import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.Beihilfe
import AustrianLawLean.KBGG.WahlLeistungsart
import AustrianLawLean.KBGG.GleichzeitigerBezug
import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.KBGG.InkrafttretenUebergangValorisierung

/-!
# Entscheidungsbaum ‚Welches Kinderbetreuungsgeld passt, was schließt aus?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`): § 2 (`NOR40280960`), § 3 (`NOR40269655`), § 4 (`NOR40182276`), § 5 (`NOR40182277`), § 5a (`NOR40182278`), § 5b (`NOR40255886`), § 5c (`NOR40182280`), § 24 (`NOR40268783`), § 24a (`NOR40269656`), § 24b (`NOR40182289`), § 24d (`NOR40269657`), § 26a (`NOR40182294`), § 27 (`NOR40182295`), § 29 (`NOR40021480`), § 9 (`NOR40268782`), § 10 (`NOR40111563`), § 11 (`NOR40111564`), § 12 (`NOR40249542`), § 50 (`NOR40279733`). Außerdem § 67 ASGG (`NOR40150743`).

Zehn Bilder: (1, 2) Grundvoraussetzungen (§ 2, § 50 Abs 14 und 16), (3 bis 6) Wahl, Art und Zuverdienst (§§ 2, 24, 24a, 24d, 26a), (7, 8) Dauer, Teilen und Partnerschaftsbonus (§§ 3, 5, 5a, 5b, 5c, 5d, 24b), (9) Bescheid, Mitteilung und Antrag (§§ 4, 27, 29, 32 KBGG, § 67 ASGG, § 24d Abs 2), (10) Beihilfe zum Konto (§§ 9 bis 14).
Alle Weichen kommen aus den Modellen des KBGG; die Sätze vergleichen die Ergebnisse der Bäume über alle Antworten mit ihnen.

## Befunde

* **Befund:** Die Wahl zwischen Konto und einkommensabhängigem Geld bindet beide Eltern; ändern kann man sie nur binnen 14 Tagen ab dem ersten Antrag (`kbg_wahl_wie_modell`).
* **Befund:** Die Beträge bleiben 2026 und 2027 gleich, weil die Anpassung bis 2028 ausgesetzt ist (§ 51 Abs 1 KBGG, `kbg_betraege`).

## Spannungen

### Die Änderung der Wahl setzt einen Bescheid voraus
**Art:** Einschränkung
**Wortlaut:** § 26a Satz 3 lässt die Änderung nur binnen 14 Tagen ab der erstmaligen Antragstellung zu.
**Rechtsprechung:** OGH 10 ObS 13/13d, RS0128677 (Volltext gelesen): Ohne Bescheid über den Erstantrag kann er zurückgezogen und neu gestellt werden; der Fall betraf ein irrtümlich falsches Ankreuzen.
**Modell:** `WahlLeistungsart.aenderung`; das Bild nennt diesen Weg als offen.

## Annahmen

* Die Geburt liegt ab dem 1. März 2017 (sonst offen).
* Die Einkommensgrenze von 8 600 Euro und das Fehlen von Geld aus der Arbeitslosenversicherung sind eine einzige Frage.
* Das Bild zum Bescheid nennt die Klagefrist und die Säumnisklage (spätestens nach sechs Monaten; ob beim Kinderbetreuungsgeld schon die drei Monate für Krankenversicherungsleistungen gelten, ist offen; § 67 Abs 1 Z 2 ASGG, § 27 Abs 4 KBGG).
* **Zuverdienst:** Über der Grenze wird gekürzt, nicht ausgeschlossen (§ 8a Abs 1; `Kinderbetreuungsgeld.kuerzung8a`). Ausgeschlossen ist nur das einkommensabhängige Geld bei Geld aus der Arbeitslosenversicherung (§ 24 Abs 1 Z 3).
* OGH 10 ObS 13/13d (Volltext gelesen): Ein Antrag mit irrtümlich falsch angekreuzter Leistungsart kann vor einem Bescheid zurückgezogen und gleichzeitig neu gestellt werden; die Entscheidung betraf einen Irrtum.

## Nicht modelliert

Einkommensberechnung im Einzelnen (§§ 8, 8a, 8b), Mehrlinge (§ 3a), Adoptiv- und Pflegekinder (im Text auf der Seite), Ruhen bei Wochengeld (§ 6, auf der Seite), grenzüberschreitende Fälle (EU-Recht), Rückforderung im Einzelnen (§ 31).

Mutation: siehe Bericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 5a, 5b, 24, 24a, 24b, 24d, 26a, 27, 9 bis 14 KBGG, § 67 ASGG, OGH RS0128677 als Entscheidungsbaum | `kbg_anspruch_wie_modell`, `kbg_art_wie_modell`, `kbg_wahl_wie_modell`, `kbg_beihilfe_wie_modell`, `kbg_klage_wie_modell`, `kbg_dauer_wie_modell`, `kbg_betraege`, `kbg_verlinkt`, `kbg_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.KBGG.DiagrammKinderbetreuungsgeld

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt tausender)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.KBGG.Kinderbetreuungsgeld
open AustrianLawLean.KBGG.Beihilfe
open AustrianLawLean.KBGG.WahlLeistungsart (Aenderung Aenderungsfall aenderung)

def lKg (n : Lean.Name) : String := docs `AustrianLawLean.KBGG.Kinderbetreuungsgeld (`AustrianLawLean.KBGG.Kinderbetreuungsgeld ++ n)
def lPk (n : Lean.Name) : String := docs `AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (`AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto ++ n)
def lBh (n : Lean.Name) : String := docs `AustrianLawLean.KBGG.Beihilfe (`AustrianLawLean.KBGG.Beihilfe ++ n)
def lWl (n : Lean.Name) : String := docs `AustrianLawLean.KBGG.WahlLeistungsart (`AustrianLawLean.KBGG.WahlLeistungsart ++ n)
def lAs (n : Lean.Name) : String := docs `AustrianLawLean.ASGG.Sozialklage67 (`AustrianLawLean.ASGG.Sozialklage67 ++ n)

/-- Cent als Betrag mit zwei Nachkommastellen (4114 wird „41,14 €“). -/
def euroGenau (c : Nat) : String := tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

def tagsatz : String := euroGenau kontoTagesbetrag365Cent
def hoechst : String := euroGenau (eaeTagesbetragCent 1000000)
def grenzeKonto : String := tausender zuverdienstgrenzeKontoEuro ++ " €"
def grenzeEae : String := tausender zuverdienstgrenzeEaeEuro ++ " €"
/-- § 8a Abs 2: bis 15 % über der Grenze wird die Beihilfe nur gekürzt. -/
def beihilfeKnapp : String := tausender (zuverdienstgrenzeEaeEuro * 115 / 100) ++ " €"
def beihilfeKnappPartner : String := tausender (zuverdienstgrenzeKontoEuro * 115 / 100) ++ " €"

/-! ## Erstes und zweites Bild: Grundvoraussetzungen -/

structure LageA where
  bescheid : Wertung
  /-- Geburt ab dem 1. März 2017? -/
  geburt : Wertung
  familienbeihilfe : Wertung
  haushalt : Wertung
  getrennt : Wertung
  /-- Bei getrennten Eltern: Obsorge und Familienbeihilfe in eigener Person? -/
  obsorgeUndBeihilfe : Wertung
  inland : Wertung
  aufenthalt : Wertung

inductive BlattA where
  | bescheid
  | weiter1
  | alt
  | ohneFb
  | ohneHaushalt
  | getrennt
  | inland
  | aufenthalt
  | weiter
  | offen
  deriving DecidableEq, Repr

def inlandBaum : Baum LageA BlattA :=
  .fragen2 "inland" "Leben Sie und das Kind vor allem\nin Österreich?" LageA.inland "NOR40280960" (lPk `voraussetzungen) .offen
    (.fragen3 "auf" "Sie und das Kind rechtmäßig hier?\nJa bei Österreichern,\nAsyl, subsidiärem Schutz, Vertriebenen\nund mit Aufenthaltsrecht oder\nAnmeldebescheinigung (EU-Bürger)" LageA.aufenthalt "NOR40280960" (lPk `aufenthaltGenuegt)
      (.blatt .weiter) (.blatt .aufenthalt) (.blatt .offen))
    (.blatt .inland)

def wohnBaum : Baum LageA BlattA :=
  .fragen2 "getr" "Leben die Eltern getrennt?" LageA.getrennt "NOR40280960" (lPk `getrenntLebenderAntrag) .offen
    (.fragen2 "obs" "Haben Sie die Obsorge, und steht\nIhnen selbst die Familienbeihilfe\nzu?" LageA.obsorgeUndBeihilfe "NOR40280960" (lPk `getrenntLebenderAntrag) .offen
      inlandBaum (.blatt .getrennt))
    inlandBaum

def anspruchBaum : Baum LageA BlattA :=
  .fragen3 "bescheid" "Bescheid der Kasse dazu in\nden letzten 4 Wochen\nzugestellt? (Ein älterer\nBescheid gilt weiter.)" LageA.bescheid "NOR40182295" (lWl `bescheidPflichtNachAbs3)
    (.blatt .bescheid)
    (.fragen2 "geburt" "Kind am 1. März 2017\noder später geboren?" LageA.geburt "NOR40279733" (lKg `pruefung) .offen
      (.fragen2 "fam" "Familienbeihilfe für dieses\nKind: Anspruch und Bezug?\n(Ja auch bei gleicher\nLeistung aus EU, EWR\noder Schweiz)" LageA.familienbeihilfe "NOR40280960" (lPk `familienbeihilfeVoraussetzung) .offen
        (.fragen2 "haus" "Kind lebt bei Ihnen, beide\ndort hauptgemeldet, seit oder\nvoraussichtlich 91 Tage? (Auch ja:\nSpital über 91 Tage, Sie pflegen\ntäglich 2 Stunden)" LageA.haushalt "NOR40280960" (lPk `gemeinsamerHaushalt) .offen
          (.blatt .weiter1) (.blatt .ohneHaushalt))
        (.blatt .ohneFb))
      (.blatt .alt))
    (.blatt .bescheid)

def BlattA.kasten : BlattA → Kasten
  | .weiter1 => ⟨"a-weiter1", "Bis hier passt es.\nWeiter mit Bild 2.", .ende, "NOR40280960", lPk `voraussetzungen⟩
  | .bescheid => ⟨"a-bescheid", "Die Frist läuft: zum Bild\n„Bescheid“. Meist vier Wochen\nab Zustellung. Lieber sofort.", .ende, "NOR40182295", lWl `bescheidPflichtNachAbs3⟩
  | .alt => ⟨"a-alt", "Offen: Für ältere Geburten gilt eine\nandere Fassung. Kasse fragen.", .ende, "NOR40279733", lKg `pruefung⟩
  | .ohneFb => ⟨"a-ohnefb", "Ohne Familienbeihilfe kein Geld. Jetzt\nbeantragen, und auch den Antrag auf\nKinderbetreuungsgeld stellen: Es gibt\nihn rückwirkend nur 182 Tage.", .ende, "NOR40182276", lPk `fruehesterBeginn⟩
  | .ohneHaushalt => ⟨"a-ohnehaus", "Ohne gemeinsamen Haushalt kein\nGeld. Kindmeldung bis 14 Tage\nzu spät schadet nicht. Krisen-\npflege: ab 91 Tagen. Sobald es\npasst: Antrag stellen.", .ende, "NOR40280960", lPk `gemeinsamerHaushalt⟩
  | .getrennt => ⟨"a-getrennt", "Getrennt lebende Antragsteller brauchen\nObsorge und eigene Familienbeihilfe.\nBeides klären, dann Antrag stellen.\nRückwirkend nur 182 Tage.", .ende, "NOR40280960", lPk `getrenntLebenderAntrag⟩
  | .inland => ⟨"a-inland", "Offen: Bei Arbeit in Österreich oder EU,\nEWR, Schweiz gibt EU-Recht oft doch\nAnspruch. Kasse fragen, Antrag stellen.", .ende, "NOR40280960", lPk `voraussetzungen⟩
  | .aufenthalt => ⟨"a-auf", "Offen: Ohne Aufenthaltsrecht gibt es\nnichts. Status klären, Antrag trotzdem\nstellen.", .ende, "NOR40280960", lPk `aufenthaltGenuegt⟩
  | .weiter => ⟨"a-weiter", "Grundvoraussetzungen erfüllt (bei\nMehrlingen für jedes Kind).\nWeiter mit den Bildern zur Art.", .ende, "NOR40280960", lPk `voraussetzungen⟩
  | .offen => ⟨"a-offen", "Offen: Kasse oder Arbeiterkammer\nfragen. Antrag trotzdem stellen,\nrückwirkend nur 182 Tage.", .ende, "NOR40182276", lPk `fruehesterBeginn⟩

/-! ## Zweites Bild: Art und Zuverdienst -/

structure LageW where
  antrag : Wertung
  innerhalb14 : Wertung
  /-- § 24 Abs 1 Z 2: 182 Tage durchgehend erwerbstätig? -/
  erwerbstaetig : Wertung
  /-- Während des Bezugs Geld aus der Arbeitslosenversicherung? -/
  amsGeld : Wertung
  /-- Einkünfte im Jahr höchstens 8 600 Euro? -/
  unter8600 : Wertung
  unter18000 : Wertung

inductive BlattW where
  | weiter
  | aendern
  | fest
  | beide
  | beideKuerz
  | sonder
  | sonderKuerz
  | konto
  | kontoHoch
  | zuEae
  | zuSonder
  | offen
  deriving DecidableEq, Repr

def kontoFrage : Baum LageW BlattW :=
  .fragen2 "g18" s!"Einkünfte im Bezugsjahr\nhöchstens {grenzeKonto}?\n(Gehalt × 1,3, AMS × 1,15,\nauf ein Jahr gerechnet)" LageW.unter18000 "NOR40280960" (lKg `pruefung) .offen
    (.blatt .konto) (.blatt .kontoHoch)

def einkommenEae (id : String) (ja nein : BlattW) (nor : String) (url : String) : Baum LageW BlattW :=
  .fragen2 id s!"Einkünfte beim Bezug\nhöchstens {grenzeEae} im Jahr?\n(Gehalt × 1,3)" LageW.unter8600 nor url .offen
    (.blatt ja) (.blatt nein)

def wahlBaum : Baum LageW BlattW :=
  .fragen2 "antrag" "Antrag auf Kinderbetreuungs-\ngeld schon gestellt?" LageW.antrag "NOR40182294" (lWl `aenderung) .offen
    (.fragen3 "t14" "Erster Antrag höchstens\n14 Tage her?" LageW.innerhalb14 "NOR40182294" (lWl `aenderung)
      (.blatt .aendern) (.blatt .fest) (.blatt .offen))
    (.blatt .weiter)

def artBaum : Baum LageW BlattW :=
  .fragen2 "ams" "Während des Bezugs\nGeld vom AMS?" LageW.amsGeld "NOR40268783" (lKg `pruefung) .offen
    kontoFrage
    (.fragen2 "erw" "182 Tage vor der Geburt\ndurchgehend kranken- und\npensionsversichert gearbeitet\n(nicht nur geringfügig, Pausen\nbis 14 Tage, ohne AMS-Geld)?\nMutterschutz, Karenz zählen\nnach 182 Tagen, bis 2 Jahre" LageW.erwerbstaetig "NOR40268783" (lKg `pruefung) .offen
      (.blatt .zuEae) (.blatt .zuSonder))

def eaeArtBaum : Baum LageW BlattW :=
  einkommenEae "g8a" .beide .beideKuerz "NOR40268783" (lKg `pruefung)

def sonderArtBaum : Baum LageW BlattW :=
  einkommenEae "g8b" .sonder .sonderKuerz "NOR40269657" (lKg `sonderleistungZusteht)

/-- Die drei Art-Bilder hintereinander. -/
def ergebnisArt (l : LageW) : BlattW :=
  match auswerten l artBaum with
  | .zuEae => auswerten l eaeArtBaum
  | .zuSonder => auswerten l sonderArtBaum
  | b => b

def BlattW.kasten : BlattW → Kasten
  | .weiter => ⟨"w-weiter", "Noch frei: Vergleichen Sie erst\ndie Modelle (Bild zur Art).\nÄndern geht nur 14 Tage ab Antrag.", .ende, "NOR40182294", lWl `aenderung⟩
  | .aendern => ⟨"w-aendern", "Einmal ändern: binnen 14 Tagen ab dem\nersten Antrag der Kasse melden, nicht\nbis zum letzten Tag warten, mit Nachweis.\nGilt dann auch für den anderen Elternteil.", .ende, "NOR40182294", lWl `aenderung⟩
  | .fest => ⟨"w-fest", "Die Wahl bindet beide Eltern. Beim Antrag\nfalsch angekreuzt und noch kein Bescheid:\nAntrag zurückziehen und gleichzeitig neu\nstellen (OGH 10 ObS 13/13d). Sofort zur\nArbeiterkammer.", .ende, "NOR40182294", lWl `aenderung⟩
  | .beide => ⟨"w-beide", s!"Beide Modelle möglich. Einkommensab-\nhängig: 80 Prozent ({tagsatz} bis {hoechst}\nam Tag), bis 365 Tage, mit Partner {eaeMaxMitPartner}.\nZählt aber beim eigenen Unterhalt.\nKonto: {tagsatz} am Tag bei 365 Tagen,\nlänger ist es weniger. Vorher rechnen:\nändern nur 14 Tage ab Antrag.", .ende, "NOR40269656", lKg `eaeTagesbetragCent⟩
  | .beideKuerz => ⟨"w-beidek", s!"Einkommensabhängig wird gekürzt:\num den Betrag über {grenzeEae} im Jahr,\nsonst Rückforderung. Konto: Grenze\n{grenzeKonto}. Vorher genau rechnen.\nÄndern nur 14 Tage ab Antrag.", .ende, "NOR40111561", lKg `kuerzung8a⟩
  | .sonder => ⟨"w-sonder", s!"Nicht 80 Prozent, aber auf Antrag\nSonderleistung {tagsatz} am Tag (zählt\nbeim eigenen Unterhalt). Mit dem Konto\nvergleichen: dort bis {grenzeKonto} und\nlängere Dauer. Bei Ablehnung: klagen,\nsiehe Bild zum Bescheid.", .ende, "NOR40269657", lKg `sonderleistungZusteht⟩
  | .sonderKuerz => ⟨"w-sonderk", s!"Sonderleistung {tagsatz} am Tag möglich,\naber gekürzt um den Betrag über\n{grenzeEae} im Jahr. Mit dem Konto\nvergleichen (Grenze {grenzeKonto}).\nVorher genau rechnen.", .ende, "NOR40269657", lKg `kuerzung8a⟩
  | .konto => ⟨"w-konto", s!"Konto: {tagsatz} am Tag\nbei 365 Tagen, länger\nweniger (bis {851} Tage,\nmit Partner {kontoMaxMitPartner 851}).\nDauer beim Antrag\nfestlegen.", .ende, "NOR40182277", lKg `kontoMaxMitPartner⟩
  | .kontoHoch => ⟨"w-hoch", s!"Darüber wird um das\nZuviel gekürzt, sonst\nRückforderung. Vielleicht\ngilt eine höhere eigene\nGrenze (60 Prozent vom\nfrüheren Einkommen):\nKasse fragen. Oder auf\nganze Monate verzichten.", .ende, "NOR40111561", lKg `kuerzung8a⟩
  | .zuEae => ⟨"w-zueae", "Weiter: Bild „einkommens-\nabhängig“.", .ende, "NOR40268783", lKg `pruefung⟩
  | .zuSonder => ⟨"w-zusonder", "Weiter: Bild „Sonder-\nleistung“.", .ende, "NOR40269657", lKg `sonderleistungZusteht⟩
  | .offen => ⟨"w-offen", "Offen: Antrag schon gestellt? Eine\nÄnderung sofort schriftlich der Kasse\nmelden. Noch nicht: zuerst beraten\nlassen (Kasse, Arbeiterkammer), aber\nrechtzeitig beantragen (182 Tage).", .ende, "NOR40182294", lWl `aenderung⟩

/-! ## Drittes Bild: Dauer, Teilen und Partnerschaftsbonus -/

structure LageD where
  /-- Wechseln sich die Eltern ab? -/
  teilen : Wertung
  /-- Beide mindestens 124 Tage und keiner mehr als 60 %? -/
  bonus : Wertung

inductive BlattD where
  | kontoAllein
  | kontoTeilen
  | kontoBonus
  | eaeAllein
  | eaeTeilen
  | eaeBonus
  | offen
  deriving DecidableEq, Repr

def bonusFrage (id : String) (ja nein : BlattD) : Baum LageD BlattD :=
  .fragen2 id "Haben beide je mindestens 124 Tage\nbezogen, keiner mehr als 60 Prozent?" LageD.bonus "NOR40255886" (lKg `partnerschaftsbonus) .offen
    (.blatt ja) (.blatt nein)

def dauerKontoBaum : Baum LageD BlattD :=
  .fragen3 "kt" "Wechseln Sie sich mit dem\nanderen Elternteil ab?" LageD.teilen "NOR40182277" (lKg `kontoMaxMitPartner)
    (bonusFrage "kb" .kontoBonus .kontoTeilen)
    (.blatt .kontoAllein) (.blatt .offen)

def dauerEaeBaum : Baum LageD BlattD :=
  .fragen2 "et" "Wechseln Sie sich mit dem\nanderen Elternteil ab?" LageD.teilen "NOR40182289" (lKg `eaeMaxMitPartner) .offen
    (bonusFrage "eb" .eaeBonus .eaeTeilen)
    (.blatt .eaeAllein)

def aenderTage : String := "91"

def BlattD.kasten : BlattD → Kasten
  | .kontoAllein => ⟨"d-kallein", s!"Allein: 365 bis {851} Tage ab\nGeburt. Dauer beim Antrag\nfestlegen, ändern nur einmal,\nbis {aenderTage} Tage vor dem Ende.\nBis {PauschalesKinderbetreuungsgeldKonto.verlaengerungHoechstTage} Tage länger bei Tod,\nSpital, Gewalt oder Haft des\nanderen; alleinstehend auch,\nwenn Unterhalt beantragt und\nnichts (oder vorläufig bis 100 €)\ngezahlt wird und netto höchstens\n1 400 € im Monatsschnitt.", .ende, "NOR40182280", lKg `kontoDauerGueltig⟩
  | .kontoTeilen => ⟨"d-kteil", s!"Höchstens 2 Wechsel, Blöcke\nab 61 Tagen, jedem vorbehalten:\n{vorbehaltTage 365} Tage bei 365, {vorbehaltTage 851} bei 851.\nZusammen {kontoMaxMitPartner 365} bis {kontoMaxMitPartner 851} Tage. Beim ersten\nWechsel bis {GleichzeitigerBezug.gleichzeitigHoechstTage} Tage gemeinsam\n(kürzt die Dauer). Ändern:\neinmal, bis {aenderTage} Tage vor Ende.", .ende, "NOR40182277", lKg `kontoMaxMitPartner⟩
  | .kontoBonus => ⟨"d-kbonus", s!"Bonus {euroGenau partnerschaftsbonusCent} je\nElternteil, Antrag spätestens\n{bonusAntragsfristTage} Tage nach dem letzten\nTag der höchstmöglichen Dauer.\nErst alles beziehen: Danach\ngibt es für das Kind nichts\nmehr, auch nicht rückwirkend.", .ende, "NOR40255886", lKg `bonusAntragRechtzeitig⟩
  | .eaeAllein => ⟨"d-eallein", "Längstens 365 Tage ab Geburt, Blöcke\nab 61 Tagen. Kürzer beziehen bringt\nnicht mehr Geld pro Tag.", .ende, "NOR40182289", lKg `eaeMaxMitPartner⟩
  | .eaeTeilen => ⟨"d-eteil", s!"Höchstens 2 Wechsel, Blöcke ab 61 Tagen,\njedem 61 Tage vorbehalten, zusammen bis\n{eaeMaxMitPartner} Tage. Beim ersten Wechsel bis\n{GleichzeitigerBezug.gleichzeitigHoechstTage} Tage gemeinsam (kürzt die Dauer).", .ende, "NOR40182289", lKg `eaeMaxMitPartner⟩
  | .eaeBonus => ⟨"d-ebonus", s!"Bonus {euroGenau partnerschaftsbonusCent} je\nElternteil, Antrag spätestens\n{bonusAntragsfristTage} Tage nach dem letzten\nTag der höchstmöglichen Dauer.\nErst alles beziehen: Danach\ngibt es für das Kind nichts\nmehr, auch nicht rückwirkend.", .ende, "NOR40255886", lKg `bonusAntragRechtzeitig⟩
  | .offen => ⟨"d-offen", "Offen: Mitteilung oder\nBescheid der Kasse ansehen.\nFristen laufen trotzdem.", .ende, "NOR40182294", lWl `aenderung⟩

/-! ## Viertes Bild: Bescheid, Mitteilung, Antrag -/

structure LageB where
  bescheid : Wertung
  binnenVierWochen : Wertung

inductive BlattB where
  | klage
  | spaet
  | ohne
  | offen
  deriving DecidableEq, Repr

def bescheidBaum : Baum LageB BlattB :=
  .fragen3 "hatb" "Haben Sie von der Kranken-\nkasse einen Bescheid?" LageB.bescheid "NOR40182295" (lWl `bescheidPflichtNachAbs3)
    (.fragen3 "vw" "Höchstens vier Wochen\nzugestellt?" LageB.binnenVierWochen "NOR40150743" (lAs `klagefrist)
      (.blatt .klage) (.blatt .spaet) (.blatt .klage))
    (.blatt .ohne)
    (.blatt .offen)

def BlattB.kasten : BlattB → Kasten
  | .klage => ⟨"b-klage", s!"Klage beim Arbeits- und\nSozialgericht binnen 4 Wochen\nab Zustellung (Aufgabe bei der\nPost am letzten Tag genügt).\nWegen fehlender Arbeit\nabgelehnt: auf Antrag\n{euroGenau sonderleistungWaehrendKlageCent} am Tag während der\nKlage. AK hilft Mitgliedern.", .ende, "NOR40150743", lAs `klagefrist⟩
  | .spaet => ⟨"b-spaet", "Offen: Frist vielleicht vorbei.\nZustellung prüfen (Post,\nHinterlegung), sofort zur AK.\nRückforderung: bei der Kasse\nRaten oder Stundung erbitten.", .ende, "NOR40150743", lAs `klagefrist⟩
  | .ohne => ⟨"b-ohne", "Noch kein Antrag? Jetzt stellen,\nrückwirkend höchstens 182 Tage.\nWeniger zugesagt oder Geld\nzurückverlangt: Bescheid verlangen.\nKein Bescheid: Säumnisklage, nach\n6 Monaten (vielleicht schon 3),\nwenn alles vorliegt.\nÄnderungen binnen 2 Wochen melden.", .ende, "NOR40182295", lWl `bescheidPflichtNachAbs3⟩
  | .offen => ⟨"b-offen", "Offen: Post und Online-Konto\nprüfen, Kasse fragen. Ein\nBescheid nennt eine Klagefrist\nvon vier Wochen.", .ende, "NOR40150743", lAs `klagefrist⟩

/-! ## Fünftes Bild: Beihilfe -/

inductive Wohnt where
  | allein
  | partner
  | unklar
  deriving DecidableEq, Repr

structure LageH where
  /-- Konto ohne Härtefall-Verlängerung und eigene Einkünfte höchstens 8 600 Euro? -/
  konto : Wertung
  wohnt : Wohnt
  erklaerung : Wertung
  partnerUnter : Wertung

inductive BlattH where
  | keinKonto
  | erklaerung
  | partner
  | ja
  | offen
  deriving DecidableEq, Repr

def wohntFrage : Frage LageH :=
  { id := "wohnt", text := "Wie leben Sie? („allein“\nauch: getrennt, Ehepartner\nzahlt nachweislich nicht)", zahl := 3
    antwort := fun i => if i = 0 then "allein" else if i = 1 then "verheiratet oder\nPartner im\nHaushalt" else "weiß nicht"
    wert := fun l => match l.wohnt with | .allein => 0 | .partner => 1 | .unklar => 2
    nor := "NOR40111564", url := lBh `gruppe }

def beihilfeBaum : Baum LageH BlattH :=
  .fragen2 "hk" s!"Konto (keine Härtefall-\nVerlängerung) und eigene\nEinkünfte im Jahr höchstens\n{grenzeEae}?" LageH.konto "NOR40268782" (lBh `beihilfe) .offen
    (.frage wohntFrage fun i =>
      match i with
      | ⟨0, _⟩ => .fragen2 "hu" "Anderen Elternteil genannt\nund erklärt, nicht mit\nPartner zu leben?" LageH.erklaerung "NOR40111564" (lBh `erklaerungenVollstaendig) .offen
          (.blatt .ja) (.blatt .erklaerung)
      | ⟨1, _⟩ => .fragen2 "hp" s!"Ehepartner oder Partner\nhöchstens {grenzeKonto}\nim Jahr?" LageH.partnerUnter "NOR40249542" (lBh `beihilfe) .offen
          (.blatt .ja) (.blatt .partner)
      | ⟨_, _⟩ => .blatt .offen)
    (.blatt .keinKonto)

def BlattH.kasten : BlattH → Kasten
  | .keinKonto => ⟨"h-konto", s!"Ohne Konto oder in der Härtefall-\nVerlängerung keine Beihilfe. Nur die\nEinkünfte zu hoch, aber bis\n{beihilfeKnapp}: trotzdem beantragen,\nvielleicht wird nur gekürzt.\nMehr: nichts.", .ende, "NOR40268782", lBh `beihilfe⟩
  | .erklaerung => ⟨"h-erkl", "Erklärung nachreichen, sonst gibt es\ndie Beihilfe nicht.", .ende, "NOR40111564", lBh `erklaerungenVollstaendig⟩
  | .partner => ⟨"h-partner", s!"Bis {beihilfeKnappPartner} (und eigene bis\n{beihilfeKnapp}): trotzdem beantragen,\nvielleicht wird nur gekürzt.\nDarüber: keine Beihilfe.", .ende, "NOR40249542", lBh `beihilfe⟩
  | .ja => ⟨"h-ja", s!"Beihilfe {euroGenau beihilfeTagesbetragCent} am Tag auf Antrag,\nhöchstens {beihilfeHoechstTage} Tage, Blöcke ab 61 Tagen.\nRückwirkend höchstens 182 Tage.", .ende, "NOR40111563", lBh `beihilfeTagesbetragCent⟩
  | .offen => ⟨"h-offen", "Offen: Die Gruppe ist nicht klar.\nKasse fragen und Antrag stellen.", .ende, "NOR40111564", lBh `gruppe⟩

/-! ## Die Bilder -/

def anspruchDiagramm : Diagramm := zeichnen "Anspruch auf Kinderbetreuungsgeld (1)" BlattA.kasten anspruchBaum
def wohnDiagramm : Diagramm := zeichnen "Anspruch auf Kinderbetreuungsgeld (2)" BlattA.kasten wohnBaum
def wahlDiagramm : Diagramm := zeichnen "Die Wahl des Modells\nSie gilt für beide Eltern." BlattW.kasten wahlBaum
def artDiagramm : Diagramm := zeichnen "Welches Modell, und wie viel\ndazuverdienen?" BlattW.kasten artBaum
def eaeArtDiagramm : Diagramm := zeichnen "Einkommensabhängig: Grenze" BlattW.kasten eaeArtBaum
def sonderArtDiagramm : Diagramm := zeichnen "Sonderleistung: Grenze" BlattW.kasten sonderArtBaum
def dauerKontoDiagramm : Diagramm := zeichnen "Konto: Dauer, Teilen, Bonus" BlattD.kasten dauerKontoBaum
def dauerEaeDiagramm : Diagramm := zeichnen "Einkommensabhängig: Dauer, Bonus" BlattD.kasten dauerEaeBaum
def bescheidDiagramm : Diagramm := zeichnen "Antrag, Mitteilung, Bescheid: Was tun?" BlattB.kasten bescheidBaum
def beihilfeDiagramm : Diagramm := zeichnen "Beihilfe zum Kinderbetreuungsgeld-Konto" BlattH.kasten beihilfeBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Bei klaren Antworten (kein Bescheid, neue Fassung, nicht getrennt) führen die ersten beiden Bilder genau dann beide zu ‚weiter‘, wenn das Modell die allgemeinen Voraussetzungen bejaht. -/
theorem kbg_anspruch_wie_modell (fam haus inl auf : Bool) :
    let l : LageA := ⟨.nein, .ja, .ofBool fam, .ofBool haus, .nein, .nein, .ofBool inl, .ofBool auf⟩
    (auswerten l anspruchBaum = .weiter1 ∧ auswerten l wohnBaum = .weiter) ↔
      pruefung .konto ⟨fam, haus, inl && auf, 0, false, false⟩ = .anspruch := by
  cases fam <;> cases haus <;> cases inl <;> cases auf <;> decide

/-- **Satz:** Bei getrennt lebenden Eltern führt das zweite Bild genau dann weiter, wenn das Modell den Antrag des getrennt Lebenden zulässt. -/
theorem kbg_getrennt_wie_modell (obs fam : Bool) :
    (auswerten ⟨.nein, .ja, .ja, .ja, .ja, .ofBool (obs && fam), .ja, .ja⟩ wohnBaum = .weiter) ↔
      PauschalesKinderbetreuungsgeldKonto.getrenntLebenderAntrag obs fam .ja = .ja := by
  cases obs <;> cases fam <;> decide

/-- **Satz:** Ein in den letzten vier Wochen zugestellter Bescheid, auch ein unsicherer, führt zum Fristkasten; ein älterer führt weiter zur Prüfung. -/
theorem kbg_bescheid_frist (l : LageA) (h : l.bescheid ≠ .nein) : auswerten l anspruchBaum = .bescheid := by
  obtain ⟨b, g, f, ha, ge, o, i, au⟩ := l
  cases b <;> first | exact absurd rfl h | rfl

/-- **Satz:** Die Frage nach der Geburt folgt dem Stichtag der Übergangsbestimmungen (1. März 2017). -/
theorem kbg_geburt_stichtag :
    InkrafttretenUebergangValorisierung.giltFuerGeburt .fassung2017 ⟨2017, 3, 1⟩ = true ∧
    InkrafttretenUebergangValorisierung.giltFuerGeburt .fassung2017 ⟨2017, 2, 28⟩ = false := by decide

/-- **Satz:** ‚Beide Modelle‘ und ‚gekürzt‘ decken sich mit der Prüfung des einkommensabhängigen Geldes; mit AMS-Geld führen
    beide Zweige zum Konto, dessen Kästen der Prüfung des Kontos folgen. Die Sonderleistung steht nur ohne Erwerbstätigkeit
    und ohne AMS-Geld, gekürzt bei Einkünften über 8 600 Euro. -/
theorem kbg_art_wie_modell (erw ams u8 u18 : Bool) :
    let l : LageW := ⟨.nein, .nein, .ofBool erw, .ofBool ams, .ofBool u8, .ofBool u18⟩
    let e : Nat := if u8 then 8600 else if u18 then 18000 else 18001
    ((ergebnisArt l = .beide) ↔ pruefung .einkommensabhaengig ⟨true, true, true, e, erw, ams⟩ = .anspruch) ∧
    ((ergebnisArt l = .beideKuerz) ↔ pruefung .einkommensabhaengig ⟨true, true, true, e, erw, ams⟩ = .gekuerzt (kuerzung8a 8600 e)) ∧
    ((ergebnisArt l = .sonder) ↔ (erw = false ∧ sonderleistungZusteht true ams erw 8000 = true ∧ e ≤ 8600)) ∧
    ((ergebnisArt l = .sonderKuerz) ↔ (erw = false ∧ sonderleistungZusteht true ams erw 8000 = true ∧ 8600 < e)) ∧
    ((ergebnisArt l = .konto) ↔ (ams = true ∧ pruefung .konto ⟨true, true, true, if u18 then 18000 else 18001, erw, ams⟩ = .anspruch)) ∧
    ((ergebnisArt l = .kontoHoch) ↔ (ams = true ∧ pruefung .konto ⟨true, true, true, if u18 then 18000 else 18001, erw, ams⟩ = .gekuerzt 1)) := by
  cases erw <;> cases ams <;> cases u8 <;> cases u18 <;> decide

/-- **Satz:** Nach dem Antrag führt das Bild zur Änderung nur bei ‚höchstens 14 Tage‘; ohne Bescheid über den Erstantrag lässt das Modell die freie Wahl. -/
theorem kbg_wahl_wie_modell (regel : AustrianLawLean.Grundlagen.Fristende.Regel) (kal : AustrianLawLean.Grundlagen.Fristende.Fristkalender) :
    auswerten ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩ wahlBaum = .aendern ∧ auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ wahlBaum = .fest ∧
    auswerten ⟨.ja, .offen, .nein, .nein, .nein, .nein⟩ wahlBaum = .offen ∧ auswerten ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ wahlBaum = .weiter ∧
    aenderung regel kal ⟨false, 100, true, 120, false⟩ = .freieWahlDurchNeuenAntrag := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  simp [aenderung]

/-- **Satz:** Die Dauerbilder zeigen den Bonus, wenn die Antwort ja ist, sonst den Teilungskasten; die Zahlen des Modells: 40 bis 60 Prozent ab je 124 Tagen, Höchstdauern und Fristen. -/
theorem kbg_dauer_wie_modell :
    (∀ w : Wertung, auswerten ⟨.ja, .ja⟩ dauerKontoBaum = .kontoBonus ∧ auswerten ⟨.ja, .ja⟩ dauerEaeBaum = .eaeBonus ∧
      auswerten ⟨.ja, .nein⟩ dauerKontoBaum = .kontoTeilen ∧ auswerten ⟨.ja, .nein⟩ dauerEaeBaum = .eaeTeilen ∧
      auswerten ⟨.nein, w⟩ dauerKontoBaum = .kontoAllein ∧ auswerten ⟨.nein, w⟩ dauerEaeBaum = .eaeAllein) ∧
    partnerschaftsbonus 250 206 = true ∧ partnerschaftsbonus 124 124 = true ∧ partnerschaftsbonus 123 200 = false ∧
    kontoMaxMitPartner 365 = 456 ∧ kontoMaxMitPartner 851 = 1063 ∧ eaeMaxMitPartner = 426 ∧ bonusAntragsfristTage = 124 ∧
    dauerAenderungRechtzeitig 1000 909 = true ∧ dauerAenderungRechtzeitig 1000 910 = false ∧
    PauschalesKinderbetreuungsgeldKonto.verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 140000 140000 true true = 91 := by
  refine ⟨fun w => by cases w <;> decide, by decide, by decide, by decide, by decide, by decide, rfl, rfl, by decide, by decide, ?_⟩
  decide

/-- **Satz:** Die vier Wochen im Bescheidbild sind die Klagefrist des Modells für das Kinderbetreuungsgeld; die 182 Tage die Rückwirkung. -/
theorem kbg_klage_wie_modell :
    AustrianLawLean.ASGG.Sozialklage67.klagefrist .sonstige = .wochen 4 ∧
    PauschalesKinderbetreuungsgeldKonto.rueckwirkungHoechstTage = 182 ∧
    auswerten ⟨.ja, .ja⟩ bescheidBaum = .klage ∧ auswerten ⟨.ja, .offen⟩ bescheidBaum = .klage ∧ auswerten ⟨.ja, .nein⟩ bescheidBaum = .spaet ∧
    auswerten ⟨.nein, .nein⟩ bescheidBaum = .ohne ∧ auswerten ⟨.offen, .nein⟩ bescheidBaum = .offen ∧
    AustrianLawLean.KBGG.WahlLeistungsart.bescheidPflichtNachAbs3 .keineZuerkennung = true := by
  refine ⟨rfl, rfl, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- **Satz:** ‚Beihilfe‘ steht genau dann, wenn das Modell den Anspruch bejaht, bei Alleinstehenden mit Erklärung. -/
theorem kbg_beihilfe_wie_modell (eigen erkl : Bool) :
    (auswerten ⟨.ofBool eigen, .allein, .ofBool erkl, .nein⟩ beihilfeBaum = .ja) ↔
      beihilfe { modell := .konto, anspruchAufAuszahlung := true, waehrendVerlaengerungNach5c := false
                 eigeneEinkuenfteCent := if eigen then 860000 else 860001
                 familienlage := ⟨.ledig, false, .nein, false, false⟩, partnerEinkuenfteCent := 0
                 urkundeAndererElternteil := erkl, erklaerungAndererElternteil := false, erklaerungNichtParagraph13 := erkl, kind := .leiblich } = .anspruch := by
  cases eigen <;> cases erkl <;> decide

/-- **Satz:** Bei Verheirateten steht ‚Beihilfe‘ genau dann, wenn auch die Einkünfte des Ehegatten in der Grenze bleiben. -/
theorem kbg_beihilfe_partner_wie_modell (eigen part : Bool) :
    (auswerten ⟨.ofBool eigen, .partner, .nein, .ofBool part⟩ beihilfeBaum = .ja) ↔
      beihilfe { modell := .konto, anspruchAufAuszahlung := true, waehrendVerlaengerungNach5c := false
                 eigeneEinkuenfteCent := if eigen then 860000 else 860001
                 familienlage := ⟨.verheiratet, false, .nein, false, false⟩, partnerEinkuenfteCent := if part then 1800000 else 1800001
                 urkundeAndererElternteil := false, erklaerungAndererElternteil := false, erklaerungNichtParagraph13 := false, kind := .leiblich } = .anspruch := by
  cases eigen <;> cases part <;> decide

/-- **Satz:** Die Beträge in den Kästen sind die des Modells; 2026 und 2027 sind sie gleich. -/
theorem kbg_betraege :
    tagsatz = "41,14 €" ∧ hoechst = "80,12 €" ∧ grenzeKonto = "18 000 €" ∧ grenzeEae = "8 600 €" ∧ euroGenau sonderleistungWaehrendKlageCent = "33,00 €" ∧
    euroGenau beihilfeTagesbetragCent = "6,06 €" ∧ euroGenau partnerschaftsbonusCent = "500,00 €" ∧
    InkrafttretenUebergangValorisierung.betragAb1Jaenner 4114 2027 5 1 = 4114 ∧ InkrafttretenUebergangValorisierung.betragAb1Jaenner 8012 2027 5 1 = 8012 ∧
    AustrianLawLean.KBGG.Beihilfe.beihilfeHoechstTage = 365 ∧ PauschalesKinderbetreuungsgeldKonto.verlaengerungHoechstTage = 91 ∧
    GleichzeitigerBezug.gleichzeitigHoechstTage = 31 ∧ beihilfeKnapp = "9 890 €" ∧ beihilfeKnappPartner = "20 700 €" := by
  decide +kernel

/-! ## Das Bild -/


theorem kbg_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt wohnDiagramm = true ∧ alleKnotenVerlinkt wahlDiagramm = true ∧ alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt eaeArtDiagramm = true ∧ alleKnotenVerlinkt sonderArtDiagramm = true ∧ alleKnotenVerlinkt dauerKontoDiagramm = true ∧ alleKnotenVerlinkt dauerEaeDiagramm = true ∧ alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt beihilfeDiagramm = true := by decide +kernel

theorem kbg_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ wohnDiagramm.Wohlgeformt ∧ wahlDiagramm.Wohlgeformt ∧ artDiagramm.Wohlgeformt ∧ eaeArtDiagramm.Wohlgeformt ∧ sonderArtDiagramm.Wohlgeformt ∧ dauerKontoDiagramm.Wohlgeformt ∧ dauerEaeDiagramm.Wohlgeformt ∧ bescheidDiagramm.Wohlgeformt ∧ beihilfeDiagramm.Wohlgeformt := by decide +kernel

theorem kbg_offen_sichtbar : offeneGezeichnet BlattA.kasten [anspruchBaum, wohnBaum] = true ∧ offeneGezeichnet BlattW.kasten [wahlBaum, artBaum, eaeArtBaum, sonderArtBaum] = true ∧
    offeneGezeichnet BlattD.kasten [dauerKontoBaum, dauerEaeBaum] = true ∧ offeneGezeichnet BlattB.kasten [bescheidBaum] = true ∧
    offeneGezeichnet BlattH.kasten [beihilfeBaum] = true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist in einem der Bilder erreichbar. -/
theorem kbg_jedes_blatt :
    (anspruchBaum.blaetter ++ wohnBaum.blaetter).eraseDups.length = 10 ∧ (wahlBaum.blaetter ++ artBaum.blaetter ++ eaeArtBaum.blaetter ++ sonderArtBaum.blaetter).eraseDups.length = 12 ∧
    (dauerKontoBaum.blaetter ++ dauerEaeBaum.blaetter).eraseDups.length = 7 ∧
    bescheidBaum.blaetter.eraseDups.length = 4 ∧ beihilfeBaum.blaetter.eraseDups.length = 5 := by decide +kernel


end AustrianLawLean.KBGG.DiagrammKinderbetreuungsgeld
