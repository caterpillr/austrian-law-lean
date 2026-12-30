import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UStG.Vorsteuer
import AustrianLawLean.UStG.Handelsfaelle

/-!
# Entscheidungsbaum ‚Kleinunternehmer: Muss ich Umsatzsteuer verrechnen?‘

Sechs Bilder: (1) Vorfragen (Unternehmer, Inland, andere Befreiungen), (2) Befreiung nach § 6 Abs 1 Z 27 (Grenze 55 000 Euro, Toleranz), (3) Umsatzsteuer auf einer eigenen Rechnung (§ 11 Abs 12),
(4) Leistungen aus dem Ausland und Bauleistungen (§ 19), (5) Waren aus anderen Mitgliedstaaten (Art 1 Abs 4 bis 6), (6) Verzicht und Widerruf (§ 6 Abs 3). Fassung: RIS, Stand 30. Dezember 2026: § 2 (`NOR12055146`), § 3a (`NOR40263525`), § 6 (`NOR40273856`), § 11 (`NOR40273699`), § 19 (`NOR40273700`),
§ 21 (`NOR40265464`), Art 1 (`NOR40254357`), Art 3 (`NOR40273706`), Art 21 (`NOR40278432`), Art 28 (`NOR40254359`), Schrott-Umsatzsteuerverordnung (`NOR40142548`), Umsatzsteuerbetrugsbekämpfungsverordnung (`NOR40162522`). Am 1. Jänner 2027 sind §§ 6, 11 und 19 sowie Art 1 unverändert; § 21 ändert sich (`NOR40273701`) nur bei Zustellungen im Erstattungsverfahren.

## Befunde

* **Befund:** Befreit heißt nicht frei von jeder Umsatzsteuer: Für Dienstleistungen aus dem Ausland an ein Unternehmen und bei bestimmten Bauleistungen und Waren aus der EU schuldet man sie selbst (`bezug_wie_modell`, `waren_wie_modell`).
* **Befund:** Die 10 % Toleranz gilt nur im laufenden Jahr; im nächsten Jahr ist die Befreiung weg (`befreit_wie_modell`).

## Zweifel

* **Rechnung an Private mit Umsatzsteuer:** § 11 Abs 12 spricht von Leistungen an Unternehmer. Ob bei Privatkunden trotzdem etwas geschuldet wird, sagt der Wortlaut nicht; das Bild endet bei ‚Offen‘.
* **Verzicht:** Ob er sich lohnt, hängt von Kundschaft und Einkäufen ab und bleibt offen.
* **Steuer selbst schulden:** Ob eine einzelne Leistung eine sonstige Leistung, Werklieferung oder Bauleistung ist, ist Eingabe.

## Nicht modelliert

* Andere Steuerbefreiungen neben Z 27 (Bild 1 endet dann bei ‚Offen‘), die Sonderfälle des § 19 Abs 1b bis 1e und die Verordnungen dazu, der Kauf für das Unternehmen und die Befreiung des Verkäufers nach
  Art 1 Abs 2, pauschalierte Landwirtschaft und juristische Personen (Art 1 Abs 4 Z 1 lit b und c).
* Unternehmen in anderen Mitgliedstaaten, Einkommensteuer, Buchführung, Aufzeichnungspflichten, Voranmeldung (Verordnung), Vorsteuerberichtigung beim Wechsel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kleinunternehmerbefreiung als Entscheidungsbaum | `befreit_wie_modell`, `bezug_wie_modell`, `waren_wie_modell`, `waren_privat`, `verzicht_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.UStG.DiagrammKleinunternehmer

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkK (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Kleinunternehmer (`AustrianLawLean.UStG.Kleinunternehmer ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Rechnung (`AustrianLawLean.UStG.Rechnung ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Vorsteuer (`AustrianLawLean.UStG.Vorsteuer ++ n)
def linkH (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Handelsfaelle (`AustrianLawLean.UStG.Handelsfaelle ++ n)

inductive Blatt where
  | kein
  | offen
  | andereFrei
  | zurGrenze
  | befreit
  | befreitBisEnde
  | steuer
  | steuerAbJetzt
  /- Bild 3 -/
  | rechnungOk
  | schuldetRechnung
  | privatOffen
  /- Bild 4 -/
  | bezugKein
  | bezugSelbst
  | bezugSonder
  /- Bild 5 -/
  | warenKein
  | warenLiefererKlein
  | warenSelbst
  | warenSonder
  /- Bild 6 -/
  | gebunden
  | widerruf
  | zuSpaet
  | verzichtMoeglich
  deriving DecidableEq, Repr

/-! ## Bild 1 und 2: Bin ich betroffen, muss ich Umsatzsteuer verrechnen? -/

structure Lage1 where
  unternehmer : Wertung
  inland : Wertung
  /-- Umsätze ganz oder teilweise schon nach anderen Befreiungen steuerfrei (nicht im Modell). -/
  andereBefreiung : Wertung
  verzicht : Wertung
  vorjahrUeber : Wertung
  bis55 : Wertung
  bis605 : Wertung

def bild0 : Baum Lage1 Blatt :=
  .fragen2 "unternehmer" "Verkaufen, leisten oder\nvermieten Sie selbstständig:\nöfter, auf Dauer, oder\nfangen Sie damit an?" Lage1.unternehmer "NOR12055146" (linkK `lage) .offen
    (.fragen2 "inland" "Betreiben Sie Ihr\nUnternehmen in Österreich?" Lage1.inland "NOR40273856" (linkK `lage) .offen
      (.fragen3 "andere" "Ganz oder teilweise ohnehin\nsteuerfrei (etwa Arzt,\nTherapie, Versicherungen,\nGeschäftsmiete)?" Lage1.andereBefreiung "NOR40273856" (linkK `lage)
        (.blatt .andereFrei) (.blatt .zurGrenze) (.blatt .offen))
      (.blatt .offen))
    (.blatt .kein)

def bild1 : Baum Lage1 Blatt :=
  .fragen2 "verzicht" "Haben Sie auf die\nBefreiung verzichtet?" Lage1.verzicht "NOR40273856" (linkK `gebunden) .offen
    (.blatt .steuer)
    (.fragen3 "vorjahr" "Voriges Jahr mehr als\n55 000 Euro Umsatz ohne\nHilfsgeschäfte?\n(Neu gegründet: nein)" Lage1.vorjahrUeber "NOR40273856" (linkK `lage)
      (.blatt .steuer)
      (.fragen2 "bis55" "Heuer, samt diesem Auftrag,\nhöchstens 55 000 Euro (ohne\nHilfsgeschäfte)?" Lage1.bis55 "NOR40273856" (linkK `lage) .offen
        (.blatt .befreit)
        (.fragen2 "bis605" "Höchstens 60 500 Euro ohne\nHilfsgeschäfte (10 %\ndarüber)?" Lage1.bis605 "NOR40273856" (linkK `lage) .offen
          (.blatt .befreitBisEnde) (.blatt .steuerAbJetzt)))
      (.blatt .offen))

/-! ## Bild 3: Steht Umsatzsteuer auf Ihrer Rechnung? -/

structure Lage2 where
  ausgewiesen : Wertung
  anUnternehmen : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "ausgewiesen" "Steht auf Ihrer Rechnung\neine Umsatzsteuer, obwohl\nSie befreit sind?" Lage2.ausgewiesen "NOR40273699" (linkR `schuldetAufGrundRechnung)
    (.fragen2 "anU" "Ging die Rechnung an ein\nUnternehmen?" Lage2.anUnternehmen "NOR40273699" (linkR `schuldetAufGrundRechnung) .offen
      (.blatt .schuldetRechnung) (.blatt .privatOffen))
    (.blatt .rechnungOk) (.blatt .offen)

/-! ## Bild 4: Leistungen aus dem Ausland, Bauleistungen -/

structure Lage3 where
  /-- Dienstleistung oder Werklieferung eines Unternehmens ohne Sitz und Betriebsstätte in Österreich, die nach dem Ort des Empfängers besteuert wird. -/
  ausAusland : Wertung
  /-- Bauleistung bezogen, die man selbst üblicherweise erbringt oder mit der man beauftragt ist. -/
  bau : Wertung
  /-- § 19 Abs 1e lit b, § 2 Z 1 UStBBKV: Handys, Chips, Laptops, Tablets, Konsolen, auf der Rechnung mindestens 5 000 Euro (nicht im Modell). -/
  geraete : Wertung
  /-- Die übrigen Sonderfälle nach § 19 Abs 1b, 1c und 1e lit a und den Verordnungen nach Abs 1d (nicht im Modell). -/
  sonderfall : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen2 "ausland" "Leistung oder Einbau durch\neine Firma ohne Sitz hier\n(Werbung, Software, Cloud;\nnicht Hotel, Lokal oder\nFahrt im Ausland)?" Lage3.ausAusland "NOR40273700" (linkV `steuerschuldner) .offen
    (.blatt .bezugSelbst)
    (.fragen2 "bau" "Bauleistung (bauen, reparieren,\nreinigen) bezogen, und sind Sie\nselbst damit beauftragt oder\nbauen oder reinigen Sie\nüblicherweise Gebäude?" Lage3.bau "NOR40273700" (linkV `steuerschuldner) .offen
      (.blatt .bezugSelbst)
      (.fragen2 "geraete" "Handys, Chips, Laptops,\nTablets oder Spielkonsolen,\nauf der Rechnung mindestens\n5 000 Euro?" Lage3.geraete "NOR40273700" (linkV `steuerschuldner) .offen
        (.blatt .bezugSonder)
        (.fragen3 "sonderfall" "Schrott, Altstoffe (auch\nZerlegen), Metall, Gold,\nStrom, Gas, Wärme, Kälte,\nZertifikate, Sicherungs- oder\nVorbehaltsgut, Grundstück aus\nder Zwangsversteigerung?" Lage3.sonderfall "NOR40273700" (linkV `steuerschuldner)
          (.blatt .bezugSonder) (.blatt .bezugKein) (.blatt .offen))))

/-! ## Bild 5: Waren aus anderen EU-Staaten -/

structure Lage4 where
  /-- Neues Fahrzeug oder verbrauchsteuerpflichtige Ware (Alkohol, Tabak, Energie). -/
  sonderware : Wertung
  /-- Art 1 Abs 2 Z 2 und Z 3 lit a: Kauf von einem Unternehmen, für das eigene Unternehmen (lit a) oder durch eine juristische Person, auch außerhalb eines Unternehmens (lit b) (nicht im Modell). -/
  fuerUnternehmen : Wertung
  /-- Art 1 Abs 2 Z 3 lit b: Der Verkäufer ist in seinem Staat als Kleinunternehmer befreit (nicht im Modell). -/
  liefererKlein : Wertung
  /-- Art 1 Abs 4 Z 1 lit a bis c: nur steuerfreie Umsätze ohne Vorsteuerabzug, Einkauf für eine pauschalierte Landwirtschaft, oder juristische Person, die nicht für ein Unternehmen kauft. -/
  nurSteuerfrei : Wertung
  /-- Art 1 Abs 5: auf die Erwerbsschwelle verzichtet (auch durch Verwendung der UID), auch früher, solange nicht widerrufen. -/
  verzichtet : Wertung
  ueber11000 : Wertung

def bild4 : Baum Lage4 Blatt :=
  .fragen2 "sonder" "Neues Fahrzeug, Alkohol,\nTabak oder Energie aus\neinem EU-Staat?" Lage4.sonderware "NOR40254357" (linkH `unterErwerbsschwelle) .offen
    (.blatt .warenSonder)
    (.fragen2 "unternehmen" "Kauf bei einem Unternehmen,\nund zwar für Ihr Unternehmen\noder für einen Verein, eine\nGmbH oder eine andere\njuristische Person?" Lage4.fuerUnternehmen "NOR40254357" (linkH `unterErwerbsschwelle) .offen
      (.fragen2 "lieferer" "Ist der Verkäufer in seinem\nStaat selbst als\nKleinunternehmer befreit?" Lage4.liefererKlein "NOR40254357" (linkH `unterErwerbsschwelle) .offen
        (.blatt .warenLiefererKlein)
        (.fragen3 "frei" "Nur steuerfreie Umsätze ohne\nVorsteuerabzug (Kleinunter-\nnehmer, Arzt), für pauschalierte\nLandwirtschaft, oder Verein, GmbH\nusw. nicht für ein Unternehmen?" Lage4.nurSteuerfrei "NOR40254357" (linkH `unterErwerbsschwelle)
          (.fragen2 "uid" "Mit UID-Nummer gekauft oder\nauf die Schwelle verzichtet,\ndiesmal oder früher und\nnicht widerrufen?" Lage4.verzichtet "NOR40254357" (linkH `unterErwerbsschwelle) .offen
            (.blatt .warenSelbst)
            (.fragen2 "elf" "EU-Einkäufe voriges Jahr\noder heuer (samt diesem)\nüber 11 000 Euro?" Lage4.ueber11000 "NOR40254357" (linkH `unterErwerbsschwelle) .offen
              (.blatt .warenSelbst) (.blatt .warenKein)))
          (.blatt .warenSelbst) (.blatt .offen)))
      (.blatt .warenKein))

/-! ## Bild 6: Verzichten oder widerrufen -/

structure Lage5 where
  schonVerzichtet : Wertung
  fuenfJahreUm : Wertung
  bescheidRechtskraeftig : Wertung

def bild5 : Baum Lage5 Blatt :=
  .fragen3 "schon" "Haben Sie schon auf die\nBefreiung verzichtet?" Lage5.schonVerzichtet "NOR40273856" (linkK `gebunden)
    (.fragen2 "um" "Sind schon fünf volle\nKalenderjahre vergangen?" Lage5.fuenfJahreUm "NOR40273856" (linkK `widerrufMoeglich) .offen
      (.blatt .widerruf) (.blatt .gebunden))
    (.fragen2 "rk" "Ist der Bescheid für das Jahr,\nfür das Sie verzichten wollen,\nschon rechtskräftig?" Lage5.bescheidRechtskraeftig "NOR40273856" (linkK `gebunden) .offen
      (.blatt .zuSpaet) (.blatt .verzichtMoeglich)) (.blatt .offen)

def Blatt.kasten : Blatt → Kasten
  | .kein => ⟨"kein", "Keine Umsatzsteuer als\nUnternehmer. Auf Rechnungen\nnie eine Umsatzsteuer\nausweisen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .offen => ⟨"offen", "Offen: Beim Finanzamt oder\nder Steuerberatung fragen,\nbevor Sie abrechnen.", .ende, "NOR40273856", linkK `lage⟩
  | .andereFrei => ⟨"andere-frei", "Offen: Andere Befreiungen\nbleiben. Manche zählen nicht\nzur Grenze (etwa Heil-\nbehandlungen), manche schon\n(Geschäftsmiete), bleiben aber\nsteuerfrei. Beratung fragen.", .ende, "NOR40273856", linkK `lage⟩
  | .zurGrenze => ⟨"zur-grenze", "Weiter mit Bild 2.", .ende, "NOR40273856", linkK `lage⟩
  | .befreit => ⟨"befreit", "Keine Umsatzsteuer\nverrechnen und keine\nVorsteuer abziehen.\nWeiter mit Bild 4 und 5.", .ende, "NOR40273856", linkK `befreit⟩
  | .befreitBisEnde => ⟨"befreit-ende", "Heuer noch befreit, ab\ndem 1. Jänner nicht mehr.\nUmstellung vorbereiten.", .ende, "NOR40273856", linkK `lage⟩
  | .steuer => ⟨"steuer", "Umsatzsteuer verrechnen.\nVorsteuer ist möglich.", .ende, "NOR40273856", linkK `vorsteuerabzug⟩
  | .steuerAbJetzt => ⟨"ab-jetzt", "Ab diesem Auftrag\nUmsatzsteuer verrechnen.\nFrühere bleiben befreit.", .ende, "NOR40273856", linkK `lage⟩
  | .rechnungOk => ⟨"rechnung-ok", "Passt. Auf der Rechnung auf\ndie Befreiung für Klein-\nunternehmer hinweisen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .schuldetRechnung => ⟨"schuldet", "Sie schulden den Betrag.\nRechnung beim Kunden\nberichtigen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .privatOffen => ⟨"privat", "Offen: Rechnung berichtigen\nund beim Finanzamt fragen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .bezugKein => ⟨"bezug-kein", "Keiner der genannten Sonder-\nfälle: Dafür schulden Sie\nkeine Steuer selbst. Waren\naus der EU: Bild 5.", .ende, "NOR40273700", linkV `steuerschuldner⟩
  | .bezugSelbst => ⟨"bezug-selbst", "Sie schulden die Umsatzsteuer\nselbst, auch als Kleinunter-\nnehmer. Melden und zahlen:\nbis 15. des zweiten Monats\nnach dem Quartal (bei mehr\nals 100 000 Euro Vorjahres-\numsatz: nach dem Monat).", .ende, "NOR40273700", linkV `steuerschuldner⟩
  | .bezugSonder => ⟨"bezug-sonder", "Offen: Oft schulden Sie die\nSteuer selbst. Beim Finanzamt\noder der Steuerberatung\nfragen.", .ende, "NOR40273700", linkV `steuerschuldner⟩
  | .warenKein => ⟨"waren-kein", "Keine Erwerbsteuer für\ndiese Ware.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .warenLiefererKlein => ⟨"waren-lieferer", "Kein innergemeinschaftlicher\nErwerb: keine Erwerbsteuer\nfür diese Ware.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .warenSelbst => ⟨"waren-selbst", "Erwerbsteuer zahlen und\nmelden: bis 15. des zweiten\nMonats nach dem Quartal (bei\nmehr als 100 000 Euro Vor-\njahresumsatz: nach dem Monat).", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .warenSonder => ⟨"waren-sonder", "Offen: Sonderregeln,\nmeist Steuer in Österreich.\nBeim Finanzamt fragen.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .gebunden => ⟨"gebunden", "Noch gebunden: Umsatzsteuer\nverrechnen, soweit nicht\nohnehin steuerfrei.", .ende, "NOR40273856", linkK `gebunden⟩
  | .widerruf => ⟨"widerruf", "Widerruf möglich: ab einem\n1. Jänner, erklärt bis\n31. Jänner dieses Jahres.", .ende, "NOR40273856", linkK `widerrufMoeglich⟩
  | .zuSpaet => ⟨"zu-spaet", "Für dieses Jahr zu spät.\nVerzicht für ein späteres\nJahr möglich.", .ende, "NOR40273856", linkK `gebunden⟩
  | .verzichtMoeglich => ⟨"verzicht", "Verzicht schriftlich ans\nFinanzamt. Gilt ab 1. Jänner\ndes gewählten Jahres. Für das\nlaufende Jahr wirkt er zurück,\nauch auf schon gestellte\nRechnungen. Bindet 5 Jahre.\nVorher rechnen.", .ende, "NOR40273856", linkK `gebunden⟩

def diagramm0 : Diagramm :=
  zeichnen "Unternehmer? (Bild 1 von 6)\nUnsicher? Vor der Rechnung fragen." Blatt.kasten bild0

def diagramm1 : Diagramm :=
  zeichnen "Umsatzsteuer verrechnen? (Bild 2 von 6)\nUnsicher? Vor der Rechnung fragen." Blatt.kasten bild1

def diagramm2 : Diagramm :=
  zeichnen "Steuer auf der Rechnung? (Bild 3 von 6)\nUnsicher? Beim Finanzamt fragen." Blatt.kasten bild2

def diagramm3 : Diagramm :=
  zeichnen "Leistungen bezogen (Bild 4 von 6)\nJede Leistung einzeln. Unsicher? Fragen." Blatt.kasten bild3

def diagramm4 : Diagramm :=
  zeichnen "Waren aus der EU (Bild 5 von 6)\nJeden Einkauf einzeln. Unsicher? Fragen." Blatt.kasten bild4

def diagramm5 : Diagramm :=
  zeichnen "Verzichten oder widerrufen (Bild 6 von 6)\nUnsicher? Nicht erklären, fragen." Blatt.kasten bild5

/-! ## Vergleich mit dem Modell -/

def lage1 (verzicht vorjahr bis55 bis605 : Bool) : Lage1 :=
  ⟨.ja, .ja, .nein, .ofBool verzicht, .ofBool vorjahr, .ofBool bis55, .ofBool bis605⟩

/-- Der Vorjahresumsatz in Cent zum Ja oder Nein. -/
def vorjahrZu (ueber : Bool) : Nat := if ueber then 5500001 else 5500000

/-- Der laufende Umsatz in Cent an den Grenzen. -/
def laufendZu (bis55 bis605 : Bool) : Nat := if bis55 then 5500000 else if bis605 then 6050000 else 6050001

def modell1 (verzicht vorjahr bis55 bis605 : Bool) : Kleinunternehmer.Lage :=
  Kleinunternehmer.lage true verzicht (vorjahrZu vorjahr) (laufendZu bis55 bis605)

/-- Welches Ergebnis des Modells zu welchem Kasten gehört. -/
def passt1 (b : Blatt) (l : Kleinunternehmer.Lage) : Bool :=
  match b, l with
  | .befreit, .befreit => true
  | .befreitBisEnde, .befreitBisJahresende => true
  | .steuer, .steuerpflichtigWegenVorjahr => true
  | .steuer, .steuerpflichtigWegenVerzicht => true
  -- Nach dem Verzicht fragt das Bild die Grenzen nicht mehr; auch über ihnen ist Umsatzsteuer zu verrechnen.
  | .steuer, .steuerpflichtigAbUeberschreiten => true
  | .steuerAbJetzt, .steuerpflichtigAbUeberschreiten => true
  | _, _ => false

/-- **Satz:** Bild 2 führt für jede Kombination der Antworten zum Ergebnis, das § 6 Abs 1 Z 27 und Abs 3 im Modell an den Grenzen geben. -/
theorem befreit_wie_modell : ∀ verzicht vorjahr bis55 bis605 : Bool,
    passt1 (auswerten (lage1 verzicht vorjahr bis55 bis605) bild1) (modell1 verzicht vorjahr bis55 bis605) = true := by
  decide +kernel

/-- **Satz:** Wer die Befreiung zeigt, hat nach dem Modell auch keinen Vorsteuerabzug. -/
theorem befreit_ohne_vorsteuer : ∀ verzicht vorjahr bis55 bis605 : Bool,
    (auswerten (lage1 verzicht vorjahr bis55 bis605) bild1 = .befreit ∨ auswerten (lage1 verzicht vorjahr bis55 bis605) bild1 = .befreitBisEnde) →
      Kleinunternehmer.vorsteuerabzug (modell1 verzicht vorjahr bis55 bis605) = some false := by
  decide +kernel

/-- **Satz:** Wer auf der Rechnung Steuer ausweist, die er nicht schuldet, schuldet nach dem Modell den Betrag, bis er berichtigt; an ein Unternehmen sagt das Bild genau das. -/
theorem rechnung_wie_modell :
    auswerten ⟨.ja, .ja⟩ bild2 = .schuldetRechnung ∧ Rechnung.schuldetAufGrundRechnung 2000 0 false = 2000 ∧
    Rechnung.schuldetAufGrundRechnung 2000 0 true = 0 ∧
    auswerten ⟨.ja, .nein⟩ bild2 = .privatOffen ∧ auswerten ⟨.nein, .ja⟩ bild2 = .rechnungOk := by
  decide +kernel

def lage3 (ausland bau : Bool) (sonder : Bool := false) (geraete : Bool := false) : Lage3 := ⟨.ofBool ausland, .ofBool bau, .ofBool geraete, .ofBool sonder⟩

def leistungZu (ausland bau beauftragt ueblich : Bool) : Vorsteuer.Leistungsart :=
  { sonstigeOderWerk := ausland, leistenderAusland := ausland, empfaengerUnternehmer := true, bauleistung := bau, empfaengerBeauftragt := beauftragt, empfaengerUeblichBau := ueblich }

/-- **Satz:** Ohne Sonderfall sagt Bild 4 ‚selbst schulden‘ genau dann, wenn der Leistungsempfänger nach § 19 Abs 1 und 1a im Modell die Steuer schuldet (beide Wege der Bauleistung). -/
theorem bezug_wie_modell : ∀ ausland bau beauftragt ueblich : Bool,
    auswerten (lage3 ausland (bau && (beauftragt || ueblich))) bild3 = .bezugSelbst ↔
      Vorsteuer.steuerschuldner (leistungZu ausland bau beauftragt ueblich) = .empfaenger := by
  decide +kernel

/-- **Satz:** Die Sonderfälle und ‚weiß nicht‘ führen in Bild 4 nie zu ‚Keine Steuer selbst‘. -/
theorem bezug_sonder :
    auswerten (lage3 false false true) bild3 = .bezugSonder ∧ auswerten (lage3 false false false true) bild3 = .bezugSonder ∧
    auswerten ⟨.offen, .nein, .nein, .nein⟩ bild3 = .offen ∧ auswerten ⟨.nein, .offen, .nein, .nein⟩ bild3 = .offen ∧ auswerten ⟨.nein, .nein, .offen, .nein⟩ bild3 = .offen ∧
    auswerten ⟨.nein, .nein, .nein, .offen⟩ bild3 = .offen := by
  decide +kernel

def lage4 (sonder verzicht ueber : Bool) (lieferer : Bool := false) (frei : Bool := true) (unternehmen : Bool := true) : Lage4 :=
  ⟨.ofBool sonder, .ofBool unternehmen, .ofBool lieferer, .ofBool frei, .ofBool verzicht, .ofBool ueber⟩

/-- **Satz:** Beim Kauf von einem Unternehmen für das eigene Unternehmen oder durch eine juristische Person, ohne befreiten Verkäufer und ohne Sonderware sagt Bild 5 ‚keine Erwerbsteuer‘ genau dann, wenn der Erwerb nach dem Modell unter der Erwerbsschwelle liegt. -/
theorem waren_wie_modell : ∀ sonder verzicht ueber frei : Bool,
    auswerten (lage4 sonder verzicht ueber false frei) bild4 = .warenKein ↔
      Handelsfaelle.unterErwerbsschwelle frei verzicht sonder 0 0 (if ueber then 1100001 else 1100000) = true := by
  decide +kernel

/-- **Satz:** Ein Einkauf, den eine Privatperson nicht für ein Unternehmen macht oder der nicht bei einem Unternehmen geschieht, endet ohne Erwerbsteuer (Art 1 Abs 2); ‚weiß nicht‘ endet bei ‚Offen‘, auch bei den Fragen zur UID. -/
theorem waren_privat : ∀ verzicht ueber lieferer frei : Bool,
    auswerten (lage4 false verzicht ueber lieferer frei false) bild4 = .warenKein ∧
    auswerten (⟨.nein, .offen, .ofBool lieferer, .ofBool frei, .ofBool verzicht, .ofBool ueber⟩ : Lage4) bild4 = .offen ∧
    auswerten (⟨.nein, .ja, .nein, .ja, .offen, .ofBool ueber⟩ : Lage4) bild4 = .offen := by
  decide +kernel

def lage5 (schon um rk : Bool) : Lage5 := ⟨.ofBool schon, .ofBool um, .ofBool rk⟩

/-- **Satz:** Bild 6 folgt der Bindefrist: Verzicht ab 2027, im Jahr 2031 noch gebunden, ab 2032 widerrufbar. -/
theorem verzicht_wie_modell : ∀ rk : Bool,
    auswerten (lage5 true false rk) bild5 = .gebunden ∧ Kleinunternehmer.gebunden 2027 2031 = true ∧ Kleinunternehmer.widerrufMoeglich 2027 2031 = false ∧
    auswerten (lage5 true true rk) bild5 = .widerruf ∧ Kleinunternehmer.gebunden 2027 2032 = false ∧ Kleinunternehmer.widerrufMoeglich 2027 2032 = true := by
  decide +kernel

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem klein_jedes_blatt :
    [⟨.nein, .ja, .nein, .nein, .nein, .ja, .nein⟩, ⟨.offen, .ja, .nein, .nein, .nein, .ja, .nein⟩, ⟨.ja, .ja, .ja, .nein, .nein, .ja, .nein⟩, lage1 false false true false].map (auswerten · bild0) =
      [.kein, .offen, .andereFrei, .zurGrenze] ∧
    [lage1 false false true false, lage1 false false false true, lage1 true false true false, lage1 false false false false].map (auswerten · bild1) =
      [.befreit, .befreitBisEnde, .steuer, .steuerAbJetzt] ∧
    [(⟨.nein, .ja⟩ : Lage2), ⟨.ja, .ja⟩, ⟨.ja, .nein⟩].map (auswerten · bild2) = [.rechnungOk, .schuldetRechnung, .privatOffen] ∧
    [lage3 false false, lage3 true false, lage3 false false true, lage3 false false false true].map (auswerten · bild3) = [.bezugKein, .bezugSelbst, .bezugSonder, .bezugSonder] ∧
    [lage4 false false false, lage4 false true false, lage4 true false false, lage4 false false false true, lage4 false false false false false].map (auswerten · bild4) =
      [.warenKein, .warenSelbst, .warenSonder, .warenLiefererKlein, .warenSelbst] ∧
    [lage5 true false false, lage5 true true false, lage5 false false true, lage5 false false false].map (auswerten · bild5) =
      [.gebunden, .widerruf, .zuSpaet, .verzichtMoeglich] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem klein_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild0] = true ∧ offeneGezeichnet Blatt.kasten [bild1] = true ∧ offeneGezeichnet Blatt.kasten [bild2] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true ∧
    offeneGezeichnet Blatt.kasten [bild4] = true ∧ offeneGezeichnet Blatt.kasten [bild5] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei der ersten Frage. -/
theorem klein_anfang :
    [diagramm0, diagramm1, diagramm2, diagramm3, diagramm4, diagramm5].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["unternehmer"], ["verzicht"], ["ausgewiesen"], ["ausland"], ["sonder"], ["schon"]] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem klein_verlinkt : [diagramm0, diagramm1, diagramm2, diagramm3, diagramm4, diagramm5].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem klein_wohlgeformt : diagramm0.Wohlgeformt ∧ diagramm1.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm5.Wohlgeformt := by decide +kernel

end AustrianLawLean.UStG.DiagrammKleinunternehmer
