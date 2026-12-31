import AustrianLawLean.ASVG.NsVerfolgte500
import AustrianLawLean.ASVG.ZeitenErwerb506a

/-!
# Fragen: Begünstigte Personen, Anhaltung und internationale Organisation

Beispielfragen an die Module `ASVG/NsVerfolgte500.lean` (§§ 500 bis 506 ASVG) und `ASVG/ZeitenErwerb506a.lean` (§§ 506a, 506b ASVG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NsVerfolgte

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Auswanderung zwischen 1933 und 1945 -/

/-- **Frage:** Sie sind in der Zeit vom 4. März 1933 bis 9. Mai 1945 aus einem der Gründe des § 500 ASVG aus Österreich ausgewandert und wollen Pensionsbeiträge nachzahlen. Müssen Sie dafür eine Bescheinigung der Bezirksverwaltungsbehörde beibringen?
    **Antwort:** Nein, wenn Sie nur aus dieser Auswanderung ableiten: Nach dem Obersten Gerichtshof hat dann die Behörde die Auswanderung selbst festzustellen (OGH RS0085654 zu § 506 Abs 3 ASVG). Wurden Sie auch auf andere Weise benachteiligt, etwa durch Haft, müssen Sie das für diesen Teil glaubhaft machen. Sind Sie nach dem Opferfürsorgegesetz anspruchsberechtigt, genügt dafür die Amtsbescheinigung oder der Opferausweis. Festgestellt wird die Begünstigung auf Antrag oder von Amts wegen (§ 506 Abs 1 ASVG); wenden Sie sich an Ihren Pensionsversicherungsträger oder, wenn Sie nirgends versichert waren, an die Pensionsversicherungsanstalt. -/
theorem frage_bescheinigung_auswanderung :
    NsVerfolgte500.glaubhaftmachungVerlangt .abs4 = false ∧ NsVerfolgte500.glaubhaftmachungVerlangt .abs1 = true ∧
    NsVerfolgte500.nachweisErbracht nein ja ja = ja := by decide

/-- **Frage:** Was kostet ein Monat Nachentrichtung für die Zeit der Auswanderung im Jahr 2027 in Österreich?
    **Antwort:** 49,63 Euro je Monat, 2026 waren es 47,45 Euro (§ 502 Abs 4 ASVG). Welches Jahr zählt, wenn Sie den Antrag in einem Jahr stellen und im nächsten zahlen, sagt das Gesetz nicht. Können Sie nicht auf einmal zahlen, weil es Ihnen wirtschaftlich nicht zumutbar ist, sind Teilzahlungen zu bewilligen. Nachentrichten kann, wer vorher seit dem 1. Juli 1927 Versicherungszeiten hatte oder unter die Ausnahme des § 502 Abs 6 fällt, und nur für Zeiten der Auswanderung bis 31. März 1959. Wenden Sie sich an Ihren Pensionsversicherungsträger; haben Sie bei keinem Zeiten erworben, ist bei der Pensionsversicherungsanstalt zu zahlen. -/
theorem frage_nachentrichtung_2027 :
    NsVerfolgte500.beitragJeMonatCent 2027 = some 4963 ∧ NsVerfolgte500.beitragJeMonatCent 2026 = some 4745 ∧
    NsVerfolgte500.teilzahlungenZuBewilligen ja = ja := by decide +kernel

/-! ## Anhaltung und internationale Organisation -/

/-- **Frage:** Ein österreichisches Gericht hat Ihnen rechtskräftig eine Entschädigung für eine strafgerichtliche Anhaltung zugesprochen. Zählt diese Zeit für Ihre Pension?
    **Antwort:** Ja, wenn Sie vor der Anhaltung in Österreich Beitrags- oder Ersatzzeiten in der Pensionsversicherung erworben hatten (§ 506a ASVG). Auf die Beitragszeiten zahlt der Bund die Beiträge. Ohne solche früheren Zeiten hilft diese Bestimmung nicht. -/
theorem frage_anhaltung_pension :
    ZeitenErwerb506a.zeitArt (ZeitenErwerb506a.anhaltungErfasst nein ja) ja ⟨2020, 1, 1⟩ ⟨1956, 1, 1⟩ = .beitragszeit ∧
    ZeitenErwerb506a.bundZahltBeitraege .beitragszeit = ja ∧
    ZeitenErwerb506a.zeitArt (ZeitenErwerb506a.anhaltungErfasst nein ja) nein ⟨2020, 1, 1⟩ ⟨1956, 1, 1⟩ = .keine := by decide +kernel

/-- **Frage:** Ihr Dienstverhältnis zu einer internationalen Organisation endete am 30. Juni 2025. Können Sie in Österreich am 31. Dezember 2026 noch Beiträge für diese Zeit zahlen?
    **Antwort:** Nicht mehr in der Frist: Die 18 Monate sind am 30. Dezember 2026 abgelaufen (§ 506b Abs 7 ASVG). Ob danach noch gezahlt werden kann, sagt das Gesetz nicht; fragen Sie sofort bei der Pensionsversicherungsanstalt. Für die freiwillige Weiterversicherung zählt Ihr Ausscheiden wie das Ausscheiden aus der Pflichtversicherung. -/
theorem frage_internationale_organisation :
    ZeitenErwerb506a.fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 30⟩ = ja ∧
    ZeitenErwerb506a.fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 31⟩ = nein ∧
    ZeitenErwerb506a.ausgeschiedenFuerWeiterversicherung nein ja = ja := by decide +kernel

end AustrianLawLean.Fragen.NsVerfolgte
