import AustrianLawLean.BauRG.Erloeschen
import AustrianLawLean.BauRG.Wert
import AustrianLawLean.BauRG.Rechtsstellung
import AustrianLawLean.BauRG.Uebergang1990

/-!
# Fragen: Baurecht

Beispielfragen an die Module zum Baurechtsgesetz (`BauRG/Bestellung.lean`, `BauRG/Erloeschen.lean`, `BauRG/Rechtsstellung.lean`,
`BauRG/Wert.lean`, `BauRG/Uebergang1990.lean`). Baurechte, die vor dem 1. Juli 1990 bestellt wurden, folgen bei der Dauer und bei
der Zulässigkeit der Bestellung der alten Fassung. Ein damals vereinbarter Index auf den Bauzins ist seit dem 1. Juli 1990 wirksam,
wenn er nicht am Wert von Grund und Boden hängt (Art. III Abs 2 der Novelle 1990).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Baurecht

/-! ## Baurecht für ein Eigenheim -/

open BauRG.Bestellung in
/-- **Frage:** Ich will auf einem fremden Grundstück ab dem 1. März 2027 ein Haus bauen und bekomme dafür ein Baurecht auf
    acht Jahre. Geht das?
    **Antwort:** Nein, nach § 3 Abs 1 BauRG kann das Baurecht nicht auf weniger als zehn Jahre bestellt werden. Mit Ende am
    1. März 2037 (zehn Jahre) wäre es zulässig, mit Ende am 28. Februar 2127 (knapp hundert Jahre) auch; mit Ende am 2. März 2127
    ist es zu lang. Eine Bestellung ‚auf hundert Jahre‘ ist zulässig („nicht mehr als hundert Jahre“). Nennt der Vertrag dagegen nur
    den 1. März 2127 als Endtag, hängt es daran, ob das Baurecht mit Beginn oder Ablauf dieses Tages endet; das lässt das Gesetz
    offen. -/
theorem frage_dauer :
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2035, 3, 1⟩ = .nein ∧ dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = .ja ∧
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 2, 28⟩ = .ja ∧ dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 3, 1⟩ = .offen ∧
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 3, 2⟩ = .nein := by decide

open BauRG.Bestellung in
/-- **Frage:** Der Bauzins in unserem Baurechtsvertrag soll jedes Jahr mit dem Wert von Grund und Boden steigen. Ist das
    erlaubt? Und wenn er an einen Verbraucherpreisindex gebunden ist?
    **Antwort** (für Verträge ab dem 1. Juli 1990; für ältere siehe die nächste Frage): Nein, nach § 3 Abs 2 BauRG darf das Ausmaß des Bauzinses nicht durch die Bezugnahme auf den Wert von Grund
    und Boden bestimmt werden; Ja, eine Wertsicherung nach einem Index ist zulässig, wenn Ausmaß und Fälligkeit bestimmt
    sind. -/
theorem frage_bauzins_wertsicherung :
    bauzinsZulaessig .neu (some ⟨.ja, .ja, .wertGrundstueck⟩) = .nein ∧
    bauzinsZulaessig .neu (some ⟨.ja, .ja, .sonstige⟩) = .ja := by decide

open BauRG.Bestellung in
/-- **Frage:** Wir streiten, ob die Staffelklausel in unserem Baurechtsvertrag das Ausmaß des Bauzinses bestimmt genug regelt. Ist
    die Bestellung dann zulässig?
    **Antwort:** Offen, solange nicht entschieden ist, ob das Ausmaß bestimmt ist (§ 3 Abs 2 BauRG; im Modell eine `Wertung`). Hängt
    das Ausmaß zugleich am Wert von Grund und Boden, ist die Antwort schon jetzt Nein. Angenommen ist ein sonst einwandfreier
    Vertrag ab dem 1. Juli 1990. -/
theorem frage_bauzins_bestimmt :
    zulaessig { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩ } = .offen ∧
    zulaessig { muster with bauzins := some ⟨.offen, .ja, .wertGrundstueck⟩ } = .nein := by decide

open BauRG.Erloeschen in
/-- **Frage:** Unser Kredit auf dem Baurecht wird in Annuitäten getilgt, die nur alle zwei Jahre fällig sind. Ist das Pfandrecht
    trotzdem gesetzmäßig sicher?
    **Antwort:** Offen: § 7 BauRG nennt die Grenze von höchstens einem Jahr bei den gleichmäßigen Raten, für Annuitäten sagt er
    dazu nichts. Gleichmäßige Raten alle zwei Jahre erfüllen die Bedingung nicht. Angenommen sind eine Belastung von höchstens der
    Hälfte des Wertes und eine letzte Zahlung rechtzeitig vor dem Erlöschen. -/
theorem frage_annuitaeten :
    pfandsicherheitErfuellt .lax 10000000 20000000 (.annuitaeten 24) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .offen ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 24) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein := by decide

open BauRG.Uebergang1990 in
/-- **Frage:** In unserem Baurechtsvertrag von 1975 ist der Bauzins an den Verbraucherpreisindex gebunden. Gilt diese Klausel?
    **Antwort:** Als sie vereinbart wurde, war sie nach der alten Fassung unwirksam; seit dem 1. Juli 1990 ist sie wirksam,
    weil sie nicht am Wert von Grund und Boden hängt (Art. III Abs 2 der Novelle 1990). Schon bezahlte Beträge kann man nach
    Abs 3 deshalb nicht zurückfordern, soweit Abs 4 nichts anderes ergibt (siehe `BauRG/Uebergang1990.lean`). -/
theorem frage_alter_index :
    wertsicherungWirksam ⟨1975, 2, 1⟩ .sonstige ⟨1975, 3, 1⟩ = some false ∧
    wertsicherungWirksam ⟨1975, 2, 1⟩ .sonstige ⟨1990, 7, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1975, 2, 1⟩ .wertGrundstueck ⟨2026, 1, 1⟩ = some false := by decide

open BauRG.Bestellung in
/-- **Frage:** Im Vertrag steht, dass der Grundeigentümer das Baurecht beenden kann, wenn ich den Bauzins ein Jahr lang nicht
    zahle. Gilt das?
    **Antwort:** Nach § 4 Abs 2 BauRG kann das Erlöschen wegen Verzugs nur für den Fall vereinbart werden, dass der
    Bauzins für wenigstens zwei aufeinanderfolgende Jahre rückständig bleibt (im Modell: in vollen Jahren gezählt); eine
    Klausel mit einem Jahr entspricht dem nicht. Welche Folge das für den Vertrag hat, entscheidet das Modell nicht. -/
theorem frage_verzug :
    verfallZulaessig (some 1) = false ∧ verfallZulaessig (some 2) = true := by decide

/-! ## Ende des Baurechts und Wert -/

open BauRG.Erloeschen in
/-- **Frage:** Das Baurecht ist abgelaufen, das Haus hat einen Bauwert von 240 000 €, im Vertrag steht nichts über eine
    Entschädigung. Was bekomme ich?
    **Antwort:** Mangels anderer Vereinbarung ein Viertel des vorhandenen Bauwertes (§ 9 Abs 2 BauRG), also 60 000 €; das
    Haus fällt an den Grundeigentümer (§ 9 Abs 1, `BauRG.Rechtsstellung.bauwerkEigentuemer`). Der Wortlaut war vor 1990 derselbe. Steht eine andere Entschädigung im Vertrag, geht sie vor (modelliert am Beispiel null). -/
theorem frage_entschaedigung :
    entschaedigung none 24000000 = 6000000 ∧ entschaedigung (some 0) 24000000 = 0 := by decide

open BauRG.Wert in
/-- **Frage:** Die Liegenschaft ist ohne Baurecht 300 000 € wert und das Baurecht läuft noch 60 Jahre. Wie viel davon wird
    für die Gebührenbemessung dem Baurecht, wie viel dem Grundstück zugerechnet?
    **Antwort:** Nach § 16 BauRG sind es so viele Hundertstel des Gesamtwerts, wie die Restdauer Jahre hat: 60 Hundertstel,
    also 180 000 € für das Baurecht und 120 000 € für das Grundstück, soweit nicht das bedungene Entgelt die Grundlage der
    Gebührenbemessung bildet (§ 16 Satz 1, nicht modelliert). Ob und wie diese Wertregel heute noch eine Gebühr bemisst, sagt
    das Modell nicht; für die Grunderwerbsteuer bewertete der VwGH den Bauzins nach dem Bewertungsgesetz (siehe
    `BauRG/Wert.lean`). -/
theorem frage_wert :
    wertBaurecht 30000000 720 = 18000000 ∧ wertGrundstueck 30000000 720 = 12000000 := by decide

/-! ## Ablauf, Kündigung und alte Baurechte -/

open BauRG.Rechtsstellung BauRG.Bestellung in
/-- **Frage:** Was passiert mit meinem Haus, wenn das Baurecht ausläuft?
    **Antwort:** Mit dem Ende der vereinbarten Zeit fällt das Bauwerk an den Grundeigentümer (§ 9 Abs 1 BauRG); vorher ist der
    Bauberechtigte Eigentümer. Gesetzliche Pfandrechte gehen mit dem Erlöschen auf das Grundstück über. Die Entschädigung nach
    § 9 Abs 2 (mangels anderer Vereinbarung ein Viertel des Bauwerts) und die Erstreckung dinglicher Rechte darauf (§ 10) rechnet
    das Modell; am Endtag selbst lässt es offen, ob das Baurecht schon erloschen ist. -/
theorem frage_ablauf :
    bauwerkEigentuemer (erloschenDurchZeit ⟨2037, 3, 1⟩ ⟨2037, 2, 28⟩) = some .bauberechtigter ∧
    bauwerkEigentuemer (erloschenDurchZeit ⟨2037, 3, 1⟩ ⟨2037, 3, 2⟩) = some .grundeigentuemer ∧
    pfandErstreckung none 24000000 = some 6000000 := by decide

open BauRG.Bestellung BauRG.Erloeschen in
/-- **Frage:** Kann mir der Grundeigentümer das Baurecht kündigen, weil ich den Bauzins schuldig bin?
    **Antwort:** Nur wenn der Vertrag es vorsieht, und eine solche Klausel ist nur für einen Rückstand von wenigstens zwei
    aufeinanderfolgenden Jahren zulässig (§ 4 Abs 2 BauRG, im Modell in vollen Jahren; der Wortlaut ist vor und nach 1990 gleich).
    Auch dann entsteht nur ein Löschungstitel, das Recht geht erst mit der Löschung unter (RS0129004). -/
theorem frage_kuendigung :
    verzugsfolge none 5 = .keineKlausel ∧ verzugsfolge (some 2) 1 = .rueckstandReichtNicht ∧
    verzugsfolge (some 2) 2 = .loeschungstitel := by decide

open BauRG.Bestellung BauRG.Regime in
/-- **Frage:** Mein Baurecht wurde 1975 auf 50 Jahre bestellt. Galten damals dieselben Grenzen wie heute?
    **Antwort:** Nein. Vor dem 1. Juli 1990 konnte ein Baurecht nur auf dreißig bis achtzig Jahre bestellt werden (heute zehn bis
    hundert). Ab wann die neue Fassung gilt, hängt am Tag des Vertrags und der Eintragung; liegen sie auf verschiedenen Seiten des
    Stichtags, lässt das Modell es offen. -/
theorem frage_alt :
    regime ⟨1975, 2, 1⟩ (some ⟨1975, 3, 1⟩) = .alt ∧ dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2025, 3, 1⟩ = .ja ∧
    dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨1995, 3, 1⟩ = .nein ∧ dauerZulaessig .neu ⟨1975, 3, 1⟩ ⟨1995, 3, 1⟩ = .ja := by decide

end AustrianLawLean.Fragen.Baurecht
