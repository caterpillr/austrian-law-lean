import AustrianLawLean.LAG.Gefahrenverhuetung
import AustrianLawLean.LAG.Sicherheitsvertrauen
import AustrianLawLean.LAG.Unterweisung
import AustrianLawLean.LAG.Arbeitsstaetten
import AustrianLawLean.LAG.Arbeitsvorgaenge
import AustrianLawLean.LAG.Gesundheitsueberwachung
import AustrianLawLean.LAG.Praeventivdienste

/-!
# Fragen: Landarbeit, Sicherheit und Gesundheitsschutz

Beispielfragen an die Module `LAG/` zu den §§ 185 bis 255 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitSicherheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Allein und draußen -/

/-- **Frage:** Ich soll auf einem Betrieb in Österreich ganz allein in einem abgelegenen Waldstück Bäume aufarbeiten. Niemand schaut nach mir. Darf der Betrieb das verlangen?
    **Antwort:** Nein. An abgelegenen und an besonders unfallgefährlichen Arbeitsplätzen darf jemand nur allein arbeiten, wenn eine wirksame Überwachung sichergestellt ist (§ 232 Abs 5 LAG). -/
theorem frage_allein_im_wald :
    Arbeitsvorgaenge.alleinarbeitErlaubt false true false = .nein := by decide

/-- **Frage:** Wir arbeiten in Österreich den ganzen Tag auf Feldern außerhalb des Hofs. Muss der Betrieb dort nach dem Landarbeitsgesetz Toiletten und Aufenthaltsräume wie am Hof bereitstellen?
    **Antwort:** Nein. Auf Felder, Wälder und sonstige Flächen außerhalb der verbauten Fläche sind die Regeln über Sanitär- und Aufenthaltsräume nicht anzuwenden (§ 202 Abs 2 LAG). Der Grundsatz der Ersten Hilfe gilt auch dort. -/
theorem frage_toiletten_am_feld :
    Arbeitsstaetten.gilt .feldWaldOderAuswaerts .sanitaerSozial = false ∧ Arbeitsstaetten.gilt .gebaeude .sanitaerSozial = true ∧
      Arbeitsstaetten.gilt .feldWaldOderAuswaerts .ersteHilfeGrundsatz = true := by decide

/-- **Frage:** Wir sind zwei Beschäftigte auf einem Hof in Österreich und müssen bei der Arbeit Schutzkleidung tragen. Muss der Betrieb uns in der Arbeitsstätte am Hof einen Umkleideraum stellen?
    **Antwort:** Ja. Wer besondere Arbeits- oder Schutzkleidung tragen muss, bekommt einen Umkleideraum, auch bei nur zwei Personen (§ 211 Abs 4 LAG). -/
theorem frage_umkleide_zwei_personen :
    Arbeitsstaetten.umkleideraumNoetig true false 2 = .ja ∧ Arbeitsstaetten.gilt .gebaeude .sanitaerSozial = true := by decide

/-! ## Schutz und Vertretung -/

/-- **Frage:** Unser Gartenbaubetrieb in Österreich beschäftigt dauernd genau zehn Personen. Brauchen wir eine Sicherheitsvertrauensperson?
    **Antwort:** Ja. Ab zehn dauernd Beschäftigten ist mindestens eine zu bestellen (§ 193 Abs 1 LAG). In anderen Betrieben gilt das erst ab mehr als zehn. -/
theorem frage_zehn_beschaeftigte :
    Sicherheitsvertrauen.mindestzahl 10 = 1 ∧ AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen.pflicht ⟨10, true⟩ = false := by decide

/-- **Frage:** Auf unserem Hof in Österreich hätte ein umstürzender Baum fast jemanden erschlagen. Das wurde dem Chef sofort gemeldet, verletzt wurde niemand. Muss das aufgezeichnet werden?
    **Antwort:** Ja. Gemeldete Ereignisse, die beinahe zu einem tödlichen oder schweren Arbeitsunfall geführt hätten, sind aufzuzeichnen (§ 199 Abs 1 Z 3 LAG). Die Aufzeichnungen bleiben mindestens fünf Jahre. -/
theorem frage_beinaheunfall :
    Unterweisung.aufzeichnen (.beinahe .ja true) = .ja ∧ Unterweisung.nochAufheben ⟨2027, 3, 1⟩ ⟨2031, 3, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Für die Arbeit auf unserem Hof in Österreich reicht der Schutz ohne Schutzausrüstung nicht aus. Muss ich die nötige Ausrüstung selbst bezahlen?
    **Antwort:** Nein. Wird ein ausreichender Schutz sonst nicht erreicht, muss der Betrieb die notwendige und geeignete Schutzausrüstung kostenlos zur Verfügung stellen (§ 237 Abs 1 LAG). -/
theorem frage_ausruestung_selbst_zahlen :
    Arbeitsvorgaenge.schutzausruestungKostenlos .nein .ja = .ja := by decide

/-! ## Fachkenntnisse und Untersuchungen -/

/-- **Frage:** Ich fahre seit sechs Jahren auf einem Hof in Österreich den Hubstapler, habe aber keinen Kurs gemacht. Mein Chef stellt mir eine Bescheinigung über diese Zeit aus. Reicht das als Nachweis der Fachkenntnisse?
    **Antwort:** Ja. Eine Bescheinigung des Arbeitgebers über mindestens fünf Jahre einschlägige Verwendung genügt (§ 238 Abs 2 LAG). Für Sprengarbeiten genügt sie nicht. -/
theorem frage_stapler_ohne_kurs :
    Arbeitsvorgaenge.nachweisErbracht .kranStaplerTauchenUsw false 6 = true ∧ Arbeitsvorgaenge.nachweisErbracht .sprengen false 6 = false := by decide

/-- **Frage:** Ich arbeite auf einem Hof in Österreich bei einer Tätigkeit mit gesundheitsgefährdendem Lärm. Muss mein Gehör untersucht werden, bevor ich anfange?
    **Antwort:** Ja. Für Tätigkeiten mit gesundheitsgefährdender Lärmeinwirkung sind eine Untersuchung der Hörfähigkeit vor der Aufnahme und Folgeuntersuchungen vorgeschrieben (§ 240 Abs 2 LAG). -/
theorem frage_hoeruntersuchung :
    Gesundheitsueberwachung.untersuchungPflicht .laerm = .ja ∧
      Gesundheitsueberwachung.beschaeftigungZulaessig false false false false false = false := by decide

/-! ## Präventivdienste -/

/-- **Frage:** Auf unserem Familienhof in Österreich arbeiten nur Angehörige, die nach § 2 Abs 3 zu den familieneigenen Arbeitskräften zählen. Müssen wir Sicherheitsfachkräfte bestellen?
    **Antwort:** Nein. Ohne sonstige Arbeitnehmer gelten die §§ 242 bis 255 LAG für sie nicht (§ 2 Abs 4). Sobald auch andere Arbeitnehmerinnen oder Arbeitnehmer beschäftigt sind, ist das anders. -/
theorem frage_familienhof_fachkraft :
    Praeventivdienste.praeventivdienstNoetig true false = false ∧ Praeventivdienste.praeventivdienstNoetig true true = true := by decide

/-- **Frage:** In der Ernte sind auf unserem Hof in Österreich vorhersehbar an 45 Tagen mehr als 75 Leute beschäftigt, im Jahresschnitt sind es 40. Gelten für uns noch die Regeln für kleine Arbeitsstätten mit Begehungen?
    **Antwort:** Ja. Bis 60 solche Tage und bis 50 Personen im Durchschnitt gelten die Regeln für Arbeitsstätten bis 50 (§ 245 Abs 3 LAG). In anderen Betrieben liegt die Grenze bei 30 Tagen. -/
theorem frage_ernte_begehungen :
    Praeventivdienste.bisZu50 ⟨90, some (40, 45), false⟩ = true ∧
      AustrianLawLean.ASchG.Praeventivdienste.bisZu50 { regelmaessig := 90, wechselnd := some (40, 45) } = false := by decide

/-- **Frage:** In unserer Arbeitsstätte in Österreich sind 60 Vollzeitkräfte beschäftigt, keine davon im Büro. Zwei arbeiten viel in der Nacht. Bekommen wir dafür nach dem Landarbeitsgesetz mehr Präventionszeit vorgeschrieben?
    **Antwort:** Nein. Das Landarbeitsgesetz rechnet die Präventionszeit nach Köpfen an Büro- und sonstigen Arbeitsplätzen, ohne Zuschlag für Nachtarbeit (§ 254 Abs 2 LAG). Hier sind es 90 Stunden im Jahr. Für andere Betriebe gibt es einen Zuschlag ab 50 Nächten im Jahr. -/
theorem frage_nachtarbeit_praeventionszeit :
    Praeventivdienste.praeventionszeitStunden 0 6000 = 90 ∧ AustrianLawLean.ASchG.Praeventivdienste.praeventionszeit ⟨0, 6000, 2⟩ = 910 := by decide

/-- **Frage:** Unsere Leiharbeitskraft hilft in Österreich fünf Tage bei derselben Arbeit, die sie auch beim Überlasser macht, ohne andere Gefahren. Dürfen die besonderen Informationen zur Überlassung entfallen?
    **Antwort:** Ja. Bei gleicher Tätigkeit, ohne unterschiedliche Gefahren und höchstens einer Woche können die Pflichten nach § 192 Abs 1 bis 3 entfallen (§ 192 Abs 4 LAG). Für andere Betriebe nennt § 9 ASchG diese Ausnahme nicht. -/
theorem frage_kurze_ueberlassung :
    Gefahrenverhuetung.ueberlassungsPflichtenDuerfenEntfallen true .nein 5 = .ja ∧ Gefahrenverhuetung.ueberlassungsPflichtenDuerfenEntfallen true .nein 8 = .nein := by decide

end AustrianLawLean.Fragen.LandarbeitSicherheit
