import AustrianLawLean.VbgFischG.Erlaubnis
import AustrianLawLean.VbgFischG.Bewirtschaftung
import AustrianLawLean.VbgFischG.Aufseher
import AustrianLawLean.VbgFischG.Verfahren

/-!
# Fragen: Fischen in Vorarlberg

Beispielfragen an `VbgFischG.Erlaubnis`, `VbgFischG.Bewirtschaftung`, `VbgFischG.Aufseher` und `VbgFischG.Verfahren`. Die Antworten
gelten im Modell (siehe Dateiköpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiVorarlberg

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgFischG

/-- **Frage:** In Vorarlberg führt der Weg zum Bach nur über eine eingezäunte Wiese. Sie haben eine Erlaubnis zum Fischen. Dürfen Sie
einfach darüber gehen?
**Antwort:** Nein. Ein eingefriedetes Grundstück darf erst nach Verständigung des Eigentümers betreten werden (§ 23 Abs 3); mit
Verständigung ja, wenn es keinen jedermann zugänglichen Weg oder nur einen unzumutbar langen Umweg gibt, und nur schonend und im
notwendigen Ausmaß. Verweigert der Eigentümer, entscheidet die Behörde (§ 23 Abs 4). -/
theorem frage_eingezaeunte_wiese :
    Erlaubnis.inanspruchnahme ⟨2026, 6, 1⟩ .fischfangberechtigte .betreten { Erlaubnis.musterLage with eingefriedet := true } = some nein ∧
    Erlaubnis.inanspruchnahme ⟨2026, 6, 1⟩ .fischfangberechtigte .betreten
      { Erlaubnis.musterLage with eingefriedet := true, verstaendigt := true } = some ja := by decide

/-- **Frage:** Dürfen Sie in Vorarlberg zum Fischen auch mit dem Auto über das fremde Feld zum Wasser fahren?
**Antwort:** Nein, nicht nach dem Fischereigesetz: Es gibt Fischfangberechtigten nur das Betreten, das Befahren nur dem Bewirtschafter
des Reviers (§ 23 Abs 1 und 2). Mit Zustimmung des Eigentümers kann anderes gelten. -/
theorem frage_mit_dem_auto :
    Erlaubnis.inanspruchnahme ⟨2026, 6, 1⟩ .fischfangberechtigte .befahren Erlaubnis.musterLage = none ∧
    Erlaubnis.inanspruchnahme ⟨2026, 6, 1⟩ .bewirtschafter .befahren Erlaubnis.musterLage = some ja := by decide

/-- **Frage:** Sie haben in Vorarlberg eine Jahreserlaubnis ohne Lichtbild und ohne Begleitvermerk. Reicht sie allein beim Kontrollieren?
**Antwort:** Nein. Dazu kommen ein amtlicher Lichtbildausweis und der Fischerausweis (§ 12 Abs 5). -/
theorem frage_nur_die_erlaubnis :
    Erlaubnis.mussMitfuehren ⟨2026, 6, 1⟩ .lichtbildausweis false false false 365 = some ja ∧
    Erlaubnis.mussMitfuehren ⟨2026, 6, 1⟩ .fischerausweis false false false 365 = some ja ∧
    Erlaubnis.mussMitfuehren ⟨2026, 6, 1⟩ .fischerausweis false false false 7 = some nein := by decide

/-- **Frage:** Sie bewirtschaften in Vorarlberg ein Fischereirevier und haben eine Bewilligung. Dürfen Sie Regenbogenforellen in einen
Bach einsetzen, in dem die Bachforelle ihren natürlichen Lebensraum hat?
**Antwort:** Nein. § 16 Abs 3 verbietet das ohne Ausnahme. -/
theorem frage_regenbogenforelle : Bewirtschaftung.darfAussetzen ⟨2026, 6, 1⟩ Bewirtschaftung.mitBewilligung = some nein := by decide

/-- **Frage:** Sie lassen in Ihrem Vorarlberger Gewässer gar nicht fischen. Bewirtschaften Sie es trotzdem nachhaltig?
**Antwort:** Ja, soweit keine besonderen Verhältnisse Maßnahmen erfordern (§ 17 Abs 1). Erfordern sie welche, nein, solange auch der
Bestand nicht passt. -/
theorem frage_gar_nicht_fischen :
    Bewirtschaftung.nachhaltig nein ja nein = ja ∧ Bewirtschaftung.nachhaltig nein ja ja = nein := by decide

/-- **Frage:** Ein Vorarlberger Fischereiaufseher will Ihren Rucksack und Ihr Auto durchsuchen. Darf er auch Sie selbst abtasten?
**Antwort:** Nein. § 22 Abs 3 lit c nennt mitgeführte Geräte, Behältnisse und Transportmittel, nicht die Person; das Auto und den
Rucksack darf er bei einer angehaltenen Person durchsuchen. -/
theorem frage_aufseher_durchsuchung :
    Aufseher.darfDurchsuchen ⟨2026, 6, 1⟩ true Aufseher.musterAngler .koerper true = some nein ∧
    Aufseher.darfDurchsuchen ⟨2026, 6, 1⟩ true Aufseher.musterAngler .behaeltnis true = some ja ∧
    Aufseher.darfDurchsuchen ⟨2026, 6, 1⟩ true Aufseher.musterAngler .transportmittel true = some ja := by decide

/-- **Frage:** Ihr Vorarlberger Fischerausweis wurde 2018 ausgestellt. Müssen Sie die Eignung neu nachweisen?
**Antwort:** Nein, wenn er nicht entzogen wurde, kein abgelaufener Jugendausweis ist und Sie die Eignung damals nach dem früheren § 13
Abs 3 nachgewiesen haben (§ 32b Abs 2). -/
theorem frage_alter_ausweis : Erlaubnis.altausweisGiltAlsNachweis ⟨2018, 4, 1⟩ true false false = some true := by decide

/-- **Frage:** Eine Vorarlberger Behörde lässt mit Bescheid eine nach der FFH-Richtlinie geschützte Fischart fangen und stellt den
Bescheid am 1. Juni 2026 ins Internet. Sie vertreten eine anerkannte Umweltorganisation: Können Sie noch am 13. Juli Beschwerde
erheben?
**Antwort:** Ja. Der Bescheid gilt zwei Wochen nach Beginn der Veröffentlichung als zugestellt, von da läuft die vierwöchige Frist bis
13. Juli (§ 29b Abs 2, § 7 Abs 4 VwGVG). Rügen können Sie nur die Verletzung unionsrechtlich bedingter Umweltschutzvorschriften
(§ 29b Abs 1). -/
theorem frage_beschwerde_umweltorganisation :
    Verfahren.beschwerdeberechtigt ⟨2026, 6, 1⟩ true (.ausnahme15 true) = some true ∧
    Verfahren.beschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 6, 1⟩ =
      some (AustrianLawLean.Grundlagen.Datum.toTag ⟨2026, 7, 13⟩) := by decide +kernel

/-- **Frage:** Sie verpachten in Vorarlberg ein Fischereirevier bis 31. März 2030 und wollen es neu abgrenzen lassen, der Pächter stimmt
nicht zu. Kann die Änderung schon 2027 wirken?
**Antwort:** Nein. Sie darf erst nach Ende des Pachtverhältnisses wirksam werden (§ 7 Abs 4). Ab 1. April 2030 steht § 7 Abs 4 nicht
mehr entgegen. -/
theorem frage_revieraenderung_bei_pacht :
    Bewirtschaftung.aenderungWirksamAm ⟨2027, 1, 1⟩ [⟨2030, 3, 31⟩] = some nein ∧
    Bewirtschaftung.aenderungWirksamAm ⟨2030, 4, 1⟩ [⟨2030, 3, 31⟩] = some ja := by decide

end AustrianLawLean.Fragen.FischereiVorarlberg
