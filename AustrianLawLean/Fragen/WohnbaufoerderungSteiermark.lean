import AustrianLawLean.StmkWFG.Beguenstigte
import AustrianLawLean.StmkWFG.Nutzung
import AustrianLawLean.StmkWFG.Foerderungsarten
import AustrianLawLean.StmkWFG.Sanierung
import AustrianLawLean.StmkWFG.Mietzins

/-!
# Fragen: Wohnbauförderung in der Steiermark

Beispielfragen an die Module zum Steiermärkischen Wohnbauförderungsgesetz 1993 (begünstigte Personen, Vermietung, Förderungsarten,
Sanierung, Mietzins). Die Antworten gelten im Modell (siehe Dateikopf der Module) und zu den genannten Tagen. Die Einkommensbeträge sind die
im Gesetzestext genannten; geänderte, im Landesgesetzblatt verlautbarte Beträge und die Verordnungen sind nicht gelesen. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungSteiermark

/-! ## Begünstigte Personen und Jungfamilien -/

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Ich baue in der Steiermark ein Eigenheim, lebe allein und verdiene ein paar Euro mehr als die im Gesetz genannten 30.000 Euro.
    Ist die Förderung damit ganz weg? (Stand 1. März 2026, Beträge des Gesetzestexts.)
    **Antwort:** Nein. In der Steiermark gilt: Bei Eigenheimen sinkt die Förderungshöhe in Stufen: je 800 Euro über der Grenze um 20 Prozentpunkte. Ob schon die erste,
    noch nicht volle Stufe zählt, lässt der Text offen: 80 oder 100 Prozent. -/
theorem frage_eigenheim_knapp_drueber :
    hoeheProzent ⟨2026, 3, 1⟩ betraegeGesetzestext .eigenheim 3010000 0 = some (80, 100) := by decide

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Ich lebe mit meinem Kind und will eine andere Förderung als für Eigenheim oder Ersterwerb. Ich verdiene 40.000 Euro. Bin ich
    über der Grenze? (Stand 1. März 2026, Beträge des Gesetzestexts.)
    **Antwort:** Offen. In der Steiermark gilt: Der Text erhöht die Grenze „für die zweite im Haushalt lebende nahestehende Person“ um die Hälfte. Ist damit die zweite
    Person im Haushalt gemeint, liegt Ihre Grenze bei 45.000 Euro; ist die zweite nahestehende Person gemeint, bei 30.000 Euro. -/
theorem frage_ein_kind :
    hoeheProzent ⟨2026, 3, 1⟩ betraegeGesetzestext .sonstige 4000000 1 = some (0, 100) := by decide

open AustrianLawLean.StmkWFG.Beguenstigte in
/-- **Frage:** Wir sind verheiratet; ich bin 39, meine Partnerin ist 34. Sind wir eine Jungfamilie? (Stand 1. Juni 2026.)
    **Antwort:** Ja. In der Steiermark gilt: Beide haben das 40. Lebensjahr noch nicht vollendet und eine Person noch nicht das 35.; Kinder verlangt das Gesetz bei
    Ehepaaren nicht. -/
theorem frage_jungfamilie_ehepaar :
    jungfamilie ⟨2026, 6, 1⟩ (.paar ⟨1987, 3, 1⟩ ⟨1992, 3, 1⟩) = some true := by decide +kernel

/-! ## Vermietung -/

open AustrianLawLean.StmkWFG.Nutzung in
/-- **Frage:** Meine geförderte Wohnung steht seit acht Monaten leer, ich finde trotz mehrerer Inserate niemanden, der begünstigt ist. Darf ich
    jetzt einfach an jemand anderen vermieten? Die Zustimmung des Landes habe ich nicht.
    **Antwort:** Nein. In der Steiermark gilt: § 8 Abs 3a macht die Anwendung von der Zustimmung des Landes abhängig. -/
theorem frage_leerstand_ohne_zustimmung : abgehen ⟨2026, 6, 1⟩ 8 true false 0 = some .nein := by decide

open AustrianLawLean.StmkWFG.Nutzung in
/-- **Frage:** Ich habe die geförderte Wohnung als begünstigte Mieterin bezogen. Jetzt verdiene ich mehr und wäre nicht mehr begünstigt. Darf
    ich sie trotzdem als Mieterin kaufen, was die Eigenschaft als begünstigte Person betrifft?
    **Antwort:** Ja. In der Steiermark gilt: Beim Kauf durch den bisherigen Mieter gilt der Mietvertrag als erster Vertrag; die Begünstigung muss damals bestanden
    haben. Andere Voraussetzungen der Übertragung sind damit nicht geprüft. -/
theorem frage_mietkauf_mehr_verdient :
    bewerberEignung ⟨2026, 6, 1⟩ .kaufDurchMieter true false = some true := by decide

/-! ## Förderungsdarlehen und Bürgschaft -/

open AustrianLawLean.StmkWFG.Foerderungsarten in
/-- **Frage:** Kann ein Sanierungsdarlehen des Landes über 40 Jahre laufen?
    **Antwort:** Nein. In der Steiermark gilt: § 27 Abs 1 lässt bei Sanierungen höchstens 35 Jahre zu. -/
theorem frage_sanierungsdarlehen_40_jahre : darlehenZulaessig ⟨2026, 6, 1⟩ .sanierung 480 300 0 = some false := by decide

open AustrianLawLean.StmkWFG.Foerderungsarten in
/-- **Frage:** Das Land hat für meinen Wohnungskauf als Jungfamilie gebürgt. Haftet es für eine Rate, die schon zwei Jahre vor der
    Geltendmachung fällig war?
    **Antwort:** Nein. In der Steiermark gilt: Bei dieser Bürgschaft (§ 39 Abs 2) zählen nur Rückstände, die nicht länger als ein Jahr zurückliegen. Bei
    Bürgschaften für Errichtung oder Sanierung wären es drei Jahre. -/
theorem frage_alter_rueckstand :
    erfasst .wohnungserwerb ⟨2026, 6, 1⟩ ⟨⟨2024, 6, 1⟩, 50000⟩ = false := by decide +kernel

/-! ## Sanierung und Baubeginn -/

open AustrianLawLean.StmkWFG.Sanierung in
/-- **Frage:** Die Baubewilligung für unser Haus stammt aus dem Jahr 2000. Wir wollen die Fenster aus Energiegründen tauschen. Ist das Haus für
    eine Förderung zu jung? (Ansuchen 1. Juni 2026.)
    **Antwort:** Nein. In der Steiermark gilt: Die 30 Jahre gelten nicht für energiesparende und ökologische Maßnahmen (§ 23 Abs 1 Z 1 lit b). Die übrigen
    Voraussetzungen sind damit nicht geprüft. -/
theorem frage_fenster_junges_haus :
    alterErfuellt ⟨2026, 6, 1⟩ ⟨2000, 5, 1⟩ ⟨2026, 6, 1⟩ (some .energieOderOekologie) false = some true := by decide +kernel

open AustrianLawLean.StmkWFG.Sanierung in
/-- **Frage:** Ich habe mit dem Rohbau meines Eigenheims schon begonnen, bevor ich um Förderung angesucht habe. Ist sie damit verloren?
    **Antwort:** Nein, in der Steiermark nicht, solange der Bau beim Ansuchen nicht fertig ist und ohne wesentliche Unterbrechung geführt wurde. -/
theorem frage_eigenheim_schon_begonnen :
    baubeginnUnschaedlich ⟨2026, 6, 1⟩ .eigenheim false false .ja = some .ja := by decide

/-! ## Mietzins -/

open AustrianLawLean.StmkWFG.Mietzins in
/-- **Frage:** Ein Haus wurde assaniert, die Förderung 2024 gewährt. Darf der Vermieter den vollen Richtwert als Hauptmietzins verlangen?
    **Antwort:** Nein. In der Steiermark gilt: Für ab 1. Jänner 2023 gewährte Förderungen von Assanierungen sind höchstens zwei Drittel des Richtwerts erlaubt
    (§ 52 Abs 8). -/
theorem frage_assanierung_voller_richtwert :
    mietzinsSanierungZulaessig ⟨2026, 6, 1⟩ ⟨false, true, false, false, false, ⟨2024, 3, 1⟩, 0, .nein⟩ 1000 1000 = some .nein := by decide

open AustrianLawLean.StmkWFG.Mietzins in
/-- **Frage:** Drei von vier Mietern im Haus stimmen neuen Wasserleitungen an den allgemeinen Teilen samt Mietzinserhöhung zu. Bin ich als
    vierte Mieterin daran gebunden, wenn die Kosten nach der Aufteilung des Hauses umgelegt werden?
    **Antwort:** Ja. In der Steiermark gilt: Drei Viertel der vermieteten Mietgegenstände genügen (§ 52 Abs 2). -/
theorem frage_leitungen_ueberstimmt :
    alleMieterGebunden ⟨2026, 6, 1⟩ .leitungen true true 3 4 = some true := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungSteiermark
