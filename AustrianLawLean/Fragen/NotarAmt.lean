import AustrianLawLean.NO.Strafbestimmungen
import AustrianLawLean.NO.SiegelUndSignatur
import AustrianLawLean.NO.Suspension
import AustrianLawLean.NO.EinleitungUndKundmachung
import AustrianLawLean.NO.Substitutenbestellung
import AustrianLawLean.NO.SubstitutWirkung
import AustrianLawLean.NO.Kanzlei
import AustrianLawLean.NO.Verschwiegenheit37

/-!
# Fragen: Notar oder nicht? Suspendierte Notare

Beispielfragen an die Module zur Notariatsordnung (§§ 13, 32, 119, 123, 178, 180, 181, 186, 187). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand ist der 24. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zwei Fragen: unberechtigte Berufsbezeichnung Notar und Suspension eines Notars | `frage_notar_falsch`, `frage_notar_suspendiert`

namespace AustrianLawLean.Fragen.NotarAmt

open NO.Strafbestimmungen in
/-- **Frage:** Jemand nennt sich Notar, ist aber keiner. Was kann ich tun?
    **Antwort:** Das ist verboten und kostet bis zu 10 000 Euro Strafe; ist die Tat zugleich gerichtlich strafbar, etwa als Betrug, gilt das Strafrecht (§ 186 Notariatsordnung).
    **Was Sie tun können:** Zeigen Sie den Fall bei der Bezirksverwaltungsbehörde an, bei Verdacht auf Betrug bei der Polizei.
    Informieren Sie auch die Notariatskammer: Sie straft nicht, ist aber im Strafverfahren Partei (§ 187).
    Sehen Sie vor einer Zahlung oder Unterschrift im Notarverzeichnis nach, ob die Person Notar ist.
    Ob ein Papier dieser Person etwas gilt, ist hier nicht geprüft. -/
theorem frage_notar_falsch :
    uebertretung186 ⟨2026, 12, 24⟩ .fuehrenDerBerufsbezeichnung true .nein = some .ja ∧
    uebertretung186 ⟨2026, 12, 24⟩ .vorbehalteneBerechtigungVortaeuschen true .ja = some .nein ∧
    hoechststrafeEuro186 ⟨2026, 12, 24⟩ = some 10000 ∧
    parteistellung187 .verwaltungsstrafverfahrenNach186 true = .besteht := by
  decide

open NO.Suspension NO.SiegelUndSignatur NO.EinleitungUndKundmachung NO.Substitutenbestellung NO.SubstitutWirkung NO.Kanzlei in
/-- **Frage:** Mein Notar wurde suspendiert. Was heißt das für meine Angelegenheiten?
    **Antwort:** Er darf seine beiden elektronischen Signaturen nicht mehr verwenden, und sein Amtssiegel wird ihm abgenommen (§§ 13, 178 Notariatsordnung).
    Ihr Auftrag an ihn erlischt, eine Vollmacht gilt aber auch für seinen Vertreter, den Substituten (§§ 119, 123).
    Eine vorläufige Suspension hält eine Beschwerde nicht auf, eine Suspension als Strafe gilt erst, wenn die Entscheidung rechtskräftig ist (§§ 32, 181).
    Eine Urkunde, die er nach der Rechtskraft aufnimmt, ist keine öffentliche Urkunde; für die Zeit, in der eine Beschwerde noch offen ist, regelt § 32 das nicht.
    **Was Sie tun können:** Fragen Sie bei der Notariatskammer, wer der Substitut ist, und erteilen Sie diesem den Auftrag neu. -/
theorem frage_notar_suspendiert :
    signaturbefugnis13 ⟨false, true⟩ = false ∧
    siegelAbzunehmen178 .suspension = .besteht ∧
    auftrag123 ⟨2026, 12, 24⟩ true = some .erloschen ∧
    vollmachtGilt123 ⟨2026, 12, 24⟩ .derNotar = some .ja ∧
    substitutsart119 ⟨2026, 12, 24⟩ .suspension .offen = some (.ja, .notariatssubstitut) ∧
    wirksamTrotzBeschwerde .verhaengtProvisorisch = .suspensionWirksam ∧
    ereignis32 .suspension = some .rechtskraftDerEntscheidung ∧
    folge32 (fortsetzen32 ⟨2026, 12, 24⟩ (some ⟨2026, 12, 1⟩)) true = ⟨.besteht, .besteht⟩ ∧
    folge32 (fortsetzen32 ⟨2026, 12, 24⟩ none) true = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by
  decide

open NO.Verschwiegenheit37 in
/-- **Frage:** Darf Ihr Notar weitererzählen, was Sie bei ihm vereinbart haben?
    **Antwort:** Nein, er muss über Ihre Verhandlungen schweigen, soweit ihn nicht das Gesetz zu Mitteilungen verpflichtet. Auch seine Mitarbeiter muss er zur Geheimhaltung verpflichten. Bei einem Verdacht auf Geldwäscherei oder Terrorismusfinanzierung gelten eigene Meldepflichten. -/
theorem frage_notar_schweigt :
    verschwiegenheit37 ⟨2026, 12, 25⟩ true false = some .besteht ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true true .ja false .nein = some .ja := by
  decide

end AustrianLawLean.Fragen.NotarAmt
