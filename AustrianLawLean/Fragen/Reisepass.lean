import AustrianLawLean.PassG.Versagung
import AustrianLawLean.PassG.Ausstellung
import AustrianLawLean.GebG.Reisedokumente

/-!
# Fragen: Reisepass und Personalausweis

Beispielfragen an die Module von AP 54. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Reisepass

/-! ## Reisepass, Personalausweis und Gebühren -/

open GebG.Reisedokumente in
/-- **Frage:** Meine Tochter ist neun Jahre alt und soll einen Reisepass bekommen. Was kostet er
    normal und als Expresspass?
    **Antwort:** Ja, für Kinder unter 12 Jahren gibt es den Reisepass ohne Fingerabdrücke nach § 8 Abs 5
    PassG; die Gebühr nach Tarifpost 9 GebG beträgt 44 Euro, als Expresspass 67 Euro (Erwachsene
    zahlen 112 und 148 Euro). -/
theorem frage_kinderpass :
    gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ ⟨2026, 12, 4⟩ .normal) = 4400 ∧
    gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ ⟨2026, 12, 4⟩ .express) = 6700 := by
  decide

open GebG.Reisedokumente in
/-- **Frage:** Mein Sohn wird morgen 16. Heute beantrage ich seinen Personalausweis. Kostet er noch
    den Preis für unter 16-Jährige?
    **Antwort:** Ja, nach Tarifpost 9 Abs 2 Z 1a GebG zählt das Alter bei der Antragstellung: 39 statt 91
    Euro. Beantragt er ihn erst am Geburtstag, sind es 91 Euro. -/
theorem frage_personalausweis_16 :
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ ⟨2026, 12, 4⟩) = 3900 ∧
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ ⟨2026, 12, 5⟩) = 9100 := by
  decide

open PassG.Ausstellung in
/-- **Frage:** Wir sind nicht verheiratet, haben aber gemeinsame Obsorge für unseren Sohn (9). Der
    Vater will nicht, dass er einen Reisepass bekommt, ich aber schon. Kann ich den Pass allein
    beantragen und bekommen?
    **Antwort:** Nein, bei gemeinsamer Obsorge steht auch dem Vater die Pflege und Erziehung zu; sein
    Widerspruch macht nach § 8 Abs 2 Z 2 PassG die Genehmigung des Pflegschaftsgerichts nötig, vorher
    wird kein Pass ausgestellt. Hätte nur die Mutter die Obsorge, wäre sein Widerspruch ohne Wirkung. -/
theorem frage_obsorge_widerspruch :
    pruefe { alter := 9, obsorge := .beide, widerspruch := some .vater } = .genehmigungFehlt ∧
    pruefe { alter := 9, obsorge := .nurMutter, widerspruch := some .vater } = .ausgestellt := by
  decide

open PassG.Versagung in
/-- **Frage:** Mein Reisepass ist vor drei Jahren abgelaufen, ich bekomme jetzt einen neuen. Muss ich
    den alten abgeben, und wäre das auch noch nach sechs Jahren so?
    **Antwort:** Ja, nach § 10a Abs 1 PassG ist ein früher ausgestellter Reisepass derselben Art
    zur Entwertung vorzulegen, wenn seine Gültigkeitsdauer nicht länger als fünf Jahre abgelaufen
    ist; nach sechs Jahren gilt das nicht mehr. -/
theorem frage_alter_pass :
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2023, 12, 1⟩ }
      .gewoehnlicherReisepass false ⟨2026, 12, 5⟩ = true ∧
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2020, 12, 1⟩ }
      .gewoehnlicherReisepass false ⟨2026, 12, 5⟩ = false := by
  decide

open PassG.Ausstellung in
/-- **Frage:** Ich habe vor einem Jahr auf meinen Antrag die türkische Staatsangehörigkeit erworben,
    eine Beibehaltung wurde nicht bewilligt. Bekomme ich in Österreich noch einen Reisepass?
    **Antwort:** Nein, nach § 4 PassG gibt es Reisepässe nur für Staatsbürger, und die
    Staatsbürgerschaft geht in diesem Fall nach § 27 StbG verloren. -/
theorem frage_zweite_staatsangehoerigkeit :
    let e : StbG.Verlust.Erwerb :=
      { willenserklaerung := true, beibehaltungBewilligt := false, vollHandlungsfaehig := true,
        vertreterWillenserklaerungVorErwerb := false, vertreterSindEltern := false,
        pflegschaftsgerichtGenehmigt := false, minderjaehrigAb14 := false, selbstZugestimmt := false }
    pruefe { alter := 40, staatsbuerger := besitztStaatsbuergerschaft (some e) }
      = .versagtKeineStaatsbuergerschaft := by
  decide

open PassG.Ausstellung in
/-- **Frage:** Ich habe am 30. November 2026 meinen Reisepass beantragt. Bis wann muss die Behörde
    entscheiden?
    **Antwort:** Ja, es gibt eine Frist: nach § 17 Abs 1 PassG binnen drei Monaten. Der 28. Februar 2027
    ist ein Sonntag, die Frist endet daher (§ 33 Abs 2 AVG, im Modell angewandt) am Montag, 1. März 2027;
    danach, ab 2. März, kann Säumnisbeschwerde nach § 8 VwGVG erhoben werden. -/
theorem frage_entscheidungsfrist :
    fristEnde ⟨2026, 11, 30⟩ = AVG.Fristen.tagNr 2027 3 1 ∧
    saeumig ⟨2026, 11, 30⟩ (AVG.Fristen.tagNr 2027 3 2) = true := by
  decide

end AustrianLawLean.Fragen.Reisepass
