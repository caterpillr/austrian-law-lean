import AustrianLawLean.StmkWFG.Beguenstigte
import AustrianLawLean.StmkWFG.Nutzung
import AustrianLawLean.StmkWFG.Foerderungsarten
import AustrianLawLean.StmkWFG.Sanierung
import AustrianLawLean.StmkWFG.Mietzins

/-!
# Fragen: Wohnbauförderung in der Steiermark

Beispielfragen an die Module zum Steiermärkischen Wohnbauförderungsgesetz 1993 (begünstigte Personen, Vermietung, Förderungsarten,
Sanierung, Mietzins). Die Antworten gelten im Modell (siehe Dateikopf der Module) und zu den genannten Tagen; die Einkommensbeträge sind die
durch Verordnung angepassten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungSteiermark

/-! ## Begünstigte Personen und Jungfamilien -/

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Sie bauen in der Steiermark allein ein Eigenheim und verdienen 49.700 Euro im Jahr, 100 Euro über der Grenze. Ist die Förderung
    damit ganz weg? (Stand 1. März 2026.)
    **Antwort:** Nein. Die Förderung sinkt in Stufen: je 1.310 Euro über der Grenze um 20 Prozentpunkte. Ob schon eine angefangene Stufe zählt,
    ist offen. Sie bekommen also 80 oder 100 Prozent. -/
theorem frage_eigenheim_knapp_drueber :
    hoeheProzent ⟨2026, 3, 1⟩ .eigenheim 4970000 0 = some (80, 100) := by decide

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Sie leben in der Steiermark allein mit Ihrem Kind, verdienen 60.000 Euro und wollen eine Förderung, die nicht für Eigenheim
    oder Ersterwerb ist. Sind Sie über der Einkommensgrenze? (Stand 1. März 2026.)
    **Antwort:** Offen. Das Gesetz erhöht die Grenze für die zweite nahestehende Person im Haushalt um die Hälfte. Zählt Ihr Kind dafür, liegt
    Ihre Grenze bei 74.400 Euro. Zählt erst eine weitere Person, liegt sie bei 49.600 Euro. -/
theorem frage_ein_kind :
    hoeheProzent ⟨2026, 3, 1⟩ .sonstige 6000000 1 = some (0, 100) := by decide

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Sie sind in der Steiermark verheiratet, sind 39 Jahre alt, und Ihre Partnerin ist 34. Sind Sie eine Jungfamilie?
    (Stand 1. Juni 2026.)
    **Antwort:** Ja. Beide sind noch nicht 40 und eine Person ist noch nicht 35. Kinder verlangt das Gesetz bei Ehepaaren nicht. -/
theorem frage_jungfamilie_ehepaar :
    jungfamilie ⟨2026, 6, 1⟩ (.paar ⟨1987, 3, 1⟩ ⟨1992, 3, 1⟩) = some true := by decide +kernel

/-! ## Vermietung -/

open AustrianLawLean.StmkWFG.Nutzung in
/-- **Frage:** Ihre geförderte Wohnung in der Steiermark steht seit acht Monaten leer, weil Sie trotz mehrerer Inserate niemanden finden, der
    begünstigt ist. Die Zustimmung des Landes haben Sie nicht. Dürfen Sie jetzt an jemand anderen vermieten?
    **Antwort:** Nein. Ohne die Zustimmung des Landes dürfen Sie nicht von den Vorgaben abweichen. -/
theorem frage_leerstand_ohne_zustimmung : abgehen ⟨2026, 6, 1⟩ 8 true false 0 = some .nein := by decide

open AustrianLawLean.StmkWFG.Nutzung in
/-- **Frage:** Sie haben eine geförderte Wohnung in der Steiermark als begünstigte Person gemietet. Jetzt verdienen Sie mehr. Verlieren Sie
    deshalb das Recht, sie zu kaufen?
    **Antwort:** Nein. Beim Kauf durch die Mieterin zählt der Zeitpunkt des Mietvertrags. Damals müssen Sie begünstigt gewesen sein. Andere
    Voraussetzungen der Übertragung müssen Sie trotzdem erfüllen. -/
theorem frage_mietkauf_mehr_verdient :
    bewerberEignung ⟨2026, 6, 1⟩ .kaufDurchMieter true false = some true := by decide

/-! ## Förderungsdarlehen und Bürgschaft -/

open AustrianLawLean.StmkWFG.Foerderungsarten in
/-- **Frage:** Kann ein Sanierungsdarlehen des Landes Steiermark über 40 Jahre laufen?
    **Antwort:** Nein. Bei Sanierungen sind höchstens 35 Jahre erlaubt. -/
theorem frage_sanierungsdarlehen_40_jahre : darlehenZulaessig ⟨2026, 6, 1⟩ .sanierung 480 300 0 = some false := by decide

open AustrianLawLean.StmkWFG.Foerderungsarten in
/-- **Frage:** Das Land Steiermark hat für den Wohnungskauf Ihrer Jungfamilie gebürgt. Haftet es für eine Rate, die schon zwei Jahre vor der
    Geltendmachung fällig war?
    **Antwort:** Nein. Bei dieser Bürgschaft zählen nur Rückstände, die nicht länger als ein Jahr zurückliegen. Bei Bürgschaften für Errichtung
    oder Sanierung wären es drei Jahre. -/
theorem frage_alter_rueckstand :
    erfasst .wohnungserwerb ⟨2026, 6, 1⟩ ⟨⟨2024, 6, 1⟩, 50000⟩ = false := by decide +kernel

/-! ## Sanierung und Baubeginn -/

open AustrianLawLean.StmkWFG.Sanierung in
/-- **Frage:** Sie wohnen in der Steiermark in einem Haus mit Baubewilligung aus dem Jahr 2000 und wollen die Fenster tauschen, um Energie zu
    sparen. Ist das Haus für eine Förderung zu jung? (Ansuchen 1. Juni 2026.)
    **Antwort:** Nein. Die Grenze von 30 Jahren gilt nicht für energiesparende und ökologische Maßnahmen. Die übrigen Voraussetzungen müssen
    Sie trotzdem erfüllen. -/
theorem frage_fenster_junges_haus :
    alterErfuellt ⟨2026, 6, 1⟩ ⟨2000, 5, 1⟩ ⟨2026, 6, 1⟩ (some .energieOderOekologie) false = some true := by decide +kernel

open AustrianLawLean.StmkWFG.Sanierung in
/-- **Frage:** Sie haben in der Steiermark den Rohbau Ihres Eigenheims begonnen, bevor Sie um Förderung angesucht haben. Ist die Förderung damit
    verloren?
    **Antwort:** Nein, nicht allein deshalb. Der Bau darf beim Ansuchen noch nicht fertig sein und muss ohne wesentliche Unterbrechung geführt
    worden sein. -/
theorem frage_eigenheim_schon_begonnen :
    baubeginnUnschaedlich ⟨2026, 6, 1⟩ .eigenheim false false .ja = some .ja := by decide

/-! ## Mietzins -/

open AustrianLawLean.StmkWFG.Mietzins in
/-- **Frage:** Ein Haus in der Steiermark wurde mit Förderung von 2024 assaniert, also alt gegen neu ersetzt. Darf der Vermieter den vollen
    Richtwert als Hauptmietzins verlangen?
    **Antwort:** Nein. Wurde eine Assanierung ab 1. Jänner 2023 gefördert, sind höchstens zwei Drittel des Richtwerts erlaubt. -/
theorem frage_assanierung_voller_richtwert :
    mietzinsSanierungZulaessig ⟨2026, 6, 1⟩ ⟨false, true, false, false, false, ⟨2024, 3, 1⟩, 0, .nein⟩ 1000 1000 = some .nein := by decide

open AustrianLawLean.StmkWFG.Mietzins in
/-- **Frage:** In Ihrem Haus in der Steiermark stimmen drei von vier Mietern neuen Wasserleitungen als geförderte Sanierung und der höheren
    Miete zu. Sind Sie als vierte Person daran gebunden?
    **Antwort:** Ja. Bei einer geförderten Sanierung genügen drei Viertel der vermieteten Wohnungen und Objekte, wenn die Kosten nach der
    Aufteilung umgelegt werden. -/
theorem frage_leitungen_ueberstimmt :
    alleMieterGebunden ⟨2026, 6, 1⟩ .leitungen true true 3 4 = some true := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungSteiermark
