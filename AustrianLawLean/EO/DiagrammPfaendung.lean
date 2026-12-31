import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.EO.Forderungen289
import AustrianLawLean.EO.Unpfaendbar250
import AustrianLawLean.EO.Kontenschutz292i
import AustrianLawLean.EO.Einwendungen35
import AustrianLawLean.EO.Rekurs65

/-!
# Entscheidungsbaum ‚Pfändung: Was darf weg, wie viel bleibt?‘

Der Baum folgt §§ 35, 36, 37, 39, 40, 54c, 65, 68, 250, 251, 290 bis 292, 292i EO (`NOR40233791`, `NOR40233792`), Stand 29. Dezember 2026. Vier Bilder: Lohn, Konto und Beihilfen, Sachen daheim, Gegenwehr.

Die Beträge rechnet `EO.Existenzminimum` (Richtsatz 2026 und 2027, `lohn_betraege`, `unterhalt_betraege`), die Kontofrist `EO.Kontenschutz292i.leistung292i`, die Fristen `EO.Bewilligungsverfahren54b` und `EO.Rekurs65`.

## Befunde

* **Befund:** 2027 bleibt mehr: Der allgemeine Grundbetrag steigt von 1 308 € auf 1 351 €, ohne 13. und 14. Bezug von 1 526 € auf 1 576 € (`lohn_betraege`). Der Richtsatz für 2027 ist mit BGBl. II Nr. 386/2026 kundgemacht.
* **Befund:** Bei Exekution wegen Unterhalt bleiben nur 75 % (`unterhalt_betraege`).

## Zweifel

* **Konto mit unpfändbaren Leistungen:** § 292i Abs 1 nennt nur beschränkt pfändbare Forderungen; das LG für ZRS Wien (47 R 173/20v, 3. September 2020, im Volltext gelesen) wendet ihn auch auf gänzlich unpfändbare an. Eine Entscheidung des OGH dazu ist nicht erfasst. Der Baum rät in beiden Fällen zum Antrag.
* **Frist bei Titel aus einer Behörde:** Einwendungen gegen Behördentitel sind bei der Behörde anzubringen (§ 35 Abs 2); das Bild nennt nur, dass eine andere Stelle zuständig ist.
* **Zahlung in der Einspruchsfrist:** Ob eine Zahlung nach Zustellung des Zahlungsbefehls, aber in der Einspruchsfrist, noch mit Klage geltend gemacht werden kann, ist nicht geklärt. Das Bild rät dann zu Fristen und Amtstag.
* **Rekurs oder Einspruch:** Welches Rechtsmittel passt, hängt vom Verfahren ab. Das Bild rät zu 14 Tagen ab Zustellung für beides.

## Nicht modelliert

* Die Abzüge bis zur Berechnungsgrundlage (§ 291), Abfertigungen und andere Einmalzahlungen (§ 291d), Sachleistungen, Anträge auf Erhöhung oder Herabsetzung (§ 292a, § 292b) im Bild, Pfändung von Liegenschaften und Einkommen Selbständiger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Pfändung von Lohn, Konto und Sachen als Entscheidungsbaum | `lohn_betraege`, `unterhalt_betraege`, `sachen_unpfaendbar`, `wehr_fristen`, `pfaendung_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.EO.DiagrammPfaendung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ZPO.UebergangRegel (kt)
open Existenzminimum (richtsatz2026 richtsatz2027 grundbetrag hoechstgrundlage pfaendbar freibetrag)
open Unterhaltsexekution (freibetrag291b)

/-! ## Bild 1: Lohn und Konto -/

/-- Was man über den Lohn wissen muss; alles darf unbekannt sein. -/
structure LageLohn where
  /-- Nur eine Stelle zahlt (Arbeitgeber, Pensionskasse, AMS)? -/
  eineStelle : Wertung
  /-- Wird wegen Unterhalts gepfändet? -/
  unterhalt : Wertung
  /-- Gibt es einen 13. und 14. Bezug? -/
  sonderzahlungen : Wertung

/-- Was man über Konto und Beihilfen wissen muss. -/
structure LageKonto where
  /-- Ist das Geld schon auf dem gepfändeten Konto? -/
  konto : Wertung
  /-- Kommt geschütztes Geld auf dieses Konto? -/
  geschuetzt : Wertung
  /-- Ist es eine Beihilfe wie Familienbeihilfe, Pflegegeld oder Wohnbeihilfe? -/
  beihilfe : Wertung
  /-- Ist die Schuld genau die, für die die Beihilfe gedacht ist? -/
  zweck : Wertung

inductive BlattLohn where
  | normalMit
  | normalOhne
  | unterhalt
  | mehrere
  | nachfragen
  deriving DecidableEq, Repr

inductive BlattKonto where
  | kontoAntrag
  | kontoSonst
  | unpfaendbar
  | zweckSchuld
  | nichtsVon
  | nachfragen
  deriving DecidableEq, Repr

def linkE (n : Lean.Name) : String := docs `AustrianLawLean.EO.Existenzminimum (`AustrianLawLean.EO.Existenzminimum ++ n)
def linkU (n : Lean.Name) : String := docs `AustrianLawLean.EO.Unterhaltsexekution (`AustrianLawLean.EO.Unterhaltsexekution ++ n)
def linkF (n : Lean.Name) : String := docs `AustrianLawLean.EO.Forderungen289 (`AustrianLawLean.EO.Forderungen289 ++ n)
def linkK (n : Lean.Name) : String := docs `AustrianLawLean.EO.Kontenschutz292i (`AustrianLawLean.EO.Kontenschutz292i ++ n)
def linkS (n : Lean.Name) : String := docs `AustrianLawLean.EO.Unpfaendbar250 (`AustrianLawLean.EO.Unpfaendbar250 ++ n)
def linkW (n : Lean.Name) : String := docs `AustrianLawLean.EO.Einwendungen35 (`AustrianLawLean.EO.Einwendungen35 ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.EO.Rekurs65 (`AustrianLawLean.EO.Rekurs65 ++ n)

def lohnBaum : Baum LageLohn BlattLohn :=
  .fragen2 "stelle" "Kommt Ihr Geld nur von\neinem Arbeitgeber oder\neiner Kasse (nicht\nselbständig)?" LageLohn.eineStelle "NOR40187912" (linkF `pfaendung290a) .nachfragen
    (.fragen2 "unterhalt" "Wird wegen Unterhalt\ngepfändet, den Sie nicht\ngezahlt haben?" LageLohn.unterhalt "NOR40234151" (linkU `freibetrag291b) .nachfragen
      (.blatt .unterhalt)
      (.fragen2 "sonder" "Bekommen Sie ein\n13. und 14. Gehalt?" LageLohn.sonderzahlungen "NOR40233792" (linkE `grundbetrag) .nachfragen
        (.blatt .normalMit) (.blatt .normalOhne)))
    (.blatt .mehrere)

def kontoBaum : Baum LageKonto BlattKonto :=
  .fragen2 "konto" "Ist das Geld schon auf\nIhrem gepfändeten Konto?" LageKonto.konto "NOR40233796" (linkK `aufhebung292i) .nachfragen
    (.fragen2 "geschuetzt" "Kommt dorthin Einkommen\n(Lohn, Pension, Arbeitslosen-,\nKranken-, Wochen-, Kinder-\ngeld, Unterhalt) oder\neine Beihilfe?" LageKonto.geschuetzt "NOR40233796" (linkK `aufhebung292i) .nachfragen (.blatt .kontoAntrag) (.blatt .kontoSonst))
    (.fragen2 "beihilfe" "Ist es Familien- oder Wohn-\nbeihilfe, Pflegegeld, pauschales\nKindergeld, Stipendium oder\nSpesenersatz?" LageKonto.beihilfe "NOR40233791" (linkF `unpfaendbar290) .nachfragen
      (.fragen2 "zweck" "Wird genau für das gepfändet,\nwofür sie gedacht ist?" LageKonto.zweck "NOR40233791" (linkF `unpfaendbar290) .nachfragen (.blatt .zweckSchuld) (.blatt .unpfaendbar))
      (.blatt .nichtsVon))

def BlattLohn.kasten : BlattLohn → Kasten
  | .normalMit => ⟨"mit", "Ganz bleiben netto im Monat:\n2026: 1.308 € (2027: 1.351 €)\nje Unterhaltsperson +261 €\n(270 €), höchstens fünf.\nVom Rest bleibt ein Teil.", .ende, "NOR40233792", linkE `grundbetrag⟩
  | .normalOhne => ⟨"ohne", "Ganz bleiben netto im Monat:\n2026: 1.526 € (2027: 1.576 €)\nje Unterhaltsperson +261 €\n(270 €), höchstens fünf.\nVom Rest bleibt ein Teil.", .ende, "NOR40233792", linkE `grundbetrag⟩
  | .unterhalt => ⟨"unterhalt-b", "Nur 75 % des Freibetrags.\nOhne weitere Personen:\n981 € mit, 1.144,50 € ohne\n13./14. (2027: 1.013,25 €\nund 1.182 €).", .ende, "NOR40234151", linkU `freibetrag291b⟩
  | .mehrere => ⟨"mehrere", "Offen: Jede Stelle rechnet\nfür sich. Auf Antrag (meist\ndes Gläubigers) rechnet das\nGericht zusammen; für Sie\nmeist ein Nachteil. Selb-\nständig: nachfragen.", .ende, "NOR40187912", linkF `pfaendung290a⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Fragen Sie beim Gericht\noder der Schuldenberatung.\nRechtsmittel: 14 Tage ab\nZustellung.", .ende, "NOR40233791", linkF `unpfaendbar290⟩

def BlattKonto.kasten : BlattKonto → Kasten
  | .kontoAntrag => ⟨"kontoantrag", "Sofort beim\nExekutionsgericht die\nFreigabe beantragen.\nDringendes gibt es vorweg.\nDie Bank zahlt erst 14\nTage nach Zustellung an\nsie.", .ende, "NOR40233796", linkK `aufhebung292i⟩
  | .kontoSonst => ⟨"kontosonst", "Offen: Nicht sicher?\nTrotzdem Antrag stellen,\ndie Bank zahlt 14 Tage\nnach Zustellung an sie.\nAndere Einwände: Bild 4.", .ende, "NOR40233796", linkK `aufhebung292i⟩
  | .unpfaendbar => ⟨"unpf", "Unpfändbar. Kommt es aufs\ngepfändete Konto: sofort\nFreigabe beantragen (14\nTage). Trotzdem gepfändet:\nRekurs in 14 Tagen; auch\nspäter Einstellung,\nsolange nicht ausgezahlt.", .ende, "NOR40233791", linkF `unpfaendbar290⟩
  | .zweckSchuld => ⟨"zw-schuld", "Offen: Für diese Schuld\nist sie nicht geschützt.\nAndere Einwände: Bild 4.\nMeist 14 Tage ab\nZustellung.", .ende, "NOR40233791", linkF `unpfaendbar290⟩
  | .nichtsVon => ⟨"nichtsvon", "Lohn, Pension: Bild 1.\nAnderes: beim Gericht\nfragen. Kommt es aufs\ngepfändete Konto: sofort\nFreigabe beantragen.\nRechtsmittel: 14 Tage.", .ende, "NOR40233791", linkF `unpfaendbar290⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Gericht oder Schulden-\nberatung fragen. Ist ein Konto\ngepfändet: sofort Freigabe\nbeantragen. Rechtsmittel:\n14 Tage ab Zustellung.", .ende, "NOR40233791", linkF `unpfaendbar290⟩

def lohnDiagramm : Diagramm :=
  zeichnen "Lohn und Pension: was bleibt?\nUnsicher? Gericht oder Schuldenberatung fragen." BlattLohn.kasten lohnBaum

def kontoDiagramm : Diagramm :=
  zeichnen "Geld am Konto und Beihilfen\nUnsicher? Gericht oder Schuldenberatung fragen." BlattKonto.kasten kontoBaum

/-! ## Bild 2: Sachen -/

structure LageSachen where
  /-- Gehört die Sache jemand anderem? -/
  fremd : Wertung
  /-- Ehering, Familienbild, Brief, Haustier mit Bindung, Kultgegenstand, oder nötig für Beruf, Schule, Behinderung, Pflege, Therapie? -/
  besonders : Wertung
  /-- Lebensmittel, Heizstoff, Nutztiere samt Futter für die eigene Ernährung, oder Bargeld fürs Nötige? -/
  vorrat : Wertung
  /-- Haushalts- oder persönliche Sache, die bescheidener Lebensführung entspricht oder deren Verkauf fast nichts bringt? -/
  haushalt : Wertung

inductive BlattSachen where
  | dritter
  | schutz
  | vorratsSchutz
  | sonst
  | nachfragen
  deriving DecidableEq, Repr

def sachenBaum : Baum LageSachen BlattSachen :=
  .fragen2 "fremd" "Gehört die Sache jemand\nanderem (Partnerin, Eltern,\nLeasing, geliehen)?" LageSachen.fremd "NOR40237068" (linkW `widerspruch37) .nachfragen
    (.blatt .dritter)
    (.fragen2 "besonders" "Ehering, Familienfoto, Brief,\nHaustier als Gefährte, Kult-\ngegenstand? Oder nötig für\nBeruf, Schule, Behinderung,\nPflege oder Therapie?" LageSachen.besonders "NOR40233760" (linkS `unpfaendbar250) .nachfragen
      (.blatt .schutz)
      (.fragen2 "vorrat" "Essen, Heizstoff oder Nutz-\ntiere für die eigene Ernährung\n(mit Futter), oder Bargeld\nfürs Nötige?" LageSachen.vorrat "NOR40233760" (linkS `unpfaendbar250) .nachfragen
        (.blatt .vorratsSchutz)
        (.fragen2 "haushalt" "Sache für Haushalt oder Sie\npersönlich, die zu einfachem\nLeben gehört oder beim Verkauf\nfast nichts bringt?" LageSachen.haushalt "NOR40233760" (linkS `unpfaendbar250) .nachfragen (.blatt .schutz) (.blatt .sonst))))

def BlattSachen.kasten : BlattSachen → Kasten
  | .dritter => ⟨"dritter", "Die andere Person kann klagen,\ndamit die Sache nicht verkauft\nwird. Sofort, mit Belegen,\nund Aufschiebung beantragen.", .ende, "NOR40237068", linkW `widerspruch37⟩
  | .schutz => ⟨"schutz", "Unpfändbar. Doch gepfändet:\nBeschwerde binnen 14 Tagen\nab Kenntnis. Auch später:\nEinstellung beantragen,\nsolange nicht verkauft.", .ende, "NOR40233760", linkS `unpfaendbar250⟩
  | .vorratsSchutz => ⟨"vorrat-b", "Unpfändbar: Essen und Heizstoff\nfür vier Wochen; Bargeld nur\nbei Einkommen mit Pfändungs-\nschutz bis zum nächsten Zahltag.\nDoch gepfändet: Beschwerde\nbinnen 14 Tagen ab Kenntnis.", .ende, "NOR40233760", linkS `bargeld250⟩
  | .sonst => ⟨"sonst", "Offen: Diese Regel schützt\nnicht. Fehler beim Vollzug:\nBeschwerde binnen 14 Tagen\nab Kenntnis.", .ende, "NOR40233760", linkS `unpfaendbar250⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Dem Vollzieher sagen,\nwarum Sie es brauchen oder wem\nes gehört (wem es gehört, der\nkann klagen). Beschwerde in 14\nTagen ab Kenntnis; auch\nEinstellung beantragen.", .ende, "NOR40233760", linkS `unpfaendbar250⟩

def sachenDiagramm : Diagramm :=
  zeichnen "Sachen in der Wohnung: was darf weg?\nUnsicher? Gericht oder Schuldenberatung fragen." BlattSachen.kasten sachenBaum

/-! ## Bild 3: Gegenwehr -/

structure LageWehr where
  /-- Fehlt ein Titel, steht in der Bewilligung etwas anderes oder wurde er nie zugestellt? -/
  titel : Wertung
  /-- Hat der Gläubiger auf die Exekution verzichtet? -/
  verzicht : Wertung
  /-- Bezahlt, erlassen oder gestundet? -/
  bezahlt : Wertung
  /-- Geschah das erst, als man es nicht mehr vorbringen konnte? -/
  danach : Wertung
  /-- Macht das Vollstreckungsorgan einen Fehler? -/
  vollzug : Wertung
  /-- Können Sie gerade nicht zahlen? -/
  knapp : Wertung

inductive BlattWehr where
  | titel
  | verzicht
  | klage
  | davor
  | beschwerde
  | knapp
  | nachfragen
  deriving DecidableEq, Repr

def wehrBaum : Baum LageWehr BlattWehr :=
  .fragen2 "titel" "Gibt es kein Urteil oder\nBescheid, steht in der Bewilligung\netwas anderes, oder haben Sie\nes nie bekommen?" LageWehr.titel "NOR40234037" (linkR `rekursfristTage65) .nachfragen
    (.blatt .titel)
    (.fragen2 "verzicht" "Hat der Gläubiger auf die\nExekution verzichtet (auch\nnur für eine Zeit)?" LageWehr.verzicht "NOR40234033" (linkW `klage36) .nachfragen
      (.blatt .verzicht)
      (.fragen2 "bezahlt" "Ist schon bezahlt, erlassen\noder Aufschub gewährt?" LageWehr.bezahlt "NOR40233549" (linkW `einwendung35) .nachfragen
        (.fragen2 "danach" "Geschah das erst, als Sie es\nnicht mehr vorbringen konnten\n(nach der letzten Verhandlung\noder der Einspruchsfrist;\nBescheid, Vergleich: nach ihm)?" LageWehr.danach "NOR40233549" (linkW `einwendung35) .nachfragen (.blatt .klage) (.blatt .davor))
        (.fragen2 "vollzug" "Macht der Vollzieher\neinen Fehler?" LageWehr.vollzug "NOR40233586" (linkR `beschwerde68) .nachfragen
          (.blatt .beschwerde)
          (.fragen2 "knapp" "Können Sie gerade\nnicht zahlen?" LageWehr.knapp "NOR40233791" (linkW `einwendung35) .nachfragen (.blatt .knapp) (.blatt .nachfragen)))))

def BlattWehr.kasten : BlattWehr → Kasten
  | .titel => ⟨"titel-b", "Binnen 14 Tagen ab Zustellung\nder Bewilligung dem Gericht\nschreiben, was fehlt. Der\nVollzug läuft weiter. Titel nie\nbekommen? Vollstreckbarkeit\naufheben lassen.", .ende, "NOR40234037", linkR `rekursfristTage65⟩
  | .verzicht => ⟨"verzicht-b", "Rekurs binnen 14 Tagen ab\nZustellung. Sonst Klage oder\nEinstellung beantragen (ohne\nfeste Frist). Aufschiebung\nbeantragen.", .ende, "NOR40234033", linkW `klage36⟩
  | .klage => ⟨"klage", "Klage beim Gericht, das die\nExekution bewilligt hat (Unter-\nhalt, Arbeit, Amt: andere\nStelle). Alle Gründe zugleich,\nAufschiebung beantragen. Auch\nEinstellung mit Beleg möglich.", .ende, "NOR40233549", linkW `einwendung35⟩
  | .davor => ⟨"davor", "Offen: Läuft noch eine Ein-\nspruchs- oder Rechtsmittel-\nfrist, sofort nützen. Sonst\nnicht aufgeben: mit Belegen\nzum Amtstag.", .ende, "NOR40233549", linkW `einwendung35⟩
  | .beschwerde => ⟨"beschwerde", "Beschwerde beim Exekutions-\ngericht: binnen 14 Tagen ab\nKenntnis vom Vollzug.", .ende, "NOR40233586", linkR `beschwerde68⟩
  | .knapp => ⟨"knapp-b", "Offen: Raten vereinbaren und\nSchuldenberatung. Ein Privat-\nkonkurs kann neue Pfändungen\nfür alte Schulden stoppen.", .ende, "NOR40233791", linkW `einwendung35⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Rechnen Sie mit 14 Tagen\nab Zustellung. Amtstag beim\nBezirksgericht oder\nSchuldenberatung.", .ende, "NOR40234042", linkR `rekursfristTage65⟩

def wehrDiagramm : Diagramm :=
  zeichnen "Gegen die Exekution vorgehen\nUnsicher? Mit 14 Tagen ab Zustellung rechnen." BlattWehr.kasten wehrBaum

/-! ## Vergleich mit dem Modell -/

/-- Eine Lage am Lohn mit nur einer Stelle. -/
def lageL (unterhalt sonder : Bool) : LageLohn := ⟨.ja, .ofBool unterhalt, .ofBool sonder⟩

/-- **Satz:** Die Beträge im Kasten sind die des Modells: die Grundbeträge mit und ohne 13. und 14. Bezug (§ 291a), samt Zuschlag je Person; bis zum Grundbetrag ist nichts pfändbar. -/
theorem lohn_betraege :
    auswerten (lageL false true) lohnBaum = .normalMit ∧ auswerten (lageL false false) lohnBaum = .normalOhne ∧
    grundbetrag richtsatz2026 true 0 = 130800 ∧ grundbetrag richtsatz2027 true 0 = 135100 ∧
    grundbetrag richtsatz2026 false 0 = 152600 ∧ grundbetrag richtsatz2027 false 0 = 157600 ∧
    grundbetrag richtsatz2026 true 1 = 130800 + 26100 ∧ grundbetrag richtsatz2027 true 1 = 135100 + 27000 ∧
    grundbetrag richtsatz2026 false 1 = 152600 + 26100 ∧ grundbetrag richtsatz2027 false 1 = 157600 + 27000 ∧
    grundbetrag richtsatz2026 true 6 = grundbetrag richtsatz2026 true 5 ∧
    pfaendbar .monat richtsatz2026 true 0 130800 = 0 ∧ pfaendbar .monat richtsatz2027 false 0 157600 = 0 := by
  decide

/-- **Satz:** Bei Exekution wegen Unterhalt bleiben die im Kasten genannten 75 %; die Personen, die selbst pfänden, zählen nicht (§ 291b Abs 2). -/
theorem unterhalt_betraege :
    auswerten (lageL true true) lohnBaum = .unterhalt ∧ auswerten (lageL true false) lohnBaum = .unterhalt ∧
    freibetrag291b .monat richtsatz2026 true 0 0 130800 = 98100 ∧ freibetrag291b .monat richtsatz2027 true 0 0 135100 = 101325 ∧
    freibetrag291b .monat richtsatz2026 false 0 0 152600 = 114450 ∧ freibetrag291b .monat richtsatz2027 false 0 0 157600 = 118200 ∧
    freibetrag291b .monat richtsatz2026 true 1 1 130800 = 98100 := by
  decide

/-- **Satz:** Die Beihilfe-Äste passen zu § 290: die im Kasten und auf der Seite genannten Leistungen (Z 1, 2, 3, 8, 9, 10, 11) sind unpfändbar, außer die Schuld ist der Zweck der Leistung. -/
theorem beihilfe_wie_modell (bezug unterhalt : Bool) :
    (∀ l ∈ [Forderungen289.Leistung290.z9, .z8, .z2 false, .z1 true, .z3 false, .z10 false, .z11],
      Forderungen289.unpfaendbar290 l ⟨false, bezug, unterhalt⟩ = .besteht ∧ Forderungen289.unpfaendbar290 l ⟨true, bezug, unterhalt⟩ = .ausgeschlossen) ∧
    auswerten ⟨.nein, .nein, .ja, .nein⟩ kontoBaum = .unpfaendbar ∧
    auswerten ⟨.nein, .nein, .ja, .ja⟩ kontoBaum = .zweckSchuld := by
  cases bezug <;> cases unterhalt <;> decide

/-- **Satz:** Die 14 Tage der Bank (§ 292i Abs 2): am 13. Tag nach der Zustellung darf sie noch nicht zahlen, am 15. sagt der Absatz nichts mehr dagegen; der Baum führt bei geschütztem Geld zum Antrag. -/
theorem konto_wie_modell :
    auswerten ⟨.ja, .ja, .nein, .nein⟩ kontoBaum = .kontoAntrag ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ kontoBaum = .kontoSonst ∧
    Kontenschutz292i.leistung292i true (kt 2027 3 1) (kt 2027 3 14) = .ausgeschlossen ∧
    Kontenschutz292i.leistung292i true (kt 2027 3 1) (kt 2027 3 16) = .nichtGeregelt := by
  decide +kernel

/-- Die Antworten, die aus den Angaben einer Sache des Modells folgen: Der Ehering, die Briefe, das Familienbild und die Reliquie sind ‚besonders‘, Beruf, Behinderung, Schule und Haustier nach den Wertungen der Sache; Nahrung, Futter und Nutztiere ‚Vorrat‘. Die Haushaltsfrage kommt bei Haushaltsgegenständen aus der Sache, sonst beantwortet sie `haushalt`. -/
def lageSache (s : Unpfaendbar250.Sache250) (haushalt : Wertung) : LageSachen :=
  match s with
  | .beruf e f => ⟨.nein, Wertung.und e f, .nein, haushalt⟩
  | .rohmaterial e g w => ⟨.nein, if g && decide (w ≤ 75000) then e else .nein, .nein, haushalt⟩
  | .haustier z b => ⟨.nein, if z then .nein else b, .nein, haushalt⟩
  | .berufsvorbereitung w | .lernbehelf w | .hilfsmittel w | .apotheke w => ⟨.nein, w, .nein, haushalt⟩
  | .familienbild | .schrift | .ehering | .reliquie => ⟨.nein, .ja, .nein, haushalt⟩
  | .gottesdienst a v => ⟨.nein, if a then v else .nein, .nein, haushalt⟩
  | .nahrung w | .futter w => ⟨.nein, .nein, w, haushalt⟩
  | .nutztiere wahl e => ⟨.nein, .nein,
      if Unpfaendbar250.wahlGedeckt250 .gleicheArt wahl && Unpfaendbar250.wahlGedeckt250 .gemischt wahl then e
      else if Unpfaendbar250.wahlGedeckt250 .gleicheArt wahl || Unpfaendbar250.wahlGedeckt250 .gemischt wahl then .offen else .nein, haushalt⟩
  | .gebrauch b m => ⟨.nein, .nein, .nein, Wertung.oder b m⟩
  | .rahmen | .fassung | .sonstige => ⟨.nein, .nein, .nein, haushalt⟩

/-- **Satz:** Für jede Sache des Modells (§§ 250, 251) gilt: Bejaht das Modell die Unpfändbarkeit, führt der Baum mit den Antworten aus der Sache zu ‚unpfändbar‘, gleich wie die Haushaltsfrage beantwortet wird. -/
theorem sachen_unpfaendbar (x : Unpfaendbar250.Sache250) (h : Wertung) (hx : Unpfaendbar250.unpfaendbar250 x = .besteht) :
    auswerten (lageSache x h) sachenBaum = .schutz ∨ auswerten (lageSache x h) sachenBaum = .vorratsSchutz := by
  cases x with
  | gebrauch b m => cases b <;> cases m <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | beruf e f => cases e <;> cases f <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | rohmaterial e g w =>
    by_cases hw : w ≤ 75000
    · cases e <;> cases g <;> simp only [lageSache, Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hw, decide_true, Bool.and_true, Bool.not_true, Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at hx ⊢ <;>
        first | exact absurd hx (by decide) | (cases h <;> decide)
    · cases e <;> cases g <;> simp only [lageSache, Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hw, decide_false, Bool.and_false, Bool.not_true, Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at hx ⊢ <;>
        first | exact absurd hx (by decide) | (cases h <;> decide)
  | haustier z b => cases z <;> cases b <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | nahrung w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | futter w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | nutztiere wahl e =>
    cases hg : Unpfaendbar250.wahlGedeckt250 .gleicheArt wahl <;> cases hm : Unpfaendbar250.wahlGedeckt250 .gemischt wahl <;> cases e <;>
      simp [Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hg, hm] at hx <;>
      first | exact absurd hx (by decide) | (simp only [lageSache, hg, hm, Bool.and_self, ite_true]; cases h <;> decide)
  | berufsvorbereitung w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | lernbehelf w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | apotheke w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | hilfsmittel w => cases w <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | gottesdienst an v => cases an <;> cases v <;> first | exact absurd hx (by decide) | (cases h <;> decide)
  | familienbild => cases h <;> decide
  | rahmen => exact absurd hx (by decide)
  | schrift => cases h <;> decide
  | ehering => cases h <;> decide
  | reliquie => cases h <;> decide
  | fassung => exact absurd hx (by decide)
  | sonstige => exact absurd hx (by decide)

/-- **Satz:** Umgekehrt: Bejaht das Modell sie nicht und gehört die Sache auch nicht zum bescheidenen Haushalt, sagt der Baum nie ‚unpfändbar‘. -/
theorem sachen_sonst (x : Unpfaendbar250.Sache250) (hx : Unpfaendbar250.unpfaendbar250 x ≠ .besteht) :
    auswerten (lageSache x .nein) sachenBaum ≠ .schutz ∧ auswerten (lageSache x .nein) sachenBaum ≠ .vorratsSchutz := by
  cases x with
  | gebrauch b m => cases b <;> cases m <;> first | decide | exact absurd (by decide) hx
  | beruf e f => cases e <;> cases f <;> first | decide | exact absurd (by decide) hx
  | rohmaterial e g w =>
    by_cases hw : w ≤ 75000
    · cases e <;> cases g <;> simp only [lageSache, Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hw, decide_true, Bool.and_true, Bool.not_true, Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at hx ⊢ <;> first | decide | exact absurd (by decide) hx
    · cases e <;> cases g <;> simp only [lageSache, Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hw, decide_false, Bool.and_false, Bool.not_true, Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at hx ⊢ <;> first | decide | exact absurd (by decide) hx
  | haustier z b => cases z <;> cases b <;> first | decide | exact absurd (by decide) hx
  | nahrung w => cases w <;> first | decide | exact absurd (by decide) hx
  | futter w => cases w <;> first | decide | exact absurd (by decide) hx
  | nutztiere wahl e =>
    cases hg : Unpfaendbar250.wahlGedeckt250 .gleicheArt wahl <;> cases hm : Unpfaendbar250.wahlGedeckt250 .gemischt wahl <;> cases e <;>
      simp [Unpfaendbar250.unpfaendbar250, Unpfaendbar250.unpfaendbarNach250, hg, hm] at hx <;>
      simp only [lageSache, hg, hm, Bool.and_self, Bool.and_true, Bool.and_false, Bool.or_self, Bool.or_true, Bool.or_false, Bool.false_eq_true, ite_true, ite_false] <;>
      first | decide | exact absurd (by decide) hx
  | berufsvorbereitung w => cases w <;> first | decide | exact absurd (by decide) hx
  | lernbehelf w => cases w <;> first | decide | exact absurd (by decide) hx
  | apotheke w => cases w <;> first | decide | exact absurd (by decide) hx
  | hilfsmittel w => cases w <;> first | decide | exact absurd (by decide) hx
  | gottesdienst an v => cases an <;> cases v <;> first | decide | exact absurd (by decide) hx
  | familienbild => exact absurd (by decide) hx
  | rahmen => decide
  | schrift => exact absurd (by decide) hx
  | ehering => exact absurd (by decide) hx
  | reliquie => exact absurd (by decide) hx
  | fassung => decide
  | sonstige => decide

/-- **Satz:** Eine dritte Person, die ein Recht am Gegenstand behauptet, kann klagen (§ 37), und der Baum führt dorthin, sobald die Sache fremd ist. -/
theorem dritter_wie_modell (v : LageSachen) (h : v.fremd = .ja) :
    auswerten v sachenBaum = .dritter ∧ Einwendungen35.widerspruch37 .wortlaut true true .gegenstand .rechtAmGegenstand .ja = .besteht := by
  refine ⟨?_, by decide⟩
  simp [sachenBaum, auswerten, Baum.fragen2, Frage.janein, drei, stelle, h]

/-- **Satz:** Die Fristen der Gegenwehr: Rekurs und Einspruch 14 Tage (§ 65 mit § 521 ZPO, § 54c), Vollzugsbeschwerde mit demselben Fristende wie der Einspruch (§ 68); Oppositionsklage nur für Tatsachen nach dem maßgeblichen Zeitpunkt (§ 35 Abs 1); der Verzicht hat einen eigenen Ast. -/
theorem wehr_fristen :
    Rekurs65.rekursfristTage65 .wortlaut .anderer = 14 ∧ Rekurs65.rekursfristTage65 .rechtsprechung .anderer = 14 ∧
    (∀ k z, Bewilligungsverfahren54b.einspruchsfristEnde54c k z = Fristart78.ende78 .verfahren k (z.val.toTag + 14)) ∧
    (∀ k z e, z.val.toTag ≤ e.val.toTag →
      Rekurs65.rechtzeitig68 k z e = some ((Bewilligungsverfahren54b.einspruchsfristEnde54c k z).rechtzeitig e.val.toTag)) ∧
    auswerten ⟨.nein, .nein, .ja, .ja, .nein, .nein⟩ wehrBaum = .klage ∧ auswerten ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ wehrBaum = .davor ∧
    auswerten ⟨.nein, .ja, .ja, .nein, .nein, .nein⟩ wehrBaum = .verzicht ∧
    Einwendungen35.nachTag35 (kt 2027 3 1) (kt 2027 3 2) = .ja ∧ Einwendungen35.nachTag35 (kt 2027 3 2) (kt 2027 3 1) = .nein := by
  refine ⟨by decide, by decide, fun _ _ => rfl, ?_, by decide, by decide, by decide, by decide +kernel, by decide +kernel⟩
  intro k z e hz
  simp only [Rekurs65.rechtzeitig68, show ¬ e.val.toTag < z.val.toTag from Nat.not_lt.mpr hz, ↓reduceIte]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem pfaendung_jedes_blatt :
    [(⟨.ja, .nein, .ja⟩ : LageLohn), ⟨.ja, .nein, .nein⟩, ⟨.ja, .ja, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · lohnBaum) =
      [.normalMit, .normalOhne, .unterhalt, .mehrere, .nachfragen] ∧
    [(⟨.ja, .ja, .nein, .nein⟩ : LageKonto), ⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .ja, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · kontoBaum) =
      [.kontoAntrag, .kontoSonst, .unpfaendbar, .zweckSchuld, .nichtsVon, .nachfragen] ∧
    [(⟨.ja, .nein, .nein, .nein⟩ : LageSachen), ⟨.nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .ja, .ja, .nein⟩].map (auswerten · sachenBaum) =
      [.dritter, .schutz, .vorratsSchutz, .schutz, .sonst, .nachfragen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ : LageWehr), ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · wehrBaum) =
      [.titel, .verzicht, .klage, .davor, .beschwerde, .knapp, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnung -/

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt. -/
theorem pfaendung_wohlgeformt :
    lohnDiagramm.Wohlgeformt ∧ kontoDiagramm.Wohlgeformt ∧ sachenDiagramm.Wohlgeformt ∧ wehrDiagramm.Wohlgeformt ∧
    alleKnotenVerlinkt lohnDiagramm = true ∧ alleKnotenVerlinkt kontoDiagramm = true ∧ alleKnotenVerlinkt sachenDiagramm = true ∧ alleKnotenVerlinkt wehrDiagramm = true := by
  decide +kernel

/-- **Satz:** Jedes Bild beginnt bei seiner ersten Frage. -/
theorem pfaendung_anfang :
    (lohnDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["stelle"] ∧
    (kontoDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["konto"] ∧
    (sachenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["fremd"] ∧
    (wehrDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["titel"] := by
  decide +kernel

/-- **Satz:** Kein ‚Offen‘-Kasten liegt nur hinter nicht gezeichneten Pfeilen. -/
theorem pfaendung_offene_gezeichnet :
    offeneGezeichnet BlattLohn.kasten [lohnBaum] = true ∧ offeneGezeichnet BlattKonto.kasten [kontoBaum] = true ∧
    offeneGezeichnet BlattSachen.kasten [sachenBaum] = true ∧ offeneGezeichnet BlattWehr.kasten [wehrBaum] = true := by
  decide +kernel

end AustrianLawLean.EO.DiagrammPfaendung
