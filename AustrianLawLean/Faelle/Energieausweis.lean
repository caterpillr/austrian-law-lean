import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Anwendung
import AustrianLawLean.EAVG.Vorlage
import AustrianLawLean.EAVG.Anzeige
import AustrianLawLean.EAVG.Strafe
import AustrianLawLean.EAVG.Rechtsfolge
import AustrianLawLean.EWG.Begriffe
import AustrianLawLean.EWG.Fernwaerme
import AustrianLawLean.EWG.Verbot

/-!
# Fall: Wohnungsverkauf mit altem Energieausweis und Neubau mit Gasheizung

**Fiktiver Fall.** Alle Personen, Unternehmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

**Teil 1: Der Verkauf.** Karin verkauft ihre Eigentumswohnung in Linz (die Wohnung ist ein Nutzungsobjekt in einem Mehrparteienhaus,
keine Ausnahme des § 5 EAVG trifft zu). Ihre Maklerin stellt am 2. September 2026 ein Inserat auf einer Plattform ein, ohne
Energiekennzahlen. Die Maklerin hatte Karin vorher auf die Pflicht zur Angabe hingewiesen und sie aufgefordert, die Werte zu nennen oder
einen Energieausweis einzuholen; Karin hat nichts geliefert. Ihr Energieausweis wurde am 15. September 2016 nach der Richtlinie 2010/31/EU
ausgestellt und betrifft die Wohnung selbst. Karin legt ihn dem Käufer Jonas am 10. Oktober 2026 vor; Jonas gibt seine
Vertragserklärung am 20. Oktober 2026 ab, der Kaufvertrag kommt am 27. Oktober 2026 zustande. Karin händigt nie einen Ausweis aus. Jonas
fordert ihn auf; am 15. November 2026 hat er noch nichts. Er holt selbst einen Energieausweis ein (Kosten 480 Euro, angemessen wären 420 Euro)
und begehrt am 5. Februar 2027 Ersatz. Im Kaufvertrag steht außerdem die Klausel ‚Der Käufer verzichtet auf die Vorlage und Aushändigung
eines Energieausweises‘.

**Teil 2: Der Neubau.** Ein Bauträger errichtet in Graz einen Wohnbau mit zwölf Wohnungen. Er will eine zentrale Gasheizung einbauen und hat
die Zulassung dafür am 10. Juni 2025 beantragt. Als Alternative käme der Anschluss an ein Fernwärmenetz in Frage, das drei Gebäude auf drei
Liegenschaften zu 90 Prozent an fremde Abnehmer versorgt, preisgeregelt ist und genug Leistung hat; 82 Prozent der Wärme stammen
aus Erneuerbaren, Abwärme oder hocheffizienter Kraft-Wärme-Kopplung, 70 Prozent nach der Prognose des Netzbetreibers im nächsten Jahr.

Fragen: Nach welcher Fassung des EAVG ist alles zu beurteilen? Genügt das Inserat, wer wird bestraft? War die Vorlage des Ausweises in Ordnung, und
was folgt aus der Vorlage? Bis wann musste Karin den Ausweis aushändigen, und was gilt jetzt? Hat Jonas einen Anspruch auf Ersatz der Kosten, in
welcher Höhe? Ist die Klausel wirksam? Und: Darf der Bauträger die Gasheizung einbauen, ist der Fernwärmeanschluss zulässig?

## Was der Fall zeigt

* **Die neue Fassung gilt (`fassung_neu`):** Inserat am 2. September 2026 und Vertrag am 27. Oktober 2026 liegen nach dem 1. Juli 2026
  (§ 10a Abs 1 EAVG); beide Verträge und Anzeigen sind nach der Fassung BGBl. I Nr. 38/2026 zu beurteilen. Die Pflichten treffen das Geschäft
  (`pflichten_gelten`).
* **Das Inserat ohne Angaben ist eine Übertretung des Verkäufers, die Maklerin ist entschuldigt (`inserat_ohne_angaben`):** Bei einem Ausweis
  nach der Richtlinie 2010/31/EU genügten Heizwärmebedarf und Gesamtenergieeffizienz-Faktor; beides fehlt. Die Maklerin hat aufgeklärt und aufgefordert,
  Karin ist nicht nachgekommen: Der Verstoß der Maklerin ist entschuldigt (§ 9 Abs 1 Satz 2). Karin selbst ist strafbar mit einer
  Geldstrafe bis zu 1 450 Euro.
* **Der Ausweis war bei der Vorlage zu alt (`ausweis_zu_alt`):** Er wurde am 15. September 2016 ausgestellt und war am 15. September 2026 zehn Jahre alt (beim Inserat am 2. September 2026 noch gültig);
  am 10. Oktober 2026 ist er älter. Die Vorlage erfüllt § 4 Abs 1 nicht (§ 9 Abs 2 Z 1 EAVG); weder § 6 noch § 7 Abs 1 gibt
  eine eindeutige Folge, das Gesetz lässt es offen (`folge_offen`).
* **Die Aushändigung war versäumt (`aushaendigung_versaeumt`):** Die 14 Tage nach dem 27. Oktober 2026 endeten am Dienstag, 10. November 2026; am
  15. November 2026 ist die Frist versäumt (zweite Übertretung nach § 9 Abs 2 Z 2).
* **Jonas bekommt 420 Euro (`kostenersatz_jonas`):** Das Begehren am 5. Februar 2027 liegt innerhalb der Frist von drei Jahren (bis 27. Oktober
  2029); ersetzt werden die entstandenen Kosten höchstens in angemessener Höhe, also 420 Euro (§ 7 Abs 2).
* **Die Klausel ist unwirksam (`klausel_unwirksam`):** Sie schließt die Vorlage- und Aushändigungspflicht nach § 4 aus (§ 8 EAVG).
* **Gasheizung im Neubau (`gasheizung_unzulaessig`):** Die zentrale Gasheizung kann mit fossilen Brennstoffen betrieben werden und ist
  für die neue Baulichkeit nach § 3 Abs 1 EWG unzulässig; die Ausnahme für Altfälle greift nicht, weil der Antrag am 10. Juni 2025 nach dem 29. Februar
  2024 liegt. Das EWG nennt keine Strafe; die Rechtsfolge ergibt sich aus dem Vollzug durch die Behörden (§ 4 EWG).
* **Fernwärme (`fernwaerme_82_und_70`):** Mit 82 Prozent ist die Fernwärme qualitätsgesichert, der Anschluss löst kein Verbot aus; mit 70
  Prozent ohne Dekarbonisierungsplan wäre sie es nicht, der Anschluss unzulässig (§ 3 Abs 1 Satz 2 EWG).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: EAVG 2012 § 2 (`NOR40278043`), § 3
(`NOR40278044`), § 4 (`NOR40278045`), § 5 (`NOR40138534`), § 6 (`NOR40138535`), § 7 (`NOR40138536`), § 8 (`NOR40138537`), § 9
(`NOR40278046`), § 10a (`NOR40278049`); EWG § 2 (`NOR40260598`), § 3 (`NOR40260599`), § 4 (`NOR40260600`). Zu den Fristen §§ 902, 903 ABGB.

## Nicht modelliert

* Die Strafbemessung (die Strafe ist „bis zu“ 1 450 Euro, § 9 EAVG), mehrere Übertretungen nebeneinander (§ 22 VStG), die Zuständigkeit und
  Verjährung der Verwaltungsstrafen.
* Die Gewährleistungsfolgen aus der Vorlage eines zu alten Ausweises (§ 922 ABGB) und die Haftung des Ausweiserstellers (§ 6 Satz 2 EAVG).
* Die Landesbauordnungen: Ob und wie dort Heizungen im Neubau geregelt sind und wie ein Verstoß gegen § 3 EWG sanktioniert wird.
* Die 70 Prozent im nächsten Jahr: Das Gesetz sagt nicht, auf welchen Zeitraum das Kriterium von 80 Prozent bezogen wird.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Energieausweis

open Grundlagen
open EAVG
open EWG

/-- Die Feiertage im Fall: keine (das Fristende am 10. November 2026 ist ein Dienstag und kein Feiertag). -/
def keineFeiertage : Datum → Bool := fun _ => false

/-- Der Ausweis von Karin: am 15. September 2016 nach der Richtlinie 2010/31/EU für die Wohnung selbst ausgestellt. -/
def karinsAusweis : Vorlage.Ausweis := { ausgestellt := ⟨2016, 9, 15⟩, herkunft := .rl2010 }

/-- Die neue Fassung gilt für das Inserat am 2. September 2026 und für den Vertrag am 27. Oktober 2026; die Pflichten treffen
    den Verkauf einer Wohnung ohne Ausnahme. -/
theorem fassung_neu :
    Uebergang.fassungAnzeige ⟨2026, 9, 2⟩ = .neu2026 ∧ Uebergang.fassungGeschaeft ⟨2026, 10, 27⟩ = .neu2026 := by
  decide

/-- Die Pflichten des EAVG gelten für den Verkauf der Wohnung. -/
theorem pflichten_gelten :
    Anwendung.geltung .neu2026 .verkauf {} = .pflichtenGelten := by
  decide

/-- Das Inserat ohne jede Angabe ist verletzt (bei einem Ausweis nach 2010/31/EU fehlen Heizwärmebedarf und
    Gesamtenergieeffizienz-Faktor); die Maklerin ist entschuldigt, Karin strafbar bis 145 000 Cent. -/
theorem inserat_ohne_angaben :
    Anzeige.anzeigePruefung ⟨2026, 9, 2⟩ .verkauf {} .elektronisch .rl2010 false {}
      = .verletzt [.heizwaermebedarf, .gesamtenergieeffizienzFaktor] ∧
    Strafe.strafbarkeit .neu2026 .anzeigeOhneAngaben .immobilienmakler .keine
      { aufgeklaert := true, aufgefordert := true } = .entschuldigt ∧
    Strafe.strafbarkeit .neu2026 .anzeigeOhneAngaben .verkaeuferOderBestandgeber .keine
      { aufgeklaert := true, aufgefordert := true } = .strafbar 145000 := by
  decide

/-- Der Ausweis vom 15. September 2016 war am 10. Oktober 2026 zu alt: Die Vorlage verletzt § 4 (Mangel `zuAlt`), die Übertretung nach
    § 9 Abs 2 Z 1 liegt vor. Am 15. September 2026, dem zehnten Jahrestag, wäre er noch gut gewesen (auch beim Inserat am 2. September 2026). -/
theorem ausweis_zu_alt :
    Vorlage.vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩ (some ⟨karinsAusweis, ⟨2026, 10, 10⟩⟩)
      = .verletzt [.zuAlt] ∧
    Strafe.uebertretungVorlage (Vorlage.vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩
      (some ⟨karinsAusweis, ⟨2026, 10, 10⟩⟩)) = some .ausweisNichtRechtzeitigVorgelegt ∧
    Vorlage.hoechstensZehnJahreAlt ⟨2016, 9, 15⟩ ⟨2026, 9, 15⟩ = true ∧
    Vorlage.hoechstensZehnJahreAlt ⟨2016, 9, 15⟩ ⟨2026, 9, 2⟩ = true := by
  decide

/-- Die Folge der Vorlage des zu alten Ausweises lässt das Gesetz offen: § 6 (vorgelegt, aber ohne Altersgrenze) oder § 7 Abs 1
    („entgegen § 4“). -/
theorem folge_offen :
    Rechtsfolge.vorlagefolge .nutzungsobjekt ⟨2026, 10, 20⟩ (some ⟨karinsAusweis, ⟨2026, 10, 10⟩⟩)
      = .offenZuAlterOderUngenuegenderAusweis := by
  decide

set_option maxRecDepth 8192 in
/-- Die Aushändigungsfrist endet am Dienstag, 10. November 2026; am 15. November 2026 ist sie versäumt, die zweite Übertretung
    (§ 9 Abs 2 Z 2) liegt vor. -/
theorem aushaendigung_versaeumt :
    Vorlage.aushaendigungsendeMitFeiertagen keineFeiertage ⟨2026, 10, 27⟩ = ⟨2026, 11, 10⟩ ∧
    Vorlage.aushaendigungsstand keineFeiertage ⟨2026, 10, 27⟩ none ⟨2026, 11, 15⟩ = .versaeumt ∧
    Strafe.uebertretungAushaendigung (Vorlage.aushaendigungsstand keineFeiertage ⟨2026, 10, 27⟩ none ⟨2026, 11, 15⟩)
      = some .ausweisNichtAusgehaendigt := by
  decide

set_option maxRecDepth 8192 in
/-- Jonas bekommt 42 000 Cent (420 Euro): entstanden 48 000, angemessen 42 000; die Frist läuft bis 27. Oktober 2029; ein Begehren am
    28. Oktober 2029 käme zu spät. -/
theorem kostenersatz_jonas :
    Rechtsfolge.kostenersatz .versaeumt true true ⟨2026, 10, 27⟩ ⟨2027, 2, 5⟩ 48000 42000 = .anspruch 42000 ∧
    Rechtsfolge.ersatzfristEnde ⟨2026, 10, 27⟩ = ⟨2029, 10, 27⟩ ∧
    Rechtsfolge.kostenersatz .versaeumt true true ⟨2026, 10, 27⟩ ⟨2029, 10, 28⟩ 48000 42000 = .keinAnspruchFristVersaeumt := by
  decide

/-- Die Klausel, die die Vorlage- und Aushändigungspflicht ausschließt, ist nach § 8 unwirksam. -/
theorem klausel_unwirksam :
    Rechtsfolge.abrede .vorlageUndAushaendigung .ausschliessen = .unwirksam := by
  decide

/-- Die zentrale Gasheizung im Neubau mit Antrag vom 10. Juni 2025 ist nach § 3 Abs 1 EWG unzulässig; mit einem Antrag vom
    15. Jänner 2024 wäre sie ausgenommen, eine Ölheizung auch dann nicht. -/
theorem gasheizung_unzulaessig :
    Verbot.zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .brennstoffAnlage .zentral [.gasfoermigFossil],
                           uebergang := { zulassungBeantragtAm := some ⟨2025, 6, 10⟩ } }
      = .unzulaessig .fossileBrennstoffe ∧
    Verbot.zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .brennstoffAnlage .zentral [.gasfoermigFossil],
                           uebergang := { zulassungBeantragtAm := some ⟨2024, 1, 15⟩ } }
      = .ausnahmeUebergang .litB := by
  decide

/-- Das Fernwärmenetz: Mit 82 Prozent erneuerbarer Energie ist es qualitätsgesichert und der Anschluss unbedenklich, mit 70
    Prozent und ohne Dekarbonisierungsplan nicht (es fehlt die Herkunft), der Anschluss ist unzulässig. -/
theorem fernwaerme_82_und_70 :
    let netz : Fernwaerme.Netz := ⟨3, 3, 90⟩
    let netzAngaben : Fernwaerme.Angaben :=
      { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 82, gesamt := 100 }
    Fernwaerme.bewerte netz netzAngaben = .qualitaetsgesichert ∧
    Fernwaerme.bewerte netz { netzAngaben with erneuerbarOderAbwaerme := 70 }
      = .nichtQualitaetsgesichert [.herkunft] ∧
    Verbot.zulaessigkeit { baulichkeit := .neuesGebaeude,
                           wesen := .fernwaermeAnschluss (Fernwaerme.bewerte netz netzAngaben) }
      = .keinVerbotstatbestand ∧
    Verbot.zulaessigkeit { baulichkeit := .neuesGebaeude,
                           wesen := .fernwaermeAnschluss (Fernwaerme.bewerte netz { netzAngaben with erneuerbarOderAbwaerme := 70 }) }
      = .unzulaessig .nichtQualitaetsgesicherteFernwaerme := by
  decide

end AustrianLawLean.Faelle.Energieausweis
