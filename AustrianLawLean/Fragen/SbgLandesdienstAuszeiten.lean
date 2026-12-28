import AustrianLawLean.SbgLVBG.Teilzeit
import AustrianLawLean.SbgLVBG.Karenz
import AustrianLawLean.SbgLVBG.Auszeiten
import AustrianLawLean.SbgLVBG.Entgelt

/-!
# Fragen: Auszeiten, Teilzeit und Entgelt im Salzburger Landesdienst

Beispielfragen an die Module `SbgLVBG.Teilzeit`, `Karenz`, `Auszeiten` und `Entgelt` (Vertragsbedienstete des Landes Salzburg).
Die Antworten gelten im Modell, mit den genannten Annahmen und für die am 24. Dezember 2026 gelesene Fassung; ab dem 1. Juli 2027
entfallen diese Bestimmungen oder werden durch eine neue Fassung ersetzt (§ 87 Abs 34 L-VBG). Sonderverträge nach § 71 L-VBG können abweichen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgLandesdienstAuszeiten

open AustrianLawLean.SbgLVBG.Teilzeit in
/-- **Frage:** Sie arbeiten in Salzburg beim Land 40 Stunden und wollen ein Jahr lang auf 20 Stunden gehen, um eine Ausbildung zu
machen. Sie sind seit zwei Jahren und elf Monaten dabei. Lässt das Gesetz eine Bildungsteilzeit schon zu?
**Antwort:** Nein. Nötig sind drei Jahre Dienstverhältnis; nur für Ausbildungen zu einem Mangelberuf in den Spitälern der SALK
reichen sechs Monate, wenn die Ausbildung im Dienstgeberinteresse liegt (§ 22a Abs 1 L-VBG). -/
theorem frage_bildungsteilzeit_zu_frueh :
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with dienstMonate := 35 } = some .nein := by decide +kernel

open AustrianLawLean.SbgLVBG.Teilzeit in
/-- **Frage:** Sie waren beim Land Salzburg sechs Wochen ununterbrochen krank, sind jetzt dienstfähig und wollen bei 40 Stunden
mit halber Zeit wieder einsteigen. Die Arbeitsmedizin empfiehlt es, ein Plan liegt vor, das Entgelt bleibt über der
Geringfügigkeitsgrenze, Sie waren vor Beginn des Krankenstands schon drei Monate im Dienst und es gab noch keine
Wiedereingliederungsteilzeit. Kann das vereinbart werden, wenn keine wichtigen
dienstlichen Interessen entgegenstehen?
**Antwort:** Ja. In Salzburg darf eine Wiedereingliederungsteilzeit dann vereinbart werden (§ 22b L-VBG). Einen Anspruch darauf
gibt der Satz nicht. -/
theorem frage_wiedereingliederung : wiedereingliederungVereinbar ⟨2026, 3, 1⟩ musterWieder = some .ja := by decide +kernel

open AustrianLawLean.SbgLVBG.Karenz in
/-- **Frage:** Ihr Kind ist am 1. März 2026 geboren, Sie leben mit Mutter und Kind zusammen und sind beim Land Salzburg. Können
Sie 28 Tage Frühkarenz verlangen, die bis zum Ende des Beschäftigungsverbots der Mutter (hier 26. April) liegen?
**Antwort:** Ja. In Salzburg sind 28 bis 31 Tage auf Ansuchen zu gewähren (§ 35b Abs 1 L-VBG). Beginn und Dauer sollen Sie
spätestens zwei Monate vor dem voraussichtlichen Geburtstermin bekannt geben (§ 35b Abs 2 L-VBG). -/
theorem frage_fruehkarenz :
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ = some true := by decide +kernel

open AustrianLawLean.SbgLVBG.Karenz in
/-- **Frage:** Sie nehmen im Salzburger Landesdienst einen Karenzurlaub, um sich beruflich weiterzubilden, ohne dass er für Ihre
dienstliche Verwendung oder als Bildungskarenz gewährt wird. Sie haben ein altes Dienstverhältnis (vor 2016, ohne Wechsel ins neue Gehaltsgesetz). Zählt die Zeit für Ihre Vorrückung?
**Antwort:** Nein. In Salzburg zählt ein sonstiger Karenzurlaub nicht für Rechte, die von der Dauer des Dienstverhältnisses
abhängen (§ 36 Abs 1 L-VBG). -/
theorem frage_sonstige_karenz : angerechneteMonate .sonstig true true 12 0 = 0 := by decide

open AustrianLawLean.SbgLVBG.Karenz in
/-- **Frage:** Sie waren beim Land Salzburg (altes Dienstverhältnis, vor 2016, ohne Wechsel ins neue Gehaltsgesetz) in Pflegekarenz nach § 38. Zählt diese Zeit für die Vorrückung in die nächste
Entlohnungsstufe?
**Antwort:** Ja. In Salzburg zählt sie für die Vorrückung zur Gänze (§ 36 Abs 3 L-VBG), für andere von der Dienstzeit abhängige
Rechte nach diesem Absatz nicht. -/
theorem frage_pflegekarenz_vorrueckung : angerechneteMonate .pflege38 true false 12 0 = 12 := by decide

open AustrianLawLean.SbgLVBG.Karenz in
/-- **Frage:** Ihre Mutter bezieht Pflegegeld der Stufe 2 und ist nicht dement. Sie widmen ihr zu Hause Ihre ganze Arbeitskraft
und arbeiten beim Land Salzburg. Haben Sie Anspruch auf Pflegekarenzurlaub nach § 38?
**Antwort:** Nein. In Salzburg braucht es Stufe 3; ab Stufe 1 genügt nur bei Demenz oder bei Minderjährigen (§ 38 Abs 1 Z 2 und 3
L-VBG). -/
theorem frage_pflege_stufe : anspruchAngehoerige ⟨2026, 3, 1⟩ true true true false 2 2 0 false = some .nein := by decide +kernel

open AustrianLawLean.SbgLVBG.Auszeiten in
/-- **Frage:** Sie sind seit sechs Jahren beim Land Salzburg und wollen innerhalb einer fünfjährigen Rahmenzeit schon nach einem
Jahr für ein Jahr freigestellt werden. Geht das?
**Antwort:** Nein. In Salzburg darf die Freistellung bei einer fünfjährigen Rahmenzeit erst nach zwei Jahren Dienstleistungszeit
beginnen (§ 41a Abs 2 L-VBG). -/
theorem frage_sabbatical_zu_frueh : rahmenzeitPlan ⟨2026, 3, 1⟩ 72 5 12 12 false .nein = some .nein := by decide +kernel

open AustrianLawLean.SbgLVBG.Entgelt in
/-- **Frage:** Sie nehmen in Salzburg beim Land (altes Dienstverhältnis, vor 2016) ein Jahr Freistellung in einer fünfjährigen
Rahmenzeit und verdienen sonst 3 000 Euro im Monat. Bekommen Sie während der Rahmenzeit 2 400 Euro?
**Antwort:** Ja. Das Monatsentgelt wird um den Anteil der Freistellung an der Rahmenzeit gekürzt, hier ein Fünftel (§ 50 Abs 8
L-VBG). -/
theorem frage_sabbatical_entgelt : rahmenzeitEntgelt 300000 5 12 = some 240000 := by decide +kernel

open AustrianLawLean.SbgLVBG.Auszeiten in
/-- **Frage:** Sie betreuen im Salzburger Landesdienst Ihr schwerst erkranktes Kind, das bei Ihnen im gemeinsamen Haushalt lebt, und wollen nach der Verlängerung neun Monate
Familienhospizfreistellung. Ist sie zu gewähren?
**Antwort:** Ja. In Salzburg sind für die Betreuung eines Kindes je Anlassfall höchstens neun Monate vorgesehen, bei gemeinsamem Haushalt (§ 41b Abs 1a
L-VBG). -/
theorem frage_hospiz_neun :
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 9 0 true = some true := by decide +kernel

open AustrianLawLean.SbgLVBG.Entgelt in
/-- **Frage:** Sie haben beim Land Salzburg ein altes Dienstverhältnis (vor 2016, ohne Wechsel ins neue Gehaltsgesetz), Ihr
Vorrückungsstichtag ist der 1. Februar 2012, es gibt keine Zeiten, die nicht zählen, und die alte Fassung von 2003 gilt für Sie
nicht. Die höchste Entlohnungsstufe haben Sie noch nicht erreicht. Rücken Sie das siebente Mal schon am 1. Jänner 2026 vor?
**Antwort:** Ja. In Salzburg zählt die Frist, die bis Ende Jänner 2026 läuft, noch zum 1. Jänner (§ 53 Abs 3 L-VBG, gelesen als
Nachfrist zum Vorrückungstermin). -/
theorem frage_vorrueckung : vorrueckungstermin ⟨2012, 2, 1⟩ 7 false false = some ⟨2026, 1, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.SbgLandesdienstAuszeiten
