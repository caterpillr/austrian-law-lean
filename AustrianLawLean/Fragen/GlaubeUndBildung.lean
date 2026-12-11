import AustrianLawLean.EMRK.Bildung
import AustrianLawLean.EMRK.Religionsfreiheit
import AustrianLawLean.RelKEG.Kindererziehung
import AustrianLawLean.RUG.Religionsunterricht
import AustrianLawLean.StGG.Glaube
import AustrianLawLean.StGG.Unterricht

/-!
# Fragen: Glaube, Gewissen und Bildung (Art 9 EMRK, Art 14 und 17 StGG, 1. ZP Art 2, RelKEG, RUG)

Beispielfragen an die Module von AP 196 (Lauf A): `EMRK/Religionsfreiheit.lean`, `StGG/Glaube.lean`, `StGG/Unterricht.lean`, `EMRK/Bildung.lean`,
`RelKEG/Kindererziehung.lean`, `RUG/Religionsunterricht.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen.
Wertungen in den Beispielen („Religion“, „frei“, „Beginn des Schuljahres“, Verhältnismäßigkeit) sind Annahmen der Frage, keine Aussagen über die Rechtslage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GlaubeUndBildung

/-! ## Muss ich mein Kind religiös erziehen? -/

/-- **Frage:** Muss ich mein Kind religiös erziehen?
    **Antwort:** Nein, nach dem RelKEG nicht: Das Gesetz sagt nur, **wer** über das religiöse Bekenntnis bestimmt, nicht, dass bestimmt werden muss. Bis zur Vollendung des 14. Lebensjahres bestimmen die Eltern durch freie Einigung (§ 1 RelKEG) und, wenn es keine gibt, die Vorschriften des ABGB über Pflege und Erziehung (§ 2 Abs 1); ab 14 entscheidet das Kind selbst (§ 5 Satz 1). Ob die Einigung „frei“ war, ist eine Wertung (hier angenommen); ist sie offen, ist es auch der Entscheider. Ob andere Gesetze (zum Beispiel die Obsorge nach dem ABGB) etwas verlangen, ist nicht modelliert.
    Grenzen: Mit 13 bestimmen die Eltern, mit 14 das Kind (die Grenze nach dem Geburtsdatum: am 14. Geburtstag, Lesart „ab Geburtstag“ nach § 903 Satz 1 ABGB). -/
theorem frage_religioes_erziehen :
    RelKEG.Kindererziehung.entscheider 13 { frei := .ja } = .eltern ∧
    RelKEG.Kindererziehung.entscheider 14 { frei := .ja } = .kind ∧
    RelKEG.Kindererziehung.entscheider 13 { frei := .ja, widerrufen := true } = .abgbRegeln ∧
    RelKEG.Kindererziehung.entscheider 13 {} = .offen ∧
    RelKEG.Kindererziehung.religionsmuendigAm ⟨2012, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧
    RelKEG.Kindererziehung.religionsmuendigAm ⟨2012, 6, 15⟩ ⟨2026, 6, 15⟩ = true := by
  decide

/-! ## Darf ich mein Kind vom Religionsunterricht abmelden? -/

/-- **Frage:** Darf ich mein Kind vom Religionsunterricht abmelden?
    **Antwort:** Ja, unter Bedingungen: Gehört das Kind einer gesetzlich anerkannten Kirche oder Religionsgesellschaft an und ist der Religionsunterricht Pflichtgegenstand (§ 1 Abs 1 RUG), können die Eltern es abmelden, solange es das 14. Lebensjahr noch nicht vollendet hat (§ 1 Abs 2 RUG), und zwar schriftlich zu Beginn eines Schuljahres. Sind die Eltern verheiratet, braucht ein Elternteil dafür die Zustimmung des anderen (§ 2 Abs 2 RelKEG); ohne sie bleibt die Abmeldung unwirksam und das Kind im Pflichtgegenstand. Ab 14 meldet das Kind selbst ab. Offen bleibt, ob die Abmeldung „zu Beginn“ des Schuljahres lag (der Wortlaut nennt keine Frist) und wer am 14. Geburtstag selbst abmelden kann (Lesart des Wortlauts: „noch nicht vollendet“ gegenüber „über 14 Jahren“).
    Der Anspruch auf einen anderen Unterricht oder die Frage, ob der Pflichtgegenstand selbst mit Art 9 EMRK vereinbar ist, ist nicht modelliert. -/
theorem frage_abmeldung_religionsunterricht :
    RUG.Religionsunterricht.teilnahme .abs1 .ja
      (some { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja,
              zustimmung := RelKEG.Kindererziehung.zustimmung true .abmeldungReligionsunterricht true }) .eltern = .abgemeldet ∧
    RUG.Religionsunterricht.teilnahme .abs1 .ja
      (some { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja,
              zustimmung := RelKEG.Kindererziehung.zustimmung true .abmeldungReligionsunterricht false }) .eltern = .pflichtgegenstand ∧
    RUG.Religionsunterricht.teilnahme .abs1 .ja
      (some { von := .eltern, schriftlich := true }) .eltern = .offen ∧
    RUG.Religionsunterricht.abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 14⟩ = .eltern ∧
    RUG.Religionsunterricht.abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 15⟩ = .offen ∧
    RUG.Religionsunterricht.abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 16⟩ = .schueler := by
  decide

/-! ## Muss ich eine kirchliche Handlung mitmachen? -/

/-- **Frage:** Muss ich an einer kirchlichen Feier oder Handlung teilnehmen?
    **Antwort:** Nein, wenn man nicht der Gewalt eines Anderen untersteht: Art 14 StGG sagt: „Niemand kann zu einer kirchlichen Handlung oder zur Theilnahme an einer kirchlichen Feierlichkeit gezwungen werden, in sofern er nicht der nach dem Gesetze hiezu berechtigten Gewalt eines Anderen untersteht“ (Satz 3). Der VfGH ergänzt, Art 9 EMRK und Art 14 StGG schützten auch das Recht, „nicht zu religiösen Handlungen bzw zur Teilnahme an diesen gezwungen zu werden“ (B1168/2012). Für einen Erwachsenen und ab 14 (religionsmündig: kein gesetzlicher Vertreter in der Religionsfrage, OGH RS0048112, **Schluss** des Modells) ist der Zwang unzulässig; für ein Kind unter 14 ist das **Offen**: Ob die Eltern ihr Kind zu einer kirchlichen Handlung zwingen dürfen, entscheidet das Modell nicht. Ob der Zwang ausgeübt wird und ob es eine „kirchliche“ Handlung ist, sind Annahmen. -/
theorem frage_kirchliche_handlung :
    StGG.Glaube.satz3Kind 30 true .ja = .unzulaessig ∧
    StGG.Glaube.satz3Kind 14 true .ja = .unzulaessig ∧
    StGG.Glaube.satz3Kind 13 true .ja = .offen ∧
    StGG.Glaube.satz3Kind 30 false .ja = .nichtErfasst ∧
    StGG.Glaube.satz3 true .ja .ja = .ausnahmeGreift := by
  decide

/-! ## Darf der Staat mir eine Religion vorschreiben oder verbieten? -/

/-- **Frage:** Darf der Staat mir eine Religion vorschreiben oder verbieten?
    **Antwort:** Nein, nicht ohne Weiteres: Art 9 Abs 1 EMRK schützt den Wechsel der Religion und ihre Ausübung (einzeln oder gemeinsam, öffentlich oder privat); nach dem VfGH auch das Recht, keiner Religion anzugehören (B1168/2012). Ein Eingriff ist nur gerechtfertigt, wenn er gesetzlich vorgesehen ist, einem der fünf Ziele des Art 9 Abs 2 EMRK dient (öffentliche Sicherheit, öffentliche Ordnung, Gesundheit, Moral, Rechte und Freiheiten anderer) und verhältnismäßig ist. Fehlt die Grundlage, ist er verletzt, auch wenn die Abwägung offen ist. Ob ein bestimmter Eingriff zulässig ist, hängt an Wertungen (Schutzbereich „Religion oder Weltanschauung“, Verhältnismäßigkeit); sind sie offen, bleibt das **Offen**: Das Modell sagt dann nicht „zulässig“.
    Im Beispiel: Gerechtfertigt (alles entschieden), verletzt (Abwägung `nein` oder keine Grundlage) und offen (Abwägung offen). -/
theorem frage_staat_religion_vorschreiben :
    EMRK.Religionsfreiheit.pruefeArt9 (EMRK.Religionsfreiheit.beispielReligion .oeffentlicheOrdnung) = .gerechtfertigt ∧
    EMRK.Religionsfreiheit.pruefeArt9
      { EMRK.Religionsfreiheit.beispielReligion .oeffentlicheOrdnung with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    EMRK.Religionsfreiheit.pruefeArt9
      { EMRK.Religionsfreiheit.beispielReligion .oeffentlicheOrdnung with gesetzlicheGrundlage := .nein, verhaeltnismaessig := .offen } =
        .verletzt .keineGesetzlicheGrundlage ∧
    EMRK.Religionsfreiheit.pruefeArt9
      { EMRK.Religionsfreiheit.beispielReligion .oeffentlicheOrdnung with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    EMRK.Religionsfreiheit.pruefeArt9
      { EMRK.Religionsfreiheit.beispielReligion .oeffentlicheOrdnung with ziel := none } = .verletzt .keinLegitimesZiel := by
  decide

/-! ## Garantiert mir die Verfassung den Unterricht zu Hause? -/

/-- **Frage:** Garantiert mir die Verfassung, mein Kind zu Hause zu unterrichten, statt es in die Schule zu schicken?
    **Antwort:** Nein: Art 17 Abs 3 StGG (Satz 3: „Der häusliche Unterricht unterliegt keiner solchen Beschränkung“) und Art 2 des 1. ZP zur EMRK garantieren nach dem VfGH nicht die Möglichkeit, die Schulpflicht durch häuslichen Unterricht zu erfüllen (G377/2018, E2766/2022, G3494/2023). „Nicht garantiert“ heißt nicht „verboten“: Gewährleistet ist nach dem Modell (Auslegung von Satz 3, kein Rechtssatz dazu gelesen) nur, dass für den häuslichen Unterricht kein Befähigungsnachweis wie nach Satz 2 verlangt werden darf. Ob und unter welchen Bedingungen der häusliche Unterricht die Schulpflicht erfüllt, regelt das Schulpflichtgesetz (§ 11, Verweis `SchPflG/Schulpflicht.lean`). Die Pflicht des Staates, die religiösen und weltanschaulichen Überzeugungen der Eltern zu achten (Art 2 Satz 2 1. ZP), begründet in staatlichen Einrichtungen keine Pflicht zur Erziehung nach den besonderen Überzeugungen der Eltern (G287/09). -/
theorem frage_hausunterricht_verfassung :
    StGG.Unterricht.art17Satz3 .erfuellungDerSchulpflicht = .nichtGewaehrleistet ∧
    StGG.Unterricht.art17Satz3 .hausunterrichtOhneBefaehigungsnachweis = .gewaehrleistet ∧
    StGG.Unterricht.art17Satz3 .staatlicheKontrolle = .offen ∧
    EMRK.Bildung.schulpflichtDurchHausunterricht = .nein ∧
    EMRK.Bildung.pflichtBesondereErziehung .staatlich = .nein ∧
    EMRK.Bildung.pflichtBesondereErziehung .nichtStaatlich = .offen := by
  decide

end AustrianLawLean.Fragen.GlaubeUndBildung
