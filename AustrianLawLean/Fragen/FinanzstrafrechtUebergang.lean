import AustrianLawLean.FinStrG.CovidFristen
import AustrianLawLean.FinStrG.Landesabgaben
import AustrianLawLean.FinStrG.Uebergang
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Fragen: Gemeindeabgaben, alte Fälle und Übergangsregeln im Finanzstrafrecht

Beispielfragen zu §§ 254, 265 und 265a FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtUebergang

open FinStrG
open Grundlagen (Datum)

/-- **Frage:** Meine Firma hat der Gemeinde drei Jahre lang zu wenig Kommunalsteuer erklärt, zusammen 3000 Euro. Kann ich mich selbst anzeigen, und macht das das Finanzamt?
    **Antwort:** Ja, eine Selbstanzeige ist möglich (§ 254 Abs 1 mit § 29 Finanzstrafgesetz). Bringen Sie sie bei der Abgabenbehörde der Gemeinde ein, nicht beim Finanzamt. Legen Sie genau offen, welche Beträge für welche Zeiträume fehlen, und nennen Sie alle Personen, für die sie gelten soll. Zahlen Sie binnen eines Monats ab der Selbstanzeige, weil Sie die Kommunalsteuer selbst berechnen; eine Ratenzahlung kann bewilligt werden, höchstens über zwei Jahre.
    Sie muss kommen, bevor die Gemeinde Sie verfolgt oder die Tat entdeckt hat und Sie das wissen. Haben Sie absichtlich zu wenig erklärt und kommt eine Prüfung, müssen Sie die Selbstanzeige spätestens zu deren Beginn abgeben. Für dieselbe Steuer und denselben Zeitraum geht es nur einmal. Ob nach der Ankündigung einer Prüfung ein Zuschlag dazukommt, ist hier nicht geklärt.
    Sonst droht eine Geldstrafe bis zum Doppelten des Betrags, hier höchstens 6000 Euro, bei Fahrlässigkeit bis zum einfachen Betrag. Für ältere Zeiträume kann die Tat verjährt sein, wenn die Behörde nicht binnen eines Jahres etwas gegen Sie unternommen hat. -/
theorem frage_selbstanzeige_kommunalsteuer :
    Landesabgaben.selbstanzeigeNach29 ⟨2026, 12, 24⟩ .kommunalsteuer = .ja ∧ Landesabgaben.stelleRichtig ⟨2026, 12, 24⟩ .landesabgabenbehoerde = some .ja ∧ Landesabgaben.stelleRichtig ⟨2026, 12, 24⟩ .finanzverwaltungDesBundes = some .nein ∧
    Landesabgaben.verfolgungsfrist ⟨2026, 12, 24⟩ .kommunalsteuer none = some (.monate 12) ∧
    Landesabgaben.hoechststrafeCent (.verkuerzung true 300000) = 600000 ∧ Landesabgaben.hoechststrafeCent (.verkuerzung false 300000) = 300000 := by
  decide

/-- **Frage:** Ich habe am 13. März 2026 die Parkgebühr nicht bezahlt. Im Juni 2027 kommt zum ersten Mal Post von der Behörde, die Strafverfügung ist vom 16. März 2027. Muss ich zahlen?
    **Antwort:** Nein, wenn die Behörde davor nichts gegen Sie unternommen hat: Die erste Verfolgungshandlung muss binnen eines Jahres gesetzt sein, hier bis Montag, 15. März 2027, weil der 13. März ein Samstag ist (§ 31 Abs 1 Verwaltungsstrafgesetz, § 254 Finanzstrafgesetz). Sie müssen sich aber wehren: Erheben Sie binnen zwei Wochen ab der Zustellung Einspruch bei der Behörde und wenden Sie die Verjährung ein, sonst wird die Strafverfügung rechtskräftig.
    Eine Anonymverfügung zählt nicht als Verfolgungshandlung, eine frühere Ladung oder Vernehmung als Beschuldigter schon; lassen Sie sich deshalb den Akt zeigen. -/
theorem frage_parkstrafe_nach_einem_jahr :
    Landesabgaben.verfahrensrecht .landesabgabe = .vstg ∧ Landesabgaben.verfolgungsfrist ⟨2027, 3, 16⟩ .landesabgabe none = some (.monate 12) ∧
    (let p := VStG.Verjaehrung.pruefe (some AVG.Fristen.kalender2026) { abgeschlossen := ⟨2026, 3, 13⟩ } 0
     p [(⟨2027, 3, 16⟩ : Datum).toTag] (⟨2027, 3, 16⟩ : Datum).toTag = .verfolgungsverjaehrt ∧ p [(⟨2027, 3, 15⟩ : Datum).toTag] (⟨2027, 3, 15⟩ : Datum).toTag = .nichtVerjaehrt) ∧
    VStG.Verjaehrung.istVerfolgungshandlung .anonymverfuegung true = false ∧ VStG.Verjaehrung.istVerfolgungshandlung .ladung true = true := by
  decide +kernel

/-- **Frage:** Gegen mich läuft seit 2019 ein Finanzstrafverfahren beim Finanzamt. Ich habe meine Stellungnahme jetzt an das alte Finanzamt mit der alten Adresse geschickt. Gilt sie?
    **Antwort:** Ja. War das Verfahren am 31. Dezember 2020 schon anhängig, dürfen Sie die alte Bezeichnung und die damals kundgemachte Anschrift weiter verwenden (§ 265 Abs 2g Finanzstrafgesetz). Zuständig ist seit 2021 aber das Amt für Betrugsbekämpfung, bei Zollsachen das Zollamt Österreich; schreiben Sie künftig dorthin.
    In einem Verfahren, das erst später begonnen hat, hilft diese Regel nicht. Dann kommt es darauf an, ob das Schreiben rechtzeitig bei der richtigen Behörde einlangt. -/
theorem frage_alte_adresse :
    Uebergang.alteAnschriftWirksam ⟨2026, 12, 24⟩ .ja true = some .ja ∧ Uebergang.alteAnschriftWirksam ⟨2026, 12, 24⟩ .nein true = some .offen := by
  decide

/-- **Frage:** Mein Straferkenntnis der Finanz wurde mir am 17. Februar 2020 zugestellt, meine Beschwerde habe ich am 2. Juni 2020 eingebracht. War das zu spät?
    **Antwort:** Nein. Die Monatsfrist war am 16. März 2020 noch offen und wurde wegen der Pandemie unterbrochen. Sie begann am 1. Mai 2020 neu und endete am 2. Juni, dem Tag nach Pfingstmontag (§ 265a Abs 1 Finanzstrafgesetz). Am 3. Juni wäre es zu spät gewesen. Anders, wenn die Behörde in Ihrem Verfahren eine eigene, kürzere Frist gesetzt hatte.
    Bei einer Zustellung am 14. Februar 2020 hätte es keine Unterbrechung gegeben, die Frist endete dann am 16. März. -/
theorem frage_beschwerde_fruehjahr_2020 :
    let r := CovidFristen.rechtzeitig .beschwerde
    r ⟨2020, 2, 17⟩ none ⟨2020, 6, 2⟩ = .ja ∧ r ⟨2020, 2, 17⟩ none ⟨2020, 6, 3⟩ = .nein ∧ r ⟨2020, 2, 17⟩ (some ⟨2020, 4, 24⟩) ⟨2020, 6, 2⟩ = .nein ∧ r ⟨2020, 2, 14⟩ none ⟨2020, 6, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** Am 12. März 2020 wurde mein Erkenntnis verkündet. Die Beschwerde habe ich am Freitag, 8. Mai 2020 angemeldet. War das rechtzeitig?
    **Antwort:** Offen. Die Woche für die Anmeldung begann „mit 1. Mai 2020“ neu (§ 265a Abs 1 Finanzstrafgesetz). Zählt der 1. Mai als Tag des Ereignisses, endete sie am 8. Mai, so wie es die Pandemiegesetze für andere Verfahren ausdrücklich sagen. Zählt er schon mit, endete sie am 7. Mai. Das Finanzstrafgesetz sagt es nicht, und in den abgefragten Entscheidungen des Obersten Gerichtshofs und des Verwaltungsgerichtshofs ist dazu nichts zu finden; das Bundesfinanzgericht wurde nicht durchsucht.
    Die Anmeldung ist nur nötig, wenn Sie bei der Verhandlung anwesend oder vertreten waren. -/
theorem frage_anmeldung_mai_2020 :
    CovidFristen.rechtzeitig .anmeldung ⟨2020, 3, 12⟩ none ⟨2020, 5, 8⟩ = .offen ∧ CovidFristen.rechtzeitig .anmeldung ⟨2020, 3, 12⟩ none ⟨2020, 5, 7⟩ = .ja ∧ CovidFristen.neuesEnde .anmeldung = ⟨2020, 5, 8⟩ ∧ CovidFristen.neuesEndeStreng .anmeldung = ⟨2020, 5, 7⟩ := by
  decide +kernel

/-- **Frage:** Ich habe 2019 in zwei Betrieben je 100 000 Euro Umsatzsteuer hinterzogen. Damals waren zwei verschiedene Finanzämter zuständig, heute ist es für beide das Amt für Betrugsbekämpfung. Komme ich deshalb vor das Strafgericht?
    **Antwort:** Nein, nicht allein deshalb. Zusammengezählt werden die Beträge nur, wenn dieselbe Behörde zuständig ist, und für Taten vor 2021 zählt dafür das alte Recht (§ 265 Abs 2d Finanzstrafgesetz). Jede Tat für sich liegt unter der Grenze von 150 000 Euro, also entscheidet ein Spruchsenat. Wäre 2020 für beide dasselbe Finanzamt zuständig gewesen, käme die Sache vor das Gericht.
    Ist eine der beiden Taten erst nach 2020 begangen, sagt das Gesetz nicht klar, was gilt. -/
theorem frage_zwei_finanzaemter_2019 :
    let v : Zustaendigkeit.Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let o := fun (taten : List Datum) (ende2020 : Bool) => Zustaendigkeit.organNachRecht ⟨2026, 12, 24⟩ v [v, v] (Zustaendigkeit.dieselbeBehoerde taten true ende2020) false
    o [⟨2019, 3, 15⟩, ⟨2019, 5, 15⟩] false = some .spruchsenatWertbetrag ∧ o [⟨2019, 3, 15⟩, ⟨2019, 5, 15⟩] true = some .gericht ∧ o [⟨2019, 3, 15⟩, ⟨2021, 5, 17⟩] false = none := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtUebergang
